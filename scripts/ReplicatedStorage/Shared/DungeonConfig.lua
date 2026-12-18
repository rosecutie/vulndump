-- Decompiled with Potassium's decompiler.

local ElementalReactions = require(script.Parent.ElementalReactions);
local EventSchedule = require(script.Parent.EventSchedule);
local u2 = {
    ATTRIBUTE = "Dungeon",
    POCKET_PREFIX = "DUNGEON_",
    HUB_WORLD = "DELVE",
    WEATHER_ID = 90,
    OPEN = true,
    SEASON = "2.3",
    SEASON_PERIOD = 2592000,
    SEASON_EPOCH = EventSchedule.UtcMidnight(2026, 12, 1),
    CURIO_ICONS_SHEET = "dungeon_curio_icons.png",
    ELEM_FX_SHEET = "dungeon_elem_fx.png",
    LANDMARKS_SHEET = "dungeon_landmarks.png",
    RANK_STORE = "DungeonRank_2.3",
    CHAMPIONS_KEY = "Champions_2.2",
    WEEKLY_MAP_PREFIX = "DungeonFast_2.3_",

    SeasonAt = function(p1: number?) -- Line: 28, Name: SeasonAt
        -- upvalues: EventSchedule (copy)
        return EventSchedule.MonthlySeasonAt(p1, "DungeonRank");
    end,

    START_PORTAL = table.freeze({
        world = "START",
        x = -45,
        y = -3
    }),
    DELVE = table.freeze({
        spawn = table.freeze({
            x = -22,
            y = -2
        }),
        dummy = table.freeze({
            x = -14,
            y = -2
        }),
        partyBench = table.freeze({
            x = -6,
            y = -2
        }),
        gate = table.freeze({
            x = 2,
            y = -2
        }),
        rankBoard = table.freeze({
            x = 12,
            y = -2
        }),
        champions = table.freeze({ table.freeze({
                place = 1,
                x = 23,
                y = -1
            }), table.freeze({
                place = 2,
                x = 20,
                y = -2
            }), table.freeze({
                place = 3,
                x = 26,
                y = -2
            }) })
    }),
    SCROLL_START = 5,
    SCROLL_MAX = 15,
    SCROLL_OVERCAP = 25,
    SCROLL_REGEN = 600,
    SCROLL_DAILY_BUY_MAX = 5,
    SCROLL_PRICES = table.freeze({ 2500, 5000, 10000, 15000, 25000 }),
    SCROLL_PRICE = 2500,
    FREE_ENTRY = true,
    RUN_COST = 0,
    REVIVE_COST = 0,
    FREE_REVIVES_PER_RUN = 1,
    REVIVE_GEM_COST = 2500,
    REVIVE_MAX_PER_RUN = 2,
    SCROLL_CONVERT_GEMS = 2500,
    SCROLL_CONVERT_XP = 250,
    CHILL_CURRENCY_MULT = 0.6,
    CONTRIB_MIN_HITS = 15,
    CONTRIB_SHARE_FRAC = 0.1
};

function u2.ScrollBuyCost(p3: number, p4: number) -- Line: 71
    -- upvalues: u2 (copy)
    local math_floor_ret = math.floor(p3);
    local math_max_ret = math.max(0, math_floor_ret);
    local math_floor_ret2 = math.floor(p4);

    if math_floor_ret2 < 1 or math_max_ret + math_floor_ret2 > u2.SCROLL_DAILY_BUY_MAX then
        return nil;
    end;

    local v5 = 0;

    for i = 1, math_floor_ret2 do
        v5 = v5 + (u2.SCROLL_PRICES[math_max_ret + i] or u2.SCROLL_PRICES[#u2.SCROLL_PRICES]);
        local _ = i;
    end;

    return v5;
end;

function u2.NextScrollPrice(p6: number) -- Line: 85
    -- upvalues: u2 (copy)
    local math_floor_ret = math.floor(p6);
    local v7 = math.max(0, math_floor_ret) + 1;

    if u2.SCROLL_DAILY_BUY_MAX < v7 then
        return nil;
    end;

    return u2.SCROLL_PRICES[v7] or u2.SCROLL_PRICES[#u2.SCROLL_PRICES];
end;

function u2.HasContributed(p8: number, p9: number, p10: number, p11: number) -- Line: 94
    -- upvalues: u2 (copy)
    local math_floor_ret = math.floor(p8);
    local math_max_ret = math.max(1, math_floor_ret);

    if math_max_ret <= 1 then
        return p9 > 0 and true or p10 > 0;
    end;

    if u2.CONTRIB_MIN_HITS <= p10 and p9 > 0 then
        return true;
    end;

    if p11 > 0 and p10 >= 1 then
        return p11 / math_max_ret * u2.CONTRIB_SHARE_FRAC <= p9;
    end;

    return false;
end;

u2.ITEM = table.freeze({
    SCROLL = 14730,
    SOULS = 14732,
    SHOPKEEPER = 14734,
    CHEST = 14736,
    PASS = 15144,
    SKULL = 15144,
    GEMS = 112,
    SLASH = 15066,
    BLADE = 7956,
    SCEPTER = 10936,
    SCYTHE = 17032
});
u2.ROOMS = 4;
u2.BOSS_ROOM = 4;
u2.WAVES = table.freeze({ 2, 3, 3, 1 });
u2.INTERMISSION = 25;
u2.READY_SKIP = 3;
u2.WAVE_GAP = 1.35;
u2.MAX_PER_WAVE = 10;
u2.MODES = table.freeze({
    standard = table.freeze({
        key = "standard",
        name = "Standard Play",
        shortName = "Standard",
        rooms = 4,
        bossRoom = 4,
        maxPerWave = 10,
        ranked = true,
        tagline = "Push Season Rank & Leaderboards. Higher ranks scale via HSR-style HP inflation.",
        waves = table.freeze({ 2, 3, 3, 1 }),
        maps = table.freeze({ 1, 3, 5, 8 })
    }),
    chill = table.freeze({
        key = "chill",
        name = "Chill Play",
        shortName = "Chill",
        rooms = 3,
        bossRoom = 3,
        maxPerWave = 9,
        ranked = false,
        tagline = "Faster 3-room Divergent runs with lower enemy HP, Difficulty I-V & Corruption Protocol.",
        waves = table.freeze({ 2, 2, 1 }),
        maps = table.freeze({ 1, 4, 8 })
    })
});

function u2.Mode(p12) -- Line: 173
    -- upvalues: u2 (copy)
    if p12 == "chill" then
        return u2.MODES.chill;
    end;

    return u2.MODES.standard;
end;

u2.COMBAT_MAP_POOL = table.freeze({ 1, 2, 3, 4, 5, 6, 9, 10, 11, 12 });

function u2.BossMapFor(p13: string?) -- Line: 180
    return (p13 == "frost_golem" or (p13 == "briar_warden" or p13 == "clockwork_arbiter")) and 7 or 8;
end;

function u2.RollRunMaps(p14: any, p15: string?) -- Line: 187
    -- upvalues: u2 (copy)
    local v16 = u2.Mode(p14);
    local v17 = {};

    for _, v in ipairs(u2.COMBAT_MAP_POOL) do
        table.insert(v17, v);
    end;

    for i = #v17, 2, -1 do
        local math_random_ret = math.random(1, i);
        local v18 = v17[i];
        v17[i] = v17[math_random_ret];
        v17[math_random_ret] = v18;
        local _ = i;
    end;

    local v19 = {};

    for i = 1, math.max(0, v16.bossRoom - 1) do
        v19[i] = v17[(i - 1) % #v17 + 1];
        local _ = i;
    end;

    v19[v16.bossRoom] = u2.BossMapFor(p15);

    return v19;
end;

function u2.MapForRoom(p20: any, p21: number) -- Line: 206
    -- upvalues: u2 (copy)
    if p21 <= 0 then
        return 0;
    end;

    local v22 = u2.Mode(p20);

    return v22.maps[math.clamp(p21, 1, #v22.maps)] or 8;
end;

u2.LOBBY_DOOR = table.freeze({
    x = -37,
    y = 10
});
u2.LOBBY_SHRINE = table.freeze({
    x = -18,
    y = 10
});
u2.LOBBY_SHOP = table.freeze({
    x = -3,
    y = 10
});
u2.SHOPKEEPER = table.freeze({
    x = 2,
    y = 10
});
u2.BASE = table.freeze({
    hp = 500,
    damage = 20,
    crit = 5,
    critDamage = 150,
    defense = 12,
    lives = 3
});
u2.TICK_FIGHT = 0.05;
u2.TICK_IDLE = 0.1;
u2.ATTACK_COOLDOWN = 0.24;
u2.COMBO_WINDOW = 0.45;
u2.COMBO_COOLDOWNS = table.freeze({ 0.24, 0.24, 0.36 });
u2.COMBO_DAMAGE = table.freeze({ 1, 1.05, 1.6 });
u2.COMBO_KNOCKBACK = table.freeze({ 0.45, 0.5, 1.15 });
u2.FIREFLY_DURATION = 12;
u2.FIREFLY_EXTENSION = 8;
u2.FIREFLY_SWEEP_CD = 3.5;
u2.FIREFLY_DIVE_CD = 1.5;
u2.FIREFLY_START_HEAT = 25;
u2.FIREFLY_HEAT = table.freeze({ 10, 10, 20 });
u2.FIREFLY_SWEEP_RADIUS = 5;
u2.FIREFLY_DIVE_RANGE = 7;
u2.FIREFLY_DIVE_RADIUS = 5.5;
u2.FIREFLY_DIVE_IMPACT = 0.4;
u2.FIREFLY_DIVE_SHOCK = 0.6;
u2.FIREFLY_DIVE_RECOVERY = 0.65;
u2.FIREFLY_SAM_DAMAGE = table.freeze({ 2, 2.3, 3.6 });
u2.FIREFLY_SAM_TOUGHNESS = table.freeze({ 32, 40, 56 });
u2.PET_ICE_CAKE_ID = 17110;
u2.ICE_CAKE_SUPER_BREAK = 0.15;
u2.DASH_DIST = 2.5;
u2.DASH_IFRAMES = 0.3;
u2.DASH_COOLDOWN = 1.2;
u2.HIT_GRACE = 0.55;
u2.HIT_MAX_HP_PCT = 0.45;
u2.SLASH_REACH = 2.6;
u2.SLASH_HEIGHT = 1.5;
u2.DAMAGE_SPREAD = 0.1;
u2.FLASK_CHARGES_SOLO = 3;
u2.FLASK_CHARGES_PARTY = 2;
u2.FLASK_HEAL_PCT = 0.3;
u2.FLASK_COOLDOWN = 10;
u2.FLASK_ROOM_REFILL = 1;
u2.HEAL_ORB_DROP_CHANCE = 0.22;
u2.HEAL_ORB_HEAL_PCT = 0.12;
u2.HEAL_ORB_LIFETIME = 10;
u2.HEAL_ORB_PICKUP_RADIUS = 1.65;
u2.HEAL_ORB_MAX_ACTIVE = 8;
u2.HAZARD_HEAL_ORB = 8;
local BowLevels = require(script.Parent.BowLevels);
local HatLevels = require(script.Parent.HatLevels);
u2.TOUGHNESS_MOB = 120;
u2.TOUGHNESS_ELITE = 300;
u2.TOUGHNESS_BOSS = 680;
u2.BREAK_STUN_MOB = 2.8;
u2.BREAK_STUN_BOSS = 3;
u2.BREAK_BURST_MULT = 1.6;
u2.BOSS_TOUGH_NONWEAK_MULT = 0.12;
u2.BOSS_TOUGH_HAT_OFFWEAK_MULT = 0.55;
u2.BOSS_TOUGH_REACTION_MULT = 1.25;
u2.BOSS_TOUGH_HIT_CAP_FRAC = 0.1;
u2.BOSS_BREAK_RECOVERY_LOCK = 4;
u2.BOSS_PHASE_TOUGH_LOCK = 3;
u2.BOSS_BREAK_REINFORCE_STEP = 0.25;
u2.BOSS_BREAK_STUN_MIN = 1.6;
u2.BOSS_PHASE_SHIFT_ARMOR = 0.65;
u2.PET_ASSIST_COOLDOWN = 4.2;
u2.PET_ASSIST_RANGE = 12.5;
u2.PET_ASSIST_MULT = 0.75;
u2.BLADE_PROFILE = table.freeze({
    key = "blade",
    name = "Dungeon Blade",
    kind = "blade",
    element = "Air",
    role = "Balanced Melee",
    source = "Starter Kit",
    attackShort = "ATTACK",
    specialName = "None",
    comboSummary = "3-hit forward slash combo with knockback finisher.",
    specialSummary = "No Special [R] skill. Equip a Special Weapon to unlock [R].",
    passiveSummary = "Always available in any Dungeon run.",
    iconId = u2.ITEM.BLADE,
    accent = Color3.fromRGB(170, 120, 255)
});
u2.WEAPON_ORDER = table.freeze({ "blade", "eclipsebane_scepter", "crimson_eclipse_scythe", "demiurge_bow", "trailblaze_hat" });
u2.HAND_WEAPON_ORDER = table.freeze({ "blade", "eclipsebane_scepter", "crimson_eclipse_scythe", "demiurge_bow" });
u2.SPECIAL_WEAPONS = table.freeze({
    firefly_sword = table.freeze({
        key = "firefly_sword",
        name = "Firefly\'s Sword",
        kind = "firefly",
        element = "Fire",
        equipSlot = "blade",
        iconId = 14366,
        maxLevel = 1,
        role = "Fire Break",
        source = "Wear Firefly\'s Sword with Dungeon Blade or Auto",
        attackShort = "SLASH",
        specialName = "Sweep / Meteor Dive",
        specialShort = "SWEEP",
        comboSummary = "Every slash deals Super Break to Broken foes. SAM hits twice per swing.",
        specialSummary = "Sweep hits three times. Ignite at 100 Heat for 12s of SAM and three Meteor Dives.",
        passiveSummary = "Breaks explode. In SAM, Break to heal 5% HP and help Break to refund one charge per dive.",
        range = 3.6,
        specialHitsMulti = 3,
        specialHitsSingle = 3,
        specialCritBonus = 20,
        specialToughnessDmg = 22,
        accent = Color3.fromRGB(124, 255, 211),
        comboCooldowns = u2.COMBO_COOLDOWNS,
        comboDamage = table.freeze({ 1.4, 1.65, 2.45 }),
        dmgMultByLevel = table.freeze({ 2.2 }),
        critBonusByLevel = table.freeze({ 14 }),
        cdmgBonusByLevel = table.freeze({ 40 }),
        specialCooldownByLevel = table.freeze({ u2.FIREFLY_SWEEP_CD }),
        specialRange = u2.FIREFLY_SWEEP_RADIUS,
        specialHitMultByLevel = table.freeze({ 1.3 }),
        toughnessDmg = table.freeze({ 20, 24, 40 })
    }),
    eclipsebane_scepter = table.freeze({
        key = "eclipsebane_scepter",
        name = "Eclipsebane Scepter",
        kind = "scepter",
        element = "Water",
        equipSlot = "hand",
        iconId = 10936,
        maxLevel = 1,
        role = "F2P Arcane Ranged",
        source = "Dungeon Exclusive · Tier II / Flare III",
        attackShort = "ARCANE",
        specialName = "Lunar Rift",
        specialShort = "LUNAR RIFT",
        comboSummary = "Piercing lunar bolt (2 foes) -> Swift arcane bolt -> Shield-piercing lunar splash.",
        specialSummary = "Opens an eclipse rift on foes within 9.5 tiles, firing 2-3 lunar bolts that shred Toughness.",
        passiveSummary = "F2P Dungeon Exclusive: Safe mid-range kiting (8.5 tiles) with balanced arcane damage.",
        range = 8.5,
        specialRange = 9.5,
        specialHitsMulti = 2,
        specialHitsSingle = 3,
        specialCritBonus = 15,
        specialToughnessDmg = 36,
        accent = Color3.fromRGB(192, 134, 255),
        comboCooldowns = table.freeze({ 0.25, 0.25, 0.36 }),
        comboDamage = table.freeze({ 0.95, 1.05, 1.4 }),
        dmgMultByLevel = table.freeze({ 1.45 }),
        critBonusByLevel = table.freeze({ 10 }),
        cdmgBonusByLevel = table.freeze({ 30 }),
        specialCooldownByLevel = table.freeze({ 11 }),
        specialHitMultByLevel = table.freeze({ 0.95 }),
        toughnessDmg = table.freeze({ 14, 16, 26 })
    }),
    crimson_eclipse_scythe = table.freeze({
        key = "crimson_eclipse_scythe",
        name = "Crimson Eclipse Scythe",
        kind = "scythe",
        element = "Fire",
        equipSlot = "hand",
        iconId = 17032,
        maxLevel = 1,
        role = "F2P Melee Cleave",
        source = "Dungeon Exclusive · Tier IV / Eclipse",
        attackShort = "REAP",
        specialName = "Bloodmoon Reap",
        specialShort = "BLOODMOON",
        comboSummary = "Wide 4.4t crimson cleave -> Sweeping arc -> Shield-piercing finisher that heals 5% HP.",
        specialSummary = "Unleashes a 6.5-tile crimson eclipse vortex (2-3 hits), piercing guards & restoring 12% HP.",
        passiveSummary = "F2P Dungeon Exclusive: Wide melee cleave with built-in sustain (5% finisher / 12% Special heal).",
        range = 4.4,
        specialRange = 6.5,
        specialHitsMulti = 2,
        specialHitsSingle = 3,
        specialCritBonus = 20,
        specialToughnessDmg = 42,
        finisherHealPct = 0.05,
        specialHealPct = 0.12,
        accent = Color3.fromRGB(238, 86, 126),
        comboCooldowns = table.freeze({ 0.24, 0.24, 0.36 }),
        comboDamage = table.freeze({ 1.05, 1.15, 1.55 }),
        dmgMultByLevel = table.freeze({ 1.75 }),
        critBonusByLevel = table.freeze({ 16 }),
        cdmgBonusByLevel = table.freeze({ 50 }),
        specialCooldownByLevel = table.freeze({ 10 }),
        specialHitMultByLevel = table.freeze({ 1 }),
        toughnessDmg = table.freeze({ 16, 18, 32 })
    }),
    demiurge_bow = table.freeze({
        key = "demiurge_bow",
        name = "Demiurge\'s Bow",
        kind = "bow",
        element = "Quantum",
        equipSlot = "hand",
        iconId = 17034,
        maxLevel = 5,
        role = "Ranged Crit DPS",
        source = "Limited Banner",
        attackShort = "VOLLEY",
        specialName = "Starfall of Origin",
        specialShort = "STARFALL",
        comboSummary = "Piercing arrow -> Twin homing arrows -> Radiant shield-piercing AoE burst.",
        specialSummary = "Auto-locks enemies in 15 tiles and rains crystal arrows that pierce shields & armor.",
        passiveSummary = "E1 (Lv.2): +1 pierce & wider AoE. E2 (Lv.3): +1 Starfall arrow/target. E3 (Lv.4): Hit 3 +15% CRIT DMG & -0.5s Starfall CD on crit. E4 (Lv.5): Starfall +20% pierce DMG, +50% CRIT, 8% heal.",
        range = 11.5,
        specialRange = 15,
        specialHitsMulti = 3,
        specialHitsSingle = 5,
        specialCritBonus = 35,
        specialToughnessDmg = 14,
        accent = Color3.fromRGB(255, 138, 212),
        comboCooldowns = table.freeze({ 0.22, 0.22, 0.34 }),
        comboDamage = table.freeze({ 1, 1.3, 1.9 }),
        dmgMultByLevel = table.freeze({ 1.58, 1.8, 2.05, 2.32, 2.65 }),
        critBonusByLevel = table.freeze({ 16, 20, 25, 30, 36 }),
        cdmgBonusByLevel = table.freeze({ 35, 50, 70, 95, 125 }),
        specialCooldownByLevel = table.freeze({ 7.5, 7, 6.5, 6, 5.5 }),
        specialHitMultByLevel = table.freeze({ 1.2, 1.34, 1.5, 1.68, 1.9 }),
        toughnessDmg = table.freeze({ 4, 5, 8 })
    }),
    trailblaze_hat = table.freeze({
        key = "trailblaze_hat",
        name = "TrailBlaze Hat",
        kind = "hat",
        element = "Earth",
        equipSlot = "head",
        iconId = 17210,
        maxLevel = 6,
        role = "Harmony Super Break",
        source = "2.4 Limited Banner",
        attackShort = "HAT TOSS",
        specialName = "Maestro\'s Encore",
        specialShort = "ENCORE",
        comboSummary = "Boomerang hat pierce -> Faster twin-star toss -> Halftime Bounce ricochets across 4 foes.",
        specialSummary = "Throws the hat overhead for a 10s golden Encore Stage, raining falling stars across 15 tiles.",
        passiveSummary = "SUPER BREAK: Shreds Toughness to stun foes. Hits on Broken foes (and party hits during Encore) trigger DEF-ignoring Super Break blasts.",
        range = 10.5,
        specialRange = 15,
        specialHitsMulti = 4,
        specialHitsSingle = 6,
        specialCritBonus = 30,
        specialToughnessDmg = 60,
        encoreDuration = 10,
        accent = Color3.fromRGB(255, 208, 88),
        comboCooldowns = table.freeze({ 0.24, 0.24, 0.36 }),
        comboDamage = table.freeze({ 1.1, 1.28, 1.68 }),
        dmgMultByLevel = table.freeze({ 1.45, 1.62, 1.82, 2.05, 2.3, 2.6 }),
        critBonusByLevel = table.freeze({ 10, 14, 18, 22, 27, 32 }),
        cdmgBonusByLevel = table.freeze({ 25, 35, 50, 65, 85, 110 }),
        specialCooldownByLevel = table.freeze({ 10.5, 10, 9.5, 9, 8.5, 8 }),
        specialHitMultByLevel = table.freeze({ 1.05, 1.18, 1.32, 1.48, 1.66, 1.9 }),
        toughnessDmg = table.freeze({ 24, 28, 44 }),
        superBreakMultByLevel = table.freeze({ 0.9, 1.08, 1.28, 1.5, 1.75, 2.1 })
    })
});

function u2.FireflySlash(p23: number, p24: number, p25: number?) -- Line: 514
    -- upvalues: u2 (copy)
    local firefly_sword = u2.SPECIAL_WEAPONS.firefly_sword;
    local v26;

    if p25 == nil then
        v26 = false;
    else
        v26 = p24 < p25;
    end;

    if v26 then
        return u2.FIREFLY_SAM_DAMAGE[p23], u2.FIREFLY_SAM_TOUGHNESS[p23], 3;
    end;

    return firefly_sword.comboDamage[p23], firefly_sword.toughnessDmg[p23], 1.35;
end;

function u2.FireflyBreakScale(p27: number?) -- Line: 524
    return math.clamp((p27 or 0) * 0.01, 0, 1.5) + 1;
end;

function u2.WeaponSuperBreak(p28: number, p29: number, p30: number?) -- Line: 530
    -- upvalues: u2 (copy)
    local math_max_ret = math.max(p28, p29, p30 and 1 or 0);
    local superBreakMultByLevel = u2.SPECIAL_WEAPONS.trailblaze_hat.superBreakMultByLevel;
    local v31 = superBreakMultByLevel and (superBreakMultByLevel[math_max_ret] or 1) or 1;
    local v32 = p29 > 0 and 1.35 or 1;

    if p30 then
        return math_max_ret, math.max(p30, p29 <= 0 and 0 or v31 * v32), 1;
    end;

    return math_max_ret, v31, v32;
end;

function u2.WeaponByKey(p33) -- Line: 541
    -- upvalues: u2 (copy)
    if typeof(p33) == "string" then
        return u2.SPECIAL_WEAPONS[p33];
    end;

    return nil;
end;

function u2.WeaponElement(p34: table?) -- Line: 546
    -- upvalues: u2 (copy)
    return not (p34 and p34.element) and (u2.BLADE_PROFILE.element or "Air") or p34.element;
end;

function u2.WeaponForHand(p35) -- Line: 553
    -- upvalues: BowLevels (copy), u2 (copy)
    local v36 = BowLevels.LevelOfItem(p35);

    if v36 then
        return u2.SPECIAL_WEAPONS.demiurge_bow, v36;
    end;

    if p35 == u2.ITEM.SCEPTER then
        return u2.SPECIAL_WEAPONS.eclipsebane_scepter, 1;
    end;

    if p35 == u2.ITEM.SCYTHE then
        return u2.SPECIAL_WEAPONS.crimson_eclipse_scythe, 1;
    end;

    return nil, 0;
end;

function u2.WeaponForHat(p37) -- Line: 567
    -- upvalues: HatLevels (copy), u2 (copy)
    local v38 = HatLevels.LevelOfItem(p37);

    if v38 then
        return u2.SPECIAL_WEAPONS.trailblaze_hat, v38;
    end;

    return nil, 0;
end;

function u2.IntegratedWeaponOfItem(p39) -- Line: 575
    -- upvalues: u2 (copy)
    local v40, v41 = u2.WeaponForHat(p39);

    if v40 then
        return v40, v41, v40.equipSlot or "head";
    end;

    return nil, 0, nil;
end;

function u2.IsHandWeaponItem(p42) -- Line: 583
    -- upvalues: BowLevels (copy), u2 (copy)
    return (BowLevels.LevelOfItem(p42) ~= nil or (p42 == u2.ITEM.SCEPTER or p42 == u2.ITEM.SCYTHE)) and true or p42 == u2.ITEM.BLADE;
end;

function u2.IsHandWeaponKey(p43) -- Line: 590
    -- upvalues: u2 (copy)
    if p43 == "blade" then
        return true;
    end;

    local v44 = u2.WeaponByKey(p43);
    local v45;

    if v44 == nil then
        v45 = false;
    else
        v45 = v44.equipSlot == nil and true or v44.equipSlot == "hand";
    end;

    return v45;
end;

function u2.WeaponOfCharacter(p46: userdata?) -- Line: 596
    -- upvalues: u2 (copy)
    if not p46 then
        return nil, 0;
    end;

    local Attribute = p46:GetAttribute("DungeonWeapon");

    if Attribute == "blade" then
        return nil, 0;
    end;

    local v47 = typeof(Attribute) == "string" and u2.SPECIAL_WEAPONS[Attribute];

    if v47 then
        local Attribute2 = p46:GetAttribute("DungeonWeaponLevel");
        local v48;

        if typeof(Attribute2) == "number" then
            local math_floor_ret = math.floor(Attribute2);
            v48 = math.clamp(math_floor_ret, 1, v47.maxLevel);
        else
            v48 = 1;
        end;

        return v47, v48;
    end;

    local v49, v50 = u2.WeaponForHand(p46:GetAttribute("HandId"));

    if v49 then
        return v49, v50;
    end;

    return u2.WeaponForHat(p46:GetAttribute("HatId"));
end;

function u2.WeaponOfPlayer(p51: userdata?) -- Line: 614
    -- upvalues: u2 (copy)
    if not p51 then
        return nil, 0;
    end;

    local Attribute = p51:GetAttribute("DungeonWeapon");

    if Attribute == "blade" then
        return nil, 0;
    end;

    local v52 = typeof(Attribute) == "string" and u2.SPECIAL_WEAPONS[Attribute];

    if not v52 then
        return u2.WeaponOfCharacter(p51.Character);
    end;

    local Attribute2 = p51:GetAttribute("DungeonWeaponLevel");
    local v53;

    if typeof(Attribute2) == "number" then
        local math_floor_ret = math.floor(Attribute2);
        v53 = math.clamp(math_floor_ret, 1, v52.maxLevel);
    else
        v53 = 1;
    end;

    return v52, v53;
end;

u2.HP_SCALE = 0.55;
u2.DMG_SCALE = 4;
u2.BOSS_HP_MULT = 1.3;
u2.SWARM_MAX_ALIVE = 14;
u2.SWARM_SURGE_INTERVAL = 25;
u2.SWARM_SURGE_BOSS_INTERVAL = 30;
u2.SWARM_SURGE_MAX = 5;
u2.SWARM_SURGE_BOSS_MAX = 6;
u2.SWARM_SURGE_DMG_PER_STACK = 0.12;
u2.SWARM_SURGE_CADENCE_PER_STACK = 0.08;
u2.CARAPACE_MOB_MULT = 0.72;
u2.CARAPACE_ELITE_MULT = 0.55;
u2.CARAPACE_BOSS_MULT = 0.45;
u2.BROKEN_MOB_MULT = 1.2;
u2.BROKEN_ELITE_MULT = 1.3;
u2.BROKEN_BOSS_MULT = 1.35;
u2.CARAPACE_MOB_CAP = 0.4;
u2.CARAPACE_MOB_CAP_HIGH = 0.3;
u2.CARAPACE_ELITE_CAP = 0.2;
u2.CARAPACE_BOSS_CAP = 0.06;
u2.CARAPACE_EXCESS_PASS = 0.1;
u2.SPORE_RADIUS = 4;
u2.SPORE_TOUGHNESS_DMG = 24;
u2.SPORE_VULN_DURATION = 4.5;
u2.SPORE_VULN_MULT = 1.25;
u2.SPORE_MOB_PCT = 0.08;
u2.SPORE_BOSS_PCT = 0.04;
u2.RANGE_PROVOKE_DIST = 7.5;
u2.RANGE_PROVOKE_SHAVE = 0.35;
u2.RANGE_PROVOKE_ICD = 0.8;
u2.BOSS_MAX_ADDS = 5;
u2.BOSS_SUMMON_SOUL_SCALE = 0.35;
u2.PACK_ALERT_RADIUS = 10;
u2.AGGRO_SENSE_DIST = 9.5;
u2.PARTY_MAX = 4;
u2.PARTY_HP_MULT = table.freeze({ 1, 1.55, 2.05, 2.5 });
u2.PARTY_EXTRA_MOBS = table.freeze({ 0, 1, 2, 3 });
u2.RANK_GAP_FREE = 1;
u2.RANK_GAP_CARRIED = table.freeze({
    [2] = 0.75,
    [3] = 0.5,
    [4] = 0.35
});
u2.RANK_GAP_CARRIER_RP = table.freeze({
    [2] = 0.5,
    [3] = 0.25,
    [4] = 0.1
});

function u2.RankGap(p54: number, p55: table) -- Line: 691
    -- upvalues: u2 (copy)
    local v56 = p54;
    local v57 = v56;
    local v58 = v56;
    v56 = v57;
    v58 = v57;

    for _, v in ipairs(p55) do
        if typeof(v) == "number" and v == v then
            p54 = math.min(p54, v);
            v57 = math.max(v57, v);
        end;
    end;

    local math_clamp_ret = math.clamp(v57 - v56, 0, 4);
    local math_clamp_ret2 = math.clamp(v56 - p54, 0, 4);
    local v59 = u2.RANK_GAP_FREE < math_clamp_ret;
    local v60 = u2.RANK_GAP_FREE < math_clamp_ret2;
    local v61 = v59 and (u2.RANK_GAP_CARRIED[math_clamp_ret] or 1) or 1;
    local v62;

    if v60 then
        v62 = math.min(v61, u2.RANK_GAP_CARRIER_RP[math_clamp_ret2] or 1);
    else
        v62 = v61;
    end;

    return {
        gap = v57 - p54,
        carried = v59,
        carrier = v60,
        rewardMult = v61,
        rpMult = v62
    };
end;

function u2.ApplyGapMult(p63: number, p64: number) -- Line: 712
    if p63 <= 0 or p64 >= 1 then
        return p63;
    end;

    if p64 <= 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(p63 * p64 + 0.5);

    return math.max(1, math_floor_ret);
end;

u2.DOWNED_DURATION = 15;
u2.REVIVE_HOLD = 3;
u2.REVIVE_RANGE = 2.2;
u2.STANDARD_TIERS = table.freeze({
    table.freeze({
        key = "glimmer",
        mode = "standard",
        index = 1,
        name = "Glimmer",
        shortName = "Glimmer",
        minLevel = 1,
        minTierIndex = 1,
        minRp = 0,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1,
        swarmLevel = 1,
        rpMult = 1,
        extraSlots = 0,
        eliteFromRoom = 3,
        eliteChance = 0.18,
        bossPhases = 3,
        rewardScale = 1,
        summary = "Protocol A0-A1. Entry ranked tier with Swarm Carapace on elites and bosses.",
        accent = Color3.fromRGB(168, 206, 218)
    }),
    table.freeze({
        key = "ember",
        mode = "standard",
        index = 2,
        name = "Ember",
        shortName = "Ember",
        minLevel = 10,
        minTierIndex = 2,
        minRp = 500,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1.05,
        swarmLevel = 2,
        rpMult = 1.45,
        extraSlots = 1,
        eliteFromRoom = 2,
        eliteChance = 0.28,
        bossPhases = 3,
        rewardScale = 1.2,
        summary = "Protocol A2-A3. Brood splits & Boss Swarm adds. Break Toughness to shatter Carapace!",
        accent = Color3.fromRGB(244, 168, 102)
    }),
    table.freeze({
        key = "flare",
        mode = "standard",
        index = 3,
        name = "Flare",
        shortName = "Flare",
        minLevel = 15,
        minTierIndex = 3,
        minRp = 1500,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1.1,
        swarmLevel = 3,
        rpMult = 2,
        extraSlots = 1,
        eliteFromRoom = 2,
        eliteChance = 0.36,
        bossPhases = 3,
        rewardScale = 1.4,
        summary = "Protocol A4. Swarm Surge escalation & double RP gain.",
        accent = Color3.fromRGB(252, 218, 104)
    }),
    table.freeze({
        key = "beacon",
        mode = "standard",
        index = 4,
        name = "Beacon",
        shortName = "Beacon",
        minLevel = 20,
        minTierIndex = 4,
        minRp = 3200,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1.16,
        swarmLevel = 4,
        rpMult = 2.75,
        extraSlots = 2,
        eliteFromRoom = 1,
        eliteChance = 0.45,
        bossPhases = 4,
        rewardScale = 1.7,
        summary = "Protocol A5-A6. Room 1 Swarm Elites, Surge frenzy & Boss Phase 4!",
        accent = Color3.fromRGB(124, 236, 202)
    }),
    table.freeze({
        key = "starfire",
        mode = "standard",
        index = 5,
        name = "Starfire",
        shortName = "Starfire",
        minLevel = 25,
        minTierIndex = 5,
        minRp = 6000,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1.22,
        swarmLevel = 5,
        rpMult = 3.6,
        extraSlots = 2,
        eliteFromRoom = 1,
        eliteChance = 0.54,
        bossPhases = 4,
        rewardScale = 2,
        summary = "Protocol A7. Swarm Disaster, frenzied rooms, rapid Brood waves & top Weekly Points.",
        accent = Color3.fromRGB(196, 152, 255)
    }),
    table.freeze({
        key = "eclipse",
        mode = "standard",
        index = 6,
        name = "Eclipse",
        shortName = "Eclipse",
        minLevel = 30,
        minTierIndex = 6,
        minRp = 9000,
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1.28,
        swarmLevel = 6,
        rpMult = 4.5,
        extraSlots = 3,
        eliteFromRoom = 1,
        eliteChance = 0.62,
        bossPhases = 4,
        rewardScale = 2.4,
        summary = "Protocol A8 (Steps 1-50). Apex Swarm Disaster, relentless Boss Broods & peak RP!",
        accent = Color3.fromRGB(255, 208, 96)
    })
});
u2.CHILL_DIFFICULTIES = table.freeze({
    table.freeze({
        key = "chill1",
        mode = "chill",
        index = 1,
        name = "Difficulty I",
        shortName = "Diff I",
        minLevel = 1,
        minTierIndex = 0,
        minRp = 0,
        hpMult = 0.55,
        dmgMult = 0.8,
        cadenceMult = 1,
        swarmLevel = 0,
        rpMult = 0,
        extraSlots = 0,
        eliteFromRoom = 99,
        eliteChance = 0,
        bossPhases = 3,
        rewardScale = 0.6,
        summary = "Fast 3-room starter run. Clean pacing, no elites, full Weekly & Delve XP.",
        accent = Color3.fromRGB(116, 206, 152)
    }),
    table.freeze({
        key = "chill2",
        mode = "chill",
        index = 2,
        name = "Difficulty II",
        shortName = "Diff II",
        minLevel = 1,
        minTierIndex = 1,
        minRp = 0,
        hpMult = 1,
        dmgMult = 1.2,
        cadenceMult = 1.02,
        swarmLevel = 1,
        rpMult = 0,
        extraSlots = 0,
        eliteFromRoom = 2,
        eliteChance = 0.22,
        bossPhases = 3,
        rewardScale = 0.72,
        summary = "Clear Diff I (or Ember rank). Swarm Carapace & Room 2 elites join the fray.",
        accent = Color3.fromRGB(118, 194, 240)
    }),
    table.freeze({
        key = "chill3",
        mode = "chill",
        index = 3,
        name = "Difficulty III",
        shortName = "Diff III",
        minLevel = 1,
        minTierIndex = 2,
        minRp = 0,
        hpMult = 2,
        dmgMult = 1.7,
        cadenceMult = 1.06,
        swarmLevel = 2,
        rpMult = 0,
        extraSlots = 0,
        eliteFromRoom = 2,
        eliteChance = 0.32,
        bossPhases = 3,
        rewardScale = 0.85,
        summary = "Clear Diff II (or Flare rank). Beefier mobs, Brood splits & Boss Swarm adds.",
        accent = Color3.fromRGB(178, 134, 255)
    }),
    table.freeze({
        key = "chill4",
        mode = "chill",
        index = 4,
        name = "Difficulty IV",
        shortName = "Diff IV",
        minLevel = 1,
        minTierIndex = 3,
        minRp = 0,
        hpMult = 4,
        dmgMult = 2.4,
        cadenceMult = 1.12,
        swarmLevel = 3,
        rpMult = 0,
        extraSlots = 1,
        eliteFromRoom = 1,
        eliteChance = 0.42,
        bossPhases = 3,
        rewardScale = 1,
        summary = "Clear Diff III (or Beacon rank). Room 1 Swarm Elites & Swarm Surge escalation.",
        accent = Color3.fromRGB(244, 154, 86)
    }),
    table.freeze({
        key = "chill5",
        mode = "chill",
        index = 5,
        name = "Difficulty V",
        shortName = "Diff V",
        minLevel = 1,
        minTierIndex = 4,
        minRp = 0,
        hpMult = 8,
        dmgMult = 3.3,
        cadenceMult = 1.18,
        swarmLevel = 4,
        rpMult = 0,
        extraSlots = 1,
        eliteFromRoom = 1,
        eliteChance = 0.52,
        bossPhases = 4,
        rewardScale = 1.15,
        summary = "Clear Diff IV (or Starfire rank). Swarm Disaster Boss Phase 4 & peak Chill loot.",
        accent = Color3.fromRGB(242, 92, 112)
    })
});
u2.CORRUPTION_MAX = 5;
u2.CORRUPTION_LEVELS = table.freeze({
    [0] = table.freeze({
        level = 0,
        name = "Corruption 0 · Clean",
        shortName = "C0",
        hpMult = 1,
        dmgMult = 1,
        cadenceMult = 1,
        swarmBonus = 0,
        lootMult = 1,
        extraEliteChance = 0,
        eliteFromRoom = nil,
        forceBossPhase4 = false,
        volatileRadius = 2.6,
        summary = "No corruption active. Standard Chill scaling.",
        accent = Color3.fromRGB(130, 210, 175)
    }),
    [1] = table.freeze({
        level = 1,
        name = "Corruption I · Swarm Vitality",
        shortName = "C1",
        hpMult = 1.6,
        dmgMult = 1.1,
        cadenceMult = 1.05,
        swarmBonus = 1,
        lootMult = 1.08,
        extraEliteChance = 0.04,
        eliteFromRoom = nil,
        forceBossPhase4 = false,
        volatileRadius = 2.6,
        summary = "Monsters +60% HP, +10% DMG & Swarm Carapace active. Loot +8%.",
        accent = Color3.fromRGB(132, 200, 248)
    }),
    [2] = table.freeze({
        level = 2,
        name = "Corruption II · Brood Frenzy",
        shortName = "C2",
        hpMult = 2.45,
        dmgMult = 1.22,
        cadenceMult = 1.15,
        swarmBonus = 1,
        lootMult = 1.16,
        extraEliteChance = 0.1,
        eliteFromRoom = nil,
        forceBossPhase4 = false,
        volatileRadius = 2.7,
        summary = "Monsters +145% HP, +22% DMG & 15% faster attacks. Loot +16%.",
        accent = Color3.fromRGB(184, 146, 255)
    }),
    [3] = table.freeze({
        level = 3,
        name = "Corruption III · Propagation Surge",
        shortName = "C3",
        hpMult = 3.6,
        dmgMult = 1.35,
        cadenceMult = 1.2,
        swarmBonus = 2,
        lootMult = 1.25,
        extraEliteChance = 0.18,
        eliteFromRoom = 1,
        forceBossPhase4 = false,
        volatileRadius = 2.9,
        summary = "Monsters +260% HP, Room 1 Swarm Elites & Swarm Surge active. Loot +25%.",
        accent = Color3.fromRGB(246, 176, 98)
    }),
    [4] = table.freeze({
        level = 4,
        name = "Corruption IV · Shattered Carapace",
        shortName = "C4",
        hpMult = 5.2,
        dmgMult = 1.52,
        cadenceMult = 1.25,
        swarmBonus = 2,
        lootMult = 1.38,
        extraEliteChance = 0.24,
        eliteFromRoom = 1,
        forceBossPhase4 = true,
        volatileRadius = 3.2,
        summary = "Monsters +420% HP, +52% DMG & Boss Phase 4 Broods. Loot +38%.",
        accent = Color3.fromRGB(248, 120, 112)
    }),
    [5] = table.freeze({
        level = 5,
        name = "Corruption V · Swarm Disaster",
        shortName = "C5",
        hpMult = 7.5,
        dmgMult = 1.75,
        cadenceMult = 1.32,
        swarmBonus = 3,
        lootMult = 1.5,
        extraEliteChance = 0.32,
        eliteFromRoom = 1,
        forceBossPhase4 = true,
        volatileRadius = 3.5,
        summary = "Monsters +650% HP, +75% DMG & Apex Swarm Overdrive. Loot +50%!",
        accent = Color3.fromRGB(255, 86, 138)
    })
});
u2.DIFFICULTIES = u2.STANDARD_TIERS;
local u65 = {};

for _, v in ipairs(u2.STANDARD_TIERS) do
    u65[v.key] = v;
end;

for _, v in ipairs(u2.CHILL_DIFFICULTIES) do
    u65[v.key] = v;
end;

u65.normal = u2.STANDARD_TIERS[1];
u65.hard = u2.STANDARD_TIERS[2];
u65.expert = u2.STANDARD_TIERS[3];
u65.nightmare = u2.STANDARD_TIERS[4];
u65.chaos = u2.STANDARD_TIERS[5];

function u2.Difficulty(p66) -- Line: 922
    -- upvalues: u65 (copy), u2 (copy)
    if typeof(p66) == "string" and u65[p66] then
        return u65[p66];
    end;

    return u2.STANDARD_TIERS[1];
end;

function u2.Corruption(p67) -- Line: 929
    -- upvalues: u2 (copy)
    local v68;

    if typeof(p67) == "number" then
        local math_floor_ret = math.floor(p67);
        v68 = math.clamp(math_floor_ret, 0, u2.CORRUPTION_MAX);
    else
        v68 = 0;
    end;

    return u2.CORRUPTION_LEVELS[v68] or u2.CORRUPTION_LEVELS[0];
end;

function u2.SwarmLevelOf(p69, p70, p71) -- Line: 937
    -- upvalues: u2 (copy)
    local v72 = u2.Difficulty(p69);
    local v73 = u2.Mode(p70 or v72.mode);
    local v74 = v72.swarmLevel or 0;

    if v73.key ~= "chill" then
        return math.clamp(v74, 0, 7);
    end;

    local v75 = v74 + (u2.Corruption(p71).swarmBonus or 0);

    return math.clamp(v75, 0, 7);
end;

local u76 = {
    Glimmer = 1,
    Ember = 2,
    Flare = 3,
    Beacon = 4,
    Starfire = 5,
    Eclipse = 6
};
local u77 = { "I", "II", "III", "IV", "V" };
local u78 = { "Glimmer", "Ember", "Flare", "Beacon", "Starfire", "Eclipse" };

function u2.RankTierIndex(p79) -- Line: 955
    -- upvalues: u76 (copy)
    return (typeof(p79) ~= "string" or not u76[p79]) and 1 or u76[p79];
end;

function u2.ChillTierUnlocked(p80: table?, p81: number?) -- Line: 964
    -- upvalues: u2 (copy)
    local v82 = 0;

    if typeof(p80) == "table" then
        for i = 1, #u2.CHILL_DIFFICULTIES do
            local v83 = p80[u2.CHILL_DIFFICULTIES[i].key];
            local v84;

            if typeof(v83) == "number" and v83 > 0 then
                v82 = i;
                v84 = v82;
                local v85 = v82;
                v82 = v84;
                v85 = v84;
            else
                v84 = i;
            end;
        end;
    end;

    local v86 = typeof(p81) ~= "number" and 1 or math.floor(p81);
    local math_max_ret = math.max(0, v86 - 1);

    return math.max(v82, math_max_ret);
end;

function u2.CanEnterDifficulty(p87: table, p88: number, p89: number, p90: table?, p91: number?) -- Line: 983
    -- upvalues: u2 (copy), u77 (copy), u78 (copy)
    if p87.mode == "standard" then
        return true, nil;
    end;

    if p87.minTierIndex <= 0 or u2.ChillTierUnlocked(p90, p89) >= p87.minTierIndex then
        return true, nil;
    end;

    local v92 = u77[p87.minTierIndex] or tostring(p87.minTierIndex);

    return false, string.format("Clear Chill Diff %s (or reach %s rank) first.", v92, u78[p87.minTierIndex + 1] or "Ember");
end;

function u2.HighestStandardTier(p93: number, p94: number?) -- Line: 1006
    -- upvalues: u2 (copy)
    local v95 = u2.STANDARD_TIERS[1];

    for _, v in ipairs(u2.STANDARD_TIERS) do
        if u2.CanEnterDifficulty(v, 1, p93, nil, p94) then
            v95 = v;
        end;
    end;

    return v95;
end;

u2.RANKS = table.freeze({
    table.freeze({
        id = 1,
        tier = "Glimmer",
        division = "III",
        name = "Glimmer III",
        minRp = 0,
        emblem = "spark",
        fireflies = 1,
        color = Color3.fromRGB(168, 206, 218)
    }),
    table.freeze({
        id = 2,
        tier = "Glimmer",
        division = "II",
        name = "Glimmer II",
        minRp = 150,
        emblem = "spark",
        fireflies = 2,
        color = Color3.fromRGB(184, 220, 232)
    }),
    table.freeze({
        id = 3,
        tier = "Glimmer",
        division = "I",
        name = "Glimmer I",
        minRp = 300,
        emblem = "spark",
        fireflies = 3,
        color = Color3.fromRGB(204, 234, 244)
    }),
    table.freeze({
        id = 4,
        tier = "Ember",
        division = "III",
        name = "Ember III",
        minRp = 500,
        emblem = "coal",
        fireflies = 4,
        color = Color3.fromRGB(236, 152, 92)
    }),
    table.freeze({
        id = 5,
        tier = "Ember",
        division = "II",
        name = "Ember II",
        minRp = 800,
        emblem = "coal",
        fireflies = 5,
        color = Color3.fromRGB(244, 168, 102)
    }),
    table.freeze({
        id = 6,
        tier = "Ember",
        division = "I",
        name = "Ember I",
        minRp = 1100,
        emblem = "coal",
        fireflies = 6,
        color = Color3.fromRGB(252, 186, 118)
    }),
    table.freeze({
        id = 7,
        tier = "Flare",
        division = "III",
        name = "Flare III",
        minRp = 1500,
        emblem = "burst",
        fireflies = 7,
        color = Color3.fromRGB(246, 204, 86)
    }),
    table.freeze({
        id = 8,
        tier = "Flare",
        division = "II",
        name = "Flare II",
        minRp = 2000,
        emblem = "burst",
        fireflies = 8,
        color = Color3.fromRGB(252, 218, 104)
    }),
    table.freeze({
        id = 9,
        tier = "Flare",
        division = "I",
        name = "Flare I",
        minRp = 2500,
        emblem = "burst",
        fireflies = 9,
        color = Color3.fromRGB(255, 232, 132)
    }),
    table.freeze({
        id = 10,
        tier = "Beacon",
        division = "III",
        name = "Beacon III",
        minRp = 3200,
        emblem = "tower",
        fireflies = 10,
        color = Color3.fromRGB(108, 224, 186)
    }),
    table.freeze({
        id = 11,
        tier = "Beacon",
        division = "II",
        name = "Beacon II",
        minRp = 4000,
        emblem = "tower",
        fireflies = 11,
        color = Color3.fromRGB(124, 236, 202)
    }),
    table.freeze({
        id = 12,
        tier = "Beacon",
        division = "I",
        name = "Beacon I",
        minRp = 4800,
        emblem = "tower",
        fireflies = 12,
        color = Color3.fromRGB(148, 246, 218)
    }),
    table.freeze({
        id = 13,
        tier = "Starfire",
        division = "III",
        name = "Starfire III",
        minRp = 6000,
        emblem = "star",
        fireflies = 14,
        color = Color3.fromRGB(178, 132, 255)
    }),
    table.freeze({
        id = 14,
        tier = "Starfire",
        division = "II",
        name = "Starfire II",
        minRp = 7500,
        emblem = "star",
        fireflies = 16,
        color = Color3.fromRGB(196, 152, 255)
    }),
    table.freeze({
        id = 15,
        tier = "Starfire",
        division = "I",
        name = "Starfire I",
        minRp = 9000,
        emblem = "star",
        fireflies = 18,
        color = Color3.fromRGB(214, 174, 255)
    })
});
u2.ECLIPSE_RANK = table.freeze({
    id = 16,
    tier = "Eclipse",
    division = "",
    name = "Eclipse",
    minRp = 9000,
    emblem = "eclipse",
    fireflies = 22,
    color = Color3.fromRGB(255, 208, 96)
});
u2.ECLIPSE_TOP_N = 100;

function u2.RankOf(p96: number, p97: number?) -- Line: 1061
    -- upvalues: u2 (copy)
    local math_floor_ret = math.floor(p96);
    local math_max_ret = math.max(0, math_floor_ret);
    local v98 = u2.RANKS[1];
    local v99 = u2.RANKS[2];

    for i = #u2.RANKS, 1, -1 do
        if u2.RANKS[i].minRp <= math_max_ret then
            v98 = u2.RANKS[i];
            v99 = u2.RANKS[i + 1];
            break;
        end;

        local _ = i;
    end;

    local v100;

    if u2.ECLIPSE_RANK.minRp <= math_max_ret and (typeof(p97) == "number" and p97 >= 1) then
        v100 = p97 <= u2.ECLIPSE_TOP_N;
    else
        v100 = false;
    end;

    if v100 then
        return {
            nextDef = nil,
            toNext = 0,
            progress = 1,
            isEclipse = true,
            def = u2.ECLIPSE_RANK,
            rp = math_max_ret
        };
    end;

    if not v99 then
        return {
            nextDef = nil,
            toNext = 0,
            progress = 1,
            isEclipse = false,
            def = v98,
            rp = math_max_ret
        };
    end;

    local math_max_ret2 = math.max(1, v99.minRp - v98.minRp);
    local math_clamp_ret = math.clamp((math_max_ret - v98.minRp) / math_max_ret2, 0, 1);

    return {
        isEclipse = false,
        def = v98,
        rp = math_max_ret,
        nextDef = v99,
        toNext = math.max(0, v99.minRp - math_max_ret),
        progress = math_clamp_ret
    };
end;

function u2.RankPoints(p101: number, p102: number, p103: string, p104: string?) -- Line: 1088
    -- upvalues: u2 (copy)
    if p102 <= 0 then
        return 0;
    end;

    local v105 = u2.Difficulty(p103);

    if not u2.Mode(p104 or v105.mode).ranked or v105.rpMult <= 0 then
        return 0;
    end;

    local math_floor_ret = math.floor(p101 / 10 * v105.rpMult + 0.5);

    return math.max(15, math_floor_ret);
end;

function u2.WaveCount(p106: number, p107: number, p108: number?, p109: string?) -- Line: 1098
    -- upvalues: u2 (copy)
    local v110 = u2.Mode(p109);

    if v110.bossRoom <= p106 then
        return 1;
    end;

    local v111 = u2.PARTY_EXTRA_MOBS[math.clamp(p108 or 1, 1, u2.PARTY_MAX)] or 0;

    return math.min(v110.maxPerWave, p106 + 2 + p107 + v111);
end;

function u2.WaveScale(p112: number, p113: number, p114: string?, p115: number?, p116: number?, p117: string?) -- Line: 1105
    -- upvalues: u2 (copy)
    local v118 = u2.Difficulty(p114);
    local v119 = u2.Mode(p117 or v118.mode);
    local v120;

    if v119.key == "chill" then
        v120 = u2.Corruption(p116);
    else
        v120 = u2.CORRUPTION_LEVELS[0];
    end;

    local v121 = u2.PARTY_HP_MULT[math.clamp(p115 or 1, 1, u2.PARTY_MAX)] or 1;

    if v119.bossRoom <= p112 then
        return (u2.BOSS_HP_MULT * 1.45 + p113 * 0.12) * v118.hpMult * v120.hpMult * v121, (p113 * 0.18 + 1.55) * v118.dmgMult * v120.dmgMult;
    end;

    return ((p112 - 1) * 0.34 + 1) * ((p113 - 1) * 0.22 + 1) * v118.hpMult * v120.hpMult * v121, ((p112 - 1) * 0.16 + 1) * ((p113 - 1) * 0.11 + 1) * v118.dmgMult * v120.dmgMult;
end;

u2.MOBS = table.freeze({
    gloop = {
        key = "gloop",
        name = "Gloop",
        sprite = 18401,
        size = 1.05,
        hp = 580,
        baseDef = 75,
        damage = 13,
        souls = 22,
        move = "hop",
        speed = 1.3,
        chase = 2.8,
        sight = 13,
        attack = "melee",
        range = 1.35,
        windup = 0.45,
        cooldown = 1.3,
        minRoom = 1,
        mustKill = true,
        splitInto = "gloop_mini",
        splitCount = 2
    },
    gloop_mini = {
        key = "gloop_mini",
        name = "Mini Gloop",
        sprite = 18402,
        size = 0.8,
        hp = 240,
        baseDef = 45,
        damage = 9,
        souls = 10,
        move = "hop",
        speed = 1.6,
        chase = 3.2,
        sight = 14,
        attack = "melee",
        range = 1.05,
        windup = 0.38,
        cooldown = 1.1,
        minRoom = 1,
        mustKill = true,
        noPrismDrop = true
    },
    swarm_mite = {
        key = "swarm_mite",
        name = "Swarm Sting",
        sprite = 18408,
        size = 0.84,
        hp = 380,
        baseDef = 50,
        damage = 16,
        souls = 16,
        move = "hop",
        speed = 1.9,
        chase = 3.7,
        sight = 16,
        attack = "melee",
        range = 1.25,
        windup = 0.4,
        cooldown = 1.15,
        minRoom = 1,
        mustKill = true,
        swarmSpore = true,
        noPrismDrop = true
    },
    rust_squire = {
        key = "rust_squire",
        name = "Rust Squire",
        sprite = 18403,
        size = 1.25,
        hp = 1350,
        baseDef = 140,
        damage = 18,
        souls = 42,
        move = "walk",
        speed = 1.35,
        chase = 2.9,
        sight = 13,
        attack = "melee",
        range = 1.65,
        windup = 0.58,
        cooldown = 1.7,
        minRoom = 1,
        mustKill = true,
        shieldFront = true
    },
    bramble_viper = {
        key = "bramble_viper",
        name = "Bramble Viper",
        sprite = 18404,
        size = 1.05,
        hp = 480,
        baseDef = 55,
        damage = 15,
        souls = 26,
        move = "walk",
        speed = 1.15,
        chase = 2.2,
        sight = 14,
        attack = "shot",
        range = 9.5,
        windup = 0.5,
        cooldown = 1.85,
        shotSpeed = 8.4,
        minRoom = 1,
        mustKill = true
    },
    gazer = {
        key = "gazer",
        name = "Gazer",
        sprite = 18405,
        size = 1.12,
        hp = 840,
        baseDef = 80,
        damage = 17,
        souls = 44,
        move = "fly",
        speed = 1.55,
        chase = 2.9,
        sight = 15,
        attack = "shot",
        range = 10.5,
        windup = 0.58,
        cooldown = 2.1,
        shotSpeed = 7.4,
        minRoom = 2,
        mustKill = true
    },
    lantern_wisp = {
        key = "lantern_wisp",
        name = "Lantern Wisp",
        sprite = 18406,
        size = 1.05,
        hp = 760,
        baseDef = 65,
        damage = 19,
        souls = 46,
        move = "fly",
        speed = 1.9,
        chase = 3.4,
        sight = 15,
        attack = "dive",
        range = 8.5,
        windup = 0.62,
        cooldown = 2.2,
        shotSpeed = 12.5,
        minRoom = 2,
        mustKill = true
    },
    bone_archer = {
        key = "bone_archer",
        name = "Bone Archer",
        sprite = 18407,
        size = 1.15,
        hp = 920,
        baseDef = 85,
        damage = 18,
        souls = 48,
        move = "kite",
        speed = 1.55,
        chase = 2.9,
        sight = 15,
        attack = "arc",
        range = 11.5,
        windup = 0.62,
        cooldown = 2.1,
        shotSpeed = 8.8,
        minRoom = 2,
        mustKill = true
    },
    chaos_imp = {
        key = "chaos_imp",
        name = "Chaos Imp",
        sprite = 18408,
        size = 1.08,
        hp = 1120,
        baseDef = 95,
        damage = 21,
        souls = 58,
        move = "walk",
        speed = 1.75,
        chase = 3.5,
        sight = 15,
        attack = "blink",
        range = 8,
        windup = 0.52,
        cooldown = 2.2,
        minRoom = 3,
        mustKill = true
    },
    gloom_beetle = {
        key = "gloom_beetle",
        name = "Gloom Beetle",
        sprite = 18006,
        size = 1.08,
        hp = 820,
        baseDef = 90,
        damage = 14,
        souls = 30,
        move = "walk",
        speed = 1.5,
        chase = 3.1,
        sight = 13,
        attack = "melee",
        range = 1.4,
        windup = 0.52,
        cooldown = 1.6,
        minRoom = 1,
        mustKill = true
    },
    rime_jelly = {
        key = "rime_jelly",
        name = "Rime Jelly",
        sprite = 18004,
        size = 1.08,
        hp = 520,
        baseDef = 55,
        damage = 12,
        souls = 28,
        move = "fly",
        speed = 1.2,
        chase = 2.5,
        sight = 14,
        attack = "shot",
        range = 9.5,
        windup = 0.72,
        cooldown = 2.45,
        shotSpeed = 7.2,
        minRoom = 1,
        mustKill = true
    },
    mothshade = {
        key = "mothshade",
        name = "Mothshade",
        sprite = 18007,
        size = 1.1,
        hp = 740,
        baseDef = 70,
        damage = 16,
        souls = 44,
        move = "fly",
        speed = 1.8,
        chase = 3.2,
        sight = 15,
        attack = "shot",
        range = 6.5,
        windup = 0.68,
        cooldown = 2.65,
        shotSpeed = 9.5,
        minRoom = 2,
        mustKill = true
    },
    lantern_sporeling = {
        key = "lantern_sporeling",
        name = "Lantern Sporeling",
        sprite = 18011,
        size = 1.1,
        hp = 860,
        baseDef = 80,
        damage = 16,
        souls = 46,
        move = "kite",
        speed = 1.3,
        chase = 2.7,
        sight = 15,
        attack = "arc",
        range = 11,
        windup = 0.75,
        cooldown = 2.55,
        shotSpeed = 8.6,
        minRoom = 2,
        mustKill = true
    },
    basalt_sentinel = {
        key = "basalt_sentinel",
        name = "Basalt Sentinel",
        sprite = 18103,
        size = 1.48,
        hp = 1160,
        baseDef = 110,
        damage = 18,
        souls = 52,
        move = "walk",
        speed = 1.25,
        chase = 2.65,
        sight = 16,
        attack = "shot",
        range = 9,
        windup = 0.85,
        cooldown = 2.65,
        shotSpeed = 8.6,
        minRoom = 2,
        mustKill = true
    },
    mirrorling = {
        key = "mirrorling",
        name = "Mirrorling",
        sprite = 18106,
        size = 1.45,
        hp = 890,
        baseDef = 75,
        damage = 16,
        souls = 50,
        move = "fly",
        speed = 1.55,
        chase = 3,
        sight = 16,
        attack = "shot",
        range = 11,
        windup = 0.74,
        cooldown = 2.55,
        shotSpeed = 9.2,
        minRoom = 2,
        mustKill = true
    },
    tempest_harpy = {
        key = "tempest_harpy",
        name = "Tempest Harpy",
        sprite = 18104,
        size = 1.45,
        hp = 940,
        baseDef = 85,
        damage = 17,
        souls = 52,
        move = "fly",
        speed = 1.85,
        chase = 3.45,
        sight = 16,
        attack = "dive",
        range = 9.5,
        windup = 0.74,
        cooldown = 2.65,
        shotSpeed = 13,
        minRoom = 2,
        mustKill = true
    },
    chest = {
        key = "chest",
        name = "Chest",
        itemSprite = 14736,
        size = 1,
        hp = 1,
        baseDef = 0,
        damage = 0,
        souls = 55,
        move = "static",
        speed = 0,
        chase = 0,
        sight = 0,
        attack = "none",
        range = 0,
        windup = 0,
        cooldown = 0,
        minRoom = 1,
        mustKill = false,
        noPrismDrop = true
    },
    vault_chest = {
        key = "vault_chest",
        name = "Golden Vault Chest",
        itemSprite = 14740,
        size = 1.15,
        hp = 1,
        baseDef = 0,
        damage = 0,
        souls = 70,
        move = "static",
        speed = 0,
        chase = 0,
        sight = 0,
        attack = "none",
        range = 0,
        windup = 0,
        cooldown = 0,
        minRoom = 1,
        mustKill = true,
        noPrismDrop = true
    },
    mimic = {
        key = "mimic",
        name = "Mimic",
        sprite = 18409,
        size = 1.18,
        hp = 1180,
        baseDef = 95,
        damage = 22,
        souls = 125,
        move = "hop",
        speed = 1.85,
        chase = 3.6,
        sight = 15,
        attack = "melee",
        range = 1.5,
        windup = 0.42,
        cooldown = 1.2,
        minRoom = 1,
        mustKill = false
    },
    frost_golem = {
        key = "frost_golem",
        name = "Frost Golem",
        sprite = 18410,
        size = 2.8,
        hp = 24000,
        baseDef = 200,
        damage = 28,
        souls = 360,
        move = "walk",
        speed = 1.25,
        chase = 2.4,
        sight = 22,
        attack = "slam",
        range = 2.9,
        windup = 0.7,
        cooldown = 1.8,
        shotSpeed = 7.6,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Ice"
    },
    cinder_archon = {
        key = "cinder_archon",
        name = "Cinder Archon",
        sprite = 18411,
        size = 2.65,
        hp = 21500,
        baseDef = 190,
        damage = 27,
        souls = 380,
        move = "fly",
        speed = 2.1,
        chase = 3.3,
        sight = 22,
        attack = "pyro",
        range = 11.5,
        windup = 0.7,
        cooldown = 1.9,
        shotSpeed = 8.8,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Fire"
    },
    volt_weaver = {
        key = "volt_weaver",
        name = "Voltweaver Sovereign",
        sprite = 18412,
        size = 2.7,
        hp = 22500,
        baseDef = 195,
        damage = 27,
        souls = 400,
        move = "fly",
        speed = 2.2,
        chase = 3.4,
        sight = 22,
        attack = "volt",
        range = 11.5,
        windup = 0.68,
        cooldown = 1.85,
        shotSpeed = 9.2,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Lightning"
    },
    briar_warden = {
        key = "briar_warden",
        name = "Glacial Briar Warden",
        sprite = 18413,
        size = 2.85,
        hp = 25000,
        baseDef = 205,
        damage = 28,
        souls = 400,
        move = "walk",
        speed = 1.35,
        chase = 2.55,
        sight = 22,
        attack = "briar",
        range = 3.2,
        windup = 0.72,
        cooldown = 1.85,
        shotSpeed = 8,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Ice"
    },
    clockwork_arbiter = {
        key = "clockwork_arbiter",
        name = "Clockwork Arbiter",
        sprite = 18203,
        size = 2.8,
        hp = 24000,
        baseDef = 200,
        damage = 27,
        souls = 400,
        move = "walk",
        speed = 1.35,
        chase = 2.5,
        sight = 22,
        attack = "shot",
        range = 12,
        windup = 0.85,
        cooldown = 2.05,
        shotSpeed = 8.5,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Earth"
    },
    tidecaller = {
        key = "tidecaller",
        name = "Tidecaller Siren",
        sprite = 18206,
        size = 2.7,
        hp = 22000,
        baseDef = 190,
        damage = 26,
        souls = 400,
        move = "fly",
        speed = 2,
        chase = 3.25,
        sight = 22,
        attack = "shot",
        range = 12,
        windup = 0.8,
        cooldown = 2,
        shotSpeed = 9,
        minRoom = 3,
        mustKill = true,
        boss = true,
        element = "Water"
    }
});
u2.POOL = table.freeze({ "gloop", "bramble_viper", "rust_squire", "gazer", "lantern_wisp", "bone_archer", "chaos_imp", "gloom_beetle", "rime_jelly", "mothshade", "lantern_sporeling" });
u2.ELITE_POOL = table.freeze({ "basalt_sentinel", "mirrorling", "tempest_harpy" });
u2.BOSSES = table.freeze({ "frost_golem", "cinder_archon", "volt_weaver", "briar_warden", "clockwork_arbiter", "tidecaller" });
u2.MIMIC_CHANCE = 0.25;
u2.BOSS_VOLLEY = 4.2;
u2.SHOT_LIFE = 3.5;
u2.BOSS_THEMES = table.freeze({
    frost_golem = table.freeze({
        key = "frost_golem",
        name = "Frost Golem",
        title = "Glacial Colossus",
        element = "Ice",
        secondaryElement = nil,
        shieldHint = "ICE SHIELD · Break: Fire / Lightning / Earth",
        weakElements = table.freeze({ "Fire", "Lightning", "Earth" }),
        shellColor = Color3.fromRGB(16, 50, 74),
        barColor = Color3.fromRGB(29, 107, 148),
        accentColor = Color3.fromRGB(118, 224, 255),
        fxColor = Color3.fromRGB(118, 224, 255),
        phasePillBg = Color3.fromRGB(118, 224, 255),
        phasePillInk = Color3.fromRGB(9, 31, 42),
        titleColor = Color3.fromRGB(154, 232, 255)
    }),
    cinder_archon = table.freeze({
        key = "cinder_archon",
        name = "Cinder Archon",
        title = "Solar Tyrant",
        element = "Fire",
        secondaryElement = nil,
        shieldHint = "FIRE SHIELD · Break: Water / Ice / Lightning",
        weakElements = table.freeze({ "Water", "Ice", "Lightning" }),
        shellColor = Color3.fromRGB(58, 26, 20),
        barColor = Color3.fromRGB(168, 50, 34),
        accentColor = Color3.fromRGB(255, 148, 82),
        fxColor = Color3.fromRGB(255, 122, 56),
        phasePillBg = Color3.fromRGB(255, 148, 82),
        phasePillInk = Color3.fromRGB(22, 12, 40),
        titleColor = Color3.fromRGB(255, 176, 136)
    }),
    volt_weaver = table.freeze({
        key = "volt_weaver",
        name = "Voltweaver Sovereign",
        title = "Storm Matriarch",
        element = "Lightning",
        secondaryElement = "Quantum",
        shieldHint = "LIGHTNING SHIELD · Break: Fire / Nature / Ice",
        weakElements = table.freeze({ "Nature", "Fire", "Ice" }),
        shellColor = Color3.fromRGB(40, 22, 66),
        barColor = Color3.fromRGB(107, 52, 184),
        accentColor = Color3.fromRGB(198, 140, 255),
        fxColor = Color3.fromRGB(178, 108, 255),
        phasePillBg = Color3.fromRGB(198, 140, 255),
        phasePillInk = Color3.fromRGB(22, 12, 40),
        titleColor = Color3.fromRGB(218, 176, 255)
    }),
    briar_warden = table.freeze({
        key = "briar_warden",
        name = "Glacial Briar Warden",
        title = "Thornbound Ancient",
        element = "Ice",
        secondaryElement = "Nature",
        shieldHint = "ICE / NATURE SHIELD · Break: Fire / Lightning",
        weakElements = table.freeze({ "Fire", "Lightning", "Earth" }),
        shellColor = Color3.fromRGB(18, 54, 44),
        barColor = Color3.fromRGB(30, 122, 74),
        accentColor = Color3.fromRGB(108, 232, 196),
        fxColor = Color3.fromRGB(84, 212, 92),
        phasePillBg = Color3.fromRGB(108, 232, 196),
        phasePillInk = Color3.fromRGB(9, 31, 42),
        titleColor = Color3.fromRGB(148, 240, 180)
    }),
    clockwork_arbiter = table.freeze({
        key = "clockwork_arbiter",
        name = "Clockwork Arbiter",
        title = "Keeper of the Last Hour",
        element = "Earth",
        secondaryElement = nil,
        shieldHint = "EARTH SHIELD · Water / Nature / Ice",
        weakElements = table.freeze({ "Water", "Nature", "Ice" }),
        shellColor = Color3.fromRGB(55, 34, 15),
        barColor = Color3.fromRGB(144, 81, 13),
        accentColor = Color3.fromRGB(255, 201, 92),
        fxColor = Color3.fromRGB(255, 180, 56),
        phasePillBg = Color3.fromRGB(255, 201, 92),
        phasePillInk = Color3.fromRGB(46, 23, 10),
        titleColor = Color3.fromRGB(255, 227, 148)
    }),
    tidecaller = table.freeze({
        key = "tidecaller",
        name = "Tidecaller Siren",
        title = "Voice of the Undertow",
        element = "Water",
        secondaryElement = nil,
        shieldHint = "WATER SHIELD · Nature / Lightning / Ice",
        weakElements = table.freeze({ "Nature", "Lightning", "Ice" }),
        shellColor = Color3.fromRGB(12, 40, 57),
        barColor = Color3.fromRGB(9, 101, 114),
        accentColor = Color3.fromRGB(79, 233, 217),
        fxColor = Color3.fromRGB(72, 226, 255),
        phasePillBg = Color3.fromRGB(79, 233, 217),
        phasePillInk = Color3.fromRGB(7, 35, 43),
        titleColor = Color3.fromRGB(146, 248, 235)
    })
});

function u2.IsBossWeakTo(p122, p123) -- Line: 1413
    -- upvalues: u2 (copy)
    if typeof(p122) ~= "string" or typeof(p123) ~= "string" then
        return false;
    end;

    local v124 = u2.BOSS_THEMES[p122];

    if not (v124 and v124.weakElements) then
        return false;
    end;

    for _, v in ipairs(v124.weakElements) do
        if v == p123 then
            return true;
        end;
    end;

    return false;
end;

u2.LEYLINES = table.freeze({
    table.freeze({
        key = "frozen_gale",
        name = "Frozen Gale",
        element = "Ice",
        shortDesc = "+25% Melt & Shatter DMG",
        breakBonus = 0,
        bonusReactions = table.freeze({
            Melt = 0.25,
            Shatter = 0.25
        })
    }),
    table.freeze({
        key = "verdant_surge",
        name = "Verdant Surge",
        element = "Nature",
        shortDesc = "+35% Bloom, Hyperbloom & Burgeon DMG",
        breakBonus = 0,
        bonusReactions = table.freeze({
            Bloom = 0.35,
            Hyperbloom = 0.35,
            Burgeon = 0.35
        })
    }),
    table.freeze({
        key = "storm_conduit",
        name = "Storm Conduit",
        element = "Lightning",
        shortDesc = "+30% Overload & Electro-Charged DMG",
        breakBonus = 0,
        bonusReactions = table.freeze({
            Overload = 0.3,
            ElectroCharged = 0.3
        })
    }),
    table.freeze({
        key = "quantum_rift",
        name = "Quantum Rift",
        element = "Quantum",
        shortDesc = "+30% Quantum Collapse DMG & +15% Break",
        breakBonus = 0.15,
        bonusReactions = table.freeze({
            QuantumCollapse = 0.3
        })
    }),
    table.freeze({
        key = "ember_crucible",
        name = "Ember Crucible",
        element = "Fire",
        shortDesc = "+25% Vaporize & Burning DMG",
        breakBonus = 0,
        bonusReactions = table.freeze({
            Vaporize = 0.25,
            Burning = 0.25
        })
    })
});
local u125 = {};

for _, v in ipairs(u2.LEYLINES) do
    u125[v.key] = v;
end;

function u2.LeylineByKey(p126) -- Line: 1481
    -- upvalues: u125 (copy)
    if typeof(p126) == "string" then
        return u125[p126];
    end;

    return nil;
end;

u2.EVENT_CHANCE = 0.45;
u2.EVENTS = table.freeze({
    vault = table.freeze({
        key = "vault",
        name = "Golden Vault",
        duration = 18,
        chests = 6,
        minSmashed = 4,
        bonusRolls = 1,
        desc = "Smash 4+ Golden Chests within 18s for massive Souls & +1 Bonus Loot Roll!"
    }),
    shrine = table.freeze({
        key = "shrine",
        name = "The Cursed Shrine",
        lobbySeconds = 35,
        choices = table.freeze({
            {
                key = "blood",
                title = "Blood Pact",
                sub = "Sacrifice 30% Max HP",
                reward = "+45% Damage & +180 Souls",
                accent = Color3.fromRGB(244, 92, 92)
            },
            {
                key = "gamble",
                title = "Fools\' Gold",
                sub = "Spend up to 150 Souls (65% Luck)",
                reward = "+1 Bonus Roll & +25% DMG (or -35% HP)",
                accent = Color3.fromRGB(255, 198, 92)
            },
            {
                key = "sanctuary",
                title = "Sanctuary Vow",
                sub = "Safe Blessing",
                reward = "+1 Extra Life, Full Heal & +120 Souls",
                accent = Color3.fromRGB(84, 204, 140)
            }
        })
    }),
    ambush = table.freeze({
        key = "ambush",
        name = "Inferno Ambush",
        soulsMult = 2,
        bonusRolls = 1,
        desc = "Defeat 3 guaranteed Elites for 2x Souls & +1 Bonus Loot Roll!"
    }),
    altar = table.freeze({
        key = "altar",
        name = "Elemental Resonance Conduit",
        desc = "Hit the Conduit with 2 different elements to blast all foes and earn a bonus Curio!"
    })
});
u2.CURIOS = table.freeze({
    table.freeze({
        id = "curio_melt_prism",
        name = "Prism of Thaw",
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "rare",
        iconIdx = 0,
        desc = "+35% Melt & Vaporize DMG",
        stats = table.freeze({
            reactionMults = table.freeze({
                Melt = 0.35,
                Vaporize = 0.35
            })
        })
    }),
    table.freeze({
        id = "curio_shatter_mallet",
        name = "Glacier Breaker",
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "rare",
        iconIdx = 1,
        desc = "+45% Shatter DMG on Frozen foes & +25% Crit DMG",
        stats = table.freeze({
            critDmgBonus = 25,
            reactionMults = table.freeze({
                Shatter = 0.45
            })
        })
    }),
    table.freeze({
        id = "curio_cryo_capacitor",
        name = "Zero-Point Core",
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "epic",
        iconIdx = 2,
        desc = "Freeze +1.0s; Cryo/Superconduct shred +35% Boss Shields",
        stats = table.freeze({
            freezeExtra = 1,
            cryoShieldShred = 0.35,
            bossShieldShred = 0.35
        })
    }),
    table.freeze({
        id = "curio_solar_lens",
        name = "Radiant Focusing Lens",
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "epic",
        iconIdx = 3,
        desc = "Every 3rd Reaction crits with +40% Reaction Crit DMG",
        stats = table.freeze({
            every3rdReactionCrit = true,
            reactionCritDmg = 40
        })
    }),
    table.freeze({
        id = "curio_eclipse_crown",
        name = "Crown of Divergence",
        path = "amplify",
        pathLabel = "AMPLIFY",
        rarity = "mythic",
        iconIdx = 4,
        desc = "All 15 Reactions deal +45% DMG & +20 Toughness shred",
        stats = table.freeze({
            allReactionMult = 0.45,
            toughnessBonus = 20
        })
    }),
    table.freeze({
        id = "curio_bloom_seed",
        name = "Luminous Spore Sac",
        path = "bloom",
        pathLabel = "BLOOM",
        rarity = "common",
        iconIdx = 5,
        desc = "+35% Hyperbloom, Burgeon & Bloom Rupture DMG; Max Cores +1",
        stats = table.freeze({
            maxBloomCoresBonus = 1,
            reactionMults = table.freeze({
                Bloom = 0.35,
                Hyperbloom = 0.35,
                Burgeon = 0.35
            })
        })
    }),
    table.freeze({
        id = "curio_ember_vine",
        name = "Wildfire Tendril",
        path = "bloom",
        pathLabel = "BLOOM",
        rarity = "rare",
        iconIdx = 6,
        desc = "Burning & Burgeon +40% DMG & heal 3% HP on trigger",
        stats = table.freeze({
            burnBurgeonHealPct = 0.03,
            reactionMults = table.freeze({
                Burning = 0.4,
                Burgeon = 0.4
            })
        })
    }),
    table.freeze({
        id = "curio_verdant_catalyst",
        name = "Emerald Dewdrop",
        path = "bloom",
        pathLabel = "BLOOM",
        rarity = "rare",
        iconIdx = 7,
        desc = "Nature/Water hits grant +18% ATK for 6s (stacks x2)",
        stats = table.freeze({
            natureWaterAtkPct = 0.18,
            natureWaterAtkDur = 6,
            natureWaterAtkMaxStacks = 2
        })
    }),
    table.freeze({
        id = "curio_abyssal_lotus",
        name = "Abyssal Lotus",
        path = "bloom",
        pathLabel = "BLOOM",
        rarity = "mythic",
        iconIdx = 8,
        desc = "Bloom spawns 2 Cores at once & Hyperbloom pierces +25% Carapace",
        stats = table.freeze({
            bloomExtraCores = 1,
            hyperbloomPierceCarapace = 0.25
        })
    }),
    table.freeze({
        id = "curio_arc_coil",
        name = "Tesla Conduit",
        path = "storm",
        pathLabel = "STORM",
        rarity = "common",
        iconIdx = 9,
        desc = "Overload & Electro-Charged +35% DMG; chains +1 target",
        stats = table.freeze({
            extraChainTargets = 1,
            reactionMults = table.freeze({
                Overload = 0.35,
                ElectroCharged = 0.35
            })
        })
    }),
    table.freeze({
        id = "curio_quantum_lens",
        name = "Event Horizon Shard",
        path = "storm",
        pathLabel = "STORM",
        rarity = "rare",
        iconIdx = 10,
        desc = "Quantum Collapse +2 stacks per trigger & +35% burst DMG",
        stats = table.freeze({
            quantumExtraStacks = 2,
            reactionMults = table.freeze({
                QuantumCollapse = 0.35
            })
        })
    }),
    table.freeze({
        id = "curio_gale_feather",
        name = "Tempest Plume",
        path = "storm",
        pathLabel = "STORM",
        rarity = "common",
        iconIdx = 11,
        desc = "Swirl +2.0t radius, +40% DMG & Dash CD -20%",
        stats = table.freeze({
            swirlRadiusBonus = 2,
            dashCdMult = 0.8,
            reactionMults = table.freeze({
                Swirl = 0.4
            })
        })
    }),
    table.freeze({
        id = "curio_overload_fuse",
        name = "Volatile Catalyst",
        path = "storm",
        pathLabel = "STORM",
        rarity = "epic",
        iconIdx = 12,
        desc = "Overload strips +40% Boss Shield & shaves 1.0s off [R] CD",
        stats = table.freeze({
            overloadShieldShred = 0.4,
            overloadSpecialCdShave = 1
        })
    }),
    table.freeze({
        id = "curio_void_singularity",
        name = "Singularity Heart",
        path = "storm",
        pathLabel = "STORM",
        rarity = "mythic",
        iconIdx = 13,
        desc = "Any Reaction fires a homing Quantum shard & +15 Pet Charge",
        stats = table.freeze({
            reactionHomingQuantum = true,
            reactionPetCharge = 15
        })
    }),
    table.freeze({
        id = "curio_pet_bell",
        name = "Starlight Whistle",
        path = "pet",
        pathLabel = "PET ASSIST",
        rarity = "common",
        iconIdx = 14,
        desc = "Battle Pet Assist fires 35% faster & deals +25% DMG",
        stats = table.freeze({
            petAssistCdMult = 0.65,
            petAssistDmgMult = 0.25
        })
    }),
    table.freeze({
        id = "curio_pet_halo",
        name = "Twin-Soul Collar",
        path = "pet",
        pathLabel = "PET ASSIST",
        rarity = "epic",
        iconIdx = 15,
        desc = "Pet Assist hits 2 nearby foes & [T] Pet Burst +50% DMG",
        stats = table.freeze({
            petAssistExtraTargets = 1,
            petBurstDmgMult = 0.5
        })
    }),
    table.freeze({
        id = "curio_crystal_aegis",
        name = "Geode Bulwark",
        path = "pet",
        pathLabel = "PET ASSIST",
        rarity = "common",
        iconIdx = 16,
        desc = "Crystallize Shields +40% stronger; +20% DMG while shielded",
        stats = table.freeze({
            crystallizeShieldMult = 0.4,
            shieldedDmgMult = 0.2
        })
    }),
    table.freeze({
        id = "curio_soul_siphon",
        name = "Astral Siphon",
        path = "pet",
        pathLabel = "PET ASSIST",
        rarity = "rare",
        iconIdx = 17,
        desc = "Reactions restore 4% HP (3s ICD) & grant +8 bonus Souls",
        stats = table.freeze({
            reactionHealPct = 0.04,
            reactionHealIcd = 3,
            reactionBonusSouls = 8
        })
    })
});
local u127 = {};

for _, v in ipairs(u2.CURIOS) do
    u127[v.id] = v;
end;

local u128 = {
    common = 45,
    rare = 32,
    epic = 16,
    mythic = 7
};

function u2.CurioById(p129) -- Line: 1675
    -- upvalues: u127 (copy)
    if typeof(p129) == "string" then
        return u127[p129];
    end;

    return nil;
end;

function u2.RollCurios(p130: any, p131: number?) -- Line: 1680
    -- upvalues: u2 (copy), u128 (copy)
    local v132 = {};

    if typeof(p130) == "table" then
        for i, v in pairs(p130) do
            if typeof(i) == "string" and v then
                v132[i] = true;
            elseif typeof(v) == "string" then
                v132[v] = true;
            end;
        end;
    end;

    local v133 = {};

    for _, v in ipairs(u2.CURIOS) do
        if not v132[v.id] then
            table.insert(v133, v);
        end;
    end;

    local math_floor_ret = math.floor(p131 or 3);
    local v134 = {};

    for i = 1, math.max(0, math_floor_ret) do
        if #v133 == 0 then
            break;
        end;

        local _ = i;
        local v135 = 0;

        for _, v in ipairs(v133) do
            v135 = v135 + (u128[v.rarity] or 20);
        end;

        local v136 = math.random() * v135;
        local v137 = 0;
        local v138 = 1;

        for i2, v in ipairs(v133) do
            v137 = v137 + (u128[v.rarity] or 20);

            if v136 <= v137 then
                v138 = i2;
                break;
            end;
        end;

        table.insert(v134, v133[v138]);
        table.remove(v133, v138);
    end;

    return v134;
end;

local table_freeze_ret = table.freeze({});
local Color3_fromRGB_ret = Color3.fromRGB(22, 12, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);

local function makeResonance(p139: table) -- Line: 1751
    -- upvalues: Color3_fromRGB_ret (copy), table_freeze_ret (copy)
    return table.freeze({
        key = p139.key,
        name = p139.name,
        shortBonus = p139.shortBonus,
        desc = p139.desc,
        color = p139.color,
        ink = p139.ink or Color3_fromRGB_ret,
        reactionMults = p139.reactionMults or table_freeze_ret,
        dmgPct = p139.dmgPct or 0,
        critPct = p139.critPct or 0,
        cdmgPct = p139.cdmgPct or 0,
        hpPct = p139.hpPct or 0,
        breakPct = p139.breakPct or 0,
        shieldPct = p139.shieldPct or 0,
        shieldShredPct = p139.shieldShredPct or 0,
        petCdMult = p139.petCdMult or 1,
        extraBloomCores = p139.extraBloomCores or 0,
        extraChain = p139.extraChain or 0,
        swirlRadius = p139.swirlRadius or 0,
        dashCdMult = p139.dashCdMult or 1,
        freezeExtra = p139.freezeExtra or 0,
        superconductExtra = p139.superconductExtra or 0,
        bossDmgPct = p139.bossDmgPct or 0
    });
end;

local table_freeze_ret2 = table.freeze({
    pure_harmonic = makeResonance({
        key = "pure_harmonic",
        name = "Pure Harmonic",
        shortBonus = "HARMONIC +18%",
        desc = "+18% DMG, +15% Break, Pet CD -0.6s",
        dmgPct = 0.18,
        breakPct = 0.15,
        petCdMult = 0.86,
        color = Color3.fromRGB(255, 208, 110),
        ink = Color3_fromRGB_ret
    }),
    thermal_melt = makeResonance({
        key = "thermal_melt",
        name = "Thermal Melt",
        shortBonus = "MELT +30%",
        desc = "+30% Melt DMG & +15% Crit DMG",
        cdmgPct = 15,
        color = Color3.fromRGB(255, 162, 91),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Melt = 0.3
        })
    }),
    scalding_steam = makeResonance({
        key = "scalding_steam",
        name = "Scalding Steam",
        shortBonus = "VAPOR +28%",
        desc = "+28% Vaporize DMG & +12% Max HP",
        hpPct = 0.12,
        color = Color3.fromRGB(255, 192, 106),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Vaporize = 0.28
        })
    }),
    verdant_bloom = makeResonance({
        key = "verdant_bloom",
        name = "Verdant Bloom",
        shortBonus = "BLOOM +35%",
        desc = "+35% Bloom, Hyperbloom & Burgeon DMG; +1 Bloom Core",
        extraBloomCores = 1,
        color = Color3.fromRGB(108, 232, 196),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Bloom = 0.35,
            Hyperbloom = 0.35,
            Burgeon = 0.35
        })
    }),
    aggravate_storm = makeResonance({
        key = "aggravate_storm",
        name = "Aggravate Storm",
        shortBonus = "HYPER +25%",
        desc = "+25% Quicken & Hyperbloom DMG & +10% Crit",
        critPct = 10,
        color = Color3.fromRGB(184, 255, 110),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Quicken = 0.25,
            Hyperbloom = 0.25
        })
    }),
    detonation_surge = makeResonance({
        key = "detonation_surge",
        name = "Detonation Surge",
        shortBonus = "OVERLOAD +30%",
        desc = "+30% Overload DMG & +20% Boss Shield Shred",
        shieldShredPct = 0.2,
        color = Color3.fromRGB(255, 148, 178),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Overload = 0.3
        })
    }),
    permafrost_lock = makeResonance({
        key = "permafrost_lock",
        name = "Permafrost Lock",
        shortBonus = "FREEZE +0.8s",
        desc = "Freeze +0.8s, +30% Shatter & Superconduct DMG",
        freezeExtra = 0.8,
        color = Color3.fromRGB(118, 224, 255),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Shatter = 0.3,
            Superconduct = 0.3
        })
    }),
    cryo_volt_breach = makeResonance({
        key = "cryo_volt_breach",
        name = "Cryo-Volt Breach",
        shortBonus = "BREACH +15%",
        desc = "Superconduct +10% vuln & +15% Boss DMG",
        superconductExtra = 0.1,
        bossDmgPct = 0.15,
        color = Color3.fromRGB(154, 212, 255),
        ink = Color3_fromRGB_ret
    }),
    wildfire_bloom = makeResonance({
        key = "wildfire_bloom",
        name = "Wildfire Bloom",
        shortBonus = "BURN +35%",
        desc = "+35% Burning & Burgeon DMG & +10% Boss DMG",
        bossDmgPct = 0.1,
        color = Color3.fromRGB(255, 160, 88),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Burning = 0.35,
            Burgeon = 0.35
        })
    }),
    tempest_chain = makeResonance({
        key = "tempest_chain",
        name = "Tempest Chain",
        shortBonus = "ELECTRO +25%",
        desc = "+25% Electro-Charged DMG & +1 Chain",
        extraChain = 1,
        color = Color3.fromRGB(198, 140, 255),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            ElectroCharged = 0.25
        })
    }),
    singularity_collapse = makeResonance({
        key = "singularity_collapse",
        name = "Singularity Collapse",
        shortBonus = "QUANTUM +25%",
        desc = "+25% Quantum Collapse DMG & +18% Shield Shred",
        shieldShredPct = 0.18,
        color = Color3.fromRGB(86, 76, 230),
        ink = Color3_fromRGB_ret2,
        reactionMults = table.freeze({
            QuantumCollapse = 0.25
        })
    }),
    gale_conduit = makeResonance({
        key = "gale_conduit",
        name = "Gale Conduit",
        shortBonus = "SWIRL +35%",
        desc = "+35% Swirl DMG, +1.5t radius & -15% Dash CD",
        swirlRadius = 1.5,
        dashCdMult = 0.85,
        color = Color3.fromRGB(112, 245, 200),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Swirl = 0.35
        })
    }),
    aegis_bastion = makeResonance({
        key = "aegis_bastion",
        name = "Aegis Bastion",
        shortBonus = "AEGIS +30%",
        desc = "+30% Crystallize Shield & +30% Shatter DMG",
        shieldPct = 0.3,
        color = Color3.fromRGB(248, 212, 122),
        ink = Color3_fromRGB_ret,
        reactionMults = table.freeze({
            Shatter = 0.3
        })
    }),
    prism_catalyst = makeResonance({
        key = "prism_catalyst",
        name = "Prism Catalyst",
        shortBonus = "PRISM +15%",
        desc = "+15% DMG, +15% Break & +15% Shield Shred",
        dmgPct = 0.15,
        breakPct = 0.15,
        shieldShredPct = 0.15,
        color = Color3.fromRGB(154, 208, 230),
        ink = Color3_fromRGB_ret
    })
});

function u2.ElementalResonance(p140, u141) -- Line: 1924
    -- upvalues: u2 (copy), table_freeze_ret2 (copy)
    if typeof(u141) ~= "string" or u141 == "" then
        return nil;
    end;

    local u142 = (typeof(p140) ~= "string" or p140 == "") and (u2.BLADE_PROFILE.element or "Air") or p140;

    if u142 == u141 then
        return table_freeze_ret2.pure_harmonic;
    end;

    local function isPair(p143: string, p144: string) -- Line: 1932
        -- upvalues: u142 (copy), u141 (copy)
        local v145;

        if u142 == p143 and u141 == p144 then
            v145 = true;
        elseif u142 == p144 then
            v145 = u141 == p143;
        else
            v145 = false;
        end;

        return v145;
    end;

    local v146;

    if u142 == "Fire" and u141 == "Ice" then
        v146 = true;
    elseif u142 == "Ice" then
        v146 = u141 == "Fire";
    else
        v146 = false;
    end;

    if v146 then
        return table_freeze_ret2.thermal_melt;
    end;

    local v147;

    if u142 == "Water" and u141 == "Fire" then
        v147 = true;
    elseif u142 == "Fire" then
        v147 = u141 == "Water";
    else
        v147 = false;
    end;

    if v147 then
        return table_freeze_ret2.scalding_steam;
    end;

    local v148;

    if u142 == "Water" and u141 == "Nature" then
        v148 = true;
    elseif u142 == "Nature" then
        v148 = u141 == "Water";
    else
        v148 = false;
    end;

    if v148 then
        return table_freeze_ret2.verdant_bloom;
    end;

    local v149;

    if u142 == "Nature" and u141 == "Lightning" then
        v149 = true;
    elseif u142 == "Lightning" then
        v149 = u141 == "Nature";
    else
        v149 = false;
    end;

    if v149 then
        return table_freeze_ret2.aggravate_storm;
    end;

    local v150;

    if u142 == "Fire" and u141 == "Lightning" then
        v150 = true;
    elseif u142 == "Lightning" then
        v150 = u141 == "Fire";
    else
        v150 = false;
    end;

    if v150 then
        return table_freeze_ret2.detonation_surge;
    end;

    local v151;

    if u142 == "Water" and u141 == "Ice" then
        v151 = true;
    elseif u142 == "Ice" then
        v151 = u141 == "Water";
    else
        v151 = false;
    end;

    if v151 then
        return table_freeze_ret2.permafrost_lock;
    end;

    local v152;

    if u142 == "Ice" and u141 == "Lightning" then
        v152 = true;
    elseif u142 == "Lightning" then
        v152 = u141 == "Ice";
    else
        v152 = false;
    end;

    if v152 then
        return table_freeze_ret2.cryo_volt_breach;
    end;

    local v153;

    if u142 == "Nature" and u141 == "Fire" then
        v153 = true;
    elseif u142 == "Fire" then
        v153 = u141 == "Nature";
    else
        v153 = false;
    end;

    if v153 then
        return table_freeze_ret2.wildfire_bloom;
    end;

    local v154;

    if u142 == "Water" and u141 == "Lightning" then
        v154 = true;
    elseif u142 == "Lightning" then
        v154 = u141 == "Water";
    else
        v154 = false;
    end;

    if v154 then
        return table_freeze_ret2.tempest_chain;
    end;

    if u142 == "Quantum" or u141 == "Quantum" then
        return table_freeze_ret2.singularity_collapse;
    end;

    local v155;

    if u142 == "Air" and u141 == "Earth" then
        v155 = true;
    elseif u142 == "Earth" then
        v155 = u141 == "Air";
    else
        v155 = false;
    end;

    if v155 then
        return table_freeze_ret2.prism_catalyst;
    end;

    if u142 == "Air" or u141 == "Air" then
        return table_freeze_ret2.gale_conduit;
    end;

    if u142 == "Earth" or u141 == "Earth" then
        return table_freeze_ret2.aegis_bastion;
    end;

    return table_freeze_ret2.prism_catalyst;
end;

u2.WEAPON_REACTION_HINTS = table.freeze({
    Fire = "Best Reactions: Ice (Melt 1.85x) · Water (Vaporize) · Lightning (Overload)",
    Water = "Best Reactions: Fire (Vaporize 1.65x) · Nature (Bloom) · Ice (Freeze)",
    Earth = "Best Reactions: Frozen foes (Shatter) · Any Aura (Crystallize Shield)",
    Air = "Best Reactions: Fire / Water / Ice / Lightning (Swirl AoE Spread)",
    Ice = "Best Reactions: Fire (Melt) · Water (Freeze) · Lightning (Superconduct)",
    Lightning = "Best Reactions: Bloom Cores (Hyperbloom) · Fire (Overload) · Nature (Quicken)",
    Nature = "Best Reactions: Water (Bloom Cores) · Lightning (Quicken) · Fire (Burning)",
    Quantum = "Best Reactions: Any Elemental Aura (DEF-ignoring Quantum Collapse)"
});

function u2.WeaponReactionHint(p156) -- Line: 1964
    -- upvalues: u2 (copy)
    if typeof(p156) == "string" and u2.WEAPON_REACTION_HINTS[p156] then
        return u2.WEAPON_REACTION_HINTS[p156];
    end;

    return u2.WEAPON_REACTION_HINTS.Air;
end;

u2.ELITE_AFFIXES = table.freeze({ "swift", "armored", "volatile", "swarm" });
u2.ELITE_HP_MULT = 2.35;
u2.ELITE_DMG_MULT = 1.4;
u2.ELITE_SOULS_MULT = 2.2;
u2.ELITE_ARMOR_HITS = 5;

function u2.PoolForRoom(p157: number) -- Line: 1978
    -- upvalues: u2 (copy)
    local v158 = {};

    for _, v in ipairs(u2.POOL) do
        local v159 = u2.MOBS[v];

        if v159 and v159.minRoom <= p157 then
            table.insert(v158, v);
        end;
    end;

    if #v158 == 0 then
        table.insert(v158, "gloop");
    end;

    return v158;
end;

u2.BUFFS = table.freeze({
    {
        icon = 15034,
        name = "Common Endurance",
        color = "`o",
        price = 30,
        max = 20,
        kind = "hp",
        amount = 50,
        desc = "+50 Max Health",
        temporary = false
    },
    {
        icon = 15036,
        name = "Rare Endurance",
        color = "`c",
        price = 100,
        max = 10,
        kind = "hp",
        amount = 200,
        desc = "+200 Max Health",
        temporary = false
    },
    {
        icon = 15038,
        name = "Epic Endurance",
        color = "`5",
        price = 200,
        max = 5,
        kind = "hp",
        amount = 500,
        desc = "+500 Max Health",
        temporary = false
    },
    {
        icon = 15040,
        name = "Common Strength",
        color = "`o",
        price = 60,
        max = 15,
        kind = "dmg",
        amount = 10,
        desc = "+10 Damage",
        temporary = false
    },
    {
        icon = 15042,
        name = "Rare Strength",
        color = "`c",
        price = 120,
        max = 10,
        kind = "dmg",
        amount = 40,
        desc = "+40 Damage",
        temporary = false
    },
    {
        icon = 15044,
        name = "Epic Strength",
        color = "`5",
        price = 200,
        max = 5,
        kind = "dmg",
        amount = 80,
        desc = "+80 Damage",
        temporary = false
    },
    {
        icon = 15052,
        name = "Common Accuracy",
        color = "`o",
        price = 60,
        max = 10,
        kind = "crit",
        amount = 2,
        desc = "+2% Crit. Chance",
        temporary = false
    },
    {
        icon = 15054,
        name = "Rare Accuracy",
        color = "`c",
        price = 100,
        max = 5,
        kind = "crit",
        amount = 5,
        desc = "+5% Crit. Chance",
        temporary = false
    },
    {
        icon = 15056,
        name = "Epic Accuracy",
        color = "`5",
        price = 200,
        max = 1,
        kind = "crit",
        amount = 50,
        desc = "+50% Crit. Chance",
        temporary = false
    },
    {
        icon = 15046,
        name = "Common True Strike",
        color = "`o",
        price = 60,
        max = 10,
        kind = "critdmg",
        amount = 10,
        desc = "+10% Crit. Damage",
        temporary = false
    },
    {
        icon = 15048,
        name = "Rare True Strike",
        color = "`c",
        price = 100,
        max = 5,
        kind = "critdmg",
        amount = 20,
        desc = "+20% Crit. Damage",
        temporary = false
    },
    {
        icon = 15050,
        name = "Epic True Strike",
        color = "`5",
        price = 200,
        max = 1,
        kind = "critdmg",
        amount = 100,
        desc = "+100% Crit. Damage",
        temporary = false
    },
    {
        icon = 15058,
        name = "Common Health Potion",
        color = "`o",
        price = 15,
        max = 1,
        kind = "heal",
        amount = 50,
        desc = "Heal 50 Health",
        temporary = true
    },
    {
        icon = 15060,
        name = "Rare Health Potion",
        color = "`c",
        price = 30,
        max = 1,
        kind = "heal",
        amount = 200,
        desc = "Heal 200 Health",
        temporary = true
    },
    {
        icon = 15062,
        name = "Epic Health Potion",
        color = "`5",
        price = 60,
        max = 1,
        kind = "heal",
        amount = 500,
        desc = "Heal 500 Health",
        temporary = true
    },
    {
        icon = 15030,
        name = "Rare Iron Shell",
        color = "`c",
        price = 80,
        max = 8,
        kind = "def",
        amount = 20,
        desc = "+20 Defense",
        temporary = false
    },
    {
        icon = 15068,
        name = "Epic Aegis Ward",
        color = "`5",
        price = 180,
        max = 4,
        kind = "def",
        amount = 50,
        desc = "+50 Defense",
        temporary = false
    },
    {
        icon = 15028,
        name = "Rare Carapace Breaker",
        color = "`c",
        price = 110,
        max = 4,
        kind = "break",
        amount = 25,
        desc = "+25% Break Efficiency",
        temporary = false
    },
    {
        icon = 15026,
        name = "Extra Life",
        color = "`2",
        price = 500,
        max = 1,
        kind = "life",
        amount = 1,
        desc = "+1 Life",
        temporary = false
    }
});
u2.SHOP_OFFERS = 3;
u2.REROLL_PRICE = 20;

function u2.Buff(p160: number) -- Line: 2016
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.BUFFS) do
        if v.icon == p160 then
            return v;
        end;
    end;

    return nil;
end;

u2.SCORE_MAX = 2500;
u2.SCORE_STEP = 500;

function u2.Score(p161: number, p162: number, p163: number, p164: number) -- Line: 2027
    return math.floor(p161 * 240 + p162 * 0.14 + p163 * 0.45 - p164 * 200);
end;

u2.REWARD_POOLS = table.freeze({
    table.freeze({
        tier = 1,
        name = "Tier I · Delver\'s Cache",
        sources = "Standard: Glimmer  ·  Chill: Diff I-II",
        baseLunarium = 2,
        accent = Color3.fromRGB(142, 214, 184),
        entries = table.freeze({
            {
                kind = "gems",
                id = 112,
                min = 500,
                max = 1000,
                weight = 32,
                rarity = "common",
                name = "Gems"
            },
            {
                kind = "lunarium",
                id = 0,
                min = 4,
                max = 8,
                weight = 16,
                rarity = "uncommon",
                name = "Lunarium"
            },
            {
                kind = "item",
                id = 242,
                min = 1,
                max = 1,
                weight = 16,
                rarity = "uncommon",
                noScale = true,
                name = "World Lock"
            },
            {
                kind = "item",
                id = 1486,
                min = 1,
                max = 2,
                weight = 26,
                rarity = "uncommon",
                noScale = true,
                name = "Growtoken"
            },
            {
                kind = "item",
                id = 1778,
                min = 3,
                max = 6,
                weight = 30,
                rarity = "uncommon",
                name = "Deluxe Grow Spray"
            },
            {
                kind = "item",
                id = 228,
                min = 8,
                max = 15,
                weight = 28,
                rarity = "common",
                name = "Grow Spray Fertilizer"
            },
            {
                kind = "item",
                id = 4584,
                min = 15,
                max = 30,
                weight = 28,
                rarity = "common",
                name = "Pepper Tree"
            },
            {
                kind = "item",
                id = 5666,
                min = 10,
                max = 20,
                weight = 24,
                rarity = "uncommon",
                name = "Laser Grid"
            },
            {
                kind = "item",
                id = 14736,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Bronze Chest"
            },
            {
                kind = "item",
                id = 1680,
                min = 1,
                max = 1,
                weight = 2,
                rarity = "rare",
                noScale = true,
                name = "Super Fireworks"
            },
            {
                kind = "item",
                id = 1602,
                min = 1,
                max = 1,
                weight = 0.35,
                rarity = "mythic",
                noScale = true,
                name = "Mint Julep"
            },
            {
                kind = "item",
                id = 5202,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Soul Stone"
            },
            {
                kind = "item",
                id = 1458,
                min = 1,
                max = 1,
                weight = 0.25,
                rarity = "mythic",
                noScale = true,
                name = "Golden Heart Crystal"
            },
            {
                kind = "item",
                id = 1052,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Transmog Crystal"
            }
        })
    }),
    table.freeze({
        tier = 2,
        name = "Tier II · Relic Vault",
        sources = "Standard: Ember & Flare  ·  Chill: Diff III-IV",
        baseLunarium = 4,
        accent = Color3.fromRGB(246, 190, 98),
        entries = table.freeze({
            {
                kind = "gems",
                id = 112,
                min = 900,
                max = 1800,
                weight = 28,
                rarity = "common",
                name = "Gems"
            },
            {
                kind = "lunarium",
                id = 0,
                min = 6,
                max = 12,
                weight = 16,
                rarity = "uncommon",
                name = "Lunarium"
            },
            {
                kind = "item",
                id = 242,
                min = 1,
                max = 2,
                weight = 20,
                rarity = "uncommon",
                noScale = true,
                name = "World Lock"
            },
            {
                kind = "item",
                id = 1486,
                min = 2,
                max = 3,
                weight = 28,
                rarity = "uncommon",
                noScale = true,
                name = "Growtoken"
            },
            {
                kind = "item",
                id = 1778,
                min = 6,
                max = 12,
                weight = 28,
                rarity = "uncommon",
                name = "Deluxe Grow Spray"
            },
            {
                kind = "item",
                id = 1062,
                min = 2,
                max = 4,
                weight = 22,
                rarity = "uncommon",
                name = "Ultra Grow Spray"
            },
            {
                kind = "item",
                id = 5666,
                min = 20,
                max = 35,
                weight = 22,
                rarity = "common",
                name = "Laser Grid"
            },
            {
                kind = "item",
                id = 340,
                min = 10,
                max = 20,
                weight = 22,
                rarity = "uncommon",
                name = "Chandelier"
            },
            {
                kind = "item",
                id = 3838,
                min = 10,
                max = 20,
                weight = 20,
                rarity = "uncommon",
                name = "Sorcerer Stone"
            },
            {
                kind = "item",
                id = 14738,
                min = 1,
                max = 1,
                weight = 14,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Silver Chest"
            },
            {
                kind = "item",
                id = 15070,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Dungeon Horns"
            },
            {
                kind = "item",
                id = 1614,
                min = 1,
                max = 1,
                weight = 0.3,
                rarity = "mythic",
                noScale = true,
                name = "Growie Award"
            },
            {
                kind = "item",
                id = 394,
                min = 1,
                max = 1,
                weight = 0.3,
                rarity = "mythic",
                noScale = true,
                name = "Ultra Trophy 3000"
            },
            {
                kind = "item",
                id = 1458,
                min = 1,
                max = 1,
                weight = 0.25,
                rarity = "mythic",
                noScale = true,
                name = "Golden Heart Crystal"
            },
            {
                kind = "item",
                id = 2002,
                min = 1,
                max = 1,
                weight = 0.3,
                rarity = "mythic",
                noScale = true,
                name = "Golden Apple"
            },
            {
                kind = "item",
                id = 1576,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Fiesta Dragon"
            },
            {
                kind = "item",
                id = 1206,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Devil Wings"
            },
            {
                kind = "item",
                id = 1574,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Parrot Wings"
            },
            {
                kind = "item",
                id = 1550,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Bubble Wings"
            },
            {
                kind = "item",
                id = 2386,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                name = "Heavenly Scythe"
            },
            {
                kind = "item",
                id = 10936,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Eclipsebane Scepter"
            },
            {
                kind = "item",
                id = 14740,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "mythic",
                noScale = true,
                name = "Dungeons - Gold Chest"
            }
        })
    }),
    table.freeze({
        tier = 3,
        name = "Tier III · Abyssal Treasury",
        sources = "Standard: Beacon  ·  Chill: Diff V / Diff IV C4+",
        baseLunarium = 6,
        accent = Color3.fromRGB(178, 134, 255),
        entries = table.freeze({
            {
                kind = "gems",
                id = 112,
                min = 1500,
                max = 3000,
                weight = 28,
                rarity = "common",
                name = "Gems"
            },
            {
                kind = "lunarium",
                id = 0,
                min = 8,
                max = 16,
                weight = 16,
                rarity = "uncommon",
                name = "Lunarium"
            },
            {
                kind = "item",
                id = 242,
                min = 2,
                max = 3,
                weight = 24,
                rarity = "uncommon",
                noScale = true,
                name = "World Lock"
            },
            {
                kind = "item",
                id = 1486,
                min = 2,
                max = 4,
                weight = 30,
                rarity = "uncommon",
                noScale = true,
                name = "Growtoken"
            },
            {
                kind = "item",
                id = 1778,
                min = 12,
                max = 20,
                weight = 26,
                rarity = "uncommon",
                name = "Deluxe Grow Spray"
            },
            {
                kind = "item",
                id = 1062,
                min = 4,
                max = 8,
                weight = 22,
                rarity = "uncommon",
                name = "Ultra Grow Spray"
            },
            {
                kind = "item",
                id = 340,
                min = 20,
                max = 40,
                weight = 22,
                rarity = "common",
                name = "Chandelier"
            },
            {
                kind = "item",
                id = 3838,
                min = 20,
                max = 40,
                weight = 20,
                rarity = "common",
                name = "Sorcerer Stone"
            },
            {
                kind = "item",
                id = 14740,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Gold Chest"
            },
            {
                kind = "item",
                id = 14744,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Emerald Chest"
            },
            {
                kind = "item",
                id = 15070,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Dungeon Horns"
            },
            {
                kind = "item",
                id = 1614,
                min = 1,
                max = 1,
                weight = 0.35,
                rarity = "mythic",
                noScale = true,
                name = "Growie Award"
            },
            {
                kind = "item",
                id = 394,
                min = 1,
                max = 1,
                weight = 0.35,
                rarity = "mythic",
                noScale = true,
                name = "Ultra Trophy 3000"
            },
            {
                kind = "item",
                id = 1458,
                min = 1,
                max = 1,
                weight = 0.3,
                rarity = "mythic",
                noScale = true,
                name = "Golden Heart Crystal"
            },
            {
                kind = "item",
                id = 1460,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                name = "Golden Angel Wings"
            },
            {
                kind = "item",
                id = 2572,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Flame Scythe"
            },
            {
                kind = "item",
                id = 5276,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Celestial Lance"
            },
            {
                kind = "item",
                id = 5650,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                name = "Golden Talaria"
            },
            {
                kind = "item",
                id = 4302,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                name = "Golden Dragon Statue"
            },
            {
                kind = "item",
                id = 1936,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Blazing Electro Wings"
            },
            {
                kind = "item",
                id = 9488,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "rare",
                noScale = true,
                name = "Kitsune Mask"
            },
            {
                kind = "item",
                id = 2072,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Xenonite Crystal"
            },
            {
                kind = "item",
                id = 396,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                name = "Ultra Trophy 3001"
            },
            {
                kind = "item",
                id = 9504,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Void Sword"
            },
            {
                kind = "item",
                id = 15980,
                min = 1,
                max = 1,
                weight = 5,
                rarity = "mythic",
                noScale = true,
                name = "Eclipse Wings"
            },
            {
                kind = "item",
                id = 14742,
                min = 1,
                max = 1,
                weight = 8,
                rarity = "mythic",
                noScale = true,
                name = "Dungeons - Ruby Chest"
            }
        })
    }),
    table.freeze({
        tier = 4,
        name = "Tier IV · Eclipse Hoard",
        sources = "Standard: Starfire & Eclipse Only",
        baseLunarium = 8,
        accent = Color3.fromRGB(255, 208, 96),
        entries = table.freeze({
            {
                kind = "gems",
                id = 112,
                min = 2000,
                max = 4000,
                weight = 30,
                rarity = "common",
                name = "Gems"
            },
            {
                kind = "lunarium",
                id = 0,
                min = 10,
                max = 20,
                weight = 18,
                rarity = "uncommon",
                name = "Lunarium"
            },
            {
                kind = "item",
                id = 242,
                min = 2,
                max = 5,
                weight = 28,
                rarity = "uncommon",
                noScale = true,
                name = "World Lock"
            },
            {
                kind = "item",
                id = 1796,
                min = 1,
                max = 1,
                weight = 0.35,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Diamond Lock"
            },
            {
                kind = "item",
                id = 1486,
                min = 3,
                max = 6,
                weight = 38,
                rarity = "uncommon",
                noScale = true,
                name = "Growtoken"
            },
            {
                kind = "item",
                id = 1778,
                min = 18,
                max = 30,
                weight = 30,
                rarity = "uncommon",
                name = "Deluxe Grow Spray"
            },
            {
                kind = "item",
                id = 1062,
                min = 6,
                max = 12,
                weight = 24,
                rarity = "uncommon",
                name = "Ultra Grow Spray"
            },
            {
                kind = "item",
                id = 340,
                min = 30,
                max = 50,
                weight = 24,
                rarity = "common",
                name = "Chandelier"
            },
            {
                kind = "item",
                id = 14742,
                min = 1,
                max = 1,
                weight = 14,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Ruby Chest"
            },
            {
                kind = "item",
                id = 14746,
                min = 1,
                max = 1,
                weight = 14,
                rarity = "rare",
                noScale = true,
                name = "Dungeons - Sapphire Chest"
            },
            {
                kind = "item",
                id = 15072,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "mythic",
                noScale = true,
                name = "Exquisite Dungeon Horns"
            },
            {
                kind = "item",
                id = 1614,
                min = 1,
                max = 1,
                weight = 0.4,
                rarity = "mythic",
                noScale = true,
                name = "Growie Award"
            },
            {
                kind = "item",
                id = 394,
                min = 1,
                max = 1,
                weight = 0.4,
                rarity = "mythic",
                noScale = true,
                name = "Ultra Trophy 3000"
            },
            {
                kind = "item",
                id = 1458,
                min = 1,
                max = 1,
                weight = 0.35,
                rarity = "mythic",
                noScale = true,
                name = "Golden Heart Crystal"
            },
            {
                kind = "item",
                id = 7762,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Chaos Dragon"
            },
            {
                kind = "item",
                id = 5754,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                name = "Draconic Wings"
            },
            {
                kind = "item",
                id = 10634,
                min = 1,
                max = 1,
                weight = 0.18,
                rarity = "mythic",
                noScale = true,
                name = "Golden Silk Scarf"
            },
            {
                kind = "item",
                id = 11050,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Ultraviolet Aura"
            },
            {
                kind = "item",
                id = 10576,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Draconic Soul Aura"
            },
            {
                kind = "item",
                id = 10332,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Matrix Aura"
            },
            {
                kind = "item",
                id = 11008,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                name = "Phoenix Armor"
            },
            {
                kind = "item",
                id = 10806,
                min = 1,
                max = 1,
                weight = 12,
                rarity = "rare",
                noScale = true,
                name = "Volcanic Cape"
            },
            {
                kind = "item",
                id = 9548,
                min = 1,
                max = 1,
                weight = 10,
                rarity = "rare",
                noScale = true,
                name = "Light\'s Sword"
            },
            {
                kind = "item",
                id = 396,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                name = "Ultra Trophy 3001"
            },
            {
                kind = "item",
                id = 15982,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Royal Eclipse Wings"
            },
            {
                kind = "item",
                id = 15984,
                min = 1,
                max = 1,
                weight = 4,
                rarity = "mythic",
                noScale = true,
                name = "Total Eclipse Wings"
            },
            {
                kind = "item",
                id = 17032,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Crimson Eclipse Scythe"
            },
            {
                kind = "item",
                id = 14702,
                min = 1,
                max = 1,
                weight = 6,
                rarity = "mythic",
                noScale = true,
                name = "Ooopsi\'s Ancient Lich"
            },
            {
                kind = "item",
                id = 6946,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Gaia\'s Beacon"
            },
            {
                kind = "item",
                id = 6948,
                min = 1,
                max = 1,
                weight = 0.15,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Unstable Tesseract"
            },
            {
                kind = "item",
                id = 6950,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Heart of Gaia"
            },
            {
                kind = "item",
                id = 6952,
                min = 1,
                max = 1,
                weight = 0.2,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Tesseract Manipulator"
            },
            {
                kind = "item",
                id = 6954,
                min = 1,
                max = 1,
                weight = 0.1,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                eclipseOnly = true,
                name = "Techno-Organic Engine"
            },
            {
                kind = "item",
                id = 12600,
                min = 1,
                max = 1,
                weight = 0.45,
                rarity = "mythic",
                noScale = true,
                rankedOnly = true,
                winOnly = true,
                name = "Ultra World Spray"
            }
        })
    })
});

function u2.PoolTier(p165: string?, p166: string?, p167: number?) -- Line: 2189
    -- upvalues: u2 (copy)
    local v168 = u2.Difficulty(p166);

    if u2.Mode(p165 or v168.mode).key ~= "chill" then
        return v168.index <= 1 and 1 or (v168.index <= 3 and 2 or (v168.index == 4 and 3 or 4));
    end;

    local v169 = p167 or 0;

    return v168.index <= 1 and 1 or (v168.index == 2 and (v169 >= 4 and 2 or 1) or (v168.index == 3 and 2 or (v168.index == 4 and (v169 >= 4 and 3 or 2) or 3)));
end;

function u2.RollPool(p170: number, p171: number?, p172: table?) -- Line: 2209
    -- upvalues: u2 (copy)
    local v173 = u2.REWARD_POOLS[math.clamp(p170, 1, 4)] or u2.REWARD_POOLS[1];
    local u174 = p171 or 1;
    local u175;

    if p172 == nil then
        u175 = false;
    else
        u175 = p172.ranked == true;
    end;

    local u176;

    if p172 == nil then
        u176 = false;
    else
        u176 = p172.won == true;
    end;

    local u177;

    if p172 == nil then
        u177 = false;
    else
        u177 = p172.eclipse == true;
    end;

    local u178;

    if p172 == nil then
        u178 = false;
    else
        u178 = p172.chill == true;
    end;

    local function allowed(p179: table) -- Line: 2216
        -- upvalues: u175 (copy), u176 (copy), u177 (copy)
        if p179.rankedOnly and not u175 then
            return false;
        end;

        if p179.winOnly and not u176 then
            return false;
        end;

        return (not p179.eclipseOnly or u177) and true or false;
    end;

    local function entryWeight(p180: table) -- Line: 2222
        -- upvalues: u174 (copy), u178 (copy), u2 (ref)
        local v181 = p180.weight * (p180.rarity ~= "rare" and p180.rarity ~= "mythic" and 1 or u174);

        if u178 and p180.id == 242 then
            v181 = v181 * u2.CHILL_CURRENCY_MULT;
        end;

        return v181;
    end;

    local v182 = 0;

    for _, v in ipairs(v173.entries) do
        local v183;

        if v.rankedOnly and not u175 or v.winOnly and not u176 then
            v183 = false;
        else
            v183 = (not v.eclipseOnly or u177) and true or false;
        end;

        if v183 then
            local v184 = v.weight * (v.rarity ~= "rare" and v.rarity ~= "mythic" and 1 or u174);

            if u178 and v.id == 242 then
                v184 = v184 * u2.CHILL_CURRENCY_MULT;
            end;

            v182 = v182 + v184;
        end;
    end;

    local v185 = math.random() * v182;
    local v186 = 0;

    for _, v in ipairs(v173.entries) do
        local v187;

        if v.rankedOnly and not u175 or v.winOnly and not u176 then
            v187 = false;
        else
            v187 = (not v.eclipseOnly or u177) and true or false;
        end;

        if v187 then
            local v188 = v.weight * (v.rarity ~= "rare" and v.rarity ~= "mythic" and 1 or u174);

            if u178 and v.id == 242 then
                v188 = v188 * u2.CHILL_CURRENCY_MULT;
            end;

            v186 = v186 + v188;

            if v185 <= v186 then
                return v;
            end;
        end;
    end;

    return v173.entries[1];
end;

u2.RANK_TITLES = table.freeze({
    table.freeze({
        tier = 1,
        key = "ember",
        name = "Ember Delver",
        milestoneKey = "ember3",
        minRp = 500,
        accent = Color3.fromRGB(255, 138, 62)
    }),
    table.freeze({
        tier = 2,
        key = "starfire",
        name = "Starfire Vanguard",
        milestoneKey = "starfire3",
        minRp = 6000,
        accent = Color3.fromRGB(186, 132, 255)
    }),
    table.freeze({
        tier = 3,
        key = "eclipse",
        name = "Eclipse Champion",
        milestoneKey = "eclipse",
        minRp = 9000,
        accent = Color3.fromRGB(255, 214, 96)
    }),
    table.freeze({
        tier = 4,
        key = "sovereign",
        name = "Eclipse Sovereign",
        milestoneKey = "proto_a8_50",
        minRp = 0,
        accent = Color3.fromRGB(255, 212, 90)
    })
});

function u2.RankTitle(p189) -- Line: 2264
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.RANK_TITLES) do
        if v.tier == p189 or (v.key == p189 or v.milestoneKey == p189) then
            return v;
        end;
    end;

    return nil;
end;

u2.RANK_MILESTONES = table.freeze({
    table.freeze({
        key = "glimmer1",
        title = "Glimmer I",
        tier = "Glimmer",
        emblem = "spark",
        minRp = 300,
        lunarium = 40,
        gems = 2500,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 1,
                name = "World Lock"
            }),
            table.freeze({
                id = 1778,
                count = 5,
                name = "Deluxe Grow Spray",
                bound = true
            }),
            table.freeze({
                id = 1486,
                count = 3,
                name = "Growtoken"
            }),
            table.freeze({
                id = 14740,
                count = 1,
                name = "Dungeons - Gold Chest"
            }),
            table.freeze({
                id = 17010,
                count = 4,
                name = "Traveler\'s Pet Guide"
            })
        }),
        accent = Color3.fromRGB(204, 234, 244)
    }),
    table.freeze({
        key = "ember3",
        title = "Ember III",
        tier = "Ember",
        emblem = "coal",
        minRp = 500,
        titleKey = "ember",
        lunarium = 60,
        gems = 5000,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 2,
                name = "World Lock"
            }),
            table.freeze({
                id = 1486,
                count = 5,
                name = "Growtoken"
            }),
            table.freeze({
                id = 14742,
                count = 2,
                name = "Dungeons - Ruby Chest"
            }),
            table.freeze({
                id = 17280,
                count = 6,
                name = "Starfall Prism"
            })
        }),
        accent = Color3.fromRGB(244, 168, 102)
    }),
    table.freeze({
        key = "flare3",
        title = "Flare III",
        tier = "Flare",
        emblem = "burst",
        minRp = 1500,
        lunarium = 100,
        gems = 7500,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 2,
                name = "World Lock"
            }),
            table.freeze({
                id = 1778,
                count = 10,
                name = "Deluxe Grow Spray",
                bound = true
            }),
            table.freeze({
                id = 14744,
                count = 2,
                name = "Dungeons - Emerald Chest"
            }),
            table.freeze({
                id = 17280,
                count = 9,
                name = "Starfall Prism"
            }),
            table.freeze({
                id = 17014,
                count = 8,
                name = "Relic Essence Crystal"
            }),
            table.freeze({
                id = 10936,
                count = 1,
                name = "Eclipsebane Scepter",
                bound = true
            })
        }),
        accent = Color3.fromRGB(252, 218, 104)
    }),
    table.freeze({
        key = "beacon3",
        title = "Beacon III",
        tier = "Beacon",
        emblem = "tower",
        minRp = 3200,
        lunarium = 140,
        gems = 10000,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 3,
                name = "World Lock"
            }),
            table.freeze({
                id = 1486,
                count = 10,
                name = "Growtoken"
            }),
            table.freeze({
                id = 17280,
                count = 10,
                name = "Starfall Prism"
            }),
            table.freeze({
                id = 17014,
                count = 12,
                name = "Relic Essence Crystal"
            }),
            table.freeze({
                id = 15980,
                count = 1,
                name = "Eclipse Wings",
                bound = true
            }),
            table.freeze({
                id = 6950,
                count = 1,
                name = "Heart of Gaia",
                bound = true
            })
        }),
        accent = Color3.fromRGB(124, 236, 202)
    }),
    table.freeze({
        key = "starfire3",
        title = "Starfire III",
        tier = "Starfire",
        emblem = "star",
        minRp = 6000,
        titleKey = "starfire",
        lunarium = 200,
        gems = 15000,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 4,
                name = "World Lock"
            }),
            table.freeze({
                id = 17280,
                count = 14,
                name = "Starfall Prism"
            }),
            table.freeze({
                id = 10576,
                count = 1,
                name = "Draconic Soul Aura",
                bound = true
            }),
            table.freeze({
                id = 15982,
                count = 1,
                name = "Royal Eclipse Wings",
                bound = true
            }),
            table.freeze({
                id = 14702,
                count = 1,
                name = "Ooopsi\'s Ancient Lich",
                bound = true
            }),
            table.freeze({
                id = 6946,
                count = 1,
                name = "Gaia\'s Beacon",
                bound = true
            }),
            table.freeze({
                id = 6952,
                count = 1,
                name = "Tesseract Manipulator",
                bound = true
            }),
            table.freeze({
                id = 12600,
                count = 1,
                name = "Ultra World Spray",
                bound = true
            })
        }),
        accent = Color3.fromRGB(196, 152, 255)
    }),
    table.freeze({
        key = "eclipse",
        title = "Starfire I / Eclipse",
        tier = "Eclipse",
        emblem = "eclipse",
        minRp = 9000,
        titleKey = "eclipse",
        lunarium = 320,
        gems = 25000,
        items = table.freeze({
            table.freeze({
                id = 242,
                count = 6,
                name = "World Lock"
            }),
            table.freeze({
                id = 17280,
                count = 20,
                name = "Starfall Prism"
            }),
            table.freeze({
                id = 15984,
                count = 1,
                name = "Total Eclipse Wings",
                bound = true
            }),
            table.freeze({
                id = 17032,
                count = 1,
                name = "Crimson Eclipse Scythe",
                bound = true
            }),
            table.freeze({
                id = 14746,
                count = 3,
                name = "Dungeons - Sapphire Chest"
            }),
            table.freeze({
                id = 6948,
                count = 1,
                name = "Unstable Tesseract",
                bound = true
            }),
            table.freeze({
                id = 12600,
                count = 2,
                name = "Ultra World Spray",
                bound = true
            })
        }),
        accent = Color3.fromRGB(255, 208, 96)
    }),
    table.freeze({
        key = "proto_a2",
        title = "A2 Jade Steel",
        tier = "Protocol",
        emblem = "spark",
        minRp = 0,
        protoDiv = 2,
        protoStep = 1,
        lunarium = 40,
        gems = 2000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 3,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14740,
                count = 1,
                name = "Dungeons - Gold Chest"
            }), table.freeze({
                id = 17014,
                count = 4,
                name = "Relic Essence Crystal"
            }) }),
        accent = Color3.fromRGB(116, 200, 240)
    }),
    table.freeze({
        key = "proto_a4",
        title = "A4 Frost Titanium",
        tier = "Protocol",
        emblem = "coal",
        minRp = 0,
        protoDiv = 4,
        protoStep = 1,
        lunarium = 80,
        gems = 4000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 6,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14742,
                count = 1,
                name = "Dungeons - Ruby Chest"
            }), table.freeze({
                id = 17014,
                count = 8,
                name = "Relic Essence Crystal"
            }) }),
        accent = Color3.fromRGB(122, 232, 248)
    }),
    table.freeze({
        key = "proto_a6",
        title = "A6 Eclipse Master",
        tier = "Protocol",
        emblem = "burst",
        minRp = 0,
        protoDiv = 6,
        protoStep = 1,
        lunarium = 120,
        gems = 6000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 10,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14744,
                count = 2,
                name = "Dungeons - Emerald Chest"
            }), table.freeze({
                id = 17014,
                count = 12,
                name = "Relic Essence Crystal"
            }) }),
        accent = Color3.fromRGB(255, 190, 107)
    }),
    table.freeze({
        key = "proto_a7",
        title = "A7 Abyss Monarch",
        tier = "Protocol",
        emblem = "tower",
        minRp = 0,
        protoDiv = 7,
        protoStep = 1,
        lunarium = 180,
        gems = 8000,
        items = table.freeze({
            table.freeze({
                id = 17280,
                count = 14,
                name = "Starfall Prism"
            }),
            table.freeze({
                id = 14746,
                count = 1,
                name = "Dungeons - Sapphire Chest"
            }),
            table.freeze({
                id = 17012,
                count = 1,
                name = "Starlight Ascension Core"
            }),
            table.freeze({
                id = 17014,
                count = 16,
                name = "Relic Essence Crystal"
            })
        }),
        accent = Color3.fromRGB(255, 130, 158)
    }),
    table.freeze({
        key = "proto_a8",
        title = "A8 Eclipse Sovereign",
        tier = "Protocol",
        emblem = "star",
        minRp = 0,
        protoDiv = 8,
        protoStep = 1,
        lunarium = 250,
        gems = 10000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 18,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 2,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 1,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 208, 96)
    }),
    table.freeze({
        key = "proto_a8_10",
        title = "A8-10 Sovereign",
        tier = "Protocol",
        emblem = "star",
        minRp = 0,
        protoDiv = 8,
        protoStep = 10,
        lunarium = 300,
        gems = 12000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 22,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 2,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 2,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 208, 96)
    }),
    table.freeze({
        key = "proto_a8_20",
        title = "A8-20 Sovereign",
        tier = "Protocol",
        emblem = "star",
        minRp = 0,
        protoDiv = 8,
        protoStep = 20,
        lunarium = 400,
        gems = 15000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 28,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 3,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 3,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 208, 96)
    }),
    table.freeze({
        key = "proto_a8_30",
        title = "A8-30 Sovereign",
        tier = "Protocol",
        emblem = "eclipse",
        minRp = 0,
        protoDiv = 8,
        protoStep = 30,
        lunarium = 500,
        gems = 18000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 36,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 4,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 4,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 196, 80)
    }),
    table.freeze({
        key = "proto_a8_40",
        title = "A8-40 Sovereign",
        tier = "Protocol",
        emblem = "eclipse",
        minRp = 0,
        protoDiv = 8,
        protoStep = 40,
        lunarium = 650,
        gems = 22000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 48,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 5,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 5,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 184, 64)
    }),
    table.freeze({
        key = "proto_a8_50",
        title = "A8-50 Eclipse Sovereign",
        tier = "Protocol",
        emblem = "eclipse",
        minRp = 0,
        protoDiv = 8,
        protoStep = 50,
        titleKey = "sovereign",
        lunarium = 1500,
        gems = 40000,
        items = table.freeze({ table.freeze({
                id = 17280,
                count = 80,
                name = "Starfall Prism"
            }), table.freeze({
                id = 14746,
                count = 8,
                name = "Dungeons - Sapphire Chest"
            }), table.freeze({
                id = 17012,
                count = 8,
                name = "Starlight Ascension Core"
            }) }),
        accent = Color3.fromRGB(255, 232, 140)
    })
});

function u2.MilestoneReached(p190: table, p191: number, p192: number) -- Line: 2498
    -- upvalues: u2 (copy)
    if p190.protoDiv then
        return u2.ProtocolIndex(p190.protoDiv, p190.protoStep or 1) <= p192;
    end;

    return p190.minRp <= p191;
end;

function u2.Milestone(p193) -- Line: 2505
    -- upvalues: u2 (copy)
    if typeof(p193) ~= "string" then
        return nil;
    end;

    for _, v in ipairs(u2.RANK_MILESTONES) do
        if v.key == p193 then
            return v;
        end;
    end;

    return nil;
end;

u2.WEEKLY_POINTS_CAP = 14000;

local function freezeTrackItems(p194: table) -- Line: 2536
    local v195 = {};

    for i, v in ipairs(p194) do
        v195[i] = table.freeze(v);
    end;

    return table.freeze(v195);
end;

u2.WEEKLY_TRACK = table.freeze({
    table.freeze({
        key = "w1",
        points = 2000,
        title = "Delver\'s Spark",
        gems = 8000,
        lunarium = 80,
        items = freezeTrackItems({ {
                id = 242,
                count = 1,
                name = "World Lock"
            }, {
                id = 17010,
                count = 3,
                name = "Traveler\'s Pet Guide"
            } })
    }),
    table.freeze({
        key = "w2",
        points = 4000,
        title = "Rift Cache",
        gems = 10000,
        lunarium = 100,
        items = freezeTrackItems({ {
                id = 242,
                count = 2,
                name = "World Lock"
            }, {
                id = 14740,
                count = 1,
                name = "Dungeons - Gold Chest"
            }, {
                id = 17014,
                count = 10,
                name = "Relic Essence Crystal"
            } })
    }),
    table.freeze({
        key = "w3",
        points = 6000,
        title = "Lich\'s Tithe",
        gems = 12000,
        lunarium = 120,
        items = freezeTrackItems({ {
                id = 242,
                count = 2,
                name = "World Lock"
            }, {
                id = 1486,
                count = 8,
                name = "Growtoken"
            }, {
                id = 17280,
                count = 2,
                name = "Starfall Prism"
            } })
    }),
    table.freeze({
        key = "w4",
        points = 8000,
        title = "Emerald Vault",
        gems = 15000,
        lunarium = 150,
        items = freezeTrackItems({ {
                id = 242,
                count = 3,
                name = "World Lock"
            }, {
                id = 14744,
                count = 1,
                name = "Dungeons - Emerald Chest"
            }, {
                id = 1778,
                count = 12,
                name = "Deluxe Grow Spray"
            } })
    }),
    table.freeze({
        key = "w5",
        points = 10000,
        title = "Ruby Crucible",
        gems = 20000,
        lunarium = 180,
        items = freezeTrackItems({ {
                id = 242,
                count = 4,
                name = "World Lock"
            }, {
                id = 14742,
                count = 1,
                name = "Dungeons - Ruby Chest"
            }, {
                id = 17012,
                count = 2,
                name = "Starlight Ascension Core"
            } })
    }),
    table.freeze({
        key = "w6",
        points = 12000,
        title = "Sapphire Spoils",
        gems = 25000,
        lunarium = 220,
        items = freezeTrackItems({ {
                id = 242,
                count = 5,
                name = "World Lock"
            }, {
                id = 14746,
                count = 1,
                name = "Dungeons - Sapphire Chest"
            }, {
                id = 1062,
                count = 10,
                name = "Ultra Grow Spray"
            } })
    }),
    table.freeze({
        key = "w7",
        points = 14000,
        title = "Divergent Finale",
        gems = 35000,
        lunarium = 270,
        items = freezeTrackItems({ {
                id = 242,
                count = 8,
                name = "World Lock"
            }, {
                id = 17280,
                count = 4,
                name = "Starfall Prism"
            }, {
                id = 12600,
                count = 1,
                name = "Ultra World Spray",
                bound = true,
                minLevel = 30,
                fallbackId = 14746,
                fallbackCount = 1,
                fallbackName = "Dungeons - Sapphire Chest"
            } })
    })
});

function u2.WeeklyMilestone(p196: string) -- Line: 2609
    -- upvalues: u2 (copy)
    if typeof(p196) ~= "string" then
        return nil;
    end;

    for _, v in ipairs(u2.WEEKLY_TRACK) do
        if v.key == p196 then
            return v;
        end;
    end;

    return nil;
end;

function u2.WeeklyPointsForRun(p197: number, p198: boolean, p199: string?, p200: string?, p201: number?, p202: number?) -- Line: 2617
    -- upvalues: u2 (copy)
    if p197 <= 0 then
        return 0;
    end;

    local v203 = u2.Difficulty(p199);
    local v204 = p197 * 550 + (p198 and 800 or 0) + math.max(0, p202 or 0) * 250;
    local v205 = math.max(0, v203.index - 1) * 0.16 + 1;
    local v206 = math.clamp(p201 or 0, 0, 5) * 0.12 + 1;

    return math.floor(v204 * v205 * v206 + 0.5);
end;

u2.DELVE_LEVEL_MAX = 50;
u2.DELVE_XP_PER_LEVEL = 1000;
u2.DELVE_WEEKLY_XP_CAP = 12000;
local v207 = {
    [5] = {
        level = 5,
        major = true,
        title = "Ember Initiate",
        gems = 10000,
        lunarium = 120,
        items = freezeTrackItems({ {
                id = 242,
                count = 3,
                name = "World Lock"
            }, {
                id = 14740,
                count = 1,
                name = "Dungeons - Gold Chest"
            }, {
                id = 17010,
                count = 5,
                name = "Traveler\'s Pet Guide"
            } })
    },
    [10] = {
        level = 10,
        major = true,
        title = "Eclipsebane Armament",
        gems = 12000,
        lunarium = 160,
        items = freezeTrackItems({ {
                id = 242,
                count = 5,
                name = "World Lock"
            }, {
                id = 10936,
                count = 1,
                name = "Eclipsebane Scepter",
                bound = true
            }, {
                id = 17280,
                count = 3,
                name = "Starfall Prism"
            } })
    },
    [15] = {
        level = 15,
        major = true,
        title = "Abyssal Warden",
        gems = 15000,
        lunarium = 180,
        items = freezeTrackItems({ {
                id = 242,
                count = 6,
                name = "World Lock"
            }, {
                id = 15070,
                count = 1,
                name = "Dungeon Horns"
            }, {
                id = 14744,
                count = 1,
                name = "Dungeons - Emerald Chest"
            }, {
                id = 17014,
                count = 15,
                name = "Relic Essence Crystal"
            } })
    },
    [20] = {
        level = 20,
        major = true,
        title = "Golden Ascension",
        gems = 18000,
        lunarium = 240,
        items = freezeTrackItems({ {
                id = 242,
                count = 8,
                name = "World Lock"
            }, {
                id = 12600,
                count = 1,
                name = "Ultra World Spray",
                bound = true,
                minLevel = 30,
                fallbackId = 14744,
                fallbackCount = 1,
                fallbackName = "Dungeons - Emerald Chest"
            }, {
                id = 14746,
                count = 2,
                name = "Dungeons - Sapphire Chest"
            }, {
                id = 17280,
                count = 5,
                name = "Starfall Prism"
            } })
    },
    [25] = {
        level = 25,
        major = true,
        title = "Xenonite Resonance",
        gems = 22000,
        lunarium = 260,
        items = freezeTrackItems({ {
                id = 242,
                count = 10,
                name = "World Lock"
            }, {
                id = 2072,
                count = 1,
                name = "Xenonite Crystal",
                bound = true
            }, {
                id = 14742,
                count = 1,
                name = "Dungeons - Ruby Chest"
            }, {
                id = 17012,
                count = 3,
                name = "Starlight Ascension Core"
            } })
    },
    [30] = {
        level = 30,
        major = true,
        title = "Eclipse Sovereign",
        gems = 25000,
        lunarium = 300,
        items = freezeTrackItems({ {
                id = 242,
                count = 12,
                name = "World Lock"
            }, {
                id = 12600,
                count = 1,
                name = "Ultra World Spray",
                bound = true,
                minLevel = 30,
                fallbackId = 14742,
                fallbackCount = 1,
                fallbackName = "Dungeons - Ruby Chest"
            }, {
                id = 15980,
                count = 1,
                name = "Eclipse Wings",
                bound = true
            }, {
                id = 17280,
                count = 4,
                name = "Starfall Prism"
            } })
    },
    [35] = {
        level = 35,
        major = true,
        title = "Gaia\'s Resonance",
        gems = 30000,
        lunarium = 360,
        items = freezeTrackItems({ {
                id = 242,
                count = 15,
                name = "World Lock"
            }, {
                id = 6946,
                count = 1,
                name = "Gaia\'s Beacon",
                bound = true
            }, {
                id = 14746,
                count = 1,
                name = "Dungeons - Sapphire Chest"
            }, {
                id = 17014,
                count = 20,
                name = "Relic Essence Crystal"
            } })
    },
    [40] = {
        level = 40,
        major = true,
        title = "Tesseract Mastery",
        gems = 35000,
        lunarium = 400,
        items = freezeTrackItems({ {
                id = 242,
                count = 18,
                name = "World Lock"
            }, {
                id = 6948,
                count = 1,
                name = "Unstable Tesseract",
                bound = true
            }, {
                id = 15982,
                count = 1,
                name = "Royal Eclipse Wings",
                bound = true
            }, {
                id = 17016,
                count = 4,
                name = "Hollow Warden Crest"
            } })
    },
    [45] = {
        level = 45,
        major = true,
        title = "Crimson Reaper",
        gems = 40000,
        lunarium = 480,
        items = freezeTrackItems({ {
                id = 242,
                count = 23,
                name = "World Lock"
            }, {
                id = 17032,
                count = 1,
                name = "Crimson Eclipse Scythe",
                bound = true
            }, {
                id = 12600,
                count = 1,
                name = "Ultra World Spray",
                bound = true,
                minLevel = 30,
                fallbackId = 14746,
                fallbackCount = 1,
                fallbackName = "Dungeons - Sapphire Chest"
            }, {
                id = 17280,
                count = 6,
                name = "Starfall Prism"
            } })
    },
    [50] = {
        level = 50,
        major = true,
        title = "Apex Divergent Finale",
        gems = 60000,
        lunarium = 640,
        items = freezeTrackItems({ {
                id = 1796,
                count = 1,
                name = "Diamond Lock"
            }, {
                id = 12600,
                count = 2,
                name = "Ultra World Spray",
                bound = true
            }, {
                id = 15984,
                count = 1,
                name = "Total Eclipse Wings",
                bound = true
            }, {
                id = 15072,
                count = 1,
                name = "Exquisite Dungeon Horns",
                bound = true
            } })
    }
};
local v208 = {};
local v209 = { {
        id = 14736,
        name = "Dungeons - Bronze Chest"
    }, {
        id = 14740,
        name = "Dungeons - Gold Chest"
    }, {
        id = 14744,
        name = "Dungeons - Emerald Chest"
    }, {
        id = 14742,
        name = "Dungeons - Ruby Chest"
    }, {
        id = 14746,
        name = "Dungeons - Sapphire Chest"
    } };

for i = 1, u2.DELVE_LEVEL_MAX do
    local v210 = v207[i];
    local v211;

    if v210 then
        v208[i] = table.freeze(v210);
        v211 = i;
    else
        local v212 = math.floor((i - 1) / 10) + 1;
        local v213 = i % 4;

        if v213 == 1 then
            v208[i] = table.freeze({
                major = false,
                level = i,
                title = string.format("Delver\'s Tribute %d", i),
                gems = 4000 + v212 * 1500,
                lunarium = 35 + v212 * 10,
                items = freezeTrackItems({
                    {
                        id = 242,
                        name = "World Lock",
                        count = v212 + 1
                    }
                })
            });
            v211 = i;
        elseif v213 == 2 then
            v208[i] = table.freeze({
                major = false,
                level = i,
                title = string.format("Token Cache %d", i),
                gems = 5000 + v212 * 1500,
                lunarium = 40 + v212 * 10,
                items = freezeTrackItems({
                    {
                        id = 1486,
                        name = "Growtoken",
                        count = v212 * 2 + 3
                    }
                })
            });
            v211 = i;
        elseif v213 == 3 then
            local v214 = i % 8 == 3;
            v208[i] = table.freeze({
                major = false,
                level = i,
                title = string.format("Botanist Supply %d", i),
                gems = 4500 + v212 * 1500,
                lunarium = 40 + v212 * 10,
                items = freezeTrackItems({
                    {
                        id = 1778,
                        name = "Deluxe Grow Spray",
                        count = 6 + v212 * 2
                    },
                    {
                        id = v214 and 340 or 3838,
                        count = v212 * 10 + 20,
                        name = v214 and "Chandelier" or "Sorcerer Stone"
                    }
                })
            });
            v211 = i;
        else
            local v215 = v209[v212] or v209[1];
            v208[i] = table.freeze({
                major = false,
                gems = 0,
                level = i,
                title = string.format("Relic Coffers %d", i),
                lunarium = 50 + v212 * 10,
                items = freezeTrackItems({
                    {
                        count = 1,
                        id = v215.id,
                        name = v215.name
                    },
                    {
                        id = 17014,
                        name = "Relic Essence Crystal",
                        count = 8 + v212 * 4
                    }
                })
            });
            v211 = i;
        end;
    end;
end;

u2.DELVE_LEVELS = table.freeze(v208);

function u2.DelveLevelOf(p216: number) -- Line: 2814
    -- upvalues: u2 (copy)
    local math_floor_ret = math.floor(p216);
    local math_max_ret = math.max(0, math_floor_ret);
    local DELVE_LEVEL_MAX = u2.DELVE_LEVEL_MAX;
    local DELVE_XP_PER_LEVEL = u2.DELVE_XP_PER_LEVEL;
    local math_floor_ret2 = math.floor(math_max_ret / DELVE_XP_PER_LEVEL);
    local math_min_ret = math.min(DELVE_LEVEL_MAX, math_floor_ret2);

    if DELVE_LEVEL_MAX <= math_min_ret then
        return DELVE_LEVEL_MAX, 0, 0;
    end;

    return math_min_ret, math_max_ret % DELVE_XP_PER_LEVEL, DELVE_XP_PER_LEVEL;
end;

function u2.DelveXpForRun(p217: number, p218: boolean, p219: string?, p220: string?, p221: number?, p222: number?) -- Line: 2825
    -- upvalues: u2 (copy)
    if p217 <= 0 then
        return 0;
    end;

    local v223 = u2.Difficulty(p219);
    local v224 = p217 * 240 + (p218 and 450 or 0) + math.max(0, p222 or 0) * 120;
    local v225 = math.max(0, v223.index - 1) * 0.14 + 1;
    local v226 = math.clamp(p221 or 0, 0, 5) * 0.1 + 1;

    return math.floor(v224 * v225 * v226 + 0.5);
end;

function u2.DelveLevelDef(p227: number) -- Line: 2834
    -- upvalues: u2 (copy)
    if typeof(p227) ~= "number" then
        return nil;
    end;

    local math_floor_ret = math.floor(p227);

    if math_floor_ret < 1 or u2.DELVE_LEVEL_MAX < math_floor_ret then
        return nil;
    end;

    return u2.DELVE_LEVELS[math_floor_ret];
end;

u2.DAILY_CLEAR_GEM_FULL_RUNS = 15;
u2.DAILY_CLEAR_GEM_HALF_RUNS = 30;

function u2.DailyClearGemMultiplier(p228: number?) -- Line: 2846
    -- upvalues: u2 (copy)
    return typeof(p228) == "number" and (p228 == p228 and p228 > u2.DAILY_CLEAR_GEM_FULL_RUNS) and (p228 <= u2.DAILY_CLEAR_GEM_HALF_RUNS and 0.5 or 0.25) or 1;
end;

function u2.ClearGemsForRun(p229: number, p230: boolean, p231: string?, p232: string?, p233: number?, p234: number?) -- Line: 2855
    -- upvalues: u2 (copy)
    if p229 <= 0 then
        return 0;
    end;

    local v235 = u2.Difficulty(p231);
    local v236 = (p229 * 450 + (p230 and 900 or 0)) * ((math.max(0, v235.index - 1) * 0.22 + 1) * (math.clamp(p233 or 0, 0, 5) * 0.12 + 1)) * u2.DailyClearGemMultiplier(p234) + 0.5;

    return math.floor(v236);
end;

function u2.PlayerXpForRun(p237: number, p238: boolean, p239: string?, p240: string?, p241: number?) -- Line: 2863
    -- upvalues: u2 (copy)
    if p237 <= 0 then
        return 0;
    end;

    local v242 = u2.Difficulty(p239);
    local v243 = math.max(0, v242.index - 1) * 0.25 + 1;
    local v244 = math.clamp(p241 or 0, 0, 5) * 0.12 + 1;

    return math.floor((p237 * 350 + (p238 and 800 or 0)) * v243 * v244 + 0.5);
end;

u2.STARFALL_PRISM_ID = 17280;
u2.CHILL_MOB_PRISM_CHANCE = 0.03;
u2.CHILL_MOB_PRISM_CHANCE_BY_DIFF = table.freeze({
    chill1 = 0.03,
    chill2 = 0.05,
    chill3 = 0.07,
    chill4 = 0.1,
    chill5 = 0.13
});
u2.CHILL_MOB_PRISM_CORR_BONUS = 0.01;
u2.CHILL_PRISM_CAP_BY_DIFF = table.freeze({
    chill1 = 1,
    chill2 = 2,
    chill3 = 3,
    chill4 = 4,
    chill5 = 5
});
u2.STANDARD_BOSS_PRISMS = table.freeze({
    glimmer = 2,
    ember = 3,
    flare = 5,
    beacon = 7,
    starfire = 10,
    eclipse = 14
});

function u2.StarfallPrismsForClear(p245: string?, p246: string?) -- Line: 2900
    -- upvalues: u2 (copy)
    local v247 = u2.Difficulty(p245);

    return (p246 or v247.mode) == "standard" and (u2.STANDARD_BOSS_PRISMS[v247.key] or 2) or 0;
end;

function u2.ChillMobPrismChance(p248: string?, p249: number?) -- Line: 2907
    -- upvalues: u2 (copy)
    local v250 = u2.Difficulty(p248);

    if v250.mode ~= "chill" then
        return 0;
    end;

    local v251 = u2.CHILL_MOB_PRISM_CHANCE_BY_DIFF[v250.key] or u2.CHILL_MOB_PRISM_CHANCE;
    local math_floor_ret = math.floor(p249 or 0);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u2.CORRUPTION_MAX);

    return math.min(0.2, v251 + math_clamp_ret * u2.CHILL_MOB_PRISM_CORR_BONUS);
end;

function u2.ChillPrismCap(p252: string?, p253: number?) -- Line: 2915
    -- upvalues: u2 (copy)
    local v254 = u2.Difficulty(p252);

    if v254.mode ~= "chill" then
        return 0;
    end;

    local v255 = u2.CHILL_PRISM_CAP_BY_DIFF[v254.key] or 1;
    local math_floor_ret = math.floor(p253 or 0);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u2.CORRUPTION_MAX);

    return v255 + (math_clamp_ret >= 5 and 2 or (math_clamp_ret >= 3 and 1 or 0));
end;

u2.WIN_BONUS_DROPS = table.freeze({
    table.freeze({
        kind = "item",
        id = 14736,
        min = 1,
        max = 1,
        weight = 18,
        rarity = "uncommon",
        noScale = true,
        maxTier = 2,
        name = "Dungeons - Bronze Chest"
    }),
    table.freeze({
        kind = "item",
        id = 14738,
        min = 1,
        max = 1,
        weight = 14,
        rarity = "uncommon",
        noScale = true,
        maxTier = 3,
        name = "Dungeons - Silver Chest"
    }),
    table.freeze({
        kind = "item",
        id = 14740,
        min = 1,
        max = 1,
        weight = 12,
        rarity = "rare",
        noScale = true,
        minTier = 1,
        name = "Dungeons - Gold Chest"
    }),
    table.freeze({
        kind = "item",
        id = 14744,
        min = 1,
        max = 1,
        weight = 10,
        rarity = "rare",
        noScale = true,
        minTier = 2,
        name = "Dungeons - Emerald Chest"
    }),
    table.freeze({
        kind = "item",
        id = 14742,
        min = 1,
        max = 1,
        weight = 9,
        rarity = "rare",
        noScale = true,
        minTier = 3,
        name = "Dungeons - Ruby Chest"
    }),
    table.freeze({
        kind = "item",
        id = 14746,
        min = 1,
        max = 1,
        weight = 6,
        rarity = "mythic",
        noScale = true,
        minTier = 3,
        name = "Dungeons - Sapphire Chest"
    }),
    table.freeze({
        kind = "item",
        id = 1486,
        min = 1,
        max = 2,
        weight = 22,
        rarity = "uncommon",
        noScale = true,
        maxTier = 2,
        name = "Growtoken"
    }),
    table.freeze({
        kind = "item",
        id = 1486,
        min = 2,
        max = 4,
        weight = 20,
        rarity = "uncommon",
        noScale = true,
        minTier = 3,
        name = "Growtoken"
    }),
    table.freeze({
        kind = "item",
        id = 1778,
        min = 2,
        max = 4,
        weight = 22,
        rarity = "common",
        noScale = true,
        maxTier = 2,
        name = "Deluxe Grow Spray"
    }),
    table.freeze({
        kind = "item",
        id = 1062,
        min = 2,
        max = 4,
        weight = 16,
        rarity = "uncommon",
        noScale = true,
        minTier = 2,
        name = "Ultra Grow Spray"
    }),
    table.freeze({
        kind = "item",
        id = 340,
        min = 6,
        max = 12,
        weight = 14,
        rarity = "common",
        noScale = true,
        maxTier = 3,
        name = "Chandelier"
    }),
    table.freeze({
        kind = "item",
        id = 3838,
        min = 6,
        max = 12,
        weight = 14,
        rarity = "common",
        noScale = true,
        maxTier = 2,
        name = "Sorcerer Stone"
    }),
    table.freeze({
        kind = "item",
        id = 15070,
        min = 1,
        max = 1,
        weight = 6,
        rarity = "rare",
        noScale = true,
        minTier = 2,
        name = "Dungeon Horns"
    }),
    table.freeze({
        kind = "item",
        id = 1458,
        min = 1,
        max = 1,
        weight = 0.25,
        rarity = "mythic",
        noScale = true,
        minTier = 3,
        name = "Golden Heart Crystal"
    }),
    table.freeze({
        kind = "item",
        id = 15072,
        min = 1,
        max = 1,
        weight = 5,
        rarity = "mythic",
        noScale = true,
        minTier = 4,
        name = "Exquisite Dungeon Horns"
    })
});

function u2.WinRareBoost(p256: string?, p257: string?, p258: number?, p259: boolean?) -- Line: 2942
    -- upvalues: u2 (copy)
    local v260 = u2.Difficulty(p256);
    local v261 = u2.Mode(p257 or v260.mode);
    local v262;

    if v261.key == "chill" then
        local math_floor_ret = math.floor(p258 or 0);
        v262 = math.clamp(math_floor_ret, 0, u2.CORRUPTION_MAX);
    else
        v262 = 0;
    end;

    local v263 = v261.key == "standard" and 0.18 or 0.1;

    return math.max(0, v260.index - 1) * v263 + 1 + v262 * 0.15 + (p259 and 0.2 or 0);
end;

function u2.WinBonusRolls(p264: string?, p265: string?, p266: number?) -- Line: 2950
    -- upvalues: u2 (copy)
    local v267 = u2.Difficulty(p264);
    local v268 = u2.Mode(p265 or v267.mode);

    return v268.key == "standard" and v267.index >= 5 and 2 or (v268.key == "chill" and (v267.index >= 5 and math.floor(p266 or 0) >= 3) and 2 or 1);
end;

function u2.WinBonusChestRange(p269: number) -- Line: 2962
    local math_floor_ret = math.floor(p269);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 4);

    return math_clamp_ret <= 1 and "Bronze-Gold" or (math_clamp_ret == 2 and "Bronze-Emerald" or (math_clamp_ret == 3 and "Silver-Sapphire" or "Gold-Sapphire"));
end;

function u2.RollWinBonus(p270: number?, p271: number?) -- Line: 2971
    -- upvalues: u2 (copy)
    local u272 = p270 or 1;
    local u273;

    if typeof(p271) == "number" then
        local math_floor_ret = math.floor(p271);
        u273 = math.clamp(math_floor_ret, 1, 4);
    else
        u273 = nil;
    end;

    local function _(p274: table) -- Line: 2974
        -- upvalues: u273 (copy)
        if not u273 then
            return true;
        end;

        if p274.minTier and u273 < p274.minTier then
            return false;
        end;

        return (not p274.maxTier or u273 <= p274.maxTier) and true or false;
    end;

    local function _(p275: table) -- Line: 2980
        -- upvalues: u272 (copy)
        return p275.weight * (p275.rarity ~= "rare" and p275.rarity ~= "mythic" and 1 or u272);
    end;

    local v276 = 0;
    local v277 = nil;

    for _, v in ipairs(u2.WIN_BONUS_DROPS) do
        local v278;

        if u273 then
            if v.minTier and u273 < v.minTier then
                v278 = false;
            else
                v278 = (not v.maxTier or v.maxTier >= u273) and true or false;
            end;
        else
            v278 = true;
        end;

        if v278 then
            v276 = v276 + v.weight * (v.rarity ~= "rare" and v.rarity ~= "mythic" and 1 or u272);
            v277 = v277 or v;
        end;
    end;

    local v279 = math.random() * v276;
    local v280 = 0;

    for _, v in ipairs(u2.WIN_BONUS_DROPS) do
        local v281;

        if u273 then
            if v.minTier and u273 < v.minTier then
                v281 = false;
            else
                v281 = (not v.maxTier or v.maxTier >= u273) and true or false;
            end;
        else
            v281 = true;
        end;

        if v281 then
            v280 = v280 + v.weight * (v.rarity ~= "rare" and v.rarity ~= "mythic" and 1 or u272);

            if v279 <= v280 then
                return v;
            end;
        end;
    end;

    return v277 or u2.WIN_BONUS_DROPS[1];
end;

u2.DAILY_BOUNTIES = table.freeze({
    table.freeze({
        key = "daily_delve",
        cadence = "daily",
        kind = "runs",
        title = "Daily Delver",
        desc = "Complete 1 Dungeon run (clear or wipe)",
        goal = 1,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 15,
        gems = 1000,
        weeklyPts = 400,
        delveXp = 250
    }),
    table.freeze({
        key = "daily_slayer",
        cadence = "daily",
        kind = "kills",
        title = "Monster Purger",
        desc = "Defeat 50 Dungeon monsters",
        goal = 50,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 20,
        gems = 1250,
        weeklyPts = 450,
        delveXp = 300
    }),
    table.freeze({
        key = "daily_damage",
        cadence = "daily",
        kind = "damage",
        title = "Arcane Onslaught",
        desc = "Deal 15,000 total damage in Dungeons",
        goal = 15000,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 20,
        gems = 1500,
        weeklyPts = 500,
        delveXp = 325
    }),
    table.freeze({
        key = "daily_boss",
        cadence = "daily",
        kind = "bosses",
        title = "Guardian Breaker",
        desc = "Defeat a Dungeon Boss",
        goal = 1,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 25,
        gems = 2000,
        weeklyPts = 600,
        delveXp = 400
    })
});
u2.WEEKLY_BOUNTIES = table.freeze({
    table.freeze({
        key = "weekly_clears",
        cadence = "weekly",
        kind = "clears",
        title = "Chaos Conqueror",
        desc = "Clear 6 Dungeon runs",
        goal = 6,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 80,
        gems = 6000,
        weeklyPts = 1400,
        delveXp = 900
    }),
    table.freeze({
        key = "weekly_chill3",
        cadence = "weekly",
        kind = "clears",
        title = "Chill Challenger",
        desc = "Clear 3 runs at Corruption 3+",
        goal = 3,
        minCorrupt = 3,
        scrolls = 0,
        lunarium = 110,
        gems = 8000,
        weeklyPts = 1600,
        delveXp = 1050
    }),
    table.freeze({
        key = "weekly_damage",
        cadence = "weekly",
        kind = "damage",
        title = "Starfire Tempest",
        desc = "Deal 120,000 total damage in Dungeons",
        goal = 120000,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 90,
        gems = 7000,
        weeklyPts = 1200,
        delveXp = 800
    }),
    table.freeze({
        key = "weekly_archon",
        cadence = "weekly",
        kind = "cinder_bosses",
        title = "Ashen Slayer",
        desc = "Defeat the Cinder Archon twice",
        goal = 2,
        minCorrupt = 0,
        scrolls = 0,
        lunarium = 120,
        gems = 9000,
        weeklyPts = 1800,
        delveXp = 1200
    })
});

function u2.Bounty(p282) -- Line: 3074
    -- upvalues: u2 (copy)
    if typeof(p282) ~= "string" then
        return nil;
    end;

    for _, v in ipairs(u2.DAILY_BOUNTIES) do
        if v.key == p282 then
            return v;
        end;
    end;

    for _, v in ipairs(u2.WEEKLY_BOUNTIES) do
        if v.key == p282 then
            return v;
        end;
    end;

    return nil;
end;

u2.TEXT = table.freeze({
    intro = "Step through the Gate, fight through four rooms of real-time waves, and spend Souls at the Lich\'s table.",
    warning = "Leaving mid-run ends the run for you. All ability upgrades reset on exit.",
    dead = "You have fallen with no lives left. Wait for a teammate to revive you, use a Revive, or leave.",
    info = table.freeze({ "A message from the Wizard\'s Council.", "Entry into the Divergent Gate is 100% free! Step inside anytime, solo or with up to 4 friends.", "Swarm Disaster Protocol: Unbroken elites and bosses wear Swarm Carapace (reduced damage & anti-one-shot dampener). Shatter their Toughness bar to deal massive bonus damage!", "Brood Elites & Bosses propagate Swarm Stings. Slaying Swarm Stings detonates Entropic Spores: dash the ring and splash True Damage + Toughness break onto nearby foes!", "Jump over the Basalt Sentinel\'s waves. Keep moving after a Mirrorling fires.", "Watch your back when a Mothshade misses. Its crescent flies back!", "Every clear fills the Weekly Divergent Track (14,000 pts) and Season Delve Levels (Lv 1 to Lv 50) for World Locks, Gems, Lunarium, and exclusive gear." }),
    shop = table.freeze({ "Hark! Feel the chill\'d breeze upon thee, the Lich doth offer wares to test thy bravery.", "Spend your Souls before the next room opens." })
});
u2.LORE = u2.TEXT.info;

function u2.Regen(p283: number, p284: number, p285: number) -- Line: 3106
    -- upvalues: u2 (copy)
    if u2.SCROLL_MAX <= p283 then
        return p283, p285 + u2.SCROLL_REGEN;
    end;

    if p284 <= 0 then
        return p283, p285 + u2.SCROLL_REGEN;
    end;

    if p285 + u2.SCROLL_REGEN < p284 then
        p284 = p285 + u2.SCROLL_REGEN;
    end;

    if p285 < p284 then
        return p283, p284;
    end;

    local v286 = math.floor((p285 - p284) / u2.SCROLL_REGEN) + 1;

    return math.min(u2.SCROLL_MAX, p283 + v286), p285 + u2.SCROLL_REGEN - (p285 - p284) % u2.SCROLL_REGEN;
end;

u2.CW_MAX_DIV = 8;
u2.CW_DIVISIONS = table.freeze({
    [0] = table.freeze({
        div = 0,
        code = "A0",
        name = "Ash Iron",
        steps = 3,
        ascensionGate = false,
        affixCount = 0,
        frenziedRooms = 0,
        baseDef = 30,
        toughBase = 1,
        rpBonusPct = 0,
        startHpFrac = 1,
        accent = Color3.fromRGB(168, 206, 218)
    }),
    [1] = table.freeze({
        div = 1,
        code = "A1",
        name = "Viridian Bronze",
        steps = 3,
        ascensionGate = false,
        affixCount = 0,
        frenziedRooms = 0,
        baseDef = 60,
        toughBase = 1.12,
        rpBonusPct = 0.12,
        startHpFrac = 1,
        accent = Color3.fromRGB(140, 224, 176)
    }),
    [2] = table.freeze({
        div = 2,
        code = "A2",
        name = "Jade Steel",
        steps = 3,
        ascensionGate = false,
        affixCount = 1,
        frenziedRooms = 0,
        baseDef = 95,
        toughBase = 1.25,
        rpBonusPct = 0.25,
        startHpFrac = 1,
        accent = Color3.fromRGB(116, 200, 240)
    }),
    [3] = table.freeze({
        div = 3,
        code = "A3",
        name = "Cobalt Silver",
        steps = 5,
        ascensionGate = false,
        affixCount = 1,
        frenziedRooms = 0,
        baseDef = 135,
        toughBase = 1.4,
        rpBonusPct = 0.4,
        startHpFrac = 1,
        accent = Color3.fromRGB(146, 174, 255)
    }),
    [4] = table.freeze({
        div = 4,
        code = "A4",
        name = "Frost Titanium",
        steps = 5,
        ascensionGate = false,
        affixCount = 2,
        frenziedRooms = 0,
        baseDef = 180,
        toughBase = 1.58,
        rpBonusPct = 0.55,
        startHpFrac = 1,
        accent = Color3.fromRGB(122, 232, 248)
    }),
    [5] = table.freeze({
        div = 5,
        code = "A5",
        name = "Amethyst Gold",
        steps = 7,
        ascensionGate = true,
        affixCount = 2,
        frenziedRooms = 0,
        baseDef = 230,
        toughBase = 1.78,
        rpBonusPct = 0.72,
        startHpFrac = 0.8,
        accent = Color3.fromRGB(212, 160, 255)
    }),
    [6] = table.freeze({
        div = 6,
        code = "A6",
        name = "Eclipse Master",
        steps = 7,
        ascensionGate = true,
        affixCount = 3,
        frenziedRooms = 0,
        baseDef = 290,
        toughBase = 2,
        rpBonusPct = 0.9,
        startHpFrac = 0.8,
        accent = Color3.fromRGB(255, 190, 107)
    }),
    [7] = table.freeze({
        div = 7,
        code = "A7",
        name = "Abyss Monarch",
        steps = 9,
        ascensionGate = true,
        affixCount = 3,
        frenziedRooms = 1,
        baseDef = 355,
        toughBase = 2.25,
        rpBonusPct = 1.05,
        startHpFrac = 0.8,
        accent = Color3.fromRGB(255, 130, 158)
    }),
    [8] = table.freeze({
        div = 8,
        code = "A8",
        name = "Eclipse Sovereign",
        steps = 50,
        ascensionGate = false,
        affixCount = 4,
        frenziedRooms = 2,
        baseDef = 420,
        toughBase = 2.55,
        rpBonusPct = 1.25,
        startHpFrac = 0.8,
        accent = Color3.fromRGB(255, 208, 96)
    })
});
local v287 = {
    { 1, 4, 1, 1, 5, 1, 1, 5, 1 },
    { 2, 8, 2, 2, 9, 2, 2, 11, 2 },
    { 3, 12, 2, 4, 14, 3, 4, 16, 4 },
    { 6, 27, 5, 7, 31, 6, 7, 36, 7 },
    { 7, 32, 6, 8, 37, 7, 8, 43, 8 },
    { 8, 37, 6, 9, 43, 8, 10, 50, 10 },
    { 11, 54, 9, 12, 64, 11, 13, 75, 13 },
    { 12, 60, 10, 13, 72, 12, 14, 84, 14 },
    { 13, 67, 10, 14, 79, 13, 16, 93, 16 },
    { 16, 87, 13, 18, 105, 16, 19, 125, 19 },
    { 17, 95, 14, 19, 115, 17, 20, 137, 20 },
    { 18, 103, 14, 20, 125, 18, 22, 149, 22 },
    { 19, 111, 15, 21, 135, 19, 23, 162, 23 },
    { 20, 119, 16, 22, 146, 20, 24, 176, 24 },
    { 23, 146, 18, 25, 181, 23, 28, 221, 28 },
    { 24, 156, 19, 26, 194, 24, 29, 238, 29 },
    { 25, 167, 20, 27, 208, 25, 30, 255, 30 },
    { 26, 177, 21, 29, 222, 26, 31, 274, 31 },
    { 27, 188, 22, 30, 237, 27, 32, 293, 32 },
    { 30, 224, 24, 33, 285, 30, 36, 358, 36 },
    { 31, 237, 25, 34, 303, 31, 37, 381, 37 },
    { 32, 251, 26, 35, 322, 32, 38, 406, 38 },
    { 33, 265, 26, 36, 341, 33, 40, 433, 40 },
    { 34, 279, 27, 37, 361, 34, 41, 460, 41 },
    { 35, 295, 28, 38, 383, 35, 42, 490, 42 },
    { 36, 310, 29, 40, 405, 36, 43, 520, 43 },
    { 39, 362, 31, 43, 478, 39, 47, 622, 47 },
    { 40, 380, 32, 44, 504, 40, 48, 660, 48 },
    { 41, 399, 33, 45, 532, 41, 49, 699, 49 },
    { 42, 419, 34, 46, 561, 42, 50, 741, 50 },
    { 43, 440, 34, 47, 592, 43, 52, 784, 52 },
    { 44, 462, 35, 48, 623, 44, 53, 830, 53 },
    { 45, 484, 36, 50, 657, 45, 54, 879, 54 },
    { 49, 583, 39, 54, 806, 49, 59, 1099, 59 },
    { 50, 611, 40, 55, 848, 50, 60, 1161, 60 },
    { 51, 639, 41, 56, 891, 51, 61, 1227, 61 },
    { 52, 669, 42, 57, 937, 52, 62, 1296, 62 },
    { 53, 699, 42, 58, 984, 53, 64, 1368, 64 },
    { 54, 731, 43, 59, 1034, 54, 65, 1445, 65 },
    { 55, 765, 44, 61, 1086, 55, 66, 1525, 66 },
    { 56, 799, 45, 62, 1141, 56, 67, 1610, 67 },
    { 57, 835, 46, 63, 1198, 57, 68, 1698, 68 },
    { 61, 994, 49, 67, 1454, 61, 73, 2103, 73 },
    { 62, 1038, 50, 68, 1525, 62, 74, 2217, 74 },
    { 63, 1083, 51, 69, 1600, 63, 76, 2338, 76 },
    { 64, 1132, 51, 70, 1678, 64, 77, 2465, 77 },
    { 65, 1180, 52, 72, 1760, 65, 78, 2598, 78 },
    { 66, 1231, 53, 73, 1846, 66, 79, 2738, 79 },
    { 67, 1284, 54, 74, 1935, 67, 80, 2886, 80 },
    { 68, 1340, 54, 75, 2029, 68, 82, 3041, 82 },
    { 69, 1397, 55, 76, 2127, 69, 83, 3204, 83 },
    { 70, 1457, 56, 77, 2229, 70, 84, 3337, 84 },
    { 74, 1722, 59, 81, 2688, 74, 89, 4158, 89 },
    { 75, 1795, 60, 83, 2817, 75, 90, 4379, 90 },
    { 76, 1870, 61, 84, 2951, 76, 91, 4612, 91 },
    { 77, 1949, 62, 85, 3091, 77, 92, 4857, 92 },
    { 78, 2031, 62, 86, 3238, 78, 94, 5115, 94 },
    { 79, 2116, 63, 87, 3391, 79, 95, 5386, 95 },
    { 80, 2205, 64, 88, 3552, 80, 96, 5671, 96 },
    { 81, 2294, 65, 89, 3720, 81, 97, 5971, 97 },
    { 82, 2393, 66, 90, 3896, 82, 98, 6287, 98 },
    { 83, 2493, 66, 91, 4080, 83, 100, 6619, 100 },
    { 87, 2933, 69, 96, 4903, 87, 104, 8129, 104 },
    { 88, 3055, 70, 97, 5133, 88, 106, 8557, 106 },
    { 89, 3181, 71, 98, 5374, 89, 107, 9008, 107 },
    { 90, 3312, 72, 99, 5626, 90, 108, 9481, 108 },
    { 91, 3448, 73, 100, 5889, 91, 109, 9979, 109 },
    { 92, 3590, 74, 101, 6165, 92, 110, 10503, 110 },
    { 93, 3738, 74, 102, 6453, 93, 112, 11055, 112 },
    { 94, 3891, 75, 103, 6755, 94, 113, 11635, 113 },
    { 95, 4051, 76, 105, 7070, 95, 114, 12245, 114 },
    { 96, 4217, 77, 106, 7400, 96, 115, 12887, 115 },
    { 99, 4756, 79, 109, 8483, 99, 119, 15020, 119 },
    { 100, 4921, 80, 110, 8809, 100, 120, 15655, 120 },
    { 100, 5092, 81, 110, 9148, 101, 120, 16317, 121 },
    { 101, 5269, 82, 111, 9499, 102, 121, 17007, 122 },
    { 101, 5451, 82, 112, 9864, 103, 122, 17725, 124 },
    { 102, 5640, 83, 112, 10242, 104, 122, 18474, 125 },
    { 103, 5835, 84, 113, 10635, 105, 123, 19254, 126 },
    { 103, 6037, 85, 114, 11043, 106, 124, 20067, 127 },
    { 104, 6245, 86, 114, 11467, 107, 125, 20914, 128 },
    { 104, 6461, 86, 115, 11906, 108, 125, 21796, 130 },
    { 106, 7153, 89, 117, 13326, 111, 127, 24673, 133 },
    { 107, 7400, 90, 117, 13838, 112, 128, 25713, 134 },
    { 107, 7655, 90, 118, 14368, 113, 129, 26797, 135 },
    { 108, 7919, 91, 119, 14917, 114, 130, 27927, 137 },
    { 109, 8191, 92, 119, 15488, 115, 130, 29104, 138 },
    { 109, 8473, 93, 120, 16080, 116, 131, 30331, 139 },
    { 110, 8765, 94, 121, 16695, 117, 132, 31609, 140 },
    { 110, 9066, 94, 121, 17334, 118, 132, 32940, 142 },
    { 111, 9378, 95, 122, 17996, 119, 133, 34328, 143 },
    { 112, 9689, 96, 123, 18655, 120, 134, 35705, 144 }
};

for i, v in ipairs(v287) do
    v287[i] = table.freeze(v);
end;

u2.PROTOCOL_STATS = table.freeze(v287);
u2.PROTOCOL_ATK_WEIGHT = 3;
u2.PROTOCOL_SPD_WEIGHT = 0.5;
local v288 = 0;
local u289 = {};

for i = 0, u2.CW_MAX_DIV do
    u289[i] = v288 + 1;
    v288 = v288 + u2.CW_DIVISIONS[i].steps;
    local _ = i;
end;

u2.PROTOCOL_MAX_INDEX = v288;

function u2.ProtocolIndex(p290: number, p291: number) -- Line: 3286
    -- upvalues: u2 (copy), u289 (copy)
    local v292 = (typeof(p290) ~= "number" or p290 ~= p290) and 0 or p290;
    local math_floor_ret = math.floor(v292);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u2.CW_MAX_DIV);
    local v293 = u2.CW_DIVISIONS[math_clamp_ret];
    local v294 = (typeof(p291) ~= "number" or p291 ~= p291) and 1 or p291;
    local math_floor_ret2 = math.floor(v294);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, v293.steps);

    return u289[math_clamp_ret] + math_clamp_ret2 - 1;
end;

function u2.ProtocolFromIndex(p295: number) -- Line: 3293
    -- upvalues: u2 (copy), u289 (copy)
    local v296 = (typeof(p295) ~= "number" or p295 ~= p295) and 1 or p295;
    local math_floor_ret = math.floor(v296);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u2.PROTOCOL_MAX_INDEX);

    for i = u2.CW_MAX_DIV, 0, -1 do
        if u289[i] <= math_clamp_ret then
            return i, math_clamp_ret - u289[i] + 1;
        end;

        local _ = i;
    end;

    return 0, 1;
end;

u2.TIER_PROTOCOL_RANGE = table.freeze({
    glimmer = table.freeze({ 0, 1 }),
    ember = table.freeze({ 2, 3 }),
    flare = table.freeze({ 4, 4 }),
    beacon = table.freeze({ 5, 6 }),
    starfire = table.freeze({ 7, 7 }),
    eclipse = table.freeze({ 8, 8 })
});

function u2.TierForDiv(p297: number) -- Line: 3313
    -- upvalues: u2 (copy)
    local v298 = (typeof(p297) ~= "number" or p297 ~= p297) and 0 or p297;
    local math_floor_ret = math.floor(v298);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u2.CW_MAX_DIV);

    for _, v in ipairs(u2.STANDARD_TIERS) do
        local v299 = u2.TIER_PROTOCOL_RANGE[v.key];

        if v299 and (v299[1] <= math_clamp_ret and math_clamp_ret <= v299[2]) then
            return v;
        end;
    end;

    return u2.STANDARD_TIERS[1];
end;

function u2.TierProtocolSpan(p300: string) -- Line: 3325
    -- upvalues: u2 (copy)
    local v301 = u2.TIER_PROTOCOL_RANGE[p300] or u2.TIER_PROTOCOL_RANGE.glimmer;

    return u2.ProtocolIndex(v301[1], 1), u2.ProtocolIndex(v301[2], u2.CW_DIVISIONS[v301[2]].steps);
end;

function u2.TierProtocolLabel(p302: string) -- Line: 3331
    -- upvalues: u2 (copy)
    local v303 = u2.TIER_PROTOCOL_RANGE[p302] or u2.TIER_PROTOCOL_RANGE.glimmer;

    if v303[1] == v303[2] then
        return string.format("A%d", v303[1]);
    end;

    return string.format("A%d-A%d", v303[1], v303[2]);
end;

function u2.ProtocolPlane(p304: number, p305: boolean) -- Line: 3341
    return p305 and 3 or (typeof(p304) == "number" and p304 >= 3 and 2 or 1);
end;

function u2.AscensionDiv(p306) -- Line: 3347
    -- upvalues: u2 (copy)
    local v307;

    if typeof(p306) == "number" and p306 == p306 then
        local math_floor_ret = math.floor(p306);
        v307 = math.clamp(math_floor_ret, 0, u2.CW_MAX_DIV);
    else
        v307 = 0;
    end;

    return u2.CW_DIVISIONS[v307] or u2.CW_DIVISIONS[0];
end;

function u2.AscensionCode(p308: number, p309: number) -- Line: 3352
    -- upvalues: u2 (copy)
    local v310 = u2.AscensionDiv(p308);
    local v311 = (typeof(p309) ~= "number" or p309 ~= p309) and 1 or p309;
    local math_floor_ret = math.floor(v311);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, v310.steps);

    return string.format("%s-%d", v310.code, math_clamp_ret);
end;

function u2.CurrencyWarsVitality(p312: number, p313: number, p314: number, p315: number?) -- Line: 3358
    if typeof(p312) ~= "number" or (p312 <= 0 or (typeof(p314) ~= "number" or p314 <= 0)) then
        return 0;
    end;

    local v316 = (typeof(p313) ~= "number" or p313 <= 0) and 500 or p313;
    local math_max_ret = math.max(1, v316);
    local v317 = typeof(p315) ~= "number" and 0 or p315;
    local math_floor_ret = math.floor(v317);
    local v318 = math.max(0, math_floor_ret) * 35;
    local v319 = (math.max(0, p314 - 1) * math_max_ret + math.clamp(p312, 0, math_max_ret)) / (math_max_ret * 3) * 100 + 0.5;
    local v320 = math.floor(v319) - v318;

    return math.clamp(v320, 1, 100);
end;

function u2.CurrencyWarsStars(p321: number, p322: boolean) -- Line: 3369
    return p322 and (typeof(p321) == "number" and (p321 == p321 and p321 > 0) and (p321 >= 70 and 3 or (p321 >= 40 and 2 or 1)) or 0) or 0;
end;

function u2.AdvanceAscension(p323: number, p324: number, p325: boolean, p326: number, p327: boolean) -- Line: 3379
    -- upvalues: u2 (copy)
    local v328 = u2.AscensionDiv(p323);
    local div = v328.div;
    local v329 = (typeof(p324) ~= "number" or p324 ~= p324) and 1 or p324;
    local math_floor_ret = math.floor(v329);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, v328.steps);
    local v330 = p325 == true;
    local v331 = (typeof(p326) ~= "number" or p326 ~= p326) and 0 or p326;
    local math_floor_ret2 = math.floor(v331);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 3);

    if math_clamp_ret2 <= 0 then
        return {
            stepsGained = 0,
            promotedDiv = false,
            ascensionCleared = false,
            ascensionUnlocked = false,
            newDiv = div,
            newStep = math_clamp_ret,
            ascPending = v330
        };
    end;

    if p327 and (v330 and div < u2.CW_MAX_DIV) then
        return {
            newStep = 1,
            ascPending = false,
            stepsGained = 1,
            promotedDiv = true,
            ascensionCleared = true,
            ascensionUnlocked = false,
            newDiv = div + 1
        };
    end;

    if v330 then
        return {
            ascPending = true,
            stepsGained = 0,
            promotedDiv = false,
            ascensionCleared = false,
            ascensionUnlocked = false,
            newDiv = div,
            newStep = v328.steps
        };
    end;

    local v332 = false;
    local v333 = 0;
    local v334 = false;

    for i = 1, math_clamp_ret2 do
        local v335 = u2.AscensionDiv(div);
        local v336;

        if math_clamp_ret < v335.steps then
            math_clamp_ret = math_clamp_ret + 1;
            v333 = v333 + 1;

            if math_clamp_ret == v335.steps and (v335.ascensionGate and div < u2.CW_MAX_DIV) then
                v330 = true;
                v332 = true;
                break;
            end;

            v336 = i;
        else
            if div >= u2.CW_MAX_DIV then
                break;
            end;

            if v335.ascensionGate then
                v330 = true;
                v332 = true;
                break;
            end;

            div = div + 1;
            v333 = v333 + 1;
            v336 = i;
            math_clamp_ret = 1;
            v334 = true;
        end;
    end;

    return {
        ascensionCleared = false,
        newDiv = div,
        newStep = math_clamp_ret,
        ascPending = v330,
        stepsGained = v333,
        promotedDiv = v334,
        ascensionUnlocked = v332
    };
end;

function u2.CurrencyWarsScale(p337: number, p338: number, p339: number, p340: boolean, p341: boolean?, p342: boolean?, p343: number?) -- Line: 3470
    -- upvalues: u2 (copy)
    local v344 = (typeof(p337) ~= "number" or p337 ~= p337) and 0 or p337;
    local math_floor_ret = math.floor(v344);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u2.CW_MAX_DIV);
    local v345 = u2.AscensionDiv(math_clamp_ret);
    local v346 = (typeof(p338) ~= "number" or p338 ~= p338) and 1 or p338;
    local math_floor_ret2 = math.floor(v346);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, v345.steps);

    if p341 == true and math_clamp_ret < u2.CW_MAX_DIV then
        math_clamp_ret = math_clamp_ret + 1;
        v345 = u2.AscensionDiv(math_clamp_ret);
        math_clamp_ret2 = 1;
    end;

    local v347 = (typeof(p339) ~= "number" or p339 ~= p339) and 1 or p339;
    local math_floor_ret3 = math.floor(v347);
    local math_max_ret = math.max(1, math_floor_ret3);
    local v348 = (typeof(p343) ~= "number" or p343 ~= p343) and 1 or p343;
    local math_floor_ret4 = math.floor(v348);
    local math_max_ret2 = math.max(1, math_floor_ret4);
    local v349 = u2.ProtocolPlane(math_max_ret, p340 == true);
    local v350 = u2.PROTOCOL_STATS[u2.ProtocolIndex(math_clamp_ret, math_clamp_ret2)];
    local v351 = (v349 - 1) * 3;
    local v352 = math_clamp_ret2 - 1;
    local v353 = 1 + v350[v351 + 2] / 100;
    local v354 = 1 + v350[v351 + 1] / 100 * u2.PROTOCOL_ATK_WEIGHT;
    local v355 = 1 + v350[v351 + 3] / 100 * u2.PROTOCOL_SPD_WEIGHT;
    local v356 = v345.baseDef + math.min(v352, 20) * 10 + (math_max_ret - 1) * 20 + (math_max_ret2 - 1) * 10;
    local v357 = (v345.toughBase or 1) + math.min(v352, 20) * 0.02;

    if p342 == true then
        v353 = v353 * 1.45;
        v354 = v354 * 1.28;
        v355 = v355 * 1.18;
        v356 = v356 + 60;
        v357 = v357 * 1.2;
    end;

    return {
        hpMult = math.floor(v353 * 100 + 0.5) / 100,
        dmgMult = math.floor(v354 * 100 + 0.5) / 100,
        defBonus = math.floor(v356 + 0.5),
        spdMult = math.floor(v355 * 100 + 0.5) / 100,
        toughMult = math.floor(v357 * 100 + 0.5) / 100
    };
end;

u2.CW_AFFIXES = table.freeze({
    table.freeze({
        id = "follower_might",
        name = "Follower Enhancement: Vanguard",
        shortName = "Vanguard Foes",
        category = "follower",
        danger = 1,
        desc = "Non-boss enemies gain +25% HP and +15% ATK.",
        shortDesc = "Non-boss foes +25% HP, +15% ATK"
    }),
    table.freeze({
        id = "follower_bastion",
        name = "Follower Enhancement: Ironhide",
        shortName = "Ironhide Foes",
        category = "follower",
        danger = 2,
        desc = "Non-boss enemies gain +45% DEF and +20% Toughness.",
        shortDesc = "Non-boss foes +45% DEF, +20% Toughness"
    }),
    table.freeze({
        id = "follower_haste",
        name = "Follower Enhancement: Relentless",
        shortName = "Relentless Foes",
        category = "follower",
        danger = 2,
        desc = "Non-boss enemies attack +20% faster and move +15% faster.",
        shortDesc = "Non-boss foes +20% ATK SPD, +15% Move"
    }),
    table.freeze({
        id = "boss_tyrant",
        name = "Boss Enhancement: Sovereign",
        shortName = "Sovereign Boss",
        category = "boss",
        danger = 3,
        desc = "The Boss gains +35% HP, +25% ATK, and +35% DEF.",
        shortDesc = "Boss +35% HP, +25% ATK, +35% DEF"
    }),
    table.freeze({
        id = "boss_aegis",
        name = "Boss Enhancement: Refracted Shell",
        shortName = "Refracted Boss",
        category = "boss",
        danger = 3,
        desc = "Boss Elemental Shield is +50% stronger and triggers a phase earlier.",
        shortDesc = "Boss Shield +50% stronger & earlier"
    }),
    table.freeze({
        id = "plane1_surge",
        name = "Room I Enhancement: Ambush",
        shortName = "Room I Ambush",
        category = "room",
        danger = 1,
        desc = "Room 1 enemies gain +30% HP, +20% ATK, and a guaranteed Elite.",
        shortDesc = "Room 1 foes +30% HP, +20% ATK & Elite"
    }),
    table.freeze({
        id = "plane2_fortress",
        name = "Room II Enhancement: Bastion",
        shortName = "Room II Bastion",
        category = "room",
        danger = 1,
        desc = "Room 2 enemies gain +35% HP and +50% DEF.",
        shortDesc = "Room 2 foes +35% HP, +50% DEF"
    }),
    table.freeze({
        id = "plane3_frenzy",
        name = "Room III Enhancement: Overdrive",
        shortName = "Room III Overdrive",
        category = "room",
        danger = 2,
        desc = "Room 3 enemies gain +40% HP, +25% ATK, and +20% SPD.",
        shortDesc = "Room 3 foes +40% HP, +25% ATK, +20% SPD"
    }),
    table.freeze({
        id = "corr_siphon",
        name = "Corrosion: Hemorrhage",
        shortName = "Corrosion: Heal -40%",
        category = "corrosion",
        danger = 2,
        desc = "Unremovable debuff: All player healing is reduced by 40%.",
        shortDesc = "Unremovable: Player healing -40%"
    }),
    table.freeze({
        id = "corr_fragile",
        name = "Corrosion: Shattered Guard",
        shortName = "Corrosion: Fragile",
        category = "corrosion",
        danger = 3,
        desc = "Unremovable debuff: Players take +25% damage and -15% Max HP.",
        shortDesc = "Unremovable: +25% DMG taken, -15% HP"
    }),
    table.freeze({
        id = "corr_decay",
        name = "Corrosion: Abyssal Rot",
        shortName = "Corrosion: Rot",
        category = "corrosion",
        danger = 2,
        desc = "Unremovable debuff: Hits inflict 3s Bleed and +0.25s Dash cooldown.",
        shortDesc = "Unremovable: 3s Bleed on hit, +0.25s Dash"
    }),
    table.freeze({
        id = "ward_reaction_proof",
        name = "Null-Reaction Shell",
        shortName = "Reaction-Proof Shell",
        category = "ward",
        danger = 3,
        desc = "Enemies resist 40% of Elemental Reaction DMG until Weakness Broken.",
        shortDesc = "Foes resist 40% Reaction DMG until Broken"
    }),
    table.freeze({
        id = "ward_prismatic",
        name = "Prismatic Ward",
        shortName = "Prismatic Ward",
        category = "ward",
        danger = 3,
        desc = "Raw single-element hits deal -45% DMG; any Reaction strips ward for 5s.",
        shortDesc = "Raw hits -45% DMG; Reactions strip 5s"
    }),
    table.freeze({
        id = "ward_adaptive",
        name = "Elemental Nullifier",
        shortName = "Elemental Nullifier",
        category = "ward",
        danger = 2,
        desc = "Elites & Bosses resist 80% of 1 random Element until Weakness Broken.",
        shortDesc = "Elites/Boss 80% RES to 1 Element until Broken"
    })
});
local u358 = {};

for _, v in ipairs(u2.CW_AFFIXES) do
    u358[v.id] = v;
end;

function u2.AffixById(p359) -- Line: 3609
    -- upvalues: u358 (copy)
    if typeof(p359) == "string" then
        return u358[p359];
    end;

    return nil;
end;

function u2.RollRunAffixes(p360: number, p361: boolean?) -- Line: 3616
    -- upvalues: u2 (copy)
    local v362 = u2.AscensionDiv(p360);
    local v363;

    if p361 == true then
        v363 = math.clamp(v362.affixCount + 1, 3, 4);
    else
        v363 = v362.affixCount;
    end;

    if v363 <= 0 then
        return {};
    end;

    local u364 = {};
    local u365 = {};
    local u366 = false;

    local function pickFrom(p367: table?) -- Line: 3625
        -- upvalues: u2 (ref), u365 (copy), u366 (ref), u364 (copy)
        local v368 = {};

        for _, v in ipairs(u2.CW_AFFIXES) do
            if not (u365[v.id] or u366 and v.category == "room" or p367 ~= nil and p367[v.category] ~= true) then
                table.insert(v368, v);
            end;
        end;

        if #v368 == 0 then
            return false;
        end;

        local v369 = v368[math.random(#v368)];
        u365[v369.id] = true;

        if v369.category == "room" then
            u366 = true;
        end;

        table.insert(u364, v369);

        return true;
    end;

    pickFrom({
        follower = true,
        boss = true,
        room = true,
        corrosion = true
    });

    if #u364 < v363 then
        if v362.div >= 4 or p361 == true then
            pickFrom({
                ward = true
            });
        else
            pickFrom({
                ward = true,
                corrosion = true
            });
        end;
    end;

    while #u364 < v363 and pickFrom(nil) do

    end;

    return u364;
end;

function u2.RollFrenziedRooms(p370: number, p371: number, p372: number) -- Line: 3659
    local v373 = {};
    local v374 = typeof(p372) ~= "number" and 0 or p372;
    local math_floor_ret = math.floor(v374);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret <= 0 then
        return v373;
    end;

    local math_min_ret = math.min(p370, p371 - 1);

    if math_min_ret < 1 then
        return v373;
    end;

    local v375 = {};

    for i = 1, math_min_ret do
        table.insert(v375, i);
        local _ = i;
    end;

    for i = 1, math.min(math_max_ret, #v375) do
        local math_random_ret = math.random(#v375);
        local table_remove_ret = table.remove(v375, math_random_ret);
        local v376;

        if table_remove_ret then
            v373[table_remove_ret] = true;
            v376 = i;
        else
            v376 = i;
        end;
    end;

    return v373;
end;

u2.TIER_DEF_BONUS = table.freeze({
    glimmer = 0,
    ember = 20,
    flare = 45,
    beacon = 80,
    starfire = 130,
    eclipse = 200,
    chill1 = 0,
    chill2 = 15,
    chill3 = 35,
    chill4 = 60,
    chill5 = 90
});

function u2.MobDefense(p377: table?, p378: string?, p379: string?, p380: number?, p381: number?, p382: number?, p383: boolean?, p384: table?, p385: number?) -- Line: 3682
    -- upvalues: u2 (copy)
    if not (p377 and (p377.key ~= "chest" and p377.key ~= "vault_chest")) then
        return 0;
    end;

    local v386 = p377.baseDef or (p377.boss and 200 or 75);
    local v387 = typeof(p378) ~= "string" and "glimmer" or p378;
    local v388 = u2.TIER_DEF_BONUS[v387] or 0;
    local v389 = (p379 ~= "chill" or (typeof(p380) ~= "number" or p380 <= 0)) and 0 or math.floor(p380) * 20;
    local v390 = typeof(p381) ~= "number" and 1 or p381;
    local math_floor_ret = math.floor(v390);
    local math_max_ret = math.max(1, math_floor_ret);
    local v391 = (typeof(p385) ~= "number" or p385 <= 1) and 0 or (math.floor(p385) - 1) * 10;
    local v392 = (typeof(p382) ~= "number" or p382 <= 0) and 0 or p382;
    local v393 = 1;

    if typeof(p384) == "table" then
        if not p377.boss and p384.follower_bastion then
            v393 = v393 + 0.45;
        end;

        if p377.boss and p384.boss_tyrant then
            v393 = v393 + 0.35;
        end;

        if math_max_ret == 2 and p384.plane2_fortress then
            v393 = v393 + 0.5;
        end;
    end;

    local math_floor_ret2 = math.floor((v386 + v388 + v389 + (math_max_ret - 1) * 12 + v391 + v392 + (p383 == true and 45 or 0)) * v393 + 0.5);

    return math.max(0, math_floor_ret2);
end;

function u2.ToughnessScale(p394: any, p395: any, p396: any, p397: number?, p398: number?, p399: number?, p400: number?) -- Line: 3716
    -- upvalues: u2 (copy)
    local v401 = u2.Difficulty(p394);
    local v402 = u2.Mode(p395 or v401.mode);
    local v403;

    if v402.key == "chill" then
        v403 = u2.Corruption(p396);
    else
        v403 = u2.CORRUPTION_LEVELS[0];
    end;

    local v404 = typeof(p397) ~= "number" and 1 or p397;
    local math_floor_ret = math.floor(v404);
    local math_max_ret = math.max(1, math_floor_ret);
    local v405 = typeof(p398) ~= "number" and 1 or p398;
    local math_floor_ret2 = math.floor(v405);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local v406 = typeof(p399) ~= "number" and 1 or p399;
    local math_floor_ret3 = math.floor(v406);
    local math_clamp_ret = math.clamp(math_floor_ret3, 1, u2.PARTY_MAX);
    local v407 = math.max(0, v401.index - 1) * 0.1 + 1 + (v402.key ~= "chill" and 0 or v403.level * 0.08);
    local v408 = (typeof(p400) ~= "number" or p400 <= 0) and 1 or p400;

    return math.floor(v407 * (((math_max_ret - 1) * 0.08 + 1) * ((math_max_ret2 - 1) * 0.06 + 1)) * ((math_clamp_ret - 1) * 0.25 + 1) * v408 * 100 + 0.5) / 100;
end;

u2.PET_TEAM_MAX = 3;
u2.PET_SWAP_COOLDOWN = 0.85;
u2.PET_SWAP_STRIKE_CD = 2.2;
u2.PET_SKILL_COOLDOWN = 4.5;
u2.PET_BURST_COOLDOWN = 8;
u2.PET_SKILL_RANGE = 13.5;
u2.PET_SKILL_AOE = 4.6;
u2.PET_OFFFIELD_ENERGY_SHARE = 0.4;
u2.PET_BEACON_BUFF_DUR = 6;
local u409 = {
    Melt = "MELT!",
    Vaporize = "VAPOR!",
    Freeze = "FREEZE!",
    Overload = "OVERLD!",
    ElectroCharged = "SHOCK!",
    Superconduct = "SCOND!",
    Burning = "BURN!",
    Quicken = "QUICK!",
    Bloom = "BLOOM!",
    Hyperbloom = "HYPER!",
    Burgeon = "BURGE!",
    Swirl = "SWIRL!",
    Shatter = "SHATT!",
    Crystallize = "CRYST!",
    QuantumCollapse = "COLLAP!"
};

function u2.PetTeamAttackMult(p410: number?, p411: number?, p412: number?) -- Line: 3783
    local v413 = (typeof(p410) ~= "number" or p410 ~= p410) and 120 or math.max(0, p410);
    local v414;

    if typeof(p411) == "number" and p411 == p411 then
        local math_floor_ret = math.floor(p411);
        v414 = math.clamp(math_floor_ret, 1, 60);
    else
        v414 = 1;
    end;

    local v415 = (typeof(p412) ~= "number" or p412 ~= p412) and 4 or math.floor(p412);
    local v416 = (math.min(60, v414) * 0.006 + 0.85 + (v415 >= 5 and 0.14 or 0) + math.clamp((v413 - 120) / 1400, 0, 0.55)) * 1000 + 0.5;
    local v417 = math.floor(v416) / 1000;

    return math.clamp(v417, 0.85, 1.9);
end;

function u2.PetRoleSkillEffect(p418: string?) -- Line: 3794
    return p418 == "Flare" and {
        dmgMult = 1.45,
        toughness = 22,
        healPct = 0,
        shieldPct = 0,
        surgePct = 0
    } or (p418 == "Mender" and {
        dmgMult = 1.05,
        toughness = 14,
        healPct = 0.08,
        shieldPct = 0,
        surgePct = 0
    } or (p418 == "Bulwark" and {
        dmgMult = 1.05,
        toughness = 18,
        healPct = 0,
        shieldPct = 0.12,
        surgePct = 0
    } or (p418 == "Beacon" and {
        dmgMult = 1.15,
        toughness = 16,
        healPct = 0,
        shieldPct = 0,
        surgePct = 0.15
    } or {
        dmgMult = 1.2,
        toughness = 16,
        healPct = 0,
        shieldPct = 0,
        surgePct = 0
    })));
end;

function u2.BestReactionForAura(p419: string?, p420: string?) -- Line: 3807
    -- upvalues: ElementalReactions (copy), u409 (copy)
    if typeof(p419) ~= "string" or (p419 == "" or (typeof(p420) ~= "string" or p420 == "")) then
        return nil;
    end;

    local v421 = ElementalReactions.Resolve(p419, p420);

    return v421 and {
        key = v421.key,
        shortTag = u409[v421.key] or "REACT!",
        color = v421.color
    } or nil;
end;

u2.PET_BASIC_BASE_CD = 1.15;
u2.PET_BASIC_MIN_CD = 0.38;
u2.PET_BASIC_MAX_CD = 1.55;
u2.PET_BASIC_IDLE_MULT = 1.25;
u2.PET_BASIC_RANGE = 13.5;
u2.PET_FYREFLY_ID = 17106;
u2.PET_RACCOON_ID = 17108;
u2.PET_COMBUSTION_DURATION = 14;
u2.PET_COMBUSTION_SPD = 70;
u2.PET_COMBUSTION_R5_SPD = 10;
u2.PET_COMBUSTION_BREAK_EFF = 0.5;
u2.PET_COMBUSTION_R6_BREAK_EFF = 0.5;
u2.PET_COMBUSTION_BREAK_DMG = 0.25;
u2.PET_COMBUSTION_R5_BREAK_DMG = 0.1;
u2.PET_COMBUSTION_R6_FIRE_RES_PEN = 0.2;
u2.PET_COMBUSTION_DR = 0.2;
u2.PET_COMBUSTION_R2_EXTEND = 1.5;
u2.PET_COMBUSTION_R2_MAX_EXTENDS = 3;
u2.PET_COMBUSTION_R2_ICD = 3.5;
u2.PET_RACCOON_ENCORE_DUR = 12;
u2.PET_RACCOON_ENCORE_BREAK = 0.45;
u2.BOSS_TOUGH_PET_OFFWEAK_MULT = 0.4;

function u2.PetBuildCombatStats(p422: table, p423: number?, p424: number?, p425: number?, p426: number?, p427: boolean?, p428: boolean?) -- Line: 3876
    -- upvalues: u2 (copy)
    local v429 = tonumber(p422.atk) or 150;
    local math_max_ret = math.max(80, v429);
    local v430 = tonumber(p422.level) or 1;
    local math_floor_ret = math.floor(v430);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 60);
    local v431 = tonumber(p422.resonance) or 0;
    local math_floor_ret2 = math.floor(v431);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 6);
    local v432 = tonumber(p422.elemDmg) or 0;
    local math_max_ret2 = math.max(0, v432);
    local v433 = tonumber(p422.breakDmg) or 0;
    local math_max_ret3 = math.max(0, v433);
    local v434 = p422.id == u2.PET_FYREFLY_ID;
    local v435;

    if v434 then
        v435 = p427 == true;
    else
        v435 = v434;
    end;

    if v434 then
        local v436 = math_clamp_ret * 15 + 180;

        if v436 < math_max_ret then
            local v437 = math.floor((math_max_ret - v436) / 20) * 0.012;
            math_max_ret3 = math_max_ret3 + math.min(0.8, v437);
        end;
    end;

    if v435 then
        math_max_ret3 = math_max_ret3 + (u2.PET_COMBUSTION_BREAK_DMG + (math_clamp_ret2 < 5 and 0 or u2.PET_COMBUSTION_R5_BREAK_DMG));
    end;

    if p428 == true then
        math_max_ret3 = math_max_ret3 + u2.PET_RACCOON_ENCORE_BREAK;
    end;

    local v438 = tonumber(p423) or u2.BASE.damage;
    local v439 = (math.max(1, v438 / u2.BASE.damage) - 1) * 0.6 + 1;
    local v440 = tonumber(p426) or 0;
    local math_max_ret4 = math.max(0, v440);
    local math_floor_ret3 = math.floor(math_max_ret / 11.5 * (math_max_ret2 + 1) * v439 * (math_max_ret4 + 1) + 0.5);
    local math_max_ret5 = math.max(10, math_floor_ret3);
    local v441 = tonumber(p424) or u2.BASE.crit;
    local math_max_ret6 = math.max(0, v441 - u2.BASE.crit);
    local v442 = tonumber(p425) or u2.BASE.critDamage;
    local math_max_ret7 = math.max(0, v442 - u2.BASE.critDamage);
    local v443 = tonumber(p422.critRate) or 0.05;
    local v444 = math.clamp(v443, 0, 1) * 100 + math_max_ret6 * 0.35 + math_max_ret4 * 100;
    local math_clamp_ret3 = math.clamp(v444, 0, 100);
    local v445 = tonumber(p422.critDmg) or 1.5;
    local v446 = math.max(1.25, v445) * 100 + math_max_ret7 * 0.35;
    local math_max_ret8 = math.max(125, v446);
    local v447 = tonumber(p422.spd) or 100;
    local math_floor_ret4 = math.floor(v447 + (not v435 and 0 or u2.PET_COMBUSTION_SPD + (math_clamp_ret2 < 5 and 0 or u2.PET_COMBUSTION_R5_SPD)) + 0.5);
    local math_max_ret9 = math.max(40, math_floor_ret4);
    local math_clamp_ret4 = math.clamp(u2.PET_BASIC_BASE_CD * (100 / math_max_ret9), u2.PET_BASIC_MIN_CD, u2.PET_BASIC_MAX_CD);
    local v448 = not v435 and 0 or u2.PET_COMBUSTION_BREAK_EFF + (math_clamp_ret2 < 6 and 0 or u2.PET_COMBUSTION_R6_BREAK_EFF);
    local v449 = tonumber(p422.breakDefIgnore) or 0;
    local math_clamp_ret5 = math.clamp(v449, 0, 0.75);
    local v450 = (not v435 or math_clamp_ret2 < 6) and 0 or u2.PET_COMBUSTION_R6_FIRE_RES_PEN;
    local v451, v452;

    if v435 then
        v451 = math_max_ret3 >= 2.2 and 1.55 or (math_max_ret3 >= 1.2 and 1.1 or 0.75);
        local v453 = tonumber(p422.ultTraceLevel) or 1;
        local math_floor_ret5 = math.floor(v453);
        v452 = (math.clamp(math_floor_ret5, 1, 10) - 1) * 0.012 + 0.14 + (math_clamp_ret2 >= 5 and 0.1 or 0);
    else
        v451 = 0;
        v452 = 0;
    end;

    return {
        dmg = math_max_ret5,
        crit = math_clamp_ret3,
        cdmg = math_max_ret8,
        breakDmg = math_max_ret3,
        breakEff = v448,
        defIgnore = math_clamp_ret5,
        resPen = v450,
        spd = math_max_ret9,
        basicCd = math_clamp_ret4,
        sbTierMult = v451,
        combustionVuln = v452
    };
end;

function u2.PetSuperBreakDamage(p454: number, p455: number, p456: number, p457: number, p458: number?, p459: number?) -- Line: 3962
    local v460 = math.max(0, p456) / 42;
    local v461 = math.min(1.35, v460) + 0.85;
    local v462 = math.max(0, p455) + 1;
    local math_max_ret = math.max(0.5, p458 or 1);
    local math_max_ret2 = math.max(0.5, p459 or 1);
    local v463 = math.max(1, p454) * 1.15 * v462 * math.max(0.25, p457) * v461 * math_max_ret * math_max_ret2 + 0.5;
    local math_floor_ret = math.floor(v463);

    return math.max(1, math_floor_ret);
end;

return u2;