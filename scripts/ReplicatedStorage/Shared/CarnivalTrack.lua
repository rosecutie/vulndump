-- Decompiled with Potassium's decompiler.

local u1 = {
    LUNARIUM = 9508,
    GEMS = 112,
    TICKET = 1898,
    FREE_ICON = 1898,
    TICKETS_PER_LOCK = 5,
    FREE_PER_DAY = 3,
    VERSUS_CP_WINS = 6,
    WAITING_ATTRIBUTE = "CarnivalRewardsWaiting",
    CP_ATTRIBUTE = "CarnivalCP",
    FREE_ATTRIBUTE = "CarnivalFreePlays",
    CP = table.freeze({
        FINISH = 1,
        WIN = 2,
        DRAW = 1,
        FIRST_WIN = 3
    }),
    GAME_KEYS = table.freeze({ "sg", "gg", "cc", "ss", "mm", "bb", "dr" }),
    GAME_NAMES = table.freeze({
        sg = "Shooting Gallery",
        gg = "Growganoth Gulch",
        cc = "Concentration",
        ss = "Spiky Survivor",
        mm = "Mirror Maze",
        bb = "Brutal Bounce",
        dr = "Death Race 5000"
    }),
    KEY_OF = table.freeze({ "sg", "sg", "gg", "gg", "cc", "cc", "ss", "mm", "bb", "dr" }),
    VERSUS = table.freeze({
        ss = true,
        bb = true
    })
};
local u2 = { {
        tier = 1,
        cp = 10,
        lunarium = 30,
        gems = 0,
        free = 0
    }, {
        tier = 2,
        cp = 20,
        lunarium = 0,
        gems = 0,
        free = 2,
        clothing = 1
    }, {
        tier = 3,
        cp = 35,
        lunarium = 50,
        gems = 0,
        free = 0
    }, {
        tier = 4,
        cp = 50,
        lunarium = 0,
        gems = 0,
        free = 2,
        clothing = 2
    }, {
        tier = 5,
        cp = 70,
        lunarium = 80,
        gems = 0,
        free = 0
    }, {
        tier = 6,
        cp = 90,
        lunarium = 0,
        gems = 2000,
        free = 0
    }, {
        tier = 7,
        cp = 110,
        lunarium = 80,
        gems = 0,
        free = 0
    }, {
        tier = 8,
        cp = 130,
        lunarium = 0,
        gems = 3000,
        free = 0
    }, {
        tier = 9,
        cp = 150,
        lunarium = 160,
        gems = 0,
        free = 0
    }, {
        tier = 10,
        cp = 170,
        lunarium = 0,
        gems = 5000,
        free = 0,
        back = true
    } };

for _, v in ipairs(u2) do
    table.freeze(v);
end;

u1.TIERS = table.freeze(u2);
u1.MAX = #u2;
u1.REPEAT_BACK_GEMS = 5000;
u1.REPEAT_CLOTHING_FREE = 1;
u1.BACK_ITEMS = table.freeze({ 2722, 3104, 1936, 4970, 1166, 1550, 4972, 3144, 1672, 3114, 1738, 5738 });
u1.CLOTHING = table.freeze({ { 1122, 1116 }, { 66, 310 }, { 1118, 38 }, { 794, 796 }, { 462, 466 }, { 890, 892 }, { 700, 702 }, { 306, 730 }, { 312, 314 }, { 354, 452 }, { 136, 150 }, { 798, 78 } });

local function civil(p3: number) -- Line: 106
    local v4 = p3 + 719468;
    local v5;

    if v4 >= 0 then
        v5 = v4;
    else
        v5 = v4 - 146096;
    end;

    local v6 = v5 // 146097;
    local v7 = v4 - v6 * 146097;
    local v8 = (v7 - v7 // 1460 + v7 // 36524 - v7 // 146096) // 365;
    local v9 = v7 - (v8 * 365 + v8 // 4 - v8 // 100);
    local v10 = (v9 * 5 + 2) // 153;
    local v11;

    if v10 < 10 then
        v11 = v10 + 3;
    else
        v11 = v10 - 9;
    end;

    return v8 + v6 * 400 + (v11 <= 2 and 1 or 0), v11, v9 - (v10 * 153 + 2) // 5 + 1;
end;

function u1.RotationIndex(p12: number, p13: number) -- Line: 120
    -- upvalues: civil (copy)
    local v14, v15, v16 = civil(p12);

    return (((v14 - 2026) * 12 + (v15 - 12)) * 2 + (v16 <= 15 and 0 or 1)) % p13 + 1;
end;

function u1.BackItem(p17: number) -- Line: 126
    -- upvalues: u1 (copy)
    return u1.BACK_ITEMS[u1.RotationIndex(p17, #u1.BACK_ITEMS)];
end;

function u1.ClothingPiece(p18: number, p19: number) -- Line: 130
    -- upvalues: u1 (copy)
    return u1.CLOTHING[u1.RotationIndex(p18, #u1.CLOTHING)][math.clamp(p19, 1, 2)];
end;

function u1.Tier(p20: number) -- Line: 135
    -- upvalues: u2 (copy)
    return u2[p20];
end;

function u1.Reached(p21: number) -- Line: 140
    -- upvalues: u2 (copy)
    local v22 = 0;

    for _, v in ipairs(u2) do
        if v.cp <= p21 then
            v22 = v.tier;
        end;
    end;

    return v22;
end;

function u1.Parse(p23: string?) -- Line: 149
    -- upvalues: u2 (copy)
    local v24 = {};

    if typeof(p23) ~= "string" then
        return v24;
    end;

    for i in p23:gmatch("%d+") do
        local v25 = tonumber(i);

        if v25 and (v25 >= 1 and v25 <= #u2) then
            v24[v25] = true;
        end;
    end;

    return v24;
end;

function u1.Format(p26: table) -- Line: 159
    local v27 = {};

    for i in pairs(p26) do
        table.insert(v27, i);
    end;

    table.sort(v27);
    local v28 = {};

    for _, v in ipairs(v27) do
        local v29 = tostring(v);
        table.insert(v28, v29);
    end;

    return table.concat(v28, ",");
end;

function u1.Claimable(p30: number, p31: table) -- Line: 169
    -- upvalues: u2 (copy)
    local v32 = {};

    for _, v in ipairs(u2) do
        if v.cp <= p30 and not p31[v.tier] then
            table.insert(v32, v.tier);
        end;
    end;

    return v32;
end;

function u1.NextTier(p33: number) -- Line: 178
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        if p33 < v.cp then
            return v;
        end;
    end;

    return nil;
end;

function u1.Describe(p34: table, p35: number, p36: function) -- Line: 187
    -- upvalues: u1 (copy)
    local v37 = {};

    if p34.lunarium > 0 then
        table.insert(v37, p34.lunarium .. " Lunarium");
    end;

    if p34.free > 0 then
        table.insert(v37, p34.free .. " free plays");
    end;

    if p34.clothing then
        table.insert(v37, p36(u1.ClothingPiece(p35, p34.clothing)));
    end;

    if p34.back then
        table.insert(v37, p36(u1.BackItem(p35)));
    end;

    if p34.gems > 0 then
        local v38 = string.format("%d", p34.gems):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " gems";
        table.insert(v37, v38);
    end;

    return table.concat(v37, " + ");
end;

function u1.Odds(p39: number, p40: number, p41: number, p42: number) -- Line: 208
    local math_clamp_ret = math.clamp(p39, 0, 100);
    local math_clamp_ret2 = math.clamp(p40, 0, 100 - math_clamp_ret);
    local math_clamp_ret3 = math.clamp(p41, 0, 100);
    local v43 = (100 - math_clamp_ret3) / 100;

    return {
        common = math_clamp_ret * v43,
        rare = math_clamp_ret2 * v43,
        ultimate = (100 - math_clamp_ret - math_clamp_ret2) * v43,
        mystery = math_clamp_ret3,
        mysteryEach = p42 <= 0 and 0 or math_clamp_ret3 / p42
    };
end;

function u1.Percent(p44: number) -- Line: 223
    if p44 < 10 then
        local v45 = p44 - math.round(p44);

        if math.abs(v45) >= 0.001 then
            return string.format("%.2f", p44):gsub("0$", "") .. " %";
        end;
    end;

    return string.format("%.1f", p44):gsub("%.0$", "") .. " %";
end;

function u1.NewRecord() -- Line: 254
    return {
        visit = -1,
        cp = 0,
        claimed = "",
        day = -1,
        free = 0,
        extra = 0,
        firsts = "",
        versus = 0,
        wins = 0,
        given = "",
        played = 0,
        won = 0,
        drawn = 0
    };
end;

function u1.Decode(p46) -- Line: 262
    -- upvalues: u1 (copy)
    local v47 = u1.NewRecord();

    if typeof(p46) ~= "table" then
        return v47;
    end;

    local function int(p48: any, p49: number, p50: number, p51: number) -- Line: 265
        if typeof(p48) ~= "number" or p48 ~= p48 then
            return p51;
        end;

        local math_floor_ret = math.floor(p48);

        return math.clamp(math_floor_ret, p49, p50);
    end;

    local function list(p52: any, p53: string, p54: number) -- Line: 269
        return (typeof(p52) ~= "string" or (#p52 > p54 or not p52:match(p53))) and "" or p52;
    end;

    local visit = p46.visit;
    local v55;

    if typeof(visit) == "number" and visit == visit then
        local math_floor_ret = math.floor(visit);
        v55 = math.clamp(math_floor_ret, -1, 10000000);
    else
        v55 = -1;
    end;

    v47.visit = v55;
    local cp = p46.cp;
    local v56;

    if typeof(cp) == "number" and cp == cp then
        local math_floor_ret = math.floor(cp);
        v56 = math.clamp(math_floor_ret, 0, 1000000);
    else
        v56 = 0;
    end;

    v47.cp = v56;
    local claimed = p46.claimed;
    v47.claimed = (typeof(claimed) ~= "string" or (#claimed > 40 or not claimed:match("^[%d,]*$"))) and "" or claimed;
    local owed = p46.owed;
    local v57 = (typeof(owed) ~= "string" or (#owed > 40 or not owed:match("^[%d,]*$"))) and "" or owed;

    if v57 ~= "" then
        v47.owed = v57;
        local owedVisit = p46.owedVisit;
        local v58;

        if typeof(owedVisit) == "number" and owedVisit == owedVisit then
            local math_floor_ret = math.floor(owedVisit);
            v58 = math.clamp(math_floor_ret, -1, 10000000);
        else
            v58 = -1;
        end;

        v47.owedVisit = v58;
    end;

    local day = p46.day;
    local v59;

    if typeof(day) == "number" and day == day then
        local math_floor_ret = math.floor(day);
        v59 = math.clamp(math_floor_ret, -1, 10000000);
    else
        v59 = -1;
    end;

    v47.day = v59;
    local free = p46.free;
    local v60;

    if typeof(free) == "number" and free == free then
        local math_floor_ret = math.floor(free);
        v60 = math.clamp(math_floor_ret, 0, 1000);
    else
        v60 = 0;
    end;

    v47.free = v60;
    local extra = p46.extra;
    local v61;

    if typeof(extra) == "number" and extra == extra then
        local math_floor_ret = math.floor(extra);
        v61 = math.clamp(math_floor_ret, 0, 1000);
    else
        v61 = 0;
    end;

    v47.extra = v61;
    local firsts = p46.firsts;
    v47.firsts = (typeof(firsts) ~= "string" or (#firsts > 40 or not firsts:match("^[%a,]*$"))) and "" or firsts;
    local versus = p46.versus;
    local v62;

    if typeof(versus) == "number" and versus == versus then
        local math_floor_ret = math.floor(versus);
        v62 = math.clamp(math_floor_ret, 0, 10000);
    else
        v62 = 0;
    end;

    v47.versus = v62;
    local wins = p46.wins;
    local v63;

    if typeof(wins) == "number" and wins == wins then
        local math_floor_ret = math.floor(wins);
        v63 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v63 = 0;
    end;

    v47.wins = v63;
    local given = p46.given;
    v47.given = (typeof(given) ~= "string" or (#given > 2000 or not given:match("^[%d,]*$"))) and "" or given;
    local played = p46.played;
    local v64;

    if typeof(played) == "number" and played == played then
        local math_floor_ret = math.floor(played);
        v64 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v64 = 0;
    end;

    v47.played = v64;
    local won = p46.won;
    local v65;

    if typeof(won) == "number" and won == won then
        local math_floor_ret = math.floor(won);
        v65 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v65 = 0;
    end;

    v47.won = v65;
    local drawn = p46.drawn;
    local v66;

    if typeof(drawn) == "number" and drawn == drawn then
        local math_floor_ret = math.floor(drawn);
        v66 = math.clamp(math_floor_ret, 0, 1000000000);
    else
        v66 = 0;
    end;

    v47.drawn = v66;

    if p46.migrated == true then
        v47.migrated = true;
    end;

    return v47;
end;

function u1.HasGiven(p67: table, p68: number) -- Line: 294
    for i in p67.given:gmatch("%d+") do
        if tonumber(i) == p68 then
            return true;
        end;
    end;

    return false;
end;

return u1;