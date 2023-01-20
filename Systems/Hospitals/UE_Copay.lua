function HospitalCopay(WorkTime)
    -- Remove Money
    if Config.Framework then
        local qbCore = exports['qb-core']:GetCoreObject()
        local plrJob = qbCore.PlayerData.job.name
        local price = math.floor(Config.Systems.Hospitals.BasePrice * (WorkTime / 1000))
        local insurance = {false, nil}
        if Config.Systems.Hospitals.Insurance[plrJob] ~= nil then
            insurance = {true, math.floor(price - (price * Config.Systems.Hospitals.Insurance[plrJob]))}
            price = math.floor(price * Config.Systems.Hospitals.Insurance[plrJob])
        end
        TriggerServerEvent("CR_GSW_PAY", price, insurance, plrJob)
        TriggerServerEvent('qb-phone:server:sendNewMail', {
            sender = Config.Systems.Hospitals.Email[1],
            subject = Config.Systems.Hospitals.Email[2],
            message = Config.Systems.Hospitals.Email[3]:gsub("{MONEY}", tostring(price)),
            button = {}
        })
    end
end