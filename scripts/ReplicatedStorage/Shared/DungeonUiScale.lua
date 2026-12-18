-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ClientSettings = require(script.Parent.ClientSettings);
local u3 = {
    AUTO_HEIGHT = 900,
    AUTO_MAX = 1.6,
    MIN_VIEW = Vector2.new(1000, 560),

    Multiplier = function(p1: number?) -- Line: 23, Name: Multiplier
        local v2 = typeof(p1) ~= "number" and 0.5 or p1;
        local math_clamp_ret = math.clamp(v2, 0, 1);

        if math_clamp_ret <= 0.5 then
            return math_clamp_ret * 0.5 + 0.75;
        end;

        return math_clamp_ret - 0.5 + 1;
    end
};

local function touchFirst() -- Line: 28
    -- upvalues: UserInputService (copy)
    return UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
end;

function u3.Compute(p4, p5: boolean?, p6: number?) -- Line: 33
    -- upvalues: u3 (copy)
    if p5 or (p4.X < 2 or p4.Y < 2) then
        return 1;
    end;

    local v7 = math.clamp(p4.Y / u3.AUTO_HEIGHT, 1, u3.AUTO_MAX) * u3.Multiplier(p6);
    local math_min_ret = math.min(p4.X / u3.MIN_VIEW.X, p4.Y / u3.MIN_VIEW.Y);
    local math_max_ret = math.max(1, math_min_ret);
    local v8 = math.clamp(v7, 0.6, math_max_ret) * 100;

    return math.round(v8) / 100;
end;

function u3.Of(p9: userdata?) -- Line: 43
    if p9 then
        p9 = p9:FindFirstChild("DungeonUiScale");
    end;

    return not (p9 and (p9:IsA("UIScale") and p9.Scale > 0)) and 1 or p9.Scale;
end;

function u3.View(p10: userdata) -- Line: 49
    -- upvalues: u3 (copy)
    return p10.AbsoluteSize / u3.Of(p10);
end;

function u3.Px(p11: userdata?, p12: number) -- Line: 54
    -- upvalues: u3 (copy)
    return p12 / u3.Of(p11);
end;

function u3.Attach(u13: userdata, u14: function?) -- Line: 60
    -- upvalues: u3 (copy), UserInputService (copy), ClientSettings (copy)
    local DungeonUiScale = u13:FindFirstChild("DungeonUiScale");

    if DungeonUiScale and DungeonUiScale:IsA("UIScale") then
        return DungeonUiScale;
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Name = "DungeonUiScale";

    local function update() -- Line: 65
        -- upvalues: u3 (ref), u13 (copy), UserInputService (ref), ClientSettings (ref), UIScale (copy), u14 (copy)
        local v15 = u3.Compute(u13.AbsoluteSize, UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch, (ClientSettings.Get("du")));

        if math.abs(UIScale.Scale - v15) > 0.001 then
            UIScale.Scale = v15;

            if u14 then
                task.defer(u14);
            end;
        end;
    end;

    UIScale.Parent = u13;
    local v16 = u3.Compute(u13.AbsoluteSize, UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch, (ClientSettings.Get("du")));

    if math.abs(UIScale.Scale - v16) > 0.001 then
        UIScale.Scale = v16;

        if u14 then
            task.defer(u14);
        end;
    end;

    u13:GetPropertyChangedSignal("AbsoluteSize"):Connect(update);
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(update);
    ClientSettings.Changed:Connect(function(p17: string?) -- Line: 76
        -- upvalues: u3 (ref), u13 (copy), UserInputService (ref), ClientSettings (ref), UIScale (copy), u14 (copy)
        if p17 == nil or p17 == "du" then
            local v18 = u3.Compute(u13.AbsoluteSize, UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch, (ClientSettings.Get("du")));

            if math.abs(UIScale.Scale - v18) > 0.001 then
                UIScale.Scale = v18;

                if u14 then
                    task.defer(u14);
                end;
            end;
        end;
    end);

    return UIScale;
end;

return u3;