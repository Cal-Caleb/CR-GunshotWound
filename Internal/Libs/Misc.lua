local fConfig = Config.Misc

CLib:onReady(function()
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

CLib:onReady(function()
    StopGameplayCamShaking(false)
    ResetPedMovementClipset(PlayerPedId(), 0.0)
    AnimpostfxStop('Dont_tazeme_bro')
    AnimpostfxStop('RaceTurbo')
    AnimpostfxStop('FocusOut')
    AnimpostfxStop('Damage')
    AnimpostfxStop('ExplosionScreenBlur')
    AnimpostfxStop('DeathFailOut')
    AnimpostfxStopAll()

    ClearTimecycleModifier()

    Bleedout_ResetPlayerEffects()

    --exports.spawnmanager:setAutoSpawn(false)
end)
