-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 250
};

function u1.Step(p2: number) -- Line: 27
    -- upvalues: u1 (copy)
    if u1.MAX <= p2 then
        return 0;
    end;

    local v3 = math.max(1, p2) ^ 1.5 * 150;

    return math.floor(v3);
end;

local u4 = { 0 };

for i = 1, u1.MAX - 1 do
    u4[i + 1] = u4[i] + u1.Step(i);
    local _ = i;
end;

function u1.Total(p5: number) -- Line: 38
    -- upvalues: u4 (copy), u1 (copy)
    local math_floor_ret = math.floor(p5);

    return u4[math.clamp(math_floor_ret, 1, u1.MAX)];
end;

function u1.LevelFor(p6: number) -- Line: 43
    -- upvalues: u1 (copy), u4 (copy)
    local MAX = u1.MAX;
    local v7 = 1;

    while v7 < MAX do
        local v8 = (v7 + MAX + 1) // 2;

        if u4[v8] <= p6 then
            v7 = v8;
        else
            MAX = v8 - 1;
        end;
    end;

    return v7;
end;

function u1.BreakXP(p9: number?) -- Line: 53
    if typeof(p9) ~= "number" or (p9 < 1 or p9 >= 999) then
        return 1;
    end;

    local v10 = math.min(p9, 200) / 5;

    return math.floor(v10) + 1;
end;

return u1;