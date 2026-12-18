-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 60,
    FIRST_REWARD = 2,
    DAILY_HAUNT = 30,
    SOFT_CAP = 600,
    BEAMED = 1.25,
    ICON = 3716,
    LUNARIUM = 9508,
    GEMS = 112,
    GHOST_JAR = 3720,
    WAITING_ATTRIBUTE = "GhostRewardsWaiting",
    CATCH_XP = {
        [1] = 20,
        [2] = 50,
        [3] = 35,
        [4] = 35,
        [7] = 300
    },
    ACTION_XP = {
        store = 10,
        node = 10,
        field = 40,
        seance = 80,
        boss = 300,
        king = 400,
        nightmare = 500,
        bounty = 150
    }
};

function u1.Need(p2: number) -- Line: 48
    -- upvalues: u1 (copy)
    return u1.MAX <= p2 and 0 or math.round(p2 ^ 2.35 * 6 + 150);
end;

function u1.StartOf(p3: number) -- Line: 54
    -- upvalues: u1 (copy)
    local v4 = 0;

    for i = 1, math.min(p3, u1.MAX) - 1 do
        v4 = v4 + u1.Need(i);
        local _ = i;
    end;

    return v4;
end;

function u1.FromXP(p5: number) -- Line: 61
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(0, p5);
    local v6 = 1;

    while v6 < u1.MAX do
        local v7 = u1.Need(v6);

        if math_max_ret < v7 then
            return v6, math_max_ret, v7;
        end;

        math_max_ret = math_max_ret - v7;
        v6 = v6 + 1;
    end;

    return u1.MAX, 0, 0;
end;

function u1.DayMultiplier(p8: number) -- Line: 73
    -- upvalues: u1 (copy)
    return p8 < u1.DAILY_HAUNT and 2 or (u1.SOFT_CAP <= p8 and 0.5 or 1);
end;

local function lunarium(p9: number) -- Line: 92
    return p9 % 10 == 0 and 400 or (p9 % 5 == 0 and 150 or 30);
end;

local function gems(p10: number) -- Line: 98
    return math.round(p10 * 40 * (p10 % 5 == 0 and 2 or 1) / 50) * 50;
end;

u1.TITLE_LEVEL = 30;
u1.TITLE_NAME = "Ghostbreaker";
local v11 = {
    [3] = { { 3750, 1 } },
    [5] = { { 3728, 10 }, { 6096, 1 } },
    [8] = { { 3106, 1, true } },
    [10] = { { 6090, 2 } },
    [12] = { { 3738, 1, true } },
    [15] = { { 6062, 1 } },
    [20] = { { 6086, 1, true } },
    [25] = { { 6060, 1 } },
    [30] = { { 5088, 1, true } },
    [35] = { { 12228, 1, true }, { 12230, 1, true } },
    [40] = { { 4552, 1, true } },
    [45] = { { 10188, 1, true } },
    [50] = { { 12098, 1, true }, { 6078, 5 } },
    [55] = { { 9088, 1, true } },
    [60] = { { 8496, 1, true } }
};
local v12 = {
    [20] = true,
    [30] = true,
    [45] = true,
    [60] = true
};
local u13 = {};

for i = u1.FIRST_REWARD, u1.MAX do
    local v14 = {
        {
            id = u1.LUNARIUM,
            count = i % 10 == 0 and 400 or (i % 5 == 0 and 150 or 30)
        }
    };
    local v15 = i;
    local v16 = {};

    for _, v in ipairs(v11[i] or {}) do
        local v17 = {
            id = v[1],
            count = v[2],
            bound = v[3] and true or nil
        };
        table.insert(v14, v17);
        table.insert(v16, v17);
    end;

    table.insert(v14, {
        count = 5,
        id = u1.GHOST_JAR
    });
    u13[v15] = {
        level = v15,
        gems = math.round(v15 * 40 * (v15 % 5 == 0 and 2 or 1) / 50) * 50,
        items = v14,
        milestone = v16,
        prize = v12[v15] == true
    };
end;

function u1.Reward(p18: number) -- Line: 137
    -- upvalues: u13 (copy)
    return u13[p18];
end;

function u1.Parse(p19) -- Line: 142
    -- upvalues: u13 (copy)
    local v20 = {};

    if typeof(p19) ~= "string" then
        return v20;
    end;

    for i in p19:gmatch("%d+") do
        local v21 = tonumber(i);

        if v21 and u13[v21] then
            v20[v21] = true;
        end;
    end;

    return v20;
end;

function u1.Format(p22: table) -- Line: 152
    local v23 = {};

    for i in pairs(p22) do
        table.insert(v23, i);
    end;

    table.sort(v23);
    local v24 = {};

    for _, v in ipairs(v23) do
        local v25 = tostring(v);
        table.insert(v24, v25);
    end;

    return table.concat(v24, ",");
end;

function u1.Claimable(p26: number, p27: table) -- Line: 162
    -- upvalues: u1 (copy)
    local v28 = {};

    for i = u1.FIRST_REWARD, math.min(p26, u1.MAX) do
        local v29;

        if p27[i] then
            v29 = i;
        else
            table.insert(v28, i);
            v29 = i;
        end;
    end;

    return v28;
end;

return u1;