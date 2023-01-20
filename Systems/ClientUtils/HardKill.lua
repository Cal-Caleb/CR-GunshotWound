local Threads = {}

function HardKillEffects(ped)
    if ped == nil then return end

    if ped == PlayerPedId() then
        AnimpostfxStop('Dont_tazeme_bro')
        StopGameplayCamShaking(false)
    elseif NetworkGetEntityOwner(ped) ~= PlayerId() then
        TriggerServerEvent("CR-GSW:SyncHardkill", PedToNet(ped), 255)
        return
    end

    SearchThreads(ped, 255)
    ClearEntityBleedingWounds(ped)
end

function SetIndividualHardkill(ped, id)
    if NetworkGetEntityOwner(ped) ~= PlayerId() then
        TriggerServerEvent("CR-GSW:SyncHardkill", PedToNet(ped), id)
        return
    end

    if id == 1 then ClearEntityBleedingWounds(ped) end

    SearchThreads(ped, id)
end

function SearchThreads(ped, sId)
    local pNet = PedToNet(ped)
    local pThreads = Threads[pNet]

    if(pThreads == nil) then return end

    for i,v in pairs(pThreads) do
        if v ~= nil then

            if (sId == 255 or v.effectId == sId) then
                TerminateCRThread(v.threadId, "I-S-Hardkill", "Hardkill Activation.")

                Threads[pNet][i] = nil
            end

            --i = i + 1;
        end
    end
end

function InsertThread(ped, eId, tId)
    local pNet = PedToNet(ped)

    SetNetworkIdExistsOnAllMachines(pNet, true)

    local itable = {effectId = eId, threadId = tId}
    local cTable = Threads[pNet];

    if(cTable == nil) then
        cTable = {};
    end

    cTable[#cTable+1] = itable;
    Threads[pNet] = cTable;
end

function GetAllActiveThreads()
    return Threads
end

RegisterNetEvent("CR-GSW:SyncHardkill-c", function(pedNet, effectId)
    local ped = NetToPed(pedNet)

    if DoesEntityExist(ped) and NetworkGetEntityOwner(ped) == PlayerId() then
        if effectId == 255 then
            HardKillEffects(ped)
        else
            SetIndividualHardkill(ped, effectId)
        end
    end
end)