if not Config.QBCore then
function MedType1(ped, boneID)
    local pState = Entity(ped).state
    local pWaiting = pState.tempMedicalAwaiting
    if pWaiting == nil then pWaiting = {} end

    local iTable = {
        TargetBone = boneID
    }

    table.insert(pWaiting, iTable)

    UpdateState(ped, 'tempMedicalAwaiting', pWaiting)
end
end