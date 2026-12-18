-- Decompiled with Potassium's decompiler.

local u1 = {
    ENABLED = false,
    DURATION = 2592000,
    EPOCH = 1796515200,
    SEASON_ATTRIBUTE = "LevelSeason",
    PEAK_ATTRIBUTE = "PeakLevel",
    RESETS_ATTRIBUTE = "LevelSeasonResets"
};

function u1.SeasonAt(p2: number?) -- Line: 25
    -- upvalues: u1 (copy)
    local v3;

    if typeof(p2) == "number" and (p2 == p2 and p2 < (1 / 0)) then
        v3 = math.floor(p2);
    else
        v3 = os.time();
    end;

    return v3 < u1.EPOCH and 1 or math.floor((v3 - u1.EPOCH) / u1.DURATION) + 1;
end;

function u1.Current(p4: number?) -- Line: 32
    -- upvalues: u1 (copy)
    return not u1.ENABLED and 1 or u1.SeasonAt(p4);
end;

function u1.StartsAt(p5: number) -- Line: 38
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p5);
    local math_max_ret = math.max(1, math_floor_ret);

    return u1.EPOCH + (math_max_ret - 1) * u1.DURATION;
end;

function u1.EndsAt(p6: number) -- Line: 44
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p6);
    local math_max_ret = math.max(1, math_floor_ret);

    return u1.EPOCH + math_max_ret * u1.DURATION;
end;

function u1.Remaining(p7: number?) -- Line: 50
    -- upvalues: u1 (copy)
    if not u1.ENABLED then
        return 0;
    end;

    local v8;

    if typeof(p7) == "number" and (p7 == p7 and p7 < (1 / 0)) then
        v8 = math.floor(p7);
    else
        v8 = os.time();
    end;

    local v9 = u1.EndsAt(u1.SeasonAt(v8)) - v8;

    return math.max(0, v9);
end;

function u1.FormatRemaining(p10: number) -- Line: 57
    local math_floor_ret = math.floor(p10);
    local math_max_ret = math.max(0, math_floor_ret);
    local v11 = math_max_ret // 86400;
    local v12 = math_max_ret % 86400 // 3600;
    local v13 = math_max_ret % 3600 // 60;

    if v11 > 0 then
        return string.format("%dd %dh", v11, v12);
    end;

    if v12 > 0 then
        return string.format("%dh %dm", v12, v13);
    end;

    return string.format("%dm", (math.max(1, v13)));
end;

function u1.EffectiveLevel(p14: userdata) -- Line: 74
    -- upvalues: u1 (copy)
    local Attribute = p14:GetAttribute("Level");
    local Attribute2 = p14:GetAttribute(u1.PEAK_ATTRIBUTE);
    local v15 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);
    local v16 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or Attribute2 >= (1 / 0))) and 0 or math.floor(Attribute2);

    return math.max(v15, v16);
end;

return table.freeze(u1);