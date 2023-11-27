if EFTCFG_BLACKOUT.UNIVERSAL_OFF then return end

---Get the duration of the effect
---@param hitData table
---@return integer duration in ms
local function getDuration(hitData)
    if hitData == nil then return 0 end

    local woundTimings = hitData.WoundData.EffectSettings.Blackout.Times[hitData.BoneGroup]
    local blackoutTime = math.random(woundTimings[1] * (60 * 1000), woundTimings[2] * (60 * 1000))

    return blackoutTime
end

---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not EFTCFG_BLACKOUT.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 and not hitData.ArmorActive then
        return true
    end

    return false
end

---The on start function for the effect
---@param effectData table
local function onStart(effectData)
    effectData.storage.endTime = GetGameTimer() + getDuration(effectData.dataFromHit)

    return effectData.storage
end

---The per frame function for the effect
---@param effectData table
local function perFrame(effectData)
    local eftCfg = EFTCFG_BLACKOUT

    --#region Ragdoll
    SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)
    --#endregion

    if effectData.isPlayer then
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

---The end conditional function for the effect
---@param effectData table
---@return string|boolean
local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    return false
end

CEffects:new("Blackout", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 8))
    :setStorage({
        endTime = nil
    })
    :updateRegister()
