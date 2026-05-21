--[[
    Wound Tracker
    Logs all wounds per entity and provides inspection commands.
    Tracks active bleeds, fractures, organ damage, and treatments.
    Works for ALL entities: players, AI humans, AI animals.
]]

local EntityWounds = {}  -- [entity] = { wounds = {}, bleeds = {}, fractures = {}, organs = {}, tourniquets = {} }

--- Get or create wound record for an entity
---@param entity number
---@return table
local function GetEntityRecord(entity)
    if not EntityWounds[entity] then
        EntityWounds[entity] = {
            wounds = {},      -- Chronological wound log
            bleeds = {},      -- Active bleeds (keyed by UID)
            fractures = {},   -- Active fractures by zone
            organs = {},      -- Organ damage records
            tourniquets = {}, -- Active tourniquets by zone
            bandages = {},    -- Active bandages by zone
            total_wounds = 0,
        }
    end
    return EntityWounds[entity]
end

--- Log a wound event
---@param entity number
---@param hitData table From detection
---@param woundResults table From wound handler
function GSW.LogWound(entity, hitData, woundResults)
    local record = GetEntityRecord(entity)

    record.total_wounds = record.total_wounds + 1
    record.wounds[#record.wounds + 1] = {
        id = record.total_wounds,
        time = GetGameTimer(),
        weapon = hitData.weapon_data.name or "Unknown",
        wound_type = hitData.wound_data.display_name or hitData.weapon_data.wound or "Unknown",
        zone = hitData.bone_zone,
        zone_name = GSW.ZoneNames[hitData.bone_zone] or "Unknown",
        side = GSW.GetSideName(hitData.impact_side),
        pain = woundResults.total_pain,
        bleed_count = #woundResults.bleeds,
        has_arterial = woundResults.has_arterial,
        has_internal = woundResults.has_internal,
        fracture_count = #woundResults.fractures,
        organ_count = #woundResults.organs_hit,
        is_burn = hitData.wound_data.is_burn or false,
    }

    -- Keep wound log from growing too large
    if #record.wounds > 50 then
        table.remove(record.wounds, 1)
    end
end

--- Add an active bleed to tracking
---@param entity number
---@param bleedData table { zone, rate, arterial, internal, uid }
---@return string uid Bleed UID
function GSW.TrackBleed(entity, bleedData)
    local record = GetEntityRecord(entity)
    local uid = bleedData.uid or GSW.GenerateUID()
    record.bleeds[uid] = {
        zone = bleedData.zone,
        rate = bleedData.rate,
        arterial = bleedData.arterial,
        internal = bleedData.internal,
        time = GetGameTimer(),
    }
    return uid
end

--- Remove a bleed from tracking (treated/stopped)
---@param entity number
---@param uid string
function GSW.RemoveBleed(entity, uid)
    local record = EntityWounds[entity]
    if record then
        record.bleeds[uid] = nil
    end
end

--- Get all active bleeds for an entity
---@param entity number
---@return table
function GSW.GetBleeds(entity)
    local record = EntityWounds[entity]
    return record and record.bleeds or {}
end

--- Track a fracture
---@param entity number
---@param zone number
function GSW.TrackFracture(entity, zone)
    local record = GetEntityRecord(entity)
    record.fractures[zone] = {
        time = GetGameTimer(),
        splinted = false,
    }
end

--- Check if entity has fracture at zone
---@param entity number
---@param zone number
---@return table|nil
function GSW.GetFracture(entity, zone)
    local record = EntityWounds[entity]
    return record and record.fractures[zone] or nil
end

--- Get all fractures for an entity
---@param entity number
---@return table
function GSW.GetAllFractures(entity)
    local record = EntityWounds[entity]
    return record and record.fractures or {}
end

--- Mark fracture as splinted
---@param entity number
---@param zone number
function GSW.SplintFracture(entity, zone)
    local record = EntityWounds[entity]
    if record and record.fractures[zone] then
        record.fractures[zone].splinted = true
    end
end

--- Track organ damage
---@param entity number
---@param organData table { zone, organ_type, organ_name, severity }
function GSW.TrackOrganDamage(entity, organData)
    local record = GetEntityRecord(entity)
    record.organs[#record.organs + 1] = {
        zone = organData.zone,
        organ_type = organData.organ_type,
        organ_name = organData.organ_name,
        severity = organData.severity,
        time = GetGameTimer(),
        treated = false,
    }
end

--- Get all organ damage for entity
---@param entity number
---@return table
function GSW.GetOrganDamage(entity)
    local record = EntityWounds[entity]
    return record and record.organs or {}
end

--- Track a tourniquet application
---@param entity number
---@param zone number
function GSW.TrackTourniquet(entity, zone)
    local record = GetEntityRecord(entity)
    record.tourniquets[zone] = {
        time = GetGameTimer(),
    }
end

--- Remove tourniquet
---@param entity number
---@param zone number
function GSW.RemoveTourniquet(entity, zone)
    local record = EntityWounds[entity]
    if record then
        record.tourniquets[zone] = nil
    end
end

--- Check if tourniquet is active on zone
---@param entity number
---@param zone number
---@return table|nil
function GSW.GetTourniquet(entity, zone)
    local record = EntityWounds[entity]
    return record and record.tourniquets[zone] or nil
end

--- Get full wound record for an entity
---@param entity number
---@return table|nil
function GSW.GetWoundRecord(entity)
    return EntityWounds[entity]
end

--- Clear all wound data for an entity (death/respawn)
---@param entity number
function GSW.ClearWoundRecord(entity)
    EntityWounds[entity] = nil
end

--- Format wound summary as text lines for display
---@param entity number
---@return string[]
function GSW.FormatWoundSummary(entity)
    local record = EntityWounds[entity]
    if not record then return { "No wounds recorded." } end

    local lines = {}
    local vitals = GSW.HasVitals(entity) and GSW.GetVitals(entity) or nil

    -- Vitals header
    if vitals then
        lines[#lines + 1] = string.format("~b~Blood:~w~ %d/%d mL  ~r~HR:~w~ %d BPM  ~b~BP:~w~ %d/%d  ~g~SpO2:~w~ %d%%",
            math.floor(vitals.blood_volume), vitals.max_blood,
            math.floor(vitals.heart_rate),
            math.floor(vitals.systolic_bp), math.floor(vitals.diastolic_bp),
            math.floor(vitals.spo2))
        lines[#lines + 1] = string.format("~o~Pain:~w~ %d/100  ~y~Consciousness:~w~ %d/100  ~r~Shock:~w~ Stage %d",
            math.floor(vitals.pain), math.floor(vitals.consciousness), vitals.shock_stage)
        lines[#lines + 1] = ""
    end

    -- Active bleeds
    local bleedCount = GSW.TableCount(record.bleeds)
    if bleedCount > 0 then
        lines[#lines + 1] = string.format("~r~Active Bleeds: %d~w~", bleedCount)
        for uid, bleed in pairs(record.bleeds) do
            local tag = bleed.arterial and "~r~ARTERIAL~w~" or (bleed.internal and "~p~INTERNAL~w~" or "")
            lines[#lines + 1] = string.format("  %s %s @ %.1f mL/s",
                GSW.ZoneNames[bleed.zone] or "?", tag, bleed.rate)
        end
        lines[#lines + 1] = ""
    end

    -- Fractures
    local fracCount = GSW.TableCount(record.fractures)
    if fracCount > 0 then
        lines[#lines + 1] = string.format("~o~Fractures: %d~w~", fracCount)
        for zone, frac in pairs(record.fractures) do
            local status = frac.splinted and "~g~SPLINTED~w~" or "~r~UNSPLINTED~w~"
            lines[#lines + 1] = string.format("  %s %s", GSW.ZoneNames[zone] or "?", status)
        end
        lines[#lines + 1] = ""
    end

    -- Organ damage
    if #record.organs > 0 then
        lines[#lines + 1] = string.format("~p~Organ Damage: %d~w~", #record.organs)
        for _, organ in ipairs(record.organs) do
            local sev = organ.severity < 0.3 and "Minor" or (organ.severity < 0.7 and "Moderate" or "Severe")
            local status = organ.treated and "~g~TREATED~w~" or "~r~UNTREATED~w~"
            lines[#lines + 1] = string.format("  %s (%s) %s %s", organ.organ_name, GSW.ZoneNames[organ.zone] or "?", sev, status)
        end
        lines[#lines + 1] = ""
    end

    -- Tourniquets
    local tqCount = GSW.TableCount(record.tourniquets)
    if tqCount > 0 then
        lines[#lines + 1] = string.format("~y~Tourniquets: %d~w~", tqCount)
        for zone, tq in pairs(record.tourniquets) do
            local elapsed = GSW.FormatTime(GetGameTimer() - tq.time)
            lines[#lines + 1] = string.format("  %s (applied %s ago)", GSW.ZoneNames[zone] or "?", elapsed)
        end
        lines[#lines + 1] = ""
    end

    -- Recent wound log (last 5)
    if #record.wounds > 0 then
        lines[#lines + 1] = "~w~Recent Wounds:"
        local start = math.max(1, #record.wounds - 4)
        for i = #record.wounds, start, -1 do
            local w = record.wounds[i]
            local elapsed = GSW.FormatTime(GetGameTimer() - w.time)
            lines[#lines + 1] = string.format("  #%d %s (%s, %s) %s ago",
                w.id, w.wound_type, w.zone_name, w.side, elapsed)
        end
    end

    if #lines == 0 then
        lines[#lines + 1] = "No wounds recorded."
    end

    return lines
end

-- Clean up dead/despawned entities periodically
Citizen.CreateThread(function()
    while true do
        Wait(5000)
        for entity in pairs(EntityWounds) do
            if not DoesEntityExist(entity) or IsEntityDead(entity) then
                EntityWounds[entity] = nil
            end
        end
    end
end)

-- Clean player record on respawn
AddEventHandler('playerSpawned', function()
    local ped = PlayerPedId()
    EntityWounds[ped] = nil
end)
