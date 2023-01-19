local __logh = "Effect-Damage"

local function CalculateDamageAmount(wepData, boneGroup, distance, armorData, armorActive)
    local weaponDamage = wepData.Damage.Damages[boneGroup]

    -- ARMOR --
    if armorActive == true and boneGroup == 0 then
        local Multiplier = 1.0

        if armorData.DamageMultiplier ~= nil then Multiplier = armorData.DamageMultiplier end

        weaponDamage = weaponDamage * Multiplier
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

    Log:hm("Amount: " .. damageAfterFalloff + 1, __logh, 3)

    return damageAfterFalloff + 1
end

function DoDamageToPed(ped, wepData, boneData, distance, armorData, armorActive, HitId)
    local damageAmount = math.floor(CalculateDamageAmount(wepData, boneData.BoneTable.BoneGroup, distance, armorData, armorActive))

    if armorActive == true then
        ApplyDamageToPed(ped, damageAmount, true)
    else
        ApplyDamageToPed(ped, damageAmount, false)
    end
end