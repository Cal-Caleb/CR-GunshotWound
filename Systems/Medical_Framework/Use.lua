if Config.Framework then

local __loghdr = "QB Medical Item"
local function UseLocalization(Int, Item, Near)
    local msg = Config.Systems.Localization[Config.Systems.Localization.Active][Int]
    if msg == nil then msg = "Error: Localization not found." end
    if Item == nil then print("Invalid Localization Item.") return end

    if Near == nil then
        return msg:gsub("{Item}", Item)
    else
        return msg:gsub("{Item}", Item):gsub("{You/Near}", Near)
    end
end

local function Utilization(ItemData, Target)
    if ItemData.Effects.Blackout ~= nil and ItemData.Effects.Blackout == 1 then
        SetIndividualHardkill(Target, 0)
        Log:hm("Cleared Blackout Effect", __loghdr, 3)
    end
    if ItemData.Effects.Bleedout ~= nil and ItemData.Effects.Bleedout ~= 0 then
        if ItemData.Effects.Bleedout == 1 then
            ClearEntityBleedingWound(Target)
            Log:hm("Cleared 1 Bleeding Wound", __loghdr, 3)
        end
        if ItemData.Effects.Bleedout == 2 then
            SetIndividualHardkill(Target, 1)
            Log:hm("Cleared All Bleeding Wounds", __loghdr, 3)
        end
    end
    if ItemData.Effects.BoneFracture ~= nil and ItemData.Effects.BoneFracture == 1 then
        SetIndividualHardkill(Target, 2)
        Log:hm("Cleared Bone Fracture Effect", __loghdr, 3)
    end
    if ItemData.Effects.Concussion ~= nil and ItemData.Effects.Concussion == 1 then
        SetIndividualHardkill(Target, 3)
        Log:hm("Cleared Concussion Effect", __loghdr, 3)
    end
    if ItemData.Effects.Health ~= nil and ItemData.Effects.Health ~= 0 then
        SetEntityHealth(Target, GetEntityHealth(Target) + ItemData.Effects.Health)
        Log:hm("Added " .. ItemData.Effects.Health .. " Health", __loghdr, 3)
    end
    if ItemData.Effects.Hunger ~= nil and ItemData.Effects.Hunger ~= 0 then
        UpdateHunger(ItemData)
        Log:hm("Added " .. ItemData.Effects.Hunger .. " Hunger", __loghdr, 3)
    end
    if ItemData.Effects.Thirst ~= nil and ItemData.Effects.Thirst ~= 0 then
        UpdateThirst(ItemData)
        Log:hm("Added " .. ItemData.Effects.Thirst .. " Thrst", __loghdr, 3)
    end
    if ItemData.Effects.Paralyzation ~= nil and ItemData.Effects.Paralyzation == 1 then
        SetIndividualHardkill(Target, 4)
        Log:hm("Cleared Paralyzation Effect", __loghdr, 3)
    end
    if ItemData.Effects.Shock ~= nil and ItemData.Effects.Shock == 1 then
        SetIndividualHardkill(Target, 5)
        Log:hm("Cleared Shock Effect", __loghdr, 3)
    end
    if ItemData.Effects.TBI ~= nil and ItemData.Effects.TBI == 1 then
        SetIndividualHardkill(Target, 6)
        Log:hm("Cleared TBI Effect", __loghdr, 3)
    end
    if ItemData.Effects.TunnelVision ~= nil and ItemData.Effects.TunnelVision == 1 then
       SetIndividualHardkill(Target, 7)
       Log:hm("Cleared TunnelVision Effect", __loghdr, 3)
    end
    if ItemData.Effects.ReviveDead ~= nil and ItemData.Effects.ReviveDead ~= 0 then
        if Target == PlayerPedId() then
            if ItemData.Effects.ReviveDead == 2 then
                PlayerRevivingThemself(Target)
                Log:hm("Reviving the Dead (1)", __loghdr, 3)
            else
            end
        else
            if ItemData.Effects.ReviveDead == 1 then
                PlayerRevivingAnother(Target)
                Log:hm("Reviving the Dead (2)", __loghdr, 3)
            else
            end
        end
    end
    if ItemData.Effects.ClearRecords ~= nil and ItemData.Effects.ClearRecords ~= 0 then
        if ItemData.Effects.ClearRecords == 1 then
            local Records = Entity(Target).state.gsDamagesRecorded
            local RecordsCount = #Records

            if RecordsCount > 0 then
                for i,v in pairs(Records) do
                    if v.BG ~= 0 then
                        Records[i] = nil
                    end
                end
            end

            UpdateState(Target, "gsDamagesRecorded", {})
            Log:hm("Cleared Non-Headshot Damage Records", __loghdr, 3)
        end
        if ItemData.Effects.ClearRecords == 2 then
            UpdateState(Target, "gsDamagesRecorded", {})
            Log:hm("Cleared All Damage Records", __loghdr, 3)
        end
    end

    if ItemData.Effects.AddBlood ~= nil and ItemData.Effects.AddBlood ~= 0 then
        local currentBlood = Entity(Target).state.eblBloodLevels or Config.Effects.Bleedout.StartingBloodAmount

        UpdateState(Target, "eblBloodLevels", currentBlood + ItemData.Effects.AddBlood)
        Log:hm("Added " .. ItemData.Effects.AddBlood .. " Blood", __loghdr, 3)
    end
end

local function GetNearestPedWithWounds(ped)
    local pcoords = GetEntityCoords(ped)
    local rdist = Config.Systems.MFunct.NPMinDist
    local rped = nil

    for _,v in pairs(GetGamePool("CPed")) do
        if v ~= ped then
            local vcoords = GetEntityCoords(v)
            local dist = #(pcoords - vcoords)
            local wounds = Entity(v).state.gsDamagesRecorded
            if dist < rdist then
                if wounds ~= nil or #wounds > 0 then
                    rdist = dist
                    rped = v
                end
            end
        end
    end

    if rped == nil then
        rped = PlayerPedId()
    end

    return rped
end

RegisterNetEvent("CR_GSW_UseItem", function(item)
    local Item = item.name
    local ItemData = Framework_Medical_Items[Item]

    if ItemData ~= nil then
        local Success = nil
        local isPlayer = false
        local PlayerPed = PlayerPedId()
        local Target = GetNearestPedWithWounds(PlayerPed)
        local Wounds = Entity(Target).state.gsDamagesRecorded

        if Wounds == nil or #Wounds == 0 then
            CF_NOTIFY(Config.Systems.Localization[Config.Systems.Localization.Active][20])
            return
        end

        if Target == PlayerPed then
            CF_NOTIFY(UseLocalization(9, Item, Config.Systems.Localization[Config.Systems.Localization.Active][16]))
        else
            if IsPedAPlayer(Target) or NetworkGetEntityOwner(Target) ~= PlayerId() then
                isPlayer = true
            end

            CF_NOTIFY(UseLocalization(9, Item, Config.Systems.Localization[Config.Systems.Localization.Active][17]))
        end

        while(not HasAnimDictLoaded(ItemData.Animation[1])) do
            RequestAnimDict(ItemData.Animation[1])
            Wait(1)
        end

        if ItemData.UseProgressBar then
            TriggerProgressBar(Item, ItemData)
        else
            Success = true
        end

        while Success == nil do
            Wait(0)
        end

        if Success then
            CF_NOTIFY(UseLocalization(10, Item))

            TriggerServerEvent("CR_GSW_RemoveItem", Item)
            StopAnimTask(PlayerPed, ItemData.Animation[1], ItemData.Animation[2], 1.0)

            if isPlayer then
                TriggerServerEvent("CR_GSW::SyncMed", ItemData, PedToNet(Target))
            else
                Utilization(ItemData, Target)
            end
        else
            CF_NOTIFY(UseLocalization(11, Item))

            StopAnimTask(PlayerPed, ItemData.Animation[1], ItemData.Animation[2], 1.0)
        end
    else
        Log:hm("Medical Item for " .. item.name .. " is nil.", __loghdr, 2.0)
    end
end)

RegisterNetEvent("CR_GSW::SYNCYMEDY", function(ItemData, Target)
    Target = NetToPed(Target)

    if NetworkGetEntityOwner(Target) == PlayerId() then
        Utilization(ItemData, Target)
    end
end)
end