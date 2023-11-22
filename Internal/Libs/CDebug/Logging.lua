---@type table<number, table>
local logs = {}

---see https://docs.fivem.net/docs/game-references/hud-colors/
---@type table<string, table>
local struct_colors = {
    ["RED"] = {
        consoleString = "^1",
        rgb = {
            224, 50, 50
        }
    }
}

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---Generate a timestamp using the client current system time
---@return string timeStamp
---@private
local function generateTimestamp()
    local year, month, day, hour, minute, second = GetPosixTime()

    return hour .. ":" .. minute .. ":" .. second .. " " .. month .. "/" .. day .. "/" .. year
end

---Converts the variadic argument table to a singular string
---@param messages table<number, string>
---@return unknown
---@private
local function generateMessageFromArgs(messages)
    local returnMessage = nil

    for _, tableMessage in pairs(messages) do
        -- Check if its the first message, so we dont had a heading space
        if returnMessage == nil then
            returnMessage = tableMessage
        else
            returnMessage = returnMessage .. " " .. tableMessage
        end
    end

    return returnMessage
end

---Generates the color data for a stringed color
---@param colorString string
---@return table
---@private
local function generateColorData(colorString)
    return {
        ---@type table
        rgb = struct_colors[colorString:upper()].rgb or { 255, 255, 255 },

        ---@type string
        ftfString = struct_colors[colorString:upper()].consoleString or "^7",
    }
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---Simple Log - logs a message (or multiple) without coloration data
---@param ... string
function SLog(...)
    local argMessages = { ... }

    logs[#logs + 1] = {
        ---@type string
        timeStamp = generateTimestamp(),

        ---@type string
        message = generateMessageFromArgs(argMessages),

        ---@type nil
        colorData = nil,
    }
end

---Colored Log - logs a message (or multiple) with coloration
---@param color string
---@param ... string
function CLog(color, ...)
    local argMessages = { ... }

    logs[#logs + 1] = {
        ---@type string
        timeStamp = generateTimestamp(),

        ---@type string
        message = generateMessageFromArgs(argMessages),

        ---@type table
        colorData = generateColorData(color),
    }
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

---Get the logs table
---@return table<number, table>
function GetLogs()
    return logs
end
