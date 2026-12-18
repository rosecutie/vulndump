-- Decompiled with Potassium's decompiler.

local u1 = {
    MOD_TYPE = "MOMENTUM",
    ATTR_UNTIL = "MomentumUntil",
    BONUS_PCT = 30,
    MAX_SECONDS = 3600,
    ICON = 112,
    GRANTS = {
        dungeon = {
            seconds = 1800,
            label = "Dungeon Clear"
        },
        rift_battle = {
            seconds = 600,
            label = "Starlight Rift"
        },
        rift_clear = {
            seconds = 1800,
            label = "Rift Boss Clear"
        },
        ghost = {
            seconds = 180,
            label = "Ghost Hunting"
        },
        boss_ghost = {
            seconds = 1200,
            label = "Boss Ghost"
        },
        fishing = {
            seconds = 180,
            label = "Fishing"
        },
        fish_training = {
            seconds = 1800,
            label = "Fish Graduation"
        },
        surgery = {
            seconds = 360,
            label = "Surgery"
        },
        diner = {
            seconds = 1200,
            label = "Firefly Diner"
        },
        cooking = {
            seconds = 240,
            label = "Home Cooking"
        }
    }
};

function u1.ComputeBonus(p2: number, p3: number) -- Line: 32
    -- upvalues: u1 (copy)
    if p2 <= 0 or (p2 ~= p2 or p2 == (1 / 0)) then
        return 0;
    end;

    local v4 = p2 * u1.BONUS_PCT;
    local math_floor_ret = math.floor(v4 / 100);

    return math_floor_ret + (p3 < (v4 - math_floor_ret * 100) / 100 and 1 or 0);
end;

function u1.FormatClock(p5: number) -- Line: 43
    if p5 ~= p5 or p5 <= 0 then
        return "00:00";
    end;

    local math_ceil_ret = math.ceil(p5);
    local math_floor_ret = math.floor(math_ceil_ret / 60);

    return string.format("%02d:%02d", math_floor_ret, math_ceil_ret % 60);
end;

return u1;