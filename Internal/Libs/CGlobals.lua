__RESOURCE_NAME__ = GetCurrentResourceName()

-- Configuration Items
repeat
    Wait(0)
until LoadYamlFile ~= nil
Config = LoadYamlFile("Configuration/Config")
