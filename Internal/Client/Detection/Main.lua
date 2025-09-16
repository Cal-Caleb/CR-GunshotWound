---@diagnostic disable: undefined-doc-name

---Gets the Distance between 2 entities using vector math.
---@param p1 integer Entity #1
---@param p2 integer Entity #2
---@return integer distance
local function GetDistanceBetweenEntities(p1, p2)
    local coords1 = GetEntityCoords(p1)
    local coords2 = GetEntityCoords(p2)
    local distance = #(coords1 - coords2)

    return distance
end

---Returns if the entity is a valid perpetrator
---@param p1 integer Entity
---@return boolean valid
local function GetIsDamagedEntityValid(p1)
    local isAPlayer = IsPedAPlayer(p1)
    local playerPed = PlayerPedId()

    if isAPlayer == 1 then
        if p1 == playerPed then
            return true
        end
    else
        if NetworkGetEntityOwner(p1) == PlayerId() and p1 ~= playerPed and IsEntityAPed(p1) == 1 then
            return true
        end
    end

    return false
end

---Starts Handling Process for a New Hit
---@param damagedEntity integer Entity that was damaged
---@param perpetratorEntity integer Entity that caused the damage
---@param damageHash integer Damage Hash that was used
function NewHit(damagedEntity, perpetratorEntity, damageHash, ImpactCoords)
    -- Verify Damage Hash
    if damageHash == 0 or damageHash == nil then
        error("Corrupted Weapon Hash Utilized.")
    end

    -- Verify damagedEntity
    if not DoesEntityExist(damagedEntity) then
        warn("Entity doesn't exist.")
        return
    end

    local isDamagedEntityValid = GetIsDamagedEntityValid(damagedEntity)

    if not isDamagedEntityValid then
        warn("Ped belongs to another player, or isn't a ped.")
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
	
	local shooterCoords = GetEntityCoords(perpetratorEntity)

    -- Setup Hit Data --
    local hitData = {
        -- General Data
        Entity = damagedEntity,
        Shooter = perpetratorEntity,
        Distance = GetDistanceBetweenEntities(perpetratorEntity, damagedEntity),
        LocalHitCoords = nil,
		LocalShooterCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, shooterCoords[1],
                    shooterCoords[2], shooterCoords[3]),
        DamageHash = damageHash,
        --AngelOfAttack = nil,
        TimeOfHit = GetGameTimer(),

        -- Data Sets
        DamageData = Damages[damageHash],
        WoundData = nil,
        BoneGroup = Bones[hitBone].BoneGroup,
        BoneData = BoneGroups[Bones[hitBone].BoneGroup],
        ArmorData = GetArmorData(damagedEntity),
    }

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

        NewHit(damagedEntity, shooterPed, damageHash)
    end
end)