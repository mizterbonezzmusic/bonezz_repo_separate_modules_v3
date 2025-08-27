
-- Prevent fall-death/ragdoll on spawn (lets qb-spawn manage actual spawn)
local graceSeconds = 8
local already = false

local function groundSafeSet(ped)
    local x,y,z = table.unpack(GetEntityCoords(ped))
    local found, gz = GetGroundZFor_3dCoord(x, y, z + 50.0, false)
    if found then SetEntityCoordsNoOffset(ped, x, y, gz + 0.75, false, false, false) end
end

local function applyGrace(ped)
    SetEntityInvincible(ped, true)
    SetPedCanRagdoll(ped, false)
    SetPedConfigFlag(ped, 32, true)
    Wait(graceSeconds * 1000)
    SetPedConfigFlag(ped, 32, false)
    SetPedCanRagdoll(ped, true)
    SetEntityInvincible(ped, false)
end

local function onSpawned()
    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then return end
    groundSafeSet(ped)
    if already then return end
    already = true
    CreateThread(function()
        applyGrace(ped)
        Wait(10000)
        already = false
    end)
end

AddEventHandler('playerSpawned', onSpawned)
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', onSpawned)
