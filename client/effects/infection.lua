--[[
    Wound Infection System
    Untreated open wounds risk infection over time. Infection causes
    progressive fever, pain, and eventually sepsis (organ failure).

    Infection is a realistic consequence of:
      - Untreated external bleeding (open wound exposed to environment)
      - Untreated internal bleeding (abdominal wounds = peritonitis risk)
      - Fragmentation wounds (foreign material in the wound)

    Infection timeline:
      1. Clean period (first 30 minutes) - no infection risk
      2. Contamination (30-60 minutes) - mild symptoms
      3. Local infection (1-2 hours) - moderate symptoms, treatable
      4. Systemic infection / sepsis (2+ hours) - life-threatening

    Treatment: Antibiotics (not yet in medical.yaml -- future expansion)
    or surgical debridement via surgical kit.
]]

local InfectedEntities = {}  -- [entity] = { start_time, stage, bleeds_at_risk }

-- Infection stage thresholds (ms since first untreated wound)
local STAGES = {
    clean       = 0,
    contaminated = 1800000,   -- 30 minutes
    local_infection = 3600000, -- 1 hour
    sepsis      = 7200000,    -- 2 hours
}

-- Effects per stage
local STAGE_EFFECTS = {
    contaminated = {
        pain_per_tick = 0.5,       -- Pain points per update (every 5s)
        fever = 0.01,              -- Temperature increase per tick
    },
    local_infection = {
        pain_per_tick = 2.0,
        fever = 0.03,
        consciousness_drain = 0.2, -- Per tick
        movement_penalty = 0.85,
    },
    sepsis = {
        pain_per_tick = 5.0,
        fever = 0.05,
        consciousness_drain = 1.0,
        movement_penalty = 0.50,
        organ_failure_chance = 0.005,  -- Per tick chance of cardiac event
    },
}

--- Check if an entity has untreated wounds that risk infection
---@param entity number
---@return boolean hasRisk, number riskCount
local function HasInfectionRisk(entity)
    local bleeds = GSW.GetBleeds(entity)
    local count = 0
    for _, bleed in pairs(bleeds) do
        if not bleed.internal then
            count = count + 1
        end
    end

    -- Abdominal organ damage also risks infection
    local organs = GSW.GetOrganDamage(entity)
    for _, organ in ipairs(organs) do
        if not organ.treated and (organ.organ_name == "abdominal" or organ.organ_name == "pelvis") then
            count = count + 1
        end
    end

    return count > 0, count
end

--- Get current infection stage based on time
---@param startTime number
---@return string stage
local function GetInfectionStage(startTime)
    local elapsed = GetGameTimer() - startTime
    if elapsed >= STAGES.sepsis then
        return "sepsis"
    elseif elapsed >= STAGES.local_infection then
        return "local_infection"
    elseif elapsed >= STAGES.contaminated then
        return "contaminated"
    end
    return "clean"
end

-- Main infection monitoring loop
GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(5000)  -- Check every 5 seconds

            -- Check all tracked entities
            for entity, vitals in pairs(GSW.GetAllTrackedEntities()) do
                if not DoesEntityExist(entity) or IsEntityDead(entity) then
                    InfectedEntities[entity] = nil
                    goto nextEntity
                end

                local hasRisk, riskCount = HasInfectionRisk(entity)

                if hasRisk then
                    -- Start tracking infection time if not already
                    if not InfectedEntities[entity] then
                        InfectedEntities[entity] = {
                            start_time = GetGameTimer(),
                            stage = "clean",
                        }
                    end

                    local data = InfectedEntities[entity]
                    local stage = GetInfectionStage(data.start_time)
                    data.stage = stage

                    -- Apply stage effects
                    local effects = STAGE_EFFECTS[stage]
                    if effects then
                        -- Pain
                        if effects.pain_per_tick then
                            GSW.AddPain(entity, effects.pain_per_tick * riskCount * 0.5)
                        end

                        -- Fever (body temperature increase)
                        if effects.fever then
                            vitals.body_temp = math.min(42.0, vitals.body_temp + effects.fever)
                        end

                        -- Consciousness drain
                        if effects.consciousness_drain then
                            vitals.consciousness = math.max(0, vitals.consciousness - effects.consciousness_drain)
                        end

                        -- Sepsis: chance of cardiac arrest
                        if effects.organ_failure_chance and math.random() < effects.organ_failure_chance then
                            GSW.TriggerCardiacArrest(entity)
                        end

                        -- Player FX
                        if entity == PlayerPedId() then
                            local fx = {}
                            if effects.movement_penalty then
                                fx.movement_penalty = effects.movement_penalty
                            end
                            -- Fever visual: slight red tint
                            if vitals.body_temp > 38.5 then
                                fx.timecycle = "REDMIST"
                                fx.timecycle_intensity = math.min(0.4, (vitals.body_temp - 38.5) * 0.1)
                            end
                            if stage == "sepsis" then
                                fx.camera_shake_intensity = 0.2
                                fx.camera_shake = "HAND_SHAKE"
                            end
                            GSW.RequestFX("treatment", fx)
                        end
                    end
                else
                    -- No more untreated wounds, infection risk clears over time
                    if InfectedEntities[entity] then
                        local data = InfectedEntities[entity]
                        if data.stage == "clean" or data.stage == "contaminated" then
                            -- Early stages resolve when wounds are treated
                            InfectedEntities[entity] = nil
                            if entity == PlayerPedId() then
                                GSW.ClearFX("treatment")
                            end
                            -- Fever recovery
                            vitals.body_temp = math.max(37.0, vitals.body_temp - 0.1)
                        end
                        -- Late stages persist even after wound treatment (need antibiotics)
                    end
                end

                ::nextEntity::
            end
        end
    end)
end)

--- Get infection stage for an entity
---@param entity number
---@return string|nil stage
function GSW.GetInfectionStage(entity)
    local data = InfectedEntities[entity]
    return data and data.stage or nil
end

--- Clear infection (from antibiotics/surgical treatment)
---@param entity number
function GSW.ClearInfection(entity)
    InfectedEntities[entity] = nil
    if GSW.HasVitals(entity) then
        local vitals = GSW.GetVitals(entity)
        vitals.body_temp = 37.0  -- Reset temperature
    end
    if entity == PlayerPedId() then
        GSW.ClearFX("treatment")
    end
end

-- Clean up on respawn
AddEventHandler('playerSpawned', function()
    InfectedEntities[PlayerPedId()] = nil
end)
