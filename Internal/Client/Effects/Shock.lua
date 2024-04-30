if EFTCFG_SHOCK.UNIVERSAL_OFF then return end

local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local shockWoundData = hitData.WoundData.EffectSettings.Shock

    if shockWoundData and shockWoundData.Enabled and math.random(1, shockWoundData.Odds) == 1 and not hitData.ArmorActive then
        return true
    end

    return false
end

local function onStart(effectData)
    local effectStorage = effectData.storage
    local hitData = effectData.dataFromHit

    if effectData.isPlayer then
        AnimpostfxPlay('Dont_tazeme_bro', 0, true)
    end

    effectStorage.intensity = hitData.WoundData.EffectSettings.Shock.Intensity
    effectStorage.endTime = GetGameTimer() + (120000 / (effectStorage.intensity + 1))

    return effectStorage
end

local function perFrame(effectData)
    local effectStorage = effectData.storage
    print(effectStorage.intensity)

    -- Ragdoll
    local ragdollOdds = math.random(1, (90000 / (effectStorage.intensity + 1)))

    if ragdollOdds == 1 then
        SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)
    end

    -- Blackout
    local blackoutOdds = math.random(1, (10000 / (effectStorage.intensity + 1)))

    if blackoutOdds == 1 then
        SetPedToRagdoll(effectData.entity, 10000, 10000, 0, true, true, true)

        if effectData.isPlayer then
            SetScreenOverlay(0, 0, 0, 255, 1000)

            if EFTCFG_SHOCK.DisableControls then
                DisableAllControlActions(0)
            end

            if EFTCFG_SHOCK.AuditoryEffects then
                SetAudioSpecialEffectMode(2)
            end
        end
    end

    -- Death
    if GetGameTimer() >= effectStorage.endTime then
        ApplyDamageToPed(effectData.entity, 200, false)
    end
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

local function onEnd(effectData)
    if effectData.isPlayer then
        AnimpostfxStopAll()
    end
end

CEffects:new("Shock", startConditions, perFrame)
    :setOnStart(onStart)
    :setOnEnd(onEnd)
    :setEndConditions(endConditions)
    :setFlags(CFlags:new():setOn(64))
    :updateRegister()
