--[[
    Bleeding System
    Manages active bleeds per entity: arterial, venous, and internal.
    Drains blood from vitals, triggers blood trail decals, and drives
    the blood_loss tier FX for the local player.

    Entity-agnostic: works for players, AI humans, AI animals.
]]

local BleedingEntities = {}  -- [entity] = true (set of entities with active bleeds)

--- Add a bleed to an entity (called from wound_handler)
---@param entity number
---@param bleedData table { zone, rate, arterial, internal, exit_wound, fragmented }
function GSW.AddBleed(entity, bleedData)
    local uid = GSW.TrackBleed(entity, {
        zone = bleedData.zone,
        rate = bleedData.rate,
        arterial = bleedData.arterial or false,
        internal = bleedData.internal or false,
    })

    -- Start bleeding loop for this entity if not already running
    if not BleedingEntities[entity] then
        BleedingEntities[entity] = true
        GSW._StartBleedLoop(entity)
    end
end

--- Start the bleed processing loop for an entity
---@param entity number
function GSW._StartBleedLoop(entity)
    GSW.NewThread(500, function()
        if not DoesEntityExist(entity) or IsEntityDead(entity) then
            return "entity_gone"
        end

        local bleeds = GSW.GetBleeds(entity)
        if GSW.TableCount(bleeds) == 0 then
            BleedingEntities[entity] = nil
            return "no_bleeds"
        end

        local totalRate = 0
        local hasArterial = false

        for uid, bleed in pairs(bleeds) do
            -- Check if tourniquet stops this bleed
            local tq = GSW.GetTourniquet(entity, bleed.zone)
            if tq and not bleed.internal then
                -- Tourniquet active on this zone, skip external bleed
            else
                totalRate = totalRate + bleed.rate
                if bleed.arterial then hasArterial = true end
            end
        end

        -- Drain blood (rate is mL/s, loop runs every 500ms)
        if totalRate > 0 then
            GSW.ModifyBlood(entity, -(totalRate * 0.5))
        end

        -- Blood trail decals for bleeding entities
        if totalRate > 2 and Config.BloodTrails and Config.BloodTrails.enabled then
            local coords = GetEntityCoords(entity)
            TriggerServerEvent("GSW:BloodDecal", coords.x, coords.y, coords.z)
        end

        -- Player-only visual effects based on blood loss tier
        if entity == PlayerPedId() then
            GSW._UpdateBloodLossFX(entity)
        end

    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
        OnTerminate = function(ent)
            BleedingEntities[ent] = nil
            if ent == PlayerPedId() then
                GSW.ClearFX("blood_loss")
            end
        end,
    })
end

--- Calculate and apply blood loss tier FX for the local player
---@param entity number
function GSW._UpdateBloodLossFX(entity)
    local vitals = GSW.GetVitals(entity)
    local bloodPercent = vitals.blood_volume / vitals.max_blood

    local blCfg = Config.Effects and Config.Effects.blood_loss or {}
    local thresholds = blCfg.thresholds or {}
    local tiers = blCfg.tiers or {}

    -- Determine current tier
    local currentTier = nil
    local tierName = nil
    if bloodPercent < (thresholds.tier_5 or 0.10) then
        currentTier = tiers.tier_5
        tierName = "tier_5"
    elseif bloodPercent < (thresholds.tier_4 or 0.30) then
        currentTier = tiers.tier_4
        tierName = "tier_4"
    elseif bloodPercent < (thresholds.tier_3 or 0.50) then
        currentTier = tiers.tier_3
        tierName = "tier_3"
    elseif bloodPercent < (thresholds.tier_2 or 0.70) then
        currentTier = tiers.tier_2
        tierName = "tier_2"
    elseif bloodPercent < (thresholds.tier_1 or 0.90) then
        currentTier = tiers.tier_1
        tierName = "tier_1"
    end

    if not currentTier then
        GSW.ClearFX("blood_loss")
        return
    end

    -- Build FX request from tier config
    local fx = {}

    if currentTier.movement_penalty then
        fx.movement_penalty = currentTier.movement_penalty
    end

    if currentTier.camera_shake then
        fx.camera_shake = currentTier.camera_shake.name
        fx.camera_shake_intensity = currentTier.camera_shake.intensity
    end

    if currentTier.walkstyle then
        fx.walkstyle = currentTier.walkstyle
    end

    -- Screen darkening
    local darkenCfg = blCfg.screen_darken or {}
    if darkenCfg.enabled and currentTier.screen_darken_alpha then
        fx.screen_alpha = currentTier.screen_darken_alpha
    end

    -- Timecycle
    if currentTier.timecycle then
        fx.timecycle = currentTier.timecycle.name
        fx.timecycle_intensity = currentTier.timecycle.intensity
    end

    -- Audio muffle
    if currentTier.audio_muffle and currentTier.audio_muffle.enabled then
        fx.audio_mode = currentTier.audio_muffle.mode or 2
    end

    -- Force unconscious at tier 5
    if currentTier.force_unconscious then
        fx.force_ragdoll = true
        fx.disable_controls = true
    end

    -- Ragdoll chance
    if currentTier.ragdoll and currentTier.ragdoll.enabled then
        local chance = currentTier.ragdoll.chance or 10
        if math.random(1, chance) == 1 then
            local duration = math.random(
                currentTier.ragdoll.min_time or 500,
                currentTier.ragdoll.max_time or 3000
            )
            local ped = PlayerPedId()
            if not IsPedRagdoll(ped) then
                SetPedToRagdoll(ped, duration, duration, 0, true, true, false)
            end
        end
    end

    -- Stumble chance
    if currentTier.stumble and currentTier.stumble.enabled then
        local chance = currentTier.stumble.chance or 10
        if math.random(1, chance) == 1 then
            local ped = PlayerPedId()
            if not IsPedRagdoll(ped) then
                SetPedToRagdoll(ped, 500, 500, 0, true, true, false)
            end
        end
    end

    -- Blackout chance (tier 4+)
    if currentTier.blackout and currentTier.blackout.enabled then
        local chance = currentTier.blackout.chance or 8
        if math.random(1, chance) == 1 then
            local duration = math.random(
                currentTier.blackout.duration_min or 3000,
                currentTier.blackout.duration_max or 8000
            )
            fx.screen_alpha = 255
            fx.disable_controls = true
            fx.force_ragdoll = true
        end
    end

    GSW.RequestFX("blood_loss", fx)
end

--- Reduce bleed rate on a zone (from bandage treatment)
---@param entity number
---@param zone number
---@param effectiveness number 0.0-1.0 reduction
function GSW.ReduceBleeding(entity, zone, effectiveness)
    local bleeds = GSW.GetBleeds(entity)
    for uid, bleed in pairs(bleeds) do
        if bleed.zone == zone and not bleed.internal then
            -- Store original rate for wound re-opening mechanic
            if not bleed.original_rate then
                bleed.original_rate = bleed.rate
            end
            bleed.rate = bleed.rate * (1.0 - effectiveness)
            -- Don't remove bandaged bleeds — keep them at near-zero so they
            -- can be re-opened by sprinting/falls. The bleed loop skips
            -- bleeds with rate < 0.01 anyway (negligible blood loss).
            if bleed.rate < 0.01 then
                bleed.rate = 0.005  -- Residual seepage, re-openable
                bleed.bandaged = true
            end
        end
    end
end

--- Stop all external bleeds on a zone (from tourniquet)
---@param entity number
---@param zone number
function GSW.StopExternalBleeding(entity, zone)
    local bleeds = GSW.GetBleeds(entity)
    for uid, bleed in pairs(bleeds) do
        if bleed.zone == zone and not bleed.internal then
            GSW.RemoveBleed(entity, uid)
        end
    end
end

--- Stop internal bleeding (from surgical kit)
---@param entity number
---@param effectiveness number 0.0-1.0
function GSW.ReduceInternalBleeding(entity, effectiveness)
    local bleeds = GSW.GetBleeds(entity)
    for uid, bleed in pairs(bleeds) do
        if bleed.internal then
            bleed.rate = bleed.rate * (1.0 - effectiveness)
            if bleed.rate < 0.5 then
                GSW.RemoveBleed(entity, uid)
            end
        end
    end
end

-- =========================================================================
-- TOURNIQUET COMPLICATION MONITOR
-- =========================================================================
-- In TCCC, tourniquets are life-saving but time-limited. After ~2 hours,
-- ischemic tissue begins dying. Pain escalates progressively. This creates
-- urgency to convert the tourniquet to a pressure dressing or reach
-- definitive care.
--
-- Timeline:
--   0-30 min:  Mild ischemic pain, manageable
--   30-90 min: Escalating pain, tingling (nerve compression)
--   90+ min:   Severe pain, tissue damage warning
--   120+ min:  Compartment syndrome risk — permanent damage notification
-- =========================================================================
local TQ_CHECK_INTERVAL = 10000  -- Check every 10 seconds
local TQ_PAIN_START     = 30000  -- 30 seconds (scaled from real 30 min)
local TQ_WARN_TIME      = 90000  -- 90 seconds (scaled from real 90 min)
local TQ_DAMAGE_TIME    = 120000 -- 120 seconds (scaled from real 2 hours)

-- Note: times are compressed from real-world for gameplay. Server owners
-- can multiply these in settings.yaml via tourniquet_time_scale.

GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(TQ_CHECK_INTERVAL)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then goto continue end
            if not GSW.HasVitals(ped) then goto continue end

            local record = GSW.GetWoundRecord(ped)
            if not record then goto continue end

            local timeScale = (Config.System and Config.System.tourniquet_time_scale) or 1.0
            local now = GetGameTimer()

            for zone, tq in pairs(record.tourniquets) do
                local elapsed = (now - tq.time) * timeScale

                if elapsed > TQ_DAMAGE_TIME then
                    -- Compartment syndrome — warn player
                    if not tq.damage_warned then
                        GSW.Notify("~r~TOURNIQUET WARNING: " .. (GSW.ZoneNames[zone] or "limb") .. " — tissue damage imminent! Remove or convert.")
                        tq.damage_warned = true
                    end
                    -- Escalating pain every check
                    GSW.AddPain(ped, 8)
                elseif elapsed > TQ_WARN_TIME then
                    -- Severe ischemic pain
                    if not tq.warn_notified then
                        GSW.Notify("~o~Tourniquet on " .. (GSW.ZoneNames[zone] or "limb") .. " causing significant pain.")
                        tq.warn_notified = true
                    end
                    GSW.AddPain(ped, 4)
                elseif elapsed > TQ_PAIN_START then
                    -- Mild ischemic pain ramp
                    GSW.AddPain(ped, 1)
                end
            end

            ::continue::
        end
    end)
end)
