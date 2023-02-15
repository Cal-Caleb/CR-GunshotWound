local __config = Config.Effects.Concussion
local __logh = "Effect-Concussion"

local function CalculateConcussionTime(wepData)
    local w_Time = math.random(wepData.Concussion.Times.MinimumTime, wepData.Concussion.Times.MaximumTime) * 1000

    Log:hm("Duration: " .. w_Time, __logh, 3)

    return w_Time
end

function DoConcussionToPed(p1, p2, HitId)
    local wepData = p2
    local ConcussionTime = CalculateConcussionTime(wepData)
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
            SetPedToRagdoll(Vars.ped, 1000, 1000, 0, 0, 0, 0)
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
    __config.RThreadDelay, "Effect-Concussion", {p1, 3, HitId})
end
-----------------------------------------------------------------