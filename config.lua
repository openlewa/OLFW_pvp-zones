Config = {}

Config.UpdateIntervalMs = 500
Config.DrawDistance = 140.0
Config.ShowZoneNotifications = true

Config.Markers = {
    safe = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 40, g = 140, b = 255, a = 110 } },
    hot = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 255, g = 60, b = 60, a = 110 } },
    event = { type = 1, scale = vec3(2.5, 2.5, 1.0), color = { r = 180, g = 80, b = 255, a = 110 } }
}

-- Hotzones are defined here when this config is present.
-- Combat hotzones, loot crates, and Merryweather attackers read Config.Zones.hot.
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
        { id = 'hot_sandy_airfield', name = 'Hotzone: Sandy Airfield', coords = vec3(1738.9, 3284.1, 41.1), radius = 260.0 },
        { id = 'gang_attack_01', name = 'Hotzone: Gangangriff 01 Del Perro Pier', coords = vec3(-1650.0, -1045.0, 4.0), radius = 90.0 },
        { id = 'gang_attack_02', name = 'Hotzone: Gangangriff 02 Vespucci Canals', coords = vec3(-1071.0, -1045.0, 4.0), radius = 90.0 },
        { id = 'gang_attack_03', name = 'Hotzone: Gangangriff 03 South Beach', coords = vec3(-1100.0, -1616.0, 4.4), radius = 90.0 },
        { id = 'gang_attack_04', name = 'Hotzone: Gangangriff 04 Chamberlain Hills', coords = vec3(-459.0, -1696.0, 29.0), radius = 90.0 },
        { id = 'gang_attack_05', name = 'Hotzone: Gangangriff 05 Rancho', coords = vec3(-130.0, -1612.0, 33.0), radius = 90.0 },
        { id = 'gang_attack_06', name = 'Hotzone: Gangangriff 06 El Burro Heights', coords = vec3(935.0, -1586.0, 30.5), radius = 90.0 },
        { id = 'gang_attack_07', name = 'Hotzone: Gangangriff 07 LSIA Warehouse', coords = vec3(-718.0, -2551.0, 14.0), radius = 90.0 },
        { id = 'gang_attack_08', name = 'Hotzone: Gangangriff 08 Elysian Island', coords = vec3(-11.0, -2677.0, 6.0), radius = 90.0 },
        { id = 'gang_attack_09', name = 'Hotzone: Gangangriff 09 Terminal', coords = vec3(174.0, -3200.0, 5.8), radius = 90.0 },
        { id = 'gang_attack_10', name = 'Hotzone: Gangangriff 10 Elysian Docks', coords = vec3(477.0, -3164.0, 6.1), radius = 90.0 },
        { id = 'gang_attack_11', name = 'Hotzone: Gangangriff 11 Port of LS', coords = vec3(990.0, -3272.0, 5.9), radius = 90.0 },
        { id = 'gang_attack_12', name = 'Hotzone: Gangangriff 12 Cypress Flats Docks', coords = vec3(1249.0, -2982.0, 9.3), radius = 90.0 },
        { id = 'gang_attack_13', name = 'Hotzone: Gangangriff 13 La Mesa', coords = vec3(827.0, -2361.0, 30.3), radius = 90.0 },
        { id = 'gang_attack_14', name = 'Hotzone: Gangangriff 14 El Burro Scrapyard', coords = vec3(1500.0, -2138.0, 76.5), radius = 90.0 },
        { id = 'gang_attack_15', name = 'Hotzone: Gangangriff 15 Murrieta Heights', coords = vec3(1678.0, -1635.0, 112.4), radius = 90.0 },
        { id = 'gang_attack_16', name = 'Hotzone: Gangangriff 16 Grand Senora', coords = vec3(1038.0, 1985.0, 55.0), radius = 90.0 },
        { id = 'gang_attack_17', name = 'Hotzone: Gangangriff 17 Cypress Flats', coords = vec3(740.0, -1642.0, 30.0), radius = 90.0 },
        { id = 'gang_attack_18', name = 'Hotzone: Gangangriff 18 Strawberry', coords = vec3(-23.0, -1203.0, 29.0), radius = 90.0 },
        { id = 'gang_attack_19', name = 'Hotzone: Gangangriff 19 Textile City', coords = vec3(-146.0, -1045.0, 27.3), radius = 90.0 },
        { id = 'gang_attack_20', name = 'Hotzone: Gangangriff 20 La Puerta', coords = vec3(-481.0, -1026.0, 24.0), radius = 90.0 },
        { id = 'gang_attack_21', name = 'Hotzone: Gangangriff 21 Mission Row', coords = vec3(441.0, -620.0, 28.5), radius = 90.0 },
        { id = 'gang_attack_22', name = 'Hotzone: Gangangriff 22 Downtown', coords = vec3(616.0, -455.0, 24.8), radius = 90.0 },
        { id = 'gang_attack_23', name = 'Hotzone: Gangangriff 23 Pillbox Underground', coords = vec3(122.0, -582.0, 31.0), radius = 90.0 },
        { id = 'gang_attack_24', name = 'Hotzone: Gangangriff 24 Alta', coords = vec3(57.0, -393.0, 40.0), radius = 90.0 },
        { id = 'gang_attack_25', name = 'Hotzone: Gangangriff 25 Richman', coords = vec3(-1915.0, 400.0, 96.0), radius = 90.0 },
        { id = 'gang_attack_26', name = 'Hotzone: Gangangriff 26 Rockford Hills', coords = vec3(-915.0, 386.0, 79.0), radius = 90.0 },
        { id = 'gang_attack_27', name = 'Hotzone: Gangangriff 27 Great Chaparral', coords = vec3(-86.0, 1887.0, 197.0), radius = 90.0 },
        { id = 'gang_attack_28', name = 'Hotzone: Gangangriff 28 Harmony', coords = vec3(552.0, 2614.0, 42.0), radius = 90.0 },
        { id = 'gang_attack_29', name = 'Hotzone: Gangangriff 29 Grand Senora Farm', coords = vec3(796.0, 2149.0, 52.0), radius = 90.0 },
        { id = 'gang_attack_30', name = 'Hotzone: Gangangriff 30 Palmer-Taylor', coords = vec3(1234.0, 1854.0, 79.0), radius = 90.0 },
        { id = 'gang_attack_31', name = 'Hotzone: Gangangriff 31 Cape Catfish', coords = vec3(2723.0, 1457.0, 24.5), radius = 90.0 },
        { id = 'gang_attack_32', name = 'Hotzone: Gangangriff 32 Davis Quartz', coords = vec3(2330.0, 2546.0, 46.5), radius = 90.0 },
        { id = 'gang_attack_33', name = 'Hotzone: Gangangriff 33 Grand Senora East', coords = vec3(2632.0, 2800.0, 33.8), radius = 90.0 },
        { id = 'gang_attack_34', name = 'Hotzone: Gangangriff 34 Sandy East', coords = vec3(2378.0, 3059.0, 48.2), radius = 90.0 },
        { id = 'gang_attack_35', name = 'Hotzone: Gangangriff 35 Yellow Jack Farm', coords = vec3(2023.0, 3145.0, 46.0), radius = 90.0 },
        { id = 'gang_attack_36', name = 'Hotzone: Gangangriff 36 Sandy Shores', coords = vec3(2176.0, 3372.0, 45.5), radius = 90.0 },
        { id = 'gang_attack_37', name = 'Hotzone: Gangangriff 37 Sandy Airfield Edge', coords = vec3(1649.0, 3284.0, 41.1), radius = 90.0 },
        { id = 'gang_attack_38', name = 'Hotzone: Gangangriff 38 Sandy North', coords = vec3(1530.0, 3548.0, 35.3), radius = 90.0 },
        { id = 'gang_attack_39', name = 'Hotzone: Gangangriff 39 Sandy Motel', coords = vec3(1527.0, 3773.0, 34.5), radius = 90.0 },
        { id = 'gang_attack_40', name = 'Hotzone: Gangangriff 40 Stab City', coords = vec3(50.0, 3670.0, 39.7), radius = 90.0 },
        { id = 'gang_attack_41', name = 'Hotzone: Gangangriff 41 Alamo Sea', coords = vec3(745.0, 4143.0, 35.0), radius = 90.0 },
        { id = 'gang_attack_42', name = 'Hotzone: Gangangriff 42 Galilee', coords = vec3(1340.0, 4330.0, 38.0), radius = 90.0 },
        { id = 'gang_attack_43', name = 'Hotzone: Gangangriff 43 Grapeseed', coords = vec3(1898.0, 4574.0, 37.0), radius = 90.0 },
        { id = 'gang_attack_44', name = 'Hotzone: Gangangriff 44 Grapeseed North', coords = vec3(2070.0, 4778.0, 41.0), radius = 90.0 },
        { id = 'gang_attack_45', name = 'Hotzone: Gangangriff 45 El Gordo', coords = vec3(3721.0, 4454.0, 12.0), radius = 90.0 },
        { id = 'gang_attack_46', name = 'Hotzone: Gangangriff 46 Chiliad East', coords = vec3(2193.0, 5536.0, 52.0), radius = 90.0 },
        { id = 'gang_attack_47', name = 'Hotzone: Gangangriff 47 Paleto', coords = vec3(1460.0, 6262.0, 24.0), radius = 90.0 },
        { id = 'gang_attack_48', name = 'Hotzone: Gangangriff 48 Chiliad Tunnel', coords = vec3(-119.0, 4581.0, 120.0), radius = 90.0 },
        { id = 'gang_attack_49', name = 'Hotzone: Gangangriff 49 Chiliad West', coords = vec3(-1108.0, 4852.0, 215.0), radius = 90.0 },
        { id = 'gang_attack_50', name = 'Hotzone: Gangangriff 50 Fort Zancudo', coords = vec3(-1566.0, 3065.0, 32.0), radius = 90.0 }
    },
    event = {
        { id = 'event_legion', name = 'Event-Zone: Legion Square', coords = vec3(197.3, -934.6, 30.7), radius = 120.0 }
    }
}
