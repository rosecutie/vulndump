-- Decompiled with Potassium's decompiler.

local PlaymodItems = require(script.Parent.PlaymodItems);
local TileConfig = require(script.Parent.TileConfig);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    ENHANCED = table.freeze({
        [98] = true,
        [734] = true,
        [1438] = true,
        [1708] = true,
        [1836] = true,
        [9536] = true,
        [16248] = true,
        [17034] = true,
        [17036] = true,
        [17038] = true,
        [17040] = true,
        [17042] = true
    }),
    ONE_HIT = table.freeze({
        [2952] = table.freeze({
            [2] = true,
            [14] = true
        }),
        [7434] = table.freeze({
            [1536] = true,
            [850] = true
        })
    }),
    MOST_HITS = table.freeze({
        [9502] = 2,
        [17038] = 3,
        [17040] = 3,
        [17042] = 2
    })
};
local table_freeze_ret = table.freeze({
    [5638] = true,
    [9850] = true,
    [10266] = true,
    [6946] = true,
    [6948] = true,
    [6950] = true,
    [6952] = true,
    [6954] = true
});
local u2 = { "HatId", "HairId", "FaceItemId", "ShirtId", "PantsId", "FeetId", "HandId", "BackId", "ChestId" };

local function enhanced(p3: userdata) -- Line: 54
    -- upvalues: PlaymodItems (copy), u2 (copy), Zombie (copy), u1 (copy)
    if PlaymodItems.Wears(p3, PlaymodItems.PUNCH_DAMAGE) then
        return true;
    end;

    for _, v in u2 do
        local v4 = Zombie.Worn(p3, v);

        if typeof(v4) == "number" and u1.ENHANCED[v4] then
            return true;
        end;
    end;

    return false;
end;

function u1.MaxHits(p5: userdata?, p6: number, p7: number, p8: boolean?) -- Line: 63
    -- upvalues: TileConfig (copy), Zombie (copy), u1 (copy), enhanced (copy), table_freeze_ret (copy)
    if not p5 or (p8 or (p7 <= 1 or TileConfig.IsSeed(p6))) then
        return p7;
    end;

    local v9 = Zombie.Worn(p5, "HandId");
    local v10;

    if typeof(v9) == "number" then
        v10 = u1.ONE_HIT[v9];
    else
        v10 = nil;
    end;

    if v10 and v10[p6] then
        return 1;
    end;

    if enhanced(p5) then
        local math_floor_ret = math.floor(p7 * 6 / 8);
        p7 = math.max(1, math_floor_ret);
    end;

    if p7 > 1 and v9 == 1874 then
        p7 = p7 - 1;
    end;

    local v11;

    if typeof(v9) == "number" then
        v11 = u1.MOST_HITS[v9];
    else
        v11 = nil;
    end;

    if v11 and (v11 < p7 and not table_freeze_ret[p6]) then
        if TileConfig.IsLock(p6) then
            v11 = p7;
        end;
    else
        v11 = p7;
    end;

    return v11;
end;

return u1;