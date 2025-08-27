
local QBCore = exports['qb-core']:GetCoreObject()
RegisterNetEvent('bonezz_blackmarket:server:buy', function(item, price, amt)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    price = math.floor(tonumber(price or 0))
    amt = math.floor(tonumber(amt or 1))
    if (Player.PlayerData.money.cash or 0) < price then
        TriggerClientEvent('QBCore:Notify', src, 'Not enough cash.', 'error'); return
    end
    Player.Functions.RemoveMoney('cash', price)
    Player.Functions.AddItem(item, amt)
    TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[item], 'add')
    TriggerClientEvent('QBCore:Notify', src, 'Purchased.', 'success')
end)
