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

    local damagedEntityCoords, damagerEntityCoords = GetEntityCoords(damagedEntity), GetEntityCoords(damagerEntity)
    local _, boneHit = GetPedLastDamageBone(damagedEntity)
    local distance = #(damagedEntityCoords - damagerEntityCoords)
    local hitTime = GetGameTimer()
    local _, hitCoords = GetPedLastWeaponImpactCoord(damagerEntity)
    local localizedHitCoords = GetOffsetFromEntityGivenWorldCoords(damagedEntity, hitCoords[1], hitCoords[2],
        hitCoords[3])

    local config_Damage = DamageDataset[damageHash]
    local config_Bone = BoneDataset[boneHit]
    local config_Armor = Utils.BuildArmorData(damagedEntity)
    local config_Ammo = Utils.BuildAmmoData(config_Damage, damagerEntity, damageHash)

    CEffect.ForEach(function(effectName, effectData)
        local entityData = CEntity.GetData(damagedEntity)
        local triggered, effectEntityData = effectData.Start(damagedEntity, entityData, {
            Wounds = config_Damage, -- Need to update this to be based on the wounds defined in Damages
            Bone = config_Bone,
            Ammo = config_Ammo,
            Armor = config_Armor,
            -- Primary metadata below
            hitBoneId = boneHit,
            timeHit = hitTime,
            localizedHitCoords = localizedHitCoords,
            distance = distance,
            damagedEntityCoords = damagedEntityCoords,
            damagerEntityCoords = damagerEntityCoords,
            damagerEntity = damagerEntity
        })

        if triggered then
            CEntity.AddEffectData(damagedEntity, effectName, effectEntityData)
            CEntity.AddEffectActive(damagedEntity, effectName)
        end
    end)
end
