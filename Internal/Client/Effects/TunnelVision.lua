local __config = Config.Effects.TunnelVision
local __logh = "Effect-TunnelVision"
local CurrentAlpha = 0

local function CalculateTime(I, G)
    local BS, WS = CalculateSeverities(G, I)
    local r = (BS * WS) * __config.TimeMultiplier

    Log:hm("Duration: " .. r, __logh, 3)

    return r
end

function TriggerTunnelVision(Index, Group, HitId)
    local tA = CalculateTime(Index, Group)
    local EndTime = GetGameTimer() + tA

    CreateCRThread(function(Vars)
        DrawRect(0.0, 0.0, 2.0, 2.0, 50, 0, 0, __config.AlphaChange)

        if CurrentAlpha >= 255 then
            local bEndTime = GetGameTimer() + 60000

            CreateCRThread(function(vars)
                SetPedToRagdoll(Vars.ped, 20000, 20000, 0, true, true, true)
                DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)

                if __config.BlackoutDisableControls then
                    DisableAllControlActions(0)
                end
                if __config.BlackoutEnableAuditoryEffects then
                    SetAudioSpecialEffectMode(2)
                end

                if GetGameTimer() >= vars.endTime then return "Max Duration Reached." end
            end, {ped = PlayerPedId(), endTime = bEndTime}, 0, "Effect-TunnelVision-Passout")
        end

        if GetGameTimer() >= Vars.endTime then return "Max Duration Reached." end
    end,
    {
        endTime = EndTime
    },
    0, "Effect-TunnelVision", {PlayerPedId(), 7, HitId})
end