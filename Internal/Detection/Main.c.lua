---@diagnostic disable: undefined-doc-name


---Get the Attack Angle between 2 Entities
---@param damagedEntity Entity
---@param perpetratorEntity Entity
---@param impactCoords vector3
---@param localizedHitCoords vector3
---@return number AngleOfAttack
local function GetAngleOfAttack(damagedEntity, perpetratorEntity, impactCoords, localizedHitCoords)
    local damagedEntityPos = GetEntityCoords(damagedEntity)
    local attackVector = math.normalize(impactCoords - damagedEntityPos)

    local forwardVector = GetEntityForwardVector(damagedEntity)
    local angleOfAttack = math.dot(attackVector, forwardVector)

    return angleOfAttack
end

---Gets the Distance between 2 entities using vector math.
---@param p1 Entity Entity #1
---@param p2 Entity Entity #2
---@return integer distance
local function GetDistanceBetweenEntities(p1, p2)

    local coords1 = GetEntityCoords(p1)
    local coords2 = GetEntityCoords(p2)
    local distance = #(coords1 - coords2)

    return distance
end

---Returns if the entity is a valid perpetrator
---@param p1 Entity Entity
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
---@param damagedEntity Entity Entity that was damaged
---@param perpetratorEntity Entity Entity that caused the damage
---@param damageHash integer Damage Hash that was used
function NewHit(damagedEntity, perpetratorEntity, damageHash)
    -- Verify Damage Hash
    if damageHash == 0 or damageHash == nil then
        error("Corrupted Weapon Hash Utilized.") end

    -- Verify damagedEntity
    if not DoesEntityExist(damagedEntity) then warn("Entity doesn't exist.") return end

    local isDamagedEntityValid = GetIsDamagedEntityValid(damagedEntity)

    if not isDamagedEntityValid then
        warn("Ped belongs to another player.")
        return
    end

    -- Verify perpetratorEntity
    if not DoesEntityExist(perpetratorEntity) or IsEntityDead(perpetratorEntity) then
        warn("Entity doesn't exist or is dead.")
        return
    end

    -- Check State Bags --
    if not Entity(damagedEntity).state.GSW then
        -- Statebag Service
    end

    -- Get Hit Bone
    local _, hitBone = GetPedLastDamageBone(damagedEntity)

    -- Setup Hit Data --
    local hitData = {
        -- General Data
        Entity = damagedEntity,
        Distance = GetDistanceBetweenEntities(perpetratorEntity, damagedEntity),
        LocalHitCoords = nil,
        AngelOfAttack = nil,
        TimeOfHit = GetGameTimer(),

        -- Data Sets
        DamageData = Damages[damageHash],
        WoundData = nil,
        BoneData = nil,
        ArmorData = nil,
    }

    -- Check Datasets arent Nil --
    if hitData.DamageData == nil then
        error("Damage Data for Hash " .. damageHash .. " does not exist.")
    end
    if hitData.BoneData == nil then
        error("Bone Data for Hash " .. hitBone .. " does not exist.")
    end

    -- Get and Verify Impact Coords
    local impactFound, impactCoords = GetPedLastWeaponImpactCoord(perpetratorEntity)

    if Damages[damageHash].Flags.HasImpact then
        if impactFound then
            hitData.LocalHitCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, impactCoords[1], impactCoords[2], impactCoords[3])
            hitData.AngelOfAttack = GetAngleOfAttack(damagedEntity, perpetratorEntity, impactCoords, hitData.LocalHitCoords)
        else
            warn("Unable to find impact coords for this hit. Defaulting to (0.0, 0.0, -0.06)")
            hitData.LocalHitCoords = vector3(0.0, 0.0, -0.06)
        end
    end

    -- Get Wound Data
    hitData.WoundData = Wounds[hitData.DamageData.Wound]

    -- Sent Hit to Handler
    InitHandler(hitData)
end

AddEventHandler('gameEventTriggered', function (name, args)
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