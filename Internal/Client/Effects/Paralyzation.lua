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

    if hitData.DamageData.Flags.CanPenetrate and not hitData.ArmorActive and IsGoodHit(hitData.LocalHitCoords) then
        return true
    end

    return false
end

function DoParalyzationToPed(ped, isDeepPenetration, hitCoords)
    local isHit = IsGoodHit(hitCoords)
    local isParalyzed = GetState(ped, "IsParalyzed", false)

    if isHit == 0 then return end
    if isParalyzed then return end

    SetState(ped, "IsParalyzed", true)

    if isHit == 1 then
        if isDeepPenetration then
            print("Paralyzed!")
            NewThread(1000, function(vars)
                local aped = vars.aped

                SetPedToRagdoll(aped, 30000, 30000, 0, true, true, true)
            end, {
                aped = ped
            }, {
                ThreadEntity = ped,
                TerminateOnDespawn = true,

                UID = "E5-1"
            })
        end
    else
        print("Paralyzed!")
        NewThread(1000, function(vars)
            local aped = vars.aped

            SetPedToRagdoll(aped, 30000, 30000, 0, true, true, true)
        end, {
            aped = ped
        }, {
            ThreadEntity = ped,
            TerminateOnDespawn = true,

            UID = "E5-2"
        })
    end
end
-----------------------------------------------------------------