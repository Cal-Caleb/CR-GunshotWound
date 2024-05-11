AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local damagedEntity
        local shooterPed
        local damageHash

        if GetGameBuildNumber() >= 2189 then
            damagedEntity = args[1]
            shooterPed = args[2]
            damageHash = args[7]
        else
            damagedEntity = args[1]
            shooterPed = args[2]
            damageHash = args[5]
        end

        if ValidateDamageEvent(damagedEntity, shooterPed, damageHash) then
            NewDamageEvent(damagedEntity, shooterPed, damageHash)
        end
    end
end)

-- TODO: Death Detection, or just general all new detection system
