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

function DoParalyzationToPed(ped, isDeepPenetration, hitCoords)
    local isHit = IsGoodHit(hitCoords)
    local isParalyzed = GetState(ped, "IsParalyzed", false)

    if isHit == 0 then return end
    if isParalyzed then return end

    SetState(ped, "IsParalyzed", true)

    print("Paralyzed!")

    if isHit == 1 then
        if isDeepPenetration then
            CreateCRThread(function(Vars)
                SetPedToRagdoll(Vars.ped, 10000, 10000, 0, true, true, true)

                if not DoesEntityExist(Vars.ped) then return "Entity no longer exists." end
            end,
            {
                ped = ped
            },
            1000, "Effect-Paralyzation-1", {ped, 4})
        end
    else
        CreateCRThread(function(Vars)
            SetPedToRagdoll(Vars.ped, 10000, 10000, 0, true, true, true)

            if not DoesEntityExist(Vars.ped) then return "Entity no longer exists." end
        end,
        {
            ped = ped
        },
        1000, "Effect-Paralyzation-2", {ped, 4})
    end
end
-----------------------------------------------------------------