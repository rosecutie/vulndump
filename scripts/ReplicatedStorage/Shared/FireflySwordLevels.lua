-- Decompiled with Potassium's decompiler.

local u1 = {
    IDS = table.freeze({ 14366, 17452, 17454, 17456, 17458, 17460, 17462 })
};
u1.ITEM = u1.IDS[1];
u1.MAX = #u1.IDS;
local u2 = {};
local v3 = {};

for i, v in ipairs(u1.IDS) do
    u2[v] = i;
    v3[i] = table.freeze({
        cost = 0,
        copies = i == 1 and 0 or 1
    });
end;

u1.LEVELS = table.freeze(v3);

function u1.LevelOfItem(p4) -- Line: 16
    -- upvalues: u2 (copy)
    if typeof(p4) == "number" then
        return u2[p4];
    end;

    return nil;
end;

function u1.IsSword(p5) -- Line: 20
    -- upvalues: u1 (copy)
    return u1.LevelOfItem(p5) ~= nil;
end;

function u1.Eidolon(p6) -- Line: 24
    -- upvalues: u1 (copy)
    return (u1.LevelOfItem(p6) or 1) - 1;
end;

return table.freeze(u1);