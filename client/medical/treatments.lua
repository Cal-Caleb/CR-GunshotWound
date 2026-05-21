--[[
    Medical Treatment System
    Processes all treatment applications: bandage, tourniquet, chest seal,
    splint, painkillers, blood bag, epinephrine, surgical kit, defibrillator,
    CPR, and saline IV.

    Each treatment validates applicability, consumes items (if framework mode),
    runs a progress bar, applies effects, and tracks side effects.
]]

local ActiveTreatments = {}  -- [playerId] = { treatment, target, start_time }
local Cooldowns = {}  -- [treatmentKey..targetNetId] = nextAllowedTime

--- Check if a treatment can be applied right now
---@param treatmentKey string Treatment name from medical.yaml
---@param treater number Entity applying treatment
---@param target number Entity receiving treatment
---@param zone? number Specific body zone (optional)
---@return boolean canApply
---@return string? reason
function GSW.CanApplyTreatment(treatmentKey, treater, target, zone)
    local medCfg = Config.Medical and Config.Medical.treatments or {}
    local treatment = medCfg[treatmentKey]
    if not treatment then return false, "Unknown treatment" end

    -- Self-application check
    if treater == target and not treatment.can_self_apply then
        return false, "Cannot self-apply " .. (treatment.display_name or treatmentKey)
    end

    -- Distance check
    if treater ~= target then
        local dist = #(GetEntityCoords(treater) - GetEntityCoords(target))
        local maxDist = Config.Medical and Config.Medical.treatment_distance or 2.0
        -- Use setting from settings.yaml
        maxDist = (Config.System and Config.System.ped_interaction_distance) or maxDist
        if dist > maxDist then
            return false, "Too far away"
        end
    end

    -- Zone applicability check
    if zone and treatment.applicable_zones then
        local zoneValid = false
        for _, z in ipairs(treatment.applicable_zones) do
            if z == zone then zoneValid = true break end
        end
        if not zoneValid then
            return false, "Cannot apply to " .. (GSW.ZoneNames[zone] or "this zone")
        end
    end

    -- Cooldown check
    local targetNetId = NetworkGetNetworkIdFromEntity(target)
    local cooldownKey = treatmentKey .. "_" .. tostring(targetNetId)
    if Cooldowns[cooldownKey] and GetGameTimer() < Cooldowns[cooldownKey] then
        local remaining = math.ceil((Cooldowns[cooldownKey] - GetGameTimer()) / 1000)
        return false, string.format("Cooldown: %ds remaining", remaining)
    end

    -- Consciousness requirement
    if treatment.requires_consciousness then
        local vitals = GSW.HasVitals(target) and GSW.GetVitals(target) or nil
        if vitals and vitals.consciousness < 20 then
            return false, "Patient must be conscious"
        end
    end

    -- Check if treatment is relevant (has a condition to treat)
    local hasRelevantCondition = false
    if treatment.treats then
        for _, treat in ipairs(treatment.treats) do
            if GSW._HasCondition(target, treat.condition, zone) then
                hasRelevantCondition = true
                break
            end
        end
    end
    if not hasRelevantCondition then
        return false, "Treatment not applicable (no matching condition)"
    end

    return true, nil
end

--- Check if target has a specific medical condition
---@param entity number
---@param condition string
---@param zone? number
---@return boolean
function GSW._HasCondition(entity, condition, zone)
    if condition == "external_bleeding" then
        local bleeds = GSW.GetBleeds(entity)
        for _, bleed in pairs(bleeds) do
            if not bleed.internal then
                if not zone or bleed.zone == zone then return true end
            end
        end
    elseif condition == "internal_bleeding" then
        local bleeds = GSW.GetBleeds(entity)
        for _, bleed in pairs(bleeds) do
            if bleed.internal then return true end
        end
    elseif condition == "fracture" then
        if zone then
            return GSW.GetFracture(entity, zone) ~= nil
        else
            return GSW.TableCount(GSW.GetAllFractures(entity)) > 0
        end
    elseif condition == "pneumothorax" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.has_pneumothorax or false
    elseif condition == "pain" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.pain > 10 or false
    elseif condition == "blood_loss" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.blood_volume < vitals.max_blood * 0.95 or false
    elseif condition == "cardiac_arrest" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.in_cardiac_arrest or false
    elseif condition == "unconsciousness" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.consciousness < 40 or false
    elseif condition == "organ_damage" then
        return #GSW.GetOrganDamage(entity) > 0
    elseif condition == "infection" then
        if GSW.GetInfectionStage then
            local stage = GSW.GetInfectionStage(entity)
            return stage ~= nil and stage ~= "clean"
        end
    elseif condition == "burn" then
        -- Check for any wound flagged as burn
        local record = GSW.GetWoundRecord and GSW.GetWoundRecord(entity) or nil
        if record then
            for _, w in ipairs(record.wounds) do
                if w.is_burn then return true end
            end
        end
    elseif condition == "hypothermia" then
        local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil
        return vitals and vitals.body_temp < 35.0 or false
    end
    return false
end

--- Begin applying a treatment
---@param treatmentKey string
---@param target number Target entity
---@param zone? number Body zone
function GSW.BeginTreatment(treatmentKey, target, zone)
    local ped = PlayerPedId()
    local canApply, reason = GSW.CanApplyTreatment(treatmentKey, ped, target, zone)
    if not canApply then
        GSW.Notify("~r~" .. (reason or "Cannot apply treatment"))
        return
    end

    local medCfg = Config.Medical and Config.Medical.treatments or {}
    local treatment = medCfg[treatmentKey]
    if not treatment then return end

    -- Check/consume item
    if treatment.item_name then
        local hasItem = GSW.HasItem(treatment.item_name)
        if not hasItem then
            GSW.Notify("~r~Missing: " .. (treatment.display_name or treatmentKey))
            return
        end
    end

    -- Mark as treating
    local playerId = PlayerId()
    ActiveTreatments[playerId] = {
        treatment = treatmentKey,
        target = target,
        zone = zone,
        start_time = GetGameTimer(),
    }

    -- Progress bar
    local duration = treatment.application_time or 5000
    GSW.Notify("~y~Applying " .. (treatment.display_name or treatmentKey) .. "...")

    -- Animation during treatment
    local animDict = "mini@repair"
    local animName = "fixing_a_player"
    RequestAnimDict(animDict)
    local attempts = 0
    while not HasAnimDictLoaded(animDict) and attempts < 50 do
        Wait(10)
        attempts = attempts + 1
    end
    if HasAnimDictLoaded(animDict) then
        TaskPlayAnim(ped, animDict, animName, 8.0, -8.0, duration, 1, 0, false, false, false)
    end

    -- Wait for duration (cancellable)
    local startTime = GetGameTimer()
    local cancelled = false
    while GetGameTimer() - startTime < duration do
        Wait(100)

        -- Cancel if player moves too far or target dies
        if target ~= ped then
            local dist = #(GetEntityCoords(ped) - GetEntityCoords(target))
            if dist > 3.0 then
                cancelled = true
                break
            end
        end
        if not DoesEntityExist(target) or IsEntityDead(target) then
            cancelled = true
            break
        end
        -- Cancel on key press (backspace)
        if IsControlJustPressed(0, 177) then
            cancelled = true
            break
        end
    end

    ClearPedTasks(ped)
    ActiveTreatments[playerId] = nil

    if cancelled then
        GSW.Notify("~r~Treatment cancelled")
        return
    end

    -- Success rate check
    local successRate = treatment.success_rate or 100
    if math.random(1, 100) > successRate then
        GSW.Notify("~r~Treatment failed")
        -- Still consume item and apply cooldown
        if treatment.item_name then
            GSW.ConsumeItem(treatment.item_name)
        end
        local targetNetId = NetworkGetNetworkIdFromEntity(target)
        Cooldowns[treatmentKey .. "_" .. tostring(targetNetId)] = GetGameTimer() + (treatment.cooldown or 5000)
        return
    end

    -- Consume item
    if treatment.item_name then
        GSW.ConsumeItem(treatment.item_name)
    end

    -- Apply treatment effects
    GSW._ApplyTreatmentEffects(treatmentKey, treatment, target, zone)

    -- Set cooldown
    local targetNetId = NetworkGetNetworkIdFromEntity(target)
    Cooldowns[treatmentKey .. "_" .. tostring(targetNetId)] = GetGameTimer() + (treatment.cooldown or 5000)

    GSW.Notify("~g~" .. (treatment.display_name or treatmentKey) .. " applied successfully")
end

--- Apply the actual treatment effects
---@param key string Treatment key
---@param treatment table Treatment config
---@param target number Target entity
---@param zone? number Body zone
function GSW._ApplyTreatmentEffects(key, treatment, target, zone)
    if not treatment.treats then return end

    for _, treat in ipairs(treatment.treats) do
        local condition = treat.condition
        local effectiveness = treat.effectiveness or 1.0

        if condition == "external_bleeding" then
            if key == "tourniquet" then
                -- Tourniquet: stop all external bleeds on zone
                if zone then
                    GSW.StopExternalBleeding(target, zone)
                    GSW.TrackTourniquet(target, zone)
                end
            elseif key == "txa" then
                -- TXA: systemic - reduce ALL bleed rates by effectiveness %
                local bleeds = GSW.GetBleeds(target)
                for _, bleed in pairs(bleeds) do
                    if not bleed.internal then
                        bleed.rate = bleed.rate * (1.0 - effectiveness)
                    end
                end
            else
                -- Bandage, chest_seal, hemostatic_gauze, israeli_bandage, burn_dressing
                if zone then
                    GSW.ReduceBleeding(target, zone, effectiveness)
                else
                    -- Apply to worst bleed zone
                    local bleeds = GSW.GetBleeds(target)
                    local worstZone, worstRate = nil, 0
                    for _, bleed in pairs(bleeds) do
                        if not bleed.internal and bleed.rate > worstRate then
                            worstZone = bleed.zone
                            worstRate = bleed.rate
                        end
                    end
                    if worstZone then
                        GSW.ReduceBleeding(target, worstZone, effectiveness)
                    end
                end
            end

        elseif condition == "internal_bleeding" then
            if key == "txa" then
                -- TXA: systemic internal bleed reduction
                local bleeds = GSW.GetBleeds(target)
                for _, bleed in pairs(bleeds) do
                    if bleed.internal then
                        bleed.rate = bleed.rate * (1.0 - effectiveness)
                    end
                end
            else
                GSW.ReduceInternalBleeding(target, effectiveness)
            end

        elseif condition == "fracture" then
            if zone then
                GSW.SplintFracture(target, zone)
            end

        elseif condition == "pneumothorax" then
            local vitals = GSW.GetVitals(target)
            vitals.pneumothorax_severity = vitals.pneumothorax_severity * (1.0 - effectiveness)
            if vitals.pneumothorax_severity < 0.1 then
                vitals.has_pneumothorax = false
                vitals.pneumothorax_severity = 0
            end

        elseif condition == "pain" then
            local reduction = (treat.effectiveness or 0.4) * 100
            local vitals = GSW.GetVitals(target)
            vitals.pain = math.max(0, vitals.pain - reduction)

        elseif condition == "blood_loss" then
            local amount = treat.restore_amount or 500
            local rate = treat.restore_rate or 10
            -- Gradual blood restoration
            GSW._StartBloodRestoration(target, amount, rate)

        elseif condition == "cardiac_arrest" then
            if key == "defibrillator" then
                GSW.ResolveCardiacArrest(target)
            elseif key == "cpr" then
                -- CPR sustains but doesn't resolve
                local vitals = GSW.GetVitals(target)
                local cardiacCfg = Config.Effects and Config.Effects.cardiac or {}
                local sustainTime = cardiacCfg.arrest and cardiacCfg.arrest.cpr_sustain_time or 30000
                vitals.cardiac_arrest_time = GetGameTimer() - sustainTime  -- Buy time
                vitals.consciousness = math.min(vitals.consciousness + 5, 15)
            end

        elseif condition == "unconsciousness" then
            if treat.consciousness_boost then
                GSW.BoostConsciousness(target, treat.consciousness_boost)
            end

        elseif condition == "infection" then
            -- Antibiotics: clear early-stage infection
            if GSW.ClearInfection then
                local stage = GSW.GetInfectionStage and GSW.GetInfectionStage(target)
                -- Only clear if not full sepsis (sepsis needs surgery + IV antibiotics)
                if stage and stage ~= "sepsis" then
                    GSW.ClearInfection(target)
                elseif stage == "sepsis" then
                    -- Partial improvement — slow sepsis progression
                    local vitals = GSW.GetVitals(target)
                    vitals.pain = math.max(0, vitals.pain - 10)
                end
            end

        elseif condition == "hypothermia" then
            -- Survival blanket: gradual rewarming
            local tempRestore = treat.temp_restore or 2.0
            local duration = treat.duration or 600000
            GSW._StartRewarming(target, tempRestore, duration)
        end
    end

    -- Apply side effects
    if treatment.side_effects then
        for _, se in ipairs(treatment.side_effects) do
            if se.type == "pain" then
                GSW.AddPain(target, se.magnitude or 0)
            elseif se.type == "heart_rate_increase" then
                local vitals = GSW.GetVitals(target)
                vitals.heart_rate = vitals.heart_rate + (se.magnitude or 0)
            elseif se.type == "respiratory_depression" then
                -- Reduce SpO2 over duration (morphine side effect)
                local magnitude = se.magnitude or 0.1
                local duration = se.duration or 300000
                GSW._StartRespiratoryDepression(target, magnitude, duration)
            elseif se.type == "consciousness_reduction" then
                -- Immediate consciousness drop (sedation)
                local vitals = GSW.GetVitals(target)
                vitals.consciousness = math.max(0, vitals.consciousness - (se.magnitude or 0))
            end
        end
    end

    -- Clear infection if surgical kit used
    if key == "surgical_kit" and GSW.ClearInfection then
        GSW.ClearInfection(target)
    end
end

--- Gradual blood restoration (blood bag / saline)
---@param entity number
---@param totalAmount number mL to restore
---@param rate number mL per second
function GSW._StartBloodRestoration(entity, totalAmount, rate)
    local remaining = totalAmount

    GSW.NewThread(1000, function()
        if remaining <= 0 then return "done" end
        if not DoesEntityExist(entity) or IsEntityDead(entity) then return "entity_gone" end

        local amount = math.min(rate, remaining)
        GSW.ModifyBlood(entity, amount)
        remaining = remaining - amount
    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
    })
end

--- Respiratory depression from opioids (morphine)
--- Gradually reduces SpO2 over the duration
---@param entity number
---@param magnitude number Fraction of SpO2 reduction (0.15 = 15%)
---@param duration number Duration in ms
function GSW._StartRespiratoryDepression(entity, magnitude, duration)
    local endTime = GetGameTimer() + duration
    local tickRate = 2000  -- every 2 seconds

    GSW.NewThread(tickRate, function()
        if GetGameTimer() >= endTime then return "done" end
        if not DoesEntityExist(entity) or IsEntityDead(entity) then return "entity_gone" end

        local vitals = GSW.GetVitals(entity)
        -- Reduce SpO2 slightly each tick, proportional to magnitude
        local reduction = magnitude * (tickRate / duration) * 100
        vitals.spo2 = math.max(85, (vitals.spo2 or 99) - reduction)
        -- Also slightly reduce respiratory rate
        vitals.resp_rate = math.max(8, (vitals.resp_rate or 16) - reduction * 0.5)
    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
    })
end

--- Gradual rewarming from survival blanket
---@param entity number
---@param totalDegrees number Degrees C to restore
---@param duration number Duration in ms
function GSW._StartRewarming(entity, totalDegrees, duration)
    local endTime = GetGameTimer() + duration
    local tickRate = 5000  -- every 5 seconds

    GSW.NewThread(tickRate, function()
        if GetGameTimer() >= endTime then return "done" end
        if not DoesEntityExist(entity) or IsEntityDead(entity) then return "entity_gone" end

        local vitals = GSW.GetVitals(entity)
        local increment = totalDegrees * (tickRate / duration)
        vitals.body_temp = math.min(37.0, (vitals.body_temp or 37.0) + increment)
    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
    })
end

--- Simple notification helper
---@param msg string
function GSW.Notify(msg)
    SetNotificationTextEntry("STRING")
    AddTextComponentSubstringPlayerName(msg)
    DrawNotification(false, false)
end

--- Check if player is currently treating someone
---@return boolean
function GSW.IsTreating()
    return ActiveTreatments[PlayerId()] ~= nil
end
