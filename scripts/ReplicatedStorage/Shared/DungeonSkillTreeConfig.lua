-- Decompiled with Potassium's decompiler.

local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 210, 112);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 86, 112);
local Color3_fromRGB_ret3 = Color3.fromRGB(88, 212, 148);
local Color3_fromRGB_ret4 = Color3.fromRGB(178, 132, 255);
u1.LIFESTEAL_ICD = 1.5;
u1.ROOM_SHIELD_DUR = 18;
u1.BLOCK_CAP = 40;
u1.DEF_IGNORE_CAP = 0.45;
u1.DEFAULT_DASH_CD = 2.2;
u1.BRANCHES = table.freeze({
    offense = table.freeze({
        key = "offense",
        name = "Crimson Blade",
        shortName = "CRIMSON",
        tagline = "ATK, CRIT, Armor Shred & Boss Execution",
        col = 1,
        accent = Color3_fromRGB_ret2
    }),
    defense = table.freeze({
        key = "defense",
        name = "Aegis Bastion",
        shortName = "AEGIS",
        tagline = "HP, DEF, Block, Dash Agility & Room Shields",
        col = 2,
        accent = Color3_fromRGB_ret3
    }),
    arcane = table.freeze({
        key = "arcane",
        name = "Astral Conduit",
        shortName = "ASTRAL",
        tagline = "Elemental Reactions, Pet Squad & Lich Economy",
        col = 3,
        accent = Color3_fromRGB_ret4
    })
});
u1.BRANCH_ORDER = table.freeze({ "offense", "defense", "arcane" });
local u2 = {
    table.freeze({
        id = "core_awakening",
        name = "Abyssal Core",
        shortName = "Core",
        branch = "core",
        row = 0,
        col = 2,
        keystone = false,
        icon = "gate",
        maxRank = 5,
        reqId = nil,
        reqRank = 0,
        blurb = "Awakens your personal Abyssal Circuit, strengthening core vitality, attack, defense, and crit precision.",
        accent = Color3_fromRGB_ret,
        costs = table.freeze({ 20, 35, 50, 70, 95 }),
        perRank = table.freeze({
            hp = 30,
            atk = 2,
            def = 3,
            crit = 1
        })
    }),
    table.freeze({
        id = "off_might",
        name = "Sharpened Edge",
        shortName = "Might",
        branch = "offense",
        row = 1,
        col = 1,
        keystone = false,
        icon = "dmg",
        maxRank = 5,
        reqId = "core_awakening",
        reqRank = 1,
        blurb = "Hones weapon strikes with flat and percentage Dungeon ATK scaling.",
        accent = Color3_fromRGB_ret2,
        costs = table.freeze({ 25, 40, 60, 85, 115 }),
        perRank = table.freeze({
            atk = 4,
            atkPct = 0.04
        })
    }),
    table.freeze({
        id = "off_crit",
        name = "Keen Precision",
        shortName = "Crit",
        branch = "offense",
        row = 2,
        col = 1,
        keystone = false,
        icon = "crit",
        maxRank = 5,
        reqId = "off_might",
        reqRank = 2,
        blurb = "Raises personal CRIT Rate and CRIT DMG on every Dungeon strike.",
        accent = Color3_fromRGB_ret2,
        costs = table.freeze({ 35, 55, 80, 110, 145 }),
        perRank = table.freeze({
            crit = 3,
            cdmg = 8
        })
    }),
    table.freeze({
        id = "off_pierce",
        name = "Armor Sundering",
        shortName = "Pierce",
        branch = "offense",
        row = 3,
        col = 1,
        keystone = false,
        icon = "break",
        maxRank = 5,
        reqId = "off_crit",
        reqRank = 2,
        blurb = "Slices through high Currency Wars enemy DEF and accelerates Boss Toughness breaks.",
        accent = Color3_fromRGB_ret2,
        costs = table.freeze({ 50, 75, 105, 140, 185 }),
        perRank = table.freeze({
            defIgnore = 0.04,
            breakPct = 6
        })
    }),
    table.freeze({
        id = "off_apex",
        name = "Executioner\'s Verdict",
        shortName = "Verdict",
        branch = "offense",
        row = 4,
        col = 1,
        keystone = true,
        icon = "crown",
        maxRank = 3,
        reqId = "off_pierce",
        reqRank = 3,
        blurb = "Capstone: Massively amplifies CRIT DMG, Boss Damage, and Armor Penetration.",
        accent = Color3_fromRGB_ret2,
        costs = table.freeze({ 110, 175, 260 }),
        perRank = table.freeze({
            cdmg = 15,
            bossDmgPct = 0.05,
            defIgnore = 0.02
        })
    }),
    table.freeze({
        id = "def_vitality",
        name = "Iron Constitution",
        shortName = "Vitality",
        branch = "defense",
        row = 1,
        col = 2,
        keystone = false,
        icon = "hp",
        maxRank = 5,
        reqId = "core_awakening",
        reqRank = 1,
        blurb = "Fortifies your base Dungeon Max HP pool against heavy elite and boss bursts.",
        accent = Color3_fromRGB_ret3,
        costs = table.freeze({ 25, 40, 60, 85, 115 }),
        perRank = table.freeze({
            hp = 45,
            hpPct = 0.04
        })
    }),
    table.freeze({
        id = "def_fortress",
        name = "Abyssal Plating",
        shortName = "Plating",
        branch = "defense",
        row = 2,
        col = 2,
        keystone = false,
        icon = "def",
        maxRank = 5,
        reqId = "def_vitality",
        reqRank = 2,
        blurb = "Hardens your Dungeon DEF and adds flat Damage Reduction / Block.",
        accent = Color3_fromRGB_ret3,
        costs = table.freeze({ 35, 55, 80, 110, 145 }),
        perRank = table.freeze({
            def = 10,
            blockPct = 2
        })
    }),
    table.freeze({
        id = "def_agility",
        name = "Phantom Footwork",
        shortName = "Agility",
        branch = "defense",
        row = 3,
        col = 2,
        keystone = false,
        icon = "heal",
        maxRank = 5,
        reqId = "def_fortress",
        reqRank = 2,
        blurb = "Shortens Dash cooldown and restores HP on Critical Hits (1.5s ICD).",
        accent = Color3_fromRGB_ret3,
        costs = table.freeze({ 50, 75, 105, 140, 185 }),
        perRank = table.freeze({
            dashReduce = 0.08,
            lifestealPct = 0.012
        })
    }),
    table.freeze({
        id = "def_apex",
        name = "Undying Aegis",
        shortName = "Aegis",
        branch = "defense",
        row = 4,
        col = 2,
        keystone = true,
        icon = "life",
        maxRank = 3,
        reqId = "def_agility",
        reqRank = 3,
        blurb = "Capstone: Grants an 18s Barrier Shield at the start of every combat room plus Block and HP.",
        accent = Color3_fromRGB_ret3,
        costs = table.freeze({ 110, 175, 260 }),
        perRank = table.freeze({
            startShieldPct = 0.08,
            blockPct = 3,
            hp = 50
        })
    }),
    table.freeze({
        id = "arc_elem",
        name = "Elemental Resonance",
        shortName = "Elemental",
        branch = "arcane",
        row = 1,
        col = 3,
        keystone = false,
        icon = "critdmg",
        maxRank = 5,
        reqId = "core_awakening",
        reqRank = 1,
        blurb = "Empowers all elemental strikes and amplifies every Elemental Reaction.",
        accent = Color3_fromRGB_ret4,
        costs = table.freeze({ 25, 40, 60, 85, 115 }),
        perRank = table.freeze({
            elemDmgPct = 0.05,
            reactionDmgPct = 0.06
        })
    }),
    table.freeze({
        id = "arc_pet",
        name = "Astral Bond",
        shortName = "Pet Bond",
        branch = "arcane",
        row = 2,
        col = 3,
        keystone = false,
        icon = "party",
        maxRank = 5,
        reqId = "arc_elem",
        reqRank = 2,
        blurb = "Boosts your 3-Pet squad\'s Dungeon damage and accelerates Pet Energy gain.",
        accent = Color3_fromRGB_ret4,
        costs = table.freeze({ 35, 55, 80, 110, 145 }),
        perRank = table.freeze({
            petDmgPct = 0.05,
            petEnergyPct = 0.06
        })
    }),
    table.freeze({
        id = "arc_souls",
        name = "Lich\'s Bargain",
        shortName = "Souls",
        branch = "arcane",
        row = 3,
        col = 3,
        keystone = false,
        icon = "souls",
        maxRank = 5,
        reqId = "arc_pet",
        reqRank = 2,
        blurb = "Starts every run with bonus Souls and increases Souls harvested from monsters.",
        accent = Color3_fromRGB_ret4,
        costs = table.freeze({ 50, 75, 105, 140, 185 }),
        perRank = table.freeze({
            startSouls = 18,
            soulGainPct = 0.04
        })
    }),
    (table.freeze({
        id = "arc_apex",
        name = "Convergence Singularity",
        shortName = "Singularity",
        branch = "arcane",
        row = 4,
        col = 3,
        keystone = true,
        icon = "trophy",
        maxRank = 3,
        reqId = "arc_souls",
        reqRank = 3,
        blurb = "Capstone: Supercharges Reactions, Pet DMG, Break Effect, and grants +1 Curio Reroll per run.",
        unlockReroll = true,
        accent = Color3_fromRGB_ret4,
        costs = table.freeze({ 110, 175, 260 }),
        perRank = table.freeze({
            reactionDmgPct = 0.1,
            petDmgPct = 0.08,
            breakPct = 6
        })
    }))
};
u1.NODES = table.freeze(u2);
local u3 = {};
local v4 = 0;
local v5 = 0;

for _, v in ipairs(u2) do
    u3[v.id] = v;
    v4 = v4 + v.maxRank;
    local v6 = v;

    for i = 1, v.maxRank do
        v5 = v5 + (v6.costs[i] or 0);
        local _ = i;
    end;
end;

u1.NODE_BY_ID = table.freeze(u3);
u1.MAX_TOTAL_RANKS = v4;
u1.TOTAL_MAX_ESSENCE = v5;
local table_freeze_ret = table.freeze({
    glimmer = 35,
    ember = 55,
    flare = 80,
    beacon = 115,
    starfire = 165,
    eclipse = 230,
    chill_1 = 28,
    chill_2 = 42,
    chill_3 = 62,
    chill_4 = 90,
    chill_5 = 125
});

function u1.NodeById(p7) -- Line: 414
    -- upvalues: u3 (copy)
    if typeof(p7) == "string" then
        return u3[p7];
    end;

    return nil;
end;

function u1.RankOf(p8: table?, p9: string) -- Line: 419
    -- upvalues: u3 (copy)
    if typeof(p8) ~= "table" then
        return 0;
    end;

    local v10 = u3[p9];

    if not v10 then
        return 0;
    end;

    local v11 = p8[p9];

    if typeof(v11) ~= "number" or v11 ~= v11 then
        return 0;
    end;

    local math_floor_ret = math.floor(v11);

    return math.clamp(math_floor_ret, 0, v10.maxRank);
end;

function u1.SanitizeRanks(p12) -- Line: 428
    -- upvalues: u2 (copy)
    local v13 = {};

    if typeof(p12) ~= "table" then
        return v13;
    end;

    for _, v in ipairs(u2) do
        local v14 = p12[v.id];

        if typeof(v14) == "number" and (v14 == v14 and v14 > 0) then
            local id = v.id;
            local math_floor_ret = math.floor(v14);
            v13[id] = math.clamp(math_floor_ret, 1, v.maxRank);
        end;
    end;

    for _, v in ipairs(u2) do
        if v13[v.id] and (v.reqId and (v13[v.reqId] or 0) < v.reqRank) then
            v13[v.id] = nil;
        end;
    end;

    return v13;
end;

function u1.SpentEssence(p15: table?) -- Line: 450
    -- upvalues: u2 (copy), u1 (copy)
    if typeof(p15) ~= "table" then
        return 0;
    end;

    local v16 = 0;

    for _, v in ipairs(u2) do
        local v17 = v;

        for i = 1, u1.RankOf(p15, v.id) do
            v16 = v16 + (v17.costs[i] or 0);
            local _ = i;
        end;
    end;

    return v16;
end;

function u1.NextCost(p18: string, p19: number) -- Line: 462
    -- upvalues: u3 (copy)
    local v20 = u3[p18];

    if not v20 then
        return nil;
    end;

    local math_floor_ret = math.floor(p19);
    local v21 = math.max(0, math_floor_ret) + 1;

    if v20.maxRank < v21 then
        return nil;
    end;

    return v20.costs[v21];
end;

function u1.IsUnlocked(p22: table?, p23: string) -- Line: 470
    -- upvalues: u3 (copy), u1 (copy)
    local v24 = u3[p23];

    if not v24 then
        return false, "Unknown Skill Tree node.";
    end;

    if v24.reqId and v24.reqRank > 0 then
        local v25 = u3[v24.reqId];
        local v26 = u1.RankOf(p22, v24.reqId);

        if v26 < v24.reqRank then
            local v27;

            if v25 then
                v27 = v25.name;
            else
                v27 = v24.reqId;
            end;

            return false, string.format("Requires %s Lv.%d (%d/%d).", v27, v24.reqRank, v26, v24.reqRank);
        end;
    end;

    return true, nil;
end;

function u1.CanUpgrade(p28: table?, p29: number, p30: string) -- Line: 484
    -- upvalues: u3 (copy), u1 (copy)
    local v31 = u3[p30];

    if not v31 then
        return false, "Unknown Skill Tree node.", nil;
    end;

    local v32, v33 = u1.IsUnlocked(p28, p30);

    if not v32 then
        return false, v33, nil;
    end;

    local v34 = u1.RankOf(p28, p30);

    if v31.maxRank <= v34 then
        return false, v31.name .. " is already maxed.", nil;
    end;

    local v35 = v31.costs[v34 + 1];

    if not v35 then
        return false, v31.name .. " is already maxed.", nil;
    end;

    local v36;

    if typeof(p29) == "number" and p29 == p29 then
        local math_floor_ret = math.floor(p29);
        v36 = math.max(0, math_floor_ret);
    else
        v36 = 0;
    end;

    if v36 < v35 then
        return false, string.format("Need %d Delve Essence (%d/%d).", v35, v36, v35), v35;
    end;

    return true, nil, v35;
end;

function u1.CountUpgradeable(p37: table?, p38: number) -- Line: 506
    -- upvalues: u2 (copy), u1 (copy)
    local v39 = 0;

    for _, v in ipairs(u2) do
        if u1.CanUpgrade(p37, p38, v.id) then
            v39 = v39 + 1;
        end;
    end;

    return v39;
end;

function u1.ComputeBonuses(p40: table?) -- Line: 517
    -- upvalues: u2 (copy), u1 (copy)
    local v41 = 0;
    local v42 = 0;
    local v43 = 0;
    local v44 = 0;
    local v45 = 0;
    local v46 = 0;
    local v47 = 0;
    local v48 = 0;
    local v49 = 0;
    local v50 = 0;
    local v51 = 0;
    local v52 = 0;
    local v53 = 0;
    local v54 = 0;
    local v55 = 0;
    local v56 = 0;
    local v57 = 0;
    local v58 = 0;
    local v59 = 0;
    local v60 = 0;
    local v61 = 0;
    local v62 = 0;
    local v63 = 0;

    for _, v in ipairs(u2) do
        local v64 = u1.RankOf(p40, v.id);

        if v64 > 0 then
            v48 = v48 + v64;
            local v65 = v;

            for i = 1, v64 do
                v60 = v60 + (v65.costs[i] or 0);
                local _ = i;
            end;

            local perRank = v65.perRank;

            if perRank.hp then
                v49 = v49 + perRank.hp * v64;
            end;

            if perRank.hpPct then
                v50 = v50 + perRank.hpPct * v64;
            end;

            if perRank.atk then
                v45 = v45 + perRank.atk * v64;
            end;

            if perRank.atkPct then
                v46 = v46 + perRank.atkPct * v64;
            end;

            if perRank.def then
                v47 = v47 + perRank.def * v64;
            end;

            if perRank.crit then
                v57 = v57 + perRank.crit * v64;
            end;

            if perRank.cdmg then
                v58 = v58 + perRank.cdmg * v64;
            end;

            if perRank.defIgnore then
                v59 = v59 + perRank.defIgnore * v64;
            end;

            if perRank.breakPct then
                v51 = v51 + perRank.breakPct * v64;
            end;

            if perRank.blockPct then
                v61 = v61 + perRank.blockPct * v64;
            end;

            if perRank.dashReduce then
                v62 = v62 + perRank.dashReduce * v64;
            end;

            if perRank.lifestealPct then
                v41 = v41 + perRank.lifestealPct * v64;
            end;

            if perRank.startShieldPct then
                v52 = v52 + perRank.startShieldPct * v64;
            end;

            if perRank.elemDmgPct then
                v53 = v53 + perRank.elemDmgPct * v64;
            end;

            if perRank.reactionDmgPct then
                v54 = v54 + perRank.reactionDmgPct * v64;
            end;

            if perRank.petDmgPct then
                v55 = v55 + perRank.petDmgPct * v64;
            end;

            if perRank.petEnergyPct then
                v56 = v56 + perRank.petEnergyPct * v64;
            end;

            if perRank.startSouls then
                v42 = v42 + perRank.startSouls * v64;
            end;

            if perRank.soulGainPct then
                v43 = v43 + perRank.soulGainPct * v64;
            end;

            if perRank.bossDmgPct then
                v44 = v44 + perRank.bossDmgPct * v64;
            end;

            if v65.unlockReroll then
                v63 = v63 + 1;
            end;
        end;
    end;

    return {
        totalRanks = v48,
        spentEssence = v60,
        hp = math.floor(v49 + 0.5),
        hpPct = v50,
        atk = math.floor(v45 + 0.5),
        atkPct = v46,
        def = math.floor(v47 + 0.5),
        crit = math.floor(v57 + 0.5),
        cdmg = math.floor(v58 + 0.5),
        defIgnore = math.min(u1.DEF_IGNORE_CAP, v59),
        breakPct = math.floor(v51 + 0.5),
        blockPct = math.floor(v61 + 0.5),
        dashReduce = v62,
        lifestealPct = v41,
        startShieldPct = v52,
        elemDmgPct = v53,
        reactionDmgPct = v54,
        petDmgPct = v55,
        petEnergyPct = v56,
        startSouls = math.floor(v42 + 0.5),
        soulGainPct = v43,
        bossDmgPct = v44,
        extraCurioRerolls = v63
    };
end;

function u1.FormatRankEffect(p66: string, p67: number) -- Line: 591
    -- upvalues: u3 (copy)
    local v68 = u3[p66];

    if not v68 then
        return "";
    end;

    local math_floor_ret = math.floor(p67);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, v68.maxRank);

    if math_clamp_ret <= 0 then
        return "Not unlocked yet";
    end;

    local perRank = v68.perRank;
    local v69 = {};

    if perRank.hp then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.hp * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d HP", math_floor_ret2));
    end;

    if perRank.hpPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.hpPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Max HP", math_floor_ret2));
    end;

    if perRank.atk then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.atk * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d ATK", math_floor_ret2));
    end;

    if perRank.atkPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.atkPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% ATK", math_floor_ret2));
    end;

    if perRank.def then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.def * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d DEF", math_floor_ret2));
    end;

    if perRank.crit then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.crit * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d%% CRIT Rate", math_floor_ret2));
    end;

    if perRank.cdmg then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.cdmg * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d%% CRIT DMG", math_floor_ret2));
    end;

    if perRank.defIgnore then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.defIgnore * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% DEF PEN", math_floor_ret2));
    end;

    if perRank.breakPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.breakPct * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d%% Break", math_floor_ret2));
    end;

    if perRank.blockPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.blockPct * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d%% Block/DR", math_floor_ret2));
    end;

    if perRank.dashReduce then
        table.insert(v69, string.format("-%.2fs Dash CD", perRank.dashReduce * math_clamp_ret));
    end;

    if perRank.lifestealPct then
        table.insert(v69, string.format("+%.1f%% Crit Lifesteal", perRank.lifestealPct * math_clamp_ret * 100));
    end;

    if perRank.startShieldPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.startShieldPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Room Shield", math_floor_ret2));
    end;

    if perRank.elemDmgPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.elemDmgPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Elem DMG", math_floor_ret2));
    end;

    if perRank.reactionDmgPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.reactionDmgPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Reaction DMG", math_floor_ret2));
    end;

    if perRank.petDmgPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.petDmgPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Pet DMG", math_floor_ret2));
    end;

    if perRank.petEnergyPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.petEnergyPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Pet Energy", math_floor_ret2));
    end;

    if perRank.startSouls then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.startSouls * math_clamp_ret + 0.5);
        table.insert(v69, string_format("+%d Start Souls", math_floor_ret2));
    end;

    if perRank.soulGainPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.soulGainPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Kill Souls", math_floor_ret2));
    end;

    if perRank.bossDmgPct then
        local string_format = string.format;
        local math_floor_ret2 = math.floor(perRank.bossDmgPct * math_clamp_ret * 100 + 0.5);
        table.insert(v69, string_format("+%d%% Boss DMG", math_floor_ret2));
    end;

    if v68.unlockReroll and math_clamp_ret >= 1 then
        table.insert(v69, "+1 Curio Reroll");
    end;

    return table.concat(v69, " · ");
end;

function u1.EssenceForRun(p70: number, p71: number, p72: boolean, p73: string?, p74: string?, p75: number?, p76: number?, p77: boolean?) -- Line: 627
    -- upvalues: table_freeze_ret (copy)
    local v78;

    if typeof(p70) == "number" and p70 == p70 then
        local math_floor_ret = math.floor(p70);
        v78 = math.max(0, math_floor_ret);
    else
        v78 = 0;
    end;

    if v78 <= 0 then
        return 0;
    end;

    local v79 = (typeof(p71) ~= "number" or p71 <= 0) and 4 or math.floor(p71);
    local v80 = table_freeze_ret[tostring(p73 or "glimmer")] or 35;
    local v81;

    if typeof(p75) == "number" and p75 == p75 then
        local math_floor_ret = math.floor(p75);
        v81 = math.clamp(math_floor_ret, 0, 8);
    else
        v81 = 0;
    end;

    local v82;

    if typeof(p76) == "number" and p76 == p76 then
        local math_floor_ret = math.floor(p76);
        v82 = math.clamp(math_floor_ret, 0, 5);
    else
        v82 = 0;
    end;

    local v83 = v80 * (p74 == "chill" and 1 or v81 * 0.1 + 1) * (v82 * 0.08 + 1) * (p74 == "chill" and 0.75 or 1);
    local v84;

    if p72 and v79 <= v78 then
        v84 = math.floor(v83 + 0.5);
    else
        local v85 = v78 / math.max(1, v79);
        local math_clamp_ret = math.clamp(v85, 0.15, 0.9);
        local math_floor_ret = math.floor(v83 * math_clamp_ret * 0.65 + 0.5);
        v84 = math.max(8, math_floor_ret);
    end;

    if p77 == true and p72 then
        v84 = v84 + 35;
    end;

    return math.max(0, v84);
end;

function u1.ComputeCombatSheet(p86: table?, p87: table?, p88: table?, p89: table?, p90: table?) -- Line: 662
    -- upvalues: u1 (copy)
    local v91 = (not p86 or typeof(p86.hp) ~= "number") and 500 or p86.hp;
    local v92 = (not p86 or typeof(p86.damage) ~= "number") and 20 or p86.damage;
    local v93 = (not p86 or typeof(p86.crit) ~= "number") and 5 or p86.crit;
    local v94 = (not p86 or typeof(p86.critDamage) ~= "number") and 150 or p86.critDamage;
    local v95 = (not p86 or typeof(p86.defense) ~= "number") and 12 or p86.defense;
    local v96 = (not p87 or typeof(p87.hp) ~= "number") and 0 or p87.hp;
    local v97 = (not p87 or typeof(p87.def) ~= "number") and 0 or p87.def;
    local v98 = (not p87 or typeof(p87.dmg) ~= "number") and 0 or p87.dmg;
    local v99 = (not p87 or typeof(p87.crit) ~= "number") and 0 or p87.crit;
    local v100 = (not p87 or typeof(p87.cdmg) ~= "number") and 0 or p87.cdmg;
    local v101 = (not p87 or typeof(p87.breakPct) ~= "number") and 0 or p87.breakPct;
    local v102 = (not p87 or typeof(p87.blockPct) ~= "number") and 0 or p87.blockPct;
    local v103 = (not p87 or typeof(p87.dashReduce) ~= "number") and 0 or p87.dashReduce;
    local v104 = p88 or u1.ComputeBonuses(nil);
    local v105 = (not p90 or typeof(p90.hpPct) ~= "number") and 0 or p90.hpPct;
    local v106 = (not p90 or typeof(p90.dmgPct) ~= "number") and 0 or p90.dmgPct;
    local v107 = (not p90 or typeof(p90.critPct) ~= "number") and 0 or p90.critPct;
    local v108 = (not p90 or typeof(p90.cdmgPct) ~= "number") and 0 or p90.cdmgPct;
    local v109 = (not p90 or typeof(p90.breakPct) ~= "number") and 0 or math.floor(p90.breakPct * 100 + 0.5);
    local v110 = not (p90 and (typeof(p90.dashCdMult) == "number" and (p90.dashCdMult > 0 and p90.dashCdMult < 1))) and 1 or p90.dashCdMult;
    local v111 = not (p89 and (typeof(p89.dmgMult) == "number" and p89.dmgMult > 0)) and 1 or p89.dmgMult;
    local v112 = (not p89 or typeof(p89.critAdd) ~= "number") and 0 or p89.critAdd;
    local v113 = (not p89 or typeof(p89.cdmgAdd) ~= "number") and 0 or p89.cdmgAdd;
    local math_floor_ret = math.floor((v91 + v96 + v104.hp) * (1 + v104.hpPct + v105) + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor((v92 + v98 + v104.atk) * (1 + v104.atkPct + v106) + 0.5);
    local math_max_ret2 = math.max(1, math_floor_ret2);
    local math_floor_ret3 = math.floor(math_max_ret2 * v111 + 0.5);
    local math_max_ret3 = math.max(1, math_floor_ret3);
    local v114 = v95 + v97 + v104.def;
    local math_floor_ret4 = math.floor(v93 + v99 + v104.crit + v107 + v112 + 0.5);
    local math_min_ret = math.min(100, math_floor_ret4);
    local math_floor_ret5 = math.floor(v94 + v100 + v104.cdmg + v108 + v113 + 0.5);
    local math_min_ret2 = math.min(150, v101 + v104.breakPct + v109);
    local math_min_ret3 = math.min(u1.BLOCK_CAP, v102 + v104.blockPct);
    local math_max_ret4 = math.max(0.65, (u1.DEFAULT_DASH_CD - v103 - v104.dashReduce) * v110);

    return {
        hp = math_max_ret,
        atk = math_max_ret3,
        baseAtk = math_max_ret2,
        def = v114,
        crit = math_min_ret,
        cdmg = math_floor_ret5,
        defIgnore = math.min(u1.DEF_IGNORE_CAP, v104.defIgnore),
        breakPct = math_min_ret2,
        blockPct = math_min_ret3,
        dashCooldown = math_max_ret4,
        elemDmgPct = v104.elemDmgPct,
        reactionDmgPct = v104.reactionDmgPct,
        petDmgPct = v104.petDmgPct,
        petEnergyPct = v104.petEnergyPct,
        lifestealPct = v104.lifestealPct,
        startShieldPct = v104.startShieldPct,
        bossDmgPct = v104.bossDmgPct,
        startSouls = v104.startSouls,
        soulGainPct = v104.soulGainPct,
        extraCurioRerolls = v104.extraCurioRerolls,
        skillRanks = v104.totalRanks
    };
end;

return u1;