-- Decompiled with Potassium's decompiler.

local u1 = {
    IDS = table.freeze({ 17210, 17212, 17214, 17216, 17218, 17220 })
};
u1.ITEM = u1.IDS[1];
u1.MAX = #u1.IDS;

function u1.PunchPower(p2: number, p3: number) -- Line: 25
    -- upvalues: u1 (copy)
    if p2 == u1.MAX then
        return p3;
    end;

    return math.min(p3, p2 + 1);
end;

function u1.PunchLabel(p4: number) -- Line: 29
    -- upvalues: u1 (copy)
    return p4 == u1.MAX and "One-punch break" or p4 + 1 .. " hits per punch";
end;

local u5 = {};

for i, v in ipairs(u1.IDS) do
    u5[v] = i;
end;

u1.LEVELS = table.freeze({
    table.freeze({
        copies = 0,
        cost = 0
    }),
    table.freeze({
        copies = 1,
        cost = 0
    }),
    table.freeze({
        copies = 0,
        cost = 0
    }),
    table.freeze({
        copies = 1,
        cost = 0
    }),
    table.freeze({
        copies = 0,
        cost = 0
    }),
    table.freeze({
        copies = 0,
        cost = 0
    })
});
u1.FEATURES = table.freeze({
    cracks = 2,
    pop = 2,
    afterimages = 3,
    bigBurst = 4,
    glint = 5,
    encore = 6
});

function u1.IsHat(p6) -- Line: 55
    -- upvalues: u5 (copy)
    local v7;

    if typeof(p6) == "number" then
        v7 = u5[p6] ~= nil;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.LevelOfItem(p8) -- Line: 59
    -- upvalues: u5 (copy)
    if typeof(p8) == "number" then
        return u5[p8];
    end;

    return nil;
end;

function u1.LevelOf(p9: userdata?) -- Line: 64
    -- upvalues: u1 (copy)
    if p9 then
        p9 = p9:GetAttribute("HatId");
    end;

    return u1.LevelOfItem(p9) or 1;
end;

function u1.Worn(p10: userdata?) -- Line: 70
    -- upvalues: u1 (copy)
    local v11;

    if p10 == nil then
        v11 = false;
    else
        v11 = u1.IsHat(p10:GetAttribute("HatId"));
    end;

    return v11;
end;

function u1.Has(p12: userdata?, p13: string) -- Line: 74
    -- upvalues: u1 (copy)
    local v14 = u1.FEATURES[p13];

    return v14 == nil and true or v14 <= u1.LevelOf(p12);
end;

return table.freeze(u1);