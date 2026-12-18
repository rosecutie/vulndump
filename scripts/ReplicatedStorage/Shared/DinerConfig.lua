-- Decompiled with Potassium's decompiler.

local Cooking = require(script.Parent.Cooking);
local TileConfig = require(script.Parent.TileConfig);
local TileMath = require(script.Parent.TileMath);
local u6 = {
    SHIFT_SECONDS = 240,
    COUNTER = 3,
    QUEUE = 4,
    TRAY = 2,
    FULL_SHIFTS = 3,
    LATE_SHARE = 0.25,
    WEEKLY_GOAL = 60,
    WEEKLY_LUNARIUM = 60,
    FIRST_ARRIVAL = 4,
    GAP_START = 24,
    GAP_END = 13,
    WALK_SPEED = 4,
    STAR_SCORE = { 1, 180, 360 },
    START_DELAY = 3,
    TRAINING_MENU = { 1474 },
    TRAINING_CUSTOMERS = 2,
    TRAINING_PATIENCE = 900,
    TRAINING_SECONDS = 900,
    PIP_COL = 16,
    PANTRY_STOCK = 4,
    PANTRY_SPICES = 6,
    RESTOCK_SECONDS = 3,
    SERVE_REACH = 4.5,
    MAX_OPEN = 24,
    PREFIX = "FIREFLYDINER_",
    PANTRY_ATTRIBUTE = "DinerPantry",
    MENU_ATTRIBUTE = "DinerMenu",

    Ovens = function(p1: number) -- Line: 47, Name: Ovens
        return p1 >= 30 and 4 or (p1 >= 15 and 3 or 2);
    end,

    MenuSize = function(p2: number) -- Line: 52, Name: MenuSize
        return p2 >= 20 and 5 or 3;
    end,

    Patience = function(p3: any, p4: number) -- Line: 58, Name: Patience
        local v5 = math.clamp(p3.punch / 2 + 45, 60, 110) * (1 - math.clamp(p4, 0, 1) * 0.18);

        return math.floor(v5);
    end
};

function u6.Gap(p7: number) -- Line: 64
    -- upvalues: u6 (copy)
    return u6.GAP_START + (u6.GAP_END - u6.GAP_START) * math.clamp(p7, 0, 1);
end;

function u6.Tip(p8: any, p9: number, p10: number) -- Line: 70
    local v11 = 10 + p8.punch / 4 + #p8.steps * 2;
    local v12 = 1.3 - math.clamp(p10, 0, 1) * 0.6;
    local math_round_ret = math.round(v11 * (p9 >= 3 and 1.5 or (p9 == 2 and 1 or 0.6)) * v12);

    return math.max(1, math_round_ret);
end;

function u6.ShiftStars(p13: number, p14: number) -- Line: 77
    -- upvalues: u6 (copy)
    if p14 <= 0 then
        return 0;
    end;

    local v15 = 0;

    for i, v in ipairs(u6.STAR_SCORE) do
        if v <= p13 then
            v15 = i;
        end;
    end;

    return v15;
end;

local u16 = { "##############################", "#........L.L.L...............#", "#............................#", "#............................#", "#............................#", "#............................#", "#............................#", "#..CCCC.......TT...........S.#", "==============================", "##############################" };
local u17 = {
    ["#"] = 654,
    ["="] = 668,
    C = 12852,
    L = 9328,
    T = 222,
    S = 398
};
u6.OVEN = 4498;
u6.WIDTH = #u16[1];
u6.HEIGHT = #u16;
u6.FLOOR_ROW = 7;
u6.DOOR_COL = 1;
u6.LINE_COLS = { 6, 5, 4, 3 };
u6.COUNTER_COLS = { 9, 11, 13 };
u6.OVEN_COLS = { 18, 20, 22, 24 };
u6.SPAWN_COL = 21;
u6.FILL_MARGIN = 18;

function u6.ToWorld(p18: number, p19: number) -- Line: 115
    -- upvalues: TileConfig (copy), u6 (copy)
    local World = TileConfig.World;

    return World.MinX + p18, World.MinY + (u6.HEIGHT - 1 - p19);
end;

function u6.Spot(p20: number) -- Line: 121
    -- upvalues: u6 (copy)
    return u6.ToWorld(p20, u6.FLOOR_ROW);
end;

function u6.WalkTime(p21: number, p22: number) -- Line: 126
    -- upvalues: u6 (copy)
    return math.abs(p22 - p21) / u6.WALK_SPEED;
end;

function u6.Room(p23: number) -- Line: 132
    -- upvalues: u6 (copy), u16 (copy), TileMath (copy), u17 (copy), TileConfig (copy)
    local v24 = {};
    local v25 = {};

    for i = 0, u6.HEIGHT - 1 do
        local v26 = u16[i + 1];
        local v27 = i;

        for i2 = 0, u6.WIDTH - 1 do
            local v28, v29 = u6.ToWorld(i2, v27);
            local v30 = TileMath.TileKey(v28, v29);
            v24[v30] = 12896;
            local v31 = u17[string.sub(v26, i2 + 1, i2 + 1)];
            local v32;

            if v31 then
                v25[v30] = v31;
                v32 = i2;
            else
                v32 = i2;
            end;
        end;
    end;

    local v33 = {};

    for i = 1, math.clamp(p23, 1, #u6.OVEN_COLS) do
        local v34, v35 = u6.Spot(u6.OVEN_COLS[i]);
        v25[TileMath.TileKey(v34, v35)] = u6.OVEN;
        table.insert(v33, { v34, v35 });
        local _ = i;
    end;

    local World = TileConfig.World;
    local math_min_ret = math.min(World.Width - 1, u6.WIDTH - 1 + u6.FILL_MARGIN);
    local math_min_ret2 = math.min(World.Height - 1, u6.HEIGHT - 1 + u6.FILL_MARGIN);

    for i = 0, math_min_ret do
        local v36 = i;

        for i2 = 0, math_min_ret2 do
            local v37;

            if v36 < u6.WIDTH and i2 < u6.HEIGHT then
                v37 = i2;
            else
                v25[TileMath.TileKey(World.MinX + v36, World.MinY + i2)] = 654;
                v37 = i2;
            end;
        end;
    end;

    local v38, v39 = u6.Spot(u6.SPAWN_COL);

    return v25, v24, v33, v38, v39;
end;

function u6.Pantry(p40: table) -- Line: 164
    -- upvalues: Cooking (copy), u6 (copy)
    local v41 = {};

    for _, v in ipairs(p40) do
        local v42 = Cooking.RecipeOf(v);

        if v42 then
            for _, v2 in ipairs(v42.steps) do
                v41[v2.id] = u6.PANTRY_STOCK;
            end;

            if v42.sugar > 0 then
                v41[Cooking.SUGAR] = u6.PANTRY_SPICES;
            end;

            if v42.salt > 0 then
                v41[Cooking.SALT] = u6.PANTRY_SPICES;
            end;

            if v42.pepper > 0 then
                v41[Cooking.PEPPER] = u6.PANTRY_SPICES;
            end;
        end;
    end;

    return v41;
end;

function u6.EncodePantry(p43: table) -- Line: 178
    local v44 = {};

    for i in pairs(p43) do
        table.insert(v44, i);
    end;

    table.sort(v44);
    local v45 = {};

    for _, v in ipairs(v44) do
        local math_floor_ret = math.floor(p43[v]);
        local v46 = v .. ":" .. math.max(0, math_floor_ret);
        table.insert(v45, v46);
    end;

    return table.concat(v45, ",");
end;

function u6.DecodePantry(p47) -- Line: 186
    local v48 = {};

    if typeof(p47) ~= "string" then
        return v48;
    end;

    for i, v in p47:gmatch("(%d+):(%d+)") do
        v48[tonumber(i)] = tonumber(v);
    end;

    return v48;
end;

function u6.DecodeMenu(p49) -- Line: 194
    local v50 = {};

    if typeof(p49) ~= "string" then
        return v50;
    end;

    for i in p49:gmatch("%d+") do
        local v51 = tonumber(i);
        table.insert(v50, v51);
    end;

    return v50;
end;

u6.CLOTHES = {
    Shirt = { 36, 210, 304, 374, 892, 1316, 1318, 342, 150 },
    Pants = { 48, 76, 82, 370, 468, 500, 534, 446 },
    Feet = { 40, 42, 78, 1030 },
    Hair = { 44, 68, 70, 266, 270, 272, 896, 1168 },
    Hat = { 46, 74 },
    FaceItem = { 146, 148 }
};

function u6.Outfit(p52: number) -- Line: 212
    -- upvalues: u6 (copy)
    local Random_new_ret = Random.new(p52);
    local CLOTHES = u6.CLOTHES;
    local v53 = {
        Shirt = CLOTHES.Shirt[Random_new_ret:NextInteger(1, #CLOTHES.Shirt)],
        Pants = CLOTHES.Pants[Random_new_ret:NextInteger(1, #CLOTHES.Pants)],
        Feet = CLOTHES.Feet[Random_new_ret:NextInteger(1, #CLOTHES.Feet)],
        Hair = CLOTHES.Hair[Random_new_ret:NextInteger(1, #CLOTHES.Hair)]
    };

    if Random_new_ret:NextNumber() < 0.3 then
        v53.Hat = CLOTHES.Hat[Random_new_ret:NextInteger(1, #CLOTHES.Hat)];
    end;

    if Random_new_ret:NextNumber() < 0.2 then
        v53.FaceItem = CLOTHES.FaceItem[Random_new_ret:NextInteger(1, #CLOTHES.FaceItem)];
    end;

    return v53, Random_new_ret:NextInteger(0, 7);
end;

u6.LINES = {
    [0] = { "That\'s not what I ordered...", "Hmm. I wanted something else.", "Wrong table, chef!" },
    [1] = { "It\'s... food. Thanks.", "Edible! Mostly.", "I\'ve had worse!" },
    [2] = { "Yum, thank you!", "Just how I like it.", "That hit the spot!" },
    [3] = { "INCREDIBLE!", "My compliments to the chef!", "Best meal in town!" },
    leave = { "I\'m starving... I\'ll go elsewhere.", "Too slow!", "Maybe next time." }
};

return u6;