local __config = Config.Systems.BloodTrail

RegisterNetEvent('CRGSW:BloodDrawCalls')
AddEventHandler('CRGSW:BloodDrawCalls', function(table)
    for _,v in pairs(table) do
        local coords = v.Coords
        local decal = AddDecal(
            1110,
            coords[1], coords[2], coords[3], -- X,Y,Z
            0.0, 0.0, -1.0, -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
            0.0, 1.0, 0.0, -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
            GetRandomFloatInRange(0.1, 0.5), GetRandomFloatInRange(0.1, 0.5), -- WIDTH, HEIGHT
            0.3, 0.0, 0.0, 1.0, -- RGBA
            __config.RemovalTime, -- TIMEOUT
            0, 0, 0 -- UNKNOWN // THANKS FORUMS FOR WHAT VALUES WORK
        )
    end
end)