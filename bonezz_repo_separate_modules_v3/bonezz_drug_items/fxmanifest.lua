fx_version 'cerulean'
game 'gta5'
lua54 yes

name 'bonezz_drug_items'
author 'Bonezz'
description 'bonezz_drug_items module (txAdmin/QBCore friendly)'
version '1.0.0'

shared_scripts {
    'items.lua'
}

server_scripts {
    'server.lua'
}
dependencies {
    'qb-core',
    'qb-inventory'
}
