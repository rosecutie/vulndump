-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script.Parent.GameAudio);
local GameConsole = require(script.Parent.GameConsole);
local GameVersion = require(script.Parent.GameVersion);
local StarlightChrome = require(script.Parent.StarlightChrome);
local TitleSetup = require(script.Parent.TitleSetup);
local WinterSeason = require(script.Parent.WinterSeason);
local v1 = {};
local NIGHT = StarlightChrome.NIGHT;
local CARD_FILL = StarlightChrome.CARD_FILL;
local WELL_FILL = StarlightChrome.WELL_FILL;
local TILE_FILL = StarlightChrome.TILE_FILL;
local TILE_HOVER = StarlightChrome.TILE_HOVER;
local IVORY = StarlightChrome.IVORY;
local GOLD = StarlightChrome.GOLD;
local GOLD_BRIGHT = StarlightChrome.GOLD_BRIGHT;
local FROST = StarlightChrome.FROST;
local MUTED = StarlightChrome.MUTED;
local LIME = StarlightChrome.LIME;
local DISABLED = StarlightChrome.DISABLED;
local Color3_fromRGB_ret = Color3.fromRGB(5, 10, 18);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 160, 0);
local Color3_fromRGB_ret3 = Color3.fromRGB(224, 255, 244);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 244, 206);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 104, 104);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 222, 120);
local Color3_fromRGB_ret7 = Color3.fromRGB(108, 245, 198);
local FONT_BOLD = StarlightChrome.FONT_BOLD;
local FONT_SEMI = StarlightChrome.FONT_SEMI;
local FONT_BODY = StarlightChrome.FONT_BODY;
local FONT_BODY2 = InventoryChrome.FONT_BODY;
local FONT_EXTRA = InventoryChrome.FONT_EXTRA;
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local Vector2_new_ret2 = Vector2.new(0.4470124013528749, -0.2294250281848929);
local u2 = {
    {
        x = 34,
        y = 73,
        phase = 0.2,
        speed = 2.1,
        color = Color3_fromRGB_ret6
    },
    {
        x = 42,
        y = 79,
        phase = 1.6,
        speed = 1.8,
        color = Color3_fromRGB_ret5
    },
    {
        x = 30,
        y = 85,
        phase = 3.1,
        speed = 2.3,
        color = Color3_fromRGB_ret7
    },
    {
        x = 45,
        y = 92,
        phase = 4.4,
        speed = 1.9,
        color = Color3_fromRGB_ret6
    },
    {
        x = 26,
        y = 98,
        phase = 0.9,
        speed = 2.4,
        color = Color3_fromRGB_ret5
    },
    {
        x = 38,
        y = 103,
        phase = 2.5,
        speed = 1.7,
        color = Color3_fromRGB_ret7
    },
    {
        x = 50,
        y = 108,
        phase = 5.1,
        speed = 2.2,
        color = Color3_fromRGB_ret6
    },
    {
        x = 22,
        y = 116,
        phase = 1.2,
        speed = 2,
        color = Color3_fromRGB_ret7
    },
    {
        x = 34,
        y = 121,
        phase = 3.8,
        speed = 2.3,
        color = Color3_fromRGB_ret5
    },
    {
        x = 48,
        y = 124,
        phase = 5.7,
        speed = 1.8,
        color = Color3_fromRGB_ret7
    },
    {
        x = 19,
        y = 132,
        phase = 2.1,
        speed = 2.1,
        color = Color3_fromRGB_ret6
    },
    {
        x = 56,
        y = 134,
        phase = 4.6,
        speed = 1.9,
        color = Color3_fromRGB_ret5
    }
};
local TweenInfo_new_ret = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function quadOut(p3: number) -- Line: 145
    return 1 - (1 - p3) * (1 - p3);
end;

local function quadIn(p4: number) -- Line: 149
    return p4 * p4;
end;

local function cubicOut(p5: number) -- Line: 153
    return 1 - (1 - p5) ^ 3;
end;

local function span(p6: number, p7: number, p8: number) -- Line: 157
    return math.clamp((p6 - p7) / p8, 0, 1);
end;

local function frame(p9: userdata, p10: string, p11, p12: number) -- Line: 161
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundColor3 = p11;
    Frame.BackgroundTransparency = p12;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p9;

    return Frame;
end;

local function label(p13: userdata, p14: string, p15: string, p16: number, p17, p18: userdata?) -- Line: 171
    -- upvalues: FONT_BOLD (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p18 or FONT_BOLD;
    TextLabel.Text = p15;
    TextLabel.TextSize = p16;
    TextLabel.TextColor3 = p17;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = p13;

    return TextLabel;
end;

local function image(p19: userdata, p20: string, p21: string, p22: any) -- Line: 184
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p20;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p21);
    ImageLabel.ScaleType = p22;
    ImageLabel.Parent = p19;

    return ImageLabel;
end;

local function focusStroke(p23: userdata) -- Line: 194
    -- upvalues: LIME (copy)
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "FocusOutline";
    UIStroke.Color = LIME;
    UIStroke.Thickness = 2;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Enabled = false;
    UIStroke.Parent = p23;

    return UIStroke;
end;

local function motionPart(p24: userdata, p25: function, p26: table, p27: table) -- Line: 205
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = p24;

    return {
        object = p24,
        scaler = UIScale,
        base = p24.Position,
        fade = p25,
        intro = p26,
        outro = p27
    };
end;

local function setIconSprite(p28: userdata, p29: string) -- Line: 218
    -- upvalues: StarlightChrome (copy)
    p28.ImageRectOffset = Vector2.new((StarlightChrome.ICON_INDEX[p29] or 0) * 32, 0);
end;

local function buildCloseCross(p30: userdata) -- Line: 224
    -- upvalues: IVORY (copy), Vector2_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundColor3 = IVORY;
        Frame.BackgroundTransparency = 0;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p30;
        Frame.AnchorPoint = Vector2_new_ret;
        Frame.Position = UDim2.new(0.5, -2, 0.5, -2);
        Frame.Size = UDim2.new(0.46, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 4;
    end;
end;

local function makePixelButton(p31: userdata, p32: string, p33: string, p34: boolean) -- Line: 235
    -- upvalues: InventoryChrome (copy), GameConsole (copy), Vector2_new_ret (copy), FONT_BOLD (copy), LIME (copy)
    local v35;

    if p34 then
        v35 = InventoryChrome.ButtonColors.Primary;
    else
        v35 = InventoryChrome.ButtonColors.Secondary;
    end;

    local Hover = InventoryChrome.ButtonColors.Hover;
    local v36, v37 = GameConsole.PixelButton(p31, p32, v35);
    v36.AnchorPoint = Vector2_new_ret;
    v37.Text = p33;
    v37.FontFace = FONT_BOLD;
    local CaptionShadow = v36:FindFirstChild("CaptionShadow");
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "FocusOutline";
    UIStroke.Color = LIME;
    UIStroke.Thickness = 2;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Enabled = false;
    UIStroke.Parent = v36;

    return {
        root = v36,
        caption = v37,
        shadow = CaptionShadow,
        stroke = UIStroke,
        tint = v35,
        hover = Hover
    };
end;

local function styleGameButton(u38: table) -- Line: 254
    -- upvalues: GuiService (copy), InventoryChrome (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local u39 = false;
    local root = u38.root;

    local function update() -- Line: 257
        -- upvalues: root (copy), GuiService (ref), u39 (ref), u38 (copy), InventoryChrome (ref), TweenService (ref), TweenInfo_new_ret (ref)
        local Interactable = root.Interactable;
        local v40 = GuiService.SelectedObject == root;
        local v41;

        if Interactable then
            v41 = u39 or v40;
        else
            v41 = Interactable;
        end;

        u38.stroke.Enabled = Interactable and v40;
        local v42;

        if Interactable then
            if v41 then
                v42 = u38.hover;
            else
                v42 = u38.tint;
            end;
        else
            v42 = InventoryChrome.ButtonColors.Disabled;
        end;

        TweenService:Create(root, TweenInfo_new_ret, {
            ImageColor3 = v42
        }):Play();
    end;

    root.MouseEnter:Connect(function() -- Line: 266
        -- upvalues: u39 (ref), update (copy)
        u39 = true;
        update();
    end);
    root.MouseLeave:Connect(function() -- Line: 270
        -- upvalues: u39 (ref), update (copy)
        u39 = false;
        update();
    end);
    root.SelectionGained:Connect(update);
    root.SelectionLost:Connect(update);
    root:GetPropertyChangedSignal("Interactable"):Connect(update);
    update();
end;

local function buildStage(p43: userdata) -- Line: 283
    -- upvalues: NIGHT (copy), Vector2_new_ret (copy), StarlightChrome (copy), AssetImages (copy), GOLD_BRIGHT (copy), u2 (copy), Color3_fromRGB_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "StageViewport";
    Frame.BackgroundColor3 = NIGHT;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p43;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 1;

    if require(script.Parent.FireflyRelease).Season then
        require(script.Parent.FireflySky).Mount(Frame);

        return nil;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stage";
    Frame2.BackgroundColor3 = NIGHT;
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2_new_ret;
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.ZIndex = 1;
    local WINTER_BG = StarlightChrome.ASSETS.WINTER_BG;
    local Stretch = Enum.ScaleType.Stretch;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Backdrop";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(WINTER_BG);
    ImageLabel.ScaleType = Stretch;
    ImageLabel.Parent = Frame2;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 1;
    local v44 = ImageLabel:Clone();
    v44.Name = "MoonlitSky";
    v44.ImageRectOffset = Vector2.new(320, 0);
    v44.ImageRectSize = Vector2.new(-216, 107);
    v44.Size = UDim2.fromScale(0.675, 0.5944444444444444);
    v44.Position = UDim2.fromScale(0.325, 0);
    v44.Parent = Frame2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.94, 0), NumberSequenceKeypoint.new(1, 1) });
    UIGradient.Parent = v44;
    local v45 = ImageLabel:Clone();
    v45.Name = "SkyBlend";
    v45.ImageRectOffset = Vector2.new(104, 0);
    v45.ImageRectSize = Vector2.new(40, 107);
    v45.Position = v44.Position;
    v45.Size = UDim2.fromScale(0.125, 0.5944444444444444);
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence.new(0, 1);
    UIGradient2.Parent = v45;
    v45.Parent = Frame2;

    local function light(p46: string, p47: number, p48: number, p49: number, p50) -- Line: 332
        -- upvalues: Frame2 (copy), Vector2_new_ret (ref)
        local Frame3 = Instance.new("Frame");
        Frame3.Name = p46;
        Frame3.BackgroundColor3 = p50;
        Frame3.BackgroundTransparency = 0;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.AnchorPoint = Vector2_new_ret;
        Frame3.Position = UDim2.fromScale(p47 / 320, p48 / 180);
        Frame3.Size = UDim2.fromScale(p49 / 320, p49 / 180);
        Frame3.ZIndex = 2;

        return Frame3;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "PineStar";
    Frame3.BackgroundColor3 = GOLD_BRIGHT;
    Frame3.BackgroundTransparency = 0;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.AnchorPoint = Vector2_new_ret;
    Frame3.Position = UDim2.fromScale(0.11875, 0.3111111111111111);
    Frame3.Size = UDim2.fromScale(0.00625, 0.011111111111111112);
    Frame3.ZIndex = 2;
    local u51 = {};

    for i, v in ipairs(u2) do
        local x = v.x;
        local y = v.y;
        local color = v.color;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Bulb";
        Frame4.BackgroundColor3 = color;
        Frame4.BackgroundTransparency = 0;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = Frame2;
        Frame4.AnchorPoint = Vector2_new_ret;
        Frame4.Position = UDim2.fromScale(x / 320, y / 180);
        Frame4.Size = UDim2.fromScale(0.00625, 0.011111111111111112);
        Frame4.ZIndex = 2;
        u51[i] = Frame4;
    end;

    local u52 = {};

    for i = 1, 10 do
        local v53;

        if i % 3 == 0 then
            v53 = Color3_fromRGB_ret3;
        else
            v53 = GOLD_BRIGHT;
        end;

        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Firefly";
        Frame4.BackgroundColor3 = v53;
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = Frame;
        Frame4.AnchorPoint = Vector2_new_ret;
        Frame4.Size = UDim2.fromOffset(3, 3);
        Frame4.ZIndex = 2;
        u52[i] = Frame4;
        local _ = i;
    end;

    return {
        resize = function(p54) -- Line: 356, Name: resize
            -- upvalues: Frame2 (copy)
            local math_max_ret = math.max(p54.X, p54.Y * 320 / 180);
            local math_ceil_ret = math.ceil(math_max_ret);
            Frame2.Size = UDim2.fromOffset(math_ceil_ret, (math.ceil(math_ceil_ret * 180 / 320)));
            local v55 = (math_ceil_ret - p54.X) * 0.5;
            local v56;

            if p54.X < p54.Y then
                local math_max_ret2 = math.max(0, math_ceil_ret * 0.38 - p54.X * 0.52);
                v56 = math.min(v55, math_max_ret2);
            else
                v56 = 0;
            end;

            Frame2.Position = UDim2.new(0.5, math.round(v56), 0.5, 0);
        end,

        update = function(p57: number) -- Line: 365, Name: update
            -- upvalues: Frame3 (copy), u2 (ref), u51 (copy), u52 (copy)
            Frame3.BackgroundTransparency = math.sin(p57 * 1.8) * 0.12 + 0.14;

            for i, v in ipairs(u2) do
                u51[i].BackgroundTransparency = math.sin(p57 * v.speed + v.phase) * 0.24 + 0.32;
            end;

            for i, v in ipairs(u52) do
                local v58 = i * 2.4;
                local v59 = i * 0.073 % 0.22 + 0.07 + math.sin(p57 * 0.54 + v58) * 0.025;
                local v60 = i * 0.167 % 0.5 + 0.34 + math.cos(p57 * 0.42 + v58) * 0.045;

                if i % 2 ~= 0 then
                    v59 = 1 - v59;
                end;

                v.Position = UDim2.fromScale(v59, v60);
                v.BackgroundTransparency = math.sin(p57 * 1.7 + v58) * 0.38 + 0.47;
            end;
        end
    };
end;

local function buildSplash(p61: userdata) -- Line: 381
    -- upvalues: NIGHT (copy), AssetImages (copy), Vector2_new_ret (copy), IVORY (copy), FONT_EXTRA (copy), FONT_BOLD (copy), GOLD (copy), Color3_fromRGB_ret4 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "TitleSplash";
    Frame.BackgroundColor3 = NIGHT;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p61;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 6;
    Frame.Visible = false;
    Frame.Active = true;
    local Fit = Enum.ScaleType.Fit;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "FyreflyTeam";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("fyreflyteam-light.png");
    ImageLabel.ScaleType = Fit;
    ImageLabel.Parent = Frame;
    ImageLabel.AnchorPoint = Vector2_new_ret;
    ImageLabel.ZIndex = 2;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ImageLabel;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "StudioFallback";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_EXTRA or FONT_BOLD;
    TextLabel.Text = "FyreflyTeam";
    TextLabel.TextSize = 46;
    TextLabel.TextColor3 = IVORY;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = Frame;
    TextLabel.AnchorPoint = Vector2_new_ret;
    TextLabel.TextScaled = true;
    TextLabel.Visible = false;
    TextLabel.ZIndex = 2;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 46;
    UITextSizeConstraint.Parent = TextLabel;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Firefly";
    Frame2.BackgroundColor3 = GOLD;
    Frame2.BackgroundTransparency = 0;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2_new_ret;
    Frame2.Size = UDim2.fromOffset(6, 6);
    Frame2.ZIndex = 3;
    Frame2.Visible = false;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Light";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame3.BackgroundTransparency = 0;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.fromOffset(4, 4);
    Frame3.Position = UDim2.fromOffset(1, 1);

    return {
        root = Frame,
        logo = ImageLabel,
        logoScale = UIScale,
        fallback = TextLabel,
        carrier = Frame2,
        core = Frame3
    };
end;

local function buildGlint(p62: userdata) -- Line: 414
    -- upvalues: WinterSeason (copy), AssetImages (copy)
    local v63 = WinterSeason.LogoGlint();
    local Fit = Enum.ScaleType.Fit;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Glint";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(v63);
    ImageLabel.ScaleType = Fit;
    ImageLabel.Parent = p62;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 6;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 20;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.42, 1),
        NumberSequenceKeypoint.new(0.5, 0.42),
        NumberSequenceKeypoint.new(0.58, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = ImageLabel;
    ImageLabel.Visible = false;

    return ImageLabel, UIGradient;
end;

local function buildModals(p64: userdata, p65: userdata, p66: boolean) -- Line: 433
    -- upvalues: StarlightChrome (copy), CARD_FILL (copy), Vector2_new_ret (copy), WinterSeason (copy), GOLD_BRIGHT (copy), FONT_BOLD (copy), InventoryChrome (copy), makePixelButton (copy), buildCloseCross (copy), styleGameButton (copy), WELL_FILL (copy), LIME (copy), MUTED (copy), IVORY (copy), FONT_BODY2 (copy), FONT_BODY (copy), GameVersion (copy), FROST (copy), DialogMotion (copy)
    local Color3_fromRGB_ret8 = Color3.fromRGB(4, 10, 18);
    local Frame = Instance.new("Frame");
    Frame.Name = "TitleModalShade";
    Frame.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p64;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.Visible = false;
    Frame.ZIndex = 7;
    local u67 = StarlightChrome.Box("ImageLabel", Frame, "PickFireflyIdModal", "starlight", CARD_FILL, 0.04);
    u67.AnchorPoint = Vector2_new_ret;
    u67.Active = true;
    u67.Visible = false;
    u67.ZIndex = 2;

    if p66 then
        WinterSeason.SnowCap(u67, 2, 2 * WinterSeason.CAP_RISE, 2, 6);
    end;

    local u68 = StarlightChrome.Icon(u67, "KeyIcon", "id_key", 24, 3);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_BOLD or FONT_BOLD;
    TextLabel.Text = "Pick your FireflyID";
    TextLabel.TextSize = 21;
    TextLabel.TextColor3 = GOLD_BRIGHT;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = u67;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    InventoryChrome.Shadow(TextLabel);
    local u69 = makePixelButton(u67, "ClosePick", "", false);
    u69.caption.Visible = false;

    if u69.shadow then
        u69.shadow:Destroy();
    end;

    buildCloseCross(u69.root);
    styleGameButton(u69);
    local u70 = StarlightChrome.Box("ImageLabel", u67, "FireflyIdField", "frost", WELL_FILL, 0);
    u70.ZIndex = 2;
    local ChatFill = u70:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 1;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "FocusMark";
    Frame2.BackgroundColor3 = LIME;
    Frame2.BackgroundTransparency = 0;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u70;
    Frame2.Position = UDim2.fromOffset(8, 9);
    Frame2.Size = UDim2.new(0, 3, 1, -20);
    Frame2.ZIndex = 3;
    Frame2.Visible = false;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "FireflyId";
    TextBox.BackgroundTransparency = 1;
    TextBox.Position = UDim2.fromOffset(18, 8);
    TextBox.Size = UDim2.new(1, -30, 1, -18);
    TextBox.ClearTextOnFocus = false;
    TextBox.PlaceholderText = "Type a name";
    TextBox.PlaceholderColor3 = MUTED;
    TextBox.Text = "";
    TextBox.TextColor3 = IVORY;
    TextBox.TextStrokeTransparency = 1;
    TextBox.TextSize = 20;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.FontFace = FONT_BODY2;
    TextBox.ClipsDescendants = true;
    TextBox.Selectable = true;
    TextBox.ZIndex = 3;
    TextBox.Parent = u70;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "IdStatus";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_BODY or FONT_BOLD;
    TextLabel2.Text = "3 to 20 letters or numbers";
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = MUTED;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.Parent = u67;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.ZIndex = 3;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "IdCount";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_BODY or FONT_BOLD;
    TextLabel3.Text = "0 / 20";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = MUTED;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.Parent = u67;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel3.ZIndex = 3;
    local u71 = makePixelButton(u67, "ConfirmStart", "Confirm & Start Game", true);
    u71.root.ZIndex = 3;
    styleGameButton(u71);
    local u72 = StarlightChrome.Box("ImageLabel", Frame, "AccountCardModal", "starlight", CARD_FILL, 0.04);
    u72.AnchorPoint = Vector2_new_ret;
    u72.Active = true;
    u72.Visible = false;
    u72.ZIndex = 2;

    if p66 then
        WinterSeason.SnowCap(u72, 2, 2 * WinterSeason.CAP_RISE, 2, 6);
    end;

    local u73 = StarlightChrome.Icon(u72, "VerifiedIcon", "verified", 24, 3);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Title";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_BOLD or FONT_BOLD;
    TextLabel4.Text = "FireflyID";
    TextLabel4.TextSize = 21;
    TextLabel4.TextColor3 = IVORY;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.Parent = u72;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.ZIndex = 3;
    InventoryChrome.Shadow(TextLabel4);
    local u74 = makePixelButton(u72, "CloseAccountX", "", false);
    u74.caption.Visible = false;

    if u74.shadow then
        u74.shadow:Destroy();
    end;

    buildCloseCross(u74.root);
    styleGameButton(u74);
    local u75 = StarlightChrome.Box("ImageLabel", u72, "AccountWell", "frost", WELL_FILL, 0);
    u75.ZIndex = 2;
    local ChatFill2 = u75:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 1;
    end;

    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "FireflyIdName";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_BOLD or FONT_BOLD;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 22;
    TextLabel5.TextColor3 = GOLD_BRIGHT;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.Parent = u75;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    InventoryChrome.Shadow(TextLabel5);
    local v76 = "@" .. p65.Name;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "RobloxHandle";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT_BODY or FONT_BOLD;
    TextLabel6.Text = v76;
    TextLabel6.TextSize = 14;
    TextLabel6.TextColor3 = MUTED;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.Parent = u75;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 3;
    local v77 = "FireflyTopia " .. GameVersion.LABEL;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "GameVersion";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT_BODY or FONT_BOLD;
    TextLabel7.Text = v77;
    TextLabel7.TextSize = 13;
    TextLabel7.TextColor3 = FROST;
    TextLabel7.TextStrokeTransparency = 1;
    TextLabel7.Parent = u75;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.ZIndex = 3;
    local u78 = makePixelButton(u72, "AccountSettings", "Settings", false);
    u78.root.ZIndex = 3;
    styleGameButton(u78);
    local u79 = makePixelButton(u72, "AccountClose", "Close", true);
    u79.root.ZIndex = 3;
    styleGameButton(u79);
    local u80 = "";

    local function layout(u81: number, u82: number, u83: number, u84: boolean, u85: boolean) -- Line: 555
        -- upvalues: u80 (ref), layout (copy), DialogMotion (ref), u67 (copy), u72 (copy), StarlightChrome (ref), u68 (copy), TextLabel (copy), u69 (copy), u70 (copy), TextBox (copy), TextLabel2 (copy), TextLabel3 (copy), u71 (copy), u73 (copy), TextLabel4 (copy), u74 (copy), u75 (copy), TextLabel5 (copy), TextLabel6 (copy), TextLabel7 (copy), u78 (copy), u79 (copy)
        local string_format_ret = string.format("%d|%d|%d|%s|%s", math.round(u81), u82, math.round(u83), tostring(u84), (tostring(u85)));

        if string_format_ret == u80 then
            return;
        end;

        local function refit() -- Line: 558
            -- upvalues: layout (ref), u81 (copy), u82 (copy), u83 (copy), u84 (copy), u85 (copy)
            layout(u81, u82, u83, u84, u85);
        end;

        if DialogMotion.DeferLayout(u67, refit) or DialogMotion.DeferLayout(u72, refit) then
            return;
        end;

        u80 = string_format_ret;
        local v86 = u84 and 12 or 20;
        local v87 = u84 and 46 or 52;
        local v88 = u84 and 26 or 32;
        local v89 = u84 and 46 or 52;
        local math_clamp_ret = math.clamp(u83 - 28, 296, 440);
        local v90 = StarlightChrome.RIM_LEFT + v86;
        local v91 = math_clamp_ret - StarlightChrome.RIM_LEFT - StarlightChrome.RIM_RIGHT - v86 * 2;
        u67.Size = UDim2.fromOffset(math_clamp_ret, StarlightChrome.RIM_TOP + v86 + 44 + (u84 and 10 or 14) + v87 + 8 + v88 + (u84 and 8 or 12) + v89 + v86 + StarlightChrome.RIM_BOTTOM);
        u67.Position = UDim2.fromOffset(math.round(u81), u82);
        local v92 = StarlightChrome.RIM_TOP + v86;
        local v93 = u84 and 22 or 24;
        u68.Size = UDim2.fromOffset(v93, v93);
        u68.Position = UDim2.fromOffset(v90 + 12, v92 + 22);
        TextLabel.TextSize = u85 and 19 or 22;
        TextLabel.Position = UDim2.fromOffset(v90 + 32, v92);
        TextLabel.Size = UDim2.fromOffset(v91 - 32 - 44 - 8, 44);
        u69.root.Size = UDim2.fromOffset(44, 44);
        u69.root.Position = UDim2.fromOffset(v90 + v91 - 22, v92 + 22);
        local v94 = v92 + ((u84 and 10 or 14) + 44);
        u70.Position = UDim2.fromOffset(v90, v94);
        u70.Size = UDim2.fromOffset(v91, v87);
        TextBox.TextSize = u85 and 18 or 21;
        local v95 = v94 + (v87 + 8);
        TextLabel2.Position = UDim2.fromOffset(v90 + 2, v95);
        TextLabel2.Size = UDim2.fromOffset(v91 - 64, v88);
        TextLabel2.TextSize = u84 and 13 or 14;
        TextLabel3.Position = UDim2.fromOffset(v90 + v91 - 60, v95);
        TextLabel3.Size = UDim2.fromOffset(58, v88);
        TextLabel3.TextSize = u84 and 12 or 13;
        u71.root.Size = UDim2.fromOffset(v91, v89);
        u71.root.Position = UDim2.fromOffset(v90 + math.round(v91 * 0.5), v95 + (v88 + (u84 and 8 or 12)) + math.round(v89 * 0.5));
        u71.caption.TextSize = u85 and 17 or 20;
        local math_clamp_ret2 = math.clamp(u83 - 28, 296, 410);
        local v96 = u84 and 92 or 104;
        local v97 = u84 and 44 or 48;
        local v98 = StarlightChrome.RIM_LEFT + v86;
        local v99 = math_clamp_ret2 - StarlightChrome.RIM_LEFT - StarlightChrome.RIM_RIGHT - v86 * 2;
        u72.Size = UDim2.fromOffset(math_clamp_ret2, StarlightChrome.RIM_TOP + v86 + 44 + (u84 and 10 or 14) + v96 + (u84 and 12 or 16) + v97 + v86 + StarlightChrome.RIM_BOTTOM);
        u72.Position = UDim2.fromOffset(math.round(u81), u82);
        local v100 = StarlightChrome.RIM_TOP + v86;
        u73.Size = UDim2.fromOffset(v93, v93);
        u73.Position = UDim2.fromOffset(v98 + 12, v100 + 22);
        TextLabel4.TextSize = u85 and 19 or 22;
        TextLabel4.Position = UDim2.fromOffset(v98 + 32, v100);
        TextLabel4.Size = UDim2.fromOffset(v99 - 32 - 44 - 8, 44);
        u74.root.Size = UDim2.fromOffset(44, 44);
        u74.root.Position = UDim2.fromOffset(v98 + v99 - 22, v100 + 22);
        local v101 = v100 + ((u84 and 10 or 14) + 44);
        u75.Position = UDim2.fromOffset(v98, v101);
        u75.Size = UDim2.fromOffset(v99, v96);
        local v102 = StarlightChrome.RIM_LEFT + 12;
        local v103 = v99 - StarlightChrome.RIM_LEFT - StarlightChrome.RIM_RIGHT - 24;
        TextLabel5.TextSize = u85 and 20 or 23;
        TextLabel5.Position = UDim2.fromOffset(v102, StarlightChrome.RIM_TOP + 8);
        TextLabel5.Size = UDim2.fromOffset(v103, 28);
        TextLabel6.TextSize = u84 and 13 or 14;
        TextLabel6.Position = UDim2.fromOffset(v102, StarlightChrome.RIM_TOP + (u84 and 36 or 40));
        TextLabel6.Size = UDim2.fromOffset(v103, 20);
        TextLabel7.TextSize = u84 and 12 or 13;
        TextLabel7.Position = UDim2.fromOffset(v102, StarlightChrome.RIM_TOP + (u84 and 56 or 64));
        TextLabel7.Size = UDim2.fromOffset(v103, 18);
        local v104 = v101 + (v96 + (u84 and 12 or 16));
        local math_floor_ret = math.floor((v99 - 10) * 0.5);
        local v105 = v99 - math_floor_ret - 10;
        u78.root.Size = UDim2.fromOffset(math_floor_ret, v97);
        u78.root.Position = UDim2.fromOffset(v98 + math.round(math_floor_ret * 0.5), v104 + math.round(v97 * 0.5));
        u78.caption.TextSize = u84 and 16 or 18;
        u79.root.Size = UDim2.fromOffset(v105, v97);
        u79.root.Position = UDim2.fromOffset(v98 + math_floor_ret + 10 + math.round(v105 * 0.5), v104 + math.round(v97 * 0.5));
        u79.caption.TextSize = u84 and 16 or 18;
    end;

    return {
        shade = Frame,
        pickPanel = u67,
        pickIcon = u68,
        pickTitle = TextLabel,
        pickClose = u69.root,
        fieldFrame = u70,
        focusMark = Frame2,
        field = TextBox,
        status = TextLabel2,
        count = TextLabel3,
        confirmBtn = u71,
        accountPanel = u72,
        accountIcon = u73,
        accountHeading = TextLabel4,
        accountCloseX = u74.root,
        accountWell = u75,
        accountName = TextLabel5,
        accountHandle = TextLabel6,
        accountVersion = TextLabel7,
        accountSettingsBtn = u78,
        accountCloseBtn = u79,
        layout = layout
    };
end;

function v1.build(u106: userdata, u107: table) -- Line: 686
    -- upvalues: Players (copy), WinterSeason (copy), NIGHT (copy), buildStage (copy), Color3_fromRGB_ret (copy), AssetImages (copy), Vector2_new_ret (copy), buildGlint (copy), GameConsole (copy), TILE_FILL (copy), LIME (copy), StarlightChrome (copy), IVORY (copy), FONT_SEMI (copy), FONT_BOLD (copy), InventoryChrome (copy), GuiService (copy), DISABLED (copy), TILE_HOVER (copy), TweenService (copy), TweenInfo_new_ret (copy), makePixelButton (copy), styleGameButton (copy), GameVersion (copy), MUTED (copy), FONT_BODY (copy), FROST (copy), TitleSetup (copy), buildModals (copy), buildSplash (copy), GOLD (copy), UserInputService (copy), GameAudio (copy), DialogMotion (copy), RunService (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), ContentProvider (copy)
    local Parent = u106.Parent;
    local LocalPlayer = Players.LocalPlayer;
    local u108 = WinterSeason.IsOn();
    local Frame = Instance.new("Frame");
    Frame.Name = "TitleMenu";
    Frame.BackgroundColor3 = NIGHT;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u106;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 5;
    Frame.Visible = false;
    Frame.ClipsDescendants = true;
    local u109 = buildStage(Frame);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "BottomScrim";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret;
    Frame2.BackgroundTransparency = 0;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0, 1);
    Frame2.Position = UDim2.fromScale(0, 1);
    Frame2.Size = UDim2.fromScale(1, 0.36);
    Frame2.ZIndex = 2;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.36, 0.54),
        NumberSequenceKeypoint.new(0.74, 0.2),
        NumberSequenceKeypoint.new(1, 0.08)
    });
    UIGradient.Parent = Frame2;
    local u110;

    if u108 then
        u110 = WinterSeason.Snowfall(Frame, 14, 3, 2741);
    else
        u110 = nil;
    end;

    local v111 = WinterSeason.Logo();
    local Fit = Enum.ScaleType.Fit;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "FireflyTopiaLogo";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(v111);
    ImageLabel.ScaleType = Fit;
    ImageLabel.Parent = Frame;
    ImageLabel.AnchorPoint = Vector2_new_ret;
    ImageLabel.ZIndex = 4;
    local u112, u113 = buildGlint(ImageLabel);
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "TopRightRail";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.AnchorPoint = Vector2.new(1, 0);
    CanvasGroup.ZIndex = 4;
    CanvasGroup.Parent = Frame;
    local u114 = nil;
    local u115 = {};
    local u116 = {};

    for _, v in ipairs({ {
            key = "notices",
            action = "News",
            labelText = "Notices"
        }, {
            key = "settings",
            action = "Settings",
            labelText = "Settings"
        }, {
            key = "credits",
            action = "Credits",
            labelText = "Credits"
        } }) do
        local v117 = v.labelText .. "Slot";
        local Frame3 = Instance.new("Frame");
        Frame3.Name = v117;
        Frame3.BackgroundColor3 = NIGHT;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = CanvasGroup;
        Frame3.ZIndex = 1;
        local u118, v119 = GameConsole.PixelButton(Frame3, v.action, TILE_FILL);
        u118.AnchorPoint = Vector2_new_ret;
        v119.Visible = false;
        local CaptionShadow = u118:FindFirstChild("CaptionShadow");

        if CaptionShadow then
            CaptionShadow:Destroy();
        end;

        local UIStroke = Instance.new("UIStroke");
        UIStroke.Name = "FocusOutline";
        UIStroke.Color = LIME;
        UIStroke.Thickness = 2;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Enabled = false;
        UIStroke.Parent = u118;
        local u120 = StarlightChrome.Icon(u118, "Icon", v.key, 32, 3);
        u120.AnchorPoint = Vector2_new_ret;
        u120.Position = UDim2.new(0.5, -2, 0.5, -3);
        local labelText = v.labelText;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT_BOLD;
        TextLabel.Text = labelText;
        TextLabel.TextSize = 12;
        TextLabel.TextColor3 = IVORY;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = Frame3;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel.ZIndex = 3;
        InventoryChrome.Shadow(TextLabel);
        local u121 = false;

        local function paintTile() -- Line: 763
            -- upvalues: u118 (copy), GuiService (ref), UIStroke (copy), DISABLED (ref), u121 (ref), TILE_HOVER (ref), TILE_FILL (ref), TweenService (ref), TweenInfo_new_ret (ref), u120 (copy), TextLabel (copy)
            local Interactable = u118.Interactable;
            local v122 = GuiService.SelectedObject == u118;
            UIStroke.Enabled = Interactable and v122;
            local v123;

            if Interactable then
                if u121 or v122 then
                    v123 = TILE_HOVER;
                else
                    v123 = TILE_FILL;
                end;
            else
                v123 = DISABLED;
            end;

            TweenService:Create(u118, TweenInfo_new_ret, {
                ImageColor3 = v123
            }):Play();
            u120.ImageTransparency = Interactable and 0 or 0.4;
            TextLabel.TextTransparency = Interactable and 0 or 0.4;
        end;

        u118.MouseEnter:Connect(function() -- Line: 773
            -- upvalues: u121 (ref), paintTile (copy)
            u121 = true;
            paintTile();
        end);
        u118.MouseLeave:Connect(function() -- Line: 774
            -- upvalues: u121 (ref), paintTile (copy)
            u121 = false;
            paintTile();
        end);
        u118.SelectionGained:Connect(paintTile);
        u118.SelectionLost:Connect(paintTile);
        u118:GetPropertyChangedSignal("Interactable"):Connect(paintTile);
        u118.Activated:Connect(function() -- Line: 778
            -- upvalues: u114 (ref), v (copy)
            u114(v.action);
        end);
        paintTile();
        table.insert(u116, u118);
        table.insert(u115, {
            action = v.action,
            holder = Frame3,
            tile = u118,
            icon = u120,
            label = TextLabel
        });
    end;

    local CanvasGroup2 = Instance.new("CanvasGroup");
    CanvasGroup2.Name = "PrimaryStack";
    CanvasGroup2.BackgroundTransparency = 1;
    CanvasGroup2.AnchorPoint = Vector2.new(0.5, 1);
    CanvasGroup2.ZIndex = 4;
    CanvasGroup2.Parent = Frame;
    local u124 = makePixelButton(CanvasGroup2, "StartGame", "Start Game", true);
    local root = u124.root;
    root.ZIndex = 2;
    styleGameButton(u124);
    local u125 = 0;

    local function ensureStartSnow(p126: number) -- Line: 805
        -- upvalues: u108 (copy), u125 (ref), root (copy), WinterSeason (ref)
        if not u108 or u125 == p126 then
            return;
        end;

        u125 = p126;
        local v127 = root:FindFirstChild(WinterSeason.CAP_NAME);

        if v127 then
            v127:Destroy();
        end;

        WinterSeason.SnowCap(root, p126, p126 * WinterSeason.CAP_RISE, 2, 5);
    end;

    local u128 = GameConsole.Box("ImageButton", CanvasGroup2, "IdentityPlate", InventoryChrome.ButtonColors.Secondary, 0);
    u128:SetAttribute("WinterCap", false);
    u128.AnchorPoint = Vector2_new_ret;
    u128.ZIndex = 2;
    GameConsole.Pressable(u128);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "FocusOutline";
    UIStroke.Color = LIME;
    UIStroke.Thickness = 2;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Enabled = false;
    UIStroke.Parent = u128;
    local ChatFill = u128:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 1;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "PlateContent";
    Frame3.BackgroundColor3 = NIGHT;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u128;
    Frame3.Position = UDim2.fromOffset(StarlightChrome.RIM_LEFT, StarlightChrome.RIM_TOP);
    Frame3.Size = UDim2.new(1, -(StarlightChrome.RIM_LEFT + StarlightChrome.RIM_RIGHT), 1, -(StarlightChrome.RIM_TOP + StarlightChrome.RIM_BOTTOM));
    Frame3.ZIndex = 2;
    local u129 = StarlightChrome.Icon(Frame3, "Icon", "verified", 20, 3);
    u129.AnchorPoint = Vector2_new_ret;
    local Text = InventoryChrome.ButtonColors.Text;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "IdentityText";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_BOLD or FONT_BOLD;
    TextLabel.Text = "";
    TextLabel.TextSize = 15;
    TextLabel.TextColor3 = Text;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = Frame3;
    TextLabel.AnchorPoint = Vector2.new(0, 0.5);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    local u130 = 20;

    local function layoutPlateContent() -- Line: 842
        -- upvalues: u128 (copy), StarlightChrome (ref), u130 (ref), u129 (copy), TextLabel (copy)
        local math_max_ret = math.max(40, u128.Size.X.Offset - StarlightChrome.RIM_LEFT - StarlightChrome.RIM_RIGHT);
        local math_max_ret2 = math.max(30, math_max_ret - 20 - u130 - 8);
        u129.Size = UDim2.fromOffset(u130, u130);
        TextLabel.Size = UDim2.new(0, math_max_ret2, 1, 0);
        local v131 = math.ceil(TextLabel.TextBounds.X) + 2;

        if v131 <= 2 then
            v131 = math_max_ret2;
        end;

        local math_min_ret = math.min(math_max_ret2, v131);
        local math_floor_ret = math.floor((math_max_ret - (u130 + 8 + math_min_ret)) * 0.5);
        local math_max_ret3 = math.max(10, math_floor_ret);
        u129.Position = UDim2.new(0, math_max_ret3 + math.round(u130 * 0.5), 0.5, 0);
        TextLabel.Position = UDim2.new(0, math_max_ret3 + u130 + 8, 0.5, 0);
    end;

    TextLabel:GetPropertyChangedSignal("TextBounds"):Connect(layoutPlateContent);
    local u132 = false;

    local function paintPlate() -- Line: 858
        -- upvalues: u128 (copy), GuiService (ref), UIStroke (copy), ChatFill (copy), InventoryChrome (ref), u132 (ref), TweenService (ref), TweenInfo_new_ret (ref)
        local Interactable = u128.Interactable;
        local v133 = GuiService.SelectedObject == u128;
        UIStroke.Enabled = Interactable and v133;

        if ChatFill then
            local v134;

            if Interactable then
                if u132 or v133 then
                    v134 = InventoryChrome.ButtonColors.Hover;
                else
                    v134 = InventoryChrome.ButtonColors.Secondary;
                end;
            else
                v134 = InventoryChrome.ButtonColors.Disabled;
            end;

            TweenService:Create(ChatFill, TweenInfo_new_ret, {
                BackgroundColor3 = v134
            }):Play();
        end;
    end;

    u128.MouseEnter:Connect(function() -- Line: 868
        -- upvalues: u132 (ref), paintPlate (copy)
        u132 = true;
        paintPlate();
    end);
    u128.MouseLeave:Connect(function() -- Line: 869
        -- upvalues: u132 (ref), paintPlate (copy)
        u132 = false;
        paintPlate();
    end);
    u128.SelectionGained:Connect(paintPlate);
    u128.SelectionLost:Connect(paintPlate);
    u128:GetPropertyChangedSignal("Interactable"):Connect(paintPlate);
    paintPlate();
    local v135 = "FireflyTopia " .. GameVersion.LABEL .. " · By FyreflyTeam";
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "StudioCredit";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_BODY or FONT_BOLD;
    TextLabel2.Text = v135;
    TextLabel2.TextSize = 13;
    TextLabel2.TextColor3 = MUTED;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.Parent = Frame;
    TextLabel2.TextTransparency = 0.12;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.AnchorPoint = Vector2.new(0, 1);
    TextLabel2.Size = UDim2.fromOffset(300, 20);
    TextLabel2.ZIndex = 4;
    local u136 = InventoryChrome.Shadow(TextLabel2);
    local u137 = -1;
    local u138, u139;

    if u108 then
        u138 = Instance.new("TextLabel");
        u138.Name = "NewYearCountdown";
        u138.BackgroundTransparency = 1;
        u138.FontFace = FONT_BODY or FONT_BOLD;
        u138.Text = "";
        u138.TextSize = 13;
        u138.TextColor3 = FROST;
        u138.TextStrokeTransparency = 1;
        u138.Parent = Frame;
        u138.TextTransparency = 0.1;
        u138.TextXAlignment = Enum.TextXAlignment.Right;
        u138.AnchorPoint = Vector2.new(1, 1);
        u138.Size = UDim2.fromOffset(260, 20);
        u138.ZIndex = 4;
        u139 = InventoryChrome.Shadow(u138);
    else
        u138 = nil;
        u139 = nil;
    end;

    local u141 = TitleSetup.mount(u106, {
        music = function() -- Line: 901, Name: music
            -- upvalues: LocalPlayer (copy)
            return LocalPlayer:GetAttribute("MenuMusicEnabled") ~= false;
        end,

        setMusic = function(p140) -- Line: 902, Name: setMusic
            -- upvalues: LocalPlayer (copy)
            LocalPlayer:SetAttribute("MenuMusicEnabled", p140);
        end
    });
    local u142 = buildModals(u106, LocalPlayer, u108);
    local u143 = buildSplash(u106);
    local u144 = {};
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = ImageLabel;
    local v146 = {
        object = ImageLabel,
        scaler = UIScale,
        base = ImageLabel.Position,

        fade = function(p145) -- Line: 911
            -- upvalues: ImageLabel (copy)
            ImageLabel.ImageTransparency = p145;
        end,

        intro = {
            delay = 0,
            duration = 0.38,
            x = 0,
            y = 12,
            scale = 0.96
        },
        outro = {
            delay = 0,
            duration = 0.2,
            x = 0,
            y = -8,
            scale = 0.99
        }
    };
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = CanvasGroup;
    local v148 = {
        object = CanvasGroup,
        scaler = UIScale2,
        base = CanvasGroup.Position,

        fade = function(p147) -- Line: 917
            -- upvalues: CanvasGroup (copy)
            CanvasGroup.GroupTransparency = p147;
        end,

        intro = {
            delay = 0.14,
            duration = 0.24,
            x = 10,
            y = 0,
            scale = 1
        },
        outro = {
            delay = 0,
            duration = 0.18,
            x = 8,
            y = 0,
            scale = 1
        }
    };
    local UIScale3 = Instance.new("UIScale");
    UIScale3.Parent = CanvasGroup2;
    u144[1], u144[2], u144[3] = v146, v148, {
    object = CanvasGroup2,
    scaler = UIScale3,
    base = CanvasGroup2.Position,

    fade = function(p149) -- Line: 923
        -- upvalues: CanvasGroup2 (copy)
        CanvasGroup2.GroupTransparency = p149;
    end,

    intro = {
        delay = 0.09,
        duration = 0.29,
        x = 0,
        y = 14,
        scale = 1
    },
    outro = {
        delay = 0,
        duration = 0.18,
        x = 0,
        y = 10,
        scale = 1
    }
};
    local u150 = {
        motionKind = nil,
        motionStart = 0,
        studioWidth = 1,
        registered = false,
        currentName = nil,
        busy = true,
        hasLookupError = false,
        lookupErrorText = nil,
        note = nil,
        menuActive = false,
        elapsed = 0,
        activeModal = nil,
        ownsDialog = false,
        modalEpoch = 0
    };

    local function applyMotion() -- Line: 946
        -- upvalues: u150 (copy), GuiService (ref), u144 (copy), TextLabel2 (copy), u136 (copy), u138 (ref), u139 (ref)
        local v151 = os.clock() - u150.motionStart;
        local v152 = u150.motionKind == nil and true or GuiService.ReducedMotionEnabled;
        local v153 = 0;
        local v154 = true;

        for i, v in ipairs(u144) do
            local v155;

            if u150.motionKind == "out" then
                v155 = v.outro;
            else
                v155 = v.intro;
            end;

            local v156 = v152 and 1 or math.clamp((v151 - v155.delay) / v155.duration, 0, 1);

            if v156 < 1 then
                v154 = false;
            end;

            local v157 = 0;
            local v158 = 0;
            local v159 = 1;
            local v160 = 0;

            if u150.motionKind == "in" then
                local v161 = 1 - (1 - v156) ^ 3;
                v157 = v155.x * (1 - v161);
                v158 = v155.y * (1 - v161);
                v159 = v155.scale + (1 - v155.scale) * v161;
                local math_min_ret = math.min(1, v156 / 0.55);
                v160 = 1 - (1 - (1 - math_min_ret) * (1 - math_min_ret));
            elseif u150.motionKind == "out" then
                v160 = v156 * v156;
                v157 = v155.x * v160;
                v158 = v155.y * v160;
                v159 = (v155.scale - 1) * v160 + 1;
            end;

            if i == 3 then
                v153 = v160;
            end;

            local v162 = v.base + UDim2.fromOffset(math.round(v157), (math.round(v158)));
            v.object.Position = v162;
            v.scaler.Scale = v159;
            v.fade(v160);
        end;

        TextLabel2.TextTransparency = v153 * 0.88 + 0.12;
        u136.TextTransparency = v153 * 0.36 + 0.64;

        if u138 then
            u138.TextTransparency = v153 * 0.9 + 0.1;

            if u139 then
                u139.TextTransparency = v153 * 0.36 + 0.64;
            end;
        end;

        return v154;
    end;

    local function startMotion(p163: string?) -- Line: 984
        -- upvalues: u150 (copy), applyMotion (copy)
        u150.motionKind = p163;
        u150.motionStart = os.clock();
        applyMotion();
    end;

    local function syncControls() -- Line: 990
        -- upvalues: Parent (copy), u150 (copy), root (copy), u128 (copy), u116 (copy), u142 (copy)
        local v164 = Parent:GetAttribute("DialogOpen") == true;
        local v165 = u150.menuActive and not v164 and u150.activeModal == nil;
        local v166;

        if v165 then
            v166 = not u150.busy;
        else
            v166 = v165;
        end;

        root.Interactable = v166;
        local v167;

        if v165 then
            v167 = not u150.busy;
        else
            v167 = v165;
        end;

        u128.Interactable = v167;

        for _, v in ipairs(u116) do
            v.Interactable = v165;
        end;

        local v168 = u150.activeModal == "pick";
        u142.field.TextEditable = v168 and not u150.busy and not u150.registered;
        u142.field.Selectable = u142.field.TextEditable;
        u142.confirmBtn.root.Interactable = v168 and not u150.busy and not u150.registered;

        if v168 then
            v168 = not u150.busy;
        end;

        u142.pickClose.Interactable = v168;
        local v169 = u150.activeModal == "account";
        u142.accountSettingsBtn.root.Interactable = v169;
        u142.accountCloseBtn.root.Interactable = v169;
        u142.accountCloseX.Interactable = v169;
    end;

    local function refreshHelper() -- Line: 1009
        -- upvalues: u142 (copy), MUTED (ref), u150 (copy), GOLD (ref), LIME (ref)
        local Text2 = u142.field.Text;
        u142.count.Text = string.format("%d / %d", #Text2, 20);
        local v170 = "3 to 20 letters or numbers";
        local v171 = MUTED;

        if u150.note and u150.note ~= "" then
            v170 = u150.note;

            if u150.busy then
                v171 = MUTED;
            else
                v171 = GOLD;
            end;
        elseif Text2:find("[^%w]") then
            v171 = GOLD;
            v170 = "Only letters and numbers";
        elseif #Text2 >= 3 then
            v171 = LIME;
            v170 = "Looks good";
        end;

        u142.status.Text = v170;
        u142.status.TextColor3 = v171;
    end;

    local function refreshIdentitySurface() -- Line: 1024
        -- upvalues: u150 (copy), u129 (copy), StarlightChrome (ref), TextLabel (copy), u142 (copy), layoutPlateContent (copy), u124 (copy)
        if u150.registered and u150.currentName then
            u129.ImageRectOffset = Vector2.new((StarlightChrome.ICON_INDEX.verified or 0) * 32, 0);
            u129.ImageTransparency = 0;
            TextLabel.Text = u150.currentName;
            u142.accountName.Text = u150.currentName;
        elseif u150.busy then
            u129.ImageRectOffset = Vector2.new((StarlightChrome.ICON_INDEX.verified or 0) * 32, 0);
            u129.ImageTransparency = 0.55;
            TextLabel.Text = (not u150.note or u150.note == "") and "Looking up your FireflyID..." or u150.note;
        elseif u150.hasLookupError then
            u129.ImageRectOffset = Vector2.new((StarlightChrome.ICON_INDEX.alert or 0) * 32, 0);
            u129.ImageTransparency = 0;
            TextLabel.Text = ((not u150.lookupErrorText or u150.lookupErrorText == "") and "Could not reach server" or u150.lookupErrorText) .. " · Tap to retry";
        else
            u129.ImageRectOffset = Vector2.new((StarlightChrome.ICON_INDEX.id_key or 0) * 32, 0);
            u129.ImageTransparency = 0;
            TextLabel.Text = "Choose your FireflyID";
        end;

        layoutPlateContent();
        u124.caption.Text = u150.hasLookupError and "Retry" or (u150.busy and ((u150.activeModal == "pick" or u142.field.Text ~= "") and "Checking FireflyID..." or "Connecting...") or "Start Game");
        u142.confirmBtn.caption.Text = u150.busy and "Checking FireflyID..." or "Confirm & Start Game";
    end;

    local function updateNewYearClock() -- Line: 1054
        -- upvalues: u138 (ref), u137 (ref), WinterSeason (ref)
        local os_time_ret = os.time();

        if u138 and os_time_ret ~= u137 then
            u137 = os_time_ret;
            local v172 = WinterSeason.NewYearText(os_time_ret);
            u138.Text = (not v172 or v172 == "") and "WinterFest" or "WinterFest · " .. v172;
        end;
    end;

    local u173 = nil;

    local function closeModal(p174: boolean?, p175: boolean?) -- Line: 1065
        -- upvalues: u150 (copy), u142 (copy), GuiService (ref), Parent (copy), syncControls (copy), UserInputService (ref), root (copy), u116 (copy), GameAudio (ref), DialogMotion (ref)
        if not u150.activeModal then
            return;
        end;

        local activeModal = u150.activeModal;
        u150.activeModal = nil;
        local v176 = u150;
        v176.modalEpoch = v176.modalEpoch + 1;
        local modalEpoch = u150.modalEpoch;
        u142.field:ReleaseFocus();

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u142.shade) then
            GuiService.SelectedObject = nil;
        end;

        local function finishClose() -- Line: 1076
            -- upvalues: modalEpoch (copy), u150 (ref), u142 (ref), Parent (ref), syncControls (ref), UserInputService (ref), GuiService (ref), root (ref), u116 (ref)
            if modalEpoch ~= u150.modalEpoch then
                return;
            end;

            u142.shade.Visible = false;
            u142.pickPanel.Visible = false;
            u142.accountPanel.Visible = false;

            if u150.ownsDialog then
                u150.ownsDialog = false;
                Parent:SetAttribute("DialogOpen", nil);
            end;

            syncControls();

            if u150.menuActive and (UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) then
                local v177;

                if root.Interactable then
                    v177 = root;
                else
                    v177 = u116[1];
                end;

                GuiService.SelectedObject = v177;
            end;
        end;

        local v178;

        if activeModal == "pick" then
            v178 = u142.pickPanel;
        else
            v178 = u142.accountPanel;
        end;

        if not p175 then
            GameAudio.Play("DialogClose");
        end;

        if not p174 then
            DialogMotion.Close(v178, {
                shade = u142.shade
            }, finishClose);

            return;
        end;

        DialogMotion.Stop(v178);
        u142.shade.BackgroundTransparency = 1;
        finishClose();
    end;

    local function openModal(p179: string) -- Line: 1104
        -- upvalues: u150 (copy), closeModal (copy), Parent (copy), DialogMotion (ref), u142 (copy), u173 (ref), refreshHelper (copy), refreshIdentitySurface (copy), syncControls (copy), GameAudio (ref), UserInputService (ref), GuiService (ref)
        if not u150.menuActive or u150.activeModal == p179 then
            return;
        end;

        if u150.activeModal ~= nil then
            closeModal(true, true);
        end;

        if Parent:GetAttribute("DialogOpen") == true then
            return;
        end;

        local v180 = u150;
        v180.modalEpoch = v180.modalEpoch + 1;
        u150.activeModal = p179;
        u150.ownsDialog = true;
        Parent:SetAttribute("DialogOpen", true);
        DialogMotion.Stop(u142.pickPanel);
        DialogMotion.Stop(u142.accountPanel);
        u142.pickPanel.Visible = p179 == "pick";
        u142.accountPanel.Visible = p179 == "account";
        u142.shade.Visible = true;
        u173();
        refreshHelper();
        refreshIdentitySurface();
        syncControls();
        GameAudio.Play("DialogOpen");
        local v181;

        if p179 == "pick" then
            v181 = u142.pickPanel;
        else
            v181 = u142.accountPanel;
        end;

        DialogMotion.Open(v181, {
            shadeAlpha = 0.48,
            shade = u142.shade
        });

        if p179 == "pick" then
            if UserInputService.KeyboardEnabled or UserInputService.TouchEnabled then
                task.defer(function() -- Line: 1129
                    -- upvalues: u150 (ref), u142 (ref)
                    if u150.activeModal == "pick" and u142.field.TextEditable then
                        u142.field:CaptureFocus();
                    end;
                end);

                return;
            end;

            if UserInputService.GamepadEnabled then
                GuiService.SelectedObject = u142.field;
            end;
        elseif UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u142.accountCloseBtn.root;
        end;
    end;

    local function u183(p182: string) -- Line: 1140
        -- upvalues: Frame (copy), u150 (copy), Parent (copy), GameAudio (ref), u141 (copy), u107 (copy)
        if not (Frame.Visible and (u150.activeModal == nil and Parent:GetAttribute("DialogOpen") ~= true)) then
            return;
        end;

        GameAudio.Play("TitleClick");

        if p182 == "Settings" then
            u141.OpenSettings();

            return;
        end;

        u107.onDialog(p182);
    end;

    local function updateFieldBorder() -- Line: 1150
        -- upvalues: u142 (copy), GuiService (ref)
        u142.focusMark.Visible = u142.field:IsFocused() or GuiService.SelectedObject == u142.field;
    end;

    u142.field.Focused:Connect(updateFieldBorder);
    u142.field.FocusLost:Connect(updateFieldBorder);
    u142.field.SelectionGained:Connect(updateFieldBorder);
    u142.field.SelectionLost:Connect(updateFieldBorder);
    u142.field:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1158
        -- upvalues: u142 (copy), u150 (copy), refreshHelper (copy)
        if #u142.field.Text > 20 then
            u142.field.Text = u142.field.Text:sub(1, 20);

            return;
        end;

        if not u150.busy then
            u150.note = nil;
        end;

        refreshHelper();
    end);

    u173 = function() -- Line: 1167
        -- upvalues: u106 (copy), GuiService (ref), u109 (copy), u115 (copy), u108 (copy), WinterSeason (ref), ImageLabel (copy), u144 (copy), CanvasGroup2 (copy), root (copy), u124 (copy), u125 (ref), u128 (copy), u130 (ref), TextLabel (copy), layoutPlateContent (copy), CanvasGroup (copy), TextLabel2 (copy), u138 (ref), u142 (copy), u150 (copy), u143 (copy), applyMotion (copy)
        local AbsoluteSize = u106.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local GuiInset, v184 = GuiService:GetGuiInset();
        local math_max_ret = math.max(44, GuiInset.Y, GuiService.TopbarInset.Height);
        local math_max_ret2 = math.max(10, v184.Y);
        local math_max_ret3 = math.max(0, GuiInset.X);
        local math_max_ret4 = math.max(0, v184.X);
        local math_max_ret5 = math.max(240, AbsoluteSize.X - math_max_ret3 - math_max_ret4);
        local math_max_ret6 = math.max(240, AbsoluteSize.Y - math_max_ret - math_max_ret2);
        local v185 = math_max_ret6 < 420;
        local v186 = math_max_ret5 < 540;
        local v187 = v185 or v186;

        if u109 then
            u109.resize(AbsoluteSize);
        end;

        local v188 = math_max_ret3 + math_max_ret5 * 0.5;
        local v189 = v187 and 48 or 56;
        local v190 = v187 and 26 or 32;
        local v191 = v187 and 12 or 13;
        local v192 = v189 + 24;
        local v193 = v189 + v191 + 10;
        local v194 = v185 and 4 or 10;
        local v195;

        if v186 or math_max_ret5 < AbsoluteSize.Y * 1.65 then
            v195 = math_max_ret6 >= 340;
        else
            v195 = false;
        end;

        local v196;

        if v195 then
            v196 = #u115 * (v192 + v194) - v194;
        else
            v196 = v192;
        end;

        local v197;

        if v195 then
            v197 = v193;
        else
            v197 = #u115 * (v193 + v194) - v194;
        end;

        local v198 = v187 and 8 or 16;
        local v199 = math_max_ret5 - (v195 and 32 or (v196 + v198 + 8) * 2);
        local v200 = v185 and 1 or 2;
        local v201 = not u108 and 0 or v200 * WinterSeason.CAP_RISE;
        local v202 = v185 and 50 or 60;
        local v203 = v185 and 44 or 46;
        local v204 = v185 and 8 or 10;
        local v205 = v185 and 12 or 18;
        local v206 = v201 + v202 + v204 + v203;
        local v207 = not v195 and 0 or (v185 and 10 or 24) + v197;
        local v208 = math_max_ret6 - (v185 and 0 or 32);
        local v209;

        if AbsoluteSize.X < AbsoluteSize.Y then
            v209 = v199;
        else
            v209 = math.max(AbsoluteSize.X * 0.38, AbsoluteSize.Y * 0.66);
        end;

        local v210 = AbsoluteSize.Y * 0.84;
        local math_max_ret7 = math.max(120, (v208 - v206 - v205 - v207) * 3);
        local math_min_ret = math.min(v199, v209, v210, 610, math_max_ret7);
        local math_round_ret = math.round(math_min_ret);
        local math_round_ret2 = math.round(math_round_ret / 3);
        local v211 = math_round_ret2 + v205 + v206 + v207;
        local math_round_ret3 = math.round(math_max_ret + (v208 - v211) * 0.5);
        local math_clamp_ret = math.clamp(math_round_ret * 0.63, 260, 324);
        local math_min_ret2 = math.min(v199 - 8, math_clamp_ret);
        local math_round_ret4 = math.round(math_min_ret2);
        local math_min_ret3 = math.min(math_round_ret4, 280);
        local v212 = v201 + 4;
        ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret2);
        u144[1].base = UDim2.fromOffset(math.round(v188), math_round_ret3 + math.round(math_round_ret2 * 0.5));
        CanvasGroup2.Size = UDim2.fromOffset(math_round_ret4 + 24, v206 + 10);
        u144[3].base = UDim2.fromOffset(math.round(v188), math_round_ret3 + math_round_ret2 + v205 + v206 + 6);
        root.Size = UDim2.fromOffset(math_round_ret4, v202);
        root.Position = UDim2.new(0.5, 0, 0, v212 + math.round(v202 * 0.5));
        u124.caption.TextSize = v187 and 20 or 24;
        u124.caption.Position = UDim2.fromOffset(-1, not u108 and -2 or v200 * 3 - 2);

        if u108 and u125 ~= v200 then
            u125 = v200;
            local v213 = root:FindFirstChild(WinterSeason.CAP_NAME);

            if v213 then
                v213:Destroy();
            end;

            WinterSeason.SnowCap(root, v200, v200 * WinterSeason.CAP_RISE, 2, 5);
        end;

        u128.Size = UDim2.fromOffset(math_min_ret3, v203);
        u128.Position = UDim2.new(0.5, 0, 0, v212 + v202 + v204 + math.round(v203 * 0.5));
        u130 = v187 and 18 or 20;
        TextLabel.TextSize = math_min_ret3 < 256 and 12 or ((v187 or math_min_ret3 < 276) and 13 or 15);
        layoutPlateContent();
        local v214;

        if v195 then
            v214 = v188 + v196 * 0.5;
        else
            v214 = AbsoluteSize.X - math_max_ret4 - v198;
        end;

        local v215;

        if v195 then
            v215 = math_round_ret3 + v211 - v197;
        else
            v215 = math_max_ret + (v208 - v197) * 0.5;
        end;

        CanvasGroup.Size = UDim2.fromOffset(v196 + 8, v197 + 8);
        u144[2].base = UDim2.fromOffset(math.round(v214 + 4), (math.round(v215 - 4)));

        for i, v in ipairs(u115) do
            v.holder.Size = UDim2.fromOffset(v192, v193);
            v.holder.Position = UDim2.fromOffset((not v195 and 0 or (i - 1) * (v192 + v194)) + 4, (v195 and 0 or (i - 1) * (v193 + v194)) + 4);
            v.tile.Size = UDim2.fromOffset(v189, v189);
            v.tile.Position = UDim2.new(0.5, 0, 0, (math.round(v189 * 0.5)));
            v.icon.Size = UDim2.fromOffset(v190, v190);
            v.icon.Position = UDim2.new(0.5, -2, 0.5, -3);
            v.label.TextSize = v191;
            v.label.Size = UDim2.fromOffset(v192, v191 + 6);
            v.label.Position = UDim2.new(0.5, -2, 0, v189 + 3);
        end;

        local v216 = v187 and 12 or 13;
        TextLabel2.TextSize = v216;
        TextLabel2.Position = UDim2.new(0, math_max_ret3 + 16, 1, -math_max_ret2 - 6);
        TextLabel2.Visible = math_max_ret6 >= 300;

        if u138 then
            u138.TextSize = v216;
            u138.Position = UDim2.new(1, -math_max_ret4 - 16, 1, -math_max_ret2 - 6);
            local v217;

            if math_max_ret5 >= 560 then
                v217 = math_max_ret6 >= 300;
            else
                v217 = false;
            end;

            u138.Visible = v217;
        end;

        u142.layout(v188, math.round(math_max_ret + math_max_ret6 * 0.5), math_max_ret5, v185, v187);
        local math_min_ret4 = math.min(445, math_max_ret5 * 0.79, math_max_ret6 * 1.52);
        u150.studioWidth = math.max(1, math_min_ret4);
        u143.logo.Size = UDim2.fromOffset(u150.studioWidth, u150.studioWidth / 2);
        u143.fallback.Size = u143.logo.Size;
        applyMotion();
    end;

    local function setIdentity(p218: table) -- Line: 1278
        -- upvalues: u150 (copy), closeModal (copy), refreshHelper (copy), refreshIdentitySurface (copy), syncControls (copy), u173 (ref), UserInputService (ref), Parent (copy), GuiService (ref), root (copy)
        u150.busy = p218.busy == true;
        u150.registered = p218.name ~= nil;
        u150.currentName = p218.name;

        if u150.registered then
            u150.hasLookupError = false;
            u150.lookupErrorText = nil;
            u150.note = nil;

            if u150.activeModal == "pick" then
                closeModal(true, true);
            end;
        elseif u150.busy then
            u150.note = p218.status;
            u150.hasLookupError = false;
        elseif p218.status and p218.status ~= "" then
            u150.note = p218.status;

            if u150.activeModal == "pick" then
                u150.hasLookupError = false;
                u150.lookupErrorText = nil;
            else
                u150.hasLookupError = true;
                u150.lookupErrorText = p218.status;
            end;
        else
            u150.note = nil;
            u150.hasLookupError = false;
            u150.lookupErrorText = nil;
        end;

        refreshHelper();
        refreshIdentitySurface();
        syncControls();
        u173();

        if u150.menuActive and (u150.activeModal == nil and not (u150.busy or (not UserInputService.GamepadEnabled or (UserInputService.KeyboardEnabled or (Parent:GetAttribute("DialogOpen") == true or GuiService.SelectedObject ~= nil))))) then
            GuiService.SelectedObject = root;
        end;
    end;

    local function showMenu(p219: boolean?) -- Line: 1321
        -- upvalues: ImageLabel (copy), Frame (copy), u150 (copy), Parent (copy), syncControls (copy), u173 (ref), applyMotion (copy), UserInputService (ref), GuiService (ref), u116 (copy), root (copy)
        ImageLabel.Visible = true;
        Frame.Visible = true;
        u150.menuActive = true;
        Parent:SetAttribute("TitleMenuActive", true);
        syncControls();
        u173();
        u150.motionKind = p219 and "in" or nil;
        u150.motionStart = os.clock();
        applyMotion();

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            local v220;

            if u150.busy then
                v220 = u116[1];
            else
                v220 = root;
            end;

            GuiService.SelectedObject = v220;
        end;
    end;

    local function hideMenu() -- Line: 1334
        -- upvalues: closeModal (copy), u150 (copy), Parent (copy), u142 (copy), GuiService (ref), Frame (copy), applyMotion (copy), syncControls (copy)
        closeModal(true, true);
        u150.menuActive = false;
        Parent:SetAttribute("TitleMenuActive", nil);
        u142.field:ReleaseFocus();
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(Frame) then
            GuiService.SelectedObject = nil;
        end;

        Frame.Visible = false;
        u150.motionKind = nil;
        u150.motionStart = os.clock();
        applyMotion();
        syncControls();
    end;

    local function playOutro() -- Line: 1346
        -- upvalues: closeModal (copy), u142 (copy), u150 (copy), syncControls (copy), GameAudio (ref), applyMotion (copy)
        closeModal(true, true);
        u142.field:ReleaseFocus();
        u150.menuActive = false;
        syncControls();
        GameAudio.Play("TitlePlay");
        u150.motionKind = "out";
        u150.motionStart = os.clock();
        applyMotion();
    end;

    local function playSplash(u221: function) -- Line: 1355
        -- upvalues: u143 (copy), u173 (ref), Parent (copy), RunService (ref), u106 (copy), UserInputService (ref), GameAudio (ref), GuiService (ref), Vector2_new_ret2 (ref), u150 (copy), GOLD (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Frame (copy), u113 (copy), u112 (copy), applyMotion (copy), TweenService (ref)
        u143.root.BackgroundTransparency = 0;
        u143.root.Visible = true;
        u143.logo.Visible = true;
        u143.logo.Position = UDim2.fromScale(0.5, 0.5);
        u143.logo.ImageTransparency = 0.995;
        u143.fallback.Visible = false;
        u143.carrier.Visible = false;
        u173();
        task.spawn(function() -- Line: 1366
            -- upvalues: Parent (ref), RunService (ref), u106 (ref), u143 (ref), UserInputService (ref), GameAudio (ref), GuiService (ref), Vector2_new_ret2 (ref), u150 (ref), GOLD (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Frame (ref), u113 (ref), u112 (ref), u173 (ref), applyMotion (ref), u221 (copy), TweenService (ref)
            Parent:SetAttribute("TitleIntroMusic", true);
            local BootScreen = Parent:FindFirstChild("BootScreen");
            local v222 = os.clock() + 15;

            while BootScreen and (BootScreen.Parent and (BootScreen:GetAttribute("Ready") ~= true and os.clock() < v222)) do
                RunService.PreRender:Wait();

                if not u106.Parent then
                    return;
                end;
            end;

            local v223 = os.clock() + 0.12;

            while not u143.logo.IsLoaded and os.clock() < v223 do
                RunService.PreRender:Wait();

                if not u106.Parent then
                    return;
                end;
            end;

            local v224 = nil;

            if BootScreen and BootScreen.Parent then
                local Firefly = BootScreen:FindFirstChild("Firefly");

                if Firefly and Firefly:IsA("GuiObject") then
                    v224 = Firefly.AbsolutePosition + Firefly.AbsoluteSize * 0.5 - u143.root.AbsolutePosition;
                end;

                BootScreen:Destroy();
            end;

            local IsLoaded = u143.logo.IsLoaded;
            u143.logo.Visible = IsLoaded;
            u143.fallback.Visible = not IsLoaded;
            local u225 = false;
            local v227 = UserInputService.InputBegan:Connect(function(p226) -- Line: 1395
                -- upvalues: u225 (ref)
                local UserInputType = p226.UserInputType;
                local KeyCode = p226.KeyCode;

                if UserInputType == Enum.UserInputType.MouseButton1 or (UserInputType == Enum.UserInputType.Touch or (KeyCode == Enum.KeyCode.Space or (KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.ButtonA))) then
                    u225 = true;
                end;
            end);
            local os_clock_ret = os.clock();
            GameAudio.Play("TitleFirstLight");

            while u106.Parent and not u225 do
                local v228 = os.clock() - os_clock_ret;
                local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
                local v229 = u143.root.AbsoluteSize * 0.5;
                local v230 = 1 - (1 - math.clamp((v228 - 0) / 0.48, 0, 1)) ^ 3;
                local math_clamp_ret = math.clamp((v228 - 0) / 0.24, 0, 1);
                u143.logoScale.Scale = ReducedMotionEnabled and 1 or v230 * 0.03 + 0.97;
                u143.logo.Position = UDim2.fromOffset(v229.X, v229.Y);
                u143.fallback.Position = u143.logo.Position;
                u143.logo.ImageTransparency = 1 - math_clamp_ret;
                u143.fallback.TextTransparency = 1 - math_clamp_ret;
                local v231;

                if v224 == nil then
                    v231 = false;
                else
                    v231 = IsLoaded and not ReducedMotionEnabled and v228 < 0.56;
                end;

                u143.carrier.Visible = v231;

                if v224 and u143.carrier.Visible then
                    local v232 = v224:Lerp(v229 + Vector2_new_ret2 * Vector2.new(u150.studioWidth, u150.studioWidth * 0.5), v230);
                    u143.carrier.Position = UDim2.fromOffset(v232.X, v232.Y - math.sin(3.141592653589793 * v230) * 24);
                    u143.carrier.BackgroundColor3 = GOLD:Lerp(Color3_fromRGB_ret2, v230);
                    u143.core.BackgroundColor3 = Color3_fromRGB_ret4:Lerp(Color3_fromRGB_ret2, v230);
                end;

                if (ReducedMotionEnabled and 0.72 or 1.15) <= v228 then
                    break;
                end;

                RunService.PreRender:Wait();
            end;

            v227:Disconnect();

            if not u106.Parent then
                return;
            end;

            u143.carrier.Visible = false;
            Frame.Visible = true;
            u113.Offset = Vector2.new(-1, 0);
            u112.Visible = not u225 and not GuiService.ReducedMotionEnabled;
            u173();
            u150.motionKind = not u225 and "in" or nil;
            u150.motionStart = os.clock();
            applyMotion();
            GameAudio.Play("TitleLogo");
            local os_clock_ret2 = os.clock();
            local v233;

            if u225 or GuiService.ReducedMotionEnabled then
                v233 = 0.18;
            else
                v233 = 0.4;
            end;

            while u106.Parent do
                local v234 = (os.clock() - os_clock_ret2 - 0) / v233;
                local math_clamp_ret = math.clamp(v234, 0, 1);
                u143.logo.ImageTransparency = math.min(1, math_clamp_ret * 2);
                u143.fallback.TextTransparency = u143.logo.ImageTransparency;
                u143.root.BackgroundTransparency = math_clamp_ret * math_clamp_ret;

                if math_clamp_ret >= 1 then
                    break;
                end;

                RunService.PreRender:Wait();
            end;

            if not u106.Parent then
                return;
            end;

            u143.root.Visible = false;
            u221();
            Parent:SetAttribute("TitleIntroMusic", nil);

            if u112.Visible and (u112.IsLoaded and not GuiService.ReducedMotionEnabled) then
                local v235 = TweenService:Create(u113, TweenInfo.new(0.54, Enum.EasingStyle.Linear), {
                    Offset = Vector2.new(1, 0)
                });
                v235.Completed:Once(function() -- Line: 1453
                    -- upvalues: u112 (ref)
                    u112.Visible = false;
                end);
                v235:Play();
            else
                u112.Visible = false;
            end;
        end);
    end;

    local function handleStartPress() -- Line: 1464
        -- upvalues: u150 (copy), root (copy), GameAudio (ref), u107 (copy), openModal (copy)
        if not (u150.menuActive and root.Interactable) then
            return;
        end;

        GameAudio.Play("TitleClick");

        if u150.registered then
            u107.onStart();

            return;
        end;

        if u150.hasLookupError and u107.onRetryIdentity then
            u107.onRetryIdentity();

            return;
        end;

        openModal("pick");
    end;

    local function handleIdentityPlatePress() -- Line: 1476
        -- upvalues: u150 (copy), u128 (copy), GameAudio (ref), openModal (copy), u107 (copy)
        if not (u150.menuActive and u128.Interactable) then
            return;
        end;

        GameAudio.Play("TitleClick");

        if u150.registered then
            openModal("account");

            return;
        end;

        if u150.hasLookupError and u107.onRetryIdentity then
            u107.onRetryIdentity();

            return;
        end;

        openModal("pick");
    end;

    local function submitPickName() -- Line: 1488
        -- upvalues: u150 (copy), u142 (copy), GameAudio (ref), u107 (copy)
        if u150.activeModal ~= "pick" or not u142.confirmBtn.root.Interactable then
            return;
        end;

        GameAudio.Play("TitleClick");
        u107.onStart();
    end;

    root.Activated:Connect(handleStartPress);
    u128.Activated:Connect(handleIdentityPlatePress);
    u142.confirmBtn.root.Activated:Connect(submitPickName);
    u142.field.FocusLost:Connect(function(p236) -- Line: 1497
        -- upvalues: u150 (copy), u142 (copy), GameAudio (ref), u107 (copy)
        if p236 and (u150.activeModal == "pick" and u150.activeModal == "pick") then
            if not u142.confirmBtn.root.Interactable then
                return;
            end;

            GameAudio.Play("TitleClick");
            u107.onStart();
        end;
    end);
    u142.field.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 1500
        -- upvalues: u150 (copy), u142 (copy), GameAudio (ref), u107 (copy)
        if u150.activeModal == "pick" and u150.activeModal == "pick" then
            if not u142.confirmBtn.root.Interactable then
                return;
            end;

            GameAudio.Play("TitleClick");
            u107.onStart();
        end;
    end);
    u142.pickClose.Activated:Connect(function() -- Line: 1504
        -- upvalues: u150 (copy), closeModal (copy)
        if u150.activeModal == "pick" and not u150.busy then
            closeModal(false);
        end;
    end);
    u142.accountCloseX.Activated:Connect(function() -- Line: 1507
        -- upvalues: u150 (copy), closeModal (copy)
        if u150.activeModal == "account" then
            closeModal(false);
        end;
    end);
    u142.accountCloseBtn.root.Activated:Connect(function() -- Line: 1510
        -- upvalues: u150 (copy), closeModal (copy)
        if u150.activeModal == "account" then
            closeModal(false);
        end;
    end);
    u142.accountSettingsBtn.root.Activated:Connect(function() -- Line: 1513
        -- upvalues: u150 (copy), GameAudio (ref), closeModal (copy), u141 (copy)
        if u150.activeModal ~= "account" then
            return;
        end;

        GameAudio.Play("TitleClick");
        closeModal(true, true);
        u141.OpenSettings();
    end);
    u142.shade.InputBegan:Connect(function(p237) -- Line: 1520
        -- upvalues: u150 (copy), u142 (copy), closeModal (copy)
        if not u150.activeModal then
            return;
        end;

        if u150.activeModal == "pick" and u150.busy then
            return;
        end;

        if p237.UserInputType ~= Enum.UserInputType.MouseButton1 and p237.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local v238;

        if u150.activeModal == "pick" then
            v238 = u142.pickPanel;
        else
            v238 = u142.accountPanel;
        end;

        local Vector2_new_ret3 = Vector2.new(p237.Position.X, p237.Position.Y);
        local AbsolutePosition = v238.AbsolutePosition;
        local AbsoluteSize = v238.AbsoluteSize;

        if Vector2_new_ret3.X < AbsolutePosition.X or (Vector2_new_ret3.Y < AbsolutePosition.Y or (Vector2_new_ret3.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret3.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
            closeModal(false);
        end;
    end);

    local function cycleFocus(p239: table, p240: boolean) -- Line: 1534
        -- upvalues: u142 (copy), GuiService (ref)
        if #p239 == 0 then
            return;
        end;

        local v241 = u142.field:IsFocused();
        local v242;

        if v241 then
            v242 = u142.field;
        else
            v242 = GuiService.SelectedObject;
        end;

        local v243 = v242 and (table.find(p239, v242) or 0) or 0;
        local v244;

        if v243 == 0 then
            v244 = p240 and #p239 or 1;
        else
            v244 = (v243 - 1 + (p240 and -1 or 1)) % #p239 + 1;
        end;

        local v245 = p239[v244];

        if v241 then
            u142.field:ReleaseFocus();
        end;

        GuiService.SelectedObject = v245;

        if v245 == u142.field and u142.field.TextEditable then
            u142.field:CaptureFocus();
        end;
    end;

    local u251 = UserInputService.InputBegan:Connect(function(p246, p247) -- Line: 1547
        -- upvalues: u150 (copy), UserInputService (ref), closeModal (copy), u142 (copy), cycleFocus (copy), GuiService (ref), GameAudio (ref), u107 (copy), u141 (copy), Parent (copy), root (copy), u128 (copy), u116 (copy), handleStartPress (copy), handleIdentityPlatePress (copy), u115 (copy), u183 (ref)
        if not u150.menuActive then
            return;
        end;

        local KeyCode = p246.KeyCode;
        local v248 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift);

        if u150.activeModal ~= nil then
            if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
                if u150.activeModal == "account" or not u150.busy then
                    closeModal(false);
                end;

                return;
            end;

            if KeyCode ~= Enum.KeyCode.Tab then
                if not (p247 or (u142.field:IsFocused() or KeyCode ~= Enum.KeyCode.Return and (KeyCode ~= Enum.KeyCode.KeypadEnter and KeyCode ~= Enum.KeyCode.Space))) then
                    local SelectedObject = GuiService.SelectedObject;

                    if SelectedObject == u142.confirmBtn.root then
                        if u150.activeModal == "pick" then
                            if not u142.confirmBtn.root.Interactable then
                                return;
                            end;

                            GameAudio.Play("TitleClick");
                            u107.onStart();

                            return;
                        end;
                    else
                        if SelectedObject == u142.pickClose and not u150.busy then
                            closeModal(false);

                            return;
                        end;

                        if SelectedObject == u142.accountSettingsBtn.root then
                            GameAudio.Play("TitleClick");
                            closeModal(true, true);
                            u141.OpenSettings();

                            return;
                        end;

                        if SelectedObject == u142.accountCloseBtn.root or SelectedObject == u142.accountCloseX then
                            closeModal(false);
                        end;
                    end;
                end;

                return;
            end;

            local v249 = {};

            if u150.activeModal == "pick" then
                if u142.field.Selectable then
                    table.insert(v249, u142.field);
                end;

                if u142.confirmBtn.root.Interactable then
                    table.insert(v249, u142.confirmBtn.root);
                end;

                if u142.pickClose.Interactable then
                    table.insert(v249, u142.pickClose);
                end;
            else
                if u142.accountSettingsBtn.root.Interactable then
                    table.insert(v249, u142.accountSettingsBtn.root);
                end;

                if u142.accountCloseBtn.root.Interactable then
                    table.insert(v249, u142.accountCloseBtn.root);
                end;

                if u142.accountCloseX.Interactable then
                    table.insert(v249, u142.accountCloseX);
                end;
            end;

            cycleFocus(v249, v248);

            return;
        end;

        if Parent:GetAttribute("DialogOpen") == true then
            return;
        end;

        if KeyCode ~= Enum.KeyCode.Tab then
            if not (p247 or KeyCode ~= Enum.KeyCode.Return and (KeyCode ~= Enum.KeyCode.KeypadEnter and KeyCode ~= Enum.KeyCode.Space)) then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject == root and root.Interactable then
                    handleStartPress();

                    return;
                end;

                if SelectedObject == u128 and u128.Interactable then
                    handleIdentityPlatePress();

                    return;
                end;

                if SelectedObject then
                    for _, v in ipairs(u115) do
                        if SelectedObject == v.tile and v.tile.Interactable then
                            u183(v.action);

                            return;
                        end;
                    end;
                end;
            end;

            return;
        end;

        local v250 = {};

        if root.Interactable then
            table.insert(v250, root);
        end;

        if u128.Interactable then
            table.insert(v250, u128);
        end;

        for _, v in ipairs(u116) do
            if v.Interactable then
                table.insert(v250, v);
            end;
        end;

        cycleFocus(v250, v248);
    end);
    local u255 = RunService.PreRender:Connect(function(p252) -- Line: 1621
        -- upvalues: u106 (copy), Frame (copy), u150 (copy), applyMotion (copy), u138 (ref), u137 (ref), WinterSeason (ref), GuiService (ref), u109 (copy), u110 (copy)
        if not (u106.Enabled and Frame.Visible) then
            return;
        end;

        if u150.motionKind and (applyMotion() and u150.motionKind == "in") then
            u150.motionKind = nil;
        end;

        local os_time_ret = os.time();

        if u138 and os_time_ret ~= u137 then
            u137 = os_time_ret;
            local v253 = WinterSeason.NewYearText(os_time_ret);
            u138.Text = (not v253 or v253 == "") and "WinterFest" or "WinterFest · " .. v253;
        end;

        if GuiService.ReducedMotionEnabled then
            return;
        end;

        local v254 = u150;
        v254.elapsed = v254.elapsed + p252;

        if u109 then
            u109.update(u150.elapsed);
        end;

        if u110 then
            u110(u150.elapsed);
        end;
    end);
    local u256 = Parent:GetAttributeChangedSignal("DialogOpen"):Connect(syncControls);
    local u257 = u106:GetPropertyChangedSignal("AbsoluteSize"):Connect(u173);
    local u258 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(u173);
    u106.Destroying:Once(function() -- Line: 1634
        -- upvalues: DialogMotion (ref), u142 (copy), Parent (copy), u251 (copy), u255 (copy), u256 (copy), u257 (copy), u258 (copy), u150 (copy)
        DialogMotion.Stop(u142.pickPanel);
        DialogMotion.Stop(u142.accountPanel);

        if Parent.Parent then
            Parent:SetAttribute("TitleIntroMusic", nil);
        end;

        u251:Disconnect();
        u255:Disconnect();
        u256:Disconnect();
        u257:Disconnect();
        u258:Disconnect();

        if u150.ownsDialog and Parent.Parent then
            Parent:SetAttribute("DialogOpen", nil);
        end;

        if u150.menuActive and Parent.Parent then
            Parent:SetAttribute("TitleMenuActive", nil);
        end;
    end);

    if u109 then
        u109.update(0);
    end;

    if u110 then
        u110(0);
    end;

    local os_time_ret = os.time();

    if u138 and os_time_ret ~= u137 then
        u137 = os_time_ret;
        local v259 = WinterSeason.NewYearText(os_time_ret);
        u138.Text = (not v259 or v259 == "") and "WinterFest" or "WinterFest · " .. v259;
    end;

    setIdentity({
        busy = true,
        status = "Looking up your FireflyID..."
    });
    task.spawn(function() -- Line: 1652
        -- upvalues: u143 (copy), ImageLabel (copy), u112 (copy), StarlightChrome (ref), ContentProvider (ref)
        local u260 = { u143.logo.Image, ImageLabel.Image, u112.Image };

        for _, v in ipairs(StarlightChrome.PreloadList()) do
            table.insert(u260, v);
        end;

        pcall(function() -- Line: 1657
            -- upvalues: ContentProvider (ref), u260 (copy)
            ContentProvider:PreloadAsync(u260);
        end);
    end);

    return {
        playSplash = playSplash,
        showMenu = showMenu,
        hideMenu = hideMenu,
        playOutro = playOutro,
        setIdentity = setIdentity,

        getName = function() -- Line: 1666, Name: getName
            -- upvalues: u142 (copy)
            return u142.field.Text;
        end,

        runSetup = u141.RunSetup
    };
end;

return v1;