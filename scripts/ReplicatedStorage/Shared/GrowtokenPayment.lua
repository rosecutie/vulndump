-- Decompiled with Potassium's decompiler.

local InventoryConfig = require(script.Parent.InventoryConfig);

return table.freeze({
    Balance = function(p1: userdata) -- Line: 7, Name: Balance
        -- upvalues: InventoryConfig (copy)
        return InventoryConfig.Count(p1, 1486) + 100 * InventoryConfig.Count(p1, 6802);
    end,

    After = function(p2: userdata, p3: number) -- Line: 11, Name: After
        -- upvalues: InventoryConfig (copy)
        if not (math.isfinite(p3) and (p3 > 0 and p3 % 1 == 0)) then
            return nil;
        end;

        local v4 = InventoryConfig.Count(p2, 1486) - p3;
        local math_ceil_ret = math.ceil(-v4 / 100);
        local math_max_ret = math.max(0, math_ceil_ret);
        local v5 = InventoryConfig.Count(p2, 6802) - math_max_ret;

        return v5 >= 0 and {
            [1486] = v4 + math_max_ret * 100,
            [6802] = v5
        } or nil;
    end
});