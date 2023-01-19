RegisterCommand('+S/D/C/MR', function()
    if(Config.Systems.DeathSys.Enabled == false) then return end

    local pPed = PlayerPedId()

    if IsEntityDead(pPed) then
        PlayerRevivingThemself(pPed)
    else
        if GetVehiclePedIsIn(pPed, false) == 0 then
            PlayerRevivingAnother(pPed)
        end
    end
end, false)