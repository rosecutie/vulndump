-- Decompiled with Potassium's decompiler.

local u1 = {
    IDS = table.freeze({ 17034, 17036, 17038, 17040, 17042 })
};
u1.ITEM = u1.IDS[1];
u1.MAX = #u1.IDS;
u1.XP_ATTRIBUTE = "BowXP";
u1.CURRENCY = "cr";
local u2 = {};

for i, v in ipairs(u1.IDS) do
    u2[v] = i;
end;

u1.LEVELS = table.freeze({
    table.freeze({
        copies = 0,
        cost = 0
    }),
    table.freeze({
        copies = 15,
        cost = 150
    }),
    table.freeze({
        copies = 30,
        cost = 300
    }),
    table.freeze({
        copies = 50,
        cost = 600
    }),
    table.freeze({
        copies = 80,
        cost = 1000
    })
});
u1.FEATURES = table.freeze({
    aurora = 2,
    string = 2,
    walkTrail = 2,
    wings = 3,
    crack = 3,
    arrowTrail = 4,
    impact = 4,
    jumpBits = 4,
    fullShot = 5,
    maxAura = 5
});
u1.CHARGE_MULT = table.freeze({ 0.8, 0.8, 0.68, 0.68, 0.6 });
u1.STAGE_BONUS = table.freeze({
    table.freeze({
        [2] = 1,
        [3] = 2
    }),
    table.freeze({
        [2] = 1,
        [3] = 3
    }),
    table.freeze({
        [2] = 2,
        [3] = 3
    }),
    table.freeze({
        [2] = 2,
        [3] = 4
    }),
    table.freeze({
        [2] = 2,
        [3] = 4
    })
});
u1.FULL_DRAW_ONE_HIT = 4;
u1.RESONANCE_SPLASH = 5;

function u1.IsBow(p3) -- Line: 61
    -- upvalues: u2 (copy)
    local v4;

    if typeof(p3) == "number" then
        v4 = u2[p3] ~= nil;
    else
        v4 = false;
    end;

    return v4;
end;

function u1.LevelOfItem(p5) -- Line: 66
    -- upvalues: u2 (copy)
    if typeof(p5) == "number" then
        return u2[p5];
    end;

    return nil;
end;

function u1.LevelOf(p6: userdata?) -- Line: 71
    -- upvalues: u1 (copy)
    if p6 then
        p6 = p6:GetAttribute("HandId");
    end;

    return u1.LevelOfItem(p6) or 1;
end;

function u1.LevelOfPlayer(p7: userdata?) -- Line: 77
    -- upvalues: u1 (copy)
    if p7 then
        p7 = p7.Character;
    end;

    return u1.LevelOf(p7);
end;

function u1.XPOfPlayer(p8: userdata?) -- Line: 81
    -- upvalues: u1 (copy)
    if p8 then
        p8 = p8:GetAttribute(u1.XP_ATTRIBUTE);
    end;

    return (typeof(p8) ~= "number" or (p8 ~= p8 or p8 < 0)) and 0 or math.floor(p8);
end;

function u1.Has(p9: userdata?, p10: string) -- Line: 88
    -- upvalues: u1 (copy)
    local v11 = u1.FEATURES[p10];

    return v11 == nil and true or v11 <= u1.LevelOf(p9);
end;

function u1.ChargeMult(p12: userdata?) -- Line: 94
    -- upvalues: u1 (copy)
    return u1.CHARGE_MULT[u1.LevelOf(p12)] or u1.CHARGE_MULT[1];
end;

function u1.StageBonus(p13: userdata?, p14: number) -- Line: 99
    -- upvalues: u1 (copy)
    return (u1.STAGE_BONUS[u1.LevelOf(p13)] or u1.STAGE_BONUS[1])[p14] or 0;
end;

function u1.IsFullDrawOneHit(p15: userdata?, p16: number) -- Line: 105
    -- upvalues: u1 (copy)
    local v17;

    if p16 >= 3 then
        v17 = u1.LevelOf(p15) >= u1.FULL_DRAW_ONE_HIT;
    else
        v17 = false;
    end;

    return v17;
end;

function u1.HasResonanceSplash(p18: userdata?, p19: number) -- Line: 110
    -- upvalues: u1 (copy)
    local v20;

    if p19 >= 3 then
        v20 = u1.LevelOf(p18) >= u1.RESONANCE_SPLASH;
    else
        v20 = false;
    end;

    return v20;
end;

return table.freeze(u1);