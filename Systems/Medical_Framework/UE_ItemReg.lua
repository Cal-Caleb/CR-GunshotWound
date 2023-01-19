if Config.Framework then
local QBCore = exports['qb-core']:GetCoreObject()

function Items_Init()
    for i,_ in pairs(Framework_Medical_Items) do
        QBCore.Functions.CreateUseableItem(i , function(source, item)
            local src = source
            local Player = QBCore.Functions.GetPlayer(src)
            if Player.Functions.GetItemByName(item.name) ~= nil then
                TriggerClientEvent("CR_GSW_UseItem", source, item)
            end
        end)
        print("GSW QBCore Medical Item "..i.." loaded")
    end
end

Items_Init()

RegisterNetEvent("CR_GSW_RemoveItem", function(Item)
    local Player = QBCore.Functions.GetPlayer(source)
    Player.Functions.RemoveItem(string.lower(Item), 1)
end)
end