Thread = {}
Bleed = {}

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
    AddTextEntry("entityDebug", [[
        -- ENTITY DATA --
        Is Dead: ~a~
        Is Paralyzed: ~a~
        Is In Shock: ~a~
        Has TBI: ~a~
    ]])

    AddTextEntry("blackoutDebug", [[
        -- BLACKOUT DATA --
        Is Blackedout: ~a~
        Duration: ~a~
        Time Remaining: ~a~
    ]])

    AddTextEntry("bleedoutDebug", [[
        -- BLEED DATA --
        Blood Levels: ~a~
        # Of Holes: ~a~
        # Of Arterial Bleeds: ~a~
    ]])
end)

local function DrawDebugText(textEntry, x, y, z, inputs)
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

        SetTextEntry(textEntry)

        for _,str in pairs(inputs) do
            AddTextComponentString(str)
        end

        DrawText(_x,_y)
    end
end

local function StartDebugDisplay()
    if not debugDisplaying then
        debugDisplaying = true

        while debugDisplaying do
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                if DoesEntityExist(entity) then
                    local coords = GetEntityCoords(entity)

                    -- ENTITY DEBUG
                    local entityDrawCoords = vector3(coords[1], coords[2], coords[3] + 2.0)
                    local isParalyzed = GetState(entity, "IsParalyzed", "false")
                    local inShock = GetState(entity, "InShock", "false")
                    local inTBI = GetState(entity, "IsTBI", "false")
                    local entityIsDead

                    if IsEntityDead(entity) then
                        entityIsDead = "yes"
                    else
                        entityIsDead = "no"
                    end

                    DrawDebugText("entityDebug", entityDrawCoords[1], entityDrawCoords[2], entityDrawCoords[3], {tostring(entityIsDead), tostring(isParalyzed), tostring(inShock), tostring(inTBI)})

                    -- BLACKOUT DEBUG
                    local blackoutDrawCoords = vector3(coords[1], coords[2], coords[3] + 1.6)
                    local blackoutEnabled = GetState(entity, "BlackoutEnabled", false) or "false"
                    local blackoutDuration = GetState(entity, "BlackoutDuration", "Not Active") or "Not Active"
                    local blackoutEndTime = GetState(entity, "BlackoutEndTime", "Not Active") or "Not Active"
                    local blackoutEndTimeString

                    if type(blackoutEndTime) == "number" then
                        blackoutEndTimeString = tostring(math.floor(math.floor(blackoutEndTime - GetGameTimer() / 1000) / 60) .. " minutes")
                    end

                    DrawDebugText("blackoutDebug", blackoutDrawCoords[1], blackoutDrawCoords[2], blackoutDrawCoords[3], {tostring(blackoutEnabled), tostring(blackoutDuration), tostring(blackoutEndTimeString)})

                    -- BLEEDOUT DEBUG
                    local bleedoutDrawCoords = vector3(coords[1], coords[2], coords[3] + 1.2)
                    local bleedoutBloodLevels = GetState(entity, "BloodLevels", Config.Effects.Bleedout.DefaultBloodLevels)
                    local bleedoutActiveHoles = GetState(entity, "NormalBleeds", "None")
                    local bleedoutArteryBleeds = GetState(entity, "ArteryBleeds", "None")

                    if type(bleedoutActiveHoles) == "number" and type(bleedoutArteryBleeds) == "number" then
                        bleedoutActiveHoles = bleedoutActiveHoles + bleedoutArteryBleeds
                    end

                    DrawDebugText("bleedoutDebug", bleedoutDrawCoords[1], bleedoutDrawCoords[2], bleedoutDrawCoords[3], {tostring(bleedoutBloodLevels), tostring(bleedoutActiveHoles), tostring(bleedoutArteryBleeds)})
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

    if arg == "thread" or arg == "threads" then
        Thread:View(args[2])
    elseif arg == "bleed" or arg == "bleeds" then
        Bleed:View(tonumber(args[2]))
    elseif arg == "view" then
        if debugDisplaying then
            print("Disabled Display")
            StopDebugDisplay()
        else
            print("Enabled Display")
            StartDebugDisplay()
        end
    elseif arg == "save" then
        TriggerServerEvent("CR:GSW:DEBUG:MASTER:IDP:FORMAT", {Hits = nil, Threads = GetCRThreads(), Log = nil, Bleeds = GetBleedingEntities()})
    elseif arg == "newbleed" then
        DoBleedoutToPed(PlayerPedId(), Wounds["9MM-GSW"].EffectSettings.Bleedout, 0, true, vector3(0.0, 0.0, 0.0))
    elseif arg == "blooddraw" then
        while true do
            Wait(1000)
            local t = {}
            local c = GetGroundCoordsAtEntity(PlayerPedId())

            for i = 1, 100 do
                t[i] = {coords = c, amount = 10}
            end

            TriggerServerEvent("CR-GunshotWound_BloodTrails_Caller", t)
        end
    elseif arg == "killmythreads" then
        local threads = GetCRThreads()

        for id,data in pairs(threads) do
            if data.Static_Metadata.IsPlayer then
                TerminateCRThread(id, "Debug", "Debug")
                ClearEntityBleedingWounds(PlayerPedId())
                StopGameplayCamShaking(false)
                ResetPedMovementClipset(PlayerPedId(), 0.0)
                AnimpostfxStop('Dont_tazeme_bro')
            end
        end
    else
        error("Invalid Arg.")
    end
end, false)