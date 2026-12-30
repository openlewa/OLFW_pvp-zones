local currentZone = { type = 'world', id = nil, name = 'Open World PvP' }
local isDamageProtectedByZone = false
local lastNotifiedZone = nil

local function isPedAimedAtPlayer()
    local aiming, targetEntity = GetEntityPlayerIsFreeAimingAt(cache.playerId)
    if not aiming or not targetEntity or targetEntity == 0 then return false end
    return IsEntityAPed(targetEntity) and IsPedAPlayer(targetEntity)
end

local function inSphere(coords, zone)
    local dx = coords.x - zone.coords.x
    local dy = coords.y - zone.coords.y
    return (dx * dx + dy * dy) <= (zone.radius * zone.radius)
end

local function resolveZone(coords)
    for _, zone in ipairs(Config.Zones.event) do
        if inSphere(coords, zone) then
            return 'event', zone.id, zone.name
        end
    end

    for _, zone in ipairs(Config.Zones.safe) do
        if inSphere(coords, zone) then
            return 'safe', zone.id, zone.name
        end
    end

    for _, zone in ipairs(Config.Zones.hot) do
        if inSphere(coords, zone) then
            return 'hot', zone.id, zone.name
        end
    end

    return 'world', nil, 'Open World PvP'
end

local function syncZoneToServer()
    TriggerServerEvent('pvp_zones:server:updateZone', currentZone.type, currentZone.id, currentZone.name)
    LocalPlayer.state:set('pvpZoneType', currentZone.type, true)
    LocalPlayer.state:set('pvpZoneId', currentZone.id or '', true)
    LocalPlayer.state:set('pvpZoneName', currentZone.name, true)
end

CreateThread(function()
    while true do
        local coords = GetEntityCoords(cache.ped)
        local zoneType, zoneId, zoneName = resolveZone(coords)

        if currentZone.type ~= zoneType or currentZone.id ~= zoneId then
            currentZone.type = zoneType
            currentZone.id = zoneId
            currentZone.name = zoneName
            syncZoneToServer()

            if Config.ShowZoneNotifications and lastNotifiedZone ~= zoneName then
                lastNotifiedZone = zoneName
                local notifyType = zoneType == 'hot' and 'error' or zoneType == 'event' and 'inform' or 'success'
                exports['nd-pvp-bridge']:Notify(('Zone gewechselt: %s'):format(zoneName), notifyType)
            end
        end

        Wait(Config.UpdateIntervalMs)
    end
end)

CreateThread(function()
    while true do
        local waitTime = 1000
        local coords = GetEntityCoords(cache.ped)

        for zoneType, zones in pairs(Config.Zones) do
            for _, zone in ipairs(zones) do
                local dist = #(coords - zone.coords)
                if dist <= Config.DrawDistance then
                    waitTime = 0
                    local marker = Config.Markers[zoneType]
                    DrawMarker(marker.type, zone.coords.x, zone.coords.y, zone.coords.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, marker.scale.x, marker.scale.y, marker.scale.z, marker.color.r, marker.color.g, marker.color.b, marker.color.a, false, false, 2, false, nil, nil, false)
                end
            end
        end

        Wait(waitTime)
    end
end)

CreateThread(function()
    while true do
        if currentZone.type == 'safe' or currentZone.type == 'event' then
            if not isDamageProtectedByZone then
                isDamageProtectedByZone = true
                SetEntityCanBeDamaged(cache.ped, false)
                SetEntityInvincible(cache.ped, true)
            end

            if isPedAimedAtPlayer() then
                DisablePlayerFiring(cache.playerId, true)
                DisableControlAction(0, 24, true)
                DisableControlAction(0, 25, true)
                DisableControlAction(0, 257, true)
                DisableControlAction(0, 140, true)
                DisableControlAction(0, 141, true)
                DisableControlAction(0, 142, true)
            end
        else
            if isDamageProtectedByZone then
                isDamageProtectedByZone = false
                if not LocalPlayer.state.spawnProtected then
                    SetEntityCanBeDamaged(cache.ped, true)
                    SetEntityInvincible(cache.ped, false)
                end
            end
        end

        Wait(0)
    end
end)

exports('GetHotzoneById', function(zoneId)
    for _, zone in ipairs(Config.Zones.hot or {}) do
        if zone.id == zoneId then
            return zone
        end
    end
    return nil
end)

exports('GetCurrentZoneType', function()
    return currentZone.type
end)

exports('GetCurrentZoneId', function()
    return currentZone.id
end)

exports('IsInHotzone', function()
    return currentZone.type == 'hot'
end)
