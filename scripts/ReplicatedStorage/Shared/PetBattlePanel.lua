-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ClientSettings = require(script_Parent.ClientSettings);
local DialogMotion = require(script_Parent.DialogMotion);
local ElementalReactions = require(script_Parent.ElementalReactions);
local GameConsole = require(script_Parent.GameConsole);
local GameAudio = require(script_Parent.GameAudio);
local ItemTint = require(script_Parent.ItemTint);
local PetBattleArena = require(script_Parent.PetBattleArena);
local PolluxControls = require(script_Parent.PolluxControls);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetBattleGuideModal = require(script_Parent.PetBattleGuideModal);
local PetBattleResult = require(script_Parent.PetBattleResult);
local PetBattleTransition = require(script_Parent.PetBattleTransition);
local PetSprites = require(script_Parent.PetSprites);
local PetUiKit = require(script_Parent.PetUiKit);
local BattleHudSprites = require(script_Parent.BattleHudSprites);
local EnemyBestiary = require(script_Parent.EnemyBestiary);
local v1 = {};
local FONT = InventoryChrome.FONT;
local u2 = AssetImages.Get("flytopian_pets.png");
local UI_SHEET = PetBattleConfig.UI_SHEET;
local UI_RECTS = PetBattleConfig.UI_RECTS;
local u3 = AssetImages.Get("battle_top_icons.png");
local u4 = {
    SPEED_1X = Vector2.new(0, 0),
    SPEED_2X = Vector2.new(32, 0),
    AUTO_OFF = Vector2.new(64, 0),
    AUTO_ON = Vector2.new(96, 0),
    PAUSE = Vector2.new(0, 32),
    TOTAL_DMG = Vector2.new(32, 32),
    AUDIO_ON = Vector2.new(64, 32),
    AUDIO_OFF = Vector2.new(96, 32)
};

local function formatComma(p5: number) -- Line: 56
    local math_floor_ret = math.floor(p5 + 0.5);
    local math_max_ret = math.max(0, math_floor_ret);
    local v6 = tostring(math_max_ret);
    local v7 = 1;

    while v7 ~= 0 do
        v6, v7 = string.gsub(v6, "^(-?%d+)(%d%d%d)", "%1,%2");
    end;

    return v6;
end;

local Color3_fromRGB_ret = Color3.fromRGB(9, 28, 40);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 238, 200);
local Color3_fromRGB_ret3 = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 218, 114);
local Color3_fromRGB_ret5 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret6 = Color3.fromRGB(228, 86, 72);
local Color3_fromRGB_ret7 = Color3.fromRGB(116, 212, 255);
local Danger = InventoryChrome.ButtonColors.Danger;
local Color3_fromRGB_ret8 = Color3.fromRGB(30, 82, 104);
local Color3_fromRGB_ret9 = Color3.fromRGB(44, 112, 138);
local Color3_fromRGB_ret10 = Color3.fromRGB(92, 38, 48);
local Color3_fromRGB_ret11 = Color3.fromRGB(126, 50, 60);
local Color3_fromRGB_ret12 = Color3.fromRGB(255, 214, 110);
local Color3_fromRGB_ret13 = Color3.fromRGB(142, 224, 255);
local Color3_fromRGB_ret14 = Color3.fromRGB(40, 58, 68);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret15 = Color3.fromRGB(54, 224, 174);
local Color3_fromRGB_ret16 = Color3.fromRGB(16, 61, 58);
local Color3_fromRGB_ret17 = Color3.fromRGB(190, 255, 232);
local u8 = {
    Fire = Color3.fromRGB(235, 96, 58),
    Water = Color3.fromRGB(72, 178, 242),
    Earth = Color3.fromRGB(214, 162, 68),
    Air = Color3.fromRGB(88, 206, 142),
    Ice = Color3.fromRGB(118, 224, 255),
    Lightning = Color3.fromRGB(178, 108, 255),
    Nature = Color3.fromRGB(84, 212, 92),
    Quantum = Color3.fromRGB(112, 106, 255)
};
local u9 = {
    Fire = UI_RECTS.EL_FIRE,
    Water = UI_RECTS.EL_WATER,
    Earth = UI_RECTS.EL_EARTH,
    Air = UI_RECTS.EL_AIR
};

local function applyRect(p10: userdata, p11: string, p12: number, p13: number, p14: number, p15: number) -- Line: 107
    p10.Image = p11;
    p10.ImageRectOffset = Vector2.new(p12, p13);
    p10.ImageRectSize = Vector2.new(p14, p15);
    p10.ResampleMode = Enum.ResamplerMode.Pixelated;
end;

local function hoverSound(u16: userdata) -- Line: 115
    -- upvalues: UserInputService (copy), GameAudio (copy)
    u16.MouseEnter:Connect(function() -- Line: 116
        -- upvalues: u16 (copy), UserInputService (ref), GameAudio (ref)
        if u16.Active and UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
            GameAudio.Play("BattleHover");
        end;
    end);
    u16.SelectionGained:Connect(function() -- Line: 121
        -- upvalues: u16 (copy), GameAudio (ref)
        if u16.Active then
            GameAudio.Play("BattleHover");
        end;
    end);
end;

local function fitTextSize(p17: string, p18: number, p19: number, p20: number) -- Line: 128
    local v21 = utf8.len(p17) or #p17;
    local v22 = p18 / math.max(1, v21) / 0.6;
    local math_floor_ret = math.floor(v22);

    return math.clamp(math_floor_ret, p20, p19);
end;

local function fitLabel(p23: userdata, p24: string, p25: number, p26) -- Line: 132
    -- upvalues: FONT (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p24;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextScaled = true;
    TextLabel.TextColor3 = p26;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p25;
    UITextSizeConstraint.MinTextSize = 8;
    UITextSizeConstraint.Parent = TextLabel;
    TextLabel.TextStrokeColor3 = Color3.fromRGB(6, 18, 26);
    TextLabel.TextStrokeTransparency = 0.35;
    TextLabel.Parent = p23;

    return TextLabel;
end;

local function setPetFace(p27: userdata, p28: number, p29: boolean) -- Line: 150
    -- upvalues: PetSprites (copy), u2 (copy), ItemTint (copy), Color3_new_ret (copy), AssetImages (copy)
    local v30 = PetSprites[p28];
    p27.Image = u2;
    p27.ResampleMode = Enum.ResamplerMode.Pixelated;

    if v30 and v30.rainbow then
        ItemTint.TrackRainbow(p27, 2);
    else
        ItemTint.ClearAnim(p27);
        local v31;

        if v30 and v30.tint then
            v31 = v30.tint;
        else
            v31 = Color3_new_ret;
        end;

        p27.ImageColor3 = v31;
    end;

    local v32;

    if v30 then
        v32 = v30.big;
    else
        v32 = v30;
    end;

    if not v32 then
        if not v30 then
            p27.ImageRectOffset = Vector2.new(0, 0);
            p27.ImageRectSize = Vector2.new(32, 32);

            return;
        end;

        if p29 then
            p27.ImageRectOffset = Vector2.new(v30.x + 32, v30.y);
            p27.ImageRectSize = Vector2.new(-32, 32);

            return;
        end;

        p27.ImageRectOffset = Vector2.new(v30.x, v30.y);
        p27.ImageRectSize = Vector2.new(32, 32);

        return;
    end;

    local v33 = v32.cellSize or 64;
    p27.Image = AssetImages.Get(v32.sheet);
    p27.ImageRectOffset = Vector2.new(v32.idle.x + (not p29 and 0 or v33), v32.idle.y);
    local v34;

    if p29 then
        v34 = -v33;
    else
        v34 = v33;
    end;

    p27.ImageRectSize = Vector2.new(v34, v33);
end;

function v1.mount(u35: userdata, u36: userdata, u37: function) -- Line: 183
    -- upvalues: PetBattleArena (copy), PetBattleTransition (copy), PolluxControls (copy), GameConsole (copy), Color3_fromRGB_ret8 (copy), fitLabel (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), u3 (copy), hoverSound (copy), u4 (copy), PetBattleGuideModal (copy), FONT (copy), Color3_new_ret (copy), Secondary (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), PetUiKit (copy), GuiService (copy), TweenService (copy), formatComma (copy), ClientSettings (copy), GameAudio (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret15 (copy), UserInputService (copy), Color3_fromRGB_ret11 (copy), PetBattleConfig (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), BattleHudSprites (copy), Color3_fromRGB_ret13 (copy), u8 (copy), setPetFace (copy), ItemTint (copy), PetBattleResult (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret14 (copy), Disabled (copy), Color3_fromRGB_ret17 (copy), ElementalReactions (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret10 (copy), u9 (copy), UI_RECTS (copy), UI_SHEET (copy), DialogMotion (copy), EnemyBestiary (copy), Danger (copy)
    local u38 = PetBattleArena.new();
    local u39 = false;
    local u40 = PetBattleTransition.new(u35, u36);
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PetBattleHud";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.DisplayOrder = 18;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u35;
    local Frame = Instance.new("Frame");
    Frame.Name = "FloatingHud";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = ScreenGui;
    local u41 = PolluxControls.new(Frame);
    local u42 = GameConsole.Box("ImageLabel", Frame, "TurnHeader", Color3_fromRGB_ret8, 0);
    u42.AnchorPoint = Vector2.new(0.5, 0);
    u42.Position = UDim2.new(0.5, 0, 0, 6);
    u42.Size = UDim2.fromOffset(352, 48);
    local ChatFill = u42:FindFirstChild("ChatFill");
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Face";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Position = UDim2.fromOffset(10, 7);
    ImageLabel.Size = UDim2.fromOffset(30, 30);
    ImageLabel.ZIndex = 2;
    ImageLabel.Parent = u42;
    local u43 = fitLabel(u42, "Main", 16, Color3_fromRGB_ret4);
    u43.Position = UDim2.fromOffset(46, 6);
    u43.Size = UDim2.new(1, -58, 0, 18);
    u43.ZIndex = 2;
    local u44 = fitLabel(u42, "Sub", 11, Color3_fromRGB_ret3);
    u44.Position = UDim2.fromOffset(46, 25);
    u44.Size = UDim2.new(1, -58, 0, 13);
    u44.ZIndex = 2;
    local Color3_fromRGB_ret18 = Color3.fromRGB(12, 34, 46);
    local Color3_fromRGB_ret19 = Color3.fromRGB(22, 54, 66);
    local Color3_fromRGB_ret20 = Color3.fromRGB(72, 120, 142);
    local Color3_fromRGB_ret21 = Color3.fromRGB(248, 194, 62);

    local function makeTopIconBtn(p45: string, p46) -- Line: 238
        -- upvalues: Color3_fromRGB_ret18 (copy), Frame (copy), Color3_fromRGB_ret20 (copy), u3 (ref), hoverSound (ref)
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = p45;
        ImageButton.AnchorPoint = Vector2.new(1, 0);
        ImageButton.Size = UDim2.fromOffset(44, 44);
        ImageButton.BackgroundColor3 = Color3_fromRGB_ret18;
        ImageButton.BackgroundTransparency = 0.2;
        ImageButton.Image = "";
        ImageButton.AutoButtonColor = false;
        ImageButton.BorderSizePixel = 0;
        ImageButton.Selectable = true;
        ImageButton.ZIndex = 10;
        ImageButton.Parent = Frame;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 8);
        UICorner.Parent = ImageButton;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3_fromRGB_ret20;
        UIStroke.Thickness = 1.6;
        UIStroke.Parent = ImageButton;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Icon";
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel2.Size = UDim2.fromOffset(28, 28);
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = u3;
        ImageLabel2.ImageRectOffset = p46;
        ImageLabel2.ImageRectSize = Vector2.new(32, 32);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = 11;
        ImageLabel2.Parent = ImageButton;
        hoverSound(ImageButton);

        return ImageButton, ImageLabel2, UIStroke;
    end;

    local u47, u48, u49 = makeTopIconBtn("PauseButton", u4.PAUSE);
    local u50, u51, u52 = makeTopIconBtn("AutoButton", u4.AUTO_OFF);
    local u53, u54, u55 = makeTopIconBtn("SpeedButton", u4.SPEED_1X);
    u47.Position = UDim2.new(1, -16, 0, 6);
    u50.Position = UDim2.new(1, -68, 0, 6);
    u53.Position = UDim2.new(1, -120, 0, 6);
    local u56 = PetBattleGuideModal.Create(ScreenGui);
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "GuideButton";
    TextButton.Text = "?";
    TextButton.FontFace = FONT;
    TextButton.TextSize = 20;
    TextButton.TextColor3 = Color3_new_ret;
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -172, 0, 6);
    TextButton.Size = UDim2.fromOffset(44, 44);
    TextButton.BackgroundColor3 = Secondary;
    TextButton.BackgroundTransparency = 0;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = true;
    TextButton.ZIndex = 10;
    TextButton.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 8);
    UICorner.Parent = TextButton;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3_fromRGB_ret4;
    UIStroke.Thickness = 1.6;
    UIStroke.Parent = TextButton;
    InventoryChrome.Shadow(TextButton);
    hoverSound(TextButton);
    TextButton.Activated:Connect(function() -- Line: 310
        -- upvalues: u41 (copy), GameConsole (ref), TextButton (copy), u56 (copy)
        u41.Stop();
        GameConsole.Pop(TextButton, 1.1);
        u56.Toggle();
    end);
    local u57 = GameConsole.Box("ImageLabel", Frame, "BloomCorePill", Color3_fromRGB_ret, 0.06);
    u57.AnchorPoint = Vector2.new(0.5, 0);
    u57.Position = UDim2.new(0.5, 0, 0, 58);
    u57.Size = UDim2.fromOffset(312, 26);
    u57.Visible = false;
    u57.ZIndex = 11;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Icon";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Position = UDim2.fromOffset(10, 5);
    ImageLabel2.Size = UDim2.fromOffset(16, 16);
    ImageLabel2.ZIndex = 12;
    PetUiKit.ApplyIcon(ImageLabel2, "Nature");
    ImageLabel2.Parent = u57;
    local u58 = fitLabel(u57, "Label", 11, Color3.fromRGB(116, 255, 186));
    u58.Position = UDim2.fromOffset(30, 0);
    u58.Size = UDim2.new(1, -38, 1, 0);
    u58.ZIndex = 12;
    local Attribute = u36:GetAttribute("PetBattleSpeed");
    local u59 = typeof(Attribute) == "number" and Attribute >= 2 and 2 or 1;
    local u60 = u36:GetAttribute("PetBattleAuto") == true;
    local u61 = 0;
    local u62 = nil;
    u38.SetSpeed(u59);

    local function waitSpeed(p63: number) -- Line: 343
        -- upvalues: u59 (ref)
        task.wait((math.max(0.015, p63 / u59)));
    end;

    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "TotalDamageDisplay";
    CanvasGroup.AnchorPoint = Vector2.new(1, 0);
    CanvasGroup.Position = UDim2.new(1, -16, 0, 58);
    CanvasGroup.Size = UDim2.fromOffset(230, 62);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Visible = false;
    CanvasGroup.ZIndex = 12;
    CanvasGroup.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "HeaderRow";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.new(1, 0, 0, 18);
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.ZIndex = 13;
    Frame2.Parent = CanvasGroup;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 5);
    UIListLayout.Parent = Frame2;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Badge";
    ImageLabel3.LayoutOrder = 1;
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Size = UDim2.fromOffset(15, 15);
    ImageLabel3.Image = u3;
    ImageLabel3.ImageRectOffset = u4.TOTAL_DMG;
    ImageLabel3.ImageRectSize = Vector2.new(32, 32);
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.ZIndex = 14;
    ImageLabel3.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.LayoutOrder = 2;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 16);
    TextLabel.FontFace = FONT;
    TextLabel.TextSize = 11;
    TextLabel.TextColor3 = Color3.fromRGB(244, 232, 192);
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Text = "TOTAL DAMAGE";
    TextLabel.ZIndex = 14;
    TextLabel.Parent = Frame2;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke2.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke2.Color = Color3.fromRGB(8, 22, 32);
    UIStroke2.Thickness = 1.6;
    UIStroke2.Parent = TextLabel;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Amount";
    TextLabel2.AnchorPoint = Vector2.new(1, 0);
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Position = UDim2.new(1, 0, 0, 16);
    TextLabel2.Size = UDim2.new(1, 0, 0, 38);
    TextLabel2.FontFace = FONT;
    TextLabel2.TextSize = 32;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.Text = "0";
    TextLabel2.ZIndex = 14;
    TextLabel2.Parent = CanvasGroup;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 253, 234)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 234, 146)), ColorSequenceKeypoint.new(1, Color3.fromRGB(246, 186, 62)) });
    UIGradient.Parent = TextLabel2;
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
    UIStroke3.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke3.Color = Color3.fromRGB(8, 22, 32);
    UIStroke3.Thickness = 2.6;
    UIStroke3.Parent = TextLabel2;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 1;
    UIScale.Parent = TextLabel2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "GoldFlare";
    Frame3.AnchorPoint = Vector2.new(1, 0);
    Frame3.Position = UDim2.new(1, 0, 0, 54);
    Frame3.Size = UDim2.fromOffset(172, 2);
    Frame3.BackgroundColor3 = Color3.fromRGB(255, 232, 138);
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 13;
    Frame3.Parent = CanvasGroup;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.35, 0.2),
        NumberSequenceKeypoint.new(0.75, 0),
        NumberSequenceKeypoint.new(1, 0.9)
    });
    UIGradient2.Parent = Frame3;
    local u64 = 0;
    local u65 = 0;
    local u66 = 0;
    local u67 = nil;

    local function hideTotalDamage(p68: boolean?) -- Line: 461
        -- upvalues: u66 (ref), u67 (ref), u64 (ref), u65 (ref), GuiService (ref), CanvasGroup (copy), TweenService (ref)
        u66 = u66 + 1;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        u64 = 0;
        u65 = 0;

        if not (p68 or GuiService.ReducedMotionEnabled) then
            if CanvasGroup.Visible then
                local u69 = TweenService:Create(CanvasGroup, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    GroupTransparency = 1
                });
                u67 = u69;
                u69.Completed:Once(function() -- Line: 477
                    -- upvalues: u67 (ref), u69 (copy), CanvasGroup (ref)
                    if u67 == u69 then
                        u67 = nil;
                        CanvasGroup.Visible = false;
                    end;
                end);
                u69:Play();
            end;

            return;
        end;

        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Visible = false;
    end;

    local function resetTurnDamage() -- Line: 487
        -- upvalues: u64 (ref), u65 (ref)
        u64 = 0;
        u65 = 0;
    end;

    local function addTurnDamage(p70: number) -- Line: 492
        -- upvalues: u65 (ref), u64 (ref), u66 (ref), u67 (ref), CanvasGroup (copy), GuiService (ref), TextLabel2 (copy), formatComma (ref), UIScale (copy), TweenService (ref), u59 (ref), hideTotalDamage (copy)
        local math_floor_ret = math.floor(p70 + 0.5);

        if math_floor_ret <= 0 then
            return;
        end;

        local u71 = u65;
        u64 = u64 + math_floor_ret;
        local u72 = u64;
        u66 = u66 + 1;
        local u73 = u66;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        CanvasGroup.Visible = true;
        CanvasGroup.GroupTransparency = 0;

        if GuiService.ReducedMotionEnabled then
            u65 = u72;
            TextLabel2.Text = formatComma(u72);
            UIScale.Scale = 1;
        else
            UIScale.Scale = 1.13;
            TweenService:Create(UIScale, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            task.spawn(function() -- Line: 515
                -- upvalues: u73 (copy), u66 (ref), TextLabel2 (ref), u71 (copy), u72 (copy), u65 (ref), formatComma (ref)
                for i = 1, 6 do
                    if u73 ~= u66 or not TextLabel2.Parent then
                        return;
                    end;

                    local math_floor_ret2 = math.floor(u71 + (u72 - u71) * (i / 6) + 0.5);
                    u65 = math_floor_ret2;
                    TextLabel2.Text = formatComma(math_floor_ret2);
                    task.wait(0.022);
                    local _ = i;
                end;
            end);
        end;

        local math_max_ret = math.max(1, u59);
        local v74 = 1.45 / math.sqrt(math_max_ret);
        local math_max_ret2 = math.max(0.95, v74);
        task.delay(math_max_ret2, function() -- Line: 527
            -- upvalues: u73 (copy), u66 (ref), CanvasGroup (ref), hideTotalDamage (ref)
            if u73 ~= u66 or not CanvasGroup.Parent then
                return;
            end;

            hideTotalDamage(false);
        end);
    end;

    local u75 = false;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "PauseOverlay";
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.BackgroundColor3 = Color3.fromRGB(4, 14, 22);
    Frame4.BackgroundTransparency = 0.42;
    Frame4.BorderSizePixel = 0;
    Frame4.Active = true;
    Frame4.Visible = false;
    Frame4.ZIndex = 32;
    Frame4.Parent = ScreenGui;
    local u76 = GameConsole.Box("ImageLabel", Frame4, "PauseCard", Color3.fromRGB(18, 56, 74), 0);
    u76.AnchorPoint = Vector2.new(0.5, 0.5);
    u76.Position = UDim2.fromScale(0.5, 0.5);
    u76.Size = UDim2.new(1, -24, 1, -28);
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(386, 336);
    UISizeConstraint.Parent = u76;
    u76.ZIndex = 33;
    local v77 = fitLabel(u76, "Title", 20, Color3_new_ret);
    v77.Position = UDim2.fromOffset(20, 16);
    v77.Size = UDim2.new(1, -76, 0, 28);
    v77.Text = "Battle Paused";
    v77.ZIndex = 34;
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "CloseButton";
    TextButton2.AnchorPoint = Vector2.new(1, 0);
    TextButton2.Position = UDim2.new(1, -10, 0, 8);
    TextButton2.Size = UDim2.fromOffset(44, 44);
    TextButton2.BackgroundTransparency = 1;
    TextButton2.FontFace = FONT;
    TextButton2.TextSize = 20;
    TextButton2.TextColor3 = Color3_new_ret;
    TextButton2.Text = "X";
    TextButton2.Selectable = true;
    TextButton2.ZIndex = 35;
    TextButton2.Parent = u76;
    hoverSound(TextButton2);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "AudioWell";
    Frame5.Position = UDim2.fromOffset(18, 56);
    Frame5.Size = UDim2.new(1, -36, 0, 198);
    Frame5.BackgroundColor3 = Color3.fromRGB(10, 34, 46);
    Frame5.BackgroundTransparency = 0.08;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 34;
    Frame5.Parent = u76;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame5;
    local UIStroke4 = Instance.new("UIStroke");
    UIStroke4.Color = Color3.fromRGB(54, 102, 124);
    UIStroke4.Thickness = 1.4;
    UIStroke4.Parent = Frame5;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "SoundToggleRow";
    Frame6.BackgroundTransparency = 1;
    Frame6.Position = UDim2.fromOffset(14, 10);
    Frame6.Size = UDim2.new(1, -28, 0, 44);
    Frame6.ZIndex = 35;
    Frame6.Parent = Frame5;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "AudioIcon";
    ImageLabel4.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel4.Position = UDim2.new(0, 0, 0.5, 0);
    ImageLabel4.Size = UDim2.fromOffset(26, 26);
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Image = u3;
    ImageLabel4.ImageRectOffset = u4.AUDIO_ON;
    ImageLabel4.ImageRectSize = Vector2.new(32, 32);
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel4.ZIndex = 36;
    ImageLabel4.Parent = Frame6;
    local v78 = fitLabel(Frame6, "Label", 15, Color3_new_ret);
    v78.AnchorPoint = Vector2.new(0, 0.5);
    v78.Position = UDim2.new(0, 34, 0.5, 0);
    v78.Size = UDim2.new(1, -142, 0, 22);
    v78.Text = "Audio";
    v78.ZIndex = 36;
    local u79, u80 = GameConsole.PixelButton(Frame6, "Toggle", Secondary);
    u79.AnchorPoint = Vector2.new(1, 0.5);
    u79.Position = UDim2.new(1, 0, 0.5, 0);
    u79.Size = UDim2.fromOffset(96, 40);
    u79.Selectable = true;
    u79.ZIndex = 36;
    u80.TextSize = 13;
    u80.ZIndex = 37;
    hoverSound(u79);
    local u81 = {};
    table.insert(u81, function() -- Line: 633, Name: refreshSoundToggle
        -- upvalues: ClientSettings (ref), ImageLabel4 (copy), u4 (ref), u79 (copy), InventoryChrome (ref), Secondary (ref), u80 (copy), Color3_new_ret (ref)
        local v82 = ClientSettings.Get("a") ~= false;
        local v83;

        if v82 then
            v83 = u4.AUDIO_ON;
        else
            v83 = u4.AUDIO_OFF;
        end;

        ImageLabel4.ImageRectOffset = v83;
        local v84;

        if v82 then
            v84 = InventoryChrome.ButtonColors.Primary;
        else
            v84 = Secondary;
        end;

        u79.ImageColor3 = v84;
        u80.TextColor3 = Color3_new_ret;
        u80.Text = v82 and "On" or "Muted";
    end);
    u79.Activated:Connect(function() -- Line: 641
        -- upvalues: ClientSettings (ref), ImageLabel4 (copy), u4 (ref), u79 (copy), InventoryChrome (ref), Secondary (ref), u80 (copy), Color3_new_ret (ref), GameAudio (ref)
        local v85 = ClientSettings.Get("a") == false;
        ClientSettings.Set("a", v85);
        local v86 = ClientSettings.Get("a") ~= false;
        local v87;

        if v86 then
            v87 = u4.AUDIO_ON;
        else
            v87 = u4.AUDIO_OFF;
        end;

        ImageLabel4.ImageRectOffset = v87;
        local v88;

        if v86 then
            v88 = InventoryChrome.ButtonColors.Primary;
        else
            v88 = Secondary;
        end;

        u79.ImageColor3 = v88;
        u80.TextColor3 = Color3_new_ret;
        u80.Text = v86 and "On" or "Muted";

        if v85 then
            GameAudio.Play("BattleSelect");
        end;
    end);

    local function makePauseSlider(p89: string, p90: string, u91: any, p92: number, u93: boolean) -- Line: 649
        -- upvalues: Frame5 (copy), fitLabel (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret15 (ref), ClientSettings (ref), UserInputService (ref), Frame4 (copy), GameAudio (ref), u81 (copy)
        local Frame7 = Instance.new("Frame");
        Frame7.Name = p89;
        Frame7.BackgroundTransparency = 1;
        Frame7.Position = UDim2.fromOffset(14, p92);
        Frame7.Size = UDim2.new(1, -28, 0, 62);
        Frame7.ZIndex = 35;
        Frame7.Parent = Frame5;
        local v94 = fitLabel(Frame7, "Label", 14, Color3_fromRGB_ret2);
        v94.Position = UDim2.fromOffset(0, 2);
        v94.Size = UDim2.new(1, -64, 0, 18);
        v94.Text = p90;
        v94.ZIndex = 36;
        local u95 = fitLabel(Frame7, "Value", 14, Color3_fromRGB_ret4);
        u95.AnchorPoint = Vector2.new(1, 0);
        u95.Position = UDim2.new(1, 0, 0, 2);
        u95.Size = UDim2.fromOffset(56, 18);
        u95.TextXAlignment = Enum.TextXAlignment.Right;
        u95.ZIndex = 36;
        local TextButton3 = Instance.new("TextButton");
        TextButton3.Name = "SliderHit";
        TextButton3.BackgroundTransparency = 1;
        TextButton3.Position = UDim2.fromOffset(0, 18);
        TextButton3.Size = UDim2.new(1, 0, 0, 44);
        TextButton3.Text = "";
        TextButton3.AutoButtonColor = false;
        TextButton3.Selectable = true;
        TextButton3.ZIndex = 36;
        TextButton3.Parent = Frame7;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Track";
        Frame8.AnchorPoint = Vector2.new(0, 0.5);
        Frame8.Position = UDim2.new(0, 0, 0.5, 0);
        Frame8.Size = UDim2.new(1, 0, 0, 12);
        Frame8.BackgroundColor3 = Color3.fromRGB(16, 48, 64);
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 36;
        Frame8.Parent = TextButton3;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 6);
        UICorner3.Parent = Frame8;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Fill";
        Frame9.Size = UDim2.fromScale(1, 1);
        Frame9.BackgroundColor3 = Color3_fromRGB_ret15;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 37;
        Frame9.Parent = Frame8;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(0, 6);
        UICorner4.Parent = Frame9;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Knob";
        Frame10.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame10.Position = UDim2.new(1, 0, 0.5, 0);
        Frame10.Size = UDim2.fromOffset(22, 22);
        Frame10.BackgroundColor3 = Color3.fromRGB(248, 252, 255);
        Frame10.BorderSizePixel = 0;
        Frame10.ZIndex = 38;
        Frame10.Parent = Frame8;
        local UICorner5 = Instance.new("UICorner");
        UICorner5.CornerRadius = UDim.new(1, 0);
        UICorner5.Parent = Frame10;
        local UIStroke5 = Instance.new("UIStroke");
        UIStroke5.Color = Color3.fromRGB(10, 32, 44);
        UIStroke5.Thickness = 2;
        UIStroke5.Parent = Frame10;

        local function paintValue(p96: number) -- Line: 723
            -- upvalues: Frame9 (copy), Frame10 (copy), u95 (copy)
            local math_clamp_ret = math.clamp(p96, 0, 1);
            Frame9.Size = UDim2.fromScale(math_clamp_ret, 1);
            Frame9.Visible = math_clamp_ret > 0.01;
            Frame10.Position = UDim2.new(math_clamp_ret, 0, 0.5, 0);
            u95.Text = string.format("%d%%", (math.floor(math_clamp_ret * 100 + 0.5)));
        end;

        local u97 = nil;

        local function applyAtX(p98: number) -- Line: 732
            -- upvalues: Frame8 (copy), paintValue (copy), ClientSettings (ref), u91 (copy)
            local v99 = (p98 - Frame8.AbsolutePosition.X) / math.max(1, Frame8.AbsoluteSize.X);
            local math_clamp_ret = math.clamp(v99, 0, 1);
            paintValue(math_clamp_ret);
            ClientSettings.Set(u91, math_clamp_ret);
        end;

        TextButton3.InputBegan:Connect(function(p100) -- Line: 738
            -- upvalues: u97 (ref), Frame8 (copy), paintValue (copy), ClientSettings (ref), u91 (copy)
            local UserInputType = p100.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
                u97 = p100;
                local v101 = (p100.Position.X - Frame8.AbsolutePosition.X) / math.max(1, Frame8.AbsoluteSize.X);
                local math_clamp_ret = math.clamp(v101, 0, 1);
                paintValue(math_clamp_ret);
                ClientSettings.Set(u91, math_clamp_ret);
            end;
        end);
        UserInputService.InputChanged:Connect(function(p102) -- Line: 745
            -- upvalues: u97 (ref), Frame4 (ref), Frame8 (copy), paintValue (copy), ClientSettings (ref), u91 (copy)
            if u97 and (Frame4.Visible and (p102 == u97 or u97.UserInputType == Enum.UserInputType.MouseButton1 and p102.UserInputType == Enum.UserInputType.MouseMovement)) then
                local v103 = (p102.Position.X - Frame8.AbsolutePosition.X) / math.max(1, Frame8.AbsoluteSize.X);
                local math_clamp_ret = math.clamp(v103, 0, 1);
                paintValue(math_clamp_ret);
                ClientSettings.Set(u91, math_clamp_ret);
            end;
        end);
        UserInputService.InputEnded:Connect(function(p104) -- Line: 751
            -- upvalues: u97 (ref), u93 (copy), Frame4 (ref), GameAudio (ref)
            if u97 and (p104 == u97 or p104.UserInputType == Enum.UserInputType.MouseButton1) then
                u97 = nil;

                if u93 and Frame4.Visible then
                    GameAudio.Play("BattleSelect");
                end;
            end;
        end);
        table.insert(u81, function() -- Line: 760
            -- upvalues: ClientSettings (ref), u91 (copy), paintValue (copy)
            local v105 = ClientSettings.Get(u91);
            paintValue(typeof(v105) ~= "number" and 1 or v105);
        end);
        paintValue(typeof(ClientSettings.Get(u91)) ~= "number" and 1 or ClientSettings.Get(u91));
    end;

    makePauseSlider("MusicSlider", "Music Volume", "m", 62, false);
    makePauseSlider("SfxSlider", "Sound Effects", "s", 128, true);

    local function syncPauseAudio() -- Line: 770
        -- upvalues: u81 (copy)
        for _, v in ipairs(u81) do
            v();
        end;
    end;

    ClientSettings.Changed:Connect(function(p106) -- Line: 773
        -- upvalues: u81 (copy)
        if p106 == nil or (p106 == "a" or (p106 == "m" or p106 == "s")) then
            for _, v in ipairs(u81) do
                v();
            end;
        end;
    end);
    local v107, v108 = GameConsole.PixelButton(u76, "ResumeButton", InventoryChrome.ButtonColors.Primary);
    v107.AnchorPoint = Vector2.new(0, 1);
    v107.Position = UDim2.new(0, 18, 1, -18);
    v107.Size = UDim2.new(0.5, -24, 0, 46);
    v107.Selectable = true;
    v107.ZIndex = 35;
    v108.TextSize = 15;
    v108.Text = "Resume";
    v108.ZIndex = 36;
    hoverSound(v107);
    local u109, u110 = GameConsole.PixelButton(u76, "ForfeitButton", Secondary);
    u109.AnchorPoint = Vector2.new(1, 1);
    u109.Position = UDim2.new(1, -18, 1, -18);
    u109.Size = UDim2.new(0.5, -24, 0, 46);
    u109.Selectable = true;
    u109.ZIndex = 35;
    u110.TextSize = 15;
    u110.TextColor3 = Color3_new_ret;
    u110.Text = "Forfeit";
    u110.ZIndex = 36;
    hoverSound(u109);

    local function paintTopControls() -- Line: 803
        -- upvalues: u59 (ref), u54 (copy), u4 (ref), u53 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret18 (copy), u55 (copy), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret20 (copy), u51 (copy), u60 (ref), u50 (copy), u52 (copy), GameConsole (ref), u62 (ref), GuiService (ref), TweenService (ref), u48 (copy), u47 (copy), u75 (ref), u49 (copy), Color3_new_ret (ref)
        local v111 = u59 >= 2;
        local v112;

        if v111 then
            v112 = u4.SPEED_2X;
        else
            v112 = u4.SPEED_1X;
        end;

        u54.ImageRectOffset = v112;
        local v113;

        if v111 then
            v113 = Color3_fromRGB_ret19;
        else
            v113 = Color3_fromRGB_ret18;
        end;

        u53.BackgroundColor3 = v113;
        local v114;

        if v111 then
            v114 = Color3_fromRGB_ret21;
        else
            v114 = Color3_fromRGB_ret20;
        end;

        u55.Color = v114;
        u55.Thickness = v111 and 2 or 1.6;
        local v115;

        if u60 then
            v115 = u4.AUTO_ON;
        else
            v115 = u4.AUTO_OFF;
        end;

        u51.ImageRectOffset = v115;
        local v116;

        if u60 then
            v116 = Color3_fromRGB_ret19;
        else
            v116 = Color3_fromRGB_ret18;
        end;

        u50.BackgroundColor3 = v116;
        local v117;

        if u60 then
            v117 = GameConsole.ACCENT;
        else
            v117 = Color3_fromRGB_ret20;
        end;

        u52.Color = v117;
        u52.Thickness = u60 and 2 or 1.6;

        if u60 and not (u62 or GuiService.ReducedMotionEnabled) then
            local v118 = TweenService:Create(u52, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                Color = Color3_fromRGB_ret21
            });
            u62 = v118;
            v118:Play();
        elseif not u60 and u62 then
            u62:Cancel();
            u62 = nil;
            u52.Color = Color3_fromRGB_ret20;
        end;

        u48.ImageRectOffset = u4.PAUSE;
        local v119;

        if u75 then
            v119 = Color3_fromRGB_ret19;
        else
            v119 = Color3_fromRGB_ret18;
        end;

        u47.BackgroundColor3 = v119;
        local v120;

        if u75 then
            v120 = Color3_new_ret;
        else
            v120 = Color3_fromRGB_ret20;
        end;

        u49.Color = v120;
    end;

    paintTopControls();
    local u121 = GameConsole.Box("ImageLabel", ScreenGui, "Toast", Color3_fromRGB_ret11, 0);
    u121.AnchorPoint = Vector2.new(0.5, 0);
    u121.Position = UDim2.new(0.5, 0, 0, 68);
    u121.Size = UDim2.fromOffset(420, 48);
    u121.Visible = false;
    u121.ZIndex = 36;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Message";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.Position = UDim2.fromOffset(12, 8);
    TextLabel3.Size = UDim2.new(1, -26, 1, -18);
    TextLabel3.FontFace = FONT;
    TextLabel3.TextSize = 13;
    TextLabel3.TextWrapped = true;
    TextLabel3.TextColor3 = Color3_new_ret;
    TextLabel3.TextStrokeColor3 = Color3.fromRGB(6, 18, 26);
    TextLabel3.TextStrokeTransparency = 0.4;
    TextLabel3.ZIndex = 37;
    TextLabel3.Parent = u121;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "ActionOrderRail";
    Frame7.Position = UDim2.fromOffset(14, 8);
    Frame7.Size = UDim2.fromOffset(196, 240);
    Frame7.BackgroundTransparency = 1;
    Frame7.Parent = Frame;
    local u122 = fitLabel(Frame7, "Title", 12, Color3_fromRGB_ret3);
    u122.Position = UDim2.fromOffset(4, 0);
    u122.Size = UDim2.new(1, -8, 0, 16);
    u122.Text = "Turn order";
    local u123 = fitLabel(Frame7, "AvTitle", 10, Color3_fromRGB_ret3);
    u123.Position = UDim2.new(1, -60, 0, 2);
    u123.Size = UDim2.fromOffset(52, 13);
    u123.TextXAlignment = Enum.TextXAlignment.Right;
    u123.Text = "action value";
    local Frame8 = Instance.new("Frame");
    Frame8.BackgroundTransparency = 1;
    Frame8.Position = UDim2.fromOffset(0, 18);
    Frame8.Size = UDim2.new(1, 0, 1, -18);
    Frame8.Parent = Frame7;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "PartyStrip";
    Frame9.AnchorPoint = Vector2.new(0, 1);
    Frame9.Position = UDim2.new(0, 16, 1, -16);
    Frame9.Size = UDim2.fromOffset(482, 108);
    Frame9.BackgroundTransparency = 1;
    Frame9.Parent = Frame;
    local u124 = nil;
    local u125 = {};
    local u126 = {};
    local u127 = {};

    for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
        local v128 = GameConsole.Box("ImageLabel", Frame9, "Ally_" .. tostring(i), Color3_fromRGB_ret8, 0);
        v128.Size = UDim2.fromOffset(236, 100);
        local ChatFill2 = v128:FindFirstChild("ChatFill");
        local ImageLabel5 = Instance.new("ImageLabel");
        ImageLabel5.Name = "Face";
        ImageLabel5.BackgroundTransparency = 1;
        ImageLabel5.ZIndex = 2;
        ImageLabel5.Parent = v128;
        local v129 = fitLabel(ImageLabel5, "KO", 16, Color3_fromRGB_ret6);
        v129.Size = UDim2.fromScale(1, 1);
        v129.TextXAlignment = Enum.TextXAlignment.Center;
        v129.Text = "KO";
        v129.Visible = false;
        v129.ZIndex = 3;
        local ImageLabel6 = Instance.new("ImageLabel");
        ImageLabel6.Name = "Element";
        ImageLabel6.BackgroundTransparency = 1;
        ImageLabel6.ZIndex = 3;
        ImageLabel6.Parent = v128;
        local v130 = fitLabel(v128, "PetName", 14, Color3_new_ret);
        v130.ZIndex = 2;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Statuses";
        Frame10.BackgroundTransparency = 1;
        Frame10.ZIndex = 2;
        Frame10.Parent = v128;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 4);
        UIListLayout2.Parent = Frame10;
        local Frame11 = Instance.new("Frame");
        Frame11.Name = "Hp";
        Frame11.BackgroundColor3 = Color3.fromRGB(8, 18, 26);
        Frame11.BorderSizePixel = 0;
        Frame11.ZIndex = 2;
        Frame11.Parent = v128;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Chip";
        Frame12.Size = UDim2.fromScale(1, 1);
        Frame12.BackgroundColor3 = Color3.fromRGB(255, 224, 152);
        Frame12.BorderSizePixel = 0;
        Frame12.ZIndex = 2;
        Frame12.Parent = Frame11;
        local Frame13 = Instance.new("Frame");
        Frame13.Size = UDim2.fromScale(1, 1);
        Frame13.BackgroundColor3 = Color3_fromRGB_ret5;
        Frame13.BorderSizePixel = 0;
        Frame13.ZIndex = 3;
        Frame13.Parent = Frame11;
        local Frame14 = Instance.new("Frame");
        Frame14.Size = UDim2.fromScale(0, 1);
        Frame14.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame14.BackgroundTransparency = 0.2;
        Frame14.BorderSizePixel = 0;
        Frame14.ZIndex = 4;
        Frame14.Parent = Frame11;
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.Size = UDim2.fromScale(1, 1);
        TextLabel4.FontFace = FONT;
        TextLabel4.TextSize = 11;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextStrokeTransparency = 0.25;
        TextLabel4.ZIndex = 5;
        TextLabel4.Parent = Frame11;
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "UltBtn_" .. tostring(i);
        ImageButton.BackgroundTransparency = 1;
        ImageButton.AutoButtonColor = false;
        ImageButton.ZIndex = 2;
        ImageButton.Parent = v128;
        GameConsole.Pressable(ImageButton);
        hoverSound(ImageButton);
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "Window";
        Frame15.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame15.BackgroundColor3 = Color3.fromRGB(8, 22, 30);
        Frame15.BorderSizePixel = 0;
        Frame15.ClipsDescendants = true;
        Frame15.ZIndex = 2;
        Frame15.Parent = ImageButton;
        local Frame16 = Instance.new("Frame");
        Frame16.Name = "Energy";
        Frame16.AnchorPoint = Vector2.new(0, 1);
        Frame16.Position = UDim2.fromScale(0, 1);
        Frame16.Size = UDim2.fromScale(1, 0);
        Frame16.BackgroundTransparency = 0.3;
        Frame16.BorderSizePixel = 0;
        Frame16.ZIndex = 3;
        Frame16.Parent = Frame15;
        local ImageLabel7 = Instance.new("ImageLabel");
        ImageLabel7.Name = "Frame";
        ImageLabel7.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel7.BackgroundTransparency = 1;
        ImageLabel7.ZIndex = 4;
        BattleHudSprites.Apply(ImageLabel7, BattleHudSprites.HUD.ULT_IDLE);
        ImageLabel7.Parent = ImageButton;
        local ImageLabel8 = Instance.new("ImageLabel");
        ImageLabel8.Name = "Icon";
        ImageLabel8.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel8.BackgroundTransparency = 1;
        ImageLabel8.ZIndex = 5;
        ImageLabel8.Parent = ImageButton;
        local v131 = fitLabel(ImageButton, "Pct", 11, Color3_fromRGB_ret2);
        v131.AnchorPoint = Vector2.new(0.5, 1);
        v131.Position = UDim2.fromScale(0.5, 1);
        v131.Size = UDim2.new(1, 8, 0, 13);
        v131.TextXAlignment = Enum.TextXAlignment.Center;
        v131.ZIndex = 5;
        ImageButton.Activated:Connect(function() -- Line: 1052
            -- upvalues: u124 (ref), i (copy)
            u124(i);
        end);
        u125[i] = {
            hpChipToken = 0,
            pulse = nil,
            motion = nil,
            raised = false,
            slot = i,
            frame = v128,
            fill = ChatFill2,
            portrait = ImageLabel5,
            ko = v129,
            elIcon = ImageLabel6,
            nameLbl = v130,
            statusRow = Frame10,
            hpTrack = Frame11,
            hpChip = Frame12,
            hpFill = Frame13,
            shieldFill = Frame14,
            hpText = TextLabel4,
            ultBtn = ImageButton,
            ultFrame = ImageLabel7,
            ultWindow = Frame15,
            ultFill = Frame16,
            ultIcon = ImageLabel8,
            ultPct = v131,
            x = (i - 1) * 246
        };
        local _ = i;
    end;

    local function placeCard(p132: table, p133: boolean) -- Line: 1084
        -- upvalues: GuiService (ref), TweenService (ref)
        local UDim2_fromOffset_ret = UDim2.fromOffset(p132.x, p132.raised and 0 or 8);

        if p132.motion then
            p132.motion:Cancel();
            p132.motion = nil;
        end;

        if not p133 or GuiService.ReducedMotionEnabled then
            p132.frame.Position = UDim2_fromOffset_ret;

            return;
        end;

        local v134 = TweenService:Create(p132.frame, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2_fromOffset_ret
        });
        p132.motion = v134;
        v134:Play();
    end;

    local function paintStatuses(p135: userdata, p136: any, p137: number) -- Line: 1101
        -- upvalues: BattleHudSprites (ref), FONT (ref), Color3_new_ret (ref)
        for _, child in ipairs(p135:GetChildren()) do
            if child:IsA("ImageLabel") then
                child:Destroy();
            end;
        end;

        local v138 = {};

        if p136.broken then
            table.insert(v138, {
                kind = "Broken",
                turns = 0
            });
        end;

        for _, v in ipairs(p136.statuses or {}) do
            table.insert(v138, v);
        end;

        for i, v in ipairs(v138) do
            local v139 = BattleHudSprites.STATUS[v.kind == "CritDmgUp" and "AtkUp" or v.kind];

            if v139 and i <= 5 then
                local ImageLabel5 = Instance.new("ImageLabel");
                ImageLabel5.Name = v.kind;
                ImageLabel5.BackgroundTransparency = 1;
                ImageLabel5.Size = UDim2.fromOffset(p137, p137);
                ImageLabel5.LayoutOrder = i;
                ImageLabel5.ZIndex = 3;
                BattleHudSprites.Apply(ImageLabel5, v139);

                if (v.turns or 0) > 0 and (v.turns or 0) < 90 then
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.AnchorPoint = Vector2.new(1, 1);
                    TextLabel4.Position = UDim2.new(1, 3, 1, 3);
                    TextLabel4.Size = UDim2.fromOffset(10, 10);
                    TextLabel4.FontFace = FONT;
                    TextLabel4.TextSize = 10;
                    TextLabel4.TextColor3 = Color3_new_ret;
                    TextLabel4.TextStrokeTransparency = 0;
                    TextLabel4.Text = tostring(v.turns);
                    TextLabel4.ZIndex = 4;
                    TextLabel4.Parent = ImageLabel5;
                end;

                ImageLabel5.Parent = p135;
            end;
        end;
    end;

    local Frame10 = Instance.new("Frame");
    Frame10.Name = "CommandCluster";
    Frame10.AnchorPoint = Vector2.new(1, 1);
    Frame10.Position = UDim2.new(1, -18, 1, -14);
    Frame10.Size = UDim2.fromOffset(336, 200);
    Frame10.BackgroundTransparency = 1;
    Frame10.Parent = Frame;
    local u140 = GameConsole.Box("ImageLabel", Frame10, "AbilityTip", Color3_fromRGB_ret, 0.08);
    u140:SetAttribute("WinterCap", false);
    u140.Size = UDim2.new(1, 0, 0, 76);
    local u141 = fitLabel(u140, "AbilityName", 15, Color3_new_ret);
    u141.Position = UDim2.fromOffset(12, 7);
    u141.Size = UDim2.new(1, -26, 0, 18);
    u141.ZIndex = 2;
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "ComboPreview";
    Frame11.BackgroundTransparency = 1;
    Frame11.Position = UDim2.fromOffset(12, 26);
    Frame11.Size = UDim2.new(1, -24, 0, 18);
    Frame11.Visible = false;
    Frame11.ZIndex = 3;
    Frame11.Parent = u140;
    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "IconA";
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.Position = UDim2.fromOffset(0, 1);
    ImageLabel5.Size = UDim2.fromOffset(16, 16);
    ImageLabel5.ZIndex = 4;
    ImageLabel5.Parent = Frame11;
    local u142 = fitLabel(Frame11, "Plus", 11, Color3_fromRGB_ret3);
    u142.Position = UDim2.fromOffset(17, 0);
    u142.Size = UDim2.fromOffset(10, 18);
    u142.Text = "+";
    u142.TextXAlignment = Enum.TextXAlignment.Center;
    u142.ZIndex = 4;
    local ImageLabel6 = Instance.new("ImageLabel");
    ImageLabel6.Name = "IconB";
    ImageLabel6.BackgroundTransparency = 1;
    ImageLabel6.Position = UDim2.fromOffset(28, 1);
    ImageLabel6.Size = UDim2.fromOffset(16, 16);
    ImageLabel6.ZIndex = 4;
    ImageLabel6.Parent = Frame11;
    local u143 = fitLabel(Frame11, "ComboText", 12, Color3_fromRGB_ret4);
    u143.Position = UDim2.fromOffset(48, 0);
    u143.Size = UDim2.new(1, -48, 0, 18);
    u143.ZIndex = 4;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "AbilitySummary";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Position = UDim2.fromOffset(12, 46);
    TextLabel4.Size = UDim2.new(1, -26, 0, 24);
    TextLabel4.FontFace = InventoryChrome.FONT_MEDIUM;
    TextLabel4.TextSize = 11;
    TextLabel4.TextColor3 = Color3_fromRGB_ret3;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel4.TextWrapped = true;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 2;
    TextLabel4.Parent = u140;

    local function abilityButton(p144: string) -- Line: 1210
        -- upvalues: GameConsole (ref), Frame10 (copy), Color3_fromRGB_ret8 (ref), hoverSound (ref), fitLabel (ref), Color3_new_ret (ref), Color3_fromRGB_ret13 (ref)
        local v145 = GameConsole.Box("ImageButton", Frame10, p144, Color3_fromRGB_ret8, 0);
        v145.Selectable = true;
        GameConsole.Pressable(v145);
        hoverSound(v145);
        local ImageLabel7 = Instance.new("ImageLabel");
        ImageLabel7.Name = "Icon";
        ImageLabel7.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel7.BackgroundTransparency = 1;
        ImageLabel7.ZIndex = 2;
        ImageLabel7.Parent = v145;
        local v146 = fitLabel(v145, "Caption", 12, Color3_new_ret);
        v146.AnchorPoint = Vector2.new(0.5, 1);
        v146.Position = UDim2.new(0.5, -2, 1, -11);
        v146.Size = UDim2.new(1, -20, 0, 13);
        v146.TextXAlignment = Enum.TextXAlignment.Center;
        v146.ZIndex = 3;
        local v147 = fitLabel(v145, "Cost", 13, Color3_fromRGB_ret13);
        v147.AnchorPoint = Vector2.new(1, 0);
        v147.Position = UDim2.new(1, -12, 0, 9);
        v147.Size = UDim2.fromOffset(28, 14);
        v147.TextXAlignment = Enum.TextXAlignment.Right;
        v147.ZIndex = 3;

        return {
            button = v145,
            fill = v145:FindFirstChild("ChatFill"),
            icon = ImageLabel7,
            caption = v146,
            cost = v147
        };
    end;

    local u148 = abilityButton("BasicButton");
    local u149 = abilityButton("SkillButton");
    local button = u148.button;
    local button2 = u149.button;
    local u150, u151 = GameConsole.PixelButton(Frame10, "UseButton", InventoryChrome.ButtonColors.Primary);
    u150.Selectable = true;
    u151.TextSize = 15;
    hoverSound(u150);
    local u152 = GameConsole.Box("ImageLabel", Frame10, "SpStrip", Color3_fromRGB_ret, 0.08);
    u152.AnchorPoint = Vector2.new(0, 1);
    u152.Position = UDim2.fromScale(0, 1);
    local u153 = fitLabel(u152, "SpTitle", 14, Color3_fromRGB_ret13);
    u153.ZIndex = 2;
    local u154 = {};

    for i = 1, PetBattleConfig.MAX_SP do
        local ImageLabel7 = Instance.new("ImageLabel");
        ImageLabel7.Name = "Spark" .. tostring(i);
        ImageLabel7.BackgroundTransparency = 1;
        ImageLabel7.ZIndex = 2;
        BattleHudSprites.Apply(ImageLabel7, BattleHudSprites.HUD.SP_EMPTY);
        ImageLabel7.Parent = u152;
        u154[i] = ImageLabel7;
        local _ = i;
    end;

    local u155, u156 = GameConsole.PixelButton(Frame10, "BurstButton", Secondary);
    u155.AnchorPoint = Vector2.new(1, 1);
    u155.Visible = false;
    u155.Selectable = true;
    u155.ZIndex = 3;
    u156.Size = UDim2.new(1, 0, 1, -6);
    u156.TextSize = 13;
    u156.ZIndex = 4;
    hoverSound(u155);
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "Charge";
    Frame12.AnchorPoint = Vector2.new(0.5, 1);
    Frame12.Position = UDim2.new(0.5, -1, 1, -6);
    Frame12.Size = UDim2.new(1, -18, 0, 4);
    Frame12.BackgroundColor3 = Color3.fromRGB(8, 18, 26);
    Frame12.BorderSizePixel = 0;
    Frame12.ZIndex = 4;
    Frame12.Parent = u155;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "Fill";
    Frame13.Size = UDim2.fromScale(0, 1);
    Frame13.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame13.BorderSizePixel = 0;
    Frame13.ZIndex = 5;
    Frame13.Parent = Frame12;
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "UltimateCutIn";
    Frame14.Size = UDim2.fromScale(1, 1);
    Frame14.BackgroundTransparency = 1;
    Frame14.Visible = false;
    Frame14.ZIndex = 25;
    Frame14.Parent = ScreenGui;
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "Band";
    Frame15.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame15.Position = UDim2.fromScale(0.5, 0.5);
    Frame15.Size = UDim2.new(1.6, 0, 0, 150);
    Frame15.Rotation = -6;
    Frame15.BorderSizePixel = 0;
    Frame15.Parent = Frame14;

    for _, v in ipairs({ 0, 1 }) do
        local Frame16 = Instance.new("Frame");
        Frame16.AnchorPoint = Vector2.new(0, v);
        Frame16.Position = UDim2.fromScale(0, v);
        Frame16.Size = UDim2.new(1, 0, 0, 5);
        Frame16.BackgroundColor3 = Color3_new_ret;
        Frame16.BackgroundTransparency = 0.15;
        Frame16.BorderSizePixel = 0;
        Frame16.ZIndex = 2;
        Frame16.Parent = Frame15;
    end;

    local ImageLabel7 = Instance.new("ImageLabel");
    ImageLabel7.Name = "Pet";
    ImageLabel7.AnchorPoint = Vector2.new(0.5, 1);
    ImageLabel7.BackgroundTransparency = 1;
    ImageLabel7.ZIndex = 3;
    ImageLabel7.Parent = Frame15;
    local ImageLabel8 = Instance.new("ImageLabel");
    ImageLabel8.Name = "Icon";
    ImageLabel8.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel8.BackgroundTransparency = 1;
    ImageLabel8.ZIndex = 3;
    ImageLabel8.Parent = Frame15;
    local u157 = fitLabel(Frame15, "Caption", 16, Color3_fromRGB_ret4);
    u157.AnchorPoint = Vector2.new(0, 1);
    u157.ZIndex = 3;
    local u158 = fitLabel(Frame15, "UltimateName", 40, Color3_new_ret);
    u158.AnchorPoint = Vector2.new(0, 0);
    u158.ZIndex = 3;

    local function playCutIn(p159, p160) -- Line: 1344
        -- upvalues: u8 (ref), Color3_fromRGB_ret13 (ref), Frame15 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret15 (ref), Color3_new_ret (ref), setPetFace (ref), ImageLabel7 (copy), BattleHudSprites (ref), ImageLabel8 (copy), u157 (copy), u158 (copy), Frame14 (copy), GuiService (ref), u59 (ref), TweenService (ref), ItemTint (ref)
        local element = p160.element;

        if not element then
            if p159 then
                element = p159.element;
            else
                element = p159;
            end;
        end;

        local v161;

        if p159 == nil then
            v161 = false;
        else
            v161 = p159.side == "enemy";
        end;

        local v162 = p160.ultStyle == "complete_combustion";
        local v163 = p160.ultStyle == "grand_encore";
        local v164 = p160.ultStyle == "frosting_flurry";
        local v165 = p160.ultStyle == "moonwish";
        local v166 = p160.ultStyle == "midnight_choir";
        local v167 = u8[element] or Color3_fromRGB_ret13;
        local v168;

        if v161 then
            v168 = Color3.fromRGB(168, 22, 42):Lerp(v167, 0.25):Lerp(Color3.new(0, 0, 0), 0.38);
        elseif v162 then
            v168 = Color3.fromRGB(14, 72, 62);
        elseif v163 then
            v168 = Color3.fromRGB(52, 34, 74);
        elseif v164 then
            v168 = Color3.fromRGB(25, 49, 90);
        elseif v165 then
            v168 = Color3.fromRGB(28, 33, 83);
        elseif v166 then
            v168 = Color3.fromRGB(63, 14, 48);
        else
            v168 = v167:Lerp(Color3.new(0, 0, 0), 0.5);
        end;

        Frame15.BackgroundColor3 = v168;
        Frame15.Rotation = v161 and 5 or -6;

        for _, child in ipairs(Frame15:GetChildren()) do
            if child:IsA("Frame") then
                local v169;

                if v161 or (v163 or (v165 or v166)) then
                    v169 = Color3_fromRGB_ret4;
                elseif v162 then
                    v169 = Color3_fromRGB_ret15;
                else
                    v169 = Color3_new_ret;
                end;

                child.BackgroundColor3 = v169;
            end;
        end;

        if p159 then
            setPetFace(ImageLabel7, p159.petId, v161);
        end;

        ImageLabel7.Visible = p159 ~= nil;
        local v170 = BattleHudSprites.ABILITY[p160.ability or ""];

        if v170 then
            ImageLabel8.Visible = true;
            BattleHudSprites.Apply(ImageLabel8, v170);
        else
            ImageLabel8.Visible = false;
        end;

        if v161 then
            u157.TextColor3 = Color3.fromRGB(255, 198, 92);
            local v171;

            if typeof(p160.ultLine) == "string" and p160.ultLine ~= "" then
                v171 = "BOSS ULTIMATE  ·  " .. p160.ultLine;
            else
                v171 = "BOSS ULTIMATE  ·  " .. p159.name;
            end;

            u157.Text = v171;
        elseif v162 then
            u157.TextColor3 = Color3_fromRGB_ret15;
            u157.Text = (not p159 and "Fyrefly Type-IV" or p159.name) .. "  ·  " .. (p160.ultLine or "SET THE SEAS ABLAZE");
        elseif v166 then
            u157.TextColor3 = Color3.fromRGB(255, 175, 190);
            u157.Text = "Vesper  ·  A Sky of Scarlet Wings";
        elseif v165 then
            u157.TextColor3 = Color3_fromRGB_ret4;
            u157.Text = "Lunara  ·  Moonwish";
        elseif v164 then
            u157.TextColor3 = Color3.fromRGB(183, 243, 255);
            u157.Text = "Ice Cake  ·  Super Break Boost";
        elseif v163 then
            u157.TextColor3 = Color3_fromRGB_ret4;
            u157.Text = (not p159 and "Maestro Raccoon" or p159.name) .. "  ·  " .. (p160.ultLine or "ENCORE STAGE!");
        else
            u157.TextColor3 = Color3_fromRGB_ret4;
            u157.Text = (not p159 and "Battle Pet" or p159.name) .. "  ·  Ultimate";
        end;

        u158.Text = p160.ability or "Ultimate";
        Frame14.Visible = true;

        if GuiService.ReducedMotionEnabled then
            Frame15.Position = UDim2.fromScale(0.5, 0.5);
            task.wait((math.max(0.015, 0.6 / u59)));
        else
            local v172 = v161 and -1 or 1;
            Frame15.Position = UDim2.fromScale(v161 and 1.6 or -0.6, 0.5);
            TweenService:Create(Frame15, TweenInfo.new(0.22 / u59, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Position = UDim2.fromScale(0.5, 0.5)
            }):Play();
            local Position = ImageLabel7.Position;
            ImageLabel7.Position = Position - UDim2.fromOffset(v172 * 36, 0);
            TweenService:Create(ImageLabel7, TweenInfo.new(0.75 / u59, Enum.EasingStyle.Linear), {
                Position = Position + UDim2.fromOffset(v172 * 18, 0)
            }):Play();
            task.wait((math.max(0.015, (v161 and 0.68 or 0.55) / u59)));
            TweenService:Create(Frame15, TweenInfo.new(0.18 / u59, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Position = UDim2.fromScale(v161 and -0.6 or 1.6, 0.5)
            }):Play();
            task.wait((math.max(0.015, 0.18 / u59)));
            ImageLabel7.Position = Position;
        end;

        Frame14.Visible = false;
        ItemTint.ClearAnim(ImageLabel7);
    end;

    local function u173() -- Line: 1427
    end;

    local function u174() -- Line: 1428
    end;

    local function u175() -- Line: 1429
    end;

    local u178 = PetBattleResult.new(ScreenGui, {
        player = u36,

        face = function(p176: userdata, p177: number) -- Line: 1432, Name: face
            -- upvalues: setPetFace (ref)
            setPetFace(p176, p177, false);
        end,

        onNext = function() -- Line: 1433, Name: onNext
            -- upvalues: u173 (ref)
            u173();
        end,

        onRematch = function() -- Line: 1434, Name: onRematch
            -- upvalues: u174 (ref)
            u174();
        end,

        onReturn = function() -- Line: 1435, Name: onReturn
            -- upvalues: u175 (ref)
            u175();
        end
    });
    local u179 = nil;
    local u180 = "basic";
    local u181 = nil;
    local u182 = nil;
    local u183 = false;
    local u184 = false;
    local u185 = 0;
    local u186 = nil;
    local u187 = 0;
    local u188 = false;
    local u189 = 0;
    local u190 = {};
    local u191 = 0;
    local u192 = nil;
    local u193 = nil;
    local u194 = false;

    local function positionRail(p195: boolean) -- Line: 1461
        -- upvalues: u127 (copy), u126 (copy), u194 (ref), GuiService (ref), TweenService (ref)
        local v196 = 0;

        for i, v in ipairs(u127) do
            local v197 = u126[v];

            if v197 then
                local v198 = i == 1;
                local v199 = v198 and 54 or 40;
                local v200;

                if u194 then
                    v200 = UDim2.fromOffset((i - 1) * 48, 0);
                else
                    v200 = UDim2.fromOffset(0, v196);
                end;

                v196 = v196 + (v199 + 3);
                local v201 = v == "combustion_countdown";
                local frame = v197.frame;
                local v202;

                if u194 then
                    v202 = UDim2.fromOffset(46, 46);
                else
                    v202 = UDim2.fromOffset(196, v199);
                end;

                frame.Size = v202;
                local portrait = v197.portrait;
                local v203;

                if u194 then
                    v203 = UDim2.fromOffset(v201 and 20 or 26, v201 and 20 or 26);
                else
                    v203 = UDim2.fromOffset(28, 28);
                end;

                portrait.Size = v203;
                local portrait2 = v197.portrait;
                local v204;

                if u194 then
                    v204 = UDim2.fromOffset(v201 and 13 or 9, v201 and 6 or 9);
                else
                    v204 = UDim2.fromOffset(10, v198 and 13 or 6);
                end;

                portrait2.Position = v204;
                v197.name.Visible = not u194;
                v197.av.Visible = not (u194 or v198) or u194 and v201;

                if u194 and v201 then
                    v197.av.AnchorPoint = Vector2.new(0.5, 1);
                    v197.av.Position = UDim2.new(0.5, 0, 1, -4);
                    v197.av.Size = UDim2.new(1, -8, 0, 12);
                    v197.av.TextXAlignment = Enum.TextXAlignment.Center;
                else
                    v197.av.AnchorPoint = Vector2.new(1, 0);
                    v197.av.Position = UDim2.new(1, -14, 0, 11);
                    v197.av.Size = UDim2.fromOffset(30, 15);
                    v197.av.TextXAlignment = Enum.TextXAlignment.Right;
                end;

                v197.now.Visible = not u194 and v198;
                v197.name.Position = UDim2.fromOffset(44, v198 and 23 or 11);
                v197.name.Size = UDim2.new(1, v198 and -60 or -82, 0, 15);

                if v197.motion then
                    v197.motion:Cancel();
                    v197.motion = nil;
                end;

                if p195 and (v197.frame.Position ~= v200 and not GuiService.ReducedMotionEnabled) then
                    local v205 = TweenService:Create(v197.frame, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        Position = v200
                    });
                    v197.motion = v205;
                    v205:Play();
                else
                    v197.frame.Position = v200;
                end;
            end;
        end;
    end;

    local function layoutHud() -- Line: 1505
        -- upvalues: Frame (copy), UserInputService (ref), u194 (ref), u47 (copy), u50 (copy), u53 (copy), TextButton (copy), u56 (copy), CanvasGroup (copy), TextLabel (copy), ImageLabel3 (copy), TextLabel2 (copy), Frame3 (copy), u42 (copy), u57 (copy), ImageLabel (copy), u43 (copy), u44 (copy), u121 (copy), Frame7 (copy), u122 (copy), u123 (copy), Frame8 (copy), positionRail (copy), Frame10 (copy), u41 (copy), u140 (copy), u141 (copy), Frame11 (copy), TextLabel4 (copy), u148 (copy), u149 (copy), u150 (copy), u152 (copy), u153 (copy), u154 (copy), u155 (copy), u179 (ref), PetBattleConfig (ref), Frame9 (copy), u125 (copy), u178 (copy), Frame15 (copy), ImageLabel7 (copy), ImageLabel8 (copy), u157 (copy), u158 (copy)
        local X = Frame.AbsoluteSize.X;
        local Y = Frame.AbsoluteSize.Y;

        if X <= 0 or Y <= 0 then
            return;
        end;

        local v206;

        if X >= 836 then
            v206 = Y >= 430;
        else
            v206 = false;
        end;

        local v207 = X < 590;
        local v208 = UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
        u194 = not v206;
        local v209 = v206 and 16 or 10;
        u47.Position = UDim2.new(1, -v209, 0, 6);
        u47.Size = UDim2.fromOffset(44, 44);
        u50.Position = UDim2.new(1, -v209 - 52, 0, 6);
        u50.Size = UDim2.fromOffset(44, 44);
        u53.Position = UDim2.new(1, -v209 - 104, 0, 6);
        u53.Size = UDim2.fromOffset(44, 44);
        TextButton.Position = UDim2.new(1, -v209 - 156, 0, 6);
        TextButton.Size = UDim2.fromOffset(44, 44);
        u56.Layout();
        CanvasGroup.Position = UDim2.new(1, -v209, 0, v206 and 58 or 54);
        CanvasGroup.Size = UDim2.fromOffset(v206 and 230 or 174, v206 and 62 or 50);
        TextLabel.TextSize = v206 and 11 or 9;
        ImageLabel3.Size = UDim2.fromOffset(v206 and 15 or 12, v206 and 15 or 12);
        TextLabel2.TextSize = v206 and 32 or 23;
        TextLabel2.Position = UDim2.new(1, 0, 0, v206 and 16 or 14);
        TextLabel2.Size = UDim2.new(1, 0, 0, v206 and 38 or 28);
        Frame3.Position = UDim2.new(1, 0, 0, v206 and 54 or 44);
        Frame3.Size = UDim2.fromOffset(v206 and 172 or 126, 2);
        u42.AnchorPoint = Vector2.new(v206 and 0.5 or 0, 0);
        local v210;

        if v206 then
            v210 = UDim2.new(0.5, 0, 0, 6);
        else
            v210 = UDim2.fromOffset(v209, 6);
        end;

        u42.Position = v210;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v211;

        if v206 then
            v211 = math.clamp(X - 460, 240, 368);
        else
            local math_min_ret = math.min(280, X - 200 - v209 * 3);
            v211 = math.max(120, math_min_ret);
        end;

        u42.Size = UDim2_fromOffset(v211, v206 and 48 or 44);
        u57.Position = UDim2.new(0.5, 0, 0, v206 and 58 or 54);
        u57.Size = UDim2.fromOffset(math.min(324, X - v209 * 2), 26);
        ImageLabel.Size = UDim2.fromOffset(v206 and 30 or 26, v206 and 30 or 26);
        ImageLabel.Position = UDim2.fromOffset(10, 8);
        u43.Position = UDim2.fromOffset(v206 and 46 or 40, v206 and 6 or 5);
        u43.Size = UDim2.new(1, v206 and -56 or -48, 0, v206 and 18 or 16);
        u44.Position = UDim2.fromOffset(v206 and 46 or 40, v206 and 25 or 22);
        u44.Size = UDim2.new(1, v206 and -56 or -48, 0, v206 and 13 or 11);
        u121.Position = UDim2.new(0.5, 0, 0, v206 and 60 or 58);
        u121.Size = UDim2.fromOffset(math.min(420, X - v209 * 2), 48);
        Frame7.Position = UDim2.fromOffset(v209, v206 and 6 or 58);
        local v212;

        if v206 then
            v212 = UDim2.fromOffset(196, 260);
        else
            v212 = UDim2.fromOffset(192, 46);
        end;

        Frame7.Size = v212;
        u122.Visible = v206;
        u123.Visible = v206;
        Frame8.Position = UDim2.fromOffset(0, v206 and 18 or 0);
        Frame8.Size = UDim2.new(1, 0, 1, v206 and -18 or 0);
        positionRail(false);
        local v213 = v206 and 84 or 58;
        local v214 = v206 and 64 or 32;
        local v215 = v206 and 76 or 50;
        local v216 = v206 and 32 or 16;
        local v217 = v216 + 20;
        local v218 = v206 and 336 or (not v207 and 300 or math.min(X - v209 * 2, 360));
        local v219 = v215 + 4 + v213 + 4 + v217;
        Frame10.AnchorPoint = Vector2.new(v207 and 0.5 or 1, 1);
        local v220;

        if v207 then
            v220 = UDim2.new(0.5, 0, 1, -v209);
        else
            v220 = UDim2.new(1, -v209, 1, -v209);
        end;

        Frame10.Position = v220;
        Frame10.Size = UDim2.fromOffset(v218, v219);
        u41.Layout(Frame10, not v206);
        u140.Visible = v207 or Y >= 334;
        u140.Size = UDim2.new(1, 0, 0, v215);
        u141.Position = UDim2.fromOffset(12, v206 and 7 or 6);
        u141.Size = UDim2.new(1, -26, 0, v206 and 18 or 16);
        Frame11.Position = UDim2.fromOffset(12, v206 and 26 or 24);
        Frame11.Size = UDim2.new(1, -24, 0, 18);
        TextLabel4.Position = UDim2.fromOffset(12, 46);
        TextLabel4.Size = UDim2.new(1, -26, 0, 24);
        TextLabel4.Visible = v206;

        for i, v in ipairs({ u148, u149 }) do
            v.button.Position = UDim2.fromOffset((i - 1) * (v213 + 6), v215 + 4);
            v.button.Size = UDim2.fromOffset(v213, v213);
            v.icon.Size = UDim2.fromOffset(v214, v214);
            v.icon.Position = UDim2.fromScale(0.47, v206 and 0.43 or 0.44);
            v.caption.Visible = v206;
            local v221;

            if i == 1 then
                v221 = v208 and "Basic · Q" or "Basic";
            else
                v221 = v208 and "Skill · E" or "Skill";
            end;

            v.caption.Text = v221;
        end;

        local v222 = v213 * 2 + 14;
        u150.Position = UDim2.fromOffset(v222, v215 + 4 + math.floor((v213 - 50) / 2));
        u150.Size = UDim2.new(1, -v222, 0, 50);
        u152.Size = UDim2.new(1, 0, 0, v217);
        u153.Position = UDim2.fromOffset(12, 9);
        u153.Size = UDim2.fromOffset(v206 and 64 or 50, v217 - 19);

        for i, v in ipairs(u154) do
            v.Position = UDim2.fromOffset((v206 and 80 or 64) + (i - 1) * (v216 + 4), math.floor((v217 - 19 - v216) / 2) + 9);
            v.Size = UDim2.fromOffset(v216, v216);
        end;

        u155.Position = UDim2.new(1, -3, 1, -3);
        u155.Size = UDim2.fromOffset(v206 and 76 or 92, v217 - 6);
        u155:SetAttribute("KeyboardHint", v208 and "R" or "");
        local math_clamp_ret = math.clamp(u179 and u179.allies and #u179.allies or 2, 1, PetBattleConfig.MAX_LEASH_SLOTS);
        local v223 = v206 and 100 or 78;
        local v224 = v206 and 8 or 6;
        local v225 = math_clamp_ret < 3 and 482 or math.min(540, X - v218 - v209 * 3);

        if v206 then
            v218 = v225;
        elseif not v207 then
            v218 = math.min(X - v218 - v209 * 3, math_clamp_ret >= 3 and 390 or 340);
        end;

        local math_floor_ret = math.floor((v218 - v224 * (math_clamp_ret - 1)) / math_clamp_ret);
        local math_max_ret = math.max(96, math_floor_ret);
        local v226 = math_max_ret < 170;
        Frame9.AnchorPoint = Vector2.new(v207 and 0.5 or 0, 1);
        local v227;

        if v207 then
            v227 = UDim2.new(0.5, 0, 1, -v209 - v219 - 6);
        else
            v227 = UDim2.new(0, v209, 1, -v209);
        end;

        Frame9.Position = v227;
        Frame9.Size = UDim2.fromOffset(math_max_ret * math_clamp_ret + v224 * (math_clamp_ret - 1), v223 + 8);
        local v228 = v206 and not v226 and 48 or (v226 and 36 or 40);
        local v229 = v228 + 6;
        local v230 = v206 and not v226 and 40 or (v226 and 26 or 28);

        for i, v in ipairs(u125) do
            v.frame.Visible = i <= math_clamp_ret;
            v.x = (i - 1) * (math_max_ret + v224);
            v.frame.Size = UDim2.fromOffset(math_max_ret, v223);
            local UDim2_fromOffset_ret = UDim2.fromOffset(v.x, v.raised and 0 or 8);

            if v.motion then
                v.motion:Cancel();
                v.motion = nil;
            end;

            v.frame.Position = UDim2_fromOffset_ret;
            local v231 = v206 and not v226 and 12 or 8;
            local v232 = v231 + v230 + 6;
            v.portrait.Position = UDim2.fromOffset(v231, v206 and 12 or 10);
            v.portrait.Size = UDim2.fromOffset(v230, v230);
            local elIcon = v.elIcon;
            local v233;

            if v206 and not v226 then
                v233 = UDim2.fromOffset(v232, 12);
            else
                v233 = UDim2.fromOffset(v231 + v230 - 10, v206 and 36 or 26);
            end;

            elIcon.Position = v233;
            v.elIcon.Size = UDim2.fromOffset(v206 and not v226 and 16 or 12, v206 and not v226 and 16 or 12);
            local v234;

            if v206 and not v226 then
                v234 = v232 + 20;
            else
                v234 = v232;
            end;

            v.nameLbl.Position = UDim2.fromOffset(v234, v206 and 11 or 9);
            v.nameLbl.Size = UDim2.new(1, -v234 - v229 - 6, 0, v206 and 17 or 15);
            v.statusRow.Position = UDim2.fromOffset(v232, v206 and 33 or 27);
            v.statusRow.Size = UDim2.new(1, -v232 - v229 - 6, 0, v206 and 16 or 14);
            v.hpTrack.Position = UDim2.fromOffset(v231, v206 and 60 or 46);
            v.hpTrack.Size = UDim2.new(1, -v231 - v229 - 8, 0, v206 and 16 or 12);
            v.hpText.TextSize = v206 and not v226 and 11 or 9;
            v.ultBtn.AnchorPoint = Vector2.new(1, 0);
            v.ultBtn.Position = UDim2.new(1, -7, 0, v206 and 8 or 6);
            v.ultBtn.Size = UDim2.fromOffset(v229, v228 + 14);
            v.ultFrame.Position = UDim2.new(0.5, 0, 0, v228 / 2);
            v.ultFrame.Size = UDim2.fromOffset(v228, v228);
            v.ultWindow.Position = v.ultFrame.Position;
            v.ultWindow.Size = UDim2.fromOffset(math.round(v228 * 28 / 40), (math.round(v228 * 28 / 40)));
            v.ultIcon.Position = v.ultFrame.Position;
            v.ultIcon.Size = UDim2.fromOffset(v206 and not v226 and 32 or 22, v206 and not v226 and 32 or 22);
            v.ultBtn:SetAttribute("KeyboardHint", not v208 and "" or tostring(i));
        end;

        u178.Layout(Vector2.new(X, Y));
        local v235 = v206 and 170 or 120;
        Frame15.Size = UDim2.new(1.6, 0, 0, v206 and 150 or (Y < 390 and 104 or 120));
        ImageLabel7.Position = UDim2.new(0.5, v206 and -250 or -170, 1, 8);
        ImageLabel7.Size = UDim2.fromOffset(v235, v235);
        ImageLabel8.Position = UDim2.new(0.5, v206 and -150 or -100, 0.5, 0);
        ImageLabel8.Size = UDim2.fromOffset(v206 and 64 or 32, v206 and 64 or 32);
        local v236 = v206 and -74 or -60;
        u157.Position = UDim2.new(0.5, v236, 0.5, -6);
        u157.Size = UDim2.fromOffset(v206 and 420 or 260, v206 and 20 or 16);
        u158.Position = UDim2.new(0.5, v236, 0.5, -2);
        u158.Size = UDim2.fromOffset(v206 and 460 or 280, v206 and 44 or 30);
    end;

    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutHud);

    local function showToast(p237: string) -- Line: 1670
        -- upvalues: u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref)
        u187 = u187 + 1;
        local u238 = u187;
        TextLabel3.Text = p237;
        u121.Visible = true;
        GameConsole.Pop(u121, 1.06);
        task.delay(2.5, function() -- Line: 1676
            -- upvalues: u187 (ref), u238 (copy), u121 (ref)
            if u187 == u238 then
                u121.Visible = false;
            end;
        end);
    end;

    local function findUnit(p239: any, p240: string?) -- Line: 1681
        if not (p239 and p240) then
            return nil;
        end;

        for _, v in ipairs(p239.allies) do
            if v.key == p240 then
                return v;
            end;
        end;

        for _, v in ipairs(p239.enemies) do
            if v.key == p240 then
                return v;
            end;
        end;

        return nil;
    end;

    local function resolveAbilityForActor(p241: any, p242: any, p243: string) -- Line: 1692
        if p242 and p242.enhancedState == "complete_combustion" then
            if p243 == "skill" and p241.enhancedSkill then
                return p241.enhancedSkill, true;
            end;

            if p243 == "basic" and p241.enhancedBasic then
                return p241.enhancedBasic, true;
            end;
        end;

        local v244;

        if p243 == "skill" then
            v244 = p241.skill;
        else
            v244 = p241.basic;
        end;

        return v244, false;
    end;

    local function skillSpCostFor(p245, p246) -- Line: 1700
        if not (p245 and p246) then
            return 1;
        end;

        local v247, v248;

        if p245 and (p245.enhancedState == "complete_combustion" and p246.enhancedSkill) then
            v247 = p246.enhancedSkill;
            v248 = true;
        else
            v247 = p246.skill;
            v248 = false;
        end;

        return v248 and (p245.petId == 17106 and (p245.resonance or 0) >= 1) and 0 or ((not v247.spDelta or v247.spDelta >= 0) and 0 or -v247.spDelta);
    end;

    local function currentAbility() -- Line: 1709
        -- upvalues: u179 (ref), u180 (ref), u181 (ref), PetBattleConfig (ref), findUnit (copy)
        if not u179 then
            return nil, nil;
        end;

        if u180 == "ultimate" and u181 then
            local v249 = u179.allies[u181];
            local v250;

            if v249 then
                v250 = PetBattleConfig.GetPet(v249.petId);
            else
                v250 = nil;
            end;

            local v251;

            if v250 then
                v251 = v250.ultimate;
            else
                v251 = nil;
            end;

            return v251, v249;
        end;

        local v252 = findUnit(u179, u179.activeKey);

        if not v252 or v252.side ~= "ally" then
            return nil, nil;
        end;

        local Pet = PetBattleConfig.GetPet(v252.petId);

        if not Pet then
            return nil, v252;
        end;

        local v253 = u180;
        local v254;

        if v252 and v252.enhancedState == "complete_combustion" then
            if v253 == "skill" and Pet.enhancedSkill then
                v254 = Pet.enhancedSkill;
            elseif v253 == "basic" and Pet.enhancedBasic then
                v254 = Pet.enhancedBasic;
            elseif v253 == "skill" then
                v254 = Pet.skill;
            else
                v254 = Pet.basic;
            end;
        elseif v253 == "skill" then
            v254 = Pet.skill;
        else
            v254 = Pet.basic;
        end;

        return v254, v252;
    end;

    local function heartstringTarget(p255, p256) -- Line: 1726
        -- upvalues: PetBattleConfig (ref)
        local v257 = p256;
        local v258 = 0;

        for _, v in ipairs(p255.allies) do
            if v.alive and v.key ~= p256.key then
                local Pet = PetBattleConfig.GetPet(v.petId);
                local v259 = v.petId == 17112 and 3 or (Pet and Pet.role == "Flare" and 2 or 1);

                if v258 < v259 then
                    v257 = v;
                    v258 = v259;
                end;
            end;
        end;

        return v257;
    end;

    local function validTargetsFor(p260) -- Line: 1738
        -- upvalues: u179 (ref), currentAbility (copy)
        if not (u179 and p260) then
            return {};
        end;

        if p260.target == "self" then
            local _, v261 = currentAbility();

            return v261 and { v261.key } or {};
        end;

        local v262 = {};

        if p260.target == "ally_single" or p260.target == "ally_all" then
            local _, v263 = currentAbility();
            local v264;

            if p260.allyEnergy == nil then
                v264 = false;
            else
                v264 = v263 ~= nil;
            end;

            for _, v in ipairs(u179.allies) do
                if v.alive and (not v264 or v.key ~= v263.key) then
                    table.insert(v262, v.key);
                end;
            end;

            if #v262 == 0 and v263 then
                table.insert(v262, v263.key);

                return v262;
            end;
        else
            for _, v in ipairs(u179.enemies) do
                if v.alive then
                    table.insert(v262, v.key);
                end;
            end;
        end;

        return v262;
    end;

    local function ensureValidTarget() -- Line: 1761
        -- upvalues: currentAbility (copy), validTargetsFor (copy), u182 (ref), heartstringTarget (copy), u179 (ref)
        local v265 = currentAbility();
        local v266 = validTargetsFor(v265);

        if #v266 == 0 then
            u182 = nil;

            return;
        end;

        if not table.find(v266, u182) then
            local _, v267 = currentAbility();
            local v268;

            if v265 and (v265.status == "Heartstring" and v267) then
                v268 = heartstringTarget(u179, v267).key;
            else
                v268 = v266[1];
            end;

            u182 = v268;
        end;
    end;

    local function refreshControls() -- Line: 1775
        -- upvalues: u179 (ref), ensureValidTarget (copy), currentAbility (copy), u38 (copy), u182 (ref), u183 (ref), u188 (ref), u178 (copy), findUnit (copy), PetBattleConfig (ref), BattleHudSprites (ref), u148 (copy), u149 (copy), u180 (ref), GameConsole (ref), Color3_fromRGB_ret15 (ref), Color3_new_ret (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret6 (ref), u150 (copy), InventoryChrome (ref), Disabled (ref), u151 (copy), u155 (copy), Secondary (ref), Frame13 (copy), Color3_fromRGB_ret4 (ref), u156 (copy), u125 (copy), Color3_fromRGB_ret2 (ref), u181 (ref), Frame10 (copy), u60 (ref), u57 (copy), u58 (copy), u141 (copy), Color3_fromRGB_ret17 (ref), TextLabel4 (copy), ImageLabel5 (copy), u142 (copy), ImageLabel6 (copy), u143 (copy), PetUiKit (ref), ElementalReactions (ref), Color3_fromRGB_ret3 (ref), Frame11 (copy)
        if not u179 then
            return;
        end;

        ensureValidTarget();
        local v269, v270 = currentAbility();
        local v271;

        if v269 == nil then
            v271 = false;
        else
            v271 = v269.target == "enemy_all" and true or v269.target == "ally_all";
        end;

        local v272;

        if v269 == nil then
            v272 = false;
        else
            v272 = not v271 and (v269.splashMult or 0) > 0;
        end;

        u38.SetTarget(u182, v271, v272);
        local v273 = not (u183 or u188);

        if v273 then
            if u179.status == "active" then
                v273 = not u179.polluxBreath and not u178.IsVisible();
            else
                v273 = false;
            end;
        end;

        local u274 = findUnit(u179, u179.activeKey);
        local u275;

        if v273 then
            if v269 == nil or v270 == nil then
                u275 = false;
            else
                u275 = v270.side == "ally";
            end;
        else
            u275 = v273;
        end;

        local u276;

        if v273 then
            if u274 == nil then
                u276 = false;
            else
                u276 = u274.side == "ally";
            end;
        else
            u276 = v273;
        end;

        local v277;

        if u274 and u274.side == "ally" then
            v277 = PetBattleConfig.GetPet(u274.petId);
        else
            v277 = nil;
        end;

        local u278;

        if u274 == nil then
            u278 = false;
        else
            u278 = u274.enhancedState == "complete_combustion";
        end;

        local v279;

        if u274 and v277 then
            local v280, v281;

            if u274 and (u274.enhancedState == "complete_combustion" and v277.enhancedSkill) then
                v280 = v277.enhancedSkill;
                v281 = true;
            else
                v280 = v277.skill;
                v281 = false;
            end;

            v279 = (v281 and (u274.petId == 17106 and (u274.resonance or 0) >= 1) or (not v280.spDelta or v280.spDelta >= 0)) and 0 or -v280.spDelta;
        else
            v279 = 1;
        end;

        local v282 = v279 <= u179.sp;

        if v277 then
            local v283;

            if u274 and (u274.enhancedState == "complete_combustion" and v277.enhancedBasic) then
                v283 = v277.enhancedBasic;
            else
                v283 = v277.basic;
            end;

            local v284;

            if u274 and (u274.enhancedState == "complete_combustion" and v277.enhancedSkill) then
                v284 = v277.enhancedSkill;
            else
                v284 = v277.skill;
            end;

            BattleHudSprites.Apply(u148.icon, BattleHudSprites.ABILITY[v283.name]);
            BattleHudSprites.Apply(u149.icon, BattleHudSprites.ABILITY[v284.name]);
        end;

        local function paint(p285: table, p286: string, p287: boolean, p288: string, p289) -- Line: 1800
            -- upvalues: u275 (copy), u180 (ref), u276 (copy), GameConsole (ref), u278 (copy), Color3_fromRGB_ret15 (ref), Color3_new_ret (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret14 (ref)
            local v290 = u275 and u180 == p286;
            p285.button.Active = u276;
            p285.button.Selectable = u276;
            local v291;

            if v290 then
                v291 = GameConsole.ACCENT;
            elseif u276 and u278 then
                v291 = Color3_fromRGB_ret15;
            else
                v291 = Color3_new_ret;
            end;

            p285.button.ImageColor3 = v291;
            local v292;

            if v290 then
                if u278 then
                    v292 = Color3_fromRGB_ret16;
                else
                    v292 = Color3_fromRGB_ret9;
                end;
            elseif u276 then
                if u278 then
                    v292 = Color3_fromRGB_ret16;
                else
                    v292 = Color3_fromRGB_ret8;
                end;
            else
                v292 = Color3_fromRGB_ret14;
            end;

            p285.fill.BackgroundColor3 = v292;
            p285.icon.ImageTransparency = u276 and p287 and 0 or 0.5;
            p285.cost.Text = p288;
            p285.cost.TextColor3 = p289;
        end;

        local v293;

        if u278 then
            v293 = Color3_fromRGB_ret15;
        else
            v293 = Color3_fromRGB_ret13;
        end;

        paint(u148, "basic", true, "+1", v293);
        local v294 = v279 == 0 and "0" or "-" .. tostring(v279);
        local v295;

        if v279 == 0 then
            v295 = Color3_fromRGB_ret15;
        elseif v282 then
            v295 = Color3_fromRGB_ret13;
        else
            v295 = Color3_fromRGB_ret6;
        end;

        paint(u149, "skill", v282, v294, v295);

        if u275 then
            u275 = u180 ~= "skill" and true or v282;
        end;

        u150.Active = u275;
        u150.Selectable = u150.Active;
        local v296;

        if u150.Active then
            v296 = InventoryChrome.ButtonColors.Primary;
        else
            v296 = Disabled;
        end;

        u150.ImageColor3 = v296;
        local v297 = u188 and "..." or (u183 and "Wait..." or (not v273 and "" or (u274 and u274.side == "enemy" and "Enemy turn" or (not v269 and "Use" or (u180 == "ultimate" and "Unleash " or "Use ") .. v269.name))));
        u151.Text = v297;
        local math_max_ret = math.max(60, u150.AbsoluteSize.X - 20);
        local v298 = utf8.len(v297) or #v297;
        local v299 = math_max_ret / math.max(1, v298) / 0.6;
        local math_floor_ret = math.floor(v299);
        u151.TextSize = math.clamp(math_floor_ret, 10, 16);
        local rift = u179.rift;
        local v300;

        if rift == nil then
            v300 = false;
        else
            v300 = rift.burstOn == true;
        end;

        u155.Visible = v300;

        if rift and v300 then
            local v301 = (tonumber(rift.burst) or 0) / 100;
            local math_clamp_ret = math.clamp(v301, 0, 1);
            local v302 = math_clamp_ret >= 1;
            local v303 = v302 and u276;
            u155.Active = v303;
            u155.Selectable = v303;
            local v304;

            if v303 then
                v304 = InventoryChrome.ButtonColors.Primary;
            elseif u276 then
                v304 = Secondary;
            else
                v304 = Disabled;
            end;

            u155.ImageColor3 = v304;
            Frame13.Size = UDim2.fromScale(math_clamp_ret, 1);
            local v305;

            if v303 then
                v305 = Color3_new_ret;
            else
                v305 = Color3_fromRGB_ret4;
            end;

            Frame13.BackgroundColor3 = v305;
            local Attribute2 = u155:GetAttribute("KeyboardHint");
            local v306;

            if v302 then
                v306 = (rift.burstName or "Burst") .. ((not Attribute2 or Attribute2 == "") and "" or " · " .. tostring(Attribute2));
            else
                v306 = string.format("Burst %d%%", (math.floor(math_clamp_ret * 100 + 0.5)));
            end;

            u156.Text = v306;
            local math_max_ret2 = math.max(40, u155.AbsoluteSize.X - 14);
            local v307 = utf8.len(v306) or #v306;
            local v308 = math_max_ret2 / math.max(1, v307) / 0.6;
            local math_floor_ret2 = math.floor(v308);
            u156.TextSize = math.clamp(math_floor_ret2, 9, 13);
        end;

        for i, v in ipairs(u125) do
            local v309 = u179.allies[i];

            if v309 then
                local v310 = v309.ultLocked == true;
                local v311 = v309.alive and not v310 and v309.energy >= v309.maxEnergy;
                local v312;

                if v273 then
                    v312 = v309.alive and not v310;
                else
                    v312 = v273;
                end;

                v.ultBtn.Active = v312;
                v.ultBtn.Selectable = v.ultBtn.Active;
                local Attribute2 = v.ultBtn:GetAttribute("KeyboardHint");
                local v313;

                if v309.alive then
                    if v310 then
                        v313 = "COMBUST";
                    elseif v311 then
                        v313 = "Ready";
                    else
                        local string_format = string.format;
                        local v314 = v309.energy / math.max(1, v309.maxEnergy) * 100;
                        v313 = string_format("%d%%", (math.floor(v314)));
                    end;
                else
                    v313 = "";
                end;

                local ultPct = v.ultPct;

                if Attribute2 and (Attribute2 ~= "" and (v309.alive and not v310)) then
                    v313 = v313 .. " · " .. tostring(Attribute2);
                end;

                ultPct.Text = v313;
                local v315;

                if v310 then
                    v315 = Color3_fromRGB_ret15;
                elseif v311 then
                    v315 = GameConsole.ACCENT;
                else
                    v315 = Color3_fromRGB_ret2;
                end;

                v.ultPct.TextColor3 = v315;
                local v316;

                if v310 then
                    v316 = Color3_fromRGB_ret15;
                elseif u180 == "ultimate" and u181 == i then
                    v316 = GameConsole.ACCENT;
                elseif v.pulse then
                    v316 = v.ultFrame.ImageColor3;
                else
                    v316 = Color3_new_ret;
                end;

                v.ultFrame.ImageColor3 = v316;
            else
                v.ultBtn.Active = false;
                v.ultBtn.Selectable = false;
            end;
        end;

        Frame10.Visible = v273 and not u60 and (u274 ~= nil and u274.side == "ally" and true or u180 == "ultimate");
        local u317 = u179 and (tonumber(u179.bloomCores) or 0) or 0;
        local v318;

        if u317 > 0 and u179 ~= nil then
            v318 = u179.status == "active";
        else
            v318 = false;
        end;

        u57.Visible = v318;

        if u57.Visible then
            u58.Text = string.format("BLOOM CORE x%d  |  Hit w/ Lightning or Fire!", u317);
        end;

        if not v269 then
            u141.Text = not u274 and "Battle over" or u274.name .. " is acting";
            u141.TextColor3 = Color3_fromRGB_ret3;
            TextLabel4.Text = "";
            Frame11.Visible = false;

            return;
        end;

        local v319 = u180 == "ultimate" and "Ultimate" or (u180 ~= "skill" and "+1 SP" or (v279 == 0 and "0 SP" or "-" .. tostring(v279) .. " SP"));
        u141.Text = v269.name .. "  ·  " .. v319;
        local v320;

        if u278 and u180 ~= "ultimate" then
            v320 = Color3_fromRGB_ret17;
        else
            v320 = Color3_new_ret;
        end;

        u141.TextColor3 = v320;
        TextLabel4.Text = v269.summary;

        if u180 == "ultimate" and (u181 and u179) then
            u274 = u179.allies[u181];
        end;

        local u321 = false;

        local function setComboTextOnly(p322: string, p323) -- Line: 1894
            -- upvalues: ImageLabel5 (ref), u142 (ref), ImageLabel6 (ref), u143 (ref), u321 (ref)
            ImageLabel5.Visible = false;
            u142.Visible = false;
            ImageLabel6.Visible = false;
            u143.Position = UDim2.fromOffset(0, 0);
            u143.Size = UDim2.fromScale(1, 1);
            u143.Text = p322;
            u143.TextColor3 = p323;
            u321 = true;
        end;

        local function setComboOneIcon(p324: string, p325: string, p326) -- Line: 1904
            -- upvalues: ImageLabel5 (ref), PetUiKit (ref), u142 (ref), ImageLabel6 (ref), u143 (ref), u321 (ref)
            ImageLabel5.Visible = PetUiKit.ApplyIcon(ImageLabel5, p324);
            u142.Visible = false;
            ImageLabel6.Visible = false;
            local v327 = ImageLabel5.Visible and 20 or 0;
            u143.Position = UDim2.fromOffset(v327, 0);
            u143.Size = UDim2.new(1, -v327, 1, 0);
            u143.Text = p325;
            u143.TextColor3 = p326;
            u321 = true;
        end;

        local function setComboEquation(p328: string, p329: string, p330: string, p331) -- Line: 1915
            -- upvalues: PetUiKit (ref), ImageLabel5 (ref), ImageLabel6 (ref), u142 (ref), u143 (ref), u321 (ref)
            local v332 = PetUiKit.ApplyIcon(ImageLabel5, p328);
            local v333 = PetUiKit.ApplyIcon(ImageLabel6, p329);
            ImageLabel5.Visible = v332;
            u142.Visible = v332 and v333;
            ImageLabel6.Visible = v333;
            local v334 = v332 and v333 and 48 or (v332 and 20 or 0);
            u143.Position = UDim2.fromOffset(v334, 0);
            u143.Size = UDim2.new(1, -v334, 1, 0);
            u143.Text = p330;
            u143.TextColor3 = p331;
            u321 = true;
        end;

        if u274 and (u274.side == "ally" and (u179 and (v269.target == "enemy_single" or v269.target == "enemy_all"))) then
            local v335 = findUnit(u179, u182);

            if not (v335 and (v335.side == "enemy" and v335.alive)) then
                for _, v in ipairs(u179.enemies or {}) do
                    if v.alive then
                        v335 = v;
                        break;
                    end;
                end;
            end;

            local function resolveForFoe(p336) -- Line: 1936
                -- upvalues: ElementalReactions (ref), u274 (copy), u317 (copy)
                if not p336 then
                    return nil;
                end;

                local v337 = false;
                local v338 = 0;

                for _, v in ipairs(p336.statuses or {}) do
                    v337 = v.kind == "Freeze" and true or v337;

                    if v.kind == "Entangled" then
                        v338 = v.stacks or 1;
                    end;
                end;

                return ElementalReactions.Resolve(p336.aura, u274.element, {
                    isFrozen = v337,
                    bloomCores = u317,
                    entangleStacks = v338
                });
            end;

            local v339 = resolveForFoe(v335);
            local v342 = (function(p340: any, p341: string) -- Line: 1950, Name: isWeakFoe
                if not p340 or p340.broken then
                    return false;
                end;

                for _, v in ipairs(p340.weaknesses or {}) do
                    if v == p341 then
                        return true;
                    end;
                end;

                for _, v in ipairs(p340.implantedWeaknesses or {}) do
                    if v.element == p341 and (v.turns or 0) > 0 then
                        return true;
                    end;
                end;

                return false;
            end)(v335, u274.element);

            if v339 then
                local v343 = v339.consumeBloomCores and "Nature" or (not (v335 and v335.aura) and "Ice" or v335.aura);
                local v344 = v339.ampMult <= 1 and "" or string.format(" (%.2fx)", v339.ampMult);
                setComboEquation(v343, u274.element, "-> " .. v339.label .. v344 .. (v342 and "  [BREAK]" or ""), v339.color);
            elseif v342 then
                setComboOneIcon(u274.element, "WEAKNESS BREAK MATCH  (Shreds white bar)", Color3_fromRGB_ret4);
            else
                local v345 = nil;
                local v346 = nil;

                if v269.target == "enemy_single" then
                    for _, v in ipairs(u179.enemies or {}) do
                        if v.alive and v ~= v335 then
                            local v347 = resolveForFoe(v);

                            if v347 then
                                v346 = v347;
                                v345 = v;
                                break;
                            end;
                        end;
                    end;
                end;

                if v345 and v346 then
                    setComboEquation(v346.consumeBloomCores and "Nature" or (not v345.aura and "Ice" or v345.aura), u274.element, "Tip: Tap " .. v345.name .. " -> " .. v346.label, v346.color);
                elseif u179.sp <= 0 then
                    ImageLabel5.Visible = false;
                    u142.Visible = false;
                    ImageLabel6.Visible = false;
                    u143.Position = UDim2.fromOffset(0, 0);
                    u143.Size = UDim2.fromScale(1, 1);
                    u143.Text = "Tip: Out of SP - use Basic (+1 SP) to recharge!";
                    u143.TextColor3 = Color3_fromRGB_ret13;
                    u321 = true;
                else
                    local v348 = false;

                    for _, v in ipairs(u179.allies or {}) do
                        if v.alive and (v.energy >= v.maxEnergy and not v.ultLocked) then
                            v348 = true;
                            break;
                        end;
                    end;

                    if v348 and u180 ~= "ultimate" then
                        local ACCENT = GameConsole.ACCENT;
                        ImageLabel5.Visible = false;
                        u142.Visible = false;
                        ImageLabel6.Visible = false;
                        u143.Position = UDim2.fromOffset(0, 0);
                        u143.Size = UDim2.fromScale(1, 1);
                        u143.Text = "Tip: Ultimate READY - tap a glowing portrait anytime!";
                        u143.TextColor3 = ACCENT;
                        u321 = true;
                    elseif ElementalReactions.IsAuraElement(u274.element) then
                        setComboOneIcon(u274.element, "Applies " .. u274.element .. " Aura (combo w/ next pet!)", Color3_fromRGB_ret3);
                    end;
                end;
            end;
        elseif u179 and u179.sp <= 0 then
            ImageLabel5.Visible = false;
            u142.Visible = false;
            ImageLabel6.Visible = false;
            u143.Position = UDim2.fromOffset(0, 0);
            u143.Size = UDim2.fromScale(1, 1);
            u143.Text = "Tip: Out of SP - use Basic (+1 SP) to recharge!";
            u143.TextColor3 = Color3_fromRGB_ret13;
            u321 = true;
        end;

        Frame11.Visible = u321;
    end;

    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 2008
        -- upvalues: layoutHud (copy), refreshControls (copy)
        layoutHud();
        refreshControls();
    end);
    local Color3_fromRGB_ret22 = Color3.fromRGB(255, 92, 92);
    local Color3_fromRGB_ret23 = Color3.fromRGB(104, 18, 32);
    local Color3_fromRGB_ret24 = Color3.fromRGB(255, 186, 176);
    local u349 = nil;

    local function paintHeader(p350: any, p351: string?, p352: string) -- Line: 2020
        -- upvalues: findUnit (copy), u179 (ref), ChatFill (copy), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret9 (ref), u43 (copy), ImageLabel (copy), setPetFace (ref), ItemTint (ref), u349 (ref), GameConsole (ref), u42 (copy)
        local v353 = findUnit(p350, p351) or findUnit(u179, p351);
        local v354;

        if v353 == nil then
            v354 = false;
        else
            v354 = v353.side == "enemy";
        end;

        local v355;

        if v354 then
            v355 = Color3_fromRGB_ret11;
        else
            v355 = Color3_fromRGB_ret9;
        end;

        ChatFill.BackgroundColor3 = v355;
        u43.Text = p352;
        ImageLabel.Visible = v353 ~= nil;

        if v353 then
            setPetFace(ImageLabel, v353.petId, v354);
        else
            ItemTint.ClearAnim(ImageLabel);
        end;

        if p351 ~= u349 then
            u349 = p351;
            GameConsole.Pop(u42, 1.08);
        end;
    end;

    local function markActor(p356: string?) -- Line: 2039
        -- upvalues: u38 (copy), u127 (copy), u126 (copy), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret17 (ref), findUnit (copy), u179 (ref), Color3_new_ret (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret8 (ref), Frame (copy), positionRail (copy), u125 (copy), placeCard (copy)
        u38.SetActor(p356);
        local v357;

        if p356 then
            v357 = table.find(u127, p356);
        else
            v357 = nil;
        end;

        if v357 and v357 > 1 then
            table.remove(u127, v357);
            table.insert(u127, 1, p356);
        end;

        for i, v in ipairs(u127) do
            local v358 = u126[v];

            if v358 then
                if v == "cycle_end" then
                    v358.frame.ImageColor3 = Color3_fromRGB_ret12;
                    v358.fill.BackgroundColor3 = Color3.fromRGB(78, 56, 18);
                    v358.name.TextColor3 = Color3_fromRGB_ret4;
                elseif v == "hazard" then
                    v358.frame.ImageColor3 = Color3_fromRGB_ret22;
                    v358.fill.BackgroundColor3 = Color3_fromRGB_ret23;
                    v358.name.TextColor3 = Color3_fromRGB_ret24;
                elseif v == "combustion_countdown" then
                    v358.frame.ImageColor3 = Color3_fromRGB_ret15;
                    v358.fill.BackgroundColor3 = Color3_fromRGB_ret16;
                    v358.name.TextColor3 = Color3_fromRGB_ret17;
                else
                    local v359 = i == 1;
                    local v360 = findUnit(u179, v);
                    local v361;

                    if v360 == nil then
                        v361 = false;
                    else
                        v361 = v360.side == "enemy";
                    end;

                    local v362;

                    if v359 then
                        v362 = Color3_fromRGB_ret12;
                    else
                        v362 = Color3_new_ret;
                    end;

                    v358.frame.ImageColor3 = v362;
                    local v363;

                    if v361 then
                        if v359 then
                            v363 = Color3_fromRGB_ret11;
                        else
                            v363 = Color3_fromRGB_ret10;
                        end;
                    elseif v359 then
                        v363 = Color3_fromRGB_ret9;
                    else
                        v363 = Color3_fromRGB_ret8;
                    end;

                    v358.fill.BackgroundColor3 = v363;
                    local v364;

                    if v359 then
                        v364 = Color3_fromRGB_ret4;
                    else
                        v364 = Color3_new_ret;
                    end;

                    v358.name.TextColor3 = v364;
                end;
            end;
        end;

        if Frame.AbsoluteSize.X > 0 then
            positionRail(true);
        end;

        for i, v in ipairs(u125) do
            local v365 = u179 and u179.allies[i];
            local v366;

            if v365 == nil or v365.key ~= p356 then
                v366 = false;
            else
                v366 = v365.alive;
            end;

            local v367;

            if v365 == nil or v365.enhancedState ~= "complete_combustion" then
                v367 = false;
            else
                v367 = v365.alive;
            end;

            local v368;

            if v366 then
                if v367 then
                    v368 = Color3_fromRGB_ret15;
                else
                    v368 = Color3_fromRGB_ret12;
                end;
            elseif v367 then
                v368 = Color3_fromRGB_ret15;
            else
                v368 = Color3_new_ret;
            end;

            v.frame.ImageColor3 = v368;

            if v.raised ~= v366 then
                v.raised = v366;
                placeCard(v, true);
            end;
        end;
    end;

    local function showTurn(p369: any, p370: string?) -- Line: 2090
        -- upvalues: findUnit (copy), u179 (ref), paintHeader (copy)
        local v371 = findUnit(p369, p370) or findUnit(u179, p370);

        if not (v371 and (p369 and p369.status == "active")) then
            paintHeader(p369, nil, p369 and p369.status == "won" and "Victory!" or "Battle over");

            return;
        end;

        local v372;

        if v371.side == "ally" then
            v372 = "Your move · " .. v371.name;
        else
            v372 = v371.name .. " acts";
        end;

        paintHeader(p369, p370, v372);
    end;

    local function showMove(p373: any, p374: string?, p375: string) -- Line: 2099
        -- upvalues: findUnit (copy), u179 (ref), paintHeader (copy)
        local v376 = findUnit(p373, p374) or findUnit(u179, p374);

        if v376 then
            p375 = v376.name .. ": " .. p375;
        end;

        paintHeader(p373, p374, p375);
    end;

    local function renderSnapshot(p377) -- Line: 2104
        -- upvalues: u44 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret3 (ref), showTurn (ref), u153 (copy), u154 (copy), BattleHudSprites (ref), u127 (copy), u126 (copy), GameConsole (ref), Frame8 (copy), Color3_fromRGB_ret8 (ref), u194 (ref), fitLabel (ref), Color3_new_ret (ref), Color3_fromRGB_ret12 (ref), PetUiKit (ref), u9 (ref), UI_RECTS (ref), UI_SHEET (ref), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref), setPetFace (ref), layoutHud (copy), markActor (copy), u125 (copy), PetBattleConfig (ref), Color3_fromRGB_ret14 (ref), GuiService (ref), u59 (ref), TweenService (ref), Color3_fromRGB_ret5 (ref), paintStatuses (copy), u8 (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret2 (ref), refreshControls (copy), currentAbility (copy), u38 (copy), u182 (ref)
        if p377.cycleLimit then
            local v378 = tonumber(p377.cyclesLeft) or 0;
            local v379 = tonumber(p377.cycleStarTarget) or 5;
            local v380;

            if typeof(p377.trainerName) == "string" then
                v380 = string.match(p377.trainerName, "Floor %d+");
            else
                v380 = nil;
            end;

            local v381 = (p377.waveCount or 1) <= 1 and "" or string.format("  ·  Wave %d/%d", p377.wave or 1, p377.waveCount);
            local v382 = not p377.turbulence and "" or string.format("  ·  %s x%d", p377.turbulence.name, p377.turbulenceStacks or 0);
            u44.Text = string.format("%sCycles Left: %d%s%s", not v380 and "" or v380 .. "  ·  ", v378, v381, v382);
            local v383;

            if v379 <= v378 then
                v383 = Color3_fromRGB_ret4;
            else
                v383 = Color3_fromRGB_ret6;
            end;

            u44.TextColor3 = v383;
        else
            u44.Text = string.format("vs. %s  ·  Turn %d", p377.trainerName or "Trainer", (math.max(1, p377.turnsTaken + 1)));
            u44.TextColor3 = Color3_fromRGB_ret3;
        end;

        showTurn(p377, p377.activeKey);
        u153.Text = string.format("SP %d/%d", p377.sp, p377.maxSp);

        for i, v in ipairs(u154) do
            local v384;

            if i <= p377.sp then
                v384 = BattleHudSprites.HUD.SP_LIT;
            else
                v384 = BattleHudSprites.HUD.SP_EMPTY;
            end;

            BattleHudSprites.Apply(v, v384);
        end;

        table.clear(u127);
        local v385 = {};

        for i, v in ipairs(p377.actionOrder) do
            local key = v.key;
            local v386 = v.key == p377.activeKey;
            local v387 = v.side == "cycle";
            local v388 = v.side == "hazard";
            local v389 = v.side == "countdown";
            v385[key] = true;
            u127[i] = key;
            local v390 = u126[key];

            if not v390 then
                local v391 = GameConsole.Box("ImageLabel", Frame8, key, Color3_fromRGB_ret8, 0);
                local v392;

                if u194 then
                    v392 = UDim2.fromOffset((i - 1) * 48, 0);
                else
                    v392 = UDim2.fromOffset(0, (i - 1) * 43);
                end;

                v391.Position = v392;
                local ChatFill2 = v391:FindFirstChild("ChatFill");
                local ImageLabel9 = Instance.new("ImageLabel");
                ImageLabel9.BackgroundTransparency = 1;
                ImageLabel9.ZIndex = 2;
                ImageLabel9.Parent = v391;
                local v393 = fitLabel(v391, "Now", 11, Color3_fromRGB_ret4);
                v393.Position = UDim2.fromOffset(44, 8);
                v393.Size = UDim2.new(1, -60, 0, 13);
                v393.Text = "NOW";
                v393.ZIndex = 2;
                local v394 = fitLabel(v391, "PetName", 13, Color3_new_ret);
                v394.ZIndex = 2;
                local v395 = fitLabel(v391, "Av", 12, Color3_fromRGB_ret3);
                v395.AnchorPoint = Vector2.new(1, 0);
                v395.Position = UDim2.new(1, -14, 0, 11);
                v395.Size = UDim2.fromOffset(30, 15);
                v395.TextXAlignment = Enum.TextXAlignment.Right;
                v395.ZIndex = 2;
                v390 = {
                    frame = v391,
                    fill = ChatFill2,
                    portrait = ImageLabel9,
                    name = v394,
                    now = v393,
                    av = v395
                };
                u126[key] = v390;
            end;

            if v387 then
                v390.frame.ImageColor3 = Color3_fromRGB_ret12;
                v390.fill.BackgroundColor3 = Color3.fromRGB(78, 56, 18);
                v390.name.Text = v.name;
                v390.name.TextColor3 = Color3_fromRGB_ret4;
                v390.av.Text = tostring(v.av);

                if not PetUiKit.ApplyIcon(v390.portrait, v.element or "Fire") then
                    local v396 = u9[v.element] or UI_RECTS.EL_FIRE;
                    local portrait = v390.portrait;
                    local x = v396.x;
                    local y = v396.y;
                    local w = v396.w;
                    local h = v396.h;
                    portrait.Image = UI_SHEET;
                    portrait.ImageRectOffset = Vector2.new(x, y);
                    portrait.ImageRectSize = Vector2.new(w, h);
                    portrait.ResampleMode = Enum.ResamplerMode.Pixelated;
                end;
            elseif v388 then
                if v390.name.Text ~= v.name and v390.name.Text ~= "" then
                    GameConsole.Pop(v390.frame, 1.12);
                end;

                v390.frame.ImageColor3 = Color3_fromRGB_ret22;
                v390.fill.BackgroundColor3 = Color3_fromRGB_ret23;
                v390.name.Text = v.name;
                v390.name.TextColor3 = Color3_fromRGB_ret24;
                v390.av.Text = tostring(v.av);
                v390.av.TextColor3 = Color3_fromRGB_ret24;

                if not PetUiKit.ApplyIcon(v390.portrait, v.element or "Fire") then
                    local v397 = u9[v.element] or UI_RECTS.EL_FIRE;
                    local portrait = v390.portrait;
                    local x = v397.x;
                    local y = v397.y;
                    local w = v397.w;
                    local h = v397.h;
                    portrait.Image = UI_SHEET;
                    portrait.ImageRectOffset = Vector2.new(x, y);
                    portrait.ImageRectSize = Vector2.new(w, h);
                    portrait.ResampleMode = Enum.ResamplerMode.Pixelated;
                end;
            elseif v389 then
                v390.frame.ImageColor3 = Color3_fromRGB_ret15;
                v390.fill.BackgroundColor3 = Color3_fromRGB_ret16;
                v390.name.Text = "COMBUSTION";
                v390.name.TextColor3 = Color3_fromRGB_ret17;
                v390.av.Text = tostring(v.av);
                v390.av.TextColor3 = Color3_fromRGB_ret17;
                BattleHudSprites.Apply(v390.portrait, BattleHudSprites.STATUS.Combustion);
            else
                local v398 = v.side == "enemy";
                local v399;

                if v386 then
                    v399 = Color3_fromRGB_ret12;
                else
                    v399 = Color3_new_ret;
                end;

                v390.frame.ImageColor3 = v399;
                local v400;

                if v398 then
                    if v386 then
                        v400 = Color3_fromRGB_ret11;
                    else
                        v400 = Color3_fromRGB_ret10;
                    end;
                elseif v386 then
                    v400 = Color3_fromRGB_ret9;
                else
                    v400 = Color3_fromRGB_ret8;
                end;

                v390.fill.BackgroundColor3 = v400;
                v390.name.Text = v.name;
                local v401;

                if v386 then
                    v401 = Color3_fromRGB_ret4;
                else
                    v401 = Color3_new_ret;
                end;

                v390.name.TextColor3 = v401;
                v390.av.Text = tostring(v.av);
                v390.av.TextColor3 = Color3_fromRGB_ret3;
                setPetFace(v390.portrait, v.petId, v398);
            end;
        end;

        for i, v in pairs(u126) do
            if not v385[i] then
                v.frame:Destroy();
                u126[i] = nil;
            end;
        end;

        layoutHud();
        markActor(p377.activeKey);
        local v402 = u125[1].frame.AbsoluteSize.Y >= 90;

        for i = 1, PetBattleConfig.MAX_LEASH_SLOTS do
            local v403 = p377.allies[i];
            local u404 = u125[i];
            local v405;

            if v403 and u404 then
                u404.frame.Visible = true;
                setPetFace(u404.portrait, v403.petId, false);
                u404.portrait.ImageTransparency = v403.alive and 0 or 0.65;
                u404.ko.Visible = not v403.alive;
                local v406;

                if v403.alive then
                    v406 = Color3_fromRGB_ret8;
                else
                    v406 = Color3_fromRGB_ret14;
                end;

                u404.fill.BackgroundColor3 = v406;
                local v407 = u9[v403.element];

                if v407 then
                    local elIcon = u404.elIcon;
                    local x = v407.x;
                    local y = v407.y;
                    local w = v407.w;
                    local h = v407.h;
                    elIcon.Image = UI_SHEET;
                    elIcon.ImageRectOffset = Vector2.new(x, y);
                    elIcon.ImageRectSize = Vector2.new(w, h);
                    elIcon.ResampleMode = Enum.ResamplerMode.Pixelated;
                end;

                u404.nameLbl.Text = v403.name;
                local v408;

                if v403.alive then
                    v408 = Color3_new_ret;
                else
                    v408 = Color3_fromRGB_ret3;
                end;

                u404.nameLbl.TextColor3 = v408;
                local v409 = v403.hp / math.max(1, v403.maxHp);
                local math_clamp_ret = math.clamp(v409, 0, 1);
                local Scale = u404.hpFill.Size.X.Scale;

                if GuiService.ReducedMotionEnabled or math.abs(math_clamp_ret - Scale) < 0.002 then
                    u404.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);
                    u404.hpChip.Size = UDim2.fromScale(math_clamp_ret, 1);
                elseif math_clamp_ret < Scale then
                    u404.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);

                    if u404.hpChip.Size.X.Scale < Scale then
                        u404.hpChip.Size = UDim2.fromScale(Scale, 1);
                    end;

                    u404.hpChipToken = u404.hpChipToken + 1;
                    local hpChipToken = u404.hpChipToken;
                    task.delay(0.14 / u59, function() -- Line: 2248
                        -- upvalues: u404 (copy), hpChipToken (copy), TweenService (ref), u59 (ref), math_clamp_ret (copy)
                        if u404.hpChipToken ~= hpChipToken or not u404.hpChip.Parent then
                            return;
                        end;

                        TweenService:Create(u404.hpChip, TweenInfo.new(0.38 / u59, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Size = UDim2.fromScale(math_clamp_ret, 1)
                        }):Play();
                    end);
                else
                    TweenService:Create(u404.hpFill, TweenInfo.new(0.18), {
                        Size = UDim2.fromScale(math_clamp_ret, 1)
                    }):Play();
                    TweenService:Create(u404.hpChip, TweenInfo.new(0.18), {
                        Size = UDim2.fromScale(math_clamp_ret, 1)
                    }):Play();
                end;

                local v410;

                if math_clamp_ret <= 0.3 then
                    v410 = Color3_fromRGB_ret6;
                else
                    v410 = Color3_fromRGB_ret5;
                end;

                u404.hpFill.BackgroundColor3 = v410;
                local v411 = v403.shield / math.max(1, v403.maxHp);
                local math_clamp_ret2 = math.clamp(v411, 0, 1);
                TweenService:Create(u404.shieldFill, TweenInfo.new(0.2), {
                    Size = UDim2.fromScale(math_clamp_ret2, 1)
                }):Play();
                u404.hpText.Text = not v403.alive and "KO" or string.format("%d/%d", v403.hp, v403.maxHp) .. (v403.shield <= 0 and "" or " +" .. tostring(v403.shield));
                paintStatuses(u404.statusRow, v403, v402 and 16 or 14);
                local Pet = PetBattleConfig.GetPet(v403.petId);
                local v412;

                if Pet then
                    v412 = BattleHudSprites.ABILITY[Pet.ultimate.name];
                else
                    v412 = nil;
                end;

                BattleHudSprites.Apply(u404.ultIcon, v412);
                local v413 = v403.ultLocked == true;
                local v414 = v403.alive and not v413 and v403.energy >= v403.maxEnergy;
                local v415;

                if v403.alive then
                    local v416 = v403.energy / math.max(1, v403.maxEnergy);
                    v415 = math.clamp(v416, 0, 1);
                else
                    v415 = 0;
                end;

                local v417;

                if v414 then
                    v417 = BattleHudSprites.HUD.ULT_READY;
                else
                    v417 = BattleHudSprites.HUD.ULT_IDLE;
                end;

                BattleHudSprites.Apply(u404.ultFrame, v417);
                local v418;

                if v413 then
                    v418 = Color3_fromRGB_ret15;
                else
                    v418 = u8[v403.element] or Color3_fromRGB_ret13;
                end;

                u404.ultFill.BackgroundColor3 = v418;
                TweenService:Create(u404.ultFill, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                    Size = UDim2.fromScale(1, v413 and 1 or v415)
                }):Play();
                u404.ultIcon.ImageTransparency = v414 and 0 or (v413 and 0.25 or (v403.alive and 0.3 or 0.7));
                local v419;

                if v413 then
                    v419 = Color3_fromRGB_ret15;
                elseif v414 then
                    v419 = GameConsole.ACCENT;
                else
                    v419 = Color3_fromRGB_ret2;
                end;

                u404.ultPct.TextColor3 = v419;

                if v414 and not (u404.pulse or GuiService.ReducedMotionEnabled) then
                    local v420 = TweenService:Create(u404.ultFrame, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                        ImageColor3 = Color3.fromRGB(200, 255, 150)
                    });
                    u404.pulse = v420;
                    v420:Play();
                    v405 = i;
                elseif v414 or not u404.pulse then
                    v405 = i;
                else
                    u404.pulse:Cancel();
                    u404.pulse = nil;
                    local v421;

                    if v413 then
                        v421 = Color3_fromRGB_ret15;
                    else
                        v421 = Color3_new_ret;
                    end;

                    u404.ultFrame.ImageColor3 = v421;
                    v405 = i;
                end;
            elseif u404 then
                u404.frame.Visible = false;
                v405 = i;
            else
                v405 = i;
            end;
        end;

        refreshControls();
        local v422 = currentAbility();
        local v423;

        if v422 == nil then
            v423 = false;
        else
            v423 = v422.target == "enemy_all" and true or v422.target == "ally_all";
        end;

        local v424;

        if v422 == nil then
            v424 = false;
        else
            v424 = not v423 and (v422.splashMult or 0) > 0;
        end;

        u38.SyncState(p377, u182, v423, v424);
    end;

    local function slideHudAway() -- Line: 2295
        -- upvalues: GuiService (ref), Frame (copy), u66 (ref), u67 (ref), u64 (ref), u65 (ref), CanvasGroup (copy), u56 (copy), u57 (copy), u42 (copy), u47 (copy), u50 (copy), u53 (copy), TextButton (copy), Frame7 (copy), Frame9 (copy), Frame10 (copy), TweenService (ref), u178 (copy)
        if GuiService.ReducedMotionEnabled then
            Frame.Visible = false;

            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        u66 = u66 + 1;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        u64 = 0;
        u65 = 0;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Visible = false;
        u56.Close();
        u57.Visible = false;

        for i, v in pairs({
            [u42] = UDim2.fromOffset(0, -120),
            [u47] = UDim2.fromOffset(0, -120),
            [u50] = UDim2.fromOffset(0, -120),
            [u53] = UDim2.fromOffset(0, -120),
            [TextButton] = UDim2.fromOffset(0, -120),
            [Frame7] = UDim2.fromOffset(-320, 0),
            [Frame9] = UDim2.fromOffset(0, 260),
            [Frame10] = UDim2.fromOffset(0, 320)
        }) do
            TweenService:Create(i, TweenInfo_new_ret, {
                Position = i.Position + v
            }):Play();
        end;

        task.delay(0.3, function() -- Line: 2313
            -- upvalues: u178 (ref), Frame (ref)
            if u178.IsVisible() then
                Frame.Visible = false;
            end;
        end);
    end;

    local function showResultCard(p425) -- Line: 2318
        -- upvalues: u188 (ref), u75 (ref), DialogMotion (ref), u76 (copy), Frame4 (copy), u56 (copy), u57 (copy), paintTopControls (copy), u66 (ref), u67 (ref), u64 (ref), u65 (ref), CanvasGroup (copy), u38 (copy), slideHudAway (copy), u178 (copy)
        u188 = false;
        u75 = false;
        DialogMotion.Stop(u76);
        Frame4.Visible = false;
        u56.Close();
        u57.Visible = false;
        paintTopControls();
        u66 = u66 + 1;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        u64 = 0;
        u65 = 0;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Visible = false;

        if p425.outcome == "win" then
            u38.PlayVictory("ally");
        elseif p425.outcome == "loss" then
            u38.PlayVictory("enemy");
        end;

        slideHudAway();
        u178.Show(p425);
    end;

    local function applyLiveVital(p426) -- Line: 2336
        -- upvalues: u38 (copy), u125 (copy), GuiService (ref), u59 (ref), TweenService (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret14 (ref)
        if typeof(p426) ~= "table" then
            return;
        end;

        u38.ApplyLiveVital(p426);

        if typeof(p426.target) ~= "string" then
            return;
        end;

        local v427 = tonumber(string.match(p426.target, "^ally_(%d+)$"));
        local u428;

        if v427 then
            u428 = u125[v427];
        else
            u428 = nil;
        end;

        if not (u428 and u428.frame.Visible) then
            return;
        end;

        local v429 = tonumber(p426.maxHp) or 1;
        local math_max_ret = math.max(1, v429);

        if tonumber(p426.hpAfter) then
            local v430 = tonumber(p426.hpAfter);
            local math_floor_ret = math.floor(v430);
            local math_max_ret2 = math.max(0, math_floor_ret);
            local v431 = tonumber(p426.shieldAfter) or 0;
            local math_floor_ret2 = math.floor(v431);
            local math_max_ret3 = math.max(0, math_floor_ret2);
            local v432;

            if p426.aliveAfter == nil then
                v432 = math_max_ret2 > 0;
            else
                v432 = p426.aliveAfter == true;
            end;

            local math_clamp_ret = math.clamp(math_max_ret2 / math_max_ret, 0, 1);
            local Scale = u428.hpFill.Size.X.Scale;

            if GuiService.ReducedMotionEnabled then
                u428.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);
                u428.hpChip.Size = UDim2.fromScale(math_clamp_ret, 1);
            elseif math_clamp_ret < Scale - 0.002 then
                u428.hpFill.Size = UDim2.fromScale(math_clamp_ret, 1);

                if u428.hpChip.Size.X.Scale < Scale then
                    u428.hpChip.Size = UDim2.fromScale(Scale, 1);
                end;

                u428.hpChipToken = u428.hpChipToken + 1;
                local hpChipToken = u428.hpChipToken;
                task.delay(0.14 / u59, function() -- Line: 2360
                    -- upvalues: u428 (copy), hpChipToken (copy), TweenService (ref), u59 (ref), math_clamp_ret (copy)
                    if u428.hpChipToken ~= hpChipToken or not u428.hpChip.Parent then
                        return;
                    end;

                    TweenService:Create(u428.hpChip, TweenInfo.new(0.38 / u59, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.fromScale(math_clamp_ret, 1)
                    }):Play();
                end);
            else
                TweenService:Create(u428.hpFill, TweenInfo.new(0.16), {
                    Size = UDim2.fromScale(math_clamp_ret, 1)
                }):Play();
                TweenService:Create(u428.hpChip, TweenInfo.new(0.16), {
                    Size = UDim2.fromScale(math_clamp_ret, 1)
                }):Play();
            end;

            local v433;

            if math_clamp_ret <= 0.3 then
                v433 = Color3_fromRGB_ret6;
            else
                v433 = Color3_fromRGB_ret5;
            end;

            u428.hpFill.BackgroundColor3 = v433;
            local math_clamp_ret2 = math.clamp(math_max_ret3 / math_max_ret, 0, 1);
            TweenService:Create(u428.shieldFill, TweenInfo.new(0.12), {
                Size = UDim2.fromScale(math_clamp_ret2, 1)
            }):Play();
            u428.hpText.Text = not v432 and "KO" or string.format("%d/%d", math_max_ret2, math_max_ret) .. (math_max_ret3 <= 0 and "" or " +" .. tostring(math_max_ret3));

            if not v432 then
                u428.ko.Visible = true;
                u428.portrait.ImageTransparency = 0.65;
                u428.fill.BackgroundColor3 = Color3_fromRGB_ret14;
            end;
        end;

        if tonumber(p426.energyAfter) and tonumber(p426.maxEnergy) then
            local v434 = tonumber(p426.energyAfter);
            local v435 = tonumber(p426.maxEnergy);
            local v436 = v434 / math.max(1, v435);
            local math_clamp_ret = math.clamp(v436, 0, 1);
            TweenService:Create(u428.ultFill, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Size = UDim2.fromScale(1, math_clamp_ret)
            }):Play();
        end;
    end;

    local function playTurnEvents(p437: any, u438: number) -- Line: 2386
        -- upvalues: u41 (copy), u38 (copy), u191 (ref), Frame (copy), Frame7 (copy), u64 (ref), u65 (ref), findUnit (copy), u179 (ref), GameAudio (ref), u59 (ref), playCutIn (copy), markActor (copy), showTurn (ref), showMove (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret6 (ref), u60 (ref), u75 (ref), u56 (copy), PetBattleConfig (ref), EnemyBestiary (ref), u182 (ref), paintHeader (copy), Color3_fromRGB_ret4 (ref), u39 (ref), addTurnDamage (copy), applyLiveVital (copy), ElementalReactions (ref), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret3 (ref), u126 (copy), GameConsole (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret2 (ref), u180 (ref), u181 (ref), renderSnapshot (copy)
        local v439 = p437.events or {};
        local polluxBreath = p437.polluxBreath;

        if not polluxBreath then
            u41.Reset();
        end;

        local v440 = {};
        local u441 = false;

        local function recovery() -- Line: 2392
            -- upvalues: u38 (ref), u441 (ref), u438 (copy), u191 (ref), Frame (ref), Frame7 (ref)
            u38.WaitForRecovery();

            if u441 and u438 == u191 then
                Frame.Visible = true;
                u441 = false;
            end;

            if u438 == u191 then
                Frame7.Visible = true;
            end;
        end;

        for i, v in ipairs(v439) do
            if u438 ~= u191 then
                return;
            end;

            if v.kind == "turn" or (v.kind == "attack" or (v.kind == "counter" or (v.kind == "ultimate" or (v.kind == "wave" or v.kind == "team_swap")))) then
                u38.WaitForRecovery();

                if u441 and u438 == u191 then
                    Frame.Visible = true;
                    u441 = false;
                end;

                if u438 == u191 then
                    Frame7.Visible = true;
                end;

                if u438 ~= u191 then
                    return;
                end;
            end;

            if v.kind == "ultimate" then
                table.clear(v440);

                if typeof(v.actor) == "string" and string.sub(v.actor, 1, 5) == "ally_" then
                    u64 = 0;
                    u65 = 0;
                end;

                Frame.Visible = false;
                local v442 = findUnit(u179, v.actor);

                if v.ultStyle == "pollux_eclipse" then
                    u441 = true;
                else
                    u441 = false;
                end;

                GameAudio.DuckBattleMusic(0.36, not u441 and 1.08 or 5.05 / u59);

                if not u441 then
                    GameAudio.Play("BattleUltimate");
                    playCutIn(v442, v);
                end;

                if u438 ~= u191 then
                    return;
                end;

                u38.PlayUltimate(v, v.target);

                if u438 ~= u191 then
                    return;
                end;

                if not u441 then
                    Frame.Visible = true;
                end;
            elseif v.kind == "turn" then
                table.clear(v440);
                markActor(v.actor);
                showTurn(p437, v.actor);
                task.wait((math.max(0.015, 0.35 / u59)));
            elseif v.kind == "wave_entry" then
                table.clear(v440);
                u64 = 0;
                u65 = 0;
                showMove(p437, v.actor, v.ability or "Meteoric Entry");
                u38.PlayWaveEntry(v.actor, v.element, v.label);
                task.wait((math.max(0.015, 0.32 / u59)));
            elseif v.kind == "advance" or v.kind == "delay" then
                local v443;

                if v.kind == "advance" then
                    v443 = Color3_fromRGB_ret13;
                else
                    v443 = Color3_fromRGB_ret6;
                end;

                u38.PlayStatusFloat(v.target, v.label or "", v443);
                task.wait((math.max(0.015, 0.2 / u59)));
            elseif v.kind == "counter" and (v.petId == 17116 and v.echoCount) then
                u64 = 0;
                u65 = 0;
                showMove(p437, v.actor, "Scarlet Echo  x" .. tostring(v.echoCount));
                u38.PlayScarletEcho(v.actor, v.target, v.echoCount);
            elseif v.kind == "counter" and v.ability == "Maestro\'s Encore" then
                u64 = 0;
                u65 = 0;
                showMove(p437, v.actor, "Maestro\'s Encore");
                GameAudio.Play("BattleSlash");
                u38.PlayHatEncore(v.actor, v.target);
            elseif v.kind == "attack" or v.kind == "counter" then
                table.clear(v440);

                if typeof(v.actor) == "string" and string.sub(v.actor, 1, 5) == "ally_" then
                    u64 = 0;
                    u65 = 0;
                end;

                if polluxBreath and (polluxBreath.actor == v.actor and v.breathStep == polluxBreath.step) then
                    u41.Open(polluxBreath.step, polluxBreath.cost);

                    if u60 or (u75 or u56.IsOpen()) then
                        u41.Stop();
                    end;
                end;

                showMove(p437, v.actor, v.breathStep == 2 and "Undertow Surge" or (v.breathStep == 3 and "Violet Torrent" or (v.ability or "Attack")));
                local v444 = findUnit(u179, v.actor) or findUnit(p437, v.actor);
                local v445;

                if v444 and v444.side == "ally" then
                    v445 = PetBattleConfig.GetPet(v444.petId);
                else
                    v445 = nil;
                end;

                local v446;

                if v444 and v444.side == "enemy" then
                    v446 = EnemyBestiary.Get(v444.petId);

                    if not v446 then
                        v446 = PetBattleConfig.Trainer(u179 and u179.trainerId).enemies[v444.slot];
                    end;
                else
                    v446 = nil;
                end;

                local v447;

                if v445 == nil or v445.enhancedSkill == nil then
                    v447 = false;
                else
                    v447 = v.ability == v445.enhancedSkill.name;
                end;

                local v448;

                if v445 == nil or v445.enhancedBasic == nil then
                    v448 = false;
                else
                    v448 = v.ability == v445.enhancedBasic.name;
                end;

                local v449;

                if v445 then
                    if v447 then
                        v449 = v445.enhancedSkill;
                    elseif v448 then
                        v449 = v445.enhancedBasic;
                    elseif v.ability == v445.skill.name then
                        v449 = v445.skill;
                    else
                        v449 = v445.basic;
                    end;
                elseif v446 then
                    if v.ability == v446.special.name then
                        v449 = v446.special;
                    else
                        v449 = v446.basic;
                    end;
                else
                    v449 = nil;
                end;

                local v450;

                if v.kind == "attack" and v449 ~= nil then
                    v450 = (v449.mult or 0) <= 0;
                else
                    v450 = false;
                end;

                local v451;

                if v445 then
                    v451 = v.ability == v445.basic.name and true or v448;
                elseif v446 then
                    v451 = v.ability == v446.basic.name;
                else
                    v451 = false;
                end;

                local v452 = v439[i + 1];
                local target = v.target;

                if target then
                    v452 = target;
                elseif v452 then
                    if v452.actor == v.actor then
                        v452 = v452.target;
                    else
                        v452 = false;
                    end;
                end;

                if v444 and (v444.petId == 17112 and Frame.AbsoluteSize.Y < 430) then
                    Frame7.Visible = false;
                end;

                u38.PlayAttack(v.actor, v452, v.element, v450, not v451, v.ability, v.breathStep);
            elseif v.kind == "summon" then
                showMove(p437, v.actor, v.label or "Reinforcement!");
                u38.SyncState(p437, u182, false);
                u38.PlaySummon(v.target, v.element, v.label);
                task.wait((math.max(0.015, 0.42 / u59)));
            elseif v.kind == "cycle" then
                paintHeader(p437, nil, v.label or "New Cycle!");
                task.wait((math.max(0.015, 0.32 / u59)));
            elseif v.kind == "turbulence" then
                paintHeader(p437, nil, "Memory Turbulence: " .. (v.label or "Surge!"));
                u38.PlayTurbulence(v.label or "Turbulence!", v.element);
                task.wait((math.max(0.015, 0.48 / u59)));
            elseif v.kind == "burst" then
                showMove(p437, v.actor, (v.label or "Burst") .. "!");
                GameAudio.DuckBattleMusic(0.36, 1.08);
                GameAudio.Play("BattleUltimate");
                u38.PlayTurbulence(v.label or "Burst", v.element, "CONSTELLATION BURST: ");
                task.wait((math.max(0.015, 0.6 / u59)));
            elseif v.kind == "rift" then
                if v.target then
                    u38.PlayStatusFloat(v.target, v.label or "", Color3_fromRGB_ret4);
                    task.wait((math.max(0.015, 0.22 / u59)));
                else
                    paintHeader(p437, nil, v.label or "");
                    task.wait((math.max(0.015, 0.5 / u59)));
                end;
            elseif v.kind == "team_swap" then
                paintHeader(p437, nil, "Team 1 falls back");
                u38.PlayTeamSwapOut("TEAM 1 FALLS BACK");
                u39 = true;
            elseif v.kind == "wave" then
                paintHeader(p437, nil, (v.label or "WAVE 2") .. " · Cycle AV Reset!");
                u38.SyncState(p437, u182, false);

                if u39 then
                    u39 = false;
                    paintHeader(p437, nil, "TEAM 2 TAKES OVER!");
                    u38.PlayTeamSwapIn("TEAM 2 TAKES OVER!");
                    paintHeader(p437, nil, (v.label or "WAVE 2") .. " · Cycle AV Reset!");
                end;

                u38.PlayWaveTransition(v.amount or 2, p437.waveCount or 2);
                task.wait((math.max(0.015, 0.62 / u59)));
            elseif v.kind == "damage" or v.kind == "dot" then
                local v453 = v439[i + 1];
                local v454 = tonumber(v.amount) or 0;
                u38.PlayHit(v.target, v454, v.element, v.crit == true, false, nil, v.actor);

                if typeof(v.target) == "string" and (string.sub(v.target, 1, 6) == "enemy_" and v454 > 0) then
                    addTurnDamage(v454);
                end;

                if v.kind == "damage" then
                    applyLiveVital(v);
                end;

                if v453 then
                    if v453.kind == "break" or v453.kind == "super_break" then
                        v453 = v453.target == v.target;
                    else
                        v453 = false;
                    end;
                end;

                task.wait((math.max(0.015, (v453 and 0.11 or 0.16) / u59)));
            elseif v.kind == "break" then
                local v455 = tonumber(v.amount) or 0;
                showMove(p437, v.actor, v.label or "Weakness Break!");
                u38.PlayHit(v.target, v455, v.element, true, true, v.label, v.actor);

                if typeof(v.target) == "string" and (string.sub(v.target, 1, 6) == "enemy_" and v455 > 0) then
                    addTurnDamage(v455);
                end;

                applyLiveVital(v);
                task.wait((math.max(0.015, 0.32 / u59)));
            elseif v.kind == "super_break" then
                local v456 = v.target or "";
                local v457 = tonumber(v.amount) or 0;
                local v458 = v440[v456] or 0;
                v440[v456] = v458 + 1;
                u38.PlaySuperBreak(v.target, v457, v.element, v458);

                if string.sub(v456, 1, 6) == "enemy_" and v457 > 0 then
                    addTurnDamage(v457);
                end;

                applyLiveVital(v);
                task.wait((math.max(0.015, 0.14 / u59)));
            elseif v.kind == "reaction" then
                local v459;

                if typeof(v.reaction) == "string" then
                    v459 = ElementalReactions.REACTIONS[v.reaction];
                else
                    v459 = nil;
                end;

                local v460;

                if v459 then
                    v460 = v459.color;
                else
                    v460 = Color3_fromRGB_ret4;
                end;

                local v461 = tonumber(v.amount) or 0;
                u38.PlayStatusFloat(v.target, v.label or "REACTION!", v460);

                if v461 > 0 and (not v459 or v459.category ~= "amp") then
                    u38.PlayHit(v.target, v461, v.element, true, false, v.label, v.actor);

                    if typeof(v.target) == "string" and string.sub(v.target, 1, 6) == "enemy_" then
                        addTurnDamage(v461);
                    end;
                end;

                applyLiveVital(v);
                task.wait((math.max(0.015, 0.22 / u59)));
            elseif v.kind == "hp_cost" then
                u38.PlayStatusFloat(v.target, v.label or "", Color3_fromRGB_ret6);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.1 / u59)));
            elseif v.kind == "combustion_start" then
                paintHeader(p437, v.actor, "Complete Combustion!");
                u38.PlayStatusFloat(v.actor, "COMPLETE COMBUSTION!", Color3_fromRGB_ret15, "COMBUSTION");
                task.wait((math.max(0.015, 0.24 / u59)));
            elseif v.kind == "combustion_end" then
                paintHeader(p437, v.actor, "Complete Combustion ended");
                u38.PlayStatusFloat(v.actor, "COMBUSTION ENDED", Color3_fromRGB_ret3);
                task.wait((math.max(0.015, 0.22 / u59)));
            elseif v.kind == "countdown_delay" then
                local combustion_countdown = u126.combustion_countdown;

                if combustion_countdown then
                    GameConsole.Pop(combustion_countdown.frame, 1.14);
                end;

                u38.PlayStatusFloat(v.actor, "DELAY +10%", Color3_fromRGB_ret15);
                task.wait((math.max(0.015, 0.18 / u59)));
            elseif v.kind == "encore_start" then
                paintHeader(p437, v.actor, "Encore Stage: Super Break active!");
                u38.PlayStatusFloat(v.actor, "ENCORE STAGE!", Color3_fromRGB_ret4);
                task.wait((math.max(0.015, 0.24 / u59)));
            elseif v.kind == "heal" then
                u38.PlayHeal(v.target, v.amount or 0, v.label);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.18 / u59)));
            elseif v.kind == "shield" then
                u38.PlayShield(v.target, v.amount or 0);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.18 / u59)));
            elseif v.kind == "revive" then
                u38.PlayStatusFloat(v.target, v.label or "UNDYING EMBER!", Color3_fromRGB_ret4);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.3 / u59)));
            elseif v.kind == "status" and v.status == "Heartstring" then
                u38.PlayStatusFloat(v.target, "HEARTSTRING", Color3.fromRGB(255, 151, 181));
                task.wait((math.max(0.015, 0.15 / u59)));
            elseif v.kind == "status" and v.status == "Moonwish" then
                u38.PlayStatusFloat(v.target, "MAX HP +15%", Color3_fromRGB_ret7);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.12 / u59)));
            elseif v.kind == "status" and v.status == "Frosting" then
                paintHeader(p437, v.target, "Frosting Flurry: Super Break boosted!");
                u38.PlayStatusFloat(v.target, "SUPER BREAK UP", Color3_fromRGB_ret7);
                task.wait((math.max(0.015, 0.24 / u59)));
            elseif v.kind == "status" and (typeof(v.status) == "string" and string.sub(v.status, 1, 8) == "Implant_") then
                u38.ApplyImplant(v.target, v.element, v.amount or 2);
                u38.PlayStatusFloat(v.target, v.label or "FIRE WEAKNESS!", Color3_fromRGB_ret15);
                task.wait((math.max(0.015, 0.12 / u59)));
            elseif v.kind == "status" and (v.status == "Haste" or (v.status == "Regen" or (v.status == "Cleanse" or (v.status == "Resist" or v.status == "Energy")))) then
                if v.status == "Energy" then
                    applyLiveVital(v);
                end;

                u38.PlayStatusFloat(v.target, v.label or v.status, Color3_fromRGB_ret2);
            elseif v.kind == "freeze_skip" then
                u38.PlayStatusFloat(v.target, "FROZEN!", Color3_fromRGB_ret7);
                task.wait((math.max(0.015, 0.26 / u59)));
            elseif v.kind == "ko" then
                u38.PlayStatusFloat(v.target, "KO!", Color3_fromRGB_ret6);
                applyLiveVital(v);
                task.wait((math.max(0.015, 0.24 / u59)));
            elseif v.kind == "hazard_mark" then
                u38.PlayHazardMark(v.target, v.actor, v.label or "EYE OF THE STORM");
                task.wait((math.max(0.015, (v.actor and 0.42 or 0.3) / u59)));
            elseif v.kind == "hazard_warn" then
                paintHeader(p437, v.actor, v.label or "CYCLONE CRASH NEXT");
                task.wait((math.max(0.015, 0.5 / u59)));
            elseif v.kind == "hazard_dispersed" then
                paintHeader(p437, v.actor, v.label or "STORM DISPERSED!");
                u38.PlayHazardDispersed(v.actor, v.target, v.label or "STORM DISPERSED!");
            elseif v.kind == "hazard_phase" then
                paintHeader(p437, v.actor, v.label or "THE STORM RAGES!");
                u38.PlayStormPhase(v.actor, v.label or "THE STORM RAGES!");
            elseif v.kind == "guard_up" then
                u38.SyncState(p437, u182, false);
                paintHeader(p437, v.actor, "Royal Guard: half damage while a guard stands");
                u38.PlayGuardUp(v.actor);
            elseif v.kind == "guard_exposed" then
                paintHeader(p437, v.actor, "Exposed: hit her now");
                u38.PlayGuardExposed(v.actor, v.label or "EXPOSED!");
            elseif v.kind == "choir_heal" then
                u38.PlayChoirSong(v.actor, v.target);
                task.wait((math.max(0.015, 0.25 / u59)));
            elseif v.kind == "champion_vengeance" then
                showMove(p437, v.actor, "Vengeance");
                u38.PlayVengeance(v.actor, v.element, v.label or "VENGEANCE!");
            end;
        end;

        if u438 ~= u191 then
            return;
        end;

        u38.WaitForRecovery();

        if u441 and u438 == u191 then
            Frame.Visible = true;
            u441 = false;
        end;

        if u438 == u191 then
            Frame7.Visible = true;
        end;

        if u438 ~= u191 then
            return;
        end;

        u179 = p437;
        u180 = "basic";
        u181 = nil;
        renderSnapshot(p437);
    end;

    local u462 = nil;
    local u463 = nil;

    local function startPresentation(u464) -- Line: 2670
        -- upvalues: u183 (ref), u190 (copy), u61 (ref), u191 (ref), refreshControls (copy), playTurnEvents (copy), u186 (ref), u41 (copy), u188 (ref), u463 (ref), showResultCard (copy), u462 (ref)
        if u183 then
            table.insert(u190, u464);

            return;
        end;

        u183 = true;
        u61 = u61 + 1;
        local u465 = u191;
        refreshControls();
        task.spawn(function() -- Line: 2679
            -- upvalues: u464 (copy), u465 (copy), u191 (ref), playTurnEvents (ref), u190 (ref), u186 (ref), u41 (ref), u188 (ref), u463 (ref), u183 (ref), refreshControls (ref), showResultCard (ref), u462 (ref)
            local v466 = u464;

            while u465 == u191 and v466 do
                playTurnEvents(v466, u465);

                if u465 ~= u191 then
                    return;
                end;

                local polluxBreath = v466.polluxBreath;

                if polluxBreath and (#u190 == 0 and not u186) then
                    local v467 = u41.Resolve();

                    if u465 ~= u191 then
                        return;
                    end;

                    if #u190 == 0 and not (u186 or u188) then
                        u463("Breath", v467 or "stop", polluxBreath.token, nil);
                    end;
                end;

                if #u190 > 0 then
                    v466 = table.remove(u190, 1);
                else
                    v466 = nil;
                end;
            end;

            if u465 ~= u191 then
                return;
            end;

            u183 = false;
            refreshControls();

            if not u186 then
                u462();

                return;
            end;

            local v468 = u186;
            u186 = nil;
            showResultCard(v468);
        end);
    end;

    u463 = function(p469: string, p470: any, p471: any, p472: string?) -- Line: 2709
        -- upvalues: u188 (ref), u189 (ref), GameAudio (ref), refreshControls (copy), u37 (copy), u462 (ref)
        u188 = true;
        u189 = u189 + 1;
        local u473 = u189;

        if p472 then
            GameAudio.Play(p472);
        end;

        refreshControls();
        u37(p469, p470, p471);
        task.delay(2.5, function() -- Line: 2716
            -- upvalues: u189 (ref), u473 (copy), u188 (ref), refreshControls (ref), u462 (ref)
            if u189 == u473 and u188 then
                u188 = false;
                refreshControls();
                u462();
            end;
        end);
    end;

    local function dispatchAction() -- Line: 2725
        -- upvalues: u150 (copy), u179 (ref), ensureValidTarget (copy), u180 (ref), u181 (ref), u463 (ref), u182 (ref), findUnit (copy), PetBattleConfig (ref), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref), u60 (ref)
        if not (u150.Active and u179) then
            return;
        end;

        ensureValidTarget();

        if u180 == "ultimate" and u181 then
            u463("Ultimate", u181, u182, "BattleSkillConfirm");

            return;
        end;

        local v474 = findUnit(u179, u179.activeKey);
        local v475;

        if v474 and v474.side == "ally" then
            v475 = PetBattleConfig.GetPet(v474.petId);
        else
            v475 = nil;
        end;

        local v476;

        if v474 and v475 then
            local v477, v478;

            if v474 and (v474.enhancedState == "complete_combustion" and v475.enhancedSkill) then
                v477 = v475.enhancedSkill;
                v478 = true;
            else
                v477 = v475.skill;
                v478 = false;
            end;

            v476 = (v478 and (v474.petId == 17106 and (v474.resonance or 0) >= 1) or (not v477.spDelta or v477.spDelta >= 0)) and 0 or -v477.spDelta;
        else
            v476 = 1;
        end;

        if u180 ~= "skill" or u179.sp >= v476 then
            if u180 == "skill" then
                if v474 then
                    if v474.petId == 17112 then
                        v474 = not u60;
                    else
                        v474 = false;
                    end;
                end;
            else
                v474 = false;
            end;

            u463("Action", u180, v474 and "pollux_channel" or u182, u180 == "skill" and "BattleSkillConfirm" or "BattleBasicConfirm");

            return;
        end;

        u187 = u187 + 1;
        local u479 = u187;
        TextLabel3.Text = "Not enough Skill Points. Use Basic Attack to gain +1 SP.";
        u121.Visible = true;
        GameConsole.Pop(u121, 1.06);
        task.delay(2.5, function() -- Line: 1676
            -- upvalues: u187 (ref), u479 (copy), u121 (ref)
            if u187 == u479 then
                u121.Visible = false;
            end;
        end);
    end;

    local function onPick3DTarget(p480: string) -- Line: 2744
        -- upvalues: u183 (ref), u188 (ref), u178 (copy), u179 (ref), validTargetsFor (copy), currentAbility (copy), u182 (ref), refreshControls (copy), dispatchAction (copy)
        if u183 or (u188 or (u178.IsVisible() or (not u179 or u179.status ~= "active"))) then
            return;
        end;

        local v481 = validTargetsFor(currentAbility());

        if not table.find(v481, p480) then
            return;
        end;

        u182 = p480;
        refreshControls();
        dispatchAction();
    end;

    local function u486(p482: number) -- Line: 2753
        -- upvalues: u183 (ref), u188 (ref), u178 (copy), u179 (ref), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref), PetBattleConfig (ref), u463 (ref), u180 (ref), u181 (ref), dispatchAction (copy), GameAudio (ref), refreshControls (copy)
        if u183 or (u188 or (u178.IsVisible() or (not u179 or u179.status ~= "active"))) then
            return;
        end;

        local v483 = u179.allies[p482];

        if v483 and v483.ultLocked then
            u187 = u187 + 1;
            local u484 = u187;
            TextLabel3.Text = "Already in Complete Combustion.";
            u121.Visible = true;
            GameConsole.Pop(u121, 1.06);
            task.delay(2.5, function() -- Line: 1676
                -- upvalues: u187 (ref), u484 (copy), u121 (ref)
                if u187 == u484 then
                    u121.Visible = false;
                end;
            end);

            return;
        end;

        if not (v483 and (v483.alive and v483.energy >= v483.maxEnergy)) then
            u187 = u187 + 1;
            local u485 = u187;
            TextLabel3.Text = "Ultimate Energy is not full yet.";
            u121.Visible = true;
            GameConsole.Pop(u121, 1.06);
            task.delay(2.5, function() -- Line: 1676
                -- upvalues: u187 (ref), u485 (copy), u121 (ref)
                if u187 == u485 then
                    u121.Visible = false;
                end;
            end);

            return;
        end;

        local Pet = PetBattleConfig.GetPet(v483.petId);

        if not Pet then
            return;
        end;

        if Pet.ultimate.target == "enemy_all" or (Pet.ultimate.target == "ally_all" or Pet.ultimate.target == "self") then
            u463("Ultimate", p482, nil, "BattleSkillConfirm");

            return;
        end;

        if u180 == "ultimate" and u181 == p482 then
            dispatchAction();

            return;
        end;

        u180 = "ultimate";
        u181 = p482;
        GameAudio.Play("BattleSelect");
        refreshControls();
    end;

    button.Activated:Connect(function() -- Line: 2778
        -- upvalues: button (copy), u179 (ref), u180 (ref), dispatchAction (copy), u181 (ref), GameAudio (ref), refreshControls (copy)
        if not (button.Active and u179) then
            return;
        end;

        if u180 == "basic" then
            dispatchAction();

            return;
        end;

        u180 = "basic";
        u181 = nil;
        GameAudio.Play("BattleSelect");
        refreshControls();
    end);
    button2.Activated:Connect(function() -- Line: 2790
        -- upvalues: button2 (copy), u179 (ref), findUnit (copy), PetBattleConfig (ref), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref), u180 (ref), dispatchAction (copy), u181 (ref), GameAudio (ref), refreshControls (copy)
        if not (button2.Active and u179) then
            return;
        end;

        local v487 = findUnit(u179, u179.activeKey);
        local v488;

        if v487 and v487.side == "ally" then
            v488 = PetBattleConfig.GetPet(v487.petId);
        else
            v488 = nil;
        end;

        local v489;

        if v487 and v488 then
            local v490, v491;

            if v487 and (v487.enhancedState == "complete_combustion" and v488.enhancedSkill) then
                v490 = v488.enhancedSkill;
                v491 = true;
            else
                v490 = v488.skill;
                v491 = false;
            end;

            v489 = v491 and (v487.petId == 17106 and (v487.resonance or 0) >= 1) and 0 or ((not v490.spDelta or v490.spDelta >= 0) and 0 or -v490.spDelta);
        else
            v489 = 1;
        end;

        if u179.sp >= v489 then
            if u180 == "skill" then
                dispatchAction();

                return;
            end;

            u180 = "skill";
            u181 = nil;
            GameAudio.Play("BattleSelect");
            refreshControls();

            return;
        end;

        u187 = u187 + 1;
        local u492 = u187;
        TextLabel3.Text = "Not enough Skill Points. Use Basic Attack to gain +1 SP.";
        u121.Visible = true;
        GameConsole.Pop(u121, 1.06);
        task.delay(2.5, function() -- Line: 1676
            -- upvalues: u187 (ref), u492 (copy), u121 (ref)
            if u187 == u492 then
                u121.Visible = false;
            end;
        end);
    end);
    u150.Activated:Connect(dispatchAction);

    local function triggerBurst() -- Line: 2811
        -- upvalues: u179 (ref), u183 (ref), u188 (ref), u178 (copy), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref), findUnit (copy), u463 (ref)
        local v493 = u179 and u179.rift;

        if not (v493 and (v493.burstOn and not (u183 or (u188 or (u178.IsVisible() or u179.status ~= "active"))))) then
            return;
        end;

        if (tonumber(v493.burst) or 0) < 100 then
            u187 = u187 + 1;
            local u494 = u187;
            TextLabel3.Text = "The Burst fills as your pets act.";
            u121.Visible = true;
            GameConsole.Pop(u121, 1.06);
            task.delay(2.5, function() -- Line: 1676
                -- upvalues: u187 (ref), u494 (copy), u121 (ref)
                if u187 == u494 then
                    u121.Visible = false;
                end;
            end);

            return;
        end;

        local v495 = findUnit(u179, u179.activeKey);

        if v495 and v495.side == "ally" then
            u463("Burst", nil, nil, "BattleSkillConfirm");

            return;
        end;

        u187 = u187 + 1;
        local u496 = u187;
        TextLabel3.Text = "Wait for your pet\'s turn.";
        u121.Visible = true;
        GameConsole.Pop(u121, 1.06);
        task.delay(2.5, function() -- Line: 1676
            -- upvalues: u187 (ref), u496 (copy), u121 (ref)
            if u187 == u496 then
                u121.Visible = false;
            end;
        end);
    end;

    u155.Activated:Connect(triggerBurst);
    local u497 = {
        Burn = true,
        Freeze = true,
        DefDown = true,
        WindShear = true,
        Scorched = true,
        Soak = true,
        Shock = true,
        Entwine = true,
        Entangled = true,
        Superconduct = true,
        Quicken = true,
        Burning = true
    };

    local function hasAnyDebuff(p498) -- Line: 2833
        -- upvalues: u497 (copy)
        for _, v in ipairs(p498.statuses or {}) do
            if u497[v.kind] then
                return true;
            end;
        end;

        return false;
    end;

    local function hasStatusKind(p499: any, p500: string) -- Line: 2839
        for _, v in ipairs(p499.statuses or {}) do
            if v.kind == p500 then
                return true;
            end;
        end;

        return false;
    end;

    local function isWeakToElement(p501: any, p502: string) -- Line: 2845
        for _, v in ipairs(p501.weaknesses or {}) do
            if v == p502 then
                return true;
            end;
        end;

        for _, v in ipairs(p501.implantedWeaknesses or {}) do
            if v.element == p502 and (v.turns or 0) > 0 then
                return true;
            end;
        end;

        return false;
    end;

    local function pickBestEnemy(p503, p504) -- Line: 2854
        -- upvalues: isWeakToElement (copy), ElementalReactions (ref), EnemyBestiary (ref), hasStatusKind (copy), hasAnyDebuff (copy)
        local v505 = -1000000000;
        local v506 = nil;

        for _, v in ipairs(p503.enemies or {}) do
            if v.alive then
                local v507 = 0;

                if not v.broken and isWeakToElement(v, p504.element) then
                    v507 = v507 + 45;
                end;

                if v.aura and ElementalReactions.Resolve(v.aura, p504.element, {
                    bloomCores = p503.bloomCores
                }) ~= nil then
                    v507 = v507 + 26;
                end;

                if v.hp / math.max(1, v.maxHp) <= 0.28 then
                    v507 = v507 + 32;
                end;

                local v508 = EnemyBestiary.Get(v.petId);

                if v508 and (v508.tier == "boss" or v508.tier == "weekly") then
                    v507 = v507 + 22;
                elseif v508 and v508.tier == "elite" then
                    v507 = v507 + 12;
                end;

                local v509 = v507 + math.min(18, v.maxHp / 250);

                if p504.petId == 900 and hasStatusKind(v, "Burn") then
                    v509 = v509 + 14;
                end;

                if p504.petId == 882 and hasAnyDebuff(v) then
                    v509 = v509 + 14;
                end;

                if v505 < v509 then
                    v506 = v.key;
                    v505 = v509;
                end;
            end;
        end;

        return v506;
    end;

    local function pickBestAlly(p510, p511, p512) -- Line: 2887
        -- upvalues: heartstringTarget (copy), hasAnyDebuff (copy), PetBattleConfig (ref)
        if p511.status == "Heartstring" then
            return heartstringTarget(p510, p512).key;
        end;

        local v513 = (p511.healPct or 0) > 0 and true or (p511.cleanse or 0) > 0;
        local key = p512.key;
        local v514 = -1000000000;

        for _, v in ipairs(p510.allies or {}) do
            if v.alive then
                local v515 = 0;

                if v513 then
                    v515 = (1 - v.hp / math.max(1, v.maxHp)) * 100;

                    if (p511.cleanse or 0) > 0 and hasAnyDebuff(v) then
                        v515 = v515 + 35;
                    end;
                else
                    local Pet = PetBattleConfig.GetPet(v.petId);

                    if Pet and Pet.role == "Flare" then
                        v515 = v515 + 40;
                    end;

                    if v.key ~= p512.key then
                        v515 = v515 + 18;
                    end;

                    if (p511.allyEnergy or 0) > 0 then
                        v515 = v515 + (1 - v.energy / math.max(1, v.maxEnergy)) * 30;
                    end;
                end;

                if v514 < v515 then
                    key = v.key;
                    v514 = v515;
                end;
            end;
        end;

        return key;
    end;

    local function executeAutoStep() -- Line: 2915
        -- upvalues: u75 (ref), u60 (ref), ScreenGui (copy), u178 (copy), u183 (ref), u188 (ref), u179 (ref), hasAnyDebuff (copy), findUnit (copy), u463 (ref), PetBattleConfig (ref), pickBestEnemy (copy), pickBestAlly (copy), u180 (ref), u181 (ref), u182 (ref), isWeakToElement (copy), heartstringTarget (copy), hasStatusKind (copy)
        if u75 or not (u60 and (ScreenGui.Enabled and not (u178.IsVisible() or (u183 or u188)))) then
            return;
        end;

        local v516 = u179;

        if not v516 or v516.status ~= "active" then
            return;
        end;

        local v517 = 0;
        local v518 = 1;
        local v519 = false;
        local v520 = false;

        for _, v in ipairs(v516.allies or {}) do
            if v.alive then
                v517 = v517 + 1;
                local v521 = v.hp / math.max(1, v.maxHp);
                v518 = math.min(v518, v521);
                v519 = hasAnyDebuff(v) and true or v519;

                if (v.shield or 0) <= 0 then
                    v520 = true;
                end;
            end;
        end;

        if v517 == 0 then
            return;
        end;

        local rift = v516.rift;
        local v522 = findUnit(v516, v516.activeKey);

        if rift and (rift.burstOn and ((tonumber(rift.burst) or 0) >= 100 and (v522 and v522.side == "ally"))) then
            u463("Burst", nil, nil, "BattleSkillConfirm");

            return;
        end;

        for i, v in ipairs(v516.allies or {}) do
            if v.alive and (not v.ultLocked and v.energy >= v.maxEnergy) then
                local Pet = PetBattleConfig.GetPet(v.petId);

                if Pet then
                    local ultimate = Pet.ultimate;
                    local v523;

                    if (ultimate.healPct or 0) > 0 then
                        v523 = (ultimate.mult or 0) <= 0;
                    else
                        v523 = false;
                    end;

                    local v524;

                    if (ultimate.shieldPct or 0) > 0 then
                        v524 = (ultimate.mult or 0) <= 0;
                    else
                        v524 = false;
                    end;

                    local v525 = true;

                    if v523 then
                        if v518 < 0.78 then
                            v525 = true;
                        elseif (ultimate.cleanse or 0) > 0 then
                            v525 = v519;
                        else
                            v525 = false;
                        end;
                    elseif v524 and Pet.ultStyle ~= "frosting_flurry" then
                        v525 = v520 or v518 < 0.85;
                    end;

                    if v525 then
                        local v526 = nil;

                        if ultimate.target == "enemy_single" then
                            v526 = pickBestEnemy(v516, v);
                        elseif ultimate.target == "ally_single" then
                            v526 = pickBestAlly(v516, ultimate, v);
                        end;

                        u180 = "ultimate";
                        u181 = i;
                        u182 = v526;
                        u463("Ultimate", i, v526, "BattleSkillConfirm");

                        return;
                    end;
                end;
            end;
        end;

        local v527 = findUnit(v516, v516.activeKey);

        if not (v527 and (v527.side == "ally" and v527.alive)) then
            return;
        end;

        local Pet = PetBattleConfig.GetPet(v527.petId);

        if not Pet then
            return;
        end;

        local v528 = 0;
        local v529 = false;

        for _, v in ipairs(v516.enemies or {}) do
            if v.alive then
                v528 = v528 + 1;

                if not v.broken and isWeakToElement(v, v527.element) then
                    v529 = true;
                end;
            end;
        end;

        local v530 = false;
        local v531;

        if v527 and Pet then
            local v532, v533;

            if v527 and (v527.enhancedState == "complete_combustion" and Pet.enhancedSkill) then
                v532 = Pet.enhancedSkill;
                v533 = true;
            else
                v532 = Pet.skill;
                v533 = false;
            end;

            v531 = (v533 and (v527.petId == 17106 and (v527.resonance or 0) >= 1) or (not v532.spDelta or v532.spDelta >= 0)) and 0 or -v532.spDelta;
        else
            v531 = 1;
        end;

        local v534;

        if v527 and (v527.enhancedState == "complete_combustion" and Pet.enhancedSkill) then
            v534 = Pet.enhancedSkill;
        else
            v534 = Pet.skill;
        end;

        if v531 <= (v516.sp or 0) then
            local v535;

            if (v534.healPct or 0) > 0 then
                v535 = (v534.mult or 0) <= 0;
            else
                v535 = false;
            end;

            local v536;

            if (v534.shieldPct or 0) > 0 then
                v536 = (v534.mult or 0) <= 0;
            else
                v536 = false;
            end;

            local v537;

            if (v534.mult or 0) <= 0 then
                v537 = not v535 and not v536;
            else
                v537 = false;
            end;

            if v535 then
                if v518 < 0.68 or v516.sp >= 3 and v518 < 0.82 then
                    v519 = true;
                elseif (v534.cleanse or 0) <= 0 then
                    v519 = false;
                end;
            elseif v536 then
                if v520 then
                    v519 = v516.sp >= 2 and true or v518 < 0.8;
                else
                    v519 = v520;
                end;
            elseif v534.status == "Heartstring" then
                local v538 = heartstringTarget(v516, v527);

                if v516.sp >= 2 and v527.hp > v527.maxHp * 0.15 then
                    v519 = not hasStatusKind(v538, "Heartstring");
                else
                    v519 = false;
                end;
            elseif v537 then
                if v516.sp >= 2 then
                    v519 = true;
                elseif v516.sp >= 1 then
                    v519 = (v534.allyEnergy or 0) > 0;
                else
                    v519 = false;
                end;
            else
                v519 = (v531 == 0 or (v516.sp >= 2 or (Pet.role == "Flare" or v534.target == "enemy_all" and v528 >= 2))) and true or v529;
            end;
        else
            v519 = v530;
        end;

        local v539 = v519 and "skill" or "basic";
        local v540;

        if v527 and v527.enhancedState == "complete_combustion" then
            if v539 == "skill" and Pet.enhancedSkill then
                v540 = Pet.enhancedSkill;
            elseif v539 == "basic" and Pet.enhancedBasic then
                v540 = Pet.enhancedBasic;
            elseif v539 == "skill" then
                v540 = Pet.skill;
            else
                v540 = Pet.basic;
            end;
        elseif v539 == "skill" then
            v540 = Pet.skill;
        else
            v540 = Pet.basic;
        end;

        local v541 = nil;

        if v540.target == "enemy_single" then
            v541 = pickBestEnemy(v516, v527);
        elseif v540.target == "ally_single" then
            v541 = pickBestAlly(v516, v540, v527);
        elseif v540.target == "enemy_all" then
            v541 = pickBestEnemy(v516, v527);
        elseif v540.target == "ally_all" or v540.target == "self" then
            v541 = v527.key;
        end;

        u180 = v539;
        u181 = nil;
        u182 = v541;
        u463("Action", v539, v541, v519 and "BattleSkillConfirm" or "BattleBasicConfirm");
    end;

    u462 = function() -- Line: 3029
        -- upvalues: u75 (ref), u60 (ref), ScreenGui (copy), u178 (copy), u183 (ref), u188 (ref), u179 (ref), u61 (ref), u59 (ref), executeAutoStep (copy)
        if u75 or not (u60 and (ScreenGui.Enabled and not (u178.IsVisible() or (u183 or u188)))) then
            return;
        end;

        if not u179 or u179.status ~= "active" then
            return;
        end;

        u61 = u61 + 1;
        local u542 = u61;
        task.delay(math.max(0.14, 0.28 / u59), function() -- Line: 3034
            -- upvalues: u542 (copy), u61 (ref), executeAutoStep (ref)
            if u542 ~= u61 then
                return;
            end;

            executeAutoStep();
        end);
    end;

    local function disarmForfeit() -- Line: 3040
        -- upvalues: u185 (ref), u110 (copy), u109 (copy), Secondary (ref)
        u185 = 0;
        u110.Text = "Forfeit";
        u109.ImageColor3 = Secondary;
    end;

    local function closePause(p543: boolean?) -- Line: 3046
        -- upvalues: u75 (ref), u185 (ref), u110 (copy), u109 (copy), Secondary (ref), u76 (copy), DialogMotion (ref), Frame4 (copy), paintTopControls (copy), GameAudio (ref), u462 (ref)
        if not u75 then
            return;
        end;

        u75 = false;
        u185 = 0;
        u110.Text = "Forfeit";
        u109.ImageColor3 = Secondary;
        u76.Interactable = false;
        DialogMotion.Close(u76, {
            shade = Frame4
        }, function() -- Line: 3051
            -- upvalues: Frame4 (ref)
            Frame4.Visible = false;
        end);
        paintTopControls();

        if not p543 then
            GameAudio.Play("BattleSelect");
        end;

        u462();
    end;

    local function openPause() -- Line: 3059
        -- upvalues: u75 (ref), ScreenGui (copy), u178 (copy), u41 (copy), u61 (ref), u185 (ref), u110 (copy), u109 (copy), Secondary (ref), u81 (copy), Frame4 (copy), u76 (copy), DialogMotion (ref), paintTopControls (copy), GameAudio (ref)
        if u75 or (not ScreenGui.Enabled or u178.IsVisible()) then
            return;
        end;

        u41.Stop();
        u75 = true;
        u61 = u61 + 1;
        u185 = 0;
        u110.Text = "Forfeit";
        u109.ImageColor3 = Secondary;

        for _, v in ipairs(u81) do
            v();
        end;

        Frame4.Visible = true;
        u76.Interactable = true;
        DialogMotion.Open(u76, {
            shadeAlpha = 0.42,
            shade = Frame4
        });
        paintTopControls();
        GameAudio.Play("BattleSelect");
    end;

    local function toggleSpeed() -- Line: 3073
        -- upvalues: u59 (ref), u36 (copy), u38 (copy), paintTopControls (copy), GameAudio (ref), GameConsole (ref), u53 (copy)
        u59 = u59 >= 2 and 1 or 2;
        u36:SetAttribute("PetBattleSpeed", u59);
        u38.SetSpeed(u59);
        paintTopControls();
        GameAudio.Play("BattleSelect");
        GameConsole.Pop(u53, 1.1);
    end;

    local function toggleAuto() -- Line: 3082
        -- upvalues: u60 (ref), u41 (copy), u36 (copy), u61 (ref), paintTopControls (copy), GameAudio (ref), GameConsole (ref), u50 (copy), refreshControls (copy), u75 (ref), u462 (ref)
        u60 = not u60;

        if u60 then
            u41.Stop();
        end;

        u36:SetAttribute("PetBattleAuto", u60);
        u61 = u61 + 1;
        paintTopControls();
        GameAudio.Play("BattleSelect");
        GameConsole.Pop(u50, 1.1);
        refreshControls();

        if u60 and not u75 then
            u462();
        end;
    end;

    u53.Activated:Connect(toggleSpeed);
    u50.Activated:Connect(toggleAuto);
    u47.Activated:Connect(function() -- Line: 3098
        -- upvalues: u75 (ref), closePause (copy), openPause (copy)
        if u75 then
            closePause();

            return;
        end;

        openPause();
    end);
    TextButton2.Activated:Connect(function() -- Line: 3101
        -- upvalues: closePause (copy)
        closePause();
    end);
    v107.Activated:Connect(function() -- Line: 3102
        -- upvalues: closePause (copy)
        closePause();
    end);
    u109.Activated:Connect(function() -- Line: 3104
        -- upvalues: u179 (ref), u188 (ref), u185 (ref), u110 (copy), u109 (copy), Secondary (ref), closePause (copy), u463 (ref), Danger (ref), GameAudio (ref)
        if not (u179 and (u179.status == "active" and not u188)) then
            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret <= u185 then
            u185 = 0;
            u110.Text = "Forfeit";
            u109.ImageColor3 = Secondary;
            closePause(true);
            u463("Forfeit", nil, nil, "BattleBasicConfirm");

            return;
        end;

        u185 = os_clock_ret + 3.5;
        u110.Text = "Confirm?";
        u109.ImageColor3 = Danger;
        GameAudio.Play("BattleSelect");
        task.delay(3.6, function() -- Line: 3116
            -- upvalues: u185 (ref), u110 (ref), u109 (ref), Secondary (ref)
            if u185 ~= 0 and u185 < os.clock() then
                u185 = 0;
                u110.Text = "Forfeit";
                u109.ImageColor3 = Secondary;
            end;
        end);
    end);

    local function closeAll(p544: boolean?) -- Line: 3123
        -- upvalues: ScreenGui (copy), u41 (copy), u191 (ref), u189 (ref), u61 (ref), u190 (copy), u40 (copy), u38 (copy), u184 (ref), u188 (ref), u75 (ref), DialogMotion (ref), u76 (copy), Frame4 (copy), u56 (copy), u57 (copy), u66 (ref), u67 (ref), u64 (ref), u65 (ref), CanvasGroup (copy), u121 (copy), u185 (ref), u110 (copy), u109 (copy), Secondary (ref), paintTopControls (copy), u178 (copy), Frame14 (copy), Frame (copy), u179 (ref), u186 (ref), u183 (ref), GameAudio (ref), u36 (copy), u192 (ref), u35 (copy), u193 (ref)
        if not ScreenGui.Enabled then
            return;
        end;

        u41.Reset();
        u191 = u191 + 1;
        u189 = u189 + 1;
        u61 = u61 + 1;
        table.clear(u190);

        if not p544 then
            u40.Cancel();
        end;

        local v545 = u38.IsOpen();
        u184 = false;
        u188 = false;
        u75 = false;
        DialogMotion.Stop(u76);
        Frame4.Visible = false;
        u56.Close();
        u57.Visible = false;
        u66 = u66 + 1;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        u64 = 0;
        u65 = 0;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Visible = false;
        ScreenGui.Enabled = false;
        u121.Visible = false;
        u185 = 0;
        u110.Text = "Forfeit";
        u109.ImageColor3 = Secondary;
        paintTopControls();
        u178.Hide();
        Frame14.Visible = false;
        Frame.Visible = true;
        u179 = nil;
        u186 = nil;
        u183 = false;
        u38.Close();
        GameAudio.SetBattleMusic(false);

        if v545 then
            u36:SetAttribute("DialogOpen", u192);
            u35:SetAttribute("DialogOpen", u193);
        end;
    end;

    u173 = function() -- Line: 3158
        -- upvalues: u188 (ref), u178 (copy), u463 (ref)
        if u188 then
            return;
        end;

        u178.SetPending(true);
        u463("NextFloor", nil, nil, "BattleSkillConfirm");
    end;

    u174 = function() -- Line: 3164
        -- upvalues: u188 (ref), u178 (copy), u463 (ref)
        if u188 then
            return;
        end;

        u178.SetPending(true);
        u463("Rematch", nil, nil, "BattleBasicConfirm");
    end;

    local u546 = false;

    u175 = function() -- Line: 3172
        -- upvalues: u546 (ref), ScreenGui (copy), u178 (copy), u40 (copy), closeAll (copy)
        if u546 or not ScreenGui.Enabled then
            return;
        end;

        u546 = true;
        u178.Fold();
        local success, result = pcall(u40.PlayReturn, function() -- Line: 3176
            -- upvalues: closeAll (ref)
            closeAll(true);
        end);

        if not success then
            warn("[PetBattleTransition]", result);
            u40.Cancel();
            closeAll();
        end;

        u546 = false;
    end;

    UserInputService.InputBegan:Connect(function(p547, p548) -- Line: 3185
        -- upvalues: ScreenGui (copy), u178 (copy), u56 (copy), u75 (ref), closePause (copy), u180 (ref), u183 (ref), u188 (ref), u181 (ref), refreshControls (copy), openPause (copy), u41 (copy), toggleSpeed (copy), toggleAuto (copy), u179 (ref), button (copy), GameAudio (ref), button2 (copy), findUnit (copy), PetBattleConfig (ref), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref), u486 (ref), u155 (copy), triggerBurst (copy), validTargetsFor (copy), currentAbility (copy), u182 (ref), dispatchAction (copy)
        if p548 or (not ScreenGui.Enabled or u178.IsVisible()) then
            return;
        end;

        local KeyCode = p547.KeyCode;

        if KeyCode == Enum.KeyCode.Escape then
            if u56.IsOpen() then
                u56.Close();

                return;
            end;

            if u75 then
                closePause();

                return;
            end;

            if u180 ~= "ultimate" or (u183 or u188) then
                openPause();

                return;
            end;

            u180 = "basic";
            u181 = nil;
            refreshControls();

            return;
        end;

        if KeyCode == Enum.KeyCode.H and not u75 then
            u41.Stop();
            u56.Toggle();

            return;
        end;

        if u75 or u56.IsOpen() then
            return;
        end;

        if u41.Key(KeyCode) then
            return;
        end;

        if KeyCode == Enum.KeyCode.V then
            toggleSpeed();

            return;
        end;

        if KeyCode == Enum.KeyCode.B then
            toggleAuto();

            return;
        end;

        if u183 or u188 then
            return;
        end;

        if not u179 or u179.status ~= "active" then
            return;
        end;

        if KeyCode == Enum.KeyCode.Q and button.Active then
            u180 = "basic";
            u181 = nil;
            GameAudio.Play("BattleSelect");
            refreshControls();

            return;
        end;

        if KeyCode ~= Enum.KeyCode.E or not button2.Active then
            if KeyCode == Enum.KeyCode.One then
                u486(1);

                return;
            end;

            if KeyCode == Enum.KeyCode.Two then
                u486(2);

                return;
            end;

            if KeyCode == Enum.KeyCode.Three then
                u486(3);

                return;
            end;

            if KeyCode == Enum.KeyCode.R and u155.Visible then
                triggerBurst();

                return;
            end;

            if KeyCode == Enum.KeyCode.A or (KeyCode == Enum.KeyCode.Left or (KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.Right)) then
                local v549 = validTargetsFor(currentAbility());

                if #v549 > 1 then
                    u182 = v549[((table.find(v549, u182) or 1) - 1 + ((KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.Left) and -1 or 1)) % #v549 + 1];
                    GameAudio.Play("BattleSelect");
                    refreshControls();

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.Return or KeyCode == Enum.KeyCode.Space then
                dispatchAction();
            end;

            return;
        end;

        local v550 = findUnit(u179, u179.activeKey);
        local v551;

        if v550 and v550.side == "ally" then
            v551 = PetBattleConfig.GetPet(v550.petId);
        else
            v551 = nil;
        end;

        local v552;

        if v550 and v551 then
            local v553, v554;

            if v550 and (v550.enhancedState == "complete_combustion" and v551.enhancedSkill) then
                v553 = v551.enhancedSkill;
                v554 = true;
            else
                v553 = v551.skill;
                v554 = false;
            end;

            v552 = v554 and (v550.petId == 17106 and (v550.resonance or 0) >= 1) and 0 or ((not v553.spDelta or v553.spDelta >= 0) and 0 or -v553.spDelta);
        else
            v552 = 1;
        end;

        if v552 <= u179.sp then
            u180 = "skill";
            u181 = nil;
            GameAudio.Play("BattleSelect");
            refreshControls();

            return;
        end;

        u187 = u187 + 1;
        local u555 = u187;
        TextLabel3.Text = "Not enough Skill Points. Use Basic Attack to gain +1 SP.";
        u121.Visible = true;
        GameConsole.Pop(u121, 1.06);
        task.delay(2.5, function() -- Line: 1676
            -- upvalues: u187 (ref), u555 (copy), u121 (ref)
            if u187 == u555 then
                u121.Visible = false;
            end;
        end);
    end);

    local function showNewBattle(p556) -- Line: 3258
        -- upvalues: u41 (copy), Frame7 (copy), u180 (ref), u181 (ref), u182 (ref), u75 (ref), DialogMotion (ref), u76 (copy), Frame4 (copy), u56 (copy), u57 (copy), paintTopControls (copy), u66 (ref), u67 (ref), u64 (ref), u65 (ref), CanvasGroup (copy), u125 (copy), layoutHud (copy), u179 (ref), renderSnapshot (copy)
        u41.Reset();
        Frame7.Visible = true;
        u180 = "basic";
        u181 = nil;
        u182 = nil;
        u75 = false;
        DialogMotion.Stop(u76);
        Frame4.Visible = false;
        u56.Close();
        u57.Visible = false;
        paintTopControls();
        u66 = u66 + 1;

        if u67 then
            u67:Cancel();
            u67 = nil;
        end;

        u64 = 0;
        u65 = 0;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Visible = false;

        for _, v in ipairs(u125) do
            v.hpChipToken = v.hpChipToken + 1;
            v.hpFill.Size = UDim2.fromScale(1, 1);
            v.hpChip.Size = UDim2.fromScale(1, 1);
        end;

        layoutHud();
        u179 = p556;
        renderSnapshot(p556);
    end;

    local function riftStart(p557) -- Line: 3283
        -- upvalues: u38 (copy)
        local v558;

        if typeof(p557) == "table" then
            v558 = p557.rift;
        else
            v558 = nil;
        end;

        local v559;

        if typeof(v558) == "table" then
            v559 = v558.start;
        else
            v559 = nil;
        end;

        if v559 == "head_start" then
            u38.PlayTurbulence("HEAD START!", "Air", "");
        elseif v559 == "ambushed" then
            u38.PlayTurbulence("AMBUSHED!", "Fire", "");
        end;

        if typeof(p557) == "table" and typeof(p557.events) == "table" then
            for _, v in ipairs(p557.events) do
                if v.kind == "wave_entry" then
                    u38.PlayWaveEntry(v.actor, v.element, v.label);

                    return;
                end;
            end;
        end;
    end;

    local function enterBattle(u560) -- Line: 3301
        -- upvalues: u184 (ref), u183 (ref), ScreenGui (copy), Frame (copy), u191 (ref), u192 (ref), u36 (copy), u193 (ref), u35 (copy), u38 (copy), onPick3DTarget (copy), GameAudio (ref), showNewBattle (copy), u40 (copy), riftStart (copy), u190 (copy), u61 (ref), refreshControls (copy), playTurnEvents (copy), u186 (ref), u41 (copy), u188 (ref), u463 (ref), showResultCard (copy), u462 (ref)
        u184 = true;
        u183 = true;
        ScreenGui.Enabled = true;
        Frame.Visible = false;
        local u561 = u191;

        local function cut(p562: number) -- Line: 3307
            -- upvalues: u192 (ref), u36 (ref), u193 (ref), u35 (ref), u38 (ref), onPick3DTarget (ref), u560 (copy), GameAudio (ref), showNewBattle (ref)
            u192 = u36:GetAttribute("DialogOpen");
            local v563;

            if u35:GetAttribute("DialogVisible") == true then
                v563 = nil;
            else
                v563 = u35:GetAttribute("DialogOpen");
            end;

            u193 = v563;
            u36:SetAttribute("DialogOpen", true);
            u35:SetAttribute("DialogOpen", true);
            u38.Open(u35, onPick3DTarget, p562);
            local v564;

            if typeof(u560) == "table" then
                v564 = u560.rift;
            else
                v564 = nil;
            end;

            local v565 = typeof(v564) == "table" and (v564.boss == true and "RiftBoss" or (math.random() < 0.5 and "RiftBattle1" or "RiftBattle2")) or nil;
            GameAudio.SetBattleMusic(true, v565);
            showNewBattle(u560);

            return u38.ArrivalPoint();
        end;

        task.spawn(function() -- Line: 3324
            -- upvalues: u40 (ref), cut (copy), u561 (copy), u191 (ref), u38 (ref), u184 (ref), u183 (ref), Frame (ref), riftStart (ref), u560 (copy), u190 (ref), u61 (ref), refreshControls (ref), playTurnEvents (ref), u186 (ref), u41 (ref), u188 (ref), u463 (ref), showResultCard (ref), u462 (ref)
            local success, result = pcall(u40.Play, cut);

            if u561 ~= u191 then
                return;
            end;

            if success then
                if not result then
                    return;
                end;
            else
                warn("[PetBattleTransition]", result);
                u40.Cancel();

                if not u38.IsOpen() then
                    cut(0);
                end;
            end;

            u184 = false;
            u183 = false;
            Frame.Visible = true;
            riftStart(u560);
            local table_remove_ret = table.remove(u190, 1);

            if not table_remove_ret then
                if not u186 then
                    refreshControls();
                    u462();

                    return;
                end;

                local v566 = u186;
                u186 = nil;
                showResultCard(v566);

                return;
            end;

            if u183 then
                table.insert(u190, table_remove_ret);

                return;
            end;

            u183 = true;
            u61 = u61 + 1;
            local u567 = u191;
            refreshControls();
            task.spawn(function() -- Line: 2679
                -- upvalues: table_remove_ret (copy), u567 (copy), u191 (ref), playTurnEvents (ref), u190 (ref), u186 (ref), u41 (ref), u188 (ref), u463 (ref), u183 (ref), refreshControls (ref), showResultCard (ref), u462 (ref)
                local v568 = table_remove_ret;

                while u567 == u191 and v568 do
                    playTurnEvents(v568, u567);

                    if u567 ~= u191 then
                        return;
                    end;

                    local polluxBreath = v568.polluxBreath;

                    if polluxBreath and (#u190 == 0 and not u186) then
                        local v569 = u41.Resolve();

                        if u567 ~= u191 then
                            return;
                        end;

                        if #u190 == 0 and not (u186 or u188) then
                            u463("Breath", v569 or "stop", polluxBreath.token, nil);
                        end;
                    end;

                    if #u190 > 0 then
                        v568 = table.remove(u190, 1);
                    else
                        v568 = nil;
                    end;
                end;

                if u567 ~= u191 then
                    return;
                end;

                u183 = false;
                refreshControls();

                if not u186 then
                    u462();

                    return;
                end;

                local v570 = u186;
                u186 = nil;
                showResultCard(v570);
            end);
        end);
    end;

    return {
        State = function(u571) -- Line: 3353, Name: State
            -- upvalues: u184 (ref), u190 (copy), ScreenGui (copy), u178 (copy), u179 (ref), u188 (ref), u38 (copy), enterBattle (copy), u186 (ref), u185 (ref), u110 (copy), u109 (copy), Secondary (ref), Frame (copy), showNewBattle (copy), riftStart (copy), u462 (ref), u183 (ref), u61 (ref), u191 (ref), refreshControls (copy), playTurnEvents (copy), u41 (copy), u463 (ref), showResultCard (copy)
            if typeof(u571) ~= "table" then
                return;
            end;

            if u184 then
                table.insert(u190, u571);

                return;
            end;

            local v572 = not ScreenGui.Enabled or (u178.IsVisible() or not u179);
            ScreenGui.Enabled = true;
            u178.Hide();
            u188 = false;

            if not u38.IsOpen() then
                enterBattle(u571);

                return;
            end;

            if not v572 then
                if u183 then
                    table.insert(u190, u571);

                    return;
                end;

                u183 = true;
                u61 = u61 + 1;
                local u573 = u191;
                refreshControls();
                task.spawn(function() -- Line: 2679
                    -- upvalues: u571 (copy), u573 (copy), u191 (ref), playTurnEvents (ref), u190 (ref), u186 (ref), u41 (ref), u188 (ref), u463 (ref), u183 (ref), refreshControls (ref), showResultCard (ref), u462 (ref)
                    local v574 = u571;

                    while u573 == u191 and v574 do
                        playTurnEvents(v574, u573);

                        if u573 ~= u191 then
                            return;
                        end;

                        local polluxBreath = v574.polluxBreath;

                        if polluxBreath and (#u190 == 0 and not u186) then
                            local v575 = u41.Resolve();

                            if u573 ~= u191 then
                                return;
                            end;

                            if #u190 == 0 and not (u186 or u188) then
                                u463("Breath", v575 or "stop", polluxBreath.token, nil);
                            end;
                        end;

                        if #u190 > 0 then
                            v574 = table.remove(u190, 1);
                        else
                            v574 = nil;
                        end;
                    end;

                    if u573 ~= u191 then
                        return;
                    end;

                    u183 = false;
                    refreshControls();

                    if not u186 then
                        u462();

                        return;
                    end;

                    local v576 = u186;
                    u186 = nil;
                    showResultCard(v576);
                end);

                return;
            end;

            table.clear(u190);
            u186 = nil;
            u185 = 0;
            u110.Text = "Forfeit";
            u109.ImageColor3 = Secondary;
            Frame.Visible = true;
            showNewBattle(u571);
            riftStart(u571);
            u462();
        end,

        Result = function(p577) -- Line: 3377, Name: Result
            -- upvalues: u41 (copy), u183 (ref), u186 (ref), showResultCard (copy)
            if typeof(p577) ~= "table" then
                return;
            end;

            u41.Reset();

            if u183 then
                u186 = p577;

                return;
            end;

            showResultCard(p577);
        end,

        Error = function(p578: string) -- Line: 3386, Name: Error
            -- upvalues: u188 (ref), u178 (copy), ScreenGui (copy), refreshControls (copy), u187 (ref), TextLabel3 (copy), u121 (copy), GameConsole (ref)
            u188 = false;
            u178.SetPending(false);

            if ScreenGui.Enabled then
                refreshControls();
                u187 = u187 + 1;
                local u579 = u187;
                TextLabel3.Text = p578;
                u121.Visible = true;
                GameConsole.Pop(u121, 1.06);
                task.delay(2.5, function() -- Line: 1676
                    -- upvalues: u187 (ref), u579 (copy), u121 (ref)
                    if u187 == u579 then
                        u121.Visible = false;
                    end;
                end);
            end;
        end,

        IsOpen = function() -- Line: 3394, Name: IsOpen
            -- upvalues: ScreenGui (copy)
            return ScreenGui.Enabled;
        end,

        Close = closeAll
    };
end;

return v1;