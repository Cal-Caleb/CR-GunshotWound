if not Config.Framework then return end
local QB = exports['qb-core']:GetCoreObject()

function OnDeath(typ)
    if typ == 0 and Config.Systems.DeathSys.DeleteCharacterOnDeath then
        TriggerServerEvent("CR_GSW_LOG")
        Wait(1000)
        TriggerServerEvent("qb-multicharacter:server:deleteCharacter", QB.Functions.GetPlayerData().citizenid)
    end
end