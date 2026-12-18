-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local u1 = {
    ATTRIBUTE = "Glow",
    CAP = 180,
    TICK = 360,
    OVER_CAP = 300,
    JAR_CAP = 1200,
    PLAYED_DAILY = 60,
    DAILY_QUEST = 40,
    ICON = 1066
};

local function whole(p2: any, p3: number, p4: number, p5: number) -- Line: 34
    if typeof(p2) ~= "number" or p2 ~= p2 then
        return p5;
    end;

    local math_floor_ret = math.floor(p2);

    return math.clamp(math_floor_ret, p3, p4);
end;

function u1.New(p6: number) -- Line: 40
    -- upvalues: u1 (copy)
    return {
        j = 0,
        p = 0,
        g = u1.CAP,
        t = p6,
        d = p6 // 86400
    };
end;

function u1.Decode(p7: any, p8: number) -- Line: 44
    -- upvalues: u1 (copy), HttpService (copy)
    if typeof(p7) ~= "string" or p7 == "" then
        return u1.New(p8);
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p7);

    if not success or typeof(result) ~= "table" then
        return u1.New(p8);
    end;

    local v9 = {};
    local g = result.g;
    local OVER_CAP = u1.OVER_CAP;
    local CAP = u1.CAP;

    if typeof(g) == "number" and g == g then
        local math_floor_ret = math.floor(g);
        CAP = math.clamp(math_floor_ret, 0, OVER_CAP);
    end;

    v9.g = CAP;
    local t = result.t;
    local v10;

    if typeof(t) == "number" and t == t then
        local math_floor_ret = math.floor(t);
        v10 = math.clamp(math_floor_ret, 0, p8);
    else
        v10 = p8;
    end;

    v9.t = v10;
    local j = result.j;
    local JAR_CAP = u1.JAR_CAP;
    local v11;

    if typeof(j) == "number" and j == j then
        local math_floor_ret = math.floor(j);
        v11 = math.clamp(math_floor_ret, 0, JAR_CAP);
    else
        v11 = 0;
    end;

    v9.j = v11;
    local d = result.d;
    local v12 = p8 // 86400;
    local v13 = p8 // 86400;

    if typeof(d) == "number" and d == d then
        local math_floor_ret = math.floor(d);
        v13 = math.clamp(math_floor_ret, 0, v12);
    end;

    v9.d = v13;
    local p = result.p;
    local PLAYED_DAILY = u1.PLAYED_DAILY;
    local v14;

    if typeof(p) == "number" and p == p then
        local math_floor_ret = math.floor(p);
        v14 = math.clamp(math_floor_ret, 0, PLAYED_DAILY);
    else
        v14 = 0;
    end;

    v9.p = v14;

    return v9;
end;

function u1.Encode(p15: table) -- Line: 57
    -- upvalues: HttpService (copy)
    return HttpService:JSONEncode({
        g = p15.g,
        t = p15.t,
        j = p15.j,
        d = p15.d,
        p = p15.p
    });
end;

function u1.Settle(p16: table, p17: number) -- Line: 63
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(p16);

    if p17 < table_clone_ret.t then
        table_clone_ret.t = p17;
    end;

    local v18 = (p17 - table_clone_ret.t) // u1.TICK;

    if v18 > 0 then
        table_clone_ret.t = table_clone_ret.t + v18 * u1.TICK;

        if table_clone_ret.g < u1.CAP then
            local math_min_ret = math.min(v18, u1.CAP - table_clone_ret.g);
            table_clone_ret.g = table_clone_ret.g + math_min_ret;
            v18 = v18 - math_min_ret;
        end;

        if v18 > 0 then
            table_clone_ret.j = math.min(u1.JAR_CAP, table_clone_ret.j + v18);
        end;
    end;

    local v19 = p17 // 86400;

    if table_clone_ret.d ~= v19 then
        table_clone_ret.d = v19;
        table_clone_ret.p = 0;
    end;

    return table_clone_ret;
end;

function u1.NextIn(p20: table, p21: number) -- Line: 85
    -- upvalues: u1 (copy)
    return u1.TICK - (p21 - p20.t) % u1.TICK;
end;

function u1.FullIn(p22: table, p23: number) -- Line: 90
    -- upvalues: u1 (copy)
    return p22.g >= u1.CAP and 0 or u1.NextIn(p22, p23) + (u1.CAP - p22.g - 1) * u1.TICK;
end;

return table.freeze(u1);