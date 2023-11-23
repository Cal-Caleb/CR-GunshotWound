---Gets the ragdoll time
---@param damageData table
---@param boneGroup table
---@param armorData table
---@param woundName string
---@return number
local function calculateRagdollTime(damageData, boneGroup, armorData, woundName)
    local times = damageData.Times[boneGroup] or { 1000, 1000 }
    local time = math.random((times[1] or 1000), (times[2] or 1200))
    local armormulti = IsArmorActive_Ragdoll(armorData, boneGroup, woundName)

    return time * armormulti
end

-----------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    local ragdollWoundData = hitData.WoundData.EffectSettings.Ragdoll

    if not ragdollWoundData.Times[hitData.BoneGroup] then return false end

    if ragdollWoundData and ragdollWoundData.Enabled and (math.random(1, ragdollWoundData.Odds) == 1 or hitData.BoneData.InstaRagdoll) then
        return true
    end

    return false
end

---Ragdoll call (or per-frame in reference)
---@param ped number
---@param hitData table
---@param effectStorage table
---@return table effectStorage
local function ragdollCall(ped, hitData, effectStorage)
    local time = calculateRagdollTime(hitData.WoundData.EffectSettings.Ragdoll, hitData.BoneGroup, hitData.ArmorData,
        hitData.DamageData.Wound)
    local timeFloored = math.floor(time)

    SetPedToRagdoll(ped, timeFloored, timeFloored, 0, true, true, true)

    return effectStorage
end

CEffects:new("Ragdoll", startConditions, ragdollCall)
    :setFlags(CFlags:new():setOn(4))
    :updateRegister()
