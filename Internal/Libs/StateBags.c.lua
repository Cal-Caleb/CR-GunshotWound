local ToAppendStates = {}

function UpdateState(p1, p2, p3)
    if p1 == nil then
        Log:m("FATAL ERROR :: Statebag Set, Entity was Invalid, For Record " .. tostring(p2), 0)
        return
    end

    if p2 == nil then
        Log:m("FATAL ERROR :: Statebag Set, Target Index was Invalid.", 0)
        return
    end

    ToAppendStates[#ToAppendStates+1] = {
        PedNet = PedToNet(p1),
        StateName = p2,
        StateSet = p3
    }
end

function FreshStateBag(ped)
    UpdateState(ped, 'dsIsDead', false)
    UpdateState(ped, 'dsRevivalAttempted', false)
    UpdateState(ped, 'dsTOD', nil)
    UpdateState(ped, 'dsRTOD', nil)
    UpdateState(ped, 'dsEffectsActive', false)
    UpdateState(ped, 'dsMedicalAddition', 0)
    UpdateState(ped, 'eblBloodLevels', Config.Effects.Bleedout.SBloodAmount)
    UpdateState(ped, 'gsDamagesRecorded', {})
    UpdateState(ped, 'gsIsSet', true)
    UpdateState(ped, 'etParalyzation', false)
    UpdateState(ped, 'etShock', false)
    UpdateState(ped, 'etTBI', false)
    UpdateState(ped, 'hMedicalTable', nil)
    UpdateState(ped, 'hMedicalObject', nil)
    UpdateState(ped, 'miMorphineUses', 0)
    UpdateState(ped, 'miMorphineOverdose', false)

    -- Net ID Stuff --
    SetNetworkIdExistsOnAllMachines(PedToNet(ped), true)
    SetNetworkIdCanMigrate(PedToNet(ped), true)
end

function UpdateDRData(ped, BoneGroup, WeaponIndex)
    local drTable = Entity(ped).state.gsDamagesRecorded or {}

    drTable[#drTable+1] = {
        BG = BoneGroup,
        WG = WeaponIndex
    }

    UpdateState(ped, 'gsDamagesRecorded', drTable)
end

function UpdateMIData(vehicle, medicalObject)
    local miTable = Entity(vehicle).state.msMedObjects or {}

    miTable[#miTable+1] = medicalObject

    UpdateState(vehicle, 'msMedObjects', miTable)
end

function UpdateMIVisiblity(vehicle, nId, value)
    local miTable = Entity(vehicle).state.msMedObjects

    if miTable == nil then return end

    for _,v in pairs(miTable) do
        if v.NetID == nId then
            v.PickedUp = value
            break
        end
    end

    UpdateState(vehicle, 'msMedObjects', miTable)
end

Citizen.CreateThread(function()
    while true do
        Wait(250)
        TriggerServerEvent("CRGSW:AS", ToAppendStates)
        ToAppendStates = {}
    end
end)