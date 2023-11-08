if EFTCFG_BLACKOUT.UNIVERSAL_OFF then return end

local function getDuration(hitData)
    if hitData == nil then return end

    local woundTimings = hitData.WoundData.EffectSettings.Blackout.Times[hitData.BoneGroup]
    local blackoutTime = math.random(woundTimings[1] * (60 * 1000), woundTimings[2] * (60 * 1000))

    return blackoutTime
end

local function vertificationFunct()
    -- Configuration Vertification
    if EFTCFG_BLACKOUT == nil then
        return "Configuration for Effect does not exist."
    else
        return true
    end
end

local function onStart()
    return
end

local function perFrame(ped)
    local eftCfg = EFTCFG_BLACKOUT

    --#region Ragdoll
    SetPedToRagdoll(ped, 10000, 10000, 0, true, true, true)
    --#endregion

    if ped == PlayerPedId() then
        -- Screen Overlay
        if eftCfg.ScreenOverlay ~= nil then
            DrawRect(0, 0, 5.0, 5.0, eftCfg.ScreenOverlay[1], eftCfg.ScreenOverlay[2],
                eftCfg.ScreenOverlay[3], eftCfg.ScreenOverlay[4])
        end

        -- Disable Controls
        if eftCfg.ShouldDisableControls then
            DisableAllControlActions(0)
        end

        -- Auditory Effects
        if eftCfg.ShouldHaveAuditoryEffects then
            SetAudioSpecialEffectMode(2)
        end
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

RegisterEffect("BLACKOUT", getDuration, vertificationFunct, onStart, perFrame, endConditions)
