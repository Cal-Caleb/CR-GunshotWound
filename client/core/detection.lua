--[[
    Hit Detection System
    Captures CEventNetworkEntityDamage events and builds hit data for the
    wound processing pipeline. Works for ALL entities: players, AI, animals.

    This is the entry point for all damage in the system.
]]

local TimeBetweenHits = {}  -- [entity][weaponHash] = nextAllowedTime

--- Build hit data from a damage event and send to wound handler
---@param damagedEntity number Ped that was hit
---@param shooterEntity number Ped that caused the damage
---@param weaponHash number Weapon/damage hash
---@param impactCoords? vector3 Override impact coords
local function ProcessHit(damagedEntity, shooterEntity, weaponHash, impactCoords)
    -- Validate weapon hash
    if not weaponHash or weaponHash == 0 then return end

    -- Validate damaged entity
    if not GSW.IsValidWoundTarget(damagedEntity) then return end

    -- Only process entities we own (player ped or locally-owned NPCs)
    if not GSW.IsEntityOwnedLocally(damagedEntity) then return end

    -- Look up weapon data
    local weaponData = Weapons[weaponHash]
    if not weaponData then
        -- Try joaat hash of common weapon name patterns
        -- If weapon not in our database, skip it
        return
    end

    -- Rate limit tick-based weapons (fire, gas, electrical)
    if weaponData.time_between then
        TimeBetweenHits[damagedEntity] = TimeBetweenHits[damagedEntity] or {}
        local nextAllowed = TimeBetweenHits[damagedEntity][weaponHash] or 0
        if GetGameTimer() < nextAllowed then
            return
        end
        TimeBetweenHits[damagedEntity][weaponHash] = GetGameTimer() + weaponData.time_between
    end

    -- Look up wound type
    local woundData = Wounds[weaponData.wound]
    if not woundData then
        print(string.format("^1[GSW] Unknown wound type '%s' for weapon^0", tostring(weaponData.wound)))
        return
    end

    -- Get hit bone and bone zone
    local _, hitBone = GetPedLastDamageBone(damagedEntity)
    local boneZone = Bones[hitBone]
    if not boneZone and boneZone ~= 0 then
        -- Unknown bone, default to torso (zone 3)
        boneZone = 3
    end

    -- Get bone group data (penetration matrix)
    local boneGroupData = BoneGroups[boneZone]
    if not boneGroupData then
        boneGroupData = BoneGroups[3] or {}  -- Fallback to torso
    end

    -- Get shooter coordinates in victim's local space
    local shooterCoords = GetEntityCoords(shooterEntity)
    local localShooterCoords = GetOffsetFromEntityGivenWorldCoords(
        damagedEntity, shooterCoords.x, shooterCoords.y, shooterCoords.z
    )

    -- Get impact coordinates in local space
    local localHitCoords = nil
    if impactCoords then
        localHitCoords = impactCoords
    elseif weaponData.has_impact then
        local found, coords = GetPedLastWeaponImpactCoord(shooterEntity)
        if found then
            localHitCoords = GetOffsetFromEntityGivenWorldCoords(
                damagedEntity, coords.x, coords.y, coords.z
            )
        else
            localHitCoords = vector3(0.0, 0.0, 0.0)
        end
    end

    -- Calculate impact side (front/right/back/left)
    local impactSide = GSW.GetImpactSide(localShooterCoords)

    -- Get armor data
    local armorData = GSW.GetArmorData(damagedEntity)

    -- Build hit data packet
    local hitData = {
        entity          = damagedEntity,
        shooter         = shooterEntity,
        weapon_hash     = weaponHash,
        weapon_data     = weaponData,
        wound_data      = woundData,
        bone_zone       = boneZone,
        bone_group_data = boneGroupData,
        armor_data      = armorData,
        impact_side     = impactSide,
        local_hit_coords    = localHitCoords,
        local_shooter_coords = localShooterCoords,
        distance        = #(GetEntityCoords(shooterEntity) - GetEntityCoords(damagedEntity)),
        time            = GetGameTimer(),
    }

    -- Make injured NPCs persistent if configured
    if Config.System.make_injured_peds_persistent and not IsPedAPlayer(damagedEntity) then
        GSW.SetPedPersistent(damagedEntity)
    end

    -- Send to wound handler
    GSW.ProcessWound(hitData)
end

-- =========================================================================
-- GAME EVENT LISTENER
-- =========================================================================
AddEventHandler('gameEventTriggered', function(name, args)
    if name ~= 'CEventNetworkEntityDamage' then return end

    local damagedEntity, shooterEntity, damageHash

    if GetGameBuildNumber() >= 2189 then
        damagedEntity = args[1]
        shooterEntity = args[2]
        damageHash    = args[7]
    else
        damagedEntity = args[1]
        shooterEntity = args[2]
        damageHash    = args[5]
    end

    ProcessHit(damagedEntity, shooterEntity, damageHash)
end)

-- Clean up rate limit table for dead/despawned entities
Citizen.CreateThread(function()
    while true do
        Wait(5000)
        for entity in pairs(TimeBetweenHits) do
            if not DoesEntityExist(entity) or IsEntityDead(entity) then
                TimeBetweenHits[entity] = nil
            end
        end
    end
end)
