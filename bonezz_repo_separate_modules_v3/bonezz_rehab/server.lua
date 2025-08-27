
local QBCore = exports['qb-core']:GetCoreObject()
RegisterNetEvent('bonezz_rehab:server:rehab', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end
    local md = Player.PlayerData.metadata or {}
    md.status = {}
    md.addiction = 0
    Player.Functions.SetMetaData('status', md.status)
    Player.Functions.SetMetaData('addiction', md.addiction)
    TriggerClientEvent('bonezz_rehab:client:done', src)
end)
