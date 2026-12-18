-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTRIBUTE = "SpecialPass",
    WAITING_ATTR = "SpecialPassWaiting",
    PRODUCT_KEY = "fyrefly_special_pass",
    TITLE = "Fyrefly Special Pass",
    ROBUX_PRICE = 299,
    INSTANT_LUNARIUM = 300,
    DAILY_LUNARIUM = 90,
    DAYS_PER_BUY = 30
};
u1.TOTAL_LUNARIUM = u1.INSTANT_LUNARIUM + u1.DAILY_LUNARIUM * u1.DAYS_PER_BUY;
u1.MAX_DAYS = 180;
u1.MAX_BUY_DAYS_LEFT = u1.MAX_DAYS - u1.DAYS_PER_BUY;
u1.ICON_ITEM_ID = 9508;
u1.ICON_IMAGE = "fyrefly_special_pass_icon.png";
u1.MAX_ATTR_LEN = 40;

function u1.Today(p2: number?) -- Line: 33
    local v3 = p2 or os.time();

    return math.floor(v3) // 86400;
end;

function u1.NextResetAt(p4: number?) -- Line: 37
    -- upvalues: u1 (copy)
    return (u1.Today(p4) + 1) * 86400;
end;

function u1.Parse(p5) -- Line: 41
    -- upvalues: u1 (copy)
    if typeof(p5) ~= "string" or (#p5 == 0 or #p5 > u1.MAX_ATTR_LEN) then
        return nil;
    end;

    local string_match_ret, v6, v7 = string.match(p5, "^(%d+),(%d+),(%d+)$");

    if not string_match_ret then
        return nil;
    end;

    local v8 = tonumber(string_match_ret);
    local v9 = tonumber(v6);
    local v10 = tonumber(v7);

    if v8 and (v9 and v10) then
        return v8 >= 0 and (v9 >= 0 and v10 >= 0) and {
            endDay = math.floor(v8),
            lastClaimDay = math.floor(v9),
            purchases = math.floor(v10)
        } or nil;
    end;

    return nil;
end;

function u1.Format(p11: table) -- Line: 65
    local string_format = string.format;
    local math_floor_ret = math.floor(p11.endDay);
    local math_max_ret = math.max(0, math_floor_ret);
    local math_floor_ret2 = math.floor(p11.lastClaimDay);
    local math_max_ret2 = math.max(0, math_floor_ret2);
    local math_floor_ret3 = math.floor(p11.purchases);

    return string_format("%d,%d,%d", math_max_ret, math_max_ret2, (math.max(0, math_floor_ret3)));
end;

function u1.CanClaimToday(p12: table?, p13: number) -- Line: 74
    if not p12 then
        return false;
    end;

    local v14;

    if p13 <= p12.endDay then
        v14 = p12.lastClaimDay < p13;
    else
        v14 = false;
    end;

    return v14;
end;

function u1.DaysLeft(p15: table?, p16: number) -- Line: 81
    if not p15 or p15.endDay < p16 then
        return 0;
    end;

    if p16 <= p15.lastClaimDay then
        return math.max(0, p15.endDay - p16);
    end;

    return p15.endDay - p16 + 1;
end;

function u1.IsActive(p17: table?, p18: number) -- Line: 91
    -- upvalues: u1 (copy)
    return u1.DaysLeft(p17, p18) > 0;
end;

function u1.CanBuy(p19: table?, p20: number) -- Line: 95
    -- upvalues: u1 (copy)
    return u1.DaysLeft(p19, p20) <= u1.MAX_BUY_DAYS_LEFT;
end;

function u1.CapReason(p21: table?, p22: number) -- Line: 99
    -- upvalues: u1 (copy)
    if u1.CanBuy(p21, p22) then
        return nil;
    end;

    return string.format("You can hold up to %d days of %s (%d days remaining).", u1.MAX_DAYS, u1.TITLE, u1.DaysLeft(p21, p22));
end;

function u1.Extend(p23: table?, p24: number, p25: number) -- Line: 111
    local math_floor_ret = math.floor(p24);
    local math_max_ret = math.max(1, math_floor_ret);

    return p23 and p23.endDay >= p25 and {
        endDay = p23.endDay + math_max_ret,
        lastClaimDay = p23.lastClaimDay,
        purchases = p23.purchases + 1
    } or {
        lastClaimDay = 0,
        endDay = p25 + math_max_ret - 1,
        purchases = (not p23 and 0 or p23.purchases) + 1
    };
end;

function u1.MarkClaimed(p26: table, p27: number) -- Line: 127
    return {
        endDay = p26.endDay,
        lastClaimDay = p27,
        purchases = p26.purchases
    };
end;

function u1.Waiting(p28: any, p29: number?) -- Line: 135
    -- upvalues: u1 (copy)
    local v30 = p29 or u1.Today();

    return u1.CanClaimToday(u1.Parse(p28), v30) and 1 or 0;
end;

return u1;