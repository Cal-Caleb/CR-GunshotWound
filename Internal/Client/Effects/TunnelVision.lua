if EFTCFG_TUNNELVISION.UNIVERSAL_OFF then return end

local function getEffectEndTime(effectData)
    local hitData = effectData.dataFromHit
    local woundData = hitData.WoundData.EffectSettings.TunnelVision

    if woundData.Times == nil then
        warn("No Times Table for TunnelVision.")
        return
    end

    local woundBoneTimes = woundData.Times[hitData.BoneGroup]
    local endTime = math.random(woundBoneTimes[1], woundBoneTimes[2])

    return endTime
end

local function startConditions(hitData)
    if hitData.Entity ~= PlayerPedId() then return false end
    if IsEntityDead(hitData.Entity) then return false end

    local tunnelVisionWoundData = hitData.WoundData.EffectSettings.TunnelVision

    if tunnelVisionWoundData and tunnelVisionWoundData.Enabled and hitData.Entity == PlayerPedId() then
        return true
    end

    return false
end

local function onStart(effectData)
    local effectStorage = effectData.storage

    effectStorage.endTimes = {}
    effectStorage.endTimes[#effectStorage.endTimes + 1] = GetGameTimer() + (getEffectEndTime(effectData) or 0)
    effectStorage.blackoutAt = 255 / EFTCFG_TUNNELVISION.AlphaChange

    return effectStorage
end

local function perFrame(effectData)
    local effectStorage = effectData.storage
    local currentAlpha = EFTCFG_TUNNELVISION.AlphaChange * #effectStorage.endTimes

    if #effectStorage.endTimes >= effectStorage.blackoutAt then
        if not effectStorage.blackoutEndTime then
            effectStorage.blackoutEndTime = GetGameTimer() + 60000
        end

        if GetGameTimer() < effectStorage.blackoutEndTime then
            SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)
            DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)

            if EFTCFG_TUNNELVISION.BlackoutDisableControls then
                DisableAllControlActions(0)
            end
            if EFTCFG_TUNNELVISION.BlackoutEnableAuditoryEffects then
                SetAudioSpecialEffectMode(2)
            end
        else
            effectStorage.blackoutEndTime = nil
        end
    else
        DrawRect(0.0, 0.0, 2.0, 2.0, 50, 0, 0, currentAlpha)

        for i, endTime in pairs(effectStorage.endTimes) do
            if GetGameTimer() >= endTime then
                effectStorage.endTimes[i] = nil
            end
        end
    end

    return effectStorage
end

local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    if #effectData.storage.endTimes == 0 then
        return "Tunnel Vision is no longer in effect"
    end

    return false
end


CEffects:new("TunnelVision", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setFlags(CFlags:new():setOn(16))
    :setStorage({
        customCombiner = function(currentEffectData, newEffectData)
            local currentStorage = currentEffectData.storage

            currentStorage.endTimes[#currentStorage.endTimes + 1] = getEffectEndTime(newEffectData)
            currentEffectData.storage = currentStorage

            return currentEffectData
        end,
    })
    :updateRegister()
