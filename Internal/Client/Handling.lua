---Initiate Wound Handler to Trigger Effects
---@param hitData table Wound Data
function InitWoundHandler(hitData)
    if GLOBAL_FLAG_PLAYER_INVINCIBLE == true and hitData.Entity == PlayerPedId() then return end

    SLog("Armor Active: " .. tostring(hitData.ArmorActive) .. " with bone group " .. hitData.BoneGroup)

    -- Check for Special Ammos from MK2 Weapons
    local specialAmmo = GetAmmoData(hitData.Shooter, hitData.DamageHash)

    if specialAmmo ~= nil then
        SLog("Special Ammo!")

        if specialAmmo.AvoidAllArmor ~= nil and specialAmmo.AvoidAllArmor == true then
            hitData.ArmorActive = false

            SLog("Special Ammos voids armor!")
        end
    end

    -- TODO: MOVE THIS TO DETECTION
    hitData.AmmoData = specialAmmo

    -- Check for Ped Persistency
    if Config.System.MakeInjuredPedsPersistent then
        SetPedPersistent(hitData.Entity)
        SLog("Set entity to be persistent")
    end

    -- Check for Pain Sounds
    PlayPain(hitData.Entity, 15, 0.0)

    -- Trigger Effects
    local effectsToTrigger = GetRegisteredEffects()
    for _, effectData in pairs(effectsToTrigger) do
        TriggerEffect(effectData.name, hitData.Entity, hitData)
    end
end
