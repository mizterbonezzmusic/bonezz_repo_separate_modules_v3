
local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent('bonezz_overdose:server:trackUse', function()
    local src = source
    local Player = QBCore.Functions.GetPlayer(src)
    if not Player then return end
    local md = Player.PlayerData.metadata or {}
    local now = os.time()
    local last = md._bonezz_lastUse or 0
    local uses = md._bonezz_useCount or 0
    if now - last <= (BonezzOD.decayMinutes * 60) then uses = uses + 1 else uses = 1 end
    Player.Functions.SetMetaData('_bonezz_useCount', uses)
    Player.Functions.SetMetaData('_bonezz_lastUse', now)
end)

QBCore.Functions.CreateCallback('bonezz_overdose:server:getState', function(src, cb)
    local Player = QBCore.Functions.GetPlayer(src); if not Player then cb(0, 0) return end
    local md = Player.PlayerData.metadata or {}
    cb(md._bonezz_useCount or 0, md.spawnedAt or 0)
end)

AddEventHandler('QBCore:Server:PlayerLoaded', function(Player)
    if Player and Player.Functions then
        Player.Functions.SetMetaData('spawnedAt', os.time())
    end
end)
