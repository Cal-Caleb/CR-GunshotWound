--[[
    Helper Functions
    Armor lookups, ammo data, ped utilities, and visual helpers.
    Works for ALL entity types (players, AI humans, AI animals).
]]

-- Side name to index mapping
local SIDE_NAMES = { "front", "right", "back", "left" }

--- Get all armor data for an entity based on appearance
---@param entity number Ped handle
---@return table armorData Protection table indexed by [boneGroup][woundName]
function GSW.GetArmorData(entity)
    local result = {}
    if not ArmorMap or not ArmorGroups then return result end

    local entityModel = GetEntityModel(entity)
    local isFreemode = (entityModel == `mp_m_freemode_01` or entityModel == `mp_f_freemode_01`)
    local isMale = (entityModel ~= `mp_f_freemode_01`)
    local anyArmor = false

    -- Check drawable-based armor (freemode only)
    if isFreemode and ArmorMap.drawables then
        for compId, compData in pairs(ArmorMap.drawables) do
            local drawableId = GetPedDrawableVariation(entity, tonumber(compId) or 0)
            local genderData = isMale and compData.male or compData.female
            if genderData then
                local groupId = genderData[drawableId]
                if groupId and ArmorGroups[groupId] then
                    GSW._MergeArmorProtection(result, ArmorGroups[groupId])
                    anyArmor = true
                end
            end
        end
    end

    -- Check prop-based armor (freemode only)
    if isFreemode and ArmorMap.props then
        for propId, propData in pairs(ArmorMap.props) do
            local propIdx = GetPedPropIndex(entity, tonumber(propId) or 0)
            local genderData = isMale and propData.male or propData.female
            if genderData then
                local groupId = genderData[propIdx]
                if groupId and ArmorGroups[groupId] then
                    GSW._MergeArmorProtection(result, ArmorGroups[groupId])
                    anyArmor = true
                end
            end
        end
    end

    -- Check ped model-based armor
    if ArmorMap.peds then
        local pedArmor = ArmorMap.peds[entityModel]
        if pedArmor and ArmorGroups[pedArmor] then
            GSW._MergeArmorProtection(result, ArmorGroups[pedArmor])
            anyArmor = true
        end
    end

    -- Fallback: concealed armor if ped has GTA armor value but no visible armor
    if not anyArmor and GetPedArmour(entity) > 0 then
        local defaultGroup = ArmorMap.concealed_default
        if defaultGroup and ArmorGroups[defaultGroup] then
            GSW._MergeArmorProtection(result, ArmorGroups[defaultGroup])
        end
    end

    return result
end

--- Merge armor group protection into result table (best protection wins)
function GSW._MergeArmorProtection(result, armorGroup)
    local protects = armorGroup.protects
    if not protects then return end

    for boneGroup, wounds in pairs(protects) do
        result[boneGroup] = result[boneGroup] or {}
        for woundName, values in pairs(wounds) do
            if type(values) == "table" then
                local dmgMulti = values[1] or values.damage_multi or 1.0
                local fragChance = values[2] or values.fragment_chance or 0
                if not result[boneGroup][woundName] or dmgMulti > (result[boneGroup][woundName][1] or 0) then
                    result[boneGroup][woundName] = { dmgMulti, fragChance }
                end
            end
        end
    end
end

--- Check if armor protects against a specific wound at a bone group
---@param entity number Ped handle
---@param armorData table From GetArmorData()
---@param boneGroup number Body zone index
---@param woundName string Wound type name
---@return table|false Returns {damageMulti, fragChance} or false
function GSW.IsArmorActive(entity, armorData, boneGroup, woundName)
    if armorData and armorData[boneGroup] and armorData[boneGroup][woundName] then
        if GetPedArmour(entity) > 0 then
            return armorData[boneGroup][woundName]
        end
    end
    return false
end

--- Get special ammo data for a shooter's current weapon
---@param shooter number Entity handle of the shooter
---@param weaponHash number Weapon hash
---@return table|nil Ammo data or nil
function GSW.GetAmmoData(shooter, weaponHash)
    if not Ammos then return nil end
    local ammoType = GetPedAmmoTypeFromWeapon(shooter, weaponHash)
    return Ammos[ammoType]
end

--- Determine the side of impact (0=front, 1=right, 2=back, 3=left)
---@param localShooterCoords vector3 Shooter position in entity local space
---@return integer side 0-3
function GSW.GetImpactSide(localShooterCoords)
    if not localShooterCoords then return 0 end

    local x = localShooterCoords.x or 0
    local y = localShooterCoords.y or 0

    -- Y positive = front, Y negative = back
    -- X positive = right, X negative = left
    local absX = math.abs(x)
    local absY = math.abs(y)

    if absY >= absX then
        return y >= 0 and 0 or 2  -- front or back
    else
        return x >= 0 and 1 or 3  -- right or left
    end
end

--- Get side name string from index
---@param sideIndex integer 0-3
---@return string
function GSW.GetSideName(sideIndex)
    return SIDE_NAMES[(sideIndex or 0) + 1] or "front"
end

--- Calculate penetration level from weapon force vs tissue density
---@param penetratingForce number Weapon penetrating force (0-10)
---@param projectileDensity number Tissue resistance (0.0-1.0)
---@return integer penLevel 0-4
function GSW.CalculatePenetrationLevel(penetratingForce, projectileDensity)
    if not penetratingForce or penetratingForce <= 0 then return 0 end

    local ratio = penetratingForce / (projectileDensity * 10 + 1)

    if ratio < 0.3 then return 0 end     -- No penetration
    if ratio < 0.6 then return 1 end     -- Graze
    if ratio < 1.2 then return 2 end     -- Soft tissue
    if ratio < 2.0 then return 3 end     -- Through bone
    return 4                              -- Over-penetration
end

--- Get the nearest ped to an entity (works for players and AI)
---@param referenceEntity number Entity to search from
---@param shouldBeDead? boolean Only return dead peds
---@param maxDistance? number Override default distance
---@return number|nil nearestPed
function GSW.GetNearestPed(referenceEntity, shouldBeDead, maxDistance)
    local pCoords = GetEntityCoords(referenceEntity)
    local minDist = maxDistance or Config.System.ped_interaction_distance or 2.0
    local nearestPed = nil

    for _, ped in pairs(GetGamePool('CPed')) do
        if ped ~= referenceEntity then
            local isDead = IsEntityDead(ped)
            if (shouldBeDead and isDead) or (not shouldBeDead) then
                local dist = #(pCoords - GetEntityCoords(ped))
                if dist < minDist then
                    minDist = dist
                    nearestPed = ped
                end
            end
        end
    end

    return nearestPed
end

--- Check if an entity is a valid target for the wound system
--- Works for players, AI humans, and AI animals
---@param entity number
---@return boolean
function GSW.IsValidWoundTarget(entity)
    if not DoesEntityExist(entity) then return false end
    if not IsEntityAPed(entity) then return false end
    return true
end

--- Check if the local client owns/controls this entity
---@param entity number
---@return boolean
function GSW.IsEntityOwnedLocally(entity)
    if IsPedAPlayer(entity) then
        return entity == PlayerPedId()
    end
    return NetworkGetEntityOwner(entity) == PlayerId()
end

--- Make a ped persistent (won't despawn)
---@param ped number
function GSW.SetPedPersistent(ped)
    local netId = NetworkGetNetworkIdFromEntity(ped)
    if netId and netId ~= 0 then
        SetNetworkIdExistsOnAllMachines(netId, true)
        SetNetworkIdCanMigrate(netId, true)
        SetEntityAsMissionEntity(ped, true, true)
        TriggerServerEvent("GSW:EntityPersistent", netId)
    end
end

-- Body zone display names
GSW.ZoneNames = {
    [0] = "Head",
    [1] = "Neck",
    [2] = "Upper Chest",
    [3] = "Abdomen",
    [4] = "Upper Arm",
    [5] = "Forearm",
    [6] = "Hand",
    [7] = "Thigh",
    [8] = "Lower Leg",
    [9] = "Foot",
}
