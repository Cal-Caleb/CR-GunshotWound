local __config = Config.Effects.Blackout
local __logh = "Effect-Blackout"

local function CalculateBlackoutTime(wepData, boneGroup)
    local w_Time = wepData.Blackout.Times[boneGroup] * __config.BlackoutTimeMultiplier

    Log:hm("Duration: " .. w_Time, __logh, 3)

    return w_Time
end

function DoBlackoutToPed(p1, p2, p3, HitId)
    local EndTime = CalculateBlackoutTime(p2, p3.BoneTable.BoneGroup)

    CreateCRThread(function(Vars)
        SetPedToRagdoll(Vars.ped, 20000, 20000, 0, true, true, true)

        if Vars.ped == PlayerPedId() then
            DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
            if __config.DisableControls then
                DisableAllControlActions(0)
            end
            if __config.AuditoryEffects == true then
                SetAudioSpecialEffectMode(2)
            end
        end

        if GetGameTimer() >= Vars.endTime then return "Max Duration Reached." end
    end,
    {
        ped = p1,
        endTime = EndTime
    },
    0, "Effect-Blackout", {p1, 0, HitId})
end