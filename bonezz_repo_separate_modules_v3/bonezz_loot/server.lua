
local QBCore = exports['qb-core']:GetCoreObject()

local rarity = {
    {chance=50, label='Common', items={{'bandage',1}}},
    {chance=30, label='Uncommon', items={{'lockpick',1}}},
    {chance=15, label='Rare', items={{'coke_powder',1}}},
    {chance=4,  label='Epic', items={{'meth_bag',1}}},
    {chance=1,  label='Legendary', items={{'weapon_pistol',1}}},
}

RegisterNetEvent('bonezz_loot:server:roll', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    local roll = math.random(1,100)
    local bucket = rarity[1]
    local acc = 0
    for _,r in ipairs(rarity) do
        acc = acc + r.chance
        if roll <= acc then bucket = r break end
    end
    for _,it in ipairs(bucket.items) do
        Player.Functions.AddItem(it[1], it[2])
        TriggerClientEvent('inventory:client:ItemBox', src, QBCore.Shared.Items[it[1]], 'add')
    end
    TriggerClientEvent('QBCore:Notify', src, 'Loot: '..bucket.label, 'success')
end)
