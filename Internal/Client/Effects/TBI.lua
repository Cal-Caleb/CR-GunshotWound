if EFTCFG_TBI.UNIVERSAL_OFF then return end

local function getDuration(effectData)
    local hitData = effectData.dataFromHit
    local woundData = hitData.WoundData.EffectSettings.TBI
    local boneGroup = hitData.BoneGroup
    local tbiDuration = woundData.Times[boneGroup] * 1000

    return tbiDuration
end

local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local tbiWoundData = hitData.WoundData.EffectSettings.TBI

    if tbiWoundData and tbiWoundData.Enabled and (not Config.Effects.TBI.RequiresHeadHit or hitData.BoneData.IsHead) and math.random(1, tbiWoundData.Odds) == 1 then
        return true
    end

    return false
end

local function onStart(effectData)
    local effectStorage = effectData.storage

    effectStorage.endTime = GetGameTimer() + getDuration(effectData)
    effectStorage.tbiStage = 1
    effectStorage.stageDuration = GetGameTimer() + EFTCFG_TBI.StageDelay[1]
    effectStorage.stageShakeAmount = EFTCFG_TBI.StageShake[1]

    return effectStorage
end

local function perFrame(effectData)
    local effectStorage = effectData.storage
    local stageSettings = EFTCFG_TBI.StageSettings[effectStorage.tbiStage]

    -- Check for next stage conditions
    if GetGameTimer() >= effectStorage.stageDuration then
        local newTbiStage = effectStorage.tbiStage + 1

        if not EFTCFG_TBI.StageDelay[newTbiStage] then
            newTbiStage = 1
        end

        effectStorage.tbiStage = newTbiStage
        effectStorage.stageDuration = GetGameTimer() + EFTCFG_TBI.StageDelay[newTbiStage]
        effectStorage.stageShakeAmount = EFTCFG_TBI.StageShake[newTbiStage]

        stageSettings = EFTCFG_TBI.StageSettings[newTbiStage]

        -- Player only Effects
        if effectData.isPlayer then
            ShakeGameplayCam('DRUNK_SHAKE', effectStorage.stageShakeAmount)
        end

        -- General Effects
        if stageSettings.SetInjuredWalkstyle then
            if GetPedMovementClipset(effectData.entity) ~= `move_m@injured` then
                RequestAnimSet('move_m@injured')
                repeat
                    Wait(0)
                until (HasAnimSetLoaded('move_m@injured'))
                SetPedMovementClipset(effectData.entity, 'move_m@injured', 1.0)
            end
        end
    end

    -- Per Frame General Effects
    if stageSettings.CanFall ~= false then
        local fallOdds = math.random(1, stageSettings.CanFall)
        if fallOdds == 1 then
            SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)
        end
    end

    if effectStorage.tbiBlackoutEnd ~= nil then
        if GetGameTimer() >= effectStorage.tbiBlackoutEnd then
            effectStorage.tbiBlackoutEnd = nil
        else
            SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)

            if effectData.isPlayer then
                DrawRect(0.0, 0.0, 2.0, 2.0, 0, 0, 0, 255)
            end
        end
    else
        local blackoutOdds = math.random(1, stageSettings.CanBlackOut)
        if blackoutOdds == 1 then
            effectStorage.tbiBlackoutEnd = GetGameTimer() + math.random(30000, 60000)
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

    return false
end

CEffects:new("TBI", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(1, 2, 8))
    :updateRegister()
