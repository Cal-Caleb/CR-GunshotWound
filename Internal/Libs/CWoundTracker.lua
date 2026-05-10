-- Wounds per ped (entity handle -> array of wound entries)
local WoundsByPed = {}

-- Convenience reference for the local player's wounds (backed by WoundsByPed[PlayerPedId()])
local function PlayerWounds()
    local ped = PlayerPedId()
    WoundsByPed[ped] = WoundsByPed[ped] or {}
    return WoundsByPed[ped]
end

-- line mode toggle (only for local player's lines)
local LineModeEnabled = false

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

-- utility: pretty elapsed time
local function msToClock(ms)
    if not ms or ms < 0 then return "just now" end
    local s = math.floor(ms / 1000)
    if s < 60 then return string.format("%ds ago", s) end
    local m = math.floor(s / 60)
    if m < 60 then return string.format("%dm %ds ago", m, s % 60) end
    local h = math.floor(m / 60)
    return string.format("%dh %dm ago", h, m % 60)
end

-- safe: get live bleed object if present (ped-aware)
local function getLiveBleedData(ped, bleedId)
    if not bleedId then return nil end
    local bleedingEntities = GetBleedingEntities()
    if not bleedingEntities then return nil end
    local pedBleeds = bleedingEntities[ped]
    if not pedBleeds then return nil end
    return pedBleeds[bleedId]
end

-- safe: get archived bleed object if your framework provides it
local function getArchivedBleedData(bleedId)
    if not bleedId then return nil end
    return GetWoundFromArchieve(bleedId)
end

-- build a "signature" for grouping "exactly the same" wounds for printing purposes
local function woundSignature(w)
    -- Only include fields that change the text content/color of chat output.
    return table.concat({
        w.wasBlocked and "B1" or "B0",
        tostring(w.boneGroup or -1),
        tostring(w.woundType or "Injury"),
        w.hasFracture   and "F1" or "F0",
        w.hasConcussion and "C1" or "C0",
        w.hasTBI        and "T1" or "T0",
        w.hasShock      and "S1" or "S0",
        w.causesBleeding and "BL1" or "BL0"
    }, "|")
end

-- ensure a wounds array exists for a ped handle
local function ensurePedBucket(ped)
    if not WoundsByPed[ped] then
        WoundsByPed[ped] = {}
    end
    return WoundsByPed[ped]
end

---
-- Adds a new wound/impact record for ANY ped (player or NPC).
-- @param hitData The original table with all information about the hit.
-- @param ArmorBlocked A boolean, true if armor stopped the damage.
-- @param EffectsTriggered A table showing which effects were successfully triggered.
---
function NewWoundToEntity(hitData, ArmorBlocked, EffectsTriggered)
    if not hitData or not hitData.Entity or not DoesEntityExist(hitData.Entity) then
        return
    end

    local targetPed = hitData.Entity
    local woundLabel = (hitData.WoundData and hitData.WoundData.plain_text_medical) or (hitData.Wound or "Injury")

    local bleedId = EffectsTriggered and EffectsTriggered["Bleedout"] or nil
    local causesBleeding = (bleedId ~= nil and bleedId ~= false)

    local wound = {
        wasBlocked     = (ArmorBlocked ~= false),
        boneGroup      = hitData.BoneGroup,
        woundType      = woundLabel,
        timeOfHit      = GetGameTimer(),
        causesBleeding = causesBleeding,
        bleedId        = bleedId or nil,
        hasFracture    = EffectsTriggered and (EffectsTriggered["BoneFracture"] == true) or false,
        hasConcussion  = EffectsTriggered and (EffectsTriggered["Concussion"]   == true) or false,
        hasTBI         = EffectsTriggered and (EffectsTriggered["TBI"]          == true) or false,
        hasShock       = EffectsTriggered and (EffectsTriggered["Shock"]        == true) or false,

        -- store local-space coords for line mode ONLY if it's the local player (others not supported for lines)
        localHit       = (targetPed == PlayerPedId()) and hitData.LocalHitCoords or nil,
        localShooter   = (targetPed == PlayerPedId()) and hitData.LocalShooterCoords or nil
    }

    -- cache signature for grouping later
    wound._sig = woundSignature(wound)

    local bucket = ensurePedBucket(targetPed)
    table.insert(bucket, wound)
end

-- shared renderer: prints a grouped condition report for a given ped
local function printConditionReportForPed(ped, wounds, titlePrefix)
    if not wounds or #wounds == 0 then
        TriggerEvent('chat:addMessage', {
            color = { 0, 255, 100 },
            args = { (titlePrefix or "They") .. " have no recorded injuries." }
        })
        return
    end

    TriggerEvent('chat:addMessage', {
        color = { 255, 80, 80 },
        multiline = true,
        args = { string.format("--- %s Condition Report ---", titlePrefix or "Their") }
    })

    -- sort by time to make grouping deterministic
    table.sort(wounds, function(a, b)
        return (a.timeOfHit or 0) < (b.timeOfHit or 0)
    end)

    local now = GetGameTimer()
    local playerIsDead = IsEntityDead(ped)

    -- walk through wounds and aggregate runs of "same sig" within 10s
    local i = 1
    local n = #wounds
    local displayIndex = 0

    while i <= n do
        local base = wounds[i]
        local count = 1
        local j = i + 1

        while j <= n do
            local nextW = wounds[j]
            if nextW._sig == base._sig and ((nextW.timeOfHit or 0) - (base.timeOfHit or 0) <= 10000) then
                count = count + 1
                j = j + 1
            else
                break
            end
        end

        displayIndex = displayIndex + 1
        local wound = base
        local boneGroupName = boneGroupNames[wound.boneGroup] or "Unknown"
        local elapsed = msToClock(now - (wound.timeOfHit or now))
        local multiplierText = (count > 1) and (" x" .. tostring(count)) or ""

        if wound.wasBlocked then
            local msg = string.format("Impact #%d (%s): A %s hit armor in the %s area.%s",
                displayIndex, elapsed, wound.woundType, boneGroupName, multiplierText)

            if wound.bleedId then
                local bleedObj = playerIsDead and getArchivedBleedData(wound.bleedId) or getLiveBleedData(ped, wound.bleedId)
                if bleedObj then
                    msg = msg .. " // Internal bleeding detected."
                else
                    msg = msg .. " // Possible internal injury."
                end
            end

            TriggerEvent('chat:addMessage', {
                color = { 160, 180, 255 },
                args = { msg }
            })
        else
            local description = {
                string.format("Injury #%d (%s): A %s to the %s.%s",
                    displayIndex, elapsed, wound.woundType, boneGroupName, multiplierText)
            }

            if wound.causesBleeding and wound.bleedId then
                local bleedObj = playerIsDead and getArchivedBleedData(wound.bleedId) or getLiveBleedData(ped, wound.bleedId)

                if bleedObj then
                    local bleedAmount = tonumber(bleedObj.WBAmount) or 0
                    if bleedAmount > 21 then
                        table.insert(description, "It is bleeding profusely.")
                    elseif bleedAmount > 9 then
                        table.insert(description, "It is bleeding steadily.")
                    else
                        table.insert(description, "It is bleeding slightly.")
                    end

                    if bleedObj.IsArtery == true then
                        table.insert(description, "An artery is hit!")
                    end
                else
                    table.insert(description, "It appears to have clotted.")
                end
            elseif wound.causesBleeding then
                table.insert(description, "It appears to have clotted.")
            end

            if wound.hasFracture   then table.insert(description, "You feel a sharp pain, indicating a possible fracture.") end
            if wound.hasConcussion then table.insert(description, "Your head is ringing (Concussion).") end
            if wound.hasTBI        then table.insert(description, "You feel disoriented and confused.") end
            if wound.hasShock      then table.insert(description, "Your body is trembling from shock.") end

            TriggerEvent('chat:addMessage', {
                color = { 255, 200, 200 },
                multiline = true,
                args = { table.concat(description, " ") }
            })
        end

        i = j
    end

    TriggerEvent('chat:addMessage', {
        color = { 255, 80, 80 },
        args = { "---------------------------" }
    })
end

function ClearEntityWoundsTable(ped)
    print("Clearing entity wounds, " .. ped)
    WoundsByPed[ped] = {}
end

-- Command: show local player's wounds (grouped)
RegisterCommand("wounds", function()
    local ped = PlayerPedId()
    local wounds = PlayerWounds()
    if #wounds == 0 then
        TriggerEvent('chat:addMessage', {
            color = { 0, 255, 100 },
            args = { "You have no recorded injuries." }
        })
        return
    end
    printConditionReportForPed(ped, wounds, "Your")
end, false)

-- Command: toggle drawing lines for the LOCAL player's hits
RegisterCommand("woundlines", function()
    LineModeEnabled = not LineModeEnabled
    TriggerEvent('chat:addMessage', {
        color = { 255, 255, 255 },
        args = { string.format("Wound line mode: %s", LineModeEnabled and "ON" or "OFF") }
    })
end, false)

-- NEW: Command to check the nearest ped's wounds (within 5 units)
-- If nearest is a player, or owned by another player, say not supported yet.
RegisterCommand("woundsnear", function()
    local player = PlayerPedId()
    local px, py, pz = table.unpack(GetEntityCoords(player))
    local radius = 5.0

    -- find nearest ped (excluding the local player)
    local handle, ped = FindFirstPed()
    local success
    local nearestPed = 0
    local nearestDist = radius + 0.001

    repeat
        if DoesEntityExist(ped) and ped ~= player then
            local x, y, z = table.unpack(GetEntityCoords(ped))
            local dist = #(vector3(px, py, pz) - vector3(x, y, z))
            if dist < nearestDist then
                nearestPed = ped
                nearestDist = dist
            end
        end
        success, ped = FindNextPed(handle)
    until not success
    EndFindPed(handle)

    if nearestPed == 0 then
        TriggerEvent('chat:addMessage', { color = { 255, 255, 255 }, args = { "No ped within 5.0 units." } })
        return
    end

    -- If the nearest entity is another player, or owned by another player, not supported
    if IsPedAPlayer(nearestPed) then
        TriggerEvent('chat:addMessage', { color = { 255, 180, 120 }, args = { "Checking another player's wounds is not supported yet." } })
        return
    end

    -- Ownership check (networked entity owned by someone else)
    local owner = NetworkGetEntityOwner(nearestPed)
    if owner ~= -1 and owner ~= PlayerId() then
        TriggerEvent('chat:addMessage', { color = { 255, 180, 120 }, args = { "That ped is owned by another player; not supported yet." } })
        return
    end

    -- Show this ped's wounds
    local bucket = WoundsByPed[nearestPed]
    if not bucket or #bucket == 0 then
        TriggerEvent('chat:addMessage', { color = { 255, 255, 255 }, args = { "This ped has no recorded injuries." } })
        return
    end
    printConditionReportForPed(nearestPed, bucket, "Ped")
end, false)

-- Draw thread for LOCAL player's line mode
CreateThread(function()
    while true do
        if not LineModeEnabled then
            Wait(500)
        else
            local ped = PlayerPedId()
            if not DoesEntityExist(ped) then
                Wait(250)
            else
                local wounds = PlayerWounds()
                for _, w in ipairs(wounds) do
                    if w.localHit and w.localShooter then
                        -- local (ped-space) -> world-space
                        local hx, hy, hz = table.unpack(GetOffsetFromEntityInWorldCoords(ped, w.localHit.x or 0.0, w.localHit.y or 0.0, w.localHit.z or 0.0))
                        local sx, sy, sz = table.unpack(GetOffsetFromEntityInWorldCoords(ped, w.localShooter.x or 0.0, w.localShooter.y or 0.0, w.localShooter.z or 0.0))

                        -- color match to printouts
                        local r, g, b
                        if w.wasBlocked then
                            r, g, b = 160, 180, 255 -- blocked impacts
                        else
                            r, g, b = 255, 200, 200 -- injuries
                        end

                        DrawLine(sx, sy, sz, hx, hy, hz, r, g, b, 200)
                    end
                end
                Wait(0) -- draw every frame while enabled
            end
        end
    end
end)

-- Event: clear ONLY local player's wounds on respawn
AddEventHandler('playerSpawned', function()
    local ped = PlayerPedId()
    WoundsByPed[ped] = {}
end)

-- Fallback: clear local player's wounds when they revive
CreateThread(function()
    local wasDead = IsEntityDead(PlayerPedId())
    while true do
        Wait(2000)
        local playerPed = PlayerPedId()
        local isDead = IsEntityDead(playerPed)
        if not isDead and wasDead then
            WoundsByPed[playerPed] = {}
        end
        wasDead = isDead
    end
end)
