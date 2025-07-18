-- This table will store all impacts and wounds for the local player.
local PlayerWounds = {}

-- A map to translate bone group IDs into user-friendly names.
local boneGroupNames = {
    [0] = "Head",
    [1] = "Neck",
    [2] = "Upper Chest",
    [3] = "Lower Chest",
    [4] = "Upper Arms",
    [5] = "Lower Arms",
    [6] = "Hands",
    [7] = "Upper Legs",
    [8] = "Lower Legs",
    [9] = "Feet"
}

---
-- Adds a new wound/impact record for the player.
-- @param hitData The original table with all information about the hit.
-- @param ArmorBlocked A boolean, true if armor stopped the damage.
-- @param EffectsTriggered A table showing which effects were successfully triggered.
---
function NewWoundToEntity(hitData, ArmorBlocked, EffectsTriggered)
    -- We only track wounds for the player's ped.
    if hitData.Entity ~= PlayerPedId() then
        return
    end

    -- Create a new wound record based on the final results from the effect handler.
    local wound = {
        wasBlocked = ArmorBlocked,
        boneGroup = hitData.BoneGroup,
        woundType = hitData.DamageData.Wound,
        timeOfHit = GetGameTimer(),

        -- We only store whether the wound is *capable* of bleeding.
        -- The live status (amount, arterial) will be checked by the /wounds command.
        causesBleeding = EffectsTriggered["Bleedout"] == true,
        hasFracture = EffectsTriggered["BoneFracture"] == true,
        hasConcussion = EffectsTriggered["Concussion"] == true,
        hasTBI = EffectsTriggered["TBI"] == true,
        hasShock = EffectsTriggered["Shock"] == true
    }

    table.insert(PlayerWounds, wound)
end

-- Command to display the player's current wounds and blocked hits.
RegisterCommand("wounds", function(source, args, rawCommand)
    local playerPed = PlayerPedId()

    -- Get live bleeding information from the bleedout system (Bleedout.lua)
    -- This is now the single source of truth for current bleed status.
    local bleedingData
    if GetBleedingEntities then
        bleedingData = GetBleedingEntities()[playerPed]
    end

    if #PlayerWounds == 0 then
        TriggerEvent('chat:addMessage', {
            color = { 0, 255, 0 },
            args = { "You have no recorded injuries." }
        })
        return
    end

    TriggerEvent('chat:addMessage', {
        color = { 255, 80, 80 },
        multiline = true,
        args = { "--- Your Condition Report ---" }
    })

    for i, wound in ipairs(PlayerWounds) do
        local boneGroupName = boneGroupNames[wound.boneGroup] or "Unknown"

        if wound.wasBlocked then
            -- Message for hits stopped by armor.
            local blockedMessage = string.format("Impact #%d: A %s hit your armor in the %s area.", i, wound.woundType,
                boneGroupName)
            TriggerEvent('chat:addMessage', {
                color = { 180, 180, 255 }, -- Blue-ish color for armor hits
                args = { blockedMessage }
            })
        else
            -- Detailed message for wounds that caused injury.
            local description = {
                string.format("Injury #%d: A %s to the %s.", i, wound.woundType, boneGroupName)
            }

            -- Check for bleeding status from the LIVE bleed data.
            local liveWoundData = bleedingData and bleedingData.Wounds and bleedingData.Wounds[i]
            if wound.causesBleeding and liveWoundData then
                local bleedAmount = liveWoundData.WBAmount or 0
                if bleedAmount > 1000 then
                    table.insert(description, "It is bleeding profusely.")
                elseif bleedAmount > 250 then
                    table.insert(description, "It is bleeding steadily.")
                else
                    table.insert(description, "It is bleeding slightly.")
                end

                -- Check for arterial status directly from the live bleed effect data.
                if liveWoundData.IsArtery then
                    table.insert(description, "An artery is hit!")
                end
            elseif wound.causesBleeding then
                table.insert(description, "It appears to have clotted.")
            end

            if wound.hasFracture then table.insert(description, "You feel a sharp pain, indicating a possible fracture.") end
            if wound.hasConcussion then table.insert(description, "Your head is ringing (Concussion).") end
            if wound.hasTBI then table.insert(description, "You feel disoriented and confused.") end
            if wound.hasShock then table.insert(description, "Your body is trembling from shock.") end

            TriggerEvent('chat:addMessage', {
                color = { 255, 200, 200 }, -- Red-ish color for actual injuries
                multiline = true,
                args = { table.concat(description, " ") }
            })
        end
    end

    TriggerEvent('chat:addMessage', {
        color = { 255, 80, 80 },
        args = { "---------------------------" }
    })
end, false)

-- Event handler to clear all wounds when the player respawns.
AddEventHandler('playerSpawned', function()
    PlayerWounds = {}
end)

-- Fallback to clear wounds on respawn.
CreateThread(function()
    local wasDead = IsEntityDead(PlayerPedId())
    while true do
        Wait(2000)
        local playerPed = PlayerPedId()
        local isDead = IsEntityDead(playerPed)

        if not isDead and wasDead then
            PlayerWounds = {}
        end
        wasDead = isDead
    end
end)
