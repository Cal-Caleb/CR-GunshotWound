if Config.Framework then
local function gtl(t)
    local i = 0
    for _,_ in pairs(t) do
        i = i + 1
    end
    return i
end

RegisterCommand("GSW_Examine", function()
    local player = PlayerPedId()
    local target = GetNearestPed(player, false)
    local them = true
    local YouThemString = "null"

    if target == nil then
        target = player
        them = false
    end

    local Wounds = Entity(target).state.gsDamagesRecorded
    local WoundCounts = {}

    if Wounds == nil or #Wounds == 0 then
        if them then
            CF_NOTIFY(Localization(15, {"You/Them"}, {18}))
        else
            CF_NOTIFY(Localization(15, {"You/Them"}, {19}))
        end
        return
    end

    if them then
        YouThemString = GetActiveLocalization()[18]
    else
        YouThemString = GetActiveLocalization()[19]
    end

    for _,v in pairs(Wounds) do
        local BG = v.BG
        local WG = v.WG
        local BG_PT = Config.Systems.DetHand.BoneIndexerGroup[BG].PTRW
        local WG_PT = Config.Systems.DetHand.WeaponIndexerGroup[WG].PTRW
        local BG_WG_S = Localization(21, {"Weapon", "bone"}, {WG_PT, BG_PT})

        WoundCounts[BG_WG_S] = WoundCounts[BG_WG_S] or {}
        WoundCounts[BG_WG_S].c = (WoundCounts[BG_WG_S].c or 0) + 1
        WoundCounts[BG_WG_S].b = BG_PT
        WoundCounts[BG_WG_S].w = WG_PT
    end

    local Symptoms = {}
    local SymptomString = them and GetActiveLocalization()[18] .. " " or GetActiveLocalization()[19] .. " "
    local ActiveThreads = GetAllActiveThreads()
    local ActiveBleeds = GetBleedingEntities()
    local ExaminationPedNet = PedToNet(target)
    for pedNet, threadsData in pairs(ActiveThreads) do
        if pedNet == ExaminationPedNet then
            for _, threadData in pairs(threadsData) do
                local effectId = threadData.effectId

                if effectId == 0 and Config.Systems.MedicalExamination[0] == true then
                    Symptoms["are_Unconscious"] = (Symptoms["are_Unconscious"] or 0) + 1
                elseif effectId == 2 and Config.Systems.MedicalExamination[2] == true then
                    Symptoms["has_{c}_Broken Bone"] = (Symptoms["has_{c}_Broken Bone"] or 0) + 1
                elseif effectId == 3 and Config.Systems.MedicalExamination[3] == true then
                    Symptoms["has_a_Concussion"] = (Symptoms["has_a_Concussion"] or 0) + 1
                elseif effectId == 4 and Config.Systems.MedicalExamination[4] == true then
                    Symptoms["are_Paralyzed"] = (Symptoms["are_Paralyzed"] or 0) + 1
                elseif effectId == 5 and Config.Systems.MedicalExamination[5] == true then
                    Symptoms["are_in_Shock"] = (Symptoms["are_in_Shock"] or 0) + 1
                elseif effectId == 6 and Config.Systems.MedicalExamination[6] == true then
                    Symptoms["has_a_Brain_Injury"] = (Symptoms["has_a_Brain_Injury"] or 0) + 1
                end
            end
            goto FoundPedsData
        end
    end
    ::FoundPedsData::

    if Config.Systems.MedicalExamination[1] == true then
        for entNet,bleeddata in pairs(ActiveBleeds) do
            if NetEntityFromID(entNet) == target then
                local str = "are_Bleeding_x{c}"
                Symptoms[str] = #bleeddata.Wounds
                goto FoundPedsBleed
            end
        end
    end
    ::FoundPedsBleed::

    local SymptonsLength = gtl(Symptoms)

    if SymptonsLength > 0 then
        local iter = 1
        for text,count in pairs(Symptoms) do
            if iter > 1 and iter < SymptonsLength then
                SymptomString = SymptomString .. GetActiveLocalization()[22]
            elseif iter > 1 and iter == SymptonsLength then
                SymptomString = SymptomString .. GetActiveLocalization()[23]
            end
            if string.find(text, "{c}") ~= nil then
                SymptomString = SymptomString .. text:gsub("_", " "):gsub("{c}", count)
            else
                SymptomString = SymptomString .. text:gsub("_", " ")
            end

            iter = iter + 1
        end
    end

    local Revival_Odds = nil
    if IsEntityDead(target) then
        local Revivals = {}

        for i=1,Config.Systems.DeathSys.SurvivalOddsAccuracyRounds do
            local r = GetRevivalChances(target)
            if r then
                Revivals[#Revivals+1] = i
            end
        end

        Revival_Odds = (#Revivals / Config.Systems.DeathSys.SurvivalOddsAccuracyRounds) * 100
    end

    local CWoundCounts = GetNITableCount(WoundCounts)
    if Config.Systems.Medical.ExamineStopEndMessages then CF_NOTIFY(Config.Systems.Localization[Config.Systems.Localization.Active][12]) end
    for _,v in pairs(WoundCounts) do
        CF_NOTIFY(Localization(13, {"You/Them", "Count", "Wound", "BodyPart"}, {YouThemString, tostring(v.c), tostring(v.w), tostring(v.b)}))

        if CWoundCounts > 1 then
            Wait(1000)
        end
    end

    CF_NOTIFY(Localization(24, {"BloodLevels"}, {tostring(Entity(target).state.eblBloodLevels or Config.Effects.Bleedout.StartingBloodAmount)}))
    if SymptonsLength > 0 then
        CF_NOTIFY(Localization(25, {"Sym"}, {tostring(SymptomString)}))
    end

    if IsEntityDead(target) then CF_NOTIFY(Localization(26, {"Odds"}, {tostring(Revival_Odds)})) end
    if Config.Systems.Medical.ExamineStopEndMessages then CF_NOTIFY(Config.Systems.Localization[Config.Systems.Localization.Active][14]) end
end)
end