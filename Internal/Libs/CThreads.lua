local Threads = {}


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
    --print("\nCreating new thread")

    local ThreadId = GetUninqueThreadId()

    Citizen.CreateThread(function()
        local threadFunction    = ThreadFunction
        local threadVariables   = ThreadVariables or {}
        local threadInputs      = ThreadInputs or {}
        local threadDelay       = ThreadDelay or 0
        local threadId          = ThreadId

        local threadEntity      = threadInputs["ThreadEntity"] or nil
        local threadTermOnDeath = threadInputs["TerminateOnDeath"] or false
        local threadTermOnDesp  = threadInputs["TerminateOnDespawn"] or false
        local threadEndAt       = threadInputs["EndAt"] or nil
        local onTerminate       = threadInputs["OnTerminate"] or nil

        local nextThreadTick    = 0

        Threads[threadId]       = {
            Termination = nil,
            Variables = threadVariables,
            Entity = threadEntity,
            Inputs = threadInputs,
            LastTickTime = 0,
        }

        --print("Created a new thread, with a id of " .. threadId)

        while true do
            Wait(0)
            local startTime = GetGameTimer()
            local threadData = Threads[threadId]

            if threadData.Termination ~= nil then
                local TerminationData = threadData.Termination

                if onTerminate ~= nil then
                    onTerminate(threadEntity)
                end

                warn("Thread " .. threadId .. " terminated by " .. TerminationData[1] .. " for " .. TerminationData[2])

                Threads[threadId] = nil
                TerminateThisThread()
                return
            end

            local terminationReason
            if GetGameTimer() > nextThreadTick then
                nextThreadTick = GetGameTimer() + threadDelay
                terminationReason = threadFunction(threadData.Variables)
            end

            if terminationReason ~= nil then
                Threads[threadId].Termination = { "self", terminationReason }

                goto loopEnd
            end

            if threadTermOnDeath and IsEntityDead(threadEntity) then
                Threads[threadId].Termination = { "self", "Thread to terminate on entity death." }

                goto loopEnd
            end

            if threadTermOnDesp and not DoesEntityExist(threadEntity) then
                Threads[threadId].Termination = { "self", "Thread to terminate on entity despawn." }

                goto loopEnd
            end

            if threadEndAt ~= nil and GetGameTimer() > threadEndAt then
                Threads[threadId].TErmination = { "self", "Thread to terminate at " .. threadEndAt .. " ms." }

                goto loopEnd
            end

            ::loopEnd::

            local endTime = GetGameTimer()
            Threads[threadId].LastTickTime = endTime - startTime
        end
    end)

    return ThreadId
end

function TerminateThreadById(ThreadId, Terminator, Reason)
    Threads[ThreadId].Termination = { Terminator, Reason }
end

function TerminateThreadByEntity(Entity, Terminator, Reason)
    for threadId, threadData in pairs(Threads) do
        if threadData.Entity ~= nil and threadData.Entity == Entity then
            TerminateThreadById(threadId, Terminator, Reason)
        end
    end
end

function GetThreads() return Threads end
