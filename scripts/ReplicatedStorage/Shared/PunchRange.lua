-- Decompiled with Potassium's decompiler.

local PlaymodItems = require(script.Parent.PlaymodItems);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    ITEMS = table.freeze({
        [138] = "FaceItemId",
        [2976] = "FaceItemId",
        [1542] = "HandId",
        [3066] = "HandId"
    })
};

function u1.Bonus(p2: userdata?) -- Line: 24
    -- upvalues: u1 (copy), Zombie (copy), PlaymodItems (copy)
    if not p2 then
        return 0;
    end;

    local v3 = 0;

    for i, v in u1.ITEMS do
        if Zombie.Worn(p2, v) == i then
            v3 = v3 + 1;
        end;
    end;

    if PlaymodItems.Wears(p2, PlaymodItems.PUNCH_RANGE) then
        v3 = v3 + 1;
    end;

    return not require(script.Parent.Xenonite).Apply(p2, "LONG_PUNCH", v3 > 0) and 0 or math.max(v3, 1);
end;

return u1;