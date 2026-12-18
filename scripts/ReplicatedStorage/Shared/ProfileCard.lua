-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage.Shared;
local AssetImages = require(Shared.AssetImages);
local BannerConfig = require(Shared.BannerConfig);
local BonfireWearables = require(Shared.BonfireWearables);
local InventoryChrome = require(Shared.InventoryChrome);
local GameAudio = require(Shared.GameAudio);
local GameConsole = require(Shared.GameConsole);
local HudDevice = require(Shared.HudDevice);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TopianNames = require(Shared.TopianNames);
local TopianRig = require(ReplicatedStorage.Character.TopianRig);
local v1 = {};
local GLASS = GameConsole.GLASS;
local Color3_fromRGB_ret = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret2 = Color3.fromRGB(247, 253, 255);
local Vector2_new_ret = Vector2.new(40, 80);
local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local Vector2_new_ret2 = Vector2.new(0, -7);
local u2 = { "SkinId", "RoleSkin", "ShirtId", "PantsId", "HatId", "BackId", "FeetId", "HairId", "FaceItemId", "HandId", "ChestId", "HairColor", "EyeColor", "PlaymodTint" };
local u3 = {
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

local function numberAttribute(p4: userdata, p5: string) -- Line: 56
    local Attribute = p4:GetAttribute(p5);

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

local function colorAttribute(p6: userdata, p7: string) -- Line: 61
    local Attribute = p6:GetAttribute(p7);

    if typeof(Attribute) == "Color3" then
        return Attribute;
    end;

    return nil;
end;

local function text(p8: userdata, p9: string, p10: userdata?) -- Line: 67
    -- upvalues: InventoryChrome (copy), Color3_fromRGB_ret2 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p9;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p10 or InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 8;
    TextLabel.Parent = p8;
    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local function grouped(p11: number) -- Line: 82
    return string.format("%.0f", p11):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function moving() -- Line: 87
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

function v1.mount(u12: userdata, u13: userdata, u14: function) -- Line: 96
    -- upvalues: AssetImages (copy), GameConsole (copy), GLASS (copy), ItemIcon (copy), Vector2_new_ret (copy), text (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), ItemAtlas (copy), BannerConfig (copy), TopianRig (copy), u3 (copy), BonfireWearables (copy), TopianNames (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret2 (copy), HudDevice (copy), Vector2_new_ret2 (copy), TweenInfo_new_ret (copy), u2 (copy), GameAudio (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "ProfileCard";
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("gui_box.png");
    ImageButton.ImageRectSize = Vector2.new(30, 30);
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.Visible = false;
    ImageButton.ZIndex = 6;
    ImageButton.Parent = u12;
    GameConsole.AddFrameFill(ImageButton, GLASS, GameConsole.GLASS_TRANSPARENCY);
    local ChatFill = ImageButton:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = 6;
    GameConsole.Pressable(ImageButton);
    local u15 = ItemIcon.Sprite(ImageButton, "gui_itembox.png", Vector2_new_ret, 40, UDim2.fromOffset(40, 40));
    u15.Name = "PortraitSlot";
    u15.ZIndex = 7;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "Portrait";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
    CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
    CanvasGroup.Size = UDim2.fromScale(0.84, 0.84);
    CanvasGroup.ZIndex = 8;
    CanvasGroup.Parent = u15;
    local Frame = Instance.new("Frame");
    Frame.Name = "Rig";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = CanvasGroup;
    local u16 = text(ImageButton, "PlayerName", InventoryChrome.FONT);
    u16.RichText = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Stats";
    Frame2.BackgroundTransparency = 1;
    Frame2.ClipsDescendants = false;
    Frame2.Parent = ImageButton;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.LayoutOrder = 1;
    ImageLabel.AutomaticSize = Enum.AutomaticSize.X;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = GameConsole.ACCENT;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = 8;
    ImageLabel.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromScale(0, 1);
    TextLabel.ZIndex = 9;
    TextLabel.Parent = ImageLabel;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Parent = ImageLabel;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LevelGap";
    Frame3.LayoutOrder = 2;
    Frame3.BackgroundTransparency = 1;
    Frame3.Visible = false;
    Frame3.Parent = Frame2;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "GemIcon";
    Frame4.LayoutOrder = 3;
    Frame4.BackgroundTransparency = 1;
    Frame4.Parent = Frame2;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Gem";
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("cash_icon_overlay.png");
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ZIndex = 8;
    ImageLabel2.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "GemGap";
    Frame5.LayoutOrder = 4;
    Frame5.BackgroundTransparency = 1;
    Frame5.Parent = Frame2;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "GemCount";
    Frame6.LayoutOrder = 5;
    Frame6.BackgroundTransparency = 1;
    Frame6.Parent = Frame2;
    local u17 = text(Frame6, "Amount", InventoryChrome.FONT_SEMI);
    u17.Size = UDim2.fromScale(1, 1);
    u17.TextScaled = true;
    u17.TextTruncate = Enum.TextTruncate.None;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 11;
    UITextSizeConstraint.Parent = u17;
    local AmountShadow = Frame6:FindFirstChild("AmountShadow");
    local u18 = UITextSizeConstraint:Clone();
    u18.Parent = AmountShadow;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "LunariumGap";
    Frame7.LayoutOrder = 6;
    Frame7.BackgroundTransparency = 1;
    Frame7.Parent = Frame2;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "LunariumIcon";
    Frame8.LayoutOrder = 7;
    Frame8.BackgroundTransparency = 1;
    Frame8.Parent = Frame2;
    local v19 = ItemAtlas[BannerConfig.ITEM_LUNARIUM];

    if v19 then
        ItemIcon.Draw(Frame8, v19, UDim2.fromScale(1, 1), true);
    end;

    for _, child in ipairs(Frame8:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 8;
        end;
    end;

    local Frame9 = Instance.new("Frame");
    Frame9.Name = "LunariumIconGap";
    Frame9.LayoutOrder = 8;
    Frame9.BackgroundTransparency = 1;
    Frame9.Parent = Frame2;
    local Frame10 = Instance.new("Frame");
    Frame10.Name = "LunariumCount";
    Frame10.LayoutOrder = 9;
    Frame10.BackgroundTransparency = 1;
    Frame10.Parent = Frame2;
    local u20 = text(Frame10, "Amount", InventoryChrome.FONT_SEMI);
    u20.Size = UDim2.fromScale(1, 1);
    u20.TextScaled = true;
    u20.TextTruncate = Enum.TextTruncate.None;
    local u21 = UITextSizeConstraint:Clone();
    u21.Parent = u20;
    local u22 = UITextSizeConstraint:Clone();
    u22.Parent = Frame10:FindFirstChild("AmountShadow");
    local Part = Instance.new("Part");
    Part.Name = "ProfilePortraitRoot";
    local u23 = TopianRig.new(Part);
    u23.shadowGui.Enabled = false;
    u23:MountToCanvas(Frame);
    local u24 = false;
    local u25 = {
        x = 8,
        y = 8,
        width = 0,
        height = 0
    };
    local u26 = nil;

    local function syncVisible() -- Line: 272
        -- upvalues: ImageButton (copy), u24 (ref), u12 (copy)
        local v27 = u24;

        if v27 then
            if u12:GetAttribute("StoreOpen") == true then
                v27 = false;
            else
                v27 = u12:GetAttribute("TutorialOverrideHud") == true and true or u12:GetAttribute("HudHidden") ~= true;
            end;
        end;

        ImageButton.Visible = v27;
    end;

    local u28 = nil;
    local u29 = false;

    local function draw() -- Line: 278
        -- upvalues: u29 (ref), u28 (ref), u13 (copy), u23 (copy), u3 (ref), Frame (copy), BonfireWearables (ref)
        u29 = false;
        local v30 = u28 or u13;
        local Attribute = v30:GetAttribute("SkinId");

        if typeof(Attribute) ~= "number" then
            local Attribute2 = u13:GetAttribute("SkinId");
            Attribute = typeof(Attribute2) ~= "number" and 0 or Attribute2;
        end;

        u23:SetSkinColor(Attribute);
        local Attribute2 = v30:GetAttribute("RoleSkin");

        if typeof(Attribute2) ~= "number" then
            Attribute2 = u13:GetAttribute("RoleSkin");
        end;

        if typeof(Attribute2) ~= "number" then
            Attribute2 = nil;
        end;

        u23:SetRoleSkin(Attribute2);

        for _, v in ipairs(u3) do
            v.equip(u23, 0);
            local Attribute3 = v30:GetAttribute(v.slot);
            local v31 = typeof(Attribute3) ~= "number" and 0 or Attribute3;

            if v31 ~= 0 then
                v.equip(u23, v31);
            end;
        end;

        local ApplyPose = u23.ApplyPose;
        local v32 = {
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
        local Attribute3 = v30:GetAttribute("HairColor");

        if typeof(Attribute3) ~= "Color3" then
            Attribute3 = nil;
        end;

        v32.hairColor = Attribute3;
        local Attribute4 = v30:GetAttribute("EyeColor");

        if typeof(Attribute4) ~= "Color3" then
            Attribute4 = nil;
        end;

        v32.eyeColor = Attribute4;
        local Attribute5 = v30:GetAttribute("PlaymodTint");

        if typeof(Attribute5) ~= "Color3" then
            Attribute5 = nil;
        end;

        v32.playmodTint = Attribute5;
        local success, result = pcall(ApplyPose, u23, v32);

        if not success then
            warn("[ProfileCard]", result);
        end;

        u23:MountToCanvas(Frame);
        local ApplyStaticToRig = BonfireWearables.ApplyStaticToRig;
        local Attribute6 = v30:GetAttribute("HatId");
        local v33 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
        local Attribute7 = v30:GetAttribute("BackId");
        ApplyStaticToRig(u23, Frame, v33, typeof(Attribute7) ~= "number" and 0 or Attribute7, false);
    end;

    local function queueDraw() -- Line: 301
        -- upvalues: u29 (ref), u24 (ref), draw (copy)
        if u29 or not u24 then
            return;
        end;

        u29 = true;
        task.defer(draw);
    end;

    local function updateName() -- Line: 307
        -- upvalues: u16 (copy), TopianNames (ref), u13 (copy)
        u16.Text = TopianNames.RenderColored(TopianNames.Display(u13));
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = -1;
    local u34 = nil;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 315
        -- upvalues: u17 (copy), NumberValue (copy)
        local math_round_ret = math.round(NumberValue.Value);
        local math_max_ret = math.max(0, math_round_ret);
        u17.Text = string.format("%.0f", math_max_ret):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
    end);

    local function updateGems() -- Line: 318
        -- upvalues: u13 (copy), u34 (ref), NumberValue (copy), u24 (ref), ImageButton (copy), GuiService (ref), u17 (copy), GameConsole (ref), ImageLabel2 (copy), TweenService (ref), TweenInfo_new_ret2 (ref)
        local Attribute = u13:GetAttribute("Gems");
        local v35 = (typeof(Attribute) ~= "number" or (Attribute < 0 or Attribute >= (1 / 0))) and 0 or math.floor(Attribute);

        if u34 then
            u34:Cancel();
            u34 = nil;
        end;

        local Value = NumberValue.Value;

        if Value < 0 or not (u24 and (ImageButton.Visible and not GuiService.ReducedMotionEnabled)) then
            NumberValue.Value = v35;
            u17.Text = string.format("%.0f", v35):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();

            return;
        end;

        if Value < v35 then
            GameConsole.Pop(ImageLabel2, 1.35);
        end;

        local v36 = TweenService:Create(NumberValue, TweenInfo_new_ret2, {
            Value = v35
        });
        u34 = v36;
        v36:Play();
    end;

    local u37 = -1;

    local function updateLunarium() -- Line: 338
        -- upvalues: u13 (copy), BannerConfig (ref), u20 (copy), u37 (ref), ImageButton (copy), Frame8 (copy), GameConsole (ref)
        local Attribute = u13:GetAttribute(BannerConfig.ATTRIBUTE);
        local Decode = BannerConfig.Decode;

        if typeof(Attribute) ~= "string" then
            Attribute = nil;
        end;

        local lu = Decode(Attribute).lu;
        u20.Text = string.format("%.0f", lu):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
        local v38 = u37 >= 0 and (u37 < lu and ImageButton.Visible) and Frame8:FindFirstChildWhichIsA("GuiObject");

        if v38 then
            GameConsole.Pop(v38, 1.35);
        end;

        u37 = lu;
    end;

    local u39 = 0;

    local function updateLevel() -- Line: 349
        -- upvalues: u13 (copy), ImageLabel (copy), Frame3 (copy), TextLabel (copy), u39 (ref), ImageButton (copy), GameConsole (ref)
        local Attribute = u13:GetAttribute("Level");
        local v40;

        if typeof(Attribute) == "number" then
            v40 = Attribute >= 1;
        else
            v40 = false;
        end;

        ImageLabel.Visible = v40;
        Frame3.Visible = v40;

        if not v40 then
            return;
        end;

        local math_floor_ret = math.floor(Attribute);
        TextLabel.Text = "Lv " .. math_floor_ret;

        if u39 > 0 and (u39 < math_floor_ret and ImageButton.Visible) then
            GameConsole.Pop(ImageLabel, 1.4);
        end;

        u39 = math_floor_ret;
    end;

    local u41 = false;

    local function publish() -- Line: 365
        -- upvalues: u24 (ref), u25 (copy), u41 (ref), u12 (copy)
        local v42 = u24 and u25.width > 0;

        if not (v42 or u41) then
            return;
        end;

        u41 = v42;

        if not v42 then
            if u12:GetAttribute("HudProfileOwner") == "profile" then
                u12:SetAttribute("HudProfileOwner", nil);
                u12:SetAttribute("HudProfileLeft", nil);
                u12:SetAttribute("HudProfileRight", nil);
                u12:SetAttribute("HudProfileBottom", nil);
            end;

            return;
        end;

        u12:SetAttribute("HudProfileOwner", "profile");
        u12:SetAttribute("HudProfileLeft", u25.x);
        u12:SetAttribute("HudProfileRight", u25.x + u25.width);
        u12:SetAttribute("HudProfileBottom", u25.y + u25.height);
    end;

    local function fitGems() -- Line: 385
        -- upvalues: Frame4 (copy), Frame5 (copy), Frame7 (copy), Frame8 (copy), Frame9 (copy), ImageLabel (copy), Frame3 (copy), Frame2 (copy), Frame6 (copy), Frame10 (copy)
        local v43 = Frame4.Size.X.Offset + Frame5.Size.X.Offset + Frame7.Size.X.Offset + Frame8.Size.X.Offset + Frame9.Size.X.Offset;

        if ImageLabel.Visible then
            v43 = v43 + (ImageLabel.AbsoluteSize.X + Frame3.Size.X.Offset);
        end;

        local math_max_ret = math.max(40, Frame2.Size.X.Offset - v43);
        local math_round_ret = math.round(math_max_ret * 0.56);
        Frame6.Size = UDim2.fromOffset(math_round_ret, Frame6.Size.Y.Offset);
        Frame10.Size = UDim2.fromOffset(math_max_ret - math_round_ret, Frame6.Size.Y.Offset);
    end;

    ImageLabel:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitGems);
    ImageLabel:GetPropertyChangedSignal("Visible"):Connect(fitGems);

    local function resize() -- Line: 397
        -- upvalues: u12 (copy), GuiService (ref), HudDevice (ref), ImageButton (copy), ChatFill (copy), u25 (copy), u26 (ref), u15 (copy), Frame (copy), TopianRig (ref), Vector2_new_ret2 (ref), u16 (copy), Frame2 (copy), TextLabel (copy), ImageLabel (copy), UIPadding (copy), Frame3 (copy), Frame4 (copy), Frame5 (copy), UITextSizeConstraint (copy), u18 (copy), Frame6 (copy), u21 (copy), u22 (copy), Frame7 (copy), Frame8 (copy), Frame9 (copy), fitGems (copy), publish (copy)
        local AbsoluteSize = u12.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v44 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v44);
        local math_max_ret = math.max(0, math_round_ret);
        local v45 = HudDevice.Compact(u12);
        local v46;

        if v45 then
            local math_min_ret = math.min(AbsoluteSize.X * 0.044, AbsoluteSize.Y * 0.078);
            local math_round_ret2 = math.round(math_min_ret);
            v46 = math.clamp(math_round_ret2, 40, 58);
        else
            local math_min_ret = math.min(AbsoluteSize.X * 0.052, AbsoluteSize.Y * 0.088);
            local math_round_ret2 = math.round(math_min_ret);
            v46 = math.clamp(math_round_ret2, 46, 74);
        end;

        ImageButton.SliceScale = v45 and 0.7 or 1;
        local v47;

        if v45 then
            v47 = UDim2.fromOffset(5, 6);
        else
            v47 = UDim2.fromOffset(7, 8);
        end;

        ChatFill.Position = v47;
        local v48;

        if v45 then
            v48 = UDim2.new(1, -12, 1, -13);
        else
            v48 = UDim2.new(1, -17, 1, -18);
        end;

        ChatFill.Size = v48;
        local v49 = v45 and 7 or 10;
        local math_round_ret2 = math.round(v46 * 0.1);
        local math_max_ret2 = math.max(v45 and 4 or 5, math_round_ret2);
        local math_min_ret = math.min(AbsoluteSize.X * 0.006, 10);
        local math_round_ret3 = math.round(math_min_ret);
        local math_max_ret3 = math.max(6, math_round_ret3);
        local math_round_ret4 = math.round(v46 * 4.4);
        u25.width = math.max(math_round_ret4, v46 + math_max_ret2 * 2 + (v45 and 176 or 188)) + v49 * 2;
        u25.height = v46 + v49 * 2;
        u25.x = math_max_ret3;

        if math_max_ret > 0 then
            math_max_ret3 = math_max_ret;
        end;

        u25.y = math_max_ret3 + 2;

        if not u26 then
            ImageButton.Position = UDim2.fromOffset(u25.x, u25.y);
        end;

        ImageButton.Size = UDim2.fromOffset(u25.width, u25.height);
        u15.Position = UDim2.fromOffset(v49 - 1, v49 - 2);
        u15.Size = UDim2.fromOffset(v46, v46);
        local v50 = v46 * 0.84 / 32;
        Frame.Size = UDim2.fromOffset(TopianRig.CANVAS_PX * v50, TopianRig.CANVAS_PX * v50);
        Frame.Position = UDim2.new(0.5, -Vector2_new_ret2.X * v50, 0.5, -Vector2_new_ret2.Y * v50);
        local v51 = v49 + v46 + math_max_ret2;
        local v52 = u25.width - v51 - v49;
        local math_round_ret5 = math.round(v46 * 0.34);
        local math_max_ret4 = math.max(v45 and 15 or 16, math_round_ret5);
        u16.TextSize = math_max_ret4;
        u16.Position = UDim2.fromOffset(v51, v49 - 2 + math.round(v46 * 0.04));
        u16.Size = UDim2.fromOffset(v52, (math.round(math_max_ret4 * 1.25)));
        local math_round_ret6 = math.round(v46 * 0.44);
        Frame2.Position = UDim2.fromOffset(v51, v49 - 2 + v46 - math_round_ret6);
        Frame2.Size = UDim2.fromOffset(v52, math_round_ret6);
        local math_round_ret7 = math.round(v46 * 0.27);
        local math_max_ret5 = math.max(v45 and 12 or 13, math_round_ret7);
        TextLabel.TextSize = math_max_ret5;
        ImageLabel.Size = UDim2.fromOffset(0, math_max_ret5 + 9);
        local UDim_new = UDim.new;
        local math_round_ret8 = math.round(math_max_ret5 * 0.5);
        UIPadding.PaddingLeft = UDim_new(0, (math.max(5, math_round_ret8)));
        local UDim_new2 = UDim.new;
        local math_round_ret9 = math.round(math_max_ret5 * 0.6);
        UIPadding.PaddingRight = UDim_new2(0, (math.max(7, math_round_ret9)));
        UIPadding.PaddingBottom = UDim.new(0, 2);
        local math_round_ret10 = math.round(v46 * 0.1);
        local math_max_ret6 = math.max(4, math_round_ret10);
        Frame3.Size = UDim2.fromOffset(math_max_ret6, 1);
        local math_round_ret11 = math.round(v46 * 0.32);
        Frame4.Size = UDim2.fromOffset(math_round_ret11, math_round_ret11);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret12 = math.round(math_max_ret6 * 0.6);
        Frame5.Size = UDim2_fromOffset(math.max(3, math_round_ret12), 1);
        local math_round_ret13 = math.round(v46 * 0.31);
        UITextSizeConstraint.MaxTextSize = math.max(v45 and 14 or 16, math_round_ret13);
        u18.MaxTextSize = UITextSizeConstraint.MaxTextSize;
        Frame6.Size = UDim2.fromOffset(0, (math.round(UITextSizeConstraint.MaxTextSize * 1.2)));
        u21.MaxTextSize = UITextSizeConstraint.MaxTextSize;
        u22.MaxTextSize = UITextSizeConstraint.MaxTextSize;
        Frame7.Size = UDim2.fromOffset(math_max_ret6, 1);
        Frame8.Size = UDim2.fromOffset(math_round_ret11, math_round_ret11);
        Frame9.Size = Frame5.Size;
        fitGems();
        publish();
    end;

    local function slideIn() -- Line: 468
        -- upvalues: u26 (ref), u25 (copy), GuiService (ref), ImageButton (copy), TweenService (ref), TweenInfo_new_ret (ref)
        if u26 then
            u26:Cancel();
            u26 = nil;
        end;

        local UDim2_fromOffset_ret = UDim2.fromOffset(u25.x, u25.y);

        if GuiService.ReducedMotionEnabled then
            ImageButton.Position = UDim2_fromOffset_ret;

            return;
        end;

        ImageButton.Position = UDim2.fromOffset(-u25.width - 8, u25.y);
        local u53 = TweenService:Create(ImageButton, TweenInfo_new_ret, {
            Position = UDim2_fromOffset_ret
        });
        u26 = u53;
        u53.Completed:Once(function() -- Line: 481
            -- upvalues: u26 (ref), u53 (copy)
            if u26 == u53 then
                u26 = nil;
            end;
        end);
        u53:Play();
    end;

    local u54 = nil;

    local function watchCharacter(p55: userdata?) -- Line: 488
        -- upvalues: u54 (ref), u28 (ref), u2 (ref), u29 (ref), u24 (ref), draw (copy)
        if u54 then
            u54:Disconnect();
        end;

        u54 = nil;
        u28 = p55;

        if p55 then
            u54 = p55.AttributeChanged:Connect(function(p56) -- Line: 493
                -- upvalues: u2 (ref), u29 (ref), u24 (ref), draw (ref)
                if table.find(u2, p56) and not u29 then
                    if not u24 then
                        return;
                    end;

                    u29 = true;
                    task.defer(draw);
                end;
            end);
        end;

        if not u29 then
            if not u24 then
                return;
            end;

            u29 = true;
            task.defer(draw);
        end;
    end;

    local u57 = {
        u12:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize),
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize),
        u13:GetAttributeChangedSignal("Gems"):Connect(updateGems),
        u13:GetAttributeChangedSignal(BannerConfig.ATTRIBUTE):Connect(updateLunarium),
        u13:GetAttributeChangedSignal("Level"):Connect(updateLevel),
        u13:GetAttributeChangedSignal("TopianName"):Connect(updateName),
        u13:GetAttributeChangedSignal(TopianNames.NICK):Connect(updateName),
        u13:GetAttributeChangedSignal("SkinId"):Connect(queueDraw),
        u13:GetAttributeChangedSignal("RoleSkin"):Connect(queueDraw),
        u13.CharacterAdded:Connect(watchCharacter),
        u12:GetAttributeChangedSignal("StoreOpen"):Connect(syncVisible),
        u12:GetAttributeChangedSignal("HudHidden"):Connect(syncVisible),
        u12:GetAttributeChangedSignal("TutorialOverrideHud"):Connect(syncVisible),
        ImageButton.Activated:Connect(function() -- Line: 514
            -- upvalues: GameAudio (ref), u14 (copy)
            GameAudio.Play("Click");
            u14();
        end)
    };
    ImageButton.Destroying:Once(function() -- Line: 519
        -- upvalues: u57 (copy), u54 (ref), u34 (ref), u23 (copy), Part (copy), u12 (copy)
        for _, v in ipairs(u57) do
            v:Disconnect();
        end;

        if u54 then
            u54:Disconnect();
        end;

        if u34 then
            u34:Cancel();
        end;

        u23:Destroy();
        Part:Destroy();

        if u12:GetAttribute("HudProfileOwner") == "profile" then
            u12:SetAttribute("HudProfileOwner", nil);
            u12:SetAttribute("HudProfileLeft", nil);
            u12:SetAttribute("HudProfileRight", nil);
            u12:SetAttribute("HudProfileBottom", nil);
        end;
    end);
    u16.Text = TopianNames.RenderColored(TopianNames.Display(u13));
    updateGems();
    updateLunarium();
    updateLevel();
    resize();
    local Character = u13.Character;

    if u54 then
        u54:Disconnect();
    end;

    u54 = nil;
    u28 = Character;

    if Character then
        u54 = Character.AttributeChanged:Connect(function(p58) -- Line: 493
            -- upvalues: u2 (ref), u29 (ref), u24 (ref), draw (copy)
            if table.find(u2, p58) and not u29 then
                if not u24 then
                    return;
                end;

                u29 = true;
                task.defer(draw);
            end;
        end);
    end;

    if not u29 and u24 then
        u29 = true;
        task.defer(draw);
    end;

    return {
        Button = ImageButton,

        SetVisible = function(p59: boolean) -- Line: 542, Name: SetVisible
            -- upvalues: u24 (ref), ImageButton (copy), u12 (copy), u29 (ref), draw (copy), slideIn (copy), publish (copy)
            if p59 == u24 then
                return;
            end;

            u24 = p59;
            local v60 = u24;

            if v60 then
                if u12:GetAttribute("StoreOpen") == true then
                    v60 = false;
                else
                    v60 = u12:GetAttribute("TutorialOverrideHud") == true and true or u12:GetAttribute("HudHidden") ~= true;
                end;
            end;

            ImageButton.Visible = v60;

            if p59 then
                if not u29 and u24 then
                    u29 = true;
                    task.defer(draw);
                end;

                if ImageButton.Visible and u12.Enabled then
                    slideIn();
                end;
            end;

            publish();
        end
    };
end;

return v1;