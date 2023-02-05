local configRemovalTime = Config.BloodTrails.removal_time

RegisterNetEvent('CR-GunshotWound_BloodTrails_Call', function(table)
    for _,v in pairs(table) do
        local coords = v.Coords
        AddDecal(
            1110,
            coords[1], coords[2], coords[3], -- X,Y,Z
            0.0, 0.0, -1.0, -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
            0.0, 1.0, 0.0, -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
            GetRandomFloatInRange(0.1, 0.5), GetRandomFloatInRange(0.1, 0.5), -- WIDTH, HEIGHT
            0.3, 0.0, 0.0, 1.0, -- RGBA
            configRemovalTime, -- TIMEOUT
            0, 0, 0 -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
        )
    end
end)