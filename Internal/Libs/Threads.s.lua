Citizen.CreateThread(function()
    while true do
        TriggerClientEvent("CR_GSW_TimeSync", -1, os.time())
        Wait(1000)
    end
end)