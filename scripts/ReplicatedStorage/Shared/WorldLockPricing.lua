-- Decompiled with Potassium's decompiler.

local u1 = {
    PRODUCT_KEY = "world_lock",
    TIERS = table.freeze({
        table.freeze({
            upTo = 10,
            price = 5000
        }),
        table.freeze({
            upTo = 25,
            price = 6500
        }),
        table.freeze({
            upTo = 50,
            price = 8500
        }),
        table.freeze({
            upTo = (1 / 0),
            price = 10000
        })
    })
};

local function isFinite(p2) -- Line: 21
    local v3;

    if typeof(p2) == "number" and (p2 == p2 and p2 ~= (1 / 0)) then
        v3 = p2 ~= (-1 / 0);
    else
        v3 = false;
    end;

    return v3;
end;

local function normalizeBought(p4: number) -- Line: 25
    return (typeof(p4) ~= "number" or p4 ~= p4) and 0 or (p4 == (1 / 0) and (1 / 0) or (p4 <= 0 and 0 or math.floor(p4)));
end;

local function formatNumber(p5: number) -- Line: 38
    local math_floor_ret = math.floor(p5);
    local v6 = tostring(math_floor_ret);
    local v7;

    repeat
        v6, v7 = string.gsub(v6, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v7 == 0;

    return v6;
end;

function u1.UnitPrice(p8: number) -- Line: 51
    -- upvalues: u1 (copy)
    local TIERS = u1.TIERS;

    if typeof(p8) ~= "number" or p8 ~= p8 then
        return TIERS[1].price;
    end;

    if p8 == (1 / 0) then
        return TIERS[#TIERS].price;
    end;

    local math_floor_ret = math.floor(p8);
    local math_max_ret = math.max(1, math_floor_ret);

    for _, v in ipairs(TIERS) do
        if math_max_ret <= v.upTo then
            return v.price;
        end;
    end;

    return TIERS[#TIERS].price;
end;

function u1.TotalCost(p9: number, p10: number) -- Line: 69
    -- upvalues: u1 (copy)
    local v11;

    if typeof(p10) == "number" and (p10 == p10 and p10 ~= (1 / 0)) then
        v11 = p10 ~= (-1 / 0);
    else
        v11 = false;
    end;

    if not v11 then
        return 0;
    end;

    local math_floor_ret = math.floor(p10);

    if math_floor_ret <= 0 then
        return 0;
    end;

    local v12 = (typeof(p9) ~= "number" or p9 ~= p9) and 0 or (p9 == (1 / 0) and (1 / 0) or (p9 <= 0 and 0 or math.floor(p9)));
    local v13 = 0;

    for _, v in ipairs(u1.TIERS) do
        if math_floor_ret <= 0 then
            break;
        end;

        if v.upTo == (1 / 0) then
            return v13 + math_floor_ret * v.price;
        end;

        if v12 < v.upTo then
            local math_min_ret = math.min(math_floor_ret, v.upTo - v12);
            v13 = v13 + math_min_ret * v.price;
            v12 = v12 + math_min_ret;
            math_floor_ret = math_floor_ret - math_min_ret;
        end;
    end;

    return v13;
end;

function u1.MaxAffordable(p14: number, p15: number, p16: number) -- Line: 99
    -- upvalues: u1 (copy)
    local v17;

    if typeof(p16) == "number" and (p16 == p16 and p16 ~= (1 / 0)) then
        v17 = p16 ~= (-1 / 0);
    else
        v17 = false;
    end;

    if not v17 or p16 < 1 then
        return 0;
    end;

    local math_floor_ret = math.floor(p16);

    if typeof(p15) ~= "number" or (p15 ~= p15 or p15 <= 0) then
        return 0;
    end;

    if p15 == (1 / 0) then
        return math_floor_ret;
    end;

    local math_floor_ret2 = math.floor(p15);
    local v18 = (typeof(p14) ~= "number" or p14 ~= p14) and 0 or (p14 == (1 / 0) and (1 / 0) or (p14 <= 0 and 0 or math.floor(p14)));
    local v19 = 0;

    for _, v in ipairs(u1.TIERS) do
        local v20 = math_floor_ret - v19;

        if v20 <= 0 then
            break;
        end;

        if v.upTo ~= (1 / 0) then
            v20 = v18 >= v.upTo and 0 or math.min(v20, v.upTo - v18);
        end;

        if v20 > 0 then
            local math_min_ret = math.min(v20, math_floor_ret2 // v.price);
            v19 = v19 + math_min_ret;
            math_floor_ret2 = math_floor_ret2 - math_min_ret * v.price;

            if v.upTo ~= (1 / 0) then
                v18 = v18 + math_min_ret;
            end;

            if math_min_ret < v20 then
                break;
            end;
        end;
    end;

    return v19;
end;

function u1.Describe(p21: number) -- Line: 142
    -- upvalues: u1 (copy), formatNumber (copy)
    local v22 = (typeof(p21) ~= "number" or p21 ~= p21) and 0 or (p21 == (1 / 0) and (1 / 0) or (p21 <= 0 and 0 or math.floor(p21)));
    local v23 = v22 == (1 / 0) and (1 / 0) or v22 + 1;
    local TIERS = u1.TIERS;
    local v24 = 0;

    for i, v in ipairs(TIERS) do
        if v.upTo == (1 / 0) or v23 <= v.upTo then
            local v25 = TIERS[i + 1];

            if v25 == nil or v.upTo == (1 / 0) then
                return string.format("%sg each (%d+/day, resets 00:00 UTC)", formatNumber(v.price), v24 + 1);
            end;

            return string.format("%sg each (%d-%d/day) | Next tier: %sg", formatNumber(v.price), v24 + 1, v.upTo, (formatNumber(v25.price)));
        end;

        v24 = v.upTo;
    end;

    return string.format("%sg each (%d+/day, resets 00:00 UTC)", formatNumber(TIERS[#TIERS].price), v24 + 1);
end;

return table.freeze(u1);