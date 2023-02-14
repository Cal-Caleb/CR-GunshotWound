local eConfig = Config.Effects.Blackout

local function CalculateBlackoutTime(woundData, boneGroupId)
    local woundTimings = woundData.Times[boneGroupId]
    local blackoutTime = math.random(woundTimings[1] * (60* 1000), woundTimings[2] * (60 * 1000))

    return blackoutTime
end

function DoBlackoutToPed(p1, p2, p3)
    local effectDuration = CalculateBlackoutTime(p2, p3)

    DoScreenFadeIn(500)
    Wait(500)

    print("Blackout Effect Duration: " .. effectDuration .. " ms")

    CreateCRThread(function(Vars)
        SetPedToRagdoll(Vars.ped, Vars.duration, Vars.duration, 0, true, true, true)

        if Vars.ped == PlayerPedId() then
            if eConfig.ScreenOverlay then
                local RGB = eConfig.ScreenOverlay.RGBA

                DrawRect(0.0, 0.0, 5.0, 5.0, RGB[1], RGB[2], RGB[3], RGB[4])
            end
            if eConfig.ShouldDisableControls then
                DisableAllControlActions(0)
            end
            if eConfig.ShouldHaveAuditoryEffects then
                SetAudioSpecialEffectMode(2)
            end
        end

        if GetGameTimer() >= Vars.duration then return "Max Duration Reached." end
    end,
    {
        ped = p1,
        duration = effectDuration
    },
    0, "Effect-Blackout", {p1, 0})
end