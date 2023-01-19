if not Config.QBCore then
local aPed = nil
local modOn = false

RegisterCommand('+CR/SM/OMM/M', function()
    if(Config.Systems.Medical.Enable == false) then return end;
    modOn = true
    Wait(1000)
    modOn = false
end, false)
RegisterCommand('+CR/SM/OMM', function()
    if(Config.Systems.Medical.Enable == false) then return end;
    if aPed ~= nil or modOn == false then return end
    local pPed = PlayerPedId()
    local nPed = GetNearestPed(pPed, false)
    local eMsg = 'You are Examining another Person'

    if IsEntityDead(pPed) then return end
    if GetVehiclePedIsIn(pPed, false) ~= 0 then return end

    if nPed == nil then
        nPed = pPed
        eMsg = 'You are Examining Yourself.'
    end

    local pState = Entity(pPed).state
    if pState.hMedicalTable == nil then
        eMsg = eMsg .. ' || You are holding no Medical Kit.'
    else
        eMsg = eMsg .. ' || You are holding a ' .. pState.hMedicalTable.Name
    end

    aPed = nPed

    SendNUIMessage({
        type = 'mOpen',
        data1 = eMsg,
        data2 = PedToNet(nPed)
    })

    Citizen.CreateThread(function()
        repeat
            SetNuiFocus(true, true)
            SetNuiFocusKeepInput(false)
            Wait(1000)
        until(aPed == nil)
        return
    end)

    if pState.hMedicalTable ~= nil then
        for i,v in pairs(pState.hMedicalTable.MedicalItems) do
            Wait(0)
            SendNUIMessage({
                type = 'sMedItem',
                data1 = v.Name,
                data2 = tostring(i - 1),
            })
        end
    end
end, false)

-- REQUEST FROM UI TO GET INJURY STRING ON BONE --
RegisterNUICallback('getBoneInjuries', function(data, cb)
    local boneID = tonumber(data.BoneID)
    local dRecords = Entity(aPed).state.gsDamagesRecorded or {}
    local iTable = {}

    for _,v in pairs(dRecords) do
        if boneID == v.BG then
            local wString = LookupWeaponIndex(v.WG).PTRW

            iTable[wString] = (iTable[wString] or 0) + 1
        end
    end

    local tLength = GetNITableCount(iTable)
    local cString

    if tLength == 0 then
        cString = GetActiveLocalization()[27]
    else
        local dString = ''
        for s,c in pairs(iTable) do
            dString = dString .. Localization(28, {"WPTRW", "COUNT"}, {s, tostring(c)}) .. "\n"
        end

        cString = dString
    end

    cb(cString)
end)

-- REQUEST FROM UI TO GET INJURY STRING ON BONE --
RegisterNUICallback('closeMenu', function(data, cb)
    aPed = nil
    SetNuiFocus(false, false)
end)
end