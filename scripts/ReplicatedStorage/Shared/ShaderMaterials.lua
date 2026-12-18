-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local TileConfig = require(script.Parent.TileConfig);
local WeatherCatalog = require(script.Parent.WeatherCatalog);
local u1 = {};
local u2 = {
    day = {
        brightness = 1.32,
        clockTime = 13.8,
        latitude = 50,
        lightInfluence = 0.44,
        avatarLightInfluence = 0.34,
        dropLightInfluence = 0.3,
        backdropBrightness = 0.96,
        shadowAlpha = 0.56,
        bloomIntensity = 0.48,
        bloomSize = 24,
        bloomThreshold = 1.38,
        ccBrightness = 0,
        ccContrast = 0.03,
        ccSaturation = 0.04,
        wet = false,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0,
        playerLightBrightness = 0.24,
        playerLightRange = 13,
        ambient = Color3.fromRGB(148, 154, 166),
        outdoorAmbient = Color3.fromRGB(160, 166, 178),
        shadowColor = Color3.fromRGB(10, 18, 38),
        ccTint = Color3.fromRGB(255, 253, 248),
        skyReflectColor = Color3.fromRGB(130, 205, 248),
        vignetteColor = Color3.fromRGB(8, 12, 24),
        playerLightColor = Color3.fromRGB(255, 244, 224)
    },
    rainy = {
        brightness = 0.72,
        clockTime = 15.4,
        latitude = 52,
        lightInfluence = 0.78,
        avatarLightInfluence = 0.66,
        dropLightInfluence = 0.58,
        backdropBrightness = 0.76,
        shadowAlpha = 0.62,
        bloomIntensity = 0.62,
        bloomSize = 28,
        bloomThreshold = 1.32,
        ccBrightness = -0.02,
        ccContrast = 0.06,
        ccSaturation = 0.06,
        wet = true,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.2,
        playerLightBrightness = 0.44,
        playerLightRange = 14,
        ambient = Color3.fromRGB(74, 82, 108),
        outdoorAmbient = Color3.fromRGB(84, 92, 118),
        shadowColor = Color3.fromRGB(4, 8, 20),
        ccTint = Color3.fromRGB(224, 234, 252),
        skyReflectColor = Color3.fromRGB(228, 192, 108),
        vignetteColor = Color3.fromRGB(4, 8, 18),
        playerLightColor = Color3.fromRGB(255, 232, 196)
    },
    night = {
        brightness = 0.52,
        clockTime = 14.8,
        latitude = 52,
        lightInfluence = 0.84,
        avatarLightInfluence = 0.72,
        dropLightInfluence = 0.66,
        backdropBrightness = 0.8,
        shadowAlpha = 0.64,
        bloomIntensity = 0.72,
        bloomSize = 30,
        bloomThreshold = 1.28,
        ccBrightness = -0.02,
        ccContrast = 0.07,
        ccSaturation = 0.08,
        wet = false,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.24,
        playerLightBrightness = 0.64,
        playerLightRange = 15,
        ambient = Color3.fromRGB(54, 64, 96),
        outdoorAmbient = Color3.fromRGB(64, 76, 108),
        shadowColor = Color3.fromRGB(3, 6, 18),
        ccTint = Color3.fromRGB(214, 226, 252),
        skyReflectColor = Color3.fromRGB(130, 165, 240),
        vignetteColor = Color3.fromRGB(3, 6, 16),
        playerLightColor = Color3.fromRGB(255, 224, 180)
    },
    sunset = {
        brightness = 1.18,
        clockTime = 15,
        latitude = 48,
        lightInfluence = 0.6,
        avatarLightInfluence = 0.48,
        dropLightInfluence = 0.44,
        backdropBrightness = 0.9,
        shadowAlpha = 0.58,
        bloomIntensity = 0.58,
        bloomSize = 26,
        bloomThreshold = 1.32,
        ccBrightness = -0.01,
        ccContrast = 0.05,
        ccSaturation = 0.08,
        wet = false,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.14,
        playerLightBrightness = 0.38,
        playerLightRange = 14,
        ambient = Color3.fromRGB(134, 106, 102),
        outdoorAmbient = Color3.fromRGB(148, 118, 110),
        shadowColor = Color3.fromRGB(24, 10, 28),
        ccTint = Color3.fromRGB(254, 236, 218),
        skyReflectColor = Color3.fromRGB(248, 172, 114),
        vignetteColor = Color3.fromRGB(20, 8, 18),
        playerLightColor = Color3.fromRGB(255, 228, 192)
    },
    ice = {
        brightness = 1.24,
        clockTime = 14,
        latitude = 50,
        lightInfluence = 0.48,
        avatarLightInfluence = 0.38,
        dropLightInfluence = 0.34,
        backdropBrightness = 0.94,
        shadowAlpha = 0.58,
        bloomIntensity = 0.52,
        bloomSize = 26,
        bloomThreshold = 1.34,
        ccBrightness = 0,
        ccContrast = 0.04,
        ccSaturation = 0.04,
        wet = true,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.05,
        playerLightBrightness = 0.32,
        playerLightRange = 14,
        ambient = Color3.fromRGB(136, 152, 172),
        outdoorAmbient = Color3.fromRGB(148, 164, 184),
        shadowColor = Color3.fromRGB(8, 22, 46),
        ccTint = Color3.fromRGB(242, 249, 255),
        skyReflectColor = Color3.fromRGB(162, 228, 255),
        vignetteColor = Color3.fromRGB(6, 16, 34),
        playerLightColor = Color3.fromRGB(224, 244, 255)
    },
    spooky = {
        brightness = 0.58,
        clockTime = 15,
        latitude = 52,
        lightInfluence = 0.8,
        avatarLightInfluence = 0.68,
        dropLightInfluence = 0.62,
        backdropBrightness = 0.78,
        shadowAlpha = 0.62,
        bloomIntensity = 0.68,
        bloomSize = 28,
        bloomThreshold = 1.3,
        ccBrightness = -0.02,
        ccContrast = 0.07,
        ccSaturation = 0.06,
        wet = true,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.22,
        playerLightBrightness = 0.56,
        playerLightRange = 15,
        ambient = Color3.fromRGB(64, 82, 72),
        outdoorAmbient = Color3.fromRGB(72, 92, 80),
        shadowColor = Color3.fromRGB(4, 12, 10),
        ccTint = Color3.fromRGB(220, 248, 228),
        skyReflectColor = Color3.fromRGB(115, 225, 155),
        vignetteColor = Color3.fromRGB(3, 10, 8),
        playerLightColor = Color3.fromRGB(224, 252, 214)
    },
    abyss = {
        brightness = 0.56,
        clockTime = 14.8,
        latitude = 52,
        lightInfluence = 0.8,
        avatarLightInfluence = 0.62,
        dropLightInfluence = 0.58,
        backdropBrightness = 0.92,
        shadowAlpha = 0.66,
        bloomIntensity = 0.78,
        bloomSize = 30,
        bloomThreshold = 1.22,
        ccBrightness = -0.01,
        ccContrast = 0.08,
        ccSaturation = 0.1,
        wet = false,
        sunRaysColor = nil,
        sunRaysAlpha = 0,
        vignetteAlpha = 0.22,
        playerLightBrightness = 0.58,
        playerLightRange = 16,
        ambient = Color3.fromRGB(58, 52, 86),
        outdoorAmbient = Color3.fromRGB(68, 60, 102),
        shadowColor = Color3.fromRGB(5, 4, 16),
        ccTint = Color3.fromRGB(228, 218, 255),
        skyReflectColor = Color3.fromRGB(132, 92, 215),
        vignetteColor = Color3.fromRGB(6, 4, 18),
        playerLightColor = Color3.fromRGB(222, 206, 255)
    }
};
local u3 = {};

function u1.WeatherProfile(p4: number?) -- Line: 270
    -- upvalues: u3 (copy), WeatherCatalog (copy), u2 (copy)
    local v5 = p4 or 0;
    local v6 = u3[v5];

    if v6 then
        return v6;
    end;

    local v7 = WeatherCatalog.Get(v5);
    local v8 = (not v7 or typeof(v7.name) ~= "string") and "" or string.lower(v7.name);
    local v9 = (not v7 or typeof(v7.effect) ~= "string") and "" or v7.effect;
    local day = u2.day;

    if string.find(v8, "abyss", 1, true) or string.find(v8, "delve", 1, true) then
        day = u2.abyss;
    elseif v9 == "rain" or (string.find(v8, "rain", 1, true) or (string.find(v8, "apocalypse", 1, true) or (string.find(v8, "storm", 1, true) or string.find(v8, "angry growch", 1, true)))) then
        day = u2.rainy;
    elseif string.find(v8, "spooky", 1, true) or (string.find(v8, "growganoth", 1, true) or string.find(v8, "spirit", 1, true)) then
        day = u2.spooky;
    elseif string.find(v8, "night", 1, true) or (string.find(v8, "comet", 1, true) or (string.find(v8, "meteor", 1, true) or (string.find(v8, "star", 1, true) or (string.find(v8, "black hole", 1, true) or (string.find(v8, "nebula", 1, true) or (string.find(v8, "dark", 1, true) or (string.find(v8, "nothingness", 1, true) or (string.find(v8, "crack", 1, true) or (string.find(v8, "warp", 1, true) or (string.find(v8, "howling", 1, true) or (string.find(v8, "digital", 1, true) or (string.find(v8, "pagoda", 1, true) or string.find(v8, "plaza", 1, true))))))))))))) then
        day = u2.night;
    elseif string.find(v8, "undersea", 1, true) or (string.find(v8, "snow", 1, true) or (string.find(v8, "ice", 1, true) or (string.find(v8, "frozen", 1, true) or (string.find(v8, "winter", 1, true) or string.find(v8, "growch", 1, true))))) then
        day = u2.ice;
    elseif string.find(v8, "beach", 1, true) or (string.find(v8, "sunset", 1, true) or (string.find(v8, "harvest", 1, true) or (string.find(v8, "autumn", 1, true) or (string.find(v8, "mars", 1, true) or (string.find(v8, "volcano", 1, true) or (string.find(v8, "arid", 1, true) or string.find(v8, "heatwave", 1, true))))))) then
        day = u2.sunset;
    end;

    u3[v5] = day;

    return day;
end;

local table_freeze_ret = table.freeze({});
local u10 = {};

local function colorFromName(p11: string, p12) -- Line: 317
    if string.find(p11, "red", 1, true) or (string.find(p11, "crimson", 1, true) or string.find(p11, "ruby", 1, true)) then
        return Color3.fromRGB(255, 72, 72);
    end;

    if string.find(p11, "pink", 1, true) or (string.find(p11, "rose", 1, true) or string.find(p11, "magenta", 1, true)) then
        return Color3.fromRGB(255, 108, 210);
    end;

    if string.find(p11, "purple", 1, true) or (string.find(p11, "violet", 1, true) or string.find(p11, "amethyst", 1, true)) then
        return Color3.fromRGB(184, 104, 255);
    end;

    if string.find(p11, "cyan", 1, true) or (string.find(p11, "aqua", 1, true) or (string.find(p11, "teal", 1, true) or string.find(p11, "diamond", 1, true))) then
        return Color3.fromRGB(88, 232, 255);
    end;

    if string.find(p11, "blue", 1, true) or string.find(p11, "sapphire", 1, true) then
        return Color3.fromRGB(84, 152, 255);
    end;

    if string.find(p11, "green", 1, true) or (string.find(p11, "emerald", 1, true) or (string.find(p11, "toxic", 1, true) or (string.find(p11, "lime", 1, true) or string.find(p11, "acid", 1, true)))) then
        return Color3.fromRGB(84, 255, 128);
    end;

    if string.find(p11, "orange", 1, true) or string.find(p11, "amber", 1, true) then
        return Color3.fromRGB(255, 148, 56);
    end;

    if string.find(p11, "yellow", 1, true) or (string.find(p11, "gold", 1, true) or string.find(p11, "sun", 1, true)) then
        return Color3.fromRGB(255, 224, 92);
    end;

    if string.find(p11, "white", 1, true) or string.find(p11, "pearl", 1, true) then
        return Color3.fromRGB(244, 248, 255);
    end;

    return p12;
end;

function u1.Emissive(p13: number?) -- Line: 342
    -- upvalues: u10 (copy), table_freeze_ret (copy), ItemAtlas (copy), TileConfig (copy), colorFromName (copy)
    if not p13 or p13 <= 0 then
        return nil;
    end;

    local v14 = u10[p13];

    if v14 ~= nil then
        if v14 == table_freeze_ret then
            return nil;
        end;

        return v14;
    end;

    local v15 = ItemAtlas[p13];

    if not v15 or v15.seed then
        u10[p13] = table_freeze_ret;

        return nil;
    end;

    local string_lower_ret = string.lower(v15.name);
    local kind = v15.kind;
    local v16 = nil;

    if kind == TileConfig.ActionType.WEATHER or kind == TileConfig.ActionType.BG_WEATHER then
        u10[p13] = table_freeze_ret;

        return nil;
    end;

    local v17;

    if kind == TileConfig.ActionType.LAVA or (string.find(string_lower_ret, "lava", 1, true) or (string.find(string_lower_ret, "magma", 1, true) or (string.find(string_lower_ret, "molten", 1, true) or string.find(string_lower_ret, "volcan", 1, true)))) then
        v17 = {
            range = 18,
            brightness = 1.45,
            glowAlpha = 0.72,
            glowScale = 2,
            pulse = 1.2,
            color = Color3.fromRGB(255, 96, 28)
        };
    elseif string.find(string_lower_ret, "torch", 1, true) or (string.find(string_lower_ret, "fire", 1, true) or (string.find(string_lower_ret, "flame", 1, true) or (string.find(string_lower_ret, "lantern", 1, true) or (string.find(string_lower_ret, "candle", 1, true) or (string.find(string_lower_ret, "hearth", 1, true) or (string.find(string_lower_ret, "brazier", 1, true) or (string.find(string_lower_ret, "jack o", 1, true) or string.find(string_lower_ret, "furnace", 1, true)))))))) then
        v17 = {
            range = 17,
            brightness = 1.35,
            glowAlpha = 0.74,
            glowScale = 1.9,
            flicker = true,
            color = colorFromName(string_lower_ret, Color3.fromRGB(255, 168, 64))
        };
    elseif string.find(string_lower_ret, "chandelier", 1, true) or (string.find(string_lower_ret, "lamp", 1, true) or (string.find(string_lower_ret, "light", 1, true) or (string.find(string_lower_ret, "glow", 1, true) or (string.find(string_lower_ret, "bulb", 1, true) or (string.find(string_lower_ret, "beacon", 1, true) or (string.find(string_lower_ret, "sconce", 1, true) or string.find(string_lower_ret, "sun", 1, true))))))) then
        v17 = not string.find(string_lower_ret, "lightweight", 1, true) and {
            range = 19,
            brightness = 1.4,
            glowAlpha = 0.74,
            glowScale = 2,
            pulse = 0.7,
            color = colorFromName(string_lower_ret, Color3.fromRGB(255, 224, 148))
        } or v16;
    elseif string.find(string_lower_ret, "neon", 1, true) or (string.find(string_lower_ret, "laser", 1, true) or (string.find(string_lower_ret, "plasma", 1, true) or (string.find(string_lower_ret, "holo", 1, true) or (string.find(string_lower_ret, "disco", 1, true) or (string.find(string_lower_ret, "led", 1, true) or (string.find(string_lower_ret, "cyber", 1, true) or (string.find(string_lower_ret, "portal", 1, true) or (string.find(string_lower_ret, "vortex", 1, true) or string.find(string_lower_ret, "magplant", 1, true))))))))) then
        v17 = {
            range = 17,
            brightness = 1.35,
            glowAlpha = 0.74,
            glowScale = 1.9,
            pulse = 1,
            color = colorFromName(string_lower_ret, Color3.fromRGB(82, 214, 255))
        };
    elseif string.find(string_lower_ret, "crystal", 1, true) or (string.find(string_lower_ret, "aurora", 1, true) or (string.find(string_lower_ret, "cosmic", 1, true) or (string.find(string_lower_ret, "galaxy", 1, true) or (string.find(string_lower_ret, "radioactive", 1, true) or (string.find(string_lower_ret, "uranium", 1, true) or (string.find(string_lower_ret, "firefly", 1, true) or (string.find(string_lower_ret, "star", 1, true) or (string.find(string_lower_ret, "energy", 1, true) or string.find(string_lower_ret, "magic", 1, true))))))))) then
        v17 = {
            range = 14,
            brightness = 1.05,
            glowAlpha = 0.78,
            glowScale = 1.8,
            pulse = 0.9,
            color = colorFromName(string_lower_ret, Color3.fromRGB(130, 216, 255))
        };
    else
        v17 = (TileConfig.IsLock(p13) or (string.find(string_lower_ret, "window", 1, true) or (string.find(string_lower_ret, "gold block", 1, true) or (string.find(string_lower_ret, "golden", 1, true) or (string.find(string_lower_ret, "science", 1, true) or (string.find(string_lower_ret, "cpu", 1, true) or (string.find(string_lower_ret, "vending", 1, true) or string.find(string_lower_ret, "heart monitor", 1, true)))))))) and {
            range = 12,
            brightness = 0.85,
            glowAlpha = 0.82,
            glowScale = 1.65,
            color = colorFromName(string_lower_ret, Color3.fromRGB(255, 212, 108))
        } or v16;
    end;

    u10[p13] = v17 or table_freeze_ret;

    return v17;
end;

local table_freeze_ret2 = table.freeze({
    reflectivity = 0.78,
    sheen = true,
    wave = true,
    tint = Color3.fromRGB(175, 236, 255)
});
local table_freeze_ret3 = table.freeze({
    reflectivity = 0.76,
    sheen = true,
    wave = false,
    tint = Color3.fromRGB(225, 246, 255)
});
local table_freeze_ret4 = table.freeze({
    reflectivity = 0.7,
    sheen = true,
    wave = false,
    tint = Color3.fromRGB(195, 240, 255)
});
local table_freeze_ret5 = table.freeze({
    reflectivity = 0.55,
    sheen = false,
    wave = false,
    tint = Color3.fromRGB(238, 246, 255)
});
local table_freeze_ret6 = table.freeze({
    reflectivity = 0.56,
    sheen = false,
    wave = false,
    tint = Color3.fromRGB(220, 232, 248)
});
local table_freeze_ret7 = table.freeze({
    reflectivity = 0.4,
    sheen = false,
    wave = false,
    tint = Color3.fromRGB(235, 242, 252)
});
local u18 = {};

function u1.TileSurface(p19: number?) -- Line: 499
    -- upvalues: u18 (copy), table_freeze_ret (copy), ItemAtlas (copy), TileConfig (copy), table_freeze_ret3 (copy), table_freeze_ret4 (copy), table_freeze_ret2 (copy), table_freeze_ret5 (copy)
    if not p19 or p19 <= 0 then
        return nil;
    end;

    local v20 = u18[p19];

    if v20 ~= nil then
        if v20 == table_freeze_ret then
            return nil;
        end;

        return v20;
    end;

    local v21 = ItemAtlas[p19];

    if not v21 or v21.seed then
        u18[p19] = table_freeze_ret;

        return nil;
    end;

    local string_lower_ret = string.lower(v21.name);
    local kind = v21.kind;
    local v22 = nil;

    if kind == TileConfig.ActionType.DISPLAY_BLOCK or (kind == TileConfig.ActionType.DISPLAY_SHELF or (string.find(string_lower_ret, "glass", 1, true) or (string.find(string_lower_ret, "window", 1, true) or (string.find(string_lower_ret, "mirror", 1, true) or (string.find(string_lower_ret, "tank", 1, true) or (string.find(string_lower_ret, "aquarium", 1, true) or string.find(string_lower_ret, "pane", 1, true))))))) then
        v22 = table_freeze_ret3;
    elseif kind == TileConfig.ActionType.ICE or (string.find(string_lower_ret, "ice", 1, true) or (string.find(string_lower_ret, "frost", 1, true) or (string.find(string_lower_ret, "frozen", 1, true) or (string.find(string_lower_ret, "crystal", 1, true) or string.find(string_lower_ret, "diamond", 1, true))))) then
        v22 = table_freeze_ret4;
    elseif string.find(string_lower_ret, "water", 1, true) or (string.find(string_lower_ret, "aqua", 1, true) or (string.find(string_lower_ret, "pool", 1, true) or string.find(string_lower_ret, "puddle", 1, true))) then
        v22 = table_freeze_ret2;
    elseif string.find(string_lower_ret, "marble", 1, true) or (string.find(string_lower_ret, "metal", 1, true) or (string.find(string_lower_ret, "steel", 1, true) or (string.find(string_lower_ret, "gold", 1, true) or (string.find(string_lower_ret, "silver", 1, true) or (string.find(string_lower_ret, "chrome", 1, true) or (string.find(string_lower_ret, "tile", 1, true) or (string.find(string_lower_ret, "polish", 1, true) or (string.find(string_lower_ret, "shiny", 1, true) or string.find(string_lower_ret, "obsidian", 1, true))))))))) then
        v22 = table_freeze_ret5;
    end;

    u18[p19] = v22 or table_freeze_ret;

    return v22;
end;

function u1.SurfaceFor(p23: number?, p24: boolean, p25: boolean, p26: boolean) -- Line: 540
    -- upvalues: table_freeze_ret2 (copy), u1 (copy), table_freeze_ret6 (copy), table_freeze_ret7 (copy)
    if p24 then
        return table_freeze_ret2;
    end;

    local v27 = u1.TileSurface(p23);

    if v27 then
        return v27;
    end;

    if not p25 then
        return nil;
    end;

    if p26 then
        return table_freeze_ret6;
    end;

    return table_freeze_ret7;
end;

return u1;