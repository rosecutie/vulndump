-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local v1 = {
    ATTRIBUTE = "DoctorTitle",
    PREFIX = "Dr. "
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(74, 40, 8);
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 196, 64)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 244, 178)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 214, 92)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(232, 150, 40))
});
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 1)
});
local u2 = {};

function v1.new(p3: userdata, u4: userdata, p5: userdata) -- Line: 62
    -- upvalues: ItemAtlas (copy), ItemIcon (copy), ColorSequence_new_ret (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), NumberSequence_new_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "DoctorCaduceus";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(20, 20);
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Position = UDim2.new(0, 0, 0.5, 0);
    Frame.ZIndex = 2;
    Frame.Visible = false;
    Frame.Parent = p3;
    local v6 = ItemAtlas[4300];

    if v6 then
        ItemIcon.Draw(Frame, v6, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 2;
        end;
    end;

    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "DoctorGold";
    UIGradient.Color = ColorSequence_new_ret;
    UIGradient.Rotation = 90;
    UIGradient.Enabled = false;
    UIGradient.Parent = u4;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "DoctorOutline";
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.Thickness = 1.5;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke.Enabled = false;
    UIStroke.Parent = u4;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "DoctorGlint";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = u4.Size;
    TextLabel.ZIndex = u4.ZIndex + 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 17;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.RichText = u4.RichText;
    TextLabel.Text = u4.Text;
    TextLabel.Visible = false;
    TextLabel.Parent = p3;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence_new_ret;
    UIGradient2.Rotation = 20;
    UIGradient2.Parent = TextLabel;
    u4:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 111
        -- upvalues: TextLabel (copy), u4 (copy)
        TextLabel.Text = u4.Text;
    end);

    return {
        shown = false,
        gold = false,
        holder = p3,
        name = u4,
        shadow = p5,
        icon = Frame,
        gradient = UIGradient,
        stroke = UIStroke,
        glint = TextLabel,
        glintGradient = UIGradient2,
        plainFont = u4.FontFace,
        plainSize = u4.TextSize,
        born = os.clock()
    };
end;

local function slotLabels(p7: table) -- Line: 121
    local v8 = { p7.name, p7.glint };
    local LegendShine = p7.holder:FindFirstChild("LegendShine");

    if LegendShine and LegendShine:IsA("TextLabel") then
        table.insert(v8, LegendShine);
    end;

    return v8;
end;

function v1.Set(p9: table, p10: boolean, p11: boolean) -- Line: 130
    -- upvalues: slotLabels (copy), Font_new_ret (copy), u2 (copy)
    local v12 = p11 and p10;

    if p10 ~= p9.shown then
        p9.shown = p10;
        p9.icon.Visible = p10;
        local v13 = p10 and 23 or 0;

        for _, v in slotLabels(p9) do
            v.Position = UDim2.fromOffset(v13, v.Position.Y.Offset);
        end;

        p9.shadow.Position = UDim2.fromOffset(v13 + 1, p9.shadow.Position.Y.Offset);
    end;

    if v12 ~= p9.gold then
        p9.gold = v12;
        local v14 = slotLabels(p9);
        table.insert(v14, p9.shadow);

        for _, v in v14 do
            if v ~= p9.glint then
                local v15;

                if v12 then
                    v15 = Font_new_ret;
                else
                    v15 = p9.plainFont;
                end;

                v.FontFace = v15;
                v.TextSize = v12 and 17 or p9.plainSize;
            end;
        end;

        local stroke = p9.stroke;
        p9.gradient.Enabled = v12;
        stroke.Enabled = v12;

        if not v12 then
            p9.glint.Visible = false;
        end;

        u2[p9] = v12 and true or nil;
        p9.born = os.clock();
    end;

    if v12 then
        p9.name.TextColor3 = Color3.new(1, 1, 1);
    end;
end;

function v1.Destroy(p16: table) -- Line: 156
    -- upvalues: u2 (copy)
    u2[p16] = nil;
end;

RunService.RenderStepped:Connect(function() -- Line: 161
    -- upvalues: u2 (copy), GuiService (copy)
    if next(u2) == nil then
        return;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local os_clock_ret = os.clock();

    for i in pairs(u2) do
        if i.name.Parent then
            local v17 = (os_clock_ret - i.born) % 5;
            local v18 = not ReducedMotionEnabled and v17 < 0.7;
            i.glint.Visible = v18;

            if v18 then
                i.glintGradient.Offset = Vector2.new(-1 + 2 * v17 / 0.7, 0);
            end;
        else
            u2[i] = nil;
        end;
    end;
end);

return v1;