-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local ItemAtlas = require(script_Parent.ItemAtlas);
local GraphicsSettings = require(script_Parent.GraphicsSettings);
local ItemIcon = require(script_Parent.ItemIcon);
local u1 = {
    ATTRIBUTE = "GhostTitle",
    LIFT = 10
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret3 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(12, 46, 44);
local Color3_fromRGB_ret2 = Color3.fromRGB(140, 238, 180);
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(226, 255, 236)),
    ColorSequenceKeypoint.new(0.35, Color3.fromRGB(140, 238, 180)),
    ColorSequenceKeypoint.new(0.7, Color3.fromRGB(60, 196, 140)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(26, 132, 108))
});
local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.5, 0.15),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 1)
});
local u2 = AssetImages.Get("ghast.png");
local u3 = {};

local function itemArt(p4: userdata, p5: number) -- Line: 92
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local v6 = ItemAtlas[p5];

    if v6 then
        ItemIcon.Draw(p4, v6, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(p4:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 2;
        end;
    end;
end;

function u1.new(p7: userdata, p8: userdata, p9: userdata, p10: userdata, u11: userdata, p12: userdata) -- Line: 102
    -- upvalues: itemArt (copy), ColorSequence_new_ret (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), NumberSequence_new_ret (copy), Font_new_ret2 (copy), Color3_fromRGB_ret2 (copy), u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "GhostJar";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(20, 20);
    Frame.AnchorPoint = Vector2.new(0, 0.5);
    Frame.Position = UDim2.new(0, 0, 0.5, 0);
    Frame.ZIndex = 2;
    Frame.Visible = false;
    Frame.Parent = p10;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Full";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Parent = Frame;
    itemArt(Frame2, 3722);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Empty";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Visible = false;
    Frame3.Parent = Frame;
    itemArt(Frame3, 3720);
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "GhostEcto";
    UIGradient.Color = ColorSequence_new_ret;
    UIGradient.Rotation = 90;
    UIGradient.Enabled = false;
    UIGradient.Parent = u11;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "GhostOutline";
    UIStroke.Color = Color3_fromRGB_ret;
    UIStroke.Thickness = 1.5;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke.Enabled = false;
    UIStroke.Parent = u11;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "GhostGlint";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = u11.Size;
    TextLabel.ZIndex = u11.ZIndex + 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = 17;
    TextLabel.TextColor3 = Color3.fromRGB(250, 255, 252);
    TextLabel.RichText = u11.RichText;
    TextLabel.Text = u11.Text;
    TextLabel.Visible = false;
    TextLabel.Parent = p10;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence_new_ret;
    UIGradient2.Rotation = 20;
    UIGradient2.Parent = TextLabel;
    u11:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 159
        -- upvalues: TextLabel (copy), u11 (copy)
        TextLabel.Text = u11.Text;
    end);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "GhostbreakerTag";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel2.Position = UDim2.new(0.5, 0, 0.5, 9);
    TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel2.Size = UDim2.fromOffset(0, 11);
    TextLabel2.FontFace = Font_new_ret2;
    TextLabel2.TextSize = 9;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.Text = table.concat(string.split("GHOSTBREAKER", ""), utf8.char(8202));
    TextLabel2.ZIndex = 3;
    TextLabel2.Visible = false;
    TextLabel2.Parent = p8;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret;
    UIStroke2.Thickness = 1;
    UIStroke2.Transparency = 0.25;
    UIStroke2.Parent = TextLabel2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "GhostbreakerLoop";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.ZIndex = 6;
    Frame4.Visible = false;
    Frame4.Parent = p8;
    local v13 = {};

    for i = 1, 6 do
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Trail";
        Frame5.BorderSizePixel = 0;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame5.Size = UDim2.fromOffset(2, 2);
        Frame5.ZIndex = 6;
        Frame5.Parent = Frame4;
        v13[i] = Frame5;
        local _ = i;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Ghost";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.fromOffset(16, 16);
    ImageLabel.Image = u2;
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 7;
    ImageLabel.Parent = Frame4;
    local u14 = {
        worn = false,
        jarred = false,
        ecto = false,
        geometry = nil,
        gui = p7,
        content = p8,
        scale = p9,
        holder = p10,
        name = u11,
        shadow = p12,
        icon = Frame,
        full = Frame2,
        empty = Frame3,
        tag = TextLabel2,
        layer = Frame4,
        ghost = ImageLabel,
        trail = v13,
        gradient = UIGradient,
        stroke = UIStroke,
        glint = TextLabel,
        glintGradient = UIGradient2,
        born = os.clock()
    };

    local function remeasure() -- Line: 218
        -- upvalues: u14 (copy)
        u14.geometry = nil;
    end;

    p10:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);
    p8:GetPropertyChangedSignal("AbsoluteSize"):Connect(remeasure);

    return u14;
end;

local function slotLabels(p15: table) -- Line: 224
    local v16 = { p15.name, p15.glint };
    local LegendShine = p15.holder:FindFirstChild("LegendShine");

    if LegendShine and LegendShine:IsA("TextLabel") then
        table.insert(v16, LegendShine);
    end;

    return v16;
end;

function u1.Set(p17: table, p18: boolean, p19: boolean, p20: boolean, p21: boolean) -- Line: 235
    -- upvalues: u1 (copy), slotLabels (copy), Font_new_ret (copy), Font_new_ret3 (copy), u3 (copy)
    local v22 = p19 and p18;
    local v23 = p20 and v22;
    p17.worn = p18;
    p17.tag.Visible = p18;
    u1.Place(p17, p21);

    if v22 ~= p17.jarred then
        p17.jarred = v22;
        p17.icon.Visible = v22;
        p17.layer.Visible = v22;
        local v24 = v22 and 23 or 0;

        for _, v in slotLabels(p17) do
            v.Position = UDim2.fromOffset(v24, v.Position.Y.Offset);
        end;

        p17.shadow.Position = UDim2.fromOffset(v24 + 1, p17.shadow.Position.Y.Offset);
        p17.born = os.clock();
        p17.geometry = nil;
    end;

    if v23 ~= p17.ecto then
        p17.ecto = v23;
        local v25 = slotLabels(p17);
        table.insert(v25, p17.shadow);

        for _, v in v25 do
            if v ~= p17.glint then
                local v26;

                if v23 then
                    v26 = Font_new_ret;
                else
                    v26 = Font_new_ret3;
                end;

                v.FontFace = v26;
                v.TextSize = v23 and 17 or 15;
            end;
        end;

        local stroke = p17.stroke;
        p17.gradient.Enabled = v23;
        stroke.Enabled = v23;
    end;

    if v23 then
        p17.name.TextColor3 = Color3.new(1, 1, 1);
    end;

    u3[p17] = v22 and true or nil;

    if not v22 then
        p17.glint.Visible = false;
    end;
end;

function u1.Place(p27: table, p28: boolean) -- Line: 268
    p27.tag.Position = UDim2.new(0.5, 0, 0.5, (p28 and 14 or 0) + 9);
end;

function u1.Destroy(p29: table) -- Line: 272
    -- upvalues: u3 (copy)
    u3[p29] = nil;
    p29.tag:Destroy();
    p29.layer:Destroy();
end;

local function measure(p30: table) -- Line: 279
    local AbsolutePosition = p30.content.AbsolutePosition;
    local math_max_ret = math.max(p30.scale.Scale, 0.01);
    local v31 = (p30.holder.AbsolutePosition - AbsolutePosition) / math_max_ret;
    local v32 = p30.holder.AbsoluteSize / math_max_ret;
    local v33 = v31.X + 20 + 3;
    local v34 = {
        cx = (v33 + v31.X + v32.X) / 2,
        mid = v31.Y + v32.Y / 2 + 5,
        left = v33,
        width = math.max(40, v31.X + v32.X - v33),
        mouthX = v31.X + 10,
        mouthY = v31.Y + v32.Y / 2 - 10 + 3
    };
    p30.geometry = v34;

    return v34;
end;

local function ease(p35: number) -- Line: 293
    local math_clamp_ret = math.clamp(p35, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function ghostAt(p36: any, p37: number) -- Line: 299
    local v38 = p36.width / 2 + 12;
    local v39 = p36.cx - v38;
    local mid = p36.mid;

    if p37 < 1.25 or p37 >= 4.35 then
        return nil, nil;
    end;

    if p37 < 1.55 then
        local math_clamp_ret = math.clamp((p37 - 1.25) / 0.30000000000000004, 0, 1);
        local v40 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

        return p36.mouthX + (v39 - p36.mouthX) * v40, p36.mouthY + (mid - p36.mouthY) * v40 - math.sin(v40 * 3.141592653589793) * 8;
    end;

    if p37 < 3.75 then
        local v41 = 3.141592653589793 + (p37 - 1.55) / 2.2 * 6.283185307179586;

        return p36.cx + math.cos(v41) * v38, p36.mid - math.sin(v41) * 18;
    end;

    local math_clamp_ret = math.clamp((p37 - 3.75) / 0.5999999999999996, 0, 1);
    local v42 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v43 = v42 * 6.283185307179586 * 1.5;
    local v44 = (1 - v42) * 6;

    return v39 + (p36.mouthX - v39) * v42 + math.cos(v43) * v44, mid + (p36.mouthY - mid) * v42 + math.sin(v43) * v44;
end;

local function stepPlate(p45: table, p46: number, p47: boolean) -- Line: 316
    -- upvalues: measure (copy), ghostAt (copy)
    local v48 = p45.geometry or measure(p45);
    local v49 = p47 and 0 or (p46 - p45.born) % 6;
    local v50, v51 = ghostAt(v48, v49);
    local v52 = v50 ~= nil;
    local empty = p45.empty;
    p45.full.Visible = not v52;
    empty.Visible = v52;
    local v53;

    if v49 > 0.6 and v49 < 1.2 then
        v53 = true;
    elseif v49 > 4.35 then
        v53 = v49 < 4.6;
    else
        v53 = false;
    end;

    p45.icon.Position = UDim2.new(0, v53 and (math.floor(v49 * 20) % 2 == 0 and 1 or -1) or 0, 0.5, 0);
    p45.ghost.Visible = v52;

    if v52 then
        local v54, _ = ghostAt(v48, (math.max(1.25, v49 - 0.05)));
        local v55;

        if v54 == nil then
            v55 = false;
        else
            v55 = v50 < v54;
        end;

        local v56 = math.floor(p46 * 4) % 2;
        p45.ghost.ImageRectOffset = Vector2.new((v56 + (v55 and 1 or 0)) * 32, 0);
        p45.ghost.ImageRectSize = Vector2.new(v55 and -32 or 32, 32);
        local v57;

        if v49 > 3.75 then
            local math_clamp_ret = math.clamp((v49 - 3.75) / 0.5999999999999996, 0, 1);
            v57 = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.6;
        else
            v57 = 1;
        end;

        p45.ghost.Size = UDim2.fromOffset(math.round(v57 * 16), (math.round(v57 * 16)));
        p45.ghost.Position = UDim2.fromOffset(math.round(v50), (math.round(v51)));
    end;

    for i, v in ipairs(p45.trail) do
        local v58, v59 = ghostAt(v48, v49 - i * 0.035);
        local v60;

        if v52 then
            v60 = v58 ~= nil;
        else
            v60 = v52;
        end;

        v.Visible = v60;

        if v58 and v59 then
            v.Position = UDim2.fromOffset(math.round(v58), math.round(v59) + 4);
            v.BackgroundTransparency = i * 0.7 / 6 + 0.3;
        end;
    end;

    if p45.ecto then
        local v61 = (v49 - 4.35) / 0.6;
        local v62 = not p47;

        if v62 then
            if v61 >= 0 then
                v62 = v61 <= 1;
            else
                v62 = false;
            end;
        end;

        p45.glint.Visible = v62;

        if v62 then
            p45.glintGradient.Offset = Vector2.new(v61 * 2 + -1, 0);
        end;

        p45.gradient.Offset = Vector2.new(0, p47 and 0 or math.sin(p46 * 1.2) * 0.06);
    end;
end;

function u1.Step(p63: number) -- Line: 356
    -- upvalues: u3 (copy), GuiService (copy), GraphicsSettings (copy), stepPlate (copy)
    if next(u3) == nil then
        return;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i in pairs(u3) do
        local gui = i.gui;

        if gui.Parent and i.name.Parent then
            if gui.Enabled and not GraphicsSettings.CrowdLite(gui) then
                local Adornee = gui.Adornee;

                if not (workspace_CurrentCamera and (Adornee and (Adornee:IsA("BasePart") and (Adornee.Position - workspace_CurrentCamera.CFrame.Position).Magnitude > gui.MaxDistance))) then
                    stepPlate(i, p63, ReducedMotionEnabled);
                end;
            end;
        else
            u3[i] = nil;
        end;
    end;
end;

if RunService:IsClient() and RunService:IsRunning() then
    RunService.RenderStepped:Connect(function() -- Line: 378
        -- upvalues: u1 (copy)
        u1.Step(os.clock());
    end);
end;

return u1;