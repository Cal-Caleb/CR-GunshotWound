--[[
    Debug Tools
    Provides /gd debug command for testing the wound/medical system.
    Only active when Config.System.debug_mode is enabled.
    Requires password authentication.
]]

local DebugAuthenticated = false

-- Admin heal event (triggered server-side by /gswheal)
RegisterNetEvent("GSW:AdminHeal")
AddEventHandler("GSW:AdminHeal", function()
    local ped = PlayerPedId()
    GSW.RemoveVitals(ped)
    GSW.ClearWoundRecord(ped)
    GSW.ResetAllFX()
    GSW.TerminateThreadsByEntity(ped, "admin_heal")
    GSW.Notify("~g~You have been healed by an admin")
end)

-- Debug command: /gd [subcommand] [args...]
RegisterCommand("gd", function(_, args)
    local sys = Config.System or {}
    if not sys.debug_mode then
        GSW.Notify("~r~Debug mode is disabled")
        return
    end

    -- Require authentication first
    if not DebugAuthenticated then
        if args[1] == "auth" and args[2] == sys.debug_password then
            DebugAuthenticated = true
            GSW.Notify("~g~Debug mode authenticated")
        else
            GSW.Notify("~r~Use: /gd auth [password]")
        end
        return
    end

    local cmd = args[1]

    if cmd == "help" then
        GSW.Notify("~b~=== GSW Debug Commands ===")
        GSW.Notify("~w~/gd shoot [wound] - Simulate wound on self")
        GSW.Notify("~w~/gd pain [amount] - Add pain")
        GSW.Notify("~w~/gd bleed [rate] - Add bleed")
        GSW.Notify("~w~/gd blood [amount] - Set blood volume")
        GSW.Notify("~w~/gd fracture [zone] - Apply fracture")
        GSW.Notify("~w~/gd concussion [1-3] - Apply concussion")
        GSW.Notify("~w~/gd arrest - Trigger cardiac arrest")
        GSW.Notify("~w~/gd pneumo [severity] - Set pneumothorax")
        GSW.Notify("~w~/gd heal - Full heal")
        GSW.Notify("~w~/gd kill - Kill player")
        GSW.Notify("~w~/gd vitals - Dump vitals")
        GSW.Notify("~w~/gd threads - Show active threads")
        GSW.Notify("~w~/gd entities - Show tracked entities")

    elseif cmd == "shoot" then
        local woundType = args[2] or "9MM-GSW"
        local ped = PlayerPedId()
        local woundData = Wounds[woundType]
        if not woundData then
            GSW.Notify("~r~Unknown wound type: " .. woundType)
            return
        end

        -- Simulate a hit
        local hitData = {
            entity = ped,
            shooter = ped,
            weapon_hash = 0,
            weapon_data = {
                wound = woundType,
                name = "Debug",
                has_impact = true,
                can_penetrate = true,
                is_deep_pen = false,
            },
            wound_data = woundData,
            bone_zone = tonumber(args[3]) or 2,
            bone_group_data = BoneGroups[tonumber(args[3]) or 2] or {},
            armor_data = {},
            impact_side = 0,
            local_hit_coords = vector3(0, 0, 0),
            local_shooter_coords = vector3(0, 1, 0),
            distance = 5.0,
            time = GetGameTimer(),
        }
        GSW.ProcessWound(hitData)
        GSW.Notify("~g~Simulated " .. woundType .. " on zone " .. (args[3] or "2"))

    elseif cmd == "pain" then
        local amount = tonumber(args[2]) or 30
        GSW.AddPain(PlayerPedId(), amount)
        GSW.Notify("~o~Added " .. amount .. " pain")

    elseif cmd == "bleed" then
        local rate = tonumber(args[2]) or 5
        GSW.AddBleed(PlayerPedId(), {
            zone = tonumber(args[3]) or 2,
            rate = rate,
            arterial = args[4] == "arterial",
            internal = args[4] == "internal",
        })
        GSW.Notify("~r~Added bleed @ " .. rate .. " mL/s")

    elseif cmd == "blood" then
        local amount = tonumber(args[2]) or 5000
        local vitals = GSW.GetVitals(PlayerPedId())
        vitals.blood_volume = math.clamp(amount, 0, vitals.max_blood)
        GSW.Notify("~b~Blood set to " .. amount .. " mL")

    elseif cmd == "fracture" then
        local zone = tonumber(args[2]) or 7
        GSW.ApplyFracture(PlayerPedId(), zone)
        GSW.Notify("~o~Fracture applied to zone " .. zone)

    elseif cmd == "concussion" then
        local level = tonumber(args[2]) or 2
        GSW.ApplyConcussion(PlayerPedId(), level, nil)
        GSW.Notify("~o~Concussion applied (level " .. level .. ")")

    elseif cmd == "arrest" then
        GSW.TriggerCardiacArrest(PlayerPedId())
        GSW.Notify("~r~Cardiac arrest triggered")

    elseif cmd == "pneumo" then
        local severity = tonumber(args[2]) or 0.5
        GSW.SetPneumothorax(PlayerPedId(), severity)
        GSW.Notify("~r~Pneumothorax set to " .. severity)

    elseif cmd == "heal" then
        local ped = PlayerPedId()
        GSW.RemoveVitals(ped)
        GSW.ClearWoundRecord(ped)
        GSW.ResetAllFX()
        GSW.TerminateThreadsByEntity(ped, "debug_heal")
        GSW.Notify("~g~Fully healed")

    elseif cmd == "kill" then
        SetEntityHealth(PlayerPedId(), 0)
        GSW.Notify("~r~Killed")

    elseif cmd == "vitals" then
        local ped = PlayerPedId()
        if not GSW.HasVitals(ped) then
            GSW.Notify("~w~No vitals tracked")
            return
        end
        local v = GSW.GetVitals(ped)
        print(string.format("[GSW DEBUG] Blood: %.0f/%d | HR: %.0f | BP: %.0f/%.0f | SpO2: %.0f%% | Pain: %.0f | Con: %.0f | Shock: %d | Arrest: %s | Pneumo: %s (%.2f)",
            v.blood_volume, v.max_blood, v.heart_rate, v.systolic_bp, v.diastolic_bp,
            v.spo2, v.pain, v.consciousness, v.shock_stage,
            tostring(v.in_cardiac_arrest), tostring(v.has_pneumothorax), v.pneumothorax_severity))
        GSW.Notify("~w~Vitals dumped to F8 console")

    elseif cmd == "threads" then
        local count = GSW.GetActiveThreadCount()
        GSW.Notify("~w~Active threads: " .. count)
        print("[GSW DEBUG] Active threads: " .. count)

    elseif cmd == "entities" then
        local tracked = GSW.GetAllTrackedEntities()
        local count = GSW.TableCount(tracked)
        GSW.Notify("~w~Tracked entities: " .. count)
        for entity, _ in pairs(tracked) do
            local isPlayer = entity == PlayerPedId()
            print(string.format("[GSW DEBUG] Entity %d %s", entity, isPlayer and "(PLAYER)" or ""))
        end

    else
        GSW.Notify("~w~Use /gd help for commands")
    end
end, false)
