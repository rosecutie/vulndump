-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Rings = require(script.Parent.Rings);
local u1 = {
    GHOST = "StaffGhost",
    INVISIBLE = "StaffInvisible",
    GHOST_TINT = Color3.fromRGB(200, 255, 255)
};

function u1.IsGhost(p2: userdata?) -- Line: 23
    -- upvalues: u1 (copy)
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = p2:GetAttribute(u1.GHOST) == true;
    end;

    return v3;
end;

function u1.IsInvisible(p4: userdata?) -- Line: 27
    -- upvalues: u1 (copy)
    local v5;

    if p4 == nil then
        v5 = false;
    else
        v5 = p4:GetAttribute(u1.INVISIBLE) == true;
    end;

    return v5;
end;

function u1.IsStaffViewer(p6: userdata) -- Line: 32
    local Attribute = p6:GetAttribute("StaffRole");
    local v7;

    if typeof(Attribute) == "string" then
        v7 = Attribute ~= "Player";
    else
        v7 = false;
    end;

    return v7;
end;

function u1.HiddenFrom(p8: userdata, p9: userdata) -- Line: 38
    -- upvalues: u1 (copy)
    local v10;

    if p8 == p9 then
        v10 = false;
    else
        v10 = u1.IsInvisible(p8) and not u1.IsStaffViewer(p9);
    end;

    return v10;
end;

function u1.SeenBy(p11: userdata, p12: userdata) -- Line: 44
    -- upvalues: u1 (copy), Rings (copy)
    if p11 == p12 then
        return true;
    end;

    if u1.IsStaffViewer(p12) then
        return true;
    end;

    local v13 = not u1.IsInvisible(p11) and not Rings.Worn(p11.Character, Rings.ONE);

    return v13;
end;

function u1.CountSeen(p14: table, p15: userdata) -- Line: 51
    -- upvalues: u1 (copy)
    local v16 = 0;

    for i in pairs(p14) do
        if u1.SeenBy(i, p15) then
            v16 = v16 + 1;
        end;
    end;

    return v16;
end;

function u1.GhostCharacter(p17: userdata) -- Line: 59
    -- upvalues: u1 (copy), Players (copy)
    return u1.IsGhost(Players:GetPlayerFromCharacter(p17));
end;

return u1;