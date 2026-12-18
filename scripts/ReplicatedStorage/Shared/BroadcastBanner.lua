-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local ClientSettings = require(script_Parent.ClientSettings);
local CosmeticStyles = require(script_Parent.CosmeticStyles);
local GameAudio = require(script_Parent.GameAudio);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local InventoryChrome = require(script_Parent.InventoryChrome);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local u2 = AssetImages.Get("bonfire_sb_badges.png");
local u3 = AssetImages.Get("supporter_titles.png");
local Vector2_new_ret = Vector2.new(84, 0);
local Vector2_new_ret2 = Vector2.new(12, 12);
local u4 = {
    sb_ember = {
        title = "EMBER HERALD",
        badgeIndex = 0,
        duration = 5.4,
        sparkCount = 12,
        bgStops = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 22, 12)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 14, 10)), ColorSequenceKeypoint.new(1, Color3.fromRGB(42, 20, 12)) }),
        borderStops = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 224, 108)),
            ColorSequenceKeypoint.new(0.35, Color3.fromRGB(238, 114, 28)),
            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 198, 72)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 224, 108))
        }),
        glowColor = Color3.fromRGB(255, 152, 42),
        barColor = Color3.fromRGB(255, 186, 56),
        bodyColor = Color3.fromRGB(255, 242, 206),
        titleStops = {
            Color3.fromRGB(255, 250, 206),
            Color3.fromRGB(255, 196, 68),
            Color3.fromRGB(255, 128, 36),
            Color3.fromRGB(255, 214, 96)
        },
        sparkColors = { Color3.fromRGB(255, 232, 134), Color3.fromRGB(255, 148, 38) },
        pillBg = Color3.fromRGB(70, 34, 16)
    },
    sb_phoenix = {
        title = "PHOENIX FLARE",
        badgeIndex = 1,
        duration = 6.2,
        sparkCount = 18,
        bgStops = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(64, 14, 18)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(36, 10, 16)), ColorSequenceKeypoint.new(1, Color3.fromRGB(58, 16, 14)) }),
        borderStops = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 250, 204)),
            ColorSequenceKeypoint.new(0.28, Color3.fromRGB(255, 188, 52)),
            ColorSequenceKeypoint.new(0.58, Color3.fromRGB(238, 54, 38)),
            ColorSequenceKeypoint.new(0.84, Color3.fromRGB(255, 212, 82)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 250, 204))
        }),
        glowColor = Color3.fromRGB(255, 96, 36),
        barColor = Color3.fromRGB(255, 126, 42),
        bodyColor = Color3.fromRGB(255, 246, 220),
        titleStops = {
            Color3.fromRGB(255, 254, 224),
            Color3.fromRGB(255, 208, 72),
            Color3.fromRGB(255, 98, 36),
            Color3.fromRGB(238, 48, 44),
            Color3.fromRGB(255, 224, 104)
        },
        sparkColors = { Color3.fromRGB(255, 250, 198), Color3.fromRGB(255, 168, 42), Color3.fromRGB(246, 68, 34) },
        pillBg = Color3.fromRGB(84, 20, 20)
    }
};
local u5 = nil;
local u6 = {};
local u7 = false;
local u8 = false;
local u9 = nil;

local function bannersHidden() -- Line: 118
    -- upvalues: ClientSettings (copy)
    return ClientSettings.Get("hsb") == true;
end;

local function ensureGui() -- Line: 122
    -- upvalues: u5 (ref), Players (copy)
    if u5 and u5.Parent then
        return u5;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local BroadcastBannerGui = PlayerGui:FindFirstChild("BroadcastBannerGui");

    if BroadcastBannerGui and BroadcastBannerGui:IsA("ScreenGui") then
        u5 = BroadcastBannerGui;

        return BroadcastBannerGui;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "BroadcastBannerGui";
    ScreenGui.DisplayOrder = 55;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Parent = PlayerGui;
    u5 = ScreenGui;

    return ScreenGui;
end;

function u1.PlaySound(p10: string) -- Line: 141
    -- upvalues: CosmeticStyles (copy), GameAudio (copy)
    local Broadcast = CosmeticStyles.GetBroadcast(p10);
    GameAudio.Play(Broadcast.sound, nil, 0.9);

    if Broadcast.layerSound then
        task.delay(0.06, function() -- Line: 145
            -- upvalues: GameAudio (ref), Broadcast (copy)
            GameAudio.Play(Broadcast.layerSound, nil, 0.55);
        end);
    end;
end;

local function showOne(p11: table, u12: function) -- Line: 151
    -- upvalues: u4 (copy), ensureGui (copy), GuiService (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u2 (copy), FONT (copy), CosmeticStyles (copy), GrowtopiaText (copy), FONT_MEDIUM (copy), u9 (ref), TweenService (copy), GameAudio (copy), RunService (copy)
    local v13 = u4[p11.styleId];

    if not v13 then
        u12();

        return;
    end;

    local v14 = ensureGui();
    local AbsoluteSize = v14.AbsoluteSize;
    local v15 = AbsoluteSize.X < 680;
    local math_clamp_ret = math.clamp(AbsoluteSize.X - 24, 296, v15 and 440 or 560);
    local u16 = v15 and 72 or 78;
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v17 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    local v18 = math.round(v17) + 6;
    local math_max_ret = math.max(8, v18);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "BroadcastBanner";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0);
    CanvasGroup.Size = UDim2.fromOffset(math_clamp_ret, u16);
    CanvasGroup.Position = UDim2.new(0.5, 0, 0, math_max_ret - (ReducedMotionEnabled and 0 or 28));
    CanvasGroup.GroupTransparency = ReducedMotionEnabled and 0 or 1;
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.ZIndex = 20;
    CanvasGroup.Parent = v14;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = ReducedMotionEnabled and 1 or 0.92;
    UIScale.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "Card";
    Frame.Size = UDim2.new(1, -8, 1, -8);
    Frame.Position = UDim2.fromOffset(4, 4);
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 20;
    Frame.Parent = CanvasGroup;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = v13.bgStops;
    UIGradient.Rotation = 16;
    UIGradient.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = 2.2;
    UIStroke.Color = Color3.new(1, 1, 1);
    UIStroke.Transparency = 0.06;
    UIStroke.Parent = Frame;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Color = v13.borderStops;
    UIGradient2.Parent = UIStroke;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Sheen";
    Frame2.BackgroundColor3 = Color3.fromRGB(255, 248, 218);
    Frame2.BackgroundTransparency = 0.72;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2.new(0, 68, 1.8, 0);
    Frame2.Position = UDim2.new(-0.25, 0, -0.4, 0);
    Frame2.Rotation = 22;
    Frame2.ZIndex = 23;
    Frame2.Parent = Frame;
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.25), NumberSequenceKeypoint.new(1, 1) });
    UIGradient3.Parent = Frame2;
    local v19 = v15 and 42 or 48;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Emblem";
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0, 0.5);
    Frame3.Position = UDim2.new(0, 10, 0.5, -1);
    Frame3.Size = UDim2.fromOffset(v19, v19);
    Frame3.ZIndex = 22;
    Frame3.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Halo";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1.48, 1.48);
    ImageLabel.Image = u3;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = Vector2_new_ret2;
    ImageLabel.ImageColor3 = v13.glowColor;
    ImageLabel.ImageTransparency = 0.45;
    ImageLabel.ZIndex = 21;
    ImageLabel.Parent = Frame3;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Badge";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.Image = u2;
    ImageLabel2.ImageRectOffset = Vector2.new(v13.badgeIndex * 48, 0);
    ImageLabel2.ImageRectSize = Vector2.new(48, 48);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel2.ZIndex = 22;
    ImageLabel2.Parent = Frame3;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Dismiss";
    TextButton.BackgroundTransparency = 1;
    TextButton.AnchorPoint = Vector2.new(1, 0);
    TextButton.Position = UDim2.new(1, -4, 0, 2);
    TextButton.Size = UDim2.fromOffset(30, 30);
    TextButton.FontFace = FONT;
    TextButton.Text = "X";
    TextButton.TextSize = 13;
    TextButton.TextColor3 = Color3.new(1, 1, 1);
    TextButton.ZIndex = 25;
    TextButton.Parent = Frame;
    local v20 = v19 + 20;
    local v21 = math_clamp_ret - 8 - v20 - 34;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Header";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.fromOffset(v20, 7);
    TextLabel.Size = UDim2.fromOffset(v21, 22);
    TextLabel.FontFace = FONT;
    TextLabel.TextSize = v15 and 12 or 14;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.RichText = true;
    TextLabel.ZIndex = 22;
    TextLabel.TextStrokeColor3 = Color3.fromRGB(12, 4, 6);
    TextLabel.TextStrokeTransparency = 0.78;
    local v22 = CosmeticStyles.GradientRichText(v13.title, v13.titleStops);
    local v23 = GrowtopiaText.ToRichText(p11.senderToken, "#ffffff");
    local v24 = GrowtopiaText.ToRichText(p11.worldText, "#fffcc5");
    TextLabel.Text = string.format("%s%s  <font color=\"#d4b59e\">from</font> %s <font color=\"#d4b59e\">in</font> %s", v22, p11.isPreview and " <font color=\"#ffd978\">(PREVIEW)</font>" or "", v23, v24);
    TextLabel.Parent = Frame;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Body";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Position = UDim2.fromOffset(v20, 29);
    TextLabel2.Size = UDim2.fromOffset(v21, u16 - 44);
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.TextSize = v15 and 13 or 15;
    local v25;

    if p11.staff then
        v25 = Color3.fromHex("#b5ff97");
    else
        v25 = v13.bodyColor;
    end;

    TextLabel2.TextColor3 = v25;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.RichText = true;
    TextLabel2.TextStrokeColor3 = Color3.fromRGB(10, 4, 6);
    TextLabel2.TextStrokeTransparency = 0.78;
    TextLabel2.Text = GrowtopiaText.ToRichText(p11.bodyText, p11.staff and "#b5ff97" or "#" .. v13.bodyColor:ToHex());
    TextLabel2.ZIndex = 22;
    TextLabel2.Parent = Frame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "TimerTrack";
    Frame4.AnchorPoint = Vector2.new(0, 1);
    Frame4.Position = UDim2.new(0, 0, 1, 0);
    Frame4.Size = UDim2.new(1, 0, 0, 3);
    Frame4.BackgroundColor3 = Color3.fromRGB(22, 8, 8);
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 24;
    Frame4.Parent = Frame;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Fill";
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.BackgroundColor3 = v13.barColor;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 25;
    Frame5.Parent = Frame4;
    local u26 = {};

    if not ReducedMotionEnabled then
        for i = 1, v13.sparkCount do
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Spark" .. i;
            local v27 = i % 3 == 0 and 4 or 3;
            Frame6.Size = UDim2.fromOffset(v27, v27);
            Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame6.BackgroundColor3 = v13.sparkColors[(i - 1) % #v13.sparkColors + 1];
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 24;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(1, 0);
            UICorner2.Parent = Frame6;
            Frame6.Parent = Frame;
            table.insert(u26, {
                f = Frame6,
                x0 = (i - 0.5) / v13.sparkCount * (math_clamp_ret - 24) + 12,
                phase = i * 0.37 % 1,
                speed = i % 4 * 0.14 + 0.45
            });
            local _ = i;
        end;
    end;

    local u28 = false;
    local u29 = nil;

    local function finish() -- Line: 377
        -- upvalues: u28 (ref), u9 (ref), u29 (ref), ReducedMotionEnabled (copy), CanvasGroup (copy), u12 (copy), TweenService (ref), UIScale (copy), math_max_ret (copy)
        if u28 then
            return;
        end;

        u28 = true;
        u9 = nil;

        if u29 then
            u29:Disconnect();
            u29 = nil;
        end;

        if ReducedMotionEnabled or not CanvasGroup.Parent then
            CanvasGroup:Destroy();
            u12();

            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        TweenService:Create(UIScale, TweenInfo_new_ret, {
            Scale = 0.94
        }):Play();
        local v30 = TweenService:Create(CanvasGroup, TweenInfo_new_ret, {
            GroupTransparency = 1,
            Position = UDim2.new(0.5, 0, 0, math_max_ret - 20)
        });
        v30.Completed:Once(function() -- Line: 396
            -- upvalues: CanvasGroup (ref), u12 (ref)
            CanvasGroup:Destroy();
            u12();
        end);
        v30:Play();
    end;

    u9 = finish;
    TextButton.Activated:Connect(function() -- Line: 404
        -- upvalues: GameAudio (ref), finish (copy)
        GameAudio.Play("Click");
        finish();
    end);

    if ReducedMotionEnabled then
        Frame2.Visible = false;
    else
        local TweenInfo_new_ret = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        TweenService:Create(UIScale, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
        TweenService:Create(CanvasGroup, TweenInfo_new_ret, {
            GroupTransparency = 0,
            Position = UDim2.new(0.5, 0, 0, math_max_ret)
        }):Play();
        TweenService:Create(Frame2, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(1.25, 0, -0.4, 0)
        }):Play();
        task.delay(v13.duration * 0.48, function() -- Line: 420
            -- upvalues: u28 (ref), Frame2 (copy), TweenService (ref)
            if u28 or not Frame2.Parent then
                return;
            end;

            Frame2.Position = UDim2.new(-0.25, 0, -0.4, 0);
            TweenService:Create(Frame2, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Position = UDim2.new(1.25, 0, -0.4, 0)
            }):Play();
        end);
    end;

    TweenService:Create(Frame5, TweenInfo.new(v13.duration, Enum.EasingStyle.Linear), {
        Size = UDim2.fromScale(0, 1)
    }):Play();
    local os_clock_ret = os.clock();

    if not ReducedMotionEnabled then
        u29 = RunService.RenderStepped:Connect(function() -- Line: 437
            -- upvalues: u28 (ref), CanvasGroup (copy), os_clock_ret (copy), UIGradient2 (copy), ImageLabel2 (copy), ImageLabel (copy), u26 (copy), u16 (copy)
            if u28 or not CanvasGroup.Parent then
                return;
            end;

            local v31 = os.clock() - os_clock_ret;
            UIGradient2.Rotation = v31 * 68 % 360;
            local v32 = math.sin(v31 * 4.2) * 0.06 + 1;
            ImageLabel2.Size = UDim2.fromScale(v32, v32);
            ImageLabel.ImageTransparency = math.sin(v31 * 4.2) * 0.14 + 0.36;

            for _, v in ipairs(u26) do
                local v33 = (v31 * v.speed + v.phase) % 1;
                local f = v.f;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v34 = v.x0 + math.sin(v31 * 3 + v.phase * 6) * 8;
                f.Position = UDim2_fromOffset(math.round(v34), (math.round(u16 - 8 - v33 * (u16 - 6))));
                local f2 = v.f;
                local v35 = 1 - math.sin(v33 * 3.141592653589793) * 0.9;
                f2.BackgroundTransparency = math.clamp(v35, 0.08, 0.98);
            end;
        end);
    end;

    task.delay(v13.duration, finish);
end;

local function pump() -- Line: 458
    -- upvalues: u7 (ref), u6 (copy), ClientSettings (copy), u8 (ref), showOne (copy), pump (copy)
    if u7 then
        return;
    end;

    local table_remove_ret = table.remove(u6, 1);

    while table_remove_ret and not table_remove_ret.isPreview and ClientSettings.Get("hsb") == true do
        table_remove_ret = table.remove(u6, 1);
    end;

    if not table_remove_ret then
        return;
    end;

    u7 = true;
    u8 = table_remove_ret.isPreview == true;
    local success, result = pcall(showOne, table_remove_ret, function() -- Line: 467
        -- upvalues: u7 (ref), u8 (ref), pump (ref)
        u7 = false;
        u8 = false;
        pump();
    end);

    if not success then
        warn("[BroadcastBanner] failed:", result);
        u7 = false;
        u8 = false;
        pump();
    end;
end;

ClientSettings.Changed:Connect(function(p36: string?) -- Line: 480
    -- upvalues: ClientSettings (copy), u6 (copy), u7 (ref), u8 (ref), u9 (ref)
    if (p36 == nil or p36 == "hsb") and ClientSettings.Get("hsb") == true then
        for i = #u6, 1, -1 do
            local v37;

            if u6[i].isPreview then
                v37 = i;
            else
                table.remove(u6, i);
                v37 = i;
            end;
        end;

        if u7 and (not u8 and u9) then
            u9();
        end;
    end;
end);

function u1.Show(p38: table) -- Line: 491
    -- upvalues: u4 (copy), ClientSettings (copy), u6 (copy), pump (copy)
    if not u4[p38.styleId] then
        return;
    end;

    if not p38.isPreview and ClientSettings.Get("hsb") == true then
        return;
    end;

    if #u6 >= 3 then
        table.remove(u6, 1);
    end;

    table.insert(u6, p38);
    pump();
end;

function u1.Preview(p39: string, p40: string) -- Line: 499
    -- upvalues: u1 (copy), u4 (copy), u6 (copy), u7 (ref), u9 (ref)
    u1.PlaySound(p39);

    if not u4[p39] then
        return;
    end;

    table.clear(u6);
    local v41 = {
        worldText = "`$BONFIRE",
        isPreview = true,
        styleId = p39,
        senderToken = p40,
        bodyText = p39 == "sb_phoenix" and "The Great Harvest Bonfire blazes across every server!" or "Stoking the Great Harvest Bonfire in BONFIRE!"
    };

    if not (u7 and u9) then
        u1.Show(v41);

        return;
    end;

    table.insert(u6, v41);
    u9();
end;

return u1;