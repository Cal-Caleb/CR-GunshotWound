local function Check(ped)
    if IsEntityDead(ped) and DoesEntityExist(ped) ~= false and ped ~= -1 then
        if Entity(ped).state.dsIsDead == nil or Entity(ped).state.dsIsDead == false or Entity(ped).state.dsTOD == nil then
            UpdateState(ped, 'dsIsDead', true)
            UpdateState(ped, 'dsTOD', GetGameTimer())
            UpdateState(ped, 'dsRTOD', GetLocalTimeString())
            TriggerEntityDeath(ped)
        end
    end
end

Citizen.CreateThread(function()
    if(Config.Systems.DeathSys.Enabled == false) then return end;
    while true do
        Wait(2000)
        if(Config.Systems.DeathSys.Enabled == false) then return end;
        for i,sPed in pairs(GetGamePool('CPed')) do
            Wait(0)
            Check(sPed)
        end

        if IsEntityDead(PlayerPedId()) then
            TriggerEntityDeath(PlayerPedId())
        else
            if Entity(PlayerPedId()).state.dsEffectsActive == true then
                FreshStateBag(PlayerPedId())
            end
        end
    end
end)