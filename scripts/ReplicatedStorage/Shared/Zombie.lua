-- Decompiled with Potassium's decompiler.

local WorldNames = require(script.Parent.WorldNames);
local u1 = {
    ATTRIBUTE = "Zombie",
    RIFT_HAND = "RiftHandId",
    RIFT_HAND_NAME = "RiftHandName",
    TINT = Color3.fromRGB(111, 217, 45),
    CLOTHING = table.freeze({
        ShirtId = true,
        PantsId = true,
        FeetId = true,
        HairId = true,
        HatId = true,
        FaceItemId = true,
        BackId = true,
        HandId = true,
        ChestId = true,
        AncesId = true
    })
};

function u1.Is(p2: userdata?) -- Line: 31
    -- upvalues: u1 (copy)
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = p2:GetAttribute(u1.ATTRIBUTE) == true;
    end;

    return v3;
end;

function u1.RiftHand(p4: userdata?) -- Line: 37
    -- upvalues: WorldNames (copy), u1 (copy)
    if not p4 then
        return nil;
    end;

    if not WorldNames.IsRiftRoom(p4:GetAttribute("WorldName")) then
        return nil;
    end;

    local Attribute = p4:GetAttribute(u1.RIFT_HAND);

    return (typeof(Attribute) ~= "number" or Attribute <= 0) and 0 or Attribute;
end;

function u1.Worn(p5: userdata?, p6: string) -- Line: 46
    -- upvalues: u1 (copy)
    if not p5 then
        return nil;
    end;

    if u1.CLOTHING[p6] and p5:GetAttribute(u1.ATTRIBUTE) == true then
        return 0;
    end;

    if p6 == "HandId" then
        local v7 = u1.RiftHand(p5);

        if v7 ~= nil then
            return v7;
        end;
    end;

    return p5:GetAttribute(p6);
end;

return u1;