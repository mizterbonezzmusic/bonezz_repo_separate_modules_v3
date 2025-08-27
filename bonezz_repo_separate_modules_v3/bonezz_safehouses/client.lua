
local QBCore = exports['qb-core']:GetCoreObject()
local function jobAllowed()
    local pdata = QBCore.Functions.GetPlayerData()
    local job = pdata and pdata.job and pdata.job.name or "unemployed"
    return (job == "police" or job == "uc")
end

CreateThread(function()
    if not jobAllowed() then return end
    for i, p in ipairs(BonezzSafehouses) do
        local id = 'bonezz_safe_'..i
        exports['qb-target']:AddCircleZone(id, p, 1.4, {name=id}, {
            options = {
                {icon='fa-solid fa-box', label='Open Stash', action=function()
                    local stash = 'bonezz_safehouse_'..i
                    TriggerServerEvent('bonezz_safehouses:server:stash', stash)
                end},
                {icon='fa-solid fa-shirt', label='Wardrobe', action=function()
                    TriggerEvent('qb-clothing:client:openOutfitMenu')
                end},
                {icon='fa-solid fa-gun', label='Weapons Locker', action=function()
                    TriggerServerEvent('bonezz_safehouses:server:weapons')
                end},
            },
            distance = 2.0
        })
    end
end)
