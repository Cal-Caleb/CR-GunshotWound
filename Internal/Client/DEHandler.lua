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

    local config_Damage = DATASET.Damages[damageHash]
    local config_Ammo
    local config_Bone = DATASET.Bones[boneHit]
    local config_Armor

    EnsureWoundedEntity(damagedEntity)
    NewEntityWound(damagedEntity, {
        Damage = config_Damage,
        BoneId = boneHit,
        Bone = config_Bone,
        Ammo = config_Ammo,
        Armor = config_Armor,

        Distance = distance,
        LHitCoords = localizedHitCoords,
        TimeHit = hitTime
    })
end
