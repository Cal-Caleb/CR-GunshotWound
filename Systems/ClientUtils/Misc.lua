local __config = Config.Systems.Utils

Citizen.CreateThread(function()
    Wait(1000)
    while true do
        Wait(5000)
        if __config.DDWeaponDamage == true then
            for hash, _ in pairs(GDWeaponClasses) do
                SetWeaponDamageModifierThisFrame(hash, 0.000001)
            end
        end
        if __config.DHealthRegen == true then
            SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
        end
    end
end)

Citizen.CreateThread(function()
    local ped = PlayerPedId()

    StopGameplayCamShaking(false)
    ResetPedMovementClipset(ped, 0.0)
    AnimpostfxStop('Dont_tazeme_bro')

    exports.spawnmanager:setAutoSpawn(false)

    FreshStateBag(ped)
end)

RegisterNetEvent("CR_GSW_LOGOUT", function()
    HardKillEffects(PlayerPedId())
    FreshStateBag(PlayerPedId())
end)

RegisterNetEvent("CR_GSW_TimeSync", function(Time)
    SetOSTime(Time)
end)

--[[RegisterNetEvent("GSW:SyncyPTFXKill", function(ptfxt)
    SNPFXL_SYNC(ptfxt)
end)]]