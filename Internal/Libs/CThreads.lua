local Threads = {}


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


function NewThread(ThreadDelay, ThreadFunction, ThreadVariables, ThreadInputs)
    print("\nCreating new thread")

    local ThreadId = GetUninqueThreadId()

    Citizen.CreateThread(function()
        local threadFunction    = ThreadFunction
        local threadVariables   = ThreadVariables                       or {}
        local threadInputs      = ThreadInputs                          or {}
        local threadDelay       = ThreadDelay                           or 0
        local threadId          = ThreadId

        local threadEntity      = threadInputs["ThreadEntity"]          or nil
        local threadTermOnDeath = threadInputs["TerminateOnDeath"]      or false
        local threadTermOnDesp  = threadInputs["TerminateOnDespawn"]    or false
        local threadEndAt       = threadInputs["EndAt"]                 or nil

        Threads[threadId] = {
            Termination = nil,
            Variables = threadVariables,
            Entity = threadEntity,
            Inputs = threadInputs
        }

        print("Created a new thread, with a id of " .. threadId)

        while true do
            Wait(threadDelay)
            local threadData = Threads[threadId]

            if threadData.Termination ~= nil then
                local TerminationData = threadData.Termination
                warn("Thread " .. threadId .. " terminated by " .. TerminationData[1] .. " for " .. TerminationData[2])
                return
            end

            local terminationReason = threadFunction(threadData.Variables)

            if terminationReason ~= nil then
                Threads[threadId].Termination = {"self", terminationReason}

                goto loopEnd
            end

            if threadTermOnDeath and IsEntityDead(threadEntity) then
                Threads[threadId].Termination = {"self", "Thread to terminate on entity death."}

                goto loopEnd
            end

            if threadTermOnDesp and not DoesEntityExist(threadEntity) then
                Threads[threadId].Termination = {"self", "Thread to terminate on entity despawn."}

                goto loopEnd
            end

            if threadEndAt ~= nil and GetGameTimer() > threadEndAt then
                Threads[threadId].TErmination = {"self", "Thread to terminate at " .. threadEndAt .. " ms."}

                goto loopEnd
            end

            ::loopEnd::
        end
    end)

    return ThreadId
end

function TerminateThreadById(ThreadId, Terminator, Reason)
    Threads[ThreadId].Termination = {Terminator, Reason}
end

function TerminateThreadByEntity(Entity, Terminator, Reason)
    for threadId, threadData in pairs(Threads) do
        if threadData.Entity ~= nil and threadData.Entity == Entity then
            TerminateThreadById(threadId, Terminator, Reason)
        end
    end
end

function GetThreads() return Threads end