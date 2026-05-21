--[[
    Weapon & Health Overrides
    Disables GTA's default weapon damage and health regeneration so that
    the custom wounding system is the sole authority over entity health.
]]

GSW.OnReady(function()
    -- Disable default weapon damage
    if Config.System and Config.System.disable_default_weapon_damage ~= false then
        Citizen.CreateThread(function()
            while true do
                Wait(0)
                local ped = PlayerPedId()
                if DoesEntityExist(ped) and not IsEntityDead(ped) then
                    -- Keep health at max to prevent GTA damage system from killing
                    local maxHealth = GetEntityMaxHealth(ped)
                    if GetEntityHealth(ped) < maxHealth and GetEntityHealth(ped) > 0 then
                        SetEntityHealth(ped, maxHealth)
                    end
                end
            end
        end)
    end

    -- Disable health regeneration
    if Config.System and Config.System.disable_health_regen ~= false then
        Citizen.CreateThread(function()
            while true do
                Wait(1000)
                local ped = PlayerPedId()
                if DoesEntityExist(ped) then
                    SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
                end
            end
        end)
    end

    -- Read misc config from settings.yaml
    local misc = Config.System or {}

    -- Disable weapon damage override
    if misc.disable_default_weapon_damage ~= false then
        Citizen.CreateThread(function()
            while true do
                Wait(0)
                -- Prevent NPC weapon damage from affecting us through GTA systems
                SetPlayerWeaponDamageModifier(PlayerId(), 0.0)
            end
        end)
    end
end)
