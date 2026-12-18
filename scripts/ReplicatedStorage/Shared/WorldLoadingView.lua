-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local GameAudio = require(script.Parent.GameAudio);
local GameConsole = require(script.Parent.GameConsole);
local GameVersion = require(script.Parent.GameVersion);
local StarlightChrome = require(script.Parent.StarlightChrome);
local WinterSeason = require(script.Parent.WinterSeason);
local WorldNames = require(script.Parent.WorldNames);
local WorldSelectorView = require(script.Parent.WorldSelectorView);
local u1 = {};
local u2 = { "...", "..", ".", ".." };
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Color3_fromRGB_ret = Color3.fromRGB(6, 22, 32);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(188, 230, 246);
local Color3_fromRGB_ret4 = Color3.fromRGB(216, 241, 250);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 232, 132);
local Color3_fromRGB_ret6 = Color3.fromRGB(242, 250, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(184, 222, 238);
local Color3_fromRGB_ret8 = Color3.fromRGB(48, 76, 92);
local Color3_fromRGB_ret9 = Color3.fromRGB(16, 178, 96);
local Color3_fromRGB_ret10 = Color3.fromRGB(190, 255, 220);
local Color3_fromRGB_ret11 = Color3.fromRGB(18, 76, 99);
local Color3_fromRGB_ret12 = Color3.fromRGB(20, 82, 108);
local Color3_fromRGB_ret13 = Color3.fromRGB(186, 214, 226);
local Color3_fromRGB_ret14 = Color3.fromRGB(0, 0, 0);
local Rect_new_ret = Rect.new(9, 9, 22, 22);

local function makeShadowedText(p3: userdata, p4: string, p5, p6: userdata, p7: number, p8: number?) -- Line: 120
    -- upvalues: WorldSelectorView (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p4;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p6;
    TextLabel.RichText = true;
    TextLabel.Text = "";
    TextLabel.TextColor3 = p5;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p7;
    TextLabel.Parent = p3;
    WorldSelectorView.shadowText(TextLabel, p8);

    return TextLabel;
end;

local function suppressWinterCap(p9: userdata) -- Line: 145
    -- upvalues: WinterSeason (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = WinterSeason.CAP_NAME;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new();
    Frame.Visible = false;
    Frame.Parent = p9;
end;

local function makeChunkyBar(p10: userdata, p11: number) -- Line: 156
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret14 (copy), Rect_new_ret (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ProgressBar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p11;
    Frame.Parent = p10;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TrackShadow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = Color3_fromRGB_ret14;
    ImageLabel.ImageTransparency = 0.34;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.SliceScale = 0.85;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.Position = UDim2.fromOffset(3, 4);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = p11;
    ImageLabel.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Track";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel2.ImageColor3 = Color3_fromRGB_ret8;
    ImageLabel2.ScaleType = Enum.ScaleType.Slice;
    ImageLabel2.SliceCenter = Rect_new_ret;
    ImageLabel2.SliceScale = 0.85;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.ZIndex = p11 + 1;
    ImageLabel2.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "FillClip";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = true;
    Frame2.Position = UDim2.fromOffset(3, 3);
    Frame2.Size = UDim2.new(0, 0, 1, -8);
    Frame2.ZIndex = p11 + 2;
    Frame2.Parent = ImageLabel2;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Fill";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.BorderSizePixel = 0;
    ImageLabel3.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel3.ImageColor3 = Color3_fromRGB_ret9;
    ImageLabel3.ScaleType = Enum.ScaleType.Slice;
    ImageLabel3.SliceCenter = Rect_new_ret;
    ImageLabel3.SliceScale = 0.7;
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel3.Size = UDim2.fromScale(1, 1);
    ImageLabel3.ZIndex = p11 + 2;
    ImageLabel3.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Sheen";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret10;
    Frame3.BackgroundTransparency = 0.68;
    Frame3.BorderSizePixel = 0;
    Frame3.Position = UDim2.fromOffset(4, 2);
    Frame3.Size = UDim2.new(1, -10, 0, 3);
    Frame3.ZIndex = p11 + 3;
    Frame3.Parent = ImageLabel3;

    return {
        root = Frame,
        trackShadow = ImageLabel,
        track = ImageLabel2,
        clip = Frame2,
        fill = ImageLabel3,
        sheen = Frame3
    };
end;

local function makeShadowedCrest(p12: userdata, p13: number, p14: number) -- Line: 238
    -- upvalues: StarlightChrome (copy), Color3_fromRGB_ret14 (copy)
    local v15 = StarlightChrome.Crest(p12, "CrestShadow", p13, p14);
    v15.ImageColor3 = Color3_fromRGB_ret14;
    v15.ImageTransparency = 0.34;

    return v15, StarlightChrome.Crest(p12, "Crest", p13, p14 + 1);
end;

local function applyTip(p16: table, p17: boolean, p18: number?) -- Line: 247
    -- upvalues: StarlightChrome (copy), GameAudio (copy)
    local full = p16.full;

    if not full then
        return;
    end;

    local TIPS = StarlightChrome.TIPS;
    local v19, v20;

    if typeof(p18) == "number" and (p18 >= 1 and p18 <= #TIPS) then
        v19 = math.floor(p18);
        v20 = TIPS[v19];
    else
        v19, v20 = StarlightChrome.RandomTip(p16.tipIndex);
    end;

    p16.tipIndex = v19;
    local v21 = v20.tag == "" and "" or string.upper(v20.tag) .. "  ·  ";
    full.tipTitle.Text = v21 .. v20.title;
    full.tipBody.Text = v20.body;

    if p17 then
        GameAudio.Play("Hover");
    end;
end;

local function paintProgress(p22: table) -- Line: 268
    -- upvalues: Color3_fromRGB_ret13 (copy)
    local math_clamp_ret = math.clamp(p22.shown, 0, 1);
    local v23;

    if p22.full then
        v23 = p22.full.bar;
    elseif p22.overlay then
        v23 = p22.overlay.bar;
    else
        v23 = nil;
    end;

    if v23 then
        local math_max_ret = math.max(0, v23.root.Size.X.Offset - 8);
        local v24;

        if math_clamp_ret <= 0.005 then
            v24 = 0;
        else
            local math_round_ret = math.round(math_max_ret * math_clamp_ret);
            v24 = math.max(14, math_round_ret);
        end;

        local math_min_ret = math.min(math_max_ret, v24);
        v23.clip.Size = UDim2.new(0, math_min_ret, 1, -8);
        v23.fill.Size = UDim2.new(0, math.max(math_min_ret, 20), 1, 2);
        v23.clip.Visible = math_min_ret > 0;
    end;

    if p22.stageLabel.Text ~= p22.stage then
        p22.stageLabel.Text = p22.stage;
    end;

    local string_format_ret = string.format("%d%%", (math.floor(math_clamp_ret * 100 + 0.5)));

    if p22.percent.Text ~= string_format_ret then
        p22.percent.Text = string_format_ret;
    end;

    local v25 = not p22.bar and 0.78 or math_clamp_ret;

    if p22.full then
        p22.full.crest.ImageColor3 = Color3_fromRGB_ret13:Lerp(Color3.new(1, 1, 1), v25 * 0.45 + 0.55);

        return;
    end;

    if p22.overlay then
        p22.overlay.crest.ImageColor3 = Color3_fromRGB_ret13:Lerp(Color3.new(1, 1, 1), v25 * 0.4 + 0.6);
    end;
end;

local function buildFullScreen(p26: userdata) -- Line: 295
    -- upvalues: Color3_fromRGB_ret (copy), AssetImages (copy), WinterSeason (copy), StarlightChrome (copy), Color3_fromRGB_ret14 (copy), makeShadowedText (copy), Color3_fromRGB_ret3 (copy), Font_new_ret (copy), Color3_fromRGB_ret2 (copy), WorldSelectorView (copy), makeChunkyBar (copy), Color3_fromRGB_ret4 (copy), GameConsole (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret7 (copy), GameVersion (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "MenuBackdrop";
    ImageLabel.BackgroundColor3 = Color3_fromRGB_ret;
    ImageLabel.BackgroundTransparency = 0;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get(WinterSeason.IsOn() and "generic_menu_winter.png" or "generic_menu.png");
    ImageLabel.ImageRectSize = Vector2.new(1024, 768);
    ImageLabel.ScaleType = Enum.ScaleType.Crop;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = p26;
    local Frame = Instance.new("Frame");
    Frame.Name = "BackdropVeil";
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 2;
    Frame.Parent = p26;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 22, 32)), ColorSequenceKeypoint.new(0.55, Color3.fromRGB(8, 29, 41)), ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 36, 50)) });
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.55, 0.17), NumberSequenceKeypoint.new(1, 0.13) });
    UIGradient.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "CenterGroup";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.42);
    Frame2.Size = UDim2.fromOffset(640, 260);
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 5;
    Frame2.Parent = p26;
    local v27 = StarlightChrome.Crest(Frame2, "CrestShadow", 76, 5);
    v27.ImageColor3 = Color3_fromRGB_ret14;
    v27.ImageTransparency = 0.34;
    local v28 = StarlightChrome.Crest(Frame2, "Crest", 76, 6);
    local v29 = makeShadowedText(Frame2, "Caption", Color3_fromRGB_ret3, Font_new_ret, 6, 2);
    v29.AnchorPoint = Vector2.new(0.5, 0);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "WorldName";
    TextLabel.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.RichText = true;
    TextLabel.Text = "";
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextScaled = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = Frame2;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 24;
    UITextSizeConstraint.MaxTextSize = 66;
    UITextSizeConstraint.Parent = TextLabel;
    WorldSelectorView.shadowText(TextLabel, 2);
    local v30 = makeChunkyBar(Frame2, 6);
    v30.root.AnchorPoint = Vector2.new(0.5, 0);
    local v31 = makeShadowedText(Frame2, "Stage", Color3_fromRGB_ret4, Font_new_ret, 6, 2);
    v31.TextXAlignment = Enum.TextXAlignment.Left;
    v31.TextTruncate = Enum.TextTruncate.AtEnd;
    local v32 = makeShadowedText(Frame2, "Percent", Color3_fromRGB_ret2, Font_new_ret, 6, 2);
    v32.TextXAlignment = Enum.TextXAlignment.Right;
    local v33 = GameConsole.Box("ImageLabel", p26, "TipPanel", Color3_fromRGB_ret11, 0.1);
    v33.AnchorPoint = Vector2.new(0.5, 1);
    v33.ZIndex = 6;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = WinterSeason.CAP_NAME;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2.new();
    Frame3.Visible = false;
    Frame3.Parent = v33;
    local ChatFill = v33:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 6;
    end;

    local v34 = WorldSelectorView.dropShadow(v33, 4, 5, 7, 0.26);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TipBlock";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Active = true;
    TextButton.Selectable = true;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 7;
    TextButton.Parent = v33;
    local v35 = makeShadowedText(TextButton, "TipTitle", Color3_fromRGB_ret5, Font_new_ret, 8, 2);
    local v36 = makeShadowedText(TextButton, "TipBody", Color3_fromRGB_ret6, Font_new_ret2, 8, 1);
    v36.TextWrapped = true;
    v36.TextYAlignment = Enum.TextYAlignment.Top;
    local v37 = makeShadowedText(p26, "Version", Color3_fromRGB_ret7, Font_new_ret2, 6, 1);
    v37.AnchorPoint = Vector2.new(1, 1);
    v37.TextXAlignment = Enum.TextXAlignment.Right;
    v37.TextYAlignment = Enum.TextYAlignment.Bottom;
    v37.Text = GameVersion.LABEL;

    return v29, TextLabel, UITextSizeConstraint, v31, v32, {
        bgImage = ImageLabel,
        centerGroup = Frame2,
        crestShadow = v27,
        crest = v28,
        bar = v30,
        tipShadow = v34,
        tipPanel = v33,
        tipButton = TextButton,
        tipTitle = v35,
        tipBody = v36,
        versionLbl = v37
    };
end;

local function buildCompactOverlay(p38: userdata) -- Line: 428
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret12 (copy), WinterSeason (copy), WorldSelectorView (copy), StarlightChrome (copy), Color3_fromRGB_ret14 (copy), makeShadowedText (copy), Color3_fromRGB_ret3 (copy), Font_new_ret (copy), Color3_fromRGB_ret2 (copy), makeChunkyBar (copy), Color3_fromRGB_ret4 (copy)
    local v39 = GameConsole.Box("ImageLabel", p38, "Panel", Color3_fromRGB_ret12, 0.08);
    v39.ZIndex = 11;
    local Frame = Instance.new("Frame");
    Frame.Name = WinterSeason.CAP_NAME;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new();
    Frame.Visible = false;
    Frame.Parent = v39;
    local ChatFill = v39:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 11;
    end;

    local v40 = WorldSelectorView.dropShadow(v39, 4, 5, 7, 0.3);
    local v41 = StarlightChrome.Crest(v39, "CrestShadow", 36, 12);
    v41.ImageColor3 = Color3_fromRGB_ret14;
    v41.ImageTransparency = 0.34;
    local v42 = StarlightChrome.Crest(v39, "Crest", 36, 13);
    local v43 = makeShadowedText(v39, "Caption", Color3_fromRGB_ret3, Font_new_ret, 13, 1);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "WorldName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.RichText = true;
    TextLabel.Text = "";
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextScaled = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 13;
    TextLabel.Parent = v39;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 18;
    UITextSizeConstraint.MaxTextSize = 36;
    UITextSizeConstraint.Parent = TextLabel;
    WorldSelectorView.shadowText(TextLabel, 2);
    local v44 = makeChunkyBar(v39, 13);
    local v45 = makeShadowedText(v39, "Stage", Color3_fromRGB_ret4, Font_new_ret, 13, 1);
    v45.TextXAlignment = Enum.TextXAlignment.Left;
    v45.TextTruncate = Enum.TextTruncate.AtEnd;
    local v46 = makeShadowedText(v39, "Percent", Color3_fromRGB_ret2, Font_new_ret, 13, 1);
    v46.TextXAlignment = Enum.TextXAlignment.Right;

    return v43, TextLabel, UITextSizeConstraint, v45, v46, {
        panelShadow = v40,
        panel = v39,
        crestShadow = v41,
        crest = v42,
        bar = v44
    };
end;

function u1.new(p47: userdata, p48: boolean?) -- Line: 479
    -- upvalues: Color3_fromRGB_ret (copy), buildCompactOverlay (copy), buildFullScreen (copy), StarlightChrome (copy), GameAudio (copy), UserInputService (copy)
    local v49 = p48 == true;
    local Frame = Instance.new("Frame");
    Frame.Name = "WorldLoadingScreen";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BackgroundTransparency = v49 and 1 or 0;
    Frame.BorderSizePixel = 0;
    Frame.Active = not v49;
    Frame.ZIndex = 10;
    Frame.Visible = false;
    Frame.Parent = p47;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Backdrop";
    ImageLabel.BackgroundColor3 = Color3_fromRGB_ret;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "";
    ImageLabel.ImageTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 10;
    ImageLabel.Visible = false;
    ImageLabel.Parent = Frame;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "LoadingBox";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.ZIndex = 11;
    CanvasGroup.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "MotionScale";
    UIScale.Scale = 1;
    UIScale.Parent = CanvasGroup;
    local v50 = nil;
    local v51 = nil;
    local v52, v53, v54, v55, v56;

    if v49 then
        v52, v53, v54, v55, v56, v51 = buildCompactOverlay(CanvasGroup);
    else
        v52, v53, v54, v55, v56, v50 = buildFullScreen(CanvasGroup);
    end;

    local u57 = {
        stage = "",
        shown = 0,
        target = 0,
        dotted = nil,
        bar = true,
        fade = nil,
        scaleTween = nil,
        tipIndex = nil,
        playerName = nil,
        root = Frame,
        backdrop = ImageLabel,
        card = CanvasGroup,
        cardScale = UIScale,
        caption = v52,
        title = v53,
        titleLimit = v54,
        compact = v49,
        full = v50,
        overlay = v51,
        stageLabel = v55,
        percent = v56,
        started = os.clock(),
        size = Vector2.zero
    };

    if v50 then
        local full = u57.full;

        if full then
            local _ = StarlightChrome.TIPS;
            local v58, v59 = StarlightChrome.RandomTip(u57.tipIndex);
            u57.tipIndex = v58;
            local v60 = v59.tag == "" and "" or string.upper(v59.tag) .. "  ·  ";
            full.tipTitle.Text = v60 .. v59.title;
            full.tipBody.Text = v59.body;
        end;

        v50.tipButton.Activated:Connect(function() -- Line: 563
            -- upvalues: u57 (copy), StarlightChrome (ref), GameAudio (ref)
            if u57.root.Visible and not u57.compact then
                local v61 = u57;
                local full2 = v61.full;

                if not full2 then
                    return;
                end;

                local _ = StarlightChrome.TIPS;
                local v62, v63 = StarlightChrome.RandomTip(v61.tipIndex);
                v61.tipIndex = v62;
                local v64 = v63.tag == "" and "" or string.upper(v63.tag) .. "  ·  ";
                full2.tipTitle.Text = v64 .. v63.title;
                full2.tipBody.Text = v63.body;
                GameAudio.Play("Hover");
            end;
        end);
        local u72 = UserInputService.InputBegan:Connect(function(p65, p66) -- Line: 568
            -- upvalues: u57 (copy), StarlightChrome (ref), GameAudio (ref)
            if p66 or p65.KeyCode ~= Enum.KeyCode.Space then
                return;
            end;

            if u57.compact or (not u57.root.Visible or u57.card.GroupTransparency >= 0.99) then
                return;
            end;

            local v67 = u57.root:FindFirstAncestorOfClass("ScreenGui");

            if v67 and not v67.Enabled then
                return;
            end;

            local v68 = u57;
            local full2 = v68.full;

            if not full2 then
                return;
            end;

            local _ = StarlightChrome.TIPS;
            local v69, v70 = StarlightChrome.RandomTip(v68.tipIndex);
            v68.tipIndex = v69;
            local v71 = v70.tag == "" and "" or string.upper(v70.tag) .. "  ·  ";
            full2.tipTitle.Text = v71 .. v70.title;
            full2.tipBody.Text = v70.body;
            GameAudio.Play("Hover");
        end);
        Frame.Destroying:Once(function() -- Line: 575
            -- upvalues: u72 (copy)
            u72:Disconnect();
        end);
    end;

    return u57;
end;

local function layoutFullScreen(p73: table, p74) -- Line: 583
    -- upvalues: GuiService (copy), paintProgress (copy), WorldSelectorView (copy)
    local full = p73.full;

    if not full then
        return;
    end;

    local X = p74.X;
    local Y = p74.Y;

    if X < 1 or Y < 1 then
        return;
    end;

    p73.card.Size = UDim2.fromScale(1, 1);
    local Y2 = GuiService:GetGuiInset().Y;
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
    local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local math_max_ret = math.max(0, InsetArea.Max.Y - InsetArea2.Max.Y);
    local math_max_ret2 = math.max(0, InsetArea2.Min.X - InsetArea.Min.X);
    local math_max_ret3 = math.max(0, InsetArea.Max.X - InsetArea2.Max.X);
    local math_max_ret4 = math.max(260, X - math_max_ret2 - math_max_ret3);
    local v75 = Y < 460;
    local v76 = math_max_ret4 < 620;
    local v77 = math_max_ret + (v75 and 12 or (v76 and 20 or 26));
    local v78;

    if v76 then
        v78 = math_max_ret4 - 24;
    elseif v75 then
        v78 = math.min(680, math_max_ret4 - 40);
    else
        local math_round_ret = math.round(math_max_ret4 * 0.72);
        v78 = math.min(820, math_round_ret);
    end;

    local v79 = (v75 or v76) and 18 or 26;
    local v80 = v75 and 10 or (v76 and 14 or 16);
    local v81;

    if v75 then
        v81 = 16;
    elseif v76 then
        v81 = 18;
    else
        local math_round_ret = math.round(Y * 0.03);
        v81 = math.clamp(math_round_ret, 20, 25);
    end;

    local v82;

    if v75 then
        v82 = 14;
    elseif v76 then
        v82 = 16;
    else
        local math_round_ret = math.round(Y * 0.026);
        v82 = math.clamp(math_round_ret, 17, 22);
    end;

    local math_round_ret = math.round(v81 * 1.25);
    local v83;

    if v75 then
        v83 = math.round(v82 * 2.3);
    elseif v76 then
        v83 = math.round(v82 * 3.4);
    else
        v83 = math.round(v82 * 2.5);
    end;

    local v84 = v75 and 4 or 6;
    local math_max_ret5 = math.max(180, v78 - 18 - v79 * 2);
    local v85 = v80 * 2 + 18 + math_round_ret + v84 + v83;
    local math_round_ret2 = math.round((math_max_ret2 - math_max_ret3) * 0.5);
    full.tipPanel.AnchorPoint = Vector2.new(0.5, 1);
    full.tipPanel.Position = UDim2.new(0.5, math_round_ret2, 1, -v77);
    full.tipPanel.Size = UDim2.fromOffset(v78, v85);
    full.tipTitle.TextSize = v81;
    full.tipTitle.Position = UDim2.fromOffset(v79 + 8, v80 + 8);
    full.tipTitle.Size = UDim2.fromOffset(math_max_ret5, math_round_ret);
    full.tipBody.TextSize = v82;
    full.tipBody.Position = UDim2.fromOffset(v79 + 8, v80 + 8 + math_round_ret + v84);
    full.tipBody.Size = UDim2.fromOffset(math_max_ret5, v83);
    local v86 = (v75 or v76) and 12 or 14;
    full.versionLbl.AnchorPoint = Vector2.new(1, 1);
    full.versionLbl.TextSize = v86;
    full.versionLbl.Position = UDim2.new(1, -(math_max_ret3 + 14), 1, -(math_max_ret + (v75 and 8 or 14)));
    full.versionLbl.Size = UDim2.fromOffset(90, v86 + 6);
    local v87;

    if v75 then
        v87 = math.max(14, Y2 * 0.4);
    else
        v87 = math.max(36, Y2 + 12);
    end;

    local math_max_ret6 = math.max(140, Y - v77 - v85 - v87 - (v75 and 10 or 20));
    local v88;

    if v75 then
        v88 = 50;
    elseif v76 then
        v88 = 64;
    else
        local math_round_ret3 = math.round(Y * 0.115);
        v88 = math.clamp(math_round_ret3, 68, 94);
    end;

    local v89 = p73.dotted == nil;
    local v90;

    if v75 then
        v90 = 16;
    elseif v76 then
        v90 = 18;
    else
        local math_round_ret3 = math.round(Y * 0.032);
        v90 = math.clamp(math_round_ret3, 20, 26);
    end;

    local math_round_ret3 = math.round(v90 * 1.25);
    local v91;

    if v75 then
        v91 = 34;
    elseif v76 then
        v91 = 42;
    else
        local math_round_ret4 = math.round(Y * 0.088);
        v91 = math.clamp(math_round_ret4, 46, 68);
    end;

    local math_round_ret4 = math.round(v91 * 1.18);
    local v92;

    if v76 then
        v92 = math_max_ret4 - 36;
    elseif v75 then
        local math_round_ret5 = math.round(math_max_ret4 * 0.68);
        v92 = math.min(580, math_round_ret5);
    else
        local math_round_ret5 = math.round(math_max_ret4 * 0.56);
        v92 = math.clamp(math_round_ret5, 440, 820);
    end;

    local v93;

    if v75 then
        v93 = 20;
    elseif v76 then
        v93 = 24;
    else
        local math_round_ret5 = math.round(Y * 0.038);
        v93 = math.clamp(math_round_ret5, 24, 32);
    end;

    local v94;

    if v75 then
        v94 = 15;
    elseif v76 then
        v94 = 17;
    else
        local math_round_ret5 = math.round(Y * 0.03);
        v94 = math.clamp(math_round_ret5, 19, 25);
    end;

    local math_round_ret5 = math.round(v94 * 1.3);
    local v95 = v75 and 8 or 14;
    local v96 = v75 and 2 or 4;
    local v97 = v75 and 12 or 22;
    local v98 = v75 and 6 or 10;
    local v99 = v88 + v95 + (not v89 and 0 or math_round_ret3 + v96) + math_round_ret4 + (not p73.bar and 0 or v97 + v93 + v98 + math_round_ret5);
    local math_max_ret7 = math.max(240, math_max_ret4 - 32);
    local math_min_ret = math.min(920, math_max_ret7);
    local math_max_ret8 = math.max(math_min_ret, v92);
    local math_floor_ret = math.floor((math_max_ret6 - v99) * 0.46);
    local v100 = (v87 + math.max(0, math_floor_ret) + v99 * 0.5) / Y;
    local math_clamp_ret = math.clamp(v100, 0.24, 0.5);
    full.centerGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    full.centerGroup.Position = UDim2.new(0.5, math_round_ret2, math_clamp_ret, 0);
    full.centerGroup.Size = UDim2.fromOffset(math_max_ret8, v99);
    local v101 = 0;
    local v102 = v101 + math.floor(v88 / 2);
    full.crest.Size = UDim2.fromOffset(v88, v88);
    full.crest.Position = UDim2.new(0.5, 0, 0, v102);
    full.crestShadow.Size = UDim2.fromOffset(v88, v88);
    full.crestShadow.Position = UDim2.new(0.5, 3, 0, v102 + 4);
    local v103 = v101 + (v88 + v95);
    p73.caption.Visible = v89;

    if v89 then
        p73.caption.TextSize = v90;
        p73.caption.Position = UDim2.new(0.5, 0, 0, v103);
        p73.caption.Size = UDim2.fromOffset(math_min_ret, math_round_ret3);
        v103 = v103 + (math_round_ret3 + v96);
    end;

    p73.titleLimit.MaxTextSize = v91;
    p73.title.TextSize = v91;
    p73.title.Position = UDim2.new(0.5, 0, 0, v103);
    p73.title.Size = UDim2.fromOffset(math_min_ret, math_round_ret4);
    local v104 = v103 + math_round_ret4;
    full.bar.root.Visible = p73.bar;
    p73.stageLabel.Visible = p73.bar;
    p73.percent.Visible = p73.bar;

    if p73.bar then
        local v105 = v104 + v97;
        local math_floor_ret2 = math.floor((math_max_ret8 - v92) / 2);
        full.bar.root.Position = UDim2.new(0.5, 0, 0, v105);
        full.bar.root.Size = UDim2.fromOffset(v92, v93);
        local v106 = v105 + (v93 + v98);
        local math_round_ret6 = math.round(v94 * 3.8);
        p73.stageLabel.TextSize = v94;
        p73.stageLabel.Position = UDim2.fromOffset(math_floor_ret2 + 2, v106);
        p73.stageLabel.Size = UDim2.fromOffset(math.max(80, v92 - math_round_ret6 - 10), math_round_ret5);
        p73.percent.TextSize = v94;
        p73.percent.Position = UDim2.fromOffset(math_floor_ret2 + v92 - math_round_ret6 - 2, v106);
        p73.percent.Size = UDim2.fromOffset(math_round_ret6, math_round_ret5);
    end;

    paintProgress(p73);
    WorldSelectorView.flushShadows(p73.root);
end;

local function layoutCompactOverlay(p107: table, p108) -- Line: 724
    -- upvalues: paintProgress (copy), WorldSelectorView (copy)
    local overlay = p107.overlay;

    if not overlay then
        return;
    end;

    if p108.X < 1 or p108.Y < 1 then
        return;
    end;

    local v109 = p108.X < 640 and true or p108.Y < 460;
    local math_max_ret = math.max(260, p108.X - 32);
    local math_min_ret = math.min(v109 and 340 or 460, math_max_ret);
    local v110 = v109 and 18 or 24;
    local v111 = v109 and 16 or 22;
    local v112 = math_min_ret - 17 - v110 * 2;
    local v113 = v110 + 7;
    local v114 = v111 + 8;
    local v115 = v109 and 36 or 46;
    local math_floor_ret = math.floor(math_min_ret / 2);
    local v116 = v114 + math.floor(v115 / 2);
    overlay.crest.Size = UDim2.fromOffset(v115, v115);
    overlay.crest.Position = UDim2.fromOffset(math_floor_ret, v116);
    overlay.crestShadow.Size = UDim2.fromOffset(v115, v115);
    overlay.crestShadow.Position = UDim2.fromOffset(math_floor_ret + 2, v116 + 3);
    local v117 = v114 + (v115 + 10);
    local v118 = p107.dotted == nil;
    local v119 = v109 and 14 or 17;
    p107.caption.Visible = v118;

    if v118 then
        local math_round_ret = math.round(v119 * 1.25);
        p107.caption.TextSize = v119;
        p107.caption.Position = UDim2.fromOffset(v113, v117);
        p107.caption.Size = UDim2.fromOffset(v112, math_round_ret);
        v117 = v117 + (math_round_ret + 3);
    end;

    local v120 = v109 and 28 or 36;
    local math_round_ret = math.round(v120 * 1.18);
    p107.titleLimit.MaxTextSize = v120;
    p107.title.TextSize = v120;
    p107.title.Position = UDim2.fromOffset(v113, v117);
    p107.title.Size = UDim2.fromOffset(v112, math_round_ret);
    local v121 = v117 + math_round_ret;
    overlay.bar.root.Visible = p107.bar;
    p107.stageLabel.Visible = p107.bar;
    p107.percent.Visible = p107.bar;

    if p107.bar then
        local v122 = v121 + 14;
        local v123 = v109 and 16 or 20;
        overlay.bar.root.Position = UDim2.fromOffset(v113, v122);
        overlay.bar.root.Size = UDim2.fromOffset(v112, v123);
        local v124 = v122 + (v123 + 8);
        local v125 = v109 and 14 or 16;
        local math_round_ret2 = math.round(v125 * 1.3);
        local math_round_ret3 = math.round(v125 * 3.6);
        p107.stageLabel.TextSize = v125;
        p107.stageLabel.Position = UDim2.fromOffset(v113 + 2, v124);
        p107.stageLabel.Size = UDim2.fromOffset(math.max(60, v112 - math_round_ret3 - 8), math_round_ret2);
        p107.percent.TextSize = v125;
        p107.percent.Position = UDim2.fromOffset(v113 + v112 - math_round_ret3 - 2, v124);
        p107.percent.Size = UDim2.fromOffset(math_round_ret3, math_round_ret2);
        v121 = v124 + math_round_ret2;
    end;

    local v126 = v121 + v111 + 10;
    overlay.panel.Position = UDim2.fromOffset(0, 0);
    overlay.panel.Size = UDim2.fromOffset(math_min_ret, v126);
    p107.card.Size = UDim2.fromOffset(math_min_ret, v126);
    paintProgress(p107);
    WorldSelectorView.flushShadows(p107.root);
end;

function u1.flush(p127: table) -- Line: 795
    -- upvalues: WorldSelectorView (copy)
    WorldSelectorView.flushShadows(p127.root);
end;

function u1.layout(p128: table, p129) -- Line: 799
    -- upvalues: layoutCompactOverlay (copy), layoutFullScreen (copy)
    p128.size = p129;

    if p128.compact then
        layoutCompactOverlay(p128, p129);

        return;
    end;

    layoutFullScreen(p128, p129);
end;

function u1.setPlayerName(p130: table, p131: string?) -- Line: 808
    if typeof(p131) == "string" and p131 ~= "" then
        p130.playerName = p131;

        return;
    end;

    p130.playerName = nil;
end;

function u1.begin(p132: table, p133: string?, p134: string, p135: boolean) -- Line: 816
    -- upvalues: WorldNames (copy), AssetImages (copy), WinterSeason (copy), StarlightChrome (copy), u1 (copy), paintProgress (copy)
    p132.started = os.clock();
    p132.shown = 0;
    p132.target = 0;
    p132.bar = p135;
    p132.stage = "";
    p132.caption.Text = p134;
    local v136;

    if p133 then
        v136 = nil;
    else
        v136 = p134;
    end;

    p132.dotted = v136;
    local title = p132.title;

    if p133 then
        p134 = WorldNames.Display(p133);
    end;

    title.Text = p134;

    if p132.full then
        p132.full.bgImage.Image = AssetImages.Get(WinterSeason.IsOn() and "generic_menu_winter.png" or "generic_menu.png");
        local full = p132.full;

        if full then
            local _ = StarlightChrome.TIPS;
            local v137, v138 = StarlightChrome.RandomTip(p132.tipIndex);
            p132.tipIndex = v137;
            local v139 = v138.tag == "" and "" or string.upper(v138.tag) .. "  ·  ";
            full.tipTitle.Text = v139 .. v138.title;
            full.tipBody.Text = v138.body;
        end;
    end;

    u1.layout(p132, p132.size);
    paintProgress(p132);
end;

function u1.name(p140: table, p141: string) -- Line: 832
    -- upvalues: WorldNames (copy), u1 (copy)
    local v142 = WorldNames.Display(p141);

    if p140.dotted == nil and p140.title.Text == v142 then
        return;
    end;

    p140.dotted = nil;
    p140.title.Text = v142;
    u1.layout(p140, p140.size);
end;

function u1.report(p143: table, p144: number, p145: string) -- Line: 840
    local target = p143.target;
    local math_clamp_ret = math.clamp(p144, 0, 1);
    p143.target = math.max(target, math_clamp_ret);
    p143.stage = p145;
end;

function u1.caughtUp(p146: table, p147: number) -- Line: 845
    return p146.shown >= p147 - 0.005;
end;

function u1.step(p148: table, p149: number) -- Line: 849
    -- upvalues: u2 (copy), GuiService (copy), paintProgress (copy)
    local os_clock_ret = os.clock();
    local dotted = p148.dotted;

    if dotted then
        local v150 = u2[math.floor((os_clock_ret - p148.started) / 0.18) % #u2 + 1];
        local v151 = dotted .. v150;

        if #v150 < 3 then
            v151 = v151 .. "<font transparency=\"1\">" .. string.rep(".", 3 - #v150) .. "</font>";
        end;

        if p148.title.Text ~= v151 then
            p148.title.Text = v151;
        end;
    end;

    if p148.bar then
        local v152 = p148.target >= 1 and 16 or 7;
        local v153;

        if GuiService.ReducedMotionEnabled then
            v153 = p148.target;
        else
            v153 = p148.shown + (p148.target - p148.shown) * (1 - math.exp(-v152 * p149));
        end;

        p148.shown = v153;

        if p148.target - p148.shown < 0.002 then
            p148.shown = p148.target;
        end;

        paintProgress(p148);
    end;
end;

function u1.setTip(p154: table, p155: number?) -- Line: 873
    -- upvalues: applyTip (copy), WorldSelectorView (copy)
    if p154.full then
        applyTip(p154, false, p155);
        WorldSelectorView.flushShadows(p154.root);
    end;
end;

function u1.setCaption(p156: table, p157: string) -- Line: 880
    -- upvalues: WorldSelectorView (copy)
    p156.caption.Text = p157;

    if p156.dotted ~= nil then
        p156.dotted = p157;
    end;

    WorldSelectorView.flushShadows(p156.root);
end;

function u1.setProgressImmediate(p158: table, p159: number, p160: string) -- Line: 888
    -- upvalues: paintProgress (copy), WorldSelectorView (copy)
    local math_clamp_ret = math.clamp(p159, 0, 1);
    p158.shown = math_clamp_ret;
    p158.target = math_clamp_ret;
    p158.stage = p160;
    paintProgress(p158);
    WorldSelectorView.flushShadows(p158.root);
end;

function u1.snapshot(p161: table) -- Line: 897
    return {
        tipIndex = p161.tipIndex,
        progress = p161.shown,
        stage = p161.stage,
        playerName = p161.playerName
    };
end;

function u1.continueFrom(p162: table, p163: string?, p164: string, p165: table) -- Line: 906
    -- upvalues: WorldNames (copy), u1 (copy), AssetImages (copy), WinterSeason (copy), applyTip (copy), paintProgress (copy)
    p162.started = os.clock();
    local v166 = typeof(p165.progress) ~= "number" and 0.55 or p165.progress;
    local math_clamp_ret = math.clamp(v166, 0, 0.95);
    p162.shown = math_clamp_ret;
    p162.target = math_clamp_ret;
    p162.bar = true;
    p162.stage = (typeof(p165.stage) ~= "string" or p165.stage == "") and "Preparing world..." or p165.stage;
    p162.caption.Text = p164;
    local v167;

    if p163 then
        v167 = nil;
    else
        v167 = p164;
    end;

    p162.dotted = v167;
    local title = p162.title;

    if p163 then
        p164 = WorldNames.Display(p163);
    end;

    title.Text = p164;

    if typeof(p165.playerName) == "string" and p165.playerName ~= "" then
        u1.setPlayerName(p162, p165.playerName);
    end;

    if p162.full then
        p162.full.bgImage.Image = AssetImages.Get(WinterSeason.IsOn() and "generic_menu_winter.png" or "generic_menu.png");
        applyTip(p162, false, p165.tipIndex);
    end;

    u1.layout(p162, p162.size);
    paintProgress(p162);
end;

function u1.fade(p168: table, p169: boolean, p170: number?) -- Line: 927
    -- upvalues: GuiService (copy), TweenService (copy)
    if p168.fade then
        p168.fade:Cancel();
    end;

    if p168.scaleTween then
        p168.scaleTween:Cancel();
    end;

    local v171 = p169 and 0 or 1;

    if p168.card.GroupTransparency == v171 then
        p168.cardScale.Scale = 1;

        return nil;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v172 = ReducedMotionEnabled and 0 or (p170 or (p169 and 0.22 or 0.24));
    local v173;

    if p169 then
        v173 = Enum.EasingStyle.Sine;
    else
        v173 = Enum.EasingStyle.Quad;
    end;

    local v174 = TweenService:Create(p168.card, TweenInfo.new(v172, v173, Enum.EasingDirection.Out), {
        GroupTransparency = v171
    });
    p168.fade = v174;

    if ReducedMotionEnabled or v172 <= 0 then
        p168.cardScale.Scale = 1;
    else
        if p169 and p168.card.GroupTransparency > 0.5 then
            p168.cardScale.Scale = 0.99;
        end;

        local v175 = TweenService:Create(p168.cardScale, TweenInfo.new(v172, v173, Enum.EasingDirection.Out), {
            Scale = p169 and 1 or 1.01
        });
        p168.scaleTween = v175;
        v175:Play();
    end;

    v174:Play();

    return v174;
end;

function u1.set(p176: table, p177: boolean) -- Line: 963
    if p176.fade then
        p176.fade:Cancel();
    end;

    if p176.scaleTween then
        p176.scaleTween:Cancel();
    end;

    p176.fade = nil;
    p176.scaleTween = nil;
    p176.cardScale.Scale = 1;
    p176.card.GroupTransparency = p177 and 0 or 1;
end;

return u1;