fx_version 'cerulean'
game 'gta5'

author 'Thug Developer'
description 'Sistema de Armário Policial usando ox_inventory e ox_lib'
version '1.1.0'

shared_scripts {
    '@ox_lib/init.lua',
    '@qb-core/shared/locale.lua',
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

dependencies {
    'ox_lib',
    'ox_inventory',
    'qb-core'
}

lua54 'yes'