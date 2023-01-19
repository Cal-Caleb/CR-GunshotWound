if not Config.QBCore then
RegisterNUICallback('usedMedical', function(data, cb)
    local pedNet = tonumber(data.PedID)
    if pedNet == 0 then print('PedNet was null') return end
    local ped = NetToPed(pedNet)
    local pState = Entity(PlayerPedId()).state
    local eState = Entity(ped).state
    local Handler = pState.hMedicalTable.MedicalItems[tonumber(data.MedID)].Handler
    local boneID = tonumber(data.BoneID)

    local medicalTable = pState.hMedicalTable
    local itemsTable = pState.hMedicalTable.MedicalItems
    table.remove(itemsTable, tonumber(data.MedID))

    local resertTable = {}
    for i,v in pairs(itemsTable) do
        table.insert(resertTable, v)
    end
    local fMedicalTable = CreateMedicalTable(medicalTable.Model, medicalTable.Model2, medicalTable.Name, resertTable)
    UpdateState(ped, 'hMedicalTable', fMedicalTable)

    local dr = eState.gsDamagesRecorded
    if dr == nil then dr = {} end
    for i,v in pairs(dr) do
        if tonumber(v.BG) == boneID then
            table.remove(dr, i)
            UpdateState(ped, 'gsDamagesRecorded', dr)
            break
        end
    end

    SendNUIMessage({
        type = 'sInjuryUpdate',
        data1 = boneID
    })

    SendNUIMessage({
        type = 'sMedClear',
    })

    for i,v in pairs(resertTable) do
        Wait(0)
        SendNUIMessage({
            type = 'sMedItem',
            data1 = v.Name,
            data2 = tostring(i - 1),
        })
        print('Sent ' .. v.Name .. ' med item to ui as pos ' .. (i - 1))
    end

    -- INSERTED; MEDICAL USAGE RECORDING --
    local mName = pState.hMedicalTable.MedicalItems[data.MedID].Name
    local bName = LookupBoneGroup(data.BoneID).PTRW
    local mrState = eState.mhUsageRecords
    if mrState == nil then mrState = {} end
    table.insert(mrState, mName .. ' was used on ' .. bName)
    UpdateState(ped, 'mhUsageRecords', mrState)
    local postS = ''
    for _,v in pairs(mrState) do
        postS = postS .. '\n' .. v
    end
    SendNUIMessage({
        type = 'sMedRecord',
        data1 = postS
    })

    _G['MedType' .. Handler](ped, boneID)
end)
end