-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 50,
    FIRST_REWARD = 2,
    LUNARIUM = 9508,
    TITLE_LEVEL = 30,
    TITLE_NAME = "Head Chef",
    ICON = 4502,
    XP_FACTOR = 3,
    FRESH_DAILY = 10,
    REPEAT_SOFT = 20,
    DINER_SHARE = 0.5,
    WAITING_ATTRIBUTE = "ChefRewardsWaiting"
};

function u1.Need(p2: number) -- Line: 32
    -- upvalues: u1 (copy)
    return u1.MAX <= p2 and 0 or math.round(p2 ^ 1.35 * 12 + 60);
end;

local u3 = { 0 };

for i = 1, u1.MAX - 1 do
    u3[i + 1] = u3[i] + u1.Need(i);
    local _ = i;
end;

function u1.StartOf(p4: number) -- Line: 41
    -- upvalues: u3 (copy), u1 (copy)
    return u3[math.clamp(p4, 1, u1.MAX)];
end;

function u1.FromXP(p5: number) -- Line: 46
    -- upvalues: u1 (copy), u3 (copy)
    local v6 = 1;

    while v6 < u1.MAX and u3[v6 + 1] <= p5 do
        v6 = v6 + 1;
    end;

    return v6, p5 - u3[v6], u1.Need(v6);
end;

function u1.XP(p7: number, p8: number, p9: number, p10: boolean?) -- Line: 54
    -- upvalues: u1 (copy)
    if p7 <= 0 then
        return 0;
    end;

    local v11 = p7 * u1.XP_FACTOR;

    if p8 < u1.FRESH_DAILY then
        v11 = v11 * 2;
    end;

    if u1.REPEAT_SOFT <= p9 then
        v11 = v11 * 0.5;
    end;

    if p10 then
        v11 = v11 * u1.DINER_SHARE;
    end;

    local math_floor_ret = math.floor(v11);

    return math.max(1, math_floor_ret);
end;

local u12 = { 10, 20, 30, 40, 50 };
local u13 = { 15, 25, 35, 45 };

local function count(p14: table, p15: number) -- Line: 67
    local v16 = 0;

    for _, v in p14 do
        if v <= p15 then
            v16 = v16 + 1;
        end;
    end;

    return v16;
end;

function u1.Touch(p17: number) -- Line: 73
    -- upvalues: u12 (copy)
    local v18 = 0;

    for _, v in u12 do
        if v <= p17 then
            v18 = v18 + 1;
        end;
    end;

    return v18;
end;

function u1.SecondHelping(p19: number) -- Line: 77
    -- upvalues: u13 (copy)
    local v20 = 0;

    for _, v in u13 do
        if v <= p19 then
            v20 = v20 + 1;
        end;
    end;

    return v20 * 0.02;
end;

local v21 = { 4562, 874, 868, 4572, 4568, 4570, 822, 962, 4602, 4586, 4610, 4666, 4588, 4580, 4564, 3472, 4670, 3836, 196, 4766 };
u1.INGREDIENTS = v21;
local u22 = {};
local v23 = { "I", "II", "III", "IV", "V" };

for _, v in ipairs(v21) do
    u22[v] = true;
end;

u1.BUNDLE = 5;

function u1.IsIngredient(p24: number) -- Line: 119
    -- upvalues: u22 (copy)
    return u22[p24] == true;
end;

local function lunarium(p25: number) -- Line: 161
    return p25 % 10 == 0 and 320 or (p25 % 5 == 0 and 120 or 20);
end;

local v26 = {
    [2] = { { 402, 1 } },
    [3] = { { 404, 1 } },
    [4] = { { 400, 1 } },
    [5] = { { 4618, 1 } },
    [6] = { { 1454, 1 } },
    [7] = { { 398, 1 } },
    [8] = { { 1664, 1 } },
    [9] = { { 12896, 10 } },
    [10] = { { 4502, 1 } },
    [11] = { { 3466, 1 } },
    [12] = { { 4500, 1 } },
    [13] = { { 12852, 2 } },
    [14] = { { 4504, 1 } },
    [15] = { { 7020, 1 } },
    [16] = { { 4618, 1 } },
    [17] = { { 9328, 2 } },
    [18] = { { 9126, 1 } },
    [19] = { { 9468, 1 } },
    [20] = { { 4498, 1 }, { 11060, 1 } },
    [21] = { { 6914, 5 } },
    [22] = { { 7310, 1 } },
    [23] = { { 6916, 5 } },
    [24] = { { 12704, 20 } },
    [25] = { { 12852, 4 }, { 12896, 20 } },
    [27] = { { 5750, 5 } },
    [30] = { { 4620, 1 } },
    [32] = { { 4498, 1 } },
    [35] = { { 2966, 1 } },
    [38] = { { 4620, 1 } },
    [40] = { { 10820, 1 } },
    [42] = { { 7308, 1 } },
    [45] = { { 9076, 1 } },
    [48] = { { 14204, 1 } },
    [50] = { { 6412, 1 }, { 12592, 1 } }
};
local u27 = {};

for i = u1.FIRST_REWARD, u1.MAX do
    local v28 = {
        {
            id = u1.LUNARIUM,
            count = i % 10 == 0 and 320 or (i % 5 == 0 and 120 or 20)
        }
    };
    table.insert(v28, {
        id = v21[i * 2 % #v21 + 1],
        count = u1.BUNDLE
    });
    table.insert(v28, {
        id = v21[(i * 2 + 1) % #v21 + 1],
        count = u1.BUNDLE
    });
    local v29 = i;
    local v30 = {};

    for _, v in ipairs(v26[i] or {}) do
        local v31 = {
            id = v[1],
            count = v[2]
        };
        table.insert(v28, v31);
        table.insert(v30, v31);
    end;

    local table_find_ret = table.find(u12, v29);
    local v32;

    if table_find_ret then
        v32 = "Chef\'s Touch " .. v23[table_find_ret] .. ": +1% dish quality";
    else
        v32 = nil;
    end;

    local table_find_ret2 = table.find(u13, v29);

    if table_find_ret2 then
        v32 = "Second Helping " .. v23[table_find_ret2] .. ": +2% chance of two dishes";
    end;

    local v33 = {
        level = v29,
        items = v28,
        milestone = v30
    };
    local v34;

    if v29 == u1.TITLE_LEVEL then
        v34 = u1.TITLE_NAME;
    else
        v34 = nil;
    end;

    v33.title = v34;
    v33.perk = v32;
    u27[v29] = v33;
end;

function u1.Reward(p35: number) -- Line: 192
    -- upvalues: u27 (copy)
    return u27[p35];
end;

function u1.Parse(p36) -- Line: 197
    -- upvalues: u27 (copy)
    local v37 = {};

    if typeof(p36) ~= "string" then
        return v37;
    end;

    for i in p36:gmatch("%d+") do
        local v38 = tonumber(i);

        if v38 and u27[v38] then
            v37[v38] = true;
        end;
    end;

    return v37;
end;

function u1.Format(p39: table) -- Line: 207
    -- upvalues: u27 (copy)
    local v40 = {};

    for i in pairs(p39) do
        if u27[i] then
            table.insert(v40, i);
        end;
    end;

    table.sort(v40);

    for i, v in ipairs(v40) do
        v40[i] = tostring(v);
    end;

    return table.concat(v40, ",");
end;

function u1.Claimable(p41: number, p42: table) -- Line: 216
    -- upvalues: u1 (copy)
    local v43 = {};

    for i = u1.FIRST_REWARD, math.min(p41, u1.MAX) do
        local v44;

        if p42[i] then
            v44 = i;
        else
            table.insert(v43, i);
            v44 = i;
        end;
    end;

    return v43;
end;

function u1.ParseJournal(p45) -- Line: 226
    local v46 = {};

    if typeof(p45) ~= "string" then
        return v46;
    end;

    for i, v, v2 in p45:gmatch("(%d+):(%d+):(%d+)") do
        local v47 = tonumber(i);
        local v48 = {};
        local v49 = tonumber(v);
        v48.best = math.clamp(v49, 0, 100);
        v48.n = tonumber(v2);
        v46[v47] = v48;
    end;

    return v46;
end;

function u1.FormatJournal(p50: table) -- Line: 235
    local v51 = {};

    for i in pairs(p50) do
        table.insert(v51, i);
    end;

    table.sort(v51);
    local v52 = {};

    for _, v in ipairs(v51) do
        local v53 = p50[v];
        local string_format = string.format;
        local best = v53.best;
        local math_min_ret = math.min(v53.n, 999999);
        table.insert(v52, string_format("%d:%d:%d", v, best, math_min_ret));
    end;

    return table.concat(v52, ",");
end;

return u1;