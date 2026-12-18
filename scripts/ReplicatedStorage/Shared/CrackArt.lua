-- Decompiled with Potassium's decompiler.

local ItemIcon = require(script.Parent.ItemIcon);
local ItemRenderer = require(script.Parent.ItemRenderer);
local Zombie = require(script.Parent.Zombie);
local u3 = {
    Style = function(p1) -- Line: 26, Name: Style
        -- upvalues: ItemRenderer (copy)
        if typeof(p1) ~= "number" or p1 <= 0 then
            return nil;
        end;

        local v2 = ItemRenderer.Get(p1);

        if v2 then
            v2 = v2.crack;
        end;

        if type(v2) == "table" and (type(v2.s) == "string" and (type(v2.stages) == "table" and #v2.stages ~= 0)) then
            return v2;
        end;

        return nil;
    end
};

function u3.HandOf(p4: userdata?) -- Line: 38
    -- upvalues: u3 (copy), Zombie (copy)
    local v5;

    if p4 then
        v5 = p4:GetAttribute("BackId");
    else
        v5 = p4;
    end;

    if p4 and (p4:GetAttribute("ItemTransformed") == true and (typeof(v5) == "number" and u3.Style(v5))) then
        return v5;
    end;

    local v6 = Zombie.Worn(p4, "HandId");

    if typeof(v6) == "number" and u3.Style(v6) then
        return v6;
    end;

    if p4 then
        p4 = p4:GetAttribute("HatId");
    end;

    if typeof(p4) == "number" and u3.Style(p4) then
        return p4;
    end;

    return (typeof(v5) ~= "number" or not u3.Style(v5)) and 0 or v5;
end;

function u3.Stage(p7: number, p8: number) -- Line: 51
    local v9 = p7 / math.max(1, p8);
    local v10 = math.clamp(v9, 0, 1) * 4;
    local v11 = math.ceil(v10) - 1;

    return math.clamp(v11, 0, 3);
end;

local function rectOf(p12: table?, p13: number) -- Line: 56
    if not p12 then
        return Vector2.new(p13 * 32, 0);
    end;

    local stages = p12.stages;
    local v14 = stages[math.min(p13 + 1, #stages)];

    return Vector2.new(v14[1] * (p12.w or 32), v14[2] * (p12.h or (p12.w or 32)));
end;

function u3.Make(p15: any, p16: table?, p17: string, p18: number) -- Line: 64
    -- upvalues: ItemIcon (copy)
    local v19;

    if p16 then
        local v20 = p16.w or 32;
        local v21 = v20 / 32;
        v19 = ItemIcon.Sprite(p15, p16.s, Vector2.zero, v20, UDim2.fromScale(v21, v21));
        v19.Position = UDim2.fromScale(-(v21 - 1) / 2, -(v21 - 1) / 2);
    else
        v19 = ItemIcon.Sprite(p15, "crack.png", Vector2.zero, 32, UDim2.fromScale(1, 1));
    end;

    v19.Name = p17;
    v19.ZIndex = p18;

    return v19;
end;

function u3.SetStage(p22: any, p23: table?, p24: number) -- Line: 80
    -- upvalues: rectOf (copy)
    local v25 = rectOf(p23, p24);

    if p22.ImageRectOffset ~= v25 then
        p22.ImageRectOffset = v25;
    end;
end;

return u3;