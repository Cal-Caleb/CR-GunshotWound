--[[
    Pain Effect System
    Reads the entity's pain level from vitals and applies appropriate FX
    to the local player. Pain levels: mild, moderate, severe, extreme.

    Pain values are managed by vitals.lua (AddPain, decay).
    This system only reads pain and applies visual/physical effects.
]]

GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(500)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then
                goto continue
            end

            if not GSW.HasVitals(ped) then
                GSW.ClearFX("pain")
                goto continue
            end

            local vitals = GSW.GetVitals(ped)
            local pain = vitals.pain
            local painCfg = Config.Effects and Config.Effects.pain or {}
            local thresholds = painCfg.effects or {}

            if pain < (thresholds.mild or 20) then
                GSW.ClearFX("pain")
                goto continue
            end

            local fx = {}

            if pain >= (thresholds.extreme or 90) then
                -- Extreme pain
                local cfg = painCfg.extreme_effects or {}
                fx.camera_shake_intensity = cfg.camera_shake_intensity or 0.4
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = cfg.movement_penalty or 0.35
                fx.aim_penalty = cfg.aim_penalty or 0.9

                -- Faint chance
                local faintChance = cfg.faint_chance or 15
                if math.random(1, faintChance) == 1 then
                    if not IsPedRagdoll(ped) then
                        SetPedToRagdoll(ped, 3000, 3000, 0, true, true, false)
                    end
                end

                -- Vocalization
                if cfg.vocalization and cfg.vocalization.enabled then
                    if math.random(1, cfg.vocalization.chance or 5) == 1 then
                        PlayPain(ped, 25, 0.0, true)
                    end
                end

            elseif pain >= (thresholds.severe or 70) then
                -- Severe pain
                local cfg = painCfg.severe_effects or {}
                fx.camera_shake_intensity = cfg.camera_shake_intensity or 0.25
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = cfg.movement_penalty or 0.60
                fx.aim_penalty = cfg.aim_penalty or 0.6

                -- Stumble
                if cfg.stumble and cfg.stumble.enabled then
                    if math.random(1, cfg.stumble.chance or 15) == 1 then
                        if not IsPedRagdoll(ped) then
                            SetPedToRagdoll(ped, 500, 500, 0, true, true, false)
                        end
                    end
                end

                -- Vocalization
                if cfg.vocalization and cfg.vocalization.enabled then
                    if math.random(1, cfg.vocalization.chance or 10) == 1 then
                        PlayPain(ped, 15, 0.0, true)
                    end
                end

            elseif pain >= (thresholds.moderate or 45) then
                -- Moderate pain
                local cfg = painCfg.moderate_effects or {}
                fx.camera_shake_intensity = cfg.camera_shake_intensity or 0.1
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = cfg.movement_penalty or 0.80
                fx.aim_penalty = cfg.aim_penalty or 0.3

                -- Vocalization
                if cfg.vocalization and cfg.vocalization.enabled then
                    if math.random(1, cfg.vocalization.chance or 30) == 1 then
                        PlayPain(ped, 8, 0.0, true)
                    end
                end

            else
                -- Mild pain
                local cfg = painCfg.mild_effects or {}
                fx.camera_shake_intensity = cfg.camera_shake_intensity or 0.03
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = cfg.movement_penalty or 0.95
                fx.aim_penalty = cfg.aim_penalty or 0.1
            end

            GSW.RequestFX("pain", fx)

            ::continue::
        end
    end)
end)

--- Apply aim sway based on current aim penalty (runs every frame when aiming)
GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(0)

            local ped = PlayerPedId()
            if IsPlayerFreeAiming(PlayerId()) and GSW.HasVitals(ped) then
                local vitals = GSW.GetVitals(ped)
                local painCfg = Config.Effects and Config.Effects.pain or {}
                local thresholds = painCfg.effects or {}
                local pain = vitals.pain

                local aimPenalty = 0
                if pain >= (thresholds.extreme or 90) then
                    aimPenalty = (painCfg.extreme_effects or {}).aim_penalty or 0.9
                elseif pain >= (thresholds.severe or 70) then
                    aimPenalty = (painCfg.severe_effects or {}).aim_penalty or 0.6
                elseif pain >= (thresholds.moderate or 45) then
                    aimPenalty = (painCfg.moderate_effects or {}).aim_penalty or 0.3
                elseif pain >= (thresholds.mild or 20) then
                    aimPenalty = (painCfg.mild_effects or {}).aim_penalty or 0.1
                end

                -- Check fracture aim penalty too
                local fractures = GSW.GetAllFractures(ped)
                for zone, frac in pairs(fractures) do
                    if not frac.splinted then
                        local fracCfg = Config.Effects and Config.Effects.fracture or {}
                        if zone == 4 or zone == 5 then  -- Arms
                            aimPenalty = math.max(aimPenalty, (fracCfg.arm or {}).aim_sway_multiplier or 3.0)
                        elseif zone == 6 then  -- Hands
                            aimPenalty = math.max(aimPenalty, (fracCfg.hand or {}).aim_sway_multiplier or 2.0)
                        end
                    end
                end

                if aimPenalty > 0 then
                    SetPlayerWeaponDamageModifier(PlayerId(), 1.0)
                    -- Apply weapon sway via accuracy reduction
                    SetPlayerWeaponDefenseModifier(PlayerId(), math.max(0.1, 1.0 - aimPenalty))
                end
            end
        end
    end)
end)
