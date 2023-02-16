local function CalculateDamageAmount(woundData, armorData, boneGroup, woundName, armorActive)
    local damage

    if woundData.Amounts[boneGroup] then damage = woundData.Amounts[boneGroup] end
    print("Base Damage Amount: " .. damage)
    if armorActive ~= 1.0 then
        damage = damage / armorActive
    end
    print("Armor Damage Amount: " .. damage)
    if woundData.Falloff then
        -- todo
    end

    return damage + 1
end

function DoDamageToPed(ped, woundData, armorData, boneGroup, woundName)
    local armorActive = IsArmorActive(armorData, boneGroup, woundName)
    local damageAmount = math.floor(CalculateDamageAmount(woundData, armorData, boneGroup, woundName, armorActive))

    if armorActive ~= 1.0 then
        ApplyDamageToPed(ped, damageAmount, true)
    else
        ApplyDamageToPed(ped, damageAmount, false)
    end

    print("Applied Damage Amount: " .. damageAmount)
end