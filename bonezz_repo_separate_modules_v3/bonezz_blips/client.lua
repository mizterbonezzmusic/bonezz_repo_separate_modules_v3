
local QBCore = exports['qb-core']:GetCoreObject()

local function addBlip(pos, sprite, color, scale, name)
    local blip = AddBlipForCoord(pos.x, pos.y, pos.z)
    SetBlipSprite(blip, sprite)
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, scale or 0.8)
    SetBlipColour(blip, color or 0)
    SetBlipAsShortRange(blip, false)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(name)
    EndTextCommandSetBlipName(blip)
    return blip
end

CreateThread(function()
    while not BonezzBlipSets do Wait(100) end
    for _,v in ipairs(BonezzBlipSets.dealers) do addBlip(v, 496, 3, 0.8, "Dealer") end
    for _,v in ipairs(BonezzBlipSets.clerks) do addBlip(v, 59, 17, 0.8, "Clerk Dealer") end
    for _,v in ipairs(BonezzBlipSets.farms) do addBlip(v, 496, 2, 0.75, "Farm") end
    for _,v in ipairs(BonezzBlipSets.labs) do addBlip(v, 499, 7, 0.8, "Drug Lab") end
    addBlip(BonezzBlipSets.blackmarket, 84, 1, 0.9, "Black Market")
    local pdata = QBCore.Functions.GetPlayerData()
    local job = pdata and pdata.job and pdata.job.name or "unemployed"
    if job == "police" or job == "uc" then
        for _,v in ipairs(BonezzBlipSets.safehouses) do addBlip(v, 526, 29, 0.8, "Safehouse") end
    end
end)
