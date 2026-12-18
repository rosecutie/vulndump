-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local AssetImages = require(script.Parent.AssetImages);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(28, 58, 74);
local Color3_new_ret = Color3.new(1, 1, 1);

local function round(p2: userdata, p3) -- Line: 19
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p3;
    UICorner.Parent = p2;
end;

local function shape(p4: userdata, p5: string, p6, p7, p8, p9: number) -- Line: 25
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BackgroundColor3 = p6;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = p7;
    Frame.Position = p8;
    Frame.ZIndex = p9;
    Frame.Parent = p4;

    return Frame;
end;

function v1.mount(u10: userdata, u11: function) -- Line: 38
    -- upvalues: AssetImages (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), GuiService (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "HudHideButton";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("shop_bag_button.png");
    ImageButton.ImageRectOffset = Vector2.new(18, 18);
    ImageButton.ImageRectSize = Vector2.new(109, 109);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.AutoButtonColor = true;
    ImageButton.Selectable = true;
    ImageButton.ZIndex = 20;
    ImageButton.Parent = u10;
    local Frame = Instance.new("Frame");
    Frame.Name = "Face";
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromScale(0.05504587155963303, 0.05504587155963303);
    Frame.Size = UDim2.fromScale(0.7798165137614679, 0.7798165137614679);
    Frame.ZIndex = 21;
    Frame.Parent = ImageButton;
    local UDim_new_ret = UDim.new(0.12, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame;
    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
    local UDim2_fromScale_ret2 = UDim2.fromScale(0.74, 0.44);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Eye";
    Frame2.BackgroundColor3 = Color3_new_ret;
    Frame2.BorderSizePixel = 0;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Size = UDim2_fromScale_ret2;
    Frame2.Position = UDim2_fromScale_ret;
    Frame2.ZIndex = 22;
    Frame2.Parent = Frame;
    local UDim_new_ret2 = UDim.new(1, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame2;
    local UDim2_fromScale_ret3 = UDim2.fromScale(0.3, 0.3);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Pupil";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.BorderSizePixel = 0;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Size = UDim2_fromScale_ret3;
    Frame3.Position = UDim2_fromScale_ret;
    Frame3.ZIndex = 23;
    Frame3.Parent = Frame;
    local UDim_new_ret3 = UDim.new(1, 0);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3;
    UICorner3.Parent = Frame3;
    local UDim2_fromScale_ret4 = UDim2.fromScale(0.3, 0.3);
    local UDim2_fromScale_ret5 = UDim2.fromScale(0.68, 0.32);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Glint";
    Frame4.BackgroundColor3 = Color3_new_ret;
    Frame4.BorderSizePixel = 0;
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Size = UDim2_fromScale_ret4;
    Frame4.Position = UDim2_fromScale_ret5;
    Frame4.ZIndex = 24;
    Frame4.Parent = Frame3;
    local UDim_new_ret4 = UDim.new(1, 0);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4;
    UICorner4.Parent = Frame4;
    local UDim2_fromScale_ret6 = UDim2.fromScale(0.92, 0.1);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Strike";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret;
    Frame5.BorderSizePixel = 0;
    Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame5.Size = UDim2_fromScale_ret6;
    Frame5.Position = UDim2_fromScale_ret;
    Frame5.ZIndex = 25;
    Frame5.Parent = Frame;
    Frame5.Rotation = -40;
    local UDim_new_ret5 = UDim.new(1, 0);
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim_new_ret5;
    UICorner5.Parent = Frame5;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_new_ret;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame5;

    local function place() -- Line: 87
        -- upvalues: GuiService (ref), ImageButton (copy), u10 (copy), UIStroke (copy), UIStroke2 (copy)
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v12 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v12);
        local TopbarInset = GuiService.TopbarInset;
        local v13;

        if math_round_ret >= 24 then
            local math_round_ret2 = math.round(math_round_ret * 0.8);
            v13 = math.clamp(math_round_ret2, 30, 46);
            local v14 = math.max(TopbarInset.Min.X, 0) - InsetArea.Min.X + 6;
            local math_round_ret3 = math.round(v14);
            ImageButton.Position = UDim2.fromOffset(math_round_ret3, (math.round((math_round_ret - v13) / 2)));
            u10:SetAttribute("HudEyeRight", math_round_ret3 + v13);
        else
            ImageButton.Position = UDim2.fromOffset(8, 8);
            u10:SetAttribute("HudEyeRight", nil);
            v13 = 36;
        end;

        ImageButton.Size = UDim2.fromOffset(v13, v13);
        UIStroke.Thickness = math.max(1.5, v13 * 0.055);
        UIStroke2.Thickness = math.max(1, v13 * 0.03);
    end;

    local u15 = nil;
    local u16 = false;
    local u20 = {
        ImageButton.InputBegan:Connect(function(u17) -- Line: 119
            -- upvalues: u15 (ref), u16 (ref), u10 (copy), ImageButton (copy)
            if u17.UserInputType ~= Enum.UserInputType.MouseButton1 and u17.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            u15 = u17;
            u16 = false;
            task.delay(0.7, function() -- Line: 122
                -- upvalues: u15 (ref), u17 (copy), u10 (ref), ImageButton (ref), u16 (ref)
                if u15 ~= u17 or not (u10.Enabled and ImageButton.Parent) then
                    return;
                end;

                local Parent = u10.Parent;

                if Parent and not (Parent:GetAttribute("DialogOpen") or Parent:GetAttribute("WorldMenuOpen")) then
                    u16 = true;
                    Parent:SetAttribute("EditHudLayout", true);
                end;
            end);
        end),
        ImageButton.InputEnded:Connect(function(p18) -- Line: 131
            -- upvalues: u15 (ref)
            if u15 == p18 then
                u15 = nil;
            end;
        end),
        ImageButton.Activated:Connect(function(p19) -- Line: 134
            -- upvalues: u16 (ref), u11 (copy)
            if not u16 or p19.UserInputType == Enum.UserInputType.Gamepad1 then
                u11();
            end;

            u16 = false;
        end),
        u10:GetAttributeChangedSignal("HudHidden"):Connect(function() -- Line: 83, Name: paint
            -- upvalues: Frame5 (copy), u10 (copy)
            Frame5.Visible = u10:GetAttribute("HudHidden") ~= true;
        end),
        u10:GetPropertyChangedSignal("AbsoluteSize"):Connect(place),
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(place)
    };
    ImageButton.Destroying:Once(function() -- Line: 142
        -- upvalues: u20 (copy), u10 (copy)
        for _, v in ipairs(u20) do
            v:Disconnect();
        end;

        u10:SetAttribute("HudEyeRight", nil);
    end);
    place();
    Frame5.Visible = u10:GetAttribute("HudHidden") ~= true;

    return ImageButton;
end;

return v1;