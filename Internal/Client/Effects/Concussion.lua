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
    local concussionWoundData = hitData.WoundData.EffectSettings.Concussion

    if concussionWoundData and concussionWoundData.Enabled and (not EFTCFG_CONCUSSION.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, concussionWoundData.Odds) == 1 then
        return true
    end

    return false
end

local function onStart(ped, hitData, effectStorage)
    local anim = 'move_m@injured'

    RequestAnimSet(anim)

    repeat
        Wait(0)
    until (HasAnimSetLoaded(anim))

    SetPedMovementClipset(ped, anim, 1.0)

    if ped == PlayerPedId() then
        ShakeGameplayCam('DRUNK_SHAKE', 0.45)
    end

    effectStorage.endTime = GetGameTimer() + getDuration(hitData)

    return effectStorage
end

local function perFrame(ped, hitData, effectStorage)
    local odds = math.random(1, 30)

    if odds == 1 then
        SetPedToRagdoll(ped, 10000, 10000, 0, false, false, false)
    end

    return effectStorage
end

local function onEnd(ped, hitData, effectStorage)
    ResetPedMovementClipset(ped, 0.0)

    if ped == PlayerPedId then
        StopGameplayCamShaking(false)
    end

    return effectStorage
end

local function endConditions(ped, hitData, effectStorage)
    if not DoesEntityExist(ped) then
        return "Entity no longer exists"
    end

    if IsEntityDead(ped) then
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
