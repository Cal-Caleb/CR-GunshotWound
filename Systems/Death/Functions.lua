local __config = Config.Systems.DeathSys
local __loghdr = "Death System"

local function CRGSWDSRevivalFunct(ped, typ, dead)
    SetEntityInvincible(ped, true)
    SetPedCanRagdoll(ped, false)

    local Coords
    if dead then
        Coords = __config.ODRespawnCoords

        OnDeath(typ)
    else
        local eCoords = GetEntityCoords(ped)
        Coords = vector3(eCoords[1], eCoords[2], (eCoords[3] + __config.ARHeightAdditor))
    end

    if typ == 0 then
        NetworkResurrectLocalPlayer(Coords[1], Coords[2], Coords[3], 0.0, true, false)
        AnimpostfxStop('Dont_tazeme_bro')
        StopGameplayCamShaking(false)
    else
        ResurrectPed(ped)
        ClearPedTasksImmediately(ped)
        ClearPedBloodDamage(ped)
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
        SetEntityCollision(ped, true, true)
    end

    SetEntityCoords(ped, Coords[1], Coords[2], Coords[3])

    if dead then
        ClearPedBloodDamage(ped)
        SetEntityHealth(ped, GetEntityMaxHealth(ped))
        HardKillEffects(ped)
        ResetPedMovementClipset(ped, 0.0)
        FreshStateBag(ped)
        UpdateState(ped, "msInteralDeceased", GetGameTimer())
    elseif Config.Systems.DeathSys.ResetPlayerOnSuccessfulRevive then
        HardKillEffects(ped)
        FreshStateBag(ped)
    end

    SetEntityInvincible(ped, false)
    SetPedCanRagdoll(ped, true)
end

function OtherPlayer(pPed, isDead)
    TriggerServerEvent('cr_op_088128521', PedToNet(pPed), isDead)
end

function PlayerRevivingThemself(pPed)
    if(Config.Systems.DeathSys.Enabled == false) then return end
    if(Config.Systems.DeathSys.PlayersCanReviveThemselves == false) then return end

    CF_NOTIFY(GetActiveLocalization()[1])
    Wait(__config.RTime)

    if GetRevivalChances(pPed) == true then
        CF_NOTIFY(GetActiveLocalization()[2])
        CRGSWDSRevivalFunct(pPed, 0, false)
    else
        CF_NOTIFY(GetActiveLocalization()[3])
        CRGSWDSRevivalFunct(pPed, 0, true)
    end
end

function PlayerRevivingAnother(pPed)
    if(Config.Systems.DeathSys.Enabled == false) then return end
    if not IsAllowedToReviveOther() then return end

    local rPed = GetNearestPed(pPed, true)

    if rPed == nil then Log:hm("No Near Dead Entity.", __loghdr, 3) return end

    CF_NOTIFY(GetActiveLocalization()[4])

    local wCoords = GetEntityCoords(rPed)
    local Timeout = GetGameTimer() + __config.RTimeout
    Log:hm("Reviving Nearest Entity", __loghdr, 3)
    repeat
        Wait(150)
        local d = #(GetEntityCoords(pPed) - wCoords)

        if GetGameTimer() >= Timeout then
            CF_NOTIFY(GetActiveLocalization()[5])
            return
        end

        if not IsEntityDead(rPed) then return end
        if not DoesEntityExist(rPed) then return end
    until(d <= __config.RevivalDistance)

    CF_NOTIFY(GetActiveLocalization()[1])
    TaskStartScenarioInPlace(pPed, 'CODE_HUMAN_MEDIC_TEND_TO_DEAD', 0, true)
    Wait(__config.RTime)
    ClearPedTasksImmediately(pPed)

    if GetRevivalChances(rPed) == true then
        if IsPedAPlayer(rPed) then
            CF_NOTIFY(GetActiveLocalization()[7])
            OtherPlayer(rPed, false)
        else
            CF_NOTIFY(GetActiveLocalization()[7])
            CRGSWDSRevivalFunct(rPed, 1, false)
        end
    else
        if IsPedAPlayer(rPed) then
            CF_NOTIFY(GetActiveLocalization()[8] .. Entity(rPed).state.dsRTOD)
            OtherPlayer(rPed, true)
        else
            CF_NOTIFY(GetActiveLocalization()[8] .. Entity(rPed).state.dsRTOD)
            CRGSWDSRevivalFunct(rPed, 1, true)
        end
    end
end

RegisterNetEvent('cr_op_088128521c')
AddEventHandler('cr_op_088128521c', function(pedNet, isDead)
    if pedNet == PedToNet(PlayerPedId()) then
        CRGSWDSRevivalFunct(PlayerPedId(), 0, isDead)
    end
end)