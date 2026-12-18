-- Decompiled with Potassium's decompiler.

local u1 = {
    BLOCK = 1618,
    BUSTED_BLOCK = 1620,
    FLAG = 1622,
    MISSING_FLAG = 1624,
    GRAVE = 1656,
    GOAL = 1658,
    GENERATOR = 1660,
    RESOURCE_KIND = 52,
    GENERATOR_KIND = 53,
    NO_TEAM = 4,
    MAX_HP = 100,
    HIT_GAP = 0.25,
    COMBO_WINDOW = 0.85,
    COMBO_CRIT = 3,
    CRIT_MULTIPLIER = 1.5,
    REGEN_DELAY = 5,
    REGEN_PER_SECOND = 20,
    SPAWN_SHIELD = 2.5,
    GOAL_COOLDOWN = 2.5,
    TEAMS = table.freeze({
        [0] = table.freeze({
            name = "Red Rabbits",
            short = "Rabbits",
            code = "`4",
            color = Color3.fromRGB(255, 72, 64)
        }),
        [1] = table.freeze({
            name = "Blue Bombers",
            short = "Bombers",
            code = "`e",
            color = Color3.fromRGB(48, 156, 255)
        }),
        [2] = table.freeze({
            name = "Yellow Yaks",
            short = "Yaks",
            code = "`9",
            color = Color3.fromRGB(255, 218, 52)
        }),
        [3] = table.freeze({
            name = "Purple Penguins",
            short = "Penguins",
            code = "`5",
            color = Color3.fromRGB(186, 98, 255)
        }),
        [4] = table.freeze({
            name = "No Team",
            short = "None",
            code = "`w",
            color = Color3.fromRGB(255, 255, 255)
        })
    })
};

function u1.Team(p2) -- Line: 53
    -- upvalues: u1 (copy)
    local TEAMS = u1.TEAMS;

    if typeof(p2) ~= "number" then
        p2 = u1.NO_TEAM;
    end;

    return TEAMS[p2] or u1.TEAMS[u1.NO_TEAM];
end;

function u1.FormatTime(p3: number) -- Line: 57
    local math_floor_ret = math.floor(p3);
    local math_max_ret = math.max(0, math_floor_ret);
    local v4 = math_max_ret // 3600;
    local v5 = math_max_ret // 60 % 60;
    local v6 = math_max_ret % 60;

    if v4 > 0 then
        return string.format("%d:%02d:%02d", v4, v5, v6);
    end;

    return string.format("%d:%02d", v5, v6);
end;

return u1;