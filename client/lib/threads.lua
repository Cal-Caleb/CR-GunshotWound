--[[
    Thread Manager
    Manages named/tracked threads with auto-termination conditions.
    Threads can be terminated by entity death, despawn, or timeout.
]]

local ActiveThreads = {}
local NextThreadId = 0

--- Create a new managed thread
---@param delay number Delay in ms between iterations
---@param callback function Thread body. Return a string to terminate.
---@param vars table Variables passed to callback
---@param opts table Options: ThreadEntity, TerminateOnDeath, TerminateOnDespawn, EndAt, OnTerminate, UID
---@return integer threadId
function GSW.NewThread(delay, callback, vars, opts)
    opts = opts or {}
    NextThreadId = NextThreadId + 1
    local threadId = NextThreadId

    local threadData = {
        id = threadId,
        entity = opts.ThreadEntity,
        uid = opts.UID,
        active = true,
        terminateOnDeath = opts.TerminateOnDeath or false,
        terminateOnDespawn = opts.TerminateOnDespawn or false,
        endAt = opts.EndAt,
        onTerminate = opts.OnTerminate,
    }

    ActiveThreads[threadId] = threadData

    Citizen.CreateThread(function()
        while threadData.active do
            -- Check termination conditions
            if threadData.entity then
                if threadData.terminateOnDespawn and not DoesEntityExist(threadData.entity) then
                    GSW.TerminateThread(threadId, "entity_despawned")
                    return
                end
                if threadData.terminateOnDeath and DoesEntityExist(threadData.entity) and IsEntityDead(threadData.entity) then
                    GSW.TerminateThread(threadId, "entity_died")
                    return
                end
            end

            if threadData.endAt and GetGameTimer() >= threadData.endAt then
                GSW.TerminateThread(threadId, "timeout")
                return
            end

            -- Run callback
            local result = callback(vars)
            if result then
                GSW.TerminateThread(threadId, result)
                return
            end

            Wait(delay)
        end
    end)

    return threadId
end

--- Terminate a thread by ID
---@param threadId integer
---@param reason? string
function GSW.TerminateThread(threadId, reason)
    local thread = ActiveThreads[threadId]
    if not thread or not thread.active then return end

    thread.active = false

    if thread.onTerminate then
        local ok, err = pcall(thread.onTerminate, thread.entity, reason)
        if not ok then
            print(string.format("^1[GSW] Thread %d onTerminate error: %s^0", threadId, tostring(err)))
        end
    end

    ActiveThreads[threadId] = nil
end

--- Terminate all threads for a specific entity
---@param entity number
---@param reason? string
function GSW.TerminateThreadsByEntity(entity, reason)
    for id, thread in pairs(ActiveThreads) do
        if thread.entity == entity then
            GSW.TerminateThread(id, reason or "entity_cleanup")
        end
    end
end

--- Get active thread count (debug)
---@return integer
function GSW.GetActiveThreadCount()
    return GSW.TableCount(ActiveThreads)
end

--- Get all active threads (debug)
---@return table
function GSW.GetActiveThreads()
    return ActiveThreads
end
