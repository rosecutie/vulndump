-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local script_Parent = script.Parent;
local FisherLevels = require(script_Parent.FisherLevels);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 76, 66);
local Color3_fromRGB_ret4 = Color3.fromRGB(62, 108, 128);
local Color3_fromRGB_ret5 = Color3.fromRGB(9, 31, 42);

function v1.mount(u2: userdata) -- Line: 34
    -- upvalues: Color3_fromRGB_ret5 (copy), FisherLevels (copy), ItemAtlas (copy), ItemIcon (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Players (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "RodGauge";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(38, 38);
    Frame.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame.BackgroundTransparency = 0.2;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.fromRGB(135, 184, 204);
    UIStroke.Thickness = 1.5;
    UIStroke.Transparency = 0.35;
    UIStroke.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Rod";
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(20, 20);
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    local u3 = {};

    for i = 1, 16 do
        local math_rad_ret = math.rad((i - 1) * 360 / 16 + -90);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Pip" .. i;
        Frame3.BorderSizePixel = 0;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromOffset(math.cos(math_rad_ret) * 15 + 19, math.sin(math_rad_ret) * 15 + 19);
        Frame3.Size = UDim2.fromOffset(4, 4);
        Frame3.ZIndex = 2;
        Frame3.Parent = Frame;
        u3[i] = Frame3;
        local _ = i;
    end;

    local u4 = false;
    local u5 = 0;
    local u6 = nil;

    local function heldRod() -- Line: 78
        -- upvalues: u2 (copy), FisherLevels (ref)
        local Character = u2.Character;

        if Character then
            Character = Character:GetAttribute("HandId");
        end;

        if typeof(Character) == "number" and FisherLevels.Durability(Character) then
            return Character;
        end;

        return nil;
    end;

    local function nameplate() -- Line: 85
        -- upvalues: u2 (copy)
        local Character = u2.Character;

        if Character then
            Character = Character.PrimaryPart;
        end;

        local v7 = u2:FindFirstChildOfClass("PlayerGui");

        if not (Character and v7) then
            return nil, nil;
        end;

        for _, child in ipairs(v7:GetChildren()) do
            if child.Name == "TopianNameplate" and (child:IsA("BillboardGui") and child.Adornee == Character) then
                local Content = child:FindFirstChild("Content");

                if Content and Content:IsA("Frame") then
                    for _, child2 in ipairs(Content:GetChildren()) do
                        if child2:IsA("Frame") and child2:FindFirstChildOfClass("UIListLayout") then
                            return Content, child2;
                        end;
                    end;
                end;
            end;
        end;

        return nil, nil;
    end;

    local function paint() -- Line: 103
        -- upvalues: u2 (copy), FisherLevels (ref), nameplate (copy), u4 (ref), u5 (ref), Frame (copy), u6 (ref), Frame2 (copy), ItemAtlas (ref), ItemIcon (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u3 (copy), Color3_fromRGB_ret4 (ref)
        local Character = u2.Character;

        if Character then
            Character = Character:GetAttribute("HandId");
        end;

        if typeof(Character) ~= "number" or not FisherLevels.Durability(Character) then
            Character = nil;
        end;

        local v8, v9 = nameplate();
        local v10;

        if (u4 or os.clock() < u5) and Character ~= nil then
            v10 = v8 ~= nil;
        else
            v10 = false;
        end;

        Frame.Visible = v10;

        if not (v10 and (Character and (v8 and v9))) then
            return;
        end;

        if Frame.Parent ~= v8 then
            Frame.Parent = v8;
        end;

        local v11 = v8:FindFirstChildOfClass("UIScale");
        Frame.Position = UDim2.new(0.5, math.round(v9.AbsoluteSize.X / ((not v11 or v11.Scale <= 0) and 1 or v11.Scale) / 2 + 6 + 19), 0.5, 0);

        if u6 ~= Character then
            u6 = Character;

            for _, child in ipairs(Frame2:GetChildren()) do
                child:Destroy();
            end;

            local v12 = ItemAtlas[Character];

            if v12 then
                ItemIcon.Draw(Frame2, v12, UDim2.fromScale(1, 1));
            end;

            for _, descendant in ipairs(Frame2:GetDescendants()) do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = 3;
                end;
            end;
        end;

        local v13, v14 = FisherLevels.DurabilityLeft(u2, Character);

        if not (v13 and v14) then
            return;
        end;

        local math_clamp_ret = math.clamp(v13 / v14, 0, 1);
        local v15;

        if v13 <= 0 then
            v15 = 16;
        else
            local math_ceil_ret = math.ceil(math_clamp_ret * 16);
            v15 = math.max(1, math_ceil_ret);
        end;

        local v16;

        if v13 <= 0 then
            v16 = Color3_fromRGB_ret3;
        elseif math_clamp_ret <= FisherLevels.LOW_DURABILITY then
            v16 = Color3_fromRGB_ret2;
        else
            v16 = Color3_fromRGB_ret;
        end;

        for i, v in ipairs(u3) do
            local v17;

            if i <= v15 then
                v17 = v16;
            else
                v17 = Color3_fromRGB_ret4;
            end;

            v.BackgroundColor3 = v17;
        end;
    end;

    u2:GetAttributeChangedSignal(FisherLevels.WEAR_ATTRIBUTE):Connect(paint);
    task.spawn(function() -- Line: 136
        -- upvalues: u4 (ref), Frame (copy), paint (copy)
        while true do
            repeat
                task.wait(0.25);
            until u4 or Frame.Visible;

            paint();
        end;
    end);
    Players.PlayerRemoving:Connect(function(p18) -- Line: 142
        -- upvalues: u2 (copy), Frame (copy)
        if p18 == u2 then
            Frame:Destroy();
        end;
    end);

    return {
        SetActive = function(p19: boolean) -- Line: 147, Name: SetActive
            -- upvalues: u4 (ref), u5 (ref), paint (copy)
            if u4 == p19 then
                return;
            end;

            u4 = p19;

            if not p19 then
                u5 = os.clock() + 3;
            end;

            paint();
        end
    };
end;

return v1;