Citizen.CreateThread(function()
    for entity, data in pairs(CEntities) do
        local entityData = data

        for woundNum, woundData in pairs(data.wounds) do
            entityData = woundData.tick(data)
        end

        CEntities[entity] = entityData
    end
end)
