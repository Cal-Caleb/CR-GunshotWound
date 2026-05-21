--[[
    Hemorrhagic Shock Effect System
    Reads shock_stage from vitals (0-4) and applies stage-specific effects.
    Shock stages are calculated by vitals.lua based on blood loss percentage.

    Stages:
      0 = None
      1 = Compensated (up to 15% loss)
      2 = Mild (15-30% loss)
      3 = Moderate (30-40% loss)
      4 = Severe / Decompensated (40%+ loss)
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
                GSW.ClearFX("shock")
                goto continue
            end

            local vitals = GSW.GetVitals(ped)
            local stage = vitals.shock_stage
            local shockCfg = Config.Effects and Config.Effects.shock or {}
            local stages = shockCfg.stages or {}

            if stage <= 0 then
                GSW.ClearFX("shock")
                goto continue
            end

            local fx = {}

            if stage >= 4 then
                -- Severe / Decompensated
                local cfg = stages.severe or {}
                if cfg.timecycle then
                    fx.timecycle = cfg.timecycle.name
                    fx.timecycle_intensity = cfg.timecycle.intensity
                end
                fx.movement_penalty = cfg.movement_penalty or 0.20
                fx.camera_shake_intensity = 0.3
                fx.camera_shake = "HAND_SHAKE"
                fx.audio_mode = 2

            elseif stage >= 3 then
                -- Moderate
                local cfg = stages.moderate or {}
                if cfg.timecycle then
                    fx.timecycle = cfg.timecycle.name
                    fx.timecycle_intensity = cfg.timecycle.intensity
                end
                fx.movement_penalty = cfg.movement_penalty or 0.60
                fx.camera_shake_intensity = 0.2
                fx.camera_shake = "HAND_SHAKE"

            elseif stage >= 2 then
                -- Mild
                local cfg = stages.mild or {}
                if cfg.timecycle then
                    fx.timecycle = cfg.timecycle.name
                    fx.timecycle_intensity = cfg.timecycle.intensity
                end
                fx.movement_penalty = cfg.movement_penalty or 0.85
                fx.camera_shake_intensity = 0.1
                fx.camera_shake = "HAND_SHAKE"

            else
                -- Compensated
                local cfg = stages.compensated or {}
                if cfg.timecycle then
                    fx.timecycle = cfg.timecycle.name
                    fx.timecycle_intensity = cfg.timecycle.intensity
                end
                fx.camera_shake_intensity = 0.05
                fx.camera_shake = "DRUNK_SHAKE"
            end

            GSW.RequestFX("shock", fx)

            ::continue::
        end
    end)
end)
