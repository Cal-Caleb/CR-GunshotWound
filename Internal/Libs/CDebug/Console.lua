local debug_overlay = false
---@type table<string, function>
local consoleOptions = {
    ---Print out logs to the console
    {
        commands = { "printlogs", "plogs", "showlogs", "logconsole" },
        help = "Print out logs to console",
        funct = function()
            local logs = GetLogs()

            for logNumber, logData in pairs(logs) do
                -- Simple / no coloration logs
                if logData.colorData == nil then
                    CPrint("^5Log #" .. logNumber .. " | " .. logData.timeStamp .. "^7 | " .. logData.message)
                else -- Coloration logs
                    CPrint("^5Log #" ..
                        logNumber ..
                        " | " .. logData.timeStamp .. "^7 | " .. logData.colorData.ftfString .. logData.message .. " ^7")
                end
            end
        end
    },

    ---Toggle the global flag for console
    {
        commands = { "toggleconsole", "tcon", "tc" },
        help = "Toggle console logging",
        funct = function()
            GLOBAL_FLAG_CONSOLE = not GLOBAL_FLAG_CONSOLE

            -- print instead of cprint for user awareness
            print("Console Global Flag is now: " .. tostring(GLOBAL_FLAG_CONSOLE))
        end
    },

    ---Turn the global flag for console on
    {
        commands = { "consoleon", "conon", "co" },
        help = "Turn on console logging",
        funct = function()
            GLOBAL_FLAG_CONSOLE = true

            -- print instead of cprint for user awareness
            print("Console Global Flag is now: " .. tostring(GLOBAL_FLAG_CONSOLE))
        end
    },

    ---Toggle the global flag for player invincibility
    {
        commands = { "playerinvincible", "pi", "mi", "plrinv", "meinv", "meinvincible" },
        help = "Toggle player invincibility",
        funct = function()
            GLOBAL_FLAG_PLAYER_INVINCIBLE = not GLOBAL_FLAG_PLAYER_INVINCIBLE

            CPrint("Player Invincibility Global Flag is now: " .. tostring(GLOBAL_FLAG_PLAYER_INVINCIBLE))
        end
    },

    ---Toggle the global flag for debug overlay
    {
        commands = { "debugoverlay", "do", "deov", "debugover" },
        help = "Toggle all debug overlays",
        funct = function()
            debug_overlay = not debug_overlay

            GLOBAL_FLAG_DEBUG_OVERLAY_ENTITY_OVERHEAD = debug_overlay
            GLOBAL_FLAG_DEBUG_OVERLAY_GUI_LOGS = debug_overlay
            GLOBAL_FLAG_DEBUG_OVERLAY_EFFECTS_LIST = debug_overlay

            CPrint("Debug Overlay Global Flag is now: " .. tostring(debug_overlay))
        end
    },

    ---Toggle the global flag entity overhead debug overlay
    {
        commands = { "entitydebug", "entityoverlay", "edo", "edov" },
        help = "Toggle entity overhead debug overlay",
        funct = function()
            GLOBAL_FLAG_DEBUG_OVERLAY_ENTITY_OVERHEAD = not GLOBAL_FLAG_DEBUG_OVERLAY_ENTITY_OVERHEAD

            CPrint("Entity Debug Overlay Global Flag is now: " .. tostring(GLOBAL_FLAG_DEBUG_OVERLAY_ENTITY_OVERHEAD))
        end
    },

    ---Toggle the global flag for gui logs debug overlay
    {
        commands = { "guidebug", "guioverlay", "gdo", "gdov" },
        help = "Toggle gui logs overlay",
        funct = function()
            GLOBAL_FLAG_DEBUG_OVERLAY_GUI_LOGS = not GLOBAL_FLAG_DEBUG_OVERLAY_GUI_LOGS

            CPrint("GUI Logs Debug Overlay Global Flag is now: " .. tostring(GLOBAL_FLAG_DEBUG_OVERLAY_GUI_LOGS))
        end
    },

    ---Toggle the global flag for effect list debug overlay
    {
        commands = { "effectdebug", "effectoverlay", "efdo", "efdov" },
        help = "Toggle effects list overlay",
        funct = function()
            GLOBAL_FLAG_DEBUG_OVERLAY_EFFECTS_LIST = not GLOBAL_FLAG_DEBUG_OVERLAY_EFFECTS_LIST

            CPrint("Effect List Debug Overlay Global Flag is now: " .. tostring(GLOBAL_FLAG_DEBUG_OVERLAY_EFFECTS_LIST))
        end
    },
}
local sortedConsoleOptions = {}

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---Handler when the debug command is utilized
---@param args table<number, string>
---@private
local function debugCommand(_, args, _)
    if #args == 0 then
        print("Available commands: ")

        for name, data in pairs(sortedConsoleOptions) do
            local text = string.format(
                "%-25s -> %-50s",
                name,
                data.help)
            print(text)
        end

        return
    end

    for _, arg in pairs(args) do
        local consoleOption = arg:lower()

        if sortedConsoleOptions[consoleOption] then
            sortedConsoleOptions[consoleOption].funct()
        else
            print("No such command: " .. consoleOption .. ", available commands: ")

            for name, data in pairs(sortedConsoleOptions) do
                local text = string.format(
                    "%-25s -> %-50s",
                    name,
                    data.help)
                print(text)
            end
        end
    end
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---print() with global flag compatability
---@param outMessage string
function CPrint(outMessage)
    if GLOBAL_FLAG_CONSOLE == true then
        print(outMessage)
    end
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

Citizen.CreateThread(function()
    local numCommands = 0

    for _, data in ipairs(consoleOptions) do
        for _, command in ipairs(data.commands) do
            sortedConsoleOptions[command] = {
                funct = data.funct,
                help = data.help
            }

            numCommands = numCommands + 1
        end
    end

    SLog("Registered " .. numCommands .. " debug commands.")
end)

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

RegisterCommand("gswdebug", debugCommand, false)
RegisterCommand("gsw_debug", debugCommand, false)
RegisterCommand("gdebug", debugCommand, false)
RegisterCommand("gd", debugCommand, false)
