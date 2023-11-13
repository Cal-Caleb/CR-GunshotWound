---@type table<string, function>
local consoleOptions = {
    ---Print out logs to the console
    ["print_logs"] = function(_, _)
        local logs = GetLogs()

        for logNumber, logData in pairs(logs) do
            -- Simple / no coloration logs
            if logData.colorData == nil then
                CPrint("~c~Log #" .. logNumber .. " | " .. logData.timeStamp .. "~s~ | " .. logData.message)
            else -- Coloration logs
                CPrint("~c~Log #" ..
                    logNumber ..
                    " | " .. logData.timeStamp .. "~s~ | " .. logData.colorData.ftfString .. logData.message .. "~s~")
            end
        end
    end,

    ---Toggle the global flag for console
    ["toggf_console"] = function(_, _)
        GLOBAL_FLAG_CONSOLE = not GLOBAL_FLAG_CONSOLE

        -- print instead of cprint for user awareness
        print("Console Global Flag is now: " .. tostring(GLOBAL_FLAG_CONSOLE))
    end,

    ---Turn the global flag for console on
    ["conon"] = function(_, _)
        GLOBAL_FLAG_CONSOLE = true

        -- print instead of cprint for user awareness
        print("Console Global Flag is now: " .. tostring(GLOBAL_FLAG_CONSOLE))
    end,

    ---Toggle the global flag for player invincibility
    ["toggf_player_invincible"] = function(_, _)
        GLOBAL_FLAG_PLAYER_INVINCIBLE = not GLOBAL_FLAG_PLAYER_INVINCIBLE

        CPrint("Player Invincibility Global Flag is now: " .. tostring(GLOBAL_FLAG_PLAYER_INVINCIBLE))
    end,

    ---Toggle the global flag for debug overlay
    ["toggf_debug_overlay"] = function(_, _)
        GLOBAL_FLAG_DEBUG_OVERLAY = not GLOBAL_FLAG_DEBUG_OVERLAY

        CPrint("Debug Overlay Global Flag is now: " .. tostring(GLOBAL_FLAG_DEBUG_OVERLAY))
    end
}

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---Handler when the debug command is utilized
---@param args table<number, string>
---@private
local function debugCommand(_, args, _)
    local consoleOption = args[1]

    if consoleOption == nil or consoleOptions[consoleOption:lower()] == nil then
        -- Cprint out all of the console options, as a "help"
        CPrint("Options:")
        for option, _ in pairs(consoleOptions) do
            CPrint("-> " .. option)
        end
    else
        -- Call the function for the console option
        consoleOptions[consoleOption:lower()](args[2], args[3])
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

RegisterCommand("gswdebug", debugCommand, false)
RegisterCommand("gsw_debug", debugCommand, false)
RegisterCommand("gdebug", debugCommand, false)
RegisterCommand("gd", debugCommand, false)