local qb
if Config.QBCore then
    qb = exports['qb-core']:GetCoreObject()
end

-- Event for hospital copay
RegisterNetEvent("CR_GSW_PAY", function(Price, InsurancePayment, plrJob)
    if not qb then return end
    local plr = qb.Functions.GetPlayer(source)

    plr.Functions.RemoveMoney('bank', Price, "paid-invoice")

    if Config.Systems.Hospitals.InsuranceManagement[plrJob] ~= nil then
        exports["qb-management"]:RemoveMoney(Config.Systems.Hospitals.InsuranceManagement[plrJob], InsurancePayment[2])
    end
    if Config.Systems.Hospitals.PayTo ~= nil then
        exports["qb-management"]:AddMoney(Config.Systems.Hospitals.PayTo, InsurancePayment[2])
    end
end)

-- Event for a player logging out of a character / character swap.
RegisterNetEvent("CR_GSW_LOG", function()
    if not qb then return end
    local src = source
    qb.Player.Logout(src)
    TriggerClientEvent("CR_GSW_LOGOUT", src)
    TriggerClientEvent('qb-multicharacter:client:chooseChar', src)
end)