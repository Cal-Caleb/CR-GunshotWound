local eConfig = Config.Effects.Blackout

local function CalculateBlackoutTime(woundData, boneGroupId)
    local woundTimings = woundData.Times[boneGroupId]
    local blackoutTime = math.random(woundTimings[1] * (60* 1000), woundTimings[2] * (60 * 1000))

    return blackoutTime
end

function DoBlackoutToPed(p1, p2, p3)
    local effectDuration = CalculateBlackoutTime(p2, p3)

    NewThread(0, function(vars)
        local effectEntity = vars.effectEntity
        local isPlayer = vars.isPlayer
        local shouldScreenOverlay = vars.shouldScreenOverlay
        local shouldDisableControls = vars.shouldDisableControls
        local shouldHaveAuditoryEffects = vars.shouldHaveAuditoryEffects
        local screenOverlayColor = vars.screenOverlayColor

        SetPedToRagdoll(effectEntity, 10000, 10000, 0, true, true, true)

        if isPlayer then
            if shouldScreenOverlay then
                SetScreenOverlay(screenOverlayColor[1], screenOverlayColor[2], screenOverlayColor[3], screenOverlayColor[4], 1000)
            end

            if shouldDisableControls then
                DisableAllControlActions(0)
            end

            if shouldHaveAuditoryEffects then
                SetAudioSpecialEffectMode(2)
            end
        end
    end, {
        effectEntity = p1,
        isPlayer = p1 == PlayerPedId(),

        shouldScreenOverlay = eConfig.ScreenOverlay ~= nil,
        shouldDisableControls = eConfig.ShouldDisableControls,
        shouldHaveAuditoryEffects = eConfig.ShouldHaveAuditoryEffects,

        screenOverlayColor = eConfig.ScreenOverlay.RGBA,
    }, {
        ThreadEntity = p1,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
        EndAt = GetGameTimer() + effectDuration,

        UID = "E1"
    })
end