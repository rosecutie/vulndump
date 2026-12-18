-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local BonfireWearables = require(script_Parent.BonfireWearables);
local UpgradeItems = require(script_Parent.UpgradeItems);
local CarnivalTrack = require(script_Parent.CarnivalTrack);
local InventoryChrome = require(script_Parent.InventoryChrome);
local OptionsPanel = require(script_Parent.OptionsPanel);
local FisherLevels = require(script_Parent.FisherLevels);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local MoveCommand = require(script_Parent.MoveCommand);
local LevelRewardTable = require(script_Parent.LevelRewardTable);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local SpecialPassConfig = require(script_Parent.SpecialPassConfig);
local SurgeonLevels = require(script_Parent.SurgeonLevels);
local TopianNames = require(script_Parent.TopianNames);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local TowerConfig = require(script_Parent.TowerConfig);
local WelcomeGift = require(script_Parent.WelcomeGift);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local u2 = {
    pets = true,
    guide = true,
    mail = true,
    rewards = true,
    quests = true,
    events = true,
    store = true,
    redeem = true
};

local function holdsUpgradeable(p3: userdata) -- Line: 35
    -- upvalues: UpgradeItems (copy)
    return #UpgradeItems.Owned(p3) > 0;
end;

local function upgradeReady(p4: userdata) -- Line: 39
    -- upvalues: UpgradeItems (copy)
    return UpgradeItems.AnyReady(p4);
end;

local Color3_fromRGB_ret = Color3.fromRGB(31, 105, 132);
local Color3_fromRGB_ret2 = Color3.fromRGB(140, 191, 211);
local Color3_fromRGB_ret3 = Color3.fromRGB(196, 226, 238);

local function frame(p5: userdata, p6: string, p7, p8: number) -- Line: 46
    local Frame = Instance.new("Frame");
    Frame.Name = p6;
    Frame.BackgroundColor3 = p7;
    Frame.BackgroundTransparency = p8;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p5;

    return Frame;
end;

local function rounded(p9: userdata, p10) -- Line: 56
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p10;
    UICorner.Parent = p9;
end;

function v1.mount(u11: userdata, u12: userdata, p13: userdata, u14: userdata, u15: function, u16: function) -- Line: 62
    -- upvalues: ReplicatedStorage (copy), InventoryChrome (copy), GameConsole (copy), Color3_fromRGB_ret (copy), AssetImages (copy), TopianRig (copy), BonfireWearables (copy), TopianNames (copy), Color3_fromRGB_ret3 (copy), SpecialPassConfig (copy), Color3_fromRGB_ret2 (copy), ItemAtlas (copy), ItemIcon (copy), GuiService (copy), TweenService (copy), UpgradeItems (copy), LevelRewardTable (copy), SurgeonLevels (copy), FisherLevels (copy), CarnivalTrack (copy), PlayerPolicy (copy), WelcomeGift (copy), TowerConfig (copy), OptionsPanel (copy), UserInputService (copy), GameAudio (copy), WorldNames (copy), u2 (copy), script_Parent (copy), MoveCommand (copy)
    local Events = ReplicatedStorage:WaitForChild("Events");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WorldPauseMenu";
    ScreenGui.DisplayOrder = 16;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u12;
    local Color3_fromRGB_ret4 = Color3.fromRGB(4, 17, 25);
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame.BackgroundTransparency = 0.37;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = false;
    Frame.SelectionGroup = true;
    local Color3_fromRGB_ret5 = Color3.fromRGB(30, 106, 138);
    local Color3_fromRGB_ret6 = Color3.fromRGB(165, 227, 251);
    local Secondary = InventoryChrome.ButtonColors.Secondary;
    local Hover = InventoryChrome.ButtonColors.Hover;
    local Secondary2 = InventoryChrome.ButtonColors.Secondary;
    local Hover2 = InventoryChrome.ButtonColors.Hover;
    local Danger = InventoryChrome.ButtonColors.Danger;
    local Color3_fromRGB_ret7 = Color3.fromRGB(204, 42, 72);
    local TweenInfo_new_ret = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    local TweenInfo_new_ret2 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local TweenInfo_new_ret3 = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local Color3_fromRGB_ret8 = Color3.fromRGB(8, 30, 42);
    local Color3_fromRGB_ret9 = Color3.fromRGB(255, 218, 132);
    local ACCENT = GameConsole.ACCENT;
    local Color3_fromRGB_ret10 = Color3.fromRGB(19, 38, 12);
    local Color3_fromRGB_ret11 = Color3.fromRGB(184, 24, 56);
    local FONT = InventoryChrome.FONT;
    local FONT_SEMI = InventoryChrome.FONT_SEMI;
    local _ = InventoryChrome.FONT_MEDIUM;

    local function stroke(p17: userdata, p18, p19: number, p20: number?) -- Line: 106
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = p18;
        UIStroke.Thickness = p19;
        UIStroke.Transparency = p20 or 0;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = p17;

        return UIStroke;
    end;

    local function groupedNum(p21: number) -- Line: 116
        local string_format = string.format;
        local math_floor_ret = math.floor(p21);

        return string_format("%d", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
    end;

    local function sheetIcon(p22: userdata, p23: number, p24: number, p25: number, p26: string?) -- Line: 121
        -- upvalues: Color3_fromRGB_ret (ref), AssetImages (ref)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Icon";
        Frame2.BackgroundColor3 = Color3_fromRGB_ret;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = p22;
        Frame2.ZIndex = p25;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "SheetImage";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get(p26 or "phone_menu_icons.png");
        ImageLabel.ImageRectOffset = Vector2.new(p23 * 32, p24 * 32);
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.ZIndex = p25;
        ImageLabel.Parent = Frame2;

        return Frame2;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "PhoneDrawer";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.Visible = false;
    Frame2.ZIndex = 4;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "DrawerFader";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.Visible = false;
    CanvasGroup.ZIndex = 4;
    CanvasGroup.Parent = Frame;

    local function glassBox(p27: userdata, p28: string) -- Line: 152
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret5 (copy)
        local v29 = GameConsole.Box("ImageLabel", p27, p28, Color3_fromRGB_ret5, 0.32);
        v29.Active = true;
        v29.ZIndex = 4;
        local ChatFill = v29:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;
        end;

        return v29;
    end;

    local u30 = GameConsole.Box("ImageLabel", Frame2, "PhoneCard", Color3_fromRGB_ret5, 0.32);
    u30.Active = true;
    u30.ZIndex = 4;
    local ChatFill = u30:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 4;
    end;

    local u31 = GameConsole.Box("ImageLabel", Frame2, "UtilityRail", Color3_fromRGB_ret5, 0.32);
    u31.Active = true;
    u31.ZIndex = 4;
    local ChatFill2 = u31:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 4;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "PlayerCard";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame3.BackgroundTransparency = 0;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u30;
    Frame3.ClipsDescendants = true;
    Frame3.ZIndex = 5;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret6;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 0.2;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = Frame3;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "BannerArt";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("phone_banner.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Crop;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = Frame3;
    local Color3_fromRGB_ret12 = Color3.fromRGB(8, 28, 40);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Scrim";
    Frame4.BackgroundColor3 = Color3_fromRGB_ret12;
    Frame4.BackgroundTransparency = 0;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame3;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.ZIndex = 6;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.36), NumberSequenceKeypoint.new(0.55, 0.62), NumberSequenceKeypoint.new(1, 0.8) });
    UIGradient.Parent = Frame4;
    local Color3_fromRGB_ret13 = Color3.fromRGB(16, 56, 74);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "PortraitRing";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret13;
    Frame5.BackgroundTransparency = 0.15;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame3;
    Frame5.ClipsDescendants = true;
    Frame5.ZIndex = 7;
    local UDim_new_ret = UDim.new(1, 0);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = Frame5;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_fromRGB_ret6;
    UIStroke2.Thickness = 2;
    UIStroke2.Transparency = 0.1;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame5;
    local CanvasGroup2 = Instance.new("CanvasGroup");
    CanvasGroup2.Name = "Portrait";
    CanvasGroup2.BackgroundTransparency = 1;
    CanvasGroup2.BorderSizePixel = 0;
    CanvasGroup2.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup2.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup2.Size = UDim2.fromScale(0.9, 0.9);
    CanvasGroup2.ZIndex = 8;
    CanvasGroup2.Parent = Frame5;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Rig";
    Frame6.BackgroundColor3 = Color3_fromRGB_ret;
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = CanvasGroup2;
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    local Part = Instance.new("Part");
    Part.Name = "PhonePortraitRoot";
    local u32 = TopianRig.new(Part);
    u32.shadowGui.Enabled = false;
    u32:MountToCanvas(Frame6);
    local u33 = {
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

    local function paintPortrait() -- Line: 223
        -- upvalues: u11 (copy), u32 (copy), u33 (copy), Frame6 (copy), BonfireWearables (ref)
        local u34 = u11.Character or u11;

        local function numAttr(p35: string) -- Line: 225
            -- upvalues: u34 (copy), u11 (ref)
            local Attribute = u34:GetAttribute(p35);

            if typeof(Attribute) ~= "number" then
                Attribute = u11:GetAttribute(p35);
            end;

            return typeof(Attribute) ~= "number" and 0 or Attribute;
        end;

        local function colAttr(p36: string) -- Line: 230
            -- upvalues: u34 (copy), u11 (ref)
            local Attribute = u34:GetAttribute(p36);

            if typeof(Attribute) ~= "Color3" then
                Attribute = u11:GetAttribute(p36);
            end;

            if typeof(Attribute) == "Color3" then
                return Attribute;
            end;

            return nil;
        end;

        local Attribute = u34:GetAttribute("SkinId");

        if typeof(Attribute) ~= "number" then
            Attribute = u11:GetAttribute("SkinId");
        end;

        u32:SetSkinColor(typeof(Attribute) ~= "number" and 0 or Attribute);
        local Attribute2 = u34:GetAttribute("RoleSkin");

        if typeof(Attribute2) ~= "number" then
            Attribute2 = u11:GetAttribute("RoleSkin");
        end;

        if u32.SetRoleSkin then
            if typeof(Attribute2) ~= "number" then
                Attribute2 = nil;
            end;

            u32:SetRoleSkin(Attribute2);
        end;

        for _, v in ipairs(u33) do
            v.equip(u32, 0);
            local slot = v.slot;
            local Attribute3 = u34:GetAttribute(slot);

            if typeof(Attribute3) ~= "number" then
                Attribute3 = u11:GetAttribute(slot);
            end;

            local v37 = typeof(Attribute3) ~= "number" and 0 or Attribute3;

            if v37 ~= 0 then
                v.equip(u32, v37);
            end;
        end;

        local ApplyPose = u32.ApplyPose;
        local v38 = {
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
        local Attribute3 = u34:GetAttribute("HairColor");

        if typeof(Attribute3) ~= "Color3" then
            Attribute3 = u11:GetAttribute("HairColor");
        end;

        if typeof(Attribute3) ~= "Color3" then
            Attribute3 = nil;
        end;

        v38.hairColor = Attribute3;
        local Attribute4 = u34:GetAttribute("EyeColor");

        if typeof(Attribute4) ~= "Color3" then
            Attribute4 = u11:GetAttribute("EyeColor");
        end;

        if typeof(Attribute4) ~= "Color3" then
            Attribute4 = nil;
        end;

        v38.eyeColor = Attribute4;
        local Attribute5 = u34:GetAttribute("PlaymodTint");

        if typeof(Attribute5) ~= "Color3" then
            Attribute5 = u11:GetAttribute("PlaymodTint");
        end;

        if typeof(Attribute5) ~= "Color3" then
            Attribute5 = nil;
        end;

        v38.playmodTint = Attribute5;
        pcall(ApplyPose, u32, v38);
        u32:MountToCanvas(Frame6);
        local ApplyStaticToRig = BonfireWearables.ApplyStaticToRig;
        local Attribute6 = u34:GetAttribute("HatId");

        if typeof(Attribute6) ~= "number" then
            Attribute6 = u11:GetAttribute("HatId");
        end;

        local v39 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
        local Attribute7 = u34:GetAttribute("BackId");

        if typeof(Attribute7) ~= "number" then
            Attribute7 = u11:GetAttribute("BackId");
        end;

        ApplyStaticToRig(u32, Frame6, v39, typeof(Attribute7) ~= "number" and 0 or Attribute7, false);
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "PlayerName";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.RichText = true;
    TextLabel.Text = TopianNames.RenderColored(TopianNames.Display(u11));
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel);
    local Color3_fromRGB_ret14 = Color3.fromRGB(8, 28, 40);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "WorldPill";
    Frame7.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame7.BackgroundTransparency = 0.38;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = Frame3;
    Frame7.ZIndex = 7;
    local UDim_new_ret2 = UDim.new(0, 4);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = Frame7;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "WorldName";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI;
    TextLabel2.Text = "";
    TextLabel2.TextColor3 = Color3_fromRGB_ret3;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.Position = UDim2.fromOffset(8, 0);
    TextLabel2.Size = UDim2.new(1, -16, 1, 0);
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = Frame7;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "SpecialPassPill";
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.BackgroundColor3 = Color3.fromRGB(14, 28, 46);
    ImageButton.BackgroundTransparency = 0.16;
    ImageButton.BorderSizePixel = 0;
    ImageButton.Visible = false;
    ImageButton.ZIndex = 8;
    ImageButton.Parent = Frame3;
    local UDim_new_ret3 = UDim.new(0, 4);
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim_new_ret3;
    UICorner3.Parent = ImageButton;
    local Color3_fromRGB_ret15 = Color3.fromRGB(245, 196, 105);
    local UIStroke3 = Instance.new("UIStroke");
    UIStroke3.Color = Color3_fromRGB_ret15;
    UIStroke3.Thickness = 1;
    UIStroke3.Transparency = 0.25;
    UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke3.Parent = ImageButton;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Icon";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.BorderSizePixel = 0;
    ImageLabel2.Image = AssetImages.Get(SpecialPassConfig.ICON_IMAGE);
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel2.ZIndex = 9;
    ImageLabel2.Parent = ImageButton;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Duration";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextColor3 = Color3_fromRGB_ret9;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 9;
    TextLabel3.Parent = ImageButton;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "LevelLabel";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "Level 1";
    TextLabel4.TextColor3 = ACCENT;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.ZIndex = 7;
    TextLabel4.Parent = Frame3;
    InventoryChrome.Shadow(TextLabel4);
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "XPLabel";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_SEMI;
    TextLabel5.Text = "0 / 72 XP";
    TextLabel5.TextColor3 = Color3.fromRGB(224, 244, 250);
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel5.ZIndex = 7;
    TextLabel5.Parent = Frame3;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "XPWell";
    Frame8.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame8.BackgroundTransparency = 0.15;
    Frame8.BorderSizePixel = 0;
    Frame8.Parent = Frame3;
    Frame8.ZIndex = 7;
    local UDim_new_ret4 = UDim.new(1, 0);
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim_new_ret4;
    UICorner4.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "XPFill";
    Frame9.BackgroundColor3 = ACCENT;
    Frame9.BackgroundTransparency = 0;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = Frame8;
    Frame9.Size = UDim2.fromScale(0, 1);
    Frame9.ZIndex = 8;
    local UDim_new_ret5 = UDim.new(1, 0);
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim_new_ret5;
    UICorner5.Parent = Frame9;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Color = ColorSequence.new(Color3.fromRGB(142, 224, 72), Color3.fromRGB(218, 255, 130));
    UIGradient2.Parent = Frame9;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "TileScroll";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame.Parent = u30;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIGridLayout.FillDirectionMaxCells = 3;
    UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
    UIGridLayout.Parent = ScrollingFrame;

    local function drawDrawerIcon(p40: userdata, p41: table, p42: number) -- Line: 379
        -- upvalues: sheetIcon (copy), Color3_fromRGB_ret (ref), AssetImages (ref), ItemAtlas (ref), ItemIcon (ref)
        if p41.kind == "sheet" then
            return sheetIcon(p40, p41.x, p41.y, p42, p41.image);
        end;

        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Icon";
        Frame10.BackgroundColor3 = Color3_fromRGB_ret;
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.Parent = p40;
        Frame10.ZIndex = p42;

        if p41.kind ~= "image" then
            local v43 = ItemAtlas[p41.id];

            if v43 then
                ItemIcon.Draw(Frame10, v43, UDim2.fromScale(1, 1));
            end;

            for _, descendant in ipairs(Frame10:GetDescendants()) do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = p42;
                end;
            end;

            return Frame10;
        end;

        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = AssetImages.Get(p41.name);
        ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel3.ScaleType = Enum.ScaleType.Fit;
        ImageLabel3.Size = UDim2.fromScale(1, 1);
        ImageLabel3.ZIndex = p42;
        ImageLabel3.Parent = Frame10;

        return Frame10;
    end;

    local function drawerButton(p44: userdata, p45: string, u46, u47) -- Line: 406
        -- upvalues: AssetImages (ref), GuiService (ref), TweenService (ref), GameConsole (ref)
        local ImageButton2 = Instance.new("ImageButton");
        ImageButton2.Name = p45;
        ImageButton2.BackgroundTransparency = 1;
        ImageButton2.AutoButtonColor = false;
        ImageButton2.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageButton2.ImageColor3 = u46;
        ImageButton2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageButton2.ScaleType = Enum.ScaleType.Slice;
        ImageButton2.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageButton2.Selectable = true;
        ImageButton2.ZIndex = 5;
        ImageButton2.Parent = p44;

        local function paint(p48: boolean) -- Line: 419
            -- upvalues: u47 (copy), u46 (copy), GuiService (ref), ImageButton2 (copy), TweenService (ref)
            local v49;

            if p48 then
                v49 = u47;
            else
                v49 = u46;
            end;

            if GuiService.ReducedMotionEnabled then
                ImageButton2.ImageColor3 = v49;

                return;
            end;

            TweenService:Create(ImageButton2, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {
                ImageColor3 = v49
            }):Play();
        end;

        ImageButton2.MouseEnter:Connect(function() -- Line: 427
            -- upvalues: paint (copy)
            paint(true);
        end);
        ImageButton2.MouseLeave:Connect(function() -- Line: 428
            -- upvalues: paint (copy)
            paint(false);
        end);
        ImageButton2.SelectionGained:Connect(function() -- Line: 429
            -- upvalues: paint (copy)
            paint(true);
        end);
        ImageButton2.SelectionLost:Connect(function() -- Line: 430
            -- upvalues: paint (copy)
            paint(false);
        end);
        GameConsole.Pressable(ImageButton2);

        return ImageButton2;
    end;

    local u50 = {};
    local u51 = {};

    for i, v in ipairs({
        {
            key = "pets",
            label = "Pets",
            icon = {
                kind = "image",
                name = "pet_menu_button.png"
            }
        },
        {
            key = "guide",
            label = "Guide",
            icon = {
                kind = "image",
                name = "lantern_icon.png"
            }
        },
        {
            key = "mail",
            label = "Mail",
            icon = {
                kind = "sheet",
                image = "mail_icons.png",
                x = 0,
                y = 0
            }
        },
        {
            key = "rewards",
            label = "Rewards",
            icon = {
                kind = "item",
                id = 1390
            }
        },
        {
            key = "quests",
            label = "Quests",
            icon = {
                kind = "sheet",
                x = 3,
                y = 1
            }
        },
        {
            key = "events",
            label = "Events",
            icon = {
                kind = "image",
                name = "events_icon.png"
            }
        },
        {
            key = "growpedia",
            label = "Growpedia",
            icon = {
                kind = "item",
                id = 6336
            }
        },
        {
            key = "achievements",
            label = "Achieved",
            icon = {
                kind = "sheet",
                x = 0,
                y = 1
            }
        },
        {
            key = "store",
            label = "Store",
            icon = {
                kind = "sheet",
                x = 1,
                y = 1
            }
        },
        {
            key = "redeem",
            label = "Redeem",
            icon = {
                kind = "item",
                id = 1898
            }
        },
        {
            key = "upgrade",
            label = "Exclusive",
            icon = {
                kind = "item",
                id = UpgradeItems.FAMILIES[1].ids[1]
            }
        },
        {
            key = "suggest",
            label = "Suggest",
            icon = {
                kind = "item",
                id = 660
            }
        },
        {
            key = "help",
            label = "Help",
            icon = {
                kind = "sheet",
                x = 2,
                y = 1
            }
        }
    }) do
        local v52 = "Cell_" .. v.key;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = v52;
        Frame10.BackgroundColor3 = Color3_fromRGB_ret;
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.Parent = ScrollingFrame;
        Frame10.LayoutOrder = i;
        Frame10.ZIndex = 5;
        local v53 = drawerButton(Frame10, "Tile_" .. v.key, Secondary, Hover);
        v53.AnchorPoint = Vector2.new(0.5, 0.5);
        v53.Position = UDim2.fromScale(0.5, 0.5);
        v53.Size = UDim2.fromScale(1, 1);
        local v54 = drawDrawerIcon(v53, v.icon, 7);
        local TextLabel6 = Instance.new("TextLabel");
        TextLabel6.Name = "Label";
        TextLabel6.BackgroundTransparency = 1;
        TextLabel6.FontFace = FONT_SEMI;
        TextLabel6.Text = v.label;
        TextLabel6.TextColor3 = InventoryChrome.ButtonColors.Text;
        TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel6.ZIndex = 7;
        TextLabel6.Parent = v53;
        InventoryChrome.Shadow(TextLabel6);
        local v55 = v.key == "mail";
        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.Name = "Badge";
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = AssetImages.Get("gui_box_upwhite.png");
        local v56;

        if v55 then
            v56 = Color3_fromRGB_ret11;
        else
            v56 = ACCENT;
        end;

        ImageLabel3.ImageColor3 = v56;
        ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel3.ScaleType = Enum.ScaleType.Slice;
        ImageLabel3.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageLabel3.AnchorPoint = Vector2.new(1, 0);
        ImageLabel3.Position = UDim2.new(1, -4, 0, 3);
        ImageLabel3.Size = UDim2.fromOffset(25, 23);
        ImageLabel3.Visible = false;
        ImageLabel3.ZIndex = 8;
        ImageLabel3.Parent = v53;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Count";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.FontFace = FONT;
        local v57;

        if v55 then
            v57 = Color3.new(1, 1, 1);
        else
            v57 = Color3_fromRGB_ret10;
        end;

        TextLabel7.TextColor3 = v57;
        TextLabel7.TextStrokeTransparency = 1;
        TextLabel7.TextSize = 14;
        TextLabel7.Position = UDim2.fromOffset(-1, -2);
        TextLabel7.Size = UDim2.fromScale(1, 1);
        TextLabel7.ZIndex = 9;
        TextLabel7.Parent = ImageLabel3;
        local v58 = {
            key = v.key,
            button = v53,
            icon = v54,
            caption = TextLabel6,
            chip = ImageLabel3,
            count = TextLabel7
        };
        table.insert(u50, v58);
        u51[v.key] = v58;
    end;

    local function railButton(p59: string, p60: string?, p61, p62, p63: number, p64: number) -- Line: 514
        -- upvalues: drawerButton (copy), u31 (copy), sheetIcon (copy), FONT_SEMI (copy), InventoryChrome (ref)
        local v65 = drawerButton(u31, p59, p61, p62);
        local v66 = sheetIcon(v65, p63, p64, 7);
        local v67;

        if p60 then
            v67 = Instance.new("TextLabel");
            v67.Name = "Caption";
            v67.BackgroundTransparency = 1;
            v67.FontFace = FONT_SEMI;
            v67.Text = p60;
            v67.TextColor3 = Color3.new(1, 1, 1);
            v67.TextXAlignment = Enum.TextXAlignment.Center;
            v67.TextTruncate = Enum.TextTruncate.AtEnd;
            v67.ZIndex = 7;
            v67.Parent = v65;
            InventoryChrome.Shadow(v67);
        else
            v67 = nil;
        end;

        return v65, v67, v66;
    end;

    local u68 = drawerButton(u31, "Close", Secondary2, Hover2);
    local u69 = sheetIcon(u68, 0, 0, 7);
    local u70, u71, u72 = railButton("Options", "Options", Secondary2, Hover2, 1, 0);
    local u73, u74, u75 = railButton("Respawn", "Spawn", Secondary2, Hover2, 2, 0);
    local Secondary3 = InventoryChrome.ButtonColors.Secondary;
    local u76 = drawerButton(u31, "Morph", Secondary3, InventoryChrome.ButtonColors.Hover);
    local u77 = drawDrawerIcon(u76, {
        kind = "item",
        id = 17276
    }, 7);
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Caption";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT_SEMI;
    TextLabel6.Text = "Morph";
    TextLabel6.TextColor3 = Color3.new(1, 1, 1);
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 7;
    TextLabel6.Parent = u76;
    InventoryChrome.Shadow(TextLabel6);
    u76.Visible = false;
    local u78, u79, u80 = railButton("Exit", "Exit", Danger, Color3_fromRGB_ret7, 3, 0);
    local u81 = 28;
    local u82 = 16;

    local function sizeDrawerChip(p83: table) -- Line: 557
        -- upvalues: u81 (ref), u82 (ref)
        local v84;

        if #p83.count.Text >= 2 then
            v84 = math.round(u81 * 1.28);
        else
            v84 = u81;
        end;

        p83.chip.Size = UDim2.fromOffset(v84, u81);
        p83.count.TextSize = u82;
    end;

    local function setDrawerBadge(p85: string, p86: number) -- Line: 564
        -- upvalues: u51 (copy), u81 (ref), u82 (ref)
        local v87 = u51[p85];

        if not v87 then
            return;
        end;

        v87.chip.Visible = p86 > 0;
        v87.count.Text = p86 > 9 and "9+" or tostring(p86);
        local v88;

        if #v87.count.Text >= 2 then
            v88 = math.round(u81 * 1.28);
        else
            v88 = u81;
        end;

        v87.chip.Size = UDim2.fromOffset(v88, u81);
        v87.count.TextSize = u82;
    end;

    local function paintDrawerState() -- Line: 572
        -- upvalues: TextLabel (copy), TopianNames (ref), u11 (copy), paintPortrait (copy), LevelRewardTable (ref), TextLabel4 (copy), Color3_fromRGB_ret9 (copy), TextLabel5 (copy), Frame9 (copy), ACCENT (copy), groupedNum (copy), SurgeonLevels (ref), FisherLevels (ref), CarnivalTrack (ref), SpecialPassConfig (ref), PlayerPolicy (ref), ImageButton (copy), Frame3 (copy), TextLabel3 (copy), UIStroke3 (copy), WelcomeGift (ref), TowerConfig (ref), u51 (copy), u81 (ref), u82 (ref)
        TextLabel.Text = TopianNames.RenderColored(TopianNames.Display(u11));
        paintPortrait();
        local v89 = LevelRewardTable.Reached(u11) or 1;
        local v90 = LevelRewardTable.StepXP(v89);
        local Attribute = u11:GetAttribute("LevelXP");
        local v91;

        if typeof(Attribute) == "number" then
            local math_floor_ret = math.floor(Attribute);
            v91 = math.max(0, math_floor_ret);
        else
            v91 = 0;
        end;

        TextLabel4.Text = "Level " .. tostring(v89);

        if v90 <= 0 then
            TextLabel4.TextColor3 = Color3_fromRGB_ret9;
            TextLabel5.Text = "MAX LEVEL";
            TextLabel5.TextColor3 = Color3_fromRGB_ret9;
            Frame9.Size = UDim2.fromScale(1, 1);
        else
            TextLabel4.TextColor3 = ACCENT;
            local math_clamp_ret = math.clamp(v91, 0, v90);
            TextLabel5.Text = string.format("%s / %s XP", groupedNum(math_clamp_ret), groupedNum(v90));
            TextLabel5.TextColor3 = Color3.fromRGB(224, 244, 250);
            Frame9.Size = UDim2.fromScale(math.clamp(math_clamp_ret / v90, 0, 1), 1);
        end;

        local Attribute2 = u11:GetAttribute(SurgeonLevels.WAITING_ATTRIBUTE);
        local Attribute3 = u11:GetAttribute(FisherLevels.WAITING_ATTRIBUTE);
        local Attribute4 = u11:GetAttribute(CarnivalTrack.WAITING_ATTRIBUTE);
        local Attribute5 = u11:GetAttribute("ChefRewardsWaiting");
        local Attribute6 = u11:GetAttribute("GhostRewardsWaiting");
        local Attribute7 = u11:GetAttribute("GoalsWaiting");
        local Attribute8 = u11:GetAttribute("RoleQuestWaiting");
        local Attribute9 = u11:GetAttribute("OrdersWaiting");
        local Attribute10 = u11:GetAttribute("TrainingWaiting");
        local Attribute11 = u11:GetAttribute("RookieWaiting");
        local Attribute12 = u11:GetAttribute("FishingCupWaiting");
        local v92 = LevelRewardTable.Waiting(u11) + (typeof(Attribute2) ~= "number" and 0 or math.max(0, Attribute2)) + (typeof(Attribute3) ~= "number" and 0 or math.max(0, Attribute3)) + (typeof(Attribute4) ~= "number" and 0 or math.max(0, Attribute4)) + (typeof(Attribute5) ~= "number" and 0 or math.max(0, Attribute5)) + (typeof(Attribute6) ~= "number" and 0 or math.max(0, Attribute6));
        local v93 = (typeof(Attribute7) ~= "number" and 0 or math.max(0, Attribute7)) + (typeof(Attribute8) ~= "number" and 0 or math.max(0, Attribute8)) + (typeof(Attribute9) ~= "number" and 0 or math.max(0, Attribute9));
        local v94 = typeof(Attribute10) ~= "number" and 0 or math.max(0, Attribute10);
        local Attribute13 = u11:GetAttribute(SpecialPassConfig.WAITING_ATTR);
        local v95 = PlayerPolicy.IsPaidRandomRestricted(u11);
        local v96 = (v95 or typeof(Attribute13) ~= "number") and 0 or math.max(0, Attribute13);
        local v97 = SpecialPassConfig.Parse(u11:GetAttribute(SpecialPassConfig.ATTRIBUTE));
        local Today = SpecialPassConfig.Today;
        local ServerTimeNow = workspace:GetServerTimeNow();
        local v98 = Today((math.floor(ServerTimeNow)));
        local v99 = SpecialPassConfig.DaysLeft(v97, v98);
        local v100 = not v95 and v99 > 0;
        ImageButton.Visible = v100;

        if v100 then
            local v101;

            if Frame3.AbsoluteSize.X > 0 then
                v101 = Frame3.AbsoluteSize.X < 360;
            else
                v101 = false;
            end;

            local v102;

            if v101 then
                v102 = string.format("%dd", v99);
            else
                v102 = string.format("%dd left", v99);
            end;

            TextLabel3.Text = v102;
            TextLabel3.TextColor3 = Color3_fromRGB_ret9;
            UIStroke3.Color = Color3.fromRGB(245, 196, 105);
            UIStroke3.Transparency = 0.25;
        end;

        local v103 = WelcomeGift.Waiting(u11:GetAttribute(WelcomeGift.ATTRIBUTE)) + (typeof(Attribute11) ~= "number" and 0 or math.max(0, Attribute11)) + (typeof(Attribute12) ~= "number" and 0 or math.max(0, Attribute12));
        local Claimable = TowerConfig.Claimable;
        local Parse = TowerConfig.Parse;
        local Attribute14 = u11:GetAttribute(TowerConfig.ATTRIBUTE);
        local Cycle = TowerConfig.Cycle;
        local ServerTimeNow2 = workspace:GetServerTimeNow();
        local v104 = v103 + Claimable(Parse(Attribute14, Cycle((math.floor(ServerTimeNow2))))) + (u11:GetAttribute("CalendarWaiting") == 1 and 1 or 0) + v96;
        local Attribute15 = u11:GetAttribute("MailUnread");
        local v105;

        if typeof(Attribute15) == "number" and Attribute15 == Attribute15 then
            local math_floor_ret = math.floor(Attribute15);
            v105 = math.max(0, math_floor_ret);
        else
            v105 = 0;
        end;

        local Attribute16 = u11:GetAttribute("MailUnclaimed");
        local v106;

        if typeof(Attribute16) == "number" and Attribute16 == Attribute16 then
            local math_floor_ret = math.floor(Attribute16);
            v106 = math.max(0, math_floor_ret);
        else
            v106 = 0;
        end;

        local mail = u51.mail;

        if mail then
            local SheetImage = mail.icon:FindFirstChild("SheetImage");

            if SheetImage and SheetImage:IsA("ImageLabel") then
                SheetImage.ImageRectOffset = Vector2.new((v106 > 0 and 1 or 0) * 32, 0);
            end;
        end;

        local mail2 = u51.mail;

        if mail2 then
            mail2.chip.Visible = v105 > 0;
            mail2.count.Text = v105 > 9 and "9+" or tostring(v105);
            local v107;

            if #mail2.count.Text >= 2 then
                v107 = math.round(u81 * 1.28);
            else
                v107 = u81;
            end;

            mail2.chip.Size = UDim2.fromOffset(v107, u81);
            mail2.count.TextSize = u82;
        end;

        local guide = u51.guide;

        if guide then
            guide.chip.Visible = v94 > 0;
            guide.count.Text = v94 > 9 and "9+" or tostring(v94);
            local v108;

            if #guide.count.Text >= 2 then
                v108 = math.round(u81 * 1.28);
            else
                v108 = u81;
            end;

            guide.chip.Size = UDim2.fromOffset(v108, u81);
            guide.count.TextSize = u82;
        end;

        local rewards = u51.rewards;

        if rewards then
            rewards.chip.Visible = v92 > 0;
            rewards.count.Text = v92 > 9 and "9+" or tostring(v92);
            local v109;

            if #rewards.count.Text >= 2 then
                v109 = math.round(u81 * 1.28);
            else
                v109 = u81;
            end;

            rewards.chip.Size = UDim2.fromOffset(v109, u81);
            rewards.count.TextSize = u82;
        end;

        local quests = u51.quests;

        if quests then
            quests.chip.Visible = v93 > 0;
            quests.count.Text = v93 > 9 and "9+" or tostring(v93);
            local v110;

            if #quests.count.Text >= 2 then
                v110 = math.round(u81 * 1.28);
            else
                v110 = u81;
            end;

            quests.chip.Size = UDim2.fromOffset(v110, u81);
            quests.count.TextSize = u82;
        end;

        local events = u51.events;

        if not events then
            return;
        end;

        events.chip.Visible = v104 > 0;
        events.count.Text = v104 > 9 and "9+" or tostring(v104);
        local v111;

        if #events.count.Text >= 2 then
            v111 = math.round(u81 * 1.28);
        else
            v111 = u81;
        end;

        events.chip.Size = UDim2.fromOffset(v111, u81);
        events.count.TextSize = u82;
    end;

    local u112 = {
        close = function() -- Line: 663, Name: close
        end,

        back = function() -- Line: 663, Name: back
        end
    };
    local u113 = OptionsPanel.new(Frame, {
        player = u11,
        warp = u14,

        onClose = function() -- Line: 667, Name: onClose
            -- upvalues: u112 (copy)
            u112.back();
        end,

        onArrangeHud = function() -- Line: 668, Name: onArrangeHud
            -- upvalues: u112 (copy), u12 (copy)
            u112.close(true, true);
            u12:SetAttribute("EditHudLayout", true);
        end,

        onArrangeTouch = function() -- Line: 672, Name: onArrangeTouch
            -- upvalues: u112 (copy), u12 (copy)
            u112.close(true, true);
            u12:SetAttribute("EditTouchLayout", true);
        end,

        onCommands = function() -- Line: 676, Name: onCommands
            -- upvalues: u112 (copy), Events (copy)
            u112.close(true, true);
            local ChatCommand = Events:FindFirstChild("ChatCommand");

            if ChatCommand and ChatCommand:IsA("RemoteEvent") then
                ChatCommand:FireServer("/help");
            end;
        end
    });
    local UDim2_new_ret = UDim2.new();
    local u114 = nil;

    local function layoutPhoneDrawer() -- Line: 685
        -- upvalues: ScreenGui (copy), GuiService (ref), UDim2_new_ret (ref), Frame2 (copy), CanvasGroup (copy), u114 (ref), u30 (copy), u31 (copy), Frame3 (copy), Frame5 (copy), Frame6 (copy), TopianRig (ref), TextLabel (copy), ImageButton (copy), Frame7 (copy), TextLabel2 (copy), ImageLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), TextLabel5 (copy), Frame8 (copy), ScrollingFrame (copy), UIGridLayout (copy), u81 (ref), u82 (ref), u50 (copy), u68 (copy), u69 (copy), u76 (copy), u70 (copy), u71 (copy), u72 (copy), u73 (copy), u74 (copy), u75 (copy), TextLabel6 (copy), u77 (copy), u78 (copy), u79 (copy), u80 (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 80 or AbsoluteSize.Y < 80 then
            return;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v115 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v115);
        local math_max_ret = math.max(0, math_round_ret);
        local math_max_ret2 = math.max(220, AbsoluteSize.Y - math_max_ret);
        local v116 = math_max_ret2 < 460 and true or AbsoluteSize.X < 740;
        local v117 = v116 and 4 or 14;
        local math_round_ret2 = math.round(AbsoluteSize.X * 0.34);
        local math_clamp_ret = math.clamp(math_round_ret2, 460, 540);
        local v118;

        if v116 then
            v118 = 76;
        else
            local math_round_ret3 = math.round(math_clamp_ret * 0.195);
            v118 = math.clamp(math_round_ret3, 92, 106);
        end;

        local v119 = v116 and 6 or 10;

        if v116 then
            math_clamp_ret = math.min(AbsoluteSize.X - v118 - v119 - v117 * 2, 376);
        end;

        local math_max_ret3 = math.max(240, math_clamp_ret);
        local v120 = math_max_ret3 + v119 + v118;
        local math_round_ret3 = math.round(math_max_ret2 * 0.82);
        local math_clamp_ret2 = math.clamp(math_round_ret3, 620, 780);
        local v121;

        if v116 then
            v121 = math_max_ret2 - v117 * 2;
        else
            v121 = math.min(math_max_ret2 - v117 * 2, math_clamp_ret2);
        end;

        local v122 = AbsoluteSize.X - v120 - v117;
        local v123;

        if v116 then
            v123 = math_max_ret + v117;
        else
            local math_floor_ret = math.floor((AbsoluteSize.Y - v121) / 2);
            v123 = math.max(math_max_ret + v117, math_floor_ret);
        end;

        local v124 = UDim2_new_ret;
        UDim2_new_ret = UDim2.fromOffset(v122, v123);
        Frame2.Size = UDim2.fromOffset(v120, v121);

        if Frame2.Parent == CanvasGroup then
            Frame2.Position = UDim2.new();
            CanvasGroup.Size = Frame2.Size;

            if UDim2_new_ret ~= v124 and u114 then
                u114();
            end;
        else
            Frame2.Position = UDim2_new_ret;
        end;

        u30.Position = UDim2.fromOffset(0, 0);
        u30.Size = UDim2.fromOffset(math_max_ret3, v121);
        u31.Position = UDim2.fromOffset(math_max_ret3 + v119, 0);
        u31.Size = UDim2.fromOffset(v118, v121);
        local v125 = v116 and 2 or 6;
        local v126 = v125 + 8;
        local v127 = v125 + 8;
        local v128 = math_max_ret3 - 8 - 11 - v125 * 2;
        local v129;

        if v116 then
            v129 = 76;
        else
            local math_round_ret4 = math.round(v121 * 0.17);
            v129 = math.clamp(math_round_ret4, 114, 130);
        end;

        Frame3.Position = UDim2.fromOffset(v126, v127);
        Frame3.Size = UDim2.fromOffset(v128, v129);
        local v130 = v116 and 8 or 12;
        local v131;

        if v116 then
            v131 = 38;
        else
            local math_round_ret4 = math.round(v129 * 0.48);
            v131 = math.clamp(math_round_ret4, 54, 62);
        end;

        Frame5.Position = UDim2.fromOffset(v130, v130 - 2);
        Frame5.Size = UDim2.fromOffset(v131, v131);
        local v132 = v131 * 0.9 / 32;
        Frame6.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v132, TopianRig.CANVAS_PX * v132);
        Frame6.Position = UDim2.new(0.5, 0, 0.5, v132 * 7);
        local v133 = v130 + v131 + (v116 and 10 or 12);
        local math_max_ret4 = math.max(90, v128 - v133 - v130);
        local v134;

        if v116 then
            v134 = 16;
        else
            local math_round_ret4 = math.round(v129 * 0.205);
            v134 = math.clamp(math_round_ret4, 23, 26);
        end;

        TextLabel.TextSize = v134;
        TextLabel.Position = UDim2.fromOffset(v133, v130 - 3);
        TextLabel.Size = UDim2.fromOffset(math_max_ret4, v116 and 20 or v134 + 6);
        local v135 = v116 and 18 or 26;
        local v136 = v130 + (v116 and 19 or v134 + 6);
        local v137 = v116 and 62 or 112;
        local v138 = v116 and 5 or 8;
        local v139;

        if ImageButton.Visible then
            v139 = math.max(70, math_max_ret4 - v137 - v138);
        else
            v139 = math.min(math_max_ret4, v116 and 166 or 260);
        end;

        Frame7.Position = UDim2.fromOffset(v133, v136);
        Frame7.Size = UDim2.fromOffset(math.min(v139, v116 and 152 or 220), v135);
        local v140;

        if v116 then
            v140 = 11;
        else
            local math_round_ret4 = math.round(v129 * 0.125);
            v140 = math.clamp(math_round_ret4, 15, 16);
        end;

        TextLabel2.TextSize = v140;
        ImageButton.Position = UDim2.fromOffset(v133 + math_max_ret4 - v137, v136);
        ImageButton.Size = UDim2.fromOffset(v137, v135);
        local v141 = v116 and 14 or 20;
        ImageLabel2.Position = UDim2.fromOffset(v116 and 4 or 6, (math.floor(v135 / 2)));
        ImageLabel2.Size = UDim2.fromOffset(v141, v141);
        local v142 = (v116 and 4 or 6) + v141 + (v116 and 3 or 5);
        TextLabel3.Position = UDim2.fromOffset(v142, 0);
        TextLabel3.Size = UDim2.new(1, -(v142 + 4), 1, 0);
        TextLabel3.TextSize = v116 and 11 or 14;
        local v143 = v116 and 6 or 10;
        local v144 = v129 - v130 - v143 + (v116 and 1 or 2);
        local v145 = v116 and 15 or 22;
        local v146 = v144 - v145 - (v116 and 1 or 3);
        local v147 = v128 - v130 * 2;
        local v148;

        if v116 then
            v148 = 12;
        else
            local math_round_ret4 = math.round(v129 * 0.14);
            v148 = math.clamp(math_round_ret4, 17, 19);
        end;

        TextLabel4.TextSize = v148;
        TextLabel4.Position = UDim2.fromOffset(v130, v146);
        TextLabel4.Size = UDim2.fromOffset(math.round(v147 * 0.45), v145);
        local v149;

        if v116 then
            v149 = 11;
        else
            local math_round_ret4 = math.round(v129 * 0.125);
            v149 = math.clamp(math_round_ret4, 15, 17);
        end;

        TextLabel5.TextSize = v149;
        TextLabel5.Position = UDim2.fromOffset(v130 + math.round(v147 * 0.45), v146);
        TextLabel5.Size = UDim2.fromOffset(v147 - math.round(v147 * 0.45), v145);
        Frame8.Position = UDim2.fromOffset(v130, v144);
        Frame8.Size = UDim2.fromOffset(v147, v143);
        local v150 = v116 and 6 or 10;
        local math_max_ret5 = math.max(120, v121 - 8 - 11 - v125 * 2 - v129 - v150);
        ScrollingFrame.Position = UDim2.fromOffset(v126, v127 + v129 + v150);
        ScrollingFrame.Size = UDim2.fromOffset(v128, math_max_ret5);
        local v151 = v116 and 6 or 8;
        local math_floor_ret = math.floor((v128 - v151 * 2 - 8) / 3);
        local v152;

        if v116 then
            local math_floor_ret2 = math.floor((math_max_ret5 - v151 * 2 - 2) / 3);
            v152 = math.clamp(math_floor_ret2, 56, 112);
        else
            local math_floor_ret2 = math.floor((math_max_ret5 - v151 * 3 - 4) / 4);
            v152 = math.clamp(math_floor_ret2, 60, 142);
        end;

        UIGridLayout.CellPadding = UDim2.fromOffset(v151, v151);
        UIGridLayout.CellSize = UDim2.fromOffset(math_floor_ret, v152);
        local v153;

        if v116 then
            local math_round_ret4 = math.round(v152 * 0.44);
            v153 = math.clamp(math_round_ret4, 24, 44);
        else
            local math_round_ret4 = math.round(v152 * 0.43);
            v153 = math.clamp(math_round_ret4, 42, 60);
        end;

        local v154;

        if v116 then
            v154 = 12;
        else
            local math_round_ret4 = math.round(v152 * 0.142);
            v154 = math.clamp(math_round_ret4, 16, 19);
        end;

        local v155 = v116 and 16 or v154 + 6;
        local v156 = v116 and 3 or 5;
        local v157;

        if v116 then
            v157 = 22;
        else
            local math_round_ret4 = math.round(v152 * 0.24);
            v157 = math.clamp(math_round_ret4, 28, 32);
        end;

        u81 = v157;
        local v158;

        if v116 then
            v158 = 12;
        else
            local math_round_ret4 = math.round(u81 * 0.56);
            v158 = math.clamp(math_round_ret4, 16, 18);
        end;

        u82 = v158;
        local v159 = math_floor_ret - 3;
        local v160 = v152 - 3;

        for _, v in ipairs(u50) do
            local math_floor_ret2 = math.floor((v160 - (v153 + v156 + v155)) / 2);
            local math_max_ret6 = math.max(4, math_floor_ret2);
            v.icon.Size = UDim2.fromOffset(v153, v153);
            v.icon.Position = UDim2.fromOffset(math.floor((v159 - v153) / 2), math_max_ret6);
            v.caption.TextSize = v154;
            v.caption.Position = UDim2.fromOffset(4, math_max_ret6 + v153 + v156);
            v.caption.Size = UDim2.fromOffset(v159 - 8, v155);
            local v161;

            if #v.count.Text >= 2 then
                v161 = math.round(u81 * 1.28);
            else
                v161 = u81;
            end;

            v.chip.Size = UDim2.fromOffset(v161, u81);
            v.count.TextSize = u82;
        end;

        local u162 = v118 - 8 - 11 - 4;
        local v163 = v116 and 44 or 56;
        local v164;

        if v116 then
            v164 = 56;
        else
            local math_round_ret4 = math.round(v121 * 0.115);
            v164 = math.clamp(math_round_ret4, 74, 86);
        end;

        local v165;

        if v116 then
            v165 = 62;
        else
            local math_round_ret4 = math.round(v121 * 0.125);
            v165 = math.clamp(math_round_ret4, 80, 94);
        end;

        local function placeRail(p166: userdata, p167: userdata?, p168: userdata, p169: number, p170: number, p171: number, p172: number) -- Line: 832
            -- upvalues: u162 (copy)
            p166.Position = UDim2.fromOffset(10, p169);
            p166.Size = UDim2.fromOffset(u162, p170);
            local v173 = u162 - 3;
            local v174 = p170 - 3;

            if not p167 then
                p168.Size = UDim2.fromOffset(p171, p171);
                p168.Position = UDim2.fromOffset(math.floor((v173 - p171) / 2), (math.floor((v174 - p171) / 2)));

                return;
            end;

            local v175 = p172 + 4;
            local math_floor_ret2 = math.floor((v174 - (p171 + 3 + v175)) / 2);
            local math_max_ret6 = math.max(4, math_floor_ret2);
            p168.Size = UDim2.fromOffset(p171, p171);
            p168.Position = UDim2.fromOffset(math.floor((v173 - p171) / 2), math_max_ret6);
            p167.TextSize = p172;
            p167.Position = UDim2.fromOffset(2, math_max_ret6 + p171 + 2);
            p167.Size = UDim2.fromOffset(v173 - 4, v175);
        end;

        local v176 = u68;
        local v177 = u69;
        local v178 = v116 and 22 or 30;
        v176.Position = UDim2.fromOffset(10, 10);
        v176.Size = UDim2.fromOffset(u162, v163);
        v177.Size = UDim2.fromOffset(v178, v178);
        v177.Position = UDim2.fromOffset(math.floor((u162 - 3 - v178) / 2), (math.floor((v163 - 3 - v178) / 2)));
        local v179 = v163 + 10 + (v116 and 10 or 16);
        local v180 = v116 and 6 or 10;
        local v181 = v121 - 11 - 2 - v165 - v180 - v179;

        if u76.Visible then
            local math_floor_ret2 = math.floor((v181 - v180 * 2) / 3);
            v164 = math.clamp(math_floor_ret2, 40, v164);
        end;

        local v182;

        if v116 then
            v182 = 11;
        else
            local math_round_ret4 = math.round(u162 * 0.2);
            v182 = math.clamp(math_round_ret4, 14, 16);
        end;

        local v183;

        if v116 then
            v183 = 12;
        else
            local math_round_ret4 = math.round(u162 * 0.215);
            v183 = math.clamp(math_round_ret4, 15, 17);
        end;

        local math_max_ret6 = math.max(18, v164 - (v182 + 16));
        local math_min_ret = math.min(v116 and 24 or 34, math_max_ret6);
        local math_max_ret7 = math.max(18, v164 - (v182 + 16));
        local math_min_ret2 = math.min(v116 and 26 or 36, math_max_ret7);
        placeRail(u70, u71, u72, v179, v164, math_min_ret, v182);
        placeRail(u73, u74, u75, v179 + v164 + v180, v164, math_min_ret, v182);
        placeRail(u76, TextLabel6, u77, v179 + (v164 + v180) * 2, v164, math_min_ret2, v182);
        placeRail(u78, u79, u80, v121 - 11 - 2 - v165, v165, v116 and 26 or 36, v183);
    end;

    local function resize() -- Line: 867
        -- upvalues: ScreenGui (copy), u113 (copy), layoutPhoneDrawer (copy)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 80 or AbsoluteSize.Y < 80 then
            return;
        end;

        u113.Layout();
        layoutPhoneDrawer();
    end;

    local u184 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    local u185 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);
    local AbsoluteSize = ScreenGui.AbsoluteSize;

    if AbsoluteSize.X >= 80 and AbsoluteSize.Y >= 80 then
        u113.Layout();
        layoutPhoneDrawer();
    end;

    local u186 = false;
    local u187 = 0;
    local u188 = nil;
    local u189 = nil;

    local function stopShadeTween() -- Line: 881
        -- upvalues: u189 (ref)
        local v190 = u189;
        u189 = nil;

        if v190 then
            v190:Cancel();
        end;
    end;

    local function setShadeTransparency(p191: number, p192: userdata?) -- Line: 886
        -- upvalues: u189 (ref), GuiService (ref), TweenService (ref), Frame (copy)
        local v193 = u189;
        u189 = nil;

        if v193 then
            v193:Cancel();
        end;

        if not p192 or GuiService.ReducedMotionEnabled then
            Frame.BackgroundTransparency = p191;

            return;
        end;

        local v194 = TweenService:Create(Frame, p192, {
            BackgroundTransparency = p191
        });
        u189 = v194;
        v194:Play();
    end;

    local function stopDrawerTween() -- Line: 896
        -- upvalues: u188 (ref), u114 (ref)
        local v195 = u188;
        u188 = nil;
        u114 = nil;

        if v195 then
            v195:Cancel();
        end;
    end;

    local function homeDrawer() -- Line: 902
        -- upvalues: u188 (ref), u114 (ref), CanvasGroup (copy), Frame2 (copy), Frame (copy), UDim2_new_ret (ref), layoutPhoneDrawer (copy)
        local v196 = u188;
        u188 = nil;
        u114 = nil;

        if v196 then
            v196:Cancel();
        end;

        u114 = nil;
        CanvasGroup.Interactable = true;
        CanvasGroup.GroupTransparency = 0;

        if Frame2.Parent ~= Frame then
            Frame2.Parent = Frame;
            Frame2.Position = UDim2_new_ret;
        end;

        CanvasGroup.Visible = false;
        layoutPhoneDrawer();
    end;

    local u197 = "Menu";
    local u198 = nil;

    local function show(p199: string, p200: boolean?) -- Line: 916
        -- upvalues: u197 (ref), u188 (ref), u114 (ref), CanvasGroup (copy), Frame2 (copy), Frame (copy), UDim2_new_ret (ref), layoutPhoneDrawer (copy), paintDrawerState (copy), u113 (copy), setShadeTransparency (copy), TweenInfo_new_ret (copy), UserInputService (ref), GuiService (ref), u51 (copy)
        u197 = p199;
        local v201 = u197 == "Menu";

        if not v201 then
            local v202 = u188;
            u188 = nil;
            u114 = nil;

            if v202 then
                v202:Cancel();
            end;

            u114 = nil;
            CanvasGroup.Interactable = true;
            CanvasGroup.GroupTransparency = 0;

            if Frame2.Parent ~= Frame then
                Frame2.Parent = Frame;
                Frame2.Position = UDim2_new_ret;
            end;

            CanvasGroup.Visible = false;
            layoutPhoneDrawer();
        end;

        Frame2.Visible = v201;

        if Frame2.Visible then
            paintDrawerState();
            layoutPhoneDrawer();
        end;

        if v201 then
            u113.Hide();
        else
            u113.Show(u197 == "Help" and "help" or (u197 == "Keybinds" and "keys" or "interface"));
        end;

        if not p200 then
            setShadeTransparency(Frame2.Visible and 0.7 or 0.37, TweenInfo_new_ret);
        end;

        if UserInputService.GamepadEnabled then
            local v203;

            if Frame2.Visible then
                v203 = u51.guide.button;
            else
                v203 = u113.FirstSelectable();
            end;

            GuiService.SelectedObject = v203;
        end;
    end;

    local function runDrawerTween(u204: boolean, u205: function?) -- Line: 943
        -- upvalues: TweenService (ref), CanvasGroup (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), UDim2_new_ret (ref), u188 (ref), u114 (ref), Frame2 (copy), Frame (copy)
        local v206;

        if u204 then
            v206 = TweenInfo_new_ret;
        else
            v206 = TweenInfo_new_ret2;
        end;

        local v207 = {};
        local v208;

        if u204 then
            v208 = UDim2_new_ret;
        else
            v208 = UDim2_new_ret + UDim2.fromOffset(20, 0);
        end;

        v207.Position = v208;
        v207.GroupTransparency = u204 and 0 or 1;
        local u209 = TweenService:Create(CanvasGroup, v206, v207);
        u188 = u209;

        local function finished() -- Line: 949
            -- upvalues: u188 (ref), u209 (copy), u114 (ref), u204 (copy), CanvasGroup (ref), Frame2 (ref), Frame (ref), UDim2_new_ret (ref), u205 (copy)
            if u188 ~= u209 then
                return;
            end;

            u188 = nil;
            u114 = nil;

            if not u204 then
                if u205 then
                    u205();
                end;

                return;
            end;

            CanvasGroup.Interactable = true;
            CanvasGroup.GroupTransparency = 0;

            if Frame2.Parent == CanvasGroup then
                Frame2.Parent = Frame;
                Frame2.Position = UDim2_new_ret;
            end;

            CanvasGroup.Visible = false;
        end;

        u209.Completed:Once(function(p210) -- Line: 965
            -- upvalues: u188 (ref), u209 (copy), u114 (ref), u204 (copy), CanvasGroup (ref), Frame2 (ref), Frame (ref), UDim2_new_ret (ref), u205 (copy)
            if p210 == Enum.PlaybackState.Completed then
                if u188 ~= u209 then
                    return;
                end;

                u188 = nil;
                u114 = nil;

                if u204 then
                    CanvasGroup.Interactable = true;
                    CanvasGroup.GroupTransparency = 0;

                    if Frame2.Parent == CanvasGroup then
                        Frame2.Parent = Frame;
                        Frame2.Position = UDim2_new_ret;
                    end;

                    CanvasGroup.Visible = false;

                    return;
                end;

                if u205 then
                    u205();
                end;
            end;
        end);
        u209:Play();

        if not u204 then
            task.delay(TweenInfo_new_ret2.Time + 0.3, function() -- Line: 970
                -- upvalues: u188 (ref), u209 (copy), u114 (ref), u204 (copy), CanvasGroup (ref), Frame2 (ref), Frame (ref), UDim2_new_ret (ref), u205 (copy)
                if u188 == u209 then
                    if u188 ~= u209 then
                        return;
                    end;

                    u188 = nil;
                    u114 = nil;

                    if u204 then
                        CanvasGroup.Interactable = true;
                        CanvasGroup.GroupTransparency = 0;

                        if Frame2.Parent == CanvasGroup then
                            Frame2.Parent = Frame;
                            Frame2.Position = UDim2_new_ret;
                        end;

                        CanvasGroup.Visible = false;

                        return;
                    end;

                    if u205 then
                        u205();
                    end;
                end;
            end);
        end;

        u114 = function() -- Line: 974
            -- upvalues: u188 (ref), u209 (copy), u114 (ref), u204 (copy), CanvasGroup (ref), Frame2 (ref), Frame (ref), UDim2_new_ret (ref), u205 (copy)
            if u188 ~= u209 then
                return;
            end;

            u209:Cancel();

            if u188 ~= u209 then
                return;
            end;

            u188 = nil;
            u114 = nil;

            if not u204 then
                if u205 then
                    u205();
                end;

                return;
            end;

            CanvasGroup.Interactable = true;
            CanvasGroup.GroupTransparency = 0;

            if Frame2.Parent == CanvasGroup then
                Frame2.Parent = Frame;
                Frame2.Position = UDim2_new_ret;
            end;

            CanvasGroup.Visible = false;
        end;
    end;

    local function playDrawer(p211: boolean, p212: function?) -- Line: 981
        -- upvalues: u188 (ref), u114 (ref), CanvasGroup (copy), Frame2 (copy), UDim2_new_ret (ref), runDrawerTween (copy)
        local v213 = u188;
        u188 = nil;
        u114 = nil;

        if v213 then
            v213:Cancel();
        end;

        CanvasGroup.Size = Frame2.Size;
        local v214;

        if p211 then
            v214 = UDim2_new_ret + UDim2.fromOffset(28, 0);
        else
            v214 = UDim2_new_ret;
        end;

        CanvasGroup.Position = v214;
        CanvasGroup.Interactable = p211;
        CanvasGroup.GroupTransparency = p211 and 1 or 0;
        CanvasGroup.Visible = true;
        Frame2.Position = UDim2.new();
        Frame2.Parent = CanvasGroup;
        runDrawerTween(p211, p212);
    end;

    local function close(p215: boolean?, p216: boolean?) -- Line: 992
        -- upvalues: u186 (ref), u114 (ref), ScreenGui (copy), u189 (ref), Frame (copy), u113 (copy), u188 (ref), CanvasGroup (copy), Frame2 (copy), UDim2_new_ret (ref), layoutPhoneDrawer (copy), GameAudio (ref), u187 (ref), u12 (copy), GuiService (ref), u198 (ref), setShadeTransparency (copy), TweenInfo_new_ret2 (copy), playDrawer (copy)
        if not u186 then
            if u114 then
                u114();
            end;

            if ScreenGui.Enabled then
                local v217 = u189;
                u189 = nil;

                if v217 then
                    v217:Cancel();
                end;

                ScreenGui.Enabled = false;
                Frame.Active = false;
                u113.Hide(true);
                local v218 = u188;
                u188 = nil;
                u114 = nil;

                if v218 then
                    v218:Cancel();
                end;

                u114 = nil;
                CanvasGroup.Interactable = true;
                CanvasGroup.GroupTransparency = 0;

                if Frame2.Parent ~= Frame then
                    Frame2.Parent = Frame;
                    Frame2.Position = UDim2_new_ret;
                end;

                CanvasGroup.Visible = false;
                layoutPhoneDrawer();
            end;

            return;
        end;

        u186 = false;
        Frame.Active = false;

        if not p215 then
            GameAudio.Play("DialogClose");
        end;

        u187 = u187 + 1;
        local u219 = u187;
        u113.CancelCapture();

        if not u12:FindFirstChild("DialogRequest") then
            u12:SetAttribute("DialogOpen", nil);
        end;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            local v220;

            if u198 and u198.Parent then
                v220 = u198;
            else
                v220 = nil;
            end;

            GuiService.SelectedObject = v220;
        end;

        local function finish() -- Line: 1016
            -- upvalues: u187 (ref), u219 (copy), u186 (ref), u189 (ref), ScreenGui (ref), Frame (ref), u113 (ref), u188 (ref), u114 (ref), CanvasGroup (ref), Frame2 (ref), UDim2_new_ret (ref), layoutPhoneDrawer (ref)
            if u187 ~= u219 or u186 then
                return;
            end;

            local v221 = u189;
            u189 = nil;

            if v221 then
                v221:Cancel();
            end;

            ScreenGui.Enabled = false;
            Frame.Active = false;
            u113.Hide(true);
            local v222 = u188;
            u188 = nil;
            u114 = nil;

            if v222 then
                v222:Cancel();
            end;

            u114 = nil;
            CanvasGroup.Interactable = true;
            CanvasGroup.GroupTransparency = 0;

            if Frame2.Parent ~= Frame then
                Frame2.Parent = Frame;
                Frame2.Position = UDim2_new_ret;
            end;

            CanvasGroup.Visible = false;
            layoutPhoneDrawer();
        end;

        if p216 or (not Frame2.Visible or GuiService.ReducedMotionEnabled) then
            if u187 == u219 then
                if u186 then
                    return;
                end;

                local v223 = u189;
                u189 = nil;

                if v223 then
                    v223:Cancel();
                end;

                ScreenGui.Enabled = false;
                Frame.Active = false;
                u113.Hide(true);
                local v224 = u188;
                u188 = nil;
                u114 = nil;

                if v224 then
                    v224:Cancel();
                end;

                u114 = nil;
                CanvasGroup.Interactable = true;
                CanvasGroup.GroupTransparency = 0;

                if Frame2.Parent ~= Frame then
                    Frame2.Parent = Frame;
                    Frame2.Position = UDim2_new_ret;
                end;

                CanvasGroup.Visible = false;
                layoutPhoneDrawer();
            end;

            return;
        end;

        setShadeTransparency(1, TweenInfo_new_ret2);
        playDrawer(false, finish);
        task.delay(TweenInfo_new_ret2.Time + 0.35, finish);
    end;

    local function open() -- Line: 1032
        -- upvalues: WorldNames (ref), u11 (copy), u12 (copy), u198 (ref), GuiService (ref), u16 (copy), TextLabel2 (copy), u50 (copy), u2 (ref), UpgradeItems (ref), u186 (ref), u187 (ref), GameAudio (ref), Frame (copy), ScreenGui (copy), u188 (ref), u114 (ref), CanvasGroup (copy), Frame2 (copy), UDim2_new_ret (ref), layoutPhoneDrawer (copy), show (copy), GameConsole (ref), TweenInfo_new_ret3 (copy), u189 (ref), setShadeTransparency (copy), TweenInfo_new_ret (copy), playDrawer (copy)
        local v225 = WorldNames.Current(u11);

        if not v225 or (u12:GetAttribute("WorldMenuOpen") or u12:GetAttribute("DialogOpen")) then
            return;
        end;

        u198 = GuiService.SelectedObject;
        u12:SetAttribute("DialogOpen", true);
        u16();
        TextLabel2.Text = "World: " .. WorldNames.Display(v225);
        local v226 = WorldNames.IsPocket(v225);

        for _, v in ipairs(u50) do
            local Parent = v.button.Parent;

            if Parent and Parent:IsA("GuiObject") then
                local v227;

                if v226 then
                    v227 = u2[v.key];
                else
                    v227 = v226;
                end;

                local v228 = not v227 and (v.key ~= "upgrade" and true or #UpgradeItems.Owned(u11) > 0);
                Parent.Visible = v228;
            end;
        end;

        u186 = true;
        u187 = u187 + 1;
        GameAudio.Play("DialogOpen");
        Frame.Active = true;
        ScreenGui.Enabled = true;
        local v229 = u188;
        u188 = nil;
        u114 = nil;

        if v229 then
            v229:Cancel();
        end;

        u114 = nil;
        CanvasGroup.Interactable = true;
        CanvasGroup.GroupTransparency = 0;

        if Frame2.Parent ~= Frame then
            Frame2.Parent = Frame;
            Frame2.Position = UDim2_new_ret;
        end;

        CanvasGroup.Visible = false;
        layoutPhoneDrawer();
        local v230 = not GuiService.ReducedMotionEnabled;
        show("Menu", v230);

        for i, v in ipairs(u50) do
            local v231 = v.button:FindFirstChildOfClass("UIScale");

            if not v231 then
                v231 = Instance.new("UIScale");
                v231.Parent = v.button;
            end;

            v231.Scale = v230 and 0.86 or 1;

            if v230 then
                task.delay((i - 1) * 0.018 + 0.04, function() -- Line: 1067
                    -- upvalues: u186 (ref), GameConsole (ref), v (copy), TweenInfo_new_ret3 (ref)
                    if u186 then
                        GameConsole.ScaleTo(v.button, 1, TweenInfo_new_ret3);
                    end;
                end);
            end;
        end;

        if v230 then
            local v232 = u189;
            u189 = nil;

            if v232 then
                v232:Cancel();
            end;

            Frame.BackgroundTransparency = 1;
            setShadeTransparency(0.7, TweenInfo_new_ret);
            playDrawer(true);
        end;
    end;

    local function back() -- Line: 1079
        -- upvalues: u197 (ref), close (copy), GameAudio (ref), show (copy), GuiService (ref), playDrawer (copy)
        if u197 == "Menu" then
            close();

            return;
        end;

        GameAudio.Play("TabSwitch");
        show("Menu");

        if not GuiService.ReducedMotionEnabled then
            playDrawer(true);
        end;
    end;

    u112.close = close;
    u112.back = back;
    local u233 = p13.Activated:Connect(function() -- Line: 1090
        -- upvalues: u186 (ref), close (copy), open (copy)
        if u186 then
            close();

            return;
        end;

        open();
    end);
    Frame.InputBegan:Connect(function(p234) -- Line: 1093
        -- upvalues: u186 (ref), Frame2 (copy), close (copy)
        if not (u186 and Frame2.Visible) then
            return;
        end;

        local UserInputType = p234.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p234.Position.X, p234.Position.Y);
        local AbsolutePosition = Frame2.AbsolutePosition;
        local AbsoluteSize2 = Frame2.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize2.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize2.Y)) then
            close();
        end;
    end);
    u51.pets.button.Activated:Connect(function() -- Line: 1103
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), Events (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        local PetBattle = Events:FindFirstChild("PetBattle");

        if PetBattle and PetBattle:IsA("RemoteEvent") then
            PetBattle:FireServer("MenuOpen");
        end;
    end);
    u51.guide.button.Activated:Connect(function() -- Line: 1110
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy), u11 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("LanternPanel"))).Get(u12, u11).Open("daily");
    end);
    u51.mail.button.Activated:Connect(function() -- Line: 1116
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("FireflyMailPanel"))).Open(u12);
    end);
    u51.rewards.button.Activated:Connect(function() -- Line: 1122
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy), u11 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("LanternPanel"))).Get(u12, u11).Open("rewards");
    end);
    u51.quests.button.Activated:Connect(function() -- Line: 1128
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy), u11 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("LanternPanel"))).Get(u12, u11).Open("quests");
    end);
    u51.events.button.Activated:Connect(function() -- Line: 1134
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy), u11 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("EventsPanel"))).Get(u12, u11).Open();
    end);
    ImageButton.Activated:Connect(function() -- Line: 1140
        -- upvalues: u186 (ref), PlayerPolicy (ref), u11 (copy), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy)
        if not u186 then
            return;
        end;

        if PlayerPolicy.IsPaidRandomRestricted(u11) then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("EventsPanel"))).Get(u12, u11).Open("specialpass");
    end);
    u51.growpedia.button.Activated:Connect(function() -- Line: 1147
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("GrowpediaPanel"))).Open();
    end);
    u51.achievements.button.Activated:Connect(function() -- Line: 1153
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("AchievementsPanel"))).Open();
    end);
    u51.store.button.Activated:Connect(function() -- Line: 1159
        -- upvalues: u186 (ref), GameAudio (ref), u11 (copy), close (copy), Events (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        local Character = u11.Character;
        close(true, true);
        local v235;

        if Character then
            v235 = Events:FindFirstChild("StoreAction");
        else
            v235 = Character;
        end;

        if Character and (v235 and v235:IsA("RemoteEvent")) then
            v235:FireServer("Navigate", "main_menu", Character:GetAttribute("WorldEpoch"));
        end;
    end);
    u51.redeem.button.Activated:Connect(function() -- Line: 1169
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("RedeemCodePanel"))).Open(u12);
    end);
    u51.suggest.button.Activated:Connect(function() -- Line: 1176, Name: openSuggest
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), script_Parent (ref), u12 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        require((script_Parent:WaitForChild("SuggestionPanel"))).Open(u12);
    end);
    u51.help.button.Activated:Connect(function() -- Line: 1183
        -- upvalues: u186 (ref), GameAudio (ref), show (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("TabSwitch");
        show("Help");
    end);
    u51.upgrade.button.Activated:Connect(function() -- Line: 1189
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), u11 (copy), UpgradeItems (ref), script_Parent (ref), u12 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);

        if #UpgradeItems.Owned(u11) > 0 then
            require((script_Parent:WaitForChild("UpgradePanel"))).Open(u12);
        end;
    end);

    local function syncUpgradeTile() -- Line: 1198
        -- upvalues: u51 (copy), u11 (copy), UpgradeItems (ref), u81 (ref), u82 (ref)
        local Parent = u51.upgrade.button.Parent;

        if Parent and Parent:IsA("GuiObject") then
            Parent.Visible = #UpgradeItems.Owned(u11) > 0;
        end;

        local v236 = UpgradeItems.AnyReady(u11) and 1 or 0;
        local upgrade = u51.upgrade;

        if not upgrade then
            return;
        end;

        upgrade.chip.Visible = v236 > 0;
        upgrade.count.Text = v236 > 9 and "9+" or tostring(v236);
        local v237;

        if #upgrade.count.Text >= 2 then
            v237 = math.round(u81 * 1.28);
        else
            v237 = u81;
        end;

        upgrade.chip.Size = UDim2.fromOffset(v237, u81);
        upgrade.count.TextSize = u82;
    end;

    local u238 = 17276;

    local function syncMorphButton() -- Line: 1205
        -- upvalues: u11 (copy), MoveCommand (ref), u76 (copy), u238 (ref), u77 (copy), ItemAtlas (ref), ItemIcon (ref), TextLabel6 (copy), InventoryChrome (ref), Secondary3 (copy), layoutPhoneDrawer (copy)
        local Character = u11.Character;
        local v239;

        if Character then
            v239 = Character:GetAttribute("BackId");
        else
            v239 = nil;
        end;

        local MORPH_FLIGHT_BACKS = MoveCommand.MORPH_FLIGHT_BACKS;
        local v240;

        if typeof(v239) == "number" and typeof(MORPH_FLIGHT_BACKS) == "table" then
            v240 = MORPH_FLIGHT_BACKS[v239] == true;
        else
            v240 = false;
        end;

        local v241 = u76.Visible ~= v240;
        u76.Visible = v240;

        if v240 and (Character and typeof(v239) == "number") then
            if v239 ~= u238 then
                u238 = v239;
                u77:ClearAllChildren();
                local v242 = ItemAtlas[v239];

                if v242 then
                    ItemIcon.Draw(u77, v242, UDim2.fromScale(1, 1));
                end;

                for _, descendant in ipairs(u77:GetDescendants()) do
                    if descendant:IsA("GuiObject") then
                        descendant.ZIndex = 7;
                    end;
                end;
            end;

            local v243 = Character:GetAttribute("ItemTransformed") == true;
            TextLabel6.Text = v243 and "Human" or "Morph";
            local v244;

            if v243 then
                v244 = InventoryChrome.ButtonColors.Primary;
            else
                v244 = Secondary3;
            end;

            u76.ImageColor3 = v244;
        end;

        if v241 then
            layoutPhoneDrawer();
        end;
    end;

    u68.Activated:Connect(function() -- Line: 1232
        -- upvalues: close (copy)
        close();
    end);
    u70.Activated:Connect(function() -- Line: 1233
        -- upvalues: u186 (ref), GameAudio (ref), show (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("TabSwitch");
        show("Options");
    end);
    u73.Activated:Connect(function() -- Line: 1238
        -- upvalues: u186 (ref), GameAudio (ref), u11 (copy), close (copy), u14 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        local Character = u11.Character;
        close(true, true);

        if Character then
            u14:FireServer("Respawn", Character:GetAttribute("WorldEpoch"));
        end;
    end);
    u76.Activated:Connect(function() -- Line: 1245
        -- upvalues: u186 (ref), GameAudio (ref), u11 (copy), close (copy), MoveCommand (ref), u14 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        local Character = u11.Character;
        close(true, true);
        local v245;

        if Character then
            v245 = Character:GetAttribute("BackId");
        else
            v245 = nil;
        end;

        local MORPH_FLIGHT_BACKS = MoveCommand.MORPH_FLIGHT_BACKS;

        if Character and (typeof(v245) == "number" and (typeof(MORPH_FLIGHT_BACKS) == "table" and MORPH_FLIGHT_BACKS[v245] == true)) then
            u14:FireServer("ToggleMorph");
        end;
    end);
    u78.Activated:Connect(function() -- Line: 1256
        -- upvalues: u186 (ref), GameAudio (ref), close (copy), u15 (copy)
        if not u186 then
            return;
        end;

        GameAudio.Play("Click");
        close(true, true);
        u15();
    end);
    local u247 = UserInputService.InputBegan:Connect(function(p246) -- Line: 1263
        -- upvalues: u186 (ref), ScreenGui (copy), close (copy), u113 (copy), u197 (ref), GameAudio (ref), show (copy), GuiService (ref), playDrawer (copy)
        if not u186 then
            if ScreenGui.Enabled and (p246.KeyCode == Enum.KeyCode.Escape or p246.KeyCode == Enum.KeyCode.ButtonB) then
                close(true, true);
            end;

            return;
        end;

        if u113.HandleInput(p246) then
            return;
        end;

        if p246.KeyCode == Enum.KeyCode.Escape or p246.KeyCode == Enum.KeyCode.ButtonB then
            if u197 == "Menu" then
                close();

                return;
            end;

            GameAudio.Play("TabSwitch");
            show("Menu");

            if not GuiService.ReducedMotionEnabled then
                playDrawer(true);
            end;
        end;
    end);
    local u248 = u12:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 1274
        -- upvalues: u12 (copy), close (copy)
        if u12:GetAttribute("WorldMenuOpen") then
            close(true, true);
        end;
    end);
    local u250 = u12.ChildAdded:Connect(function(p249) -- Line: 1277
        -- upvalues: close (copy)
        if p249.Name == "DialogRequest" then
            close(true, true);
        end;
    end);
    local u251 = u12:GetAttributeChangedSignal("PetBattleCamera"):Connect(function() -- Line: 1280
        -- upvalues: u12 (copy), close (copy)
        if u12:GetAttribute("PetBattleCamera") then
            close(true, true);
        end;
    end);
    local u254 = ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 1283
        -- upvalues: ScreenGui (copy), u186 (ref), u188 (ref), u189 (ref), Frame (copy), u113 (copy), u114 (ref), CanvasGroup (copy), Frame2 (copy), UDim2_new_ret (ref), layoutPhoneDrawer (copy)
        if ScreenGui.Enabled and (not u186 and u188 == nil) then
            local v252 = u189;
            u189 = nil;

            if v252 then
                v252:Cancel();
            end;

            ScreenGui.Enabled = false;
            Frame.Active = false;
            u113.Hide(true);
            local v253 = u188;
            u188 = nil;
            u114 = nil;

            if v253 then
                v253:Cancel();
            end;

            u114 = nil;
            CanvasGroup.Interactable = true;
            CanvasGroup.GroupTransparency = 0;

            if Frame2.Parent ~= Frame then
                Frame2.Parent = Frame;
                Frame2.Position = UDim2_new_ret;
            end;

            CanvasGroup.Visible = false;
            layoutPhoneDrawer();
        end;
    end);
    local u255 = nil;
    local u256 = nil;
    local u257 = nil;

    local function watchCharacter(p258: userdata?) -- Line: 1296
        -- upvalues: u255 (ref), u256 (ref), u257 (ref), syncUpgradeTile (copy), syncMorphButton (copy), u51 (copy), u11 (copy), UpgradeItems (ref), u81 (ref), u82 (ref)
        if u255 then
            u255:Disconnect();
        end;

        if u256 then
            u256:Disconnect();
        end;

        if u257 then
            u257:Disconnect();
        end;

        local v259;

        if p258 then
            v259 = p258:GetAttributeChangedSignal("HandId"):Connect(syncUpgradeTile);
        else
            v259 = nil;
        end;

        u255 = v259;
        local v260;

        if p258 then
            v260 = p258:GetAttributeChangedSignal("BackId"):Connect(syncMorphButton);
        else
            v260 = nil;
        end;

        u256 = v260;
        local v261;

        if p258 then
            v261 = p258:GetAttributeChangedSignal("ItemTransformed"):Connect(syncMorphButton);
        else
            v261 = nil;
        end;

        u257 = v261;
        local Parent = u51.upgrade.button.Parent;

        if Parent and Parent:IsA("GuiObject") then
            Parent.Visible = #UpgradeItems.Owned(u11) > 0;
        end;

        local v262 = UpgradeItems.AnyReady(u11) and 1 or 0;
        local upgrade = u51.upgrade;

        if upgrade then
            upgrade.chip.Visible = v262 > 0;
            upgrade.count.Text = v262 > 9 and "9+" or tostring(v262);
            local v263;

            if #upgrade.count.Text >= 2 then
                v263 = math.round(u81 * 1.28);
            else
                v263 = u81;
            end;

            upgrade.chip.Size = UDim2.fromOffset(v263, u81);
            upgrade.count.TextSize = u82;
        end;

        syncMorphButton();
    end;

    local u264 = u11.CharacterAdded:Connect(watchCharacter);
    local u268 = u11.AttributeChanged:Connect(function(p265) -- Line: 1307
        -- upvalues: UpgradeItems (ref), u51 (copy), u11 (copy), u81 (ref), u82 (ref), u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if UpgradeItems.Watches(p265) then
            local Parent = u51.upgrade.button.Parent;

            if Parent and Parent:IsA("GuiObject") then
                Parent.Visible = #UpgradeItems.Owned(u11) > 0;
            end;

            local v266 = UpgradeItems.AnyReady(u11) and 1 or 0;
            local upgrade = u51.upgrade;

            if upgrade then
                upgrade.chip.Visible = v266 > 0;
                upgrade.count.Text = v266 > 9 and "9+" or tostring(v266);
                local v267;

                if #upgrade.count.Text >= 2 then
                    v267 = math.round(u81 * 1.28);
                else
                    v267 = u81;
                end;

                upgrade.chip.Size = UDim2.fromOffset(v267, u81);
                upgrade.count.TextSize = u82;
            end;
        end;

        if p265 == "FishingCupWaiting" and (u186 and Frame2.Visible) then
            paintDrawerState();
        end;
    end);
    local u269 = u11:GetAttributeChangedSignal("RookieWaiting"):Connect(function() -- Line: 1311
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    local u270 = u11:GetAttributeChangedSignal(SpecialPassConfig.ATTRIBUTE):Connect(function() -- Line: 1314
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy), layoutPhoneDrawer (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
            layoutPhoneDrawer();
        end;
    end);
    local u271 = u11:GetAttributeChangedSignal(SpecialPassConfig.WAITING_ATTR):Connect(function() -- Line: 1320
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy), layoutPhoneDrawer (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
            layoutPhoneDrawer();
        end;
    end);
    local u272 = u11:GetAttributeChangedSignal(PlayerPolicy.ATTR.LOADED):Connect(function() -- Line: 1326
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    local u273 = u11:GetAttributeChangedSignal(PlayerPolicy.ATTR.PAID_RANDOM):Connect(function() -- Line: 1329
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    local u274 = u11:GetAttributeChangedSignal("OrdersWaiting"):Connect(function() -- Line: 1332
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    local u275 = u11:GetAttributeChangedSignal("MailUnread"):Connect(function() -- Line: 1335
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    local u276 = u11:GetAttributeChangedSignal("MailUnclaimed"):Connect(function() -- Line: 1338
        -- upvalues: u186 (ref), Frame2 (copy), paintDrawerState (copy)
        if u186 and Frame2.Visible then
            paintDrawerState();
        end;
    end);
    ScreenGui.Destroying:Once(function() -- Line: 1342
        -- upvalues: close (copy), Part (copy), u184 (copy), u185 (copy), u233 (copy), u113 (copy), u247 (copy), u248 (copy), u250 (copy), u251 (copy), u254 (copy), u264 (copy), u268 (copy), u269 (copy), u270 (copy), u271 (copy), u272 (copy), u273 (copy), u274 (copy), u275 (copy), u276 (copy), u255 (ref), u256 (ref), u257 (ref)
        close(true, true);
        Part:Destroy();
        u184:Disconnect();
        u185:Disconnect();
        u233:Disconnect();
        u113.Destroy();
        u247:Disconnect();
        u248:Disconnect();
        u250:Disconnect();
        u251:Disconnect();
        u254:Disconnect();
        u264:Disconnect();
        u268:Disconnect();
        u269:Disconnect();
        u270:Disconnect();
        u271:Disconnect();
        u272:Disconnect();
        u273:Disconnect();
        u274:Disconnect();
        u275:Disconnect();
        u276:Disconnect();

        if u255 then
            u255:Disconnect();
            u255 = nil;
        end;

        if u256 then
            u256:Disconnect();
            u256 = nil;
        end;

        if u257 then
            u257:Disconnect();
            u257 = nil;
        end;
    end);
    watchCharacter(u11.Character);
end;

return v1;