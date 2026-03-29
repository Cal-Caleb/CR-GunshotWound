fx_version "cerulean"
games { "gta5" }
lua54 "yes"

author "Caleb B."
description "Realistic Wounding & Medical System"
version "11.0.0"

shared_scripts {
    'lib/yaml.lua',
    'lib/config_loader.lua',
    'lib/math_ext.lua',
    'lib/utils.lua',
}

client_scripts {
    'client/lib/*.lua',
    'client/core/*.lua',
    'client/effects/*.lua',
    'client/medical/*.lua',
    'client/misc/*.lua',
}

server_scripts {
    'server/*.lua',
}

escrow_ignore {
    'config/**/*.yaml',
}
