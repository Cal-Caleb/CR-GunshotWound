---@diagnostic disable: undefined-doc-name


---Get the Attack Angle between 2 Entities
---@param damagedEntity Entity
---@param impactCoords vector3
---@return number AngleOfAttack
local function GetAngleOfAttack(damagedEntity, impactCoords)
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
function NewHit(damagedEntity, perpetratorEntity, damageHash, ImpactCoords)
    -- Verify Damage Hash
    if damageHash == 0 or damageHash == nil then
        error("Corrupted Weapon Hash Utilized.") end

    -- Verify damagedEntity
    if not DoesEntityExist(damagedEntity) then warn("Entity doesn't exist.") return end

    local isDamagedEntityValid = GetIsDamagedEntityValid(damagedEntity)

    if not isDamagedEntityValid then
        warn("Ped belongs to another player, or isn't a ped.")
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
        error("Bone " .. hitBone .. " is unknown to the Bones Dataset") end
    if BoneGroups[Bones[hitBone].BoneGroup] == nil then
        error("Bone Group " .. Bones[hitBone].BoneGroup .. " is unknown to the BoneGroups Dataset") end

    -- Setup Hit Data --
    local hitData = {
        -- General Data
        Entity = damagedEntity,
        Shooter = perpetratorEntity,
        Distance = GetDistanceBetweenEntities(perpetratorEntity, damagedEntity),
        LocalHitCoords = nil,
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
        error("Damage Data for Hash " .. damageHash .. " does not exist.") end
    if hitData.BoneData == nil then
        error("Bone Data for Hash " .. hitBone .. " does not exist.") end

    -- Get and Verify Impact Coords
    if ImpactCoords == nil then
        local impactFound, impactCoords = GetPedLastWeaponImpactCoord(perpetratorEntity)

        if Damages[damageHash].Flags.HasImpact then
            if impactFound then
                hitData.LocalHitCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, impactCoords[1], impactCoords[2], impactCoords[3])

                Citizen.CreateThread(function()
                    local weaponEntity = GetCurrentPedWeaponEntityIndex(perpetratorEntity)
                    local a = GetWorldPositionOfEntityBone(weaponEntity, GetEntityBoneIndexByName(weaponEntity, "gun_muzzle"))
                    local b = impactCoords
                    while true do
                        Wait(0)
                        DrawLine(a[1], a[2], a[3], b[1], b[2], b[3], 255, 255, 255, 255)
                    end
                end)
                --hitData.AngelOfAttack = GetAngleOfAttack(damagedEntity, impactCoords)
            else
                warn("Unable to find impact coords for this hit.")
                return
            end
        end
    else
        hitData.LocalHitCoords = ImpactCoords

        Citizen.CreateThread(function()
            local weaponEntity = GetCurrentPedWeaponEntityIndex(perpetratorEntity)
            local a = GetWorldPositionOfEntityBone(weaponEntity, GetEntityBoneIndexByName(weaponEntity, "gun_muzzle"))
            local b = ImpactCoords
            while true do
                Wait(0)
                DrawLine(a[1], a[2], a[3], b[1], b[2], b[3], 255, 0, 0, 255)
            end
        end)
    end

    -- Get Wound Data
    hitData.WoundData = Wounds[hitData.DamageData.Wound]

    -- Sent Hit to Handler
    InitWoundHandler(hitData)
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

local DelayedShooters = {}
AddEventHandler('CEventGunShot', function(_, shooter, _)
    if GetGameTimer() > (DelayedShooters[shooter] or 0) then
        local found, impactCoords = GetPedLastWeaponImpactCoord(shooter)

        if found == 1 then
            local weaponEntity = GetCurrentPedWeaponEntityIndex(shooter)
            local shooterCoords = GetWorldPositionOfEntityBone(weaponEntity, GetEntityBoneIndexByName(weaponEntity, "gun_muzzle"))
            local _, weapon = GetCurrentPedWeapon(shooter)

            DelayedShooters[shooter] = GetGameTimer() + GetWeaponTimeBetweenShots(weapon)

            local rayCastId = StartShapeTestLosProbe(shooterCoords[1], shooterCoords[2], shooterCoords[3],
                impactCoords[1], impactCoords[2], impactCoords[3],
                8, shooter, 0)
            local status, hit, _, _, entityHit

            repeat
                Wait(0)
                status, hit, _, _, entityHit = GetShapeTestResult(rayCastId)
            until status == 0 or status == 2

            if hit == 1 and entityHit ~= 0 and IsEntityDead(entityHit) then
                NewHit(entityHit, shooter, weapon, impactCoords)
            end
        end
    end
end)