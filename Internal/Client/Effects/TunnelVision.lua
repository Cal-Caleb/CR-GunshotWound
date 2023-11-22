local __config = Config.Effects.TunnelVision
local CurrentAlpha = 0


function TriggerTunnelVision(woundData, boneGroup)
    local woundTimes = woundData.Times
    if woundTimes == nil then error("No Times Table for TunnelVision.") end

    local woundBoneTimes = woundTimes[boneGroup]
    if woundBoneTimes == nil then error("No Times Table for TunnelVision and Bone Group " .. boneGroup) end

    local tA = math.random(woundBoneTimes[1], woundBoneTimes[2])
    local EndTime = GetGameTimer() + tA

    NewThread(0, function(Vars)
        DrawRect(0.0, 0.0, 2.0, 2.0, 50, 0, 0, __config.AlphaChange)

        if CurrentAlpha >= 255 then
            local bEndTime = GetGameTimer() + 60000

            NewThread(0, function(vars)
                SetPedToRagdoll(Vars.ped, 10000, 10000, 0, true, true, true)
                DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)

                if __config.BlackoutDisableControls then
                    DisableAllControlActions(0)
                end
                if __config.BlackoutEnableAuditoryEffects then
                    SetAudioSpecialEffectMode(2)
                end

                if GetGameTimer() >= vars.endTime then return "Max Duration Reached." end
            end, {
                ped = PlayerPedId(),
                endTime = bEndTime
            }, {
                ThreadEntity = PlayerPedId(),
                TerminateOnDeath = true,
                TerminateOnDespawn = true,

                UID = "E8-2"
            })
        end

        if GetGameTimer() >= Vars.endTime then return "Max Duration Reached." end
    end, {
        endTime = EndTime
    }, {
        ThreadEntity = PlayerPedId(),
        TerminateOnDeath = true,
        TerminateOnDespawn = true,

        UID = "E8-1"
    })
end
