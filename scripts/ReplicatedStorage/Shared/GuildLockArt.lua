-- Decompiled with Potassium's decompiler.

local GuildConfig = require(script.Parent.GuildConfig);
local v1 = {
    ID = 5814,
    SHEET = "gd_page1.png",
    MASCOT_AT = Vector2.new(8, 9),
    MASCOT_SIZE = 16
};

local function clamped(p2) -- Line: 23
    -- upvalues: GuildConfig (copy)
    if typeof(p2) ~= "number" or p2 ~= p2 then
        return 1;
    end;

    local math_floor_ret = math.floor(p2);

    return math.clamp(math_floor_ret, 1, GuildConfig.MAX_LEVEL);
end;

function v1.Cap(p3: number) -- Line: 31
    local Vector2_new = Vector2.new;
    local math_floor_ret = math.floor(p3);

    return Vector2_new(math.clamp(math_floor_ret, 0, 3) * 32, 0);
end;

function v1.Frame(p4) -- Line: 36
    -- upvalues: GuildConfig (copy)
    local Vector2_new = Vector2.new;
    local v5;

    if typeof(p4) == "number" and p4 == p4 then
        local math_floor_ret = math.floor(p4);
        v5 = math.clamp(math_floor_ret, 1, GuildConfig.MAX_LEVEL);
    else
        v5 = 1;
    end;

    return Vector2_new((math.floor((v5 - 1) / 10) + 4) * 32, 0);
end;

function v1.Pips(p6) -- Line: 41
    -- upvalues: GuildConfig (copy)
    local Vector2_new = Vector2.new;
    local v7;

    if typeof(p6) == "number" and p6 == p6 then
        local math_floor_ret = math.floor(p6);
        v7 = math.clamp(math_floor_ret, 1, GuildConfig.MAX_LEVEL);
    else
        v7 = 1;
    end;

    return Vector2_new((math.floor((v7 - 1) % 10 / 2) + 7) * 32, 0);
end;

return table.freeze(v1);