local function CalculateDamageAmount(woundData, boneGroup, armorMulti, ammoData, firingDistance)
    local damage = woundData.Amounts[boneGroup]

    if armorMulti ~= 1.0 then
        damage = damage / armorMulti
    end

    if woundData.Falloff then
        SLog("Damage before Falloff: " .. damage)
        damage = damage - ((firingDistance / woundData.Falloff) * damage)
        SLog("Damage after Falloff: " .. damage)
    end

    if ammoData ~= nil and ammoData.DamageMultiplier ~= nil then
        damage = damage * ammoData.DamageMultiplier
    end

    SLog("Damage Amount: " .. damage)

    return damage + 1
end

function DoDamageToPed(ped, woundData, armorData, boneGroup, woundName, ammoData, armorActive, firingDistance)
    local armorMulti = IsArmorActive(armorData, boneGroup, woundName)
    local damageAmount = math.floor(CalculateDamageAmount(woundData, boneGroup, armorMulti, ammoData, firingDistance))

    SLog("Damage Amount being Applied: " .. damageAmount)

    if armorActive then
        ApplyDamageToPed(ped, damageAmount, true)
    else
        ApplyDamageToPed(ped, damageAmount, false)
    end
end
