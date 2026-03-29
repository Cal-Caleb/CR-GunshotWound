--[[
    Respiratory System
    Monitors SpO2 from vitals and applies hypoxia effects.
    SpO2 is driven by pneumothorax, blood loss, and airway damage.
    Thresholds: mild (94%), moderate (88%), severe (80%), critical (70%).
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
                GSW.ClearFX("respiratory")
                goto continue
            end

            local vitals = GSW.GetVitals(ped)
            local spo2 = vitals.spo2
            local respCfg = Config.Effects and Config.Effects.respiratory or {}

            if spo2 >= (respCfg.mild_hypoxia or 94) then
                GSW.ClearFX("respiratory")
                goto continue
            end

            local fx = {}

            if spo2 < (respCfg.critical_hypoxia or 70) then
                -- Critical hypoxia
                local cfg = respCfg.critical_effects or {}
                -- Rapid consciousness drain handled by vitals.lua
                fx.screen_alpha = 200
                fx.force_ragdoll = true
                fx.disable_controls = true

            elseif spo2 < (respCfg.severe_hypoxia or 80) then
                -- Severe hypoxia
                local cfg = respCfg.severe_effects or {}
                fx.screen_alpha = cfg.screen_tint_alpha or 120
                fx.movement_penalty = cfg.movement_penalty or 0.40
                fx.timecycle = "MP_job_load"
                fx.timecycle_intensity = 0.4

                -- Ragdoll chance
                if cfg.force_ragdoll_chance then
                    if math.random(1, cfg.force_ragdoll_chance) == 1 then
                        if not IsPedRagdoll(ped) then
                            SetPedToRagdoll(ped, 2000, 2000, 0, true, true, false)
                        end
                    end
                end

            elseif spo2 < (respCfg.moderate_hypoxia or 88) then
                -- Moderate hypoxia
                local cfg = respCfg.moderate_effects or {}
                fx.screen_alpha = cfg.screen_tint_alpha or 60
                fx.movement_penalty = cfg.movement_penalty or 0.75
                fx.timecycle = "MP_job_load"
                fx.timecycle_intensity = 0.2

            else
                -- Mild hypoxia
                local cfg = respCfg.mild_effects or {}
                fx.screen_alpha = cfg.screen_tint_alpha or 20
                fx.movement_penalty = cfg.movement_penalty or 0.95
            end

            GSW.RequestFX("respiratory", fx)

            ::continue::
        end
    end)
end)
