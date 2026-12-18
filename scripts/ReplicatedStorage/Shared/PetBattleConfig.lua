-- Decompiled with Potassium's decompiler.

local u1 = {};
local v2;

if script == nil then
    v2 = false;
else
    v2 = require(script.Parent.FireflyRelease).Enabled;
end;

local v3;

if script == nil then
    v3 = false;
else
    v3 = require(script.Parent.LunaraRelease).Enabled;
end;

local v4;

if script == nil then
    v4 = false;
else
    v4 = require(script.Parent.VesperRelease).Enabled;
end;

u1.ENABLED = true;
u1.UI_SHEET = "rbxassetid://80080888175196";
u1.UI_RECTS = table.freeze({
    BTN_BASIC = {
        x = 0,
        y = 0,
        w = 64,
        h = 64
    },
    BTN_SKILL = {
        x = 64,
        y = 0,
        w = 64,
        h = 64
    },
    BTN_ULT_IDLE = {
        x = 128,
        y = 0,
        w = 64,
        h = 64
    },
    BTN_ULT_READY = {
        x = 192,
        y = 0,
        w = 64,
        h = 64
    },
    BTN_SELECTED = {
        x = 256,
        y = 0,
        w = 64,
        h = 64
    },
    BAR_SLATE = {
        x = 320,
        y = 0,
        w = 96,
        h = 32
    },
    BAR_GOLD = {
        x = 320,
        y = 32,
        w = 96,
        h = 32
    },
    BAR_DANGER = {
        x = 416,
        y = 0,
        w = 96,
        h = 32
    },
    SP_EMPTY = {
        x = 416,
        y = 36,
        w = 24,
        h = 24
    },
    SP_LIT = {
        x = 444,
        y = 36,
        w = 24,
        h = 24
    },
    EL_FIRE = {
        x = 0,
        y = 72,
        w = 24,
        h = 24
    },
    EL_WATER = {
        x = 24,
        y = 72,
        w = 24,
        h = 24
    },
    EL_EARTH = {
        x = 48,
        y = 72,
        w = 24,
        h = 24
    },
    EL_AIR = {
        x = 72,
        y = 72,
        w = 24,
        h = 24
    }
});
u1.SKILL_ICONS = table.freeze({
    [900] = {
        basic = { 0, 104 },
        skill = { 24, 104 },
        ultimate = { 48, 104 }
    },
    [5156] = {
        basic = { 0, 104 },
        skill = { 72, 104 },
        ultimate = { 96, 104 }
    },
    [1378] = {
        basic = { 48, 136 },
        skill = { 120, 104 },
        ultimate = { 144, 104 }
    },
    [6036] = {
        basic = { 48, 136 },
        skill = { 168, 104 },
        ultimate = { 168, 104 }
    },
    [6800] = {
        basic = { 72, 136 },
        skill = { 192, 104 },
        ultimate = { 216, 104 }
    },
    [1350] = {
        basic = { 240, 104 },
        skill = { 216, 104 },
        ultimate = { 240, 104 }
    },
    [882] = {
        basic = { 96, 136 },
        skill = { 264, 104 },
        ultimate = { 0, 136 }
    },
    [1190] = {
        basic = { 96, 136 },
        skill = { 24, 136 },
        ultimate = { 24, 136 }
    },
    [17000] = {
        basic = { 96, 136 },
        skill = { 264, 104 },
        ultimate = { 0, 136 }
    },
    [17002] = {
        basic = { 0, 104 },
        skill = { 24, 104 },
        ultimate = { 48, 104 }
    },
    [17004] = {
        basic = { 72, 136 },
        skill = { 192, 104 },
        ultimate = { 216, 104 }
    },
    [17006] = {
        basic = { 48, 136 },
        skill = { 168, 104 },
        ultimate = { 168, 104 }
    },
    [17008] = {
        basic = { 96, 136 },
        skill = { 24, 136 },
        ultimate = { 24, 136 }
    },
    [17100] = {
        basic = { 96, 136 },
        skill = { 264, 104 },
        ultimate = { 0, 136 }
    },
    [17102] = {
        basic = { 48, 136 },
        skill = { 120, 104 },
        ultimate = { 144, 104 }
    },
    [17106] = {
        basic = { 0, 104 },
        skill = { 24, 104 },
        ultimate = { 48, 104 }
    },
    [17108] = {
        basic = { 240, 104 },
        skill = { 216, 104 },
        ultimate = { 240, 104 }
    },
    [17110] = {
        basic = { 48, 136 },
        skill = { 192, 104 },
        ultimate = { 144, 104 }
    },
    [17112] = v2 and {
        basic = { 96, 136 },
        skill = { 264, 104 },
        ultimate = { 0, 136 }
    } or nil,
    [17114] = v3 and {
        basic = { 48, 136 },
        skill = { 168, 104 },
        ultimate = { 96, 104 }
    } or nil,
    [17116] = v4 and {
        basic = { 96, 136 },
        skill = { 120, 104 },
        ultimate = { 144, 104 }
    } or nil
});
u1.ITEMS = table.freeze({
    CAGE = 3548,
    LEASH = 3552,
    TRAINER = 3554,
    CRISPR = 3668,
    MEDAL = 3672,
    WHISTLE = 3676
});
u1.MATERIALS = table.freeze({
    GUIDE = 17010,
    CORE = 17012,
    CRYSTAL = 17014,
    CREST = 17016,
    TOME_FIRE = 17018,
    TOME_WATER = 17020,
    TOME_EARTH = 17022,
    TOME_AIR = 17024,
    TOME_ICE = 17336,
    TOME_LIGHTNING = 17338,
    TOME_NATURE = 17340,
    TOME_QUANTUM = 17342
});
u1.TOME_BY_ELEMENT = table.freeze({
    Fire = 17018,
    Water = 17020,
    Earth = 17022,
    Air = 17024,
    Ice = 17336,
    Lightning = 17338,
    Nature = 17340,
    Quantum = 17342
});
local u5 = {
    [17010] = true,
    [17012] = true,
    [17014] = true,
    [17016] = true,
    [17018] = true,
    [17020] = true,
    [17022] = true,
    [17024] = true,
    [17336] = true,
    [17338] = true,
    [17340] = true,
    [17342] = true
};

function u1.IsPetMaterial(p6) -- Line: 113
    -- upvalues: u5 (copy)
    local v7;

    if typeof(p6) == "number" then
        v7 = u5[p6] == true;
    else
        v7 = false;
    end;

    return v7;
end;

u1.MIN_LEASH_SLOTS = 1;
u1.MAX_LEASH_SLOTS = 3;
u1.MAX_ENEMY_SLOTS = 5;
u1.MAX_CAGE_NAME = 20;
u1.START_SP = 3;
u1.MAX_SP = 5;
u1.AV_BASE = 10000;
u1.CYCLE_0_AV = 150;
u1.CYCLE_NEXT_AV = 100;
u1.TURN_TIMEOUT_SEC = 45;
u1.REWARDS = table.freeze({
    FIRST_WIN_GEMS = 500,
    REPEAT_WIN_GEMS = 100,
    DAILY_PAID_WINS = 5,
    XP_WIN = 80,
    XP_LOSS = 20
});
u1.ELEMENTS = table.freeze({
    Fire = {
        id = "Fire",
        name = "Fire",
        breakStatus = "Burn",
        breakLabel = "BURN",
        breakSummary = "Inflicts Burn DoT for 2 turns.",
        color = Color3.fromRGB(224, 90, 71),
        ink = Color3.fromRGB(255, 255, 255)
    },
    Water = {
        id = "Water",
        name = "Water",
        breakStatus = "Soak",
        breakLabel = "SOAK",
        breakSummary = "Drenches target (-15% SPD) and primes Water reactions for 2 turns.",
        color = Color3.fromRGB(72, 169, 230),
        ink = Color3.fromRGB(9, 31, 42)
    },
    Earth = {
        id = "Earth",
        name = "Earth",
        breakStatus = "DefDown",
        breakLabel = "SHATTER",
        breakSummary = "Deals extra Break damage and lowers DEF by 20% for 2 turns.",
        color = Color3.fromRGB(201, 151, 62),
        ink = Color3.fromRGB(9, 31, 42)
    },
    Air = {
        id = "Air",
        name = "Air",
        breakStatus = "WindShear",
        breakLabel = "WIND SHEAR",
        breakSummary = "Applies stackable Wind Shear DoT for 2 turns.",
        color = Color3.fromRGB(88, 196, 139),
        ink = Color3.fromRGB(9, 31, 42)
    },
    Ice = {
        id = "Ice",
        name = "Ice",
        breakStatus = "Freeze",
        breakLabel = "FREEZE",
        breakSummary = "Freezes target for 1 turn, then advances them 50% on thaw.",
        color = Color3.fromRGB(118, 224, 255),
        ink = Color3.fromRGB(9, 31, 42)
    },
    Lightning = {
        id = "Lightning",
        name = "Lightning",
        breakStatus = "Shock",
        breakLabel = "SHOCK",
        breakSummary = "Inflicts high-voltage Shock DoT for 2 turns.",
        color = Color3.fromRGB(178, 108, 255),
        ink = Color3.fromRGB(255, 255, 255)
    },
    Nature = {
        id = "Nature",
        name = "Nature",
        breakStatus = "Entwine",
        breakLabel = "ENTWINE",
        breakSummary = "Vines deal Nature DoT and slow the target by 12% for 2 turns.",
        color = Color3.fromRGB(84, 212, 92),
        ink = Color3.fromRGB(9, 31, 42)
    },
    Quantum = {
        id = "Quantum",
        name = "Quantum",
        breakStatus = "Entangled",
        breakLabel = "ENTANGLE",
        breakSummary = "Delays target action and stacks DEF-ignoring Quantum Collapse.",
        color = Color3.fromRGB(112, 106, 255),
        ink = Color3.fromRGB(255, 255, 255)
    }
});
local u8 = {
    [900] = {
        id = 900,
        name = "Dragon Hand",
        element = "Fire",
        role = "Flare",
        hp = 1050,
        atk = 195,
        def = 110,
        spd = 105,
        maxEnergy = 100,
        critRate = 0.12,
        critDmg = 1.6,
        ultStyle = "inferno_breath",
        ultLine = "INFERNO BREATH",
        talentName = "Kindled Fangs",
        talentSummary = "+15% damage against Burned enemies.",
        talentId = "dragon_burn_amp",
        basic = {
            name = "Ember Snap",
            summary = "Deals 100% ATK Fire damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Flame Sweep",
            summary = "Deals 130% ATK Fire damage to all enemies and inflicts Burn (2 turns).",
            target = "enemy_all",
            mult = 1.3,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "Burn",
            statusChance = 1,
            statusTurns = 2
        },
        ultimate = {
            name = "Inferno Breath",
            summary = "Deals 260% ATK Fire damage to 1 enemy and detonates active Burn.",
            target = "enemy_single",
            mult = 2.6,
            toughness = 30,
            spDelta = 0,
            energyGain = 5,
            detonateBurn = true
        }
    },
    [5156] = {
        id = 5156,
        name = "Dragon of Phoenix",
        element = "Fire",
        role = "Mender",
        hp = 1200,
        atk = 145,
        def = 130,
        spd = 108,
        maxEnergy = 100,
        critRate = 0.08,
        critDmg = 1.5,
        ultStyle = "ashes_reborn",
        ultLine = "ASHES REBORN",
        talentName = "Undying Ember",
        talentSummary = "Revives self once per battle at 30% Max HP when knocked out.",
        talentId = "phoenix_revive",
        basic = {
            name = "Spark Peck",
            summary = "Deals 100% ATK Fire damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Cinder Renewal",
            summary = "Heals 1 ally for 28% Max HP and removes 1 debuff.",
            target = "ally_single",
            healPct = 0.28,
            cleanse = 1,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Ashes Reborn",
            summary = "Heals all allies for 32% Max HP and grants +20% ATK for 2 turns.",
            target = "ally_all",
            healPct = 0.32,
            spDelta = 0,
            energyGain = 5,
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.2
        }
    },
    [1378] = {
        id = 1378,
        name = "Ice Dragon Hand",
        element = "Ice",
        role = "Beacon",
        hp = 1080,
        atk = 180,
        def = 120,
        spd = 106,
        maxEnergy = 100,
        critRate = 0.1,
        critDmg = 1.55,
        ultStyle = "absolute_zero",
        ultLine = "ABSOLUTE ZERO",
        talentName = "Permafrost",
        talentSummary = "+25% CRIT damage against Frozen enemies.",
        talentId = "ice_freeze_crit",
        basic = {
            name = "Frost Nip",
            summary = "Deals 100% ATK Ice damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Glacial Lance",
            summary = "Deals 185% ATK Ice damage to 1 enemy with a 45% chance to Freeze.",
            target = "enemy_single",
            mult = 1.85,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "Freeze",
            statusChance = 0.45,
            statusTurns = 1
        },
        ultimate = {
            name = "Absolute Zero",
            summary = "Deals 175% ATK Ice damage to all enemies with a 65% chance to Freeze.",
            target = "enemy_all",
            mult = 1.75,
            toughness = 30,
            spDelta = 0,
            energyGain = 5,
            status = "Freeze",
            statusChance = 0.65,
            statusTurns = 1
        }
    },
    [6036] = {
        id = 6036,
        name = "Axolotl Leash",
        element = "Water",
        role = "Mender",
        hp = 1260,
        atk = 125,
        def = 135,
        spd = 102,
        maxEnergy = 100,
        critRate = 0.06,
        critDmg = 1.5,
        ultStyle = "spring_surge",
        ultLine = "SPRING SURGE",
        talentName = "Fresh Current",
        talentSummary = "Allies healed by Axolotl gain +5 Energy.",
        talentId = "axolotl_heal_energy",
        basic = {
            name = "Bubble Splash",
            summary = "Deals 100% ATK Water damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Soothing Tide",
            summary = "Heals 1 ally for 34% Max HP and applies Regen for 2 turns.",
            target = "ally_single",
            healPct = 0.34,
            spDelta = -1,
            energyGain = 30,
            status = "Regen",
            statusChance = 1,
            statusTurns = 2
        },
        ultimate = {
            name = "Spring Surge",
            summary = "Heals all allies for 35% Max HP and restores +1 SP.",
            target = "ally_all",
            healPct = 0.35,
            spDelta = 1,
            energyGain = 5
        }
    },
    [6800] = {
        id = 6800,
        name = "Pet Rock",
        element = "Earth",
        role = "Bulwark",
        hp = 1380,
        atk = 130,
        def = 185,
        spd = 95,
        maxEnergy = 100,
        critRate = 0.06,
        critDmg = 1.5,
        ultStyle = "tectonic_slam",
        ultLine = "TECTONIC SLAM",
        talentName = "Granite Retaliation",
        talentSummary = "Counter-attacks for 70% DEF Earth damage when a shielded ally is hit.",
        talentId = "rock_shield_counter",
        basic = {
            name = "Pebble Toss",
            summary = "Deals 100% ATK Earth damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Granite Guard",
            summary = "Shields all allies for 145% of Pet Rock\'s DEF and Taunts for 2 turns.",
            target = "ally_all",
            shieldPct = 1.45,
            tauntTurns = 2,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Tectonic Slam",
            summary = "Deals 160% DEF Earth damage to all enemies with heavy Toughness shred.",
            target = "enemy_all",
            mult = 1.6,
            scaleStat = "def",
            toughness = 35,
            spDelta = 0,
            energyGain = 5
        }
    },
    [1350] = {
        id = 1350,
        name = "Mini Mammoth Leash",
        element = "Earth",
        role = "Flare",
        hp = 1280,
        atk = 170,
        def = 150,
        spd = 98,
        maxEnergy = 100,
        critRate = 0.1,
        critDmg = 1.55,
        ultStyle = "stampede",
        ultLine = "STAMPEDE",
        talentName = "Thick Hide",
        talentSummary = "Gains +10% ATK each time it takes damage (up to 3 stacks).",
        talentId = "mammoth_rage",
        basic = {
            name = "Tusk Bash",
            summary = "Deals 100% ATK Earth damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Quake Stomp",
            summary = "Deals 140% ATK Earth damage to all enemies and lowers DEF by 15% (2 turns).",
            target = "enemy_all",
            mult = 1.4,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "DefDown",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.15
        },
        ultimate = {
            name = "Stampede",
            summary = "Deals 240% ATK Earth damage to 1 enemy and delays their action by 30%.",
            target = "enemy_single",
            mult = 2.4,
            toughness = 30,
            spDelta = 0,
            energyGain = 5,
            delayPct = 0.3
        }
    },
    [882] = {
        id = 882,
        name = "Butterfly Leash",
        element = "Air",
        role = "Beacon",
        hp = 1020,
        atk = 135,
        def = 115,
        spd = 122,
        maxEnergy = 100,
        critRate = 0.08,
        critDmg = 1.5,
        ultStyle = "gale_chorus",
        ultLine = "GALE CHORUS",
        talentName = "First Breeze",
        talentSummary = "Starts battle with +25% Action Advance.",
        talentId = "butterfly_opener",
        basic = {
            name = "Wing Gust",
            summary = "Deals 100% ATK Air damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Tailwind",
            summary = "Advances 1 ally\'s action by 35% and grants +15% SPD for 2 turns.",
            target = "ally_single",
            advancePct = 0.35,
            spDelta = -1,
            energyGain = 30,
            status = "SpdUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.15
        },
        ultimate = {
            name = "Gale Chorus",
            summary = "Grants all allies +25% ATK for 2 turns and advances everyone by 20%.",
            target = "ally_all",
            advancePct = 0.2,
            spDelta = 0,
            energyGain = 5,
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.25
        }
    },
    [1190] = {
        id = 1190,
        name = "Black Cat Leash",
        element = "Quantum",
        role = "Flare",
        hp = 1000,
        atk = 185,
        def = 105,
        spd = 118,
        maxEnergy = 100,
        critRate = 0.15,
        critDmg = 1.65,
        ultStyle = "nine_lives",
        ultLine = "NINE-LIVES AMBUSH",
        talentName = "Predator\'s Eye",
        talentSummary = "+15% CRIT Rate against debuffed enemies.",
        talentId = "cat_debuff_crit",
        basic = {
            name = "Shadow Scratch",
            summary = "Deals 100% ATK Quantum damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Hex Pounce",
            summary = "Deals 165% ATK Quantum damage, applies Entangled, and lowers DEF by 20% (2 turns).",
            target = "enemy_single",
            mult = 1.65,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "DefDown",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.2
        },
        ultimate = {
            name = "Nine-Lives Ambush",
            summary = "Deals 275% ATK Quantum damage to 1 enemy (+20% CRIT Rate). Refunds 20 Energy on Break.",
            target = "enemy_single",
            mult = 2.75,
            toughness = 30,
            spDelta = 0,
            energyGain = 5,
            critBonus = 0.2,
            breakEnergyRefund = 20
        }
    },
    [17000] = {
        id = 17000,
        name = "Sunpaw Retriever",
        element = "Air",
        role = "Beacon",
        rarity = 5,
        hp = 1250,
        atk = 175,
        def = 125,
        spd = 112,
        maxEnergy = 110,
        critRate = 0.08,
        critDmg = 1.5,
        ultStyle = "good_boy",
        ultLine = "GOOD BOY!",
        talentName = "Loyal Heart",
        talentSummary = "While Sunpaw stands, every ally gets 25 Energy back after using its Ultimate.",
        talentId = "sunpaw_loyal",
        basic = {
            name = "Paw Swipe",
            summary = "Deals 100% ATK Air damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Fetch!",
            summary = "Throws a stick to 1 ally: they get 60 Energy and move 50% up the turn order.",
            target = "ally_single",
            allyEnergy = 60,
            advancePct = 0.5,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Good Boy!",
            summary = "Every ally gets +60% ATK for 3 turns and moves 40% up the turn order.",
            target = "ally_all",
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 3,
            statusValue = 0.6,
            advancePct = 0.4,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17002] = {
        id = 17002,
        name = "Emberbrush Fox",
        element = "Fire",
        role = "Flare",
        rarity = 5,
        hp = 1150,
        atk = 215,
        def = 105,
        spd = 110,
        maxEnergy = 120,
        critRate = 0.1,
        critDmg = 1.6,
        ultStyle = "foxfire_blaze",
        ultLine = "NINE-TAIL BLAZE",
        talentName = "Smouldering Brush",
        talentSummary = "+20% CRIT Rate against Burned enemies.",
        talentId = "fox_burn_crit",
        basic = {
            name = "Tail Flick",
            summary = "Deals 100% ATK Fire damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Foxfire",
            summary = "Deals 180% ATK Fire damage to 1 enemy and inflicts Burn (2 turns).",
            target = "enemy_single",
            mult = 1.8,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "Burn",
            statusChance = 1,
            statusTurns = 2
        },
        ultimate = {
            name = "Nine-Tail Blaze",
            summary = "Deals 200% ATK Fire damage to all enemies and detonates their Burn.",
            target = "enemy_all",
            mult = 2,
            toughness = 20,
            spDelta = 0,
            energyGain = 5,
            detonateBurn = true
        }
    },
    [17004] = {
        id = 17004,
        name = "Tideshell Turtle",
        element = "Water",
        role = "Bulwark",
        rarity = 5,
        hp = 1450,
        atk = 120,
        def = 175,
        spd = 98,
        maxEnergy = 110,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "riptide_bastion",
        ultLine = "RIPTIDE BASTION",
        talentName = "Undertow",
        talentSummary = "While the Turtle stands, allies with a Shield take 10% less damage.",
        talentId = "turtle_shield_guard",
        basic = {
            name = "Shell Bash",
            summary = "Deals 100% DEF Water damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            scaleStat = "def",
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Tidal Carapace",
            summary = "Shields every ally for 90% of the Turtle\'s DEF.",
            target = "ally_all",
            shieldPct = 0.9,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Riptide Bastion",
            summary = "Shields every ally for 130% of the Turtle\'s DEF and draws enemy attacks to itself for 2 turns (Taunt).",
            target = "ally_all",
            shieldPct = 1.3,
            tauntTurns = 2,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17006] = {
        id = 17006,
        name = "Mossback Stag",
        element = "Nature",
        role = "Mender",
        rarity = 5,
        hp = 1350,
        atk = 140,
        def = 135,
        spd = 106,
        maxEnergy = 110,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "grove_awakening",
        ultLine = "GROVE AWAKENING",
        talentName = "Deep Roots",
        talentSummary = "Heals 30% more on an ally below half HP.",
        talentId = "stag_deep_roots",
        basic = {
            name = "Antler Prod",
            summary = "Deals 100% ATK Nature damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Verdant Bloom",
            summary = "Heals 1 ally for 28% Max HP and gives Regen (2 turns).",
            target = "ally_single",
            healPct = 0.28,
            status = "Regen",
            statusChance = 1,
            statusTurns = 2,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Grove Awakening",
            summary = "Heals every ally for 25% Max HP and removes 1 debuff from each.",
            target = "ally_all",
            healPct = 0.25,
            cleanse = 1,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17008] = {
        id = 17008,
        name = "Stormcrest Hawk",
        element = "Lightning",
        role = "Flare",
        rarity = 5,
        hp = 1080,
        atk = 225,
        def = 100,
        spd = 118,
        maxEnergy = 120,
        critRate = 0.12,
        critDmg = 1.55,
        ultStyle = "thunderhead",
        ultLine = "THUNDERHEAD STRIKE",
        talentName = "Stormfront Hunter",
        talentSummary = "+20% damage against enemies with Shock or Wind Shear.",
        talentId = "hawk_shear_amp",
        basic = {
            name = "Talon Rake",
            summary = "Deals 100% ATK Lightning damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Storm Dive",
            summary = "Deals 160% ATK Lightning damage to 1 enemy and applies Shock (2 turns).",
            target = "enemy_single",
            mult = 1.6,
            toughness = 20,
            spDelta = -1,
            energyGain = 30,
            status = "Shock",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.55
        },
        ultimate = {
            name = "Thunderhead Strike",
            summary = "Deals 300% ATK Lightning damage to 1 enemy (+15% CRIT Rate).",
            target = "enemy_single",
            mult = 3,
            toughness = 30,
            spDelta = 0,
            energyGain = 5,
            critBonus = 0.15
        }
    },
    [17100] = {
        id = 17100,
        name = "Lumen Moth",
        element = "Quantum",
        role = "Beacon",
        rarity = 5,
        hp = 1180,
        atk = 160,
        def = 115,
        spd = 120,
        maxEnergy = 120,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "midnight_beacon",
        ultLine = "MIDNIGHT BEACON",
        talentName = "Moth to Flame",
        talentSummary = "Every ally starts the battle with 15 more Energy.",
        talentId = "moth_opening_energy",
        basic = {
            name = "Dust Flutter",
            summary = "Deals 100% ATK Quantum damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Lantern Glow",
            summary = "1 ally gets +30% ATK for 2 turns and moves 15% up the turn order.",
            target = "ally_single",
            status = "AtkUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.3,
            advancePct = 0.15,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Midnight Beacon",
            summary = "Every ally gets +30% CRIT DMG for 2 turns and moves 15% up the turn order.",
            target = "ally_all",
            status = "CritDmgUp",
            statusChance = 1,
            statusTurns = 2,
            statusValue = 0.3,
            advancePct = 0.15,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17102] = {
        id = 17102,
        name = "Tidewhisker Otter",
        element = "Water",
        role = "Flare",
        rarity = 5,
        hp = 1160,
        atk = 230,
        def = 110,
        spd = 112,
        maxEnergy = 140,
        critRate = 0.14,
        critDmg = 1.65,
        ultStyle = "pearl_cascade",
        ultLine = "ABYSSAL PEARL CASCADE",
        talentName = "Pearl Resonance",
        talentSummary = "Starts with 1 Pearl (max 3). Gains +1 Pearl & +20% CRIT DMG (2t) when an ally restores its Energy or advances its turn, plus +1 on Skill/Ult. At 3 Pearls, launches Follow-Up Pearl Ricochet (155% ATK Water AoE, +15 Energy)!",
        talentId = "otter_pearl_echo",
        basic = {
            name = "Whisker Splash",
            summary = "Deals 100% ATK Water damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Tidebreak Skim",
            summary = "Deals 195% ATK Water damage to 1 enemy + 95% splash to adjacent foes, +10% SPD (2t), +1 Pearl.",
            target = "enemy_single",
            mult = 1.95,
            splashMult = 0.95,
            toughness = 20,
            spDelta = -1,
            energyGain = 35
        },
        ultimate = {
            name = "Abyssal Pearl Cascade",
            summary = "Deals 245% ATK Water damage to all enemies (+25% CRIT DMG) and gains +1 Pearl.",
            target = "enemy_all",
            mult = 2.45,
            critDmgBonus = 0.25,
            toughness = 30,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17104] = {
        id = 17104,
        name = "Overcharge (WIP)",
        element = "Lightning",
        role = "Flare",
        rarity = 5,
        hp = 1280,
        atk = 250,
        def = 115,
        spd = 104,
        maxEnergy = 120,
        critRate = 0.12,
        critDmg = 1.7,
        ultStyle = "overcharge",
        ultLine = "OVERCHARGED!",
        talentName = "Grounded Current",
        talentSummary = "Gets 20% more Energy from allies. Energy past full is banked as Overcharge (max 60). While it holds Overcharge: +15% CRIT Rate and takes 20% less damage.",
        talentId = "overcharge_current",
        basic = {
            name = "Static Tap",
            summary = "Deals 100% ATK Lightning damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Charged Lunge",
            summary = "Deals 220% ATK Lightning damage to 1 enemy.",
            target = "enemy_single",
            mult = 2.2,
            toughness = 20,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Overcharged Strike",
            summary = "Deals 360% ATK Lightning damage to 1 enemy (+4% ATK per Overcharge spent, up to +240%) and 60% splash to adjacent foes.",
            target = "enemy_single",
            mult = 3.6,
            splashMult = 0.6,
            toughness = 30,
            spDelta = 0,
            energyGain = 5
        }
    },
    [17106] = {
        id = 17106,
        name = "Fyrefly Type-IV",
        element = "Fire",
        role = "Flare",
        rarity = 5,
        hp = 1180,
        atk = 235,
        def = 120,
        spd = 108,
        maxEnergy = 240,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "complete_combustion",
        ultLine = "SET THE SEAS ABLAZE",
        talentName = "Chrysalid Pyronexus",
        talentSummary = "Up to 40% DMG Reduction at low HP (locked at 40% + 30% Effect RES in Complete Combustion). Starts with 50% Energy, cleanses debuffs at Max Energy, converts excess ATK into Break DMG, and plunges at wave start to implant Fire Weakness.",
        talentId = "fyrefly_pyronexus",
        basic = {
            name = "Order: Flare Propulsion",
            summary = "Deals 100% ATK Fire damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        enhancedBasic = {
            name = "Pyrogenic Decimation",
            summary = "Restores 20% Max HP and deals 200% ATK Fire damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 2,
            toughness = 15,
            selfHealPct = 0.2,
            spDelta = 1,
            energyGain = 0
        },
        skill = {
            name = "Order: Aerial Bombardment",
            summary = "Consumes 40% Max HP, restores 60% Max Energy, deals 200% ATK Fire damage, and advances next action by 25%.",
            target = "enemy_single",
            mult = 2,
            toughness = 20,
            hpCostPct = 0.4,
            fixedEnergyPct = 0.6,
            selfAdvancePct = 0.25,
            spDelta = -1,
            energyGain = 0
        },
        enhancedSkill = {
            name = "Deathstar Overload",
            summary = "Restores 25% Max HP, implants Fire Weakness (2t) on target and adjacent enemies, and deals Break-scaled Blast Fire damage.",
            target = "enemy_single",
            mult = 2,
            splashMult = 1,
            toughness = 30,
            splashToughness = 15,
            selfHealPct = 0.25,
            implantWeakness = "Fire",
            implantTurns = 2,
            breakScaleMain = 0.2,
            breakScaleSplash = 0.1,
            breakScaleCap = 3.6,
            spDelta = -1,
            energyGain = 0
        },
        ultimate = {
            name = "Complete Combustion",
            summary = "Enters Complete Combustion (+60 SPD, +50% Break Efficiency, +20% Break DMG dealt, +25% Break DMG, self Super Break) and advances action by 100%.",
            target = "self",
            selfAdvancePct = 1,
            spDelta = 0,
            energyGain = 5
        },
        waveEntry = {
            name = "Meteoric Entry",
            summary = "Implants Fire Weakness on all enemies for 2 turns and deals 120% ATK Fire AoE damage.",
            target = "enemy_all",
            mult = 1.2,
            toughness = 15,
            implantWeakness = "Fire",
            implantTurns = 2,
            spDelta = 0,
            energyGain = 0
        }
    },
    [17108] = {
        id = 17108,
        name = "Maestro Raccoon",
        element = "Earth",
        role = "Beacon",
        rarity = 4,
        hp = 1120,
        atk = 155,
        def = 125,
        spd = 109,
        maxEnergy = 120,
        critRate = 0.06,
        critDmg = 1.5,
        ultStyle = "grand_encore",
        ultLine = "ENCORE STAGE!",
        talentName = "Curtain Call",
        talentSummary = "Whenever any enemy is Weakness Broken, gains +12 Energy and delays that enemy by an extra 20%.",
        talentId = "raccoon_curtain_call",
        basic = {
            name = "Tempo Tap",
            summary = "Deals 100% ATK Earth damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Halftime Bounce",
            summary = "Throws Starlight Top Hat for 65% ATK Earth damage plus 4 random bounces (30 total Toughness shred).",
            target = "enemy_single",
            mult = 0.65,
            toughness = 10,
            bounceHits = 4,
            bounceMult = 0.65,
            bounceToughness = 5,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Grand Encore",
            summary = "Grants all allies Encore Stage for 3 turns (+35%..50% Break DMG and triggers 100% Super Break DMG on Broken enemies).",
            target = "ally_all",
            spDelta = 0,
            energyGain = 5
        }
    },
    [17110] = {
        id = 17110,
        name = "Ice Cake",
        element = "Ice",
        role = "Bulwark",
        rarity = 5,
        hp = 1320,
        atk = 115,
        def = 170,
        spd = 110,
        maxEnergy = 110,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "frosting_flurry",
        ultLine = "FROSTING FLURRY!",
        talentName = "Chilled Layers",
        talentSummary = "While Ice Cake stands, all allies deal 15% more Super Break DMG.",
        talentId = "ice_cake_chilled_layers",
        basic = {
            name = "Snow Puff",
            summary = "Deals 100% DEF Ice damage to 1 enemy. +1 SP.",
            target = "enemy_single",
            mult = 1,
            scaleStat = "def",
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Sugar Shell",
            summary = "Shields all allies for 100% of Ice Cake\'s DEF.",
            target = "ally_all",
            shieldPct = 1,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Frosting Flurry",
            summary = "Shields all allies for 125% of Ice Cake\'s DEF. Grants the team +25% to +40% Super Break DMG for 3 Ice Cake turns.",
            target = "ally_all",
            shieldPct = 1.25,
            spDelta = 0,
            energyGain = 5
        }
    }
};
u1.POLLUX_REPEAT_COST = 0.1;
u1.POLLUX_REPEATS = table.freeze({
    [2] = {
        mult = 0.65,
        toughness = 5
    },
    [3] = {
        mult = 1,
        toughness = 10
    }
});
local v9 = { 900, 5156, 1378, 6036, 6800, 1350, 882, 1190, 17000, 17002, 17004, 17006, 17008, 17100, 17102, 17106, 17108, 17110 };

if v2 then
    u8[17112] = {
        id = 17112,
        name = "Pollux",
        element = "Quantum",
        role = "Flare",
        rarity = 5,
        hp = 1220,
        atk = 230,
        def = 105,
        spd = 109,
        maxEnergy = 140,
        critRate = 0.12,
        critDmg = 1.65,
        ultStyle = "pollux_eclipse",
        ultLine = "THE LAST STAR FALLS",
        talentName = "Black Sun",
        talentSummary = "At half HP or less, attacks deal 30% to 48% more damage. Pollux checks HP after paying for a skill and before healing.",
        talentId = "pollux_black_sun",
        basic = {
            name = "Nightfang",
            summary = "Bites one enemy for 110% ATK as Quantum damage. +1 SP.",
            target = "enemy_single",
            mult = 1.1,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Violet Undertow",
            summary = "Spend 20% Max HP to hit all foes for 150% ATK. In manual play, spend 10% Max HP per extra breath for 65%, then 100% ATK. Always leaves 1 HP or more.",
            target = "enemy_all",
            mult = 1.5,
            toughness = 15,
            hpCostPct = 0.2,
            spDelta = -1,
            energyGain = 35
        },
        ultimate = {
            name = "Eclipse of the Last Star",
            summary = "Deals 285% ATK as Quantum damage to all enemies, then restores 40% of Pollux\'s Max HP.",
            target = "enemy_all",
            mult = 2.85,
            toughness = 30,
            selfHealPct = 0.4,
            spDelta = 0,
            energyGain = 5
        }
    };
    table.insert(v9, 17112);
end;

if v3 then
    u8[17114] = {
        id = 17114,
        name = "Lunara",
        element = "Water",
        role = "Mender",
        rarity = 5,
        hp = 1440,
        atk = 135,
        def = 125,
        spd = 116,
        maxEnergy = 120,
        critRate = 0.05,
        critDmg = 1.5,
        ultStyle = "moonwish",
        ultLine = "A WISH BENEATH THE MOON",
        talentName = "Between Life and Death",
        talentSummary = "When an ally ends their action below 35% HP, Lunara restores them to 50% HP. Once every 2 turns per ally.",
        talentId = "lunara_between_life_and_death",
        basic = {
            name = "Moonpetal",
            summary = "Deals Water damage equal to 12% of Lunara\'s Max HP to 1 enemy. +1 SP.",
            target = "enemy_single",
            scaleStat = "hp",
            mult = 0.12,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Gentle Embrace",
            summary = "Heals 1 ally for 25% of Lunara\'s Max HP. Excess healing becomes a shield up to 25% of the ally\'s Max HP.",
            target = "ally_single",
            healPct = 0.25,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "A Wish Beneath the Moon",
            summary = "Removes all debuffs, grants +15% Max HP for 3 turns and restores all allies to at least 70% HP.",
            target = "ally_all",
            healPct = 0.7,
            cleanse = 99,
            status = "Moonwish",
            statusValue = 0.15,
            statusTurns = 3,
            spDelta = 0,
            energyGain = 5
        }
    };
    table.insert(v9, 17114);
end;

if v4 then
    u8[17116] = {
        id = 17116,
        name = "Vesper",
        element = "Quantum",
        role = "Beacon",
        rarity = 5,
        hp = 1360,
        atk = 155,
        def = 120,
        spd = 120,
        maxEnergy = 120,
        critRate = 0.1,
        critDmg = 1.5,
        ultStyle = "midnight_choir",
        ultLine = "MIDNIGHT CHOIR",
        talentName = "Scarlet Echo",
        talentSummary = "When an ally spends HP, Vesper strikes 1 foe at the end of the action for 8% of Vesper\'s Max HP per payment, up to 3.",
        talentId = "vesper_scarlet_echo",
        basic = {
            name = "Ruby Pulse",
            summary = "Deals Quantum damage equal to 12% of Vesper\'s Max HP to 1 enemy. +1 SP.",
            target = "enemy_single",
            scaleStat = "hp",
            mult = 0.12,
            toughness = 10,
            spDelta = 1,
            energyGain = 20
        },
        skill = {
            name = "Heartstring",
            summary = "Spend 10% of Vesper\'s Max HP to boost 1 ally\'s hit damage by 20% for 2 turns. Leaves at least 1 HP.",
            target = "ally_single",
            hpCostPct = 0.1,
            status = "Heartstring",
            statusTurns = 2,
            statusValue = 0.2,
            spDelta = -1,
            energyGain = 30
        },
        ultimate = {
            name = "Midnight Choir",
            summary = "Deals Quantum damage equal to 24% of Vesper\'s Max HP to all foes. Restores 12 Energy to every other ally.",
            target = "enemy_all",
            scaleStat = "hp",
            mult = 0.24,
            toughness = 20,
            teamEnergy = 12,
            spDelta = 0,
            energyGain = 5
        }
    };
    table.insert(v9, 17116);
end;

u1.PETS = u8;
u1.LAUNCH_PET_IDS = table.freeze(v9);
u1.STARTER_PET_IDS = table.freeze({ 900, 5156, 1378, 6036, 6800, 1350, 882, 1190 });
u1.BOBYOU = {
    id = "bobyou",
    name = "BobYou",
    title = "BobYou the Pet Trainer",
    iconId = u1.ITEMS.TRAINER,
    rewardMedal = u1.ITEMS.MEDAL,
    enemies = {
        {
            id = 900,
            name = "BobYou\'s Dragon",
            element = "Fire",
            hp = 1250,
            atk = 155,
            def = 105,
            spd = 104,
            toughness = 60,
            specialEvery = 3,
            specialCondition = "cycle",
            specialIntent = "Scorch Wave (AoE)",
            weaknesses = { "Water", "Earth" },
            basic = {
                name = "Cinder Bite",
                summary = "Deals 100% ATK Fire damage to 1 pet.",
                target = "enemy_single",
                mult = 1
            },
            special = {
                name = "Scorch Wave",
                summary = "Deals 125% ATK Fire damage to all pets and inflicts Burn.",
                target = "enemy_all",
                mult = 1.25,
                status = "Burn",
                statusChance = 0.75,
                statusTurns = 2
            }
        },
        {
            id = 6800,
            name = "BobYou\'s Rock",
            element = "Earth",
            hp = 1400,
            atk = 135,
            def = 155,
            spd = 96,
            toughness = 70,
            specialEvery = 3,
            specialCondition = "ally_below_60",
            specialIntent = "Stone Wall (Shield)",
            weaknesses = { "Air", "Water" },
            basic = {
                name = "Boulder Bump",
                summary = "Deals 100% ATK Earth damage to 1 pet.",
                target = "enemy_single",
                mult = 1
            },
            special = {
                name = "Stone Wall",
                summary = "Shields BobYou\'s team for 125% DEF.",
                target = "ally_all",
                shieldPct = 1.25
            }
        }
    }
};
u1.LAVINIA = {
    id = "lavinia",
    name = "Lavinia",
    title = "Lavinia",
    iconId = 17260,
    rewardMedal = u1.ITEMS.MEDAL,
    enemies = { {
            id = 17100,
            name = "Lavinia\'s Moth",
            element = "Quantum",
            hp = 620,
            atk = 70,
            def = 60,
            spd = 92,
            toughness = 40,
            specialEvery = 3,
            specialCondition = "cycle",
            specialIntent = "Lantern Glow (AoE)",
            weaknesses = { "Fire", "Water", "Earth", "Air", "Ice", "Lightning", "Nature", "Quantum" },
            basic = {
                name = "Dust Flutter",
                summary = "Deals 100% ATK Quantum damage to 1 pet.",
                target = "enemy_single",
                mult = 1
            },
            special = {
                name = "Lantern Glow",
                summary = "Deals 110% ATK Quantum damage to all pets.",
                target = "enemy_all",
                mult = 1.1
            }
        } }
};

function u1.Trainer(p10: string?) -- Line: 1659
    -- upvalues: u1 (copy)
    if p10 == u1.LAVINIA.id then
        return u1.LAVINIA;
    end;

    if p10 and p10 ~= u1.BOBYOU.id then
        local l_require = require;
        local TrialsConfig = script.Parent:FindFirstChild("TrialsConfig");
        local success, result = pcall(l_require, TrialsConfig);
        local v11;

        if success and result then
            v11 = result.Encounter(p10);
        else
            v11 = nil;
        end;

        if v11 then
            return v11;
        end;
    end;

    return u1.BOBYOU;
end;

function u1.GetPet(p12: number) -- Line: 1669
    -- upvalues: u8 (copy)
    return u8[p12];
end;

function u1.IsBattlePet(p13: number) -- Line: 1673
    -- upvalues: u8 (copy)
    return u8[p13] ~= nil;
end;

function u1.Rarity(p14: number) -- Line: 1678
    -- upvalues: u8 (copy)
    local v15 = u8[p14];

    return not (v15 and v15.rarity) and 4 or v15.rarity;
end;

function u1.EffectiveStats(p16: number, p17: table?) -- Line: 1683
    -- upvalues: u8 (copy)
    local v18 = u8[p16];
    local v19 = "Unknown battle pet id: " .. tostring(p16);
    assert(v18, v19);
    local v20;

    if p17 and typeof(p17.level) == "number" then
        local math_floor_ret = math.floor(p17.level);
        v20 = math.clamp(math_floor_ret, 1, 60);
    else
        v20 = 1;
    end;

    local v21 = (v20 - 1) * 0.04 + 1;

    return {
        hp = math.floor(v18.hp * v21 + 0.5),
        atk = math.floor(v18.atk * v21 + 0.5),
        def = math.floor(v18.def * v21 + 0.5),
        spd = v18.spd
    };
end;

return u1;