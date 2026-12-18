-- Decompiled with Potassium's decompiler.

local GrowtopiaText = require(script.Parent.GrowtopiaText);
local ItemAtlas = require(script.Parent.ItemAtlas);
local u1 = {
    EVENT = "winterfest",
    ICON = 5318,
    GEMS_ICON = 112,
    LUNARIUM_ICON = 9508,
    WAITING_ATTRIBUTE = "CalendarWaiting",
    DAY = 86400
};

local function amountOf(p2: number?, p3: number?) -- Line: 38
    return (typeof(p3) ~= "number" or p3 <= 0) and 0 or math.floor(p3);
end;

u1.DOORS = table.freeze({
    {
        text = "Break 100 blocks",
        target = 100,
        event = "break",
        icon = 98,
        reward = {
            items = { {
                    id = 1380,
                    count = 1
                } }
        }
    },
    {
        text = "Plant 20 seeds",
        target = 20,
        event = "plant",
        icon = 3,
        reward = {
            gems = 500,
            items = {}
        }
    },
    {
        text = "Harvest 10 trees",
        target = 10,
        event = "harvest",
        icon = 676,
        reward = {
            items = { {
                    id = 1502,
                    count = 1
                } }
        }
    },
    {
        text = "Place 100 blocks",
        target = 100,
        event = "place",
        icon = 2,
        reward = {
            items = { {
                    id = 3254,
                    count = 1
                } }
        }
    },
    {
        text = "Earn 1,500 XP",
        target = 1500,
        event = "xp",
        icon = 1488,
        count = amountOf,
        reward = {
            gems = 500,
            items = { {
                    id = 5420,
                    count = 1
                } }
        }
    },
    {
        text = "Donate to the Stuff-4-Toys box",
        target = 1,
        event = "s4t",
        icon = 4264,
        note = "It\'s in GROWCH. Wrench it and donate any tradeable item with rarity.",
        reward = {
            items = { {
                    id = 4274,
                    count = 1
                } }
        }
    },
    {
        text = "Splice 2 seeds",
        target = 2,
        event = "splice",
        icon = 7046,
        note = "Plant a different seed on a freshly planted one to splice them.",
        reward = {
            items = { {
                    id = 4276,
                    count = 1
                } }
        }
    },
    {
        text = "Break 250 blocks",
        target = 250,
        event = "break",
        icon = 98,
        reward = {
            gems = 1000,
            items = {}
        }
    },
    {
        text = "Harvest 20 trees",
        target = 20,
        event = "harvest",
        icon = 676,
        reward = {
            items = { {
                    id = 1444,
                    count = 1
                } }
        }
    },
    {
        text = "Earn 3,000 XP",
        target = 3000,
        event = "xp",
        icon = 1488,
        count = amountOf,
        reward = {
            items = { {
                    id = 5418,
                    count = 1
                } }
        }
    },
    {
        text = "Place 200 blocks",
        target = 200,
        event = "place",
        icon = 2,
        reward = {
            gems = 500,
            items = { {
                    id = 1360,
                    count = 1
                } }
        }
    },
    {
        text = "Give a Winter Gift",
        target = 1,
        event = "wintergift",
        icon = 1360,
        note = "Use one on the Growch in GROWCH, or on another player. Yesterday\'s gift works.",
        reward = {
            lunarium = 100,
            items = { {
                    id = 7412,
                    count = 1
                } }
        }
    }
});

local function clampInt(p4: number?, p5: number, p6: number) -- Line: 78
    if typeof(p4) ~= "number" or p4 ~= p4 then
        return p5;
    end;

    local math_floor_ret = math.floor(p4);

    return math.clamp(math_floor_ret, p5, p6);
end;

function u1.FromValues(p7: table, p8: number) -- Line: 84
    -- upvalues: u1 (copy)
    local v9 = #u1.DOORS;

    if p7.cy ~= p8 then
        return {
            unlocked = 0,
            claimed = 0,
            lastDay = 0,
            progress = 0,
            season = p8
        };
    end;

    local cu = p7.cu;
    local v10;

    if typeof(cu) == "number" and cu == cu then
        local math_floor_ret = math.floor(cu);
        v10 = math.clamp(math_floor_ret, 0, v9);
    else
        v10 = 0;
    end;

    local cn = p7.cn;
    local v11;

    if typeof(cn) == "number" and cn == cn then
        local math_floor_ret = math.floor(cn);
        v11 = math.clamp(math_floor_ret, 0, v10);
    else
        v11 = 0;
    end;

    local v12 = {
        season = p8,
        unlocked = v10,
        claimed = v11
    };
    local cd = p7.cd;
    local v13;

    if typeof(cd) == "number" and cd == cd then
        local math_floor_ret = math.floor(cd);
        v13 = math.clamp(math_floor_ret, 0, 10000000);
    else
        v13 = 0;
    end;

    v12.lastDay = v13;
    local cp = p7.cp;
    local v14;

    if typeof(cp) == "number" and cp == cp then
        local math_floor_ret = math.floor(cp);
        v14 = math.clamp(math_floor_ret, 0, 10000000);
    else
        v14 = 0;
    end;

    v12.progress = v14;

    return v12;
end;

function u1.ToValues(p15: table, p16: table) -- Line: 95
    local unlocked = p15.unlocked;
    local claimed = p15.claimed;
    local lastDay = p15.lastDay;
    local progress = p15.progress;
    p16.cy = p15.season;
    p16.cu = unlocked;
    p16.cn = claimed;
    p16.cd = lastDay;
    p16.cp = progress;
end;

function u1.Parse(p17: any, p18: number) -- Line: 101
    -- upvalues: u1 (copy)
    local v19 = {};

    if typeof(p17) == "string" then
        for i, v in p17:gmatch("(%w+)=(%d+)") do
            v19[i] = tonumber(v);
        end;
    end;

    return u1.FromValues(v19, p18);
end;

function u1.Current(p20: table) -- Line: 110
    -- upvalues: u1 (copy)
    local v21 = p20.claimed + 1;

    if v21 <= p20.unlocked and v21 <= #u1.DOORS then
        return v21;
    end;

    return nil;
end;

function u1.Ready(p22: table) -- Line: 116
    -- upvalues: u1 (copy)
    local v23 = u1.Current(p22);
    local v24;

    if v23 == nil then
        v24 = false;
    else
        v24 = p22.progress >= u1.DOORS[v23].target;
    end;

    return v24;
end;

function u1.Done(p25: table) -- Line: 121
    -- upvalues: u1 (copy)
    return p25.claimed >= #u1.DOORS;
end;

local function itemName(p26: number) -- Line: 125
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy)
    local v27 = ItemAtlas[p26];

    return not v27 and "Item" or GrowtopiaText.Strip(v27.name);
end;

local function commas(p28: number) -- Line: 130
    local math_floor_ret = math.floor(p28);
    local v29 = tostring(math_floor_ret);
    local v30;

    repeat
        v29, v30 = v29:gsub("^(-?%d+)(%d%d%d)", "%1,%2");
    until v30 == 0;

    return v29;
end;

u1.Commas = commas;

function u1.RewardText(p31: table) -- Line: 141
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy), commas (copy)
    local v32 = {};

    for _, v in ipairs(p31.items) do
        local v33 = v.count <= 1 and "" or v.count .. " ";
        local v34 = ItemAtlas[v.id];
        local v35 = not v34 and "Item" or GrowtopiaText.Strip(v34.name);
        table.insert(v32, v33 .. v35);
    end;

    if p31.gems and p31.gems > 0 then
        local v36 = commas(p31.gems) .. " Gems";
        table.insert(v32, v36);
    end;

    if p31.lunarium and p31.lunarium > 0 then
        table.insert(v32, p31.lunarium .. " Lunarium");
    end;

    return table.concat(v32, ", ");
end;

function u1.RewardIcon(p37: table) -- Line: 152
    -- upvalues: u1 (copy)
    local v38 = p37.items[1];

    if v38 then
        return v38.id;
    end;

    if p37.lunarium and p37.lunarium > 0 then
        return u1.LUNARIUM_ICON;
    end;

    return u1.GEMS_ICON;
end;

return u1;