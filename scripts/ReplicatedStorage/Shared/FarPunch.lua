-- Decompiled with Potassium's decompiler.

local PetCompanion = require(script.Parent.PetCompanion);
local TileMath = require(script.Parent.TileMath);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    ITEMS = table.freeze({
        [5480] = 3,
        [9158] = 3,
        [17034] = 2,
        [17036] = 3,
        [17038] = 3,
        [17040] = 4,
        [17042] = 4
    }),
    RING_OF_RANGE = 11094,
    RING_RANGE_ACCESS = 5,
    RING_RANGE_OTHER = 3
};
local u2 = { "HandId", "HatId", "HairId", "FaceItemId", "ShirtId", "PantsId", "FeetId", "BackId", "ChestId", "AncesId" };

function u1.WeaponRange(p3: userdata?, p4: boolean?) -- Line: 42
    -- upvalues: Zombie (copy), u1 (copy), u2 (copy)
    if not p3 then
        return 0;
    end;

    local v5;

    if Zombie.Worn(p3, "HandId") == u1.RING_OF_RANGE then
        if p4 then
            v5 = u1.RING_RANGE_ACCESS;
        else
            v5 = u1.RING_RANGE_OTHER;
        end;
    else
        v5 = 0;
    end;

    for _, v in ipairs(u2) do
        local v6 = Zombie.Worn(p3, v);
        local v7;

        if typeof(v6) == "number" then
            v7 = u1.ITEMS[v6];
        else
            v7 = nil;
        end;

        if v7 and v5 < v7 then
            v5 = v7;
        end;
    end;

    return v5;
end;

function u1.Range(p8: userdata?, p9: boolean?) -- Line: 58
    -- upvalues: u1 (copy), PetCompanion (copy)
    if not p8 then
        return 0;
    end;

    local v10 = u1.WeaponRange(p8, p9);

    return math.max(v10, PetCompanion.FarPunch(p8));
end;

function u1.HasWorldAccess(p11: userdata?, p12: number) -- Line: 66
    if not p11 then
        return false;
    end;

    local Attribute = p11:GetAttribute("OwnerUserId");

    if typeof(Attribute) == "number" and (Attribute ~= 0 and Attribute == p12) then
        return true;
    end;

    local v13 = tostring(p12);

    if p11:GetAttribute("Access_" .. v13) == true then
        return true;
    end;

    local Attribute2 = p11:GetAttribute("AccessUserIds");
    local v14;

    if typeof(Attribute2) == "string" then
        v14 = string.find("," .. Attribute2 .. ",", "," .. v13 .. ",", 1, true) ~= nil;
    else
        v14 = false;
    end;

    return v14;
end;

function u1.Extra(p15: vector, p16: number, p17: number, p18: number, p19: number) -- Line: 78
    -- upvalues: TileMath (copy)
    local v20 = {};

    if p18 <= 1 then
        return v20;
    end;

    local v21, v22 = TileMath.WorldToGrid(p15);
    local v23 = p16 - v21;
    local v24 = p17 - v22;
    local math_abs_ret = math.abs(v23);
    local math_abs_ret2 = math.abs(v24);
    local math_max_ret = math.max(math_abs_ret, math_abs_ret2);
    local v25 = p18 - math.max(0, math_max_ret - 1);
    local math_max_ret2 = math.max(1, v25);
    local v26 = v23 > 0 and 1 or (v23 < 0 and -1 or 0);
    local v27 = v24 > 0 and 1 or (v24 < 0 and -1 or 0);
    local v28 = v26 == 0 and v27 == 0 and (p19 < 0 and -1 or 1) or v26;

    for i = 1, math_max_ret2 - 1 do
        local v29 = p16 + v28 * i;
        local v30 = p17 + v27 * i;

        if not TileMath.IsInsideWorld(v29, v30) then
            break;
        end;

        table.insert(v20, Vector2.new(v29, v30));
        local _ = i;
    end;

    return v20;
end;

return u1;