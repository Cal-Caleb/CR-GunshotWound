if not Config.QBCore then
Citizen.CreateThread(function()
    if(Config.Systems.Medical.Enable == false) then return end;
    while true do
        Wait(2000)
        if(Config.Systems.Medical.Enable == false) then return end;
        -- RENDER --
        local ped = PlayerPedId()
        local sVehicle = GetVehiclePedIsIn(ped, false)
        if sVehicle ~= 0 then

            local vehicleTable = RequestVehicle(GetEntityModel(sVehicle))
            if vehicleTable ~= nil and (Entity(sVehicle).state.mMrCreated == nil or Entity(sVehicle).state.mMrCreated == false) then
                UpdateState(sVehicle, 'mMrCreated', true)

                for _,v in pairs(vehicleTable.MedicalItems) do
                    Wait(0)
                    local lMedTable = RequestMedicalTable(v.Ident)

                    if v.Rendering.Enable == false then return end

                    local medModel = lMedTable.Model
                    RequestModel(medModel)
                    repeat
                        Wait(1)
                    until(HasModelLoaded(medModel))
                    
                    local offsetCoords = v.Rendering.Offset

                    local Object = CreateObject(medModel, offsetCoords[1], offsetCoords[2], offsetCoords[3], true, true)

                    SetEntityDynamic(Object, false)
                    SetEntityCollision(Object, false, false)

                    local rData = v.Rendering.Rotation
                    AttachEntityToEntity(Object, sVehicle, GetEntityBoneIndexByName(sVehicle, v.Rendering.AttachmentBone), offsetCoords[1], offsetCoords[2], offsetCoords[3], rData[1], rData[2], rData[3], true, false, false, false, 0, true)

                    local NetId = NetworkGetNetworkIdFromEntity(Object)
                    SetNetworkIdExistsOnAllMachines(NetId, true)

                    -- STATE BAGS --
                    UpdateState(Object, 'VehicleAttachment', sVehicle)
                    UpdateState(Object, 'IsMedical', true)
                    UpdateState(Object, 'MaxPickupDistance', v.Rendering.MaximumPickupDistance)
                    UpdateState(Object, 'MedicalTable', lMedTable)
                end
            end
        end
    end
    
    -- CLEAN --
    for i,v in pairs(GetGamePool('CObject')) do
        local eState = Entity(v).state
        local aVehicle = eState.VehicleAttachment
        if aVehicle ~= nil then
            local aExists = DoesEntityExist(aVehicle)
            if aExists == false then
                SetEntityCoords(v, 0.0, 0.0, 0.0)
                DeleteObject(v)
            end
        end
    end
end)
end