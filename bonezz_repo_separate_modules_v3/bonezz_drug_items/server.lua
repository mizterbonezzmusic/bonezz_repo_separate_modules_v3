
local QBCore = exports['qb-core']:GetCoreObject()
local items = QBCore.Shared.Items or {}

if BonezzItems and type(BonezzItems) == 'table' then
    for _,it in ipairs(BonezzItems) do
        if items[it.name] == nil then
            items[it.name] = {
                name = it.name, label = it.label, weight = it.weight, type = it.type,
                image = it.image, unique = it.unique, useable = it.useable, shouldClose = true,
                combinable = nil, description = it.description
            }
        end
        if it.useable then
            QBCore.Functions.CreateUseableItem(it.name, function(source, item)
                TriggerClientEvent('bonezz_overdose:client:consume', source, it.name)
            end)
        end
    end
end

AddEventHandler('onResourceStart', function(res)
    if res == GetCurrentResourceName() then
        print('[bonezz_drug_items] Ensured items registered ('..tostring(#(BonezzItems or {}))..').')
    end
end)
