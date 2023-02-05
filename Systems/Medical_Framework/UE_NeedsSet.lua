if Config.Framework then
local QBCore = exports['qb-core']:GetCoreObject()

-- Called when a Item is used that adds to the hunger need
function UpdateHunger(ItemData)
    TriggerServerEvent("QBCore:Server:SetMetaData", "hunger", QBCore.Functions.GetPlayerData().metadata["hunger"] + ItemData.Effects.Hunger)
end

-- Called when a Item is used that adds to the thirst need
function UpdateThirst(ItemData)
    TriggerServerEvent("QBCore:Server:SetMetaData", "thirst", QBCore.Functions.GetPlayerData().metadata["thirst"] + ItemData.Effects.Thirst)
end

-- Called when the Item wants a progress bar
function TriggerProgressBar(Item, ItemData)
    QBCore.Functions.Progressbar("hospital_revive", "Applying Medical Item " .. Item, ItemData.TimeToApply * 1000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = true,
        disableCombat = true,
    }, {
        animDict = ItemData.Animation[1],
        anim = ItemData.Animation[2],
        flags = 16,
    }, {}, {}, function() -- Done
        Success = true
    end, function() -- Cancel
        Success = false
    end)
end
end