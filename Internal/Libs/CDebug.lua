Thread = {}
Bleed = {}

---------------------------------------------------------------------------------------------

---Prints out all the data within the table, including any sub tables.
---@param tableToPrint table
---@param indentationLevel number
local function printTableRecursive(tableToPrint, indentationLevel)
    for key, value in pairs(tableToPrint) do
        local indentation = string.rep("  ", indentationLevel)

        if type(value) == "table" then
            ColoredPrint(indentation .. key .. " -- >", "Green")

            printTableRecursive(value, indentationLevel + 1)

            ColoredPrint(indentation .. "-- <\n", "Green")
        else
            local valueType = type(value)
            local valueString = tostring(value)
            local valueColor = "White"

            if valueType == "boolean" then
                valueColor = "Yellow"
            elseif valueType == "number" then
                valueColor = "Dark Blue"
            elseif valueType == "string" then
                valueColor = "Purple"
                valueString = "\"" .. valueString .. "\""
            end

            ColoredPrint(indentation .. key .. ": " .. valueString, valueColor)
        end
    end
end
---Prints out all the data within the table, including any sub tables.
---@param tableToPrint table
function RecursivePrint(tableToPrint) printTableRecursive(tableToPrint, 1) end

---------------------------------------------------------------------------------------------

---Prints out every thread to console if no threadId is provided, or all that threads data if a threadId is provided.
---@param ThreadId ?string
function Thread:View(ThreadId)
    local Threads = GetThreads()

    if GetNITableCount(Threads) > 0 then
        if ThreadId == "nil" or Threads[ThreadId] == nil then
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            for threadId,_ in pairs(Threads) do
                ColoredPrint("Thread " .. threadId, "Blue")
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        else
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            ColoredPrint("Thread " .. ThreadId, "Blue")
            printTableRecursive(Threads[ThreadId], 1)

            ColoredPrint("------------------------------------------------------------\n\n", "red")
        end
    else
        ColoredPrint("There are no threads.", "red")
    end
end

---------------------------------------------------------------------------------------------

---Prints out every bleeding entity to console if no NetId is provided, or all that entities bleeding data if a NetId is provided.
---@param NetId ?string
function Bleed:View(NetId)
    local Bleeds = GetBleedingEntities()

    if GetNITableCount(Bleeds) > 0 then
        if NetId == "nil" or Bleeds[tonumber(NetId)] == nil then
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            for threadId,_ in pairs(Bleeds) do
                ColoredPrint("Bleed for Entity: " .. threadId, "Blue")
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        else
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            local bleed = Bleeds[tonumber(NetId)]

            ColoredPrint("Bleed for Entity: " .. NetId, "Blue")

            printTableRecursive(bleed, 1)

            ColoredPrint("------------------------------------------------------------\n\n", "red")

        end
    else
        ColoredPrint("There are no bleeds.", "red")
    end
end

---------------------------------------------------------------------------------------------

local riotMode = false
RegisterCommand("gd", function(src, args, raw)
    if args[1] == nil then return end
    if Config.DebugMode == false then return end

    local dName = tostring(args[1]):lower()
    local dVar1 = tostring(args[2]):lower()

    if dName == "threads" then
        Thread:View(dVar1:upper())
        return end

    if dName == "bleeds" then
        Bleed:View(dVar1)
        return end

    if dName == "cureme" then
        TerminateThreadByEntity(PlayerPedId(), "Debugger", "Requested")
        ClearEntityBleedingWounds(PlayerPedId())
        StopGameplayCamShaking(false)
        ResetPedMovementClipset(PlayerPedId(), 0.0)
        AnimpostfxStop('Dont_tazeme_bro')
        return end

    if dName == "riotmode" then
        riotMode = not riotMode

        Citizen.CreateThread(function()
            while riotMode do
                Wait(0)
                SetRiotModeEnabled(true)
            end
        end)

        return end

    error("Invalid Debug Name Argument. Available Options:\nthreads (No extra arg for a list of threads, or provide a thread id for that threads data)\nbleeds (No extra arg for a list of bleeding entity nets, or provide a entity net for that bleeds data)\ncureme\nriotmode")
end, false)