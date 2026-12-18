-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 60,
    FIRST_REWARD = 2,
    NEW_SPECIES_XP = 250,
    JUNK_XP = 5,
    PERFECT = 1.5,
    STREAK_STEP = 0.1,
    STREAK_MAX = 0.5,
    TROPHY_SHARE = 0.8,
    DAILY_BITE = 40,
    SOFT_CAP = 1200,
    ROD = 2912
};

function u1.Need(p2: number) -- Line: 41
    -- upvalues: u1 (copy)
    return u1.MAX <= p2 and 0 or math.round(p2 ^ 2.35 * 6 + 150);
end;

local u3 = { 0 };

for i = 1, u1.MAX - 1 do
    u3[i + 1] = u3[i] + u1.Need(i);
    local _ = i;
end;

function u1.StartOf(p4: number) -- Line: 51
    -- upvalues: u3 (copy), u1 (copy)
    return u3[math.clamp(p4, 1, u1.MAX)];
end;

function u1.FromXP(p5: number) -- Line: 56
    -- upvalues: u1 (copy), u3 (copy)
    local v6 = 1;

    while v6 < u1.MAX and u3[v6 + 1] <= p5 do
        v6 = v6 + 1;
    end;

    return v6, p5 - u3[v6], u1.Need(v6);
end;

u1.TIER_XP = {
    calm = 14,
    darter = 24,
    strong = 34,
    monster = 46
};
local u7 = {
    [2914] = 1,
    [4246] = 1,
    [3012] = 1,
    [3014] = 1,
    [3016] = 1.1,
    [3018] = 1.2
};

function u1.BaitMultiplier(p8: number) -- Line: 75
    -- upvalues: u7 (copy)
    return u7[p8] or 1.5;
end;

function u1.CatchXP(p9: string, p10: number, p11: number, p12: number, p13: boolean) -- Line: 81
    -- upvalues: u1 (copy)
    local v14 = u1.TIER_XP[p9];

    if not v14 then
        return u1.JUNK_XP;
    end;

    local v15 = p10 / math.max(1, p11);
    local v16 = v14 * (math.clamp(v15, 0, 1) * 1.3 + 0.7) * u1.BaitMultiplier(p12);

    if p13 then
        v16 = v16 * u1.PERFECT;
    end;

    local math_round_ret = math.round(v16);

    return math.max(1, math_round_ret);
end;

function u1.StreakMultiplier(p17: number) -- Line: 91
    -- upvalues: u1 (copy)
    return p17 < 2 and 1 or math.min(u1.STREAK_MAX, u1.STREAK_STEP * (p17 - 1)) + 1;
end;

function u1.DayMultiplier(p18: number) -- Line: 97
    -- upvalues: u1 (copy)
    return p18 < u1.DAILY_BITE and 2 or (u1.SOFT_CAP <= p18 and 0.5 or 1);
end;

u1.LUNARIUM = 9508;
u1.GEMS = 112;
u1.WAITING_ATTRIBUTE = "FisherRewardsWaiting";

local function lunarium(p19: number) -- Line: 124
    return p19 % 10 == 0 and 400 or (p19 % 5 == 0 and 150 or 30);
end;

local function gems(p20: number) -- Line: 130
    return math.round(p20 * 40 * (p20 % 5 == 0 and 2 or 1) / 50) * 50;
end;

local v21 = {
    [3008] = true,
    [3010] = true,
    [3040] = true,
    [6254] = true,
    [6256] = true,
    [5740] = true,
    [6932] = true,
    [10262] = true,
    [3100] = true,
    [6258] = true
};

local function bait(p22: number) -- Line: 135
    return p22 < 10 and { {
            id = 2914,
            count = 20
        } } or (p22 > 10 and p22 < 20 and { {
            id = 2914,
            count = 25
        } } or (p22 > 20 and p22 < 30 and { {
            id = 2914,
            count = 30
        } } or (p22 > 30 and { {
            id = 2914,
            count = 40
        } } or {})));
end;

local v23 = {
    [3] = { { 3042, 1 } },
    [5] = { { 3008, 1 } },
    [8] = { { 2914, 30 }, { 5536, 20 } },
    [10] = { { 2914, 50 }, { 5536, 40 } },
    [12] = { { 3010, 1 } },
    [15] = { { 5100, 150, true }, { 5532, 5 } },
    [20] = { { 3040, 1 } },
    [25] = { { 3434, 150, true }, { 6254, 1 } },
    [30] = { { 6256, 1 } },
    [35] = { { 3820, 150, true }, { 5740, 1 } },
    [40] = { { 6932, 1 } },
    [45] = { { 5448, 200, true }, { 10262, 1 } },
    [50] = { { 3100, 1 } },
    [55] = { { 5574, 190, true }, { 5536, 80 } },
    [60] = { { 6258, 1 } }
};
local u24 = {};

for i = u1.FIRST_REWARD, u1.MAX do
    local v25 = {
        {
            id = u1.LUNARIUM,
            count = i % 10 == 0 and 400 or (i % 5 == 0 and 150 or 30)
        }
    };
    local v26 = i;
    local v27 = {};
    local v28 = false;

    for _, v in ipairs(v23[i] or {}) do
        local v29 = {
            id = v[1],
            count = v[2],
            trophy = v[3] and true or nil
        };
        table.insert(v25, v29);
        table.insert(v27, v29);

        if v21[v29.id] then
            v28 = true;
        end;
    end;

    for _, v in ipairs((bait(v26))) do
        table.insert(v25, v);
    end;

    u24[v26] = {
        level = v26,
        gems = math.round(v26 * 40 * (v26 % 5 == 0 and 2 or 1) / 50) * 50,
        items = v25,
        milestone = v27,
        rod = v28
    };
end;

function u1.Reward(p30: number) -- Line: 179
    -- upvalues: u24 (copy)
    return u24[p30];
end;

function u1.Parse(p31) -- Line: 184
    -- upvalues: u24 (copy)
    local v32 = {};

    if typeof(p31) ~= "string" then
        return v32;
    end;

    for i in p31:gmatch("%d+") do
        local v33 = tonumber(i);

        if v33 and u24[v33] then
            v32[v33] = true;
        end;
    end;

    return v32;
end;

function u1.Format(p34: table) -- Line: 194
    -- upvalues: u24 (copy)
    local v35 = {};

    for i in pairs(p34) do
        if u24[i] then
            table.insert(v35, i);
        end;
    end;

    table.sort(v35);

    for i, v in ipairs(v35) do
        v35[i] = tostring(v);
    end;

    return table.concat(v35, ",");
end;

function u1.Claimable(p36: number, p37: table) -- Line: 203
    -- upvalues: u1 (copy)
    local v38 = {};

    for i = u1.FIRST_REWARD, math.min(p36, u1.MAX) do
        local v39;

        if p37[i] then
            v39 = i;
        else
            table.insert(v38, i);
            v39 = i;
        end;
    end;

    return v38;
end;

local u40 = {
    [2912] = 200,
    [3008] = 250,
    [3010] = 300,
    [3040] = 400,
    [3100] = 400,
    [10262] = 500,
    [6254] = 500,
    [6256] = 600,
    [5740] = 600,
    [6932] = 700,
    [6258] = 1000
};
local u41 = {
    [2912] = true,
    [3008] = true
};
u1.WEAR_LANDED = 1;
u1.WEAR_ESCAPE = 1;
u1.WEAR_SNAP = 3;
u1.LOW_DURABILITY = 0.2;

function u1.Durability(p42: number) -- Line: 236
    -- upvalues: u40 (copy)
    return u40[p42];
end;

function u1.RepairCost(p43: number, p44: number) -- Line: 241
    -- upvalues: u41 (copy), u40 (copy)
    if u41[p43] or not u40[p43] then
        return 0;
    end;

    local math_floor_ret = math.floor(p44);

    return math.max(0, math_floor_ret);
end;

u1.WEAR_ATTRIBUTE = "RodWear";

function u1.DurabilityLeft(p45: userdata, p46: number) -- Line: 252
    -- upvalues: u40 (copy), u1 (copy)
    local v47 = u40[p46];

    if not v47 then
        return nil, nil;
    end;

    local Attribute = p45:GetAttribute(u1.WEAR_ATTRIBUTE);

    if typeof(Attribute) ~= "string" then
        return v47, v47;
    end;

    local v48 = Attribute:match("\"" .. p46 .. "\":(%d+)");
    local v49 = v47 - (tonumber(v48) or 0);

    return math.max(0, v49), v47;
end;

function u1.Rods() -- Line: 262
    -- upvalues: u40 (copy)
    local v50 = {};

    for i in pairs(u40) do
        table.insert(v50, i);
    end;

    table.sort(v50);

    return v50;
end;

return u1;