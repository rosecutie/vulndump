-- Decompiled with Potassium's decompiler.

local EventSchedule = require(script.Parent.EventSchedule);
local RiftBlessings = require(script.Parent.RiftBlessings);
local u1 = {
    OPEN = true,
    ROOM_ATTRIBUTE = "RiftRoom",
    HUB_WORLD = "STARLIGHT",
    HUB_PORTAL = table.freeze({
        world = "START",
        x = -27,
        y = -3
    }),
    ROOMS = 6,
    REST_ROOM = 5,
    BOSS_ROOM = 6,
    WEEK = EventSchedule.WEEK,
    APEX_UWS = table.freeze({
        id = 12600,
        count = 1,
        name = "Ultra World Spray"
    }),
    WORLDS = table.freeze({
        {
            name = "Rift World 1",
            place = "Starfall Ruins",
            about = "Broken star temples and frozen spires.",
            rest = "garden",
            boss = "void",
            fight = { "astral", "glacial" },
            bosses = { "vespera", "aurelius" },
            difficulties = { {
                    name = "I",
                    level = 15,
                    power = 2,
                    res = 0,
                    points = 1,
                    firstClear = 160,
                    dust = 10,
                    charm = 0.25
                }, {
                    name = "II",
                    level = 30,
                    power = 3.6,
                    res = 0.1,
                    points = 1.25,
                    firstClear = 240,
                    dust = 15,
                    charm = 0.35
                }, {
                    name = "III",
                    level = 45,
                    power = 5.5,
                    res = 0.2,
                    points = 1.5,
                    firstClear = 320,
                    dust = 20,
                    charm = 0.45
                }, {
                    name = "IV",
                    level = 60,
                    power = 7,
                    res = 0.3,
                    points = 2,
                    firstClear = 480,
                    dust = 25,
                    charm = 0.6,
                    pick5 = true
                }, {
                    name = "V",
                    level = 60,
                    power = 8.8,
                    res = 0.38,
                    points = 2.35,
                    firstClear = 560,
                    dust = 30,
                    charm = 0.7,
                    apexUws = true,
                    firstClearItem = {
                        id = 6950,
                        count = 1,
                        name = "Heart of Gaia"
                    }
                } }
        },
        {
            name = "Rift World 2",
            place = "Ember Depths",
            about = "A forge buried deep in the Rift. Tougher from the start.",
            rest = "garden",
            boss = "void",
            fight = { "cinder" },
            bosses = { "ignis", "tempestra", "matriarch", "siren" },
            difficulties = { {
                    name = "I",
                    level = 45,
                    power = 5,
                    res = 0.15,
                    points = 1.5,
                    firstClear = 320,
                    dust = 20,
                    charm = 0.45
                }, {
                    name = "II",
                    level = 60,
                    power = 7.5,
                    res = 0.3,
                    points = 2.25,
                    firstClear = 480,
                    dust = 30,
                    charm = 0.65
                }, {
                    name = "III",
                    level = 60,
                    power = 8.6,
                    res = 0.42,
                    points = 2.85,
                    firstClear = 640,
                    dust = 35,
                    charm = 0.8,
                    apexUws = true,
                    firstClearItem = {
                        id = 6952,
                        count = 1,
                        name = "Tesseract Manipulator"
                    }
                } }
        }
    })
};
u1.DIFFICULTIES = u1.WORLDS[1].difficulties;

function u1.World(p2) -- Line: 77
    -- upvalues: u1 (copy)
    if typeof(p2) == "number" then
        return u1.WORLDS[math.floor(p2)];
    end;

    return nil;
end;

function u1.Difficulty(p3, p4) -- Line: 82
    -- upvalues: u1 (copy)
    local v5 = u1.World(p4 == nil and 1 or p4);

    if v5 and typeof(p3) == "number" then
        return v5.difficulties[math.floor(p3)];
    end;

    return nil;
end;

u1.ROOM_INFO = table.freeze({
    combat = {
        kind = "combat",
        name = "Fight",
        about = "A fight. Win to pick a Blessing.",
        points = 100,
        weight = 40
    },
    elite = {
        kind = "elite",
        name = "Elite",
        about = "A tough fight. Win to pick a 3★ Blessing and a Keepsake.",
        points = 250,
        weight = 20
    },
    mystery = {
        kind = "mystery",
        name = "Mystery",
        about = "Someone in here has a choice for you.",
        points = 50,
        weight = 25
    },
    treasure = {
        kind = "treasure",
        name = "Treasure",
        about = "No fight. Star Motes and a chest.",
        points = 50,
        weight = 15
    },
    rest = {
        kind = "rest",
        name = "Rest",
        about = "Heal and revive every pet, and spend Star Motes.",
        points = 0,
        weight = 0
    },
    boss = {
        kind = "boss",
        name = "Boss",
        about = "This week\'s boss. Win to finish the run.",
        points = 400,
        weight = 0
    }
});
u1.DOOR_KINDS = table.freeze({ "combat", "elite", "mystery", "treasure" });
u1.FIGHT_WON_IN_MYSTERY = 100;
u1.MOTES = table.freeze({
    combat = 30,
    elite = 60,
    treasure = 100,
    skip = 15
});
u1.REROLL_COST = 20;
u1.FREE_REROLLS = 1;
u1.SHOP_PRICES = table.freeze({
    [1] = 50,
    [2] = 90,
    [3] = 150,
    upgrade = 80,
    keepsake = 160
});
u1.SHOP_BLESSINGS = 3;
u1.POCKET_PREFIX = "STARLIGHTRIFT_";
u1.RIFT_MAX = 24;
u1.CROWDED = "The Rift is crowded on this server, try again in a minute.";
u1.CRATE_MOTES = table.freeze({ 4, 9 });
u1.CRATE_TWO_HITS = 0.5;
u1.CRATE_HEAL = table.freeze({
    chance = 0.15,
    share = 0.1
});
u1.CRATE_ENERGY = table.freeze({
    chance = 0.15,
    amount = 20
});
u1.MONSTERS = table.freeze({
    combat = { 2, 3 },
    elite = { 2, 3 },
    treasure = { 0, 0 },
    mystery = { 0, 0 },
    rest = { 0, 0 },
    boss = { 0, 0 }
});
u1.ROOM_ONE = 2;
u1.MONSTER_MATES = table.freeze({
    normal = 1,
    elite = 1
});
u1.MONSTER_POINTS = 25;
u1.MONSTER_MOTES = 15;
u1.SIGHT = 6;
u1.ALERT = 0.45;
u1.CHASE_SPEED = 1.35;
u1.PATROL_SPEED = 0.4;
u1.GIVE_UP_RANGE = 11;
u1.GIVE_UP_TIME = 4;
u1.POCKET_LANTERN = 0.4;
u1.TOUCH_GRACE = 2.5;
u1.DRAFT_ODDS = table.freeze({
    combat = { 60, 35, 5 },
    chest = { 60, 40, 0 },
    elite = { 0, 0, 100 },
    lantern = { 0, 0, 100 },
    well = { 0, 100, 0 },
    shop = { 30, 50, 20 }
});
u1.DRAFT_CARDS = 3;
u1.OWN_FAMILY_SHARE = 0.5;
u1.ROLE_LEAN = 1.5;
u1.FEATURED_LEAN = 1.5;
u1.FEATURED_BURST = 50;
u1.FEATURED_POINTS = 0.1;
u1.BOSSES = table.freeze({ "ignis", "vespera", "aurelius", "tempestra", "matriarch", "siren" });
u1.KEEPSAKES = table.freeze({
    {
        id = "ember_locket",
        name = "Ember Locket",
        text = RiftBlessings.BATTLE_KEEPSAKES.ember_locket.text
    },
    {
        id = "star_compass",
        name = "Star Compass",
        text = "Doors also show what\'s behind the next pair of doors."
    },
    {
        id = "mote_magnet",
        name = "Mote Magnet",
        text = "+50% Star Motes."
    },
    {
        id = "spare_wish",
        name = "Spare Wish",
        text = "One free reroll on every Blessing pick."
    },
    {
        id = "lantern_moth",
        name = "Lantern Moth",
        text = "Blessing picks show 4 cards instead of 3."
    },
    {
        id = "merchants_token",
        name = "Merchant\'s Token",
        text = "The Rest room shop is 30% cheaper."
    },
    {
        id = "loaded_dice",
        name = "Loaded Dice",
        text = "When you pick it: 2 random 2★ Blessings."
    },
    {
        id = "hourglass_charm",
        name = "Hourglass Charm",
        text = RiftBlessings.BATTLE_KEEPSAKES.hourglass_charm.text
    },
    {
        id = "gold_leaf",
        name = "Gold Leaf",
        text = "+20% Rift Points this run."
    },
    {
        id = "pocket_lantern",
        name = "Pocket Lantern",
        text = "Monsters see you from 40% less far."
    },
    {
        id = "soft_boots",
        name = "Soft Boots",
        text = "Monsters that touch you no longer ambush you."
    },
    {
        id = "heavy_fist",
        name = "Heavy Fist",
        text = RiftBlessings.BATTLE_KEEPSAKES.heavy_fist.text
    }
});
u1.KEEPSAKE_CHOICES = 3;
u1.MOTE_MAGNET = 0.5;
u1.MERCHANT_DISCOUNT = 0.3;
u1.GOLD_LEAF = 0.2;
local u6 = {};

for _, v in ipairs(u1.KEEPSAKES) do
    u6[v.id] = v;
end;

function u1.Keepsake(p7) -- Line: 191
    -- upvalues: u6 (copy)
    if typeof(p7) == "string" then
        return u6[p7];
    end;

    return nil;
end;

u1.MYSTERIES = table.freeze({
    {
        id = "wishing_well",
        title = "The Wishing Well",
        text = "A well full of starlight. Something glints at the bottom.",
        choices = { {
                label = "Toss 30 Motes",
                detail = "60%: pick a 2★ Blessing"
            }, {
                label = "Walk away",
                detail = "Nothing happens"
            } }
    },
    {
        id = "lost_lantern",
        title = "The Lost Lantern",
        text = "A lantern spirit wants a little of your team\'s warmth.",
        choices = { {
                label = "Give 20% HP",
                detail = "Every pet loses 20% HP. Pick a 3★ Blessing"
            }, {
                label = "Walk away",
                detail = "Nothing happens"
            } }
    },
    {
        id = "mimic_chest",
        title = "Mimic Chest",
        text = "A chest with teeth marks on the lid.",
        choices = { {
                label = "Open it",
                detail = "Fight a Lantern Mimic for a Keepsake"
            }, {
                label = "Leave it shut",
                detail = "Nothing happens"
            } }
    },
    {
        id = "mirror_pool",
        title = "The Mirror Pool",
        text = "Your reflection holds a Blessing you don\'t have.",
        choices = { {
                label = "Swap a Blessing",
                detail = "Your lowest Blessing becomes a random one a rarity higher"
            }, {
                label = "Walk away",
                detail = "Nothing happens"
            } }
    },
    {
        id = "firefly_swarm",
        title = "Firefly Swarm",
        text = "Fireflies circle your team. They\'ll help one way.",
        choices = { {
                label = "Rest in the glow",
                detail = "Every pet heals 30% Max HP"
            }, {
                label = "Catch the sparks",
                detail = "Take 40 Star Motes"
            } }
    },
    {
        id = "sleeping_golem",
        title = "Sleeping Golem",
        text = "A golem sleeps on a chest.",
        choices = { {
                label = "Sneak past",
                detail = "70%: the chest\'s Motes and a 2★ Blessing. If it wakes, you fight it"
            }, {
                label = "Fight it now",
                detail = "An Elite fight: a 3★ Blessing and a Keepsake"
            } }
    }
});
u1.WELL_COST = 30;
u1.WELL_CHANCE = 0.6;
u1.LANTERN_HP = 0.2;
u1.SWARM_HEAL = 0.3;
u1.SWARM_MOTES = 40;
u1.SNEAK_CHANCE = 0.7;
local u8 = {};

for _, v in ipairs(u1.MYSTERIES) do
    u8[v.id] = v;
end;

function u1.Mystery(p9) -- Line: 240
    -- upvalues: u8 (copy)
    if typeof(p9) == "string" then
        return u8[p9];
    end;

    return nil;
end;

u1.ATTRIBUTE = "PetRift";
u1.POINT_CAP = 3000;
u1.TRACK = table.freeze({ {
        points = 600,
        lunarium = 40,
        prize = {
            kind = "treats",
            amount = 3
        }
    }, {
        points = 1200,
        lunarium = 40,
        prize = {
            kind = "dust",
            amount = 20
        }
    }, {
        points = 1800,
        lunarium = 50,
        prize = {
            kind = "cores",
            amount = 4
        },
        items = { { 17014, 4 } }
    }, {
        points = 2400,
        lunarium = 50,
        prize = {
            kind = "crests",
            amount = 1
        }
    }, {
        points = 3000,
        lunarium = 60,
        prize = {
            kind = "charm",
            amount = 1
        },
        items = { { 17016, 2 }, { 17012, 3 } }
    } });
u1.TRACK_CHARM_FOUR = 0.3;
u1.JOURNAL = table.freeze({
    blessing = 5,
    keepsake = 10,
    mystery = 10,
    boss = 40
});
u1.RUN_EXPIRES = 86400;
u1.AFTERGLOW = table.freeze({
    cost = 40,
    minRoom = 3,
    fourStar = 0.3
});
u1.PRIZE_NAMES = table.freeze({
    treats = "Traveler\'s Pet Guides",
    dust = "Relic Essence Crystals",
    cores = "Starlight Ascension Cores",
    crests = "Hollow Warden Crest",
    charm = "Starlight Charm (3★ 70%, 4★ 30%)"
});

local function bits(p10) -- Line: 282
    return (typeof(p10) ~= "number" or (p10 ~= p10 or p10 < 0)) and 0 or math.floor(p10);
end;

function u1.Parse(u11: any, p12: number) -- Line: 286
    -- upvalues: u1 (copy)
    local v13 = nil;

    if typeof(u11) == "string" and u11 ~= "" then
        local v14;
        v14, u11 = pcall(function() -- Line: 289
            -- upvalues: u11 (copy)
            return game:GetService("HttpService"):JSONDecode(u11);
        end);

        if v14 then
            if typeof(u11) ~= "table" then
                u11 = v13;
            end;
        else
            u11 = v13;
        end;
    elseif typeof(u11) ~= "table" then
        u11 = v13;
    end;

    local v15 = u11 or {};
    local wk = v15.wk;
    local v16 = ((typeof(wk) ~= "number" or (wk ~= wk or wk < 0)) and 0 or math.floor(wk)) == p12;
    local v17 = {
        wk = p12
    };
    local v18;

    if v16 then
        local POINT_CAP = u1.POINT_CAP;
        local pts = v15.pts;
        local v19 = (typeof(pts) ~= "number" or (pts ~= pts or pts < 0)) and 0 or math.floor(pts);
        v18 = math.min(POINT_CAP, v19);
    else
        v18 = 0;
    end;

    v17.pts = v18;
    local v20;

    if v16 then
        local cl = v15.cl;
        v20 = (typeof(cl) ~= "number" or (cl ~= cl or cl < 0)) and 0 or math.floor(cl);
    else
        v20 = 0;
    end;

    v17.cl = v20;
    local fc = v15.fc;
    v17.fc = (typeof(fc) ~= "number" or (fc ~= fc or fc < 0)) and 0 or math.floor(fc);
    v17.pick5 = v15.pick5 == true;
    local v21;

    if v16 then
        v21 = v15.uw == true;
    else
        v21 = false;
    end;

    v17.uw = v21;
    local jb = v15.jb;
    v17.jb = (typeof(jb) ~= "number" or (jb ~= jb or jb < 0)) and 0 or math.floor(jb);
    local jk = v15.jk;
    v17.jk = (typeof(jk) ~= "number" or (jk ~= jk or jk < 0)) and 0 or math.floor(jk);
    local jm = v15.jm;
    v17.jm = (typeof(jm) ~= "number" or (jm ~= jm or jm < 0)) and 0 or math.floor(jm);
    local jx = v15.jx;
    v17.jx = (typeof(jx) ~= "number" or (jx ~= jx or jx < 0)) and 0 or math.floor(jx);
    local v22;

    if typeof(v15.run) == "table" then
        v22 = v15.run;
    else
        v22 = nil;
    end;

    v17.run = v22;
    local v23;

    if typeof(v15.rk) == "table" then
        v23 = v15.rk;
    else
        v23 = nil;
    end;

    v17.rk = v23;

    return v17;
end;

function u1.Has(p24: number, p25: number) -- Line: 309
    local bit32_lshift_ret = bit32.lshift(1, p25 - 1);

    return bit32.btest(p24, bit32_lshift_ret);
end;

function u1.With(p26: number, p27: number) -- Line: 313
    local bit32_lshift_ret = bit32.lshift(1, p27 - 1);

    return bit32.bor(p26, bit32_lshift_ret);
end;

function u1.Claimable(p28: table) -- Line: 318
    -- upvalues: u1 (copy)
    local v29 = 0;

    for i, v in ipairs(u1.TRACK) do
        if p28.pts >= v.points and not u1.Has(p28.cl, i) then
            v29 = v29 + 1;
        end;
    end;

    return v29 + (p28.pick5 and 1 or 0);
end;

function u1.ClearBit(p30: number, p31: number) -- Line: 328
    return (p30 - 1) * 8 + p31;
end;

function u1.Cleared(p32: table, p33: number, p34: number) -- Line: 332
    -- upvalues: u1 (copy)
    return u1.Has(p32.fc, u1.ClearBit(p33, p34));
end;

function u1.WorldOpen(p35: table, p36: number) -- Line: 337
    -- upvalues: u1 (copy)
    if p36 <= 1 then
        return true;
    end;

    local v37;

    if u1.World(p36) == nil then
        v37 = false;
    else
        v37 = u1.Cleared(p35, p36 - 1, 1);
    end;

    return v37;
end;

function u1.Unlocked(p38: table, p39: number?) -- Line: 344
    -- upvalues: u1 (copy)
    local v40 = p39 or 1;
    local v41 = u1.World(v40);

    if not (v41 and u1.WorldOpen(p38, v40)) then
        return 0;
    end;

    local v42 = 1;

    for i = 1, #v41.difficulties - 1 do
        if not u1.Cleared(p38, v40, i) then
            break;
        end;

        v42 = i + 1;
        local _ = i;
    end;

    return v42;
end;

function u1.Week(p43: number?) -- Line: 358
    -- upvalues: EventSchedule (copy)
    return EventSchedule.Week(p43);
end;

function u1.WeekEndsAt(p44: number) -- Line: 362
    -- upvalues: EventSchedule (copy)
    return EventSchedule.WeekEndsAt(p44);
end;

function u1.Boss(p45: number, p46: number?) -- Line: 367
    -- upvalues: u1 (copy)
    local v47 = u1.World(p46 or 1) or u1.WORLDS[1];

    return v47.bosses[p45 % #v47.bosses + 1];
end;

function u1.Featured(p48: number) -- Line: 372
    -- upvalues: RiftBlessings (copy)
    return RiftBlessings.FAMILIES[p48 % #RiftBlessings.FAMILIES + 1].key;
end;

return u1;