fx_version "cerulean"
games { "gta5" }
lua54 "yes"

author "Caleb B."
description "An Advanced Wounding System"
version "BRANCH: RELEASE | VERSION: 10.0.23"

files {
    '**/*.crconf'
}

shared_scripts {
    '**/*.sh.lua',
    '**/*.shu.lua'
}
client_scripts {
    '**/*.c.lua',
    '**/*.cu.lua',
    '**/*.cas.lua'
}
server_scripts {
    '**/*.s.lua',
    '**/*.su.lua',
    '**/*.cas.lua'
}
escrow_ignore {
    '**/*.cu.lua',
    '**/*.shu.lua',
    '**/*.su.lua',
}