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
---@param hitData table
---@param effectId number
---@return table|nil
local function onStart(_, hitData, _, effectId)
    local bleedData = getBleedData(hitData)

    if bleedData == nil then return nil end

    UpdateEffectStorageTableWithNew(effectId, "bleeds", bleedData)
end

---Per frame function for the effect
---@param ped number
---@param effectStorage table
---@param effectId number
local function perFrame(ped, _, effectStorage, effectId)
    if not effectStorage.bleeds then return effectStorage end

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

                ApplyDamageToPed(ped, 999, false)

                goto update
            end

            -- Low Blood Effects
            -- TODO: IMPLEMENT

            ::update::
            UpdateStorageValueForEffectId(effectId, "bloodLevel", effectStorage.bloodLevel)
            UpdateStorageValueForEffectId(effectId, "bleeds", effectStorage.bleeds)
        end
    end
end

---End Conditions for the bleedout effect
---@param ped number
---@param effectStorage table
---@return string|boolean
local function endConditions(ped, _, effectStorage)
    if not DoesEntityExist(ped) then
        return "Entity no longer exists"
    end

    if IsEntityDead(ped) then
        return "Entity is dead"
    end

    if effectStorage.bloodLevel == 0 then
        return "Entity no longer has blood"
    end

    if #effectStorage.bleeds == 0 then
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

            UpdateEffectStorageTableWithNew(currentEffectData.effectId, "bleeds", bleedData)
        end,
        bloodLevel = EFTCFG_BLEEDOUT.DefaultBloodLevels,
        bleeds = {}
    })
    :updateRegister()
