local __config = Config.Effects.Paralyzation

---Checks if a Hit was within the proper box
---@diagnostic disable-next-line: undefined-doc-name
---@param hitCoords vector3
---@return integer 0 = Nohit, 1 = Fronthit, 2 = Backhit
local function IsGoodHit(hitCoords)
    if hitCoords[3] > -0.05 and hitCoords[3] < 0.7 then
        if hitCoords[1] > -0.03 and hitCoords[1] < 0.03 then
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

function DoParalyzationToPed(ped, wepData, boneData, hitCoords, HitId)
    local isHit = IsGoodHit(hitCoords)

    if isHit == 0 then return end

    local pedState = Entity(ped).state

    if pedState == nil then return end

    if pedState.etParalyzation == true then
        return
    else
        UpdateState(ped, 'etParalyzation', true)
    end

    if isHit == 1 then
        if wepData.Paralyzation.DeepPenetration == true then
            CreateCRThread(function(Vars)
                SetPedToRagdoll(Vars.ped, 60000, 60000, 0, true, true, true)

                if not DoesEntityExist(Vars.ped) then return "Entity no longer exists." end
            end,
            {
                ped = ped
            },
            __config.RThreadDelay, "Effect-Paralyzation-1", {ped, 4, HitId})
        end
    else
        CreateCRThread(function(Vars)
            SetPedToRagdoll(Vars.ped, 60000, 60000, 0, true, true, true)

            if not DoesEntityExist(Vars.ped) then return "Entity no longer exists." end
        end,
        {
            ped = ped
        },
        __config.RThreadDelay, "Effect-Paralyzation-2", {ped, 4, HitId})
    end
end
-----------------------------------------------------------------