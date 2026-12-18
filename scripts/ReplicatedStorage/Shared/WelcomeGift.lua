-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTRIBUTE = "WelcomeGift",
    TOKEN = 9512,
    DAYS = table.freeze({ 1, 1, 1, 1, 1, 1, 4 })
};

function u1.Parse(p2) -- Line: 17
    -- upvalues: u1 (copy)
    if typeof(p2) ~= "string" then
        return nil;
    end;

    local string_match_ret, v3, v4 = string.match(p2, "^(%d),(%d),(%d+)$");

    if not string_match_ret then
        return nil;
    end;

    local v5 = tonumber(string_match_ret);
    local v6 = tonumber(v3);

    return v5 >= 1 and (#u1.DAYS >= v5 and v5 >= v6) and {
        unlocked = v5,
        claimed = v6,
        lastDay = tonumber(v4)
    } or nil;
end;

function u1.Format(p7: table) -- Line: 26
    return string.format("%d,%d,%d", p7.unlocked, p7.claimed, p7.lastDay);
end;

function u1.Waiting(p8) -- Line: 31
    -- upvalues: u1 (copy)
    local v9 = u1.Parse(p8);

    return not v9 and 0 or v9.unlocked - v9.claimed;
end;

function u1.Done(p10) -- Line: 37
    -- upvalues: u1 (copy)
    local v11 = u1.Parse(p10);
    local v12;

    if v11 == nil then
        v12 = false;
    else
        v12 = v11.claimed >= #u1.DAYS;
    end;

    return v12;
end;

function u1.Today(p13: number?) -- Line: 42
    return (p13 or os.time()) // 86400;
end;

return u1;