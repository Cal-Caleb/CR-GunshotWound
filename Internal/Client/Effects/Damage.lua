local function CalculateDamageAmount(woundData, boneGroup, armorMulti, ammoData, firingDistance)
    local damage = woundData.Amounts[boneGroup]

    if armorMulti ~= 1.0 then
        damage = damage / armorMulti
    end

    if woundData.Falloff then
        --print("Damage before Falloff: " .. damage)
        damage = damage - ((firingDistance / woundData.Falloff) * damage)
        --print("Damage after Falloff: " .. damage)
    end

    if ammoData ~= nil and ammoData.DamageMultiplier ~= nil then
        damage = damage * ammoData.DamageMultiplier
    end

    --print("Damage Amount: " .. damage)

    return damage + 1
end

function DoDamageToPed(ped, woundData, armorData, boneGroup, woundName, ammoData, armorActive, firingDistance, hitData)
	local armorForDamage
	
	if type(armorActive) == "table" then
		armorForDamage = armorActive[1]
	else
		armorForDamage = 1.0
	end
	
    local damageAmount = math.floor(CalculateDamageAmount(woundData, boneGroup, armorForDamage, ammoData, firingDistance))

    print("Damage Amount being Applied: " .. damageAmount, armorForDamage, armorForDamage ~= 1.0)

    if armorForDamage ~= 1.0 then
        ApplyDamageToPed(ped, damageAmount, true)
		
		if GetPedArmour(ped) <= 0 then
			InitWoundHandler(hitData)
		end
    else
        ApplyDamageToPed(ped, damageAmount, false)
    end
end
