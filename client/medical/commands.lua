--[[
    Medical Commands
    Chat commands for wound inspection and medical treatment.
    /wounds - View own wounds
    /woundsnear - View nearest ped's wounds
    /treat - Open treatment menu
    /treat [name] - Apply specific treatment
]]

-- /wounds - View own wound summary
RegisterCommand("wounds", function()
    local ped = PlayerPedId()
    local lines = GSW.FormatWoundSummary(ped)
    for _, line in ipairs(lines) do
        GSW.Notify(line)
    end
end, false)

-- /woundsnear - View nearby ped's wounds
RegisterCommand("woundsnear", function()
    local ped = PlayerPedId()
    local nearPed = GSW.GetNearestPed(ped)
    if not nearPed then
        GSW.Notify("~r~No ped nearby")
        return
    end
    local lines = GSW.FormatWoundSummary(nearPed)
    for _, line in ipairs(lines) do
        GSW.Notify(line)
    end
end, false)

-- /treat [treatment_name] - Open treatment menu or apply specific treatment
RegisterCommand("treat", function(_, args)
    if args[1] then
        -- Direct treatment application
        GSW.QuickApplyTreatment(args[1])
    else
        -- Open treatment menu
        GSW.QuickTreat()
    end
end, false)

-- /bandage - Quick bandage
RegisterCommand("bandage", function()
    GSW.QuickApplyTreatment("bandage")
end, false)

-- /tourniquet - Quick tourniquet
RegisterCommand("tourniquet", function()
    GSW.QuickApplyTreatment("tourniquet")
end, false)

-- /painkillers - Quick painkillers
RegisterCommand("painkillers", function()
    GSW.QuickApplyTreatment("painkillers", true)
end, false)

-- /vitals - View own vital signs
RegisterCommand("vitals", function()
    local ped = PlayerPedId()
    if not GSW.HasVitals(ped) then
        GSW.Notify("~w~No vital signs tracked (healthy)")
        return
    end

    local vitals = GSW.GetVitals(ped)
    GSW.Notify(string.format("~b~Blood:~w~ %d/%d mL", math.floor(vitals.blood_volume), vitals.max_blood))
    GSW.Notify(string.format("~r~Heart Rate:~w~ %d BPM", math.floor(vitals.heart_rate)))
    GSW.Notify(string.format("~b~Blood Pressure:~w~ %d/%d mmHg", math.floor(vitals.systolic_bp), math.floor(vitals.diastolic_bp)))
    GSW.Notify(string.format("~g~SpO2:~w~ %d%%", math.floor(vitals.spo2)))
    GSW.Notify(string.format("~o~Pain:~w~ %d/100", math.floor(vitals.pain)))
    GSW.Notify(string.format("~y~Consciousness:~w~ %d/100", math.floor(vitals.consciousness)))
    GSW.Notify(string.format("~r~Shock Stage:~w~ %d/4", vitals.shock_stage))

    if vitals.in_cardiac_arrest then
        GSW.Notify("~r~** CARDIAC ARREST **")
    end
    if vitals.has_pneumothorax then
        GSW.Notify("~r~** PNEUMOTHORAX ** (severity: " .. string.format("%.0f%%", vitals.pneumothorax_severity * 100) .. ")")
    end
end, false)

-- /vitalsnear - View nearby ped's vital signs
RegisterCommand("vitalsnear", function()
    local ped = PlayerPedId()
    local nearPed = GSW.GetNearestPed(ped)
    if not nearPed then
        GSW.Notify("~r~No ped nearby")
        return
    end
    if not GSW.HasVitals(nearPed) then
        GSW.Notify("~w~Target has no injuries")
        return
    end

    local vitals = GSW.GetVitals(nearPed)
    GSW.Notify(string.format("~b~Blood:~w~ %d/%d mL", math.floor(vitals.blood_volume), vitals.max_blood))
    GSW.Notify(string.format("~r~HR:~w~ %d  ~b~BP:~w~ %d/%d  ~g~SpO2:~w~ %d%%",
        math.floor(vitals.heart_rate),
        math.floor(vitals.systolic_bp), math.floor(vitals.diastolic_bp),
        math.floor(vitals.spo2)))
    GSW.Notify(string.format("~o~Pain:~w~ %d  ~y~Con:~w~ %d  ~r~Shock:~w~ %d",
        math.floor(vitals.pain), math.floor(vitals.consciousness), vitals.shock_stage))
end, false)
