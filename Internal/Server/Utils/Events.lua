RegisterNetEvent("CR-GunshotWound_EntityPersistent", function(NetId)
    local entity = NetworkGetEntityFromNetworkId(NetId)

    SetEntityDistanceCullingRadius(entity, 9999999.9)
end)
