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

    local config_Damage = Damages[damageHash]
    local config_Bone = Bones[boneHit]
    local config_Armor = BuildArmorDataFromEntity(damagedEntity) -- todo: create this

    EnsureWoundedEntity(damagedEntity)
    NewEntityWound(damagedEntity, {
        Damage = config_Damage,
        Bone = config_Bone,
        Armor = config_Armor,

        Distance = distance,
        LHitCoords = localizedHitCoords,
        TimeHit = hitTime
    })
end
