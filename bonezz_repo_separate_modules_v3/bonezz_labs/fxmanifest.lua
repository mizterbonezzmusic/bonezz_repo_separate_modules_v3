fx_version 'cerulean'
game 'gta5'
lua54 yes

name 'bonezz_labs'
author 'Bonezz'
description 'bonezz_labs module (txAdmin/QBCore friendly)'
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
    'qb-menu',
    'qb-input',
    'qb-inventory'
}
