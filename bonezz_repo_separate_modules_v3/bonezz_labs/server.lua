
local QBCore = exports['qb-core']:GetCoreObject()

local function hasItems(Player, inputs)
    for _,it in ipairs(inputs) do
        local name, count = it[1], it[2]
        local item = Player.Functions.GetItemByName(name)
        if not item or (item.amount or 0) < count then
            return false, name
        end
    end
    return true
end

RegisterNetEvent('bonezz_labs:server:craft', function(inputs, outputs)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    local ok, missing = hasItems(Player, inputs)
    if not ok then
        TriggerClientEvent('QBCore:Notify', src, 'Missing: '..missing, 'error')
        return
    end
    for _,it in ipairs(inputs) do Player.Functions.RemoveItem(it[1], it[2]) end
    for _,it in ipairs(outputs) do
        Player.Functions.AddItem(it[1], it[2])
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[it[1]], 'add')
    end
    TriggerClientEvent('QBCore:Notify', src, 'Crafted successfully.', 'success')
end)
