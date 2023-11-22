local BLEEDING_ENTITIES = {}

local function getDuration()
    return -1
end

local function onStart(ped, hitData)
    -- Default the table
    BLEEDING_ENTITIES[ped] = BLEEDING_ENTITIES[ped] or {
        blood_levels = EFTCFG_BLEEDOUT.DefaultBloodLevels,
        active_bleeds = {}
    }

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
            return nil, 0, false, false
        end
    end

    -- Add New Bleed Entry
    BLEEDING_ENTITIES[ped].active_bleeds[#BLEEDING_ENTITIES[ped].active_bleeds + 1] = {
        Delay = bleedDelay,
        Amount = bleedAmount,
        Draw = not bleedIsInternal,
        Artery = bleedIsArtery,

        LastTick = 0,
    }
end

local function perFrame(ped)
    local entityData = BLEEDING_ENTITIES[ped]

    -- Verify data exists
    if not entityData then return end

    for bleedId, bleedData in pairs(entityData.active_bleeds) do
        if GetGameTimer() >= (bleedData.LastTick + bleedData.Delay) then
            -- Set Last Tick
            bleedData.LastTick = GetGameTimer()

            -- Update Blood Levels
            entityData.blood_levels -= bleedData.Amount

            -- Draw Blood
            -- TODO: IMPLEMENT

            -- No Blood Check
            if entityData.blood_levels <= 0 then
                entityData.blood_levels = 0
                entityData.active_bleeds = {}

                ApplyDamageToPed(ped, 999, false)

                return
            end

            -- Low Blood Effects
            -- TODO: IMPLEMENT
        end
    end
end
---------------------------------------------------------------------------

---Start Conditions for the Effect
---@param hitData table
local function startConditions(hitData)
    local bleedoutWoundData = hitData.WoundData.EffectSettings.Bleedout

    if bleedoutWoundData and bleedoutWoundData.Enabled and math.random(1, bleedoutWoundData.Odds) == 1 then
        return true
    end

    return false
end

---End Conditions for the bleedout effect
---@param ped number
---@param hitData table
---@param effectStorage table
---@return string|boolean
local function endConditions(ped, hitData, effectStorage)
    if not DoesEntityExist(ped) then
        return "Entity no longer exists"
    end

    if IsEntityDead(ped) then
        return "Entity is dead"
    end

    if effectStorage.blood_level == 0 then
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
    :setGetDuration(getDuration)
    :setFlags(CFlags:new():setOn(5))
    :updateRegister()
