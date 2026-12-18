-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local ItemAtlas = require(script.Parent.ItemAtlas);
local StarlightCharmsConfig = require(script.Parent.StarlightCharmsConfig);
local GameVersion = require(script.Parent.GameVersion);
local u2 = {
    ATTRIBUTE = "Banner",
    RARITY_3 = 0,
    RARITY_4 = 1,
    RARITY_5 = 2,
    INDEX_LIMITED = 1,
    INDEX_STANDARD = 2,
    INDEX_CHARACTER = 3,
    INDEX_PET = 4,
    INDEX_STANDARD_PET = 5,
    INDEX_CHARM = 6,
    BANNER_COUNT = 6,
    KEY_BY_INDEX = table.freeze({ "limited", "standard", "character", "pet", "standardpet", "charm" }),
    INDEX_BY_KEY = table.freeze({
        limited = 1,
        standard = 2,
        character = 3,
        pet = 4,
        standardpet = 5,
        charm = 6
    }),

    UsesGalacticToken = function(p1: string) -- Line: 139, Name: UsesGalacticToken
        return p1 == "standard" and true or p1 == "standardpet";
    end,

    ITEM_GEMS = 112,
    ITEM_LUNARIUM = 9508,
    ITEM_GALACTIC_TOKEN = 9510,
    ITEM_SPECIAL_TOKEN = 9512,
    ITEM_EXPLORE_CREDIT = 9898,
    ITEM_AURORA_SHARD = 10382,
    COST_1X = 160,
    EARN = table.freeze({
        DAILY_QUEST = 60,
        RING_QUEST = 160,
        LEGENDARY_QUEST = 480
    }),
    COST_10X = 1600,
    COOLDOWN_1X = 2,
    COOLDOWN_10X = 4,
    MAX_PITY = 90,
    SOFT_PITY = 75,
    MAX_PITY_4 = 10,
    FIVE_STAR_RATE = 0.006,
    FOUR_STAR_RATE = 0.051,
    THREE_STAR_RATE = 0.943,
    SOFT_PITY_STEP = 0.035,
    FEATURED_WIN = 0.5,
    FIVE_STAR_CONSOLIDATED = 1.6,
    FOUR_STAR_CONSOLIDATED = 13,
    THREE_STAR_CONSOLIDATED = 85.4
};
u2.PITY = table.freeze({
    default = table.freeze({
        fiveStarRate = u2.FIVE_STAR_RATE,
        fourStarRate = u2.FOUR_STAR_RATE,
        softPity = u2.SOFT_PITY,
        softPityStep = u2.SOFT_PITY_STEP,
        maxPity = u2.MAX_PITY,
        maxPity4 = u2.MAX_PITY_4,
        featuredWin = u2.FEATURED_WIN
    }),
    charm = table.freeze({
        fiveStarRate = 0.008,
        fourStarRate = 0.066,
        softPity = 65,
        softPityStep = 0.07,
        maxPity = 80,
        maxPity4 = 10,
        featuredWin = 0.75
    })
});

function u2.PityOf(p3: string?) -- Line: 203
    -- upvalues: u2 (copy)
    if p3 == "charm" then
        return u2.PITY.charm;
    end;

    return u2.PITY.default;
end;

u2.AURORA_PER_4STAR = 8;
u2.CREDITS_PER_3STAR = 20;
u2.STORE_LUNARIUM_PRICE = 160;
u2.STORE_AURORA_PRICE = 20;
u2.STORE_CREDIT_PRICE = 75;
u2.STORE_CREDIT_LIMIT = 5;
u2.ROTATION_SECONDS = 1209600;
u2.CREDIT_CYCLE_SECONDS = 2592000;
u2.MAX_HISTORY = 100;
u2.HISTORY_PAGE_SIZE = 10;
u2.HIST_NORMAL = 0;
u2.HIST_WON = 1;
u2.HIST_LOST = 2;
u2.HIST_GUARANTEED = 3;

local function validRewards(p4: table, p5: number) -- Line: 227
    -- upvalues: u2 (copy), ItemAtlas (copy)
    local v6 = {};

    for _, v in ipairs(p4) do
        if v.id == u2.ITEM_GEMS or ItemAtlas[v.id] ~= nil then
            table.insert(v6, table.freeze({
                id = v.id,
                count = v.count,
                rarity = p5
            }));
        end;
    end;

    return table.freeze(v6);
end;

u2.STANDARD_5STAR = validRewards({ {
        id = 12600,
        count = 1
    }, {
        id = 1204,
        count = 1
    }, {
        id = 1804,
        count = 1
    }, {
        id = 5480,
        count = 1
    }, {
        id = 8286,
        count = 1
    }, {
        id = 1674,
        count = 1
    }, {
        id = 2212,
        count = 1
    }, {
        id = 1782,
        count = 1
    }, {
        id = 4996,
        count = 1
    }, {
        id = 1784,
        count = 1
    }, {
        id = 2592,
        count = 1
    } }, u2.RARITY_5);
u2.FOUR_STAR_POOL = validRewards({ {
        id = 340,
        count = 20
    }, {
        id = 5666,
        count = 40
    }, {
        id = 526,
        count = 20
    }, {
        id = 928,
        count = 10
    }, {
        id = 4584,
        count = 20
    }, {
        id = 454,
        count = 20
    }, {
        id = 5044,
        count = 20
    }, {
        id = 260,
        count = 20
    }, {
        id = 341,
        count = 20
    }, {
        id = 5667,
        count = 20
    }, {
        id = 1062,
        count = 5
    }, {
        id = 1778,
        count = 10
    }, {
        id = 2952,
        count = 1
    }, {
        id = 5022,
        count = 1
    } }, u2.RARITY_4);
u2.THREE_STAR_POOL = validRewards({ {
        id = 112,
        count = 500
    }, {
        id = 2,
        count = 50
    }, {
        id = 10,
        count = 50
    }, {
        id = 14,
        count = 50
    }, {
        id = 16,
        count = 50
    }, {
        id = 4,
        count = 20
    }, {
        id = 102,
        count = 20
    }, {
        id = 22,
        count = 10
    }, {
        id = 20,
        count = 5
    }, {
        id = 24,
        count = 5
    }, {
        id = 12,
        count = 3
    }, {
        id = 98,
        count = 1
    }, {
        id = 202,
        count = 1
    }, {
        id = 204,
        count = 1
    } }, u2.RARITY_3);
u2.PET_BANNER_LIVE = true;
u2.PET_MATERIALS = table.freeze({
    [990001] = {
        key = "treats",
        name = "Traveler\'s Pet Guide"
    },
    [990002] = {
        key = "dust",
        name = "Relic Essence Crystal"
    },
    [990003] = {
        key = "seeds",
        element = "Fire",
        name = "Ember Trace Tome"
    },
    [990004] = {
        key = "seeds",
        element = "Water",
        name = "Tide Trace Tome"
    },
    [990005] = {
        key = "seeds",
        element = "Earth",
        name = "Stone Trace Tome"
    },
    [990006] = {
        key = "seeds",
        element = "Air",
        name = "Gale Trace Tome"
    },
    [990007] = {
        key = "cores",
        name = "Starlight Ascension Core"
    }
});

function u2.PetMaterial(p7: number) -- Line: 309
    -- upvalues: u2 (copy)
    return u2.PET_MATERIALS[p7];
end;

u2.PET_5STAR = table.freeze({ table.freeze({
        id = 17106,
        count = 1,
        rarity = u2.RARITY_5
    }) });
local v8 = validRewards({ {
        id = 900,
        count = 1
    }, {
        id = 1378,
        count = 1
    }, {
        id = 6036,
        count = 1
    }, {
        id = 6800,
        count = 1
    }, {
        id = 1350,
        count = 1
    }, {
        id = 882,
        count = 1
    }, {
        id = 1190,
        count = 1
    }, {
        id = 17108,
        count = 1
    } }, u2.RARITY_4);
local table_clone_ret = table.clone(v8);

for _, v in ipairs(u2.FOUR_STAR_POOL) do
    table.insert(table_clone_ret, v);
end;

u2.PET_4STAR_POOL = table.freeze(table_clone_ret);
u2.PET_4STAR_PETS = #v8;
local v9 = {};

for _, v in ipairs({ { 990001, 3 }, { 990002, 20 }, { 990003, 3 }, { 990004, 3 }, { 990005, 3 }, { 990006, 3 } }) do
    table.insert(v9, table.freeze({
        id = v[1],
        count = v[2],
        rarity = u2.RARITY_3
    }));
end;

for _, v in ipairs(u2.THREE_STAR_POOL) do
    table.insert(v9, v);
end;

u2.PET_3STAR_POOL = table.freeze(v9);
u2.PET_ROTATION = table.freeze({
    {
        id = 17106,
        title = "Complete Combustion",
        subtitle = "Featured 5★ Battle Pet: Fyrefly Type-IV",
        accent = Color3.fromRGB(54, 224, 174),
        wordmark = {
            sheet = "banner_2_3_chrome.png",
            x = 0,
            y = 40,
            w = 168,
            h = 36
        },
        railArt = {
            sheet = "banner_2_3_chrome.png",
            x = 176,
            y = 0,
            w = 100,
            h = 26
        },
        hero = {
            sheet = "fyrefly_type_iv.png",
            x = 0,
            y = 64,
            w = 64,
            h = 64,
            flip = true,
            offsetX = -0.115,
            fps = 7,
            clips = { {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 0,
                    y = 256,
                    frames = 4,
                    loops = 2
                }, {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 256,
                    y = 256,
                    frames = 4,
                    loops = 1
                } }
        }
    },
    {
        id = 17102,
        title = "Pearl of the Tide",
        subtitle = "Featured 5★ Battle Pet: Tidewhisker Otter",
        accent = Color3.fromRGB(82, 214, 240),
        hero = {
            sheet = "tidewhisker_otter.png",
            x = 0,
            y = 64,
            w = 64,
            h = 64,
            flip = true,
            fps = 7,
            clips = { {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 0,
                    y = 256,
                    frames = 4,
                    loops = 2
                }, {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 256,
                    y = 256,
                    frames = 4,
                    loops = 1
                } }
        }
    },
    {
        id = 17000,
        title = "Sunlit Paws",
        subtitle = "Featured 5★ Battle Pet: Sunpaw Retriever",
        accent = Color3.fromRGB(255, 196, 92),
        hero = {
            sheet = "sunpaw.png",
            x = 0,
            y = 64,
            w = 64,
            h = 64,
            flip = true,
            fps = 7,
            clips = { {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 0,
                    y = 256,
                    frames = 4,
                    loops = 2
                }, {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 256,
                    y = 256,
                    frames = 4,
                    loops = 1
                } }
        }
    }
});
u2.STANDARD_PET_BANNER_LIVE = true;
u2.CHARM_REWARD_BASE = 980000;

function u2.CharmOf(p10: number) -- Line: 381
    -- upvalues: u2 (copy), StarlightCharmsConfig (copy)
    local v11 = p10 - u2.CHARM_REWARD_BASE;

    if v11 > 0 and (v11 < 1000 and StarlightCharmsConfig.Get(v11)) then
        return v11;
    end;

    return nil;
end;

function u2.CharmReward(p12: number) -- Line: 387
    -- upvalues: u2 (copy)
    return u2.CHARM_REWARD_BASE + p12;
end;

u2.STANDARD_PET_IDS = table.freeze({ 17002, 17004, 17006, 17008, 17100 });
local v13 = {};

local function charmRewards(p14: number, p15: number) -- Line: 394
    -- upvalues: StarlightCharmsConfig (copy), u2 (copy)
    local v16 = {};

    for _, v in ipairs(StarlightCharmsConfig.BY_RARITY[p14] or {}) do
        local table_freeze = table.freeze;
        local v17 = {
            count = 1,
            id = u2.CharmReward(v.id),
            rarity = p15
        };
        table.insert(v16, table_freeze(v17));
    end;

    return v16;
end;

for _, v in ipairs(u2.STANDARD_PET_IDS) do
    table.insert(v13, table.freeze({
        count = 1,
        id = v,
        rarity = u2.RARITY_5
    }));
end;

u2.PET_LOSS_POOL = table.freeze(table.clone(v13));
local table_clone_ret2 = table.clone(v13);

for _, v in ipairs((charmRewards(5, u2.RARITY_5))) do
    table.insert(table_clone_ret2, v);
end;

u2.STANDARD_PET_5STAR = table.freeze(table_clone_ret2);
local table_clone_ret3 = table.clone(v8);

for _, v in ipairs((charmRewards(4, u2.RARITY_4))) do
    table.insert(table_clone_ret3, v);
end;

u2.STANDARD_PET_4STAR = table.freeze(table_clone_ret3);
local table_move_ret = table.move(v9, 1, 6, 1, {});

for _, v in ipairs((charmRewards(3, u2.RARITY_3))) do
    table.insert(table_move_ret, v);
end;

u2.STANDARD_PET_3STAR = table.freeze(table_move_ret);
u2.STANDARD_PET_LOOK = table.freeze({
    id = 17002,
    title = "Starlit Menagerie",
    subtitle = "5★ pool: 5 Battle Pets and 5 Starlight Charms",
    accent = Color3.fromRGB(150, 196, 255)
});
u2.CHARM_BANNER_LIVE = true;
local v18 = StarlightCharmsConfig.Get(510);
local v19 = StarlightCharmsConfig.Get(511);
local v20 = {
    {
        pet = 17106,
        title = "Embers of Tomorrow",
        subtitle = "Featured 5★ Starlight Charm: Where Embers Dream",
        scene = "petfyrefly",
        id = u2.CharmReward(508),
        accent = Color3.fromRGB(54, 224, 174),
        featured4 = { 401, 404, 405, 406 },
        wordmark = {
            sheet = "banner_2_3_chrome.png",
            x = 0,
            y = 80,
            w = 168,
            h = 36
        },
        railArt = {
            sheet = "banner_2_3_chrome.png",
            x = 176,
            y = 32,
            w = 100,
            h = 26
        }
    },
    {
        pet = 17102,
        title = "Moonlit Keepsake",
        subtitle = "Featured 5★ Starlight Charm: Where Moonpearls Sleep",
        scene = "pet",
        id = u2.CharmReward(507),
        accent = Color3.fromRGB(120, 214, 236),
        featured4 = { 405, 406, 407, 408 }
    },
    {
        pet = 17000,
        title = "Sunlit Keepsake",
        subtitle = "Featured 5★ Starlight Charm: Golden Hour Fetch",
        id = u2.CharmReward(506),
        accent = Color3.fromRGB(255, 176, 84)
    },
    {
        pet = 17110,
        title = "A Promise in Snow",
        subtitle = "Featured 5★ Starlight Charm: First Snow Together",
        id = u2.CharmReward(509),
        accent = Color3.fromRGB(153, 223, 255)
    }
};

if v18 then
    local v21 = {
        pet = 17114,
        title = "May You Dream Again",
        subtitle = "Lunara\'s 5★ Starlight Charm",
        id = u2.CharmReward(510),
        accent = Color3.fromRGB(255, 217, 134)
    };
    table.insert(v20, v21);
end;

if v19 then
    local v22 = {
        pet = 17116,
        subtitle = "Vesper\'s 5★ Starlight Charm",
        id = u2.CharmReward(511),
        title = v19.name,
        accent = Color3.fromRGB(255, 176, 129)
    };
    table.insert(v20, v22);
end;

u2.CHARM_ROTATION = table.freeze(v20);

function u2.FindCharmDef(p23: number?) -- Line: 466
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.CHARM_ROTATION) do
        if v.pet == p23 then
            return v;
        end;
    end;

    return u2.CHARM_ROTATION[1];
end;

function u2.CharmDefById(p24: number?) -- Line: 474
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.CHARM_ROTATION) do
        if v.id == p24 then
            return v;
        end;
    end;

    return nil;
end;

u2.CHARM_FEATURED4_WIN = 0.75;
local u25 = {};

function u2.CharmFeatured4(p26: number?) -- Line: 486
    -- upvalues: u25 (copy), u2 (copy), StarlightCharmsConfig (copy)
    local v27 = p26 or 0;
    local v28 = u25[v27];

    if v28 then
        return v28;
    end;

    local v29 = u2.CharmDefById(p26);
    local v30 = {};

    for _, v in ipairs(v29 and v29.featured4 or {}) do
        if StarlightCharmsConfig.Get(v) then
            local table_freeze = table.freeze;
            local v31 = {
                count = 1,
                id = u2.CharmReward(v),
                rarity = u2.RARITY_4
            };
            table.insert(v30, table_freeze(v31));
        end;
    end;

    local table_freeze_ret = table.freeze(v30);
    u25[v27] = table_freeze_ret;

    return table_freeze_ret;
end;

function u2.WithoutRewards(p32: table, p33: table) -- Line: 503
    if #p33 == 0 then
        return p32;
    end;

    local v34 = {};

    for _, v in ipairs(p33) do
        v34[v.id] = true;
    end;

    local v35 = {};

    for _, v in ipairs(p32) do
        if not v34[v.id] then
            table.insert(v35, v);
        end;
    end;

    return v35;
end;

u2.CHARM_LOSS_POOL = table.freeze((charmRewards(5, u2.RARITY_5)));
u2.CHARM_4STAR = u2.STANDARD_PET_4STAR;
u2.CHARM_3STAR = u2.STANDARD_PET_3STAR;

function u2.Pools(p36: string) -- Line: 521
    -- upvalues: u2 (copy)
    if p36 == "charm" then
        return u2.CHARM_LOSS_POOL, u2.CHARM_4STAR, u2.CHARM_3STAR;
    end;

    if p36 == "pet" then
        return u2.PET_5STAR, u2.PET_4STAR_POOL, u2.PET_3STAR_POOL;
    end;

    if p36 == "standardpet" then
        return u2.STANDARD_PET_5STAR, u2.STANDARD_PET_4STAR, u2.STANDARD_PET_3STAR;
    end;

    return u2.STANDARD_5STAR, u2.FOUR_STAR_POOL, u2.THREE_STAR_POOL;
end;

u2.LIMITED_ROTATION = table.freeze({
    {
        id = 14366,
        title = "Blazing Metamorphosis",
        subtitle = "Featured 5-Star Weapon: Firefly\'s Sword",
        scene = "limitedfirefly",
        accent = Color3.fromRGB(108, 240, 212),
        railArt = {
            sheet = "banner_2_3_chrome.png",
            x = 176,
            y = 0,
            w = 100,
            h = 26
        },
        hero = {
            sheet = "zzz_firefly_reel.png",
            x = 0,
            y = 0,
            w = 128,
            h = 128,
            fps = 8,
            reel = true,
            flip = true,
            clips = { {
                    x = 0,
                    y = 0,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 128,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 256,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 384,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 512,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 640,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 768,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 896,
                    frames = 8,
                    loops = 1
                } }
        }
    },
    {
        id = 15740,
        title = "Butterfly on Swordtip",
        subtitle = "Featured 5-Star Weapon: Seele Scythe",
        accent = Color3.fromRGB(168, 130, 255)
    },
    {
        id = 14376,
        title = "Molten Knight Core",
        subtitle = "Featured 5-Star Armor: Sam (Fyrefly Type-IV)",
        accent = Color3.fromRGB(255, 178, 92),
        hero = {
            sheet = "sam.png",
            x = 0,
            y = 0,
            w = 80,
            h = 128
        }
    },
    {
        id = 5158,
        title = "Mirror of Erudition",
        subtitle = "Featured 5-Star Weapon: The Herta\'s Staff",
        accent = Color3.fromRGB(185, 146, 255)
    },
    {
        id = 15886,
        title = "Dawnmaker\'s Edge",
        subtitle = "Featured 5-Star Weapon: Phainon Sword",
        accent = Color3.fromRGB(255, 214, 102),
        hero = {
            sheet = "phainon_sword.png",
            x = 64,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 14372,
        title = "Starfall Punch",
        subtitle = "Featured 5-Star Item: Galaxy Rayman\'s Fist",
        accent = Color3.fromRGB(255, 142, 232)
    },
    {
        id = 9834,
        title = "Unreachable Paradise",
        subtitle = "Featured 5-Star Weapon: Blade\'s Sword (Enhanced)",
        accent = Color3.fromRGB(255, 98, 112)
    },
    {
        id = 15134,
        title = "All or Nothing",
        subtitle = "Featured 5-Star Relic: Aventurine\'s Token",
        accent = Color3.fromRGB(255, 218, 95)
    },
    {
        id = 9158,
        title = "Nebula Crusher",
        subtitle = "Featured 5-Star Item: Cosmic Fist\'s",
        accent = Color3.fromRGB(115, 210, 255)
    },
    {
        id = 9502,
        title = "Collapsing Star",
        subtitle = "Featured 5-Star Item: Nebula Pickaxe",
        accent = Color3.fromRGB(206, 120, 255)
    },
    {
        id = 14378,
        title = "Primordial Ember",
        subtitle = "Featured 5-Star Weapon: Blade of Chaos",
        accent = Color3.fromRGB(255, 120, 82)
    },
    {
        id = 14694,
        title = "Arcane Sovereign",
        subtitle = "Featured 5-Star Weapon: The Merlin\'s Claw",
        accent = Color3.fromRGB(116, 235, 224)
    },
    {
        id = 14698,
        title = "Fimbulwinter\'s Bite",
        subtitle = "Featured 5-Star Weapon: Leviathan Axe",
        accent = Color3.fromRGB(130, 206, 255)
    },
    {
        id = 14772,
        title = "Resonance Singularity",
        subtitle = "Featured 5-Star Weapon: The EZIC-Staff",
        accent = Color3.fromRGB(122, 245, 255)
    },
    {
        id = 17034,
        title = "Starfall of Origin",
        subtitle = "Featured 5-Star Weapon: Demiurge\'s Bow",
        scene = "limiteddemiurge",
        accent = Color3.fromRGB(255, 122, 204),
        wordmark = {
            sheet = "banner_2_3_chrome.png",
            x = 0,
            y = 0,
            w = 168,
            h = 36
        },
        railArt = {
            sheet = "banner_2_3_chrome.png",
            x = 176,
            y = 64,
            w = 100,
            h = 26
        },
        hero = {
            sheet = "heartbow.png",
            x = 0,
            y = 0,
            w = 72,
            h = 172,
            fps = 10,
            clips = { {
                    x = 0,
                    y = 0,
                    frames = 4,
                    loops = 1
                }, {
                    x = 0,
                    y = 172,
                    frames = 4,
                    loops = 1
                } }
        }
    }
});
u2.CHARACTER_ROTATION = table.freeze({
    {
        id = 15768,
        title = "Firefull Flyshine",
        subtitle = "Featured 5-Star Character: Firefly - HSR",
        accent = Color3.fromRGB(118, 246, 210),
        hero = {
            sheet = "firefly_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15870,
        title = "Whisper of Netherwing",
        subtitle = "Featured 5-Star Character: Castorice",
        accent = Color3.fromRGB(214, 146, 255),
        hero = {
            sheet = "castorice_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15770,
        title = "Glacial Blossom",
        subtitle = "Featured 5-Star Character: March 7th",
        accent = Color3.fromRGB(145, 222, 255),
        hero = {
            sheet = "march7th_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 96
        }
    },
    {
        id = 15776,
        title = "Ripples of Past Reverie",
        subtitle = "Featured 5-Star Character: Cyrene",
        accent = Color3.fromRGB(255, 174, 232),
        hero = {
            sheet = "cyrene_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 96
        }
    },
    {
        id = 15880,
        title = "Beyond the Mirror",
        subtitle = "Featured 5-Star Character: The Herta",
        accent = Color3.fromRGB(196, 145, 255),
        hero = {
            sheet = "theherta_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15878,
        title = "Zeroed Reality",
        subtitle = "Featured 5-Star Character: Silver Wolf",
        accent = Color3.fromRGB(130, 178, 255),
        hero = {
            sheet = "silverwolf_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15884,
        title = "Floral Temperament",
        subtitle = "Featured 5-Star Character: Ruan Mei",
        accent = Color3.fromRGB(132, 236, 214),
        hero = {
            sheet = "ruanmei_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15874,
        title = "Veil of Evernight",
        subtitle = "Featured 5-Star Character: Evernight",
        accent = Color3.fromRGB(255, 134, 176),
        hero = {
            sheet = "evernight_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 96
        }
    },
    {
        id = 15872,
        title = "Illusory Sonata",
        subtitle = "Featured 5-Star Character: Evanescia",
        accent = Color3.fromRGB(165, 225, 255),
        hero = {
            sheet = "evanescia_model.png",
            x = 0,
            y = 0,
            w = 64,
            h = 64
        }
    },
    {
        id = 15890,
        title = "Judgment Hall",
        subtitle = "Featured 5-Star Character: Sans",
        accent = Color3.fromRGB(116, 212, 255),
        hero = {
            sheet = "sans_undertale.png",
            x = 0,
            y = 0,
            w = 112,
            h = 128
        }
    }
});
local u37 = 1797346800 + u2.ROTATION_SECONDS;
u2.HAT_EXCHANGE_COST_ID = 15740;
u2.HAT_EXCHANGE_REWARD_ID = 17210;
u2.LIMITED_SCHEDULE = table.freeze({
    {
        id = 9158,
        starts = 1795132800,
        ends = 1796083200
    },
    {
        id = 9502,
        starts = 1796083200,
        ends = 1796428800
    },
    {
        id = 17034,
        starts = 1796428800,
        ends = 1797346800
    },
    {
        id = 17210,
        starts = 1797346800,
        ends = u37
    }
});
local table_freeze_ret = table.freeze({ {
        id = 17210,
        starts = 1797120000,
        ends = 1798329600
    } });
local table_freeze_ret2 = table.freeze({ {
        id = 17110,
        starts = 1797120000,
        ends = 1798329600
    } });

if GameVersion.BETA then
    u2.LIMITED_SCHEDULE = table_freeze_ret;
end;

function u2.HatExchangeActive(p38: number) -- Line: 636
    -- upvalues: GameVersion (copy), u37 (copy)
    if GameVersion.BETA then
        local v39;

        if p38 >= 1797120000 then
            v39 = p38 < 1798329600;
        else
            v39 = false;
        end;

        return v39;
    end;

    local v40;

    if p38 >= 1797346800 then
        v40 = p38 < u37;
    else
        v40 = false;
    end;

    return v40;
end;

function u2.ScheduledLimited(p41: number) -- Line: 642
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.LIMITED_SCHEDULE) do
        if v.starts <= p41 and p41 < v.ends then
            return v.id, v.ends;
        end;
    end;

    return nil, nil;
end;

u2.PET_SCHEDULE = table.freeze({
    {
        id = 17106,
        starts = 1796428800,
        ends = 1797346800
    },
    {
        id = 17110,
        starts = 1797346800,
        ends = u37
    }
});

if GameVersion.BETA then
    u2.PET_SCHEDULE = table_freeze_ret2;
end;

function u2.ScheduledPet(p42: number) -- Line: 660
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2.PET_SCHEDULE) do
        if v.starts <= p42 and p42 < v.ends then
            return v.id, v.ends;
        end;
    end;

    return nil, nil;
end;

u2.CHARACTER_BANNER_LIVE = false;
local v43 = {
    [14366] = {
        short = "Three forms",
        text = "Equip the sword and tap Form to switch between your Topian, Firefly and SAM. Hold Form to choose a look. SAM hovers at rest. Free flight requires compatible gear."
    },
    [9158] = {
        short = "Breaks 3 far",
        text = "Every punch also hits the next 2 blocks in a straight line. Hold punch to charge, then let go for a slam that breaks them all in one hit."
    },
    [9502] = {
        short = "2-hit mining · 3x3",
        text = "Breaks any block in 2 hits (locks and MAGPLANTs take their usual hits). Hold punch to charge, then let go for the Collapsing Star: a nebula opens over the 3x3 round the block and breaks all 9 blocks in one hit."
    },
    [17034] = {
        short = "Piercing Bow · Lv.1-5 Upgrades",
        text = "Enhanced Digging, Double Jump, and a 2-tile piercing Far Shot with faster charged draws and Crystal Resonance (8% base). Fuse duplicate copies at the Item Upgrader to unlock Lv.2 to Lv.5 powers: up to 4-tile reach, 2-hit mining cap, 1-hit full-draw line break, Resonant cross splash, and scaled Starfall of Origin in Dungeons."
    },
    [17000] = {
        short = "Air · Beacon",
        text = "Loyal Heart: while Sunpaw stands, every ally gets 25 Energy back after using its Ultimate."
    },
    [17002] = {
        short = "Fire · Flare",
        text = "Smouldering Brush: +20% CRIT Rate against Burned enemies."
    },
    [17004] = {
        short = "Water · Bulwark",
        text = "Undertow: while the Turtle stands, allies with a Shield take 10% less damage."
    },
    [17006] = {
        short = "Earth · Mender",
        text = "Deep Roots: heals 30% more on an ally below half HP."
    },
    [17008] = {
        short = "Air · Flare",
        text = "Tailwind Hunter: +20% damage against enemies with Wind Shear."
    },
    [17100] = {
        short = "Fire · Beacon",
        text = "Moth to Flame: every ally starts the battle with 15 more Energy."
    },
    [17102] = {
        short = "Water · Flare",
        text = "Pearl Resonance: gains Pearl Charges from ally Energy/Advance buffs, Skill, and Ult. At 3 Pearls, triggers Follow-Up Pearl Ricochet!"
    },
    [17106] = {
        short = "Fire · Flare · Super Break",
        text = "Complete Combustion: enters an enhanced stance (+60 SPD, +50% Break Efficiency, self Super Break), implants Fire Weakness with Deathstar Overload, and plunges at wave start. Overworld Core: 5x5 Meteoric Strike and Magplant Auto-Place from R0, Expanded 250 Tank at R1, Unlimited Perpetual Core at R2+, and 3x Parallel Sovereign Overdrive + 7x7 Strike (6s CD) at R6."
    },
    [17108] = {
        short = "Earth · Beacon · Super Break",
        text = "Grand Encore: grants Encore Stage to all allies for 3 turns, boosting Break DMG and turning hits on Broken enemies into Super Break DMG."
    },
    [17110] = {
        short = "Ice · Bulwark · Super Break",
        text = "Ice Cake shields all allies and boosts their Super Break DMG by 15%. Frosting Flurry adds another 25% to 40% for 3 Ice Cake turns."
    },
    [u2.CharmReward(506)] = {
        short = "Beacon · Sunpaw\'s signature",
        text = StarlightCharmsConfig.Get(506).describe(1)
    },
    [u2.CharmReward(507)] = {
        short = "Flare · the Otter\'s signature",
        text = StarlightCharmsConfig.Get(507).describe(1)
    },
    [u2.CharmReward(508)] = {
        short = "Flare · Fyrefly Type-IV\'s signature",
        text = StarlightCharmsConfig.Get(508).describe(1)
    },
    [u2.CharmReward(509)] = {
        short = "Bulwark · Ice Cake\'s signature",
        text = StarlightCharmsConfig.Get(509).describe(1)
    }
};

if v18 then
    v43[17114] = {
        short = "Water · Mender",
        text = "Lunara restores allies who end their action below 35% HP to half health. Each ally can recover once every two turns."
    };
    v43[u2.CharmReward(510)] = {
        short = "Mender · Lunara\'s signature",
        text = v18.describe(1)
    };
end;

if v19 then
    v43[17116] = {
        short = "Quantum · Beacon",
        text = "Vesper spends HP to boost an ally\'s damage. When a teammate spends HP, Scarlet Echo strikes once for up to 24% of Vesper\'s Max HP."
    };
    v43[u2.CharmReward(511)] = {
        short = "Beacon · Vesper\'s signature",
        text = v19.describe(1)
    };
end;

u2.ABILITIES = table.freeze(v43);
local u44 = {};

for _, v in ipairs(u2.LIMITED_ROTATION) do
    u44[v.id] = v;
end;

local u45 = {};

for _, v in ipairs(u2.CHARACTER_ROTATION) do
    u45[v.id] = v;
end;

local u46 = {};

for _, v in ipairs(u2.PET_ROTATION) do
    u46[v.id] = v;
end;

u46[17110] = {
    id = 17110,
    title = "Frosting Flurry",
    subtitle = "Featured 5★ Battle Pet: Ice Cake",
    accent = Color3.fromRGB(153, 223, 255),
    hero = {
        sheet = "zz_ice_cake.png",
        x = 0,
        y = 64,
        w = 64,
        h = 64,
        flip = true,
        fps = 8,
        clips = { {
                x = 0,
                y = 64,
                frames = 6,
                loops = 3
            }, {
                x = 0,
                y = 0,
                frames = 8,
                loops = 2
            }, {
                x = 0,
                y = 64,
                frames = 6,
                loops = 2
            }, {
                x = 256,
                y = 256,
                frames = 4,
                loops = 1
            } }
    }
};
u44[17210] = {
    id = 17210,
    title = "Encore Under Starlight",
    subtitle = "5-Star TrailBlaze Hat: 2 hits per punch",
    accent = Color3.fromRGB(240, 196, 90),
    hero = {
        sheet = "maestro_hat.png",
        x = 0,
        y = 0,
        w = 66,
        h = 58,
        fps = 8,
        clips = { {
                x = 0,
                y = 0,
                frames = 4,
                loops = 2
            }, {
                x = 0,
                y = 58,
                frames = 4,
                loops = 2
            } }
    }
};

if v18 then
    u46[17114] = {
        id = 17114,
        title = "Where Moonlight Blooms",
        subtitle = "Lunara  ·  5★ Water Mender",
        accent = Color3.fromRGB(152, 209, 255),
        hero = {
            sheet = "zzz_lunara.png",
            x = 0,
            y = 64,
            w = 64,
            h = 64,
            flip = true,
            fps = 8,
            clips = { {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 2
                }, {
                    x = 0,
                    y = 0,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 256,
                    frames = 4,
                    loops = 1
                }, {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 2
                }, {
                    x = 192,
                    y = 128,
                    frames = 3,
                    loops = 1
                } }
        }
    };
end;

if v19 then
    u46[17116] = {
        id = 17116,
        title = "A Sky of Scarlet Wings",
        subtitle = "Vesper  ·  5★ Quantum Beacon",
        accent = Color3.fromRGB(255, 138, 168),
        hero = {
            sheet = "zzz_vesper.png",
            x = 0,
            y = 64,
            w = 64,
            h = 64,
            flip = true,
            fps = 9,
            clips = { {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 3
                }, {
                    x = 0,
                    y = 0,
                    frames = 8,
                    loops = 1
                }, {
                    x = 0,
                    y = 192,
                    frames = 6,
                    loops = 1
                }, {
                    x = 0,
                    y = 64,
                    frames = 6,
                    loops = 2
                }, {
                    x = 192,
                    y = 128,
                    frames = 3,
                    loops = 1
                } }
        }
    };
end;

function u2.FindRotationDef(p47: boolean, p48: number) -- Line: 767
    -- upvalues: u45 (copy), u44 (copy)
    if p47 then
        return u45[p48];
    end;

    return u44[p48];
end;

local u49 = nil;

function u2.IsFiveStarItem(p50: number) -- Line: 774
    -- upvalues: u49 (ref), u2 (copy)
    local v51 = u49;

    if not v51 then
        v51 = {};

        for _, v in ipairs(u2.STANDARD_5STAR) do
            v51[v.id] = true;
        end;

        for _, v in ipairs(u2.LIMITED_ROTATION) do
            v51[v.id] = true;
        end;

        for _, v in ipairs(u2.LIMITED_SCHEDULE) do
            v51[v.id] = true;
        end;

        for _, v in ipairs(u2.CHARACTER_ROTATION) do
            v51[v.id] = true;
        end;

        u49 = v51;
    end;

    return v51[p50] == true;
end;

function u2.FindPetDef(p52: number) -- Line: 789
    -- upvalues: u46 (copy)
    return u46[p52];
end;

local function automaticSlot(p53: number) -- Line: 796
    -- upvalues: u2 (copy)
    return math.floor((p53 >= 1797346800 and p53 < 1797465600 and 1797465600 or p53) / u2.ROTATION_SECONDS);
end;

function u2.DefaultRotation(p54: number) -- Line: 802
    -- upvalues: u2 (copy)
    local ROTATION_SECONDS = u2.ROTATION_SECONDS;
    local math_floor_ret = math.floor((p54 >= 1797346800 and p54 < 1797465600 and 1797465600 or p54) / u2.ROTATION_SECONDS);

    return u2.LIMITED_ROTATION[math_floor_ret % #u2.LIMITED_ROTATION + 1].id, u2.CHARACTER_ROTATION[math_floor_ret % #u2.CHARACTER_ROTATION + 1].id, (math_floor_ret + 1) * ROTATION_SECONDS;
end;

function u2.DefaultPetRotation(p55: number) -- Line: 812
    -- upvalues: u2 (copy)
    local ROTATION_SECONDS = u2.ROTATION_SECONDS;
    local math_floor_ret = math.floor((p55 >= 1797346800 and p55 < 1797465600 and 1797465600 or p55) / u2.ROTATION_SECONDS);

    return u2.PET_ROTATION[math_floor_ret % #u2.PET_ROTATION + 1].id, (math_floor_ret + 1) * ROTATION_SECONDS;
end;

function u2.CreditCycle(p56: number) -- Line: 820
    -- upvalues: u2 (copy)
    local CREDIT_CYCLE_SECONDS = u2.CREDIT_CYCLE_SECONDS;
    local math_floor_ret = math.floor(p56 / CREDIT_CYCLE_SECONDS);

    return math_floor_ret, (math_floor_ret + 1) * CREDIT_CYCLE_SECONDS;
end;

function u2.NonFeaturedPoolExcluding(p57: number) -- Line: 826
    -- upvalues: u2 (copy)
    local v58 = {};

    for _, v in ipairs(u2.STANDARD_5STAR) do
        if v.id ~= p57 then
            table.insert(v58, v);
        end;
    end;

    return v58;
end;

local function clampInt(p59: any, p60: number, p61: number, p62: number) -- Line: 834
    if typeof(p59) ~= "number" or p59 ~= p59 then
        return p62;
    end;

    local math_floor_ret = math.floor(p59);

    return math.clamp(math_floor_ret, p60, p61);
end;

function u2.NewState() -- Line: 839
    -- upvalues: u2 (copy)
    local v63 = {
        lu = 0,
        gt = 0,
        gst = 0,
        au = 0,
        cr = 0,
        slId = 0,
        slPt = 0,
        cbGt = 0,
        cbGst = 0,
        spent = 0,
        pulls = 0,
        lb = 0,
        tb = 0,
        sb = 0,
        bv = 0,
        p5 = { 0, 0, 0, 0, 0, 0 },
        p4 = { 0, 0, 0, 0, 0, 0 },
        ro = { true, true, true, true }
    };
    local v64 = os.time() / u2.CREDIT_CYCLE_SECONDS;
    v63.cm = math.floor(v64);
    v63.h = {};
    v63.bb = {};

    return v63;
end;

function u2.Decode(p65: string?) -- Line: 865
    -- upvalues: u2 (copy), HttpService (copy)
    local v66 = u2.NewState();

    if typeof(p65) ~= "string" or p65 == "" then
        return v66;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p65);

    if not success or typeof(result) ~= "table" then
        return v66;
    end;

    local lu = result.lu;
    local v67;

    if typeof(lu) == "number" and lu == lu then
        local math_floor_ret = math.floor(lu);
        v67 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v67 = 0;
    end;

    v66.lu = v67;
    local gt = result.gt;
    local v68;

    if typeof(gt) == "number" and gt == gt then
        local math_floor_ret = math.floor(gt);
        v68 = math.clamp(math_floor_ret, 0, 10000000);
    else
        v68 = 0;
    end;

    v66.gt = v68;
    local gst = result.gst;
    local v69;

    if typeof(gst) == "number" and gst == gst then
        local math_floor_ret = math.floor(gst);
        v69 = math.clamp(math_floor_ret, 0, 10000000);
    else
        v69 = 0;
    end;

    v66.gst = v69;
    local au = result.au;
    local v70;

    if typeof(au) == "number" and au == au then
        local math_floor_ret = math.floor(au);
        v70 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v70 = 0;
    end;

    v66.au = v70;
    local cr = result.cr;
    local v71;

    if typeof(cr) == "number" and cr == cr then
        local math_floor_ret = math.floor(cr);
        v71 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v71 = 0;
    end;

    v66.cr = v71;

    if typeof(result.p5) == "table" then
        for i = 1, u2.BANNER_COUNT do
            local p5 = v66.p5;
            local v72 = result.p5[i];
            local maxPity = u2.PityOf(u2.KEY_BY_INDEX[i]).maxPity;
            local v73;

            if typeof(v72) == "number" and v72 == v72 then
                local math_floor_ret = math.floor(v72);
                v73 = math.clamp(math_floor_ret, 0, maxPity);
            else
                v73 = 0;
            end;

            p5[i] = v73;
            local _ = i;
        end;
    end;

    if typeof(result.p4) == "table" then
        for i = 1, u2.BANNER_COUNT do
            local p4 = v66.p4;
            local v74 = result.p4[i];
            local maxPity4 = u2.PityOf(u2.KEY_BY_INDEX[i]).maxPity4;
            local v75;

            if typeof(v74) == "number" and v74 == v74 then
                local math_floor_ret = math.floor(v74);
                v75 = math.clamp(math_floor_ret, 0, maxPity4);
            else
                v75 = 0;
            end;

            p4[i] = v75;
            local _ = i;
        end;
    end;

    if typeof(result.ro) == "table" then
        v66.ro[1] = result.ro[1] ~= false;
        v66.ro[2] = result.ro[2] ~= false;
        v66.ro[3] = result.ro[3] ~= false;
        v66.ro[4] = result.ro[4] ~= false;
    end;

    local slId = result.slId;
    local v76;

    if typeof(slId) == "number" and slId == slId then
        local math_floor_ret = math.floor(slId);
        v76 = math.clamp(math_floor_ret, 0, 1000000);
    else
        v76 = 0;
    end;

    v66.slId = v76;

    if v66.slId > 0 then
        local v77 = false;

        for _, v in ipairs(u2.STANDARD_5STAR) do
            if v.id == v66.slId then
                v77 = true;
                break;
            end;
        end;

        if not v77 then
            v66.slId = 0;
        end;
    end;

    local slPt = result.slPt;
    local v78;

    if typeof(slPt) == "number" and slPt == slPt then
        local math_floor_ret = math.floor(slPt);
        v78 = math.clamp(math_floor_ret, 0, 1);
    else
        v78 = 0;
    end;

    v66.slPt = v78;
    local cm = result.cm;
    local cm2 = v66.cm;

    if typeof(cm) == "number" and cm == cm then
        local math_floor_ret = math.floor(cm);
        cm2 = math.clamp(math_floor_ret, 0, 1000000);
    end;

    v66.cm = cm2;
    local cbGt = result.cbGt;
    local STORE_CREDIT_LIMIT = u2.STORE_CREDIT_LIMIT;
    local v79;

    if typeof(cbGt) == "number" and cbGt == cbGt then
        local math_floor_ret = math.floor(cbGt);
        v79 = math.clamp(math_floor_ret, 0, STORE_CREDIT_LIMIT);
    else
        v79 = 0;
    end;

    v66.cbGt = v79;
    local cbGst = result.cbGst;
    local STORE_CREDIT_LIMIT2 = u2.STORE_CREDIT_LIMIT;
    local v80;

    if typeof(cbGst) == "number" and cbGst == cbGst then
        local math_floor_ret = math.floor(cbGst);
        v80 = math.clamp(math_floor_ret, 0, STORE_CREDIT_LIMIT2);
    else
        v80 = 0;
    end;

    v66.cbGst = v80;
    local spent = result.spent;
    local v81;

    if typeof(spent) == "number" and spent == spent then
        local math_floor_ret = math.floor(spent);
        v81 = math.clamp(math_floor_ret, 0, 1000000000000);
    else
        v81 = 0;
    end;

    v66.spent = v81;
    local pulls = result.pulls;
    local v82;

    if typeof(pulls) == "number" and pulls == pulls then
        local math_floor_ret = math.floor(pulls);
        v82 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v82 = 0;
    end;

    v66.pulls = v82;
    local lb = result.lb;
    local lu2 = v66.lu;
    local v83;

    if typeof(lb) == "number" and lb == lb then
        local math_floor_ret = math.floor(lb);
        v83 = math.clamp(math_floor_ret, 0, lu2);
    else
        v83 = 0;
    end;

    v66.lb = v83;
    local tb = result.tb;
    local gt2 = v66.gt;
    local v84;

    if typeof(tb) == "number" and tb == tb then
        local math_floor_ret = math.floor(tb);
        v84 = math.clamp(math_floor_ret, 0, gt2);
    else
        v84 = 0;
    end;

    v66.tb = v84;
    local sb = result.sb;
    local gst2 = v66.gst;
    local v85;

    if typeof(sb) == "number" and sb == sb then
        local math_floor_ret = math.floor(sb);
        v85 = math.clamp(math_floor_ret, 0, gst2);
    else
        v85 = 0;
    end;

    v66.sb = v85;
    local bv = result.bv;
    local v86;

    if typeof(bv) == "number" and bv == bv then
        local math_floor_ret = math.floor(bv);
        v86 = math.clamp(math_floor_ret, 0, 1);
    else
        v86 = 0;
    end;

    v66.bv = v86;

    if typeof(result.bb) == "table" then
        for i, v in pairs(result.bb) do
            local v87 = tonumber(i);

            if v87 and (v87 >= 1 and (v87 % 1 == 0 and (typeof(v) == "number" and v >= 1))) then
                local bb = v66.bb;
                local v88 = tostring(v87);
                local math_floor_ret = math.floor(v);
                bb[v88] = math.min(math_floor_ret, 1000000);
            end;
        end;
    end;

    if typeof(result.h) == "table" then
        for i = 1, math.min(#result.h, u2.MAX_HISTORY) do
            local v89 = result.h[i];
            local v90;

            if typeof(v89) == "table" and (typeof(v89[1]) == "number" and v89[1] > 0) then
                local h = v66.h;
                local v91 = {};
                local v92 = v89[1];
                local v93;

                if typeof(v92) == "number" and v92 == v92 then
                    local math_floor_ret = math.floor(v92);
                    v93 = math.clamp(math_floor_ret, 1, 1000000);
                else
                    v93 = 1;
                end;

                local v94 = v89[2];
                local v95;

                if typeof(v94) == "number" and v94 == v94 then
                    local math_floor_ret = math.floor(v94);
                    v95 = math.clamp(math_floor_ret, 0, 4000000000);
                else
                    v95 = 0;
                end;

                local v96 = v89[3];
                local v97;

                if typeof(v96) == "number" and v96 == v96 then
                    local math_floor_ret = math.floor(v96);
                    v97 = math.clamp(math_floor_ret, 0, 2);
                else
                    v97 = 0;
                end;

                local v98 = v89[4];
                local BANNER_COUNT = u2.BANNER_COUNT;
                local v99;

                if typeof(v98) == "number" and v98 == v98 then
                    local math_floor_ret = math.floor(v98);
                    v99 = math.clamp(math_floor_ret, 1, BANNER_COUNT);
                else
                    v99 = 2;
                end;

                local v100 = v89[5];
                local v101;

                if typeof(v100) == "number" and v100 == v100 then
                    local math_floor_ret = math.floor(v100);
                    v101 = math.clamp(math_floor_ret, 0, 999);
                else
                    v101 = 0;
                end;

                local v102 = v89[6];
                local v103;

                if typeof(v102) == "number" and v102 == v102 then
                    local math_floor_ret = math.floor(v102);
                    v103 = math.clamp(math_floor_ret, 0, 99);
                else
                    v103 = 0;
                end;

                local v104 = v89[7];
                local v105;

                if typeof(v104) == "number" and v104 == v104 then
                    local math_floor_ret = math.floor(v104);
                    v105 = math.clamp(math_floor_ret, 0, 3);
                else
                    v105 = 0;
                end;

                local v106 = v89[8];
                local v107;

                if typeof(v106) == "number" and v106 == v106 then
                    local math_floor_ret = math.floor(v106);
                    v107 = math.clamp(math_floor_ret, 1, 1000000);
                else
                    v107 = 1;
                end;

                v91[1], v91[2], v91[3], v91[4], v91[5], v91[6], v91[7], v91[8] = v93, v95, v97, v99, v101, v103, v105, v107;
                table.insert(h, v91);
                v90 = i;
            else
                v90 = i;
            end;
        end;
    end;

    return v66;
end;

local function fiveChance(p108: table, p109: number) -- Line: 951
    if p108.maxPity <= p109 then
        return 1;
    end;

    local fiveStarRate = p108.fiveStarRate;

    if p108.softPity < p109 then
        fiveStarRate = fiveStarRate + p108.softPityStep * (p109 - p108.softPity);
    end;

    return math.clamp(fiveStarRate, 0, 1);
end;

local function tierChances(p110: table, p111: number, p112: number) -- Line: 959
    if p111 + 1 >= p110.maxPity then
        return 1, 0, 0;
    end;

    if p112 + 1 >= p110.maxPity4 then
        return 0, 1, 0;
    end;

    local v113 = p111 + 1;
    local v114;

    if p110.maxPity <= v113 then
        v114 = 1;
    else
        local fiveStarRate = p110.fiveStarRate;

        if p110.softPity < v113 then
            fiveStarRate = fiveStarRate + p110.softPityStep * (v113 - p110.softPity);
        end;

        v114 = math.clamp(fiveStarRate, 0, 1);
    end;

    local math_clamp_ret = math.clamp(p110.fourStarRate, 0, 1 - v114);

    return v114, math_clamp_ret, 1 - v114 - math_clamp_ret;
end;

function u2.NextChances(p115: string?, p116: number, p117: number) -- Line: 968
    -- upvalues: u2 (copy)
    local v118 = u2.PityOf(p115);

    if p116 + 1 >= v118.maxPity then
        return 1, 0;
    end;

    if p117 + 1 >= v118.maxPity4 then
        return 0, 1;
    end;

    local v119 = p116 + 1;
    local v120;

    if v118.maxPity <= v119 then
        v120 = 1;
    else
        local fiveStarRate = v118.fiveStarRate;

        if v118.softPity < v119 then
            fiveStarRate = fiveStarRate + v118.softPityStep * (v119 - v118.softPity);
        end;

        v120 = math.clamp(fiveStarRate, 0, 1);
    end;

    local math_clamp_ret = math.clamp(v118.fourStarRate, 0, 1 - v120);
    local _ = 1 - v120 - math_clamp_ret;

    return v120, math_clamp_ret;
end;

local u121 = {};

function u2.Consolidated(p122: table?) -- Line: 982
    -- upvalues: u2 (copy), u121 (copy)
    local v123 = p122 or u2.PITY.default;
    local v124 = u121[v123];

    if v124 then
        return v124;
    end;

    local maxPity = v123.maxPity;
    local maxPity4 = v123.maxPity4;
    local table_create_ret = table.create(maxPity);
    local table_create_ret2 = table.create(maxPity, 0);
    local table_create_ret3 = table.create(maxPity, 0);

    for i = 0, maxPity - 1 do
        local table_create_ret4 = table.create(maxPity, 0);
        local table_create_ret5 = table.create(maxPity, 0);
        table_create_ret5[i + 1] = 1;
        local v125 = i;

        for i2 = 1, maxPity4 + 1 do
            local table_create_ret6 = table.create(maxPity, 0);
            local v126 = i2;

            for i3 = 0, maxPity - 1 do
                local v127 = table_create_ret5[i3 + 1];
                local v128;

                if v127 > 0 then
                    local v129 = v126 - 1;
                    local v130, v131, v132;

                    if i3 + 1 >= v123.maxPity then
                        v130 = 0;
                        v131 = 0;
                        v132 = 1;
                    elseif v129 + 1 >= v123.maxPity4 then
                        v130 = 1;
                        v131 = 0;
                        v132 = 0;
                    else
                        local v133 = i3 + 1;

                        if v123.maxPity <= v133 then
                            v132 = 1;
                        else
                            local fiveStarRate = v123.fiveStarRate;

                            if v123.softPity < v133 then
                                fiveStarRate = fiveStarRate + v123.softPityStep * (v133 - v123.softPity);
                            end;

                            v132 = math.clamp(fiveStarRate, 0, 1);
                        end;

                        v130 = math.clamp(v123.fourStarRate, 0, 1 - v132);
                        v131 = 1 - v132 - v130;
                    end;

                    local math_min_ret = math.min(i3 + 1, maxPity - 1);

                    if v132 > 0 then
                        table_create_ret6[1] = table_create_ret6[1] + v127 * v132;
                        local v134 = v125 + 1;
                        table_create_ret3[v134] = table_create_ret3[v134] + v127 * v132;
                    end;

                    if v130 > 0 then
                        local v135 = math_min_ret + 1;
                        table_create_ret4[v135] = table_create_ret4[v135] + v127 * v130;
                        local v136 = v125 + 1;
                        table_create_ret2[v136] = table_create_ret2[v136] + v127 * v130 * v126;
                    end;

                    if v131 > 0 then
                        local v137 = math_min_ret + 1;
                        table_create_ret6[v137] = table_create_ret6[v137] + v127 * v131;
                        v128 = i3;
                    else
                        v128 = i3;
                    end;
                else
                    v128 = i3;
                end;
            end;

            table_create_ret5 = table_create_ret6;
        end;

        table_create_ret[v125 + 1] = table_create_ret4;
    end;

    local table_create_ret4 = table.create(maxPity);

    for i = 1, maxPity do
        local table_create_ret5 = table.create(maxPity + 1, 0);
        local v138 = i;

        for i2 = 1, maxPity do
            table_create_ret5[i2] = table_create_ret[i2][v138] - (v138 == i2 and 1 or 0);
            local _ = i2;
        end;

        table_create_ret4[v138] = table_create_ret5;
    end;

    for i = 1, maxPity do
        table_create_ret4[maxPity][i] = 1;
        local _ = i;
    end;

    table_create_ret4[maxPity][maxPity + 1] = 1;

    for i = 1, maxPity do
        local v139 = i;
        local v140 = v139;
        local v141 = v139;
        v139 = v140;
        v141 = v140;

        for i2 = i + 1, maxPity do
            local v142;

            if math.abs(table_create_ret4[i2][v140]) > math.abs(table_create_ret4[v139][v140]) then
                v139 = i2;
                v142 = v139;
                local v143 = v139;
                v139 = v142;
                v143 = v142;
            else
                v142 = i2;
            end;
        end;

        local v144 = table_create_ret4[v140];
        table_create_ret4[v140] = table_create_ret4[v139];
        table_create_ret4[v139] = v144;
        local v145 = table_create_ret4[v140][v140];

        if math.abs(v145) > 1e-300 then
            for i2 = v140 + 1, maxPity do
                local v146 = table_create_ret4[i2][v140] / v145;
                local v147;

                if v146 == 0 then
                    v147 = i2;
                else
                    local v148 = table_create_ret4[i2];
                    local v149 = table_create_ret4[v140];
                    v147 = i2;

                    for i3 = v140, maxPity + 1 do
                        v148[i3] = v148[i3] - v146 * v149[i3];
                        local _ = i3;
                    end;
                end;
            end;
        end;
    end;

    local table_create_ret5 = table.create(maxPity, 0);

    for i = maxPity, 1, -1 do
        local v150 = table_create_ret4[i][maxPity + 1];
        local v151 = i;

        for i2 = i + 1, maxPity do
            v150 = v150 - table_create_ret4[v151][i2] * table_create_ret5[i2];
            local _ = i2;
        end;

        table_create_ret5[v151] = math.abs(table_create_ret4[v151][v151]) <= 1e-300 and 0 or v150 / table_create_ret4[v151][v151];
    end;

    local v152 = 0;
    local v153 = 0;

    for i = 1, maxPity do
        v152 = v152 + table_create_ret5[i] * table_create_ret2[i];
        v153 = v153 + table_create_ret5[i] * table_create_ret3[i];
        local _ = i;
    end;

    local v154 = v152 <= 0 and 0 or v153 / v152;
    local v155 = v152 <= 0 and 0 or 1 / v152;
    local table_freeze_ret3 = table.freeze({
        five = v154,
        four = v155,
        three = math.max(0, 1 - v154 - v155),
        featured = 1 / (2 - v123.featuredWin),
        perFive = v154 <= 0 and (1 / 0) or 1 / v154
    });
    u121[v123] = table_freeze_ret3;

    return table_freeze_ret3;
end;

function u2.ItemOdds(p156: string, p157: number?, p158: boolean?) -- Line: 1068
    -- upvalues: u2 (copy)
    local v159 = u2.PityOf(p156);
    local v160 = u2.Consolidated(v159);
    local fiveStarRate = v159.fiveStarRate;
    local fourStarRate = v159.fourStarRate;
    local v161 = {};
    local _, v162, v163 = u2.Pools(p156);

    if p156 == "charm" then
        local CHARM_LOSS_POOL = u2.CHARM_LOSS_POOL;
        local featuredWin = v159.featuredWin;
        table.insert(v161, {
            count = 1,
            rarity = 2,
            featured = true,
            id = p157 or u2.CHARM_ROTATION[1].id,
            base = fiveStarRate * featuredWin,
            consolidated = v160.five * v160.featured
        });

        for _, v in ipairs(CHARM_LOSS_POOL) do
            table.insert(v161, {
                rarity = 2,
                featured = false,
                id = v.id,
                count = v.count,
                base = fiveStarRate * (1 - featuredWin) / #CHARM_LOSS_POOL,
                consolidated = v160.five * (1 - v160.featured) / #CHARM_LOSS_POOL
            });
        end;
    elseif p156 == "pet" and (p158 and #u2.PET_LOSS_POOL > 0) then
        local PET_LOSS_POOL = u2.PET_LOSS_POOL;
        table.insert(v161, {
            count = 1,
            rarity = 2,
            featured = true,
            id = p157 or u2.PET_5STAR[1].id,
            base = fiveStarRate * 0.5,
            consolidated = v160.five * v160.featured
        });

        for _, v in ipairs(PET_LOSS_POOL) do
            table.insert(v161, {
                rarity = 2,
                featured = false,
                id = v.id,
                count = v.count,
                base = fiveStarRate * 0.5 / #PET_LOSS_POOL,
                consolidated = v160.five * (1 - v160.featured) / #PET_LOSS_POOL
            });
        end;
    elseif p156 == "standardpet" then
        local STANDARD_PET_5STAR = u2.STANDARD_PET_5STAR;

        for _, v in ipairs(STANDARD_PET_5STAR) do
            table.insert(v161, {
                rarity = 2,
                featured = false,
                id = v.id,
                count = v.count,
                base = fiveStarRate / #STANDARD_PET_5STAR,
                consolidated = v160.five / #STANDARD_PET_5STAR
            });
        end;
    elseif p156 == "pet" then
        if p157 and u2.FindPetDef(p157) then
            table.insert(v161, {
                count = 1,
                rarity = 2,
                featured = true,
                id = p157,
                base = fiveStarRate,
                consolidated = v160.five
            });
        else
            for _, v in ipairs(u2.PET_5STAR) do
                table.insert(v161, {
                    rarity = 2,
                    featured = true,
                    id = v.id,
                    count = v.count,
                    base = fiveStarRate / #u2.PET_5STAR,
                    consolidated = v160.five / #u2.PET_5STAR
                });
            end;
        end;
    elseif p156 == "standard" or not p157 then
        for _, v in ipairs(u2.STANDARD_5STAR) do
            table.insert(v161, {
                rarity = 2,
                featured = false,
                id = v.id,
                count = v.count,
                base = fiveStarRate / #u2.STANDARD_5STAR,
                consolidated = v160.five / #u2.STANDARD_5STAR
            });
        end;
    else
        local v164 = u2.NonFeaturedPoolExcluding(p157);
        local v165 = #v164 <= 0 and 1 or v160.featured;
        table.insert(v161, {
            count = 1,
            rarity = 2,
            featured = true,
            id = p157,
            base = fiveStarRate * (#v164 > 0 and 0.5 or 1),
            consolidated = v160.five * v165
        });

        for _, v in ipairs(v164) do
            table.insert(v161, {
                rarity = 2,
                featured = false,
                id = v.id,
                count = v.count,
                base = fiveStarRate * 0.5 / #v164,
                consolidated = v160.five * (1 - v165) / #v164
            });
        end;
    end;

    local v166 = p156 ~= "charm" and {} or u2.CharmFeatured4(p157 or u2.CHARM_ROTATION[1].id);
    local v167 = u2.WithoutRewards(v162, v166);
    local v168;

    if #v166 > 0 and #v167 > 0 then
        v168 = u2.CHARM_FEATURED4_WIN;
    else
        v168 = #v166 > 0 and 1 or 0;
    end;

    for _, v in ipairs(v166) do
        table.insert(v161, {
            rarity = 1,
            featured = true,
            id = v.id,
            count = v.count,
            base = fourStarRate * v168 / #v166,
            consolidated = v160.four * v168 / #v166
        });
    end;

    for _, v in ipairs(v167) do
        table.insert(v161, {
            rarity = 1,
            featured = false,
            id = v.id,
            count = v.count,
            base = fourStarRate * (1 - v168) / #v167,
            consolidated = v160.four * (1 - v168) / #v167
        });
    end;

    for _, v in ipairs(v163) do
        table.insert(v161, {
            rarity = 0,
            featured = false,
            id = v.id,
            count = v.count,
            base = (1 - fiveStarRate - fourStarRate) / #v163,
            consolidated = v160.three / #v163
        });
    end;

    return v161;
end;

function u2.Percent(p169: number) -- Line: 1144
    return string.format("%.3f%%", p169 * 100);
end;

local v170 = u2.Consolidated();
u2.FIVE_STAR_CONSOLIDATED = v170.five * 100;
u2.FOUR_STAR_CONSOLIDATED = v170.four * 100;
u2.THREE_STAR_CONSOLIDATED = v170.three * 100;

return table.freeze(u2);