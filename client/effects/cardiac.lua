--[[
    Cardiac System
    Monitors heart rate zones and cardiac arrest state.
    Cardiac arrest is triggered by vitals.lua; this system handles
    the player-facing effects and NPC behavior during arrest.
]]

local InCardiacArrest = false

GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(500)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then
                InCardiacArrest = false
                goto continue
            end
            if not GSW.HasVitals(ped) then
                goto continue
            end

            local vitals = GSW.GetVitals(ped)
            local cardiacCfg = Config.Effects and Config.Effects.cardiac or {}
            local zones = cardiacCfg.zones or {}

            -- Cardiac arrest state
            if vitals.in_cardiac_arrest then
                if not InCardiacArrest then
                    InCardiacArrest = true
                end

                -- Full incapacitation during arrest
                GSW.RequestFX("consciousness", {
                    force_ragdoll = true,
                    screen_alpha = 255,
                    disable_controls = true,
                    audio_mode = 2,
                })
                goto continue
            else
                if InCardiacArrest then
                    InCardiacArrest = false
                end
            end

            -- Fatal HR zone
            if vitals.heart_rate >= (zones.fatal or 220) then
                GSW.TriggerCardiacArrest(ped)
            end

            -- Tachycardia effects (non-arrest)
            if vitals.heart_rate >= (zones.tachycardia or 150) then
                GSW.RequestFX("consciousness", {
                    camera_shake_intensity = 0.15,
                    camera_shake = "HAND_SHAKE",
                })
            end

            -- Bradycardia effects
            if vitals.heart_rate > 0 and vitals.heart_rate <= (zones.bradycardia or 50) then
                GSW.RequestFX("consciousness", {
                    movement_penalty = 0.70,
                    timecycle = "CAMERA_BW",
                    timecycle_intensity = 0.2,
                })
            end

            ::continue::
        end
    end)
end)

-- NPC cardiac arrest handler
GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(2000)

            for entity, vitals in pairs(GSW.GetAllTrackedEntities()) do
                if entity ~= PlayerPedId() and DoesEntityExist(entity) and not IsEntityDead(entity) then
                    if vitals.in_cardiac_arrest then
                        if not IsPedRagdoll(entity) then
                            SetPedToRagdoll(entity, 15000, 15000, 0, true, true, false)
                        end
                    end
                end
            end
        end
    end)
end)

--- Check if the local player is in cardiac arrest
---@return boolean
function GSW.IsInCardiacArrest()
    return InCardiacArrest
end
