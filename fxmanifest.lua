fx_version "cerulean"
games { "gta5" }
lua54 "yes"

author "Caleb B. <https://discord.gg/aR2vvpURFA>"
description "An Advanced Wounding System"
version "11.0.0" -- REPLACE ME WITH GITHUB BUILD ID

files {
    'Configuration/**/*.yaml'
}

shared_scripts {
    'Configuration/**/*.lua',
}
client_scripts {
    'Internal/Libs/**/*.lua',
    'Internal/Client/**/*.lua',
}
server_scripts {
    'Internal/Server/**/*.lua',
}
escrow_ignore {
    'Configuration/**/*.lua',
}

dependencies {
    '/gameBuild:2189',
    '/onesync'
}
provide 'cr-gsw:v1100'