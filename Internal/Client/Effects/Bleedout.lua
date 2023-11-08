if EFTCFG_BLEEDOUT.UNIVERSAL_OFF then return end

local BLEEDING_ENTITIES = {}

local function getDuration()
    return 999999999
end

local function vertificationFunct()
    -- Configuration Vertification
    if EFTCFG_BLEEDOUT == nil then
        return "Configuration for Effect does not exist."
    else
        return true
    end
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

    print("Loaded new entity bleed data")
end

local function perFrame(ped)
    local entityData = BLEEDING_ENTITIES[ped]
    print(entityData)
    print(#entityData.active_bleeds)
    print(entityData.blood_levels)

    -- Verify data exists
    if not entityData then return end

    for bleedId, bleedData in pairs(entityData.active_bleeds) do
        print("working on bleed id: " .. bleedId .. " for entity: " .. ped)
        if GetGameTimer() >= (bleedData.LastTick + bleedData.Delay) then
            -- Set Last Tick
            bleedData.LastTick = GetGameTimer()

            -- Update Blood Levels
            entityData.blood_levels -= bleedData.Amount
            NLog("Removed " .. bleedData.Amount .. " from entity: " .. ped)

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

local function endConditions(ped)
    if not DoesEntityExist(ped) then
        return true
    end

    if IsEntityDead(ped) then
        return true
    end

    if BLEEDING_ENTITIES[ped] == nil then
        return true
    end

    if BLEEDING_ENTITIES[ped].blood_levels == 0 then
        return true
    end

    if #BLEEDING_ENTITIES[ped].active_bleeds == 0 then
        return true
    end

    return false
end

RegisterEffect("BLEEDOUT", getDuration, vertificationFunct, onStart, perFrame, endConditions)

function GetBleedDataForEntity(entity)
    return BLEEDING_ENTITIES[entity]
end
