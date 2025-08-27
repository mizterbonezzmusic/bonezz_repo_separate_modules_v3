fx_version 'cerulean'
game 'gta5'
lua54 yes

name 'bonezz_street_dealers'
author 'Bonezz'
description 'bonezz_street_dealers module (txAdmin/QBCore friendly)'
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
    'qb-inventory'
}
