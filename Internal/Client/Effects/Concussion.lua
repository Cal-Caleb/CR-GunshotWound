if EFTCFG_CONCUSSION.UNIVERSAL_OFF then return end

---Get the duration of the effect
---@param hitData table
---@return integer duration in ms
local function getDuration(hitData)
    if hitData == nil then return 0 end

    local times = hitData.WoundData.EffectSettings.Concussion.Times[hitData.BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local concussionWoundData = hitData.WoundData.EffectSettings.Concussion

    if concussionWoundData and concussionWoundData.Enabled and (not EFTCFG_CONCUSSION.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, concussionWoundData.Odds) == 1 then
        return true
    end

    return false
end

local function onStart(effectData)
    local anim = 'move_m@injured'

    RequestAnimSet(anim)

    repeat
        Wait(0)
    until (HasAnimSetLoaded(anim))

    SetPedMovementClipset(effectData.entity, anim, 1.0)

    if effectData.isPlayer then
        ShakeGameplayCam('DRUNK_SHAKE', 0.45)
    end

    effectData.storage.endTime = GetGameTimer() + getDuration(effectData.dataFromHit)

    return effectData.storage
end

local function perFrame(effectData)
    local odds = math.random(1, 30000)

    if odds == 1 then
        SetPedToRagdoll(effectData.entity, 10000, 10000, 0, false, false, false)
    end
end

local function onEnd(effectData)
    ResetPedMovementClipset(effectData.entity, 0.0)

    if effectData.isPlayer then
        StopGameplayCamShaking(false)
    end
end

local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    return false
end

-----------------------------------------------------------------

CEffects:new("Concussion", startConditions, perFrame)
    :setOnStart(onStart)
    :setOnEnd(onEnd)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 8))
    :setStorage({
        endTime = nil
    })
    :updateRegister()
