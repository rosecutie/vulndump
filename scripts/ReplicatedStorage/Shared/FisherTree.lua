-- Decompiled with Potassium's decompiler.

local u1 = {
    BRANCHES = { "patience", "finesse", "fortune" },
    BRANCH_NAMES = {
        patience = "Patience",
        finesse = "Finesse",
        fortune = "Fortune"
    },
    RESPEC_BASE = 2500,
    RESPEC_MAX = 20000,
    RESPEC_COOLDOWN = 86400
};

local function pct(p2: number) -- Line: 39
    return string.format("%d%%", (math.round(p2 * 100)));
end;

local u18 = {
    {
        key = "qb",
        icon = 2914,
        name = "Quick Bites",
        branch = "patience",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p3) -- Line: 46, Name: text
            return "Fish bite " .. string.format("%d%%", (math.round(0.05 * p3 * 100))) .. " sooner.";
        end
    },
    {
        key = "ke",
        icon = 1252,
        name = "Keen Eye",
        branch = "patience",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p4) -- Line: 48, Name: text
            return string.format("%.2f s longer to hook a bite.", 0.12 * p4);
        end
    },
    {
        key = "bs",
        icon = 3018,
        name = "Bait Saver",
        branch = "patience",
        tier = 2,
        ranks = 4,
        cost = 2,
        level = 10,

        text = function(p5) -- Line: 50, Name: text
            return string.format("%d%%", (math.round(0.03 * p5 * 100))) .. " chance a cast keeps its bait.";
        end
    },
    {
        key = "cw",
        icon = 822,
        name = "Calm Waters",
        branch = "patience",
        tier = 3,
        ranks = 2,
        cost = 2,
        level = 20,

        text = function(p6) -- Line: 52, Name: text
            return p6 >= 2 and "At most 1 fake nibble, and your first early tap each cast is forgiven." or "At most 2 fake nibbles before a bite.";
        end
    },
    {
        key = "tm",
        icon = 3044,
        name = "Tackle Master",
        branch = "patience",
        tier = 4,
        ranks = 1,
        cost = 3,
        level = 30,

        text = function() -- Line: 57, Name: text
            return "Tackle Boxes you collect refill in 8 hours instead of 12.";
        end
    },
    {
        key = "pa",
        icon = 8966,
        name = "Patient Angler",
        branch = "patience",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 40,

        text = function() -- Line: 59, Name: text
            return "After a missed bite, the next one comes in 1 to 2 seconds.";
        end
    },
    {
        key = "wz",
        icon = 3008,
        name = "Wide Zone",
        branch = "finesse",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p7) -- Line: 62, Name: text
            return "The green zone is " .. string.format("%d%%", (math.round(0.04 * p7 * 100))) .. " wider.";
        end
    },
    {
        key = "rc",
        icon = 32,
        name = "Rod Care",
        branch = "finesse",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p8) -- Line: 64, Name: text
            return string.format("%d%%", (math.round(0.1 * p8 * 100))) .. " chance a cast doesn\'t wear your rod.";
        end
    },
    {
        key = "sl",
        icon = 1528,
        name = "Strong Line",
        branch = "finesse",
        tier = 2,
        ranks = 3,
        cost = 2,
        level = 10,

        text = function(p9) -- Line: 66, Name: text
            return string.format("The line holds %.2f s longer at full tension.", 0.15 * p9);
        end
    },
    {
        key = "sr",
        icon = 1482,
        name = "Steady Reel",
        branch = "finesse",
        tier = 2,
        ranks = 3,
        cost = 2,
        level = 10,

        text = function(p10) -- Line: 68, Name: text
            return string.format("A PERFECT allows %.2f s more out of the zone.", 0.15 * p10);
        end
    },
    {
        key = "fr",
        icon = 4988,
        name = "Fast Reel",
        branch = "finesse",
        tier = 3,
        ranks = 3,
        cost = 2,
        level = 20,

        text = function(p11) -- Line: 70, Name: text
            return "The catch meter fills " .. string.format("%d%%", (math.round(0.05 * p11 * 100))) .. " faster.";
        end
    },
    {
        key = "tt",
        icon = 3024,
        name = "Tire Them Out",
        branch = "finesse",
        tier = 4,
        ranks = 2,
        cost = 3,
        level = 30,

        text = function(p12) -- Line: 72, Name: text
            return "Strong and monster fish pull and surge " .. string.format("%d%%", (math.round(0.07 * p12 * 100))) .. " less.";
        end
    },
    {
        key = "mt",
        icon = 6258,
        name = "Master\'s Touch",
        branch = "finesse",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 50,

        text = function() -- Line: 74, Name: text
            return "A PERFECT adds 25% lb instead of 15%.";
        end
    },
    {
        key = "hh",
        icon = 3036,
        name = "Heavy Hauls",
        branch = "fortune",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p13) -- Line: 77, Name: text
            return "Fish weigh " .. string.format("%d%%", (math.round(0.02 * p13 * 100))) .. " more (never past their top weight).";
        end
    },
    {
        key = "cl",
        icon = 3016,
        name = "Clean Lines",
        branch = "fortune",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p14) -- Line: 79, Name: text
            return string.format("%d%% fewer junk catches (20%% becomes %d%%).", 2 * p14, 20 - 2 * p14);
        end
    },
    {
        key = "tw",
        icon = 5448,
        name = "Trophy Waters",
        branch = "fortune",
        tier = 2,
        ranks = 4,
        cost = 2,
        level = 10,

        text = function(p15) -- Line: 81, Name: text
            return "Fish of 150 lb and up turn up " .. string.format("%d%%", (math.round(0.1 * p15 * 100))) .. " more often.";
        end
    },
    {
        key = "dc",
        icon = 5100,
        name = "Double Catch",
        branch = "fortune",
        tier = 3,
        ranks = 3,
        cost = 2,
        level = 20,

        text = function(p16) -- Line: 83, Name: text
            return string.format("%d%%", (math.round(0.02 * p16 * 100))) .. " chance to land a second fish of the same kind.";
        end
    },
    {
        key = "mb",
        icon = 9752,
        name = "Message in a Bottle",
        branch = "fortune",
        tier = 4,
        ranks = 2,
        cost = 3,
        level = 30,

        text = function(p17) -- Line: 85, Name: text
            return string.format("%d%%", (math.round(0.1 * p17 * 100))) .. " of junk catches turn into a Wiggly Worm.";
        end
    },
    {
        key = "th",
        icon = 394,
        name = "Trophy Hunter",
        branch = "fortune",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 45,

        text = function() -- Line: 87, Name: text
            return "+50% Fishing XP on fish at 80% of their top weight or more, and a new species pays double.";
        end
    }
};
u1.NODES = u18;
local u19 = {};
local u20 = { 2, 10, 20, 30 };

for _, v in ipairs(u18) do
    u19[v.key] = v;
end;

function u1.Node(p21: string) -- Line: 94
    -- upvalues: u19 (copy)
    return u19[p21];
end;

function u1.Points(p22: number) -- Line: 99
    return p22 < 2 and 0 or p22 - 1 + p22 // 10;
end;

function u1.TierLevel(p23: number) -- Line: 105
    -- upvalues: u20 (copy)
    return u20[math.clamp(p23, 1, #u20)];
end;

function u1.Parse(p24) -- Line: 110
    -- upvalues: u19 (copy)
    local v25 = {};

    if typeof(p24) ~= "string" then
        return v25;
    end;

    for i, v in p24:gmatch("(%a+):(%d+)") do
        local v26 = u19[i];
        local v27 = tonumber(v);

        if v26 and (v27 and v27 >= 1) then
            v25[i] = math.min(v27, v26.ranks);
        end;
    end;

    return v25;
end;

function u1.Format(p28: table) -- Line: 121
    -- upvalues: u18 (copy)
    local v29 = {};

    for _, v in ipairs(u18) do
        local v30 = p28[v.key];

        if v30 and v30 > 0 then
            table.insert(v29, v.key .. ":" .. v30);
        end;
    end;

    return table.concat(v29, ",");
end;

function u1.Spent(p31: table) -- Line: 131
    -- upvalues: u19 (copy)
    local v32 = 0;

    for i, v in pairs(p31) do
        local v33 = u19[i];

        if v33 then
            v32 = v32 + v33.cost * v;
        end;
    end;

    return v32;
end;

local function spentBelow(p34: table, p35: string, p36: number) -- Line: 141
    -- upvalues: u19 (copy)
    local v37 = 0;

    for i, v in pairs(p34) do
        local v38 = u19[i];

        if v38 and (v38.branch == p35 and v38.tier < p36) then
            v37 = v37 + v38.cost * v;
        end;
    end;

    return v37;
end;

u1.SpentBelow = spentBelow;

function u1.Needed(p39: table) -- Line: 152
    return (p39.tier - 1) * 5;
end;

function u1.CanLearn(p40: number, p41: table, p42: string) -- Line: 157
    -- upvalues: u19 (copy), u1 (copy), spentBelow (copy)
    local v43 = u19[p42];

    if not v43 then
        return false, "That skill doesn\'t exist.";
    end;

    if (p41[p42] or 0) >= v43.ranks then
        return false, v43.name .. " is already at its top rank.";
    end;

    if p40 < v43.level then
        return false, string.format("%s unlocks at Fishing level %d.", v43.name, v43.level);
    end;

    local v44 = u1.Needed(v43);

    if spentBelow(p41, v43.branch, v43.tier) < v44 then
        return false, string.format("Spend %d points in %s\'s earlier skills first.", v44, u1.BRANCH_NAMES[v43.branch]);
    end;

    local v45 = u1.Points(p40) - u1.Spent(p41);

    if v45 < v43.cost then
        return false, string.format("%s needs %d point%s; you have %d.", v43.name, v43.cost, v43.cost == 1 and "" or "s", v45);
    end;

    return true, nil;
end;

function u1.RespecCost(p46: number) -- Line: 175
    -- upvalues: u1 (copy)
    return p46 <= 0 and 0 or math.min(u1.RESPEC_MAX, u1.RESPEC_BASE * 2 ^ (p46 - 1));
end;

function u1.Effects(u47: table) -- Line: 204
    local function r(p48: string) -- Line: 205
        -- upvalues: u47 (copy)
        return u47[p48] or 0;
    end;

    return {
        biteMult = 1 - (u47.qb or 0) * 0.05,
        windowAdd = (u47.ke or 0) * 0.12,
        baitSave = (u47.bs or 0) * 0.03,
        nibbleMax = 3 - (u47.cw or 0),
        forgive = (u47.cw or 0) >= 2,
        tackleHours = (u47.tm or 0) > 0 and 8 or 12,
        quickRebite = (u47.pa or 0) > 0,
        zoneMult = (u47.wz or 0) * 0.04 + 1,
        wearSkip = (u47.rc or 0) * 0.1,
        snapAdd = (u47.sl or 0) * 0.15,
        perfectSlack = (u47.sr or 0) * 0.15,
        fillMult = (u47.fr or 0) * 0.05 + 1,
        tireMult = 1 - (u47.tt or 0) * 0.07,
        perfectBonus = (u47.mt or 0) > 0 and 0.25 or 0.15,
        lbMult = (u47.hh or 0) * 0.02 + 1,
        junkCut = (u47.cl or 0) * 0.02,
        trophyMult = (u47.tw or 0) * 0.1 + 1,
        doubleChance = (u47.dc or 0) * 0.02,
        bottleChance = (u47.mb or 0) * 0.1,
        trophyHunter = (u47.th or 0) > 0
    };
end;

function u1.OddsMods(p49: table) -- Line: 231
    return (p49.junkCut > 0 or p49.trophyMult > 1) and {
        junkCut = p49.junkCut,
        trophyMult = p49.trophyMult
    } or nil;
end;

return u1;