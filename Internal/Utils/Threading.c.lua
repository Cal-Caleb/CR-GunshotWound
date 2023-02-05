local Threads = {}

local function GetRandomChars(AmountOfChars)
    local str = ""
    for i=1, AmountOfChars do
        str = str .. Chars[math.random(1, #Chars)]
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

    Threads[rValue] = {
        -- Thread ID
        ThreadID = rValue,

        -- Metadata Storage
        Static_Metadata = {},
        Variable_Metadata = {},

        -- Termination Data
        Terminated = false,

        -- Terminate
        Terminate = false,
        Terminator = nil,
        Terminate_Reason = nil,
    }

    return rValue
end

local function PostThreadToHardkill(Metadata, ThreadId)
    InsertThread(Metadata[1], Metadata[2], ThreadId)
end

function CreateCRThread(Funct, FunctVars, LoopDelay, LoopPurpose, LoopMetadata)
    Citizen.CreateThread(function()
        local funct = Funct
        local functVars = FunctVars
        local loopDelay = LoopDelay
        local loopReason = LoopPurpose
        local loopMetadata = LoopMetadata
        local threadId = GetUninqueThreadId()

        Threads[threadId].Static_Metadata = {
            Delay = loopDelay,
            Purpose = loopReason,
            IsPlayer = false,
            EffectPed = LoopMetadata[1],
            EffectId = LoopMetadata[2]
        }

        if loopMetadata[1] == PlayerPedId() then
            Threads[threadId].Static_Metadata.IsPlayer = true
        end

        if LoopMetadata[3] ~= nil then

            Hit:AddToTable(LoopMetadata[3], "Effect_Threads", threadId)
        end


        PostThreadToHardkill(loopMetadata, threadId)

        while true do
            Wait(loopDelay)

            -- Run Function
            local r = funct(functVars)

            -- Check if the function returned a value
            -- if it does, it returned a reason for thread termination.
            if r ~= nil then
                Threads[threadId].Terminated = true
                Threads[threadId].Terminator = "self"
                Threads[threadId].Terminate_Reason = r
                return
            end

            -- Check if something externally toggled termination.
            -- Used by hardkill to terminate the thread.
            if Threads[threadId].Terminate == true then
                Threads[threadId].Terminated = true
                return
            end

            -- Update Variable Metadata
            Threads[threadId].Variable_Metadata = functVars

            if IsEntityDead(LoopMetadata[1]) then
                Threads[threadId].Variable_Metadata.IsEntityDead = true
            else
                Threads[threadId].Variable_Metadata.IsEntityDead = false
            end
        end
    end)
end

function TerminateCRThread(ThreadId, Killer, Reason)
    if Threads[ThreadId] ~= nil then
        Threads[ThreadId].Terminator = Killer
        Threads[ThreadId].Terminate_Reason = Reason
        Threads[ThreadId].Terminate = true
    end
end

function GetCRThreads()
    return Threads
end