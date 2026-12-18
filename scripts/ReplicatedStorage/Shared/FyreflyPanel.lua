-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local FyreflyCoreConfig = require(script_Parent.FyreflyCoreConfig);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PetCompanion = require(script_Parent.PetCompanion);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local Color3_fromRGB_ret = Color3.fromRGB(248, 253, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(210, 238, 248);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 224, 140);
local Color3_fromRGB_ret4 = Color3.fromRGB(94, 242, 194);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 208, 116);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 155, 147);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret7 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret8 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret9 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret10 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret11 = Color3.fromRGB(62, 46, 20);
local Color3_fromRGB_ret12 = Color3.fromRGB(10, 54, 56);
local Color3_fromRGB_ret13 = Color3.fromRGB(48, 134, 168);
local Color3_fromRGB_ret14 = Color3.fromRGB(10, 44, 60);
local Color3_fromRGB_ret15 = Color3.fromRGB(24, 124, 88);
local Color3_fromRGB_ret16 = Color3.fromRGB(20, 107, 76);
local Color3_fromRGB_ret17 = Color3.fromRGB(132, 92, 20);
local Color3_fromRGB_ret18 = Color3.fromRGB(43, 75, 94);
local Color3_fromRGB_ret19 = Color3.fromRGB(54, 87, 107);
local Color3_fromRGB_ret20 = Color3.fromRGB(24, 84, 120);
local Color3_fromRGB_ret21 = Color3.fromRGB(54, 98, 122);
local Color3_fromRGB_ret22 = Color3.fromRGB(154, 52, 58);
local Color3_fromRGB_ret23 = Color3.fromRGB(47, 79, 98);
local Color3_fromRGB_ret24 = Color3.fromRGB(42, 128, 162);
local Color3_fromRGB_ret25 = Color3.fromRGB(22, 74, 96);
local Color3_fromRGB_ret26 = Color3.fromRGB(20, 94, 70);
local Color3_fromRGB_ret27 = Color3.fromRGB(126, 38, 44);
local TweenInfo_new_ret = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function uploaded(p2: string) -- Line: 150
    -- upvalues: AssetImages (copy)
    local v3 = AssetImages.Get(p2);

    if v3:find("^rbxassetid://") then
        return v3;
    end;

    return nil;
end;

local u4 = AssetImages.Get("options_button.png");

if not u4:find("^rbxassetid://") then
    u4 = nil;
end;

local u5 = AssetImages.Get("options_track.png");

if not u5:find("^rbxassetid://") then
    u5 = nil;
end;

local u6 = AssetImages.Get("options_icons.png");

if not u6:find("^rbxassetid://") then
    u6 = nil;
end;

local u7 = AssetImages.Get("profile_bar.png");

if not u7:find("^rbxassetid://") then
    u7 = nil;
end;

local u8 = AssetImages.Get("profile_spark.png");

if not u8:find("^rbxassetid://") then
    u8 = nil;
end;

local u9 = AssetImages.Get("fyrefly_type_iv.png");

if not u9:find("^rbxassetid://") then
    u9 = nil;
end;

local u10 = AssetImages.Get("sam_icon.png");
local u11 = u4 and -3 or -2;
local u12 = setmetatable({}, {
    __mode = "k"
});

local function moving() -- Line: 167
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function commas(p13: number) -- Line: 171
    local string_format = string.format;
    local math_max_ret = math.max(0, p13);

    return string_format("%d", (math.floor(math_max_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p14: userdata, p15: string) -- Line: 176
    local Frame = Instance.new("Frame");
    Frame.Name = p15;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p14;

    return Frame;
end;

local function pixelWell(p16: userdata, p17: string, p18, p19: number) -- Line: 185
    -- upvalues: u5 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p17;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ZIndex = p19;

    if u5 then
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u5;
        ImageLabel.ImageColor3 = p18;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.SliceCenter = Rect.new(2, 2, 14, 10);
        ImageLabel.SliceScale = 2;
    else
        ImageLabel.Image = "";
        ImageLabel.BackgroundTransparency = 0;
        ImageLabel.BackgroundColor3 = p18;
    end;

    ImageLabel.Parent = p16;

    return ImageLabel;
end;

local function makeLabel(p20: userdata, p21: string, p22: string, p23, p24: number, p25: boolean, p26: boolean, p27: number) -- Line: 207
    -- upvalues: FONT (copy), FONT_SEMI (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p21;
    TextLabel.BackgroundTransparency = 1;
    local v28;

    if p25 then
        v28 = FONT;
    else
        v28 = FONT_SEMI;
    end;

    TextLabel.FontFace = v28;
    TextLabel.Text = p22;
    TextLabel.TextColor3 = p23;
    TextLabel.TextSize = p24;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p27;
    TextLabel.Parent = p20;

    if p26 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function skinButton(p29: userdata, p30) -- Line: 236
    -- upvalues: u4 (copy), AssetImages (copy)
    p29.BackgroundTransparency = 1;
    p29.ResampleMode = Enum.ResamplerMode.Pixelated;
    p29.ScaleType = Enum.ScaleType.Slice;
    p29.ImageColor3 = p30;

    if u4 then
        p29.Image = u4;
        p29.SliceCenter = Rect.new(2, 2, 14, 11);
        p29.SliceScale = 2;

        return;
    end;

    p29.Image = AssetImages.Get("gui_box_upwhite.png");
    p29.SliceCenter = Rect.new(9, 9, 22, 22);
    p29.SliceScale = 1;
end;

local function attachFocusFrame(u31: userdata, u32: number) -- Line: 253
    -- upvalues: ACCENT (copy), GuiService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FocusRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u31;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    Frame.ZIndex = u32;

    local function edge(p33: string, p34, p35) -- Line: 259
        -- upvalues: ACCENT (ref), u32 (copy), Frame (copy)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = p33;
        Frame2.BorderSizePixel = 0;
        Frame2.BackgroundColor3 = ACCENT;
        Frame2.Position = p34;
        Frame2.Size = p35;
        Frame2.ZIndex = u32;
        Frame2.Parent = Frame;
    end;

    local UDim2_fromOffset_ret = UDim2.fromOffset(1, 1);
    local UDim2_new_ret = UDim2.new(1, -2, 0, 2);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Top";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = ACCENT;
    Frame2.Position = UDim2_fromOffset_ret;
    Frame2.Size = UDim2_new_ret;
    Frame2.ZIndex = u32;
    Frame2.Parent = Frame;
    local UDim2_new_ret2 = UDim2.new(0, 1, 1, -3);
    local UDim2_new_ret3 = UDim2.new(1, -2, 0, 2);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Bot";
    Frame3.BorderSizePixel = 0;
    Frame3.BackgroundColor3 = ACCENT;
    Frame3.Position = UDim2_new_ret2;
    Frame3.Size = UDim2_new_ret3;
    Frame3.ZIndex = u32;
    Frame3.Parent = Frame;
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(1, 1);
    local UDim2_new_ret4 = UDim2.new(0, 2, 1, -2);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Left";
    Frame4.BorderSizePixel = 0;
    Frame4.BackgroundColor3 = ACCENT;
    Frame4.Position = UDim2_fromOffset_ret2;
    Frame4.Size = UDim2_new_ret4;
    Frame4.ZIndex = u32;
    Frame4.Parent = Frame;
    local UDim2_new_ret5 = UDim2.new(1, -3, 0, 1);
    local UDim2_new_ret6 = UDim2.new(0, 2, 1, -2);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Right";
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = ACCENT;
    Frame5.Position = UDim2_new_ret5;
    Frame5.Size = UDim2_new_ret6;
    Frame5.ZIndex = u32;
    Frame5.Parent = Frame;

    return function() -- Line: 274
        -- upvalues: Frame (copy), GuiService (ref), u31 (copy)
        Frame.Visible = GuiService.SelectedObject == u31;
    end;
end;

local function drawItemIcon(p36: userdata, p37: number, p38: number, p39: number, p40: number?) -- Line: 279
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "ItemIcon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p36;
    Frame.Size = UDim2.fromOffset(p38, p38);
    Frame.ZIndex = p39;
    local v41 = ItemAtlas[p37];

    if v41 then
        ItemIcon.Draw(Frame, v41, UDim2.fromScale(1, 1), true);
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("ImageLabel") then
            descendant.ZIndex = p39 + 1;

            if p40 then
                descendant.ImageTransparency = p40;
            end;
        elseif descendant:IsA("GuiObject") then
            descendant.ZIndex = p39 + 1;
        end;
    end;

    return Frame;
end;

local function batteryColor(p42: number, p43: boolean, p44: boolean) -- Line: 300
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy)
    if p43 then
        if p44 then
            return Color3_fromRGB_ret3;
        end;

        return Color3_fromRGB_ret4;
    end;

    if p42 <= 0 then
        return Color3_fromRGB_ret6;
    end;

    if p42 < 0.25 then
        return Color3_fromRGB_ret5;
    end;

    return Color3_fromRGB_ret4;
end;

local function tierColor(p45: number) -- Line: 312
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy)
    if p45 >= 40 then
        return Color3_fromRGB_ret3;
    end;

    if p45 >= 25 then
        return Color3_fromRGB_ret4;
    end;

    return Color3_fromRGB_ret2;
end;

function v1.Get(u46: userdata, u47: userdata) -- Line: 321
    -- upvalues: u12 (copy), Color3_fromRGB_ret14 (copy), GameConsole (copy), Color3_fromRGB_ret7 (copy), pixelWell (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret16 (copy), FyreflyCoreConfig (copy), InventoryConfig (copy), InventoryChrome (copy), skinButton (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy), attachFocusFrame (copy), makeLabel (copy), u11 (copy), ReplicatedStorage (copy), PetCompanion (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret19 (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret17 (copy), u9 (copy), RunService (copy), ItemAtlas (copy), Color3_fromRGB_ret27 (copy), u5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret2 (copy), FONT (copy), Color3_fromRGB_ret10 (copy), u7 (copy), u8 (copy), Color3_fromRGB_ret9 (copy), drawItemIcon (copy), commas (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret15 (copy), ACCENT (copy), GameAudio (copy), Color3_fromRGB_ret20 (copy), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret22 (copy), u10 (copy), Color3_fromRGB_ret13 (copy), DialogMotion (copy), u6 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret25 (copy), UserInputService (copy)
    local v48 = u12[u46];

    if v48 then
        return v48;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FyreflyCoreGui";
    ScreenGui.DisplayOrder = 44;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u46;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Shade";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = Color3_fromRGB_ret14;
    TextButton.BackgroundTransparency = 0.45;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.Active = true;
    TextButton.ZIndex = 1;
    TextButton.Parent = ScreenGui;
    local u49 = GameConsole.Box("ImageLabel", TextButton, "Panel", Color3_fromRGB_ret7, 0.22);
    u49.Visible = false;
    u49.AnchorPoint = Vector2.new(0.5, 0.5);
    u49.Position = UDim2.fromScale(0.5, 0.5);
    u49.Active = true;
    u49.ZIndex = 2;
    local Frame = Instance.new("Frame");
    Frame.Name = "Content";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u49;
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 4;
    local u50 = pixelWell(u49, "Toast", Color3_fromRGB_ret26, 30);
    u50.AnchorPoint = Vector2.new(0.5, 1);
    u50.Position = UDim2.new(0.5, 0, 1, -16);
    u50.Size = UDim2.new(1, -32, 0, 40);
    u50.Visible = false;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Accent";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame2.Position = UDim2.fromOffset(4, 3);
    Frame2.Size = UDim2.new(1, -8, 0, 2);
    Frame2.ZIndex = 31;
    Frame2.Parent = u50;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = "";
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = 13;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 32;
    TextLabel.Parent = u50;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextWrapped = true;
    TextLabel.TextTruncate = Enum.TextTruncate.None;
    TextLabel.Position = UDim2.fromOffset(10, 6);
    TextLabel.Size = UDim2.new(1, -20, 1, -10);
    local u51 = false;
    local u52 = false;
    local u53 = false;
    local u54 = 0;
    local u55 = 0;
    local u56 = "";
    local u57 = 0;
    local u58 = false;
    local u59 = 0;
    local u60 = 0;
    local u61 = "reactor";
    local u62 = nil;
    local u63 = nil;
    local u64 = nil;
    local u65 = nil;
    local u66 = nil;
    local u67 = 0;
    local u68 = false;
    local u69 = 0;
    local u70 = false;
    local u71 = nil;
    local u72 = nil;
    local u73 = nil;
    local u74 = 0;
    local u75 = Color3_fromRGB_ret16;
    local u76 = false;
    local u77 = {};
    local u78 = {};
    local u79 = {};

    local function bindAction(p80: userdata, p81: function) -- Line: 414
        -- upvalues: u79 (copy)
        u79[p80] = p81;
        p80.Activated:Connect(p81);
    end;

    local Attribute = u47:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR);
    local u82;

    if typeof(Attribute) == "number" then
        u82 = Attribute;
    else
        u82 = nil;
    end;

    local v83 = FyreflyCoreConfig.ClampResonance(Attribute);
    local v84 = FyreflyCoreConfig.TierFor(v83);
    local AUTO_PLACE_MIN_RESONANCE = FyreflyCoreConfig.AUTO_PLACE_MIN_RESONANCE;
    local u85 = {
        active = false,
        autoOn = false,
        markCount = 0,
        remoteItem = 0,
        remoteName = "",
        remoteCount = 0,
        owned = InventoryConfig.Count(u47, FyreflyCoreConfig.PET_ID) > 0,
        resonance = v83,
        minResonance = AUTO_PLACE_MIN_RESONANCE,
        autoUnlocked = AUTO_PLACE_MIN_RESONANCE <= v83,
        tierName = v84.tierName,
        unlimited = v84.unlimited,
        battery = FyreflyCoreConfig.ClampBattery(u47:GetAttribute(FyreflyCoreConfig.BATTERY_ATTR), v84.maxBattery),
        maxBattery = v84.maxBattery,
        costPerPlace = v84.costPerPlace,
        maxMarks = v84.maxMarks,
        maxRange = v84.maxRange,
        tickInterval = v84.tickInterval,
        placesPerTick = v84.placesPerTick,
        strikeRadius = v84.strikeRadius,
        strikeRange = v84.strikeRange,
        strikeCooldown = v84.strikeCooldown,
        sovereign = v84.sovereign
    };

    local function syncFocusVisuals() -- Line: 450
        -- upvalues: u78 (copy)
        for _, v in ipairs(u78) do
            v();
        end;
    end;

    local function pixelButton(p86: userdata, p87: string, p88: string, p89, p90: number, p91: number, p92, p93: boolean?) -- Line: 456
        -- upvalues: u77 (copy), InventoryChrome (ref), skinButton (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret (ref), attachFocusFrame (ref), u78 (copy), GameConsole (ref), Color3_fromRGB_ret (ref), makeLabel (ref), u11 (ref)
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = p87;
        ImageButton.AutoButtonColor = false;
        ImageButton.Selectable = true;
        ImageButton.SelectionOrder = #u77 + 1;
        ImageButton.ZIndex = p91;
        local u94 = InventoryChrome.ButtonTint(p89);
        skinButton(ImageButton, u94);
        ImageButton.Parent = p86;
        local u95 = false;

        local function paintTint() -- Line: 477
            -- upvalues: u95 (ref), InventoryChrome (ref), u94 (ref), GuiService (ref), TweenService (ref), ImageButton (copy), TweenInfo_new_ret (ref)
            local v96;

            if u95 then
                v96 = InventoryChrome.ButtonColors.Hover;
            else
                v96 = u94;
            end;

            if GuiService.ReducedMotionEnabled then
                ImageButton.ImageColor3 = v96;

                return;
            end;

            TweenService:Create(ImageButton, TweenInfo_new_ret, {
                ImageColor3 = v96
            }):Play();
        end;

        local u97 = attachFocusFrame(ImageButton, p91 + 3);
        table.insert(u77, ImageButton);
        table.insert(u78, u97);
        ImageButton.MouseEnter:Connect(function() -- Line: 490
            -- upvalues: u95 (ref), paintTint (copy)
            u95 = true;
            paintTint();
        end);
        ImageButton.MouseLeave:Connect(function() -- Line: 494
            -- upvalues: u95 (ref), paintTint (copy)
            u95 = false;
            paintTint();
        end);
        ImageButton.SelectionGained:Connect(function() -- Line: 498
            -- upvalues: u95 (ref), paintTint (copy), u97 (copy)
            u95 = true;
            paintTint();
            u97();
        end);
        ImageButton.SelectionLost:Connect(function() -- Line: 503
            -- upvalues: u95 (ref), paintTint (copy), u97 (copy)
            u95 = false;
            paintTint();
            u97();
        end);
        GameConsole.Pressable(ImageButton);

        if p93 == nil then
            p93 = p92 == nil and true or p92 == Color3_fromRGB_ret;
        end;

        local v98 = makeLabel(ImageButton, "Caption", p88, InventoryChrome.ButtonColors.Text, p90, true, p93, p91 + 2);
        v98.TextXAlignment = Enum.TextXAlignment.Center;
        v98.Position = UDim2.fromOffset(6, u11);
        v98.Size = UDim2.new(1, -12, 1, 0);

        return ImageButton, v98;
    end;

    local function resolveRemote() -- Line: 518
        -- upvalues: u64 (ref), ReplicatedStorage (ref), FyreflyCoreConfig (ref)
        if u64 and u64.Parent then
            return u64;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if not Events then
            return nil;
        end;

        local v99 = Events:FindFirstChild(FyreflyCoreConfig.REMOTE_NAME);

        if not (v99 and v99:IsA("RemoteEvent")) then
            return nil;
        end;

        u64 = v99;

        return v99;
    end;

    local function resolveStrikeRemote() -- Line: 532
        -- upvalues: u65 (ref), ReplicatedStorage (ref)
        if u65 and u65.Parent then
            return u65;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if not Events then
            return nil;
        end;

        local PetCompanionStrike = Events:FindFirstChild("PetCompanionStrike");

        if not (PetCompanionStrike and PetCompanionStrike:IsA("RemoteEvent")) then
            return nil;
        end;

        u65 = PetCompanionStrike;

        return PetCompanionStrike;
    end;

    local function strikeRemaining() -- Line: 546
        -- upvalues: u67 (ref), u66 (ref)
        local v100 = u67 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v100);
        local v101 = u66;

        if v101 then
            if typeof(v101.GetState) == "function" then
                local success, result = pcall(v101.GetState);

                if success and (typeof(result) == "table" and typeof(result.remaining) == "number") then
                    math_max_ret = math.max(math_max_ret, result.remaining);
                end;
            elseif typeof(v101.CooldownRemaining) == "function" then
                local success, result = pcall(v101.CooldownRemaining);

                if success and typeof(result) == "number" then
                    math_max_ret = math.max(math_max_ret, result);
                end;
            end;
        end;

        return math.max(0, math_max_ret);
    end;

    local function isStrikePending() -- Line: 566
        -- upvalues: u68 (ref), u66 (ref)
        if u68 then
            return true;
        end;

        local v102 = u66;

        if v102 and typeof(v102.GetState) == "function" then
            local success, result = pcall(v102.GetState);

            if success and (typeof(result) == "table" and result.pending == true) then
                return true;
            end;
        end;

        return false;
    end;

    local function strikeBlockedByMode() -- Line: 578
        -- upvalues: u47 (copy), u46 (copy)
        local Character = u47.Character;
        local FireflyTopia_HUD = u46:FindFirstChild("FireflyTopia_HUD");

        if FireflyTopia_HUD and FireflyTopia_HUD:GetAttribute("DungeonMode") == true then
            return true;
        end;

        if u47:GetAttribute("PetBattleActive") == true or u46:GetAttribute("PetBattleCamera") == true then
            return true;
        end;

        if Character then
            if Character:GetAttribute("TradeLocked") == true or Character:GetAttribute("DungeonGuard") == true then
                return true;
            end;

            local Attribute2 = Character:GetAttribute("WorldName");

            if typeof(Attribute2) == "string" and (string.sub(Attribute2, 1, 5) == "RIFT_" or (string.sub(Attribute2, 1, 6) == "DINER_" or (string.sub(Attribute2, 1, 13) == "FIREFLYDINER_" or string.sub(Attribute2, 1, 8) == "DUNGEON_"))) then
                return true;
            end;
        end;

        return false;
    end;

    local function strikeCooldownTotal() -- Line: 604
        -- upvalues: u66 (ref), u85 (ref)
        local v103 = u66;

        if v103 and typeof(v103.GetState) == "function" then
            local success, result = pcall(v103.GetState);

            if success and (typeof(result) == "table" and (typeof(result.cooldownTotal) == "number" and result.cooldownTotal > 0)) then
                return result.cooldownTotal;
            end;
        end;

        return u85.strikeCooldown;
    end;

    local function paintStrikeButton() -- Line: 615
        -- upvalues: u71 (ref), u72 (ref), PetCompanion (ref), u47 (copy), strikeRemaining (copy), u68 (ref), u66 (ref), u85 (ref), u75 (ref), Color3_fromRGB_ret23 (ref), u74 (ref), Color3_fromRGB_ret19 (ref), Color3_fromRGB_ret18 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret16 (ref), u76 (ref), InventoryChrome (ref), u73 (ref)
        local v104 = u71;
        local v105 = u72;

        if not (v104 and (v105 and v104.Parent)) then
            return;
        end;

        local v106 = PetCompanion.HasMeteoricStrike(u47.Character);
        local v107 = strikeRemaining();
        local v108;

        if u68 then
            v108 = true;
        else
            local v109 = u66;

            if v109 and typeof(v109.GetState) == "function" then
                local success, result = pcall(v109.GetState);
                v108 = success and (typeof(result) == "table" and result.pending == true) and true or false;
            else
                v108 = false;
            end;
        end;

        local v110 = u85;
        local v111 = v110.strikeRadius * 2 + 1;
        local v112 = u66;
        local v113;

        if v112 and typeof(v112.GetState) == "function" then
            local success, result = pcall(v112.GetState);

            if success and (typeof(result) == "table" and (typeof(result.cooldownTotal) == "number" and result.cooldownTotal > 0)) then
                v113 = result.cooldownTotal;
            else
                v113 = u85.strikeCooldown;
            end;
        else
            v113 = u85.strikeCooldown;
        end;

        local math_floor_ret = math.floor(v113 + 0.5);
        local math_max_ret = math.max(1, math_floor_ret);
        local v114, v115;

        if v106 then
            if v108 then
                u75 = Color3_fromRGB_ret19;
                v114 = "Striking...";
                v115 = 0.3;
            elseif v107 > 0.05 then
                u75 = Color3_fromRGB_ret18;
                v114 = string.format("%s (%ds)", v110.sovereign and "Sovereign Strike" or "Meteoric Strike", (math.ceil(v107)));
                v115 = 0.45;
            elseif v110.sovereign then
                u75 = Color3_fromRGB_ret17;

                if u74 < 280 then
                    v114 = string.format("Sovereign Strike (%dx%d)", v111, v111);
                else
                    v114 = string.format("Sovereign Strike (%dx%d) | %ds CD", v111, v111, math_max_ret);
                end;

                v115 = 0;
            else
                u75 = Color3_fromRGB_ret16;

                if u74 < 250 then
                    v114 = "Order: Meteoric Strike";
                elseif u74 < 320 then
                    v114 = string.format("Order: Meteoric Strike (%dx%d)", v111, v111);
                else
                    v114 = string.format("Order: Meteoric Strike (%dx%d) | %ds CD", v111, v111, math_max_ret);
                end;

                v115 = 0;
            end;
        else
            u75 = Color3_fromRGB_ret23;
            v114 = u74 < 260 and "Walk Fyrefly to Strike" or "Walk With Fyrefly to Strike";
            v115 = 0.55;
        end;

        v105.Text = v114;
        local v116;

        if u76 then
            v116 = InventoryChrome.ButtonColors.Hover;
        else
            v116 = InventoryChrome.ButtonTint(u75);
        end;

        v104.ImageColor3 = v116;

        if u73 and u73.Parent then
            u73.ImageTransparency = v115;
        end;
    end;

    local function startStrikeTicker() -- Line: 664
        -- upvalues: u70 (ref), u51 (ref), strikeRemaining (copy), u68 (ref), u66 (ref), paintStrikeButton (copy), ScreenGui (copy), u67 (ref)
        if u70 or not u51 then
            return;
        end;

        if strikeRemaining() <= 0.05 then
            local v117;

            if u68 then
                v117 = true;
            else
                local v118 = u66;

                if v118 and typeof(v118.GetState) == "function" then
                    local success, result = pcall(v118.GetState);
                    v117 = success and (typeof(result) == "table" and result.pending == true) and true or false;
                else
                    v117 = false;
                end;
            end;

            if not v117 then
                paintStrikeButton();

                return;
            end;
        end;

        u70 = true;
        task.spawn(function() -- Line: 671
            -- upvalues: u51 (ref), ScreenGui (ref), paintStrikeButton (ref), strikeRemaining (ref), u68 (ref), u66 (ref), u67 (ref), u70 (ref)
            while u51 and ScreenGui.Parent do
                paintStrikeButton();

                if strikeRemaining() <= 0.05 then
                    local v119;

                    if u68 then
                        v119 = true;
                    else
                        local v120 = u66;

                        if v120 and typeof(v120.GetState) == "function" then
                            local success, result = pcall(v120.GetState);
                            v119 = success and (typeof(result) == "table" and result.pending == true) and true or false;
                        else
                            v119 = false;
                        end;
                    end;

                    if not v119 then
                        if u67 <= workspace:GetServerTimeNow() then
                            u67 = 0;
                        end;

                        paintStrikeButton();
                        break;
                    end;
                end;

                task.wait(0.1);
            end;

            u70 = false;
        end);
    end;

    local function fireServer(p121: string, ...) -- Line: 687
        -- upvalues: u64 (ref), ReplicatedStorage (ref), FyreflyCoreConfig (ref)
        local v122;

        if u64 and u64.Parent then
            v122 = u64;
        else
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                v122 = Events:FindFirstChild(FyreflyCoreConfig.REMOTE_NAME);

                if v122 and v122:IsA("RemoteEvent") then
                    u64 = v122;
                else
                    v122 = nil;
                end;
            else
                v122 = nil;
            end;
        end;

        if v122 then
            v122:FireServer(p121, ...);
        end;
    end;

    local function stopSpriteAnim() -- Line: 694
        -- upvalues: u62 (ref), u63 (ref)
        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        u63 = nil;
    end;

    local function startSpriteAnim(p123: userdata) -- Line: 702
        -- upvalues: u62 (ref), u63 (ref), u9 (ref), RunService (ref), u51 (ref), GuiService (ref)
        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        u63 = nil;
        u63 = p123;

        if not u9 then
            return;
        end;

        local u124 = 0;
        u62 = RunService.RenderStepped:Connect(function(p125: number) -- Line: 707
            -- upvalues: u51 (ref), u63 (ref), u62 (ref), GuiService (ref), u124 (ref)
            if not (u51 and (u63 and u63.Parent)) then
                if u62 then
                    u62:Disconnect();
                    u62 = nil;
                end;

                u63 = nil;

                return;
            end;

            if GuiService.ReducedMotionEnabled then
                u63.ImageRectOffset = Vector2.new(0, 64);

                return;
            end;

            u124 = u124 + p125;
            local v126 = math.floor(u124 * 8) % 6;
            u63.ImageRectOffset = Vector2.new(v126 * 64, 64);
        end);
    end;

    local function normalizeState(p127: table?) -- Line: 722
        -- upvalues: u85 (ref), u47 (copy), FyreflyCoreConfig (ref), u82 (ref), u53 (ref), ItemAtlas (ref)
        local v128 = u85;
        local v129 = p127 or {};
        local Attribute2 = u47:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR);

        if typeof(Attribute2) ~= "number" then
            Attribute2 = nil;
        end;

        local v130;

        if Attribute2 == nil then
            v130 = false;
        else
            v130 = Attribute2 ~= u82;
        end;

        if Attribute2 ~= nil then
            u82 = Attribute2;
        end;

        local v131;

        if typeof(v129.resonance) == "number" then
            v131 = FyreflyCoreConfig.ClampResonance(v129.resonance);
        elseif Attribute2 == nil or u53 and not v130 then
            v131 = v128.resonance;
        else
            v131 = FyreflyCoreConfig.ClampResonance(Attribute2);
        end;

        local v132 = FyreflyCoreConfig.TierFor(v131);
        local v133;

        if typeof(v129.minResonance) == "number" and (math.isfinite(v129.minResonance) and v129.minResonance >= 0) then
            v133 = math.floor(v129.minResonance);
        else
            v133 = FyreflyCoreConfig.AUTO_PLACE_MIN_RESONANCE;
        end;

        local v134;

        if typeof(v129.autoUnlocked) == "boolean" then
            v134 = v129.autoUnlocked;
        elseif typeof(v129.resonance) == "number" or (typeof(v129.minResonance) == "number" or (v131 ~= v128.resonance or not u53)) then
            v134 = v133 <= v131;
        else
            v134 = v128.autoUnlocked;
        end;

        local v135;

        if typeof(v129.tierName) == "string" and v129.tierName ~= "" then
            v135 = v129.tierName;
        else
            v135 = v132.tierName;
        end;

        local v136;

        if typeof(v129.unlimited) == "boolean" then
            v136 = v129.unlimited;
        else
            v136 = v132.unlimited;
        end;

        local v137;

        if typeof(v129.maxBattery) == "number" and (math.isfinite(v129.maxBattery) and v129.maxBattery > 0) then
            v137 = v129.maxBattery;
        else
            v137 = v132.maxBattery;
        end;

        local Attribute3 = u47:GetAttribute(FyreflyCoreConfig.BATTERY_ATTR);
        local v138;

        if typeof(v129.battery) == "number" then
            v138 = FyreflyCoreConfig.ClampBattery(v129.battery, v137);
        elseif typeof(Attribute3) == "number" then
            v138 = FyreflyCoreConfig.ClampBattery(Attribute3, v137);
        else
            v138 = FyreflyCoreConfig.ClampBattery(v128.battery, v137);
        end;

        local v139;

        if typeof(v129.costPerPlace) == "number" and (math.isfinite(v129.costPerPlace) and v129.costPerPlace >= 0) then
            v139 = v129.costPerPlace;
        else
            v139 = v132.costPerPlace;
        end;

        local v140;

        if typeof(v129.maxMarks) == "number" and (math.isfinite(v129.maxMarks) and v129.maxMarks > 0) then
            v140 = math.floor(v129.maxMarks);
        else
            v140 = v132.maxMarks;
        end;

        local v141;

        if typeof(v129.maxRange) == "number" and (math.isfinite(v129.maxRange) and v129.maxRange > 0) then
            v141 = math.floor(v129.maxRange);
        else
            v141 = v132.maxRange;
        end;

        local v142;

        if typeof(v129.tickInterval) == "number" and (math.isfinite(v129.tickInterval) and v129.tickInterval > 0) then
            v142 = v129.tickInterval;
        else
            v142 = v132.tickInterval;
        end;

        local v143;

        if typeof(v129.placesPerTick) == "number" and (math.isfinite(v129.placesPerTick) and v129.placesPerTick > 0) then
            v143 = math.floor(v129.placesPerTick);
        else
            v143 = v132.placesPerTick;
        end;

        local v144;

        if typeof(v129.strikeRadius) == "number" and (math.isfinite(v129.strikeRadius) and v129.strikeRadius > 0) then
            v144 = math.floor(v129.strikeRadius);
        else
            v144 = v132.strikeRadius;
        end;

        local v145;

        if typeof(v129.strikeRange) == "number" and (math.isfinite(v129.strikeRange) and v129.strikeRange > 0) then
            v145 = math.floor(v129.strikeRange);
        else
            v145 = v132.strikeRange;
        end;

        local v146;

        if typeof(v129.strikeCooldown) == "number" and (math.isfinite(v129.strikeCooldown) and v129.strikeCooldown > 0) then
            v146 = v129.strikeCooldown;
        else
            v146 = v132.strikeCooldown;
        end;

        local v147;

        if typeof(v129.sovereign) == "boolean" then
            v147 = v129.sovereign;
        else
            v147 = v132.sovereign;
        end;

        local v148;

        if typeof(v129.markCount) == "number" then
            local math_floor_ret = math.floor(v129.markCount);
            v148 = math.max(0, math_floor_ret);
        elseif typeof(v129.marks) == "table" then
            v148 = #v129.marks;
        else
            v148 = v128.markCount;
        end;

        local Attribute4 = u47:GetAttribute("MagplantRemoteItem");
        local Attribute5 = u47:GetAttribute("MagplantRemoteCount");
        local v149;

        if typeof(v129.remoteItem) == "number" and v129.remoteItem > 0 then
            v149 = math.floor(v129.remoteItem);
        elseif p127 == nil or v129.remoteItem ~= 0 then
            if typeof(Attribute4) == "number" and Attribute4 > 0 then
                v149 = math.floor(Attribute4);
            else
                v149 = p127 == nil and (Attribute4 == nil or Attribute4 == 0) and 0 or v128.remoteItem;
            end;
        else
            v149 = 0;
        end;

        local v150;

        if typeof(v129.remoteCount) == "number" then
            local math_floor_ret = math.floor(v129.remoteCount);
            v150 = math.max(0, math_floor_ret);
        elseif v149 == 0 then
            v150 = 0;
        elseif typeof(Attribute5) == "number" and Attribute5 >= 0 then
            v150 = math.floor(Attribute5);
        else
            v150 = v128.remoteCount;
        end;

        local v151;

        if v149 > 0 then
            if typeof(v129.remoteName) == "string" and v129.remoteName ~= "" then
                v151 = v129.remoteName;
            else
                local v152 = ItemAtlas[v149];

                if v152 then
                    v151 = v152.name;
                else
                    v151 = "Item #" .. v149;
                end;
            end;
        else
            v151 = "";
        end;

        local v153 = {};
        local v154;

        if typeof(v129.owned) == "boolean" then
            v154 = v129.owned;
        else
            v154 = v128.owned;
        end;

        v153.owned = v154;
        local v155;

        if typeof(v129.active) == "boolean" then
            v155 = v129.active;
        else
            v155 = v128.active;
        end;

        v153.active = v155;
        v153.resonance = v131;
        v153.minResonance = v133;
        v153.autoUnlocked = v134;
        v153.tierName = v135;
        v153.unlimited = v136;
        v153.battery = math.clamp(v138, 0, v137);
        v153.maxBattery = v137;
        v153.costPerPlace = v139;
        local v156;

        if typeof(v129.autoOn) == "boolean" then
            v156 = v129.autoOn and v134;
        else
            v156 = v128.autoOn and v134;
        end;

        v153.autoOn = v156;
        v153.markCount = math.clamp(v148, 0, v140);
        v153.maxMarks = v140;
        v153.maxRange = v141;
        v153.tickInterval = v142;
        v153.placesPerTick = v143;
        v153.strikeRadius = v144;
        v153.strikeRange = v145;
        v153.strikeCooldown = v146;
        v153.sovereign = v147;
        v153.remoteItem = v149;
        v153.remoteName = v151;
        v153.remoteCount = v150;

        return v153;
    end;

    local function showNotice(p157: string, p158: boolean?) -- Line: 847
        -- upvalues: u56 (ref), u57 (ref), u55 (ref), u50 (copy), Color3_fromRGB_ret26 (ref), Color3_fromRGB_ret27 (ref), u5 (ref), Frame2 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret6 (ref), TextLabel (copy)
        if typeof(p157) ~= "string" or p157 == "" then
            return;
        end;

        local os_clock_ret = os.clock();

        if p157 == u56 and os_clock_ret - u57 < 0.12 then
            return;
        end;

        u56 = p157;
        u57 = os_clock_ret;
        local v159 = p158 ~= false;
        u55 = u55 + 1;
        local u160 = u55;
        local v161;

        if v159 then
            v161 = Color3_fromRGB_ret26;
        else
            v161 = Color3_fromRGB_ret27;
        end;

        u50.ImageColor3 = v161;

        if not u5 then
            local v162;

            if v159 then
                v162 = Color3_fromRGB_ret26;
            else
                v162 = Color3_fromRGB_ret27;
            end;

            u50.BackgroundColor3 = v162;
        end;

        local v163;

        if v159 then
            v163 = Color3_fromRGB_ret4;
        else
            v163 = Color3_fromRGB_ret6;
        end;

        Frame2.BackgroundColor3 = v163;
        TextLabel.Text = p157;
        u50.Visible = true;
        task.delay(3, function() -- Line: 865
            -- upvalues: u55 (ref), u160 (copy), u50 (ref)
            if u55 == u160 and u50.Parent then
                u50.Visible = false;
            end;
        end);
    end;

    local function collectOwnedFoods() -- Line: 872
        -- upvalues: FyreflyCoreConfig (ref), InventoryConfig (ref), u47 (copy), ItemAtlas (ref)
        local v164 = FyreflyCoreConfig.FoodList();
        local v165 = {};

        for _, v in ipairs(v164) do
            local v166 = InventoryConfig.Count(u47, v.id);

            if v166 > 0 and v.charge > 0 then
                local v167 = ItemAtlas[v.id];

                if v167 then
                    table.insert(v165, {
                        id = v.id,
                        name = v167.name,
                        owned = v166,
                        charge = v.charge,
                        tier = v.tier,
                        atlas = v167
                    });
                end;
            end;
        end;

        table.sort(v165, function(p168: table, p169: table) -- Line: 891
            if p168.charge ~= p169.charge then
                return p168.charge > p169.charge;
            end;

            if p168.owned == p169.owned then
                return p168.name < p169.name;
            end;

            return p168.owned > p169.owned;
        end);

        return v165;
    end;

    local u170 = nil;

    local function buildReactorColumn(p171: userdata, p172: number, p173: boolean, p174: table, u175: string, p176: boolean) -- Line: 904
        -- upvalues: Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), pixelWell (ref), Color3_fromRGB_ret8 (ref), makeLabel (ref), Color3_fromRGB_ret2 (ref), FONT (ref), FONT_SEMI (ref), Color3_fromRGB_ret10 (ref), u7 (ref), u8 (ref), Color3_fromRGB_ret9 (ref), drawItemIcon (ref), commas (ref), Color3_fromRGB_ret (ref), FyreflyCoreConfig (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret12 (ref), u53 (ref), Color3_fromRGB_ret23 (ref), Color3_fromRGB_ret15 (ref), ACCENT (ref), pixelButton (copy), InventoryChrome (ref), u85 (ref), GameAudio (ref), showNotice (copy), fireServer (copy), u79 (copy), Color3_fromRGB_ret20 (ref), u170 (ref), u46 (copy), Color3_fromRGB_ret21 (ref), Color3_fromRGB_ret22 (ref), GameConsole (ref), Color3_fromRGB_ret16 (ref), u77 (copy), u9 (ref), u10 (ref), attachFocusFrame (ref), u78 (copy), u76 (ref), u75 (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret (ref), u71 (ref), u72 (ref), u73 (ref), u74 (ref), paintStrikeButton (copy), PetCompanion (ref), u47 (copy), u68 (ref), u66 (ref), strikeRemaining (copy), strikeBlockedByMode (copy), u65 (ref), ReplicatedStorage (ref), u69 (ref), u51 (ref)
        local v177;

        if p174.unlimited then
            v177 = 1;
        else
            local v178 = p174.battery / math.max(1, p174.maxBattery);
            v177 = math.clamp(v178, 0, 1);
        end;

        local sovereign = p174.sovereign;
        local v179;

        if p174.unlimited then
            if sovereign then
                v179 = Color3_fromRGB_ret3;
            else
                v179 = Color3_fromRGB_ret4;
            end;
        elseif v177 <= 0 then
            v179 = Color3_fromRGB_ret6;
        elseif v177 < 0.25 then
            v179 = Color3_fromRGB_ret5;
        else
            v179 = Color3_fromRGB_ret4;
        end;

        local v180 = 0;
        local v181 = p173 and 8 or 10;
        local v182 = p172 - v181 * 2;
        local v183 = p173 and 20 or 22;
        local v184 = p173 and 16 or 18;
        local v185 = p173 and 14 or 16;
        local v186 = p173 and 38 or 42;
        local math_max_ret = math.max(120, v182 - 18);
        local v187 = math_max_ret < 300 and 52 or (p173 and 40 or 42);
        local v188 = p173 and 40 or 44;
        local v189;

        if p174.autoUnlocked then
            v189 = v187 + 6 + 28;
        else
            v189 = v188;
        end;

        local v190 = v181 + v183 + 4 + v184 + 2 + v185 + 6 + v186 + 6 + v189 + v181;
        local v191 = pixelWell(p171, "ReactorWell", Color3_fromRGB_ret8, 6);
        v191.Position = UDim2.fromOffset(0, v180);
        v191.Size = UDim2.fromOffset(p172, v190);
        v191.ClipsDescendants = true;
        local v192, v193, v194;

        if p174.unlimited then
            v192 = p174.sovereign and (p173 and v182 < 310 and "Sovereign: UNLIMITED" or "Sovereign Energy: UNLIMITED") or "Core Energy: UNLIMITED";
            v193 = not p174.sovereign and "Perpetual (0 Drain)" or string.format("%dx Beams / %.2fs", p174.placesPerTick, p174.tickInterval);

            if p174.sovereign then
                v194 = string.format("%dx parallel tiles per %.2fs tick - Zero fuel drain!", p174.placesPerTick, p174.tickInterval);
            else
                v194 = "Zero fuel drain - Auto-Place runs endlessly without food!";
            end;
        else
            local v195 = p174.battery / math.max(0.01, p174.costPerPlace) + 1e-6;
            local math_floor_ret = math.floor(v195);
            local math_max_ret2 = math.max(0, math_floor_ret);
            v192 = string.format("Energy: %d / %d", math.floor(p174.battery + 0.5), (math.floor(p174.maxBattery)));
            v193 = string.format("~%d blocks", math_max_ret2);
            v194 = string.format("%.1f Energy per auto-placed block (%.2fs tick)", p174.costPerPlace, p174.tickInterval);
        end;

        local math_floor_ret = math.floor(v182 * (p174.unlimited and 0.44 or 0.4));
        local math_max_ret2 = math.max(84, math_floor_ret);
        local math_min_ret = math.min(p174.unlimited and 96 or 74, math_max_ret2);
        local v196;

        if p174.unlimited then
            v196 = math.clamp(#v193 * 6 + 14, math_min_ret, math_max_ret2);
        else
            v196 = math.clamp(#v193 * 7 + 10, math_min_ret, math_max_ret2);
        end;

        local math_max_ret3 = math.max(100, v182 - v196 - 4);
        local v197;

        if p174.unlimited then
            v197 = p173 and (v182 < 300 and 12 or 13) or 15;
        else
            v197 = p173 and 15 or 17;
        end;

        local v198 = makeLabel(v191, "BatteryReadout", v192, v179, v197, true, true, 8);
        v198.Position = UDim2.fromOffset(v181, v181);
        v198.Size = UDim2.fromOffset(math_max_ret3, v183);
        local v199;

        if p174.unlimited then
            if p174.sovereign then
                v199 = Color3_fromRGB_ret3;
            else
                v199 = Color3_fromRGB_ret4;
            end;
        else
            v199 = Color3_fromRGB_ret2;
        end;

        local unlimited = p174.unlimited;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "BlockCapacity";
        TextLabel2.BackgroundTransparency = 1;
        local v200;

        if unlimited then
            v200 = FONT;
        else
            v200 = FONT_SEMI;
        end;

        TextLabel2.FontFace = v200;
        TextLabel2.Text = v193;
        TextLabel2.TextColor3 = v199;
        TextLabel2.TextSize = p173 and 11 or 12;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 8;
        TextLabel2.Parent = v191;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.Position = UDim2.fromOffset(v181 + math_max_ret3 + 4, v181 + 1);
        TextLabel2.Size = UDim2.fromOffset(v196, v183 - 2);
        local v201 = v181 + (v183 + 4);
        local v202 = pixelWell(v191, "BatteryTrough", Color3_fromRGB_ret10, 7);
        v202.Position = UDim2.fromOffset(v181, v201);
        v202.Size = UDim2.fromOffset(v182, v184);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "FillHost";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = v202;
        Frame3.Position = UDim2.fromOffset(3, 3);
        Frame3.Size = UDim2.new(1, -6, 1, -6);
        Frame3.ZIndex = 8;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Fill";
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.Size = UDim2.new(v177, 0, 1, 0);
        ImageLabel.Visible = v177 > 0.002;
        ImageLabel.ZIndex = 8;

        if u7 then
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = u7;
            ImageLabel.ImageColor3 = v179;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ScaleType = Enum.ScaleType.Slice;
            ImageLabel.SliceCenter = Rect.new(2, 2, 14, 6);
            ImageLabel.SliceScale = 2;
        else
            ImageLabel.Image = "";
            ImageLabel.BackgroundTransparency = 0;
            ImageLabel.BackgroundColor3 = v179;
        end;

        ImageLabel.Parent = Frame3;

        for i = 1, 3 do
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Tick" .. i;
            Frame4.BorderSizePixel = 0;
            Frame4.BackgroundColor3 = Color3_fromRGB_ret10;
            Frame4.BackgroundTransparency = 0.38;
            Frame4.Position = UDim2.new(i / 4, -1, 0, 0);
            Frame4.Size = UDim2.new(0, 2, 1, 0);
            Frame4.ZIndex = 9;
            Frame4.Parent = Frame3;
            local _ = i;
        end;

        if u8 and (v177 > 0.02 and v177 < 0.99) then
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "FireflySpark";
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Image = u8;
            ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel2.Position = UDim2.new(v177, 0, 0.5, 0);
            ImageLabel2.Size = UDim2.fromOffset(p173 and 18 or 22, p173 and 18 or 22);
            ImageLabel2.ZIndex = 10;
            ImageLabel2.Parent = Frame3;
        end;

        local v203 = v201 + (v184 + 2);
        local v204;

        if p174.unlimited then
            if p174.sovereign then
                v204 = Color3_fromRGB_ret3;
            else
                v204 = Color3_fromRGB_ret4;
            end;
        else
            v204 = Color3_fromRGB_ret2;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "DrainRate";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.Text = v194;
        TextLabel3.TextColor3 = v204;
        TextLabel3.TextSize = p173 and 11 or 12;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 8;
        TextLabel3.Parent = v191;
        TextLabel3.Position = UDim2.fromOffset(v181, v203);
        TextLabel3.Size = UDim2.fromOffset(v182, v185);
        local v205 = v203 + (v185 + 6);
        local v206 = pixelWell(v191, "MagplantRow", Color3_fromRGB_ret9, 7);
        v206.Position = UDim2.fromOffset(v181, v205);
        v206.Size = UDim2.fromOffset(v182, v186);
        local v207 = p173 and 24 or 28;
        local v208 = v207 + 6;
        local v209 = pixelWell(v206, "MagSlot", Color3_fromRGB_ret10, 8);
        v209.Position = UDim2.fromOffset(6, (math.floor((v186 - v208) / 2)));
        v209.Size = UDim2.fromOffset(v208, v208);
        local v210 = v208 + 6 + 8;

        if p174.remoteItem > 0 then
            local v211 = drawItemIcon(v209, p174.remoteItem, v207, 9, nil);
            v211.AnchorPoint = Vector2.new(0.5, 0.5);
            v211.Position = UDim2.fromScale(0.5, 0.5);
            local v212 = "x" .. commas(p174.remoteCount);
            local math_clamp_ret = math.clamp(#v212 * 8 + 12, 46, 94);
            local v213 = "Magplant: " .. p174.remoteName;
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "RemoteItem";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = v213;
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.TextSize = p173 and 12 or 13;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v206;
            TextLabel4.Position = UDim2.fromOffset(v210, 0);
            TextLabel4.Size = UDim2.fromOffset(math.max(40, v182 - v210 - math_clamp_ret - 8), v186);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "RemoteCount";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = v212;
            TextLabel5.TextColor3 = Color3_fromRGB_ret3;
            TextLabel5.TextSize = p173 and 13 or 14;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel5.ZIndex = 9;
            TextLabel5.Parent = v206;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel5.Position = UDim2.fromOffset(v182 - math_clamp_ret - 8, 0);
            TextLabel5.Size = UDim2.fromOffset(math_clamp_ret, v186);
        else
            local v214 = drawItemIcon(v209, FyreflyCoreConfig.MAGPLANT_REMOTE_ID, v207, 9, 0.35);
            v214.AnchorPoint = Vector2.new(0.5, 0.5);
            v214.Position = UDim2.fromScale(0.5, 0.5);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "NoRemote";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = "Link a Magplant Remote (5640) first";
            TextLabel4.TextColor3 = Color3_fromRGB_ret2;
            TextLabel4.TextSize = p173 and 12 or 13;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v206;
            TextLabel4.Position = UDim2.fromOffset(v210, 0);
            TextLabel4.Size = UDim2.fromOffset(math.max(40, v182 - v210 - 8), v186);
        end;

        local v215 = v205 + (v186 + 6);

        if p174.autoUnlocked then
            local v216, v217, v218, v219;

            if p174.sovereign or p174.resonance >= 6 then
                v216 = Color3_fromRGB_ret11;
                v217 = Color3_fromRGB_ret3;
                v218 = Color3_fromRGB_ret3;
                v219 = "R6 Sovereign Overdrive - Unlimited 3x Parallel Beams + 7x7 Meteoric Strike (6s)!";
            elseif p174.unlimited or p174.resonance >= 2 then
                v219 = string.format("R%d Perpetual Core - Zero Fuel Drain! R6 unlocks 3x Parallel Beams + 7x7 Strike.", p174.resonance);
                v216 = Color3_fromRGB_ret12;
                v217 = Color3_fromRGB_ret4;
                v218 = Color3_fromRGB_ret4;
            elseif p174.resonance == 1 then
                v216 = Color3_fromRGB_ret9;
                v217 = Color3_fromRGB_ret3;
                v218 = Color3_fromRGB_ret;
                v219 = "R1 Expanded Tank (250 Energy, 8 Marks) - R2 unlocks Unlimited Zero-Fuel Core!";
            else
                v216 = Color3_fromRGB_ret9;
                v217 = Color3_fromRGB_ret5;
                v218 = Color3_fromRGB_ret2;
                v219 = "R0 Fast Drain (2.0/block) - R1 expands tank to 250 & 8 marks; R2 is Unlimited!";
            end;

            local v220 = pixelWell(v191, "TierWell", v216, 7);
            v220.Position = UDim2.fromOffset(v181, v215);
            v220.Size = UDim2.fromOffset(v182, v187);
            v220.ClipsDescendants = true;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "AccentBar";
            Frame4.BorderSizePixel = 0;
            Frame4.BackgroundColor3 = v217;
            Frame4.Position = UDim2.fromOffset(4, 4);
            Frame4.Size = UDim2.new(0, 3, 1, -8);
            Frame4.ZIndex = 9;
            Frame4.Parent = v220;
            local unlimited2 = p174.unlimited;
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "TierText";
            TextLabel4.BackgroundTransparency = 1;
            local v221;

            if unlimited2 then
                v221 = FONT;
            else
                v221 = FONT_SEMI;
            end;

            TextLabel4.FontFace = v221;
            TextLabel4.Text = v219;
            TextLabel4.TextColor3 = v218;
            TextLabel4.TextSize = p173 and 11 or 12;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v220;
            TextLabel4.TextWrapped = true;
            TextLabel4.TextTruncate = Enum.TextTruncate.None;
            TextLabel4.Position = UDim2.fromOffset(12, 3);
            TextLabel4.Size = UDim2.fromOffset(math_max_ret, v187 - 6);
            local v222 = v215 + (v187 + 6);

            if u53 then
                local v223 = pixelWell(v191, "CompanionRow", Color3_fromRGB_ret9, 7);
                v223.Position = UDim2.fromOffset(v181, v222);
                v223.Size = UDim2.fromOffset(v182, 28);
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "StatusDot";
                Frame5.BorderSizePixel = 0;
                local v224;

                if p174.active then
                    v224 = Color3_fromRGB_ret4;
                else
                    v224 = Color3_fromRGB_ret5;
                end;

                Frame5.BackgroundColor3 = v224;
                Frame5.Position = UDim2.fromOffset(10, 10);
                Frame5.Size = UDim2.fromOffset(8, 8);
                Frame5.ZIndex = 9;
                Frame5.Parent = v223;
                local v225 = not p174.active and "Walk With Fyrefly Type-IV in Pets to run" or string.format("Companion Active (%d-Tile Reach Ready)", p174.maxRange);
                local v226;

                if p174.active then
                    v226 = Color3_fromRGB_ret4;
                else
                    v226 = Color3_fromRGB_ret5;
                end;

                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "ActiveLine";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = v225;
                TextLabel5.TextColor3 = v226;
                TextLabel5.TextSize = p173 and 11 or 12;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.ZIndex = 9;
                TextLabel5.Parent = v223;
                TextLabel5.Position = UDim2.fromOffset(24, 0);
                TextLabel5.Size = UDim2.fromOffset(v182 - 32, 28);
            else
                local v227 = pixelWell(v191, "LoadingRow", Color3_fromRGB_ret9, 7);
                v227.Position = UDim2.fromOffset(v181, v222);
                v227.Size = UDim2.fromOffset(v182, 28);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "LoadingLine";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = "Syncing reactor status...";
                TextLabel5.TextColor3 = Color3_fromRGB_ret2;
                TextLabel5.TextSize = 12;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.ZIndex = 9;
                TextLabel5.Parent = v227;
                TextLabel5.Position = UDim2.fromOffset(10, 0);
                TextLabel5.Size = UDim2.fromOffset(v182 - 20, 28);
            end;
        else
            local v228 = pixelWell(v191, "R2LockRow", Color3_fromRGB_ret11, 7);
            v228.Position = UDim2.fromOffset(v181, v215);
            v228.Size = UDim2.fromOffset(v182, v188);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "ActiveLine";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT;
            TextLabel4.Text = u175;
            TextLabel4.TextColor3 = Color3_fromRGB_ret3;
            TextLabel4.TextSize = p173 and 12 or 13;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v228;
            TextLabel4.Position = UDim2.fromOffset(10, p173 and 3 or 5);
            TextLabel4.Size = UDim2.fromOffset(v182 - 20, p173 and 16 or 18);
            local string_format_ret = string.format("%d-tile robot punch and Meteoric Strike work at R0.", p174.maxRange);
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "R2Hint";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT_SEMI;
            TextLabel5.Text = string_format_ret;
            TextLabel5.TextColor3 = Color3_fromRGB_ret;
            TextLabel5.TextSize = p173 and 11 or 12;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel5.ZIndex = 9;
            TextLabel5.Parent = v228;
            TextLabel5.Position = UDim2.fromOffset(10, p173 and 20 or 24);
            TextLabel5.Size = UDim2.fromOffset(v182 - 20, p173 and 16 or 18);
        end;

        local v229 = v180 + (v190 + 8);
        local v230 = p173 and 44 or 46;
        local v231, v232, v233;

        if p174.autoUnlocked then
            if p174.autoOn then
                v231 = p174.remoteCount == 0 and "Stop Auto-Place (Waiting)" or (p174.placesPerTick <= 1 and "Stop Auto-Place (Running)" or string.format("Stop Auto-Place (%dx Running)", p174.placesPerTick));
                v232 = Color3_fromRGB_ret15;
                v233 = true;
            else
                v232 = ACCENT;
                v233 = false;
                v231 = "Start Auto-Place";
            end;
        else
            v231 = string.format("Auto-Place Locked (Requires R%d)", p174.minResonance);
            v232 = Color3_fromRGB_ret23;
            v233 = false;
        end;

        local v234 = pixelButton(p171, "ToggleAuto", v231, v232, p173 and 13 or 15, 8, InventoryChrome.ButtonColors.Text, v233);
        v234.Position = UDim2.fromOffset(0, v229);
        v234.Size = UDim2.fromOffset(p172, v230);

        local function v235() -- Line: 1293
            -- upvalues: u85 (ref), GameAudio (ref), showNotice (ref), u175 (copy), fireServer (ref)
            if u85.autoUnlocked then
                GameAudio.Play("Click");
                fireServer("ToggleAuto", not u85.autoOn);

                return;
            end;

            GameAudio.Play("AlreadyUsed");
            showNotice(u175 .. ".", false);
        end;

        u79[v234] = v235;
        v234.Activated:Connect(v235);
        local v236 = v229 + (v230 + 6);
        local v237 = (p173 or p172 < 320) and 12 or 13;
        local math_floor_ret2 = math.floor((p172 - 12) * 0.42);
        local math_floor_ret3 = math.floor((p172 - 12) * 0.33);
        local v238;

        if p174.autoUnlocked then
            v238 = string.format("Mark (%d/%d)", p174.markCount, p174.maxMarks);
        else
            v238 = string.format("Mark (R%d)", p174.minResonance);
        end;

        local v239;

        if p174.autoUnlocked then
            v239 = Color3_fromRGB_ret20;
        else
            v239 = Color3_fromRGB_ret23;
        end;

        local v240;

        if p174.autoUnlocked then
            v240 = Color3_fromRGB_ret;
        else
            v240 = Color3_fromRGB_ret2;
        end;

        local v241 = pixelButton(p171, "MarkTiles", v238, v239, v237, 8, v240, p174.autoUnlocked);
        v241.Position = UDim2.fromOffset(0, v236);
        v241.Size = UDim2.fromOffset(math_floor_ret2, 44);

        local function v242() -- Line: 1327
            -- upvalues: u85 (ref), GameAudio (ref), showNotice (ref), u175 (copy), u170 (ref), u46 (ref)
            if not u85.autoUnlocked then
                GameAudio.Play("AlreadyUsed");
                showNotice(u175 .. ".", false);

                return;
            end;

            GameAudio.Play("Click");
            u170();
            u46:SetAttribute("FyreflyMarkMode", true);
        end;

        u79[v241] = v242;
        v241.Activated:Connect(v242);
        local v243 = p174.autoUnlocked and "Front 3" or string.format("Front 3 (R%d)", p174.minResonance);
        local v244;

        if p174.autoUnlocked then
            v244 = Color3_fromRGB_ret21;
        else
            v244 = Color3_fromRGB_ret23;
        end;

        local v245;

        if p174.autoUnlocked then
            v245 = Color3_fromRGB_ret;
        else
            v245 = Color3_fromRGB_ret2;
        end;

        local v246 = pixelButton(p171, "MarkFront", v243, v244, v237, 8, v245, p174.autoUnlocked);
        v246.Position = UDim2.fromOffset(math_floor_ret2 + 6, v236);
        v246.Size = UDim2.fromOffset(math_floor_ret3, 44);

        local function v247() -- Line: 1351
            -- upvalues: u85 (ref), GameAudio (ref), showNotice (ref), u175 (copy), fireServer (ref)
            if u85.autoUnlocked then
                GameAudio.Play("Click");
                fireServer("MarkAhead");

                return;
            end;

            GameAudio.Play("AlreadyUsed");
            showNotice(u175 .. ".", false);
        end;

        u79[v246] = v247;
        v246.Activated:Connect(v247);
        local v248 = p174.markCount > 0;
        local v249;

        if v248 then
            v249 = Color3_fromRGB_ret22;
        else
            v249 = Color3_fromRGB_ret23;
        end;

        local v250;

        if v248 then
            v250 = Color3_fromRGB_ret;
        else
            v250 = Color3_fromRGB_ret2;
        end;

        local v251 = pixelButton(p171, "ClearMarks", "Clear", v249, v237, 8, v250, v248);
        v251.Position = UDim2.fromOffset(math_floor_ret2 + 6 + math_floor_ret3 + 6, v236);
        v251.Size = UDim2.fromOffset(p172 - 12 - math_floor_ret2 - math_floor_ret3, 44);

        local function v252() -- Line: 1374
            -- upvalues: GameAudio (ref), fireServer (ref)
            GameAudio.Play("Click");
            fireServer("ClearMarks");
        end;

        u79[v251] = v252;
        v251.Activated:Connect(v252);
        local v253 = v236 + 50;
        local u254, v255 = GameConsole.PixelButton(p171, "MeteoricStrikeBtn", Color3_fromRGB_ret16);
        u254.Position = UDim2.fromOffset(0, v253);
        u254.Size = UDim2.fromOffset(p172, 44);
        u254.Selectable = true;
        u254.SelectionOrder = #u77 + 1;
        u254.ZIndex = 8;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "BurstIcon";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0, 0.5);
        ImageLabel2.Position = UDim2.new(0, 10, 0.5, -2);
        ImageLabel2.Size = UDim2.fromOffset(22, 22);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = 9;

        if u9 then
            ImageLabel2.Image = u9;
            ImageLabel2.ImageRectOffset = Vector2.new(384, 128);
            ImageLabel2.ImageRectSize = Vector2.new(64, 64);
        else
            ImageLabel2.Image = u10;
        end;

        ImageLabel2.Parent = u254;
        v255.FontFace = FONT;
        v255.TextSize = p173 and 13 or 14;
        v255.TextTruncate = Enum.TextTruncate.AtEnd;
        v255.TextXAlignment = Enum.TextXAlignment.Center;
        v255.Position = UDim2.fromOffset(34, -2);
        v255.Size = UDim2.new(1, -44, 1, 0);
        v255.ZIndex = 10;
        local CaptionShadow = u254:FindFirstChild("CaptionShadow");

        if CaptionShadow and CaptionShadow:IsA("TextLabel") then
            CaptionShadow.Position = v255.Position + UDim2.fromOffset(1, 1);
            CaptionShadow.Size = v255.Size;
            CaptionShadow.TextSize = v255.TextSize;
            CaptionShadow.TextXAlignment = v255.TextXAlignment;
            CaptionShadow.TextTruncate = v255.TextTruncate;
            CaptionShadow.ZIndex = 9;
        end;

        local u256 = attachFocusFrame(u254, 11);
        table.insert(u77, u254);
        table.insert(u78, u256);

        local function paintStrikeHover() -- Line: 1427
            -- upvalues: u76 (ref), InventoryChrome (ref), u75 (ref), GuiService (ref), TweenService (ref), u254 (copy), TweenInfo_new_ret (ref)
            local v257;

            if u76 then
                v257 = InventoryChrome.ButtonColors.Hover;
            else
                v257 = InventoryChrome.ButtonTint(u75);
            end;

            if GuiService.ReducedMotionEnabled then
                u254.ImageColor3 = v257;

                return;
            end;

            TweenService:Create(u254, TweenInfo_new_ret, {
                ImageColor3 = v257
            }):Play();
        end;

        u254.MouseEnter:Connect(function() -- Line: 1435
            -- upvalues: u76 (ref), paintStrikeHover (copy)
            u76 = true;
            paintStrikeHover();
        end);
        u254.MouseLeave:Connect(function() -- Line: 1439
            -- upvalues: u76 (ref), paintStrikeHover (copy)
            u76 = false;
            paintStrikeHover();
        end);
        u254.SelectionGained:Connect(function() -- Line: 1443
            -- upvalues: u76 (ref), paintStrikeHover (copy), u256 (copy)
            u76 = true;
            paintStrikeHover();
            u256();
        end);
        u254.SelectionLost:Connect(function() -- Line: 1448
            -- upvalues: u76 (ref), paintStrikeHover (copy), u256 (copy)
            u76 = false;
            paintStrikeHover();
            u256();
        end);
        u71 = u254;
        u72 = v255;
        u73 = ImageLabel2;
        u74 = p172;
        u76 = false;
        paintStrikeButton();

        local function v265() -- Line: 1461
            -- upvalues: PetCompanion (ref), u47 (ref), GameAudio (ref), showNotice (ref), u68 (ref), u66 (ref), strikeRemaining (ref), u85 (ref), strikeBlockedByMode (ref), u170 (ref), u65 (ref), ReplicatedStorage (ref), u69 (ref), u51 (ref), paintStrikeButton (ref)
            if not PetCompanion.HasMeteoricStrike(u47.Character) then
                GameAudio.Play("AlreadyUsed");
                showNotice("Walk with Fyrefly Type-IV in Pets to cast Meteoric Strike.", false);

                return;
            end;

            local v258;

            if u68 then
                v258 = true;
            else
                local v259 = u66;

                if v259 and typeof(v259.GetState) == "function" then
                    local success, result = pcall(v259.GetState);
                    v258 = success and (typeof(result) == "table" and result.pending == true) and true or false;
                else
                    v258 = false;
                end;
            end;

            if v258 then
                return;
            end;

            local v260 = strikeRemaining();

            if v260 > 0.05 then
                GameAudio.Play("AlreadyUsed");
                showNotice(string.format("%s recharging (%ds).", u85.sovereign and "Sovereign Strike" or "Meteoric Strike", (math.ceil(v260))), false);

                return;
            end;

            if strikeBlockedByMode() then
                GameAudio.Play("AlreadyUsed");
                showNotice("Meteoric Strike is unavailable here.", false);

                return;
            end;

            local Character = u47.Character;
            local v261;

            if Character then
                v261 = Character:GetAttribute("WorldEpoch");
            else
                v261 = nil;
            end;

            if typeof(v261) ~= "number" then
                GameAudio.Play("AlreadyUsed");
                showNotice("Enter a world to cast Meteoric Strike.", false);

                return;
            end;

            u170();
            local v262 = u66;

            if v262 and typeof(v262.TriggerStrike) == "function" then
                v262.TriggerStrike();

                return;
            end;

            if v262 and typeof(v262.Trigger) == "function" then
                v262.Trigger();

                return;
            end;

            local v263;

            if u65 and u65.Parent then
                v263 = u65;
            else
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    v263 = Events:FindFirstChild("PetCompanionStrike");

                    if v263 and v263:IsA("RemoteEvent") then
                        u65 = v263;
                    else
                        v263 = nil;
                    end;
                else
                    v263 = nil;
                end;
            end;

            if not v263 then
                return;
            end;

            u68 = true;
            u69 = u69 + 1;
            local u264 = u69;
            GameAudio.Play("Click");
            v263:FireServer(v261);
            task.delay(1.5, function() -- Line: 1505
                -- upvalues: u68 (ref), u69 (ref), u264 (copy), u51 (ref), paintStrikeButton (ref)
                if u68 and u69 == u264 then
                    u68 = false;

                    if u51 then
                        paintStrikeButton();
                    end;
                end;
            end);
        end;

        u79[u254] = v265;
        u254.Activated:Connect(v265);
        local v266 = v253 + 44;

        if p176 then
            local v267 = v266 + 8;
            local v268;

            if p174.autoUnlocked then
                if p174.placesPerTick > 1 then
                    v268 = string.format("Mark up to %d tiles within %d blocks. Auto-Place fires %d parallel beams per %.2fs tick from your linked Magplant.", p174.maxMarks, p174.maxRange, p174.placesPerTick, p174.tickInterval);
                else
                    v268 = string.format("Mark up to %d buildable tiles within %d blocks. Auto-Place places %d tile per %.2fs tick from your linked Magplant.", p174.maxMarks, p174.maxRange, p174.placesPerTick, p174.tickInterval);
                end;
            else
                v268 = string.format("Ascend Fyrefly Type-IV to Resonance %d in Pets to unlock Magplant Auto-Place and Food Fueling.", p174.minResonance);
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "HelpTip";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = v268;
            TextLabel4.TextColor3 = Color3_fromRGB_ret2;
            TextLabel4.TextSize = 12;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 8;
            TextLabel4.Parent = p171;
            TextLabel4.TextWrapped = true;
            TextLabel4.TextTruncate = Enum.TextTruncate.None;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.Position = UDim2.fromOffset(2, v267);
            TextLabel4.Size = UDim2.fromOffset(p172 - 4, 34);
            v266 = v267 + 34;
        end;

        return v266;
    end;

    local function buildFuelBay(p269: userdata, p270: number, p271: number, p272: number, p273: number, p274: boolean, p275: table, p276: table, u277: string) -- Line: 1554
        -- upvalues: pixelWell (ref), Color3_fromRGB_ret8 (ref), makeLabel (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret2 (ref), FONT (ref), FONT_SEMI (ref), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret10 (ref), u9 (ref), u10 (ref), Color3_fromRGB_ret9 (ref), drawItemIcon (ref), commas (ref), pixelButton (copy), Color3_fromRGB_ret23 (ref), Color3_fromRGB_ret15 (ref), u85 (ref), GameAudio (ref), showNotice (copy), fireServer (copy), u79 (copy), Color3_fromRGB_ret20 (ref), InventoryConfig (ref), u47 (copy), u59 (ref)
        local v278 = pixelWell(p269, "FuelWell", Color3_fromRGB_ret8, 6);
        v278.Position = UDim2.fromOffset(p270, p271);
        v278.Size = UDim2.fromOffset(p272, p273);
        v278.ClipsDescendants = true;
        local v279 = p274 and 8 or 11;
        local v280 = p274 and 8 or 10;
        local v281 = p272 - v279 * 2;
        local v282 = makeLabel(v278, "FuelHeader", "Fuel Bay", Color3_fromRGB_ret, p274 and 15 or 16, true, true, 8);
        v282.Position = UDim2.fromOffset(v279, v280);
        v282.Size = UDim2.fromOffset(math.floor(v281 * 0.56), 20);
        local v283;

        if p275.unlimited then
            v283 = p275.sovereign and "R6 Overdrive" or "Zero Drain";
        else
            v283 = #p276 == 1 and "1 dish" or string.format("%d dishes", #p276);
        end;

        local v284;

        if p275.unlimited then
            if p275.sovereign then
                v284 = Color3_fromRGB_ret3;
            else
                v284 = Color3_fromRGB_ret4;
            end;
        else
            v284 = Color3_fromRGB_ret2;
        end;

        local unlimited = p275.unlimited;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "DishCount";
        TextLabel2.BackgroundTransparency = 1;
        local v285;

        if unlimited then
            v285 = FONT;
        else
            v285 = FONT_SEMI;
        end;

        TextLabel2.FontFace = v285;
        TextLabel2.Text = v283;
        TextLabel2.TextColor3 = v284;
        TextLabel2.TextSize = p274 and 12 or 13;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 8;
        TextLabel2.Parent = v278;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.Position = UDim2.fromOffset(v279 + math.floor(v281 * 0.56), v280 + 1);
        TextLabel2.Size = UDim2.fromOffset(v281 - math.floor(v281 * 0.56), 18);
        local v286, v287;

        if p275.autoUnlocked then
            if p275.unlimited then
                v286 = p275.sovereign and "Sovereign Overdrive active - cooked food stays safe." or "Perpetual Core active - cooked food stays safe.";

                if p275.sovereign then
                    v287 = Color3_fromRGB_ret3;
                else
                    v287 = Color3_fromRGB_ret4;
                end;
            else
                v287 = Color3_fromRGB_ret2;
                v286 = "Feed cooked food from a Home Oven or Chef.";
            end;
        else
            v286 = string.format("Unlocks at R%d (previewing cooked dishes)", p275.minResonance);
            v287 = Color3_fromRGB_ret3;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "FuelSub";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_SEMI;
        TextLabel3.Text = v286;
        TextLabel3.TextColor3 = v287;
        TextLabel3.TextSize = p274 and 11 or 12;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 8;
        TextLabel3.Parent = v278;
        TextLabel3.Position = UDim2.fromOffset(v279, v280 + 21);
        TextLabel3.Size = UDim2.fromOffset(v281, 16);
        local v288 = v280 + 41;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "FuelDivider";
        Frame3.BorderSizePixel = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret13;
        Frame3.BackgroundTransparency = 0.55;
        Frame3.Position = UDim2.fromOffset(v279, v288);
        Frame3.Size = UDim2.fromOffset(v281, 1);
        Frame3.ZIndex = 8;
        Frame3.Parent = v278;
        local v289 = v288 + 6;
        local math_max_ret = math.max(40, p273 - v289 - 8);
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "FuelScroll";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ClipsDescendants = true;
        ScrollingFrame.Position = UDim2.fromOffset(v279 - 2, v289);
        ScrollingFrame.Size = UDim2.fromOffset(v281 + 4, math_max_ret);
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.Selectable = false;
        ScrollingFrame.ZIndex = 7;
        ScrollingFrame.Parent = v278;
        local v290 = v281 - 8;
        local v291 = 0;
        local v292;

        if p275.unlimited then
            local v293 = v290 < 320;
            local v294 = v293 and 72 or (p274 and 58 or 68);
            local v295 = v293 and 44 or (p274 and 36 or 40);
            local v296 = #p276 > 0;
            local v297 = v294 + 46 + 6 + v295 + (v296 and 22 or 0) + 10;
            local v298;

            if p275.sovereign then
                v298 = Color3_fromRGB_ret3;
            else
                v298 = Color3_fromRGB_ret4;
            end;

            local v299;

            if p275.sovereign then
                v299 = Color3_fromRGB_ret11;
            else
                v299 = Color3_fromRGB_ret12;
            end;

            local v300 = pixelWell(ScrollingFrame, "PerpetualCard", v299, 8);
            v300.Position = UDim2.fromOffset(2, 2);
            v300.Size = UDim2.fromOffset(v290, v297);
            v300.ClipsDescendants = true;
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "TopAccent";
            Frame4.BorderSizePixel = 0;
            Frame4.BackgroundColor3 = v298;
            Frame4.Position = UDim2.fromOffset(4, 3);
            Frame4.Size = UDim2.new(1, -8, 0, 2);
            Frame4.ZIndex = 9;
            Frame4.Parent = v300;
            local v301 = pixelWell(v300, "CoreBadgeSlot", Color3_fromRGB_ret10, 9);
            v301.Position = UDim2.fromOffset(10, 10);
            v301.Size = UDim2.fromOffset(30, 30);
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "CoreIcon";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel.Size = UDim2.fromOffset(24, 24);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = 10;

            if u9 then
                ImageLabel.Image = u9;
                ImageLabel.ImageRectOffset = Vector2.new(p275.sovereign and 384 or 0, p275.sovereign and 128 or 64);
                ImageLabel.ImageRectSize = Vector2.new(64, 64);
            else
                ImageLabel.Image = u10;
            end;

            ImageLabel.Parent = v301;
            local v302 = makeLabel(v300, "PerpetualTitle", "Perpetual Combustion Core Online", v298, v293 and 12 or (p274 and 13 or 15), true, true, 9);
            v302.TextWrapped = true;
            v302.TextTruncate = Enum.TextTruncate.None;
            v302.Position = UDim2.fromOffset(48, 10);
            v302.Size = UDim2.fromOffset(math.max(100, v290 - 58), 30);
            local v303;

            if p275.sovereign then
                v303 = string.format("Zero food needed! R6 fires %d parallel beams every %.2fs (%d marks, %d-tile reach) and %dx%d Strike (%ds). Cooked food stays safe.", p275.placesPerTick, p275.tickInterval, p275.maxMarks, p275.maxRange, p275.strikeRadius * 2 + 1, p275.strikeRadius * 2 + 1, (math.floor(p275.strikeCooldown + 0.5)));
            else
                v303 = string.format("Zero food needed! R%d Perpetual Core runs Auto-Place endlessly (%d marks, %d-tile reach, %.2fs tick). Cooked food stays safe.", p275.resonance, p275.maxMarks, p275.maxRange, p275.tickInterval);
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "PerpetualBody";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = v303;
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.TextSize = p274 and 11 or 12;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v300;
            TextLabel4.TextWrapped = true;
            TextLabel4.TextTruncate = Enum.TextTruncate.None;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.Position = UDim2.fromOffset(10, 46);
            TextLabel4.Size = UDim2.fromOffset(v290 - 20, v294);
            local v304 = v294 + 46 + 6;
            local v305 = pixelWell(v300, "OverdrivePill", Color3_fromRGB_ret10, 9);
            v305.Position = UDim2.fromOffset(10, v304);
            v305.Size = UDim2.fromOffset(v290 - 20, v295);
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "PillAccent";
            Frame5.BorderSizePixel = 0;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame5.Position = UDim2.fromOffset(4, 4);
            Frame5.Size = UDim2.new(0, 3, 1, -8);
            Frame5.ZIndex = 10;
            Frame5.Parent = v305;
            local v306 = p275.sovereign and "R6 Overdrive Active: Unlimited 3x Parallel | 14 Marks | 7x7 Strike (6s)" or "Next Milestone (R6): 3x Parallel Beams | 14 Marks | 7x7 Strike (6s)";
            local TextLabel5 = Instance.new("TextLabel");
            TextLabel5.Name = "OverdriveText";
            TextLabel5.BackgroundTransparency = 1;
            TextLabel5.FontFace = FONT;
            TextLabel5.Text = v306;
            TextLabel5.TextColor3 = Color3_fromRGB_ret3;
            TextLabel5.TextSize = p274 and 11 or 12;
            TextLabel5.TextStrokeTransparency = 1;
            TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel5.ZIndex = 10;
            TextLabel5.Parent = v305;
            TextLabel5.TextWrapped = true;
            TextLabel5.TextTruncate = Enum.TextTruncate.None;
            TextLabel5.Position = UDim2.fromOffset(12, 3);
            TextLabel5.Size = UDim2.fromOffset(math.max(80, v290 - 38), v295 - 6);

            if v296 then
                local string_format_ret = string.format("Backpack safe: %d cooked %s protected from feeding.", #p276, #p276 == 1 and "dish" or "dishes");
                local TextLabel6 = Instance.new("TextLabel");
                TextLabel6.Name = "SafeFoodNote";
                TextLabel6.BackgroundTransparency = 1;
                TextLabel6.FontFace = FONT_SEMI;
                TextLabel6.Text = string_format_ret;
                TextLabel6.TextColor3 = Color3_fromRGB_ret2;
                TextLabel6.TextSize = 11;
                TextLabel6.TextStrokeTransparency = 1;
                TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel6.ZIndex = 9;
                TextLabel6.Parent = v300;
                TextLabel6.Position = UDim2.fromOffset(10, v304 + v295 + 6);
                TextLabel6.Size = UDim2.fromOffset(v290 - 20, 16);
            end;

            v292 = v297 + 2 + 4;
        elseif #p276 == 0 then
            local math_max_ret2 = math.max(82, math_max_ret - 6);
            local math_min_ret = math.min(104, math_max_ret2);
            local v307 = pixelWell(ScrollingFrame, "EmptyFuel", Color3_fromRGB_ret9, 8);
            v307.Position = UDim2.fromOffset(2, 2);
            v307.Size = UDim2.fromOffset(v290, math_min_ret);
            local v308 = makeLabel(v307, "EmptyTitle", "No Cooked Dishes in Backpack", Color3_fromRGB_ret3, 14, true, true, 9);
            v308.TextXAlignment = Enum.TextXAlignment.Center;
            v308.Position = UDim2.fromOffset(10, 12);
            v308.Size = UDim2.fromOffset(v290 - 20, 22);
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "EmptyBody";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI;
            TextLabel4.Text = "Cook any dish in a Home Oven or buy cooked meals from Chefs to fuel Fyrefly Type-IV.";
            TextLabel4.TextColor3 = Color3_fromRGB_ret2;
            TextLabel4.TextSize = 12;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 9;
            TextLabel4.Parent = v307;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel4.TextWrapped = true;
            TextLabel4.TextTruncate = Enum.TextTruncate.None;
            TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel4.Position = UDim2.fromOffset(12, 38);
            TextLabel4.Size = UDim2.fromOffset(v290 - 24, math_min_ret - 44);
            v292 = math_min_ret + 6;
        else
            local v309 = v290 < 310 and true or p274;
            local v310 = v309 and 38 or 42;
            local v311 = v310 - 8;
            local v312 = p275.battery >= p275.maxBattery - 0.0001 or not p275.autoUnlocked;
            local v313 = v309 and 58 or 62;
            local v314 = v309 and 60 or 68;
            local v315 = v309 and 48 or 54;

            for _, v in ipairs(p276) do
                local v316 = pixelWell(ScrollingFrame, "Food_" .. v.id, Color3_fromRGB_ret9, 8);
                v316.Position = UDim2.fromOffset(2, v291);
                v316.Size = UDim2.fromOffset(v290, v313);
                local v317 = pixelWell(v316, "IconSlot", Color3_fromRGB_ret10, 9);
                v317.Position = UDim2.fromOffset(8, (math.floor((v313 - v310) / 2)));
                v317.Size = UDim2.fromOffset(v310, v310);
                local v318 = drawItemIcon(v317, v.id, v311, 10, nil);
                v318.AnchorPoint = Vector2.new(0.5, 0.5);
                v318.Position = UDim2.fromScale(0.5, 0.5);
                local v319 = v310 + 8 + 8;
                local math_max_ret2 = math.max(64, v290 - v319 - (v314 + 6 + v315 + 12) - 4);
                local name = v.name;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "DishName";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT;
                TextLabel4.Text = name;
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextSize = v309 and 13 or 14;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 10;
                TextLabel4.Parent = v316;
                TextLabel4.Position = UDim2.fromOffset(v319, v309 and 8 or 10);
                TextLabel4.Size = UDim2.fromOffset(math_max_ret2, 20);
                local v320 = "x" .. commas(v.owned);
                local v321;

                if math_max_ret2 < 185 then
                    v321 = string.format("%s  +%d Energy", v320, v.charge);
                else
                    v321 = string.format("%s  %s (+%d Energy)", v320, v.tier, v.charge);
                end;

                local charge = v.charge;
                local v322;

                if charge >= 40 then
                    v322 = Color3_fromRGB_ret3;
                elseif charge >= 25 then
                    v322 = Color3_fromRGB_ret4;
                else
                    v322 = Color3_fromRGB_ret2;
                end;

                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "DishMeta";
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI;
                TextLabel5.Text = v321;
                TextLabel5.TextColor3 = v322;
                TextLabel5.TextSize = v309 and 11 or 12;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.ZIndex = 10;
                TextLabel5.Parent = v316;
                TextLabel5.Position = UDim2.fromOffset(v319, v309 and 30 or 32);
                TextLabel5.Size = UDim2.fromOffset(math_max_ret2, 18);
                local v323;

                if v312 then
                    v323 = Color3_fromRGB_ret23;
                else
                    v323 = Color3_fromRGB_ret15;
                end;

                local v324;

                if v312 then
                    v324 = Color3_fromRGB_ret2;
                else
                    v324 = Color3_fromRGB_ret;
                end;

                local v325 = pixelButton(v316, "Feed1", "Feed 1", v323, v309 and 11 or 12, 10, v324, not v312);
                v325.AnchorPoint = Vector2.new(1, 0.5);
                v325.Position = UDim2.new(1, -(v315 + 6 + 8), 0.5, 0);
                v325.Size = UDim2.fromOffset(v314, 44);

                local function v326() -- Line: 1871
                    -- upvalues: u85 (ref), GameAudio (ref), showNotice (ref), u277 (copy), fireServer (ref), v (copy)
                    if not u85.autoUnlocked then
                        GameAudio.Play("AlreadyUsed");
                        showNotice(u277 .. ".", false);

                        return;
                    end;

                    if u85.unlimited then
                        GameAudio.Play("AlreadyUsed");
                        showNotice("Perpetual Core requires no fuel.", true);

                        return;
                    end;

                    local maxBattery = u85.maxBattery;

                    if u85.battery >= maxBattery - 0.0001 then
                        GameAudio.Play("AlreadyUsed");
                        showNotice(string.format("Core tank is already full (%d/%d Energy).", math.floor(maxBattery), (math.floor(maxBattery))), true);

                        return;
                    end;

                    GameAudio.Play("Eat");
                    fireServer("Feed", v.id, 1);
                end;

                u79[v325] = v326;
                v325.Activated:Connect(v326);
                local v327;

                if v312 then
                    v327 = Color3_fromRGB_ret23;
                else
                    v327 = Color3_fromRGB_ret20;
                end;

                local v328;

                if v312 then
                    v328 = Color3_fromRGB_ret2;
                else
                    v328 = Color3_fromRGB_ret;
                end;

                local v329 = pixelButton(v316, "Fill", "Fill", v327, v309 and 12 or 13, 10, v328, not v312);
                v329.AnchorPoint = Vector2.new(1, 0.5);
                v329.Position = UDim2.new(1, -8, 0.5, 0);
                v329.Size = UDim2.fromOffset(v315, 44);

                local function v332() -- Line: 1905
                    -- upvalues: u85 (ref), GameAudio (ref), showNotice (ref), u277 (copy), InventoryConfig (ref), u47 (ref), v (copy), fireServer (ref)
                    if not u85.autoUnlocked then
                        GameAudio.Play("AlreadyUsed");
                        showNotice(u277 .. ".", false);

                        return;
                    end;

                    if u85.unlimited then
                        GameAudio.Play("AlreadyUsed");
                        showNotice("Perpetual Core requires no fuel.", true);

                        return;
                    end;

                    local battery = u85.battery;
                    local maxBattery = u85.maxBattery;
                    local v330 = InventoryConfig.Count(u47, v.id);

                    if v330 <= 0 then
                        return;
                    end;

                    local math_max_ret3 = math.max(0, maxBattery - battery);

                    if math_max_ret3 <= 0.0001 then
                        GameAudio.Play("AlreadyUsed");
                        showNotice(string.format("Core tank is already full (%d/%d Energy).", math.floor(maxBattery), (math.floor(maxBattery))), true);

                        return;
                    end;

                    local v331 = math_max_ret3 / math.max(1, v.charge);
                    local math_ceil_ret = math.ceil(v331);
                    local math_clamp_ret = math.clamp(math_ceil_ret, 1, v330);

                    if math_clamp_ret <= 0 then
                        return;
                    end;

                    GameAudio.Play("Eat");
                    fireServer("Feed", v.id, math_clamp_ret);
                end;

                u79[v329] = v332;
                v329.Activated:Connect(v332);
                v291 = v291 + (v313 + 6);
            end;

            v292 = v291 - 6;
        end;

        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v292 + 8);
        local Vector2_new = Vector2.new;
        local math_max_ret2 = math.max(0, v292 - math_max_ret + 8);
        ScrollingFrame.CanvasPosition = Vector2_new(0, (math.clamp(u59, 0, math_max_ret2)));
    end;

    local function u373() -- Line: 1942
        -- upvalues: ScreenGui (copy), Frame (copy), u59 (ref), u60 (ref), u62 (ref), u63 (ref), u71 (ref), u72 (ref), u73 (ref), u76 (ref), u77 (copy), u78 (copy), u79 (copy), DialogMotion (ref), u49 (copy), u85 (ref), collectOwnedFoods (copy), pixelWell (ref), Color3_fromRGB_ret10 (ref), u9 (ref), RunService (ref), u51 (ref), GuiService (ref), u10 (ref), pixelButton (copy), u6 (ref), Color3_fromRGB_ret21 (ref), Color3_fromRGB_ret (ref), u11 (ref), GameAudio (ref), u170 (ref), makeLabel (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret2 (ref), buildReactorColumn (copy), buildFuelBay (copy), u61 (ref), Color3_fromRGB_ret24 (ref), Color3_fromRGB_ret25 (ref), u373 (ref), startStrikeTicker (copy)
        if not ScreenGui.Parent then
            return;
        end;

        local FuelScroll = Frame:FindFirstChild("FuelScroll", true);

        if FuelScroll then
            u59 = FuelScroll.CanvasPosition.Y;
        end;

        local LeftScroll = Frame:FindFirstChild("LeftScroll", true);

        if LeftScroll then
            u60 = LeftScroll.CanvasPosition.Y;
        end;

        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        u63 = nil;
        u71 = nil;
        u72 = nil;
        u73 = nil;
        u76 = false;
        table.clear(u77);
        table.clear(u78);
        table.clear(u79);
        Frame:ClearAllChildren();
        local v333, v334 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(240, v333.Y - v334);
        local v335 = v333.X >= 600;
        local v336;

        if v333.X >= 900 then
            v336 = math_max_ret >= 480;
        else
            v336 = false;
        end;

        local v337 = not v336;
        local v338, v339;

        if v336 then
            local math_floor_ret = math.floor(v333.X * 0.84);
            v338 = math.clamp(math_floor_ret, 680, 820);
            local math_floor_ret2 = math.floor(math_max_ret * 0.84);
            v339 = math.clamp(math_floor_ret2, 412, 516);
        elseif v335 then
            local math_floor_ret = math.floor(v333.X * 0.9);
            v338 = math.clamp(math_floor_ret, 560, 780);
            local math_floor_ret2 = math.floor(math_max_ret * 0.88);
            v339 = math.clamp(math_floor_ret2, 270, 440);
        else
            local math_floor_ret = math.floor(v333.X * 0.94);
            v338 = math.clamp(math_floor_ret, 288, 460);
            local math_floor_ret2 = math.floor(math_max_ret * 0.86);
            v339 = math.clamp(math_floor_ret2, 300, 680);
        end;

        local math_min_ret = math.min(v339, math_max_ret - 10);
        local math_min_ret2 = math.min(v338, v333.X - 12);

        if not DialogMotion.IsAnimating(u49) then
            u49.Size = UDim2.fromOffset(math_min_ret2, math_min_ret);
            local math_max_ret2 = math.max(v333.Y / 2, v334 + 5 + math_min_ret / 2);
            local math_round_ret = math.round(math_max_ret2);
            u49.Position = UDim2.fromOffset(math.round(v333.X / 2), math_round_ret);
        end;

        local v340 = v336 and 12 or 8;
        local math_max_ret2 = math.max(240, math_min_ret2 - 8 - 11 - v340 * 2);
        local math_max_ret3 = math.max(200, math_min_ret - 8 - 11 - v340 * 2);
        Frame.Position = UDim2.fromOffset(v340 + 8, v340 + 8);
        Frame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret3);
        local v341 = u85;
        local v342 = collectOwnedFoods();
        local string_format_ret = string.format("Auto-Place unlocks at Resonance %d (R%d/%d)", v341.minResonance, v341.resonance, v341.minResonance);
        local v343 = v336 and 50 or 44;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Header";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame;
        Frame3.Size = UDim2.fromOffset(math_max_ret2, v343);
        Frame3.ZIndex = 6;
        local v344 = v336 and 46 or 40;
        local v345 = pixelWell(Frame3, "SpriteWell", Color3_fromRGB_ret10, 6);
        v345.Position = UDim2.fromOffset(0, (math.floor((v343 - v344) / 2)));
        v345.Size = UDim2.fromOffset(v344, v344);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "FyreflySprite";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v344 - 4, v344 - 4);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 8;

        if u9 then
            ImageLabel.Image = u9;
            ImageLabel.ImageRectOffset = Vector2.new(0, 64);
            ImageLabel.ImageRectSize = Vector2.new(64, 64);

            if u62 then
                u62:Disconnect();
                u62 = nil;
            end;

            u63 = nil;
            u63 = ImageLabel;

            if u9 then
                local u346 = 0;
                u62 = RunService.RenderStepped:Connect(function(p347: number) -- Line: 707
                    -- upvalues: u51 (ref), u63 (ref), u62 (ref), GuiService (ref), u346 (ref)
                    if not (u51 and (u63 and u63.Parent)) then
                        if u62 then
                            u62:Disconnect();
                            u62 = nil;
                        end;

                        u63 = nil;

                        return;
                    end;

                    if GuiService.ReducedMotionEnabled then
                        u63.ImageRectOffset = Vector2.new(0, 64);

                        return;
                    end;

                    u346 = u346 + p347;
                    local v348 = math.floor(u346 * 8) % 6;
                    u63.ImageRectOffset = Vector2.new(v348 * 64, 64);
                end);
            end;
        else
            ImageLabel.Image = u10;
        end;

        ImageLabel.Parent = v345;
        local v349 = pixelButton(Frame3, "Close", u6 and "" or "X", Color3_fromRGB_ret21, 16, 8, Color3_fromRGB_ret, true);
        v349.Position = UDim2.fromOffset(math_max_ret2 - 44, (math.floor((v343 - 44) / 2)));
        v349.Size = UDim2.fromOffset(44, 44);

        if u6 then
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "Cross";
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Image = u6;
            ImageLabel2.ImageRectOffset = Vector2.new(48, 16);
            ImageLabel2.ImageRectSize = Vector2.new(16, 16);
            ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, u11);
            ImageLabel2.Size = UDim2.fromOffset(26, 26);
            ImageLabel2.ZIndex = 10;
            ImageLabel2.Parent = v349;
        end;

        local function v350() -- Line: 2049
            -- upvalues: GameAudio (ref), u170 (ref)
            GameAudio.Play("Click");
            u170();
        end;

        u79[v349] = v350;
        v349.Activated:Connect(v350);
        local v351 = v344 + 10;
        local math_max_ret4 = math.max(100, math_max_ret2 - v351 - 44 - 8);
        local v352 = makeLabel(Frame3, "Title", "Fyrefly Type-IV Core", Color3_fromRGB_ret, v336 and 20 or (v335 and 17 or 16), true, true, 8);
        v352.Position = UDim2.fromOffset(v351, v336 and 2 or 1);
        v352.Size = UDim2.fromOffset(math_max_ret4, v336 and 26 or 22);
        local v353, v354;

        if v341.autoUnlocked then
            if v341.sovereign or v341.resonance >= 6 then
                v353 = Color3_fromRGB_ret3;
                v354 = "R6 Sovereign Overdrive | 3x Parallel | 14 Marks | 7x7 Strike";
            elseif v341.unlimited or v341.resonance >= 2 then
                v354 = string.format("R%d Perpetual Core | Unlimited | %d Marks | %d-Tile Reach", v341.resonance, v341.maxMarks, v341.maxRange);
                v353 = Color3_fromRGB_ret4;
            elseif v341.resonance == 1 then
                v354 = string.format("R1 Expanded Tank | %d Energy | %d Marks | %.1f/Block", math.floor(v341.maxBattery), v341.maxMarks, v341.costPerPlace);
                v353 = Color3_fromRGB_ret2;
            else
                v354 = string.format("R0 Combustion Core | %d-Tile Reach | %.1f Energy/Block", v341.maxRange, v341.costPerPlace);
                v353 = Color3_fromRGB_ret2;
            end;
        else
            v354 = string.format("Resonance R%d | %d-Tile Reach | Auto-Place at R%d", v341.resonance, v341.maxRange, v341.minResonance);
            v353 = Color3_fromRGB_ret3;
        end;

        local v355 = makeLabel(Frame3, "Subtitle", v354, v353, v336 and 13 or (v335 and 12 or 11), v341.unlimited, v353 ~= Color3_fromRGB_ret2, 8);
        v355.Position = UDim2.fromOffset(v351, v336 and 28 or 23);
        v355.Size = UDim2.fromOffset(math_max_ret4, 18);
        local v356 = v343 + (v336 and 10 or 8);
        local math_max_ret5 = math.max(120, math_max_ret3 - v356);

        if v335 then
            local v357 = v336 and 12 or 10;
            local v358;

            if v336 then
                local math_floor_ret = math.floor(math_max_ret2 * 0.46);
                v358 = math.clamp(math_floor_ret, 296, 360);
            else
                local math_floor_ret = math.floor(math_max_ret2 * 0.45);
                v358 = math.clamp(math_floor_ret, 252, 336);
            end;

            local ScrollingFrame = Instance.new("ScrollingFrame");
            ScrollingFrame.Name = "LeftScroll";
            ScrollingFrame.BackgroundTransparency = 1;
            ScrollingFrame.BorderSizePixel = 0;
            ScrollingFrame.ClipsDescendants = true;
            ScrollingFrame.Position = UDim2.fromOffset(0, v356);
            ScrollingFrame.Size = UDim2.fromOffset(v358, math_max_ret5);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.ScrollBarThickness = 4;
            ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
            ScrollingFrame.Selectable = false;
            ScrollingFrame.ZIndex = 5;
            ScrollingFrame.Parent = Frame;
            local u359 = #u77;

            if v336 then
                v336 = math_max_ret5 >= 400;
            end;

            local v360 = buildReactorColumn(ScrollingFrame, v358, v337, v341, string_format_ret, v336);

            if math_max_ret5 < v360 then
                local function resetLeftColumn() -- Line: 2124
                    -- upvalues: u77 (ref), u359 (copy), u79 (ref), u78 (ref), ScrollingFrame (copy)
                    for i = #u77, u359 + 1, -1 do
                        u79[u77[i]] = nil;
                        table.remove(u77, i);
                        table.remove(u78, i);
                        local _ = i;
                    end;

                    ScrollingFrame:ClearAllChildren();
                end;

                if v336 then
                    resetLeftColumn();
                    v360 = buildReactorColumn(ScrollingFrame, v358, v337, v341, string_format_ret, false);
                end;

                if math_max_ret5 < v360 then
                    resetLeftColumn();
                    local v361 = buildReactorColumn(ScrollingFrame, v358 - 6, v337, v341, string_format_ret, false);
                    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v361 + 6);
                    local Vector2_new = Vector2.new;
                    local math_max_ret6 = math.max(0, v361 - math_max_ret5 + 6);
                    ScrollingFrame.CanvasPosition = Vector2_new(0, (math.clamp(u60, 0, math_max_ret6)));
                else
                    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, math_max_ret5);
                    ScrollingFrame.ScrollingEnabled = false;
                    ScrollingFrame.ScrollBarThickness = 0;
                end;
            else
                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, math_max_ret5);
                ScrollingFrame.ScrollingEnabled = false;
                ScrollingFrame.ScrollBarThickness = 0;
            end;

            buildFuelBay(Frame, v358 + v357, v356, math_max_ret2 - v358 - v357, math_max_ret5, v337, v341, v342, string_format_ret);
        elseif math_max_ret5 - (math_max_ret2 - 34 < 250 and 372 or 360) < 150 then
            local math_floor_ret = math.floor((math_max_ret2 - 6) / 2);
            local v362;

            if u61 == "reactor" then
                v362 = Color3_fromRGB_ret24;
            else
                v362 = Color3_fromRGB_ret25;
            end;

            local v363 = pixelButton(Frame, "TabReactor", "Reactor", v362, 13, 8, Color3_fromRGB_ret, true);
            v363.Position = UDim2.fromOffset(0, v356);
            v363.Size = UDim2.fromOffset(math_floor_ret, 44);

            local function v364() -- Line: 2178
                -- upvalues: u61 (ref), GameAudio (ref), u373 (ref)
                if u61 ~= "reactor" then
                    u61 = "reactor";
                    GameAudio.Play("Click");
                    u373();
                end;
            end;

            u79[v363] = v364;
            v363.Activated:Connect(v364);
            local v365 = v341.unlimited and "Fuel Bay (Free)" or string.format("Fuel Bay (%d)", #v342);
            local v366;

            if u61 == "fuel" then
                v366 = Color3_fromRGB_ret24;
            else
                v366 = Color3_fromRGB_ret25;
            end;

            local v367 = pixelButton(Frame, "TabFuel", v365, v366, 13, 8, Color3_fromRGB_ret, true);
            v367.Position = UDim2.fromOffset(math_floor_ret + 6, v356);
            v367.Size = UDim2.fromOffset(math_max_ret2 - math_floor_ret - 6, 44);

            local function v368() -- Line: 2201
                -- upvalues: u61 (ref), GameAudio (ref), u373 (ref)
                if u61 ~= "fuel" then
                    u61 = "fuel";
                    GameAudio.Play("Click");
                    u373();
                end;
            end;

            u79[v367] = v368;
            v367.Activated:Connect(v368);
            local v369 = v356 + 44 + 8;
            local math_max_ret6 = math.max(100, math_max_ret3 - v369);

            if u61 == "reactor" then
                local ScrollingFrame = Instance.new("ScrollingFrame");
                ScrollingFrame.Name = "LeftScroll";
                ScrollingFrame.BackgroundTransparency = 1;
                ScrollingFrame.BorderSizePixel = 0;
                ScrollingFrame.ClipsDescendants = true;
                ScrollingFrame.Position = UDim2.fromOffset(0, v369);
                ScrollingFrame.Size = UDim2.fromOffset(math_max_ret2, math_max_ret6);
                ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
                ScrollingFrame.ScrollBarThickness = 4;
                ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
                ScrollingFrame.Selectable = false;
                ScrollingFrame.ZIndex = 5;
                ScrollingFrame.Parent = Frame;
                local v370 = buildReactorColumn(ScrollingFrame, math_max_ret2 - 6, true, v341, string_format_ret, false);
                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v370 + 8);
                local Vector2_new = Vector2.new;
                local math_max_ret7 = math.max(0, v370 - math_max_ret6 + 8);
                ScrollingFrame.CanvasPosition = Vector2_new(0, (math.clamp(u60, 0, math_max_ret7)));
            else
                buildFuelBay(Frame, 0, v369, math_max_ret2, math_max_ret6, true, v341, v342, string_format_ret);
            end;
        else
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "PortraitReactor";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.Parent = Frame;
            Frame4.Position = UDim2.fromOffset(0, v356);
            Frame4.Size = UDim2.fromOffset(math_max_ret2, math_max_ret5);
            Frame4.ZIndex = 5;
            local v371 = buildReactorColumn(Frame4, math_max_ret2, true, v341, string_format_ret, false);
            Frame4.Size = UDim2.fromOffset(math_max_ret2, v371);
            local v372 = v356 + v371 + 10;
            buildFuelBay(Frame, 0, v372, math_max_ret2, math.max(120, math_max_ret3 - v372), true, v341, v342, string_format_ret);
        end;

        for _, v in ipairs(u78) do
            v();
        end;

        startStrikeTicker();
    end;

    local function scheduleRefresh() -- Line: 2251
        -- upvalues: u51 (ref), u58 (ref), u85 (ref), normalizeState (copy), u373 (ref)
        if not u51 or u58 then
            return;
        end;

        u58 = true;
        task.defer(function() -- Line: 2254
            -- upvalues: u58 (ref), u51 (ref), u85 (ref), normalizeState (ref), u373 (ref)
            u58 = false;

            if u51 then
                u85 = normalizeState(nil);
                u373();
            end;
        end);
    end;

    u170 = function() -- Line: 2263
        -- upvalues: u51 (ref), u62 (ref), u63 (ref), u46 (copy), GuiService (ref), ScreenGui (copy), u52 (ref), u54 (ref), DialogMotion (ref), u49 (copy), TextButton (copy), GameAudio (ref)
        if not u51 then
            return;
        end;

        u51 = false;

        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        u63 = nil;
        u46:SetAttribute("FyreflyPanelOpen", nil);

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        if u52 and u46:GetAttribute("DialogVisible") ~= true then
            u46:SetAttribute("DialogOpen", nil);
        end;

        u52 = false;
        u54 = u54 + 1;
        local u374 = u54;
        DialogMotion.Close(u49, {
            shade = TextButton
        }, function() -- Line: 2277, Name: finish
            -- upvalues: u54 (ref), u374 (copy), u51 (ref), ScreenGui (ref)
            if u54 ~= u374 or u51 then
                return;
            end;

            ScreenGui.Enabled = false;
        end);
        GameAudio.Play("DialogClose");
    end;

    local function openPanel(p375: table?) -- Line: 2285
        -- upvalues: u53 (ref), u85 (ref), normalizeState (copy), u51 (ref), u54 (ref), ScreenGui (copy), TextButton (copy), u46 (copy), u59 (ref), u60 (ref), u61 (ref), u52 (ref), GameAudio (ref), u373 (ref), fireServer (copy), DialogMotion (ref), u49 (copy), UserInputService (ref), Frame (copy), GuiService (ref)
        if p375 ~= nil then
            u53 = true;
        end;

        u85 = normalizeState(p375);
        local v376 = u51;
        u51 = true;
        u54 = u54 + 1;
        ScreenGui.Enabled = true;
        TextButton.Visible = true;
        u46:SetAttribute("FyreflyPanelOpen", true);

        if u46:GetAttribute("FyreflyMarkMode") == true then
            u46:SetAttribute("FyreflyMarkMode", nil);
        end;

        if not v376 then
            u59 = 0;
            u60 = 0;
            u61 = "reactor";

            if u46:GetAttribute("DialogOpen") ~= true then
                u52 = true;
                u46:SetAttribute("DialogOpen", true);
            end;

            GameAudio.Play("DialogOpen");
        end;

        u373();

        if p375 == nil then
            fireServer("Sync");
        end;

        if v376 then
            return;
        end;

        DialogMotion.Open(u49, {
            shadeAlpha = 0.45,
            shade = TextButton
        });
        local v377 = UserInputService.GamepadEnabled and Frame:FindFirstChild("ToggleAuto", true);

        if v377 then
            GuiService.SelectedObject = v377;
        end;
    end;

    local function updatePanel(p378: table) -- Line: 2321
        -- upvalues: u53 (ref), u85 (ref), normalizeState (copy), u51 (ref), u373 (ref)
        u53 = true;
        u85 = normalizeState(p378);

        if u51 then
            u373();
        end;
    end;

    TextButton.Activated:Connect(function() -- Line: 2329
        -- upvalues: u51 (ref), GameAudio (ref), u170 (ref)
        if u51 then
            GameAudio.Play("Click");
            u170();
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2336
        -- upvalues: u51 (ref), DialogMotion (ref), u49 (copy), u373 (ref)
        if u51 and not DialogMotion.DeferLayout(u49, u373) then
            u373();
        end;
    end);
    local u379 = GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 2342
        -- upvalues: u51 (ref), u78 (copy)
        if u51 then
            for _, v in ipairs(u78) do
                v();
            end;
        end;
    end);
    local u385 = UserInputService.InputBegan:Connect(function(p380: userdata, p381: boolean) -- Line: 2348
        -- upvalues: u51 (ref), UserInputService (ref), u170 (ref), u77 (copy), GuiService (ref), u79 (copy)
        if not u51 then
            return;
        end;

        if p380.KeyCode == Enum.KeyCode.Escape or p380.KeyCode == Enum.KeyCode.ButtonB then
            if p381 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            u170();

            return;
        end;

        if p380.KeyCode ~= Enum.KeyCode.Tab or (UserInputService:GetFocusedTextBox() or #u77 <= 0) then
            if not (p380.KeyCode ~= Enum.KeyCode.Return and p380.KeyCode ~= Enum.KeyCode.Space or UserInputService:GetFocusedTextBox()) then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject and (SelectedObject:IsA("ImageButton") and u79[SelectedObject]) then
                    u79[SelectedObject]();
                end;
            end;

            return;
        end;

        local v382 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift);
        local SelectedObject = GuiService.SelectedObject;
        local v383 = 0;

        for i, v in ipairs(u77) do
            if v == SelectedObject then
                v383 = i;
                break;
            end;
        end;

        local v384;

        if v383 == 0 then
            v384 = 1;
        elseif v382 then
            v384 = (v383 - 2) % #u77 + 1;
        else
            v384 = v383 % #u77 + 1;
        end;

        GuiService.SelectedObject = u77[v384];
    end);
    local u387 = u47.AttributeChanged:Connect(function(p386: string) -- Line: 2380
        -- upvalues: u51 (ref), FyreflyCoreConfig (ref), u58 (ref), u85 (ref), normalizeState (copy), u373 (ref), PetCompanion (ref), paintStrikeButton (copy)
        if not u51 then
            return;
        end;

        if p386 == FyreflyCoreConfig.BATTERY_ATTR or (p386 == FyreflyCoreConfig.RESONANCE_ATTR or (p386 == "MagplantRemoteItem" or (p386 == "MagplantRemoteCount" or string.sub(p386, 1, 10) == "Inventory_"))) then
            if u51 then
                if u58 then
                    return;
                end;

                u58 = true;
                task.defer(function() -- Line: 2254
                    -- upvalues: u58 (ref), u51 (ref), u85 (ref), normalizeState (ref), u373 (ref)
                    u58 = false;

                    if u51 then
                        u85 = normalizeState(nil);
                        u373();
                    end;
                end);
            end;
        elseif p386 == PetCompanion.OUT or p386 == "PetLeash" then
            paintStrikeButton();
        end;
    end);
    local u388 = nil;

    local function watchCharacterHand(p389: userdata?) -- Line: 2394
        -- upvalues: u388 (ref), u51 (ref), paintStrikeButton (copy)
        if u388 then
            u388:Disconnect();
            u388 = nil;
        end;

        if p389 then
            u388 = p389:GetAttributeChangedSignal("HandId"):Connect(function() -- Line: 2400
                -- upvalues: u51 (ref), paintStrikeButton (ref)
                if u51 then
                    paintStrikeButton();
                end;
            end);
        end;

        if u51 then
            paintStrikeButton();
        end;
    end;

    local u390 = u47.CharacterAdded:Connect(watchCharacterHand);
    watchCharacterHand(u47.Character);
    local u391 = nil;
    task.spawn(function() -- Line: 2414
        -- upvalues: ReplicatedStorage (ref), ScreenGui (copy), u65 (ref), u391 (ref), u47 (copy), u68 (ref), u67 (ref), u66 (ref), u85 (ref), u51 (ref), paintStrikeButton (copy), startStrikeTicker (copy)
        local Events = ReplicatedStorage:WaitForChild("Events", 15);

        if not (Events and ScreenGui.Parent) then
            return;
        end;

        local PetCompanionStrike = Events:WaitForChild("PetCompanionStrike", 15);

        if not (PetCompanionStrike and (PetCompanionStrike:IsA("RemoteEvent") and ScreenGui.Parent)) then
            return;
        end;

        u65 = PetCompanionStrike;
        u391 = PetCompanionStrike.OnClientEvent:Connect(function(p392, p393, p394, p395, p396, p397, p398, p399) -- Line: 2420
            -- upvalues: ScreenGui (ref), u47 (ref), u68 (ref), u67 (ref), u66 (ref), u85 (ref), u51 (ref), paintStrikeButton (ref), startStrikeTicker (ref)
            if not ScreenGui.Parent then
                return;
            end;

            if p392 == "Detonate" and p394 == u47.UserId then
                u68 = false;

                if typeof(p399) == "number" then
                    u67 = p399;
                else
                    local ServerTimeNow = workspace:GetServerTimeNow();
                    local v400 = u66;
                    local v401;

                    if v400 and typeof(v400.GetState) == "function" then
                        local success, result = pcall(v400.GetState);

                        if success and (typeof(result) == "table" and (typeof(result.cooldownTotal) == "number" and result.cooldownTotal > 0)) then
                            v401 = result.cooldownTotal;
                        else
                            v401 = u85.strikeCooldown;
                        end;
                    else
                        v401 = u85.strikeCooldown;
                    end;

                    u67 = ServerTimeNow + v401;
                end;

                if u51 then
                    paintStrikeButton();
                    startStrikeTicker();
                end;
            elseif p392 == "Cooldown" then
                u68 = false;

                if typeof(p393) == "number" then
                    u67 = p393;
                end;

                if u51 then
                    paintStrikeButton();
                    startStrikeTicker();
                end;
            elseif p392 == "Refused" then
                u68 = false;

                if u51 then
                    paintStrikeButton();
                end;
            end;
        end);
    end);
    local u402 = u46:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 2451
        -- upvalues: u51 (ref), u46 (copy), u52 (ref)
        if u51 and u46:GetAttribute("DialogOpen") ~= true then
            u52 = true;
            u46:SetAttribute("DialogOpen", true);
        end;
    end);
    task.spawn(function() -- Line: 2461
        -- upvalues: ReplicatedStorage (ref), ScreenGui (copy), FyreflyCoreConfig (ref), u64 (ref)
        local Events = ReplicatedStorage:WaitForChild("Events", 15);

        if not (Events and ScreenGui.Parent) then
            return;
        end;

        local v403 = Events:WaitForChild(FyreflyCoreConfig.REMOTE_NAME, 15);

        if not (v403 and (v403:IsA("RemoteEvent") and ScreenGui.Parent)) then
            return;
        end;

        u64 = v403;
    end);
    ScreenGui.Destroying:Once(function() -- Line: 2469
        -- upvalues: u62 (ref), u63 (ref), u379 (copy), u385 (copy), u387 (copy), u390 (copy), u388 (ref), u402 (copy), u391 (ref), u46 (copy), u12 (ref)
        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        u63 = nil;
        u379:Disconnect();
        u385:Disconnect();
        u387:Disconnect();
        u390:Disconnect();

        if u388 then
            u388:Disconnect();
            u388 = nil;
        end;

        u402:Disconnect();

        if u391 then
            u391:Disconnect();
            u391 = nil;
        end;

        if u46:GetAttribute("FyreflyPanelOpen") == true then
            u46:SetAttribute("FyreflyPanelOpen", nil);
        end;

        u12[u46] = nil;
    end);
    local v405 = {
        Open = openPanel,
        Update = updatePanel,
        Close = u170,

        IsOpen = function() -- Line: 2494, Name: IsOpen
            -- upvalues: u51 (ref)
            return u51;
        end,

        Notice = showNotice,
        ShowNotice = showNotice,

        BindStrike = function(p404) -- Line: 2499, Name: BindStrike
            -- upvalues: u66 (ref), u51 (ref), paintStrikeButton (copy), startStrikeTicker (copy)
            u66 = p404;

            if u51 then
                paintStrikeButton();
                startStrikeTicker();
            end;
        end
    };
    u12[u46] = v405;

    return v405;
end;

return v1;