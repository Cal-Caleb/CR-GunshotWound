--[[
    Medical Interactions
    Provides the player-facing interface for medical actions:
    - Radial/command-based treatment selection
    - Target selection (self or nearest ped)
    - Body zone selection for zone-specific treatments
]]

local IsMenuOpen = false
local SelectedTarget = nil
local SelectedZone = nil

-- Treatment categories for menu organization
local TREATMENT_ORDER = {
    "bandage", "israeli_bandage", "hemostatic_gauze",
    "tourniquet", "chest_seal", "splint",
    "painkillers", "morphine", "burn_dressing",
    "epinephrine", "npa", "txa",
    "blood_bag", "saline", "antibiotics",
    "hypothermia_blanket", "surgical_kit",
    "defibrillator", "cpr",
}

--- Open the medical treatment menu for a target
---@param target number Target entity
---@param zone? number Pre-selected zone
function GSW.OpenTreatmentMenu(target, zone)
    if GSW.IsTreating() then
        GSW.Notify("~r~Already performing a treatment")
        return
    end

    SelectedTarget = target
    SelectedZone = zone
    IsMenuOpen = true

    local medCfg = Config.Medical and Config.Medical.treatments or {}
    local lines = {}

    lines[#lines + 1] = "~b~=== Medical Treatment ==="
    if target == PlayerPedId() then
        lines[#lines + 1] = "~w~Target: ~g~Self"
    else
        lines[#lines + 1] = "~w~Target: ~y~Nearby Ped"
    end
    if zone then
        lines[#lines + 1] = "~w~Zone: ~y~" .. (GSW.ZoneNames[zone] or "Unknown")
    end
    lines[#lines + 1] = ""

    local availableIndex = 1
    local treatmentMap = {}

    for _, key in ipairs(TREATMENT_ORDER) do
        local treatment = medCfg[key]
        if treatment then
            local canApply, reason = GSW.CanApplyTreatment(key, PlayerPedId(), target, zone)
            local color = canApply and "~g~" or "~r~"
            local status = canApply and "" or (" (" .. (reason or "N/A") .. ")")

            lines[#lines + 1] = string.format("%s[%d] %s%s", color, availableIndex, treatment.display_name or key, status)
            treatmentMap[availableIndex] = key
            availableIndex = availableIndex + 1
        end
    end

    lines[#lines + 1] = ""
    lines[#lines + 1] = "~w~[0] Cancel"

    -- Display as help text (simple approach - works without NUI)
    for _, line in ipairs(lines) do
        GSW.Notify(line)
    end

    -- Wait for number key input
    Citizen.CreateThread(function()
        local timeout = GetGameTimer() + 15000  -- 15 second timeout

        while IsMenuOpen and GetGameTimer() < timeout do
            Wait(0)

            -- Number keys 1-9
            for i = 1, 9 do
                -- Keys 1-9 map to control IDs 157-165
                if IsControlJustPressed(0, 156 + i) then
                    if treatmentMap[i] then
                        IsMenuOpen = false
                        GSW.BeginTreatment(treatmentMap[i], SelectedTarget, SelectedZone)
                        return
                    end
                end
            end

            -- Cancel (0 key or backspace)
            if IsControlJustPressed(0, 156 + 10) or IsControlJustPressed(0, 177) then
                IsMenuOpen = false
                GSW.Notify("~w~Cancelled")
                return
            end
        end

        IsMenuOpen = false
    end)
end

--- Quick treatment: auto-detect target and open menu
function GSW.QuickTreat()
    local ped = PlayerPedId()

    -- Check for nearby injured ped first
    local nearPed = GSW.GetNearestPed(ped)
    if nearPed and GSW.HasVitals(nearPed) then
        -- Get the zone from their last damage bone
        local _, bone = GetPedLastDamageBone(nearPed)
        local zone = Bones[bone]
        GSW.OpenTreatmentMenu(nearPed, zone)
    elseif GSW.HasVitals(ped) then
        -- Self-treatment
        local _, bone = GetPedLastDamageBone(ped)
        local zone = Bones[bone]
        GSW.OpenTreatmentMenu(ped, zone)
    else
        GSW.Notify("~r~No injured target found")
    end
end

--- Apply a specific treatment by name (for direct keybind/command use)
---@param treatmentKey string
---@param targetSelf? boolean Force self-treatment
function GSW.QuickApplyTreatment(treatmentKey, targetSelf)
    local ped = PlayerPedId()
    local target

    if targetSelf then
        target = ped
    else
        local nearPed = GSW.GetNearestPed(ped)
        target = (nearPed and GSW.HasVitals(nearPed)) and nearPed or ped
    end

    -- Try to find the best zone for this treatment
    local zone = nil
    local record = GSW.GetWoundRecord(target)
    if record and #record.wounds > 0 then
        zone = record.wounds[#record.wounds].zone  -- Last wound zone
    end

    GSW.BeginTreatment(treatmentKey, target, zone)
end
