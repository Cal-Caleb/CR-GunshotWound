if EFTCFG_BLEEDOUT.UNIVERSAL_OFF then return end

---Get the bleed data for a hit
---@param hitData table
---@return table|nil
local function getBleedData(hitData)
    -- Get Wound Effect Data
    local woundEffectData = hitData.WoundData.EffectSettings.Bleedout
    local woundBGEffectData = woundEffectData.Normal[hitData.BoneGroup]

    -- Get All Data
    local bleedAmount = woundBGEffectData[1]
    local bleedDelay = woundBGEffectData[2]
    local bleedArteryOdds = woundBGEffectData[3]
    local bleedInternalOdds = woundBGEffectData[4]
    local bleedIsArtery = false
    local bleedIsInternal = false

    if bleedArteryOdds and woundEffectData.ArtieralDivider and math.random(1, bleedArteryOdds) == 1 then
        bleedDelay = math.floor(bleedDelay / woundEffectData.ArtieralDivider)
        bleedIsArtery = true
    end

    if hitData.ArmorActive then
        if bleedInternalOdds and math.random(1, bleedInternalOdds) == 1 then
            bleedIsInternal = true
        else
            return nil
        end
    end

    return {
        Delay = bleedDelay,
        Amount = bleedAmount,
        Draw = not bleedIsInternal,
        Artery = bleedIsArtery,

        LastTick = 0,
    }
end

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        return true
    end

    return false
end

---On start Function for the effect
---@param effectData table
---@return table|nil
local function onStart(effectData)
    local bleedData = getBleedData(effectData.dataFromHit)
    local effectStorage = effectData.storage

    if bleedData == nil then return nil end

    effectStorage.bleeds = effectStorage.bleeds or {}
    effectStorage.bleeds[#effectStorage.bleeds + 1] = bleedData

    return effectStorage
end

---Per frame function for the effect
---@param effectData table
local function perFrame(effectData)
    local effectStorage = effectData.storage

    if not effectStorage.bleeds then return end

    for bleedId, bleedData in pairs(effectStorage.bleeds) do
        if GetGameTimer() >= (bleedData.LastTick + bleedData.Delay) then
            -- Set Last Tick
            bleedData.LastTick = GetGameTimer()

            -- Update Blood Levels
            effectStorage.bloodLevel -= bleedData.Amount

            -- Draw Blood
            -- TODO: IMPLEMENT

            -- No Blood Check
            if effectStorage.bloodLevel <= 0 then
                effectStorage.bloodLevel = 0
                effectStorage.bleeds = {}

                ApplyDamageToPed(effectData.entity, 999, false)

                goto update
            end

            -- Low Blood Effects
            -- TODO: IMPLEMENT

            ::update::
        end
    end

    return effectStorage
end

---End Conditions for the bleedout effect
---@param effectData table
---@return string|boolean
local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    if effectData.storage.bloodLevel == 0 then
        return "Entity no longer has blood"
    end

    if #effectData.storage.bleeds == 0 then
        return "Entity is no longer bleeding"
    end

    return false
end

CEffects:new("Bleedout", startConditions, perFrame)
    :setOnStart(onStart)
    :setEndConditions(endConditions)
    :setFlags(CFlags:new():setOn(16))
    :setStorage({
        customCombiner = function(currentEffectData, newEffectData)
            local bleedData = getBleedData(newEffectData.dataFromHit)

            if bleedData == nil then return end

            currentEffectData.storage.bleeds = currentEffectData.storage.bleeds or {}
            currentEffectData.storage.bleeds[#currentEffectData.storage.bleeds + 1] = bleedData

            return currentEffectData
        end,
        bloodLevel = EFTCFG_BLEEDOUT.DefaultBloodLevels,
        bleeds = {}
    })
    :updateRegister()
