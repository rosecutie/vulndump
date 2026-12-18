-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTR = "RookiePath",
    ATTRIBUTE = "RookiePath",
    WAITING_ATTR = "RookieWaiting",
    WAITING_ATTRIBUTE = "RookieWaiting",
    DAY_SECONDS = 86400,
    TOTAL_DAYS = 7,
    TOTAL_MISSIONS = 14,
    CAPSTONE_KEY = "d7_m2",
    CAPSTONE_GOAL = 10,
    CAPSTONE_PET_ID = 5156,
    CAPSTONE_REQUIRES_DAY7 = false,
    ICONS = table.freeze({
        GEMS = 112,
        WORLD_LOCK = 242,
        LUNARIUM = 9508,
        XP = 1488,
        PHOENIX = 5156,
        EGGS_BENEDICT = 1474,
        TRAIN_E = 8558
    }),
    SURGERY_TOOL_IDS = table.freeze({ 1258, 1260, 1262, 1264, 1266, 1268, 1270, 4308, 4310, 4312, 4314, 4316, 4318 })
};
local table_freeze_ret = table.freeze({});

local function freezeItem(p2: number, p3: number, p4: boolean?) -- Line: 106
    return table.freeze({
        id = p2,
        count = p3,
        bound = p4 and true or nil
    });
end;

local function freezeReward(p5: table) -- Line: 111
    return table.freeze(p5);
end;

u1.DAYS = table.freeze({
    table.freeze({
        day = 1,
        title = "Free Delve",
        theme = "Free Delve",
        summary = "Enter free Abyssal Delve runs and crack open your first Dungeon Chest."
    }),
    table.freeze({
        day = 2,
        title = "Natural Farming",
        theme = "Natural Farming",
        summary = "Grow and harvest unsprayed Pepper Trees and climb to Delve Level 2."
    }),
    table.freeze({
        day = 3,
        title = "Cooking & Kitchen",
        theme = "Cooking & Kitchen",
        summary = "Bake your first oven dish and complete a Daily Town Order."
    }),
    table.freeze({
        day = 4,
        title = "Fishing & Trials",
        theme = "Fishing & Trials",
        summary = "Build a pond to catch 5 fish and win a Pet Battle or Trial."
    }),
    table.freeze({
        day = 5,
        title = "Ghost Hunting",
        theme = "Ghost Hunting",
        summary = "Hunt 5 ghosts with Spectral Goggles and push deeper into Delve."
    }),
    table.freeze({
        day = 6,
        title = "Surgery & Orders",
        theme = "Surgery & Orders",
        summary = "Operate on your Train-E practice bot and complete 3 Daily Town Orders."
    }),
    table.freeze({
        day = 7,
        title = "Rookie Graduation",
        theme = "Rookie Graduation",
        summary = "Open 3 Dungeon Chests and claim your 4-Star Dragon of Phoenix!"
    })
});
local v6 = {};
local v7 = {
    key = "d1_m1",
    day = 1,
    slot = 1,
    kind = "dungeon_run",
    goal = 1,
    title = "Clear 1 Abyssal Delve Run",
    hint = "Complete any free Glimmer or Chill I run solo or in a party.",
    goAction = "delve",
    goLabel = "Open Dungeons"
};
local v8 = {
    gems = 10000,
    xp = 1500,
    items = table.freeze({ table.freeze({
            id = 242,
            count = 1,
            bound = nil
        }), freezeItem(14736, 1, true) })
};
v7.rewards = table.freeze(v8);
local table_freeze_ret2 = table.freeze(v7);
local v9 = {
    key = "d1_m2",
    day = 1,
    slot = 2,
    kind = "dungeon_chest",
    goal = 1,
    title = "Open 1 Dungeon Chest",
    hint = "Tap your Bronze Chest from hotbar or double-tap it in Backpack.",
    goAction = "inventory",
    goLabel = "Open Backpack",
    kitTag = "Day 2 Kit",
    kitSummary = "15x Pepper Tree Seed (plant for Day 2 Natural Farming)"
};
local v10 = {
    gems = 8000,
    lunarium = 120,
    items = table.freeze({ freezeItem(4585, 15) })
};
v9.rewards = table.freeze(v10);
local table_freeze_ret3 = table.freeze(v9);
local v11 = {
    key = "d2_m1",
    day = 2,
    slot = 1,
    kind = "natural_harvest",
    goal = 15,
    title = "Naturally Harvest 15 Ripe Trees",
    hint = "Harvest 15 unsprayed ripe trees. Plant your Day 1 Pepper Tree Seeds!",
    goAction = "home",
    goLabel = "How to Harvest",
    kitTag = "Day 3 Kit",
    kitIcon = 1474,
    kitLabel = "2x Eggs Ben. Kit",
    kitSummary = "1x Home Oven + 2x Eggs Benedict sets (2x Dough, 2x Egg, 2x Bacon, 2x Milk, 2x Salt)",
    guideSteps = table.freeze({ "1. Plant Pepper Tree Seeds from Day 1 in your world.", "2. Let them ripen naturally without using Grow Sprays.", "3. Punch 15 ripe trees to harvest them." })
};
local v12 = {
    gems = 10000,
    xp = 1500,
    items = table.freeze({
        table.freeze({
            id = 242,
            count = 2,
            bound = nil
        }),
        table.freeze({
            id = 4618,
            count = 1,
            bound = true
        }),
        table.freeze({
            id = 956,
            count = 2,
            bound = nil
        }),
        table.freeze({
            id = 874,
            count = 2,
            bound = nil
        }),
        table.freeze({
            id = 4586,
            count = 2,
            bound = nil
        }),
        table.freeze({
            id = 868,
            count = 2,
            bound = nil
        }),
        freezeItem(4568, 2)
    })
};
v11.rewards = table.freeze(v12);
local table_freeze_ret4 = table.freeze(v11);
local v13 = {
    key = "d2_m2",
    day = 2,
    slot = 2,
    kind = "delve_level",
    goal = 2,
    title = "Reach Delve Level 2",
    hint = "Earn Delve XP from free Abyssal Delve runs or Bounties.",
    goAction = "delve",
    goLabel = "Open Dungeons",
    rewards = table.freeze({
        gems = 10000,
        lunarium = 120,
        xp = 2500,
        items = table_freeze_ret
    })
};
local table_freeze_ret5 = table.freeze(v13);
local v14 = {
    key = "d3_m1",
    day = 3,
    slot = 1,
    kind = "cook_dish",
    goal = 1,
    title = "Cook 1 Dish in an Oven",
    hint = "Place your Home Oven, add Dough + Egg + Bacon + Milk + Salt, or cook in Pip\'s Diner.",
    goAction = "home",
    goLabel = "How to Cook",
    kitTag = "Day 4 Kit",
    kitSummary = "2x Water Bucket + 8x Wiggly Worm (pond and bait for Day 4 Fishing)",
    guideSteps = table.freeze({ "1. Place your Home Oven and tap it to set Low heat.", "2. Add Dough + Egg at 0s, Bacon at 10s, Milk at 26s, plus 1 Salt.", "3. Punch the oven at 60s to finish Eggs Benedict!" })
};
local v15 = {
    gems = 10000,
    xp = 1500,
    items = table.freeze({ table.freeze({
            id = 242,
            count = 2,
            bound = nil
        }), table.freeze({
            id = 822,
            count = 2,
            bound = nil
        }), freezeItem(2914, 8) })
};
v14.rewards = table.freeze(v15);
local table_freeze_ret6 = table.freeze(v14);
local v16 = {
    key = "d3_m2",
    day = 3,
    slot = 2,
    kind = "town_order",
    goal = 1,
    title = "Complete 1 Daily Town Order",
    hint = "Fulfill 1 Town Order from the daily board for steady gems and XP.",
    goAction = "orders",
    goLabel = "Town Orders",
    rewards = table.freeze({
        gems = 8000,
        lunarium = 120,
        xp = 2500,
        items = table_freeze_ret
    })
};
local table_freeze_ret7 = table.freeze(v16);
local v17 = {
    key = "d4_m1",
    day = 4,
    slot = 1,
    kind = "fish_catch",
    goal = 5,
    title = "Catch 5 Fish",
    hint = "Place Water Buckets to make a pond, equip Wiggly Worms, and cast!",
    goAction = "home",
    goLabel = "How to Fish",
    kitTag = "Day 5 Kit",
    kitIcon = 3716,
    kitLabel = "Ghost Kit",
    kitSummary = "Ghost Kit: 1x Spectral Goggles + 1x Neutron Gun + 1x Neutron Pack + 8x Ghost Jar (Day 5 Ghost Hunting)",
    guideSteps = table.freeze({ "1. Place Water Buckets inside a small basin to form a pond.", "2. Select Wiggly Worms in your hotbar and tap the water to cast.", "3. Tap again when the bobber splashes to reel in 5 fish." })
};
local v18 = {
    gems = 10000,
    xp = 1500,
    items = table.freeze({
        table.freeze({
            id = 242,
            count = 2,
            bound = nil
        }),
        table.freeze({
            id = 3710,
            count = 1,
            bound = true
        }),
        table.freeze({
            id = 3716,
            count = 1,
            bound = true
        }),
        table.freeze({
            id = 3714,
            count = 1,
            bound = true
        }),
        freezeItem(3720, 8)
    })
};
v17.rewards = table.freeze(v18);
local table_freeze_ret8 = table.freeze(v17);
local v19 = {
    key = "d4_m2",
    day = 4,
    slot = 2,
    kind = "pet_win",
    goal = 1,
    title = "Win 1 Pet Battle or Trial",
    hint = "Win any Pet Battle or Trial using your Battle Leash team.",
    goAction = "pets",
    goLabel = "Open Trials"
};
local v20 = {
    gems = 8000,
    lunarium = 120,
    items = table.freeze({ freezeItem(17010, 5, true) })
};
v19.rewards = table.freeze(v20);
local table_freeze_ret9 = table.freeze(v19);
local v21 = {
    key = "d5_m1",
    day = 5,
    slot = 1,
    kind = "ghost_catch",
    goal = 5,
    title = "Catch 5 Ghosts",
    hint = "Place a Ghost Jar (or use Gloom Manor jar pads) and beam Ghosts into it with your Neutron Gun + Pack.",
    goAction = "gloom",
    goLabel = "Go to Gloom Manor",
    kitTag = "Day 6 Kit",
    kitIcon = 8558,
    kitLabel = "Surgery Kit",
    kitSummary = "Starter Surgery Kit: 2x Train-E + 3x of all 13 Surgical Tools (Sponge, Scalpel, Anesthetic, Antiseptic, Antibiotics, Splint, Stitches, Pins, Transfusion, Defibrillator, Clamp, Ultrasound, Lab Kit)",
    guideSteps = table.freeze({ "1. Equip Spectral Goggles, Neutron Gun, and Neutron Pack from Day 4.", "2. Visit GLOOMMANOR (or place a Ghost Jar in any haunted world).", "3. Hold punch to beam Ghosts into a jar or jar pad 5 times." })
};
local v23 = {
    gems = 12000,
    xp = 1500,
    items = (function() -- Line: 119, Name: buildSurgeryKitItems
        -- upvalues: freezeItem (copy), u1 (copy)
        local v22 = { table.freeze({
                id = 242,
                count = 2,
                bound = nil
            }), freezeItem(8558, 2, true) };

        for _, v in ipairs(u1.SURGERY_TOOL_IDS) do
            table.insert(v22, freezeItem(v, 3, true));
        end;

        return table.freeze(v22);
    end)()
};
v21.rewards = table.freeze(v23);
local table_freeze_ret10 = table.freeze(v21);
local v24 = {
    key = "d5_m2",
    day = 5,
    slot = 2,
    kind = "dungeon_room",
    goal = 3,
    title = "Clear 3 Delve Rooms",
    hint = "Clear any 3 combat or event rooms inside Abyssal Delve.",
    goAction = "delve",
    goLabel = "Open Dungeons"
};
local v25 = {
    gems = 10000,
    lunarium = 140,
    items = table.freeze({ freezeItem(14740, 1, true) })
};
v24.rewards = table.freeze(v25);
local table_freeze_ret11 = table.freeze(v24);
local v26 = {
    key = "d6_m1",
    day = 6,
    slot = 1,
    kind = "surgery_ok",
    goal = 1,
    title = "Complete 1 Surgery",
    hint = "Place your Train-E practice bot and wrench it to operate!",
    goAction = "home",
    goLabel = "How to Operate",
    guideSteps = table.freeze({ "1. Place your Train-E practice bot from Day 5.", "2. Wrench Train-E to begin a practice operation.", "3. Match the status prompts with your Surgical Tools." })
};
local v27 = {
    gems = 12000,
    xp = 3500,
    items = table.freeze({ freezeItem(242, 2) })
};
v26.rewards = table.freeze(v27);
local table_freeze_ret12 = table.freeze(v26);
local v28 = {
    key = "d6_m2",
    day = 6,
    slot = 2,
    kind = "town_order",
    goal = 3,
    title = "Complete 3 Daily Town Orders",
    hint = "Complete 3 Town Orders total across any days.",
    goAction = "orders",
    goLabel = "Town Orders"
};
local v29 = {
    gems = 10000,
    lunarium = 140,
    items = table.freeze({ freezeItem(5667, 15) })
};
v28.rewards = table.freeze(v29);
local table_freeze_ret13 = table.freeze(v28);
local v30 = {
    key = "d7_m1",
    day = 7,
    slot = 1,
    kind = "dungeon_chest",
    goal = 3,
    title = "Open 3 Dungeon Chests Total",
    hint = "Open any 3 Bronze, Silver, Gold, Emerald, Ruby, or Sapphire chests (retroactive).",
    goAction = "inventory",
    goLabel = "Open Backpack"
};
local v31 = {
    gems = 15000,
    xp = 1500,
    items = table.freeze({ table.freeze({
            id = 242,
            count = 3,
            bound = nil
        }), freezeItem(14744, 1, true) })
};
v30.rewards = table.freeze(v31);
local table_freeze_ret14 = table.freeze(v30);
local v32 = {
    key = "d7_m2",
    day = 7,
    slot = 2,
    kind = "missions_done",
    goal = 10,
    title = "Complete 10 Rookie Missions (Grand Capstone)",
    hint = "Complete any 10 Rookie Path missions to earn your 4-Star Fire Mender pet!",
    goAction = "home",
    goLabel = "View Open Days",
    capstone = true
};
local v33 = {
    gems = 20000,
    lunarium = 300,
    xp = 5000,
    petId = 5156,
    items = table.freeze({ table.freeze({
            id = 242,
            count = 4,
            bound = nil
        }), freezeItem(17280, 2, true) })
};
v32.rewards = table.freeze(v33);
v6[1], v6[2], v6[3], v6[4], v6[5], v6[6], v6[7], v6[8], v6[9], v6[10], v6[11], v6[12], v6[13], v6[14] = table_freeze_ret2, table_freeze_ret3, table_freeze_ret4, table_freeze_ret5, table_freeze_ret6, table_freeze_ret7, table_freeze_ret8, table_freeze_ret9, table_freeze_ret10, table_freeze_ret11, table_freeze_ret12, table_freeze_ret13, table_freeze_ret14, (function(p34: table) -- Line: 115, Name: freezeMission
    return table.freeze(p34);
end)(v32);
u1.MISSIONS = table.freeze(v6);
local u35 = {};
local v36 = {};
local v37 = {};
local u38 = {};

for _, v in ipairs(u1.MISSIONS) do
    u35[v.key] = v;
    local v39 = v36[v.day];

    if not v39 then
        v39 = {};
        v36[v.day] = v39;
    end;

    table.insert(v39, v);
    local v40 = v37[v.kind];

    if not v40 then
        v40 = {};
        v37[v.kind] = v40;
    end;

    table.insert(v40, v);

    if (u38[v.kind] or 0) < v.goal then
        u38[v.kind] = v.goal;
    end;
end;

local u41 = {};

for i, v in pairs(v36) do
    u41[i] = table.freeze(v);
end;

local u42 = {};

for i, v in pairs(v37) do
    u42[i] = table.freeze(v);
end;

local table_freeze_ret15 = table.freeze({});
u1.BY_KEY = table.freeze(u35);
u1.BY_DAY = table.freeze(u41);
u1.BY_KIND = table.freeze(u42);

function u1.Mission(p43: string) -- Line: 546
    -- upvalues: u35 (copy)
    if typeof(p43) == "string" then
        return u35[p43];
    end;

    return nil;
end;

function u1.DayMissions(p44: number) -- Line: 551
    -- upvalues: table_freeze_ret15 (copy), u41 (copy)
    if typeof(p44) == "number" then
        return u41[math.floor(p44)] or table_freeze_ret15;
    end;

    return table_freeze_ret15;
end;

function u1.DayInfo(p45: number) -- Line: 556
    -- upvalues: u1 (copy)
    if typeof(p45) == "number" then
        return u1.DAYS[math.floor(p45)];
    end;

    return nil;
end;

function u1.MaxGoalForKind(p46: string) -- Line: 561
    -- upvalues: u38 (copy)
    return u38[p46] or 0;
end;

function u1.Today(p47: number?) -- Line: 565
    -- upvalues: u1 (copy)
    return (p47 or os.time()) // u1.DAY_SECONDS;
end;

function u1.NextUnlockAt(p48: number?) -- Line: 569
    -- upvalues: u1 (copy)
    return (u1.Today(p48) + 1) * u1.DAY_SECONDS;
end;

function u1.DefaultState(p49: number?) -- Line: 573
    -- upvalues: u1 (copy)
    local v50 = {
        u = 1
    };
    local v51;

    if typeof(p49) == "number" and p49 == p49 then
        local math_floor_ret = math.floor(p49);
        v51 = math.max(0, math_floor_ret);
    else
        v51 = u1.Today();
    end;

    v50.ld = v51;
    v50.p = {};
    v50.c = {};

    return v50;
end;

function u1.Normalize(p52: any, p53: number?) -- Line: 582
    -- upvalues: u1 (copy), u42 (copy), u38 (copy), u35 (copy)
    local v54;

    if typeof(p53) == "number" and p53 == p53 then
        local math_floor_ret = math.floor(p53);
        v54 = math.max(0, math_floor_ret);
    else
        v54 = u1.Today();
    end;

    local v55 = {
        u = 1,
        ld = v54,
        p = {},
        c = {}
    };

    if typeof(p52) ~= "table" then
        return v55;
    end;

    local u = p52.u;

    if typeof(u) == "number" and u == u then
        local math_floor_ret = math.floor(u);
        v55.u = math.clamp(math_floor_ret, 1, u1.TOTAL_DAYS);
    end;

    local ld = p52.ld;

    if typeof(ld) == "number" and (ld == ld and ld >= 0) then
        v55.ld = math.floor(ld);
    end;

    if typeof(p52.p) == "table" then
        for i, v in pairs(p52.p) do
            if typeof(i) == "string" and (i ~= "missions_done" and (u42[i] ~= nil and (typeof(v) == "number" and (v == v and v > 0)))) then
                local v56 = u38[i] or math.floor(v);
                local p = v55.p;
                local math_floor_ret = math.floor(v);
                p[i] = math.min(v56, math_floor_ret);
            end;
        end;
    end;

    if typeof(p52.c) == "table" then
        for i, v in pairs(p52.c) do
            if typeof(i) == "string" and (v == true and u35[i] ~= nil) then
                v55.c[i] = true;
            end;
        end;
    end;

    return v55;
end;

function u1.Decode(u57) -- Line: 623
    -- upvalues: u1 (copy)
    if typeof(u57) ~= "string" or u57 == "" then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 625
        -- upvalues: u57 (copy)
        return game:GetService("HttpService"):JSONDecode(u57);
    end);

    if success and typeof(result) == "table" then
        return u1.Normalize(result);
    end;

    return nil;
end;

function u1.Encode(p58: table) -- Line: 632
    -- upvalues: u1 (copy)
    local v59 = u1.Normalize(p58, p58.ld);

    return game:GetService("HttpService"):JSONEncode({
        u = v59.u,
        ld = v59.ld,
        p = v59.p,
        c = v59.c
    });
end;

function u1.IsMissionUnlocked(p60: table, p61: table) -- Line: 642
    -- upvalues: u1 (copy)
    if p61.capstone then
        return not u1.CAPSTONE_REQUIRES_DAY7 and true or p60.u >= u1.TOTAL_DAYS;
    end;

    return p61.day <= p60.u;
end;

local function rawCounterProgress(p62: table, p63: table, p64: number?) -- Line: 652
    local v65 = p62.p[p63.kind] or 0;

    if p63.kind == "delve_level" then
        local v66;

        if typeof(p64) == "number" and p64 == p64 then
            local math_floor_ret = math.floor(p64);
            v66 = math.max(0, math_floor_ret);
        else
            v66 = 0;
        end;

        return math.max(v65, v66);
    end;

    local math_floor_ret = math.floor(v65);

    return math.max(0, math_floor_ret);
end;

function u1.NonCapstoneDone(p67: table, p68: number?) -- Line: 664
    -- upvalues: u1 (copy)
    local v69 = 0;

    for _, v in ipairs(u1.MISSIONS) do
        if not v.capstone then
            if p67.c[v.key] == true then
                v69 = v69 + 1;
            elseif v.day <= p67.u then
                local v70 = p67.p[v.kind] or 0;
                local v71;

                if v.kind == "delve_level" then
                    local v72;

                    if typeof(p68) == "number" and p68 == p68 then
                        local math_floor_ret = math.floor(p68);
                        v72 = math.max(0, math_floor_ret);
                    else
                        v72 = 0;
                    end;

                    v71 = math.max(v70, v72);
                else
                    local math_floor_ret = math.floor(v70);
                    v71 = math.max(0, math_floor_ret);
                end;

                if v.goal <= v71 then
                    v69 = v69 + 1;
                end;
            end;
        end;
    end;

    return v69;
end;

function u1.MissionProgress(p73: table, p74: table, p75: number?) -- Line: 677
    -- upvalues: u1 (copy)
    if p74.kind == "missions_done" then
        return u1.NonCapstoneDone(p73, p75);
    end;

    local v76 = p73.p[p74.kind] or 0;

    if p74.kind == "delve_level" then
        local v77;

        if typeof(p75) == "number" and p75 == p75 then
            local math_floor_ret = math.floor(p75);
            v77 = math.max(0, math_floor_ret);
        else
            v77 = 0;
        end;

        return math.max(v76, v77);
    end;

    local math_floor_ret = math.floor(v76);

    return math.max(0, math_floor_ret);
end;

function u1.IsClaimable(p78: table, p79: table, p80: number?) -- Line: 684
    -- upvalues: u1 (copy)
    if p78.c[p79.key] == true then
        return false;
    end;

    if u1.IsMissionUnlocked(p78, p79) then
        return u1.MissionProgress(p78, p79, p80) >= p79.goal;
    end;

    return false;
end;

function u1.ClaimedCount(p81: table?) -- Line: 690
    -- upvalues: u1 (copy)
    if not p81 then
        return 0;
    end;

    local v82 = 0;

    for _, v in ipairs(u1.MISSIONS) do
        if p81.c[v.key] == true then
            v82 = v82 + 1;
        end;
    end;

    return v82;
end;

function u1.WaitingCount(p83: table?, p84: number?) -- Line: 701
    -- upvalues: u1 (copy)
    if not p83 then
        return 0;
    end;

    local v85 = 0;

    for _, v in ipairs(u1.MISSIONS) do
        if u1.IsClaimable(p83, v, p84) then
            v85 = v85 + 1;
        end;
    end;

    return v85;
end;

function u1.Done(p86) -- Line: 714
    -- upvalues: u1 (copy)
    if typeof(p86) == "string" then
        local v87 = u1.Decode(p86);
        local v88;

        if v87 == nil then
            v88 = false;
        else
            v88 = u1.ClaimedCount(v87) >= u1.TOTAL_MISSIONS;
        end;

        return v88;
    end;

    if typeof(p86) ~= "table" then
        return false;
    end;

    if p86.done == true or p86.active == false then
        return true;
    end;

    if typeof(p86.claimedCount) == "number" then
        return p86.claimedCount >= u1.TOTAL_MISSIONS;
    end;

    if typeof(p86.c) == "table" then
        return u1.ClaimedCount(p86) >= u1.TOTAL_MISSIONS;
    end;

    return false;
end;

function u1.Comma(p89: number) -- Line: 730
    local math_abs_ret = math.abs(p89);
    local math_floor_ret = math.floor(math_abs_ret);
    local v90 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");

    if p89 < 0 then
        return "-" .. v90;
    end;

    return v90;
end;

return u1;