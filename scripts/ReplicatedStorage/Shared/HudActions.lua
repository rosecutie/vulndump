-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local GameConsole = require(script.Parent.GameConsole);
local HudLayout = require(script.Parent.HudLayout);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local Color3_fromRGB_ret = Color3.fromRGB(184, 24, 56);
local v1 = {};

local function makeButton(p2: userdata, p3: string, p4: string, p5, p6) -- Line: 16
    -- upvalues: AssetImages (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p3;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0);
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Active = true;
    ImageButton.Selectable = false;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get(p4);
    ImageButton.ImageRectOffset = p5;
    ImageButton.ImageRectSize = p6;
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.Parent = p2;

    return ImageButton;
end;

function v1.mount(u7: userdata, u8: userdata) -- Line: 33
    -- upvalues: makeButton (copy), AssetImages (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), ItemAtlas (copy), ItemIcon (copy), GuiService (copy), GameConsole (copy), HudLayout (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "HudActions";
    Frame.AnchorPoint = Vector2.new(1, 0);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 6;
    Frame.Parent = u7;
    local u9 = makeButton(Frame, "MenuButton", "menu_button.png", Vector2.new(3, 3), Vector2.new(138, 135));
    u9.Selectable = true;
    u9.AutoButtonColor = true;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "MailBadge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = Color3_fromRGB_ret;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.AnchorPoint = Vector2.new(1, 0);
    ImageLabel.Position = UDim2.new(1, 4, 0, -4);
    ImageLabel.Size = UDim2.fromOffset(28, 28);
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = u9.ZIndex + 2;
    ImageLabel.Parent = u9;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextSize = 16;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Text = "";
    TextLabel.ZIndex = u9.ZIndex + 3;
    TextLabel.Parent = ImageLabel;
    local u10 = 28;

    local function sizeMailBadge() -- Line: 75
        -- upvalues: TextLabel (copy), u10 (ref), ImageLabel (copy)
        local v11;

        if #TextLabel.Text >= 2 then
            v11 = math.round(u10 * 1.32);
        else
            v11 = u10;
        end;

        ImageLabel.Size = UDim2.fromOffset(v11, u10);
    end;

    local u12 = makeButton(Frame, "ChatButton", "chat_button.png", Vector2.new(2, 1), Vector2.new(134, 105));
    local u13 = makeButton(Frame, "FriendButton", "friend_button.png", Vector2.new(18, 18), Vector2.new(109, 109));
    u13.Selectable = true;
    u13.AutoButtonColor = true;
    u12.Selectable = true;
    u12.AutoButtonColor = true;
    u12.Visible = false;
    local u14 = makeButton(Frame, "ShopButton", "shop_bag_button.png", Vector2.new(18, 18), Vector2.new(109, 109));
    u14.Selectable = true;
    u14.AutoButtonColor = true;
    local u15 = makeButton(Frame, "BannerButton", "shop_bag_button.png", Vector2.new(18, 18), Vector2.new(109, 109));
    u15.Selectable = true;
    u15.AutoButtonColor = true;
    u15.Visible = false;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Cover";
    Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame2.BorderSizePixel = 0;
    Frame2.Position = UDim2.fromScale(0.05504587155963303, 0.05504587155963303);
    Frame2.Size = UDim2.fromScale(0.7798165137614679, 0.7798165137614679);
    Frame2.ZIndex = u15.ZIndex + 1;
    Frame2.Parent = u15;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.12, 0);
    UICorner.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Token";
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.44036697247706424, 0.44036697247706424);
    Frame3.Size = UDim2.fromScale(0.62, 0.62);
    Frame3.Parent = u15;
    local v16 = ItemAtlas[9512];
    Frame3.ZIndex = u15.ZIndex + 2;

    if v16 then
        ItemIcon.Draw(Frame3, v16, UDim2.fromScale(1, 1), true);
    end;

    for _, child in ipairs(Frame3:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = u15.ZIndex + 2;
        end;
    end;

    local u17 = makeButton(Frame, "RiftButton", "shop_bag_button.png", Vector2.new(18, 18), Vector2.new(109, 109));
    u17.Selectable = true;
    u17.AutoButtonColor = true;
    u17.Visible = false;
    local v18 = Frame2:Clone();
    v18.ZIndex = u17.ZIndex + 1;
    v18.Parent = u17;
    local v19 = AssetImages.Get("rift_portals.png");

    if string.find(v19, "rbxassetid://", 1, true) then
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Portal";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.fromScale(0.44036697247706424, 0.44036697247706424);
        ImageLabel2.Size = UDim2.fromScale(0.72, 0.72);
        ImageLabel2.Image = v19;
        ImageLabel2.ImageRectOffset = Vector2.new(0, 576);
        ImageLabel2.ImageRectSize = Vector2.new(64, 96);
        ImageLabel2.ScaleType = Enum.ScaleType.Fit;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = u17.ZIndex + 2;
        ImageLabel2.Parent = u17;
    else
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Portal";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.Position = UDim2.fromScale(0.05504587155963303, 0.05504587155963303);
        TextLabel2.Size = UDim2.fromScale(0.7798165137614679, 0.7798165137614679);
        TextLabel2.FontFace = InventoryChrome.FONT;
        TextLabel2.Text = "Rift";
        TextLabel2.TextScaled = true;
        TextLabel2.TextColor3 = InventoryChrome.ButtonColors.Text;
        u17.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
        TextLabel2.ZIndex = u17.ZIndex + 2;
        TextLabel2.Parent = u17;
    end;

    local u20 = false;
    local u21 = nil;
    local u22 = 0;

    local function resize() -- Line: 165
        -- upvalues: u7 (copy), GuiService (ref), Frame (copy), u9 (copy), u10 (ref), TextLabel (copy), ImageLabel (copy), u12 (copy), u13 (copy), u14 (copy), u15 (copy), u17 (copy), u20 (ref), u22 (ref), u21 (ref)
        local AbsoluteSize = u7.AbsoluteSize;
        local math_min_ret = math.min(AbsoluteSize.X * 0.078, AbsoluteSize.Y * 0.104);
        local math_round_ret = math.round(math_min_ret);
        local math_clamp_ret = math.clamp(math_round_ret, 46, 100);
        local math_floor_ret = math.floor((AbsoluteSize.Y * 0.68 - 10) / 5.1);
        local math_min_ret2 = math.min(math_clamp_ret, math_floor_ret);
        local math_max_ret = math.max(44, math_min_ret2);
        local math_round_ret2 = math.round(math_max_ret * 0.12);
        local v23 = math_max_ret + math_round_ret2;
        local math_max_ret2 = math.max(math_round_ret2, 10);
        local TopbarInset = GuiService.TopbarInset;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v24 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_max_ret3 = math.max(0, v24);
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.None);
        local v25 = InsetArea.Max.X - InsetArea2.Min.X - math.max(math_max_ret, 56) - math_max_ret2 >= TopbarInset.Min.X + math_max_ret2;
        Frame.Position = UDim2.new(1, -math_max_ret2, 0, math_max_ret2 + (v25 and 0 or math_max_ret3));
        local math_round_ret3 = math.round(math_max_ret * 0.88);
        local math_max_ret4 = math.max(45, math_round_ret3);
        u9.Size = UDim2.fromOffset(math_max_ret4, (math.round(math_max_ret4 * 135 / 138)));
        u9.Position = UDim2.new(0.5, 0, 0, 0);
        local v26 = math_max_ret4 <= 52;
        local v27;

        if v26 then
            v27 = 24;
        else
            local math_round_ret4 = math.round(math_max_ret4 * 0.36);
            v27 = math.clamp(math_round_ret4, 28, 32);
        end;

        u10 = v27;
        local v28;

        if v26 then
            v28 = 13;
        else
            local math_round_ret4 = math.round(u10 * 0.56);
            v28 = math.clamp(math_round_ret4, 16, 18);
        end;

        TextLabel.TextSize = v28;
        local v29;

        if #TextLabel.Text >= 2 then
            v29 = math.round(u10 * 1.32);
        else
            v29 = u10;
        end;

        ImageLabel.Size = UDim2.fromOffset(v29, u10);
        local math_max_ret5 = math.max(56, math_max_ret);
        u12.Size = UDim2.fromOffset(math_max_ret5, (math.round(math_max_ret5 * 105 / 134)));
        u12.Position = UDim2.new(0.5, 0, 0, v23);
        local math_round_ret4 = math.round(math_max_ret * 0.76);
        local math_max_ret6 = math.max(44, math_round_ret4);
        u13.Size = UDim2.fromOffset(math_max_ret6, math_max_ret6);
        u13.Position = UDim2.new(0.5, 0, 0, v23 * 2);
        u14.Size = u13.Size;
        u14.Position = UDim2.new(0.5, 0, 0, v23 * 3);
        u15.Size = u13.Size;
        u15.Position = UDim2.new(0.5, 0, 0, v23 * 3 + math_max_ret6 + math.round(math_round_ret2 * 1.5));
        u17.Size = u13.Size;
        u17.Position = u13.Position;
        local v30;

        if u15.Visible then
            v30 = v23 * 3 + math_max_ret6 * 2 + math.round(math_round_ret2 * 1.5);
        else
            v30 = v23 * 3 + math_max_ret6;
        end;

        if u20 then
            v30 = v23 * 2 + math_max_ret6;
        end;

        Frame.Size = UDim2.fromOffset(math_max_ret5, v30);
        u22 = Frame.Position.Y.Offset + v23;
        u21.Apply(u20, math_max_ret3);
    end;

    local function publishBounds() -- Line: 217
        -- upvalues: u7 (copy), Frame (copy), u22 (ref)
        local AbsolutePosition = u7.AbsolutePosition;
        local v31 = Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y - AbsolutePosition.Y;
        u7:SetAttribute("HudColumnLeft", (math.floor(Frame.AbsolutePosition.X - AbsolutePosition.X)));
        u7:SetAttribute("HudColumnBottom", (math.ceil(v31)));
        u7:SetAttribute("HudRailLeft", (math.floor(Frame.AbsolutePosition.X - AbsolutePosition.X)));
        u7:SetAttribute("HudChatTop", u22);
    end;

    local u32 = { Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(publishBounds), Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(publishBounds), u15:GetPropertyChangedSignal("Visible"):Connect(publishBounds) };
    local u33 = u7:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    local u34 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);

    local function syncBanner() -- Line: 238
        -- upvalues: u20 (ref), u8 (copy), u15 (copy), resize (copy), publishBounds (copy)
        local v35 = not u20 and u8:GetAttribute("BannerAccess") == true;

        if u15.Visible == v35 then
            return;
        end;

        u15.Visible = v35;
        resize();
        publishBounds();
    end;

    local u36 = u8:GetAttributeChangedSignal("BannerAccess"):Connect(syncBanner);
    local u37 = -1;

    local function syncMailBadge() -- Line: 247
        -- upvalues: u8 (copy), u20 (ref), ImageLabel (copy), TextLabel (copy), u10 (ref), u37 (ref), GameConsole (ref)
        local Attribute = u8:GetAttribute("MailUnread");
        local v38 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or Attribute <= 0)) and 0 or math.floor(Attribute);
        local v39 = not u20 and v38 > 0;
        ImageLabel.Visible = v39;

        if v39 then
            TextLabel.Text = v38 >= 10 and "9+" or tostring(v38);
            local v40;

            if #TextLabel.Text >= 2 then
                v40 = math.round(u10 * 1.32);
            else
                v40 = u10;
            end;

            ImageLabel.Size = UDim2.fromOffset(v40, u10);

            if u37 >= 0 and u37 < v38 then
                GameConsole.Pop(ImageLabel, 1.28);
            end;
        else
            TextLabel.Text = "";
        end;

        u37 = v38;
    end;

    local u41 = u8:GetAttributeChangedSignal("MailUnread"):Connect(syncMailBadge);

    local function syncHidden() -- Line: 266
        -- upvalues: Frame (copy), u7 (copy)
        local v42 = not Frame:GetAttribute("Editing") and (u7:GetAttribute("TutorialOverrideHud") == true and true or u7:GetAttribute("HudHidden") ~= true);
        Frame.Visible = v42;
    end;

    Frame:GetAttributeChangedSignal("Editing"):Connect(syncHidden);
    u21 = HudLayout.mount(u7, Frame, {
        u9,
        u12,
        u13,
        u14,
        u15
    }, u17, resize);
    local u43 = u7:GetAttributeChangedSignal("HudHidden"):Connect(syncHidden);
    local u44 = u7:GetAttributeChangedSignal("TutorialOverrideHud"):Connect(syncHidden);
    local v45 = not Frame:GetAttribute("Editing") and (u7:GetAttribute("TutorialOverrideHud") == true and true or u7:GetAttribute("HudHidden") ~= true);
    Frame.Visible = v45;
    Frame.Destroying:Once(function() -- Line: 275
        -- upvalues: u43 (copy), u44 (copy), u33 (copy), u34 (copy), u36 (copy), u41 (copy), u32 (copy)
        u43:Disconnect();
        u44:Disconnect();
        u33:Disconnect();
        u34:Disconnect();
        u36:Disconnect();
        u41:Disconnect();

        for _, v in ipairs(u32) do
            v:Disconnect();
        end;
    end);

    local function syncRift() -- Line: 288
        -- upvalues: u7 (copy), u20 (ref), u17 (copy), u13 (copy), u14 (copy), u8 (copy), u15 (copy), resize (copy), publishBounds (copy), syncMailBadge (copy)
        local v46 = u7:GetAttribute("RiftMode") == true;
        local v47 = v46 or (u7:GetAttribute("DinerMode") == true and true or u7:GetAttribute("DungeonMode") == true);

        if v47 == u20 and u17.Visible == v46 then
            return;
        end;

        u20 = v47;
        u13.Visible = not v47;
        u17.Visible = v46;
        u14.Visible = not v47;
        local v48 = not u20 and u8:GetAttribute("BannerAccess") == true;

        if u15.Visible ~= v48 then
            u15.Visible = v48;
            resize();
            publishBounds();
        end;

        syncMailBadge();
        resize();
        publishBounds();
    end;

    local u49 = u7:GetAttributeChangedSignal("RiftMode"):Connect(syncRift);
    local u50 = u7:GetAttributeChangedSignal("DinerMode"):Connect(syncRift);
    local u51 = u7:GetAttributeChangedSignal("DungeonMode"):Connect(syncRift);
    Frame.Destroying:Once(function() -- Line: 304
        -- upvalues: u49 (copy), u50 (copy), u51 (copy)
        u49:Disconnect();
        u50:Disconnect();
        u51:Disconnect();
    end);
    resize();
    syncRift();
    local v52 = not u20 and u8:GetAttribute("BannerAccess") == true;

    if u15.Visible ~= v52 then
        u15.Visible = v52;
        resize();
        publishBounds();
    end;

    syncMailBadge();
    publishBounds();

    return u12, u9, u13, u14, u15, u17;
end;

return v1;