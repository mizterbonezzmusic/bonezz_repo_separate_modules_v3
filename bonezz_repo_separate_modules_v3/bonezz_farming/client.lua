
local QBCore = exports['qb-core']:GetCoreObject()
local picking = false

CreateThread(function()
    for i,f in ipairs(BonezzFarms) do
        exports['qb-target']:AddCircleZone('bonezz_farm_'..i, f.pos, 1.8, {name='bonezz_farm_'..i}, {
            options = {
                { icon='fa-solid fa-hand', label = 'Harvest '..f.name, action = function()
                    if picking then return end
                    picking = true
                    TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_GARDENER_PLANT', 0, true)
                    QBCore.Functions.Progressbar('bonezz_pick_'..i, 'Harvesting '..f.name..'...', 5000, false, true, {}, {}, {}, {}, function()
                        ClearPedTasks(PlayerPedId())
                        TriggerServerEvent('bonezz_farming:server:give', f.item, 1)
                        picking = false
                    end, function()
                        ClearPedTasks(PlayerPedId())
                        picking = false
                    end)
                end }
            },
            distance = 2.0
        })
    end
end)
