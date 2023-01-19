fx_version "cerulean"
games { "gta5" }
lua54 "yes"

author "Caleb B."
description "GSWV9"
version "BRANCH: RELEASE | VERSION: 0.9.4 ESCROW"

ui_page "Systems/Medical_Standalone/mmHTML/mMenu.html"
files {
    "Systems/Medical_Standalone/mmHTML/*.css",
    "Systems/Medical_Standalone/mmHTML/*.html",
    "Systems/Medical_Standalone/mmHTML/*.js",
}

shared_scripts {
    "Datasets/*.lua",
    "Datasets/**/*.lua",
    "config.lua",
}
client_scripts {
    "Systems/ClientUtils/*.lua",
    "Effects/*.lua",
    "Systems/Death/*.lua",
    "Systems/DetectionHandling/*.lua",
    "Systems/*.lua",
    "Systems/Hospitals/*.lua",
    "Systems/BloodtrailSyncing/Client.lua",
    "Systems/Exports.lua",
    "Systems/Medical_Framework/Use.lua",
    "Systems/Medical_Framework/Examine.lua",
    "Systems/Medical_Framework/UE_NeedsSet.lua",
    'Systems/Medical_Standalone/*.lua',
    'Systems/Medical_Standalone/Handlers/*.lua',
    'Systems/Medical_Standalone/Handlers/Types/*.lua',
}
server_scripts {
    "Systems/BloodtrailSyncing/Server.lua",
    "Systems/ServerUtils/*.lua",
    "Systems/Medical_Framework/UE_ItemReg.lua",
}
escrow_ignore {
    "config.lua",
    "Datasets/*.lua",
    "Datasets/**/*.lua",
    "Systems/Medical_Framework/UE_ItemReg.lua",
    "Systems/Medical_Framework/UE_NeedsSet.lua",
    "Systems/Medical_Standalone/Handlers/Types/*.lua",
    "Systems/Exports.lua",
    "Systems/ConfigurableFunctions.lua",
    "Systems/ServerUtils/UE_Events.lua",
    "Systems/Hospitals/UE_Copay.lua",
    "Systems/Death/UE_OnDeath.lua",
    "Systems/Death/UE_Functions.lua",
    "Systems/ClientUtils/Keymappings.lua"
}