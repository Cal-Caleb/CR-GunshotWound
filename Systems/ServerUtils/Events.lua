RegisterNetEvent('cr_GSW_9892719507210957_SETCULL')
AddEventHandler('cr_GSW_9892719507210957_SETCULL', function(netId, set)
    exports["CR-Common"]:GetServer().SetEntityCullingDistance(netId, set)
end)

RegisterNetEvent('cr_gsws_09712957219075_SETSTATE')
AddEventHandler('cr_gsws_09712957219075_SETSTATE', function(netId, statename, set)
    local ent = NetworkGetEntityFromNetworkId(netId)
    Entity(ent).state:set(statename, set, true)
end)

RegisterNetEvent('CRGSW:AS')
AddEventHandler('CRGSW:AS', function(sTable)
    for _,v in pairs(sTable) do
        local ent = NetworkGetEntityFromNetworkId(v.PedNet)

        Entity(ent).state[v.StateName] = v.StateSet
    end
end)

RegisterNetEvent("CR_GSW::SyncMed", function(Item, Target)
    TriggerClientEvent("CR_GSW::SYNCYMEDY", -1, Item, Target)
end)

RegisterNetEvent("CR-GSW:SyncHardkill", function(pedNet, effectId)
    TriggerClientEvent("CR-GSW:SyncHardkill-c", -1, pedNet, effectId)
end)

--[[RegisterNetEvent("GSW:SyncPTFXKill", function(ptfxt)
    TriggerClientEvent("GSW:SyncyPTFXKill", -1, ptfxt)
end)]]

RegisterNetEvent("CR:GSW:DEBUG:MASTER:IDP:FORMAT", function(Data)
    SaveResourceFile(GetCurrentResourceName(), "Debug.json", json.encode(Data), -1)
end)

RegisterNetEvent('cr_op_088128521')
AddEventHandler('cr_op_088128521', function(pedNet, p1)
    TriggerClientEvent('cr_op_088128521c', -1, pedNet, p1)
end)