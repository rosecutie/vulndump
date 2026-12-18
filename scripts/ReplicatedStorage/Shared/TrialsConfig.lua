-- Decompiled with Potassium's decompiler.

local EnemyBestiary = require(script.Parent.EnemyBestiary);
local PetBattleConfig = require(script.Parent.PetBattleConfig);
local u1 = {
    QUICK_MAX = 6,
    WARDEN_WEEKLY = 3,
    TIERS = 3,
    TURN_LIMIT = 8,
    ATTRIBUTE = "PetTrials",
    TIER_INFO = table.freeze({ {
            level = 1,
            power = 1,
            drops = 1,
            res = 0
        }, {
            level = 20,
            power = 1.8,
            drops = 2,
            res = 0.1
        }, {
            level = 40,
            power = 2.8,
            drops = 3,
            res = 0.2
        } }),
    WARDEN_RES = 0.1,
    SEED_NAMES = table.freeze({
        Fire = "Ember",
        Water = "Tide",
        Earth = "Stone",
        Air = "Gale",
        Ice = "Frost",
        Lightning = "Spark",
        Nature = "Bloom",
        Quantum = "Rift"
    }),
    CATEGORIES = table.freeze({ {
            key = "treats",
            label = "Pet Guides",
            note = "EXP Books"
        }, {
            key = "ascension",
            label = "Ascension",
            note = "Ascension Cores"
        }, {
            key = "seeds",
            label = "Trace Tomes",
            note = "Trace materials"
        }, {
            key = "dens",
            label = "Relic Dens",
            note = "Artifacts & Crystals"
        }, {
            key = "warden",
            label = "Warden",
            note = "Weekly boss"
        } })
};
local v2 = {
    {
        id = "treats",
        category = "treats",
        name = "Archive of Guides",
        blurb = "Traveler\'s Pet Guides (+1,000 Pet XP each)",
        cost = 10,
        enemies = { "Earth", "Air" },
        icon = PetBattleConfig.MATERIALS.GUIDE
    },
    {
        id = "ascension",
        category = "ascension",
        name = "Starlight Shadow",
        blurb = "Starlight Ascension Cores (Pet Ascension)",
        cost = 20,
        enemies = { "Fire", "Water" },
        icon = PetBattleConfig.MATERIALS.CORE
    },
    {
        id = "seeds_fire",
        category = "seeds",
        name = "Ember Hollow",
        blurb = "Ember Trace Tomes (Fire traces & ascension)",
        cost = 10,
        element = "Fire",
        enemies = { "Fire", "Fire" },
        icon = PetBattleConfig.MATERIALS.TOME_FIRE
    },
    {
        id = "seeds_water",
        category = "seeds",
        name = "Tide Pools",
        blurb = "Tide Trace Tomes (Water traces & ascension)",
        cost = 10,
        element = "Water",
        enemies = { "Water", "Water" },
        icon = PetBattleConfig.MATERIALS.TOME_WATER
    },
    {
        id = "seeds_earth",
        category = "seeds",
        name = "Stone Garden",
        blurb = "Stone Trace Tomes (Earth traces & ascension)",
        cost = 10,
        element = "Earth",
        enemies = { "Earth", "Earth" },
        icon = PetBattleConfig.MATERIALS.TOME_EARTH
    },
    {
        id = "seeds_air",
        category = "seeds",
        name = "Gale Meadow",
        blurb = "Gale Trace Tomes (Air traces & ascension)",
        cost = 10,
        element = "Air",
        enemies = { "Air", "Air" },
        icon = PetBattleConfig.MATERIALS.TOME_AIR
    },
    {
        id = "seeds_ice",
        category = "seeds",
        name = "Glacier Spire",
        blurb = "Frost Trace Tomes (Ice traces & ascension)",
        cost = 10,
        element = "Ice",
        enemies = { "Ice", "Ice" },
        icon = PetBattleConfig.MATERIALS.TOME_ICE
    },
    {
        id = "seeds_lightning",
        category = "seeds",
        name = "Volt Concourse",
        blurb = "Spark Trace Tomes (Lightning traces & ascension)",
        cost = 10,
        element = "Lightning",
        enemies = { "Lightning", "Lightning" },
        icon = PetBattleConfig.MATERIALS.TOME_LIGHTNING
    },
    {
        id = "seeds_nature",
        category = "seeds",
        name = "Verdant Grove",
        blurb = "Bloom Trace Tomes (Nature traces & ascension)",
        cost = 10,
        element = "Nature",
        enemies = { "Nature", "Nature" },
        icon = PetBattleConfig.MATERIALS.TOME_NATURE
    },
    {
        id = "seeds_quantum",
        category = "seeds",
        name = "Singularity Rift",
        blurb = "Rift Trace Tomes (Quantum traces & ascension)",
        cost = 10,
        element = "Quantum",
        enemies = { "Quantum", "Quantum" },
        icon = PetBattleConfig.MATERIALS.TOME_QUANTUM
    },
    {
        id = "den_ember",
        category = "dens",
        name = "Den of Sparks",
        blurb = "Ember Fang & Zephyr Pulse artifacts + Relic Crystals",
        cost = 40,
        sets = { "ember_fang", "zephyr_pulse" },
        enemies = { "Fire", "Air" },
        icon = PetBattleConfig.MATERIALS.CRYSTAL
    },
    {
        id = "den_tide",
        category = "dens",
        name = "Den of Tides",
        blurb = "Astral Tide & Titan Shell artifacts + Relic Crystals",
        cost = 40,
        sets = { "astral_tide", "titan_shell" },
        enemies = { "Water", "Earth" },
        icon = PetBattleConfig.MATERIALS.CRYSTAL
    },
    {
        id = "den_crit",
        category = "dens",
        name = "Den of Fangs",
        blurb = "Ember Fang & Astral Tide artifacts + Relic Crystals",
        cost = 40,
        sets = { "ember_fang", "astral_tide" },
        enemies = { "Fire", "Water" },
        icon = PetBattleConfig.MATERIALS.CRYSTAL
    },
    {
        id = "den_guard",
        category = "dens",
        name = "Den of Shells",
        blurb = "Titan Shell & Zephyr Pulse artifacts + Relic Crystals",
        cost = 40,
        sets = { "titan_shell", "zephyr_pulse" },
        enemies = { "Earth", "Air" },
        icon = PetBattleConfig.MATERIALS.CRYSTAL
    },
    {
        id = "den_cinder",
        category = "dens",
        name = "Den of Embers",
        blurb = "Cinderforge & Ember Fang artifacts + Relic Crystals",
        cost = 40,
        sets = { "cinderforge", "ember_fang" },
        enemies = { "Fire", "Earth" },
        icon = PetBattleConfig.MATERIALS.CRYSTAL
    },
    {
        id = "warden",
        category = "warden",
        name = "The Hollow Warden",
        blurb = "Weekly Boss: Hollow Warden Crests, Ascension Cores & 5-star artifact",
        cost = 30,
        enemies = { "Earth", "Air" },
        icon = PetBattleConfig.MATERIALS.CREST
    },
    {
        id = "nyx_solis",
        category = "warden",
        name = "Nyx-Solis, Star-Eater",
        blurb = "Weekly Boss: Hollow Warden Crests, Ascension Cores & 5-star artifact",
        cost = 30,
        enemies = { "Air", "Fire" },
        icon = PetBattleConfig.MATERIALS.CREST
    }
};
local u3 = {};

for _, v in ipairs(v2) do
    u3[v.id] = v;
end;

u1.LIST = table.freeze(v2);

function u1.Get(p4) -- Line: 113
    -- upvalues: u3 (copy)
    if typeof(p4) == "string" then
        return u3[p4];
    end;

    return nil;
end;

function u1.Drops(p5: table, p6: number) -- Line: 119
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p6);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.TIERS);
    local v7 = {
        treats = 0,
        cores = 0,
        seeds = 0,
        dust = 0,
        crests = 0,
        artifacts = 0,
        fiveStarChance = 0
    };

    if p5.category == "treats" then
        v7.treats = ({ 2, 5, 9 })[math_clamp_ret];

        return v7;
    end;

    if p5.category == "ascension" then
        v7.cores = ({ 2, 4, 7 })[math_clamp_ret];

        return v7;
    end;

    if p5.category == "seeds" then
        v7.seeds = ({ 3, 6, 9 })[math_clamp_ret];

        return v7;
    end;

    if p5.category == "dens" then
        v7.artifacts = math_clamp_ret == 3 and 3 or 2;
        v7.dust = ({ 20, 40, 60 })[math_clamp_ret];
        v7.fiveStarChance = ({ 0.15, 0.3, 0.45 })[math_clamp_ret];

        return v7;
    end;

    v7.crests = math_clamp_ret;
    v7.cores = ({ 2, 3, 5 })[math_clamp_ret];
    v7.artifacts = 1;
    v7.fiveStarChance = 1;

    return v7;
end;

local u8 = {
    treats = { { "bramble_golem", "mothshade" }, { "gloom_beetle", "gale_shrieker", "cinder_wisp" }, { "lantern_mimic", "mothshade", "dewdrop_slime" } },
    ascension = { { "cinder_wisp", "dewdrop_slime" }, { "lantern_mimic", "rime_jelly", "slag_imp" }, { "ignis", "slag_imp", "cinder_wisp" } },
    seeds_fire = { { "cinder_wisp", "slag_imp" }, { "cinder_wisp", "slag_imp", "cinder_wisp" }, { "cinderforged_automaton", "cinder_wisp", "slag_imp" } },
    seeds_water = { { "dewdrop_slime", "rime_jelly" }, { "dewdrop_slime", "rime_jelly", "rime_jelly" }, { "glacial_tideweaver", "dewdrop_slime", "rime_jelly" } },
    seeds_earth = { { "bramble_golem", "gloom_beetle" }, { "bramble_golem", "gloom_beetle", "gloom_beetle" }, { "basalt_sentinel", "bramble_golem", "gloom_beetle" } },
    seeds_air = { { "mothshade", "gale_shrieker" }, { "mothshade", "gale_shrieker", "mothshade" }, { "tempest_harpy", "mothshade", "gale_shrieker" } },
    seeds_ice = { { "glacier_shardling", "rime_jelly" }, { "glacier_shardling", "glacier_shardling", "rime_jelly" }, { "permafrost_warden", "glacier_shardling", "rime_jelly" } },
    seeds_lightning = { { "volt_sparkling", "volt_sparkling" }, { "volt_sparkling", "volt_sparkling", "volt_sparkling" }, { "storm_conductor", "volt_sparkling", "volt_sparkling" } },
    seeds_nature = { { "spore_sproutling", "bramble_golem" }, { "spore_sproutling", "spore_sproutling", "bramble_golem" }, { "elder_thornweaver", "spore_sproutling", "bramble_golem" } },
    seeds_quantum = { { "void_prismite", "mothshade" }, { "void_prismite", "void_prismite", "mothshade" }, { "rift_architect", "void_prismite", "mothshade" } },
    den_ember = { { "cinder_wisp", "mothshade" }, { "cinderforged_automaton", "cinder_wisp", "mothshade" }, { "cinderforged_automaton", "tempest_harpy", "slag_imp" } },
    den_tide = { { "dewdrop_slime", "bramble_golem" }, { "glacial_tideweaver", "dewdrop_slime", "bramble_golem" }, { "glacial_tideweaver", "basalt_sentinel", "rime_jelly" } },
    den_crit = { { "slag_imp", "rime_jelly" }, { "lantern_mimic", "slag_imp", "rime_jelly" }, { "lantern_mimic", "umbral_mirrorling", "dewdrop_slime" } },
    den_guard = { { "gloom_beetle", "gale_shrieker" }, { "basalt_sentinel", "gloom_beetle", "gale_shrieker" }, { "basalt_sentinel", "umbral_mirrorling", "gale_shrieker" } },
    den_cinder = { { "cinder_wisp", "bramble_golem" }, { "cinderforged_automaton", "bramble_golem", "slag_imp" }, { "cinderforged_automaton", "basalt_sentinel", "slag_imp" } }
};
local u9 = {
    warden = { "hollow_warden", "extinguished_lantern", "extinguished_lantern" },
    nyx_solis = { "nyx_solis", "eclipse_shard", "eclipse_shard" }
};

function u1.EncounterId(p10: string, p11: number) -- Line: 228
    return string.format("trial:%s:%d", p10, p11);
end;

local u12 = {};

function u1.Encounter(p13) -- Line: 235
    -- upvalues: u12 (copy), u1 (copy), u9 (copy), EnemyBestiary (copy), u8 (copy)
    if typeof(p13) ~= "string" then
        return nil;
    end;

    if u12[p13] then
        return u12[p13];
    end;

    local v14, v15 = p13:match("^trial:([%w_]+):(%d)$");
    local v16 = u1.Get(v14);
    local v17 = tonumber(v15);

    if not (v16 and (v17 and (v17 >= 1 and u1.TIERS >= v17))) then
        return nil;
    end;

    local power = u1.TIER_INFO[v17].power;
    local res = u1.TIER_INFO[v17].res;
    local v18 = {};

    if v16.category == "warden" then
        local v19 = u9[v16.id] or u9.warden;
        local v20 = {};

        for _, v in ipairs(v19) do
            v20[v] = (v20[v] or 0) + 1;
        end;

        local v21 = {};

        for _, v in ipairs(v19) do
            v21[v] = (v21[v] or 0) + 1;
            local v22 = v20[v] <= 1 and "" or " " .. string.char(v21[v] + 64);
            table.insert(v18, EnemyBestiary.Build(v, power, res + u1.WARDEN_RES, v22));
        end;
    else
        local v23 = u8[v16.id];

        if v23 then
            v23 = v23[v17];
        end;

        if v23 then
            local v24 = {};

            for _, v in ipairs(v23) do
                v24[v] = (v24[v] or 0) + 1;
            end;

            local v25 = {};

            for _, v in ipairs(v23) do
                v25[v] = (v25[v] or 0) + 1;
                local v26 = v24[v] <= 1 and "" or " " .. string.char(v25[v] + 64);
                table.insert(v18, EnemyBestiary.Build(v, power, res, v26));
            end;
        else
            local v27 = v16.enemies[1] == v16.enemies[2];

            for i, v in ipairs(v16.enemies) do
                table.insert(v18, u1.ElementEnemy(v, power, v27 and (i == 1 and " A" or " B") or "", res));
            end;
        end;
    end;

    local v28 = {
        rewardMedal = 0,
        id = p13,
        name = v16.name,
        title = string.format("%s %s", v16.name, string.rep("I", v17)),
        iconId = v16.icon,
        enemies = v18
    };
    u12[p13] = v28;

    return v28;
end;

function u1.ElementEnemy(p29: any, p30: number, p31: string, p32: number) -- Line: 286
    -- upvalues: EnemyBestiary (copy)
    local v33 = EnemyBestiary.NORMAL_BY_ELEMENT[p29];

    if v33 then
        v33 = v33[1];
    end;

    return EnemyBestiary.Build(not v33 and 18001 or v33.id, p30, p32, p31);
end;

function u1.WardenEnemies(p34: number, p35: number) -- Line: 292
    -- upvalues: EnemyBestiary (copy), u1 (copy)
    return { EnemyBestiary.Build("hollow_warden", p34, p35 + u1.WARDEN_RES), EnemyBestiary.Build("extinguished_lantern", p34, p35 + u1.WARDEN_RES, " A"), EnemyBestiary.Build("extinguished_lantern", p34, p35 + u1.WARDEN_RES, " B") };
end;

function u1.Stars(p36: number, p37: number, p38: number?) -- Line: 301
    -- upvalues: u1 (copy)
    local v39 = 1;

    if p36 <= u1.TURN_LIMIT then
        v39 = v39 + 1;
    end;

    if math.max(1, p38 or 2) <= p37 then
        v39 = v39 + 1;
    end;

    return v39;
end;

return u1;