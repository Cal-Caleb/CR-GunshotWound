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

local function combineEffectsTables(active, oneTime, previous)
    local effects = {}

    for i, v in pairs(active) do
        effects["AE-" .. i] = v
    end

    for i, v in pairs(oneTime) do
        effects["OT-" .. i] = v
    end

    for i, v in pairs(previous) do
        effects["PE-" .. i] = v
    end

    return effects
end

-----------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------

Citizen.CreateThread(function()
    while true do
        if GLOBAL_FLAG_DEBUG_OVERLAY_ENTITY_OVERHEAD then
            Wait(0)

            for _, entity in pairs(GetGamePool("CPed")) do
                if DoesEntityExist(entity) and IsEntityOnScreen(entity) then
                    local entityCoords = GetEntityCoords(entity)

                    if #(GetEntityCoords(PlayerPedId()) - entityCoords) < 25.0 then
                        local isDead = IsEntityDead(entity)

                        local bleeds = GetEffectOnEntity("bleedout", entity)
                        local effects = GetAllEffectsOnEntity(entity)

                        local offset = 1.0

                        drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                            entity .. " (" .. GetEntityHealth(entity) - 100 .. ")", isDead)
                        offset -= 0.075

                        -- Debug out the effects data
                        if effects ~= nil then
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset, "> EFFECTS:", isDead)
                            offset -= 0.075

                            for _, effectData in pairs(effects) do
                                local text = effectData.name

                                if effectData.storage.endTime ~= nil then
                                    text = text .. " - " .. ((effectData.storage.endTime - GetGameTimer()) / 1000) .. "s"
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
                                "Blood Amount: " .. bleeds.storage.bloodLevel, isDead)
                            offset -= 0.075
                            drawText3D(entityCoords[1], entityCoords[2], entityCoords[3] + offset,
                                "# Of Bleeds: " .. #bleeds.storage.bleeds, isDead)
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
        if GLOBAL_FLAG_DEBUG_OVERLAY_EFFECTS_LIST then
            Wait(0)

            local effects = combineEffectsTables(GetActiveEffects(), GetOneTimeActivations(),
                GetPreviouslyActiveEffects())
            local offset = 0.05

            -- Draw how many effects are in registry
            SetTextFont(0)
            SetTextProportional(true)
            SetTextScale(0.35, 0.35)
            SetTextColour(255, 255, 255, 255)
            SetTextDropshadow(0, 0, 0, 0, 255)
            SetTextEdge(2, 0, 0, 0, 150)
            SetTextDropShadow()
            SetTextOutline()
            SetTextEntry("STRING")
            AddTextComponentString("Effects In Registry: " ..
                GetNITableCount(effects) .. " / " .. GetNextEffectId())
            DrawText(0.0, 0.0)

            -- Draw the data headers
            local header = string.format(
                "%-3s | %-10s | %-7s | %-6s | %-25s",
                "Effect Id",
                "Effect Name",
                "Effect Entity",
                "Effect Storage UID",
                "Effect Storage Last Updater"
            )
            SetTextFont(0)
            SetTextProportional(true)
            SetTextScale(0.35, 0.35)
            SetTextColour(255, 255, 255, 255)
            SetTextDropshadow(0, 0, 0, 0, 255)
            SetTextEdge(2, 0, 0, 0, 150)
            SetTextDropShadow()
            SetTextOutline()
            SetTextEntry("STRING")
            AddTextComponentString(header)
            DrawText(0.0, 0.025)

            for effectId, effectData in pairs(effects) do
                local line = string.format(
                    "%-3s | %-10s | %-7s | %-6s | %-25s",
                    effectId,
                    effectData.name,
                    effectData.entity,
                    effectData.storage.__UID__,
                    effectData.storage.__LUS__
                )

                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.35, 0.35)
                SetTextColour(255, 255, 255, 255)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(2, 0, 0, 0, 150)
                SetTextDropShadow()
                SetTextOutline()
                SetTextEntry("STRING")
                AddTextComponentString(line)
                DrawText(0.0, 0.0 + offset)

                offset += 0.025
            end
        else
            Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        if GLOBAL_FLAG_DEBUG_OVERLAY_GUI_LOGS then
            Wait(0)

            local logs = GetLogs()
            local offset = 0.01
            local offset2 = 0.25

            for i = 1, 300 do
                local log = logs[#logs - i]

                SetTextFont(0)
                SetTextProportional(true)
                SetTextScale(0.2, 0.2)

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
                    goto skip
                else
                    AddTextComponentString(log.timeStamp .. " | " .. log.message)
                end

                DrawText(offset2, 0.0 + offset)

                if i % 75 == 0 then
                    offset = 0.01
                    offset2 = offset2 + 0.15
                else
                    offset = offset + 0.01
                end
            end

            ::skip::
        else
            Wait(1000)
        end
    end
end)
