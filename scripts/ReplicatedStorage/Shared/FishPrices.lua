-- Decompiled with Potassium's decompiler.

local u1 = {
    [3000] = 2,
    [3026] = 2,
    [3038] = 1,
    [3032] = 1,
    [3034] = 1,
    [3036] = 1,
    [3024] = 2,
    [4958] = 3,
    [5542] = 3,
    [5538] = 3,
    [5580] = 3,
    [5574] = 3,
    [5552] = 3,
    [5548] = 3,
    [3092] = 3,
    [3094] = 3,
    [3096] = 3,
    [3220] = 3,
    [3222] = 3,
    [3224] = 3,
    [3226] = 3,
    [5448] = 3,
    [5450] = 3,
    [3434] = 3,
    [3436] = 3,
    [3438] = 3,
    [3440] = 3,
    [3544] = 3,
    [3550] = 3,
    [3620] = 3,
    [3746] = 3,
    [3820] = 3,
    [5100] = 3,
    [10264] = 3
};

return table.freeze({
    PerLb = function(p2: number) -- Line: 67, Name: PerLb
        -- upvalues: u1 (copy)
        return u1[p2];
    end,

    Value = function(p3: number, p4: number) -- Line: 72, Name: Value
        -- upvalues: u1 (copy)
        local v5 = u1[p3];

        return (not v5 or p4 < 1) and 0 or math.floor(p4) * v5;
    end,

    Label = function(p6: number) -- Line: 79, Name: Label
        -- upvalues: u1 (copy)
        local v7 = u1[p6];

        if v7 then
            return string.format("%d %s per lb", v7, v7 == 1 and "gem" or "gems");
        end;

        return nil;
    end
});