-- Decompiled with Potassium's decompiler.

local u1 = {
    DAY = 86400,
    WEEK = 604800,
    WEEK_MONDAY_SHIFT = 259200,
    LAUNCH_YEAR = 2026,
    LAUNCH_MONTH = 12,
    LAUNCH_KEY = "2.3",
    LEGACY_PREV_KEY = "2.2",
    RESET_SYSTEMS = table.freeze({ "DungeonRank", "RiftRank", "Moonspire" }),
    RESET_BASE = table.freeze({
        DungeonRank = table.freeze({
            n = 1,
            at = 1796947200
        }),
        RiftRank = table.freeze({
            n = 1,
            at = 1796947200
        }),
        Moonspire = table.freeze({
            n = 1,
            at = 1796947200
        })
    }),
    RESET_ATTR = "SeasonReset_",
    RESET_AT_ATTR = "SeasonResetAt_"
};

function u1.ResetEpoch(u2: string) -- Line: 41
    -- upvalues: u1 (copy)
    local v3 = u1.RESET_BASE[u2];
    local v4 = not v3 and 0 or v3.n;
    local v5 = not v3 and 0 or v3.at;
    local v6, v7, v8 = pcall(function() -- Line: 44
        -- upvalues: u1 (ref), u2 (copy)
        local Workspace = game:GetService("Workspace");

        return Workspace:GetAttribute(u1.RESET_ATTR .. u2), Workspace:GetAttribute(u1.RESET_AT_ATTR .. u2);
    end);

    if v6 and (typeof(v7) == "number" and v4 < v7) then
        v4 = math.floor(v7);

        if typeof(v8) == "number" then
            return v4, v8;
        end;
    end;

    return v4, v5;
end;

u1.SHORT_MONTHS = table.freeze({ "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" });
u1.MONTHS = table.freeze({ "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" });

function u1.DayNumber(p9: number, p10: number, p11: number) -- Line: 82
    if p10 <= 2 then
        p9 = p9 - 1;
    end;

    local v12;

    if p9 >= 0 then
        v12 = p9;
    else
        v12 = p9 - 399;
    end;

    local v13 = v12 // 400;
    local v14 = p9 - v13 * 400;

    return v13 * 146097 + (v14 * 365 + v14 // 4 - v14 // 100 + (((p10 + 9) % 12 * 153 + 2) // 5 + p11 - 1)) - 719468;
end;

function u1.Civil(p15: number) -- Line: 93
    local v16 = p15 + 719468;
    local v17;

    if v16 >= 0 then
        v17 = v16;
    else
        v17 = v16 - 146096;
    end;

    local v18 = v17 // 146097;
    local v19 = v16 - v18 * 146097;
    local v20 = (v19 - v19 // 1460 + v19 // 36524 - v19 // 146096) // 365;
    local v21 = v19 - (v20 * 365 + v20 // 4 - v20 // 100);
    local v22 = (v21 * 5 + 2) // 153;
    local v23;

    if v22 < 10 then
        v23 = v22 + 3;
    else
        v23 = v22 - 9;
    end;

    return v20 + v18 * 400 + (v23 <= 2 and 1 or 0), v23, v21 - (v22 * 153 + 2) // 5 + 1;
end;

function u1.Weekday(p24: number) -- Line: 106
    return (p24 + 4) % 7;
end;

function u1.UtcMidnight(p25: number, p26: number, p27: number) -- Line: 111
    -- upvalues: u1 (copy)
    return u1.DayNumber(p25, p26, p27) * u1.DAY;
end;

function u1.NextMonth(p28: number, p29: number) -- Line: 115
    if p29 >= 12 then
        return p28 + 1, 1;
    end;

    return p28, p29 + 1;
end;

function u1.PrevMonth(p30: number, p31: number) -- Line: 122
    if p31 <= 1 then
        return p30 - 1, 12;
    end;

    return p30, p31 - 1;
end;

function u1.Week(p32: number?) -- Line: 132
    -- upvalues: u1 (copy)
    local v33 = p32 or os.time();
    local v34 = (math.floor(v33) + u1.WEEK_MONDAY_SHIFT) / u1.WEEK;

    return math.floor(v34);
end;

function u1.WeekStartsAt(p35: number) -- Line: 137
    -- upvalues: u1 (copy)
    return math.floor(p35) * u1.WEEK - u1.WEEK_MONDAY_SHIFT;
end;

function u1.WeekEndsAt(p36: number) -- Line: 141
    -- upvalues: u1 (copy)
    return (math.floor(p36) + 1) * u1.WEEK - u1.WEEK_MONDAY_SHIFT;
end;

function u1.WeekRemaining(p37: number?) -- Line: 145
    -- upvalues: u1 (copy)
    local v38 = p37 or os.time();
    local math_floor_ret = math.floor(v38);
    local v39 = u1.WeekEndsAt(u1.Week(math_floor_ret)) - math_floor_ret;

    return math.max(0, v39);
end;

local function monthlySeasonRaw(p40: number?, p41: string) -- Line: 154
    -- upvalues: u1 (copy)
    local v42 = p40 or os.time();
    local math_floor_ret = math.floor(v42);
    local math_floor_ret2 = math.floor(math_floor_ret / u1.DAY);
    local v43, v44 = u1.Civil(math_floor_ret2);
    local v45 = (v43 - u1.LAUNCH_YEAR) * 12 + (v44 - u1.LAUNCH_MONTH) + 1;

    if v45 <= 1 then
        local v46 = u1.UtcMidnight(u1.LAUNCH_YEAR, u1.LAUNCH_MONTH, 1);
        local v47, v48 = u1.NextMonth(u1.LAUNCH_YEAR, u1.LAUNCH_MONTH);
        local v49 = u1.UtcMidnight(v47, v48, 1);

        return {
            num = 1,
            year = u1.LAUNCH_YEAR,
            month = u1.LAUNCH_MONTH,
            key = u1.LAUNCH_KEY,
            monthKey = string.format("%04d-%02d", u1.LAUNCH_YEAR, u1.LAUNCH_MONTH),
            label = string.format("%s %d", u1.SHORT_MONTHS[u1.LAUNCH_MONTH], u1.LAUNCH_YEAR),
            storeName = p41 .. "_" .. u1.LAUNCH_KEY,
            prevKey = u1.LEGACY_PREV_KEY,
            prevStoreName = p41 .. "_" .. u1.LEGACY_PREV_KEY,
            champKey = "Champions_" .. u1.LEGACY_PREV_KEY,
            startsAt = v46,
            endsAt = v49,
            remaining = math.max(0, v49 - math_floor_ret)
        };
    end;

    local v50, v51 = u1.NextMonth(v43, v44);
    local v52, v53 = u1.PrevMonth(v43, v44);
    local string_format_ret = string.format("%04d-%02d", v43, v44);
    local string_format_ret2 = string.format("%s %d", u1.SHORT_MONTHS[v44] or "Jan", v43);
    local v54 = u1.UtcMidnight(v43, v44, 1);
    local v55 = u1.UtcMidnight(v50, v51, 1);
    local string_format_ret3 = string.format("%s_%04d_%02d", p41, v43, v44);
    local v56;

    if v45 == 2 then
        v56 = u1.LAUNCH_KEY;
    else
        v56 = string.format("%04d-%02d", v52, v53);
    end;

    local v57;

    if v45 == 2 then
        v57 = p41 .. "_" .. u1.LAUNCH_KEY;
    else
        v57 = string.format("%s_%04d_%02d", p41, v52, v53);
    end;

    return {
        num = v45,
        year = v43,
        month = v44,
        key = string_format_ret,
        monthKey = string_format_ret,
        label = string_format_ret2,
        storeName = string_format_ret3,
        prevKey = v56,
        prevStoreName = v57,
        champKey = "Champions_" .. v56,
        startsAt = v54,
        endsAt = v55,
        remaining = math.max(0, v55 - math_floor_ret)
    };
end;

u1.MonthlySeasonRaw = monthlySeasonRaw;

function u1.MonthlySeasonAt(p58: number?, p59: string) -- Line: 217
    -- upvalues: monthlySeasonRaw (copy), u1 (copy)
    local v60 = monthlySeasonRaw(p58, p59);
    local v61, v62 = u1.ResetEpoch(p59);

    if v61 <= 0 then
        return v60;
    end;

    local v63 = "r" .. v61;
    local key = v60.key;
    local storeName = v60.storeName;
    local v64, v65 = u1.Civil((math.floor(v62 / u1.DAY)));

    if v64 == v60.year and v65 == v60.month then
        local v66 = v61 <= 1 and "" or "r" .. v61 - 1;
        v60.prevKey = key .. v66;
        v60.prevStoreName = storeName .. (v66 == "" and "" or "_" .. v66);
        v60.num = math.max(v60.num, 2);
    else
        v60.prevKey = v60.prevKey .. v63;
        v60.prevStoreName = v60.prevStoreName .. "_" .. v63;
    end;

    v60.key = key .. v63;
    v60.storeName = storeName .. "_" .. v63;
    v60.champKey = "Champions_" .. v60.prevKey;

    return v60;
end;

return u1;