
local QBCore = exports['qb-core']:GetCoreObject()

local function openDealerMenu()
    local opts = {}
    for _,it in ipairs(BonezzDealerStock) do
        opts[#opts+1] = { header = it.label, params = { event = 'bonezz_street_dealers:client:buy', args = it } }
    end
    exports['qb-menu']:openMenu(opts)
end

RegisterNetEvent('bonezz_street_dealers:client:buy', function(it)
    TriggerServerEvent('bonezz_street_dealers:server:buy', it.item, it.price, 1)
end)

CreateThread(function()
    for i,pos in ipairs(BonezzDealers) do
        exports['qb-target']:AddCircleZone('bonezz_dealer_'..i, pos, 1.5, {name='bonezz_dealer_'..i}, {
            options = { {icon='fa-solid fa-cannabis', label='Talk to Dealer', action=openDealerMenu } },
            distance = 2.0
        })
    end
    for i,pos in ipairs(BonezzClerkDealers) do
        exports['qb-target']:AddCircleZone('bonezz_clerk_'..i, pos, 1.0, {name='bonezz_clerk_'..i}, {
            options = { {icon='fa-solid fa-user-tie', label='Ask Clerk (Back Room)', action=openDealerMenu } },
            distance = 2.0
        })
    end
end)
