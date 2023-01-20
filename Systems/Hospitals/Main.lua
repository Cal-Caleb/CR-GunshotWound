function NearestHospital(ped)
    local pCoords = GetEntityCoords(ped)

    local rData = nil

    for _,v in pairs(GDHospital) do
        local isRet = false
        for _,d in pairs(v.Doors) do
            local dCoords = d.DoorCoords
            local cDistance = #(pCoords - dCoords)

            if cDistance <= d.MaxDistance then
                isRet = true
            end
        end

        if isRet then
            rData = v
        end
    end

    return rData
end

RegisterCommand('+CR/HS/R/ENT', function()
    if(Config.Systems.Hospitals.Enable == false) then return end;
    local pPed = PlayerPedId()

    if IsEntityDead(pPed) then return end
    if GetVehiclePedIsIn(pPed, false) ~= 0 then return end

    local hData = NearestHospital(pPed)
    if hData == nil then
        return
    else
        InitHospital(pPed, hData)
    end
end, false)