Config = {}

Config.UpdateIntervalMs = 500
Config.DrawDistance = 140.0
Config.ShowZoneNotifications = true

Config.Markers = {
    safe = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 40, g = 140, b = 255, a = 110 } },
    hot = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 255, g = 60, b = 60, a = 110 } },
    event = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 180, g = 80, b = 255, a = 110 } }
}

Config.Zones = {
    safe = {
        { id = 'hospital_pillbox', name = 'Safezone: Pillbox Hospital', coords = vec3(307.11, -595.04, 43.28), radius = 95.0 },
        { id = 'hospital_mtzonah', name = 'Safezone: Mount Zonah Hospital', coords = vec3(-450.35, -347.18, 34.50), radius = 85.0 },
        { id = 'spawn_city', name = 'Safezone: Spawn City', coords = vec3(-540.58, -212.02, 37.65), radius = 75.0 },
        { id = 'shop_vespucci', name = 'Safezone: 24/7 Vespucci', coords = vec3(-1222.2, -907.2, 12.3), radius = 32.0 },
        { id = 'shop_grove', name = 'Safezone: 24/7 Grove', coords = vec3(25.74, -1346.71, 29.5), radius = 32.0 },
        { id = 'shop_sandy', name = 'Safezone: 24/7 Sandy', coords = vec3(1961.6, 3740.93, 32.34), radius = 35.0 }
    },
    hot = {
        { id = 'hot_airport', name = 'Hotzone: LS Airport', coords = vec3(-1036.8, -2733.8, 20.17), radius = 220.0 },
        { id = 'hot_docks', name = 'Hotzone: Docks', coords = vec3(1215.3, -3102.7, 5.9), radius = 220.0 },
        { id = 'hot_sandy_airfield', name = 'Hotzone: Sandy Airfield', coords = vec3(1738.9, 3284.1, 41.1), radius = 260.0 }
    },
    event = {
        { id = 'event_legion', name = 'Event-Zone: Legion Square', coords = vec3(197.3, -934.6, 30.7), radius = 120.0 }
    }
}
