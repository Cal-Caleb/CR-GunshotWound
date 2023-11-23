---Draw 3D text. Utilized by the debug overlay.
---@param x number
---@param y number
---@param z number
---@param text string
---@param isDead boolean If true, grays out the text
---@private
local function drawText3D(x, y, z, text, isDead)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local scale = 0.4

    if onScreen then
        SetTextScale(scale, scale)
        SetTextFont(4)
        SetTextProportional(true)

        if isDead then
            SetTextColour(100, 25, 25, 255)
        else
            SetTextColour(255, 255, 255, 255)
        end

        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(true)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

Citizen.CreateThread(function()
    while true do
        if GLOBAL_FLAG_DEBUG_OVERLAY then
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        local isDead = IsEntityDead(entity)

                        ---@deprecated
                        local bleeds = GetEffectOnEntity("bleedout", entity)

                        ---@deprecated
                        local effects = GetAllEffectsOnEntity(entity)

                        local offset = 1.0

                        drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                            entity .. " (" .. GetEntityHealth(entity) - 100 .. ")", isDead)
                        offset -= 0.075

                        -- Debug out the effects data
                        if effects ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> EFFECTS:", isDead)
                            offset -= 0.075

                            for effectName, effectData in pairs(effects) do
                                local text = effectName

                                if effectData.endTime ~= nil then
                                    if effectData.endTime == -1 then
                                        text = text .. " - " .. "INF"
                                    else
                                        text = text .. " - " .. ((effectData.endTime - GetGameTimer()) / 1000) .. "s"
                                    end
                                end

                                drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, text, isDead)
                                offset -= 0.075
                            end
                        end

                        -- Debug out the bleedout data
                        if bleeds ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> BLEED DATA:",
                                isDead)
                            offset -= 0.075

                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "Blood Amount: " .. bleeds.blood_levels, isDead)
                            offset -= 0.075
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "# Of Bleeds: " .. #bleeds.active_bleeds, isDead)
                            offset -= 0.075
                        end
                    end
                end
            end
        else
            Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if GLOBAL_FLAG_DEBUG_OVERLAY then
            Wait(0)

            local effectEntities = GetEffectEntities()
            local offset = 0.025

            SetTextFont(0)
            SetTextProportional(true)
            SetTextScale(0.35, 0.35)
            SetTextColour(255, 255, 255, 255)
            SetTextDropshadow(0, 0, 0, 0, 255)
            SetTextEdge(2, 0, 0, 0, 150)
            SetTextDropShadow()
            SetTextOutline()
            SetTextEntry("STRING")
            AddTextComponentString("Entities In Registry: " .. GetNITableCount(effectEntities))
            DrawText(0.1, 0.0)

            for entity, effects in pairs(effectEntities) do
                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.35, 0.35)
                SetTextColour(255, 255, 255, 255)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(2, 0, 0, 0, 150)
                SetTextDropShadow()
                SetTextOutline()
                SetTextEntry("STRING")
                AddTextComponentString("Entity (" .. entity .. ") # of Effects: " .. GetNITableCount(effects))
                DrawText(0.1, 0.0 + offset)

                offset += 0.025
            end
        else
            Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if GLOBAL_FLAG_DEBUG_OVERLAY then
            Wait(0)

            local logs = GetLogs()
            local offset = 0.025

            for i = 1, 30 do
                local log = logs[#logs - i]

                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.35, 0.35)

                if log == nil or log.colorData == nil then
                    SetTextColour(255, 255, 255, 255)
                else
                    local logColor = log.colorData.rgb

                    SetTextColour(logColor[1], logColor[2], logColor[3], 255)
                end

                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(2, 0, 0, 0, 150)
                SetTextDropShadow()
                SetTextOutline()
                SetTextEntry("STRING")

                if log == nil then
                    AddTextComponentString("")
                else
                    AddTextComponentString(log.timeStamp .. " | " .. log.message)
                end
                DrawText(0.2, -0.025 + offset)

                offset = offset + 0.025
            end
        else
            Wait(1000)
        end
    end
end)
