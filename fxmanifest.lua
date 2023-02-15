fx_version "cerulean"
games { "gta5" }
lua54 "yes"

author "Caleb B."
description "An Advanced Wounding System"
version "BRANCH: RELEASE | VERSION: 10.0.26"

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