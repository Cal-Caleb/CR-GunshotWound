if EFTCFG_PARALYZATION.UNIVERSAL_OFF then return end

---Checks if a Hit was within the proper box
---@diagnostic disable-next-line: undefined-doc-name
---@param hitCoords vector3
---@return integer 0 = Nohit, 1 = Fronthit, 2 = Backhit
local function IsGoodHit(hitCoords)
    if hitCoords[3] > -0.05 and hitCoords[3] < 0.7 then
        if hitCoords[1] > -0.01 and hitCoords[1] < 0.01 then
            if hitCoords[2] > 0.15 then
                return 1
            else
                return 2
            end
        else
            return 0
        end
    else
        return 0
    end
end

local function startConditions(hitData)
    if IsEntityDead(hitData.Entity) then return false end

    if hitData.DamageData.Flags.CanPenetrate and not hitData.ArmorActive then
        local hitType = IsGoodHit(hitData.LocalHitCoords)

        if hitType == 2 then
            return true
        elseif hitType == 1 and hitData.DamageData.Flags.IsDeepPen then
            return true
        end
    end

    return false
end

local function perFrame(effectData)
    SetPedToRagdoll(effectData.entity, 30000, 30000, 0, true, true, true)
end

local function endConditions(effectData)
    if not DoesEntityExist(effectData.entity) then
        return "Entity no longer exists"
    end

    if IsEntityDead(effectData.entity) then
        return "Entity is dead"
    end

    return false
end

CEffects:new("Paralyzation", startConditions, perFrame)
    :setEndConditions(endConditions)
    :setFlags(CFlags:new():setOn(64))
    :updateRegister()