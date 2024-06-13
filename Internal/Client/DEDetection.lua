AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local damagedEntity = args[1]
        local shooterPed = args[2]
        local damageHash = args[7]

        NewDamageEvent(damagedEntity, shooterPed, damageHash)
    end
end)

-- TODO: Death Detection, or just general all new detection system
