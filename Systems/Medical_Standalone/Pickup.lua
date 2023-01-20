if not Config.QBCore then
RegisterCommand('+CR/SM/P', function()
    if(Config.Systems.Medical.Enable == false) then return end;
    local pPed = PlayerPedId()
    local pCoords = GetEntityCoords(pPed)
    local cVehicle = GetVehiclePedIsIn(pPed, false)
    local lVehicle = GetVehiclePedIsIn(pPed, true)

    if cVehicle ~= 0 or IsEntityDead(pPed) then return end

    if Entity(pPed).state.hMedicalObject == nil then
        local cDist = 9999999.9
        local cObj = nil

        for _,v in pairs(GetGamePool('CObject')) do
            local eState = Entity(v).state
            local eMedical = eState.IsMedical
            if eMedical ~= nil and eMedical == true then
                local iCoords = GetEntityCoords(v)
                local piDist = #(pCoords - iCoords)
                if piDist <= eState.MaxPickupDistance and piDist < cDist then
                    cDist = piDist
                    cObj = v
                end
            end
        end

        if cObj ~= nil then
            local oState = Entity(cObj).state
            SetEntityVisible(cObj, false)
            UpdateState(pPed, 'hMedicalTable', oState.MedicalTable)
            UpdateState(pPed, 'hMedicalObject', cObj)
        end
    else
        local pState = Entity(pPed).state
        local mObj = pState.hMedicalObject
        local oState = Entity(mObj).state
        local mVehicle = oState.VehicleAttachment

        if mVehicle == nil or not DoesEntityExist(mVehicle) or mVehicle == 0 then return end

        local vCoords = GetEntityCoords(mVehicle)
        local vDist = #(pCoords - vCoords)
        
        if mObj ~= nil and vDist <= oState.MaxPickupDistance then
            SetEntityVisible(mObj, true)
            UpdateState(pPed, 'hMedicalTable', nil)
            UpdateState(pPed, 'hMedicalObject', nil)
        end
    end
end, false)
end