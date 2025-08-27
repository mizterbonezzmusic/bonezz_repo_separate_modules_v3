
local QBCore = exports['qb-core']:GetCoreObject()
CreateThread(function()
    exports['qb-target']:AddCircleZone('bonezz_rehab_desk', BonezzRehabDesk, 1.2, {name='bonezz_rehab_desk'}, {
        options = { { icon = 'fa-solid fa-notes-medical', label = 'Check into Rehab (Free)', action = function()
            TriggerServerEvent('bonezz_rehab:server:rehab')
        end } },
        distance = 2.0
    })
end)

RegisterNetEvent('bonezz_rehab:client:done', function()
    local ped = PlayerPedId()
    DoScreenFadeOut(600); Wait(700)
    SetEntityHealth(ped, GetEntityMaxHealth(ped))
    ClearPedTasksImmediately(ped)
    Wait(600)
    DoScreenFadeIn(600)
    exports['qb-core']:GetCoreObject().Functions.Notify("Rehab complete. You feel reset.", 'success')
end)
