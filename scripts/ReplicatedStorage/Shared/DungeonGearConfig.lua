-- Decompiled with Potassium's decompiler.

local DungeonConfig = require(script.Parent.DungeonConfig);
local HatLevels = require(script.Parent.HatLevels);
local ItemAtlas = require(script.Parent.ItemAtlas);
local u1 = {
    SLOT_ORDER = table.freeze({ "head", "pants", "feet", "chest", "hand" }),
    ARMOR_SLOTS = table.freeze({ "head", "chest", "pants", "feet" }),
    SLOTS = {
        head = table.freeze({
            key = "head",
            label = "Head",
            shortLabel = "HEAD",
            partName = "Kepala",
            side = "left",
            order = 1,
            anchor = Vector2.new(0.35, 0.3),
            allowedCt = table.freeze({ 0, 4, 7 }),
            accent = Color3.fromRGB(116, 206, 255)
        }),
        pants = table.freeze({
            key = "pants",
            label = "Pants",
            shortLabel = "PANTS",
            partName = "Paha",
            side = "left",
            order = 2,
            anchor = Vector2.new(0.41, 0.69),
            allowedCt = table.freeze({ 2 }),
            accent = Color3.fromRGB(110, 212, 162)
        }),
        feet = table.freeze({
            key = "feet",
            label = "Feet",
            shortLabel = "FEET",
            partName = "Sepatu",
            side = "left",
            order = 3,
            anchor = Vector2.new(0.41, 0.76),
            allowedCt = table.freeze({ 3 }),
            accent = Color3.fromRGB(255, 198, 102)
        }),
        chest = table.freeze({
            key = "chest",
            label = "Chest",
            shortLabel = "CHEST",
            partName = "Baju / Dada",
            side = "right",
            order = 1,
            anchor = Vector2.new(0.57, 0.58),
            allowedCt = table.freeze({ 1 }),
            accent = Color3.fromRGB(94, 216, 152)
        }),
        hand = table.freeze({
            key = "hand",
            label = "Weapon",
            shortLabel = "WEAPON",
            partName = "Senjata",
            side = "right",
            order = 2,
            anchor = Vector2.new(0.67, 0.65),
            allowedCt = table.freeze({ 5 }),
            accent = Color3.fromRGB(192, 134, 255)
        })
    }
};

local function bonus(p2: number, p3: string, p4: table) -- Line: 117
    return table.freeze({
        pieces = p2,
        desc = p3,
        hp = p4.hp or 0,
        def = p4.def or 0,
        dmg = p4.dmg or 0,
        crit = p4.crit or 0,
        cdmg = p4.cdmg or 0,
        breakPct = p4.breakPct or 0,
        blockPct = p4.blockPct or 0,
        dashReduce = p4.dashReduce or 0
    });
end;

local u5 = {
    cinder_archon = table.freeze({
        key = "cinder_archon",
        name = "Cinder Archon",
        accent = Color3.fromRGB(255, 106, 40),
        bonuses = table.freeze({ bonus(2, "+6 ATK", {
                dmg = 6
            }), (bonus(4, "+80 HP, +15% CRIT DMG, +10% Break", {
                hp = 80,
                cdmg = 15,
                breakPct = 10
            })) })
    }),
    abyssal_warden = table.freeze({
        key = "abyssal_warden",
        name = "Abyssal Warden",
        accent = Color3.fromRGB(92, 230, 255),
        bonuses = table.freeze({ bonus(2, "+150 HP", {
                hp = 150
            }), (bonus(4, "+20 DEF, +6% Block", {
                def = 20,
                blockPct = 6
            })) })
    }),
    eclipse_sovereign = table.freeze({
        key = "eclipse_sovereign",
        name = "Eclipse Sovereign",
        accent = Color3.fromRGB(255, 204, 72),
        bonuses = table.freeze({ bonus(2, "+8% CRIT Rate", {
                crit = 8
            }), (bonus(4, "+120 HP, +8 ATK, +40% CRIT DMG", {
                hp = 120,
                dmg = 8,
                cdmg = 40
            })) })
    })
};
u1.SETS = u5;
local u6 = {
    Starter = Color3.fromRGB(140, 186, 208),
    Bronze = Color3.fromRGB(205, 133, 63),
    Silver = Color3.fromRGB(192, 206, 220),
    Gold = Color3.fromRGB(255, 204, 51),
    Emerald = Color3.fromRGB(64, 214, 132),
    Ruby = Color3.fromRGB(238, 75, 98),
    Sapphire = Color3.fromRGB(78, 168, 255),
    Legendary = Color3.fromRGB(255, 178, 88)
};

local function itemDisplayName(p7: number) -- Line: 164
    -- upvalues: ItemAtlas (copy)
    local v8 = ItemAtlas[p7];

    if v8 and typeof(v8.name) == "string" then
        return v8.name;
    end;

    return "Item #" .. tostring(p7);
end;

local function makeGear(p9: number, p10: string, p11: string, p12: string, p13: string?, p14: number, p15: number, p16: number, p17: number, p18: number, p19: number, p20: number, p21: number) -- Line: 169
    -- upvalues: ItemAtlas (copy), u6 (copy)
    local table_freeze = table.freeze;
    local v22 = {
        curated = true,
        id = p9,
        slot = p10
    };
    local v23 = ItemAtlas[p9];
    local v24;

    if v23 and typeof(v23.name) == "string" then
        v24 = v23.name;
    else
        v24 = "Item #" .. tostring(p9);
    end;

    v22.name = v24;
    v22.tier = p11;
    v22.source = p12;
    v22.setKey = p13;
    v22.hp = p14;
    v22.def = p15;
    v22.dmg = p16;
    v22.crit = p17;
    v22.cdmg = p18;
    v22.breakPct = p19;
    v22.blockPct = p20;
    v22.dashReduce = p21;
    v22.accent = u6[p11] or Color3.fromRGB(150, 198, 224);

    return table_freeze(v22);
end;

local u25 = {
    head = {
        makeGear(17210, "head", "Legendary", "2.4 Limited Banner", nil, 115, 8, 9, 7, 15, 18, 0, 0.05),
        makeGear(17412, "head", "Ruby", "Glimmer+ / Chill I+ boss drop", "cinder_archon", 70, 6, 4, 1, 3, 4, 0, 0),
        makeGear(
            17404,
            "head",
            "Sapphire",
            "Flare+ / Chill III+ boss drop",
            "abyssal_warden",
            110,
            14,
            2,
            1,
            2,
            0,
            0,
            0
        ),
        (makeGear(
            17396,
            "head",
            "Legendary",
            "Starfire+ / Chill V boss drop",
            "eclipse_sovereign",
            100,
            9,
            7,
            3,
            12,
            0,
            0,
            0
        ))
    },
    chest = { makeGear(17414, "chest", "Ruby", "Glimmer+ / Chill I+ boss drop", "cinder_archon", 100, 9, 5, 1, 4, 0, 0, 0), makeGear(
            17406,
            "chest",
            "Sapphire",
            "Flare+ / Chill III+ boss drop",
            "abyssal_warden",
            150,
            18,
            3,
            1,
            3,
            0,
            3,
            0
        ), (makeGear(
            17398,
            "chest",
            "Legendary",
            "Starfire+ / Chill V boss drop",
            "eclipse_sovereign",
            140,
            12,
            8,
            4,
            16,
            0,
            0,
            0
        )) },
    pants = { makeGear(17416, "pants", "Ruby", "Glimmer+ / Chill I+ boss drop", "cinder_archon", 60, 7, 4, 1, 3, 0, 0, 0), makeGear(
            17408,
            "pants",
            "Sapphire",
            "Flare+ / Chill III+ boss drop",
            "abyssal_warden",
            110,
            14,
            3,
            0,
            3,
            0,
            0,
            0
        ), (makeGear(
            17400,
            "pants",
            "Legendary",
            "Starfire+ / Chill V boss drop",
            "eclipse_sovereign",
            100,
            10,
            6,
            3,
            12,
            0,
            0,
            0
        )) },
    feet = { makeGear(
            17418,
            "feet",
            "Ruby",
            "Glimmer+ / Chill I+ boss drop",
            "cinder_archon",
            30,
            4,
            3,
            1,
            2,
            0,
            0,
            0.05
        ), makeGear(
            17410,
            "feet",
            "Sapphire",
            "Flare+ / Chill III+ boss drop",
            "abyssal_warden",
            50,
            9,
            2,
            1,
            2,
            0,
            0,
            0.05
        ), (makeGear(
            17402,
            "feet",
            "Legendary",
            "Starfire+ / Chill V boss drop",
            "eclipse_sovereign",
            40,
            5,
            5,
            2,
            10,
            0,
            0,
            0.05
        )) }
};
u1.ARMOR_DROPS = table.freeze({
    glimmer = {
        chance = 0.15,
        set = "cinder_archon",
        fallbackChance = 0
    },
    ember = {
        chance = 0.22,
        set = "cinder_archon",
        fallbackChance = 0
    },
    flare = {
        chance = 0.2,
        set = "abyssal_warden",
        fallbackSet = "cinder_archon",
        fallbackChance = 0.25
    },
    beacon = {
        chance = 0.25,
        set = "abyssal_warden",
        fallbackSet = "cinder_archon",
        fallbackChance = 0.25
    },
    starfire = {
        chance = 0.15,
        set = "eclipse_sovereign",
        fallbackSet = "abyssal_warden",
        fallbackChance = 0.3
    },
    eclipse = {
        chance = 0.2,
        set = "eclipse_sovereign",
        fallbackSet = "abyssal_warden",
        fallbackChance = 0.3
    },
    chill1 = {
        chance = 0.1,
        set = "cinder_archon",
        fallbackChance = 0
    },
    chill2 = {
        chance = 0.14,
        set = "cinder_archon",
        fallbackChance = 0
    },
    chill3 = {
        chance = 0.14,
        set = "abyssal_warden",
        fallbackSet = "cinder_archon",
        fallbackChance = 0.25
    },
    chill4 = {
        chance = 0.18,
        set = "abyssal_warden",
        fallbackSet = "cinder_archon",
        fallbackChance = 0.25
    },
    chill5 = {
        chance = 0.12,
        set = "eclipse_sovereign",
        fallbackSet = "abyssal_warden",
        fallbackChance = 0.3
    }
});

function u1.SetPieces(p26: string) -- Line: 237
    -- upvalues: u25 (copy)
    local v27 = {};

    for _, v in ipairs({ "head", "chest", "pants", "feet" }) do
        for _, v2 in ipairs(u25[v] or {}) do
            if v2.setKey == p26 then
                table.insert(v27, v2.id);
            end;
        end;
    end;

    return v27;
end;

function u1.RollArmorDrop(p28: string, p29: number?, p30: function, p31: any) -- Line: 249
    -- upvalues: u1 (copy)
    local v32 = u1.ARMOR_DROPS[p28];

    if not v32 then
        return nil;
    end;

    local v33 = p31 or Random.new();
    local chance = v32.chance;
    local math_floor_ret = math.floor(p29 or 0);

    if chance + math.max(0, math_floor_ret) * 0.02 <= v33:NextNumber() then
        return nil;
    end;

    local set = v32.set;

    if v32.fallbackSet and v33:NextNumber() < v32.fallbackChance then
        set = v32.fallbackSet;
    end;

    local v34 = u1.SetPieces(set);

    if #v34 == 0 then
        return nil;
    end;

    local v35 = {};

    for _, v in ipairs(v34) do
        if not p30(v) then
            table.insert(v35, v);
        end;
    end;

    if #v35 > 0 then
        v34 = v35;
    end;

    return v34[v33:NextInteger(1, #v34)];
end;

local u36 = {};

for i, v in pairs(u25) do
    local v37 = {};

    for _, v2 in ipairs(v) do
        v37[v2.id] = v2;
    end;

    u36[i] = v37;
end;

function u1.IsArmorSlot(p38) -- Line: 278
    -- upvalues: u36 (copy)
    local v39;

    if typeof(p38) == "string" then
        v39 = u36[p38] ~= nil;
    else
        v39 = false;
    end;

    return v39;
end;

function u1.CatalogForSlot(p40: string) -- Line: 282
    -- upvalues: u25 (copy)
    return u25[p40] or {};
end;

function u1.CanEquipInSlot(p41, p42) -- Line: 286
    -- upvalues: u1 (copy), DungeonConfig (copy), u36 (copy)
    if not u1.IsArmorSlot(p41) or typeof(p42) ~= "number" then
        return false;
    end;

    if p42 <= 0 or p42 % 1 ~= 0 then
        return false;
    end;

    if DungeonConfig.IsHandWeaponItem(p42) then
        return false;
    end;

    local _, _, v43 = DungeonConfig.IntegratedWeaponOfItem(p42);

    if v43 then
        return p41 == v43;
    end;

    return u36[p41][p42] ~= nil;
end;

function u1.GearOf(p44, p45) -- Line: 295
    -- upvalues: u1 (copy), u36 (copy), HatLevels (copy), ItemAtlas (copy), u6 (copy)
    if not u1.CanEquipInSlot(p44, p45) then
        return nil;
    end;

    local v46 = u36[p44][p45];

    if v46 then
        return v46;
    end;

    if p44 == "head" then
        local v47 = HatLevels.LevelOfItem(p45);

        if v47 and v47 > 0 then
            local v48 = u36.head[17210];
            local v49 = v47 - 1;
            local v50 = {
                tier = "Legendary",
                source = "2.4 Limited Banner",
                setKey = nil,
                curated = true,
                blockPct = 0,
                id = p45,
                slot = p44
            };
            local v51 = ItemAtlas[p45];
            local v52;

            if v51 and typeof(v51.name) == "string" then
                v52 = v51.name;
            else
                v52 = "Item #" .. tostring(p45);
            end;

            v50.name = v52;
            v50.hp = v48.hp + v49 * 8;
            v50.def = v48.def + v49 * 1;
            v50.dmg = v48.dmg + v49 * 2;
            v50.crit = v48.crit + v49 * 1;
            v50.cdmg = v48.cdmg + v49 * 3;
            v50.breakPct = v48.breakPct + v49 * 2;
            v50.dashReduce = v48.dashReduce;
            v50.accent = u6.Legendary;

            return v50;
        end;
    end;

    return nil;
end;

function u1.PowerScore(p53: table?) -- Line: 329
    return not p53 and 0 or p53.hp * 0.65 + p53.def * 5 + p53.dmg * 11 + p53.crit * 8 + p53.cdmg * 2.5 + p53.breakPct * 3 + p53.blockPct * 9 + p53.dashReduce * 240 + (p53.curated and 15 or 0);
end;

function u1.ComputeTotalStats(p54: table?) -- Line: 342
    -- upvalues: u1 (copy), u5 (copy)
    local v55 = 0;
    local v56 = 0;
    local v57 = 0;
    local v58 = 0;
    local v59 = 0;
    local v60 = 0;
    local v61 = 0;
    local v62 = 0;
    local v63 = {};
    local v64 = 0;

    if typeof(p54) == "table" then
        for _, v in ipairs(u1.ARMOR_SLOTS) do
            local v65 = p54[v];

            if typeof(v65) == "number" and v65 > 0 then
                local v66 = u1.GearOf(v, v65);

                if v66 then
                    v55 = v55 + v66.hp;
                    v56 = v56 + v66.def;
                    v57 = v57 + v66.dmg;
                    v58 = v58 + v66.crit;
                    v59 = v59 + v66.cdmg;
                    v60 = v60 + v66.breakPct;
                    v61 = v61 + v66.blockPct;
                    v62 = v62 + v66.dashReduce;
                    v64 = v64 + u1.PowerScore(v66);

                    if v66.setKey and u5[v66.setKey] then
                        v63[v66.setKey] = (v63[v66.setKey] or 0) + 1;
                    end;
                end;
            end;
        end;
    end;

    local v67 = {};

    for i, v in pairs(v63) do
        local v68 = u5[i];

        if v68 then
            local v69 = i;
            local v70 = v;
            local v71 = {};

            for _, v2 in ipairs(v68.bonuses) do
                if v2.pieces <= v70 then
                    v55 = v55 + v2.hp;
                    v56 = v56 + v2.def;
                    v57 = v57 + v2.dmg;
                    v58 = v58 + v2.crit;
                    v59 = v59 + v2.cdmg;
                    v60 = v60 + v2.breakPct;
                    v61 = v61 + v2.blockPct;
                    v62 = v62 + v2.dashReduce;
                    table.insert(v71, string.format("%dpc: %s", v2.pieces, v2.desc));
                end;
            end;

            if #v71 > 0 then
                local v72 = {
                    key = v69,
                    name = v68.name,
                    count = v70,
                    accent = v68.accent,
                    summary = table.concat(v71, " | ")
                };
                table.insert(v67, v72);
                v64 = v64 + v70 * 25;
            end;
        end;
    end;

    table.sort(v67, function(p73, p74) -- Line: 400
        if p73.count == p74.count then
            return p73.name < p74.name;
        end;

        return p73.count > p74.count;
    end);

    return {
        hp = v55,
        def = v56,
        dmg = v57,
        crit = v58,
        cdmg = v59,
        breakPct = v60,
        blockPct = math.clamp(v61, 0, 25),
        dashReduce = math.clamp(v62, 0, 0.35),
        power = math.round(v64),
        setCounts = v63,
        activeSets = v67
    };
end;

return u1;