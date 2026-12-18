-- Decompiled with Potassium's decompiler.

local PetBattleConfig = require(script.Parent.PetBattleConfig);
local StarlightCharmsConfig = require(script.Parent.StarlightCharmsConfig);
local u1 = {
    MAX_LEVEL = 60,
    MAX_ASCENSION = 4,
    MAX_RESONANCE = 6,
    MAX_TRACE_LEVEL = 10,
    MAX_ARTIFACT_LEVEL = 15,
    MAX_ARTIFACTS = 500,
    BOOK_XP = 1000,
    BASIC_TRACE_STEP = 0.06,
    SKILL_TRACE_STEP = 0.06,
    ULT_TRACE_STEP = 0.07,
    ASCENSION_LEVEL_CAPS = table.freeze({
        [0] = 20,
        [1] = 30,
        [2] = 40,
        [3] = 50,
        [4] = 60
    }),
    ASCENSION_TRACE_CAPS = table.freeze({
        [0] = 2,
        [1] = 4,
        [2] = 6,
        [3] = 8,
        [4] = 10
    }),
    ASCENSION_STAT_BONUS = table.freeze({
        [0] = 0,
        [1] = 0.05,
        [2] = 0.1,
        [3] = 0.16,
        [4] = 0.24
    }),
    ASCENSION_COSTS = table.freeze({
        [0] = table.freeze({
            cores = 2,
            tomes = 4,
            crests = 0,
            nextCap = 30,
            nextTraceCap = 4
        }),
        [1] = table.freeze({
            cores = 4,
            tomes = 8,
            crests = 0,
            nextCap = 40,
            nextTraceCap = 6
        }),
        [2] = table.freeze({
            cores = 6,
            tomes = 12,
            crests = 0,
            nextCap = 50,
            nextTraceCap = 8
        }),
        [3] = table.freeze({
            cores = 10,
            tomes = 18,
            crests = 1,
            nextCap = 60,
            nextTraceCap = 10
        })
    }),
    SLOTS = table.freeze({ "collar", "paws", "charm", "core" }),
    SLOT_META = table.freeze({
        collar = {
            label = "Collar",
            short = "CLR",
            desc = "HP or DEF"
        },
        paws = {
            label = "Paws",
            short = "PAW",
            desc = "SPD, ATK%, HP% or DEF%"
        },
        charm = {
            label = "Charm",
            short = "CHM",
            desc = "CRIT, Effect Hit or Heal Boost"
        },
        core = {
            label = "Core",
            short = "COR",
            desc = "Elem DMG, Break DMG or Energy Regen"
        }
    }),
    SETS = table.freeze({
        ember_fang = {
            id = "ember_fang",
            name = "Ember Fang",
            twoPieceText = "2-Pc: +12% ATK",
            fourPieceText = "4-Pc: +12% CRIT Rate",
            accent = Color3.fromRGB(235, 96, 62),
            twoPiece = {
                stat = "atkPct",
                value = 0.12
            },
            fourPiece = {
                stat = "critRate",
                value = 0.12
            }
        },
        astral_tide = {
            id = "astral_tide",
            name = "Astral Tide",
            twoPieceText = "2-Pc: +6 SPD",
            fourPieceText = "4-Pc: +24% CRIT DMG",
            accent = Color3.fromRGB(72, 168, 224),
            twoPiece = {
                stat = "spd",
                value = 6
            },
            fourPiece = {
                stat = "critDmg",
                value = 0.24
            }
        },
        titan_shell = {
            id = "titan_shell",
            name = "Titan Shell",
            twoPieceText = "2-Pc: +15% DEF",
            fourPieceText = "4-Pc: +18% Max HP",
            accent = Color3.fromRGB(201, 151, 62),
            twoPiece = {
                stat = "defPct",
                value = 0.15
            },
            fourPiece = {
                stat = "hpPct",
                value = 0.18
            }
        },
        zephyr_pulse = {
            id = "zephyr_pulse",
            name = "Zephyr Pulse",
            twoPieceText = "2-Pc: +10% Elem DMG",
            fourPieceText = "4-Pc: +8 SPD",
            accent = Color3.fromRGB(88, 196, 139),
            twoPiece = {
                stat = "elemDmg",
                value = 0.1
            },
            fourPiece = {
                stat = "spd",
                value = 8
            }
        },
        cinderforge = {
            id = "cinderforge",
            name = "Cinderforge",
            twoPieceText = "2-Pc: +20% Break DMG",
            fourPieceText = "4-Pc: Break & Super Break ignores 15% DEF",
            accent = Color3.fromRGB(54, 224, 174),
            twoPiece = {
                stat = "breakDmg",
                value = 0.2
            },
            fourPiece = {
                stat = "breakDefIgnore",
                value = 0.15
            }
        }
    }),
    SET_ORDER = table.freeze({ "ember_fang", "astral_tide", "titan_shell", "zephyr_pulse", "cinderforge" }),
    RESONANCE_NODES = table.freeze({ {
            rank = 1,
            title = "R1: First Spark",
            desc = "+6% CRIT Rate in battle."
        }, {
            rank = 2,
            title = "R2: Keen Instinct",
            desc = "+8% Base ATK & +8% Max HP."
        }, {
            rank = 3,
            title = "R3: Skill Mastery",
            desc = "+12% Basic & Skill damage multiplier."
        }, {
            rank = 4,
            title = "R4: Lethal Edge",
            desc = "+18% CRIT DMG in battle."
        }, {
            rank = 5,
            title = "R5: Ultimate Surge",
            desc = "+15% Ultimate damage & +6 SPD."
        }, {
            rank = 6,
            title = "R6: Apex Bond",
            desc = "+10% CRIT Rate, +20% CRIT DMG, +12% Elem DMG."
        } }),
    RESONANCE_OVERRIDES = table.freeze({
        [17106] = table.freeze({
            {
                rank = 1,
                title = "R1: Reddened Chrysalis",
                desc = "Enhanced Skill ignores 15% DEF and costs 0 SP. Overworld: Expands Fyrefly Core tank to 250 Energy (2.5x), 8 mark slots, and cuts drain to 1.0/block."
            },
            {
                rank = 2,
                title = "R2: Shattered Sky",
                desc = "Breaking or defeating an enemy with Enhanced Basic/Skill in Complete Combustion grants 1 Extra Turn (1x per turn). Overworld: Perpetual Core (Unlimited Auto-Place with 0 fuel drain, 10 marks, 12-tile reach)."
            },
            {
                rank = 3,
                title = "R3: Silenced Stars",
                desc = "+12% Basic & Skill damage multiplier and +15% Break DMG."
            },
            {
                rank = 4,
                title = "R4: Lighted Fyrefly",
                desc = "+50% Effect RES while in Complete Combustion."
            },
            {
                rank = 5,
                title = "R5: Undreamt Night",
                desc = "+10 SPD and +10% Break DMG bonus during Complete Combustion."
            },
            {
                rank = 6,
                title = "R6: Finalized Morrow",
                desc = "+20% Fire RES PEN and +50% Weakness Break Efficiency during Complete Combustion. Overworld: Sovereign Overdrive (3x Parallel Auto-Place beams, 14 marks, 14-tile reach, 0.35s tick + 7x7 Meteoric Strike on 6s CD)."
            }
        })
    })
};

function u1.ResonanceNodesFor(p2: number?) -- Line: 197
    -- upvalues: u1 (copy)
    if p2 and u1.RESONANCE_OVERRIDES[p2] then
        return u1.RESONANCE_OVERRIDES[p2];
    end;

    return u1.RESONANCE_NODES;
end;

u1.STAT_LABELS = table.freeze({
    hp = "HP",
    hpPct = "HP%",
    atk = "ATK",
    atkPct = "ATK%",
    def = "DEF",
    defPct = "DEF%",
    spd = "SPD",
    critRate = "CRIT Rate",
    critDmg = "CRIT DMG",
    elemDmg = "Elem DMG",
    effectHit = "Effect Hit",
    effectRes = "Effect RES",
    breakDmg = "Break DMG",
    breakDefIgnore = "Break DEF Ignore",
    energyRegen = "Energy Regen",
    healBoost = "Heal Boost"
});
u1.STAT_SHORT = table.freeze({
    hp = "HP",
    hpPct = "HP%",
    atk = "ATK",
    atkPct = "ATK%",
    def = "DEF",
    defPct = "DEF%",
    spd = "SPD",
    critRate = "CRIT",
    critDmg = "CDMG",
    elemDmg = "ELEM",
    effectHit = "EHR",
    effectRes = "RES",
    breakDmg = "BRK",
    breakDefIgnore = "DEF-",
    energyRegen = "ERR",
    healBoost = "HEAL"
});
u1.SHEET_ORDER = table.freeze({ "hp", "atk", "def", "spd", "critRate", "critDmg", "elemDmg", "breakDmg", "effectHit", "effectRes", "energyRegen", "healBoost" });

function u1.FormatStat(p3: string, p4: number) -- Line: 248
    if p3 == "hp" or (p3 == "atk" or (p3 == "def" or p3 == "spd")) then
        return string.format("+%d", (math.floor(p4 + 0.5)));
    end;

    return string.format("+%.1f%%", p4 * 100);
end;

function u1.SheetText(p5: table, p6: string) -- Line: 257
    local v7 = p5[p6];

    if typeof(v7) ~= "number" then
        return "-";
    end;

    if p6 == "hp" or (p6 == "atk" or (p6 == "def" or p6 == "spd")) then
        local math_floor_ret = math.floor(v7 + 0.5);

        return tostring(math_floor_ret);
    end;

    if p6 == "critDmg" then
        v7 = v7 - 1;
    end;

    return string.format("%.1f%%", v7 * 100);
end;

function u1.XpForLevel(p8: number) -- Line: 267
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p8);

    return (math.clamp(math_floor_ret, 1, u1.MAX_LEVEL) - 1) * 40 + 100;
end;

function u1.MinAscensionForLevel(p9: number) -- Line: 273
    return p9 > 50 and 4 or (p9 > 40 and 3 or (p9 > 30 and 2 or (p9 > 20 and 1 or 0)));
end;

function u1.AscensionOf(p10) -- Line: 282
    -- upvalues: u1 (copy)
    local v11;

    if p10 and typeof(p10.level) == "number" then
        local math_floor_ret = math.floor(p10.level);
        v11 = math.clamp(math_floor_ret, 1, u1.MAX_LEVEL);
    else
        v11 = 1;
    end;

    local v12 = (not p10 or typeof(p10.ascension) ~= "number") and 0 or math.floor(p10.ascension);
    local math_max_ret = math.max(v12, u1.MinAscensionForLevel(v11));

    return math.clamp(math_max_ret, 0, u1.MAX_ASCENSION);
end;

function u1.LevelCap(p13: number) -- Line: 290
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p13);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u1.MAX_ASCENSION);

    return u1.ASCENSION_LEVEL_CAPS[math_clamp_ret] or u1.MAX_LEVEL;
end;

function u1.TraceCap(p14: number) -- Line: 295
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p14);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u1.MAX_ASCENSION);

    return u1.ASCENSION_TRACE_CAPS[math_clamp_ret] or u1.MAX_TRACE_LEVEL;
end;

function u1.AscensionCostOf(p15: number) -- Line: 300
    -- upvalues: u1 (copy)
    return u1.ASCENSION_COSTS[math.floor(p15)];
end;

function u1.XpToCap(p16: number, p17: number, p18: number) -- Line: 305
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p16);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, p18);

    if p18 <= math_clamp_ret then
        return 0;
    end;

    local v19 = u1.XpForLevel(math_clamp_ret);
    local math_floor_ret2 = math.floor(p17);
    local v20 = v19 - math.max(0, math_floor_ret2);
    local math_max_ret = math.max(0, v20);

    for i = math_clamp_ret + 1, p18 - 1 do
        math_max_ret = math_max_ret + u1.XpForLevel(i);
        local _ = i;
    end;

    return math_max_ret;
end;

function u1.BooksToCap(p21: number, p22: number, p23: number) -- Line: 315
    -- upvalues: u1 (copy)
    local v24 = u1.XpToCap(p21, p22, p23);

    return v24 <= 0 and 0 or math.ceil(v24 / u1.BOOK_XP);
end;

function u1.SimulateBooks(p25: number, p26: number, p27: number, p28: number) -- Line: 323
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p25);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, p27);
    local math_floor_ret2 = math.floor(p26);
    local math_max_ret = math.max(0, math_floor_ret2);
    local v29 = u1.BooksToCap(math_clamp_ret, math_max_ret, p27);
    local math_floor_ret3 = math.floor(p28);
    local math_clamp_ret2 = math.clamp(math_floor_ret3, 0, v29);

    if math_clamp_ret2 <= 0 then
        return math_clamp_ret, math_max_ret, 0;
    end;

    local v30 = math_max_ret + math_clamp_ret2 * u1.BOOK_XP;

    while math_clamp_ret < p27 do
        local v31 = u1.XpForLevel(math_clamp_ret);

        if v31 > v30 then
            break;
        end;

        v30 = v30 - v31;
        math_clamp_ret = math_clamp_ret + 1;
    end;

    return math_clamp_ret, p27 <= math_clamp_ret and 0 or v30, math_clamp_ret2;
end;

function u1.LevelUpTreatCost(p32: number) -- Line: 344
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p32);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MAX_LEVEL);
    local v33 = u1.XpForLevel(math_clamp_ret) / u1.BOOK_XP;
    local math_ceil_ret = math.ceil(v33);

    return math.max(1, math_ceil_ret);
end;

function u1.TraceSeedCost(p34: number) -- Line: 350
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p34);

    return math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL) * 2;
end;

function u1.TraceCrestCost(p35: number) -- Line: 356
    return math.floor(p35) >= 6 and 1 or 0;
end;

function u1.ArtifactDustCost(p36: number) -- Line: 361
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p36);

    return math.clamp(math_floor_ret, 0, u1.MAX_ARTIFACT_LEVEL) * 8 + 10;
end;

function u1.ArtifactBulkDustCost(p37: number, p38: number) -- Line: 368
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p37);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u1.MAX_ARTIFACT_LEVEL);
    local math_floor_ret2 = math.floor(p38);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, u1.MAX_ARTIFACT_LEVEL - math_clamp_ret);
    local v39 = 0;

    for i = 0, math_clamp_ret2 - 1 do
        v39 = v39 + u1.ArtifactDustCost(math_clamp_ret + i);
        local _ = i;
    end;

    return v39, math_clamp_ret2;
end;

function u1.NextSubstatSteps(p40: number) -- Line: 379
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p40);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u1.MAX_ARTIFACT_LEVEL);

    return u1.MAX_ARTIFACT_LEVEL <= math_clamp_ret and 0 or 3 - math_clamp_ret % 3;
end;

function u1.SalvageDust(p41: number, p42: number) -- Line: 386
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p42);
    local v43 = 0;

    for i = 0, math.clamp(math_floor_ret, 0, u1.MAX_ARTIFACT_LEVEL) - 1 do
        v43 = v43 + u1.ArtifactDustCost(i);
        local _ = i;
    end;

    return (p41 >= 5 and 60 or 25) + math.floor(v43 * 0.7);
end;

function u1.SupportTraceScale(p44: string, p45: number) -- Line: 396
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p45);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    local v46;

    if p44 == "ultimate" then
        v46 = u1.ULT_TRACE_STEP;
    elseif p44 == "skill" then
        v46 = u1.SKILL_TRACE_STEP;
    else
        v46 = u1.BASIC_TRACE_STEP;
    end;

    return 1 + (math_clamp_ret - 1) * v46;
end;

function u1.EncoreBreakBonus(p47: number) -- Line: 405
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p47);

    return 0.35 + (math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL) - 1) * (0.15 / (u1.MAX_TRACE_LEVEL - 1));
end;

u1.ICE_CAKE_SUPER_BREAK = 0.15;

function u1.FrostingSuperBreakBonus(p48: number) -- Line: 413
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p48);

    return 0.25 + (math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL) - 1) * (0.15 / (u1.MAX_TRACE_LEVEL - 1));
end;

function u1.BlackSunBonus(p49: number, p50: number, p51: number) -- Line: 420
    -- upvalues: u1 (copy)
    if p49 <= 0 or p50 < p49 * 2 then
        return 0;
    end;

    local math_floor_ret = math.floor(p51);

    return (math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL) - 1) * 0.02 + 0.3;
end;

function u1.CombustionBonus(p52: number) -- Line: 427
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p52);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);

    return (math_clamp_ret - 1) * 2 + 60, (math_clamp_ret - 1) * 0.02 + 0.2;
end;

function u1.NormalizeTraces(p53) -- Line: 432
    -- upvalues: u1 (copy)
    if typeof(p53) ~= "table" then
        return {
            basic = 1,
            skill = 1,
            ultimate = 1,
            passive = 1
        };
    end;

    local function clampTrace(p54) -- Line: 436
        -- upvalues: u1 (ref)
        if typeof(p54) ~= "number" then
            return 1;
        end;

        local math_floor_ret = math.floor(p54);

        return math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    end;

    local v55 = {};
    local basic = p53.basic;
    local v56;

    if typeof(basic) == "number" then
        local math_floor_ret = math.floor(basic);
        v56 = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    else
        v56 = 1;
    end;

    v55.basic = v56;
    local skill = p53.skill;
    local v57;

    if typeof(skill) == "number" then
        local math_floor_ret = math.floor(skill);
        v57 = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    else
        v57 = 1;
    end;

    v55.skill = v57;
    local ultimate = p53.ultimate;
    local v58;

    if typeof(ultimate) == "number" then
        local math_floor_ret = math.floor(ultimate);
        v58 = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    else
        v58 = 1;
    end;

    v55.ultimate = v58;
    local passive = p53.passive;
    local v59;

    if typeof(passive) == "number" then
        local math_floor_ret = math.floor(passive);
        v59 = math.clamp(math_floor_ret, 1, u1.MAX_TRACE_LEVEL);
    else
        v59 = 1;
    end;

    v55.passive = v59;

    return v55;
end;

function u1.ArtifactMainValue(p60: string, p61: number, p62: number) -- Line: 448
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p62);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, u1.MAX_ARTIFACT_LEVEL);
    local v63 = p61 >= 5 and 1.25 or (p61 == 4 and 1 or 0.78);

    if p60 == "hp" then
        return math.floor((math_clamp_ret * 26 + 95) * v63 + 0.5);
    end;

    if p60 == "hpPct" then
        return (math_clamp_ret * 0.012 + 0.045) * v63;
    end;

    if p60 == "atk" then
        return math.floor((math_clamp_ret * 4 + 14) * v63 + 0.5);
    end;

    if p60 == "atkPct" then
        return (math_clamp_ret * 0.012 + 0.045) * v63;
    end;

    if p60 == "def" then
        return math.floor((math_clamp_ret * 4 + 14) * v63 + 0.5);
    end;

    if p60 == "defPct" then
        return (math_clamp_ret * 0.013 + 0.05) * v63;
    end;

    if p60 == "spd" then
        return math.floor((math_clamp_ret * 0.85 + 3) * v63 + 0.5);
    end;

    if p60 == "critRate" then
        return (math_clamp_ret * 0.009 + 0.032) * v63;
    end;

    if p60 == "critDmg" then
        return (math_clamp_ret * 0.018 + 0.064) * v63;
    end;

    if p60 == "elemDmg" then
        return (math_clamp_ret * 0.011 + 0.04) * v63;
    end;

    if p60 == "effectHit" or p60 == "effectRes" then
        return (math_clamp_ret * 0.011 + 0.04) * v63;
    end;

    if p60 == "breakDmg" then
        return (math_clamp_ret * 0.018 + 0.064) * v63;
    end;

    if p60 == "energyRegen" then
        return (math_clamp_ret * 0.0045 + 0.016) * v63;
    end;

    return p60 ~= "healBoost" and 0 or (math_clamp_ret * 0.0095 + 0.035) * v63;
end;

local function applyRoll(p64: table, p65: table?) -- Line: 483
    if not (p65 and (typeof(p65.stat) == "string" and typeof(p65.value) == "number")) then
        return;
    end;

    p64[p65.stat] = (p64[p65.stat] or 0) + p65.value;
end;

function u1.Compute(p66: number, p67: any, p68: table?, p69: table?) -- Line: 488
    -- upvalues: PetBattleConfig (copy), u1 (copy), StarlightCharmsConfig (copy)
    local Pet = PetBattleConfig.GetPet(p66);
    local v70 = "Unknown battle pet id: " .. tostring(p66);
    assert(Pet, v70);
    local v71;

    if p67 and typeof(p67.level) == "number" then
        local math_floor_ret = math.floor(p67.level);
        v71 = math.clamp(math_floor_ret, 1, u1.MAX_LEVEL);
    else
        v71 = 1;
    end;

    local v72;

    if p67 and typeof(p67.xp) == "number" then
        local math_floor_ret = math.floor(p67.xp);
        v72 = math.max(0, math_floor_ret);
    else
        v72 = 0;
    end;

    local v73 = u1.AscensionOf(p67);
    local v74 = u1.LevelCap(v73);
    local v75 = u1.TraceCap(v73);
    local v76;

    if p67 and typeof(p67.resonance) == "number" then
        local math_floor_ret = math.floor(p67.resonance);
        v76 = math.clamp(math_floor_ret, 0, u1.MAX_RESONANCE);
    else
        v76 = 0;
    end;

    local v77;

    if p67 then
        v77 = p67.traces;
    else
        v77 = p67;
    end;

    local v78 = u1.NormalizeTraces(v77);
    local v79 = ((v71 - 1) * 0.04 + 1) * (1 + (u1.ASCENSION_STAT_BONUS[v73] or 0));
    local math_floor_ret = math.floor(Pet.hp * v79 + 0.5);
    local math_floor_ret2 = math.floor(Pet.atk * v79 + 0.5);
    local math_floor_ret3 = math.floor(Pet.def * v79 + 0.5);
    local spd = Pet.spd;
    local critRate = Pet.critRate;
    local critDmg = Pet.critDmg;
    local v80 = nil;
    local v81 = nil;
    local v82 = nil;
    local v83 = false;
    local v84 = 0;
    local v85 = 0;
    local v86 = 0;
    local v87;

    if p67 and (typeof(p67.charmUid) == "string" and p67.charmUid ~= "") then
        v87 = p67.charmUid;
    else
        v87 = nil;
    end;

    local v88;

    if v87 and p69 then
        v88 = p69[v87];
    else
        v88 = nil;
    end;

    local v89;

    if v88 then
        v89 = StarlightCharmsConfig.Get(v88.charmId);
    else
        v89 = nil;
    end;

    if v88 and v89 then
        local v90, v91, v92 = StarlightCharmsConfig.StatsAt(v89.id, v88.level);
        math_floor_ret = math_floor_ret + v90;
        math_floor_ret2 = math_floor_ret2 + v91;
        math_floor_ret3 = math_floor_ret3 + v92;
        v80 = v89.id;
        v81 = v88.level;
        v82 = v88.superimpose;

        if v89.role == Pet.role then
            v83 = true;
        else
            v83 = false;
        end;
    end;

    local v93 = {
        hp = 0,
        hpPct = 0,
        atk = 0,
        atkPct = 0,
        def = 0,
        defPct = 0,
        spd = 0,
        critRate = 0,
        critDmg = 0,
        elemDmg = 0,
        effectHit = 0,
        effectRes = 0,
        breakDmg = 0,
        breakDefIgnore = 0,
        energyRegen = 0,
        healBoost = 0
    };

    if v83 and (v89 and v88) then
        local v94 = StarlightCharmsConfig.SuperMult(v88.superimpose);
        local statPassives = v89.statPassives;

        if statPassives.hpPct then
            v93.hpPct = v93.hpPct + statPassives.hpPct * v94;
        end;

        if statPassives.atkPct then
            v93.atkPct = v93.atkPct + statPassives.atkPct * v94;
        end;

        if statPassives.defPct then
            v93.defPct = v93.defPct + statPassives.defPct * v94;
        end;

        if statPassives.spd then
            v93.spd = v93.spd + statPassives.spd * v94;
        end;

        if statPassives.critRate then
            v93.critRate = v93.critRate + statPassives.critRate * v94;
        end;

        if statPassives.critDmg then
            v93.critDmg = v93.critDmg + statPassives.critDmg * v94;
        end;

        if statPassives.elemDmg then
            v93.elemDmg = v93.elemDmg + statPassives.elemDmg * v94;
        end;

        if statPassives.breakDmg then
            v93.breakDmg = v93.breakDmg + statPassives.breakDmg * v94;
        end;

        if statPassives.energyRegen then
            v93.energyRegen = v93.energyRegen + statPassives.energyRegen * v94;
        end;

        if statPassives.healBoost then
            v93.healBoost = v93.healBoost + statPassives.healBoost * v94;
        end;

        if statPassives.basicDmg then
            v84 = v84 + statPassives.basicDmg * v94;
        end;

        if statPassives.skillDmg then
            v85 = v85 + statPassives.skillDmg * v94;
        end;

        if statPassives.ultDmg then
            v86 = v86 + statPassives.ultDmg * v94;
        end;
    end;

    if v78.passive > 1 then
        v93.atkPct = v93.atkPct + (v78.passive - 1) * 0.015;
        v93.hpPct = v93.hpPct + (v78.passive - 1) * 0.015;
        v93.critRate = v93.critRate + (v78.passive - 1) * 0.005;
    end;

    local v95 = u1.RESONANCE_OVERRIDES[p66] ~= nil;

    if v95 then
        if p66 == 17106 and v76 >= 3 then
            v93.breakDmg = v93.breakDmg + 0.15;
        end;
    else
        if v76 >= 1 then
            v93.critRate = v93.critRate + 0.06;
        end;

        if v76 >= 2 then
            v93.atkPct = v93.atkPct + 0.08;
            v93.hpPct = v93.hpPct + 0.08;
        end;

        if v76 >= 4 then
            v93.critDmg = v93.critDmg + 0.18;
        end;

        if v76 >= 5 then
            v93.spd = v93.spd + 6;
        end;

        if v76 >= 6 then
            v93.critRate = v93.critRate + 0.1;
            v93.critDmg = v93.critDmg + 0.2;
            v93.elemDmg = v93.elemDmg + 0.12;
        end;
    end;

    local v96 = {};
    local v97;

    if p67 and typeof(p67.relics) == "table" then
        v97 = p67.relics;
    else
        v97 = nil;
    end;

    if v97 and p68 then
        for _, v in ipairs(u1.SLOTS) do
            local v98 = v97[v];

            if typeof(v98) == "string" and v98 ~= "" then
                local v99 = p68[v98];

                if v99 and v99.slot == v then
                    local v100 = u1.ArtifactMainValue(v99.mainStat.stat, v99.rarity, v99.level);
                    local v101 = {
                        stat = v99.mainStat.stat,
                        value = v100
                    };

                    if v101 and (typeof(v101.stat) == "string" and typeof(v101.value) == "number") then
                        v93[v101.stat] = (v93[v101.stat] or 0) + v101.value;
                    end;

                    if typeof(v99.substats) == "table" then
                        for _, v2 in ipairs(v99.substats) do
                            if v2 and typeof(v2.stat) == "string" then
                                if typeof(v2.value) == "number" then
                                    v93[v2.stat] = (v93[v2.stat] or 0) + v2.value;
                                end;
                            end;
                        end;
                    end;

                    v96[v99.setId] = (v96[v99.setId] or 0) + 1;
                end;
            end;
        end;
    end;

    for i, v in pairs(v96) do
        local v102 = u1.SETS[i];

        if v102 then
            if v >= 2 then
                local twoPiece = v102.twoPiece;

                if twoPiece and (typeof(twoPiece.stat) == "string" and typeof(twoPiece.value) == "number") then
                    v93[twoPiece.stat] = (v93[twoPiece.stat] or 0) + twoPiece.value;
                end;
            end;

            if v >= 4 then
                local fourPiece = v102.fourPiece;

                if fourPiece and typeof(fourPiece.stat) == "string" then
                    if typeof(fourPiece.value) == "number" then
                        v93[fourPiece.stat] = (v93[fourPiece.stat] or 0) + fourPiece.value;
                    end;
                end;
            end;
        end;
    end;

    local math_floor_ret4 = math.floor(math_floor_ret * (1 + v93.hpPct) + v93.hp + 0.5);
    local math_max_ret = math.max(1, math_floor_ret4);
    local math_floor_ret5 = math.floor(math_floor_ret2 * (1 + v93.atkPct) + v93.atk + 0.5);
    local math_max_ret2 = math.max(1, math_floor_ret5);
    local math_floor_ret6 = math.floor(math_floor_ret3 * (1 + v93.defPct) + v93.def + 0.5);
    local math_max_ret3 = math.max(0, math_floor_ret6);
    local math_floor_ret7 = math.floor(spd + v93.spd + 0.5);
    local math_max_ret4 = math.max(40, math_floor_ret7);
    local math_clamp_ret = math.clamp(critRate + v93.critRate, 0, 1);
    local math_max_ret5 = math.max(1.25, critDmg + v93.critDmg);
    local math_max_ret6 = math.max(0, v93.elemDmg);
    local v103 = 1 + (v78.basic - 1) * u1.BASIC_TRACE_STEP + (v76 >= 3 and 0.12 or 0) + v84;
    local v104 = 1 + (v78.skill - 1) * u1.SKILL_TRACE_STEP + (v76 >= 3 and 0.12 or 0) + v85;
    local v105 = 1 + (v78.ultimate - 1) * u1.ULT_TRACE_STEP + ((v95 or v76 < 5) and 0 or 0.15) + v86;

    return {
        level = v71,
        xp = v72,
        xpNeeded = u1.XpForLevel(v71),
        ascension = v73,
        levelCap = v74,
        traceCap = v75,
        resonance = v76,
        traces = v78,
        hp = math_max_ret,
        atk = math_max_ret2,
        def = math_max_ret3,
        spd = math_max_ret4,
        critRate = math_clamp_ret,
        critDmg = math_max_ret5,
        elemDmg = math_max_ret6,
        effectHit = math.max(0, v93.effectHit),
        effectRes = math.clamp(v93.effectRes, 0, 0.9),
        breakDmg = math.max(0, v93.breakDmg),
        breakDefIgnore = math.clamp(v93.breakDefIgnore, 0, 0.9),
        energyRegen = math.max(0, v93.energyRegen),
        healBoost = math.max(0, v93.healBoost),
        basicScale = v103,
        skillScale = v104,
        ultScale = v105,
        baseHp = math_floor_ret,
        baseAtk = math_floor_ret2,
        baseDef = math_floor_ret3,
        baseSpd = spd,
        baseCritRate = critRate,
        baseCritDmg = critDmg,
        setCounts = v96,
        charmId = v80,
        charmLevel = v81,
        charmSuperimpose = v82,
        charmActive = v83
    };
end;

return u1;