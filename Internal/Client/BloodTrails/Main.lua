local configRemovalTime = Config.BloodTrails.removal_time

RegisterNetEvent('CR-GunshotWound_BloodTrails_Call', function(table)
    for _,v in pairs(table) do
        local coords = v.coords
        local amount = v.amount
        local width = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal
        local height = 0.25 + (amount / 100) -- Change this formula to adjust the size of the decal

        AddDecal(
            1110,
            coords[1], coords[2], coords[3], -- X,Y,Z
            0.0, 0.0, -1.0, -- UNKNOWN
            0.0, 1.0, 0.0, -- UNKNOWN
            width, height, -- WIDTH, HEIGHT
            0.3, 0.0, 0.0, 1.0, -- RGBA
            configRemovalTime, -- TIMEOUT
            0, 0, 0 -- UNKNOWN
        )
    end
end)