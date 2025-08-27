fx_version 'cerulean'
game 'gta5'
lua54 yes

name 'bonezz_safehouses'
author 'Bonezz'
description 'bonezz_safehouses module (txAdmin/QBCore friendly)'
version '1.0.0'
client_scripts {
    'client.lua',
    'shared.lua'
}
server_scripts {
    'server.lua'
}
dependencies {
    'qb-core',
    'qb-target',
    'qb-inventory',
    'qb-clothing'
}
