-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local u1 = {
    UNLOCKS_ATTR = "BonfireUnlocks",
    SB_DEFAULT = "classic",
    SB_LIST = table.freeze({ table.freeze({
            id = "classic",
            name = "Classic",
            line = "Standard FireflyTopia Super-Broadcast",
            frameColor = "w",
            tagColor = "5",
            bodyColor = "#",
            sound = "Beep",
            previewHex = "#ff8ff3"
        }), table.freeze({
            id = "sb_ember",
            name = "Ember Herald",
            line = "Animated hearth-gold broadcast banner, ember gradient row, and warm flare chime",
            earn = "Great Harvest Bonfire Exchange (150,000 EP)",
            tag = "[EMBER]",
            bannerTitle = "EMBER HERALD",
            badgeIndex = 0,
            frameColor = "9",
            tagColor = "6",
            bodyColor = "9",
            sound = "FlameGo",
            layerSound = "TitleFirstLight",
            previewHex = "#ffa83e",
            gradientStops = table.freeze({
                Color3.fromRGB(255, 244, 186),
                Color3.fromRGB(255, 194, 68),
                Color3.fromRGB(255, 128, 38),
                Color3.fromRGB(255, 188, 72)
            }),
            rowBgStart = Color3.fromRGB(84, 34, 14),
            rowBgEnd = Color3.fromRGB(26, 14, 10),
            rowAccent = Color3.fromRGB(255, 174, 52)
        }), table.freeze({
            id = "sb_phoenix",
            name = "Phoenix Flare",
            line = "Animated crimson-gold Phoenix Flare banner, fiery gradient chat row, sparks, and fanfare",
            earn = "Great Harvest Bonfire Exchange (550,000 EP)",
            tag = "[PHOENIX]",
            bannerTitle = "PHOENIX FLARE",
            badgeIndex = 1,
            frameColor = "4",
            tagColor = "9",
            bodyColor = "9",
            sound = "Sungate",
            layerSound = "TitleLogo",
            previewHex = "#ff5c38",
            gradientStops = table.freeze({
                Color3.fromRGB(255, 250, 212),
                Color3.fromRGB(255, 206, 76),
                Color3.fromRGB(255, 106, 36),
                Color3.fromRGB(238, 48, 44),
                Color3.fromRGB(255, 214, 92)
            }),
            rowBgStart = Color3.fromRGB(108, 22, 22),
            rowBgEnd = Color3.fromRGB(34, 12, 16),
            rowAccent = Color3.fromRGB(255, 92, 42)
        }) }),
    RESPAWN_DEFAULT = "classic",
    RESPAWN_LIST = table.freeze({ table.freeze({
            id = "classic",
            name = "Classic",
            line = "Standard scale-in respawn and door arrival",
            cellSize = 200,
            cols = 5,
            frames = 20,
            fps = 16.67,
            accent = Color3.fromRGB(110, 198, 232)
        }), table.freeze({
            id = "respawn_autumn",
            name = "Autumn Whirlwind",
            line = "200px HD swirling golden wind ribbons, crimson-gold maple leaves, and breeze chime",
            earn = "Great Harvest Bonfire Exchange (65,000 EP)",
            backSheet = "respawn_autumn_back.png",
            frontSheet = "respawn_autumn_front.png",
            cellSize = 200,
            cols = 5,
            frames = 20,
            fps = 16.67,
            sound = "GhostSwoosh",
            layerSound = "TitlePlay",
            accent = Color3.fromRGB(255, 174, 58)
        }), table.freeze({
            id = "respawn_phoenix",
            name = "Phoenix Rebirth",
            line = "200px HD blazing crimson-gold phoenix wings, solar pillar, shockwave rings, and flame burst",
            earn = "Great Harvest Bonfire Exchange (300,000 EP)",
            backSheet = "respawn_phoenix_back.png",
            frontSheet = "respawn_phoenix_front.png",
            cellSize = 200,
            cols = 5,
            frames = 20,
            fps = 16.67,
            sound = "FlameGo",
            layerSound = "Sungate",
            accent = Color3.fromRGB(255, 108, 44)
        }) }),
    AURA_DEFAULT = "none",
    AURA_LIST = table.freeze({ table.freeze({
            id = "none",
            name = "None (Ancestral Default)",
            line = "Shows only your worn Ancestral aura, if any",
            cellSize = 80,
            cols = 6,
            frames = 24,
            fps = 16,
            displaySize = 80,
            offsetY = -10,
            pixelated = true,
            accent = Color3.fromRGB(140, 180, 200)
        }), table.freeze({
            id = "aura_hearthfire",
            name = "Hearthfire Ember Aura",
            line = "Roaring 1:1 pixel bonfire flames, rotating molten-rune ring, helical ember ribbons, and live sparks",
            earn = "Great Harvest Bonfire Exchange (250,000 EP)",
            backSheet = "aura_hearthfire_back.png",
            frontSheet = "aura_hearthfire_front.png",
            cellSize = 80,
            cols = 6,
            frames = 24,
            fps = 16,
            displaySize = 80,
            offsetY = -10,
            pixelated = true,
            accent = Color3.fromRGB(255, 152, 42)
        }), table.freeze({
            id = "aura_eclipse",
            name = "Solar Eclipse Flame Aura",
            line = "Spinning total solar eclipse corona, orbiting diamond-ring flares, void flames, and dual comet trails",
            earn = "Great Harvest Bonfire Exchange (1,250,000 EP) or Top 100",
            backSheet = "aura_eclipse_back.png",
            frontSheet = "aura_eclipse_front.png",
            cellSize = 80,
            cols = 6,
            frames = 24,
            fps = 16,
            displaySize = 80,
            offsetY = -10,
            pixelated = true,
            accent = Color3.fromRGB(178, 92, 255)
        }) })
};
local u2 = {};

for _, v in ipairs(u1.SB_LIST) do
    u2[v.id] = v;
end;

local u3 = {};

for _, v in ipairs(u1.RESPAWN_LIST) do
    u3[v.id] = v;
end;

local u4 = {};

for _, v in ipairs(u1.AURA_LIST) do
    u4[v.id] = v;
end;

local u5 = {
    sb = "sbs",
    respawn = "rfx",
    aura = "au"
};
local u6 = {
    sb = u1.SB_DEFAULT,
    respawn = u1.RESPAWN_DEFAULT,
    aura = u1.AURA_DEFAULT
};

local function lookup(p7: string, p8: any) -- Line: 246
    -- upvalues: u2 (copy), u3 (copy), u4 (copy)
    if typeof(p8) ~= "string" then
        return nil;
    end;

    if p7 == "sb" then
        return u2[p8];
    end;

    if p7 == "respawn" then
        return u3[p8];
    end;

    return u4[p8];
end;

local function listed(p9: any, p10: string) -- Line: 253
    if typeof(p9) ~= "string" or p9 == "" then
        return false;
    end;

    for i in string.gmatch(p9, "[^,]+") do
        if i == p10 then
            return true;
        end;
    end;

    return false;
end;

local function escapeRich(p11: string) -- Line: 261
    return p11:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

function u1.GradientRichText(p12: string, p13: table) -- Line: 266
    if #p13 == 0 then
        return p12:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
    end;

    local v14 = {};

    for _, v in utf8.codes(p12) do
        table.insert(v14, utf8.char(v));
    end;

    if #v14 == 0 then
        return "";
    end;

    local table_create_ret = table.create(#v14);

    for i, v in ipairs(v14) do
        local v15 = math.clamp(#v14 <= 1 and 0 or (i - 1) / (#v14 - 1), 0, 1) * (#p13 - 1);
        local math_floor_ret = math.floor(v15);
        local math_min_ret = math.min(#p13 - 2, math_floor_ret);
        local v16 = p13[math_min_ret + 1]:Lerp(p13[math_min_ret + 2], v15 - math_min_ret);
        table_create_ret[i] = string.format("<font color=\"#%s\">%s</font>", v16:ToHex(), (v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
    end;

    return table.concat(table_create_ret);
end;

function u1.GetBroadcast(p17: string) -- Line: 282
    -- upvalues: u2 (copy), u1 (copy)
    return u2[p17] or u2[u1.SB_DEFAULT];
end;

function u1.GetRespawn(p18: string) -- Line: 286
    -- upvalues: u3 (copy), u1 (copy)
    return u3[p18] or u3[u1.RESPAWN_DEFAULT];
end;

function u1.GetAura(p19: string) -- Line: 290
    -- upvalues: u4 (copy), u1 (copy)
    return u4[p19] or u4[u1.AURA_DEFAULT];
end;

function u1.AuraFrame(p20: table, p21: number, p22: boolean?) -- Line: 296
    local v23;

    if p22 then
        v23 = p20.fps * 0.55;
    else
        v23 = p20.fps;
    end;

    local v24 = math.max(0, p21) * v23;

    return math.floor(v24) % p20.frames;
end;

function u1.Valid(p25: string, p26: any) -- Line: 301
    -- upvalues: u2 (copy), u3 (copy), u4 (copy), u6 (copy)
    local v27;

    if typeof(p26) == "string" then
        if p25 == "sb" then
            v27 = u2[p26];
        elseif p25 == "respawn" then
            v27 = u3[p26];
        else
            v27 = u4[p26];
        end;
    else
        v27 = nil;
    end;

    if v27 == nil then
        return u6[p25];
    end;

    return p26;
end;

function u1.Locked(p28: string, p29: string) -- Line: 305
    -- upvalues: u2 (copy), u3 (copy), u4 (copy)
    local v30;

    if typeof(p29) == "string" then
        if p28 == "sb" then
            v30 = u2[p29];
        elseif p28 == "respawn" then
            v30 = u3[p29];
        else
            v30 = u4[p29];
        end;
    else
        v30 = nil;
    end;

    local v31;

    if v30 == nil then
        v31 = false;
    else
        v31 = v30.earn ~= nil;
    end;

    return v31;
end;

function u1.Owns(p32: userdata, p33: string, p34: string) -- Line: 310
    -- upvalues: u2 (copy), u3 (copy), u4 (copy), u1 (copy)
    local v35;

    if typeof(p34) == "string" then
        if p33 == "sb" then
            v35 = u2[p34];
        elseif p33 == "respawn" then
            v35 = u3[p34];
        else
            v35 = u4[p34];
        end;
    else
        v35 = nil;
    end;

    if not v35 then
        return false;
    end;

    if not v35.earn then
        return true;
    end;

    local Attribute = p32:GetAttribute(u1.UNLOCKS_ATTR);

    if typeof(Attribute) ~= "string" or Attribute == "" then
        return false;
    end;

    for i in string.gmatch(Attribute, "[^,]+") do
        if i == p34 then
            return true;
        end;
    end;

    return false;
end;

function u1.CanUse(p36: userdata, p37: string, p38: string) -- Line: 317
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy)
    local v39 = u1.Owns(p36, p37, p38);

    if not v39 then
        v39 = false;
        local v40;

        if typeof(p38) == "string" then
            if p37 == "sb" then
                v40 = u2[p38];
            elseif p37 == "respawn" then
                v40 = u3[p38];
            else
                v40 = u4[p38];
            end;
        else
            v40 = nil;
        end;

        if v40 ~= nil then
            v39 = p36:GetAttribute("Emanator") == true;
        end;
    end;

    return v39;
end;

function u1.SettingKey(p41: string) -- Line: 322
    -- upvalues: u5 (copy)
    return u5[p41];
end;

function u1.Of(p42: userdata, p43: string) -- Line: 326
    -- upvalues: u5 (copy), Players (copy), RunService (copy), u1 (copy), u6 (copy)
    local v44 = u5[p43];

    if p42 == Players.LocalPlayer and RunService:IsClient() then
        local success, result = pcall(require, script.Parent.ClientSettings);

        if success then
            local v45 = u1.Valid(p43, result.Get(v44));

            if u1.CanUse(p42, p43, v45) then
                return v45;
            end;

            return u6[p43];
        end;
    end;

    local Attribute = p42:GetAttribute("ClientSettings");
    local v46;

    if typeof(Attribute) == "string" then
        v46 = Attribute:match("^" .. v44 .. "=([%w_]+)") or Attribute:match(";" .. v44 .. "=([%w_]+)");
    else
        v46 = nil;
    end;

    local v47 = u1.Valid(p43, v46);

    if u1.CanUse(p42, p43, v47) then
        return v47;
    end;

    return u6[p43];
end;

return u1;