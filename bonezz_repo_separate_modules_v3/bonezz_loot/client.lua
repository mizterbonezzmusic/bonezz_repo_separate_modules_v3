
local QBCore = exports['qb-core']:GetCoreObject()

local function getClosestDeadPed()
    local player = PlayerPedId()
    local pcoords = GetEntityCoords(player)
    local closest, bestDist = nil, 3.0
    local handle, ped = FindFirstPed()
    local success
    repeat
        if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
            if IsPedDeadOrDying(ped, true) then
                local d = #(GetEntityCoords(ped) - pcoords)
                if d < bestDist then closest, bestDist = ped, d end
            end
        end
        success, ped = FindNextPed(handle)
    until not success
    EndFindPed(handle)
    return closest
end

CreateThread(function()
    RegisterKeyMapping('bonezz_loot', 'Loot nearest body', 'keyboard', 'H')
    RegisterCommand('bonezz_loot', function()
        local ped = getClosestDeadPed()
        if ped then
            TriggerServerEvent('bonezz_loot:server:roll')
        else
            QBCore.Functions.Notify('No body nearby to search.', 'error')
        end
    end, false)
end)
