fx_version 'cerulean'
game 'gta5'

author 'CoreTeam'
description 'Custom Crafting System for Qbox'
version '2.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

dependencies {
    'qbx_core',
    'ox_lib',
    'ox_target'
}
server_scripts {
    'server.lua',
    'update_checker.lua'
}