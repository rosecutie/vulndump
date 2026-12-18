-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local GraphicsSettings = require(script_Parent.GraphicsSettings);
local u1 = {
    ATTRIBUTE = "ReefTitle",
    LIFT = 10
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(10, 26, 52);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 230, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(240, 255, 255);
local Color3_fromRGB = Color3.fromRGB;
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3_fromRGB(255, 246, 196)),
    ColorSequenceKeypoint.new(0.3, Color3_fromRGB(255, 214, 92)),
    ColorSequenceKeypoint.new(0.51, Color3_fromRGB(240, 160, 44)),
    ColorSequenceKeypoint.new(0.53, Color3_fromRGB_ret3),
    ColorSequenceKeypoint.new(0.5700000000000001, Color3_fromRGB_ret3),
    ColorSequenceKeypoint.new(0.5900000000000001, Color3_fromRGB(150, 240, 236)),
    ColorSequenceKeypoint.new(0.8, Color3_fromRGB(52, 190, 206)),
    ColorSequenceKeypoint.new(1, Color3_fromRGB(24, 120, 160))
});
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 1)
});
local u2 = AssetImages.Get("zzz_y_rod_crown.png");
local u3 = AssetImages.Get("zzz_z_reef_fish.png");
local u4 = {};

local function dot(p5: userdata, p6: string, p7) -- Line: 94
    local Frame = Instance.new("Frame");
    Frame.Name = p6;
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p7;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Size = UDim2.fromOffset(2, 2);
    Frame.ZIndex = 6;
    Frame.Visible = false;
    Frame.Parent = p5;

    return Frame;
end;

function u1.new(p8: userdata, p9: userdata, p10: userdata, p11: userdata, u12: userdata, p13: userdata) -- Line: 109
    -- upvalues: u2 (copy), ColorSequence_new_ret (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), NumberSequence_new_ret (copy), Color3_fromRGB_ret2 (copy), dot (copy), Color3_fromRGB_ret3 (copy), u3 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "CrownRod";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u2;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(20, 20);
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Position = UDim2.new(0, 0, 0.5, 0);
    ImageLabel.ZIndex = 2;
    ImageLabel.Visible = false;
    ImageLabel.Parent = p11;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "ReefSea";
    UIGradient.Color = ColorSequence_new_ret;
    UIGradient.Rotation = 90;
    UIGradient.Enabled = false;
    UIGradient.Parent = u12;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "ReefOutline";
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.Thickness = 1.5;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke.Enabled = false;
    UIStroke.Parent = u12;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "ReefGlint";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = u12.Size;
    TextLabel.ZIndex = u12.ZIndex + 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 17;
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 250);
    TextLabel.RichText = u12.RichText;
    TextLabel.Text = u12.Text;
    TextLabel.Visible = false;
    TextLabel.Parent = p11;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence_new_ret;
    UIGradient2.Rotation = 20;
    UIGradient2.Parent = TextLabel;
    u12:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 155
        -- upvalues: TextLabel (copy), u12 (copy)
        TextLabel.Text = u12.Text;
    end);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "ReefChampionTag";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel2.Position = UDim2.new(0.5, 0, 0.5, 9);
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromOffset(0, 11);
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextSize = 9;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.Text = table.concat(string.split("REEF CHAMPION", ""), utf8.char(8202));
    TextLabel2.ZIndex = 3;
    TextLabel2.Visible = false;
    TextLabel2.Parent = p9;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret;
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0.25;
    UIStroke2.Parent = TextLabel2;
    local Frame = Instance.new("Frame");
    Frame.Name = "ReefLeap";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 6;
    Frame.Visible = false;
    Frame.Parent = p9;
    local v14 = {
        dot(Frame, "Spray", Color3_fromRGB_ret3),
        dot(Frame, "Spray", Color3_fromRGB_ret3),
        dot(Frame, "Spray", Color3_fromRGB_ret3),
        dot(Frame, "Spray", Color3_fromRGB_ret3)
    };
    local v15 = {
        dot(Frame, "Drop", Color3_fromRGB_ret3),
        dot(Frame, "Drop", Color3_fromRGB_ret3),
        dot(Frame, "Drop", Color3_fromRGB_ret3),
        dot(Frame, "Drop", Color3_fromRGB_ret3)
    };
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Fish";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromOffset(12, 8);
    ImageLabel2.Image = u3;
    ImageLabel2.ImageRectSize = Vector2.new(12, 8);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 7;
    ImageLabel2.Visible = false;
    ImageLabel2.Parent = Frame;
    local u16 = {
        worn = false,
        rodUp = false,
        sea = false,
        geometry = nil,
        gui = p8,
        content = p9,
        scale = p10,
        holder = p11,
        name = u12,
        shadow = p13,
        icon = ImageLabel,
        tag = TextLabel2,
        layer = Frame,
        fish = ImageLabel2,
        spray = v14,
        drops = v15,
        gradient = UIGradient,
        stroke = UIStroke,
        glint = TextLabel,
        glintGradient = UIGradient2,
        born = os.clock()
    };

    local function remeasure() -- Line: 207
        -- upvalues: u16 (copy)
        u16.geometry = nil;
    end;

    p11:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p9:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u16;
end;

local function slotLabels(p17: table) -- Line: 213
    local v18 = { p17.name, p17.glint };
    local LegendShine = p17.holder:FindFirstChild("LegendShine");

    if LegendShine and LegendShine:IsA("TextLabel") then
        table.insert(v18, LegendShine);
    end;

    return v18;
end;

function u1.Set(p19: table, p20: boolean, p21: boolean, p22: boolean, p23: boolean) -- Line: 223
    -- upvalues: u1 (copy), slotLabels (copy), Font_new_ret (copy), Font_new_ret2 (copy), u4 (copy)
    local v24 = p21 and p20;
    local v25 = p22 and v24;
    p19.worn = p20;
    p19.tag.Visible = p20;
    u1.Place(p19, p23);

    if v24 ~= p19.rodUp then
        p19.rodUp = v24;
        p19.icon.Visible = v24;
        p19.layer.Visible = v24;
        local v26 = v24 and 23 or 0;

        for _, v in slotLabels(p19) do
            v.Position = UDim2.fromOffset(v26, v.Position.Y.Offset);
        end;

        p19.shadow.Position = UDim2.fromOffset(v26 + 1, p19.shadow.Position.Y.Offset);
        p19.born = os.clock();
        p19.geometry = nil;
    end;

    if v25 ~= p19.sea then
        p19.sea = v25;
        local v27 = slotLabels(p19);
        table.insert(v27, p19.shadow);

        for _, v in v27 do
            if v ~= p19.glint then
                local v28;

                if v25 then
                    v28 = Font_new_ret;
                else
                    v28 = Font_new_ret2;
                end;

                v.FontFace = v28;
                v.TextSize = v25 and 17 or 15;
            end;
        end;

        local stroke = p19.stroke;
        p19.gradient.Enabled = v25;
        stroke.Enabled = v25;
    end;

    if v25 then
        p19.name.TextColor3 = Color3.new(1, 1, 1);
    end;

    u4[p19] = v24 and true or nil;

    if not v24 then
        p19.glint.Visible = false;
    end;
end;

function u1.Place(p29: table, p30: boolean) -- Line: 256
    p29.tag.Position = UDim2.new(0.5, 0, 0.5, (p30 and 14 or 0) + 9);
end;

function u1.Destroy(p31: table) -- Line: 260
    -- upvalues: u4 (copy)
    u4[p31] = nil;
    p31.tag:Destroy();
    p31.layer:Destroy();
end;

local function measure(p32: table) -- Line: 267
    local AbsolutePosition = p32.content.AbsolutePosition;
    local math_max_ret = math.max(p32.scale.Scale, 0.01);
    local v33 = (p32.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v34 = p32.holder.AbsoluteSize / math_max_ret;
    local v35 = v33.X + 20 + 3;
    local v36 = v33.Y + v34.Y / 2 - 8.5;
    local v37 = {
        left = v35,
        width = math.max(40, v33.X + v34.X - v35),
        top = v36,
        water = v36 + 9.350000000000001
    };
    p32.geometry = v37;

    return v37;
end;

local function fishAt(p38: any, p39: number) -- Line: 279
    if p39 < 2 or p39 > 3.4 then
        return nil, nil, 0;
    end;

    local v40 = (p39 - 2) / 1.4;
    local v41 = p38.left + p38.width * 0.18;

    return v41 + (p38.left + p38.width * 0.82 - v41) * v40, p38.water - math.sin(v40 * 3.141592653589793) * 18.35, math.cos(v40 * 3.141592653589793);
end;

local function stepPlate(p42: table, p43: number, p44: boolean) -- Line: 287
    -- upvalues: measure (copy)
    local v45 = p42.geometry or measure(p42);
    local v46 = p44 and 0 or (p43 - p42.born) % 6;
    local v47 = 0;
    local v48;

    if v46 > 1.2 and v46 < 1.8 then
        v48 = math.floor((v46 - 1.2) * 6.6) % 2 == 0 and 10 or 0;
    else
        v48 = v46 > 1.9 and v46 < 2.15 and -6 or v47;
    end;

    p42.icon.Rotation = v48;
    local v49, v50, v51;

    if v46 < 2 or v46 > 3.4 then
        v49 = nil;
        v50 = nil;
        v51 = 0;
    else
        local v52 = (v46 - 2) / 1.4;
        local v53 = v45.left + v45.width * 0.18;
        v49 = v53 + (v45.left + v45.width * 0.82 - v53) * v52;
        v50 = v45.water - math.sin(v52 * 3.141592653589793) * 18.35;
        v51 = math.cos(v52 * 3.141592653589793);
    end;

    local v54;

    if v49 == nil or v50 == nil then
        v54 = false;
    else
        v54 = v50 < v45.water - 3;
    end;

    p42.fish.Visible = v54;

    if v54 then
        p42.fish.ImageRectOffset = Vector2.new(math.floor(p43 * 8) % 2 * 12, 0);
        p42.fish.Rotation = v51 > 0.35 and -25 or (v51 < -0.35 and 25 or 0);
        p42.fish.Position = UDim2.fromOffset(math.round(v49), (math.round(v50)));
    end;

    for i, v in ipairs(p42.spray) do
        local v55 = v46 - i * 0.04;
        local v56, v57;

        if v55 < 2 or v55 > 3.4 then
            v56 = nil;
            v57 = nil;
        else
            local v58 = (v55 - 2) / 1.4;
            local v59 = v45.left + v45.width * 0.18;
            v56 = v59 + (v45.left + v45.width * 0.82 - v59) * v58;
            v57 = v45.water - math.sin(v58 * 3.141592653589793) * 18.35;
            math.cos(v58 * 3.141592653589793);
        end;

        local v60;

        if v54 then
            if v56 == nil or v57 == nil then
                v60 = false;
            else
                v60 = v57 < v45.water - 3;
            end;
        else
            v60 = v54;
        end;

        v.Visible = v60;

        if v60 then
            v.Position = UDim2.fromOffset(math.round(v56 - 6), (math.round(v57)));
            v.BackgroundTransparency = i * 0.6 / 4 + 0.4;
        end;
    end;

    for i, v in ipairs(p42.drops) do
        local v61 = i > 2;
        local v62 = (v46 - (v61 and 3.4 or 2)) / 0.45;
        local v63 = not p44;

        if v63 then
            if v62 >= 0 then
                v63 = v62 <= 1;
            else
                v63 = false;
            end;
        end;

        v.Visible = v63;

        if v63 then
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(v45.left + v45.width * (v61 and 0.82 or 0.18) + (i % 2 == 0 and 1 or -1) * (v62 * 5 + 2));
            local v64 = v45.water - 2 - math.sin(v62 * 3.141592653589793) * 6;
            v.Position = UDim2_fromOffset(math_round_ret, (math.round(v64)));
            v.BackgroundTransparency = v62 * 0.6;
        end;
    end;

    if p42.sea then
        p42.gradient.Offset = Vector2.new(0, p44 and 0 or math.sin(p43 * 3) * 0.025);
        local v65 = (v46 - 3.6) / 0.6;
        local v66 = not p44;

        if v66 then
            if v65 >= 0 then
                v66 = v65 <= 1;
            else
                v66 = false;
            end;
        end;

        p42.glint.Visible = v66;

        if v66 then
            p42.glintGradient.Offset = Vector2.new(v65 * 2 + -1, 0);
        end;
    end;
end;

function u1.Step(p67: number) -- Line: 341
    -- upvalues: u4 (copy), GuiService (copy), GraphicsSettings (copy), stepPlate (copy)
    if next(u4) == nil then
        return;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in pairs(u4) do
        local gui = i.gui;

        if gui.Parent and i.name.Parent then
            if gui.Enabled and not GraphicsSettings.CrowdLite(gui) then
                local Adornee = gui.Adornee;

                if not (workspace_CurrentCamera and (Adornee and (Adornee:IsA("BasePart") and (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude > gui.MaxDistance))) then
                    stepPlate(i, p67, ReducedMotionEnabled);
                end;
            end;
        else
            u4[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 363
        -- upvalues: u1 (copy)
        u1.Step(os.clock());
    end);
end;

return u1;