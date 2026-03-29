--[[
    Consciousness System
    Reads consciousness level from vitals and applies discrete state effects.
    Levels: Normal (70-100), Dazed (40-69), Semiconscious (20-39),
            Unconscious (1-19), Dead (0).

    Only applies FX to the local player. NPC behavior is handled by
    the AI system setting tasks/ragdoll directly.
]]

local CurrentLevel = "normal"
local BlackoutEndTime = 0  -- For intermittent blackouts

GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(250)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then
                CurrentLevel = "normal"
                goto continue
            end

            if not GSW.HasVitals(ped) then
                GSW.ClearFX("consciousness")
                CurrentLevel = "normal"
                goto continue
            end

            local vitals = GSW.GetVitals(ped)
            local con = vitals.consciousness
            local conCfg = Config.Effects and Config.Effects.consciousness or {}
            local levels = conCfg.levels or {}

            -- Determine consciousness level
            local level = "normal"
            if con <= 0 then
                level = "dead"
            elseif con <= (levels.unconscious and levels.unconscious.max or 19) then
                level = "unconscious"
            elseif con <= (levels.semiconscious and levels.semiconscious.max or 39) then
                level = "semiconscious"
            elseif con <= (levels.dazed and levels.dazed.max or 69) then
                level = "dazed"
            end

            CurrentLevel = level

            -- Apply level-specific effects
            if level == "normal" then
                GSW.ClearFX("consciousness")
                goto continue
            end

            local fx = {}
            local levelCfg = levels[level] or {}

            if level == "unconscious" then
                fx.force_ragdoll = true
                fx.screen_alpha = 255
                fx.disable_controls = true
                if levelCfg.audio_muffle then
                    fx.audio_mode = 2
                end

                -- NPC: set to ragdoll
                if ped ~= PlayerPedId() then
                    if not IsPedRagdoll(ped) then
                        SetPedToRagdoll(ped, 10000, 10000, 0, true, true, false)
                    end
                end

            elseif level == "semiconscious" then
                fx.camera_shake_intensity = levelCfg.camera_shake or 0.3
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = levelCfg.movement_penalty or 0.40

                if levelCfg.cant_sprint then
                    -- Handled in the per-frame control loop
                end

                if levelCfg.timecycle then
                    fx.timecycle = levelCfg.timecycle.name
                    fx.timecycle_intensity = levelCfg.timecycle.intensity
                end

                if levelCfg.audio_muffle then
                    fx.audio_mode = 2
                end

                -- Intermittent blackouts
                if levelCfg.intermittent_blackout and levelCfg.intermittent_blackout.enabled then
                    if GetGameTimer() < BlackoutEndTime then
                        fx.screen_alpha = 255
                        fx.disable_controls = true
                        fx.force_ragdoll = true
                    else
                        local chance = levelCfg.intermittent_blackout.chance or 8
                        if math.random(1, chance) == 1 then
                            local duration = math.random(
                                levelCfg.intermittent_blackout.duration_min or 2000,
                                levelCfg.intermittent_blackout.duration_max or 5000
                            )
                            BlackoutEndTime = GetGameTimer() + duration
                        end
                    end
                end

            elseif level == "dazed" then
                fx.camera_shake_intensity = levelCfg.camera_shake or 0.1
                fx.camera_shake = "HAND_SHAKE"
                fx.movement_penalty = levelCfg.movement_penalty or 0.80

                if levelCfg.timecycle then
                    fx.timecycle = levelCfg.timecycle.name
                    fx.timecycle_intensity = levelCfg.timecycle.intensity
                end
            end

            GSW.RequestFX("consciousness", fx)

            ::continue::
        end
    end)

    -- Sprint disable for semiconscious (per-frame)
    Citizen.CreateThread(function()
        while true do
            Wait(0)
            if CurrentLevel == "semiconscious" or CurrentLevel == "unconscious" then
                DisableControlAction(0, 21, true)  -- Sprint
            end
        end
    end)
end)

--- Get current consciousness level name
---@return string
function GSW.GetConsciousnessLevel()
    return CurrentLevel
end

--- Apply consciousness effects to an NPC
---@param entity number
function GSW.ApplyNPCConsciousness(entity)
    if not GSW.HasVitals(entity) then return end
    local vitals = GSW.GetVitals(entity)

    if vitals.consciousness <= 19 then
        if DoesEntityExist(entity) and not IsPedRagdoll(entity) then
            SetPedToRagdoll(entity, 10000, 10000, 0, true, true, false)
        end
    elseif vitals.consciousness <= 39 then
        -- Semiconscious NPC: stagger
        if DoesEntityExist(entity) and not IsPedRagdoll(entity) then
            if math.random(1, 8) == 1 then
                SetPedToRagdoll(entity, 1000, 1000, 0, true, true, false)
            end
        end
    end
end
