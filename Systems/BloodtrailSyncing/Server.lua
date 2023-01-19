RegisterNetEvent('CRGSW:BloodDrawCall')
AddEventHandler('CRGSW:BloodDrawCall', function(p1)
    TriggerClientEvent("CRGSW:BloodDrawCalls", -1, p1)
end)