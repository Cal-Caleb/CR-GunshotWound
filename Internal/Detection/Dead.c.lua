Citizen.CreateThread(function()
    while true do
        Wait(0)

        for _,v in pairs(GetGamePool("CPed")) do
            if IsPedShooting(v) then
                local found, coords = GetPedLastWeaponImpactCoord(v)

                if found then
                    local dPed = GetNearestPedToCoords(v, coords, true)
                    local _, weapon = GetCurrentPedWeapon(v)

                    if dPed ~= nil then
                        Log:m("Detecting Damage to a Dead Entity, Applying.", 2)
                        ExternalExecHit(dPed, v, weapon)
                        Wait(GetWeaponTimeBetweenShots(weapon))
                    end
                end
            end
        end
    end
end)