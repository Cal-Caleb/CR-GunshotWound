Hit = {}
Log = {}
Thread = {}
Bleed = {}

local Hits = {}
local Logs = {}

---Create a New Hit
---@return number HitNumber
function Hit:New()
    local HitId = #Hits + 1

    Hits[HitId] = {
        Init_Time               = GetOSTime(),
        Finish_Time             = nil,
        Execution_Time          = GetGameTimer(),

        Victim_Entity           = nil,
        Victim_Player           = nil,
        Victim_Statebag         = nil,
        Victim_Has_Armor        = nil,
        Victim_Made_Persistent  = false,

        Weapon_UsedHash         = nil,
        Weapon_Distance         = nil,

        Impact_Found            = nil,
        Impact_Coords           = nil,
        Impact_Bone             = nil,

        Data_WeaponInfo         = nil,
        Data_WeaponData         = nil,
        Data_BoneData           = nil,
        Data_ArmorData          = nil,

        Used_Cache_WeaponInfo   = nil,
        Used_Cache_WeaponData   = nil,
        Used_Cache_BoneData     = nil,

        Effect_Damage           = false,
        Effect_Bleedout         = false,
        Effect_2x_Bleedout      = false,
        Effect_Blackout         = false,
        Effect_Ragdoll          = false,
        Effect_Concussion       = false,
        Effect_BoneFracture     = false,
        Effect_TBI              = false,
        Effect_Paralyzation     = false,
        Effect_Shock            = false,
        Effect_Threads          = {},
    }

    return HitId
end

---Update Information to a active hit.
---@param HitId number HitNumber
---@param Key string Value Key
---@param Value any Value to set Key to
function Hit:Update(HitId, Key, Value)
    if type(HitId) ~= "number" or type(Key) ~= "string" then return end

    if Hits[HitId] ~= nil then
        Hits[HitId][Key] = Value
    end
end

---Update Multiple Pieces of Information to a active hit.
---@param HitId number HitNumber
---@param Array table Key and Value Array
function Hit:UpdateMultiple(HitId, Array)
    if type(HitId) ~= "number" or type(Array) ~= "table" then return end

    if Hits[HitId] ~= nil then
        for key,value in pairs(Array) do
            Hits[HitId][key] = value
        end
    end
end

---Update Table Values to a active hit.
---@param HitId number HitNumber
---@param Key string Value Key
---@param Value any Value to set Key to
function Hit:AddToTable(HitId, Key, Value)
    if type(HitId) ~= "number" or type(Key) ~= "string" then return end

    if Hits[HitId] ~= nil then
        Hits[HitId][Key][#Hits[HitId][Key]+1] = Value
    end
end

---Get a Value from a active hit
---@param HitId number HitNumber
---@param Key string Value Key
---@return any Value
function Hit:Get(HitId, Key)
    if type(HitId) ~= "number" or type(Key) ~= "string" then return end

    if Hits[HitId] ~= nil then
        return Hits[HitId][Key]
    end
end

---Check if a Hit is on the Player
---@param HitId number Hit Number
---@return boolean|nil IsPlayer
function Hit:IsPlayer(HitId)
    if type(HitId) ~= "number" then return end

    if Hits[HitId] ~= nil then
        if Hits[HitId].Victim_Entity == PlayerPedId() then
            return true
        else
            return false
        end
    end
end

---Prints out all Hits
---@param HitId number|nil Hit Number or Nil depending on if you want a targetted search or the entire thing.
function Hit:View(HitId)
    if #Hits > 0 then
        if HitId == nil or Hits[HitId] == nil then
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            for Ident,Data in pairs(Hits) do
                ColoredPrint("Hit #" .. Ident, "Blue")
                ColoredPrint("Is You: " .. tostring(Hit:IsPlayer(Ident)) .. "\n", "Yellow")
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        else
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            ColoredPrint("Hit #" .. HitId, "Blue")
            for Key,Value in pairs(Hits[HitId]) do
                if type(Value) == "table" then
                    ColoredPrint(Key, "Green")

                    for Key2, Value2 in pairs(Value) do
                        if type(Value2) == "table" then
                            ColoredPrint(Key2, "Green")

                            for Key3, Value3 in pairs(Value2) do
                                if type(Value3) == "table" then
                                    ColoredPrint(Key3, "Green")

                                    for Key4, Value4 in pairs(Value3) do
                                        ColoredPrint("------>" .. Key4 .. ": ^7" .. tostring(Value4), "Yellow")
                                    end

                                    ColoredPrint("------<", "Green")
                                else
                                    ColoredPrint("---->" .. Key3 .. ": ^7" .. tostring(Value3), "Yellow")
                                end
                            end

                            ColoredPrint("----<", "Green")
                        else
                            ColoredPrint("-->" .. Key2 .. ": ^7" .. tostring(Value2), "Yellow")
                        end
                    end

                    ColoredPrint("--<", "Green")
                else
                    ColoredPrint(Key .. ": ^7" .. tostring(Value), "Yellow")
                end
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        end
    else
        ColoredPrint("There are no hits recorded.", "red")
    end
end

---------------------------------------------------------------------------------------------

local Severities = {
    [0] = "^8", -- Dark Red
    [1] = "^1", -- Red
    [2] = "^3", -- Yellow
    [3] = "^2", -- Green
}

---Log a Message
---@param str string Message
---@param sev number Severity, 0-3, 0 being the Highest.
function Log:m(str, sev)
    if sev == nil or sev > 3 or sev < 0 then sev = 3 end

    Logs[#Logs+1] = Severities[sev] .. str
end

---Log a Message with a Header
---@param str string Message
---@param hdr string Header for the Message
---@param sev number Severity, 0-3, 0 being the Highest.
function Log:hm(str, hdr, sev)
    if sev == nil or sev > 3 or sev < 0 then sev = 3 end

    Logs[#Logs+1] = Severities[sev] .. hdr .. ": " .. str
end

function Log:View()
    if #Logs > 0 then
        ColoredPrint("\n\n------------------------------------------------------------\n", "red")

        for _,l in pairs(Logs) do
            print(l)
        end

        ColoredPrint("\n------------------------------------------------------------\n\n", "red")
    else
        ColoredPrint("There are no logs.", "red")
    end
end

---------------------------------------------------------------------------------------------

---Prints out all Threads
---@param ThreadId number|nil Hit Number or Nil depending on if you want a targetted search or the entire thing.
function Thread:View(ThreadId)
---@diagnostic disable-next-line: undefined-global
    local Threads = GetCRThreads()

    if GetNITableCount(Threads) > 0 then
        if ThreadId == nil or Threads[ThreadId] == nil then
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            for threadId,_ in pairs(Threads) do
                ColoredPrint("Thread " .. threadId, "Blue")
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        else
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            local thread = Threads[ThreadId]
            ColoredPrint("Thread " .. ThreadId, "Blue")

            for key,value in pairs(thread) do

                if type(value) == "table" then
                    ColoredPrint(key, "Green")

                    for key2, value2 in pairs(value) do
                        ColoredPrint("-->" .. key2 .. ": ^7" .. tostring(value2), "Yellow")
                    end

                    ColoredPrint("--<", "Green")
                else
                    ColoredPrint(key .. ": ^7" .. tostring(value), "Yellow")
                end
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        end
    else
        ColoredPrint("There are no threads.", "red")
    end
end

---------------------------------------------------------------------------------------------

---View All Bleeds
---@param NetId ?number EntityNet
function Bleed:View(NetId)
    local Bleeds = GetBleedingEntities()

    if GetNITableCount(Bleeds) > 0 then
        if NetId == nil or Bleeds[NetId] == nil then
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            for threadId,_ in pairs(Bleeds) do
                ColoredPrint("Bleed for Entity: " .. threadId, "Blue")
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        else
            ColoredPrint("\n\n------------------------------------------------------------\n", "red")

            local bleed = Bleeds[NetId]
            ColoredPrint("Bleed for Entity: " .. NetId, "Blue")

            for key,value in pairs(bleed) do

                if type(value) == "table" then
                    ColoredPrint(key, "Green")

                    for key2, value2 in pairs(value) do

                        if type(value2) == "table" then
                            ColoredPrint("-->" .. key2, "Green")

                            for key3, value3 in pairs(value2) do

                                if type(value3) == "table" then
                                    ColoredPrint("---->" .. key3, "Green")

                                    for key4, value4 in pairs(value3) do
                                        ColoredPrint("------>" .. key4 .. ": ^7" .. tostring(value4), "value3")
                                    end

                                    ColoredPrint("------<", "Green")
                                else
                                    ColoredPrint(key .. ": ^7" .. tostring(value), "Yellow")
                                end
                            end

                            ColoredPrint("----<", "Green")
                        else
                            ColoredPrint(key .. ": ^7" .. tostring(value), "Yellow")
                        end
                    end

                    ColoredPrint("--<", "Green")
                else
                    ColoredPrint(key .. ": ^7" .. tostring(value), "Yellow")
                end
            end

            ColoredPrint("\n------------------------------------------------------------\n\n", "red")
        end
    else
        ColoredPrint("There are no bleeds.", "red")
    end
end

---------------------------------------------------------------------------------------------

local debugDisplaying = false

Citizen.CreateThread(function()
    AddTextEntry("blackoutData", [[
        -- BLACKOUT DATA --
        Is Blackedout: ~a~
        Duration: ~a~
        Time Remaining: ~a~
    ]])

    AddTextEntry("bleedData", [[
        -- BLEED DATA --
        Blood Levels: ~a~
        # Of Holes: ~a~
        # Of Arterial Bleeds: ~a~
    ]])
end)

local function StartDebugDisplay()
    if not debugDisplaying then
        debugDisplaying = true

        while debugDisplaying do
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                local coords = GetEntityCoords(entity)
                local x, y, z = coords[1], coords[2], coords[3] + 1.5

                local onScreen,_x,_y=World3dToScreen2d(x,y,z)
                local px,py,pz=table.unpack(GetGameplayCamCoords())
                local dist = GetDistanceBetweenCoords(px,py,pz, x,y,z, 1)

                local scale = (1/dist)*2
                local fov = (1/GetGameplayCamFov())*100

                scale = scale*fov

                if onScreen then
                    SetTextScale(0.0*scale, 0.25*scale)
                    SetTextFont(0)
                    SetTextProportional(1)
                    SetTextColour(255, 255, 255, 255)
                    SetTextDropshadow(0, 0, 0, 0, 255)
                    SetTextEdge(2, 0, 0, 0, 150)
                    SetTextDropShadow()
                    SetTextOutline()
                    SetTextCentre(1)

                    SetTextEntry("blackoutData")
                    AddTextComponentString(tostring(GetState(entity, "BlackoutEnabled", false)))
                    AddTextComponentString(GetState(entity, "BlackoutDuration", "Not Active"))
                    AddTextComponentString((GetState(entity, "BlackoutEndTime", "Not Active") - GetGameTimer()) or "Not Active")

                    SetTextEntry("bleedData")
                    AddTextComponentString(GetEntityBloodLevels(entity))
                    AddTextComponentString(GetState(entity, "NormalBleeds", "None"))
                    AddTextComponentString(GetState(entity, "ArteryBleeds", "None"))

                    DrawText(_x,_y)
                end
            end
        end
    end
end

local function StopDebugDisplay()
    debugDisplaying = false
end

---------------------------------------------------------------------------------------------

RegisterCommand("GSWDebug", function(src, args, raw)
    if args[1] == nil then return end
    if Config.DebugMode == false then return end

    local arg = tostring(args[1]):lower()

    if arg == "hit" or arg == "hits" then
        Hit:View(tonumber(args[2]))
    elseif arg == "thread" or arg == "threads" then
        Thread:View(args[2])
    elseif arg == "log" or arg == "logs" then
        Log:View()
    elseif arg == "bleed" or arg == "bleeds" then
        Bleed:View(tonumber(args[2]))
    elseif arg == "view" then
        if debugDisplaying then
            StopDebugDisplay()
        else
            StartDebugDisplay()
        end
    elseif arg == "save" then
        TriggerServerEvent("CR:GSW:DEBUG:MASTER:IDP:FORMAT", {Hits = Hits, Threads = GetCRThreads(), Log = Logs, Bleeds = GetBleedingEntities()})
        ColoredPrint("Saved.", "Green")
    else
        print("Invalid Arg.")
    end
end, false)