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
    local blackoutWoundData = hitData.WoundData.EffectSettings.Blackout

    if blackoutWoundData and blackoutWoundData.Enabled and (not EFTCFG_BLACKOUT.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, blackoutWoundData.Odds) == 1 and not hitData.ArmorActive then
        return true
    end

    return false
end

---The on start function for the effect
---@param ped number
---@param hitData table
---@param effectStorage table
---@return table
local function onStart(ped, hitData, effectStorage)
    effectStorage.endTime = GetGameTimer() + getDuration(hitData)

    return effectStorage
end

---The per frame function for the effect
---@param ped number
---@param hitData table
---@param effectStorage table
local function perFrame(ped, hitData, effectStorage)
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

    return effectStorage
end

---The end conditional function for the effect
---@param ped number
---@param hitData table
---@param effectStorage table
---@return string|boolean
local function endConditions(ped, hitData, effectStorage)
    if not DoesEntityExist(ped) then
        return "Entity no longer exists"
    end

    if IsEntityDead(ped) then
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
