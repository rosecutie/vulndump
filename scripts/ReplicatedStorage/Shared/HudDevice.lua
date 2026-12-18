-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local u1 = {
    PHONE_HEIGHT = 500
};

function u1.Compact(p2: userdata) -- Line: 15
    -- upvalues: UserInputService (copy), u1 (copy)
    if UserInputService.TouchEnabled then
        return not UserInputService.KeyboardEnabled or math.min(p2.AbsoluteSize.X, p2.AbsoluteSize.Y) < u1.PHONE_HEIGHT;
    end;

    return false;
end;

return u1;