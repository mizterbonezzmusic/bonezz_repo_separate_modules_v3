
local QBCore = exports['qb-core']:GetCoreObject()
local Grace = BonezzOD.graceSeconds

RegisterNetEvent('bonezz_overdose:client:consume', function(itemName)
    TriggerServerEvent('bonezz_overdose:server:trackUse')
    QBCore.Functions.TriggerCallback('bonezz_overdose:server:getState', function(useCount, spawnedAt)
        local base = BonezzOD.baseChance
        local add = (useCount or 0) * (BonezzOD.perUseAdd or 0)
        local odChance = math.min(95, base + add)
        local now = os.time()
        if (now - (spawnedAt or 0)) <= Grace then odChance = 0 end
        local roll = math.random(1,100)
        if roll <= odChance then
            local ped = PlayerPedId()
            QBCore.Functions.Notify('You feel your heart racing...', 'error')
            DoScreenFadeOut(500); Wait(600); DoScreenFadeIn(500)
            SetEntityHealth(ped, math.max(120, GetEntityHealth(ped) - math.random(30, 80)))
            ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 0.4)
            if GetEntityHealth(ped) <= 120 then
                SetEntityHealth(ped, 0)
            else
                SetPedToRagdoll(ped, 4500, 5000, 0, false, false, false)
            end
        else
            QBCore.Functions.Notify('You feel the effects...', 'success')
        end
    end)
end)
