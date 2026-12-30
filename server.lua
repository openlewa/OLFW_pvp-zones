local playerZones = {}

RegisterNetEvent('pvp_zones:server:updateZone', function(zoneType, zoneId, zoneName)
    local src = source
    local oldZone = playerZones[src]

    local newZone = {
        type = zoneType or 'world',
        id = zoneId,
        name = zoneName or 'Open World PvP',
        updatedAt = os.time()
    }

    playerZones[src] = newZone

    local state = Player(src).state
    state:set('pvpZoneType', newZone.type, true)
    state:set('pvpZoneId', newZone.id or '', true)
    state:set('pvpZoneName', newZone.name, true)

    TriggerEvent('pvp_zones:server:zoneChanged', src, oldZone, newZone)
end)

AddEventHandler('playerDropped', function()
    playerZones[source] = nil
end)

lib.callback.register('pvp_zones:server:getCurrentZone', function(source)
    return playerZones[source] or { type = 'world', id = nil, name = 'Open World PvP' }
end)

exports('GetPlayerZone', function(source)
    return playerZones[source] or { type = 'world', id = nil, name = 'Open World PvP' }
end)

exports('GetHotzoneById', function(zoneId)
    for _, zone in ipairs((Config.Zones and Config.Zones.hot) or {}) do
        if zone.id == zoneId then
            return zone
        end
    end
    return nil
end)
