-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedFirst = game:GetService("ReplicatedFirst");
local RunService = game:GetService("RunService");
local TeleportService = game:GetService("TeleportService");
local Color3_fromRGB_ret = Color3.fromRGB(7, 13, 20);
local Color3_fromRGB_ret2 = Color3.fromRGB(7, 17, 27);
local Color3_fromRGB_ret3 = Color3.fromRGB(244, 247, 250);
local Color3_fromRGB_ret4 = Color3.fromRGB(245, 196, 105);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 233, 172);
local Color3_fromRGB_ret6 = Color3.fromRGB(108, 232, 196);
local Color3_fromRGB_ret7 = Color3.fromRGB(154, 216, 240);
local Color3_fromRGB_ret8 = Color3.fromRGB(166, 191, 208);
local Color3_fromRGB_ret9 = Color3.fromRGB(201, 242, 102);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);

local function syncShadowedLabel(p1: userdata?, p2: string?) -- Line: 57
    if not p1 then
        return;
    end;

    if p2 ~= nil and p1.Text ~= p2 then
        p1.Text = p2;
    end;

    local TextShadow = p1:FindFirstChild("TextShadow");
    local TextFace = p1:FindFirstChild("TextFace");

    if not (TextShadow and TextShadow:IsA("TextLabel") or TextFace and TextFace:IsA("TextLabel")) then
        return;
    end;

    local v3 = p1:FindFirstChildOfClass("UITextSizeConstraint");
    local v4 = (p1.TextScaled or p1.TextSize >= 22) and 2 or 1;

    for _, v in ipairs({ TextShadow, TextFace }) do
        if v and v:IsA("TextLabel") then
            v.Text = p1.Text;
            v.TextSize = p1.TextSize;
            v.TextScaled = p1.TextScaled;
            v.FontFace = p1.FontFace;
            v.TextXAlignment = p1.TextXAlignment;
            v.TextYAlignment = p1.TextYAlignment;
            v.TextTruncate = p1.TextTruncate;
            v.TextWrapped = p1.TextWrapped;
            v.RichText = p1.RichText;
            local v5 = v:FindFirstChildOfClass("UITextSizeConstraint");

            if v5 then
                if v3 then
                    v5.MaxTextSize = v3.MaxTextSize;
                    v5.MinTextSize = v3.MinTextSize;
                elseif p1.TextScaled then
                    v5.MaxTextSize = 100;
                    v5.MinTextSize = 1;
                else
                    v5.MaxTextSize = math.clamp(p1.TextSize, 1, 100);
                    v5.MinTextSize = 1;
                end;
            end;
        end;
    end;

    if TextShadow and TextShadow:IsA("TextLabel") then
        TextShadow.Position = UDim2.fromOffset(v4, v4);
    end;

    if TextFace and TextFace:IsA("TextLabel") then
        TextFace.TextColor3 = p1.TextColor3;
    end;
end;

local function reviveCover(u6: userdata) -- Line: 105
    -- upvalues: syncShadowedLabel (copy), RunService (copy), GuiService (copy)
    local os_clock_ret = os.clock();
    local Attribute = u6:GetAttribute("HopProgress");
    local u7 = typeof(Attribute) ~= "number" and 0.36 or math.clamp(Attribute, 0.32, 0.55);

    for _, descendant in ipairs(u6:GetDescendants()) do
        if descendant:IsA("TextLabel") and (descendant:FindFirstChild("TextFace") or descendant:FindFirstChild("TextShadow")) then
            syncShadowedLabel(descendant, nil);
        end;
    end;

    local u8 = {};
    local Starfield = u6:FindFirstChild("Starfield", true);

    if Starfield then
        local v9 = 0;

        for _, child in ipairs(Starfield:GetChildren()) do
            if child:IsA("Frame") then
                v9 = v9 + 1;
                table.insert(u8, {
                    dot = child,
                    phase = v9 * 1.17,
                    speed = v9 % 5 * 0.22 + 0.9,
                    base = child.BackgroundTransparency
                });
            end;
        end;
    end;

    local u10 = {};
    local SnowMotes = u6:FindFirstChild("SnowMotes", true);

    if SnowMotes then
        local v11 = 0;

        for _, child in ipairs(SnowMotes:GetChildren()) do
            if child:IsA("Frame") then
                v11 = v11 + 1;
                table.insert(u10, {
                    dot = child,
                    x = child.Position.X.Scale,
                    y = child.Position.Y.Scale,
                    speed = v11 % 4 * 0.006 + 0.02,
                    sway = v11 % 3 * 0.004 + 0.009,
                    phase = v11 * 0.85
                });
            end;
        end;
    end;

    local AuroraPulse = u6:FindFirstChild("AuroraPulse", true);
    local HangingLantern = u6:FindFirstChild("HangingLantern", true);
    local LanternHaloOuter = u6:FindFirstChild("LanternHaloOuter", true);
    local LanternHaloInner = u6:FindFirstChild("LanternHaloInner", true);
    local EmeraldFirefly = u6:FindFirstChild("EmeraldFirefly", true);
    local GoldFirefly = u6:FindFirstChild("GoldFirefly", true);
    local CrestHaloOuter = u6:FindFirstChild("CrestHaloOuter", true);
    local CrestHaloInner = u6:FindFirstChild("CrestHaloInner", true);
    local Stage = u6:FindFirstChild("Stage", true);
    local Percent = u6:FindFirstChild("Percent", true);
    local ProgressBar = u6:FindFirstChild("ProgressBar", true);
    local u12;

    if ProgressBar then
        u12 = ProgressBar:FindFirstChild("FillClip", true);
    else
        u12 = nil;
    end;

    local u13;

    if u12 then
        u13 = u12:FindFirstChild("Fill");
    else
        u13 = nil;
    end;

    local Meter = u6:FindFirstChild("Meter", true);
    local u14;

    if Meter then
        u14 = Meter:FindFirstChild("Fill", true);
    else
        u14 = nil;
    end;

    local u15;

    if Meter then
        u15 = Meter:FindFirstChild("Spark", true);
    else
        u15 = nil;
    end;

    local u16 = nil;
    u16 = RunService.PreRender:Connect(function(p17) -- Line: 174
        -- upvalues: u6 (copy), u16 (ref), os_clock_ret (copy), GuiService (ref), u7 (ref), ProgressBar (copy), u12 (copy), u13 (copy), u14 (copy), u15 (copy), Meter (copy), Percent (copy), syncShadowedLabel (ref), Stage (copy), u8 (copy), u10 (copy), AuroraPulse (copy), HangingLantern (copy), LanternHaloOuter (copy), LanternHaloInner (copy), EmeraldFirefly (copy), GoldFirefly (copy), CrestHaloOuter (copy), CrestHaloInner (copy)
        if not (u6.Parent and (u6.Name == "ServerHopCover" and u6:GetAttribute("HopAdopted") ~= true)) then
            u16:Disconnect();

            return;
        end;

        local v18 = os.clock() - os_clock_ret;
        local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
        local v19 = (1 - math.exp(-v18 / 2.2)) * 0.16 + 0.36;

        if u7 < v19 then
            if not ReducedMotionEnabled then
                v19 = u7 + (v19 - u7) * (1 - math.exp(-6 * p17));
            end;

            u7 = v19;
        end;

        u6:SetAttribute("HopProgress", u7);

        if ProgressBar and (u12 and u13) then
            local v20;

            if ProgressBar.AbsoluteSize.X > 1 then
                v20 = ProgressBar.AbsoluteSize.X;
            else
                v20 = ProgressBar.Size.X.Offset;
            end;

            local math_max_ret = math.max(0, v20 - 8);
            local v21;

            if u7 <= 0.005 then
                v21 = 0;
            else
                local math_round_ret = math.round(math_max_ret * u7);
                local math_max_ret2 = math.max(14, math_round_ret);
                v21 = math.min(math_max_ret, math_max_ret2);
            end;

            u12.Size = UDim2.new(0, v21, 1, -8);
            u13.Size = UDim2.new(0, math.max(v21, 20), 1, 2);
            u12.Visible = v21 > 0;
        end;

        if u14 then
            u14.Size = UDim2.fromScale(u7, 1);
        end;

        if u15 and Meter then
            u15.Visible = u7 > 0.01;
            local math_max_ret = math.max(0, Meter.AbsoluteSize.X - 8 - 11);
            local math_max_ret2 = math.max(0, Meter.AbsoluteSize.Y - 7 - 10);
            u15.Position = UDim2.fromOffset(math.round(math_max_ret * u7) + 8, math.round(math_max_ret2 * 0.5) + 7);
        end;

        if Percent then
            local string_format_ret = string.format("%d%%", (math.floor(u7 * 100 + 0.5)));

            if Percent.Text ~= string_format_ret then
                syncShadowedLabel(Percent, string_format_ret);
            end;
        end;

        if Stage then
            local v22 = v18 < 1 and "Connected to server..." or "Loading session...";

            if Stage.Text ~= v22 then
                syncShadowedLabel(Stage, v22);
            end;
        end;

        if ReducedMotionEnabled then
            return;
        end;

        local os_clock_ret2 = os.clock();

        for _, v in ipairs(u8) do
            local dot = v.dot;
            local v23 = v.base + math.sin(os_clock_ret2 * v.speed + v.phase) * 0.24;
            dot.BackgroundTransparency = math.clamp(v23, 0.06, 0.94);
        end;

        for _, v in ipairs(u10) do
            local v24 = (v.x + math.sin(os_clock_ret2 * 0.72 + v.phase) * v.sway) % 1;
            v.dot.Position = UDim2.fromScale(v24, (v.y + v18 * v.speed) % 1.06 - 0.03);
        end;

        if AuroraPulse then
            AuroraPulse.BackgroundTransparency = math.sin(os_clock_ret2 * 1.1) * 0.08 + 0.76;
            AuroraPulse.Position = UDim2.fromScale(0.5, (math.sin(os_clock_ret2 * 0.85) * 0.8 + 7) / 36);
        end;

        if HangingLantern then
            local v25 = math.sin(os_clock_ret2 * 1.45) * 4.2;
            HangingLantern.Rotation = v25;
            local math_rad_ret = math.rad(v25);
            local v26 = -math.sin(math_rad_ret) * 0.2;
            local v27 = math.sin(os_clock_ret2 * 2.1) * 0.5 + 0.5;

            if LanternHaloOuter then
                LanternHaloOuter.Position = UDim2.fromScale(v26 + 0.5, 0.4444444444444444);
                LanternHaloOuter.BackgroundTransparency = 0.78 - v27 * 0.08;
            end;

            if LanternHaloInner then
                LanternHaloInner.Position = UDim2.fromScale(v26 + 0.5, 0.4444444444444444);
                LanternHaloInner.BackgroundTransparency = 0.74 - v27 * 0.1;
            end;
        end;

        if EmeraldFirefly then
            EmeraldFirefly.Position = UDim2.fromScale(math.cos(os_clock_ret2 * 1.15) * 0.045714285714285714 + 0.7428571428571429, math.sin(os_clock_ret2 * 2.1) * 0.06666666666666667 + 0.4722222222222222);
        end;

        if GoldFirefly then
            GoldFirefly.Position = UDim2.fromScale(math.cos(os_clock_ret2 * 1.15 + 2.4) * 0.037142857142857144 + 0.2571428571428571, math.sin(os_clock_ret2 * 2.1 + 2.4) * 0.05555555555555555 + 0.5555555555555556);
        end;

        local v28 = math.sin(os_clock_ret2 * 2.3) * 0.05;

        if CrestHaloOuter then
            CrestHaloOuter.BackgroundTransparency = math.clamp(0.9 - u7 * 0.44 - v28, 0.38, 0.94);
        end;

        if CrestHaloInner then
            CrestHaloInner.BackgroundTransparency = math.clamp(0.86 - u7 * 0.46 - v28, 0.32, 0.92);
        end;
    end);
end;

local function buildFallbackCover(p29: string?, p30: boolean) -- Line: 271
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret8 (copy), Font_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret9 (copy), Font_new_ret2 (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ServerHopCover";
    ScreenGui.DisplayOrder = 1000;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ClipToDeviceSafeArea = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui:SetAttribute("HopFallbackCover", true);
    ScreenGui:SetAttribute("HopProgress", 0.36);

    if p29 then
        ScreenGui:SetAttribute("HopWorld", string.upper(p29));
    end;

    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Fade";
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Parent = ScreenGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "HopScale";
    UIScale.Scale = 1;
    UIScale.Parent = CanvasGroup;
    local Frame = Instance.new("Frame");
    Frame.Name = "WorldLoadingScreen";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.BorderSizePixel = 0;
    Frame.Active = true;
    Frame.Parent = CanvasGroup;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Starfield";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = 1;
    Frame2.Parent = Frame;
    local Random_new_ret = Random.new(7031);

    for i = 1, 44 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Star";
        Frame3.BorderSizePixel = 0;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        local v31 = Random_new_ret:NextNumber() > 0.8 and 3 or 2;
        Frame3.Size = UDim2.fromOffset(v31, v31);
        Frame3.Position = UDim2.fromScale(Random_new_ret:NextNumber(0.02, 0.98), Random_new_ret:NextNumber(0.03, 0.95));
        local v32;

        if Random_new_ret:NextNumber() > 0.72 then
            v32 = Color3_fromRGB_ret5;
        else
            v32 = Color3.fromRGB(206, 234, 252);
        end;

        Frame3.BackgroundColor3 = v32;
        Frame3.BackgroundTransparency = Random_new_ret:NextNumber(0.32, 0.72);
        Frame3.Parent = Frame2;
        local _ = i;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "CrestHaloOuter";
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.new(0.5, 0, 0.44, 0);
    Frame3.Size = UDim2.fromOffset(104, 104);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame3.BackgroundTransparency = 0.84;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame3;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "CrestHaloInner";
    Frame4.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame4.Position = UDim2.new(0.5, 0, 0.44, 0);
    Frame4.Size = UDim2.fromOffset(72, 72);
    Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame4.BackgroundTransparency = 0.78;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 3;
    Frame4.Parent = Frame;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(1, 0);
    UICorner2.Parent = Frame4;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Crest";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 0, 0.44, 0);
    ImageLabel.Size = UDim2.fromOffset(64, 64);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://125210767219401";
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 4;
    ImageLabel.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Caption";
    TextLabel.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel.Position = UDim2.new(0.5, 0, 0.44, 46);
    TextLabel.Size = UDim2.new(0.84, 0, 0, 24);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret2;
    TextLabel.Text = p30 and "Finding the best server" or "Switching servers";
    TextLabel.TextColor3 = Color3_fromRGB_ret8;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextSize = 15;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "WorldName";
    TextLabel2.AnchorPoint = Vector2.new(0.5, 0);
    TextLabel2.Position = UDim2.new(0.5, 0, 0.44, 70);
    TextLabel2.Size = UDim2.new(0.84, 0, 0, 38);
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.Text = not p29 and "FireflyTopia" or string.upper(p29);
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextSize = 30;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = Frame;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Meter";
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0);
    ImageLabel2.Position = UDim2.new(0.5, 0, 0.44, 134);
    ImageLabel2.Size = UDim2.new(0.84, 0, 0, 28);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = "rbxassetid://111792811910166";
    ImageLabel2.ScaleType = Enum.ScaleType.Slice;
    ImageLabel2.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 4;
    ImageLabel2.Parent = Frame;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(420, 28);
    UISizeConstraint.MinSize = Vector2.new(200, 24);
    UISizeConstraint.Parent = ImageLabel2;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "ChatFill";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret2;
    Frame5.BorderSizePixel = 0;
    Frame5.Position = UDim2.fromOffset(8, 7);
    Frame5.Size = UDim2.new(1, -19, 1, -17);
    Frame5.ZIndex = 3;
    Frame5.Parent = ImageLabel2;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Clip";
    Frame6.BackgroundTransparency = 1;
    Frame6.ClipsDescendants = true;
    Frame6.Position = UDim2.fromOffset(8, 7);
    Frame6.Size = UDim2.new(1, -19, 1, -17);
    Frame6.ZIndex = 5;
    Frame6.Parent = ImageLabel2;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Fill";
    Frame7.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame7.BorderSizePixel = 0;
    Frame7.Size = UDim2.fromScale(0.36, 1);
    Frame7.ZIndex = 5;
    Frame7.Parent = Frame6;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret4), ColorSequenceKeypoint.new(0.55, Color3_fromRGB_ret6), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret7) });
    UIGradient.Parent = Frame7;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Spark";
    Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame8.BackgroundColor3 = Color3_fromRGB_ret9;
    Frame8.BackgroundTransparency = 0.45;
    Frame8.BorderSizePixel = 0;
    Frame8.Size = UDim2.fromOffset(12, 12);
    Frame8.ZIndex = 6;
    Frame8.Parent = ImageLabel2;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(1, 0);
    UICorner3.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "StageRow";
    Frame9.AnchorPoint = Vector2.new(0.5, 1);
    Frame9.Position = UDim2.new(0.5, 0, 0.44, 130);
    Frame9.Size = UDim2.new(0.84, 0, 0, 20);
    Frame9.BackgroundTransparency = 1;
    Frame9.ZIndex = 4;
    Frame9.Parent = Frame;
    local UISizeConstraint2 = Instance.new("UISizeConstraint");
    UISizeConstraint2.MaxSize = Vector2.new(420, 20);
    UISizeConstraint2.MinSize = Vector2.new(200, 18);
    UISizeConstraint2.Parent = Frame9;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Stage";
    TextLabel3.Position = UDim2.fromOffset(8, 0);
    TextLabel3.Size = UDim2.new(1, -83, 1, 0);
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = Font_new_ret2;
    TextLabel3.Text = "Connected to server...";
    TextLabel3.TextColor3 = Color3_fromRGB_ret7;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextSize = 13;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 4;
    TextLabel3.Parent = Frame9;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Percent";
    TextLabel4.AnchorPoint = Vector2.new(1, 0);
    TextLabel4.Position = UDim2.new(1, -11, 0, 0);
    TextLabel4.Size = UDim2.fromOffset(60, 20);
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = Font_new_ret2;
    TextLabel4.Text = "36%";
    TextLabel4.TextColor3 = Color3_fromRGB_ret5;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextSize = 13;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel4.ZIndex = 4;
    TextLabel4.Parent = Frame9;

    return ScreenGui;
end;

local success, result = pcall(function() -- Line: 501
    -- upvalues: TeleportService (copy)
    return TeleportService:GetArrivingTeleportGui();
end);
local v35, v36, v37 = (function() -- Line: 44, Name: readHopData
    -- upvalues: TeleportService (copy)
    local success2, result2 = pcall(function() -- Line: 45
        -- upvalues: TeleportService (ref)
        return TeleportService:GetLocalPlayerTeleportData();
    end);

    if not success2 or typeof(result2) ~= "table" then
        return false, nil, false;
    end;

    local v33;

    if typeof(result2.world) == "string" and result2.world ~= "" then
        v33 = result2.world;
    elseif typeof(result2.staffWorld) == "string" and result2.staffWorld ~= "" then
        v33 = result2.staffWorld;
    else
        v33 = nil;
    end;

    local v34;

    if result2.gathered == true then
        v34 = v33 == nil;
    else
        v34 = false;
    end;

    return (v33 ~= nil or (result2.refreshed == true or (result2.gathered == true or result2.overflow == true))) and true or result2.host ~= nil, v33, v34;
end)();

if not (success and (result and (result:IsA("ScreenGui") and result.Name == "ServerHopCover"))) then
    if v35 then
        local u38 = buildFallbackCover(v36, v37);
        u38.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
        ReplicatedFirst:RemoveDefaultLoadingScreen();
        reviveCover(u38);
        task.delay(90, function() -- Line: 516
            -- upvalues: u38 (copy)
            if u38.Parent and u38.Name == "ServerHopCover" then
                u38:Destroy();
            end;
        end);
    end;

    return;
end;

result.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
ReplicatedFirst:RemoveDefaultLoadingScreen();
reviveCover(result);
task.delay(90, function() -- Line: 508
    -- upvalues: result (copy)
    if result.Parent and result.Name == "ServerHopCover" then
        result:Destroy();
    end;
end);