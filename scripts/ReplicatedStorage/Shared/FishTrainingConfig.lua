-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ItemAtlas = require(ReplicatedStorage.Shared.ItemAtlas);
local u1 = {
    TRAINING_PORT = 5530,
    FISH_TANK_BG = 3004,
    FISH_TANK_PORT = 3002,
    FISH_FLAKES = 5536,
    FISH_CHUNK = 3468,
    FISH_MEDICINE = 5532,
    FISH_REVIVER = 5534,
    WATER_BUCKET = 822,
    ANTIBIOTICS = 1266,
    TACKLE_BOX = 3044,
    EXTRA_TYPE = 47,
    LIMITED_IDS = table.freeze({ 17278, 17276 }),
    LIMITED_CAP = 10
};
local u2 = {
    [17278] = true,
    [17276] = true
};

function u1.IsLimitedSerial(p3: number) -- Line: 28
    -- upvalues: u2 (copy)
    return u2[p3] == true;
end;

local u4 = {
    [112] = true,
    [242] = true,
    [1796] = true,
    [7188] = true,
    [9508] = true
};
u1.MAX_LEVEL = 10;
u1.REVIVE_WINDOW = 10800;
u1.CALM_COOLDOWN = 600;
u1.MIN_COMFORT_TILES = 4;
u1.OVERFED_THRESHOLD = 100;
u1.MAX_FULLNESS = 130;
u1.HUNGRY_THRESHOLD = 35;
u1.STARVING_THRESHOLD = 10;
u1.DIRTY_THRESHOLD = 35;
u1.FIGHT_FATAL_TICKS = 6;
u1.REVIVE_XP_PENALTY = 0.25;
u1.STRESSED_XP_MULT = 0.5;
u1.FLAGS = table.freeze({
    HUNGRY = 1,
    STARVING = 2,
    OVERFED = 4,
    SICK = 8,
    DIRTY = 16,
    INFECTED = 32,
    STRESSED = 64,
    FIGHTING = 128,
    DEAD = 256,
    DEAD_FIGHT = 512
});
u1.FLAG_ORDER = table.freeze({
    {
        bit = 512,
        key = "dead_fight",
        label = "Killed in Fight",
        severity = "fatal",
        hint = "Permanent death from tank fighting. Cannot be revived."
    },
    {
        bit = 256,
        key = "dead",
        label = "Dead",
        severity = "fatal",
        hint = "Use Fish Reviver within 3 hours before death becomes permanent."
    },
    {
        bit = 128,
        key = "fighting",
        label = "Fighting",
        severity = "danger",
        hint = "Clashing with another fish in this tank! Calm it or separate ports."
    },
    {
        bit = 32,
        key = "infected",
        label = "Infected",
        severity = "danger",
        hint = "Clean tank first (Water Bucket), then use 2x Fish Medicine or Antibiotics."
    },
    {
        bit = 8,
        key = "sick",
        label = "Sick",
        severity = "danger",
        hint = "XP paused. Cure with 1x Fish Medicine."
    },
    {
        bit = 4,
        key = "overfed",
        label = "Overfed / Dizzy",
        severity = "warn",
        hint = "Wait for fullness to drop. Forcing more food risks Sickness or Death!"
    },
    {
        bit = 16,
        key = "dirty",
        label = "Dirty Tank",
        severity = "warn",
        hint = "Murky water slows training and causes Infection. Use Water Bucket."
    },
    {
        bit = 2,
        key = "starving",
        label = "Starving",
        severity = "danger",
        hint = "Feed right away before your fish falls Sick!"
    },
    {
        bit = 1,
        key = "hungry",
        label = "Hungry",
        severity = "warn",
        hint = "Feed Fish Flakes, Fish Chunk, or another fish."
    },
    {
        bit = 64,
        key = "stressed",
        label = "Stressed",
        severity = "warn",
        hint = "-50% feed XP and higher fight risk. Calm, feed Fish Chunk, or widen tank."
    }
});

function u1.HasFlag(p5: number, p6: number) -- Line: 90
    return bit32.band(p5, p6) ~= 0;
end;

u1.TIERS = table.freeze({
    {
        tier = 1,
        name = "Tier 1 Common",
        short = "T1",
        exclusiveChance = 0.0001,
        color = Color3.fromRGB(168, 212, 228)
    },
    {
        tier = 2,
        name = "Tier 2 Trophy",
        short = "T2",
        exclusiveChance = 0.0005,
        color = Color3.fromRGB(108, 232, 148)
    },
    {
        tier = 3,
        name = "Tier 3 Event",
        short = "T3",
        exclusiveChance = 0.001,
        color = Color3.fromRGB(255, 214, 130)
    },
    {
        tier = 4,
        name = "Tier 4 Rare Lure",
        short = "T4",
        exclusiveChance = 0.002,
        color = Color3.fromRGB(255, 138, 128)
    }
});
u1.SPECIES = table.freeze({
    [3000] = {
        id = 3000,
        maxLb = 15,
        tier = 1,
        xpMult = 1,
        leashId = 5586
    },
    [3026] = {
        id = 3026,
        maxLb = 30,
        tier = 1,
        xpMult = 1,
        leashId = 5588
    },
    [3038] = {
        id = 3038,
        maxLb = 70,
        tier = 1,
        xpMult = 1,
        leashId = 5592
    },
    [3032] = {
        id = 3032,
        maxLb = 90,
        tier = 1,
        xpMult = 1,
        leashId = 5570
    },
    [3034] = {
        id = 3034,
        maxLb = 120,
        tier = 1,
        xpMult = 1,
        leashId = 5594
    },
    [3036] = {
        id = 3036,
        maxLb = 160,
        tier = 1,
        xpMult = 1,
        leashId = 5590
    },
    [3024] = {
        id = 3024,
        maxLb = 200,
        tier = 2,
        xpMult = 1.35,
        leashId = 5598
    },
    [4958] = {
        id = 4958,
        maxLb = 200,
        tier = 2,
        xpMult = 1.35,
        leashId = 5564
    },
    [3434] = {
        id = 3434,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 5736
    },
    [3436] = {
        id = 3436,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 5986
    },
    [3438] = {
        id = 3438,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 5568
    },
    [3440] = {
        id = 3440,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 5572
    },
    [3544] = {
        id = 3544,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 5600
    },
    [3550] = {
        id = 3550,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65
    },
    [3620] = {
        id = 3620,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 6106
    },
    [3746] = {
        id = 3746,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65
    },
    [3820] = {
        id = 3820,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65
    },
    [5100] = {
        id = 5100,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65,
        leashId = 7060
    },
    [10264] = {
        id = 10264,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65
    },
    [3220] = {
        id = 3220,
        maxLb = 200,
        tier = 3,
        xpMult = 1.65
    },
    [3222] = {
        id = 3222,
        maxLb = 120,
        tier = 3,
        xpMult = 1.65
    },
    [3224] = {
        id = 3224,
        maxLb = 150,
        tier = 3,
        xpMult = 1.65
    },
    [3226] = {
        id = 3226,
        maxLb = 180,
        tier = 3,
        xpMult = 1.65
    },
    [5448] = {
        id = 5448,
        maxLb = 200,
        tier = 3,
        xpMult = 1.65
    },
    [5450] = {
        id = 5450,
        maxLb = 50,
        tier = 3,
        xpMult = 1.65
    },
    [3092] = {
        id = 3092,
        maxLb = 200,
        tier = 3,
        xpMult = 1.65
    },
    [3094] = {
        id = 3094,
        maxLb = 200,
        tier = 3,
        xpMult = 1.65
    },
    [3096] = {
        id = 3096,
        maxLb = 200,
        tier = 3,
        xpMult = 1.65
    },
    [5542] = {
        id = 5542,
        maxLb = 60,
        tier = 4,
        xpMult = 1.9,
        leashId = 5546
    },
    [5538] = {
        id = 5538,
        maxLb = 160,
        tier = 4,
        xpMult = 2.05,
        leashId = 5540
    },
    [5580] = {
        id = 5580,
        maxLb = 190,
        tier = 4,
        xpMult = 2.1,
        leashId = 5584
    },
    [5548] = {
        id = 5548,
        maxLb = 60,
        tier = 4,
        xpMult = 1.9,
        leashId = 5550
    },
    [5552] = {
        id = 5552,
        maxLb = 120,
        tier = 4,
        xpMult = 2,
        leashId = 5556
    },
    [5574] = {
        id = 5574,
        maxLb = 190,
        tier = 4,
        xpMult = 2.1,
        leashId = 5578
    }
});
u1.BASE_LEVEL_XP = table.freeze({ 28, 38, 50, 64, 78, 92, 106, 118, 126 });

function u1.Species(p7: number) -- Line: 179
    -- upvalues: u1 (copy)
    return u1.SPECIES[p7];
end;

function u1.XpMultiplier(p8: number) -- Line: 183
    -- upvalues: u1 (copy)
    local v9 = u1.SPECIES[p8];

    if not v9 then
        return 1;
    end;

    local v10 = math.clamp(v9.maxLb / 200, 0, 1) * 0.5 + 0.75;

    return v9.xpMult * v10;
end;

function u1.XpForLevel(p11: number, p12: number) -- Line: 190
    -- upvalues: u1 (copy)
    local v13 = u1.BASE_LEVEL_XP[p12];

    if not v13 then
        return 0;
    end;

    local v14 = v13 * u1.XpMultiplier(p11);
    local math_round_ret = math.round(v14);

    return math.max(25, math_round_ret);
end;

function u1.TotalXp(p15: number) -- Line: 196
    -- upvalues: u1 (copy)
    local v16 = 0;

    for i = 1, u1.MAX_LEVEL - 1 do
        v16 = v16 + u1.XpForLevel(p15, i);
        local _ = i;
    end;

    return v16;
end;

function u1.VisualScale(p17: number) -- Line: 205
    -- upvalues: u1 (copy)
    return math.clamp((p17 - 1) / (u1.MAX_LEVEL - 1), 0, 1) * 1.27 + 0.48;
end;

function u1.FoodStats(p18: number, p19: number?) -- Line: 223
    -- upvalues: u1 (copy), ItemAtlas (copy)
    if p18 == u1.FISH_FLAKES then
        return {
            xp = 210,
            fullness = 24,
            safe = true,
            calmsStress = false,
            isFish = false,
            consumeCount = 1,
            poisonChance = 0,
            parasiteChance = 0,
            id = p18
        };
    end;

    if p18 == u1.FISH_CHUNK then
        return {
            xp = 320,
            fullness = 18,
            safe = false,
            calmsStress = true,
            isFish = false,
            consumeCount = 1,
            poisonChance = 0,
            parasiteChance = 0,
            id = p18
        };
    end;

    local v20 = ItemAtlas[p18];

    if not v20 or v20.kind ~= 64 then
        return nil;
    end;

    local v21 = u1.SPECIES[p18];
    local v22 = not v21 and 200 or v21.maxLb;
    local math_floor_ret = math.floor(p19 or 10);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, v22);
    local v23 = {
        safe = false,
        calmsStress = false,
        isFish = true,
        parasiteChance = 0.06,
        id = p18,
        xp = math.round(math_clamp_ret * 3.6 + 130)
    };
    local math_round_ret = math.round(math_clamp_ret * 0.2 + 14);
    v23.fullness = math.min(55, math_round_ret);
    v23.consumeCount = math_clamp_ret;
    v23.poisonChance = math.clamp(math_clamp_ret / 200 * 0.1 + 0.16, 0.16, 0.26);

    return v23;
end;

u1.RIDING_POOL = table.freeze({ 5544, 5554, 5558, 5562, 5566, 5576, 5582 });
u1.PET_LEASH_POOL = table.freeze({ 5540, 5546, 5550, 5556, 5560, 5564, 5568, 5570, 5572, 5578, 5584, 5586, 5588, 5590, 5592, 5594, 5596, 5598, 5600, 5736, 5986, 6106, 7060 });
u1.COSMETIC_POOL = table.freeze({ 5604, 5606, 5608, 5610, 5612, 5616, 5618, 5624, 7120 });
u1.BAIT_POOLS = table.freeze({
    table.freeze({ {
            id = 2914,
            count = 15,
            weight = 26
        }, {
            id = 3012,
            count = 10,
            weight = 20
        }, {
            id = 3014,
            count = 10,
            weight = 18
        }, {
            id = 3016,
            count = 8,
            weight = 16
        }, {
            id = 3018,
            count = 6,
            weight = 12
        }, {
            id = 5528,
            count = 2,
            weight = 4
        }, {
            id = 5526,
            count = 2,
            weight = 4
        } }),
    table.freeze({ {
            id = 2914,
            count = 15,
            weight = 14
        }, {
            id = 3012,
            count = 12,
            weight = 18
        }, {
            id = 3014,
            count = 12,
            weight = 18
        }, {
            id = 3016,
            count = 10,
            weight = 18
        }, {
            id = 3018,
            count = 8,
            weight = 16
        }, {
            id = 5528,
            count = 3,
            weight = 8
        }, {
            id = 5526,
            count = 3,
            weight = 8
        } }),
    table.freeze({ {
            id = 2914,
            count = 20,
            weight = 8
        }, {
            id = 3012,
            count = 12,
            weight = 12
        }, {
            id = 3014,
            count = 12,
            weight = 14
        }, {
            id = 3016,
            count = 12,
            weight = 18
        }, {
            id = 3018,
            count = 10,
            weight = 20
        }, {
            id = 5528,
            count = 4,
            weight = 14
        }, {
            id = 5526,
            count = 4,
            weight = 14
        } }),
    table.freeze({ {
            id = 2914,
            count = 20,
            weight = 4
        }, {
            id = 3012,
            count = 15,
            weight = 8
        }, {
            id = 3014,
            count = 15,
            weight = 10
        }, {
            id = 3016,
            count = 15,
            weight = 14
        }, {
            id = 3018,
            count = 12,
            weight = 20
        }, {
            id = 5528,
            count = 5,
            weight = 22
        }, {
            id = 5526,
            count = 5,
            weight = 22
        } })
});
u1.CATEGORY_WEIGHTS = table.freeze({
    table.freeze({
        riding = 4,
        leash = 16,
        cosmetic = 15,
        tackle = 5,
        bait = 60
    }),
    table.freeze({
        riding = 8,
        leash = 22,
        cosmetic = 16,
        tackle = 9,
        bait = 45
    }),
    table.freeze({
        riding = 12,
        leash = 28,
        cosmetic = 16,
        tackle = 12,
        bait = 32
    }),
    table.freeze({
        riding = 18,
        leash = 32,
        cosmetic = 15,
        tackle = 15,
        bait = 20
    })
});

local function verify(p24: table) -- Line: 370
    -- upvalues: u4 (copy)
    for _, v in ipairs(p24) do
        local v25 = not u4[v];
        local v26 = "Forbidden currency in FishTrainingConfig reward pool: " .. tostring(v);
        assert(v25, v26);
    end;
end;

verify(u1.LIMITED_IDS);
verify(u1.RIDING_POOL);
verify(u1.PET_LEASH_POOL);
verify(u1.COSMETIC_POOL);

for _, v in pairs(u1.BAIT_POOLS) do
    for _, v2 in ipairs(v) do
        local v27 = not u4[v2.id];
        local v28 = "Forbidden currency in FishTrainingConfig bait pool: " .. tostring(v2.id);
        assert(v27, v28);
    end;
end;

function u1.Odds(p29: number, p30: table?) -- Line: 397
    -- upvalues: u1 (copy), ItemAtlas (copy)
    local math_clamp_ret = math.clamp(p29, 1, 4);
    local v31 = u1.TIERS[math_clamp_ret];
    local v32 = u1.CATEGORY_WEIGHTS[math_clamp_ret];
    local v33 = {};

    for _, v in ipairs(u1.LIMITED_IDS) do
        if (p30 and (p30[v] or 0) or 0) < u1.LIMITED_CAP then
            table.insert(v33, v);
        end;
    end;

    local v34 = #v33 <= 0 and 0 or v31.exclusiveChance;
    local v35 = 1 - v34;
    local v36 = {};

    if #v33 > 0 then
        local v37 = v34 / #v33;

        for _, v in ipairs(v33) do
            local v38 = ItemAtlas[v];
            local v39 = p30 and (p30[v] or 0) or 0;
            local math_max_ret = math.max(0, u1.LIMITED_CAP - v39);
            local v40 = {
                category = "exclusive",
                isExclusive = true
            };
            local v41;

            if v38 then
                v41 = v38.name;
            else
                v41 = "Item " .. v;
            end;

            v40.label = v41;
            v40.chance = v37;
            v40.iconId = v;
            v40.detail = string.format("Limited Serial #%d-%d (%d/%d left)", v39 + 1, u1.LIMITED_CAP, math_max_ret, u1.LIMITED_CAP);
            table.insert(v36, v40);
        end;
    else
        table.insert(v36, {
            category = "exclusive",
            label = "Abyssal Megalodon / Astral Whale",
            chance = 0,
            iconId = 17278,
            detail = "SOLD OUT (all 10/10 global serials claimed)",
            isExclusive = true
        });
    end;

    table.insert(v36, {
        category = "riding",
        label = "Riding Fish Mount",
        iconId = 5576,
        detail = "1 of 7 Riding Fish mounts",
        chance = v35 * (v32.riding / 100)
    });
    table.insert(v36, {
        category = "leash",
        label = "Fish Pet Leash",
        iconId = 5540,
        detail = "1 of 23 Fish Pet Leashes (2x bias toward trained species)",
        chance = v35 * (v32.leash / 100)
    });
    table.insert(v36, {
        category = "cosmetic",
        label = "Classic Fish Cosmetic / Decor",
        iconId = 5604,
        detail = "Goldfish Bowler Hat, Slippers, Picasso Face, Tentacle Beard, etc.",
        chance = v35 * (v32.cosmetic / 100)
    });
    table.insert(v36, {
        category = "tackle",
        label = "Tackle Box",
        detail = "1x Tackle Box provider (generates all 7 baits)",
        chance = v35 * (v32.tackle / 100),
        iconId = u1.TACKLE_BOX
    });
    table.insert(v36, {
        category = "bait",
        label = "Fishing Bait Pack",
        chance = v35 * (v32.bait / 100),
        iconId = math_clamp_ret >= 3 and 5526 or 3018,
        detail = math_clamp_ret >= 4 and "Heavy odds for Mega-Pellet & Uranium Lures" or (math_clamp_ret == 3 and "Balanced high-tier lures & baits" or "Assorted fishing baits")
    });

    return v36;
end;

function u1.RollFallbackRare(p42: userdata) -- Line: 489
    -- upvalues: u1 (copy)
    return {
        category = "riding",
        count = 1,
        isExclusive = false,
        id = u1.RIDING_POOL[p42:NextInteger(1, #u1.RIDING_POOL)]
    };
end;

function u1.RollReward(p43: number, p44: userdata, p45: table) -- Line: 495
    -- upvalues: u1 (copy)
    local v46 = u1.SPECIES[p43];
    local v47 = not v46 and 1 or v46.tier;
    local v48 = u1.TIERS[v47];

    if #p45 > 0 and p44:NextNumber() < v48.exclusiveChance then
        return {
            category = "exclusive",
            count = 1,
            isExclusive = true,
            id = p45[p44:NextInteger(1, #p45)]
        };
    end;

    local v49 = u1.CATEGORY_WEIGHTS[v47];
    local v50 = p44:NextNumber() * 100 - v49.riding;

    if v50 < 0 then
        return {
            category = "riding",
            count = 1,
            isExclusive = false,
            id = u1.RIDING_POOL[p44:NextInteger(1, #u1.RIDING_POOL)]
        };
    end;

    local v51 = v50 - v49.leash;

    if v51 < 0 then
        if v46 then
            v46 = v46.leashId;
        end;

        local v52 = #u1.PET_LEASH_POOL + (v46 and 1 or 0);
        local v53 = p44:NextInteger(1, v52);

        if not v46 or v53 ~= v52 then
            v46 = u1.PET_LEASH_POOL[math.min(v53, #u1.PET_LEASH_POOL)];
        end;

        return {
            category = "leash",
            count = 1,
            isExclusive = false,
            id = v46
        };
    end;

    local v54 = v51 - v49.cosmetic;

    if v54 < 0 then
        return {
            category = "cosmetic",
            count = 1,
            isExclusive = false,
            id = u1.COSMETIC_POOL[p44:NextInteger(1, #u1.COSMETIC_POOL)]
        };
    end;

    if v54 - v49.tackle < 0 then
        return {
            category = "tackle",
            count = 1,
            isExclusive = false,
            id = u1.TACKLE_BOX
        };
    end;

    local v55 = u1.BAIT_POOLS[v47] or u1.BAIT_POOLS[1];
    local v56 = 0;

    for _, v in ipairs(v55) do
        v56 = v56 + v.weight;
    end;

    local v57 = p44:NextNumber() * v56;

    for _, v in ipairs(v55) do
        v57 = v57 - v.weight;

        if v57 <= 0 then
            return {
                category = "bait",
                isExclusive = false,
                id = v.id,
                count = v.count
            };
        end;
    end;

    local v58 = v55[#v55];

    return {
        category = "bait",
        isExclusive = false,
        id = v58.id,
        count = v58.count
    };
end;

return u1;