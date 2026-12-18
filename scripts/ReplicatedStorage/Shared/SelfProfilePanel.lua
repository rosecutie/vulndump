-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AdventureTitle = require(script.Parent.AdventureTitle);
local AssetImages = require(script_Parent.AssetImages);
local BonfireTitle = require(script_Parent.BonfireTitle);
local BonfireWearables = require(script_Parent.BonfireWearables);
local BroadcastBanner = require(script_Parent.BroadcastBanner);
local BubbleSkins = require(script_Parent.BubbleSkins);
local ClientSettings = require(script_Parent.ClientSettings);
local CosmeticStyles = require(script_Parent.CosmeticStyles);
local DialogMotion = require(script.Parent.DialogMotion);
local FireflyTitle = require(script_Parent.FireflyTitle);
local VoidTerminalTitle = require(script_Parent.VoidTerminalTitle);
local FyreflyCoreConfig = require(script_Parent.FyreflyCoreConfig);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
require(script_Parent.HarvestBonfireConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemIcon = require(script_Parent.ItemIcon);
local LevelRewardTable = require(script_Parent.LevelRewardTable);
local OutfitSets = require(script_Parent.OutfitSets);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local RiftRankConfig = require(script_Parent.RiftRankConfig);
local RiftTitle = require(script_Parent.RiftTitle);
local SpecialPassConfig = require(script_Parent.SpecialPassConfig);
local TitledName = require(script_Parent.TitledName);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local u1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(130, 160, 174);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 224, 140);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret5 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret6 = Color3.fromRGB(12, 48, 64);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local Secondary2 = InventoryChrome.ButtonColors.Secondary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret7 = Color3.fromRGB(62, 150, 76);
local Secondary3 = InventoryChrome.ButtonColors.Secondary;
local Color3_fromRGB_ret8 = Color3.fromRGB(64, 96, 114);
local Color3_fromRGB_ret9 = Color3.fromRGB(10, 38, 52);
local Color3_fromRGB_ret10 = Color3.fromRGB(250, 252, 255);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret11 = Color3.fromRGB(10, 44, 60);
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);

local function moving() -- Line: 111
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function uploaded(p2: string) -- Line: 115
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

local u9 = AssetImages.Get("profile_badge.png");

if not u9:find("^rbxassetid://") then
    u9 = nil;
end;

local u10 = AssetImages.Get("profile_icons.png");

if not u10:find("^rbxassetid://") then
    u10 = nil;
end;

local u11 = AssetImages.Get("fyrefly_type_iv.png");

if not u11:find("^rbxassetid://") then
    u11 = nil;
end;

local Color3_fromRGB_ret12 = Color3.fromRGB(94, 242, 194);
local Color3_fromRGB_ret13 = Color3.fromRGB(255, 208, 116);
local Color3_fromRGB_ret14 = Color3.fromRGB(255, 155, 147);
local Primary2 = InventoryChrome.ButtonColors.Primary;
local u12 = u4 and -4 or -2;

local function commas(p13: number) -- Line: 133
    return string.format("%d", (math.floor(p13))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p14: userdata, p15: string) -- Line: 138
    local Frame = Instance.new("Frame");
    Frame.Name = p15;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p14;

    return Frame;
end;

local function solid(p16: userdata, p17: string, p18, p19: number?) -- Line: 147
    local Frame = Instance.new("Frame");
    Frame.Name = p17;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p16;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p18;

    if p19 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p19);
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function text(p20: userdata, p21: string, p22: string, p23, p24: number, p25: boolean?, p26: userdata?, p27: boolean?) -- Line: 161
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p21;
    TextLabel.BackgroundTransparency = 1;

    if not p26 then
        if p25 then
            p26 = FONT_MEDIUM;
        else
            p26 = FONT;
        end;
    end;

    TextLabel.FontFace = p26;
    TextLabel.Text = p22;
    TextLabel.TextColor3 = p23;
    TextLabel.TextSize = p24;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = p20;

    if not (p25 or p27) then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function skin(p28: userdata, p29) -- Line: 179
    -- upvalues: u4 (copy), AssetImages (copy)
    p28.BackgroundTransparency = 1;
    p28.ResampleMode = Enum.ResamplerMode.Pixelated;
    p28.ScaleType = Enum.ScaleType.Slice;
    p28.ImageColor3 = p29;

    if u4 then
        p28.Image = u4;
        p28.SliceCenter = Rect.new(2, 2, 14, 11);
        p28.SliceScale = 2;

        return;
    end;

    p28.Image = AssetImages.Get("gui_box_upwhite.png");
    p28.SliceCenter = Rect.new(9, 9, 22, 22);
    p28.SliceScale = 1;
end;

local function track(p30: userdata, p31: string, p32) -- Line: 195
    -- upvalues: u5 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p31;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ZIndex = 6;

    if u5 then
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u5;
        ImageLabel.ImageColor3 = p32;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.SliceCenter = Rect.new(2, 2, 14, 10);
        ImageLabel.SliceScale = 2;
    else
        ImageLabel.BackgroundColor3 = p32;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = ImageLabel;
    end;

    ImageLabel.Parent = p30;

    return ImageLabel;
end;

local function sheetIcon(p33: userdata, p34: string?, p35: number, p36: number) -- Line: 219
    if not p34 then
        return nil;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p34;
    ImageLabel.ImageRectOffset = Vector2.new(p35 % 5 * 16, p35 // 5 * 16);
    ImageLabel.ImageRectSize = Vector2.new(16, 16);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p36, p36);
    ImageLabel.ZIndex = 8;
    ImageLabel.Parent = p33;

    return ImageLabel;
end;

local function itemIcon(p37: userdata, p38: number, p39: number) -- Line: 234
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Item";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p37;
    Frame.Size = UDim2.fromOffset(p39, p39);
    Frame.ZIndex = 8;
    local v40 = ItemAtlas[p38];

    if v40 then
        ItemIcon.Draw(Frame, v40, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 8;
        end;
    end;

    return Frame;
end;

local function pushButton(p41: userdata, p42: string, p43: string, u44, p45: number) -- Line: 246
    -- upvalues: skin (copy), InventoryChrome (copy), Disabled (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret2 (copy), GameConsole (copy), text (copy), Color3_new_ret (copy), FONT_SEMI (copy), u12 (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p42;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.ZIndex = 6;
    skin(ImageButton, u44);
    ImageButton.Parent = p41;
    local u46 = false;

    local function paint() -- Line: 255
        -- upvalues: u46 (ref), u44 (copy), InventoryChrome (ref), Disabled (ref), GuiService (ref), TweenService (ref), ImageButton (copy), TweenInfo_new_ret2 (ref)
        local v47;

        if u46 and (u44 ~= InventoryChrome.ButtonColors.Danger and u44 ~= Disabled) then
            v47 = InventoryChrome.ButtonColors.Hover;
        else
            v47 = u44;
        end;

        if GuiService.ReducedMotionEnabled then
            ImageButton.ImageColor3 = v47;

            return;
        end;

        TweenService:Create(ImageButton, TweenInfo_new_ret2, {
            ImageColor3 = v47
        }):Play();
    end;

    ImageButton.MouseEnter:Connect(function() -- Line: 259
        -- upvalues: u46 (ref), paint (copy)
        u46 = true;
        paint();
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 260
        -- upvalues: u46 (ref), paint (copy)
        u46 = false;
        paint();
    end);
    ImageButton.SelectionGained:Connect(function() -- Line: 261
        -- upvalues: u46 (ref), paint (copy)
        u46 = true;
        paint();
    end);
    ImageButton.SelectionLost:Connect(function() -- Line: 262
        -- upvalues: u46 (ref), paint (copy)
        u46 = false;
        paint();
    end);
    GameConsole.Pressable(ImageButton);
    local v48 = text(ImageButton, "Caption", p43, Color3_new_ret, p45, false, FONT_SEMI);
    v48.TextXAlignment = Enum.TextXAlignment.Center;
    v48.Position = UDim2.fromOffset(6, u12);
    v48.Size = UDim2.new(1, -12, 1, 0);
    v48.ZIndex = 8;

    return ImageButton, v48;
end;

local function pop(p49: userdata, p50: number) -- Line: 272
    -- upvalues: GuiService (copy), GameConsole (copy), TweenInfo_new_ret4 (copy)
    if not GuiService.ReducedMotionEnabled then
        GameConsole.ScaleTo(p49, 1, TweenInfo_new_ret4, p50);
    end;
end;

local function played(p51: number) -- Line: 276
    -- upvalues: commas (copy)
    if p51 >= 3600 then
        if p51 < 360000 then
            return string.format("%.1f hours", p51 / 3600);
        end;

        return commas(p51 / 3600) .. " hours";
    end;

    local math_floor_ret = math.floor(p51 / 60);
    local math_max_ret = math.max(1, math_floor_ret);

    return math_max_ret .. (math_max_ret == 1 and " minute" or " minutes");
end;

local function joined(p52: number) -- Line: 286
    -- upvalues: commas (copy)
    return p52 <= 0 and "today" or (p52 == 1 and "yesterday" or commas(p52) .. " days ago");
end;

local LocalPlayer = Players.LocalPlayer;
local u53 = nil;
local u54 = nil;
local u55 = nil;
local u56 = "overview";
local u57 = "bubbles";
local u58 = nil;
local u59 = false;
local u60 = 1;
local u61 = nil;
local u62 = nil;
local u63 = {};
local u64 = false;
local u65 = false;
local u66 = 0;
local u67 = nil;
local Vector2_zero = Vector2.zero;
local u68 = {};
local u69 = nil;
local u70 = nil;
local u71 = nil;
local u72 = nil;
local u73 = nil;
local u74 = nil;
local u75 = nil;
local u76 = nil;
local u77 = nil;
local u78 = nil;
local u79 = nil;
local u80 = nil;
local u81 = nil;
local u82 = nil;

local function send(p83: string, p84: any, p85: any) -- Line: 335
    -- upvalues: u54 (ref)
    local v86 = u54;

    if v86 then
        v86(p83, p84, p85);
    end;
end;

local u87 = {
    {
        slot = "ShirtId",
        equip = TopianRig.EquipShirt
    },
    {
        slot = "PantsId",
        equip = TopianRig.EquipPants
    },
    {
        slot = "HatId",
        equip = TopianRig.EquipHat
    },
    {
        slot = "BackId",
        equip = TopianRig.EquipBack
    },
    {
        slot = "FeetId",
        equip = TopianRig.EquipFeet
    },
    {
        slot = "HairId",
        equip = TopianRig.EquipHair
    },
    {
        slot = "FaceItemId",
        equip = TopianRig.EquipFaceItem
    },
    {
        slot = "HandId",
        equip = TopianRig.EquipHand
    },
    {
        slot = "ChestId",
        equip = TopianRig.EquipChest
    }
};

local function dressRig(p88: any, p89: userdata, p90: any) -- Line: 349
    -- upvalues: LocalPlayer (copy), u87 (copy), BonfireWearables (copy)
    local u91 = LocalPlayer.Character or LocalPlayer;

    local function numAttr(p92: string) -- Line: 351
        -- upvalues: u91 (copy), LocalPlayer (ref)
        local Attribute = u91:GetAttribute(p92);

        if typeof(Attribute) ~= "number" then
            Attribute = LocalPlayer:GetAttribute(p92);
        end;

        return typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local function colAttr(p93: string) -- Line: 356
        -- upvalues: u91 (copy), LocalPlayer (ref)
        local Attribute = u91:GetAttribute(p93);

        if typeof(Attribute) ~= "Color3" then
            Attribute = LocalPlayer:GetAttribute(p93);
        end;

        if typeof(Attribute) == "Color3" then
            return Attribute;
        end;

        return nil;
    end;

    local Attribute = u91:GetAttribute("SkinId");

    if typeof(Attribute) ~= "number" then
        Attribute = LocalPlayer:GetAttribute("SkinId");
    end;

    p88:SetSkinColor(typeof(Attribute) ~= "number" and 0 or Attribute);
    local Attribute2 = u91:GetAttribute("RoleSkin");

    if typeof(Attribute2) ~= "number" then
        Attribute2 = LocalPlayer:GetAttribute("RoleSkin");
    end;

    if typeof(Attribute2) ~= "number" then
        Attribute2 = nil;
    end;

    p88:SetRoleSkin(Attribute2);

    for _, v in ipairs(u87) do
        v.equip(p88, 0);
        local v94;

        if p90 then
            v94 = p90[v.slot] or 0;
        else
            local slot = v.slot;
            local Attribute3 = u91:GetAttribute(slot);

            if typeof(Attribute3) ~= "number" then
                Attribute3 = LocalPlayer:GetAttribute(slot);
            end;

            v94 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
        end;

        if v94 ~= 0 then
            v.equip(p88, v94);
        end;
    end;

    p88:MountToCanvas(p89);
    local ApplyPose = p88.ApplyPose;
    local v95 = {
        state = "Idle",
        facing = 1,
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        blinking = false,
        target = Vector2.zero,
        jitter = Vector2.zero
    };
    local Attribute3 = u91:GetAttribute("HairColor");

    if typeof(Attribute3) ~= "Color3" then
        Attribute3 = LocalPlayer:GetAttribute("HairColor");
    end;

    if typeof(Attribute3) ~= "Color3" then
        Attribute3 = nil;
    end;

    v95.hairColor = Attribute3;
    local Attribute4 = u91:GetAttribute("EyeColor");

    if typeof(Attribute4) ~= "Color3" then
        Attribute4 = LocalPlayer:GetAttribute("EyeColor");
    end;

    if typeof(Attribute4) ~= "Color3" then
        Attribute4 = nil;
    end;

    v95.eyeColor = Attribute4;
    local Attribute5 = u91:GetAttribute("PlaymodTint");

    if typeof(Attribute5) ~= "Color3" then
        Attribute5 = LocalPlayer:GetAttribute("PlaymodTint");
    end;

    if typeof(Attribute5) ~= "Color3" then
        Attribute5 = nil;
    end;

    v95.playmodTint = Attribute5;
    pcall(ApplyPose, p88, v95);
    p88:MountToCanvas(p89);
    local v96;

    if p90 then
        v96 = p90.HatId or 0;
    else
        local Attribute6 = u91:GetAttribute("HatId");

        if typeof(Attribute6) ~= "number" then
            Attribute6 = LocalPlayer:GetAttribute("HatId");
        end;

        v96 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
    end;

    local v97;

    if p90 then
        v97 = p90.BackId or 0;
    else
        local Attribute6 = u91:GetAttribute("BackId");

        if typeof(Attribute6) ~= "number" then
            Attribute6 = LocalPlayer:GetAttribute("BackId");
        end;

        v97 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
    end;

    BonfireWearables.ApplyStaticToRig(p88, p89, v96, v97, true);
end;

local function paintPortrait() -- Line: 384
    -- upvalues: u74 (ref), u73 (ref), TopianRig (copy), u75 (ref), dressRig (copy)
    if not u74 then
        local Part = Instance.new("Part");
        Part.Name = "SelfProfilePortraitRoot";
        u73 = Part;
        u74 = TopianRig.new(Part);
        u74.shadowGui.Enabled = false;
        local Frame = Instance.new("Frame");
        Frame.Name = "Rig";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = nil;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.ZIndex = 7;
        u75 = Frame;
    end;

    dressRig(u74, u75);
end;

local function paintStageAvatar() -- Line: 399
    -- upvalues: u77 (ref), u76 (ref), TopianRig (copy), u78 (ref), dressRig (copy)
    if not u77 then
        local Part = Instance.new("Part");
        Part.Name = "SelfProfileAuraStageRoot";
        u76 = Part;
        u77 = TopianRig.new(Part);
        u77.shadowGui.Enabled = false;
        local Frame = Instance.new("Frame");
        Frame.Name = "StageRig";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = nil;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.ZIndex = 8;
        u78 = Frame;
    end;

    dressRig(u77, u78);
end;

local function paintOutfitAvatar(p98) -- Line: 414
    -- upvalues: u80 (ref), u79 (ref), TopianRig (copy), u81 (ref), dressRig (copy)
    if not u80 then
        local Part = Instance.new("Part");
        Part.Name = "SelfProfileOutfitRoot";
        u79 = Part;
        u80 = TopianRig.new(Part);
        u80.shadowGui.Enabled = false;
        local Frame = Instance.new("Frame");
        Frame.Name = "OutfitRig";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = nil;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.ZIndex = 8;
        u81 = Frame;
    end;

    dressRig(u80, u81, p98);
end;

local function measure() -- Line: 429
    -- upvalues: GuiService (copy), u69 (ref)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v99 = InsetArea.Max - InsetArea.Min;

    if v99.X < 2 or v99.Y < 2 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            v99 = workspace_CurrentCamera.ViewportSize;
        else
            v99 = u69.AbsoluteSize;
        end;
    end;

    local v100 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    local math_round_ret = math.round(v100);
    local math_max_ret = math.max(0, math_round_ret);
    local v101 = v99.Y - math_max_ret;
    local v102 = {
        view = v99,
        band = math_max_ret,
        narrow = v99.X < 920 and true or v101 < 490
    };
    local math_min_ret = math.min(v99.X / 54, v101 / 27);
    local math_round_ret2 = math.round(math_min_ret);
    v102.text = math.clamp(math_round_ret2, 12, 16);

    return v102;
end;

local function renderHeader(p103: userdata, p104: table, p105: table, p106: number, p107: number) -- Line: 452
    -- upvalues: Color3_fromRGB_ret6 (copy), paintPortrait (copy), u75 (ref), CosmeticStyles (copy), LocalPlayer (copy), AssetImages (copy), u63 (copy), TopianRig (copy), pushButton (copy), u6 (copy), Secondary3 (copy), sheetIcon (copy), u12 (copy), GameAudio (copy), u1 (copy), FONT (copy), TitledName (copy), GrowtopiaText (copy), Color3_new_ret (copy), ACCENT (copy), InventoryChrome (copy), u9 (copy), text (copy), track (copy), Color3_fromRGB_ret9 (copy), u7 (copy), u8 (copy), u67 (ref), GuiService (copy), TweenService (copy), TweenInfo_new_ret5 (copy), GameConsole (copy), TweenInfo_new_ret4 (copy), commas (copy), FONT_SEMI (copy), LevelRewardTable (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), itemIcon (copy), u53 (ref), script_Parent (copy)
    local text2 = p105.text;
    local Frame = Instance.new("Frame");
    Frame.Name = "Portrait";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p103;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    Frame.Size = UDim2.fromOffset(p107, p107);
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 5;
    paintPortrait();
    local v108 = u75;
    local v109 = CosmeticStyles.Of(LocalPlayer, "aura");
    local v110;

    if v109 == "none" then
        v110 = nil;
    else
        v110 = CosmeticStyles.GetAura(v109);
    end;

    local v111;

    if v110 then
        v111 = p107 * 0.52 / 32;
    else
        v111 = p107 * 0.74 / 32;
    end;

    if v110 and (v110.backSheet and v110.frontSheet) then
        local math_round_ret = math.round(v110.displaySize * v111);
        local math_round_ret2 = math.round((2 + v110.offsetY) * v111);
        local v112;

        if v110.pixelated then
            v112 = Enum.ResamplerMode.Pixelated;
        else
            v112 = Enum.ResamplerMode.Default;
        end;

        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "PortraitAuraBack";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.5, math_round_ret2);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
        ImageLabel.Image = AssetImages.Get(v110.backSheet);
        ImageLabel.ImageRectSize = Vector2.new(v110.cellSize, v110.cellSize);
        ImageLabel.ResampleMode = v112;
        ImageLabel.ZIndex = 6;
        ImageLabel.Parent = Frame;
        table.insert(u63, {
            image = ImageLabel,
            frames = v110.frames,
            cols = v110.cols,
            size = v110.cellSize,
            fps = v110.fps
        });
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "PortraitAuraFront";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, math_round_ret2);
        ImageLabel2.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
        ImageLabel2.Image = AssetImages.Get(v110.frontSheet);
        ImageLabel2.ImageRectSize = Vector2.new(v110.cellSize, v110.cellSize);
        ImageLabel2.ResampleMode = v112;
        ImageLabel2.ZIndex = 9;
        ImageLabel2.Parent = Frame;
        table.insert(u63, {
            image = ImageLabel2,
            frames = v110.frames,
            cols = v110.cols,
            size = v110.cellSize,
            fps = v110.fps
        });
    end;

    v108.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v111, TopianRig.CANVAS_PX * v111);
    v108.Position = UDim2.new(0.5, 0, 0.5, (v110 and 6 or 2) * v111);
    v108.Parent = Frame;
    local v113 = p105.narrow and 44 or 52;
    local v114 = pushButton(p103, "Close", u6 and "" or "X", Secondary3, 18);
    v114.Size = UDim2.fromOffset(v113, v113);
    v114.Position = UDim2.fromOffset(p106 - v113, 0);
    local v115 = sheetIcon(v114, u6, 8, 32);

    if v115 then
        v115.AnchorPoint = Vector2.new(0.5, 0.5);
        v115.Position = UDim2.new(0.5, 0, 0.5, u12);
    end;

    v114.Activated:Connect(function() -- Line: 507
        -- upvalues: GameAudio (ref), u1 (ref)
        GameAudio.Play("Click");
        u1.Close();
    end);
    local v116 = p107 + (p105.narrow and 12 or 18);
    local v117 = p105.narrow and 20 or 26;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Name";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextSize = v117;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Position = UDim2.fromOffset(v116, 0);
    TextLabel.Size = UDim2.fromOffset(p106 - v116 - v113 - 12, v117 + 8);
    TextLabel.ZIndex = 7;

    if TitledName.Has(p104.name) then
        TextLabel.RichText = true;
        TextLabel.Text = GrowtopiaText.ToRichText(p104.name);
        TextLabel.TextColor3 = Color3_new_ret;
    else
        TextLabel.Text = p104.name;
        TextLabel.TextColor3 = ACCENT;
    end;

    TextLabel.Parent = p103;
    InventoryChrome.Shadow(TextLabel);
    local v118 = p105.narrow and 36 or 44;
    local math_round_ret = math.round(v118 * 24 / 22);
    local v119 = v117 + (p105.narrow and 10 or 16);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Badge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Position = UDim2.fromOffset(v116, v119);
    ImageLabel.Size = UDim2.fromOffset(v118, math_round_ret);
    ImageLabel.ZIndex = 7;

    if u9 then
        ImageLabel.Image = u9;
    else
        ImageLabel.Image = "";
        ImageLabel.BackgroundTransparency = 0;
        ImageLabel.BackgroundColor3 = Color3.fromRGB(78, 46, 14);
    end;

    ImageLabel.Parent = p103;
    local v120 = tostring(p104.level);
    local v121;

    if p104.level >= 100 then
        v121 = text2 - 2;
    else
        v121 = text2 + 2;
    end;

    local v122 = text(ImageLabel, "Level", v120, Color3_new_ret, v121);
    v122.TextXAlignment = Enum.TextXAlignment.Center;
    v122.AnchorPoint = Vector2.new(0.5, 0.5);
    v122.Position = UDim2.new(0.5, 0, 0.4166666666666667, 0);
    v122.Size = UDim2.new(1, 0, 0, text2 + 6);
    v122.ZIndex = 9;
    local v123 = v116 + v118 + 10;
    local math_max_ret = math.max(80, p106 - v123 - v113 - 12);
    local v124 = p105.narrow and 18 or 22;
    local v125 = v119 + math.round((math_round_ret - 6 - v124) / 2);
    local v126 = track(p103, "Trough", Color3_fromRGB_ret9);
    v126.Position = UDim2.fromOffset(v123, v125);
    v126.Size = UDim2.fromOffset(math_max_ret, v124);
    local v127 = p104.goal <= 0;
    local v128;

    if v127 then
        v128 = 1;
    else
        local v129 = p104.xp / math.max(1, p104.goal);
        v128 = math.clamp(v129, 0, 1);
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Inner";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = v126;
    Frame2.Position = UDim2.fromOffset(3, 3);
    Frame2.Size = UDim2.new(1, -6, 1, -6);
    Frame2.ZIndex = 7;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Fill";
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.ZIndex = 7;

    if u7 then
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = u7;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ScaleType = Enum.ScaleType.Slice;
        ImageLabel2.SliceCenter = Rect.new(2, 2, 14, 6);
        ImageLabel2.SliceScale = 2;
    else
        ImageLabel2.BackgroundColor3 = ACCENT;
    end;

    ImageLabel2.Parent = Frame2;

    for i = 1, 9 do
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Tick" .. i;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret9;
        Frame3.BackgroundTransparency = 0.35;
        Frame3.Position = UDim2.new(i / 10, -1, 0, 0);
        Frame3.Size = UDim2.new(0, 2, 1, 0);
        Frame3.ZIndex = 8;
        local _ = i;
    end;

    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Firefly";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = u8 or "";
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel3.Size = UDim2.fromOffset(24, 24);
    local v130;

    if u8 == nil or v128 <= 0.01 then
        v130 = false;
    else
        v130 = not v127;
    end;

    ImageLabel3.Visible = v130;
    ImageLabel3.ZIndex = 9;
    ImageLabel3.Parent = Frame2;

    local function place(p131: number) -- Line: 611
        -- upvalues: ImageLabel2 (copy), ImageLabel3 (copy)
        ImageLabel2.Size = UDim2.new(p131, 0, 1, 0);
        ImageLabel2.Visible = p131 > 0.005;
        ImageLabel3.Position = UDim2.new(p131, 0, 0.5, 0);
    end;

    if u67 == "open" and (not GuiService.ReducedMotionEnabled and v128 > 0) then
        ImageLabel2.Size = UDim2.new(0, 0, 1, 0);
        ImageLabel2.Visible = false;
        ImageLabel3.Position = UDim2.new(0, 0, 0.5, 0);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        NumberValue.Changed:Connect(function(p132) -- Line: 620
            -- upvalues: ImageLabel2 (copy), ImageLabel3 (copy)
            if ImageLabel2.Parent then
                ImageLabel2.Size = UDim2.new(p132, 0, 1, 0);
                ImageLabel2.Visible = p132 > 0.005;
                ImageLabel3.Position = UDim2.new(p132, 0, 0.5, 0);
            end;
        end);
        local u133 = TweenService:Create(NumberValue, TweenInfo_new_ret5, {
            Value = v128
        });
        u133.Completed:Once(function() -- Line: 622
            -- upvalues: NumberValue (copy)
            NumberValue:Destroy();
        end);
        task.delay(0.12, function() -- Line: 623
            -- upvalues: u133 (copy)
            u133:Play();
        end);

        if not GuiService.ReducedMotionEnabled then
            GameConsole.ScaleTo(ImageLabel, 1, TweenInfo_new_ret4, 0.6);
        end;
    else
        ImageLabel2.Size = UDim2.new(v128, 0, 1, 0);
        ImageLabel2.Visible = v128 > 0.005;
        ImageLabel3.Position = UDim2.new(v128, 0, 0.5, 0);
    end;

    local v134 = v127 and "Max level" or string.format("%s / %s XP", commas(p104.xp), commas(p104.goal));
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "XP";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI or FONT;
    TextLabel2.Text = v134;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextSize = text2;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 7;
    TextLabel2.Parent = p103;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.Position = UDim2.fromOffset(v123, v125 + v124 + 3);
    TextLabel2.Size = UDim2.fromOffset(math_max_ret, text2 + 6);
    local v135 = p106 < 520;
    local v136;

    if v135 then
        v136 = p107 + 14;
    else
        v136 = v119 + math_round_ret + (p105.narrow and 4 or 10);
    end;

    if not v135 and p107 < v136 + text2 + 10 then
        return;
    end;

    local v137 = LevelRewardTable.Waiting(LocalPlayer);
    local v138 = p105.narrow and 112 or 150;
    local v139;

    if v135 then
        v139 = p106 - v138;
    else
        v139 = p106 - v113 - 12 - v138;
    end;

    if v137 > 0 then
        p106 = v139 - 6;
    end;

    if p105.narrow and (not v135 and v137 > 0) then
        TextLabel2.Size = UDim2.fromOffset(math.max(1, p106 - v123), text2 + 6);
    end;

    local v140 = v135 and 0 or v116;

    if not v127 and p104.level + 1 <= LevelRewardTable.LAST then
        local v141 = LevelRewardTable.Get(p104.level + 1);
        local v142 = "Next at Lv. " .. p104.level + 1 .. ":";
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "NextLead";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = v142;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextSize = text2 - 1;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 7;
        TextLabel3.Parent = p103;
        TextLabel3.Position = UDim2.fromOffset(v140, v136);
        TextLabel3.Size = UDim2.fromOffset(math.round(#TextLabel3.Text * (text2 - 1) * 0.5) + 4, text2 + 10);
        local v143 = v140 + (TextLabel3.Size.X.Offset + 4);
        local v144 = text2 + 8;
        local ImageLabel4 = Instance.new("ImageLabel");
        ImageLabel4.Name = "Gem";
        ImageLabel4.BackgroundTransparency = 1;
        ImageLabel4.Image = AssetImages.Get("cash_icon_overlay.png");
        ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel4.ScaleType = Enum.ScaleType.Fit;
        ImageLabel4.Position = UDim2.fromOffset(v143, v136 + 1);
        ImageLabel4.Size = UDim2.fromOffset(v144, v144);
        ImageLabel4.ZIndex = 8;
        ImageLabel4.Parent = p103;
        local v145 = v143 + (v144 + 3);
        local v146 = commas(v141.gems);
        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Gems";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI or FONT;
        TextLabel4.Text = v146;
        TextLabel4.TextColor3 = Color3_new_ret;
        TextLabel4.TextSize = text2;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 7;
        TextLabel4.Parent = p103;
        TextLabel4.Position = UDim2.fromOffset(v145, v136);
        TextLabel4.Size = UDim2.fromOffset(#TextLabel4.Text * text2 * 0.62 + 6, text2 + 10);
        local v147 = v145 + (TextLabel4.Size.X.Offset + 8);

        for i, v in ipairs(v141.items) do
            local v148 = v.count <= 1 and 0 or (#commas(v.count) + 1) * (text2 - 2) * 0.62 + 10;

            if (p105.narrow and 2 or 3) < i or p106 < v147 + v144 + 2 + v148 then
                break;
            end;

            itemIcon(p103, v.id, v144).Position = UDim2.fromOffset(v147, v136 + 1);
            v147 = v147 + (v144 + 2);

            if v.count > 1 then
                local v149 = "x" .. commas(v.count);
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Count" .. i;
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI or FONT;
                TextLabel5.Text = v149;
                TextLabel5.TextColor3 = Color3_new_ret;
                TextLabel5.TextSize = text2 - 2;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.ZIndex = 7;
                TextLabel5.Parent = p103;
                TextLabel5.Position = UDim2.fromOffset(v147, v136 + 1);
                TextLabel5.Size = UDim2.fromOffset(#TextLabel5.Text * (text2 - 2) * 0.62 + 6, text2 + 8);
                v147 = v147 + (TextLabel5.Size.X.Offset + 4);
            end;
        end;
    end;

    if v137 > 0 then
        local v150 = pushButton(p103, "Claim", v137 == 1 and "Claim reward" or "Claim " .. v137, InventoryChrome.ButtonColors.Primary, text2);
        v150.Position = UDim2.fromOffset(v139, v136 - 8);
        v150.Size = UDim2.fromOffset(v138, 44);
        v150.Activated:Connect(function() -- Line: 689
            -- upvalues: GameAudio (ref), u1 (ref), u53 (ref), script_Parent (ref), LocalPlayer (ref)
            GameAudio.Play("Click");
            u1.Close();
            local v151 = u53;

            if v151 then
                require((script_Parent:WaitForChild("LanternPanel"))).Get(v151, LocalPlayer).Open("rewards");
            end;
        end);
    end;
end;

local function card(p152: userdata, p153: string, p154: string, p155: number, p156: number, u157: number, u158: number) -- Line: 705
    -- upvalues: Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), FONT (copy), itemIcon (copy), sheetIcon (copy), u10 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p153;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p152;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame;
    Frame.Position = UDim2.fromOffset(p155, p156);
    Frame.ZIndex = 5;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT or FONT;
    TextLabel.Text = p154;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextSize = u158 + 1;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(14, 10);
    TextLabel.Size = UDim2.fromOffset(u157 - 28, u158 + 6);
    local u159 = u158 + 10 + 12;
    local math_max_ret = math.max(32, u158 + 16);

    local function add(p160: number?, p161: number?, p162: string, p163: string?, p164) -- Line: 714
        -- upvalues: itemIcon (ref), Frame (copy), sheetIcon (ref), u10 (ref), u159 (ref), math_max_ret (copy), u158 (copy), Color3_new_ret (ref), FONT_MEDIUM (ref), u157 (copy), Color3_fromRGB_ret (ref)
        local v165 = nil;

        if p161 then
            v165 = itemIcon(Frame, p161, 28);
        elseif p160 then
            v165 = sheetIcon(Frame, u10, p160, 32);
        end;

        if v165 then
            v165.Position = UDim2.fromOffset(12, u159 + math.round((math_max_ret - v165.Size.Y.Offset) / 2));
        end;

        local v166 = v165 and 54 or 14;
        local v167 = not p163 and 0 or math.clamp(#p163 * u158 * 0.6 + 10, 60, 150);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Line";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = p162;
        TextLabel2.TextColor3 = p164 or Color3_new_ret;
        TextLabel2.TextSize = u158;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.Position = UDim2.fromOffset(v166, u159);
        TextLabel2.Size = UDim2.fromOffset(u157 - v166 - 14 - v167, math_max_ret);

        if p163 then
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Right";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = p163;
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextSize = u158 - 1;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = Frame;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.Position = UDim2.fromOffset(u157 - 14 - v167, u159);
            TextLabel3.Size = UDim2.fromOffset(v167, math_max_ret);
        end;

        u159 = u159 + math_max_ret;
        Frame.Size = UDim2.fromOffset(u157, u159 + 10);
    end;

    Frame.Size = UDim2.fromOffset(u157, u159 + 10);

    return {
        frame = Frame,
        add = add,

        height = function() -- Line: 737, Name: height
            -- upvalues: Frame (copy)
            return Frame.Size.Y.Offset;
        end
    };
end;

local function launcher(p168: userdata, p169: string, p170: number, p171: string, p172: string, p173: number, p174: number, p175: number, p176: number, p177: number, p178: number?, u179: function) -- Line: 741
    -- upvalues: pushButton (copy), Secondary2 (copy), u4 (copy), sheetIcon (copy), u10 (copy), text (copy), Color3_new_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), track (copy), Color3_fromRGB_ret9 (copy), ACCENT (copy), GameAudio (copy)
    local v180 = pushButton(p168, p169, "", Secondary2, p177);
    v180.Position = UDim2.fromOffset(p173, p174);
    v180.Size = UDim2.fromOffset(p175, p176);
    local v181 = p176 - (u4 and 8 or 4);
    local v182 = sheetIcon(v180, u10, p170, 32);

    if v182 then
        v182.AnchorPoint = Vector2.new(0, 0.5);
        v182.Position = UDim2.new(0, 12, 0, (math.round(v181 / 2)));
    end;

    local v183 = v182 and 54 or 14;
    local v184 = text(v180, "Title", p171, Color3_new_ret, p177 + 1, false, FONT_SEMI);
    v184.Position = UDim2.fromOffset(v183, math.round(v181 / 2) - p177 - 6);
    v184.Size = UDim2.fromOffset(p175 - v183 - 10, p177 + 6);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Line";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = p172;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = p177 - 2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = v180;
    TextLabel.Position = UDim2.fromOffset(v183, math.round(v181 / 2) + 1);
    TextLabel.Size = UDim2.fromOffset(p175 - v183 - 10, p177 + 2);

    if p178 then
        local v185 = track(v180, "Bar", Color3_fromRGB_ret9);
        v185.Position = UDim2.fromOffset(v183, math.round(v181 / 2) + p177 + 4);
        v185.Size = UDim2.fromOffset(math.min(140, p175 - v183 - 14), 10);
        v185.ZIndex = 8;
        local Frame = Instance.new("Frame");
        Frame.Name = "Fill";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = v185;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = ACCENT;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 2);
        UICorner.Parent = Frame;
        Frame.Position = UDim2.fromOffset(2, 2);
        Frame.Size = UDim2.new(math.clamp(p178, 0, 1), math.clamp(p178, 0, 1) * -4, 1, -4);
        Frame.Visible = p178 > 0.005;
        Frame.ZIndex = 9;
    end;

    v180.Activated:Connect(function() -- Line: 770
        -- upvalues: GameAudio (ref), u179 (copy)
        GameAudio.Play("Click");
        u179();
    end);

    return v180;
end;

local function renderOverview(p186: userdata, p187: table, p188: table, p189: number) -- Line: 777
    -- upvalues: CosmeticStyles (copy), LocalPlayer (copy), u54 (ref), u1 (copy), u56 (ref), u67 (ref), u82 (ref), launcher (copy), PlayerPolicy (copy), SpecialPassConfig (copy), track (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret9 (copy), AssetImages (copy), text (copy), Color3_new_ret (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), FONT_SEMI (copy), Secondary3 (copy), InventoryChrome (copy), pushButton (copy), GameAudio (copy), FyreflyCoreConfig (copy), Color3_fromRGB_ret13 (copy), u11 (copy), Color3_fromRGB_ret14 (copy), Primary2 (copy), card (copy), commas (copy), script_Parent (copy)
    local text2 = p188.text;
    local v190 = 0;
    local v191 = p187.achievements[1] or 0;
    local v192 = p187.achievements[2] or 0;
    local Aura = CosmeticStyles.GetAura(CosmeticStyles.Of(LocalPlayer, "aura"));
    local v193 = Aura.id == "none" and "None equipped" or Aura.name;
    local v196 = {
        {
            name = "Achievements",
            icon = 3,
            title = "Achievements",
            line = string.format("%d of %d unlocked", v191, v192),
            frac = v192 <= 0 and 0 or v191 / v192,

            run = function() -- Line: 790, Name: run
                -- upvalues: u54 (ref), u1 (ref)
                local v194 = u54;

                if v194 then
                    v194("Achievements", nil, nil);
                end;

                u1.Close(true);
            end
        },
        {
            name = "Goals",
            icon = 4,
            title = "Goals & Quests",
            line = "Daily goals and quests",

            run = function() -- Line: 795, Name: run
                -- upvalues: u54 (ref), u1 (ref)
                local v195 = u54;

                if v195 then
                    v195("Goals", nil, nil);
                end;

                u1.Close(true);
            end
        },
        {
            name = "AuraCosmetics",
            icon = 6,
            title = "Aura Cosmetics",
            line = v193,

            run = function() -- Line: 800, Name: run
                -- upvalues: u56 (ref), u67 (ref), u82 (ref)
                u56 = "auras";
                u67 = "tab";
                u82();
            end
        }
    };

    if p187.pets then
        table.insert(v196, 3, {
            name = "Pets",
            icon = 5,
            title = "Pets",
            line = "Your Battle Pets and team",

            run = function() -- Line: 811, Name: run
                -- upvalues: u54 (ref), u1 (ref)
                local v197 = u54;

                if v197 then
                    v197("Pets", nil, nil);
                end;

                u1.Close(true);
            end
        });
    end;

    local v198 = #v196 == 4 and p189 < 760 and 2 or #v196;
    local math_floor_ret = math.floor((p189 - (v198 - 1) * 8) / v198);
    local v199 = p188.narrow and 64 or 74;

    for i, v in ipairs(v196) do
        launcher(p186, v.name, v.icon, v.title, v.line, (i - 1) % v198 * (math_floor_ret + 8), v190 + (i - 1) // v198 * (v199 + 8), math_floor_ret, v199, text2, v.frac, v.run);
    end;

    local v200 = v190 + (math.ceil(#v196 / v198) * (v199 + 8) + 4);

    if not PlayerPolicy.IsPaidRandomRestricted(LocalPlayer) then
        local ServerTimeNow = workspace:GetServerTimeNow();
        local math_floor_ret2 = math.floor(ServerTimeNow);
        local v201 = SpecialPassConfig.Today(math_floor_ret2);
        local v202 = SpecialPassConfig.Parse(LocalPlayer:GetAttribute(SpecialPassConfig.ATTRIBUTE));
        local specialPass = p187.specialPass;
        local v203;

        if specialPass and typeof(specialPass.daysLeft) == "number" then
            local math_floor_ret3 = math.floor(specialPass.daysLeft);
            v203 = math.max(0, math_floor_ret3);
        else
            v203 = SpecialPassConfig.DaysLeft(v202, v201);
        end;

        local v204;

        if specialPass and typeof(specialPass.active) == "boolean" then
            v204 = specialPass.active;
        else
            v204 = v203 > 0;
        end;

        local v205;

        if specialPass and typeof(specialPass.canClaim) == "boolean" then
            v205 = specialPass.canClaim;
        else
            v205 = SpecialPassConfig.CanClaimToday(v202, v201);
        end;

        local v206;

        if specialPass and (typeof(specialPass.nextResetAt) == "number" and specialPass.nextResetAt > 0) then
            v206 = math.floor(specialPass.nextResetAt);
        else
            v206 = SpecialPassConfig.NextResetAt(math_floor_ret2);
        end;

        local v207;

        if specialPass and typeof(specialPass.dailyLunarium) == "number" then
            v207 = math.floor(specialPass.dailyLunarium);
        else
            v207 = SpecialPassConfig.DAILY_LUNARIUM;
        end;

        local v208;

        if specialPass and typeof(specialPass.maxDays) == "number" then
            v208 = math.floor(specialPass.maxDays);
        else
            v208 = SpecialPassConfig.MAX_DAYS;
        end;

        local v209;

        if specialPass and typeof(specialPass.price) == "number" then
            v209 = math.floor(specialPass.price);
        else
            v209 = SpecialPassConfig.ROBUX_PRICE;
        end;

        local v210 = p189 < 430;
        local v211 = v210 and 134 or (p188.narrow and 82 or 88);
        local v212 = track(p186, "SpecialPassCard", Color3_fromRGB_ret6);
        v212.Position = UDim2.fromOffset(0, v200);
        v212.Size = UDim2.fromOffset(p189, v211);
        v212.ZIndex = 5;
        local v213;

        if v204 then
            v213 = Color3_fromRGB_ret12;
        else
            v213 = Color3_fromRGB_ret2;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "Accent";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = v212;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = v213;
        Frame.Position = UDim2.fromOffset(3, 4);
        Frame.Size = UDim2.new(0, 3, 1, -8);
        Frame.ZIndex = 6;
        local v214 = v210 and 48 or 52;
        local v215 = track(v212, "PassBadge", Color3_fromRGB_ret9);
        v215.Position = UDim2.fromOffset(12, v210 and 12 or math.round((v211 - v214) / 2));
        v215.Size = UDim2.fromOffset(v214, v214);
        v215.ZIndex = 6;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "PassIcon";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v214 - 6, v214 - 6);
        ImageLabel.Image = AssetImages.Get(SpecialPassConfig.ICON_IMAGE);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.ZIndex = 8;
        ImageLabel.Parent = v215;
        local v216;

        if v210 then
            v216 = p189 - 24;
        else
            v216 = p188.narrow and 116 or 132;
        end;

        local v217 = v214 + 12 + 10;
        local v218;

        if v210 then
            v218 = math.max(100, p189 - v217 - 12);
        else
            v218 = math.max(110, p189 - v217 - v216 - 22);
        end;

        local v219 = text(v212, "Title", SpecialPassConfig.TITLE, Color3_new_ret, text2 + 1, false, FONT, false);
        v219.Position = UDim2.fromOffset(v217, 9);
        v219.Size = UDim2.fromOffset(v218, text2 + 6);
        v219.ZIndex = 7;
        local math_max_ret = math.max(0, v206 - math_floor_ret2);
        local string_format_ret = string.format("%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60);
        local v220 = v203 == 1 and "day" or "days";
        local v221, v222;

        if v204 then
            v221 = string.format("%d %s remaining | %s (Resets in %s)", v203, v220, v205 and "Auto-claiming daily supply" or "Already claimed today", string_format_ret);
            v222 = Color3_fromRGB_ret12;
        else
            v221 = string.format("Not active | 300 instant + %d/day x 30 (%d R$)", v207, v209);
            v222 = Color3_fromRGB_ret;
        end;

        local math_max_ret2 = math.max(11, text2 - 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Status";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = v221;
        TextLabel.TextColor3 = v222;
        TextLabel.TextSize = math_max_ret2;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = v212;
        TextLabel.Position = UDim2.fromOffset(v217, text2 + 9 + 6);
        TextLabel.Size = UDim2.fromOffset(v218, text2 + 2);
        TextLabel.ZIndex = 7;
        local v223 = text2 + 9 + 6 + text2 + 5;
        local math_floor_ret3 = math.floor(v218 * 0.36);
        local math_clamp_ret = math.clamp(math_floor_ret3, 68, 120);
        local v224;

        if SpecialPassConfig.DAYS_PER_BUY < v203 then
            v224 = v208;
        else
            v224 = SpecialPassConfig.DAYS_PER_BUY;
        end;

        local v225;

        if v204 then
            local v226 = v203 / math.max(1, v224);
            v225 = math.clamp(v226, 0, 1);
        else
            v225 = 0;
        end;

        local v227 = track(v212, "DurationBar", Color3_fromRGB_ret9);
        v227.Position = UDim2.fromOffset(v217, v223);
        v227.Size = UDim2.fromOffset(math_clamp_ret, 10);
        v227.ZIndex = 7;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Fill";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = v227;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret12;
        Frame2.Position = UDim2.fromOffset(2, 2);
        Frame2.Size = UDim2.new(v225, math.round(v225 * -4), 1, -4);
        Frame2.Visible = v225 > 0.005;
        Frame2.ZIndex = 8;
        local v228;

        if v204 then
            if SpecialPassConfig.DAYS_PER_BUY < v203 then
                v228 = string.format("Stacked %d / %d days", v203, v208);
            else
                v228 = string.format("%d / %d days (+%d/day)", v203, SpecialPassConfig.DAYS_PER_BUY, v207);
            end;
        else
            v228 = "3,000 Lunarium / 30 days";
        end;

        local v229;

        if v204 then
            v229 = Color3_fromRGB_ret3;
        else
            v229 = Color3_fromRGB_ret;
        end;

        local math_max_ret3 = math.max(11, text2 - 2);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Note";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = v228;
        TextLabel2.TextColor3 = v229;
        TextLabel2.TextSize = math_max_ret3;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = v212;
        TextLabel2.Position = UDim2.fromOffset(v217 + math_clamp_ret + 8, v223 - 3);
        TextLabel2.Size = UDim2.fromOffset(math.max(40, v218 - math_clamp_ret - 8), text2 + 2);
        TextLabel2.ZIndex = 7;
        local v230;

        if v204 then
            v230 = Secondary3;
        else
            v230 = InventoryChrome.ButtonColors.Primary;
        end;

        local v231 = pushButton(v212, "SpecialPassAction", v204 and "View Pass" or "Get Pass", v230, text2);
        v231.ZIndex = 8;

        if v210 then
            v231.Position = UDim2.fromOffset(12, v211 - 52);
            v231.Size = UDim2.fromOffset(v216, 44);
        else
            v231.AnchorPoint = Vector2.new(1, 0.5);
            v231.Position = UDim2.new(1, -12, 0.5, 0);
            v231.Size = UDim2.fromOffset(v216, 44);
        end;

        v231.Activated:Connect(function() -- Line: 951
            -- upvalues: GameAudio (ref), u54 (ref), u1 (ref)
            GameAudio.Play("Click");
            local v232 = u54;

            if v232 then
                v232("SpecialPass", nil, nil);
            end;

            u1.Close(true);
        end);
        v200 = v200 + (v211 + 10);
    end;

    local fyrefly = p187.fyrefly;

    if fyrefly and fyrefly.owned == true then
        local v233 = p189 < 430;
        local v234 = v233 and 134 or (p188.narrow and 82 or 88);
        local v235 = track(p186, "FyreflyCoreCard", Color3_fromRGB_ret6);
        v235.Position = UDim2.fromOffset(0, v200);
        v235.Size = UDim2.fromOffset(p189, v234);
        v235.ZIndex = 5;
        local v236 = FyreflyCoreConfig.TierFor(fyrefly.resonance);
        local resonance = v236.resonance;
        local maxBattery = fyrefly.maxBattery;

        if typeof(maxBattery) ~= "number" or (not math.isfinite(maxBattery) or maxBattery <= 0) then
            maxBattery = v236.maxBattery;
        end;

        local unlimited = fyrefly.unlimited;

        if typeof(unlimited) ~= "boolean" then
            unlimited = v236.unlimited;
        end;

        local sovereign = fyrefly.sovereign;

        if typeof(sovereign) ~= "boolean" then
            sovereign = v236.sovereign;
        end;

        local placesPerTick = fyrefly.placesPerTick;
        local v237;

        if typeof(placesPerTick) == "number" and (math.isfinite(placesPerTick) and placesPerTick >= 1) then
            v237 = math.floor(placesPerTick);
        else
            v237 = v236.placesPerTick;
        end;

        local math_floor_ret2 = math.floor(fyrefly.minResonance or 0);
        local math_max_ret = math.max(0, math_floor_ret2);
        local v238 = fyrefly.autoUnlocked ~= false;
        local v239 = fyrefly.autoOn and "ON" or "OFF";
        local math_floor_ret3 = math.floor(fyrefly.markCount or 0);
        local math_max_ret2 = math.max(0, math_floor_ret3);
        local maxMarks = fyrefly.maxMarks;
        local v240;

        if typeof(maxMarks) == "number" and (math.isfinite(maxMarks) and maxMarks > 0) then
            v240 = math.floor(maxMarks);
        else
            v240 = v236.maxMarks;
        end;

        local v241;

        if v238 then
            if sovereign then
                v241 = Color3_fromRGB_ret3;
            elseif fyrefly.autoOn then
                v241 = Color3_fromRGB_ret12;
            else
                v241 = Color3_fromRGB_ret;
            end;
        else
            v241 = Color3_fromRGB_ret13;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "Accent";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = v235;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = v241;
        Frame.Position = UDim2.fromOffset(3, 4);
        Frame.Size = UDim2.new(0, 3, 1, -8);
        Frame.ZIndex = 6;
        local v242 = v233 and 48 or 52;
        local v243 = track(v235, "FyreflyBadge", Color3_fromRGB_ret9);
        v243.Position = UDim2.fromOffset(12, v233 and 12 or math.round((v234 - v242) / 2));
        v243.Size = UDim2.fromOffset(v242, v242);
        v243.ZIndex = 6;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "FyreflySprite";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(v242 - 6, v242 - 6);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = 8;

        if u11 then
            ImageLabel.Image = u11;
            ImageLabel.ImageRectOffset = Vector2.new(0, 64);
            ImageLabel.ImageRectSize = Vector2.new(64, 64);
        else
            ImageLabel.Image = AssetImages.Get("sam_icon.png");
        end;

        ImageLabel.Parent = v243;
        local v244 = FyreflyCoreConfig.ClampBattery(fyrefly.battery, maxBattery);
        local v245;

        if unlimited then
            v245 = 1;
        else
            local v246 = v244 / math.max(1, maxBattery);
            v245 = math.clamp(v246, 0, 1);
        end;

        local v247;

        if unlimited then
            if sovereign then
                v247 = Color3_fromRGB_ret3;
            else
                v247 = Color3_fromRGB_ret12;
            end;
        elseif v244 <= 0 then
            v247 = Color3_fromRGB_ret14;
        elseif v245 < 0.25 then
            v247 = Color3_fromRGB_ret13;
        else
            v247 = Color3_fromRGB_ret12;
        end;

        local v248;

        if v233 then
            v248 = p189 - 24;
        else
            v248 = p188.narrow and 108 or 126;
        end;

        local v249 = v242 + 12 + 10;
        local v250;

        if v233 then
            v250 = math.max(100, p189 - v249 - 12);
        else
            v250 = math.max(110, p189 - v249 - v248 - 22);
        end;

        local v251 = text(v235, "Title", "Fyrefly Type-IV Core", Color3_new_ret, text2 + 1, false, FONT, false);
        v251.Position = UDim2.fromOffset(v249, 9);
        v251.Size = UDim2.fromOffset(v250, text2 + 6);
        v251.ZIndex = 7;
        local v252;

        if v238 then
            if unlimited then
                if sovereign then
                    v252 = string.format("Sovereign R6: UNLIMITED (%dx Beams) | Auto-Place: %s (%d/%d)", v237, v239, math_max_ret2, v240);
                else
                    v252 = string.format("Perpetual R%d: UNLIMITED | Auto-Place: %s (%d/%d)", resonance, v239, math_max_ret2, v240);
                end;
            else
                v252 = string.format("Energy: %d/%d (R%d) | Auto-Place: %s (%d/%d)", math.floor(v244 + 0.5), math.floor(maxBattery), resonance, v239, math_max_ret2, v240);
            end;
        else
            v252 = string.format("Auto-Place Locked: Requires R%d (currently R%d)", math_max_ret, resonance);
        end;

        local v253;

        if v238 then
            if fyrefly.autoOn then
                if sovereign then
                    v253 = Color3_fromRGB_ret3;
                else
                    v253 = Color3_fromRGB_ret12;
                end;
            else
                v253 = Color3_fromRGB_ret;
            end;
        else
            v253 = Color3_fromRGB_ret13;
        end;

        local math_max_ret3 = math.max(11, text2 - 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Status";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = v252;
        TextLabel.TextColor3 = v253;
        TextLabel.TextSize = math_max_ret3;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = v235;
        TextLabel.Position = UDim2.fromOffset(v249, text2 + 9 + 6);
        TextLabel.Size = UDim2.fromOffset(v250, text2 + 2);
        TextLabel.ZIndex = 7;
        local v254 = text2 + 9 + 6 + text2 + 5;
        local math_floor_ret4 = math.floor(v250 * 0.36);
        local math_clamp_ret = math.clamp(math_floor_ret4, 68, 120);
        local v255 = track(v235, "BatteryBar", Color3_fromRGB_ret9);
        v255.Position = UDim2.fromOffset(v249, v254);
        v255.Size = UDim2.fromOffset(math_clamp_ret, 10);
        v255.ZIndex = 7;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Fill";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = v255;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = v247;
        Frame2.Position = UDim2.fromOffset(2, 2);
        Frame2.Size = UDim2.new(v245, math.round(v245 * -4), 1, -4);
        Frame2.Visible = v245 > 0.005;
        Frame2.ZIndex = 8;
        local math_max_ret4 = math.max(11, text2 - 2);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Perk";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = sovereign and "R6 7x7 Strike (6s)" or "10-Tile Robot Punch";
        TextLabel2.TextColor3 = Color3_fromRGB_ret3;
        TextLabel2.TextSize = math_max_ret4;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = v235;
        TextLabel2.Position = UDim2.fromOffset(v249 + math_clamp_ret + 8, v254 - 3);
        TextLabel2.Size = UDim2.fromOffset(math.max(40, v250 - math_clamp_ret - 8), text2 + 2);
        TextLabel2.ZIndex = 7;
        local v256 = pushButton(v235, "OpenCore", "Open Core", Primary2, text2);
        v256.ZIndex = 8;

        if v233 then
            v256.Position = UDim2.fromOffset(12, v234 - 52);
            v256.Size = UDim2.fromOffset(v248, 44);
        else
            v256.AnchorPoint = Vector2.new(1, 0.5);
            v256.Position = UDim2.new(1, -12, 0.5, 0);
            v256.Size = UDim2.fromOffset(v248, 44);
        end;

        v256.Activated:Connect(function() -- Line: 1092
            -- upvalues: GameAudio (ref), u54 (ref), u1 (ref)
            GameAudio.Play("Click");
            local v257 = u54;

            if v257 then
                v257("Fyrefly", nil, nil);
            end;

            u1.Close(true);
        end);
        v200 = v200 + (v234 + 10);
    end;

    local v258 = p189 >= 560;
    local v259;

    if v258 then
        v259 = math.floor((p189 - 10) / 2);
    else
        v259 = p189;
    end;

    local v260 = card(p186, "RightNow", "Right now", 0, v200, v259, text2);
    v260.add(1, nil, p187.world, string.format("(%d, %d)", p187.x, p187.y));
    v260.add(12, nil, p187.visitors == 1 and "Just you in this world" or commas(p187.visitors) .. " players in this world");
    v260.add(11, nil, string.format("Standing on the note \"%s\"", p187.note));
    v260.add(10, nil, commas(p187.slotsUsed) .. " backpack slots used");
    local v261;

    if v258 then
        v261 = v200;
    else
        v261 = v200 + v260.height() + 10;
    end;

    local v262 = card(p186, "Effects", "Active effects", not v258 and 0 or v259 + 10, v261, v259, text2);

    if #p187.effects == 0 then
        v262.add(6, nil, "No effects right now", nil, Color3_fromRGB_ret);
    end;

    for _, v in ipairs(p187.effects) do
        local v263;

        if v.icon > 0 then
            v263 = v.icon;
        else
            v263 = nil;
        end;

        v262.add(nil, v263, v.name, v.left);
    end;

    local v264;

    if v258 then
        local v265 = v260.height();
        v264 = v200 + math.max(v265, v262.height()) + 10;
    else
        v264 = v200 + v260.height() + 10 + v262.height() + 10;
    end;

    local v266 = card(p186, "Time", "Your time", 0, v264, p189, text2);

    if p187.loaded then
        local add = v266.add;
        local seconds = p187.seconds;
        local v267;

        if seconds < 3600 then
            local math_floor_ret2 = math.floor(seconds / 60);
            local math_max_ret = math.max(1, math_floor_ret2);
            v267 = math_max_ret .. (math_max_ret == 1 and " minute" or " minutes");
        elseif seconds < 360000 then
            v267 = string.format("%.1f hours", seconds / 3600);
        else
            v267 = commas(seconds / 3600) .. " hours";
        end;

        add(8, nil, "Played for " .. v267);
        local days = p187.days;
        v266.add(9, nil, "Joined FireflyTopia " .. (days <= 0 and "today" or (days == 1 and "yesterday" or commas(days) .. " days ago")));
        local v268 = require(script_Parent.TradeLicense).Missing(LocalPlayer);

        if v268 then
            v266.add(14, nil, "Trade License locked: valuables can\'t be given yet", nil, Color3_fromRGB_ret3);
            v266.add(nil, nil, "Unlocks after " .. v268, nil, Color3_fromRGB_ret);

            if require(script_Parent.TradeLicense).Suspected(LocalPlayer) then
                v266.add(nil, nil, "Flagged as a possible alt, so no shortcuts apply", nil, Color3_fromRGB_ret);
            else
                v266.add(nil, nil, "Or right away with any Robux purchase or Premium", nil, Color3_fromRGB_ret);
            end;
        else
            v266.add(14, nil, "Trade License unlocked");
        end;
    else
        v266.add(8, nil, "Your account history is loading.", nil, Color3_fromRGB_ret);
    end;

    return v264 + v266.height();
end;

local function renderWorlds(p269: userdata, p270: table, p271: table, p272: number) -- Line: 1141
    -- upvalues: card (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), sheetIcon (copy), u10 (copy), Color3_new_ret (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret3 (copy), FONT_MEDIUM (copy), pushButton (copy), Disabled (copy), InventoryChrome (copy), GameAudio (copy), u54 (ref), u1 (copy)
    local text2 = p271.text;

    if #p270.owned == 0 then
        local v273 = card(p269, "Empty", p270.loaded and "No worlds yet" or "Loading your worlds", 0, 0, p272, text2);
        v273.add(1, nil, p270.loaded and "Put a World Lock in a world to make it yours. It shows up here, one tap away." or "Your worlds will show here in a moment.", nil, Color3_fromRGB_ret);

        return v273.height();
    end;

    local v274 = p272 >= 700 and 3 or (p272 >= 420 and 2 or 1);
    local math_floor_ret = math.floor((p272 - (v274 - 1) * 8) / v274);
    local v275 = p271.narrow and 64 or 72;

    for i, v in ipairs(p270.owned) do
        local Frame = Instance.new("Frame");
        Frame.Name = "World_" .. v;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p269;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret6;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        Frame.Position = UDim2.fromOffset((i - 1) % v274 * (math_floor_ret + 8), (i - 1) // v274 * (v275 + 8));
        Frame.Size = UDim2.fromOffset(math_floor_ret, v275);
        Frame.ZIndex = 5;
        local v276 = v == p270.home;
        local u277 = v == p270.world;
        local v278 = sheetIcon(Frame, u10, v276 and 7 or 1, 32);

        if v278 then
            v278.AnchorPoint = Vector2.new(0, 0.5);
            v278.Position = UDim2.new(0, 10, 0.5, 0);
        end;

        local v279 = p271.narrow and 74 or 88;
        local v280 = v278 and 50 or 12;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Name";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = v;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = text2 + 1;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(v280, math.round(v275 / 2) - text2 - 5);
        TextLabel.Size = UDim2.fromOffset(math_floor_ret - v280 - v279 - 18, text2 + 6);
        local v281;

        if v276 then
            v281 = Color3_fromRGB_ret3;
        else
            v281 = Color3_fromRGB_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Note";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = u277 and "You\'re here" or (v276 and "Home world" or "Owned");
        TextLabel2.TextColor3 = v281;
        TextLabel2.TextSize = text2 - 2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.Position = UDim2.fromOffset(v280, math.round(v275 / 2) + 2);
        TextLabel2.Size = UDim2.fromOffset(math_floor_ret - v280 - v279 - 18, text2 + 2);
        local v282;

        if u277 then
            v282 = Disabled;
        else
            v282 = InventoryChrome.ButtonColors.Primary;
        end;

        local v283 = pushButton(Frame, "Warp", u277 and "Here" or "Warp", v282, text2);
        v283.AnchorPoint = Vector2.new(1, 0.5);
        v283.Position = UDim2.new(1, -8, 0.5, 2);
        v283.Size = UDim2.fromOffset(v279, 44);
        v283.Activated:Connect(function() -- Line: 1178
            -- upvalues: u277 (copy), GameAudio (ref), v (copy), u54 (ref), u1 (ref)
            if u277 then
                return;
            end;

            GameAudio.Play("Click");
            local v284 = v;
            local v285 = u54;

            if v285 then
                v285("Warp", v284, nil);
            end;

            u1.Close(true);
        end);
    end;

    return math.ceil(#p270.owned / v274) * (v275 + 8) - 8;
end;

local function renderTitles(p286: userdata, u287: table, p288: table, p289: number) -- Line: 1189
    -- upvalues: Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret6 (copy), AdventureTitle (copy), VoidTerminalTitle (copy), AssetImages (copy), FireflyTitle (copy), RiftRankConfig (copy), itemIcon (copy), Players (copy), BonfireTitle (copy), RiftTitle (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), FONT (copy), FONT_SEMI (copy), sheetIcon (copy), u10 (copy), track (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), skin (copy), Color3_fromRGB_ret10 (copy), GameAudio (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret2 (copy), u5 (copy), u54 (ref)
    local text2 = p288.text;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Intro";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = "Titles you\'ve earned show on your name. Switch them on or off here.";
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = text2 - 1;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = p286;
    TextLabel.TextWrapped = true;
    TextLabel.TextTruncate = Enum.TextTruncate.None;
    TextLabel.Size = UDim2.fromOffset(p289, text2 * 2 + 6);
    local v290 = TextLabel.Size.Y.Offset + 6;
    local table_clone_ret = table.clone(u287.titles);
    table.sort(table_clone_ret, function(p291, p292) -- Line: 1197
        -- upvalues: u287 (copy)
        if p291.earned == p292.earned then
            return table.find(u287.titles, p291) < table.find(u287.titles, p292);
        end;

        return p291.earned;
    end);
    local v293 = p288.narrow and 60 or 66;

    for _, v in ipairs(table_clone_ret) do
        local v294 = "Title_" .. v.key;
        local Frame = Instance.new("Frame");
        Frame.Name = v294;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p286;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret6;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        Frame.Position = UDim2.fromOffset(0, v290);
        Frame.Size = UDim2.fromOffset(p289, v293);
        Frame.ZIndex = 5;
        local v295 = v.key == "firefly";
        local v296 = v.key == "voidTerminal";
        local v297 = (v.key == "wolf1" or (v.key == "wolf2" or (v.key == "wolf3" or v.key == "oldTimer"))) and true or v.key == "badTime";
        local v298 = tonumber(v.key:match("^bonfire(%d)$"));
        local v299 = tonumber(v.key:match("^rift(%d)$"));
        local v300 = v.earned and 132 or 0;
        local v301;

        if v298 or v299 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "RankTitlePrev";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = Frame;
            local v302 = not v.earned and 32 or v300;
            Frame2.Position = UDim2.fromOffset(4, 0);
            Frame2.Size = UDim2.fromOffset(math.max(1, p289 - v302 - 20), 40);
            Frame2.ZIndex = 7;
            v301 = AdventureTitle.Preview(Frame2, v.key, v.name, true, v.earned);

            if not v301 then
                Frame2:Destroy();
            end;
        else
            v301 = false;
        end;

        local u303;

        if v296 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Icon";
            Frame2.BackgroundColor3 = Color3.fromRGB(22, 8, 40);
            Frame2.Position = UDim2.fromOffset(10, (math.round((v293 - 36) / 2)));
            Frame2.Size = UDim2.fromOffset(36, 36);
            Frame2.ZIndex = 7;
            Frame2.Parent = Frame;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 6);
            UICorner2.Parent = Frame2;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3.fromRGB(190, 120, 255);
            UIStroke.Thickness = 1;
            UIStroke.Parent = Frame2;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.Size = UDim2.fromScale(1, 1);
            TextLabel2.FontFace = VoidTerminalTitle.FONT;
            TextLabel2.TextSize = 16;
            TextLabel2.Text = ">_";
            TextLabel2.TextColor3 = Color3.new(1, 1, 1);
            TextLabel2.ZIndex = 8;
            TextLabel2.Parent = Frame2;
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Color = ColorSequence.new(VoidTerminalTitle.COLORS[1], VoidTerminalTitle.COLORS[2]);
            UIGradient.Parent = TextLabel2;
            u303 = v;
        elseif v295 then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Icon";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Position = UDim2.fromOffset(10, (math.round((v293 - 36) / 2)));
            ImageLabel.Size = UDim2.fromOffset(36, 36);
            ImageLabel.Image = AssetImages.Get(FireflyTitle.HENSHIN_SHEET);
            ImageLabel.ImageRectOffset = Vector2.new(48, 0);
            ImageLabel.ImageRectSize = Vector2.new(48, 48);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = Frame;
            u303 = v;
        elseif v297 then
            AdventureTitle.Icon(Frame, v.key, v.earned, v293);
            u303 = v;
        elseif v298 and not v301 then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Icon";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Position = UDim2.fromOffset(10, (math.round((v293 - 36) / 2)));
            ImageLabel.Size = UDim2.fromOffset(36, 36);
            ImageLabel.Image = AssetImages.Get("bonfire_title_badges.png");
            ImageLabel.ImageRectOffset = Vector2.new((v298 - 1) * 48, 0);
            ImageLabel.ImageRectSize = Vector2.new(48, 48);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
            ImageLabel.ImageTransparency = v.earned and 0 or 0.55;
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = Frame;
            u303 = v;
        elseif v299 and not v301 then
            local v304 = RiftRankConfig.RankTitle(v299);
            local v305, v306 = RiftRankConfig.BadgeRect(not v304 and 2 or v304.emblem);
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Icon";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Position = UDim2.fromOffset(10, (math.round((v293 - 36) / 2)));
            ImageLabel.Size = UDim2.fromOffset(36, 36);
            ImageLabel.Image = AssetImages.Get(RiftRankConfig.RANK_BADGES_SHEET);
            ImageLabel.ImageRectOffset = v305;
            ImageLabel.ImageRectSize = v306;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ImageTransparency = v.earned and 0 or 0.55;
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = Frame;
            u303 = v;
        elseif v301 then
            u303 = v;
        else
            local v307 = itemIcon(Frame, v.icon, 32);
            v307.Position = UDim2.fromOffset(12, (math.round((v293 - 32) / 2)));

            if v.earned then
                u303 = v;
            else
                u303 = v;

                for _, descendant in ipairs(v307:GetDescendants()) do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 0.55;
                    end;
                end;
            end;
        end;

        if v296 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "VoidTitlePrev";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = Frame;
            Frame2.Position = UDim2.fromOffset(60, 4);
            Frame2.Size = UDim2.fromOffset(math.max(150, p289 - 56 - v300 - 24), 32);
            Frame2.ZIndex = 7;
            local Attribute = Players.LocalPlayer:GetAttribute("TopianName");

            if typeof(Attribute) ~= "string" or Attribute == "" then
                Attribute = Players.LocalPlayer.Name;
            end;

            VoidTerminalTitle.AttachPreview(Frame2, Attribute, math.max(13, text2 + 1), 7);
        elseif v295 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "FireflyTitlePrev";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = Frame;
            Frame2.Position = UDim2.fromOffset(56, 4);
            Frame2.Size = UDim2.fromOffset(math.max(150, p289 - 56 - v300 - 20), 32);
            Frame2.ZIndex = 7;
            local Attribute = Players.LocalPlayer:GetAttribute("TopianName");

            if typeof(Attribute) ~= "string" or Attribute == "" then
                Attribute = Players.LocalPlayer.Name;
            end;

            FireflyTitle.AttachPreview(Frame2, "@" .. Attribute, math.max(13, text2), 7, true, false);
        elseif v298 and not v301 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "BonfireTitlePrev";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = Frame;
            Frame2.Position = UDim2.fromOffset(56, 6);
            Frame2.Size = UDim2.fromOffset(math.max(140, p289 - 56 - v300 - 24), 30);
            Frame2.ZIndex = 7;
            BonfireTitle.AttachPreview(Frame2, v298, u303.name, math.max(13, text2), false, true);
        elseif v299 and not v301 then
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "RiftTitlePrev";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.Parent = Frame;
            Frame2.Position = UDim2.fromOffset(56, 6);
            Frame2.Size = UDim2.fromOffset(math.max(140, p289 - 56 - v300 - 24), 30);
            Frame2.ZIndex = 7;
            RiftTitle.AttachPreview(Frame2, v299, u303.name, math.max(13, text2), 7, true, false);
        elseif not v301 then
            local v308;

            if u303.worn then
                v308 = Color3_fromRGB_ret3;
            elseif u303.earned then
                v308 = Color3_new_ret;
            else
                v308 = Color3_fromRGB_ret2;
            end;

            local v309;

            if v297 then
                v309 = FONT;
            else
                v309 = FONT_SEMI;
            end;

            local v310 = "\'" .. u303.name .. "\'";
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Name";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = v309 or FONT;
            TextLabel2.Text = v310;
            TextLabel2.TextColor3 = v308;
            TextLabel2.TextSize = text2 + 1;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame;

            if u303.key == "guildTag" then
                TextLabel2.Text = u303.name;
            end;

            TextLabel2.Position = UDim2.fromOffset(56, not u303.earned and 8 or math.round(v293 / 2) - text2 - 5);
            TextLabel2.Size = UDim2.fromOffset(p289 - 56 - v300 - 16, text2 + 6);
        end;

        local v311;

        if v295 or v296 then
            v311 = u303.name .. (u303.worn and " · On your name now" or " · Off");
        elseif u303.earned then
            v311 = u303.worn and "On your name now" or "Earned, not shown";
        else
            v311 = u303.hint or "Locked";
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "State";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = v311;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextSize = text2 - 2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.TextWrapped = not u303.earned;
        local v312;

        if u303.earned then
            v312 = Enum.TextTruncate.AtEnd;
        else
            v312 = Enum.TextTruncate.None;
        end;

        TextLabel2.TextTruncate = v312;
        local v313 = v295 or (v296 or (v298 ~= nil and true or v299 ~= nil));
        local UDim2_fromOffset = UDim2.fromOffset;
        local v314;

        if v313 then
            v314 = 36;
        elseif u303.earned then
            v314 = math.round(v293 / 2) + 2;
        else
            v314 = text2 + 16;
        end;

        TextLabel2.Position = UDim2_fromOffset(56, v314);
        local v315;

        if v313 then
            v315 = v293 - 40;
        else
            v315 = v293 - (text2 + 20);
        end;

        TextLabel2.Size = UDim2.fromOffset(p289 - 56 - v300 - 40, v315);

        if u303.earned then
            local ImageButton = Instance.new("ImageButton");
            ImageButton.Name = "Switch";
            ImageButton.BackgroundTransparency = 1;
            ImageButton.Image = "";
            ImageButton.AutoButtonColor = false;
            ImageButton.Selectable = true;
            ImageButton.AnchorPoint = Vector2.new(1, 0.5);
            ImageButton.Position = UDim2.new(1, -12, 0.5, 0);
            ImageButton.Size = UDim2.fromOffset(v300, 44);
            ImageButton.ZIndex = 8;
            ImageButton.Parent = Frame;
            local v316 = u303.worn and "On" or "Off";
            local v317;

            if u303.worn then
                v317 = Color3_new_ret;
            else
                v317 = Color3_fromRGB_ret;
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "State";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI or FONT;
            TextLabel3.Text = v316;
            TextLabel3.TextColor3 = v317;
            TextLabel3.TextSize = text2;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 7;
            TextLabel3.Parent = ImageButton;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.AnchorPoint = Vector2.new(0, 0.5);
            TextLabel3.Position = UDim2.new(0, 0, 0.5, 0);
            TextLabel3.Size = UDim2.new(1, -80, 0, text2 + 6);
            local v318;

            if u303.worn then
                v318 = Color3_fromRGB_ret7;
            else
                v318 = Color3_fromRGB_ret8;
            end;

            local u319 = track(ImageButton, "Track", v318);
            u319.AnchorPoint = Vector2.new(1, 0.5);
            u319.Position = UDim2.new(1, 0, 0.5, 0);
            u319.Size = UDim2.fromOffset(68, 32);
            u319.ZIndex = 8;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Knob";
            ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
            ImageLabel.Size = UDim2.fromOffset(30, 34);
            local v320;

            if u303.worn then
                v320 = UDim2.new(1, -31, 0.5, -1);
            else
                v320 = UDim2.new(0, 1, 0.5, -1);
            end;

            ImageLabel.Position = v320;
            ImageLabel.ZIndex = 9;
            skin(ImageLabel, Color3_fromRGB_ret10);
            ImageLabel.Parent = u319;
            ImageButton.Activated:Connect(function() -- Line: 1392
                -- upvalues: GameAudio (ref), u303 (copy), GuiService (ref), TweenService (ref), ImageLabel (copy), TweenInfo_new_ret3 (ref), u319 (copy), TweenInfo_new_ret2 (ref), u5 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret8 (ref), TextLabel3 (copy), u54 (ref)
                GameAudio.Play("Click");
                local v321 = not u303.worn;

                if not GuiService.ReducedMotionEnabled then
                    local v322 = {};
                    local v323;

                    if v321 then
                        v323 = UDim2.new(1, -31, 0.5, -1);
                    else
                        v323 = UDim2.new(0, 1, 0.5, -1);
                    end;

                    v322.Position = v323;
                    TweenService:Create(ImageLabel, TweenInfo_new_ret3, v322):Play();
                    local v324;

                    if u5 then
                        v324 = {};
                        local v325;

                        if v321 then
                            v325 = Color3_fromRGB_ret7;
                        else
                            v325 = Color3_fromRGB_ret8;
                        end;

                        v324.ImageColor3 = v325;
                    else
                        v324 = {};
                        local v326;

                        if v321 then
                            v326 = Color3_fromRGB_ret7;
                        else
                            v326 = Color3_fromRGB_ret8;
                        end;

                        v324.BackgroundColor3 = v326;
                    end;

                    TweenService:Create(u319, TweenInfo_new_ret2, v324):Play();
                end;

                TextLabel3.Text = v321 and "On" or "Off";
                local key = u303.key;
                local v327 = u54;

                if v327 then
                    v327("Title", key, v321);
                end;
            end);
        else
            local v328 = sheetIcon(Frame, u10, 14, 32);

            if v328 then
                v328.AnchorPoint = Vector2.new(1, 0.5);
                v328.Position = UDim2.new(1, -12, 0.5, 0);
                v328.ImageTransparency = 0.25;
            end;
        end;

        v290 = v290 + (v293 + 6);
    end;

    return v290 - 6;
end;

local function stopCosmeticAnim() -- Line: 1412
    -- upvalues: u62 (ref), u63 (copy)
    if u62 then
        u62:Disconnect();
        u62 = nil;
    end;

    table.clear(u63);
end;

local function startCosmeticAnim() -- Line: 1420
    -- upvalues: u63 (copy), u62 (ref), RunService (copy), u64 (ref), GuiService (copy)
    if #u63 == 0 or u62 then
        return;
    end;

    local u329 = 0;
    u62 = RunService.RenderStepped:Connect(function(p330) -- Line: 1423
        -- upvalues: u64 (ref), u62 (ref), u63 (ref), u329 (ref), GuiService (ref)
        if u64 then
            u329 = u329 + p330 * (GuiService.ReducedMotionEnabled and 0.55 or 1);

            for _, v in ipairs(u63) do
                if v.image.Parent then
                    local v331 = math.floor(u329 * v.fps) % v.frames;
                    v.image.ImageRectOffset = Vector2.new(v331 % v.cols * v.size, v331 // v.cols * v.size);
                end;
            end;

            return;
        end;

        if u62 then
            u62:Disconnect();
            u62 = nil;
        end;

        table.clear(u63);
    end);
end;

local function renderBubblesAt(p332: userdata, p333: table, p334: number, p335: number) -- Line: 1440
    -- upvalues: BubbleSkins (copy), Players (copy), Color3_fromRGB_ret6 (copy), FONT_BODY (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), pushButton (copy), Disabled (copy), InventoryChrome (copy), GameAudio (copy), ClientSettings (copy), u82 (ref)
    local text2 = p333.text;
    local v336 = BubbleSkins.Of(Players.LocalPlayer);
    local v337 = p333.narrow and 92 or 100;
    local v338 = p333.narrow and 130 or 170;

    for _, v in ipairs(BubbleSkins.LIST) do
        local v339 = v.id == v336;
        local u340 = not BubbleSkins.CanUse(Players.LocalPlayer, v.id);
        local v341 = "Bubble_" .. v.id;
        local Frame = Instance.new("Frame");
        Frame.Name = v341;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p332;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret6;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        Frame.Position = UDim2.fromOffset(0, p335);
        Frame.Size = UDim2.fromOffset(p334, v337);
        Frame.ZIndex = 5;
        local v342 = v338 - BubbleSkins.Pad(v.id) * 2;
        local math_min_ret = math.min(v342, 120);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Preview";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.Position = UDim2.fromOffset(10, 0);
        Frame2.Size = UDim2.fromOffset(v338, v337);
        Frame2.ZIndex = 6;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Box";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromScale(0.5, 0.5);
        Frame3.Size = UDim2.fromOffset(math_min_ret, 44);
        Frame3.ZIndex = 6;
        local v343 = BubbleSkins.Build(v.id, Frame3);
        local u344 = v;

        for _, descendant in ipairs(Frame3:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = descendant.ZIndex + 6;
            end;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sample";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.FontFace = FONT_BODY;
        TextLabel.TextSize = 20;
        TextLabel.Text = "Hello!";
        TextLabel.TextColor3 = v343.text.color;
        TextLabel.TextStrokeColor3 = v343.text.stroke;
        TextLabel.TextStrokeTransparency = v343.text.strokeTransparency;
        TextLabel.ZIndex = 14;
        TextLabel.Parent = v343.textHost;
        local v345 = v338 + 24;
        local v346 = p333.narrow and 84 or 110;
        local name = u344.name;
        local v347;

        if v339 then
            v347 = Color3_fromRGB_ret3;
        else
            v347 = Color3_new_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Name";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = name;
        TextLabel2.TextColor3 = v347;
        TextLabel2.TextSize = text2 + 1;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.Position = UDim2.fromOffset(v345, math.round(v337 / 2) - text2 - 5);
        TextLabel2.Size = UDim2.fromOffset(p334 - v345 - v346 - 24, text2 + 6);
        local v348;

        if u340 then
            v348 = u344.earn or u344.line;
        else
            v348 = v339 and "Using now" or u344.line;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Line";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = v348;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextSize = text2 - 2;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 7;
        TextLabel3.Parent = Frame;
        TextLabel3.Position = UDim2.fromOffset(v345, math.round(v337 / 2) + 2);
        TextLabel3.Size = UDim2.fromOffset(p334 - v345 - v346 - 24, text2 + 2);

        if u340 then
            TextLabel3.TextWrapped = true;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel3.Size = UDim2.fromOffset(p334 - v345 - v346 - 24, (text2 - 2) * 2 + 6);
        end;

        local v349;

        if v339 or u340 then
            v349 = Disabled;
        else
            v349 = InventoryChrome.ButtonColors.Primary;
        end;

        local v350 = pushButton(Frame, "Use", u340 and "Locked" or (v339 and "In use" or "Use"), v349, text2);
        v350.AnchorPoint = Vector2.new(1, 0.5);
        v350.Position = UDim2.new(1, -12, 0.5, 0);
        v350.Size = UDim2.fromOffset(v346, 44);
        v350.ZIndex = 8;
        v350.Activated:Connect(function() -- Line: 1504
            -- upvalues: u340 (copy), BubbleSkins (ref), Players (ref), u344 (copy), GameAudio (ref), ClientSettings (ref), u82 (ref)
            if u340 or BubbleSkins.Of(Players.LocalPlayer) == u344.id then
                return;
            end;

            GameAudio.Play("Click");
            ClientSettings.Set("bs", u344.id);
            u82();
        end);
        p335 = p335 + (v337 + 6);
    end;

    return p335 - 6;
end;

local function renderAuraStudio(p351: userdata, p352: table, p353: number) -- Line: 1516
    -- upvalues: Players (copy), CosmeticStyles (copy), u58 (ref), Color3_fromRGB_ret6 (copy), u59 (ref), paintStageAvatar (copy), u78 (ref), TopianRig (copy), AssetImages (copy), u63 (copy), pushButton (copy), Secondary3 (copy), GameAudio (copy), u82 (ref), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Disabled (copy), InventoryChrome (copy), u1 (copy), ReplicatedStorage (copy), ClientSettings (copy), ACCENT (copy)
    local text2 = p352.text;
    local LocalPlayer2 = Players.LocalPlayer;
    local v354 = CosmeticStyles.Of(LocalPlayer2, "aura");

    if not u58 then
        u58 = v354 == "none" and "aura_hearthfire" or v354;
    end;

    local Aura = CosmeticStyles.GetAura(u58);
    local u355 = Aura.id == v354;
    local u356 = not CosmeticStyles.CanUse(LocalPlayer2, "aura", Aura.id);
    local v357 = p353 >= 580;
    local v358;

    if v357 then
        local math_floor_ret = math.floor(p353 * 0.4);
        v358 = math.clamp(math_floor_ret, 220, 310);
    else
        v358 = p353;
    end;

    local v359 = not v357 and 0 or v358 + 10;

    if v357 then
        p353 = p353 - v359;
    end;

    local math_max_ret = math.max(240, p351.AbsoluteSize.Y);
    local v360 = not v357 and 164 or math.clamp(math_max_ret - 118, 136, 224);
    local Frame = Instance.new("Frame");
    Frame.Name = "AuraStageCard";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p351;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret6;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame;
    Frame.Position = UDim2.fromOffset(0, 0);
    local v361;

    if v357 then
        v361 = v360 + 108;
    else
        v361 = v360 + 104;
    end;

    Frame.Size = UDim2.fromOffset(v358, v361);
    Frame.ZIndex = 5;
    local v362;

    if u59 then
        v362 = Color3.fromRGB(132, 198, 240);
    else
        v362 = Color3.fromRGB(16, 20, 30);
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Viewport";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = v362;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 6);
    UICorner2.Parent = Frame2;
    Frame2.Position = UDim2.fromOffset(10, 10);
    Frame2.Size = UDim2.fromOffset(v358 - 20, v360);
    Frame2.ClipsDescendants = true;
    Frame2.ZIndex = 6;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    local v363;

    if u59 then
        v363 = ColorSequence.new(Color3.fromRGB(108, 186, 238), Color3.fromRGB(194, 228, 248));
    else
        v363 = ColorSequence.new(Color3.fromRGB(14, 18, 30), Color3.fromRGB(30, 26, 42));
    end;

    UIGradient.Color = v363;
    UIGradient.Parent = Frame2;
    local v364;

    if u59 then
        v364 = Color3.fromRGB(98, 134, 162);
    else
        v364 = Color3.fromRGB(24, 28, 40);
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Floor";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = v364;
    Frame3.AnchorPoint = Vector2.new(0, 1);
    Frame3.Position = UDim2.fromScale(0, 1);
    Frame3.Size = UDim2.new(1, 0, 0, (math.round(v360 * 0.16)));
    Frame3.ZIndex = 6;
    local math_min_ret = math.min(v358 - 24, v360 - 6);
    local v365 = math_min_ret / Aura.displaySize;
    paintStageAvatar();
    local v366 = u78;
    v366.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v365, TopianRig.CANVAS_PX * v365);
    v366.Position = UDim2.new(0.5, 0, 0.5, -Aura.offsetY * v365);
    v366.Parent = Frame2;

    if Aura.backSheet and Aura.frontSheet then
        local v367;

        if Aura.pixelated then
            v367 = Enum.ResamplerMode.Pixelated;
        else
            v367 = Enum.ResamplerMode.Default;
        end;

        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "AuraBack";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
        ImageLabel.Image = AssetImages.Get(Aura.backSheet);
        ImageLabel.ImageRectSize = Vector2.new(Aura.cellSize, Aura.cellSize);
        ImageLabel.ResampleMode = v367;
        ImageLabel.ZIndex = 7;
        ImageLabel.Parent = Frame2;
        table.insert(u63, {
            image = ImageLabel,
            frames = Aura.frames,
            cols = Aura.cols,
            size = Aura.cellSize,
            fps = Aura.fps
        });
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "AuraFront";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel2.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
        ImageLabel2.Image = AssetImages.Get(Aura.frontSheet);
        ImageLabel2.ImageRectSize = Vector2.new(Aura.cellSize, Aura.cellSize);
        ImageLabel2.ResampleMode = v367;
        ImageLabel2.ZIndex = 12;
        ImageLabel2.Parent = Frame2;
        table.insert(u63, {
            image = ImageLabel2,
            frames = Aura.frames,
            cols = Aura.cols,
            size = Aura.cellSize,
            fps = Aura.fps
        });
    end;

    local v368 = pushButton(Frame2, "BackdropToggle", u59 and "Day" or "Night", Secondary3, 12);
    v368.AnchorPoint = Vector2.new(1, 0);
    v368.Position = UDim2.new(1, -6, 0, 6);
    v368.Size = UDim2.fromOffset(64, 30);
    v368.ZIndex = 14;
    v368.Activated:Connect(function() -- Line: 1606
        -- upvalues: GameAudio (ref), u59 (ref), u82 (ref)
        GameAudio.Play("Click");
        u59 = not u59;
        u82();
    end);
    local v369 = v360 + 16;
    local name = Aura.name;
    local v370;

    if u355 then
        v370 = Color3_fromRGB_ret3;
    else
        v370 = Color3_new_ret;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "SelName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI or FONT;
    TextLabel.Text = name;
    TextLabel.TextColor3 = v370;
    TextLabel.TextSize = text2 + 1;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(12, v369);
    TextLabel.Size = UDim2.fromOffset(v358 - 24, text2 + 6);
    local v371 = u356 and (Aura.earn or "Earn in Great Harvest Bonfire") or "Stacks with Ancestral Aura and Back Wings";
    local math_max_ret2 = math.max(11, text2 - 2);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "SelNote";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_MEDIUM;
    TextLabel2.Text = v371;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextSize = math_max_ret2;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 7;
    TextLabel2.Parent = Frame;
    TextLabel2.TextWrapped = true;
    TextLabel2.Position = UDim2.fromOffset(12, v369 + text2 + 6);
    TextLabel2.Size = UDim2.fromOffset(v358 - 24, 32);
    local v372;

    if u355 then
        if Aura.id == "none" then
            v372 = Disabled;
        else
            v372 = Secondary3;
        end;
    else
        v372 = InventoryChrome.ButtonColors.Primary;
    end;

    local v373 = pushButton(Frame, "AuraCTA", u356 and "Open Harvest Bonfire" or (u355 and Aura.id ~= "none" and "Unequip Aura" or (u355 and "Active" or "Equip Aura")), v372, text2);
    v373.Position = UDim2.fromOffset(12, Frame.Size.Y.Offset - 48);
    v373.Size = UDim2.fromOffset(v358 - 24, 40);
    v373.ZIndex = 8;
    v373.Activated:Connect(function() -- Line: 1634
        -- upvalues: u356 (copy), GameAudio (ref), u1 (ref), ReplicatedStorage (ref), u355 (copy), Aura (copy), ClientSettings (ref), u82 (ref)
        if u356 then
            GameAudio.Play("Click");
            u1.Close();
            local v374 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("ChatCommand");

            if v374 and v374:IsA("RemoteEvent") then
                v374:FireServer("/bonfire");
            end;

            return;
        end;

        if not u355 then
            GameAudio.Play("Equip");
            ClientSettings.Set("au", Aura.id);
            u82();

            return;
        end;

        if Aura.id == "none" then
            return;
        end;

        GameAudio.Play("Click");
        ClientSettings.Set("au", "none");
        u82();
    end);
    local v375 = v357 and 0 or Frame.Size.Y.Offset + 10;
    local math_max_ret3 = math.max(11, text2 - 2);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "AuraHint";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_MEDIUM;
    TextLabel3.Text = "Click any aura to preview it live on your character.";
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.TextSize = math_max_ret3;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 7;
    TextLabel3.Parent = p351;
    TextLabel3.Position = UDim2.fromOffset(v359, v375);
    TextLabel3.Size = UDim2.fromOffset(p353, 20);
    local v376 = v375 + 24;
    local v377 = p352.narrow and 82 or (math_max_ret < 320 and 74 or 88);
    local v378 = v377 - 14;
    local v379 = p352.narrow and 78 or 96;

    for _, v in ipairs(CosmeticStyles.AURA_LIST) do
        local u380 = v.id == v354;
        local v381 = v.id == Aura.id;
        local u382 = not CosmeticStyles.CanUse(LocalPlayer2, "aura", v.id);
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "AuraRow_" .. v.id;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        local v383;

        if v381 then
            v383 = Color3.fromRGB(22, 76, 98);
        else
            v383 = Color3_fromRGB_ret6;
        end;

        TextButton.BackgroundColor3 = v383;
        TextButton.BorderSizePixel = 0;
        TextButton.Position = UDim2.fromOffset(v359, v376);
        TextButton.Size = UDim2.fromOffset(p353, v377);
        TextButton.ZIndex = 5;
        TextButton.Parent = p351;
        local UICorner3 = Instance.new("UICorner");
        UICorner3.CornerRadius = UDim.new(0, 6);
        UICorner3.Parent = TextButton;

        if v381 then
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret3;
            UIStroke.Thickness = 1.6;
            UIStroke.Parent = TextButton;
        end;

        TextButton.Activated:Connect(function() -- Line: 1691
            -- upvalues: u58 (ref), v (copy), GameAudio (ref), u82 (ref)
            if u58 == v.id then
                return;
            end;

            GameAudio.Play("Click");
            u58 = v.id;
            u82();
        end);
        local Color3_fromRGB_ret15 = Color3.fromRGB(16, 20, 28);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Thumb";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = TextButton;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret15;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(0, 6);
        UICorner4.Parent = Frame4;
        Frame4.Position = UDim2.fromOffset(8, 8);
        Frame4.Size = UDim2.fromOffset(v378, v378);
        Frame4.ClipsDescendants = true;
        Frame4.ZIndex = 6;

        if v.backSheet and v.frontSheet then
            local v384;

            if v.pixelated then
                v384 = Enum.ResamplerMode.Pixelated;
            else
                v384 = Enum.ResamplerMode.Default;
            end;

            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.Image = AssetImages.Get(v.backSheet);
            ImageLabel.ImageRectSize = Vector2.new(v.cellSize, v.cellSize);
            ImageLabel.ResampleMode = v384;
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = Frame4;
            table.insert(u63, {
                image = ImageLabel,
                frames = v.frames,
                cols = v.cols,
                size = v.cellSize,
                fps = v.fps
            });
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Size = UDim2.fromScale(1, 1);
            ImageLabel2.Image = AssetImages.Get(v.frontSheet);
            ImageLabel2.ImageRectSize = Vector2.new(v.cellSize, v.cellSize);
            ImageLabel2.ResampleMode = v384;
            ImageLabel2.ZIndex = 8;
            ImageLabel2.Parent = Frame4;
            table.insert(u63, {
                image = ImageLabel2,
                frames = v.frames,
                cols = v.cols,
                size = v.cellSize,
                fps = v.fps
            });
        else
            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "None";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_MEDIUM;
            TextLabel4.Text = "Off";
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.TextSize = 12;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 7;
            TextLabel4.Parent = Frame4;
            TextLabel4.Size = UDim2.fromScale(1, 1);
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
        end;

        local v385 = v378 + 18;
        local v386 = p353 - v385 - v379 - 18;
        local name2 = v.name;
        local v387;

        if u380 then
            v387 = Color3_fromRGB_ret3;
        else
            v387 = Color3_new_ret;
        end;

        local TextLabel4 = Instance.new("TextLabel");
        TextLabel4.Name = "Name";
        TextLabel4.BackgroundTransparency = 1;
        TextLabel4.FontFace = FONT_SEMI or FONT;
        TextLabel4.Text = name2;
        TextLabel4.TextColor3 = v387;
        TextLabel4.TextSize = text2;
        TextLabel4.TextStrokeTransparency = 1;
        TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel4.ZIndex = 7;
        TextLabel4.Parent = TextButton;
        TextLabel4.Position = UDim2.fromOffset(v385, 10);
        TextLabel4.Size = UDim2.fromOffset(v386, text2 + 5);
        local v388;

        if u380 then
            v388 = "Equipped";
        elseif u382 then
            v388 = v.earn or "Locked";
        else
            v388 = v.line;
        end;

        local v389;

        if u380 then
            v389 = ACCENT;
        else
            v389 = Color3_fromRGB_ret;
        end;

        local math_max_ret4 = math.max(11, text2 - 2);
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Sub";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = FONT_MEDIUM;
        TextLabel5.Text = v388;
        TextLabel5.TextColor3 = v389;
        TextLabel5.TextSize = math_max_ret4;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel5.ZIndex = 7;
        TextLabel5.Parent = TextButton;
        TextLabel5.TextWrapped = true;
        TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel5.Position = UDim2.fromOffset(v385, text2 + 12 + 6);
        TextLabel5.Size = UDim2.fromOffset(v386, v377 - (text2 + 24));
        local v390;

        if u380 or u382 then
            v390 = Disabled;
        else
            v390 = InventoryChrome.ButtonColors.Primary;
        end;

        local v391 = pushButton(TextButton, "Equip", u382 and "Locked" or (u380 and "In use" or "Equip"), v390, (math.max(12, text2 - 1)));
        v391.AnchorPoint = Vector2.new(1, 0.5);
        v391.Position = UDim2.new(1, -10, 0.5, 0);
        v391.Size = UDim2.fromOffset(v379, 40);
        v391.ZIndex = 9;
        v391.Activated:Connect(function() -- Line: 1749
            -- upvalues: u58 (ref), v (copy), u382 (copy), u380 (copy), GameAudio (ref), u82 (ref), ClientSettings (ref)
            u58 = v.id;

            if u382 or u380 then
                GameAudio.Play("Click");
                u82();

                return;
            end;

            GameAudio.Play("Equip");
            ClientSettings.Set("au", v.id);
            u82();
        end);
        v376 = v376 + (v377 + 6);
    end;

    return math.max(Frame.Size.Y.Offset, v376 - 6);
end;

local function renderCosmetics(p392: userdata, p393: table, p394: number) -- Line: 1767
    -- upvalues: Players (copy), u57 (ref), pushButton (copy), Primary (copy), Secondary (copy), GameAudio (copy), u82 (ref), renderBubblesAt (copy), CosmeticStyles (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), GrowtopiaText (copy), FONT_BODY (copy), Secondary3 (copy), BroadcastBanner (copy), TitledName (copy), Disabled (copy), InventoryChrome (copy), ClientSettings (copy), AssetImages (copy), u63 (copy)
    local text2 = p393.text;
    local LocalPlayer2 = Players.LocalPlayer;
    local v395 = { {
            id = "bubbles",
            label = "Chat Bubbles"
        }, {
            id = "sb",
            label = "Broadcasts (/sb)"
        }, {
            id = "respawn",
            label = "Respawn FX"
        } };
    local math_floor_ret = math.floor((p394 - (#v395 - 1) * 6) / #v395);

    for i, v in ipairs(v395) do
        local v396;

        if u57 == v.id then
            v396 = Primary;
        else
            v396 = Secondary;
        end;

        local v397 = pushButton(p392, "CosChip_" .. v.id, v.label, v396, (math.max(12, text2 - 1)));
        v397.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 6), 0);
        v397.Size = UDim2.fromOffset(math_floor_ret, 38);
        v397.ZIndex = 7;
        v397.Activated:Connect(function() -- Line: 1785
            -- upvalues: u57 (ref), v (copy), GameAudio (ref), u82 (ref)
            if u57 == v.id then
                return;
            end;

            GameAudio.Play("Click");
            u57 = v.id;
            u82();
        end);
    end;

    local v398 = 46;

    if u57 == "bubbles" then
        return renderBubblesAt(p392, p393, p394, v398);
    end;

    local v399 = p393.narrow and 84 or 108;

    if u57 == "sb" then
        local v400 = CosmeticStyles.Of(LocalPlayer2, "sb");
        local v401 = p393.narrow and 100 or 108;

        for _, v in ipairs(CosmeticStyles.SB_LIST) do
            local v402 = v.id == v400;
            local u403 = not CosmeticStyles.CanUse(LocalPlayer2, "sb", v.id);
            local v404 = "SB_" .. v.id;
            local Frame = Instance.new("Frame");
            Frame.Name = v404;
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Parent = p392;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = Color3_fromRGB_ret6;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 4);
            UICorner.Parent = Frame;
            Frame.Position = UDim2.fromOffset(0, v398);
            Frame.Size = UDim2.fromOffset(p394, v401);
            Frame.ZIndex = 5;
            local name = v.name;
            local v405;

            if v402 then
                v405 = Color3_fromRGB_ret3;
            else
                v405 = Color3_new_ret;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Name";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI or FONT;
            TextLabel.Text = name;
            TextLabel.TextColor3 = v405;
            TextLabel.TextSize = text2 + 1;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = Frame;
            TextLabel.Position = UDim2.fromOffset(14, 10);
            TextLabel.Size = UDim2.fromOffset(p394 - v399 - 126, text2 + 4);
            local v406;

            if u403 then
                v406 = v.earn or v.line;
            else
                v406 = v402 and "Using now" or v.line;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Line";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = v406;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextSize = text2 - 2;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame;
            TextLabel2.Position = UDim2.fromOffset(14, 34);
            TextLabel2.Size = UDim2.fromOffset(p394 - v399 - 126, text2 + 2);
            local v407 = "`" .. v.frameColor;
            local v408 = GrowtopiaText.ToRichText(v407 .. "** " .. ("`" .. v.tagColor) .. (not v.tag and "" or v.tag .. " ") .. "Super-Broadcast" .. v407 .. " from `w" .. LocalPlayer2.Name .. v407 .. " (in `$BONFIRE" .. v407 .. ") ** :" .. ("`" .. v.bodyColor) .. " Hello FireflyTopia!");

            if v.tag and v.gradientStops then
                local v409 = CosmeticStyles.GradientRichText(v.tag .. " Super-Broadcast", v.gradientStops);
                v408 = v408:gsub((v.tag .. " Super-Broadcast"):gsub("%[", "%%["):gsub("%]", "%%]"):gsub("%-", "%%-"), v409, 1);
            end;

            local Frame2 = Instance.new("Frame");
            Frame2.Name = "PreviewWrap";
            local v410;

            if v.rowBgStart then
                v410 = Color3.new(1, 1, 1);
            else
                v410 = Color3.fromRGB(10, 22, 30);
            end;

            Frame2.BackgroundColor3 = v410;
            Frame2.BorderSizePixel = 0;
            Frame2.ClipsDescendants = true;
            Frame2.Position = UDim2.fromOffset(14, 58);
            Frame2.Size = UDim2.fromOffset(p394 - v399 - 132, 38);
            Frame2.ZIndex = 7;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 5);
            UICorner2.Parent = Frame2;

            if v.rowBgStart and v.rowBgEnd then
                local UIGradient = Instance.new("UIGradient");
                UIGradient.Color = ColorSequence.new(v.rowBgStart, v.rowBgEnd);
                UIGradient.Parent = Frame2;
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "Accent";
                Frame3.BorderSizePixel = 0;
                Frame3.BackgroundColor3 = v.rowAccent or v.rowBgStart;
                Frame3.Size = UDim2.new(0, 3, 1, 0);
                Frame3.ZIndex = 8;
                Frame3.Parent = Frame2;
            end;

            Frame2.Parent = Frame;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Preview";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.BorderSizePixel = 0;
            TextLabel3.RichText = true;
            TextLabel3.TextWrapped = true;
            TextLabel3.FontFace = FONT_BODY;
            TextLabel3.TextSize = math.max(11, text2 - 3);
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.Text = v408;
            TextLabel3.Position = UDim2.fromOffset(10, 0);
            TextLabel3.Size = UDim2.new(1, -14, 1, 0);
            TextLabel3.ZIndex = 9;
            TextLabel3.Parent = Frame2;
            local v411 = pushButton(Frame, "Test", v.id == "classic" and "Chime" or "Preview", Secondary3, (math.max(12, text2 - 2)));
            v411.AnchorPoint = Vector2.new(1, 0.5);
            v411.Position = UDim2.new(1, -(v399 + 20), 0.5, 0);
            v411.Size = UDim2.fromOffset(86, 42);
            v411.ZIndex = 8;
            v411.Activated:Connect(function() -- Line: 1880
                -- upvalues: BroadcastBanner (ref), v (copy), TitledName (ref), LocalPlayer2 (copy)
                BroadcastBanner.Preview(v.id, TitledName.Token(LocalPlayer2));
            end);
            local v412;

            if v402 or u403 then
                v412 = Disabled;
            else
                v412 = InventoryChrome.ButtonColors.Primary;
            end;

            local v413 = pushButton(Frame, "Use", u403 and "Locked" or (v402 and "In use" or "Use"), v412, text2);
            v413.AnchorPoint = Vector2.new(1, 0.5);
            v413.Position = UDim2.new(1, -12, 0.5, 0);
            v413.Size = UDim2.fromOffset(v399, 44);
            v413.ZIndex = 8;
            v413.Activated:Connect(function() -- Line: 1889
                -- upvalues: u403 (copy), CosmeticStyles (ref), LocalPlayer2 (copy), v (copy), BroadcastBanner (ref), ClientSettings (ref), u82 (ref)
                if u403 or CosmeticStyles.Of(LocalPlayer2, "sb") == v.id then
                    return;
                end;

                BroadcastBanner.PlaySound(v.id);
                ClientSettings.Set("sbs", v.id);
                u82();
            end);
            v398 = v398 + (v401 + 6);
        end;

        return v398 - 6;
    end;

    if u57 ~= "respawn" then
        return v398;
    end;

    local v414 = CosmeticStyles.Of(LocalPlayer2, "respawn");
    local v415 = p393.narrow and 104 or 114;
    local v416 = v415 - 14;

    for _, v in ipairs(CosmeticStyles.RESPAWN_LIST) do
        local v417 = v.id == v414;
        local u418 = not CosmeticStyles.CanUse(LocalPlayer2, "respawn", v.id);
        local v419 = "respawn_" .. v.id;
        local Frame = Instance.new("Frame");
        Frame.Name = v419;
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p392;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret6;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        Frame.Position = UDim2.fromOffset(0, v398);
        Frame.Size = UDim2.fromOffset(p394, v415);
        Frame.ZIndex = 5;
        local Color3_fromRGB_ret15 = Color3.fromRGB(16, 20, 28);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Stage";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret15;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 6);
        UICorner2.Parent = Frame2;
        Frame2.Position = UDim2.fromOffset(10, 7);
        Frame2.Size = UDim2.fromOffset(v416, v416);
        Frame2.ClipsDescendants = true;
        Frame2.ZIndex = 6;

        if v.backSheet and v.frontSheet then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.Image = AssetImages.Get(v.backSheet);
            ImageLabel.ImageRectSize = Vector2.new(v.cellSize, v.cellSize);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = Frame2;
            table.insert(u63, {
                image = ImageLabel,
                frames = v.frames,
                cols = v.cols,
                size = v.cellSize,
                fps = v.fps
            });
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Size = UDim2.fromScale(1, 1);
            ImageLabel2.Image = AssetImages.Get(v.frontSheet);
            ImageLabel2.ImageRectSize = Vector2.new(v.cellSize, v.cellSize);
            ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
            ImageLabel2.ZIndex = 9;
            ImageLabel2.Parent = Frame2;
            table.insert(u63, {
                image = ImageLabel2,
                frames = v.frames,
                cols = v.cols,
                size = v.cellSize,
                fps = v.fps
            });
        else
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "None";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = "Default";
            TextLabel.TextColor3 = Color3_fromRGB_ret;
            TextLabel.TextSize = 12;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = Frame2;
            TextLabel.Size = UDim2.fromScale(1, 1);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        end;

        local v420 = v.sound ~= nil;
        local v421 = v420 and 82 or 0;
        local v422 = v416 + 22;
        local name = v.name;
        local v423;

        if v417 then
            v423 = Color3_fromRGB_ret3;
        else
            v423 = Color3_new_ret;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Name";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = name;
        TextLabel.TextColor3 = v423;
        TextLabel.TextSize = text2 + 1;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 7;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(v422, math.round(v415 / 2) - text2 - 8);
        TextLabel.Size = UDim2.fromOffset(p394 - v422 - v399 - v421 - 26, text2 + 6);
        local v424;

        if u418 then
            v424 = v.earn or v.line;
        else
            v424 = v417 and "Using now" or v.line;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Line";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = v424;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextSize = text2 - 2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 7;
        TextLabel2.Parent = Frame;
        TextLabel2.TextWrapped = true;
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel2.Position = UDim2.fromOffset(v422, math.round(v415 / 2) + 2);
        TextLabel2.Size = UDim2.fromOffset(p394 - v422 - v399 - v421 - 26, (text2 - 2) * 2 + 10);

        if v420 then
            local v425 = pushButton(Frame, "Sound", "SFX", Secondary3, (math.max(12, text2 - 2)));
            v425.AnchorPoint = Vector2.new(1, 0.5);
            v425.Position = UDim2.new(1, -(v399 + 18), 0.5, 0);
            v425.Size = UDim2.fromOffset(68, 42);
            v425.ZIndex = 8;
            v425.Activated:Connect(function() -- Line: 1963
                -- upvalues: v (copy), GameAudio (ref)
                if v.sound then
                    GameAudio.Play(v.sound, nil, 0.8);
                end;

                if v.layerSound then
                    task.delay(0.08, function() -- Line: 1966
                        -- upvalues: GameAudio (ref), v (ref)
                        GameAudio.Play(v.layerSound, nil, 0.55);
                    end);
                end;
            end);
        end;

        local v426;

        if v417 or u418 then
            v426 = Disabled;
        else
            v426 = InventoryChrome.ButtonColors.Primary;
        end;

        local v427 = pushButton(Frame, "Use", u418 and "Locked" or (v417 and "In use" or "Use"), v426, text2);
        v427.AnchorPoint = Vector2.new(1, 0.5);
        v427.Position = UDim2.new(1, -12, 0.5, 0);
        v427.Size = UDim2.fromOffset(v399, 44);
        v427.ZIndex = 8;
        v427.Activated:Connect(function() -- Line: 1976
            -- upvalues: u418 (copy), CosmeticStyles (ref), LocalPlayer2 (copy), v (copy), GameAudio (ref), ClientSettings (ref), u82 (ref)
            if u418 or CosmeticStyles.Of(LocalPlayer2, "respawn") == v.id then
                return;
            end;

            if v.sound then
                GameAudio.Play(v.sound, nil, 0.7);
            else
                GameAudio.Play("Click");
            end;

            ClientSettings.Set("rfx", v.id);
            u82();
        end);
        v398 = v398 + (v415 + 6);
    end;

    return v398 - 6;
end;

local Color3_fromRGB_ret15 = Color3.fromRGB(20, 72, 96);
local Color3_fromRGB_ret16 = Color3.fromRGB(38, 112, 140);
local Color3_fromRGB_ret17 = Color3.fromRGB(12, 46, 62);
local Color3_fromRGB_ret18 = Color3.fromRGB(168, 72, 66);

local function outfitArmed(p428: string, p429: number) -- Line: 2004
    -- upvalues: u61 (ref)
    local v430 = u61;
    local v431;

    if v430 == nil or (v430.kind ~= p428 or v430.index ~= p429) then
        v431 = false;
    else
        v431 = os.clock() - v430.at < 3;
    end;

    return v431;
end;

local function outfitSignature(p432) -- Line: 2010
    -- upvalues: OutfitSets (copy)
    if not p432 then
        return nil;
    end;

    for _, v in ipairs({ "HatId", "ShirtId", "BackId", "HairId" }) do
        local v433 = p432[v];

        if v433 then
            return v433;
        end;
    end;

    for _, v in ipairs(OutfitSets.SLOTS) do
        local v434 = p432[v];

        if v434 then
            return v434;
        end;
    end;

    return nil;
end;

local function renderOutfits(p435: userdata, p436: table, p437: number) -- Line: 2023
    -- upvalues: OutfitSets (copy), LocalPlayer (copy), u60 (ref), GameAudio (copy), u61 (ref), u82 (ref), pushButton (copy), Primary (copy), InventoryChrome (copy), Secondary (copy), Disabled (copy), u12 (copy), outfitSignature (copy), itemIcon (copy), Color3_fromRGB_ret2 (copy), FONT (copy), text (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), FONT_SEMI (copy), FONT_MEDIUM (copy), u67 (ref), GuiService (copy), GameConsole (copy), TweenInfo_new_ret4 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret17 (copy), paintOutfitAvatar (copy), u81 (ref), TopianRig (copy), u54 (ref), Secondary3 (copy), u64 (ref), u56 (ref), Color3_fromRGB_ret9 (copy), InventoryConfig (copy), Color3_fromRGB_ret18 (copy), ItemAtlas (copy)
    local text2 = p436.text;
    local v438 = OutfitSets.Parse(LocalPlayer:GetAttribute(OutfitSets.ATTRIBUTE));
    local Character = LocalPlayer.Character;
    local math_clamp_ret = math.clamp(u60, 1, OutfitSets.MAX);
    local u439 = v438[math_clamp_ret];
    local u440 = OutfitSets.Matches(u439, Character);
    local math_max_ret = math.max(150, p435.Parent.Size.Y.Offset - 4);
    local v441 = p437 >= 560;
    local v442 = p436.narrow and 6 or 10;
    local math_max_ret2 = math.max(11, text2 - 2);
    local v443 = v441 and 4 or v442;

    local function choose(p444: number) -- Line: 2037
        -- upvalues: u60 (ref), GameAudio (ref), u61 (ref), u82 (ref)
        if u60 == p444 then
            return;
        end;

        GameAudio.Play("Click");
        u60 = p444;
        u61 = nil;
        u82();
    end;

    local v445 = nil;
    local v446 = nil;
    local v447 = nil;
    local v448, v449, v450, v451, v452, v453, v454, v455;

    if v441 and OutfitSets.MAX * 48 + (OutfitSets.MAX - 1) * v442 > math_max_ret then
        local math_floor_ret = math.floor((math_max_ret - v443 * 4) / 5);
        v448 = math.clamp(math_floor_ret, 26, 58);
        local math_floor_ret2 = math.floor(p437 * 0.3);
        v447 = math.clamp(math_floor_ret2, 200, 260);
        local v456 = v448 * 2 + v443;
        v449 = v447 + v442;
        v450 = p437 - v447 - v456 - v442 * 2;
        v451 = p437 - v456;
        local math_floor_ret3 = math.floor((v447 - v442 * 2) / 3);
        v452 = 0;
        v453 = 2;
        v454 = 0;

        for i = 1, OutfitSets.MAX do
            local v457 = v438[i];
            local v458;

            if v457 == nil then
                v458 = false;
            else
                v458 = OutfitSets.Matches(v457, Character);
            end;

            local v459;

            if i == math_clamp_ret then
                v459 = Primary;
            elseif v458 then
                v459 = InventoryChrome.ButtonColors.Pressed;
            elseif v457 then
                v459 = Secondary;
            else
                v459 = Disabled;
            end;

            local v460 = pushButton(p435, "Set_" .. i, "Set " .. i, v459, math_max_ret2);
            v460.Position = UDim2.fromOffset((i - 1) % 3 * (math_floor_ret3 + v442), (i - 1) // 3 * (v442 + 44));
            v460.Size = UDim2.fromOffset(math_floor_ret3, 44);
            v460.Activated:Connect(function() -- Line: 2069
                -- upvalues: i (copy), u60 (ref), GameAudio (ref), u61 (ref), u82 (ref)
                local v461 = i;

                if u60 == v461 then
                    return;
                end;

                GameAudio.Play("Click");
                u60 = v461;
                u61 = nil;
                u82();
            end);
            local _ = i;
        end;

        v446 = (v442 + 44) * 2 + v442;
        local math_max_ret3 = math.max(math_max_ret, v446 + 44);
        v455 = math_max_ret;
        math_max_ret = math_max_ret3;
        v445 = 0;
    elseif v441 then
        local math_floor_ret = math.floor((math_max_ret - v443 * 4) / 5);
        v448 = math.clamp(math_floor_ret, 44, 58);
        local math_floor_ret2 = math.floor(p437 * 0.24);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 168, 220);
        local v462 = v448 * 2 + v443;
        v449 = math_clamp_ret2 + v442;
        v450 = p437 - math_clamp_ret2 - v462 - v442 * 2;
        v455 = math_max_ret - 44 - v442;
        v451 = p437 - v462;
        local math_floor_ret3 = math.floor((math_max_ret - v442 * (OutfitSets.MAX - 1)) / OutfitSets.MAX);
        local math_clamp_ret3 = math.clamp(math_floor_ret3, 44, 64);
        local math_min_ret = math.min(36, math_clamp_ret3 - 12);
        v453 = 2;
        v452 = 0;
        v454 = 0;

        for i = 1, OutfitSets.MAX do
            local v463 = v438[i];
            local v464 = i == math_clamp_ret;
            local v465;

            if v464 then
                v465 = Primary;
            else
                v465 = Secondary;
            end;

            local v466, v467 = pushButton(p435, "Set_" .. i, "", v465, text2);
            v466.Position = UDim2.fromOffset(0, (i - 1) * (math_clamp_ret3 + v442));
            v466.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret3);
            v467.Visible = false;
            local Frame = Instance.new("Frame");
            Frame.Name = "Face";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.Parent = v466;
            Frame.Position = UDim2.fromOffset(0, u12);
            Frame.Size = UDim2.fromScale(1, 1);
            Frame.ZIndex = 7;
            local v468 = outfitSignature(v463);

            if v468 then
                local v469 = itemIcon(Frame, v468, math_min_ret);
                v469.AnchorPoint = Vector2.new(0, 0.5);
                v469.Position = UDim2.new(0, 10, 0.5, 0);
            else
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Empty";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = FONT or FONT;
                TextLabel.Text = "+";
                TextLabel.TextColor3 = Color3_fromRGB_ret2;
                TextLabel.TextSize = text2 + 6;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.ZIndex = 7;
                TextLabel.Parent = Frame;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel.AnchorPoint = Vector2.new(0, 0.5);
                TextLabel.Position = UDim2.new(0, 10, 0.5, 0);
                TextLabel.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
            end;

            local v470 = math_min_ret + 18;
            local v471;

            if v464 then
                v471 = Color3_new_ret;
            else
                v471 = Color3_fromRGB_ret;
            end;

            local v472 = text(Frame, "Name", "Set " .. i, v471, text2);
            v472.Position = UDim2.new(0, v470, 0.5, -text2);
            v472.Size = UDim2.new(1, -(v470 + 8), 0, text2 + 2);
            local v473;

            if v463 == nil then
                v473 = false;
            else
                v473 = OutfitSets.Matches(v463, Character);
            end;

            local v474 = v473 and "Wearing" or (not v463 and "Empty" or string.format("%d item%s", OutfitSets.Count(v463), OutfitSets.Count(v463) == 1 and "" or "s"));
            local v475;

            if v473 then
                v475 = Color3_fromRGB_ret3;
            elseif v463 then
                v475 = Color3_fromRGB_ret;
            else
                v475 = Color3_fromRGB_ret2;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Line";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI or FONT_MEDIUM;
            TextLabel.Text = v474;
            TextLabel.TextColor3 = v475;
            TextLabel.TextSize = math_max_ret2;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 7;
            TextLabel.Parent = Frame;
            TextLabel.Position = UDim2.new(0, v470, 0.5, 2);
            TextLabel.Size = UDim2.new(1, -(v470 + 8), 0, math_max_ret2 + 2);
            v466.Activated:Connect(function() -- Line: 2119
                -- upvalues: i (copy), u60 (ref), GameAudio (ref), u61 (ref), u82 (ref)
                local v476 = i;

                if u60 == v476 then
                    return;
                end;

                GameAudio.Play("Click");
                u60 = v476;
                u61 = nil;
                u82();
            end);
            local v477;

            if v464 and (u67 == "tab" and not GuiService.ReducedMotionEnabled) then
                GameConsole.ScaleTo(v466, 1, TweenInfo_new_ret4, 0.96);
                v477 = i;
            else
                v477 = i;
            end;
        end;
    else
        local math_floor_ret = math.floor((p437 - v442 * 4) / 5);
        v448 = math.clamp(math_floor_ret, 44, 64);
        local math_floor_ret2 = math.floor((p437 - v442 * (OutfitSets.MAX - 1)) / OutfitSets.MAX);

        for i = 1, OutfitSets.MAX do
            local v478 = v438[i];
            local v479;

            if v478 == nil then
                v479 = false;
            else
                v479 = OutfitSets.Matches(v478, Character);
            end;

            local v480 = tostring(i);
            local v481;

            if i == math_clamp_ret then
                v481 = Primary;
            elseif v479 then
                v481 = InventoryChrome.ButtonColors.Pressed;
            elseif v478 then
                v481 = Secondary;
            else
                v481 = Disabled;
            end;

            local v482 = pushButton(p435, "Set_" .. i, v480, v481, text2 + 2);
            v482.Position = UDim2.fromOffset((i - 1) * (math_floor_ret2 + v442), 0);
            v482.Size = UDim2.fromOffset(math_floor_ret2, 48);
            v482.Activated:Connect(function() -- Line: 2133
                -- upvalues: i (copy), u60 (ref), GameAudio (ref), u61 (ref), u82 (ref)
                local v483 = i;

                if u60 == v483 then
                    return;
                end;

                GameAudio.Play("Click");
                u60 = v483;
                u61 = nil;
                u82();
            end);
            local _ = i;
        end;

        v452 = v442 + 48;
        local math_floor_ret3 = math.floor(p437 * 0.62);
        v455 = math.clamp(math_floor_ret3, 190, 260);
        v454 = v452 + v455 + v442 + 44 + v442;
        math_max_ret = v454 + v448 * 2 + v442;
        v450 = p437;
        v453 = 5;
        v451 = 0;
        v449 = 0;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "OutfitStage";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p435;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_new_ret;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame;
    Frame.Position = UDim2.fromOffset(v449, v452);
    Frame.Size = UDim2.fromOffset(v450, v455);
    Frame.ClipsDescendants = true;
    Frame.ZIndex = 5;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3_fromRGB_ret15, Color3_fromRGB_ret16);
    UIGradient.Parent = Frame;
    local math_round_ret = math.round(v455 * 0.17);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Floor";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret17;
    Frame2.AnchorPoint = Vector2.new(0, 1);
    Frame2.Position = UDim2.fromScale(0, 1);
    Frame2.Size = UDim2.new(1, 0, 0, math_round_ret);
    Frame2.ZIndex = 6;
    local v484, v485 = Color3_fromRGB_ret16:Lerp(Color3_new_ret, 0.15);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Lip";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = v484;

    if v485 then
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, v485);
        UICorner2.Parent = Frame3;
    end;

    Frame3.Size = UDim2.new(1, 0, 0, 2);
    Frame3.ZIndex = 6;
    paintOutfitAvatar(u439);
    local v486 = math.min(v455 - math_round_ret - (text2 * 2 + 18), v450 * 0.8) / 32;
    local math_max_ret3 = math.max(2, v486);
    local v487 = u81;
    v487.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * math_max_ret3, TopianRig.CANVAS_PX * math_max_ret3);
    v487.Position = UDim2.new(0.5, 0, 1, -math_round_ret - math.round(math_max_ret3 * 16) + 2);
    v487.ZIndex = 8;
    v487.Parent = Frame;

    if u67 == "tab" and not GuiService.ReducedMotionEnabled then
        GameConsole.ScaleTo(v487, 1, TweenInfo_new_ret4, 0.92);
    end;

    local v488 = text(Frame, "SetName", "Set " .. math_clamp_ret, Color3_new_ret, text2 + 2);
    v488.Position = UDim2.fromOffset(12, 10);
    v488.Size = UDim2.new(1, -24, 0, text2 + 4);
    v488.ZIndex = 9;
    local v489 = u440 and "Wearing this set" or (not u439 and "Empty. Save what you\'re wearing." or string.format("%d item%s saved", OutfitSets.Count(u439), OutfitSets.Count(u439) == 1 and "" or "s"));
    local v490;

    if u440 then
        v490 = Color3_fromRGB_ret3;
    else
        v490 = Color3_fromRGB_ret;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "SetNote";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI or FONT_MEDIUM;
    TextLabel.Text = v489;
    TextLabel.TextColor3 = v490;
    TextLabel.TextSize = math_max_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame;
    TextLabel.Position = UDim2.fromOffset(12, text2 + 14 + 2);
    TextLabel.Size = UDim2.new(1, -24, 0, math_max_ret2 + 4);
    TextLabel.ZIndex = 9;
    local v491 = v445 ~= nil;

    if not v491 then
        v445 = v449;
    end;

    if v491 then
        v450 = v447;
    end;

    if not v491 then
        v446 = v452 + v455 + v442;
    end;

    local v492;

    if u439 then
        if v491 then
            v492 = math.floor((v450 - v442 * 2) / 3);
        else
            v492 = v441 and 96 or 84;
        end;
    else
        v492 = 0;
    end;

    local math_floor_ret = math.floor((v450 - v492 - v442 * (u439 and 2 or 1)) / 2);
    local u493;

    if u439 == nil then
        u493 = false;
    else
        u493 = not u440;
    end;

    local v494;

    if u493 then
        v494 = InventoryChrome.ButtonColors.Primary;
    else
        v494 = Disabled;
    end;

    local v495 = pushButton(p435, "Wear", u440 and "Worn" or "Wear", v494, text2);
    v495.Position = UDim2.fromOffset(v445, v446);
    v495.Size = UDim2.fromOffset(math_floor_ret, 44);
    v495.Activated:Connect(function() -- Line: 2201
        -- upvalues: u493 (copy), GameAudio (ref), u61 (ref), math_clamp_ret (copy), u54 (ref)
        if not u493 then
            return;
        end;

        GameAudio.Play("Click");
        u61 = nil;
        local v496 = math_clamp_ret;
        local v497 = u54;

        if v497 then
            v497("OutfitWear", v496, nil);
        end;
    end);
    local v498 = u61;
    local v499;

    if v498 == nil or (v498.kind ~= "save" or v498.index ~= math_clamp_ret) then
        v499 = false;
    else
        v499 = os.clock() - v498.at < 3;
    end;

    local v500;

    if v499 then
        v500 = InventoryChrome.ButtonColors.Danger;
    else
        v500 = Secondary3;
    end;

    local v501 = pushButton(p435, "Save", v499 and "Overwrite?" or (v491 and "Save" or "Save current"), v500, text2);
    v501.Position = UDim2.fromOffset(v445 + math_floor_ret + v442, v446);
    v501.Size = UDim2.fromOffset(math_floor_ret, 44);

    local function arm(p502: string) -- Line: 2213
        -- upvalues: math_clamp_ret (copy), u61 (ref), u82 (ref), u64 (ref), u56 (ref)
        local u503 = {
            kind = p502,
            index = math_clamp_ret,
            at = os.clock()
        };
        u61 = u503;
        u82();
        task.delay(3, function() -- Line: 2217
            -- upvalues: u61 (ref), u503 (copy), u64 (ref), u56 (ref), u82 (ref)
            if u61 == u503 then
                u61 = nil;

                if u64 and u56 == "outfits" then
                    u82();
                end;
            end;
        end);
    end;

    v501.Activated:Connect(function() -- Line: 2224
        -- upvalues: GameAudio (ref), u439 (copy), u440 (copy), math_clamp_ret (copy), u61 (ref), arm (copy), u54 (ref)
        GameAudio.Play("Click");

        if u439 and not u440 then
            local v504 = u61;
            local v505;

            if v504 == nil or (v504.kind ~= "save" or math_clamp_ret ~= v504.index) then
                v505 = false;
            else
                v505 = os.clock() - v504.at < 3;
            end;

            if not v505 then
                arm("save");

                return;
            end;
        end;

        u61 = nil;
        local v506 = math_clamp_ret;
        local v507 = u54;

        if v507 then
            v507("OutfitSave", v506, nil);
        end;
    end);

    if u439 then
        local v508 = u61;
        local v509;

        if v508 == nil or (v508.kind ~= "clear" or v508.index ~= math_clamp_ret) then
            v509 = false;
        else
            v509 = os.clock() - v508.at < 3;
        end;

        local v510;

        if v509 then
            v510 = InventoryChrome.ButtonColors.Danger;
        else
            v510 = Secondary3;
        end;

        local v511 = pushButton(p435, "Clear", v509 and "Sure?" or "Clear", v510, text2);
        v511.Position = UDim2.fromOffset(v445 + v450 - v492, v446);
        v511.Size = UDim2.fromOffset(v492, 44);
        v511.Activated:Connect(function() -- Line: 2240
            -- upvalues: GameAudio (ref), math_clamp_ret (copy), u61 (ref), arm (copy), u54 (ref)
            GameAudio.Play("Click");
            local v512 = u61;
            local v513;

            if v512 == nil or (v512.kind ~= "clear" or math_clamp_ret ~= v512.index) then
                v513 = false;
            else
                v513 = os.clock() - v512.at < 3;
            end;

            if not v513 then
                arm("clear");

                return;
            end;

            u61 = nil;
            local v514 = math_clamp_ret;
            local v515 = u54;

            if v515 then
                v515("OutfitClear", v514, nil);
            end;
        end);
    end;

    local v516 = u439 or (OutfitSets.Worn(Character) or {});

    for i, v in ipairs(OutfitSets.SLOTS) do
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Slot_" .. v;
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = p435;
        Frame4.BackgroundTransparency = 0;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret9;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 4);
        UICorner2.Parent = Frame4;
        Frame4.Position = UDim2.fromOffset(v451 + (i - 1) % v453 * (v448 + v443), v454 + (i - 1) // v453 * (v448 + v443));
        Frame4.Size = UDim2.fromOffset(v448, v448);
        Frame4.ZIndex = 5;
        local v517 = v516[v];

        if v517 then
            local math_floor_ret2 = math.floor(v448 / 5);
            local v518 = itemIcon(Frame4, v517, v448 - math.clamp(math_floor_ret2, 6, 12));
            v518.AnchorPoint = Vector2.new(0.5, 0.5);
            v518.Position = UDim2.fromScale(0.5, 0.5);

            if u439 and InventoryConfig.Count(LocalPlayer, v517) <= 0 then
                for _, descendant in ipairs(v518:GetDescendants()) do
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = 0.6;
                    end;
                end;

                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Missing";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.Parent = Frame4;
                Frame5.BackgroundTransparency = 0;
                Frame5.BackgroundColor3 = Color3_fromRGB_ret18;
                local UICorner3 = Instance.new("UICorner");
                UICorner3.CornerRadius = UDim.new(0, 8);
                UICorner3.Parent = Frame5;
                Frame5.AnchorPoint = Vector2.new(1, 0);
                Frame5.Position = UDim2.new(1, -3, 0, 3);
                Frame5.Size = UDim2.fromOffset(16, 16);
                Frame5.ZIndex = 9;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Bang";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT or FONT;
                TextLabel2.Text = "!";
                TextLabel2.TextColor3 = Color3_new_ret;
                TextLabel2.TextSize = 12;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 7;
                TextLabel2.Parent = Frame5;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel2.Size = UDim2.fromScale(1, 1);
                TextLabel2.ZIndex = 10;
            end;

            local v519 = ItemAtlas[v517];

            if v519 and v519.name then
                Frame4:SetAttribute("ItemName", v519.name);
            end;
        else
            local v520 = v448 < 44 and v == "AncesId" and "Art" or (OutfitSets.LABELS[v] or v);
            local v521 = v448 < 40 and 10 or math.max(10, text2 - 3);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "SlotName";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI or FONT_MEDIUM;
            TextLabel2.Text = v520;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
            TextLabel2.TextSize = v521;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 7;
            TextLabel2.Parent = Frame4;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.Size = UDim2.fromScale(1, 1);
            TextLabel2.ZIndex = 6;
        end;
    end;

    return math_max_ret;
end;

local function fadeIn(u522: userdata, u523: userdata) -- Line: 2294
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "BodyFade";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.Position = u523.Position;
    CanvasGroup.Size = u523.Size;
    CanvasGroup.ZIndex = u523.ZIndex;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = u522;
    local Position = u523.Position;
    u523.Position = UDim2.fromOffset(10, 0);
    u523.Parent = CanvasGroup;
    TweenService:Create(u523, TweenInfo_new_ret, {
        Position = UDim2.new()
    }):Play();
    local v524 = TweenService:Create(CanvasGroup, TweenInfo_new_ret, {
        GroupTransparency = 0
    });
    v524.Completed:Once(function() -- Line: 2309
        -- upvalues: CanvasGroup (copy), u522 (copy), u523 (copy), Position (copy)
        if CanvasGroup.Parent ~= u522 or u523.Parent ~= CanvasGroup then
            return;
        end;

        u523.Position = Position;
        u523.Parent = u522;
        CanvasGroup:Destroy();
    end);
    v524:Play();
end;

u82 = function() -- Line: 2318
    -- upvalues: u72 (ref), u71 (ref), u55 (ref), u69 (ref), u62 (ref), u63 (copy), u68 (copy), u75 (ref), u78 (ref), u81 (ref), measure (copy), DialogMotion (copy), Vector2_zero (ref), renderHeader (copy), u56 (ref), pushButton (copy), Primary (copy), Secondary (copy), sheetIcon (copy), u10 (copy), u12 (copy), u67 (ref), GuiService (copy), GameConsole (copy), TweenInfo_new_ret4 (copy), GameAudio (copy), u82 (ref), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), renderWorlds (copy), renderTitles (copy), renderAuraStudio (copy), renderOutfits (copy), renderCosmetics (copy), renderOverview (copy), RunService (copy), u64 (ref), fadeIn (copy)
    local v525 = u72;
    local v526 = u71;
    local v527 = u55;

    if not (v525 and (v526 and (u69 and v527))) then
        return;
    end;

    if u62 then
        u62:Disconnect();
        u62 = nil;
    end;

    table.clear(u63);
    local List = v525:FindFirstChild("List", true);

    if List then
        u68[List:GetAttribute("Tab")] = List.CanvasPosition;
    end;

    local v528 = u75;

    if v528 then
        v528.Parent = nil;
    end;

    local v529 = u78;

    if v529 then
        v529.Parent = nil;
    end;

    local v530 = u81;

    if v530 then
        v530.Parent = nil;
    end;

    v525:ClearAllChildren();
    local v531 = measure();
    local view = v531.view;
    local v532 = view.Y - v531.band;
    local v533 = v531.narrow and 6 or 18;
    local math_min_ret = math.min(view.X - v533 * 2, 1000);
    local math_min_ret2 = math.min(v532 - v533 * 2, 640);

    if not DialogMotion.IsAnimating(v526) then
        Vector2_zero = view;
        v526.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round(view.X / 2);
        local math_max_ret = math.max(view.Y / 2, v531.band + v533 + math_min_ret2 / 2);
        v526.Position = UDim2_fromOffset(math_round_ret, (math.round(math_max_ret)));
    end;

    local v534 = v531.narrow and 4 or 10;
    local v535 = math_min_ret - 8 - 11 - v534 * 2;
    local v536 = math_min_ret2 - 8 - 11 - v534 * 2;
    v525.Position = UDim2.fromOffset(v534 + 8, v534 + 8);
    v525.Size = UDim2.fromOffset(v535, v536);
    local v537;

    if v531.narrow then
        local math_round_ret = math.round(v536 * 0.36);
        v537 = math.clamp(math_round_ret, 92, 112);
    else
        v537 = 150;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Header";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v525;
    local v538 = v537 + (v535 < 520 and 50 or 0);
    Frame.Size = UDim2.fromOffset(v535, v538);
    Frame.ZIndex = 5;
    renderHeader(Frame, v527, v531, v535, v537);
    local v539 = v538 + (v531.narrow and 6 or 12);
    local v540 = 0;

    for _, v in ipairs(v527.titles) do
        if v.earned then
            v540 = v540 + 1;
        end;
    end;

    local v541 = v535 < 760;
    local v542 = {
        {
            key = "overview",
            label = "Overview",
            cell = 0
        },
        {
            key = "worlds",
            cell = 1,
            label = v541 and "Worlds" or "Worlds " .. #v527.owned
        },
        {
            key = "titles",
            cell = 2,
            label = v541 and "Titles" or string.format("Titles %d/%d", v540, #v527.titles)
        },
        {
            key = "auras",
            cell = 6,
            label = v541 and "Auras" or "Aura Cosmetics"
        },
        {
            key = "outfits",
            label = "Outfits",
            cell = 10
        },
        {
            key = "bubble",
            label = "Cosmetics",
            cell = 11
        }
    };
    local v543 = v541 and 4 or 6;
    local math_floor_ret = math.floor((v535 - v543 * (#v542 - 1)) / #v542);
    local v544 = v541 and 22 or 28;
    local v545 = math_floor_ret < 72;
    local v546;

    if v541 then
        v546 = math.max(11, v531.text - 2);
    else
        v546 = math.max(12, v531.text - 1);
    end;

    for i, v in ipairs(v542) do
        local v547 = v.key == u56;
        local v548;

        if v547 then
            v548 = Primary;
        else
            v548 = Secondary;
        end;

        local v549, v550 = pushButton(v525, "Tab_" .. v.key, v.label, v548, v546);
        v549.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + v543), v539);
        v549.Size = UDim2.fromOffset(math_floor_ret, 44);
        local v551 = sheetIcon(v549, u10, v.cell, v544);

        if v551 and v545 then
            v550.Text = "";
            v551.AnchorPoint = Vector2.new(0.5, 0.5);
            v551.Position = UDim2.new(0.5, 0, 0.5, u12);

            if v547 and (u67 == "tab" and not GuiService.ReducedMotionEnabled) then
                GameConsole.ScaleTo(v551, 1, TweenInfo_new_ret4, 0.7);
            end;
        elseif v551 then
            v551.AnchorPoint = Vector2.new(0, 0.5);
            v551.Position = UDim2.new(0, v541 and 6 or 8, 0.5, u12);
            v550.TextXAlignment = Enum.TextXAlignment.Left;
            local v552 = (v541 and 8 or 12) + v544;
            v550.Position = UDim2.fromOffset(v552, u12);
            v550.Size = UDim2.new(1, -(v552 + 6), 1, 0);

            if v547 and (u67 == "tab" and not GuiService.ReducedMotionEnabled) then
                GameConsole.ScaleTo(v551, 1, TweenInfo_new_ret4, 0.7);
            end;
        end;

        v549.Activated:Connect(function() -- Line: 2396
            -- upvalues: u56 (ref), v (copy), GameAudio (ref), u67 (ref), u82 (ref)
            if u56 == v.key then
                return;
            end;

            GameAudio.Play("Click");
            u56 = v.key;
            u67 = "tab";
            u82();
        end);
    end;

    local v553 = v539 + 44 + (v531.narrow and 4 or 8);
    local v554 = GameConsole.Box("ImageLabel", v525, "ListWell", Color3_fromRGB_ret5, 0.1);
    v554.Position = UDim2.fromOffset(0, v553);
    v554.Size = UDim2.fromOffset(v535, v536 - v553);
    v554.ZIndex = 4;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Body";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = v525;
    Frame2.Position = UDim2.fromOffset(14, v553 + 8 + 6);
    Frame2.Size = UDim2.fromOffset(v535 - 8 - 11 - 12, v536 - v553 - 8 - 11 - 12);
    Frame2.ClipsDescendants = true;
    Frame2.ZIndex = 5;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "List";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Size = UDim2.fromScale(1, 1);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame:SetAttribute("Tab", u56);
    ScrollingFrame.Parent = Frame2;
    local v555 = Frame2.Size.X.Offset - 12;
    local v556;

    if u56 == "worlds" then
        v556 = renderWorlds(ScrollingFrame, v527, v531, v555);
    elseif u56 == "titles" then
        v556 = renderTitles(ScrollingFrame, v527, v531, v555);
    elseif u56 == "auras" then
        v556 = renderAuraStudio(ScrollingFrame, v531, v555);
    elseif u56 == "outfits" then
        v556 = renderOutfits(ScrollingFrame, v531, v555);
    elseif u56 == "bubble" then
        v556 = renderCosmetics(ScrollingFrame, v531, v555);
    else
        v556 = renderOverview(ScrollingFrame, v527, v531, v555);
    end;

    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v556 + 4);

    if #u63 ~= 0 and not u62 then
        local u557 = 0;
        u62 = RunService.RenderStepped:Connect(function(p558) -- Line: 1423
            -- upvalues: u64 (ref), u62 (ref), u63 (ref), u557 (ref), GuiService (ref)
            if u64 then
                u557 = u557 + p558 * (GuiService.ReducedMotionEnabled and 0.55 or 1);

                for _, v in ipairs(u63) do
                    if v.image.Parent then
                        local v559 = math.floor(u557 * v.fps) % v.frames;
                        v.image.ImageRectOffset = Vector2.new(v559 % v.cols * v.size, v559 // v.cols * v.size);
                    end;
                end;

                return;
            end;

            if u62 then
                u62:Disconnect();
                u62 = nil;
            end;

            table.clear(u63);
        end);
    end;

    local v560 = u68[u56];

    if v560 and u67 ~= "tab" then
        ScrollingFrame.CanvasPosition = v560;
    end;

    if u67 == "tab" and not GuiService.ReducedMotionEnabled then
        fadeIn(v525, Frame2);
    end;

    u67 = nil;
end;

local function ensureGui() -- Line: 2447
    -- upvalues: u69 (ref), u53 (ref), Players (copy), Color3_fromRGB_ret11 (copy), u70 (ref), GameConsole (copy), Color3_fromRGB_ret4 (copy), u71 (ref), u72 (ref), u64 (ref), DialogMotion (copy), Vector2_zero (ref), u82 (ref), UserInputService (copy), u1 (copy), u56 (ref), OutfitSets (copy), SpecialPassConfig (copy), PlayerPolicy (copy), u65 (ref)
    if u69 then
        return;
    end;

    local u561 = u53 or Players.LocalPlayer:WaitForChild("PlayerGui");
    u53 = u561;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SelfProfileGui";
    ScreenGui.DisplayOrder = 41;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u561;
    u69 = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret11;
    Frame.BackgroundTransparency = 0.45;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ClipsDescendants = false;
    u70 = Frame;
    local u562 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret4, 0.3);
    u562.AnchorPoint = Vector2.new(0.5, 0.5);
    u562.Position = UDim2.fromScale(0.5, 0.5);
    u562.Active = true;
    u562.Visible = false;
    u562.ZIndex = 2;
    u71 = u562;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Content";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u562;
    Frame2.ZIndex = 3;
    u72 = Frame2;
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 2479
        -- upvalues: u64 (ref), DialogMotion (ref), u562 (copy), ScreenGui (copy), Vector2_zero (ref), u82 (ref)
        if u64 and (not DialogMotion.IsAnimating(u562) and ScreenGui.AbsoluteSize ~= Vector2_zero) then
            u82();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p563, p564) -- Line: 2486
        -- upvalues: u64 (ref), UserInputService (ref), u1 (ref)
        if not u64 then
            return;
        end;

        if p563.KeyCode == Enum.KeyCode.Escape or p563.KeyCode == Enum.KeyCode.ButtonB then
            if p564 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            u1.Close();
        end;
    end);

    for _, v in ipairs({ "BubbleSkins", "BubbleGrants", "BubbleBought", "BonfireUnlocks", "Emanator" }) do
        Players.LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 2495
            -- upvalues: u64 (ref), u56 (ref), u82 (ref)
            if u64 and (u56 == "bubble" or u56 == "auras") then
                u82();
            end;
        end);
    end;

    local u565 = false;

    local function redrawOutfits() -- Line: 2502
        -- upvalues: u64 (ref), u56 (ref), u565 (ref), u82 (ref)
        if not (u64 and (u56 == "outfits" and not u565)) then
            return;
        end;

        u565 = true;
        task.defer(function() -- Line: 2505
            -- upvalues: u565 (ref), u64 (ref), u56 (ref), u82 (ref)
            u565 = false;

            if u64 and u56 == "outfits" then
                u82();
            end;
        end);
    end;

    Players.LocalPlayer:GetAttributeChangedSignal(OutfitSets.ATTRIBUTE):Connect(redrawOutfits);
    Players.LocalPlayer.CharacterAdded:Connect(function(p566: userdata) -- Line: 2511, Name: watchOutfitCharacter
        -- upvalues: OutfitSets (ref), u64 (ref), u56 (ref), u565 (ref), u82 (ref)
        p566.AttributeChanged:Connect(function(p567) -- Line: 2512
            -- upvalues: OutfitSets (ref), u64 (ref), u56 (ref), u565 (ref), u82 (ref)
            if table.find(OutfitSets.SLOTS, p567) and (u64 and u56 == "outfits") then
                if u565 then
                    return;
                end;

                u565 = true;
                task.defer(function() -- Line: 2505
                    -- upvalues: u565 (ref), u64 (ref), u56 (ref), u82 (ref)
                    u565 = false;

                    if u64 and u56 == "outfits" then
                        u82();
                    end;
                end);
            end;
        end);
    end);

    if Players.LocalPlayer.Character then
        Players.LocalPlayer.Character.AttributeChanged:Connect(function(p568) -- Line: 2512
            -- upvalues: OutfitSets (ref), u64 (ref), u56 (ref), u565 (ref), u82 (ref)
            if table.find(OutfitSets.SLOTS, p568) and (u64 and u56 == "outfits") then
                if u565 then
                    return;
                end;

                u565 = true;
                task.defer(function() -- Line: 2505
                    -- upvalues: u565 (ref), u64 (ref), u56 (ref), u82 (ref)
                    u565 = false;

                    if u64 and u56 == "outfits" then
                        u82();
                    end;
                end);
            end;
        end);
    end;

    for _, v in ipairs({
        SpecialPassConfig.ATTRIBUTE,
        SpecialPassConfig.WAITING_ATTR,
        PlayerPolicy.ATTR.LOADED,
        PlayerPolicy.ATTR.PAID_RANDOM
    }) do
        Players.LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 2519
            -- upvalues: u64 (ref), u56 (ref), u82 (ref)
            if u64 and u56 == "overview" then
                u82();
            end;
        end);
    end;

    u561:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 2523
        -- upvalues: u64 (ref), u561 (copy), u65 (ref)
        if u64 and u561:GetAttribute("DialogOpen") ~= true then
            u65 = true;
            u561:SetAttribute("DialogOpen", true);
        end;
    end);
end;

function u1.Init(p569: userdata, p570: function) -- Line: 2531
    -- upvalues: u53 (ref), u54 (ref)
    u53 = p569;
    u54 = p570;
end;

function u1.Open(p571: table) -- Line: 2536
    -- upvalues: ensureGui (copy), u55 (ref), u69 (ref), u70 (ref), u71 (ref), u64 (ref), u66 (ref), u65 (ref), GameAudio (copy), u56 (ref), u68 (copy), u67 (ref), u82 (ref), DialogMotion (copy), Vector2_zero (ref), UserInputService (copy), u72 (ref), GuiService (copy)
    ensureGui();
    u55 = p571;
    local u572 = u69;
    local Parent = u572.Parent;
    local v573 = u70;
    local v574 = u71;
    local v575 = u64;
    u64 = true;
    u66 = u66 + 1;
    u572.Enabled = true;
    v573.Visible = true;

    if not v575 then
        if Parent:GetAttribute("DialogOpen") ~= true then
            u65 = true;
            Parent:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        u56 = "overview";
        table.clear(u68);
        u67 = "open";
    end;

    u82();

    if v575 then
        return;
    end;

    v574.Interactable = true;
    DialogMotion.Open(v574, {
        shadeAlpha = 0.45,
        shade = v573,

        onDone = function() -- Line: 2564, Name: onDone
            -- upvalues: u64 (ref), u572 (copy), Vector2_zero (ref), u82 (ref)
            if u64 and u572.AbsoluteSize ~= Vector2_zero then
                u82();
            end;
        end
    });
    local v576 = UserInputService.GamepadEnabled and u72:FindFirstChild("Tab_overview", true);

    if v576 then
        GuiService.SelectedObject = v576;
    end;
end;

function u1.Update(p577: table) -- Line: 2574
    -- upvalues: u55 (ref), u64 (ref), u82 (ref)
    u55 = p577;

    if u64 then
        u82();
    end;
end;

function u1.Close(p578: boolean?) -- Line: 2581
    -- upvalues: u64 (ref), u62 (ref), u63 (copy), u54 (ref), u69 (ref), GuiService (copy), u65 (ref), u66 (ref), u71 (ref), u70 (ref), DialogMotion (copy), GameAudio (copy)
    if not u64 then
        return;
    end;

    u64 = false;

    if u62 then
        u62:Disconnect();
        u62 = nil;
    end;

    table.clear(u63);
    local v579 = not p578 and u54;

    if v579 then
        v579("Close", nil, nil);
    end;

    local u580 = u69;

    if u580 then
        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u580) then
            GuiService.SelectedObject = nil;
        end;

        local Parent = u580.Parent;

        if u65 and Parent:GetAttribute("DialogVisible") ~= true then
            Parent:SetAttribute("DialogOpen", nil);
        end;

        u66 = u66 + 1;
        local u581 = u66;

        local function finish() -- Line: 2593
            -- upvalues: u66 (ref), u581 (copy), u64 (ref), u580 (copy)
            if u66 ~= u581 or u64 then
                return;
            end;

            u580.Enabled = false;
        end;

        local v582 = u71;
        local v583 = u70;

        if v582 then
            v582.Interactable = false;
            DialogMotion.Close(v582, {
                shade = v583
            }, finish);
        elseif u66 == u581 and not u64 then
            u580.Enabled = false;
        end;
    end;

    u65 = false;
    GameAudio.Play("DialogClose");
end;

function u1.IsOpen() -- Line: 2610
    -- upvalues: u64 (ref)
    return u64;
end;

return u1;