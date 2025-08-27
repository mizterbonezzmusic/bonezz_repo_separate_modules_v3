
local QBCore = exports['qb-core']:GetCoreObject()

CreateThread(function()
    exports['qb-target']:AddCircleZone('bonezz_blackmarket', BonezzBlackMarket.pos, 2.0, {name='bonezz_blackmarket'}, {
        options = { { icon='fa-solid fa-skull-crossbones', label = 'Open Black Market', action=function()
            local opts = {}
            for _,it in ipairs(BonezzBlackMarket.items) do
                opts[#opts+1] = { header = it.label..' - $'..it.price, params = { event='bonezz_blackmarket:client:buy', args=it } }
            end
            exports['qb-menu']:openMenu(opts)
        end } },
        distance = 3.0
    })
end)

RegisterNetEvent('bonezz_blackmarket:client:buy', function(it)
    TriggerServerEvent('bonezz_blackmarket:server:buy', it.item, it.price, it.amount or 1)
end)
