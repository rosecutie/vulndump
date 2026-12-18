-- Decompiled with Potassium's decompiler.

local v1 = {
    CHEST_IDS = table.freeze({ 14736, 14738, 14740, 14742, 14744, 14746 })
};

local function entry(p2: number, p3: number) -- Line: 39
    return table.freeze({
        id = p2,
        count = p3
    });
end;

local function list(p4: table) -- Line: 43
    return table.freeze(p4);
end;

local function chest(p5: table) -- Line: 47
    return table.freeze(p5);
end;

local table_freeze = table.freeze;
local v6 = {};
local v7 = {
    id = 14736,
    key = "bronze",
    name = "Dungeons - Bronze Chest",
    tier = 1,
    rareChance = 0.08,
    accent = Color3.fromRGB(205, 133, 63)
};
local v8 = {
    table.freeze({
        id = 14768,
        count = 3
    }),
    table.freeze({
        id = 14786,
        count = 5
    }),
    table.freeze({
        id = 14782,
        count = 2
    }),
    table.freeze({
        id = 14784,
        count = 2
    }),
    table.freeze({
        id = 14788,
        count = 1
    }),
    table.freeze({
        id = 1778,
        count = 3
    }),
    table.freeze({
        id = 1486,
        count = 2
    }),
    (table.freeze({
        id = 15544,
        count = 1
    }))
};
v7.common = table.freeze(v8);
local v9 = {
    table.freeze({
        id = 14982,
        count = 1
    }),
    table.freeze({
        id = 14986,
        count = 1
    }),
    table.freeze({
        id = 16750,
        count = 1
    }),
    (table.freeze({
        id = 14774,
        count = 1
    }))
};
v7.rare = table.freeze(v9);
v6[14736] = table.freeze(v7);
local v10 = {
    id = 14738,
    key = "silver",
    name = "Dungeons - Silver Chest",
    tier = 2,
    rareChance = 0.1,
    accent = Color3.fromRGB(192, 206, 220)
};
local v11 = {
    table.freeze({
        id = 14790,
        count = 4
    }),
    table.freeze({
        id = 14778,
        count = 3
    }),
    table.freeze({
        id = 14752,
        count = 1
    }),
    table.freeze({
        id = 14760,
        count = 1
    }),
    table.freeze({
        id = 1778,
        count = 5
    }),
    table.freeze({
        id = 1486,
        count = 3
    }),
    table.freeze({
        id = 14764,
        count = 1
    }),
    (table.freeze({
        id = 14758,
        count = 1
    }))
};
v10.common = table.freeze(v11);
local v12 = {
    table.freeze({
        id = 14704,
        count = 1
    }),
    table.freeze({
        id = 14826,
        count = 1
    }),
    table.freeze({
        id = 8606,
        count = 1
    }),
    (table.freeze({
        id = 14982,
        count = 1
    }))
};
v10.rare = table.freeze(v12);
v6[14738] = table.freeze(v10);
local v13 = {
    id = 14740,
    key = "gold",
    name = "Dungeons - Gold Chest",
    tier = 3,
    rareChance = 0.12,
    accent = Color3.fromRGB(255, 204, 51)
};
local v14 = {
    table.freeze({
        id = 14770,
        count = 1
    }),
    table.freeze({
        id = 14762,
        count = 1
    }),
    table.freeze({
        id = 14766,
        count = 1
    }),
    table.freeze({
        id = 14752,
        count = 1
    }),
    table.freeze({
        id = 14760,
        count = 1
    }),
    table.freeze({
        id = 1062,
        count = 3
    }),
    table.freeze({
        id = 1486,
        count = 4
    }),
    (table.freeze({
        id = 14826,
        count = 1
    }))
};
v13.common = table.freeze(v14);
local v15 = {
    table.freeze({
        id = 14754,
        count = 1
    }),
    table.freeze({
        id = 16748,
        count = 1
    }),
    table.freeze({
        id = 14696,
        count = 1
    }),
    (table.freeze({
        id = 14792,
        count = 1
    }))
};
v13.rare = table.freeze(v15);
v6[14740] = table.freeze(v13);
local v16 = {
    id = 14744,
    key = "emerald",
    name = "Dungeons - Emerald Chest",
    tier = 4,
    rareChance = 0.14,
    accent = Color3.fromRGB(64, 214, 132)
};
local v17 = {
    table.freeze({
        id = 14988,
        count = 1
    }),
    table.freeze({
        id = 14756,
        count = 1
    }),
    table.freeze({
        id = 14780,
        count = 2
    }),
    table.freeze({
        id = 14762,
        count = 1
    }),
    table.freeze({
        id = 1062,
        count = 5
    }),
    table.freeze({
        id = 1486,
        count = 5
    }),
    (table.freeze({
        id = 14792,
        count = 1
    }))
};
v16.common = table.freeze(v17);
local v18 = {
    table.freeze({
        id = 14748,
        count = 1
    }),
    table.freeze({
        id = 14700,
        count = 1
    }),
    table.freeze({
        id = 14776,
        count = 1
    }),
    (table.freeze({
        id = 14622,
        count = 1
    }))
};
v16.rare = table.freeze(v18);
v6[14744] = table.freeze(v16);
local v19 = {
    id = 14742,
    key = "ruby",
    name = "Dungeons - Ruby Chest",
    tier = 5,
    rareChance = 0.16,
    accent = Color3.fromRGB(238, 75, 98)
};
local v20 = {
    table.freeze({
        id = 14756,
        count = 1
    }),
    table.freeze({
        id = 14780,
        count = 2
    }),
    table.freeze({
        id = 14988,
        count = 1
    }),
    table.freeze({
        id = 1062,
        count = 8
    }),
    table.freeze({
        id = 1486,
        count = 6
    }),
    table.freeze({
        id = 14776,
        count = 1
    }),
    (table.freeze({
        id = 14706,
        count = 1
    }))
};
v19.common = table.freeze(v20);
local v21 = {
    table.freeze({
        id = 14702,
        count = 1
    }),
    table.freeze({
        id = 14692,
        count = 1
    }),
    table.freeze({
        id = 14748,
        count = 1
    }),
    (table.freeze({
        id = 15070,
        count = 1
    }))
};
v19.rare = table.freeze(v21);
v6[14742] = table.freeze(v19);
local v22 = {
    id = 14746,
    key = "sapphire",
    name = "Dungeons - Sapphire Chest",
    tier = 6,
    rareChance = 0.18,
    accent = Color3.fromRGB(78, 168, 255)
};
local v23 = {
    table.freeze({
        id = 14984,
        count = 1
    }),
    table.freeze({
        id = 14706,
        count = 1
    }),
    table.freeze({
        id = 14692,
        count = 1
    }),
    table.freeze({
        id = 1062,
        count = 12
    }),
    table.freeze({
        id = 1486,
        count = 8
    }),
    (table.freeze({
        id = 14770,
        count = 2
    }))
};
v22.common = table.freeze(v23);
local v24 = {
    table.freeze({
        id = 16746,
        count = 1
    }),
    table.freeze({
        id = 14750,
        count = 1
    }),
    table.freeze({
        id = 14702,
        count = 1
    }),
    table.freeze({
        id = 15072,
        count = 1
    }),
    (table.freeze({
        id = 14748,
        count = 1
    }))
};
v22.rare = table.freeze(v24);
v6[14746] = table.freeze(v22);
local u25 = table_freeze(v6);
v1.CHESTS = u25;

local function buildTier(p26: table, p27: number) -- Line: 198
    local v28 = #p26;

    if v28 == 0 then
        return table.freeze({});
    end;

    local v29 = p27 / v28;
    local v30 = {};
    local v31 = {};

    for _, v in ipairs(p26) do
        local v32 = tostring(v.id) .. "x" .. tostring(v.count);
        local v33 = v30[v32];

        if not v33 then
            v33 = {
                odds = 0,
                id = v.id,
                count = v.count
            };
            v30[v32] = v33;
            table.insert(v31, v33);
        end;

        v33.odds = v33.odds + v29;
    end;

    local v34 = {};

    for i, v in ipairs(v31) do
        v34[i] = table.freeze(v);
    end;

    return table.freeze(v34);
end;

local u35 = {};

for i, v in pairs(u25) do
    local v36 = #v.rare <= 0 and 0 or v.rareChance;
    local v37 = {
        common = buildTier(v.common, 1 - v36),
        rare = buildTier(v.rare, v36),
        rareChance = v36
    };
    u35[i] = table.freeze(v37);
end;

table.freeze(u35);

function v1.IsChest(p38: number?) -- Line: 236
    -- upvalues: u25 (copy)
    local v39;

    if typeof(p38) == "number" then
        v39 = u25[p38] ~= nil;
    else
        v39 = false;
    end;

    return v39;
end;

function v1.Get(p40: number) -- Line: 240
    -- upvalues: u25 (copy)
    if typeof(p40) == "number" then
        return u25[p40];
    end;

    return nil;
end;

function v1.CaseContents(p41: number) -- Line: 247
    -- upvalues: u35 (copy)
    if typeof(p41) == "number" then
        return u35[p41];
    end;

    return nil;
end;

local function drawInt(p42: function?, p43: number, p44: number) -- Line: 254
    if p42 then
        return p42(p43, p44);
    end;

    return math.random(p43, p44);
end;

function v1.Roll(p45: number, p46: function?) -- Line: 261
    -- upvalues: u25 (copy)
    local v47;

    if typeof(p45) == "number" then
        v47 = u25[p45];
    else
        v47 = nil;
    end;

    if not v47 then
        error("Unknown dungeon chest id: " .. tostring(p45));
    end;

    local math_floor_ret = math.floor(v47.rareChance * 1000 + 0.5);
    local v48;

    if #v47.rare > 0 then
        local v49;

        if p46 then
            v49 = p46(1, 1000);
        else
            v49 = math.random(1, 1000);
        end;

        v48 = v49 <= math_floor_ret;
    else
        v48 = false;
    end;

    local v50;

    if v48 then
        v50 = v47.rare;
    else
        v50 = v47.common;
    end;

    local v51 = #v50;
    local v52;

    if p46 then
        v52 = p46(1, v51);
    else
        v52 = math.random(1, v51);
    end;

    local v53 = v50[math.clamp(v52, 1, #v50)];

    return v53.id, v53.count, v48;
end;

return table.freeze(v1);