
local QBCore = exports['qb-core']:GetCoreObject()

local function openLabMenu(lab)
    local opts = {}
    for i,rcp in ipairs(lab.recipes) do
        opts[#opts+1] = { header = rcp.label, txt='Craft at '..lab.name, params = { event='bonezz_labs:client:craft', args = { lab = lab, recipe = rcp } } }
    end
    exports['qb-menu']:openMenu(opts)
end

RegisterNetEvent('bonezz_labs:client:craft', function(data)
    local rcp = data.recipe
    TriggerServerEvent('bonezz_labs:server:craft', rcp.inputs, rcp.outputs)
end)

CreateThread(function()
    for i,lab in ipairs(BonezzLabs) do
        exports['qb-target']:AddCircleZone('bonezz_lab_'..i, lab.pos, 1.8, {name='bonezz_lab_'..i}, {
            options = { { icon='fa-solid fa-flask', label='Open '..lab.name, action=function() openLabMenu(lab) end } },
            distance = 2.0
        })
    end
end)
