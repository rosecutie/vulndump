-- Decompiled with Potassium's decompiler.

local u1 = {
    CATEGORIES = { "Idea", "Item", "Balance", "Other" },
    MIN_CHARS = 20,
    MAX_CHARS = 500,
    MIN_LEVEL = 5,
    COOLDOWN = 600,
    PER_DAY = 5
};

function u1.ValidCategory(p2) -- Line: 15
    -- upvalues: u1 (copy)
    local v3;

    if typeof(p2) == "string" then
        v3 = table.find(u1.CATEGORIES, p2) ~= nil;
    else
        v3 = false;
    end;

    return v3;
end;

return u1;