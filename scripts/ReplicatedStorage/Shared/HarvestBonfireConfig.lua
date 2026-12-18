-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local FarmableItems = require(script.Parent.FarmableItems);
local ItemAtlas = require(script.Parent.ItemAtlas);
local MusicConfig = require(script.Parent.MusicConfig);
local u1 = {
    EVENT_KEY = "harvest_bonfire",
    WORLD_NAME = "BONFIRE",
    REMOTE = "HarvestBonfire",
    ATTRIBUTE = "HarvestBonfire",
    TITLE_ATTR = "BonfireTitle",
    LIFETIME_ATTR = "BonfireLifetime",
    BEST_RANK_ATTR = "BonfireBestRank",
    MIN_RARITY = 20,
    MAX_RARITY_CAP = 100,
    FARMABLE_DIVISOR = 2,
    GEM_DIVISOR = 25,
    MIN_GEM_BURN = 2500,
    FEATURED_MULT = 1.5,
    CLAIM_WINDOW_SECONDS = 172800,
    ITEMS = table.freeze({
        ASHEN_CROWN = 17270,
        LANTERN_CAPE = 17272,
        HEARTH_MONUMENT = 17274,
        SOLAR_PHOENIX_WINGS = 17292,
        SOLAR_REBIRTH_CREST = 17288
    })
};
local table_freeze_ret = table.freeze({
    [412] = true,
    [414] = true,
    [416] = true,
    [418] = true,
    [420] = true,
    [422] = true,
    [424] = true,
    [426] = true,
    [4192] = true,
    [4634] = true,
    [4636] = true,
    [4638] = true,
    [880] = true,
    [884] = true,
    [888] = true,
    [886] = true,
    [3260] = true,
    [3261] = true,
    [1154] = true,
    [1155] = true,
    [596] = true,
    [597] = true,
    [832] = true,
    [833] = true,
    [436] = true,
    [437] = true,
    [440] = true,
    [441] = true,
    [8560] = true,
    [8561] = true,
    [8562] = true,
    [8563] = true,
    [8564] = true,
    [8565] = true,
    [8622] = true,
    [8623] = true,
    [8628] = true,
    [8629] = true,
    [8634] = true,
    [8635] = true,
    [8640] = true,
    [8641] = true,
    [8646] = true,
    [8647] = true,
    [8652] = true,
    [8653] = true,
    [8658] = true,
    [8659] = true,
    [8664] = true,
    [8665] = true,
    [8670] = true,
    [8671] = true,
    [8676] = true,
    [8677] = true,
    [8682] = true,
    [8683] = true,
    [8688] = true,
    [8689] = true,
    [8694] = true,
    [8695] = true,
    [8700] = true,
    [8701] = true,
    [8706] = true,
    [8707] = true,
    [8712] = true,
    [8713] = true,
    [8772] = true,
    [8773] = true
});
u1.FEATURED_POOL = table.freeze({ 5666, 340, 4584, 682, 3004, 526, 3838, 324, 454, 5990 });
u1.GLOBAL_STAGES = table.freeze({
    table.freeze({
        stage = 1,
        need = 0,
        name = "Bonfire Lit",
        unlockLine = "Starter cosmetics, Delve Tomes & Pet Treats open"
    }),
    table.freeze({
        stage = 2,
        need = 1000000,
        name = "Roaring Hearth",
        unlockLine = "Unlocks Ashen Crown, Ember Herald /sb & Hearthfire Aura"
    }),
    table.freeze({
        stage = 3,
        need = 4000000,
        name = "Golden Pyre",
        unlockLine = "Unlocks Gilded Harvest Bubble, Phoenix FX & Lantern Cape"
    }),
    table.freeze({
        stage = 4,
        need = 10000000,
        name = "Blazing Zenith",
        unlockLine = "Unlocks Hearthlord Title, Phoenix /sb & Hearth Monument"
    }),
    table.freeze({
        stage = 5,
        need = 25000000,
        name = "Eternal Bonfire",
        unlockLine = "Unlocks Solar Eclipse Aura, Solar Phoenix Wings, Solar Rebirth Crest + Harvest XP boost"
    })
});
u1.EXCHANGE = table.freeze({
    table.freeze({
        key = "lunarium_160",
        name = "Lunarium Cache (+160)",
        subtitle = "Banner Currency · Max 50 / Event",
        description = "Converts burned farmables and gems into 160 Lunarium (1 full Exploration pull) credited straight to your Banner wallet. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "utility",
        kind = "lunarium",
        cost = 25000,
        stage = 1,
        limitKind = "event",
        maxCount = 50,
        itemId = 9508,
        itemCount = 160,
        minLevel = 20,
        minDays = 3
    }),
    table.freeze({
        key = "lunarium_1600",
        name = "Grand Lunarium Chest (+1,600)",
        subtitle = "10-Pull Bundle · 10% Discount · Max 15 / Event",
        description = "Bulk 1,600 Lunarium chest (10 full Exploration pulls toward Demiurge\'s Bow or any featured Banner) at a 10% Ember discount. Unlocks at Stage 2, Level 20+ and 3+ days in FireflyTopia.",
        category = "utility",
        kind = "lunarium",
        cost = 225000,
        stage = 2,
        limitKind = "event",
        maxCount = 15,
        itemId = 9508,
        itemCount = 1600,
        minLevel = 20,
        minDays = 3
    }),
    table.freeze({
        key = "special_token",
        name = "Galactic Special Token",
        subtitle = "Limited Banner Pull · Max 20 / Event",
        description = "Grants 1 Galactic Special Token usable on Limited Weapon (Demiurge\'s Bow), Character, Pet, and Charm Banners. Requires Level 20+ and 7+ days in FireflyTopia.",
        category = "utility",
        kind = "special_token",
        cost = 40000,
        stage = 1,
        limitKind = "event",
        maxCount = 20,
        itemId = 9512,
        itemCount = 1,
        minLevel = 20,
        minDays = 7
    }),
    table.freeze({
        key = "galactic_token",
        name = "Standard Galactic Token",
        subtitle = "Standard Banner Pull · Max 15 / Event",
        description = "Grants 1 Standard Galactic Token for the Standard Exploration Banner. Requires Level 20+ and 7+ days in FireflyTopia.",
        category = "utility",
        kind = "token",
        cost = 30000,
        stage = 1,
        limitKind = "event",
        maxCount = 15,
        itemId = 9510,
        itemCount = 1,
        minLevel = 20,
        minDays = 7
    }),
    table.freeze({
        key = "dungeon_scroll",
        name = "Divergent Delve Tome",
        subtitle = "Utility · Max 2 / UTC Day",
        description = "Grants +2,000 Weekly Delve Points and +1,000 Delve XP directly in Abyssal Delve.",
        category = "utility",
        kind = "scroll",
        cost = 12000,
        stage = 1,
        limitKind = "day",
        maxCount = 2,
        itemId = 14730,
        itemCount = 1
    }),
    table.freeze({
        key = "pet_treats",
        name = "Harvest Pet Treat Bundle",
        subtitle = "Utility · Max 5 / Event",
        description = "Grants 5x Pet Battle Upgrade Treats to level your Battle Leash companions.",
        category = "utility",
        kind = "treats",
        cost = 15000,
        stage = 1,
        limitKind = "event",
        maxCount = 5,
        itemId = 3554,
        itemCount = 5
    }),
    table.freeze({
        key = "ultra_world_spray",
        name = "Ultra World Spray",
        subtitle = "Endgame Utility · Lv 100+ · Max 3 / Event",
        description = "Instantly grows every tree and readies every provider in a world (24h per-world cooldown). Endgame reward: unlocks at Stage 4 (Blazing Zenith) for Level 100+ players with 7+ days in FireflyTopia.",
        category = "utility",
        kind = "item",
        cost = 150000,
        stage = 4,
        limitKind = "event",
        maxCount = 3,
        itemId = 12600,
        itemCount = 1,
        tradeable = true,
        minLevel = 100,
        minDays = 7
    }),
    table.freeze({
        key = "ashen_crown",
        name = "Ashen Crown",
        subtitle = "Tradeable Hat · Animated Flames",
        description = "Forged obsidian-iron harvest crown with beveled gold trim, glowing ember keystone, and three living flames. Tradeable. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "auras_gear",
        kind = "item",
        cost = 120000,
        stage = 2,
        limitKind = "account",
        maxCount = 1,
        itemCount = 1,
        tradeable = true,
        minLevel = 20,
        minDays = 3,
        itemId = u1.ITEMS.ASHEN_CROWN
    }),
    table.freeze({
        key = "aura_hearthfire",
        name = "Hearthfire Ember Aura",
        subtitle = "Profile Aura · Animated Flames",
        description = "Roaring 1:1 pixel bonfire flames, rotating molten-rune ground ring, helical ember ribbons, and live world sparks. Equips in Profile > Aura Cosmetics alongside your Ancestral and Wings.",
        category = "auras_gear",
        kind = "aura",
        cost = 250000,
        stage = 2,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "aura_hearthfire",
        previewSheet = "aura_hearthfire_back.png"
    }),
    table.freeze({
        key = "lantern_cape",
        name = "Harvest Lantern Cape",
        subtitle = "Tradeable Back · Double Jump",
        description = "Deep wine-crimson velvet cloak trimmed in woven gold with twin glowing brass lanterns and a golden ember clasp. Unfurls open when walking or double-jumping and stays open for 5 seconds after stopping. Tradeable. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "auras_gear",
        kind = "item",
        cost = 450000,
        stage = 3,
        limitKind = "account",
        maxCount = 1,
        itemCount = 1,
        tradeable = true,
        minLevel = 20,
        minDays = 3,
        itemId = u1.ITEMS.LANTERN_CAPE
    }),
    table.freeze({
        key = "hearth_monument",
        name = "Everflame Hearth Monument",
        subtitle = "Tradeable World Trophy",
        description = "Placeable basalt-and-gold bonfire brazier with animated flames. Wrench it in any world to showcase your permanent Total Harvest Burned and Best Rank plaque. Tradeable. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "auras_gear",
        kind = "item",
        cost = 750000,
        stage = 4,
        limitKind = "account",
        maxCount = 1,
        itemCount = 1,
        tradeable = true,
        minLevel = 20,
        minDays = 3,
        itemId = u1.ITEMS.HEARTH_MONUMENT
    }),
    table.freeze({
        key = "aura_eclipse",
        name = "Solar Eclipse Flame Aura",
        subtitle = "Prestige Aura · Animated Eclipse",
        description = "Spinning total solar eclipse corona with orbiting diamond-ring flares, curling obsidian-violet void flames, rotating runic ring, and live corona sparks. Equips in Profile > Aura Cosmetics.",
        category = "auras_gear",
        kind = "aura",
        cost = 1250000,
        stage = 5,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "aura_eclipse",
        previewSheet = "aura_eclipse_back.png"
    }),
    table.freeze({
        key = "solar_phoenix_wings",
        name = "Solar Phoenix Wings",
        subtitle = "Tradeable Back · Double Jump & Glide",
        description = "Mythic fiery wings forged in the Eternal Bonfire with animated embers, Double Jump, and aerial Glide. Tradeable. Purchasing these wings unlocks the Solar Rebirth Crest in Stage 5 to awaken full Phoenix Morph via Item Info. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "auras_gear",
        kind = "item",
        cost = 1000000,
        stage = 5,
        limitKind = "account",
        maxCount = 1,
        itemCount = 1,
        tradeable = true,
        minLevel = 20,
        minDays = 3,
        itemId = u1.ITEMS.SOLAR_PHOENIX_WINGS
    }),
    table.freeze({
        key = "solar_rebirth_crest",
        name = "Solar Rebirth Crest",
        subtitle = "Morph Awakening · Unlocks after Wings",
        description = "Molten sun-core crest used in Solar Phoenix Wings\' Item Info to awaken Awakened Solar Phoenix Wings (unlocking full Phoenix Morph, Flight, Triple Jump, Solar Comet Breath & Nova Shatter). Unlocks here only after purchasing Solar Phoenix Wings. Tradeable. Requires Level 20+ and 3+ days in FireflyTopia.",
        category = "auras_gear",
        kind = "item",
        cost = 100000,
        stage = 5,
        limitKind = "account",
        maxCount = 1,
        itemCount = 1,
        tradeable = true,
        minLevel = 20,
        minDays = 3,
        requiresBought = "solar_phoenix_wings",
        itemId = u1.ITEMS.SOLAR_REBIRTH_CREST
    }),
    table.freeze({
        key = "title_ashkeeper",
        name = "[Ashkeeper] Title",
        subtitle = "Nameplate & Chat Title",
        description = "A coal cracks open and scatters embers above your name. Adds [Ashkeeper] to chat and broadcasts. Toggle anytime in Profile > Titles.",
        category = "profile_fx",
        kind = "title",
        cost = 20000,
        stage = 1,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "title_ashkeeper",
        titleTier = 1,
        itemId = u1.ITEMS.ASHEN_CROWN
    }),
    table.freeze({
        key = "bubble_ember",
        name = "Ember Hearth Bubble",
        subtitle = "Chat Bubble Skin",
        description = "Charred cedar pixel border with warm charcoal fill and glowing amber corner rivets. Equip in Profile > Cosmetics.",
        category = "profile_fx",
        kind = "bubble",
        cost = 35000,
        stage = 1,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "ember_hearth"
    }),
    table.freeze({
        key = "respawn_autumn",
        name = "Autumn Whirlwind FX",
        subtitle = "Custom Respawn & Door Arrival",
        description = "Swirling golden wind ribbons and tumbling autumn maple leaves surround you whenever you respawn or arrive through a door.",
        category = "profile_fx",
        kind = "respawn_fx",
        cost = 65000,
        stage = 1,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "respawn_autumn",
        previewSheet = "respawn_autumn_front.png"
    }),
    table.freeze({
        key = "sb_ember",
        name = "Ember Herald /sb Style",
        subtitle = "Custom Super-Broadcast Theme",
        description = "Dresses your /sb messages in a hearth-gold [EMBER] header with warm amber tint and a crackling hearth-flare chime across all servers.",
        category = "profile_fx",
        kind = "sb_style",
        cost = 150000,
        stage = 2,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "sb_ember",
        itemId = 2480
    }),
    table.freeze({
        key = "bubble_gilded",
        name = "Gilded Harvest Bubble",
        subtitle = "Chat Bubble Skin",
        description = "Burnished harvest-gold filigree border with deep autumn burgundy fill and lantern corner pips. Equip in Profile > Cosmetics.",
        category = "profile_fx",
        kind = "bubble",
        cost = 180000,
        stage = 3,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "gilded_harvest"
    }),
    table.freeze({
        key = "respawn_phoenix",
        name = "Phoenix Rebirth FX",
        subtitle = "Custom Respawn & Door Arrival",
        description = "Twin luminous spectral Phoenix Wings unfold behind your shoulders in a blazing ring of fire and rising embers whenever you spawn or arrive.",
        category = "profile_fx",
        kind = "respawn_fx",
        cost = 300000,
        stage = 3,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "respawn_phoenix",
        previewSheet = "respawn_phoenix_back.png"
    }),
    table.freeze({
        key = "title_hearthlord",
        name = "[Hearthlord] Title",
        subtitle = "Gradient Nameplate Title",
        description = "A golden hearth sends a wave of fire over your name. Adds [Hearthlord] to chat and broadcasts. Toggle anytime in Profile > Titles.",
        category = "profile_fx",
        kind = "title",
        cost = 400000,
        stage = 4,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "title_hearthlord",
        titleTier = 2,
        itemId = u1.ITEMS.HEARTH_MONUMENT
    }),
    table.freeze({
        key = "sb_phoenix",
        name = "Phoenix Flare /sb Style",
        subtitle = "Prestige Super-Broadcast Theme",
        description = "Dresses your /sb messages in a bold crimson-gold [PHOENIX] frame with resonant golden chime across every server.",
        category = "profile_fx",
        kind = "sb_style",
        cost = 550000,
        stage = 4,
        limitKind = "account",
        maxCount = 1,
        cosmeticId = "sb_phoenix",
        itemId = 2480
    })
});
u1.BY_KEY = {};

for _, v in ipairs(u1.EXCHANGE) do
    u1.BY_KEY[v.key] = v;
end;

u1.TITLES = table.freeze({
    {
        key = "bonfire1",
        unlockId = "title_ashkeeper",
        name = "Ashkeeper",
        hint = "Great Harvest Bonfire Exchange (20,000 EP).",
        icon = u1.ITEMS.ASHEN_CROWN
    },
    {
        key = "bonfire2",
        unlockId = "title_hearthlord",
        name = "Hearthlord",
        hint = "Great Harvest Bonfire Exchange (400,000 EP) or Top 100.",
        icon = u1.ITEMS.HEARTH_MONUMENT
    },
    {
        key = "bonfire3",
        unlockId = "title_sovereign",
        name = "Pyre Sovereign",
        hint = "Finish Top 10 on the Great Harvest Bonfire Leaderboard.",
        icon = u1.ITEMS.LANTERN_CAPE
    }
});

function u1.UtcDay(p2: number?) -- Line: 485
    local v3 = p2 or os.time();

    return math.floor(v3 / 86400);
end;

function u1.FeaturedCrop(p4: number?) -- Line: 489
    -- upvalues: u1 (copy)
    local FEATURED_POOL = u1.FEATURED_POOL;

    return FEATURED_POOL[u1.UtcDay(p4) % #FEATURED_POOL + 1];
end;

function u1.GlobalStageFor(p5: number) -- Line: 495
    -- upvalues: u1 (copy)
    local v6 = u1.GLOBAL_STAGES[1];
    local v7 = u1.GLOBAL_STAGES[2];

    for i, v in ipairs(u1.GLOBAL_STAGES) do
        if v.need > p5 then
            break;
        end;

        v7 = u1.GLOBAL_STAGES[i + 1];
        v6 = v;
    end;

    return v6.stage, v6, v7;
end;

function u1.ClassifyItem(p8: number, p9: table?) -- Line: 510
    -- upvalues: FarmableItems (copy), MusicConfig (copy), table_freeze_ret (copy), ItemAtlas (copy), u1 (copy)
    if typeof(p8) ~= "number" or (p8 < 2 or p8 % 1 ~= 0) then
        return false, false, 0, 0;
    end;

    local v10 = p8 % 2 == 1;
    local v11;

    if v10 then
        v11 = p8 - 1;
    else
        v11 = p8;
    end;

    if not FarmableItems[v11] then
        return false, false, 0, 0;
    end;

    if MusicConfig.IsSheetMusic(v11) then
        return false, false, 0, 0;
    end;

    if table_freeze_ret[v11] or table_freeze_ret[p8] then
        return false, false, 0, 0;
    end;

    if p9 and (p9[v11] or p9[p8]) then
        return false, false, 0, 0;
    end;

    local v12 = ItemAtlas[v11];

    if not v12 then
        return false, false, 0, 0;
    end;

    local v13 = v12.rarity or 999;

    if v13 < u1.MIN_RARITY or v13 >= 999 then
        return false, false, 0, 0;
    end;

    return true, v10, v11, math.min(v13, u1.MAX_RARITY_CAP);
end;

function u1.PointsPerUnit(p14: number, p15: number?, p16: table?) -- Line: 527
    -- upvalues: u1 (copy)
    local v17, v18, v19, v20 = u1.ClassifyItem(p14, p16);

    if not v17 then
        return 0, false, false;
    end;

    local math_floor_ret = math.floor(v20 / u1.FARMABLE_DIVISOR);
    local math_max_ret = math.max(1, math_floor_ret);

    if v18 then
        math_max_ret = math_max_ret * 2;
    end;

    local v21;

    if p15 == nil then
        v21 = false;
    else
        v21 = v19 == p15;
    end;

    if v21 then
        math_max_ret = math.floor(math_max_ret * u1.FEATURED_MULT + 0.5);
    end;

    return math_max_ret, v18, v21;
end;

function u1.Empty(p22: number) -- Line: 552
    -- upvalues: u1 (copy)
    return {
        ep = 0,
        seasonScore = 0,
        lifetime = 0,
        bestRank = 0,
        title = 0,
        season = p22,
        bought = {},
        dailyDay = u1.UtcDay(),
        daily = {},
        unlocks = {}
    };
end;

function u1.Parse(p23: any, p24: number) -- Line: 567
    -- upvalues: u1 (copy), HttpService (copy)
    local v25 = u1.Empty(p24);

    if typeof(p23) ~= "string" or p23 == "" then
        return v25;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p23);

    if not success or typeof(result) ~= "table" then
        return v25;
    end;

    local v26 = tonumber(result.ep) or 0;
    local math_floor_ret = math.floor(v26);
    v25.ep = math.max(0, math_floor_ret);
    local v27 = tonumber(result.season) or p24;
    v25.season = math.floor(v27);
    local v28 = tonumber(result.seasonScore) or 0;
    local math_floor_ret2 = math.floor(v28);
    v25.seasonScore = math.max(0, math_floor_ret2);
    local v29 = tonumber(result.lifetime) or 0;
    local math_floor_ret3 = math.floor(v29);
    v25.lifetime = math.max(0, math_floor_ret3);
    local v30 = tonumber(result.bestRank) or 0;
    local math_floor_ret4 = math.floor(v30);
    v25.bestRank = math.max(0, math_floor_ret4);
    local v31 = tonumber(result.dailyDay) or u1.UtcDay();
    v25.dailyDay = math.floor(v31);
    local v32 = tonumber(result.title) or 0;
    local math_floor_ret5 = math.floor(v32);
    v25.title = math.clamp(math_floor_ret5, 0, 3);

    if typeof(result.bought) == "table" then
        for i, v in pairs(result.bought) do
            if typeof(i) == "string" and (typeof(v) == "number" and v > 0) then
                v25.bought[i] = math.floor(v);
            end;
        end;
    end;

    if typeof(result.daily) == "table" then
        for i, v in pairs(result.daily) do
            if typeof(i) == "string" and (typeof(v) == "number" and v > 0) then
                v25.daily[i] = math.floor(v);
            end;
        end;
    end;

    if typeof(result.unlocks) == "table" then
        for i, v in pairs(result.unlocks) do
            if typeof(i) == "string" and v == true then
                v25.unlocks[i] = true;
            end;
        end;
    end;

    if v25.season ~= p24 then
        v25.season = p24;
        v25.seasonScore = 0;

        for i, v in pairs(u1.BY_KEY) do
            if v.limitKind == "event" then
                v25.bought[i] = nil;
            end;
        end;
    end;

    local v33 = u1.UtcDay();

    if v25.dailyDay ~= v33 then
        v25.dailyDay = v33;
        v25.daily = {};
    end;

    return v25;
end;

function u1.Encode(p34: table) -- Line: 619
    -- upvalues: HttpService (copy)
    local success, result = pcall(HttpService.JSONEncode, HttpService, p34);

    return (not success or typeof(result) ~= "string") and "" or result;
end;

return u1;