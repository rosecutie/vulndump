-- Decompiled with Potassium's decompiler.

local u1 = {
    MEMBER = 0,
    ELDER = 1,
    CO_LEADER = 2,
    LEADER = 3,
    RANK_NAMES = table.freeze({
        [0] = "Member",
        [1] = "Elder",
        [2] = "Co-Leader",
        [3] = "Leader"
    }),
    RANK_TAGS = table.freeze({
        [0] = "",
        [1] = "GE",
        [2] = "GC",
        [3] = "GL"
    }),
    MAX_LEVEL = 30,
    MEMBERS_PER_LEVEL = 5
};
local u2 = {
    {
        xp = 405000,
        gems = 100000
    },
    {
        xp = 1215000,
        gems = 125000
    },
    {
        xp = 2430000,
        gems = 150000
    },
    {
        xp = 4050000,
        gems = 200000
    },
    {
        xp = 7290000,
        gems = 250000
    },
    {
        xp = 11430000,
        gems = 300000
    },
    {
        xp = 16200000,
        gems = 350000
    },
    {
        xp = 21870000,
        gems = 400000
    },
    {
        xp = 28350000,
        gems = 500000
    },
    {
        xp = 38700000,
        gems = 600000
    },
    {
        xp = 48600000,
        gems = 700000
    },
    {
        xp = 60547500,
        gems = 800000
    },
    {
        xp = 73710000,
        gems = 900000
    },
    {
        xp = 91125000,
        gems = 1000000
    },
    {
        xp = 111702500,
        gems = 1100000
    },
    {
        xp = 139695000,
        gems = 1200000
    },
    {
        xp = 168265000,
        gems = 1300000
    },
    {
        xp = 184827500,
        gems = 1400000
    },
    {
        xp = 279960000,
        gems = 1500000
    },
    {
        xp = 351655000,
        gems = 1600000
    },
    {
        xp = 411655000,
        gems = 1700000
    },
    {
        xp = 451655000,
        gems = 1800000
    },
    {
        xp = 511655000,
        gems = 1900000
    },
    {
        xp = 551655000,
        gems = 2000000
    },
    {
        xp = 611655000,
        gems = 2100000
    },
    {
        xp = 651655000,
        gems = 2200000
    },
    {
        xp = 711655000,
        gems = 2300000
    },
    {
        xp = 751655000,
        gems = 2400000
    },
    {
        xp = 911655000,
        gems = 2500000
    }
};

for _, v in ipairs(u2) do
    table.freeze(v);
end;

table.freeze(u2);

function u1.Upgrade(p3: number) -- Line: 76
    -- upvalues: u2 (copy)
    return u2[math.floor(p3)];
end;

function u1.Cap(p4: number) -- Line: 81
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p4);

    return math.clamp(math_floor_ret, 1, u1.MAX_LEVEL) * u1.MEMBERS_PER_LEVEL;
end;

u1.CREATE_GEMS = 75000;
u1.CREATE_LEVEL = 10;
u1.NAME_MIN = 3;
u1.NAME_MAX = 15;
u1.STATEMENT_MAX = 40;
u1.NOTEBOOK_MAX = 128;
u1.CHAT_MAX = 120;
u1.LOG_MAX = 20;
u1.INVITE_SECONDS = 259200;
u1.INVITES_MAX = 5;
u1.MASCOT_LEVEL = 3;
u1.MASCOT_FIRST_GEMS = 100000;
u1.MASCOT_CHANGE_GEMS = 250000;

function u1.NameProblem(p5) -- Line: 100
    -- upvalues: u1 (copy)
    if typeof(p5) ~= "string" then
        return "Enter a guild name.";
    end;

    if #p5 < u1.NAME_MIN or #p5 > u1.NAME_MAX then
        return string.format("Guild names are %d to %d characters long.", u1.NAME_MIN, u1.NAME_MAX);
    end;

    return p5:find("[^%w]") and "Guild names use letters and numbers only." or nil;
end;

function u1.NameKey(p6: string) -- Line: 110
    return p6:lower();
end;

function u1.CleanText(p7: any, p8: number) -- Line: 116
    if typeof(p7) ~= "string" then
        return "";
    end;

    local v9 = p7:gsub("[%c]", " "):gsub("`", ""):gsub("%s+", " "):match("^%s*(.-)%s*$") or "";

    if utf8.len(v9) == nil then
        return "";
    end;

    if p8 < utf8.len(v9) then
        local utf8_offset_ret = utf8.offset(v9, p8 + 1);

        if utf8_offset_ret then
            v9 = v9:sub(1, utf8_offset_ret - 1);
        end;
    end;

    return v9;
end;

function u1.RankName(p10: number) -- Line: 128
    -- upvalues: u1 (copy)
    return u1.RANK_NAMES[p10] or "Member";
end;

function u1.Label(p11: string, p12: number) -- Line: 133
    -- upvalues: u1 (copy)
    local v13 = u1.RANK_TAGS[p12];

    if v13 and v13 ~= "" then
        return p11 .. " (" .. v13 .. ")";
    end;

    return p11;
end;

function u1.CanInvite(p14: number) -- Line: 138
    -- upvalues: u1 (copy)
    return u1.ELDER <= p14;
end;

function u1.CanEditText(p15: number) -- Line: 143
    -- upvalues: u1 (copy)
    return u1.CO_LEADER <= p15;
end;

function u1.IsLeader(p16: number) -- Line: 148
    -- upvalues: u1 (copy)
    return p16 == u1.LEADER;
end;

function u1.LockAccess(p17) -- Line: 154
    -- upvalues: u1 (copy)
    if typeof(p17) == "number" and (p17 % 1 == 0 and (p17 >= u1.MEMBER and u1.LEADER >= p17)) then
        return p17;
    end;

    return u1.LEADER;
end;

u1.LOCK_ACCESS_NAMES = table.freeze({
    [0] = "All members",
    [1] = "Elders and up",
    [2] = "Co-Leaders and up",
    [3] = "Leader only"
});

function u1.LockAccessName(p18) -- Line: 165
    -- upvalues: u1 (copy)
    return u1.LOCK_ACCESS_NAMES[u1.LockAccess(p18)];
end;

function u1.CanBuildHome(p19: number, p20: any) -- Line: 169
    -- upvalues: u1 (copy)
    return u1.LockAccess(p20) <= p19;
end;

function u1.CanKick(p21: number, p22: number) -- Line: 174
    -- upvalues: u1 (copy)
    local v23;

    if u1.ELDER <= p21 then
        v23 = p22 < p21;
    else
        v23 = false;
    end;

    return v23;
end;

function u1.PromoteTo(p24: number, p25: number) -- Line: 179
    -- upvalues: u1 (copy)
    if p24 == u1.LEADER and (p25 == u1.MEMBER or p25 == u1.ELDER) then
        return p25 + 1;
    end;

    if p24 == u1.CO_LEADER and p25 == u1.MEMBER then
        return u1.ELDER;
    end;

    return nil;
end;

function u1.DemoteTo(p26: number, p27: number) -- Line: 188
    -- upvalues: u1 (copy)
    if p26 == u1.LEADER and (p27 == u1.CO_LEADER or p27 == u1.ELDER) then
        return p27 - 1;
    end;

    return nil;
end;

return table.freeze(u1);