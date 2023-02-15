CLib = {}
CLib.IsReady = false
CLib.WaitingFuncts = {}

function CLib:onReady(funct)
    if CLib.IsReady then Citizen.CreateThread(funct) return end
    CLib.WaitingFuncts[#CLib.WaitingFuncts+1] = funct
end

Citizen.CreateThread(function()
    Wait(1000)

    local isWait = true

    while isWait do
        local ped = PlayerPedId()

        if DoesEntityExist(ped) then
            isWait = false
        end
    end

    CLib.IsReady = true

    for _,funct in pairs(CLib.WaitingFuncts) do
        Citizen.CreateThread(funct)
    end
end)