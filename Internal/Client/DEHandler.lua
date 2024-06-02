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
    local config_Bone = DATASET.Bones[boneHit]
    --local config_Armor = BuildArmorDataFromEntity(damagedEntity)

    --[[
        Function builds the following
        [boneId] = {
            boneData ...
            Armor = $armorData
        }
    ]]
    local BoneData = BuildBoneData(config_Bone, damagedEntity)

    --[[
        Function builds the following
        [damage] = {
            functions = ...
            arguments = ...
            metadatas = ...
        }
    ]]
    local DamageData = BuildDamageData(config_Damage, BoneData)

    --[[
        entity = {
            Original idea was to build the bones from boneData, but that would create a bunch of empty indexes
            [boneId] = {
                $boneData
                $damages
                    $armorData (inside of each damage // honestly doesnt even need to be stored, just remove whats needed from the damage)
            }
        }
    ]]

    EnsureWoundedEntity(damagedEntity)
    NewEntityWound(damagedEntity, {
        Damage = DamageData,
        BoneId = boneHit,
        Bone = config_Bone,

        Distance = distance,
        LHitCoords = localizedHitCoords,
        TimeHit = hitTime
    })
end
