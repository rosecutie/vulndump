-- Decompiled with Potassium's decompiler.

local u1 = {
    BRANCHES = { "beam", "trap", "ecto" },
    BRANCH_NAMES = {
        beam = "Beam",
        trap = "Trapping",
        ecto = "Ectology"
    },
    RESPEC_BASE = 2500,
    RESPEC_MAX = 20000,
    RESPEC_COOLDOWN = 86400,
    TITLE = "Ghost Traces",
    LEVEL_NAME = "Ghost Hunter level"
};

local function pct(p2: number) -- Line: 32
    return string.format("%d%%", (math.round(p2 * 100)));
end;

local u17 = {
    {
        key = "lb",
        icon = 3716,
        name = "Long Beam",
        branch = "beam",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p3) -- Line: 39, Name: text
            return "Your beam grabs ghosts " .. string.format("%d%%", (math.round(0.08 * p3 * 100))) .. " further from its line.";
        end
    },
    {
        key = "sp",
        icon = 3714,
        name = "Strong Pull",
        branch = "beam",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p4) -- Line: 41, Name: text
            return "Ghosts you drag fly " .. string.format("%d%%", (math.round(0.1 * p4 * 100))) .. " faster.";
        end
    },
    {
        key = "tl",
        icon = 6084,
        name = "Tractor Lock",
        branch = "beam",
        tier = 2,
        ranks = 3,
        cost = 2,
        level = 10,

        text = function(p5) -- Line: 43, Name: text
            return string.format("A ghost you drag hangs still %.2f s longer.", 0.25 * p5);
        end
    },
    {
        key = "oc",
        icon = 6090,
        name = "Overcharge",
        branch = "beam",
        tier = 3,
        ranks = 3,
        cost = 2,
        level = 20,

        text = function(p6) -- Line: 45, Name: text
            return "A boss in a field with a node you powered takes " .. string.format("%d%%", (math.round(0.05 * p6 * 100))) .. " more.";
        end
    },
    {
        key = "gr",
        icon = 6086,
        name = "Grounded",
        branch = "beam",
        tier = 4,
        ranks = 1,
        cost = 3,
        level = 30,

        text = function() -- Line: 47, Name: text
            return "Ghosts you\'re dragging can\'t slime you or get in your head.";
        end
    },
    {
        key = "tb",
        icon = 8496,
        name = "Ghost Tamer",
        branch = "beam",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 40,

        text = function() -- Line: 49, Name: text
            return "Ghosts you drag stay put twice as long, and bosses you beam slow down.";
        end
    },
    {
        key = "wm",
        icon = 3720,
        name = "Wide Mouth",
        branch = "trap",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p7) -- Line: 52, Name: text
            return "Your jars catch " .. string.format("%d%%", (math.round(0.08 * p7 * 100))) .. " wider.";
        end
    },
    {
        key = "qs",
        icon = 3722,
        name = "Quick Seal",
        branch = "trap",
        tier = 1,
        ranks = 3,
        cost = 1,
        level = 2,

        text = function(p8) -- Line: 54, Name: text
            return string.format("Your jars open %.1f s sooner.", 0.3 * p8);
        end
    },
    {
        key = "lv",
        icon = 3724,
        name = "Long Vacuum",
        branch = "trap",
        tier = 2,
        ranks = 3,
        cost = 2,
        level = 10,

        text = function(p9) -- Line: 56, Name: text
            return string.format("Your jars stay open %.1f s longer.", 0.5 * p9);
        end
    },
    {
        key = "js",
        icon = 3730,
        name = "Jar Saver",
        branch = "trap",
        tier = 2,
        ranks = 4,
        cost = 2,
        level = 10,

        text = function(p10) -- Line: 58, Name: text
            return string.format("%d%%", (math.round(0.04 * p10 * 100))) .. " chance a jar you set comes back if it catches nothing.";
        end
    },
    {
        key = "nt",
        icon = 6084,
        name = "Node Tech",
        branch = "trap",
        tier = 3,
        ranks = 2,
        cost = 2,
        level = 20,

        text = function(p11) -- Line: 60, Name: text
            return string.format("Nodes you power stay lit %d s longer.", 10 * p11);
        end
    },
    {
        key = "db",
        icon = 6080,
        name = "Double Bottle",
        branch = "trap",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 45,

        text = function() -- Line: 62, Name: text
            return "10% chance a catch gives a second ghost in a jar.";
        end
    },
    {
        key = "gf",
        icon = 3728,
        name = "Goo Finder",
        branch = "ecto",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p12) -- Line: 65, Name: text
            return "+" .. string.format("%d%%", (math.round(0.05 * p12 * 100))) .. " Ectoplasm chance on catches.";
        end
    },
    {
        key = "sg",
        icon = 112,
        name = "Spirit Gems",
        branch = "ecto",
        tier = 1,
        ranks = 4,
        cost = 1,
        level = 2,

        text = function(p13) -- Line: 67, Name: text
            return "+" .. string.format("%d%%", (math.round(0.1 * p13 * 100))) .. " gems from ghost catches and Ghost Bounties.";
        end
    },
    {
        key = "sf",
        icon = 3718,
        name = "Slime Proof",
        branch = "ecto",
        tier = 2,
        ranks = 3,
        cost = 2,
        level = 10,

        text = function(p14) -- Line: 69, Name: text
            return string.format("Slime and frost wear off %d s sooner.", p14);
        end
    },
    {
        key = "cm",
        icon = 6092,
        name = "Clear Mind",
        branch = "ecto",
        tier = 2,
        ranks = 2,
        cost = 2,
        level = 10,

        text = function(p15) -- Line: 71, Name: text
            return string.format("Mind Control lasts %.1f s less.", 1.5 * p15);
        end
    },
    {
        key = "gs",
        icon = 242,
        name = "Golden Sense",
        branch = "ecto",
        tier = 3,
        ranks = 3,
        cost = 2,
        level = 20,

        text = function(p16) -- Line: 73, Name: text
            return "Golden Ghosts come " .. string.format("%d%%", (math.round(0.1 * p16 * 100))) .. " more often to worlds you\'re in.";
        end
    },
    {
        key = "gw",
        icon = 6064,
        name = "Ghost Whisperer",
        branch = "ecto",
        tier = 5,
        ranks = 1,
        cost = 5,
        level = 50,

        text = function() -- Line: 75, Name: text
            return "Wandering Spirits come to the worlds you\'re in twice as often.";
        end
    }
};
u1.NODES = u17;
local u18 = {};
local u19 = { 2, 10, 20, 30 };

for _, v in ipairs(u17) do
    u18[v.key] = v;
end;

function u1.Node(p20: string) -- Line: 82
    -- upvalues: u18 (copy)
    return u18[p20];
end;

function u1.Points(p21: number) -- Line: 86
    return p21 < 2 and 0 or p21 - 1 + p21 // 10;
end;

function u1.TierLevel(p22: number) -- Line: 91
    -- upvalues: u19 (copy)
    return u19[math.clamp(p22, 1, #u19)];
end;

function u1.Parse(p23) -- Line: 95
    -- upvalues: u18 (copy)
    local v24 = {};

    if typeof(p23) ~= "string" then
        return v24;
    end;

    for i, v in p23:gmatch("(%a+):(%d+)") do
        local v25 = u18[i];
        local v26 = tonumber(v);

        if v25 and (v26 and v26 >= 1) then
            v24[i] = math.min(v26, v25.ranks);
        end;
    end;

    return v24;
end;

function u1.Format(p27: table) -- Line: 106
    -- upvalues: u17 (copy)
    local v28 = {};

    for _, v in ipairs(u17) do
        local v29 = p27[v.key];

        if v29 and v29 > 0 then
            table.insert(v28, v.key .. ":" .. v29);
        end;
    end;

    return table.concat(v28, ",");
end;

function u1.Spent(p30: table) -- Line: 115
    -- upvalues: u18 (copy)
    local v31 = 0;

    for i, v in pairs(p30) do
        local v32 = u18[i];

        if v32 then
            v31 = v31 + v32.cost * v;
        end;
    end;

    return v31;
end;

local function spentBelow(p33: table, p34: string, p35: number) -- Line: 124
    -- upvalues: u18 (copy)
    local v36 = 0;

    for i, v in pairs(p33) do
        local v37 = u18[i];

        if v37 and (v37.branch == p34 and v37.tier < p35) then
            v36 = v36 + v37.cost * v;
        end;
    end;

    return v36;
end;

u1.SpentBelow = spentBelow;

function u1.Needed(p38: table) -- Line: 134
    return (p38.tier - 1) * 5;
end;

function u1.CanLearn(p39: number, p40: table, p41: string) -- Line: 138
    -- upvalues: u18 (copy), u1 (copy), spentBelow (copy)
    local v42 = u18[p41];

    if not v42 then
        return false, "That skill doesn\'t exist.";
    end;

    if (p40[p41] or 0) >= v42.ranks then
        return false, v42.name .. " is already at its top rank.";
    end;

    if p39 < v42.level then
        return false, string.format("%s unlocks at Ghost Hunter level %d.", v42.name, v42.level);
    end;

    local v43 = u1.Needed(v42);

    if spentBelow(p40, v42.branch, v42.tier) < v43 then
        return false, string.format("Spend %d points in %s\'s earlier skills first.", v43, u1.BRANCH_NAMES[v42.branch]);
    end;

    local v44 = u1.Points(p39) - u1.Spent(p40);

    if v44 < v42.cost then
        return false, string.format("%s needs %d point%s; you have %d.", v42.name, v42.cost, v42.cost == 1 and "" or "s", v44);
    end;

    return true, nil;
end;

function u1.RespecCost(p45: number) -- Line: 155
    -- upvalues: u1 (copy)
    return p45 <= 0 and 0 or math.min(u1.RESPEC_MAX, u1.RESPEC_BASE * 2 ^ (p45 - 1));
end;

function u1.Effects(u46: table) -- Line: 181
    local function r(p47: string) -- Line: 182
        -- upvalues: u46 (copy)
        return u46[p47] or 0;
    end;

    return {
        beamReach = (u46.lb or 0) * 0.08 + 1,
        pullSpeed = (u46.sp or 0) * 0.1 + 1,
        hoverAdd = (u46.tl or 0) * 0.25,
        overcharge = (u46.oc or 0) * 0.05,
        grounded = (u46.gr or 0) > 0,
        tamer = (u46.tb or 0) > 0,
        mouthMult = (u46.wm or 0) * 0.08 + 1,
        openSooner = (u46.qs or 0) * 0.3,
        openLonger = (u46.lv or 0) * 0.5,
        jarSave = (u46.js or 0) * 0.04,
        nodeAdd = (u46.nt or 0) * 10,
        doubleBottle = (u46.db or 0) > 0 and 0.1 or 0,
        ectoAdd = (u46.gf or 0) * 0.05,
        gemMult = (u46.sg or 0) * 0.1 + 1,
        slimeCut = u46.sf or 0,
        mindCut = (u46.cm or 0) * 1.5,
        goldenMult = (u46.gs or 0) * 0.1 + 1,
        whisperer = (u46.gw or 0) > 0
    };
end;

return u1;