RegisterNetEvent("CR-GunshotWound_EntityPersistent", function(NetId)
    local entity = NetworkGetEntityFromNetworkId(NetId)

    SetEntityDistanceCullingRadius(entity, 9999999.9)
end)

RegisterNetEvent("CR-GunshotWound_UpdateStates", function(Data)
    for EntityNet, EntityData in pairs(Data) do
        local entity = NetworkGetEntityFromNetworkId(EntityNet)
        for DataIndex, DataValue in pairs(EntityData) do
            if not Entity(entity).state.GSW then Entity(entity).state.GSW = {} end

            Entity(entity).state.GSW[DataIndex] = DataValue

            print("Updated " .. tostring(DataIndex) .. " to " .. tostring(DataValue) .. " for Entity " .. tostring(EntityNet))
        end
    end
end)