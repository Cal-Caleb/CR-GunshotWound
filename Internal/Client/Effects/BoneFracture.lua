if EFTCFG_BONEFRACTURE.UNIVERSAL_OFF then return end

---Get the duration of the effect
---@param hitData table
---@return integer duration in ms
local function getDuration(hitData)
    if hitData == nil then return 0 end

    local times = hitData.WoundData.EffectSettings.BoneFracture.Times[hitData.BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end
    if not hitData.BoneData.BoneFracture then return false end
    if not hitData.BoneData.BoneFracture.DisabledControls then return false end

    local boneFractureWoundData = hitData.WoundData.EffectSettings.BoneFracture

    if boneFractureWoundData and boneFractureWoundData.Enabled and math.random(1, boneFractureWoundData.Odds) == 1 and IsPedHuman(hitData.Entity) then
        return true
    end

    return false
end

---On Start for the Effect
---@param effectData table
local function onStart(effectData)
    if effectData.dataFromHit.BoneData.BoneFracture.ShouldDoInjuredWalkstyle then
        local anim = 'move_m@injured'

        RequestAnimSet(anim)

        repeat
            Wait(0)
        until (HasAnimSetLoaded(anim) and not IsPedRagdoll(effectData.entity))

        SetPedMovementClipset(effectData.entity, anim, 1.0)
    end

    local effectStorage = effectData.storage

    effectStorage.actions = effectData.dataFromHit.BoneData.BoneFracture.DisabledControls
    effectStorage.shouldAiDropWeapon = effectData.dataFromHit.BoneData.BoneFracture.ShouldAIDropWeapon
    effectStorage.endTime = GetGameTimer() + getDuration(effectData.dataFromHit)

    return effectStorage
end

---Per Frame Function for the Effect
---@param effectData table
local function perFrame(effectData)
    if not effectData.dataFromHit.BoneData.BoneFracture then return end

    if effectData.isPlayer then
        local actions = effectData.storage.disabledControls

        for _, v in pairs(actions) do
            DisableControlAction(0, v, true)
        end
    else
        if effectData.storage.shouldAiDropWeapon then
            SetCurrentPedWeapon(effectData.entity, `WEAPON_UNARMED`, true)
        end
    end
end

---End Conditions Function for the Effect
---@param effectData table
local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    return false
end

CEffects:new("BoneFracture", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 8))
    :setStorage({
        endTime = nil
    })
    :updateRegister()
