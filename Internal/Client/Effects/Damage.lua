---Calculate the Damage Amount
---@param woundData table
---@param boneGroup number
---@param armorMulti number|boolean
---@param ammoData table
---@param firingDistance number
---@return number damage
local function calculateDamageAmount(woundData, boneGroup, armorMulti, ammoData, firingDistance)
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

---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local damageWoundData = hitData.WoundData.EffectSettings.Damage

    if damageWoundData and damageWoundData.Enabled and math.random(1, damageWoundData.Odds) == 1 then
        return true
    end

    return false
end

---Damage call (or per-frame in reference)
---@param effectData table
local function damageCall(effectData)
    local hitData = effectData.dataFromHit
    local armorMulti = IsArmorActive(hitData.ArmorData, hitData.BoneGroup, hitData.DamageData.Wound)
    local damageAmount = math.floor(calculateDamageAmount(hitData.WoundData.EffectSettings.Damage, hitData.BoneGroup,
        armorMulti,
        hitData.AmmoData, hitData.Distance))

    SLog("Damage Amount being Applied: " .. damageAmount)

    if hitData.ArmorActive then
        ApplyDamageToPed(effectData.entity, damageAmount, true)
    else
        ApplyDamageToPed(effectData.entity, damageAmount, false)
    end
end

CEffects:new("Damage", startConditions, damageCall)
    :setFlags(CFlags:new():setOn(4))
    :updateRegister()
