local function CalculateDamageAmount(woundData, boneData, armorData, boneGroup)
    local baseDamage = woundData.Amounts[boneGroup]

    if armorData and armorData[boneGroup].Protected then
        baseDamage = baseDamage * armorData[boneGroup].Multiplier
    end

    -- DISTANCE FALLOFF --
    local damageAfterFalloff = weaponDamage
    if wepData.Damage.DamageFalloffMulti ~= nil then
        -- MAKE SURE DISTNACE IS 1 OR ABOVE --
        if distance < 1.0 then
            distance = 1.0
        end
        damageAfterFalloff = weaponDamage / (distance * wepData.Damage.DamageFalloffMulti)
    end

    return damageAfterFalloff + 1
end

function DoDamageToPed(ped, woundData, boneData, armorData, boneGroup)
    local damageAmount = math.floor(CalculateDamageAmount(wepData, boneData.BoneTable.BoneGroup, distance, armorData, armorActive))

    if armorData then
        ApplyDamageToPed(ped, damageAmount, true)
    else
        ApplyDamageToPed(ped, damageAmount, false)
    end
end