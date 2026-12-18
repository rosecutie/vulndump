-- Decompiled with Potassium's decompiler.

local Zombie = require(script.Parent.Zombie);
local PetCompanion = require(script.Parent.PetCompanion);
local PlaymodItems = require(script.Parent.PlaymodItems);
local u4 = {
    FORCE = 1874,
    WINDS = 1876,
    WISDOM = 1996,
    WATER = 2970,
    ONE = 1904,
    SHRINKING = 6028,
    NATURE = 6846,
    RANGE = 11094,
    FORCE_KNOCKBACK = 1.6,
    WISDOM_CHANCE = 10,
    NATURE_BOOST = 0.02,
    SHRINK_SCALE = 0.6,

    Worn = function(p1: userdata?, p2: number) -- Line: 36, Name: Worn
        -- upvalues: Zombie (copy)
        local v3;

        if p1 == nil then
            v3 = false;
        else
            v3 = Zombie.Worn(p1, "HandId") == p2;
        end;

        return v3;
    end,

    STAFF_REACH = 1000
};

local function isStaff(p5: userdata?) -- Line: 44
    if p5 then
        p5 = game:GetService("Players"):GetPlayerFromCharacter(p5);
    end;

    if not p5 then
        return false;
    end;

    local Attribute = p5:GetAttribute("StaffRole");

    return (Attribute == "FireflyTeam" or (Attribute == "Moderator" or p5:GetAttribute("IsAdmin") == true)) and true or p5:GetAttribute("Admin") == true;
end;

function u4.Reach(p6: userdata?) -- Line: 54
    -- upvalues: isStaff (copy), u4 (copy), PetCompanion (copy)
    if isStaff(p6) then
        return u4.STAFF_REACH;
    end;

    return (u4.Worn(p6, u4.RANGE) and 1 or 0) + PetCompanion.Reach(p6);
end;

local function punchReach(p7: userdata?, p8: boolean) -- Line: 59
    -- upvalues: isStaff (copy), u4 (copy), PetCompanion (copy)
    if isStaff(p7) then
        return u4.STAFF_REACH;
    end;

    return (u4.Worn(p7, u4.RANGE) and 1 or 0) + PetCompanion.PunchReach(p7, p8);
end;

function u4.PunchReach(p9: userdata?) -- Line: 64
    -- upvalues: isStaff (copy), u4 (copy), PetCompanion (copy)
    if isStaff(p9) then
        return u4.STAFF_REACH;
    end;

    return (u4.Worn(p9, u4.RANGE) and 1 or 0) + PetCompanion.PunchReach(p9, false);
end;

function u4.PlayerPunchReach(p10: userdata?) -- Line: 69
    -- upvalues: isStaff (copy), u4 (copy), PetCompanion (copy)
    if isStaff(p10) then
        return u4.STAFF_REACH;
    end;

    return (u4.Worn(p10, u4.RANGE) and 1 or 0) + PetCompanion.PunchReach(p10, true);
end;

function u4.PlaceReach(p11: userdata?) -- Line: 74
    -- upvalues: isStaff (copy), u4 (copy), PlaymodItems (copy), PetCompanion (copy)
    if isStaff(p11) then
        return u4.STAFF_REACH;
    end;

    local v12 = ((u4.Worn(p11, u4.RANGE) or PlaymodItems.Wears(p11, PlaymodItems.BUILD_RANGE)) and 1 or 0) + PetCompanion.PlaceReach(p11);

    return not require(script.Parent.Xenonite).Apply(p11, "LONG_BUILD", v12 > 0) and 0 or math.max(v12, 1);
end;

return u4;