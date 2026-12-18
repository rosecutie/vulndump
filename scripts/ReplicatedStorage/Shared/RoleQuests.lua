-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX_LEVEL = 10,
    MAX_QUESTS = 10,
    QUEST_COSTS = table.freeze({ 0, 3000, 15000, 42000, 90000, 165000, 273000, 420000, 612000, 855000 }),
    PASSIVE_CHANCES = table.freeze({ 0.5, 1, 1.5, 2, 3 }),
    SIT_SKIN_SHEET = "player_sit_skins.png",
    SLEEP_SKIN_SHEET = "player_head_sleep.png",
    MAC_N_CHEESE_STAR = 4612
};

local function itemReward(p2: number, p3: string, p4: number?) -- Line: 44
    return {
        kind = "item",
        itemId = p2,
        amount = p4 or 1,
        label = p3
    };
end;

local function passiveReward(p5: number, p6: number, p7: string) -- Line: 48
    return {
        kind = "passive",
        itemId = p5,
        tier = p6,
        label = p7
    };
end;

local function dropReward(p8: number, p9: string) -- Line: 52
    return {
        kind = "drop",
        itemId = p8,
        label = p9
    };
end;

local function craftReward(p10: number, p11: string) -- Line: 56
    return {
        kind = "craft",
        itemId = p10,
        label = p11
    };
end;

local function cookReward(p12: number, p13: string) -- Line: 60
    return {
        kind = "cook",
        itemId = p12,
        label = p13
    };
end;

local function cosmeticReward(p14: number, p15: string) -- Line: 64
    return {
        kind = "cosmetic",
        itemId = p14,
        label = p15
    };
end;

local u16 = {
    {
        enumId = 0,
        key = "farmer",
        name = "Farmer",
        shortName = "Farmer",
        icon = 7064,
        flagImage = "gui_rol_1.png",
        skinSheet = "player_head_skin1.png",
        xpFactor = 1300,
        pointFactor = 270,
        questCount = 7,
        dayName = "Farming Day",
        weekSlot = 4,
        passiveName = "Green Thumb",
        passiveDesc = "chance of 1-5 bonus Gems when harvesting trees",
        sitCell = Vector2.new(0, 0),
        sleepCell = Vector2.new(0, 0),
        milestones = {
            { {
                    kind = "item",
                    itemId = 6898,
                    amount = 1,
                    label = "Munchin\' Straw"
                } },
            { {
                    kind = "passive",
                    itemId = 7064,
                    tier = 1,
                    label = "Green Thumb: 0.5% chance of bonus Gems when harvesting trees"
                } },
            { {
                    kind = "drop",
                    itemId = 6956,
                    label = "Bonus drop unlock: Beat-root Block from harvesting trees"
                } },
            { {
                    kind = "drop",
                    itemId = 7156,
                    label = "Bonus drop unlock: Fallen Pillar from harvesting trees"
                }, {
                    kind = "passive",
                    itemId = 7064,
                    tier = 2,
                    label = "Green Thumb (Level 2): chance increases to 1%"
                } },
            { {
                    kind = "drop",
                    itemId = 6960,
                    label = "Bonus drop unlock: Carrot Block from harvesting trees"
                } },
            { {
                    kind = "passive",
                    itemId = 7064,
                    tier = 3,
                    label = "Green Thumb (Level 3): chance increases to 1.5%"
                } },
            { {
                    kind = "drop",
                    itemId = 6962,
                    label = "Bonus drop unlock: Broccoli Mini-Tree from harvesting trees"
                } },
            { {
                    kind = "drop",
                    itemId = 6964,
                    label = "Bonus drop unlock: Strawberry Block from harvesting trees"
                }, {
                    kind = "passive",
                    itemId = 7064,
                    tier = 4,
                    label = "Green Thumb (Level 4): chance increases to 2%"
                } },
            { {
                    kind = "item",
                    itemId = 6966,
                    amount = 1,
                    label = "Riding Bull"
                } },
            { {
                    kind = "drop",
                    itemId = 6968,
                    label = "Bonus drop unlock: Saffron Crocus Flower from harvesting trees"
                }, {
                    kind = "passive",
                    itemId = 7064,
                    tier = 5,
                    label = "Green Thumb (Level 5): chance increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 7064,
                    label = "Unique Farmer\'s Flag and Skin"
                } }
        }
    },
    {
        enumId = 1,
        key = "builder",
        name = "Builder",
        shortName = "Builder",
        icon = 7070,
        flagImage = "gui_rol_3.png",
        skinSheet = "player_head_skin3.png",
        xpFactor = 1500,
        pointFactor = 230,
        questCount = 5,
        dayName = "Builder Day",
        weekSlot = 1,
        passiveName = "Frugal Framework",
        passiveDesc = "chance of dropping double blocks when breaking blocks",
        sitCell = Vector2.new(2, 0),
        sleepCell = Vector2.new(2, 0),
        milestones = {
            { {
                    kind = "item",
                    itemId = 6896,
                    amount = 1,
                    label = "Yellow Hardhat"
                } },
            { {
                    kind = "passive",
                    itemId = 7070,
                    tier = 1,
                    label = "Frugal Framework: 0.5% chance of double block drops"
                } },
            { {
                    kind = "item",
                    itemId = 4994,
                    amount = 1,
                    label = "Builder\'s Lock"
                } },
            { {
                    kind = "craft",
                    itemId = 7150,
                    label = "Craft Stone Gargoyle Wings"
                }, {
                    kind = "passive",
                    itemId = 7070,
                    tier = 2,
                    label = "Frugal Framework (Level 2): chance increases to 1%"
                } },
            { {
                    kind = "craft",
                    itemId = 6934,
                    label = "Craft Anomalizing Elegant Trowel"
                }, {
                    kind = "craft",
                    itemId = 6936,
                    label = "Craft Anomalizing Elegant Cultivator"
                }, {
                    kind = "craft",
                    itemId = 6930,
                    label = "Craft Anomalizing Elegant Bone Saw"
                }, {
                    kind = "craft",
                    itemId = 6944,
                    label = "Craft Anomalizing Elegant Scanner"
                } },
            { {
                    kind = "passive",
                    itemId = 7070,
                    tier = 3,
                    label = "Frugal Framework (Level 3): chance increases to 1.5%"
                } },
            { {
                    kind = "craft",
                    itemId = 6928,
                    label = "Craft Anomalizing Elegant Scythe"
                }, {
                    kind = "craft",
                    itemId = 6932,
                    label = "Craft Elegant Anomarod"
                }, {
                    kind = "craft",
                    itemId = 6926,
                    label = "Craft Anomalizing Elegant Hammer"
                }, {
                    kind = "craft",
                    itemId = 7312,
                    label = "Craft Anomalizing Elegant Rolling Pin"
                } },
            { {
                    kind = "craft",
                    itemId = 6950,
                    label = "Craft Heart of Gaia"
                }, {
                    kind = "passive",
                    itemId = 7070,
                    tier = 4,
                    label = "Frugal Framework (Level 4): chance increases to 2%"
                } },
            { {
                    kind = "craft",
                    itemId = 6952,
                    label = "Craft Tesseract Manipulator"
                } },
            { {
                    kind = "craft",
                    itemId = 6954,
                    label = "Craft Techno-Organic Engine"
                }, {
                    kind = "passive",
                    itemId = 7070,
                    tier = 5,
                    label = "Frugal Framework (Level 5): chance increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 7070,
                    label = "Unique Builder\'s Flag and Skin"
                } }
        }
    },
    {
        enumId = 2,
        key = "surgeon",
        name = "Surgeon",
        shortName = "Surgeon",
        icon = 7068,
        flagImage = "gui_rol_2.png",
        skinSheet = "player_head_skin2.png",
        xpFactor = 1300,
        pointFactor = 270,
        questCount = 6,
        dayName = "Surgery Day",
        weekSlot = 6,
        passiveName = "Steady Hands",
        passiveDesc = "reduced slip chance when using surgery tools",
        sitCell = Vector2.new(1, 0),
        sleepCell = Vector2.new(1, 0),
        milestones = {
            { {
                    kind = "item",
                    itemId = 6900,
                    amount = 1,
                    label = "EMT Jumpsuit"
                } },
            { {
                    kind = "passive",
                    itemId = 7068,
                    tier = 1,
                    label = "Steady Hands: 0.5% reduced slip chance in surgery"
                } },
            { {
                    kind = "drop",
                    itemId = 6970,
                    label = "Bonus drop unlock: Bio-Waste from successful surgeries"
                } },
            { {
                    kind = "drop",
                    itemId = 7154,
                    label = "Bonus drop unlock: Tiled Hospital Wall from successful surgeries"
                }, {
                    kind = "passive",
                    itemId = 7068,
                    tier = 2,
                    label = "Steady Hands (Level 2): reduction increases to 1%"
                } },
            { {
                    kind = "drop",
                    itemId = 6972,
                    label = "Bonus drop unlock: Toffee Block from successful surgeries"
                } },
            { {
                    kind = "drop",
                    itemId = 6976,
                    label = "Bonus drop unlock: Electrical Power Cube from successful surgeries"
                }, {
                    kind = "passive",
                    itemId = 7068,
                    tier = 3,
                    label = "Steady Hands (Level 3): reduction increases to 1.5%"
                } },
            { {
                    kind = "drop",
                    itemId = 6978,
                    label = "Bonus drop unlock: Operating Theater Lamp from successful surgeries"
                } },
            { {
                    kind = "passive",
                    itemId = 7068,
                    tier = 4,
                    label = "Steady Hands (Level 4): reduction increases to 2%"
                } },
            { {
                    kind = "drop",
                    itemId = 6980,
                    label = "Bonus drop unlock: Tiled Staircase from successful surgeries"
                } },
            { {
                    kind = "drop",
                    itemId = 6984,
                    label = "Bonus drop unlock: Slip \'n\' Slide Slime Floor from successful surgeries"
                }, {
                    kind = "item",
                    itemId = 6982,
                    amount = 1,
                    label = "Wheelchair Speedster"
                }, {
                    kind = "passive",
                    itemId = 7068,
                    tier = 5,
                    label = "Steady Hands (Level 5): reduction increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 7068,
                    label = "Unique Surgeon\'s Flag and Skin"
                } }
        }
    },
    {
        enumId = 3,
        key = "fisher",
        name = "Fisher",
        shortName = "Fisher",
        icon = 7072,
        flagImage = "gui_rol_4.png",
        skinSheet = "player_head_skin4.png",
        xpFactor = 1300,
        pointFactor = 270,
        questCount = 3,
        dayName = "Fishing Day",
        weekSlot = 5,
        passiveName = "Angler\'s Almanac",
        passiveDesc = "chance to increase catch weight when fishing",
        sitCell = Vector2.new(3, 0),
        sleepCell = Vector2.new(3, 0),
        milestones = {
            { {
                    kind = "item",
                    itemId = 6902,
                    amount = 1,
                    label = "Fishing Wader Boots"
                } },
            { {
                    kind = "passive",
                    itemId = 7072,
                    tier = 1,
                    label = "Angler\'s Almanac: 0.5% chance for bonus catch weight"
                } },
            { {
                    kind = "drop",
                    itemId = 6986,
                    label = "Bonus drop unlock: Aquamarine Stone from fishing"
                } },
            { {
                    kind = "drop",
                    itemId = 6988,
                    label = "Bonus drop unlock: Primordial Ooze from fishing"
                }, {
                    kind = "passive",
                    itemId = 7072,
                    tier = 2,
                    label = "Angler\'s Almanac (Level 2): chance increases to 1%"
                } },
            { {
                    kind = "drop",
                    itemId = 6992,
                    label = "Bonus drop unlock: Sea Sponge from fishing"
                } },
            { {
                    kind = "drop",
                    itemId = 7158,
                    label = "Bonus drop unlock: Oil Slick from fishing"
                }, {
                    kind = "passive",
                    itemId = 7072,
                    tier = 3,
                    label = "Angler\'s Almanac (Level 3): chance increases to 1.5%"
                } },
            { {
                    kind = "drop",
                    itemId = 6994,
                    label = "Bonus drop unlock: Naval Mine from fishing"
                } },
            { {
                    kind = "item",
                    itemId = 6996,
                    amount = 1,
                    label = "Fishing Dinghy"
                }, {
                    kind = "passive",
                    itemId = 7072,
                    tier = 4,
                    label = "Angler\'s Almanac (Level 4): chance increases to 2%"
                } },
            { {
                    kind = "drop",
                    itemId = 6998,
                    label = "Bonus drop unlock: Mint from fishing"
                } },
            { {
                    kind = "drop",
                    itemId = 7002,
                    label = "Bonus drop unlock: Quantum Starfish from fishing"
                }, {
                    kind = "passive",
                    itemId = 7072,
                    tier = 5,
                    label = "Angler\'s Almanac (Level 5): chance increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 7072,
                    label = "Unique Fisher\'s Flag and Skin"
                } }
        }
    },
    {
        enumId = 4,
        key = "chef",
        name = "Chef",
        shortName = "Chef",
        icon = 7076,
        flagImage = "gui_rol_6.png",
        skinSheet = "player_head_skin6.png",
        xpFactor = 1500,
        pointFactor = 230,
        questCount = 3,
        dayName = "Cooking Day",
        weekSlot = 3,
        passiveName = "Tuned Taste",
        passiveDesc = "chance of double Mac n\' Cheese Stars from cooking",
        sitCell = Vector2.new(1, 1),
        sleepCell = Vector2.new(1, 1),
        milestones = {
            { {
                    kind = "item",
                    itemId = 7020,
                    amount = 1,
                    label = "Cupcake Apron"
                } },
            { {
                    kind = "passive",
                    itemId = 7076,
                    tier = 1,
                    label = "Tuned Taste: 0.5% chance of double Mac n\' Cheese Stars"
                } },
            { {
                    kind = "cook",
                    itemId = 6906,
                    label = "Cook Composer\'s Cookie"
                } },
            { {
                    kind = "cook",
                    itemId = 6908,
                    label = "Cook Glutton\'s Gazpacho"
                }, {
                    kind = "passive",
                    itemId = 7076,
                    tier = 2,
                    label = "Tuned Taste (Level 2): chance increases to 1%"
                } },
            { {
                    kind = "craft",
                    itemId = 6918,
                    label = "Craft Delicate Potion"
                }, {
                    kind = "craft",
                    itemId = 6920,
                    label = "Craft Pristine Potion"
                } },
            { {
                    kind = "cook",
                    itemId = 6910,
                    label = "Cook Growlectables"
                }, {
                    kind = "passive",
                    itemId = 7076,
                    tier = 3,
                    label = "Tuned Taste (Level 3): chance increases to 1.5%"
                } },
            { {
                    kind = "craft",
                    itemId = 6922,
                    label = "Craft Elegant Potion"
                }, {
                    kind = "craft",
                    itemId = 6924,
                    label = "Craft Exquisite Potion"
                }, {
                    kind = "craft",
                    itemId = 7152,
                    label = "Craft Plasma Hair"
                } },
            { {
                    kind = "cook",
                    itemId = 6912,
                    label = "Cook Skill Spice"
                }, {
                    kind = "passive",
                    itemId = 7076,
                    tier = 4,
                    label = "Tuned Taste (Level 4): chance increases to 2%"
                } },
            { {
                    kind = "cook",
                    itemId = 6914,
                    label = "Cook Gemonade"
                } },
            { {
                    kind = "cook",
                    itemId = 6916,
                    label = "Cook Flashback Flan"
                }, {
                    kind = "passive",
                    itemId = 7076,
                    tier = 5,
                    label = "Tuned Taste (Level 5): chance increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 7076,
                    label = "Unique Chef\'s Flag and Skin"
                } }
        }
    },
    {
        enumId = 5,
        key = "startopian",
        name = "Star Captain",
        shortName = "Captain",
        icon = 2204,
        flagImage = "gui_rol_5.png",
        skinSheet = "player_head_skin5.png",
        xpFactor = 1300,
        pointFactor = 270,
        questCount = 4,
        dayName = "Geiger Day",
        weekSlot = 2,
        passiveName = "Echo of Geiger",
        passiveDesc = "chance of receiving a double prize from Geiger Hunt",
        sitCell = Vector2.new(0, 1),
        sleepCell = Vector2.new(0, 1),
        milestones = {
            { {
                    kind = "item",
                    itemId = 12502,
                    amount = 1,
                    label = "Nerd Hair"
                } },
            { {
                    kind = "passive",
                    itemId = 2204,
                    tier = 1,
                    label = "Echo of Geiger: 0.5% chance of double Geiger Hunt prize"
                } },
            { {
                    kind = "drop",
                    itemId = 262,
                    label = "Bonus drop unlock: Crystal Block from Geiger Hunt"
                } },
            { {
                    kind = "drop",
                    itemId = 3306,
                    label = "Bonus drop unlock: D Battery from Geiger Hunt"
                }, {
                    kind = "passive",
                    itemId = 2204,
                    tier = 2,
                    label = "Echo of Geiger (Level 2): chance increases to 1%"
                } },
            { {
                    kind = "item",
                    itemId = 2204,
                    amount = 1,
                    label = "Geiger Counter"
                } },
            { {
                    kind = "drop",
                    itemId = 4658,
                    label = "Bonus drop unlock: Uranium Block from Geiger Hunt"
                }, {
                    kind = "passive",
                    itemId = 2204,
                    tier = 3,
                    label = "Echo of Geiger (Level 3): chance increases to 1.5%"
                } },
            { {
                    kind = "item",
                    itemId = 13930,
                    amount = 1,
                    label = "Cosmic Force"
                } },
            { {
                    kind = "item",
                    itemId = 10084,
                    amount = 1,
                    label = "Anime Male Hair"
                }, {
                    kind = "item",
                    itemId = 10086,
                    amount = 1,
                    label = "Anime Female Hair"
                }, {
                    kind = "passive",
                    itemId = 2204,
                    tier = 4,
                    label = "Echo of Geiger (Level 4): chance increases to 2%"
                } },
            { {
                    kind = "drop",
                    itemId = 3240,
                    label = "Bonus drop unlock: Hot Chocolate from Geiger Hunt"
                } },
            { {
                    kind = "item",
                    itemId = 4654,
                    amount = 1,
                    label = "Geiger Charger"
                }, {
                    kind = "passive",
                    itemId = 2204,
                    tier = 5,
                    label = "Echo of Geiger (Level 5): chance increases to 3%"
                }, {
                    kind = "cosmetic",
                    itemId = 2204,
                    label = "Unique Star Captain\'s Flag and Skin"
                } }
        }
    }
};
u1.LIST = u16;
u1.ORDER = {};
u1.BY_KEY = {};
u1.BY_ENUM = {};
local u17 = {
    craft = {},
    cook = {}
};

for _, v in ipairs(u16) do
    table.insert(u1.ORDER, v.key);
    u1.BY_KEY[v.key] = v;
    u1.BY_ENUM[v.enumId] = v;
    local v18 = v;

    for i, v2 in pairs(v.milestones) do
        local v19 = i;

        for _, v3 in ipairs(v2) do
            if (v3.kind == "craft" or v3.kind == "cook") and v3.itemId then
                u17[v3.kind][v3.itemId] = {
                    role = v18.key,
                    roleName = v18.name,
                    level = v19
                };
            end;
        end;
    end;
end;

function u1.LevelNeed(p20: table, p21: number) -- Line: 369
    return p20.xpFactor * (p21 + 1) ^ 2;
end;

function u1.QuestPoints(p22: table, p23: number) -- Line: 373
    -- upvalues: u1 (copy)
    return u1.MAX_LEVEL <= p23 and 0 or p22.pointFactor * (p23 + 1);
end;

function u1.BonusChanceFromClaimed(p24: table, p25: table) -- Line: 378
    -- upvalues: u1 (copy)
    local v26 = 0;

    for i, v in pairs(p24.milestones) do
        if p25[tostring(i)] then
            for _, v2 in ipairs(v) do
                if v2.kind == "passive" and (v2.tier and v26 < v2.tier) then
                    v26 = v2.tier;
                end;
            end;
        end;
    end;

    return v26 <= 0 and 0 or (u1.PASSIVE_CHANCES[math.min(v26, #u1.PASSIVE_CHANCES)] or 0);
end;

function u1.DropPoolFromClaimed(p27: table, p28: table) -- Line: 393
    -- upvalues: u1 (copy)
    local v29 = {};

    for i = 1, u1.MAX_LEVEL do
        local v30;

        if p28[tostring(i)] and p27.milestones[i] then
            v30 = i;

            for _, v in ipairs(p27.milestones[i]) do
                if v.kind == "drop" and v.itemId then
                    table.insert(v29, v.itemId);
                end;
            end;
        else
            v30 = i;
        end;
    end;

    return v29;
end;

function u1.UnlockRequirement(p31: string, p32: number) -- Line: 407
    -- upvalues: u17 (copy)
    local v33 = u17[p31];

    if v33 then
        return v33[p32];
    end;

    return nil;
end;

function u1.ParseMastered(p34) -- Line: 412
    -- upvalues: u1 (copy)
    local v35 = {};

    if typeof(p34) ~= "string" or p34 == "" then
        return v35;
    end;

    for i in string.gmatch(p34, "%d+") do
        local v36 = tonumber(i);

        if v36 and u1.BY_ENUM[v36] then
            v35[v36] = true;
        end;
    end;

    return v35;
end;

function u1.FormatMastered(p37: table) -- Line: 424
    -- upvalues: u16 (copy), u1 (copy)
    local v38 = {};

    for _, v in ipairs(u16) do
        local v39 = p37[v.key];

        if v39 and v39.lvl >= u1.MAX_LEVEL then
            local v40 = tostring(v.enumId);
            table.insert(v38, v40);
        end;
    end;

    return table.concat(v38, ",");
end;

return u1;