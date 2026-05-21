--[[
    Fracture Effect System
    Applies bone fracture effects based on the injured zone.
    Fractures persist until splinted or surgically repaired.

    Zone mapping to fracture types:
      0 = Head (skull fracture)
      1 = Neck (treated as spine)
      2, 3 = Torso (rib fracture)
      4, 5 = Arms (arm fracture)
      6 = Hands (hand fracture)
      7 = Upper legs (leg fracture)
      8 = Lower legs (leg fracture)
      9 = Feet (foot fracture)
]]

-- Map bone zones to fracture config keys
local ZONE_TO_FRACTURE = {
    [0] = "head",
    [1] = "spine",
    [2] = "rib",
    [3] = "rib",
    [4] = "arm",
    [5] = "arm",
    [6] = "hand",
    [7] = "leg",
    [8] = "leg",
    [9] = "foot",
}

local FracturedEntities = {}  -- [entity] = true

--- Apply a fracture to an entity at a specific zone
---@param entity number
---@param zone number Bone zone 0-9
function GSW.ApplyFracture(entity, zone)
    -- Check if already fractured at this zone
    if GSW.GetFracture(entity, zone) then return end

    -- Track the fracture
    GSW.TrackFracture(entity, zone)

    local fracCfg = Config.Effects and Config.Effects.fracture or {}
    local fractureType = ZONE_TO_FRACTURE[zone] or "rib"
    local cfg = fracCfg[fractureType] or {}

    -- Apply immediate effects
    if cfg.pain then
        GSW.AddPain(entity, cfg.pain)
    end

    -- Skull fracture: guaranteed concussion
    if fractureType == "head" and cfg.concussion_guaranteed then
        GSW.ApplyConcussion(entity, 3, nil)  -- Severe concussion
    end

    -- Skull fracture: consciousness drop
    if fractureType == "head" and cfg.consciousness_penalty then
        if GSW.HasVitals(entity) then
            local vitals = GSW.GetVitals(entity)
            vitals.consciousness = math.max(0, vitals.consciousness - cfg.consciousness_penalty)
        end
    end

    -- Spine fracture: paralysis
    if fractureType == "spine" and cfg.paralysis then
        GSW.SetState(entity, "paralyzed", true)
    end

    -- Hand fracture: chance to drop weapon
    if fractureType == "hand" and cfg.drop_weapon_chance then
        if IsPedAPlayer(entity) and entity == PlayerPedId() then
            if math.random(1, cfg.drop_weapon_chance) == 1 then
                local _, weapon = GetCurrentPedWeapon(entity)
                if weapon ~= `WEAPON_UNARMED` then
                    SetPedDropsWeapon(entity)
                end
            end
        end
    end

    -- Rib fracture: respiratory penalty
    if fractureType == "rib" and cfg.respiratory_penalty then
        -- Applied through vitals system via respiratory check
        GSW.SetState(entity, "rib_fracture", true)
    end

    -- Start fracture FX loop for player if not already running
    if entity == PlayerPedId() and not FracturedEntities[entity] then
        FracturedEntities[entity] = true
        GSW._StartFractureFXLoop(entity)
    end

    -- NPC: apply walkstyle directly
    if not IsPedAPlayer(entity) and DoesEntityExist(entity) then
        if cfg.walkstyle then
            RequestAnimSet(cfg.walkstyle)
            local attempts = 0
            while not HasAnimSetLoaded(cfg.walkstyle) and attempts < 20 do
                Wait(10)
                attempts = attempts + 1
            end
            if HasAnimSetLoaded(cfg.walkstyle) then
                SetPedMovementClipset(entity, cfg.walkstyle, 0.25)
            end
        end
        if cfg.movement_penalty then
            SetPedMoveRateOverride(entity, cfg.movement_penalty)
        end
    end
end

--- Fracture FX loop for the local player
---@param entity number
function GSW._StartFractureFXLoop(entity)
    GSW.NewThread(500, function()
        local ped = PlayerPedId()
        if ped ~= entity then return "ped_changed" end

        local fractures = GSW.GetAllFractures(ped)
        if GSW.TableCount(fractures) == 0 then
            FracturedEntities[entity] = nil
            GSW.ClearFX("fracture")
            return "no_fractures"
        end

        local fracCfg = Config.Effects and Config.Effects.fracture or {}
        local fx = {}
        local worstMovement = 1.0
        local worstWalkstyle = nil
        local hasLegFracture = false

        for zone, frac in pairs(fractures) do
            if not frac.splinted then
                local fractureType = ZONE_TO_FRACTURE[zone] or "rib"
                local cfg = fracCfg[fractureType] or {}

                -- Movement penalty (take worst)
                if cfg.movement_penalty and cfg.movement_penalty < worstMovement then
                    worstMovement = cfg.movement_penalty
                end

                -- Walkstyle (take most severe)
                if cfg.walkstyle then
                    worstWalkstyle = cfg.walkstyle
                end

                -- Leg fracture: fall chance
                if (fractureType == "leg" or fractureType == "foot") and cfg.fall_chance then
                    hasLegFracture = true
                    if IsPedSprinting(ped) or IsPedRunning(ped) then
                        if math.random(1, cfg.fall_chance) == 1 then
                            if not IsPedRagdoll(ped) then
                                SetPedToRagdoll(ped, 2000, 2000, 0, true, true, false)
                            end
                        end
                    end
                end

                -- Rib fracture: pain on sprint
                if fractureType == "rib" and cfg.pain_on_sprint then
                    if IsPedSprinting(ped) then
                        GSW.AddPain(ped, cfg.pain_on_sprint * 0.5)  -- Half rate since loop is 500ms
                    end
                end

                -- Spine: complete immobility
                if fractureType == "spine" then
                    fx.movement_penalty = 0.0
                    fx.force_ragdoll = true
                end
            end
        end

        if worstMovement < 1.0 then
            fx.movement_penalty = worstMovement
        end
        if worstWalkstyle then
            fx.walkstyle = worstWalkstyle
        end

        GSW.RequestFX("fracture", fx)
    end, {}, {
        ThreadEntity = entity,
        TerminateOnDeath = true,
        TerminateOnDespawn = true,
        OnTerminate = function()
            FracturedEntities[entity] = nil
            GSW.ClearFX("fracture")
        end,
    })
end

-- Sprint disable for leg/spine fractures (per-frame)
GSW.OnReady(function()
    Citizen.CreateThread(function()
        while true do
            Wait(0)
            local ped = PlayerPedId()
            local fractures = GSW.GetAllFractures(ped)
            local blockSprint = false

            for zone, frac in pairs(fractures) do
                if not frac.splinted then
                    local fractureType = ZONE_TO_FRACTURE[zone] or "rib"
                    local cfg = (Config.Effects and Config.Effects.fracture or {})[fractureType] or {}
                    if cfg.cant_sprint or cfg.paralysis then
                        blockSprint = true
                        break
                    end
                end
            end

            if blockSprint then
                DisableControlAction(0, 21, true)  -- Sprint
            end
        end
    end)
end)
