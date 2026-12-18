-- Decompiled with Potassium's decompiler.

local u16 = {
    decode = function(p1) -- Line: 10, Name: decode
        local v2 = {};

        if typeof(p1) ~= "string" then
            return v2;
        end;

        for i in p1:gmatch("[^,]+") do
            local v3, v4, v5, v6 = i:match("^([1-5])%.(%d+)%.(%d+)%.(%d+)$");

            if v3 and (v4 and (v5 and v6)) then
                local v7 = tonumber(v3);
                local v8 = {};
                local v9 = tonumber(v4);
                v8.x = math.min(v9, 1000) / 1000;
                local v10 = tonumber(v5);
                v8.y = math.min(v10, 1000) / 1000;
                local v11 = tonumber(v6);
                v8.size = math.min(v11, 100);
                v2[v7] = v8;
            end;
        end;

        return v2;
    end,

    encode = function(p12: table) -- Line: 26, Name: encode
        local v13 = {};

        for i = 1, 5 do
            local v14 = p12[i];
            local v15;

            if v14 then
                local string_format = string.format;
                local math_round_ret = math.round(v14.x * 1000);
                local math_round_ret2 = math.round(v14.y * 1000);
                local math_round_ret3 = math.round(v14.size);
                table.insert(v13, string_format("%d.%d.%d.%d", i, math_round_ret, math_round_ret2, math_round_ret3));
                v15 = i;
            else
                v15 = i;
            end;
        end;

        return table.concat(v13, ",");
    end
};

local function maximum(p17: table) -- Line: 38
    local math_round_ret = math.round(p17.h * 1.8);

    return math.clamp(math_round_ret, 88, 160);
end;

function u16.percent(p18: table) -- Line: 42
    local v19 = (p18.h - 44) * 100;
    local math_round_ret = math.round(p18.h * 1.8);
    local v20 = v19 / (math.clamp(math_round_ret, 88, 160) - 44);
    local math_round_ret2 = math.round(v20);

    return math.clamp(math_round_ret2, 0, 100);
end;

function u16.fit(u21: table, u22: table, p23: number, p24: number, u25: number, u26: number) -- Line: 48
    local math_round_ret = math.round(p23 - u25 / 2);
    local x = u21.x;
    local math_max_ret = math.max(u21.x, u21.x + u21.w - u25);
    local math_clamp_ret = math.clamp(math_round_ret, x, math_max_ret);
    local math_round_ret2 = math.round(p24 - u26 / 2);
    local y = u21.y;
    local math_max_ret2 = math.max(u21.y, u21.y + u21.h - u26);
    local math_clamp_ret2 = math.clamp(math_round_ret2, y, math_max_ret2);
    local u27 = {
        x = math_clamp_ret,
        y = math_clamp_ret2,
        w = u25,
        h = u26
    };
    local u28 = (1 / 0);

    local function try(p29: number, p30: number) -- Line: 53
        -- upvalues: u21 (copy), u25 (copy), u26 (copy), math_clamp_ret (copy), math_clamp_ret2 (copy), u28 (ref), u22 (copy), u27 (copy)
        if p29 < u21.x or (p30 < u21.y or (p29 + u25 > u21.x + u21.w or p30 + u26 > u21.y + u21.h)) then
            return;
        end;

        local v31 = (p29 - math_clamp_ret) ^ 2 + (p30 - math_clamp_ret2) ^ 2;

        if u28 <= v31 then
            return;
        end;

        for _, v in ipairs(u22) do
            if p29 < v.x + v.w + 2 and (v.x < p29 + u25 + 2 and (p30 < v.y + v.h + 2 and v.y < p30 + u26 + 2)) then
                return;
            end;
        end;

        u27.x = p29;
        u27.y = p30;
        u28 = v31;
    end;

    try(math_clamp_ret, math_clamp_ret2);

    if u28 == 0 then
        return u27;
    end;

    local v32 = { math_clamp_ret };
    local v33 = { math_clamp_ret2 };

    for _, v in ipairs(u22) do
        table.insert(v32, v.x - u25 - 2);
        table.insert(v32, v.x + v.w + 2);
        table.insert(v33, v.y - u26 - 2);
        table.insert(v33, v.y + v.h + 2);
    end;

    for _, v in ipairs(v32) do
        local v34 = v;

        for _, v2 in ipairs(v33) do
            try(v34, v2);
        end;
    end;

    return u27;
end;

function u16.resolve(p35: table, p36: table, p37: number, p38: number, p39: table, p40: table?) -- Line: 79
    -- upvalues: u16 (copy)
    local table_clone_ret = table.clone(p35);
    local v41 = not p40 and {} or table.clone(p40);

    for i, v in ipairs(p35) do
        if not p36[i] then
            table.insert(v41, v);
        end;
    end;

    for i, v in ipairs(p35) do
        local v42 = p36[i];

        if v42 then
            local math_round_ret = math.round(v.h * 1.8);
            local v43 = (math.clamp(math_round_ret, 88, 160) - 44) * v42.size / 100 + 44;
            local math_round_ret2 = math.round(v43);
            local math_round_ret3 = math.round(math_round_ret2 * v.w / v.h);
            table_clone_ret[i] = u16.fit(p39, v41, v42.x * p37, v42.y * p38, math_round_ret3, math_round_ret2);
            table.insert(v41, table_clone_ret[i]);
        end;
    end;

    return table_clone_ret;
end;

return u16;