--[[
    Wound Re-Opening System
    Bandaged (reduced) external bleeds can re-open if the patient sprints,
    falls from height, takes additional damage, or performs strenuous activity.

    This creates a risk/reward decision: move fast to escape danger, but risk
    tearing open your dressings and resuming hemorrhage.

    Works for local player only (NPC bleeds are managed by their owner).
]]

local SPRINT_REOPEN_CHECK_MS = 2000    -- How often to check while sprinting
local FALL_REOPEN_CHANCE = 0.4         -- 40% chance to reopen on hard landing
local SPRINT_REOPEN_BASE_CHANCE = 0.08 -- 8% chance per check while sprinting with wounds
local MIN_BANDAGED_RATE = 0.05         -- Only reopen bleeds reduced below this rate

--- Check if a bleed was bandaged (rate was reduced but not zero)
---@param bleed table Bleed data
---@return boolean
local function IsBandagedBleed(bleed)
    if bleed.internal then return false end
    if bleed.rate <= 0 then return false end
    -- A "bandaged" bleed is one whose rate is very low (was reduced by treatment)
    return bleed.rate < MIN_BANDAGED_RATE and bleed.original_rate and bleed.rate < bleed.original_rate * 0.5
end

--- Attempt to re-open bandaged wounds on an entity
---@param entity number
---@param chance number Base probability (0-1) per wound
---@param reason string Debug reason
---@return boolean anyReopened
local function TryReopenWounds(entity, chance, reason)
    local bleeds = GSW.GetBleeds(entity)
    local anyReopened = false

    for uid, bleed in pairs(bleeds) do
        if IsBandagedBleed(bleed) then
            if math.random() < chance then
                -- Restore bleed to partial rate (not full — dressing is loosened, not gone)
                local reopenedRate = bleed.original_rate * (0.3 + math.random() * 0.4) -- 30-70% of original
                bleed.rate = math.max(bleed.rate, reopenedRate)
                anyReopened = true
            end
        end
    end

    if anyReopened then
        GSW.AddPain(entity, 15)
        if entity == PlayerPedId() then
            GSW.Notify("~r~Your wounds are bleeding again!")
        end
    end

    return anyReopened
end

-- =========================================================================
-- SPRINT MONITORING (player only)
-- =========================================================================
GSW.OnReady(function()
    Citizen.CreateThread(function()
        local lastSprintCheck = 0

        while true do
            Wait(500)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then goto continue end
            if not GSW.HasVitals(ped) then goto continue end

            local now = GetGameTimer()

            -- Check sprinting with bandaged wounds
            if IsPedSprinting(ped) and now - lastSprintCheck >= SPRINT_REOPEN_CHECK_MS then
                lastSprintCheck = now

                -- Higher chance with more severe injuries
                local vitals = GSW.GetVitals(ped)
                local severityMod = 1.0
                if vitals.blood_volume < vitals.max_blood * 0.7 then
                    severityMod = 1.5  -- More likely to reopen when already depleted
                end

                TryReopenWounds(ped, SPRINT_REOPEN_BASE_CHANCE * severityMod, "sprinting")
            end

            ::continue::
        end
    end)

    -- Hard landing detection
    Citizen.CreateThread(function()
        local wasFalling = false
        local fallStartZ = 0

        while true do
            Wait(100)

            local ped = PlayerPedId()
            if not DoesEntityExist(ped) or IsEntityDead(ped) then
                wasFalling = false
                goto continue
            end

            local isFalling = IsPedFalling(ped) or IsPedRagdoll(ped)

            if isFalling and not wasFalling then
                fallStartZ = GetEntityCoords(ped).z
                wasFalling = true
            elseif not isFalling and wasFalling then
                wasFalling = false
                local landZ = GetEntityCoords(ped).z
                local fallDist = fallStartZ - landZ

                -- Only trigger for significant falls (> 3 meters)
                if fallDist > 3.0 and GSW.HasVitals(ped) then
                    local chance = math.min(FALL_REOPEN_CHANCE + (fallDist - 3.0) * 0.05, 0.8)
                    TryReopenWounds(ped, chance, "fall")
                end
            end

            ::continue::
        end
    end)
end)
