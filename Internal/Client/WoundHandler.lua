Citizen.CreateThread(function()
    for entity, data in pairs(WoundedEntities) do
        local entityData = data

        for woundNum, woundData in pairs(data.wounds) do
            entityData = woundData.tick(data, woundNum)
        end

        WoundedEntities[entity] = entityData
    end
end)
