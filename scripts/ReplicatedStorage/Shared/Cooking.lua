-- Decompiled with Potassium's decompiler.

local u1 = {
    SUGAR = 4572,
    SALT = 4568,
    PEPPER = 4570,
    BLAND_MUSH = 4576,
    MAX_INGREDIENTS = 12,
    FAIL_BELOW = 60,
    POINTS_PER_SECOND = 2,
    POINTS_PER_SPICE = 11,
    COMBINE_MAX = 10,
    PERFECT = 3,
    HEATS = {
        {
            name = "Low",
            rate = 1,
            hint = "Slow and steady",
            color = Color3.fromRGB(255, 208, 92)
        },
        {
            name = "Medium",
            rate = 2,
            hint = "Twice as fast",
            color = Color3.fromRGB(255, 146, 56)
        },
        {
            name = "High",
            rate = 3,
            hint = "Blazing! No room for error",
            color = Color3.fromRGB(255, 72, 52)
        }
    },
    OVENS = {
        [4498] = {},
        [4618] = {},
        [4620] = {
            failBelow = 50
        },
        [6412] = {
            double = 0.05
        },
        [10820] = {}
    },
    RECIPES = {}
};

for _, v in ipairs({
    {
        result = 8404,
        punch = 106,
        steps = { { 8394, 0 }, { 4450, 19.7 }, { 978, 49.7 }, { 8398, 105 } }
    },
    {
        result = 4594,
        punch = 83,
        sugar = 2,
        salt = 1,
        pepper = 0,
        steps = { { 676, 0 }, { 3836, 0, true }, { 956, 23.3 }, { 874, 23.3 } }
    },
    {
        result = 4604,
        punch = 100,
        sugar = 0,
        salt = 1,
        pepper = 2,
        steps = { { 3472, 0 }, { 4602, 33.7 }, { 4588, 33.7 }, { 962, 70 } }
    },
    {
        result = 4598,
        punch = 66,
        sugar = 1,
        salt = 1,
        pepper = 1,
        steps = { { 4580, 0 }, { 956, 6.3 }, { 4586, 16.3 }, { 962, 36.3 }, { 4564, 65 } }
    },
    {
        result = 4600,
        punch = 120,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 540, 0 }, { 4562, 0 }, { 3428, 0 }, { 3468, 87 } }
    },
    {
        result = 4596,
        punch = 60,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 4562, 0 }, { 874, 0 }, { 868, 26.7 }, { 196, 40 } }
    },
    {
        result = 12156,
        punch = 74.6,
        steps = { { 4562, 0 }, { 3836, 0 }, { 6958, 0 }, { 7054, 1.9 }, { 4610, 24.5 } }
    },
    {
        result = 4674,
        punch = 66,
        sugar = 0,
        salt = 2,
        pepper = 0,
        steps = { { 4560, 0 }, { 822, 0 }, { 4670, 0 }, { 4666, 65 }, { 4672, 65 } }
    },
    {
        result = 5984,
        punch = 60,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 874, 0 }, { 4610, 10 }, { 5376, 44 }, { 4624, 50 } }
    },
    {
        result = 7056,
        punch = 100,
        steps = { { 4562, 0 }, { 3472, 0 }, { 7054, 27 }, { 4610, 50 }, { 4766, 90 } }
    },
    {
        result = 6906,
        punch = 75,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 4562, 0 }, { 3836, 0, true }, { 6958, 0, true }, { 5376, 58 }, { 4766, 65 } }
    },
    {
        result = 6316,
        punch = 83,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 4764, 0 }, { 4984, 43 }, { 868, 50 }, { 196, 63 }, { 6314, 82 } }
    },
    {
        result = 7466,
        punch = 73,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 7054, 0 }, { 874, 13 }, { 868, 40 }, { 7462, 72 }, { 6314, 72 } }
    },
    {
        result = 1474,
        punch = 60,
        sugar = 0,
        salt = 1,
        pepper = 0,
        steps = { { 956, 0 }, { 874, 0 }, { 4586, 10 }, { 868, 26 } }
    },
    {
        result = 8400,
        punch = 106,
        steps = { { 8394, 0 }, { 4410, 53 }, { 8392, 61 }, { 8252, 69 } }
    },
    {
        result = 6916,
        punch = 60,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 874, 0 }, { 7004, 10 }, { 868, 26 }, { 962, 29 } }
    },
    {
        result = 6914,
        punch = 40,
        sugar = 3,
        salt = 0,
        pepper = 0,
        steps = { { 822, 0 }, { 4984, 0 }, { 4666, 38 }, { 7000, 38 } }
    },
    {
        result = 5452,
        punch = 80,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 5416, 0 }, { 3836, 0, true }, { 874, 20 }, { 4610, 30 }, { 5376, 63 } },
        tiers = { { 95, 5414 }, { 0, 5452 } }
    },
    {
        result = 6908,
        punch = 90,
        sugar = 1,
        salt = 0,
        pepper = 1,
        steps = { { 6990, 0 }, { 4602, 23 }, { 962, 60 }, { 4666, 89 } }
    },
    {
        result = 6910,
        punch = 103,
        sugar = 3,
        salt = 0,
        pepper = 0,
        steps = { { 4562, 0 }, { 6974, 0 }, { 4764, 20 }, { 196, 83 }, { 4766, 93 } }
    },
    {
        result = 14246,
        punch = 115,
        steps = { { 7014, 0 }, { 956, 56 }, { 5376, 98 }, { 3836, 0, true } }
    },
    {
        result = 4592,
        punch = 60,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 4560, 0 }, { 956, 0 }, { 3468, 26.5 }, { 664, 49 }, { 4564, 57 } }
    },
    {
        result = 3240,
        punch = 50,
        sugar = 3,
        salt = 0,
        pepper = 0,
        steps = { { 822, 0 }, { 4610, 0 }, { 3836, 0, true }, { 868, 16 }, { 4624, 40 } }
    },
    {
        result = 6050,
        punch = 66,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 4580, 0 }, { 4586, 16 }, { 962, 36 }, { 4674, 53 }, { 4666, 65 } },
        tiers = { { 96, 6050 }, { 81, 6048 }, { 0, 6046 } }
    },
    {
        result = 12154,
        punch = 66.3,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 4670, 0 }, { 874, 6.3 }, { 10272, 6.3 }, { 4410, 13 }, { 868, 33 } }
    },
    {
        result = 10988,
        punch = 81.5,
        steps = { { 4764, 0 }, { 956, 22 }, { 4586, 32 }, { 962, 51 }, { 664, 71 } }
    },
    {
        result = 4768,
        punch = 83,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 4764, 0 }, { 956, 23 }, { 3622, 43 }, { 4766, 73 } }
    },
    {
        result = 7464,
        punch = 81,
        sugar = 1,
        salt = 1,
        pepper = 0,
        steps = { { 5416, 0 }, { 874, 20 }, { 868, 46 }, { 1198, 54 }, { 7462, 80 } }
    },
    {
        result = 8402,
        punch = 33,
        sugar = 0,
        salt = 1,
        pepper = 0,
        steps = { { 868, 0 }, { 614, 3 }, { 8396, 10 }, { 8398, 32 } }
    },
    {
        result = 8406,
        punch = 45,
        sugar = 0,
        salt = 1,
        pepper = 0,
        steps = { { 8392, 0 }, { 3468, 12 }, { 962, 15 }, { 8396, 22 } }
    },
    {
        result = 6912,
        punch = 116,
        sugar = 1,
        salt = 1,
        pepper = 1,
        steps = { { 7014, 0 }, { 3472, 16 }, { 4602, 50 }, { 868, 83 }, { 962, 86 } }
    },
    {
        result = 10270,
        punch = 66.3,
        sugar = 0,
        salt = 1,
        pepper = 2,
        steps = { { 4562, 0 }, { 4602, 0 }, { 874, 6.3 }, { 10272, 6.3 }, { 4586, 16.3 } }
    },
    {
        result = 10218,
        punch = 107,
        steps = { { 5630, 0 }, { 5636, 47 }, { 1238, 77 }, { 5256, 100 } }
    },
    {
        result = 11638,
        punch = 116,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 7014, 0 }, { 4602, 50 }, { 4588, 51 }, { 956, 58.5 }, { 4564, 115 } }
    },
    {
        result = 13704,
        punch = 90,
        sugar = 0,
        salt = 3,
        pepper = 0,
        steps = { { 6990, 0 }, { 4602, 28 }, { 712, 80 }, { 8398, 90 } },
        tiers = { { 99, 13704 } }
    },
    {
        result = 13706,
        punch = 90,
        sugar = 2,
        salt = 0,
        pepper = 0,
        steps = { { 6990, 0 }, { 4610, 40 }, { 4624, 80 }, { 4766, 80 } },
        tiers = { { 95, 13706 } }
    },
    {
        result = 10744,
        punch = 72.5,
        sugar = 2,
        salt = 0,
        pepper = 0,
        extraSugar = 1,
        steps = { { 7054, 0 }, { 4670, 6 }, { 4586, 22.5 }, { 868, 39.5 }, { 712, 62 } },
        tiers = { { 90, 10744 }, { 0, 10746 } }
    },
    {
        result = 9456,
        punch = 60,
        sugar = 2,
        salt = 0,
        pepper = 0,
        needs = 9468,
        steps = { { 8064, 0 }, { 4610, 10 }, { 5376, 44 }, { 4624, 50 } }
    },
    {
        result = 17256,
        punch = 90,
        sugar = 0,
        salt = 1,
        pepper = 1,
        steps = { { 4602, 0 }, { 17250, 15 }, { 17254, 30 }, { 17252, 45 }, { 962, 65 } }
    }
}) do
    local v2 = v;
    local v3 = {};

    for _, v4 in ipairs(v.steps) do
        table.insert(v3, {
            id = v4[1],
            at = v4[2],
            anytime = v4[3] == true
        });
    end;

    table.insert(u1.RECIPES, {
        result = v2.result,
        punch = v2.punch,
        steps = v3,
        sugar = v2.sugar or 0,
        salt = v2.salt or 0,
        pepper = v2.pepper or 0,
        tiers = v2.tiers,
        extraSugar = v2.extraSugar or 0,
        needs = v2.needs
    });
end;

local u4 = {};

for _, v in ipairs(u1.RECIPES) do
    u4[v.result] = v;
end;

function u1.RecipeOf(p5: number) -- Line: 126
    -- upvalues: u4 (copy)
    return u4[p5];
end;

function u1.Opening(p6: table) -- Line: 132
    -- upvalues: u1 (copy)
    local v7 = {};

    for _, v in ipairs(p6.steps) do
        if v.at <= 0 or v.anytime then
            v7[v.id] = (v7[v.id] or 0) + 1;
        end;
    end;

    if p6.sugar > 0 then
        v7[u1.SUGAR] = p6.sugar;
    end;

    if p6.salt > 0 then
        v7[u1.SALT] = p6.salt;
    end;

    if p6.pepper > 0 then
        v7[u1.PEPPER] = p6.pepper;
    end;

    return v7;
end;

function u1.Needs(p8: table) -- Line: 144
    -- upvalues: u1 (copy)
    local v9 = {};

    for _, v in ipairs(p8.steps) do
        v9[v.id] = (v9[v.id] or 0) + 1;
    end;

    if p8.sugar > 0 then
        v9[u1.SUGAR] = p8.sugar;
    end;

    if p8.salt > 0 then
        v9[u1.SALT] = p8.salt;
    end;

    if p8.pepper > 0 then
        v9[u1.PEPPER] = p8.pepper;
    end;

    return v9;
end;

u1.COMBOS = { { 822, 4562, 956 }, { 712, 962, 4560 } };
local u10 = {
    [u1.SUGAR] = true,
    [u1.SALT] = true,
    [u1.PEPPER] = true
};
local u11 = {
    [u1.SUGAR] = true,
    [u1.SALT] = true,
    [u1.PEPPER] = true
};
local v12 = {};
local u13 = {};

for _, v in ipairs(u1.RECIPES) do
    local v14 = v;

    for _, v2 in ipairs(v.steps) do
        u11[v2.id] = true;

        if not v2.anytime then
            local v15 = v12[v2.id] or { 0, 0 };
            v15[1] = v15[1] + (v14.punch - v2.at);
            v15[2] = v15[2] + 1;
            v12[v2.id] = v15;
        end;
    end;
end;

for i, v in pairs(v12) do
    u13[i] = v[1] / v[2];
end;

for _, v in ipairs(u1.COMBOS) do
    u11[v[1]] = true;
    u11[v[2]] = true;
end;

function u1.IsOven(p16: number?) -- Line: 183
    -- upvalues: u1 (copy)
    local v17;

    if p16 == nil then
        v17 = false;
    else
        v17 = u1.OVENS[p16] ~= nil;
    end;

    return v17;
end;

function u1.IsSpice(p18: number) -- Line: 187
    -- upvalues: u10 (copy)
    return u10[p18] == true;
end;

function u1.IsCookable(p19: number) -- Line: 191
    -- upvalues: u11 (copy)
    return u11[p19] == true;
end;

function u1.Typical(p20: number) -- Line: 195
    -- upvalues: u13 (copy)
    return u13[p20];
end;

local function stamp(p21: number) -- Line: 207
    return string.format("%.2f", p21);
end;

function u1.Encode(p22: table?) -- Line: 212
    if not (p22 and (#p22.items ~= 0 and #p22.log ~= 0)) then
        return "";
    end;

    local v23 = {};
    local v24 = {};

    for _, v in ipairs(p22.log) do
        local v25 = string.format("%.2f", v.t) .. ":" .. v.heat;
        table.insert(v23, v25);
    end;

    for _, v in ipairs(p22.items) do
        local v26 = v.id .. ":" .. string.format("%.2f", v.t);
        table.insert(v24, v26);
    end;

    local v27 = p22.cook .. "|" .. table.concat(v23, ",") .. "|" .. table.concat(v24, ",");

    if p22.guide then
        v27 = v27 .. "|" .. p22.guide;
    end;

    return v27;
end;

function u1.Decode(p28) -- Line: 222
    -- upvalues: u1 (copy)
    if typeof(p28) ~= "string" or p28 == "" then
        return nil;
    end;

    local string_match_ret, v29, v30, v31 = string.match(p28, "^(%d+)|([^|]*)|([^|]*)|?(%d*)$");

    if not string_match_ret then
        return nil;
    end;

    local v32 = {
        cook = tonumber(string_match_ret),
        log = {},
        items = {}
    };

    if v31 and (v31 ~= "" and u1.RecipeOf((tonumber(v31)))) then
        v32.guide = tonumber(v31);
    end;

    for i, v in v29:gmatch("([%d%.]+):(%d)") do
        local v33 = tonumber(v);

        if u1.HEATS[v33] then
            local log = v32.log;
            local v34 = {
                t = tonumber(i),
                heat = v33
            };
            table.insert(log, v34);
        end;
    end;

    for i, v in v30:gmatch("(%d+):([%d%.]+)") do
        if #v32.items < u1.MAX_INGREDIENTS then
            local items = v32.items;
            local v35 = {
                id = tonumber(i),
                t = tonumber(v)
            };
            table.insert(items, v35);
        end;
    end;

    if #v32.log == 0 or #v32.items == 0 then
        return nil;
    end;

    return v32;
end;

function u1.Normalize(p36) -- Line: 243
    -- upvalues: u1 (copy)
    return u1.Encode(u1.Decode(p36));
end;

function u1.HeatOf(p37: table) -- Line: 247
    return p37.log[#p37.log].heat;
end;

function u1.Progress(p38: table, p39: number, p40: number) -- Line: 252
    -- upvalues: u1 (copy)
    local v41 = 0;

    for i, v in ipairs(p38.log) do
        local v42 = p38.log[i + 1];
        local v43;

        if v42 then
            v43 = v42.t;
        else
            v43 = p40;
        end;

        local math_min_ret = math.min(v43, p40);
        local math_max_ret = math.max(v.t, p39);

        if math_max_ret < math_min_ret then
            v41 = v41 + (math_min_ret - math_max_ret) * u1.HEATS[v.heat].rate;
        end;
    end;

    return v41;
end;

function u1.Elapsed(p44: table, p45: number) -- Line: 264
    -- upvalues: u1 (copy)
    return u1.Progress(p44, p44.items[1].t, p45);
end;

local function contents(p46: table) -- Line: 270
    -- upvalues: u1 (copy), u10 (copy)
    local v47 = {
        [u1.SUGAR] = 0,
        [u1.SALT] = 0,
        [u1.PEPPER] = 0
    };
    local v48 = {};

    for _, v in ipairs(p46.items) do
        if u10[v.id] then
            local id = v.id;
            v47[id] = v47[id] + 1;
        else
            table.insert(v48, v.id);
        end;
    end;

    table.sort(v48);

    return v48, v47;
end;

local function counts(p49: table) -- Line: 280
    local v50 = {};

    for _, v in ipairs(p49) do
        v50[v] = (v50[v] or 0) + 1;
    end;

    return v50;
end;

function u1.Candidates(p51: table) -- Line: 287
    -- upvalues: counts (copy), contents (copy), u1 (copy)
    local v52 = counts((contents(p51)));
    local v53 = {};

    for _, v in ipairs(u1.RECIPES) do
        local v54 = v;
        local v55 = {};

        for _, v2 in ipairs(v.steps) do
            v55[v2.id] = (v55[v2.id] or 0) + 1;
        end;

        local v56 = true;

        for i, v2 in pairs(v52) do
            if (v55[i] or 0) < v2 then
                v56 = false;
                break;
            end;
        end;

        if v56 then
            table.insert(v53, v54);
        end;
    end;

    return v53;
end;

function u1.Assign(p57: table, p58: table, p59: number) -- Line: 307
    -- upvalues: u1 (copy)
    local v60 = {};
    local v61 = {};

    for i, v in ipairs(p57.steps) do
        local v62 = p57.punch - v.at;
        local v63 = i;
        local v64 = v;
        local v65 = (1 / 0);
        local v66 = nil;

        for i2, v2 in ipairs(p58.items) do
            if not v60[i2] and v2.id == v64.id then
                local v67;

                if v64.anytime then
                    v67 = 0;
                else
                    local v68 = u1.Progress(p58, v2.t, p59) - v62;
                    v67 = math.abs(v68);
                end;

                if v67 < v65 then
                    v66 = i2;
                    v65 = v67;
                end;
            end;
        end;

        if v66 then
            v60[v66] = v63;
            v61[v63] = v66;
        end;
    end;

    return v60, v61;
end;

function u1.Stars(p69: number, p70: boolean) -- Line: 337
    return p70 and 0 or (p69 >= 95 and 3 or (p69 >= 80 and 2 or 1));
end;

function u1.Exact(p71: table, p72: function?) -- Line: 343
    -- upvalues: contents (copy), u1 (copy)
    local v73 = contents(p71);
    local table_concat_ret = table.concat(v73, ",");

    for _, v in ipairs(u1.RECIPES) do
        local v74 = v;
        local v75 = {};

        for _, v2 in ipairs(v.steps) do
            table.insert(v75, v2.id);
        end;

        table.sort(v75);

        if table.concat(v75, ",") == table_concat_ret and not (v74.needs and (p72 == nil or not p72(v74.needs))) then
            return v74;
        end;
    end;

    return nil;
end;

function u1.Evaluate(p76: table, p77: number, p78: number, p79: function?, p80: number?) -- Line: 359
    -- upvalues: u1 (copy), contents (copy)
    local v81 = u1.Exact(p76, p79);

    if not v81 then
        return {
            recipe = nil,
            quality = 0,
            bland = false,
            failed = true,
            stars = 0,
            result = u1.BLAND_MUSH
        };
    end;

    local _, v82 = u1.Assign(v81, p76, p77);
    local v83 = 0;
    local v84 = 0;

    for i, v in ipairs(v81.steps) do
        local v85 = v82[i];

        if not v.anytime and v85 then
            local v86 = u1.Progress(p76, p76.items[v85].t, p77) - (v81.punch - v.at);
            local v87 = 100 - math.abs(v86) * u1.POINTS_PER_SECOND;
            v83 = v83 + math.max(0, v87);
            v84 = v84 + 1;
        end;
    end;

    local _, v88 = contents(p76);
    local v89 = v88[u1.SUGAR] - v81.sugar;

    if v89 > 0 then
        v89 = math.max(0, v89 - v81.extraSugar);
    end;

    local v90 = v88[u1.SALT] - v81.salt;
    local v91 = v88[u1.PEPPER] - v81.pepper;
    local v92 = (v84 <= 0 and 100 or v83 / v84) - (math.abs(v89) + math.abs(v90) + math.abs(v91)) * u1.POINTS_PER_SPICE;

    if p80 and (p80 > 0 and v92 > 0) then
        v92 = v92 + p80;
    end;

    local math_clamp_ret = math.clamp(v92, 0, 100);
    local math_floor_ret = math.floor(math_clamp_ret);
    local v93 = u1.OVENS[p78];
    local v94;

    if v93 and v93.failBelow then
        v94 = v93.failBelow;
    else
        v94 = u1.FAIL_BELOW;
    end;

    local v95 = {
        failed = false,
        stars = 0,
        recipe = v81,
        result = v81.result,
        quality = math_floor_ret,
        bland = (v89 < 0 or v90 < 0) and true or v91 < 0
    };

    if math_floor_ret < v94 then
        local BLAND_MUSH = u1.BLAND_MUSH;
        v95.failed = true;
        v95.result = BLAND_MUSH;
    elseif v81.tiers then
        local BLAND_MUSH = u1.BLAND_MUSH;
        v95.failed = true;
        v95.result = BLAND_MUSH;

        for _, v in ipairs(v81.tiers) do
            if v[1] <= math_floor_ret then
                local v96 = v[2];
                v95.failed = false;
                v95.result = v96;
                break;
            end;
        end;
    end;

    v95.stars = u1.Stars(math_floor_ret, v95.failed);

    return v95;
end;

function u1.SpicesExact(p97: table, p98: table) -- Line: 402
    -- upvalues: contents (copy), u1 (copy)
    if p98.sugar + p98.salt + p98.pepper == 0 then
        return false;
    end;

    local _, v99 = contents(p97);
    local v100 = v99[u1.SUGAR] - p98.sugar;

    if v100 > 0 then
        v100 = math.max(0, v100 - p98.extraSugar);
    end;

    local v101;

    if v100 == 0 and v99[u1.SALT] == p98.salt then
        v101 = v99[u1.PEPPER] == p98.pepper;
    else
        v101 = false;
    end;

    return v101;
end;

function u1.Xp(p102: table) -- Line: 411
    local recipe = p102.recipe;

    if not recipe or p102.failed then
        return 0;
    end;

    local v103 = (#recipe.steps * 2 + 5 + math.floor(recipe.punch / 10)) * p102.quality / 100;
    local math_floor_ret = math.floor(v103);

    return math.max(1, math_floor_ret);
end;

local u104 = {
    Cold = {
        key = "Cold",
        label = "Cold",
        score = 0,
        color = Color3.fromRGB(150, 200, 255)
    },
    Raw = {
        key = "Raw",
        label = "Raw",
        score = 1,
        color = Color3.fromRGB(255, 150, 170)
    },
    Uncooked = {
        key = "Uncooked",
        label = "Uncooked",
        score = 2,
        color = Color3.fromRGB(255, 196, 160)
    },
    Underdone = {
        key = "Underdone",
        label = "Underdone",
        score = 3,
        color = Color3.fromRGB(255, 226, 120)
    },
    Cooked = {
        key = "Cooked",
        label = "Cooked",
        score = 4,
        color = Color3.fromRGB(208, 244, 120)
    },
    Perfect = {
        key = "Perfect",
        label = "Perfect",
        score = 5,
        color = Color3.fromRGB(92, 255, 120)
    },
    WellDone = {
        key = "WellDone",
        label = "Well-Done",
        score = 6,
        color = Color3.fromRGB(255, 186, 72)
    },
    Overcooked = {
        key = "Overcooked",
        label = "Overcooked",
        score = 7,
        color = Color3.fromRGB(255, 116, 64)
    },
    Burnt = {
        key = "Burnt",
        label = "Burnt",
        score = 8,
        color = Color3.fromRGB(150, 120, 112)
    }
};
u1.DONENESS = u104;

function u1.Doneness(p105: number, p106: number) -- Line: 435
    -- upvalues: u1 (copy), u104 (copy)
    local v107 = p105 - p106;

    if math.abs(v107) <= u1.PERFECT then
        return u104.Perfect;
    end;

    if v107 > 0 then
        if v107 <= 8 then
            return u104.WellDone;
        end;

        if v107 <= 20 then
            return u104.Overcooked;
        end;

        return u104.Burnt;
    end;

    if p105 < 2 then
        return u104.Cold;
    end;

    if v107 >= -8 then
        return u104.Cooked;
    end;

    if v107 >= -15 then
        return u104.Underdone;
    end;

    if v107 >= -25 then
        return u104.Uncooked;
    end;

    return u104.Raw;
end;

return u1;