AddEventHandler("weaponDamageEvent", function(sender, data)
    print(sender, json.encode(data))
end)
