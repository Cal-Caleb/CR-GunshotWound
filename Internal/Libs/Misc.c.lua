local fConfig = Config.Misc

Citizen.CreateThread(function()
    Wait(1000)
    while true do
        Wait(5000)
        if fConfig.DisableDefaultWeaponDamage then
            for hash, _ in pairs(Damages) do
                SetWeaponDamageModifierThisFrame(hash, 0.000001)
            end
        end

        if fConfig.DisableHealthRegen then
            SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
        end
    end
end)

Citizen.CreateThread(function()
    StopGameplayCamShaking(false)
    ResetPedMovementClipset(PlayerPedId(), 0.0)
    AnimpostfxStop('Dont_tazeme_bro')

    --exports.spawnmanager:setAutoSpawn(false)
end)