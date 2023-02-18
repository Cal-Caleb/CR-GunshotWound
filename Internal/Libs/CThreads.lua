local Threads = {}
local ThreadVars = {}
local MergeThreads = {}


local function GetRandomChars(AmountOfChars)
    local str = ""
    for i=1, AmountOfChars do
        local randomCode = math.random(65, 90)

        str = str .. string.char(randomCode)
    end

    return str
end

local function GetRandomInts(AmountOfInts)
    local str = ""
    for i=1, AmountOfInts do
        str = str .. math.random(0, 9)
    end

    return str
end

local function GetUninqueThreadId()
    local rValue = GetRandomChars(3) .. GetRandomInts(5)

    if Threads[rValue] ~= nil then
        while Threads[rValue] ~= nil do
            Wait(0)

            rValue = GetRandomChars(3) .. GetRandomInts(5)
        end
    end

    return rValue
end


function NewThread(ThreadFunction, ThreadVariables, ThreadDelay, ThreadInputs)
    print("\nCreating new thread")

    local ThreadId = GetUninqueThreadId()

    Citizen.CreateThread(function()
        local threadFunction    = ThreadFunction
        local threadInputs      = ThreadInputs or {}
        local threadDelay       = ThreadDelay or 0
        local threadId          = ThreadId

        local threadEntity      = threadInputs["Entity"]
        local threadTermOnDeath = threadInputs["TerminateOnDeath"] or false

        Threads[threadId] = {
            Terminated = false,
            TerminatedBy = nil,
            TerminateReason = nil,

            ThreadEntity = threadEntity,
        }
        ThreadVars[threadId] = ThreadVariables or {}

        print("Created a new thread, with a id of " .. threadId)

        while true do
            Wait(threadDelay)

            if Threads[threadId].Terminated then
                warn("Thread " .. threadId .. " terminated by " .. Threads[threadId].TerminatedBy .. " for " .. Threads[threadId].TerminateReason)
                return
            end

            local terminationReason = threadFunction(ThreadVars[threadId])

            if terminationReason ~= nil then
                Threads[threadId] = {
                    Terminated = true,
                    TerminatedBy = "self",
                    TerminateReason = terminationReason
                }

                goto loopEnd
            end

            if threadTermOnDeath then
                if IsEntityDead(threadEntity) then
                    Threads[threadId] = {
                        Terminated = true,
                        TerminatedBy = "self",
                        TerminateReason = "Entity is dead"
                    }

                    goto loopEnd
                end
            end

            ::loopEnd::
        end
    end)

    return ThreadId
end

function AppendThread(ThreadFunction, ThreadVariables, ThreadDelay)
    print("\nAppending new thread")

    if MergeThreads[ThreadDelay] ~= nil and ThreadVars[MergeThreads[ThreadDelay]] ~= nil then
        print("Appending to existing thread")

        local thread = ThreadVars[MergeThreads[ThreadDelay]]
        local funcs = thread.Functions
        local funcVars = thread.FunctionVars
        local functId = #funcs + 1

        funcs[functId] = ThreadFunction
        funcVars[functId] = ThreadVariables
    else
        print("Creating new thread for append")

        local threadId = NewThread(function(Variables)
            local functs = Variables.Functions
            local functVars = Variables.FunctionVars

            for i, funct in pairs(functs) do
                local r = funct(functVars[i])

                if r ~= nil then
                    warn("Appended Thread Termination Function #" .. i)
                    functs[i] = nil
                end
            end

            if #functs == 0 then
                return "No more functions"
            end
        end, {
            Functions = {ThreadFunction},
            FunctionVars = {ThreadVariables}
        }, ThreadDelay)

        MergeThreads[ThreadDelay] = threadId
    end
end

function TerminateThreadById(ThreadId, Terminator, Reason)
    Threads[ThreadId] = {
        Terminated = true,
        TerminatedBy = Terminator,
        TerminateReason = Reason,
    }
end

function TerminateThreadByEntity(Entity, Terminator, Reason)
    for threadId, threadData in pairs(Threads) do
        if threadData.ThreadEntity ~= nil then
            if threadData.ThreadEntity == Entity then
                TerminateThreadById(threadId, Terminator, Reason)
            end
        end
    end

    for threadId, threadVars in pairs(ThreadVars) do
        if threadVars.FunctionVars ~= nil then
            if threadVars.FunctionVars.ped ~= nil then
                if threadVars.FunctionVars.ped == Entity then
                    TerminateThreadById(threadId, Terminator, Reason)
                end
            end
        end

        if threadVars.ped ~= nil then
            if threadVars.ped == Entity then
                TerminateThreadById(threadId, Terminator, Reason)
            end
        end
    end
end

function GetThreads() return Threads end
function GetThreadVars() return ThreadVars end