--[[
    Organ Damage System
    Processes organ hits from the wound handler and applies organ-specific
    effects: pneumothorax, cardiac damage, internal bleeding, brain trauma.

    Organ types (from bone_groups.yaml "ot" field):
      1 = Brain, 2 = Eyes, 3 = Airway, 4 = Heart/Lungs,
      5 = Abdominal, 6 = Pelvis, 7 = Major Vessels, 8 = Muscle
]]

--- Apply organ damage to an entity
---@param entity number
---@param organData table { zone, organ_type, organ_name, severity }
function GSW.ApplyOrganDamage(entity, organData)
    local organCfg = Config.Effects and Config.Effects.organ_damage or {}
    local cfg = organCfg[organData.organ_name] or {}

    -- Track the organ damage
    GSW.TrackOrganDamage(entity, organData)

    local organType = organData.organ_type
    local severity = organData.severity

    -- ===== BRAIN (type 1) =====
    if organType == 1 then
        -- Instant consciousness drop
        if cfg.instant_consciousness_drop then
            local vitals = GSW.GetVitals(entity)
            vitals.consciousness = math.max(0, vitals.consciousness - cfg.instant_consciousness_drop * severity)
        end
        -- Lethal at high penetration
        if cfg.lethal_at_penetration and severity >= (cfg.lethal_at_penetration / 4) then
            if DoesEntityExist(entity) and not IsEntityDead(entity) then
                SetEntityHealth(entity, 0)
            end
            return
        end

    -- ===== EYES (type 2) =====
    elseif organType == 2 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        -- Vision effects for player
        if entity == PlayerPedId() and cfg.vision_blur_intensity then
            GSW.RequestFX("consciousness", {
                timecycle = "FocusOut",
                timecycle_intensity = cfg.vision_blur_intensity * severity,
            })
        end

    -- ===== AIRWAY (type 3) =====
    elseif organType == 3 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        -- Airway damage causes fast bleeding
        if cfg.bleed_rate_multiplier then
            GSW.AddBleed(entity, {
                zone = organData.zone,
                rate = 15 * cfg.bleed_rate_multiplier * severity,
                arterial = true,
                internal = false,
            })
        end
        -- Respiratory penalty
        if cfg.respiratory_penalty then
            GSW.SetPneumothorax(entity, severity * cfg.respiratory_penalty)
        end

    -- ===== HEART/LUNGS (type 4) =====
    elseif organType == 4 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        -- Pneumothorax chance
        if cfg.pneumothorax_chance and math.random() < cfg.pneumothorax_chance * severity then
            GSW.SetPneumothorax(entity, severity)
        end
        -- Direct cardiac damage
        if cfg.cardiac_damage_chance and math.random() < cfg.cardiac_damage_chance * severity then
            GSW.TriggerCardiacArrest(entity)
        end

    -- ===== ABDOMINAL (type 5) =====
    elseif organType == 5 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        -- Internal bleeding
        if cfg.internal_bleed_rate then
            GSW.AddBleed(entity, {
                zone = organData.zone,
                rate = cfg.internal_bleed_rate * severity,
                arterial = false,
                internal = true,
            })
        end

    -- ===== PELVIS (type 6) =====
    elseif organType == 6 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        if cfg.internal_bleed_rate then
            GSW.AddBleed(entity, {
                zone = organData.zone,
                rate = cfg.internal_bleed_rate * severity,
                arterial = false,
                internal = true,
            })
        end

    -- ===== MAJOR VESSELS (type 7) =====
    elseif organType == 7 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
        -- Massive hemorrhage
        if cfg.bleed_rate_multiplier then
            GSW.AddBleed(entity, {
                zone = organData.zone,
                rate = 20 * cfg.bleed_rate_multiplier * severity,
                arterial = true,
                internal = false,
            })
        end

    -- ===== MUSCLE (type 8) =====
    elseif organType == 8 then
        if cfg.pain then
            GSW.AddPain(entity, cfg.pain * severity)
        end
    end
end
