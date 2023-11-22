local function getDuration(hitData)
    if hitData == nil then return end

    local times = hitData.WoundData.EffectSettings.Concussion.Times[hitData.BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

local function onStart(ped)
    local anim = 'move_m@injured'
    RequestAnimSet(anim)
    repeat
        Wait(0)
    until (HasAnimSetLoaded(anim))
    SetPedMovementClipset(ped, anim, 1.0)

    if ped == PlayerPedId() then
        ShakeGameplayCam('DRUNK_SHAKE', 0.45)
    end
end

local function perFrame(ped)
    local odds = math.random(1, 30)
    if odds == 1 then
        SetPedToRagdoll(ped, 10000, 10000, 0, false, false, false)
    end
end

local function onEnd(ped)
    ResetPedMovementClipset(ped, 0.0)

    if ped == PlayerPedId then
        StopGameplayCamShaking(false)
    end
end

local function endConditions(ped)
    if not DoesEntityExist(ped) then
        return true
    end

    if IsEntityDead(ped) then
        return true
    end

    return false
end

-----------------------------------------------------------------

RegisterEffect("CONCUSSION", getDuration, EFTCFG_CONCUSSION, nil, onStart, perFrame, onEnd, endConditions,
    CFlags():set(1))
CEffects:new("Concussion", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 4))
    :setStorage({
        endTime = nil
    })
    :updateRegister()
