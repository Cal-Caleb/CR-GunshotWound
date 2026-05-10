---@diagnostic disable: undefined-doc-name, lowercase-global

-- Keep local copies for easier access if needed elsewhere in this file
local ThreadDebug = {}
local BleedDebug = {}
local EntityDebug = {}
local PlayerDebug = {}

---------------------------------------------------------------------------------------------
--                          HELPER FUNCTIONS (PRIVATE)                                     --
---------------------------------------------------------------------------------------------

---Prints out all the data within the table, including any sub tables.
---@param tableToPrint table
---@param indentationLevel number
local function printTableRecursive(tableToPrint, indentationLevel)
    indentationLevel = indentationLevel or 0
    if type(tableToPrint) ~= "table" then
        ColoredPrint(string.rep("  ", indentationLevel) .. "Not a table: " .. tostring(tableToPrint), "red")
        return
    end

    for key, value in pairs(tableToPrint) do
        local indentation = string.rep("  ", indentationLevel)
        local keyString = tostring(key)

        if type(value) == "table" then
            ColoredPrint(indentation .. keyString .. " -->", "Green")
            printTableRecursive(value, indentationLevel + 1)
            ColoredPrint(indentation .. "<-- " .. keyString, "Green")
        else
            local valueType = type(value)
            local valueString = tostring(value)
            local valueColor = "White" -- Default

            if valueType == "boolean" then
                valueColor = "Yellow"
            elseif valueType == "number" then
                valueColor = "Dark_Blue" -- Use underscore as per ColorCodes
            elseif valueType == "string" then
                valueColor = "Purple"
                valueString = "\"" .. valueString .. "\""
            elseif valueType == "nil" then
                valueColor = "Dark_Red"
                valueString = "nil"
            elseif valueType == "function" then
                valueColor = "Blue"
                valueString = "function()"
            end

            ColoredPrint(indentation .. keyString .. ": " .. valueString, valueColor)
        end
    end
end

---Wrapper for printTableRecursive starting at level 1 indentation.
---@param tableToPrint table
function RecursivePrint(tableToPrint)
    ColoredPrint("\n--- Recursive Print Start ---", "yellow")
    printTableRecursive(tableToPrint, 1)
    ColoredPrint("--- Recursive Print End ---\n", "yellow")
end

--- Helper to get nearest ped with feedback
---@param includeDead boolean
---@return Entity | nil
local function getNearestPedSafe(includeDead)
    local playerPed = PlayerPedId()
    local targetPed = GetNearestPed(playerPed, includeDead)
    if not targetPed or targetPed == 0 then
        ColoredPrint("No nearby ped found.", "red")
        return nil
    end
    ColoredPrint("Found nearest ped: " .. targetPed, "green")
    return targetPed
end

---------------------------------------------------------------------------------------------
--                            DEBUG MODULES                                                --
---------------------------------------------------------------------------------------------

---Prints out every thread to console if no threadId is provided, or all that threads data if a threadId is provided.
---@param ThreadId ?string
function ThreadDebug:View(ThreadId)
    local Threads = GetThreads()                         -- Assuming GetThreads() is globally accessible

    if not Threads or GetNITableCount(Threads) == 0 then -- Use GetNITableCount from CFuncts
        ColoredPrint("There are no active debug threads.", "red")
        return
    end

    if not ThreadId or ThreadId == "" or not Threads[ThreadId:upper()] then -- Check if ID is provided and valid
        ColoredPrint("\n--- Active Debug Threads ---", "blue")
        local count = 0
        for id, data in pairs(Threads) do
            local entityInfo = data.Entity and (" (Entity: " .. data.Entity .. ")") or ""
            local lastTick = data.LastTickTime and (" LastTick: " .. data.LastTickTime .. "ms") or ""
            ColoredPrint(" - " .. id .. entityInfo .. lastTick, "white")
            count = count + 1
        end
        ColoredPrint("Total Threads: " .. count, "yellow")
        ColoredPrint("----------------------------\n", "blue")
    else
        ThreadId = ThreadId:upper() -- Ensure uppercase for consistency
        ColoredPrint("\n--- Thread Details: " .. ThreadId .. " ---", "blue")
        printTableRecursive(Threads[ThreadId], 1)
        ColoredPrint("-----------------------------------\n", "blue")
    end
end

---Terminates a specific thread by its ID.
---@param ThreadId string
function ThreadDebug:Terminate(ThreadId)
    if not ThreadId or ThreadId == "" then
        ColoredPrint("Usage: gd <pass> threads term <ThreadId>", "red")
        return
    end
    ThreadId = ThreadId:upper()
    local Threads = GetThreads()
    if Threads and Threads[ThreadId] then
        TerminateThreadById(ThreadId, "Debugger", "Manual termination") -- TerminateThreadById from CThreads
        ColoredPrint("Attempted to terminate thread: " .. ThreadId, "yellow")
    else
        ColoredPrint("Thread ID not found: " .. ThreadId, "red")
    end
end

--- Prints out every bleeding entity to console if no EntityHandle is provided,
--- or details for a specific entity if its EntityHandle is provided.
---@param EntityHandle ?string | number Optional: The handle of the entity to inspect.
function BleedDebug:View(EntityHandle)
    -- Get the bleed data - now assumed to be keyed by Entity Handle
    local Bleeds = GetBleedingEntities()

    -- Check if there's any bleed data at all
    if not Bleeds or GetNITableCount(Bleeds) == 0 then
        ColoredPrint("There are no entities currently tracked as bleeding.", "red")
        return
    end

    local targetEntityHandle = EntityHandle and tonumber(EntityHandle)

    -- Check if a specific entity handle was provided
    if targetEntityHandle then
        -- No need to check DoesEntityExist here first, as the lookup itself will fail if handle is invalid/not bleeding

        -- Directly look up the data using the entity handle as the key
        local bleedData = Bleeds[targetEntityHandle]

        if not bleedData then
            -- Check if the entity handle itself is valid before saying it's not bleeding
            if DoesEntityExist(targetEntityHandle) then
                ColoredPrint(
                    "Entity Handle " .. targetEntityHandle .. " exists but is not currently registered as bleeding.",
                    "yellow")
            else
                ColoredPrint(
                    "Entity Handle " .. targetEntityHandle .. " does not exist or is not registered as bleeding.", "red")
            end
            return
        end

        -- Display data for the specific entity, referencing its handle
        ColoredPrint("\n--- Bleed Details for Entity Handle: " .. targetEntityHandle .. " ---", "blue")
        printTableRecursive(bleedData, 1) -- Display the found data
        ColoredPrint("-----------------------------------------------------\n", "blue")
    else
        -- No specific entity requested, list all bleeding entities
        ColoredPrint("\n--- All Bleeding Entities (from Handle-keyed table) ---", "blue")
        local count = 0
        local playerPedHandle = PlayerPedId() -- Cache player ped handle for comparison

        -- Iterate through the Bleeds table (key is now entityHandle)
        for entityHandle, data in pairs(Bleeds) do
            local entityDesc = ""
            local exists = DoesEntityExist(entityHandle) -- Check if entity still exists

            if exists then
                entityDesc = "Handle: " .. entityHandle
                if entityHandle == playerPedHandle then
                    entityDesc = entityDesc .. " (Player)"
                end
            else
                -- Handle refers to an entity that no longer exists
                entityDesc = "Handle: " .. entityHandle .. " (Not Found / Despawned)"
                -- Optional: You might want to consider cleaning up stale entries like this elsewhere
            end

            -- Print details
            ColoredPrint(
                " - " .. entityDesc ..
                " | Blood: " .. string.format("%.2f", data.Amount or 0) ..
                " | Wounds: " .. (data.Wounds and #data.Wounds or 0), -- Add nil check for Wounds table
                exists and "white" or "grey"                          -- Dim the color if entity doesn't exist anymore
            )
            count = count + 1
        end

        if count == 0 then
            ColoredPrint("No bleeding entities found in the tracked data.", "yellow")
        else
            ColoredPrint("Total Bleeding Entities Tracked: " .. count, "yellow")
        end
        ColoredPrint("-------------------------------------------------------\n", "blue")
    end
end

--- Clears bleeding wounds for a specific entity identified by its EntityHandle.
--- Also removes the corresponding entry from the Handle-keyed tracking table.
---@param EntityHandle string | number The handle of the entity to clear bleeding for.
function BleedDebug:Clear(EntityHandle)
    -- Ensure an entity handle was provided
    if not EntityHandle then
        ColoredPrint("Usage: YourCommandPrefix bleeds clear <EntityHandle>", "red") -- Adjust command prefix if needed
        return
    end

    -- Convert input to a number
    local targetEntityHandle = tonumber(EntityHandle)
    if not targetEntityHandle then
        ColoredPrint("Invalid Entity Handle provided: " .. EntityHandle, "red")
        return
    end

    -- Check if the entity actually exists in the world before trying to clear
    -- This prevents errors if trying to clear a non-existent entity handle
    if not DoesEntityExist(targetEntityHandle) then
        ColoredPrint("Entity with Handle " .. targetEntityHandle .. " does not exist. Cannot clear bleeding.", "red")
        -- We might still want to attempt removing from Bleeds table in case it's a stale entry
    else
        -- Call the function responsible for clearing visual/physical bleeding effects
        ClearEntityBleedingWounds(targetEntityHandle)
        ColoredPrint("Attempted to clear bleeding effects for entity Handle: " .. targetEntityHandle, "green")
    end

    -- Now, clean up the entry in the Bleeds tracking table using the handle directly
    local Bleeds = GetBleedingEntities() -- Get the table
    if Bleeds and Bleeds[targetEntityHandle] then
        -- Remove the entry using the entity handle as the key
        Bleeds[targetEntityHandle] = nil
        ColoredPrint("Removed tracking entry from Bleeds table for Handle: " .. targetEntityHandle, "dark_blue")
    else
        -- No entry was found for this handle, maybe already cleared or never bled significantly
        ColoredPrint(
            "No active bleeding entry found in tracking table for Handle: " .. targetEntityHandle .. " to remove.",
            "yellow")
    end
end

--- Shows info about the nearest ped.
function EntityDebug:Info()
    local targetPed = getNearestPedSafe(false)
    if not targetPed then return end

    local netId = NetIdFromEntity(targetPed)
    local coords = GetEntityCoords(targetPed)
    local health = GetEntityHealth(targetPed)
    local maxHealth = GetEntityMaxHealth(targetPed)
    local armor = GetPedArmour(targetPed)
    local model = GetEntityModel(targetPed)
    local modelName = GetDisplayNameFromVehicleModel(model) -- Works for peds too sometimes, otherwise just shows hash
    local state = GetState(targetPed, "ALL_DEBUG", {})      -- Assuming GetState can fetch all or we adapt it

    ColoredPrint("\n--- Nearest Ped Info (Handle: " .. targetPed .. ") ---", "blue")
    ColoredPrint("  NetID: " .. (netId or "N/A"), "white")
    ColoredPrint(string.format("  Coords: X=%.2f, Y=%.2f, Z=%.2f", coords.x, coords.y, coords.z), "white")
    ColoredPrint(string.format("  Health: %d / %d", health, maxHealth), "white")
    ColoredPrint("  Armor: " .. armor, "white")
    ColoredPrint("  Model: " .. modelName .. " (" .. model .. ")", "white")
    ColoredPrint("  State:", "white")
    -- If GetState can't return all, manually get known states:
    local bloodLevels = GetEntityBloodLevels(targetPed) -- From Bleedout.lua
    local isParalyzed = GetState(targetPed, "IsParalyzed", false)
    local isTBI = GetState(targetPed, "IsTBI", false)
    local inShock = GetState(targetPed, "InShock", false)
    ColoredPrint("    BloodLevels: " .. string.format("%.2f", bloodLevels), "dark_blue")
    ColoredPrint("    IsParalyzed: " .. tostring(isParalyzed), "yellow")
    ColoredPrint("    IsTBI: " .. tostring(isTBI), "yellow")
    ColoredPrint("    InShock: " .. tostring(inShock), "yellow")
    -- Add more known states if needed
    -- printTableRecursive(state, 2) -- Use this if GetState can return the whole state table
    ColoredPrint("---------------------------------------\n", "blue")
end

--- Kills the nearest ped.
function EntityDebug:Kill()
    local targetPed = getNearestPedSafe(false)
    if not targetPed then return end

    SetEntityHealth(targetPed, 0)
    ColoredPrint("Killed nearest ped (Handle: " .. targetPed .. ")", "green")
end

--- Revives the nearest dead ped.
function EntityDebug:Revive()
    local targetPed = getNearestPedSafe(true) -- Find nearest DEAD ped
    if not targetPed then return end
    if not IsEntityDead(targetPed) then
        ColoredPrint("Nearest ped is not dead.", "yellow")
        return
    end

    local coords = GetEntityCoords(targetPed)
    local heading = GetEntityHeading(targetPed)

    ResurrectPed(targetPed)
    SetEntityCoords(targetPed, coords.x, coords.y, coords.z, false, false, false, true)
    SetEntityHeading(targetPed, heading)
    SetPedToRagdoll(targetPed, 1000, 1000, 0, false, false, false) -- Wake them up
    Wait(100)                                                      -- Give time to stabilize
    ClearPedTasksImmediately(targetPed)
    SetEntityHealth(targetPed, GetEntityMaxHealth(targetPed))
    SetPedArmour(targetPed, 0) -- Reset armor just in case

    -- Clear potential lingering effects
    TerminateThreadByEntity(targetPed, "Debugger", "Revived")
    ClearEntityBleedingWounds(targetPed)

    ColoredPrint("Revived nearest dead ped (Handle: " .. targetPed .. ")", "green")
end

--- Cures the nearest ped of effects.
function EntityDebug:Cure()
    local targetPed = getNearestPedSafe(false)
    if not targetPed then return end

    TerminateThreadByEntity(targetPed, "Debugger", "Cured via Debug")
    ClearEntityBleedingWounds(targetPed)
    if IsPedRagdoll(targetPed) then
        ClearPedTasksImmediately(targetPed) -- Try to force them up
    end
    -- Reset specific effects if needed (walkstyle, screen effects if it was player)
    ResetPedMovementClipset(targetPed, 0.0)
    -- Note: Can't easily stop screen shake/overlays applied *to the player* when curing an NPC

    ColoredPrint("Attempted to cure nearest ped (Handle: " .. targetPed .. ")", "green")
end

--- Shows info about the player.
function PlayerDebug:Info()
    local playerPed = PlayerPedId()
    local netId = NetIdFromEntity(playerPed)
    local coords = GetEntityCoords(playerPed)
    local health = GetEntityHealth(playerPed)
    local maxHealth = GetEntityMaxHealth(playerPed)
    local armor = GetPedArmour(playerPed)
    local currentWeaponHash = GetSelectedPedWeapon(playerPed)
    local currentWeaponName = "N/A"
    if currentWeaponHash ~= GetHashKey("WEAPON_UNARMED") then
        -- Attempt to find the name (requires mapping or external resource usually)
        -- For now, just show the hash
        currentWeaponName = "Hash: " .. currentWeaponHash
    end
    local ammo = GetAmmoInPedWeapon(playerPed, currentWeaponHash)
    local state = GetState(playerPed, "ALL_DEBUG", {}) -- Adapt if needed

    ColoredPrint("\n--- Player Info (Handle: " .. playerPed .. ") ---", "blue")
    ColoredPrint("  NetID: " .. (netId or "N/A"), "white")
    ColoredPrint(string.format("  Coords: X=%.2f, Y=%.2f, Z=%.2f", coords.x, coords.y, coords.z), "white")
    ColoredPrint(string.format("  Health: %d / %d", health, maxHealth), "white")
    ColoredPrint("  Armor: " .. armor, "white")
    ColoredPrint("  Weapon: " .. currentWeaponName .. " | Ammo: " .. ammo, "white")
    ColoredPrint("  State:", "white")
    -- Manually get known states:
    local bloodLevels = GetEntityBloodLevels(playerPed)
    local isParalyzed = GetState(playerPed, "IsParalyzed", false)
    local isTBI = GetState(playerPed, "IsTBI", false)
    local inShock = GetState(playerPed, "InShock", false)
    ColoredPrint("    BloodLevels: " .. string.format("%.2f", bloodLevels), "dark_blue")
    ColoredPrint("    IsParalyzed: " .. tostring(isParalyzed), "yellow")
    ColoredPrint("    IsTBI: " .. tostring(isTBI), "yellow")
    ColoredPrint("    InShock: " .. tostring(inShock), "yellow")
    -- printTableRecursive(state, 2) -- If GetState supports it
    ColoredPrint("------------------------------------\n", "blue")
end

--- Cures the player of effects.
function PlayerDebug:Cure()
    local playerPed = PlayerPedId()
    TerminateThreadByEntity(playerPed, "Debugger", "Requested Cure")
    ClearEntityBleedingWounds(playerPed)
    StopGameplayCamShaking(false)
    ResetPedMovementClipset(playerPed, 0.0)
    AnimpostfxStop('Dont_tazeme_bro') -- Stop shock effect visual
    AnimpostfxStopAll()               -- Stop any other lingering screen effects
    SetScreenOverlay(0, 0, 0, 0, 500) -- Fade out any color overlay
    SetAudioSpecialEffectMode(0)      -- Reset audio effects
    EnableAllControlActions(0)        -- Re-enable controls if disabled
    if IsEntityDead(playerPed) then   -- If dead, revive
        local coords = GetEntityCoords(playerPed)
        local heading = GetEntityHeading(playerPed)
        ResurrectPed(playerPed)
        SetEntityCoords(playerPed, coords.x, coords.y, coords.z, false, false, false, true)
        SetEntityHeading(playerPed, heading)
        Wait(100)
        ClearPedTasksImmediately(playerPed)
        SetEntityHealth(playerPed, GetEntityMaxHealth(playerPed))
    end
    ClearEntityWoundsTable(playerPed)
    ColoredPrint("Player cured and effects reset.", "green")
end

--- Teleports player to map waypoint.
function PlayerDebug:TeleportToWaypoint()
    local waypoint = GetFirstBlipInfoId(8) -- 8 = Waypoint Blip Type

    if DoesBlipExist(waypoint) then
        local waypointCoords = GetBlipInfoIdCoord(waypoint)
        local playerPed = PlayerPedId()
        local success, groundZ = GetGroundZFor_3dCoord(waypointCoords.x, waypointCoords.y, 1000.0, false)
        local targetZ = success and groundZ or
            waypointCoords
            .z                                                                                                   -- Use ground Z if found, otherwise keep original Z

        SetEntityCoords(playerPed, waypointCoords.x, waypointCoords.y, targetZ + 0.5, false, false, false, true) -- Add 0.5 to avoid clipping slightly
        ColoredPrint(
            string.format("Teleported to waypoint at X=%.2f, Y=%.2f, Z=%.2f", waypointCoords.x, waypointCoords.y, targetZ),
            "green")
    else
        ColoredPrint("No waypoint set on the map.", "red")
    end
end

--- Gives the player a weapon.
---@param weaponName string
---@param ammoCount ?string | number
function PlayerDebug:GiveWeapon(weaponName, ammoCount)
    if not weaponName or weaponName == "" then
        ColoredPrint("Usage: gd <pass> player givewep <WeaponName> [AmmoCount]", "red")
        return
    end

    local weaponHash = GetHashKey(weaponName)
    if not IsWeaponValid(weaponHash) then
        ColoredPrint("Invalid weapon name: " .. weaponName, "red")
        return
    end

    local ammo = tonumber(ammoCount) or 250 -- Default ammo if not specified or invalid
    local playerPed = PlayerPedId()

    GiveWeaponToPed(playerPed, weaponHash, ammo, false, true) -- Give weapon, select it
    ColoredPrint("Gave player weapon: " .. weaponName .. " with " .. ammo .. " ammo.", "green")
end

---------------------------------------------------------------------------------------------
--                            RIOT/CHAOS MODE (Existing)                                   --
---------------------------------------------------------------------------------------------
local riotMode = false
local chaosMode = false
local armedPeds = {}
local weapons = { `WEAPON_HAMMER`, `WEAPON_BAT`, `WEAPON_KNUCKLE`, `WEAPON_WRENCH`, `WEAPON_CROWBAR`, `WEAPON_KNIFE`,
    `WEAPON_BOTTLE`, `WEAPON_DAGGER`, `WEAPON_SWITCHBLADE`, `WEAPON_BATTLEAXE`, `WEAPON_HATCHET`, `WEAPON_MACHETE`,
    `WEAPON_PISTOL`, `weapon_pistol_mk2`, `WEAPON_COMBATPISTOL`, `WEAPON_APPISTOL`, `WEAPON_MICROSMG`, `WEAPON_SMG`,
    `WEAPON_ASSAULTSMG`, `WEAPON_SNSPISTOL`, `WEAPON_VINTAGEPISTOL`, `WEAPON_COMBATPDW`, `WEAPON_MARKSMANPISTOL`,
    `WEAPON_MINISMG`, `WEAPON_MUSKET`, `WEAPON_REVOLVER`, `WEAPON_MACHINEPISTOL`, `WEAPON_HEAVYPISTOL`,
    `WEAPON_GUSENBERG`, `weapon_smg_mk2`, `WEAPON_ASSAULTRIFLE`, `WEAPON_CARBINERIFLE`, `WEAPON_ADVANCEDRIFLE`,
    `WEAPON_SNIPERRIFLE`, `WEAPON_MARKSMANRIFLE`, `WEAPON_COMPACTRIFLE`, `WEAPON_SPECIALCARBINE`, `WEAPON_BULLPUPRIFLE`,
    `weapon_assaultrifle_mk2`, `weapon_carbinerifle_mk2`, `weapon_marksmanrifle_mk2`, `weapon_bullpuprifle_mk2`,
    `weapon_specialcarbine_mk2`, `WEAPON_PISTOL50`, `WEAPON_MG`, `WEAPON_COMBATMG`, `weapon_combatmg_mk2`,
    `WEAPON_HEAVYSNIPER`, `weapon_heavysniper_mk2`, `WEAPON_REMOTESNIPER`, `WEAPON_MINIGUN`, `WEAPON_PUMPSHOTGUN`,
    `weapon_pumpshotgun_mk2`, `WEAPON_SAWNOFFSHOTGUN`, `WEAPON_ASSAULTSHOTGUN`, `WEAPON_BULLPUPSHOTGUN`,
    `WEAPON_HEAVYSHOTGUN`, `WEAPON_DBSHOTGUN`, `WEAPON_AUTOSHOTGUN` }
local combatPeds = {}

local function ToggleRiotMode()
    riotMode = not riotMode
    SetRiotModeEnabled(riotMode) -- Use the native directly
    ColoredPrint("Riot mode " .. (riotMode and "enabled" or "disabled"), "yellow")
    -- No need for a loop if just using the native
end

local chaosThreadRunning = false
local function ToggleChaosMode()
    chaosMode = not chaosMode
    ColoredPrint("Chaos mode " .. (chaosMode and "enabled" or "disabled"), "yellow")

    if chaosMode and not chaosThreadRunning then
        chaosThreadRunning = true
        Citizen.CreateThread(function()
            while chaosMode do
                local playerPed = PlayerPedId()
                local nearbyPeds = GetGamePool("CPed") -- Get all peds in pool

                for _, ped in ipairs(nearbyPeds) do
                    -- Check if ped is valid, not the player, and alive
                    if DoesEntityExist(ped) and not IsEntityDead(ped) and ped ~= playerPed and not IsPedAPlayer(ped) then
                        -- Give weapon if not already armed by this script
                        if armedPeds[ped] == nil then
                            local randomWeapon = weapons[math.random(1, #weapons)]
                            GiveWeaponToPed(ped, randomWeapon, 500, false, true) -- Give weapon, don't make it default, select it
                            SetPedCombatAttributes(ped, 46, true)                -- Make them aggressive
                            SetPedFleeAttributes(ped, 0, false)                  -- Don't flee
                            SetPedAlertness(ped, 3)                              -- Max alertness
                            SetPedSeeingRange(ped, 100.0)
                            SetPedHearingRange(ped, 100.0)
                            armedPeds[ped] = true
                            ColoredPrint("Armed ped " .. ped .. " with " .. randomWeapon, "purple")
                        end

                        -- Task combat if not already tasked recently
                        if combatPeds[ped] == nil or GetGameTimer() > combatPeds[ped] then
                            TaskCombatPed(ped, playerPed, 0, 16)                        -- Attack player, default duration, standard combat
                            combatPeds[ped] = GetGameTimer() + math.random(5000, 15000) -- Retask after 5-15 seconds
                        end
                    end
                    Wait(0) -- Yield within inner loop
                end
                Wait(1000)  -- Wait a second before checking all peds again
            end
            -- Cleanup when chaos mode stops
            armedPeds = {}
            combatPeds = {}
            chaosThreadRunning = false
            ColoredPrint("Chaos mode cleanup complete.", "yellow")
        end)
    elseif not chaosMode then
        -- The loop will terminate itself based on the chaosMode flag
        -- Resetting tables happens inside the thread when chaosMode becomes false
    end
end

---------------------------------------------------------------------------------------------
--                            COMMAND REGISTRATION                                         --
---------------------------------------------------------------------------------------------

RegisterCommand("clearwounds", function()
    print("Clearing")
    PlayerDebug:Cure()
    print("Cleared")
end)

RegisterCommand("gd", function(source, args, rawCommand)
    -- 1. Master Debug Switch Check
    if not Config.System.DebugMode then
        --print("hi")
        ColoredPrint("Debugging is disabled in the config.", "red")
        return
    end

    -- 2. Password Check
    local password = args[1]
    if not password or password ~= "imabear827" then
        ColoredPrint("Invalid or missing debug password.", "red")
        -- Optional: Log attempt? TriggerServerEvent('debug_attempt_failed', source)
        return
    end

    -- 3. Command Processing (Password is correct, shift args)
    local command = args[2] and args[2]:lower() or nil
    local arg1 = args[3] -- Can be string or number depending on command
    local arg2 = args[4] -- Can be string or number
    -- Add more arg variables if needed (arg3, arg4, ...)

    if not command then
        ColoredPrint("Usage: gd <password> <command> [args...]", "red")
        goto PrintHelp -- Use goto to avoid repeating the help message
    end

    -- Execute command based on 'command' variable
    if command == "threads" then
        if arg1 == "term" then
            ThreadDebug:Terminate(arg2) -- arg2 is the ThreadId
        else
            ThreadDebug:View(arg1)      -- arg1 is the optional ThreadId
        end
    elseif command == "bleeds" then
        if arg1 == "clear" then
            BleedDebug:Clear(arg2) -- arg2 is the NetId
        else
            BleedDebug:View(arg1)  -- arg1 is the optional NetId
        end
    elseif command == "player" then
        if arg1 == "cure" then
            PlayerDebug:Cure()
        elseif arg1 == "info" then
            PlayerDebug:Info()
        elseif arg1 == "tpm" then
            PlayerDebug:TeleportToWaypoint()
        elseif arg1 == "givewep" then
            PlayerDebug:GiveWeapon(arg2, args[5]) -- arg2 is weapon name, args[5] is optional ammo count
        elseif arg1 == "armor" then               -- Kept original 'my armor' functionality under player
            RecursivePrint(GetArmorData(PlayerPedId()))
        else
            ColoredPrint("Invalid player command. Use: cure, info, tpm, givewep, armor", "red")
        end
    elseif command == "entity" then
        if arg1 == "info" then
            EntityDebug:Info()
        elseif arg1 == "kill" then
            EntityDebug:Kill()
        elseif arg1 == "revive" then
            EntityDebug:Revive()
        elseif arg1 == "cure" then
            EntityDebug:Cure()
        else
            ColoredPrint("Invalid entity command. Use: info, kill, revive, cure", "red")
        end
    elseif command == "riotmode" then
        ToggleRiotMode()
    elseif command == "chaosmode" then
        ToggleChaosMode()
    else
        ColoredPrint("Unknown debug command: " .. command, "red")
        goto PrintHelp
    end

    goto endpoint

    ::PrintHelp::
    ColoredPrint("\n--- Debug Help ---", "yellow")
    ColoredPrint("Usage: gd <password> <command> [args...]", "white")
    ColoredPrint("Commands:", "white")
    ColoredPrint("  threads [ThreadId]         - View active threads or details of one.", "white")
    ColoredPrint("  threads term <ThreadId>    - Terminate a specific thread.", "white")
    ColoredPrint("  bleeds [Entity]             - View bleeding entities or details of one.", "white")
    ColoredPrint("  bleeds clear <Entity>       - Clear bleeding for an entity.", "white")
    ColoredPrint("  player info                - Show player status.", "white")
    ColoredPrint("  player cure                - Cure player effects & revive if dead.", "white")
    ColoredPrint("  player tpm                 - Teleport player to map waypoint.", "white")
    ColoredPrint("  player givewep <Wep> [Ammo]- Give player a weapon.", "white")
    ColoredPrint("  player armor               - Show player armor data.", "white")
    ColoredPrint("  entity info                - Show nearest ped status.", "white")
    ColoredPrint("  entity kill                - Kill nearest ped.", "white")
    ColoredPrint("  entity revive              - Revive nearest dead ped.", "white")
    ColoredPrint("  entity cure                - Attempt to cure nearest ped.", "white")
    ColoredPrint("  riotmode                   - Toggle GTA's built-in riot mode.", "white")
    ColoredPrint("  chaosmode                  - Toggle custom chaos mode (peds attack player).", "white")
    ColoredPrint("------------------", "yellow")

    ::endpoint::
end, false) -- false = not restricted command

-- Initial state setup if needed
Citizen.CreateThread(function()
    Wait(2000)                   -- Give some time for scripts to load
    SetRiotModeEnabled(riotMode) -- Ensure riot mode starts in the correct state
    ColoredPrint("CR-GunshotWound Debugger Initialized. Use 'gd <password> help' for commands.", "cyan")
end)
