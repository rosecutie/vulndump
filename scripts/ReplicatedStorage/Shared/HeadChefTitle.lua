-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local v1 = {
    ATTRIBUTE = "ChefTitle"
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret3 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(78, 34, 14);
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 248, 222)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 222, 140)),
    ColorSequenceKeypoint.new(0.7, Color3.fromRGB(240, 168, 72)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 104, 40))
});
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.5, 0.2),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 1)
});
local Color3_fromRGB_ret2 = Color3.fromRGB(222, 62, 48);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 30, 24);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 244, 214);
local u2 = {};

function v1.new(p3: userdata, u4: userdata, p5: userdata, p6: userdata, p7: number) -- Line: 75
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), ColorSequence_new_ret (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), NumberSequence_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret4 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ChefToque";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(20, 20);
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Position = UDim2.new(0, 0, 0.5, 0);
    Frame.ZIndex = 2;
    Frame.Visible = false;
    Frame.Parent = p3;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Toque";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 2;
    Frame2.Parent = Frame;
    local v8 = ItemAtlas[404];

    if v8 then
        ItemIcon.Draw(Frame2, v8, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame2:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 2;
        end;
    end;

    local v9 = {};

    for i = 1, 12 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Steam";
        Frame3.BorderSizePixel = 0;
        Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Size = UDim2.fromOffset(3, 3);
        Frame3.Visible = false;
        Frame3.ZIndex = 3;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(1, 0);
        UICorner.Parent = Frame3;
        Frame3.Parent = Frame;
        v9[i] = Frame3;
        local _ = i;
    end;

    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "ChefBread";
    UIGradient.Color = ColorSequence_new_ret;
    UIGradient.Rotation = 90;
    UIGradient.Enabled = false;
    UIGradient.Parent = u4;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "ChefOutline";
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.Thickness = 1.5;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke.Enabled = false;
    UIStroke.Parent = u4;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "ChefGlint";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = u4.Size;
    TextLabel.ZIndex = u4.ZIndex + 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 17;
    TextLabel.TextColor3 = Color3.fromRGB(255, 252, 236);
    TextLabel.RichText = u4.RichText;
    TextLabel.Text = u4.Text;
    TextLabel.Visible = false;
    TextLabel.Parent = p3;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence_new_ret;
    UIGradient2.Rotation = 20;
    UIGradient2.Parent = TextLabel;
    u4:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 145
        -- upvalues: TextLabel (copy), u4 (copy)
        TextLabel.Text = u4.Text;
    end);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "HeadChefRibbon";
    Frame3.LayoutOrder = p7;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame3.BorderSizePixel = 0;
    Frame3.AutomaticSize = Enum.AutomaticSize.X;
    Frame3.Size = UDim2.fromOffset(0, 15);
    Frame3.Visible = false;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 3);
    UICorner.Parent = Frame3;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret3;
    UIStroke2.Thickness = 1;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame3;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 4);
    UIPadding.PaddingRight = UDim.new(0, 4);
    UIPadding.Parent = Frame3;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Shine";
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = Color3.fromRGB(244, 110, 92);
    Frame4.Position = UDim2.new(0, -2, 0, 1);
    Frame4.Size = UDim2.new(1, 4, 0, 1);
    Frame4.Parent = Frame3;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Word";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromOffset(0, 15);
    TextLabel2.FontFace = Font_new_ret2;
    TextLabel2.TextSize = 10;
    TextLabel2.TextColor3 = Color3_fromRGB_ret4;
    TextLabel2.Text = "HEAD CHEF";
    TextLabel2.ZIndex = 2;
    TextLabel2.Parent = Frame3;
    Frame3.Parent = p6;

    return {
        shown = false,
        bread = false,
        ribboned = false,
        holder = p3,
        name = u4,
        shadow = p5,
        icon = Frame,
        toque = Frame2,
        steam = v9,
        ribbon = Frame3,
        gradient = UIGradient,
        stroke = UIStroke,
        glint = TextLabel,
        glintGradient = UIGradient2,
        born = os.clock()
    };
end;

local function slotLabels(p10: table) -- Line: 196
    local v11 = { p10.name, p10.glint };
    local LegendShine = p10.holder:FindFirstChild("LegendShine");

    if LegendShine and LegendShine:IsA("TextLabel") then
        table.insert(v11, LegendShine);
    end;

    return v11;
end;

local function sync(p12: table) -- Line: 203
    -- upvalues: u2 (copy)
    u2[p12] = (p12.shown or p12.bread) and true or nil;

    if not p12.shown then
        for _, v in ipairs(p12.steam) do
            v.Visible = false;
        end;

        p12.toque.Position = UDim2.fromOffset(0, 0);
    end;

    if not p12.bread then
        p12.glint.Visible = false;
    end;
end;

function v1.Set(p13: table, p14: boolean, p15: boolean, p16: boolean) -- Line: 215
    -- upvalues: slotLabels (copy), Font_new_ret (copy), Font_new_ret3 (copy), sync (copy)
    local v17 = p15 and p14;
    local v18 = p16 and v17;

    if p14 ~= p13.ribboned then
        p13.ribboned = p14;
        p13.ribbon.Visible = p14;
    end;

    if v17 ~= p13.shown then
        p13.shown = v17;
        p13.icon.Visible = v17;
        local v19 = v17 and 23 or 0;

        for _, v in slotLabels(p13) do
            v.Position = UDim2.fromOffset(v19, v.Position.Y.Offset);
        end;

        p13.shadow.Position = UDim2.fromOffset(v19 + 1, p13.shadow.Position.Y.Offset);
        p13.born = os.clock();
    end;

    if v18 ~= p13.bread then
        p13.bread = v18;
        local v20 = slotLabels(p13);
        table.insert(v20, p13.shadow);

        for _, v in v20 do
            if v ~= p13.glint then
                local v21;

                if v18 then
                    v21 = Font_new_ret;
                else
                    v21 = Font_new_ret3;
                end;

                v.FontFace = v21;
                v.TextSize = v18 and 17 or 15;
            end;
        end;

        local stroke = p13.stroke;
        p13.gradient.Enabled = v18;
        stroke.Enabled = v18;
    end;

    if v18 then
        p13.name.TextColor3 = Color3.new(1, 1, 1);
    end;

    sync(p13);
end;

function v1.Destroy(p22: table) -- Line: 245
    -- upvalues: u2 (copy)
    u2[p22] = nil;
    p22.ribbon:Destroy();
end;

RunService.RenderStepped:Connect(function() -- Line: 251
    -- upvalues: u2 (copy), GuiService (copy)
    if next(u2) == nil then
        return;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local os_clock_ret = os.clock();

    for i in pairs(u2) do
        if i.name.Parent then
            local v23 = (os_clock_ret - i.born) % 5;
            local v24;

            if i.shown then
                i.toque.Position = UDim2.fromOffset(0, (ReducedMotionEnabled or (v23 <= 0.1 or v23 >= 0.4)) and 0 or -1);
                v24 = i;

                for i2 = 1, 3 do
                    local v25 = (i2 - 1) * 0.25 + 0.15;
                    local v26 = i2;

                    for i3 = 1, 4 do
                        local v27 = v24.steam[(v26 - 1) * 4 + i3];
                        local v28 = (v23 - v25) / 1.4 - (i3 - 1) * 0.05;
                        local v29 = not ReducedMotionEnabled;

                        if v29 then
                            if v28 >= 0 then
                                v29 = v28 <= 1;
                            else
                                v29 = false;
                            end;
                        end;

                        v27.Visible = v29;
                        local v30;

                        if v29 then
                            v27.Position = UDim2.fromOffset((v26 - 1) * 6 + 4 + math.sin(v28 * 7 + v26) * 3, 1 - v28 * 22);
                            v27.BackgroundTransparency = 1 - (1 - v28) * 0.85 * (1 - (i3 - 1) / 4);
                            v30 = i3;
                        else
                            v30 = i3;
                        end;
                    end;
                end;
            else
                v24 = i;
            end;

            if v24.bread then
                local v31 = (v23 - 0.6) / 0.7;
                local v32 = not ReducedMotionEnabled;

                if v32 then
                    if v31 >= 0 then
                        v32 = v31 <= 1;
                    else
                        v32 = false;
                    end;
                end;

                v24.glint.Visible = v32;

                if v32 then
                    v24.glintGradient.Offset = Vector2.new(-1 + 2 * v31, 0);
                end;
            end;
        else
            u2[i] = nil;
        end;
    end;
end);

return v1;