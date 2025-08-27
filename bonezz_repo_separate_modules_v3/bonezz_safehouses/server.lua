
local QBCore = exports['qb-core']:GetCoreObject()

local function jobAllowed(Player)
    local job = Player.PlayerData.job and Player.PlayerData.job.name or "unemployed"
    return (job == "police" or job == "uc")
end

RegisterNetEvent('bonezz_safehouses:server:stash', function(stashId)
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    if not jobAllowed(Player) then return end
    local data = { maxweight = 500000, slots = 50 }
    TriggerClientEvent('inventory:client:SetCurrentStash', src, stashId)
    TriggerClientEvent('inventory:client:OpenInventory', src, { type='stash', id=stashId, title='Safehouse Locker', slots=data.slots }, data)
end)

RegisterNetEvent('bonezz_safehouses:server:weapons', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src); if not Player then return end
    if not jobAllowed(Player) then return end
    local free = {
        {name='weapon_pistol', amount=1},
        {name='weapon_smg', amount=1},
        {name='weapon_carbinerifle', amount=1},
        {name='weapon_stungun', amount=1},
        {name='ammo-9', amount=50},
        {name='ammo-rifle', amount=120},
    }
    for _,it in ipairs(free) do Player.Functions.AddItem(it.name, it.amount) end
    TriggerClientEvent('QBCore:Notify', src, 'Weapons taken.', 'success')
end)
