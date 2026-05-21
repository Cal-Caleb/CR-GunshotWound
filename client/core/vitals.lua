--[[
    Vital Signs Engine
    Tracks per-entity vital signs: blood volume, heart rate, blood pressure,
    pain, SpO2, respiratory rate, consciousness, temperature.

    Works for ALL entities: players, AI humans, AI animals.
    The player gets visual/audio effects; NPCs/animals get behavioral effects.
]]

local TrackedEntities = {}  -- [entityHandle] = vitalsData
local VitalsConfig = nil

--- Initialize vitals config reference
local function GetVitalsConfig()
    if not VitalsConfig then
        VitalsConfig = Config.Effects and Config.Effects.vitals or {}
    end
    return VitalsConfig
end

--- Create default vitals for a new entity
---@return table
local function CreateDefaultVitals()
    local cfg = GetVitalsConfig()
    local defaults = cfg.defaults or {}

    return {
        blood_volume = defaults.blood_volume or 5000,
        heart_rate = defaults.heart_rate or 72,
        systolic_bp = defaults.systolic_bp or 120,
        diastolic_bp = defaults.diastolic_bp or 80,
        spo2 = defaults.spo2 or 99,
        respiratory_rate = defaults.respiratory_rate or 16,
        body_temp = defaults.body_temp or 37.0,
        pain = defaults.pain or 0,
        consciousness = defaults.consciousness or 100,

        -- Tracking
        max_blood = defaults.blood_volume or 5000,
        in_cardiac_arrest = false,
        cardiac_arrest_time = 0,
        last_pain_time = 0,
        shock_stage = 0,          -- 0=none, 1=compensated, 2=mild, 3=moderate, 4=severe
        has_pneumothorax = false,
        pneumothorax_severity = 0,
    }
end

--- Create vitals scaled for a specific entity (animals get different values)
---@param entity number
---@return table
local function CreateVitalsForEntity(entity)
    local vitals = CreateDefaultVitals()

    -- Scale vitals for animals if the function exists
    if GSW.GetEntityVitalScaling then
        local scaledBlood, scaledHR = GSW.GetEntityVitalScaling(entity)
        if scaledBlood then
            vitals.blood_volume = scaledBlood
            vitals.max_blood = scaledBlood
        end
        if scaledHR then
            vitals.heart_rate = scaledHR
        end
    end

    return vitals
end

--- Get or create vitals for an entity
---@param entity number Ped handle
---@return table vitals
function GSW.GetVitals(entity)
    if not TrackedEntities[entity] then
        TrackedEntities[entity] = CreateVitalsForEntity(entity)
    end
    return TrackedEntities[entity]
end

--- Check if an entity is being tracked
---@param entity number
---@return boolean
function GSW.HasVitals(entity)
    return TrackedEntities[entity] ~= nil
end

--- Remove an entity from tracking
---@param entity number
function GSW.RemoveVitals(entity)
    TrackedEntities[entity] = nil
end

--- Get all tracked entities (debug)
---@return table
function GSW.GetAllTrackedEntities()
    return TrackedEntities
end

--- Add pain to an entity
---@param entity number
---@param amount number Pain points (0-100)
function GSW.AddPain(entity, amount)
    local vitals = GSW.GetVitals(entity)
    vitals.pain = math.clamp(vitals.pain + amount, 0, 100)
    vitals.last_pain_time = GetGameTimer()
end

--- Modify blood volume
---@param entity number
---@param amount number Positive to add, negative to remove
function GSW.ModifyBlood(entity, amount)
    local vitals = GSW.GetVitals(entity)
    vitals.blood_volume = math.clamp(vitals.blood_volume + amount, 0, vitals.max_blood)
end

--- Set pneumothorax status
---@param entity number
---@param severity number 0.0-1.0
function GSW.SetPneumothorax(entity, severity)
    local vitals = GSW.GetVitals(entity)
    vitals.has_pneumothorax = severity > 0
    vitals.pneumothorax_severity = math.clamp(severity, 0, 1.0)
end

--- Trigger cardiac arrest
---@param entity number
function GSW.TriggerCardiacArrest(entity)
    local vitals = GSW.GetVitals(entity)
    if not vitals.in_cardiac_arrest then
        vitals.in_cardiac_arrest = true
        vitals.cardiac_arrest_time = GetGameTimer()
        vitals.heart_rate = 0
    end
end

--- Resolve cardiac arrest (from defib/CPR)
---@param entity number
function GSW.ResolveCardiacArrest(entity)
    local vitals = GSW.GetVitals(entity)
    vitals.in_cardiac_arrest = false
    vitals.cardiac_arrest_time = 0
    vitals.heart_rate = 50  -- Weak but present
end

--- Boost consciousness (from epinephrine etc.)
---@param entity number
---@param amount number
function GSW.BoostConsciousness(entity, amount)
    local vitals = GSW.GetVitals(entity)
    vitals.consciousness = math.clamp(vitals.consciousness + amount, 0, 100)
end

-- =========================================================================
-- VITAL SIGNS CALCULATION (runs periodically for all tracked entities)
-- =========================================================================

local function UpdateVitals(entity, vitals, dt)
    local cfg = GetVitalsConfig()
    local hrCfg = cfg.heart_rate or {}
    local bpCfg = cfg.blood_pressure or {}
    local conCfg = cfg.consciousness or {}

    local bloodPercent = vitals.blood_volume / vitals.max_blood

    -- === CARDIAC ARREST CHECK ===
    local arrestCfg = Config.Effects and Config.Effects.cardiac and Config.Effects.cardiac.arrest_triggers or {}
    if not vitals.in_cardiac_arrest then
        if bloodPercent <= (arrestCfg.blood_volume_percent or 0.15) then
            GSW.TriggerCardiacArrest(entity)
        elseif vitals.spo2 <= (arrestCfg.spo2_percent or 65) then
            GSW.TriggerCardiacArrest(entity)
        end
    end

    -- === CARDIAC ARREST STATE ===
    if vitals.in_cardiac_arrest then
        local arrestFx = Config.Effects and Config.Effects.cardiac and Config.Effects.cardiac.arrest or {}
        vitals.heart_rate = 0
        vitals.consciousness = math.max(0, vitals.consciousness - (arrestFx.consciousness_drain or 10) * dt)
        vitals.systolic_bp = math.max(0, vitals.systolic_bp - 5 * dt)
        vitals.diastolic_bp = math.max(0, vitals.diastolic_bp - 3 * dt)

        -- Brain death timer
        local timeSinceArrest = GetGameTimer() - vitals.cardiac_arrest_time
        if timeSinceArrest > (arrestFx.time_to_brain_death or 300000) then
            if DoesEntityExist(entity) and not IsEntityDead(entity) then
                SetEntityHealth(entity, 0)
            end
        end
        return
    end

    -- === HEART RATE ===
    local baseHR = (cfg.defaults and cfg.defaults.heart_rate) or 72
    local painFactor = (hrCfg.pain_factor or 0.5) * vitals.pain

    -- Compensatory tachycardia from blood loss
    local bloodLossHR = 0
    if hrCfg.blood_loss_compensation and bloodPercent < 1.0 then
        local deficit = 1.0 - bloodPercent
        local maxComp = (hrCfg.max_compensatory_hr or 180) - baseHR
        if bloodPercent > (bpCfg.decompensation_threshold or 0.40) then
            -- Compensated: HR rises
            bloodLossHR = deficit * maxComp * 2
        else
            -- Decompensated: HR becomes erratic then drops
            bloodLossHR = maxComp * (bloodPercent / (bpCfg.decompensation_threshold or 0.40))
        end
    end

    local targetHR = math.clamp(baseHR + painFactor + bloodLossHR, 0, 220)
    vitals.heart_rate = math.lerp(vitals.heart_rate, targetHR, math.min(1.0, dt * 2))

    -- === BLOOD PRESSURE ===
    local baseSys = (cfg.defaults and cfg.defaults.systolic_bp) or 120
    local baseDia = (cfg.defaults and cfg.defaults.diastolic_bp) or 80
    local decompThreshold = bpCfg.decompensation_threshold or 0.40

    if bloodPercent > decompThreshold then
        -- Compensated: BP relatively maintained
        local factor = math.inverseLerp(1.0, decompThreshold, bloodPercent)
        vitals.systolic_bp = math.lerp(baseSys, baseSys * 0.85, factor)
        vitals.diastolic_bp = math.lerp(baseDia, baseDia * 0.85, factor)
    else
        -- Decompensated: BP crashes
        local factor = math.inverseLerp(decompThreshold, 0.0, bloodPercent)
        vitals.systolic_bp = math.lerp(baseSys * 0.85, 30, factor)
        vitals.diastolic_bp = math.lerp(baseDia * 0.85, 15, factor)
    end

    -- === RESPIRATORY RATE ===
    -- Calculated BEFORE SpO2 so respiratory depression can affect oxygenation
    local baseRR = (cfg.defaults and cfg.defaults.respiratory_rate) or 16
    local targetRR = baseRR

    -- Pain increases respiratory rate (hyperventilation)
    if vitals.pain > 20 then
        targetRR = targetRR + (vitals.pain - 20) * 0.2
    end

    -- Blood loss drives compensatory tachypnea
    if bloodPercent < 0.7 then
        targetRR = targetRR + (0.7 - bloodPercent) * 30
    end

    -- Pneumothorax paradoxically increases rate (trying to compensate)
    if vitals.has_pneumothorax then
        targetRR = targetRR + vitals.pneumothorax_severity * 10
    end

    -- Opioid-induced respiratory depression (set externally by morphine side effect)
    -- resp_rate may be pulled down by _StartRespiratoryDepression — don't fight it
    if vitals.respiratory_rate and vitals.respiratory_rate < 12 then
        targetRR = math.min(targetRR, vitals.respiratory_rate + 1)
    end

    vitals.respiratory_rate = math.lerp(vitals.respiratory_rate or baseRR, math.clamp(targetRR, 4, 40), math.min(1.0, dt * 1.5))

    -- === SpO2 ===
    local baseSpO2 = (cfg.defaults and cfg.defaults.spo2) or 99
    local targetSpO2 = baseSpO2

    -- Pneumothorax drops SpO2
    if vitals.has_pneumothorax then
        local respCfg = Config.Effects and Config.Effects.organ_damage and Config.Effects.organ_damage.heart_lungs or {}
        local drainRate = (respCfg.spo2_drain_rate or 2.0) * vitals.pneumothorax_severity
        targetSpO2 = targetSpO2 - drainRate * dt * 10
    end

    -- Severe blood loss reduces oxygen delivery
    if bloodPercent < 0.5 then
        targetSpO2 = targetSpO2 - (0.5 - bloodPercent) * 40
    end

    -- Low respiratory rate drops SpO2 (hypoventilation from opioids etc.)
    if vitals.respiratory_rate < 10 then
        local rrDeficit = (10 - vitals.respiratory_rate) / 10
        targetSpO2 = targetSpO2 - rrDeficit * 15
    end

    vitals.spo2 = math.clamp(math.lerp(vitals.spo2, targetSpO2, dt * 0.5), 0, 100)

    -- === BODY TEMPERATURE ===
    -- Hemorrhagic hypothermia: blood loss causes progressive hypothermia
    -- Part of the "lethal triad" (hypothermia + acidosis + coagulopathy)
    local baseTemp = (cfg.defaults and cfg.defaults.body_temp) or 37.0
    local targetTemp = baseTemp

    -- Blood loss causes hypothermia (less circulating warm blood)
    if bloodPercent < 0.8 then
        local deficit = 0.8 - bloodPercent
        targetTemp = targetTemp - deficit * 5.0  -- Up to 4°C drop at 0% blood
    end

    -- Infection/sepsis causes fever (set externally by infection.lua)
    -- body_temp may be elevated by infection — we don't override upward here
    if vitals.body_temp > baseTemp then
        -- Fever from infection — let it persist, slow natural cooling
        targetTemp = math.max(targetTemp, vitals.body_temp - 0.02 * dt)
    end

    -- Shock causes hypothermia (poor peripheral perfusion)
    if vitals.shock_stage >= 3 then
        targetTemp = targetTemp - (vitals.shock_stage - 2) * 0.5
    end

    vitals.body_temp = math.lerp(vitals.body_temp or baseTemp, math.clamp(targetTemp, 32.0, 42.0), math.min(1.0, dt * 0.3))

    -- Hypothermia worsens cardiac risk
    if vitals.body_temp < 35.0 then
        local hypothermiaFactor = (35.0 - vitals.body_temp) / 3.0  -- 0-1 scale over 35→32°C
        -- Hypothermia makes heart rate erratic and slows it
        vitals.heart_rate = vitals.heart_rate - hypothermiaFactor * 10 * dt
        -- Increases cardiac arrest risk (handled by arrest check on next tick)
        if vitals.body_temp < 33.0 and not vitals.in_cardiac_arrest then
            if math.random() < hypothermiaFactor * 0.002 then
                GSW.TriggerCardiacArrest(entity)
            end
        end
    end

    -- === PAIN DECAY ===
    local painCfg = Config.Effects and Config.Effects.pain or {}
    local decayDelay = (painCfg.decay_delay or 10000)
    if GetGameTimer() - vitals.last_pain_time > decayDelay then
        local decayRate = painCfg.decay_rate or 0.3
        vitals.pain = math.max(0, vitals.pain - decayRate * dt)
    end

    -- === CONSCIOUSNESS ===
    local targetCon = 100

    -- BP-driven consciousness (cerebral perfusion)
    if vitals.systolic_bp < (conCfg.bp_threshold_dazed or 90) then
        local bpFactor = math.inverseLerp(conCfg.bp_threshold_dazed or 90, conCfg.bp_threshold_unconscious or 50, vitals.systolic_bp)
        targetCon = math.lerp(70, 10, bpFactor)
    end

    -- SpO2-driven consciousness
    local respCfg = Config.Effects and Config.Effects.respiratory or {}
    if vitals.spo2 < (respCfg.severe_hypoxia or 80) then
        local spo2Factor = math.inverseLerp(respCfg.severe_hypoxia or 80, respCfg.critical_hypoxia or 70, vitals.spo2)
        local spo2Con = math.lerp(40, 0, spo2Factor)
        targetCon = math.min(targetCon, spo2Con)
    end

    -- Shock drains consciousness
    local shockCfg = Config.Effects and Config.Effects.shock and Config.Effects.shock.stages or {}
    if shockCfg.severe and vitals.shock_stage >= 4 then
        local drain = shockCfg.severe.consciousness_drain or 2.0
        targetCon = math.max(0, targetCon - drain * dt * 5)
    end

    -- Recovery toward target (slow)
    local recoveryRate = conCfg.recovery_rate or 0.5
    if targetCon > vitals.consciousness then
        vitals.consciousness = math.min(targetCon, vitals.consciousness + recoveryRate * dt)
    else
        vitals.consciousness = math.max(targetCon, vitals.consciousness - 3.0 * dt)
    end
    vitals.consciousness = math.clamp(vitals.consciousness, 0, 100)

    -- === SHOCK STAGE ===
    local bloodLossPercent = 1.0 - bloodPercent
    if shockCfg.severe and bloodLossPercent >= (shockCfg.severe.blood_loss_min or 0.40) then
        vitals.shock_stage = 4
    elseif shockCfg.moderate and bloodLossPercent >= (shockCfg.moderate.blood_loss_min or 0.30) then
        vitals.shock_stage = 3
    elseif shockCfg.mild and bloodLossPercent >= (shockCfg.mild.blood_loss_min or 0.15) then
        vitals.shock_stage = 2
    elseif shockCfg.compensated and bloodLossPercent >= (shockCfg.compensated.blood_loss_min or 0.0) and bloodLossPercent > 0.05 then
        vitals.shock_stage = 1
    else
        vitals.shock_stage = 0
    end

    -- === DEATH CHECK (consciousness hits 0 with no cardiac output) ===
    if vitals.consciousness <= 0 and vitals.blood_volume <= 0 then
        if DoesEntityExist(entity) and not IsEntityDead(entity) then
            SetEntityHealth(entity, 0)
        end
    end
end

-- =========================================================================
-- MAIN UPDATE LOOP
-- =========================================================================
GSW.OnReady(function()
    Citizen.CreateThread(function()
        local lastUpdate = GetGameTimer()

        while true do
            local updateInterval = GetVitalsConfig().update_interval or 100
            Wait(updateInterval)

            local now = GetGameTimer()
            local dt = (now - lastUpdate) / 1000.0  -- seconds
            lastUpdate = now

            local toRemove = {}

            for entity, vitals in pairs(TrackedEntities) do
                if not DoesEntityExist(entity) then
                    toRemove[#toRemove + 1] = entity
                elseif IsEntityDead(entity) then
                    toRemove[#toRemove + 1] = entity
                else
                    UpdateVitals(entity, vitals, dt)
                end
            end

            for _, entity in ipairs(toRemove) do
                -- Reset player FX if it's us
                if entity == PlayerPedId() then
                    GSW.ResetAllFX()
                end
                TrackedEntities[entity] = nil
            end
        end
    end)
end)

-- Clean up player on respawn
AddEventHandler('playerSpawned', function()
    local ped = PlayerPedId()
    TrackedEntities[ped] = nil
end)
