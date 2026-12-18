-- Decompiled with Potassium's decompiler.

local u1 = {
    SPRITE = table.freeze({
        sheet = "particles.png",
        cell = { 13, 12 }
    }),
    P = table.freeze({
        interval = 0.05,
        anchorX = 1,
        anchorY = 0.5,
        emitterX = 0,
        emitterY = 0,
        accel = -20,
        life = 1,
        scale = 0.75,
        sizeStart = 0.5,
        sizeEnd = 0.1,
        alphaStart = 1,
        alphaEnd = 0,
        stretch = 1.1,
        sideNear = 7,
        sideFar = 16,
        rightY = 14,
        leftY = 16,
        sway = 3,
        swayMs = 500
    }),
    COLORS = table.freeze({
        [17] = Color3.new(1, 0.8, 0.3),
        [18] = Color3.new(0.85, 0.2, 0.1),
        [19] = Color3.new(0.3, 0.9, 1),
        [20] = Color3.new(0.3, 1, 0.3)
    })
};
local u2 = {
    [5078] = 17,
    [5126] = 17,
    [5084] = 18,
    [5180] = 18,
    [5080] = 19,
    [5144] = 19,
    [5082] = 20,
    [5162] = 20,
    [7166] = 119,
    [7168] = 119,
    [7170] = 119,
    [7172] = 119,
    [7174] = 119,
    [9212] = 119
};
local u3 = { { 5128, 29 }, { 5182, 28 }, { 5146, 30 }, { 5164, 31 } };

function u1.EffectId(p4: number) -- Line: 49
    -- upvalues: u2 (copy), u3 (copy)
    local v5 = u2[p4];

    if v5 then
        return v5;
    end;

    for _, v in u3 do
        local v6 = p4 - v[1];

        if v6 >= 0 and v6 < 15 then
            return v[2];
        end;
    end;

    return 0;
end;

function u1.BaseEffect(p7: number) -- Line: 60
    return p7 == 28 and 18 or ((p7 == 29 or p7 == 119) and 17 or (p7 == 30 and 19 or (p7 == 31 and 20 or p7)));
end;

function u1.SpawnOffset(p8: number) -- Line: 70
    -- upvalues: u1 (copy)
    local P = u1.P;
    local math_sin_ret = math.sin(p8 % P.swayMs / P.swayMs * 3.141592653589793 * 2);
    local v9 = (math_sin_ret * 0.5 + 0.5) * -P.sway;
    local v10 = P.sideNear + math.random() * (P.sideFar - P.sideNear);

    if math_sin_ret > 0 then
        return -v10 + P.emitterX, P.leftY + v9 + P.emitterY;
    end;

    return v10 + P.emitterX, P.rightY + v9 + P.emitterY;
end;

return u1;