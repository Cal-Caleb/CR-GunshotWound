--[[
    Concussion System
    Applies timed concussion effects from head impacts.
    Three severity levels: mild, moderate, severe.
    Duration is randomized within config ranges and effects fade over time.
]]

local ActiveConcussions = {}  -- [entity] = { severity, end_time, start_time }

--- Apply a concussion to an entity
---@param entity number
---@param penLevel number Penetration level (0-4) to determine severity
---@param woundData? table Wound data (optional, for pain calculation)
function GSW.ApplyConcussion(entity, penLevel, woundData)
    local conCfg = Config.Effects and Config.Effects.concussion or {}

    -- Determine severity from penetration level
    local severity, cfg
    if penLevel >= 3 then
        severity = "severe"
        cfg = conCfg.severe or {}
    elseif penLevel >= 2 then
        severity = "moderate"
        cfg = conCfg.moderate or {}
    else
        severity = "mild"
        cfg = conCfg.mild or {}
    end

    -- Check if already concussed at equal or worse severity
    local existing = ActiveConcussions[entity]
    local severityOrder = { mild = 1, moderate = 2, severe = 3 }
    if existing and severityOrder[existing.severity] >= severityOrder[severity] then
        -- Extend duration instead of replacing
        local extraTime = math.random(
            (cfg.duration_min or 30000) / 2,
            (cfg.duration_max or 60000) / 2
        )
        existing.end_time = existing.end_time + extraTime
        return
    end

    -- Calculate duration
    local duration = math.random(cfg.duration_min or 30000, cfg.duration_max or 60000)

    ActiveConcussions[entity] = {
        severity = severity,
        start_time = GetGameTimer(),
        end_time = GetGameTimer() + duration,
    }

    -- Immediate effects
    if cfg.consciousness_penalty then
        local vitals = GSW.GetVitals(entity)
        vitals.consciousness = math.max(0, vitals.consciousness - cfg.consciousness_penalty)
    end

    if cfg.pain_added then
        GSW.AddPain(entity, cfg.pain_added)
    end

    -- Start FX loop for player
    if entity == PlayerPedId() and not ActiveConcussions[entity].loop_started then
        ActiveConcussions[entity].loop_started = true
        GSW._StartConcussionFXLoop(entity)
    end

    -- NPC: immediate ragdoll from concussion
    if not IsPedAPlayer(entity) and DoesEntityExist(entity) then
        if severity == "severe" or severity == "moderate" then
            SetPedToRagdoll(entity, math.min(duration, 5000), math.min(duration, 5000), 0, true, true, false)
        end
    end
end

--- Concussion FX loop for local player
---@param entity number
function GSW._StartConcussionFXLoop(entity)
    GSW.NewThread(500, function()
        local ped = PlayerPedId()
        if ped ~= entity then return "ped_changed" end

        local data = ActiveConcussions[entity]
        if not data then
            GSW.ClearFX("concussion")
            return "no_concussion"
        end

        -- Check if concussion has expired
        if GetGameTimer() >= data.end_time then
            ActiveConcussions[entity] = nil
            GSW.ClearFX("concussion")
            return "expired"
        end

        local conCfg = Config.Effects and Config.Effects.concussion or {}
        local cfg = conCfg[data.severity] or {}

        -- Calculate fade factor (1.0 at start, 0.0 at end)
        local elapsed = GetGameTimer() - data.start_time
        local totalDuration = data.end_time - data.start_time
        local remaining = math.max(0, 1.0 - (elapsed / totalDuration))

        local fx = {}

        fx.camera_shake_intensity = (cfg.camera_shake or 0.1) * remaining
        fx.camera_shake = "HAND_SHAKE"
        fx.movement_penalty = math.lerp(1.0, cfg.movement_penalty or 0.90, remaining)

        -- Vision blur via timecycle
        if cfg.vision_blur and cfg.vision_blur.enabled then
            fx.timecycle = "FocusOut"
            fx.timecycle_intensity = (cfg.vision_blur.intensity or 0.3) * remaining
        end

        -- Seizure risk (severe only)
        if cfg.seizure_risk and cfg.seizure_risk.enabled then
            if math.random(1, cfg.seizure_risk.chance or 50) == 1 then
                if not IsPedRagdoll(ped) then
                    SetPedToRagdoll(ped, 3000, 3000, 0, true, true, false)
                    -- Flash screen
                    AnimpostfxPlay("DrugsDrivingIn", 0, false)
                end
            end
        end

        GSW.RequestFX("concussion", fx)
    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
        OnTerminate = function()
            ActiveConcussions[entity] = nil
            GSW.ClearFX("concussion")
        end,
    })
end

--- Check if entity has active concussion
---@param entity number
---@return string|nil severity
function GSW.GetConcussionSeverity(entity)
    local data = ActiveConcussions[entity]
    if data and GetGameTimer() < data.end_time then
        return data.severity
    end
    return nil
end

-- Clean up on respawn
AddEventHandler('playerSpawned', function()
    ActiveConcussions[PlayerPedId()] = nil
end)
