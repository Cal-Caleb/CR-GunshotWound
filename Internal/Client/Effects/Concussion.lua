local function CalculateConcussionTime(WoundData, BoneGroup)
    local times = WoundData.Times[BoneGroup]
    local w_Time = math.random(times[1], times[2]) * (68 * 1000)

    return w_Time
end

function DoConcussionToPed(p1, WoundData, BoneGroup)
    local ConcussionTime = CalculateConcussionTime(WoundData, BoneGroup)
    local EndTime = GetGameTimer() + ConcussionTime

    local anim = 'move_m@injured'
    RequestAnimSet(anim)
    repeat
        Wait(0)
    until(HasAnimSetLoaded(anim))
    SetPedMovementClipset(p1, anim, 1.0)

    if p1 == PlayerPedId() then
        ShakeGameplayCam('DRUNK_SHAKE', 0.45)
    end

    CreateCRThread(function(Vars)
        local odds = math.random(1, 30)
        if odds == 1 then
            SetPedToRagdoll(Vars.ped, 10000, 10000, 0, 0, 0, 0)
        end

        if GetGameTimer() >= Vars.endTime then
            ResetPedMovementClipset(Vars.ped, 0.0)

            if Vars.ped == PlayerPedId() then StopGameplayCamShaking(false) end

            return "Max Duration Reached."
        end

        if not DoesEntityExist(Vars.ped) then
            if Vars.ped == PlayerPedId() then StopGameplayCamShaking(false) end

            return "Entity no longer exists."
        end
    end,
    {
        ped = p1,
        endTime = EndTime
    },
    5000, "Effect-Concussion", {p1, 3})
end
-----------------------------------------------------------------