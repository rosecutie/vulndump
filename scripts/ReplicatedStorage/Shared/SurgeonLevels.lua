-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 50,
    FIRST_REWARD = 2,
    LUNARIUM = 9508,
    TITLE_LEVEL = 30,
    TITLE_NAME = "Dr.",
    WINGS = 8552,
    PAST_SURGERY_XP = 60,
    WAITING_ATTRIBUTE = "SurgeonRewardsWaiting"
};

function u1.Need(p2: number) -- Line: 29
    -- upvalues: u1 (copy)
    return u1.MAX <= p2 and 0 or math.round(p2 ^ 1.35 * 12 + 60);
end;

local u3 = { 0 };

for i = 1, u1.MAX - 1 do
    u3[i + 1] = u3[i] + u1.Need(i);
    local _ = i;
end;

function u1.StartOf(p4: number) -- Line: 39
    -- upvalues: u3 (copy), u1 (copy)
    return u3[math.clamp(p4, 1, u1.MAX)];
end;

function u1.FromXP(p5: number) -- Line: 44
    -- upvalues: u1 (copy), u3 (copy)
    local v6 = 1;

    while v6 < u1.MAX and u3[v6 + 1] <= p5 do
        v6 = v6 + 1;
    end;

    return v6, p5 - u3[v6], u1.Need(v6);
end;

local u7 = { true, true, true, true, true, true };
local u8 = {
    [7] = true,
    [8] = true,
    [10] = true,
    [11] = true,
    [12] = true,
    [13] = true,
    [14] = true
};
u1.TIER_XP = {
    easy = 40,
    moderate = 80,
    hard = 130
};

function u1.Tier(p9: number) -- Line: 55
    -- upvalues: u7 (copy), u8 (copy)
    return u7[p9] and "easy" or (u8[p9] and "moderate" or "hard");
end;

function u1.XP(p10: number, p11: boolean, p12: boolean, p13: number) -- Line: 61
    -- upvalues: u1 (copy)
    local v14 = u1.TIER_XP[u1.Tier(p10)];

    if p11 then
        v14 = v14 * 1.5;
    end;

    if p12 then
        v14 = v14 * 0.5;
    end;

    if p13 == 0 then
        v14 = v14 + 10;
    end;

    return math.floor(v14);
end;

local u15 = { 10, 20, 30, 40, 50 };
local u16 = { 15, 25, 35 };

function u1.SteadyHands(p17: number) -- Line: 73
    -- upvalues: u15 (copy)
    local v18 = 0;

    for _, v in u15 do
        if v <= p17 then
            v18 = v18 + 1;
        end;
    end;

    return v18;
end;

function u1.BonusPrizeChance(p19: number) -- Line: 78
    -- upvalues: u16 (copy)
    local v20 = 0;

    for _, v in u16 do
        if v <= p19 then
            v20 = v20 + 1;
        end;
    end;

    return v20 * 5 + 45;
end;

local v21 = { 1258, 1260, 1262, 1264, 1266, 1268, 1270, 4308, 4310, 4312, 4314, 4316, 4318 };
local u22 = {};
local v23 = { "I", "II", "III", "IV", "V" };

for _, v in ipairs(v21) do
    u22[v] = true;
end;

function u1.IsTool(p24: number) -- Line: 100
    -- upvalues: u22 (copy)
    return u22[p24] == true;
end;

local v25 = {
    [2] = { { 1242, 1 } },
    [3] = { { 1244, 1 } },
    [4] = { { 1246, 1 } },
    [5] = { { 1248, 1 }, { 1256, 1 } },
    [6] = { { 3130, 1 } },
    [7] = { { 1288, 4 } },
    [8] = { { 772, 1 } },
    [9] = { { 1290, 20 } },
    [10] = { { 6900, 1 }, { 4296, 2 } },
    [11] = { { 1240, 1 } },
    [12] = { { 1292, 5 } },
    [13] = { { 1294, 1 } },
    [14] = { { 7154, 20 } },
    [15] = { { 1506, 1 } },
    [16] = { { 6978, 2 } },
    [17] = { { 1282, 1 } },
    [18] = { { 1284, 1 } },
    [19] = { { 1286, 1 } },
    [20] = { { 4322, 1 }, { 4296, 3 } },
    [21] = { { 8560, 20 } },
    [22] = { { 8562, 20 } },
    [23] = { { 6970, 10 } },
    [24] = { { 8444, 1 } },
    [25] = { { 6982, 1 } },
    [26] = { { 8446, 1 } },
    [27] = { { 8448, 1 } },
    [28] = { { 8450, 1 } },
    [29] = { { 8550, 1 } },
    [30] = { { 8442, 1 } },
    [31] = { { 144, 1 } },
    [32] = { { 8558, 5 } },
    [33] = { { 1272, 1 } },
    [34] = { { 4326, 1 } },
    [35] = { { 8554, 1 } },
    [36] = { { 4328, 1 } },
    [37] = { { 4330, 1 } },
    [38] = { { 5216, 1 } },
    [39] = { { 5218, 1 } },
    [40] = { { 4300, 1 }, { 4296, 5 } },
    [41] = { { 5214, 1 } },
    [42] = { { 5220, 1 } },
    [43] = { { 7122, 1 } },
    [44] = { { 7652, 1 } },
    [45] = { { 7472, 1 } },
    [46] = { { 4296, 5 } },
    [47] = { { 8558, 10 } },
    [48] = { { 4296, 5 } },
    [49] = { { 4296, 5 } },
    [50] = {
        { u1.WINGS, 1 }
    }
};

local function lunarium(p26: number) -- Line: 157
    return p26 % 10 == 0 and 320 or (p26 % 5 == 0 and 120 or 20);
end;

local u27 = {};

for i = u1.FIRST_REWARD, u1.MAX do
    local v28 = {
        {
            id = u1.LUNARIUM,
            count = i % 10 == 0 and 320 or (i % 5 == 0 and 120 or 20)
        }
    };
    table.insert(v28, {
        count = 5,
        id = v21[i * 2 % #v21 + 1]
    });
    table.insert(v28, {
        count = 5,
        id = v21[(i * 2 + 1) % #v21 + 1]
    });
    local v29 = i;
    local v30 = {};

    for _, v in ipairs(v25[i] or {}) do
        local v31 = {
            id = v[1],
            count = v[2]
        };
        table.insert(v28, v31);
        table.insert(v30, v31);
    end;

    local table_find_ret = table.find(u15, v29);
    local v32;

    if table_find_ret then
        v32 = "Steady Hands " .. v23[table_find_ret] .. ": -1% slip chance";
    else
        v32 = nil;
    end;

    local table_find_ret2 = table.find(u16, v29);

    if table_find_ret2 then
        v32 = "Lucky Charm " .. v23[table_find_ret2] .. ": +5% bonus prize chance";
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

function u1.Reward(p35: number) -- Line: 188
    -- upvalues: u27 (copy)
    return u27[p35];
end;

function u1.Parse(p36) -- Line: 193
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

function u1.Format(p39: table) -- Line: 203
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

function u1.Claimable(p41: number, p42: table) -- Line: 212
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

return u1;