AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local damagedEntity = args[1]
        local shooterPed = args[2]
        local damageHash = args[7]

        NewDamageEvent(damagedEntity, shooterPed, damageHash)
    end
end)

-- TODO: Death Detection, or just general all new detection system

local function validateDamageEvent(damagedEntity, damagerEntity, damageHash)
    if damageHash == nil or damageHash == 0 then
        return false
    end

    if not DoesEntityExist(damagedEntity) or not DoesEntityExist(damagerEntity) then
        return false
    end

    if not IsEntityAPed(damagedEntity) then
        return false
    end

    if NetworkGetEntityOwner(damagedEntity) ~= PlayerId() then
        return false
    end

    return true
end

function NewDamageEvent(damagedEntity, damagerEntity, damageHash)
    if not validateDamageEvent(damagedEntity, damagerEntity, damageHash) then
        return
    end

    local _, boneHit = GetPedLastDamageBone(damagedEntity)
    local distance = #(GetEntityCoords(damagedEntity) - GetEntityCoords(damagerEntity))
    local hitTime = GetGameTimer()
    local _, hitCoords = GetPedLastWeaponImpactCoord(damagerEntity)
    local localizedHitCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, hitCoords[1], hitCoords[2],
        hitCoords[3])

    local config_Damage = DATASET.DAMAGES[damageHash]
    local config_Bone = DATASET.BONES[boneHit]
    local config_Armor
    local config_Ammo = nil -- Is set below or left nil

    if config_Damage.Flag:isSet(128) then
        local baseAmmoType = GetPedAmmoTypeFromWeapon_2(damagerEntity, damageHash)
        local mk2AmmoType = GetPedAmmoTypeFromWeapon(damagerEntity, damageHash)

        local config_BaseAmmo = DATASET.AMMOS[baseAmmoType]

        if config_BaseAmmo ~= nil then
            local config_MK2AmmoType = config_BaseAmmo[mk2AmmoType]

            config_Ammo = config_MK2AmmoType
        end
    end

    WEntity.AddWound(damagedEntity, {
        Damage = config_Damage,
        Bone = config_Bone,
        Ammo = config_Ammo,
        Armor = config_Armor,

        __METADATA = {
            damagePassthrough = 1,
            ragdollPassthrough = 1,
            penetratingPowerMultiplier = 1,
            isArmorProtected = false,
            hitBoneId = boneHit,
            timeHit = hitTime,
            localizedHitCoords = localizedHitCoords,
            distance = distance
        }
    })
end
