---Gets the Distance between 2 entities using vector math.
---@param entity1 number
---@param entity2 number
---@return integer distance
local function GetDistanceBetweenEntities(entity1, entity2)
    return #(GetEntityCoords(entity1) - GetEntityCoords(entity2))
end

---Returns if the entity is a valid perpetrator
---@param damagedEntity number Entity
---@return boolean valid
local function IsDamagedEntityValid(damagedEntity)
    local isAPlayer = IsPedAPlayer(damagedEntity)
    local playerPed = PlayerPedId()

    -- ped guard clause
    if not IsEntityAPed(damagedEntity) then
        warn("Damaged entity is not a ped.")
        return false
    end

    -- Check if its a player, and if it is, than it is the current player
    if isAPlayer == 1 then
        if damagedEntity == playerPed then
            return true
        else
            warn("Damaged entity is a player, other than client.")
            return false
        end
    end

    -- Check that the entity is owned by the player
    if NetworkGetEntityOwner(damagedEntity) == PlayerId() then
        return true
    else
        warn("Damaged entity is owned by another client.")
        return false
    end
end

---Starts Handling Process for a New Hit
---@param damagedEntity number Entity that was damaged
---@param perpetratorEntity number Entity that caused the damage
---@param damageHash integer Damage Hash that was used
local function newHitDetected(damagedEntity, perpetratorEntity, damageHash, ImpactCoords)
    -- Verify Damage Hash
    if damageHash == 0 or damageHash == nil then
        error("Corrupted Weapon Hash Utilized.")
    end

    -- Verify damagedEntity
    if not DoesEntityExist(damagedEntity) then
        warn("Entity doesn't exist.")
        return
    end

    if not IsDamagedEntityValid(damagedEntity) then
        return
    end

    -- Verify perpetratorEntity
    if not DoesEntityExist(perpetratorEntity) or IsEntityDead(perpetratorEntity) then
        warn("Shooter Entity doesn't exist or is dead.")
        return
    end

    -- Get Hit Bone
    local _, hitBone = GetPedLastDamageBone(damagedEntity)

    -- Explict Bone Data check to avoid errors
    if Bones[hitBone] == nil then
        error("Bone " .. hitBone .. " is unknown to the Bones Dataset")
    end
    if BoneGroups[Bones[hitBone].BoneGroup] == nil then
        error("Bone Group " .. Bones[hitBone].BoneGroup .. " is unknown to the BoneGroups Dataset")
    end

    -- Setup Hit Data --
    local hitData = {
        -- General Data
        Entity = damagedEntity,
        Shooter = perpetratorEntity,
        Distance = GetDistanceBetweenEntities(perpetratorEntity, damagedEntity),
        LocalHitCoords = nil,
        DamageHash = damageHash,
        TimeOfHit = GetGameTimer(),

        -- Data Sets
        DamageData = Damages[damageHash],
        WoundData = nil,
        BoneGroup = Bones[hitBone].BoneGroup,
        BoneData = BoneGroups[Bones[hitBone].BoneGroup],
        ArmorData = GetArmorData(damagedEntity),
        ArmorActive = false
    }
    -- Things that need to be set after the fact, due to internal dependency.
    hitData.ArmorActive = IsArmorActive(hitData.ArmorData, hitData.BoneGroup, hitData.DamageData.Wound) ~= 1.0

    -- Check Datasets arent Nil --
    if hitData.DamageData == nil then
        error("Damage Data for Hash " .. damageHash .. " does not exist.")
    end
    if hitData.BoneData == nil then
        error("Bone Data for Hash " .. hitBone .. " does not exist.")
    end

    -- Get and Verify Impact Coords
    if ImpactCoords == nil then
        local impactFound, impactCoords = GetPedLastWeaponImpactCoord(perpetratorEntity)

        if Damages[damageHash].Flags.HasImpact then
            if impactFound then
                hitData.LocalHitCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, impactCoords[1],
                    impactCoords[2], impactCoords[3])
            else
                warn("Unable to find impact coords for this hit.")
                hitData.LocalHitCoords = vector3(0.0, 0.0, 0.0)
            end
        end
    else
        hitData.LocalHitCoords = ImpactCoords
    end

    -- Get Wound Data
    hitData.WoundData = Wounds[hitData.DamageData.Wound]

    -- Verify Wound Data
    if hitData.WoundData == nil then
        error("Invalid Damage Group: " .. hitData.DamageData.Wound)
    end

    -- Log Marker
    SLog("")
    SLog("---------- NEW HIT ON ENTITY " .. damagedEntity .. " ----------")

    -- Sent Hit to Handler
    InitWoundHandler(hitData)
end

AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local damagedEntity
        local shooterPed
        local damageHash

        if GetGameBuildNumber() >= 2189 then
            damagedEntity = args[1]
            shooterPed = args[2]
            damageHash = args[7]
        else
            damagedEntity = args[1]
            shooterPed = args[2]
            damageHash = args[5]
        end

        newHitDetected(damagedEntity, shooterPed, damageHash)
    end
end)

-- TODO: Death Detection, or just general all new detection system
