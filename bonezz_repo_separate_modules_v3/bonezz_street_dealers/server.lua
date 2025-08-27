
local QBCore = exports['qb-core']:GetCoreObject()
RegisterNetEvent('bonezz_street_dealers:server:buy', function(item, price, amount)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    price = math.floor(tonumber(price or 0) * (amount or 1))
    if (Player.PlayerData.money.cash or 0) < price then
        TriggerClientEvent('QBCore:Notify', src, 'Not enough cash.', 'error'); return
    end
    Player.Functions.RemoveMoney('cash', price)
    Player.Functions.AddItem(item, amount or 1)
    TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[item], 'add')
    TriggerClientEvent('QBCore:Notify', src, 'Purchased.', 'success')
end)
