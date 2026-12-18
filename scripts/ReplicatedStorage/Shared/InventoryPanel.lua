-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local FireflySwordLevels = require(script_Parent.FireflySwordLevels);
local ItemAtlas = require(script_Parent.ItemAtlas);
local GameAudio = require(script_Parent.GameAudio);
local InventoryConfig = require(script_Parent.InventoryConfig);
require(script_Parent.AssetImages);
local ItemIcon = require(script_Parent.ItemIcon);
local ItemTint = require(script_Parent.ItemTint);
local InventoryChrome = require(script_Parent.InventoryChrome);
local FishPrices = require(script_Parent.FishPrices);
local FisherLevels = require(script_Parent.FisherLevels);
local DungeonChestConfig = require(script_Parent.DungeonChestConfig);
local Sprite = ItemIcon.Sprite;
local Color3_fromRGB_ret = Color3.fromRGB(241, 251, 255);
local COUNT_FONT = InventoryChrome.COUNT_FONT;
local TweenInfo_new_ret = TweenInfo.new(0.23, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local u1 = {
    [242] = true,
    [1796] = true,
    [7188] = true,
    [1486] = true,
    [6802] = true
};
local u2 = { "ShirtId", "PantsId", "FeetId", "HairId", "HatId", "FaceItemId", "BackId", "HandId", "ChestId", "AncesId" };

for _, v in require(script_Parent.SalesManConfig).CATEGORIES do
    u1[v.currencyId] = true;
    u1[v.bundleId] = true;
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret3 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret4 = Color3.fromRGB(44, 98, 122);
local Color3_fromRGB_ret5 = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret6 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret7 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret8 = Color3.fromRGB(214, 240, 250);
local u3 = { "Backpack", "Name", "Amount" };
local u4 = { "All", "Blocks", "Seeds", "Clothes", "Consumables", "Locks", "Fish" };
local u5 = {
    All = "all",
    Blocks = "blocks",
    Seeds = "seeds",
    Clothes = "clothes",
    Consumables = "consumables",
    Locks = "locks",
    Fish = "fish"
};
local u6 = { "Backpack", "Keepsakes" };
local Color3_fromRGB_ret9 = Color3.fromRGB(38, 96, 122);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 209, 102);
local Color3_fromRGB_ret11 = Color3.fromRGB(48, 32, 6);
local Color3_fromRGB_ret12 = Color3.fromRGB(255, 170, 120);
local Color3_fromRGB_ret13 = Color3.fromRGB(170, 230, 160);
local Color3_fromRGB_ret14 = Color3.fromRGB(255, 226, 150);

local function typeOf(p7) -- Line: 61
    -- upvalues: InventoryConfig (copy)
    if p7.kind == 64 then
        return "Fish";
    end;

    local v8 = InventoryConfig.Category(p7);

    return (v8 == "Block" or (v8 == "Background" or v8 == "Provider")) and "Blocks" or (v8 == "Seed" and "Seeds" or (v8 == "Clothing" and "Clothes" or (v8 == "Consumable" and "Consumables" or (v8 == "Lock" and "Locks" or "Tools"))));
end;

local function isEquipped(p9: userdata, p10: number?) -- Line: 72
    -- upvalues: ItemAtlas (copy), u2 (copy)
    local Character = p9.Character;

    if not (p10 and (Character and ItemAtlas[p10].kind == 20)) then
        return false;
    end;

    for _, v in ipairs(u2) do
        if Character:GetAttribute(v) == p10 then
            return true;
        end;
    end;

    return false;
end;

local function textLabel(p11: userdata, p12, p13: string, p14: number) -- Line: 81
    -- upvalues: InventoryChrome (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = p12;
    TextLabel.Text = p13;
    TextLabel.FontFace = InventoryChrome.FONT_MEDIUM;
    TextLabel.TextSize = p14;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = p11;

    return TextLabel;
end;

local function center(p15: userdata) -- Line: 94
    p15.AnchorPoint = Vector2.new(0.5, 0.5);
    p15.Position = UDim2.fromScale(0.5, 0.5);
end;

local function remoteLink(p16: userdata, p17: number?) -- Line: 102
    -- upvalues: ItemAtlas (copy)
    if p17 ~= 5640 then
        return nil;
    end;

    local Attribute = p16:GetAttribute("MagplantRemoteItem");
    local Attribute2 = p16:GetAttribute("MagplantRemoteCount");

    return typeof(Attribute) == "number" and (Attribute ~= 0 and ItemAtlas[Attribute]) and {
        id = Attribute,
        count = typeof(Attribute2) ~= "number" and 0 or Attribute2
    } or nil;
end;

local u18 = nil;
local Color3_fromRGB_ret15 = Color3.fromRGB(201, 242, 101);
local Color3_fromRGB_ret16 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret17 = Color3.fromRGB(255, 76, 66);
local Color3_fromRGB_ret18 = Color3.fromRGB(9, 31, 42);

local function paintDurability(p19: userdata, p20: number) -- Line: 119
    -- upvalues: u18 (ref), FisherLevels (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret15 (copy)
    local Durability = p19:FindFirstChild("Durability");
    local v21 = u18;

    if not (Durability and (Durability:IsA("Frame") and v21)) then
        return;
    end;

    local v22, v23 = FisherLevels.DurabilityLeft(v21, p20);

    if not (v22 and v23) then
        return;
    end;

    Durability.Visible = v22 < v23;
    local Left = Durability:FindFirstChild("Left");

    if not Left then
        return;
    end;

    local math_clamp_ret = math.clamp(v22 / v23, 0, 1);

    if v22 <= 0 then
        Left.Size = UDim2.fromScale(1, 1);
        Left.BackgroundColor3 = Color3_fromRGB_ret17;

        return;
    end;

    Left.Size = UDim2.fromScale(math_clamp_ret, 1);
    local v24;

    if math_clamp_ret <= FisherLevels.LOW_DURABILITY then
        v24 = Color3_fromRGB_ret16;
    else
        v24 = Color3_fromRGB_ret15;
    end;

    Left.BackgroundColor3 = v24;
end;

local function durabilityBar(p25: userdata, p26: number) -- Line: 138
    -- upvalues: Color3_fromRGB_ret18 (copy), paintDurability (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Durability";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret18;
    Frame.Position = UDim2.new(0.14, 0, 0, 7);
    Frame.Size = UDim2.new(0.72, 0, 0, 5);
    Frame.ZIndex = 4;
    Frame.Parent = p25;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Left";
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 4;
    Frame2.Parent = Frame;
    paintDurability(p25, p26);
end;

local function slot(p27: userdata, p28: number?, p29: number, p30: boolean, p31: function?, p32: boolean?, p33: table?, p34: boolean?) -- Line: 155
    -- upvalues: ItemAtlas (copy), InventoryConfig (copy), Sprite (copy), ItemIcon (copy), FireflySwordLevels (copy), script_Parent (copy), GuiService (copy), TweenService (copy), COUNT_FONT (copy), InventoryChrome (copy), FisherLevels (copy), durabilityBar (copy)
    local v35;

    if p28 then
        v35 = ItemAtlas[p28];
    else
        v35 = nil;
    end;

    local v36;

    if v35 then
        local v37, v38;
        v37, v38, v36 = InventoryConfig.Category(v35);
    else
        v36 = 7;
    end;

    local v39 = p32 and 6 or v36;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = not p28 and "EmptySlot" or "Item_" .. p28;
    TextButton.Selectable = v35 ~= nil;
    TextButton.Active = v35 ~= nil;
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromOffset(68, 68);
    TextButton.Parent = p27;
    local v40 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v39 % 3, (math.floor(v39 / 3))) * 40, 40, UDim2.fromScale(1, 1));
    v40.AnchorPoint = Vector2.new(0.5, 0.5);
    v40.Position = UDim2.fromScale(0.5, 0.5);

    if not v35 then
        return TextButton;
    end;

    local v41 = v35.seed and 0.51 or 0.8;
    ItemIcon.Draw(TextButton, v35, UDim2.fromScale(v41, v41), true);

    if FireflySwordLevels.IsSword(p28) and (require(script_Parent.FireflyRelease).Enabled and not GuiService.ReducedMotionEnabled) then
        local v42 = Sprite(TextButton, "battle_vfx_anim.png", Vector2.new(256, 448), 64, UDim2.fromScale(0.36, 0.36));
        v42.Name = "FireflyGlint";
        v42.AnchorPoint = Vector2.new(0.5, 0.5);
        v42.Position = UDim2.fromScale(0.31, 0.68);
        v42.Rotation = -18;
        local u43 = TweenService:Create(v42, TweenInfo.new(1.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Rotation = 67,
            ImageTransparency = 0.74,
            Position = UDim2.fromScale(0.74, 0.26)
        });
        TextButton.Destroying:Once(function() -- Line: 190
            -- upvalues: u43 (copy)
            u43:Cancel();
        end);
        u43:Play();
    end;

    local v44;

    if p33 then
        v44 = ItemAtlas[p33.id];
    else
        v44 = nil;
    end;

    if v44 and p33 then
        local Frame = Instance.new("Frame");
        Frame.Name = "RemoteItem";
        Frame.BackgroundTransparency = 1;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.58, 0.34);
        Frame.Size = UDim2.fromScale(0.38, 0.38);
        Frame.ZIndex = 3;
        Frame.Parent = TextButton;
        local v45 = v44.seed and 0.62 or 1;
        ItemIcon.Draw(Frame, v44, UDim2.fromScale(v45, v45), true);
        local v46 = p33.count <= 0;

        for _, descendant in ipairs(Frame:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = 3;
            end;

            if v46 and descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = 0.6;
            end;
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = v46 and "RemoteEmpty" or "RemoteCount";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = COUNT_FONT;
        local math_max_ret = math.max(0, p33.count);
        TextLabel.Text = tostring(math_max_ret);
        local v47;

        if v46 then
            v47 = Color3.fromRGB(255, 76, 66);
        else
            v47 = Color3.new(1, 1, 1);
        end;

        TextLabel.TextColor3 = v47;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Size = UDim2.fromScale(0.78, 0.39);
        TextLabel.Position = UDim2.fromScale(0.94, 0.97);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.TextScaled = true;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = TextButton;
        InventoryChrome.CountShadow(TextLabel);
    end;

    if p32 then
        local v48 = Sprite(TextButton, "tiles_page1.png", Vector2.new(20, 1) * 32, 32, UDim2.fromScale(0.42, 0.42));
        v48.Name = "EquippedCheck";
        v48.AnchorPoint = Vector2.new(1, 1);
        v48.Position = UDim2.new(1, -3, 1, -3);
        v48.ZIndex = 3;
    end;

    if v35.kind > 1 and (p28 ~= 5640 and (p28 ~= InventoryConfig.GROWPEDIA and (not p32 or p29 > 1))) then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = COUNT_FONT;
        local v49;

        if v35.kind == 64 then
            v49 = p29 .. "lb";
        else
            v49 = tostring(p29);
        end;

        TextLabel.Text = v49;
        TextLabel.TextColor3 = Color3.new(1, 1, 1);
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Size = UDim2.fromScale(p32 and 0.54 or 0.78, 0.39);
        TextLabel.Position = UDim2.fromScale(p32 and 0.57 or 0.94, 0.97);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.TextScaled = true;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = TextButton;
        InventoryChrome.CountShadow(TextLabel);
    end;

    if p34 == true and (v35.kind > 1 and p28 ~= InventoryConfig.GROWPEDIA) then
        local v50 = InventoryChrome.Icon(TextButton, "keepsake");
        v50.Name = "BoundMark";
        v50.AnchorPoint = Vector2.new(1, 0);
        v50.Size = UDim2.fromScale(0.28, 0.28);
        v50.Position = UDim2.fromScale(0.94, 0.06);
        v50.ZIndex = 4;
    end;

    if p28 and FisherLevels.Durability(p28) then
        durabilityBar(TextButton, p28);
    end;

    if p30 then
        local v51 = Sprite(TextButton, "inv_select.png", Vector2.zero, 43, UDim2.fromScale(1.08, 1.08));
        v51.Name = "Selected";
        v51.ZIndex = 5;
        v51.AnchorPoint = Vector2.new(0.5, 0.5);
        v51.Position = UDim2.fromScale(0.5, 0.5);
    end;

    if p31 then
        TextButton.Activated:Connect(p31);
    end;

    return TextButton;
end;

local function touched(p52: userdata?) -- Line: 277
    -- upvalues: UserInputService (copy)
    return p52 ~= nil and p52.UserInputType == Enum.UserInputType.Touch and true or UserInputService:GetLastInputType() == Enum.UserInputType.Touch;
end;

return {
    new = function(u53: userdata, u54: userdata, u55: function, u56: function, u57: function) -- Line: 285, Name: new
        -- upvalues: u18 (ref), InventoryChrome (copy), ItemAtlas (copy), InventoryConfig (copy), script_Parent (copy), UserInputService (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy), GameAudio (copy), FishPrices (copy), u1 (copy), DungeonChestConfig (copy), slot (copy), isEquipped (copy), remoteLink (copy), Sprite (copy), Color3_fromRGB_ret14 (copy), ItemTint (copy), ItemIcon (copy), COUNT_FONT (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret8 (copy), u4 (copy), Color3_fromRGB_ret4 (copy), u5 (copy), Color3_fromRGB_ret3 (copy), textLabel (copy), Color3_fromRGB_ret10 (copy), u6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret13 (copy), u3 (copy), FisherLevels (copy), paintDurability (copy), u2 (copy)
        u18 = u53;
        local Frame = Instance.new("Frame");
        Frame.Name = "InventoryDock";
        Frame.AnchorPoint = Vector2.new(0.5, 1);
        Frame.Position = UDim2.new(0.5, 0, 1, -10);
        Frame.Size = UDim2.new(1, -24, 0, 0);
        Frame.BackgroundTransparency = 1;
        Frame.Parent = u54;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "DrawerReveal";
        Frame2.BackgroundTransparency = 1;
        Frame2.Size = UDim2.fromScale(1, 1);
        Frame2.ClipsDescendants = true;
        Frame2.Visible = false;
        Frame2.Parent = Frame;
        local u58 = InventoryChrome.mount(Frame, Frame2, "ToolSelectMenu");
        local Hotbar = u58.Hotbar;
        local Strip = u58.Strip;
        local Handle = u58.Handle;
        local Grid = u58.Grid;
        local Buttons = u58.Buttons;
        local u59 = 0;
        local u60 = 64;
        local u61 = false;
        local u62 = 0;

        local function notice(p63: string?) -- Line: 316
            -- upvalues: u62 (ref), u58 (copy)
            u62 = u62 + 1;
            local u64 = u62;
            u58.Notice.Visible = p63 ~= nil;

            if not p63 then
                return;
            end;

            u58.NoticeText.Text = p63;
            task.delay(2, function() -- Line: 322
                -- upvalues: u62 (ref), u64 (copy), u58 (ref)
                if u62 == u64 then
                    u58.Notice.Visible = false;
                end;
            end);
        end;

        local u65, u66, u67 = InventoryChrome.Tip(u54, "ItemTooltip", 30);
        u65.AnchorPoint = Vector2.new(0.5, 1);
        u66.FontFace = InventoryChrome.FONT_SEMI;
        u67.FontFace = InventoryChrome.FONT_MEDIUM;
        local u68 = 0;
        local u69 = 0;
        local u70 = 0;
        local Vector2_zero = Vector2.zero;
        local u71 = 0;

        local function placeTip() -- Line: 337
            -- upvalues: u65 (copy), u69 (ref), u54 (copy), u70 (ref)
            local v72 = u65.AbsoluteSize.X / 2;
            local math_max_ret = math.max(v72 + 4, u54.AbsoluteSize.X - v72 - 4);
            local math_clamp_ret = math.clamp(u69, v72 + 4, math_max_ret);
            u65.Position = UDim2.fromOffset(math.round(math_clamp_ret), (math.round(u70)));
        end;

        u65:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeTip);

        local function hideTip() -- Line: 344
            -- upvalues: u68 (ref), u65 (copy)
            u68 = u68 + 1;
            u65.Visible = false;
        end;

        local function showText(p73: userdata, p74: string, p75: string, p76: boolean) -- Line: 348
            -- upvalues: u68 (ref), u58 (copy), u66 (copy), u67 (copy), u54 (copy), u69 (ref), u70 (ref), u65 (copy), Vector2_zero (ref), Grid (copy), u71 (ref)
            if not p73.Parent then
                return;
            end;

            u68 = u68 + 1;
            local u77 = u68;
            local v78 = u58.LabelSize();
            u66.Text = p74;
            u66.TextSize = v78;
            u67.Text = p75;
            u67.TextSize = v78;
            u67.Visible = p75 ~= "";
            local v79 = p73.AbsolutePosition - u54.AbsolutePosition;
            u69 = v79.X + p73.AbsoluteSize.X / 2;
            u70 = v79.Y - 4;
            local v80 = u65.AbsoluteSize.X / 2;
            local math_max_ret = math.max(v80 + 4, u54.AbsoluteSize.X - v80 - 4);
            local math_clamp_ret = math.clamp(u69, v80 + 4, math_max_ret);
            u65.Position = UDim2.fromOffset(math.round(math_clamp_ret), (math.round(u70)));
            u65.Visible = true;
            Vector2_zero = Grid.CanvasPosition;
            u71 = os.clock() + 0.3;
            task.delay(0.3, function() -- Line: 366
                -- upvalues: u68 (ref), u77 (copy), Grid (ref), Vector2_zero (ref), u65 (ref)
                if u68 == u77 and (Grid.CanvasPosition - Vector2_zero).Magnitude > 6 then
                    u68 = u68 + 1;
                    u65.Visible = false;
                end;
            end);

            if p76 then
                task.delay(3, function() -- Line: 370
                    -- upvalues: u68 (ref), u77 (copy), u65 (ref)
                    if u68 == u77 then
                        u65.Visible = false;
                    end;
                end);
            end;
        end;

        local function showTip(p81: userdata, p82: number, p83: boolean) -- Line: 375
            -- upvalues: ItemAtlas (ref), InventoryConfig (ref), u53 (copy), showText (copy), script_Parent (ref)
            local v84 = ItemAtlas[p82];

            if not v84 then
                return;
            end;

            local v85 = InventoryConfig.Bound(u53, p82);
            local v86 = InventoryConfig.Count(u53, p82);

            if v85 > 0 then
                local v87 = v86 <= v85 and "Bound (Keepsakes) · Can\'t trade/drop" or string.format("%d/%d Bound (Keepsakes)", v85, v86);
                showText(p81, v84.name, v87, p83);

                return;
            end;

            if v84.kind > 1 and (p82 ~= InventoryConfig.GROWPEDIA and require(script_Parent.Untradeable).Is(p82)) then
                showText(p81, v84.name, "Untradeable (Keepsakes)", p83);

                return;
            end;

            showText(p81, v84.name, v84.rarity >= 999 and "" or "Rarity: " .. v84.rarity, p83);
        end;

        local function hint(u88: userdata, u89: number) -- Line: 390
            -- upvalues: UserInputService (ref), showTip (copy), u68 (ref), u65 (copy), hideTip (copy)
            local function hovering() -- Line: 392
                -- upvalues: UserInputService (ref)
                return UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch;
            end;

            u88.MouseEnter:Connect(function() -- Line: 395
                -- upvalues: UserInputService (ref), showTip (ref), u88 (copy), u89 (copy)
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                    showTip(u88, u89, false);
                end;
            end);
            u88.MouseLeave:Connect(function() -- Line: 398
                -- upvalues: UserInputService (ref), u68 (ref), u65 (ref)
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                    u68 = u68 + 1;
                    u65.Visible = false;
                end;
            end);
            u88.SelectionGained:Connect(function() -- Line: 401
                -- upvalues: showTip (ref), u88 (copy), u89 (copy)
                showTip(u88, u89, false);
            end);
            u88.SelectionLost:Connect(hideTip);
        end;

        Grid:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 404
            -- upvalues: u65 (copy), u71 (ref), Grid (copy), Vector2_zero (ref), u68 (ref)
            if not u65.Visible or os.clock() < u71 then
                return;
            end;

            if (Grid.CanvasPosition - Vector2_zero).Magnitude > 6 then
                u68 = u68 + 1;
                u65.Visible = false;
            end;
        end);
        local u91 = UserInputService.InputBegan:Connect(function(p90) -- Line: 410
            -- upvalues: u65 (copy), u68 (ref)
            if p90.UserInputType == Enum.UserInputType.Touch and u65.Visible then
                u68 = u68 + 1;
                u65.Visible = false;
            end;
        end);
        local u92 = { 18, 2, 14 };
        local u93 = 18;
        local u94 = 0;
        local u95 = 0;
        local u96 = 0;
        local u97 = "closed";
        local u98 = false;
        local u99 = false;
        local u100 = false;
        local BindableEvent = Instance.new("BindableEvent");

        local function u101() -- Line: 424
            return false;
        end;

        local function u102() -- Line: 425
        end;

        local u103 = nil;
        local u104 = nil;
        local u105 = 0;
        local u106 = 0;
        local u107 = false;
        local u108 = false;
        local u109 = false;
        local u110 = nil;
        local u111 = nil;
        local u112 = {};
        local u113 = false;
        local u114 = nil;
        local u115 = false;

        local function special() -- Line: 442
            -- upvalues: u110 (ref), u114 (ref)
            return u110 ~= nil and true or u114 ~= nil;
        end;

        local GameConsole = require(script_Parent.GameConsole);
        local u116, u117 = GameConsole.PixelButton(Hotbar, "InventoryHeightToggle", Color3_fromRGB_ret9);
        u116.AnchorPoint = Vector2.new(0, 1);
        u116.Selectable = true;
        u116.Visible = false;
        u116.ZIndex = 3;
        u117.ZIndex = 5;
        u117.FontFace = InventoryChrome.FONT_SEMI;
        u117.TextColor3 = Color3_fromRGB_ret;

        local function hasHalf() -- Line: 458
            -- upvalues: u95 (ref), u94 (ref)
            local v118;

            if u95 > 0 then
                v118 = u95 < u94 - 8;
            else
                v118 = false;
            end;

            return v118;
        end;

        local function syncHeightButton() -- Line: 462
            -- upvalues: u61 (ref), u110 (ref), u114 (ref), u96 (ref), u95 (ref), u94 (ref), u116 (copy), u97 (ref), u117 (copy), u54 (copy), UserInputService (ref), Handle (copy), u58 (copy)
            local v119 = not u61 and (u110 == nil and u114 == nil);

            if v119 then
                if u96 > 0 and u95 > 0 then
                    v119 = u95 < u94 - 8;
                else
                    v119 = false;
                end;
            end;

            u116.Visible = v119;

            if not v119 then
                return;
            end;

            u117.Text = u97 == "half" and "Full" or "Half";
            local AbsoluteSize = u54.AbsoluteSize;
            local v120;

            if UserInputService.TouchEnabled or (AbsoluteSize.X < 620 and true or AbsoluteSize.Y < 480) then
                v120 = math.max(44, Handle.Size.Y.Offset);
            else
                v120 = math.max(32, Handle.Size.Y.Offset - 2);
            end;

            local math_round_ret = math.round(v120 * 1.75);
            local math_max_ret = math.max(64, math_round_ret);
            u116.Size = UDim2.fromOffset(math_max_ret, v120);
            u116.Position = UDim2.new(0.5, math.ceil(Handle.Size.X.Offset / 2) + 6, 0, -2);
            local v121 = u58.LabelSize() * 0.78;
            local math_round_ret2 = math.round(v121);
            u117.TextSize = math.max(13, math_round_ret2);
        end;

        u116.MouseEnter:Connect(function() -- Line: 477
            -- upvalues: UserInputService (ref), u116 (copy), showText (copy), u97 (ref)
            if UserInputService:GetLastInputType() == Enum.UserInputType.Touch or not u116.Visible then
                return;
            end;

            showText(u116, u97 == "half" and "Full backpack" or "Half backpack", "Or drag the tab", false);
        end);
        u116.MouseLeave:Connect(function() -- Line: 481
            -- upvalues: UserInputService (ref), u68 (ref), u65 (copy)
            if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                u68 = u68 + 1;
                u65.Visible = false;
            end;
        end);
        Handle.MouseEnter:Connect(function() -- Line: 486
            -- upvalues: UserInputService (ref), u96 (ref), script_Parent (ref), showText (copy), Handle (copy)
            if UserInputService:GetLastInputType() == Enum.UserInputType.Touch or u96 > 0 then
                return;
            end;

            local Keybinds = require(script_Parent.Keybinds);
            showText(Handle, "Backpack", #Keybinds.Keys("Inventory") <= 0 and "Set a key in Options > Keybinds" or "Press " .. Keybinds.Describe("Inventory", 1), false);
        end);
        Handle.MouseLeave:Connect(function() -- Line: 492
            -- upvalues: UserInputService (ref), u68 (ref), u65 (copy)
            if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                u68 = u68 + 1;
                u65.Visible = false;
            end;
        end);
        local u122 = false;
        local NumberValue = Instance.new("NumberValue");
        local u123 = nil;
        local u124 = 0;
        local u125 = 0;
        local u126 = 4;
        local BindableEvent2 = Instance.new("BindableEvent");

        local function tuckDistance() -- Line: 506
            -- upvalues: Hotbar (copy), u126 (ref)
            return Hotbar.Size.Y.Offset + 2 + u126;
        end;

        local function placeDock() -- Line: 509
            -- upvalues: Frame (copy), u125 (ref), u126 (ref), NumberValue (copy)
            Frame.Position = UDim2.new(0.5, u125, 1, -u126 + math.round(NumberValue.Value));
        end;

        NumberValue:GetPropertyChangedSignal("Value"):Connect(placeDock);

        local function setHeight(p127: number) -- Line: 514
            -- upvalues: Frame (copy), u59 (ref)
            Frame.Size = UDim2.fromOffset(u59, p127);
        end;

        local function syncVisibility() -- Line: 518
            -- upvalues: Frame (copy), Frame2 (copy), u100 (ref), u95 (ref), u94 (ref), u58 (copy), u54 (copy), Handle (copy), u116 (copy), Hotbar (copy)
            local Offset = Frame.Size.Y.Offset;
            Frame2.Visible = Offset > 0;

            if Offset > 0 and u100 then
                local v128;

                if u95 > 0 then
                    v128 = u95 < u94 - 8;
                else
                    v128 = false;
                end;

                local v129;

                if v128 then
                    v129 = u95;
                else
                    v129 = u94;
                end;

                u58.ApplyHeight((math.max(v129, Offset)));
            end;

            u54:SetAttribute("InventoryOpen", Frame2.Visible);
            local v130 = not (u54.Enabled and Frame.Visible) and 0 or Offset;
            u54:SetAttribute("InventoryPanHeight", v130);
            local math_max_ret = math.max(Handle.Size.Y.Offset, not u116.Visible and 0 or u116.Size.Y.Offset + 2);
            local v131 = u54.AbsoluteSize.Y + Frame.Position.Y.Offset - v130 + Hotbar.Position.Y.Offset - Hotbar.Size.Y.Offset - math_max_ret;

            if v130 <= 0 then
                v131 = nil;
            end;

            u54:SetAttribute("InventoryTop", v131);
        end;

        Frame:GetPropertyChangedSignal("Size"):Connect(syncVisibility);
        Frame:GetPropertyChangedSignal("Visible"):Connect(syncVisibility);
        local u132 = u54:GetPropertyChangedSignal("Enabled"):Connect(syncVisibility);

        local function cancelMotion() -- Line: 539
            -- upvalues: u100 (ref), u103 (ref)
            u100 = false;

            if u103 then
                u103:Cancel();
                u103 = nil;
            end;
        end;

        local function settle(p133: number, p134: boolean?) -- Line: 547
            -- upvalues: u100 (ref), u103 (ref), Frame (copy), u96 (ref), u97 (ref), u54 (copy), syncHeightButton (copy), u68 (ref), u65 (copy), u62 (ref), u58 (copy), GuiService (ref), u59 (ref), syncVisibility (copy), TweenService (ref), TweenInfo_new_ret (ref), u95 (ref), u94 (ref)
            u100 = false;

            if u103 then
                u103:Cancel();
                u103 = nil;
            end;

            local Offset = Frame.Size.Y.Offset;
            u96 = p133;

            if p133 <= 0 then
                u97 = "closed";
            end;

            local AbsoluteSize = u54.AbsoluteSize;
            local v135;

            if AbsoluteSize.Y < 480 then
                v135 = AbsoluteSize.X >= 620;
            else
                v135 = false;
            end;

            local v136 = not v135;

            if v136 then
                if Offset > 0 then
                    v136 = p133 > 0;
                else
                    v136 = false;
                end;
            end;

            u100 = v136;
            syncHeightButton();
            u68 = u68 + 1;
            u65.Visible = false;

            if p133 == 0 then
                u62 = u62 + 1;
                u58.Notice.Visible = false;
            end;

            if p134 or GuiService.ReducedMotionEnabled then
                u100 = false;
                Frame.Size = UDim2.fromOffset(u59, p133);
                syncVisibility();

                return nil;
            end;

            local u137 = TweenService:Create(Frame, TweenInfo_new_ret, {
                Size = UDim2.fromOffset(u59, p133)
            });
            u103 = u137;
            u137.Completed:Once(function() -- Line: 568
                -- upvalues: u103 (ref), u137 (copy), u100 (ref), u97 (ref), u58 (ref), u95 (ref), u94 (ref)
                if u103 == u137 then
                    u100 = false;

                    if u97 == "half" then
                        u58.ApplyHeight(u95);

                        return;
                    end;

                    if u97 == "full" then
                        u58.ApplyHeight(u94);
                    end;
                end;
            end);
            u137:Play();

            return u137;
        end;

        local function layoutChrome(p138: boolean) -- Line: 582
            -- upvalues: u54 (copy), GuiService (ref), u59 (ref), u94 (ref), u126 (ref), u60 (ref), u125 (ref), u95 (ref), u58 (copy), u101 (ref), u99 (ref), u102 (ref)
            local AbsoluteSize = u54.AbsoluteSize;
            local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
            local v139 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
            local math_max_ret = math.max(0, v139);
            local Attribute = u54:GetAttribute("HudColumnLeft");
            local Attribute2 = u54:GetAttribute("HudColumnBottom");
            local v140;

            if typeof(Attribute) == "number" and typeof(Attribute2) == "number" then
                v140 = Vector2.new(Attribute, Attribute2);
            else
                v140 = nil;
            end;

            local v141, v142, v143, v144, v145, v146 = u58.Resize(AbsoluteSize, math_max_ret, v140, p138, u101());
            u59 = v141;
            u94 = v142;
            u126 = v143;
            u60 = v144;
            u125 = v145;
            u95 = v146;

            if p138 then
                if u95 > 0 then
                    p138 = u95 < u94 - 8;
                else
                    p138 = false;
                end;
            end;

            u99 = p138;

            if not u58.Tools.Visible then
                u102();
            end;
        end;

        local function resizeDrawer() -- Line: 596
            -- upvalues: u97 (ref), u98 (ref), layoutChrome (copy), u123 (ref), NumberValue (copy), u122 (ref), Hotbar (copy), u126 (ref), Frame (copy), u125 (ref), u68 (ref), u65 (copy), Strip (copy), u60 (ref), u100 (ref), u103 (ref), u95 (ref), u94 (ref), u96 (ref), u59 (ref), syncHeightButton (copy), syncVisibility (copy)
            local v147;

            if u97 == "half" then
                v147 = true;
            elseif u97 == "full" then
                v147 = false;
            else
                v147 = u98;
            end;

            layoutChrome(v147);

            if u123 then
                u123:Cancel();
                u123 = nil;
            end;

            NumberValue.Value = not u122 and 0 or Hotbar.Size.Y.Offset + 2 + u126;
            Frame.Position = UDim2.new(0.5, u125, 1, -u126 + math.round(NumberValue.Value));
            u68 = u68 + 1;
            u65.Visible = false;

            for _, child in ipairs(Strip:GetChildren()) do
                if child:IsA("TextButton") then
                    child.Size = UDim2.fromOffset(u60, u60);
                end;
            end;

            u100 = false;

            if u103 then
                u103:Cancel();
                u103 = nil;
            end;

            if u97 == "half" then
                local v148;

                if u95 > 0 then
                    v148 = u95 < u94 - 8;
                else
                    v148 = false;
                end;

                if v148 then
                    u96 = u95;
                else
                    u97 = "full";
                    u96 = u94;
                end;
            elseif u97 == "full" then
                u96 = u94;
            else
                u96 = 0;
            end;

            Frame.Size = UDim2.fromOffset(u59, u96);
            syncHeightButton();
            syncVisibility();
        end;

        local u149 = u54:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizeDrawer);
        local u150 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resizeDrawer);
        local u151 = u54:GetAttributeChangedSignal("HudColumnLeft"):Connect(resizeDrawer);
        local u152 = u54:GetAttributeChangedSignal("HudColumnBottom"):Connect(resizeDrawer);
        resizeDrawer();

        local function setOpenMode(p153: string, p154: boolean?, p155: boolean?) -- Line: 635
            -- upvalues: u95 (ref), u94 (ref), u97 (ref), u98 (ref), BindableEvent (copy), u99 (ref), layoutChrome (copy), Frame (copy), u125 (ref), u126 (ref), NumberValue (copy), settle (copy)
            if p153 == "half" then
                local v156;

                if u95 > 0 then
                    v156 = u95 < u94 - 8;
                else
                    v156 = false;
                end;

                p153 = not v156 and "full" or p153;
            end;

            u97 = p153;

            if p153 ~= "closed" and p154 then
                local v157 = p153 == "half";

                if u98 ~= v157 then
                    u98 = v157;
                    BindableEvent:Fire(v157);
                end;
            end;

            if p153 == "half" and not u99 then
                layoutChrome(true);
                Frame.Position = UDim2.new(0.5, u125, 1, -u126 + math.round(NumberValue.Value));
            elseif p153 == "full" and u99 then
                layoutChrome(false);
                Frame.Position = UDim2.new(0.5, u125, 1, -u126 + math.round(NumberValue.Value));
            end;

            local v158;

            if p153 == "closed" then
                v158 = 0;
            elseif p153 == "half" then
                v158 = u95;
            else
                v158 = u94;
            end;

            settle(v158, p155);
        end;

        u116.Activated:Connect(function() -- Line: 658
            -- upvalues: u110 (ref), u114 (ref), u95 (ref), u94 (ref), GameAudio (ref), setOpenMode (copy), u97 (ref)
            if u110 == nil and u114 == nil then
                local v159;

                if u95 > 0 then
                    v159 = u95 < u94 - 8;
                else
                    v159 = false;
                end;

                if v159 then
                    GameAudio.Play("UiSwoosh");
                    setOpenMode(u97 == "half" and "full" or "half", true);
                end;
            end;
        end);

        local function slideShift(p160: number, p161: boolean?) -- Line: 664
            -- upvalues: u123 (ref), GuiService (ref), NumberValue (copy), TweenService (ref), TweenInfo_new_ret (ref)
            if u123 then
                u123:Cancel();
                u123 = nil;
            end;

            if p161 or GuiService.ReducedMotionEnabled then
                NumberValue.Value = p160;

                return;
            end;

            local v162 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
                Value = p160
            });
            u123 = v162;
            v162:Play();
        end;

        local function setTucked(p163: boolean, p164: boolean?) -- Line: 678
            -- upvalues: u96 (ref), settle (copy), u68 (ref), u65 (copy), slideShift (copy), Hotbar (copy), u126 (ref), u122 (ref), GameAudio (ref), BindableEvent2 (copy)
            if p163 and u96 > 0 then
                settle(0);
            end;

            if p163 then
                u68 = u68 + 1;
                u65.Visible = false;
            end;

            slideShift(not p163 and 0 or Hotbar.Size.Y.Offset + 2 + u126, p164);

            if u122 ~= p163 then
                u122 = p163;

                if not p164 then
                    GameAudio.Play("UiSwoosh");
                end;

                BindableEvent2:Fire(p163);
            end;
        end;

        local function togglePanel() -- Line: 689
            -- upvalues: u110 (ref), u114 (ref), u122 (ref), slideShift (copy), GameAudio (ref), BindableEvent2 (copy), setOpenMode (copy), u98 (ref), u95 (ref), u94 (ref), u96 (ref)
            if u110 ~= nil and true or u114 ~= nil then
                return;
            end;

            if u122 then
                slideShift(0, nil);

                if u122 ~= false then
                    u122 = false;
                    GameAudio.Play("UiSwoosh");
                    BindableEvent2:Fire(false);
                end;

                local v165;

                if u98 then
                    local v166;

                    if u95 > 0 then
                        v166 = u95 < u94 - 8;
                    else
                        v166 = false;
                    end;

                    v165 = v166 and "half" or "full";
                else
                    v165 = "full";
                end;

                setOpenMode(v165, false);

                return;
            end;

            if u96 > 0 then
                GameAudio.Play("UiSwoosh");
                setOpenMode("closed", false);

                return;
            end;

            GameAudio.Play("UiSwoosh");
            local v167;

            if u98 then
                local v168;

                if u95 > 0 then
                    v168 = u95 < u94 - 8;
                else
                    v168 = false;
                end;

                v167 = v168 and "half" or "full";
            else
                v167 = "full";
            end;

            setOpenMode(v167, false);
        end;

        local function beginDrag(p169: userdata, p170: boolean) -- Line: 703
            -- upvalues: u110 (ref), u114 (ref), u104 (ref), u100 (ref), u103 (ref), u123 (ref), u108 (ref), u105 (ref), u106 (ref), Frame (copy), u124 (ref), NumberValue (copy), u107 (ref), u109 (ref)
            local UserInputType = p169.UserInputType;

            if u110 ~= nil and true or u114 ~= nil or (u104 or UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch) then
                return;
            end;

            u100 = false;

            if u103 then
                u103:Cancel();
                u103 = nil;
            end;

            if u123 then
                u123:Cancel();
                u123 = nil;
            end;

            u104 = p169;
            u108 = p170;
            u105 = p169.Position.Y;
            u106 = Frame.Size.Y.Offset;
            u124 = NumberValue.Value;
            u107 = false;
            u109 = false;
        end;

        Handle.InputBegan:Connect(function(p171) -- Line: 719
            -- upvalues: beginDrag (copy)
            beginDrag(p171, true);
        end);
        Hotbar.InputBegan:Connect(function(p172) -- Line: 720
            -- upvalues: beginDrag (copy)
            beginDrag(p172, false);
        end);
        local u179 = UserInputService.InputChanged:Connect(function(p173) -- Line: 722
            -- upvalues: u104 (ref), u105 (ref), u107 (ref), u109 (ref), u106 (ref), u124 (ref), Hotbar (copy), u126 (ref), u94 (ref), u95 (ref), u99 (ref), layoutChrome (copy), Frame (copy), u125 (ref), NumberValue (copy), u54 (copy), u100 (ref), u59 (ref)
            if not u104 then
                return;
            end;

            local v174;

            if u104.UserInputType == Enum.UserInputType.MouseButton1 then
                v174 = p173.UserInputType == Enum.UserInputType.MouseMovement;
            else
                v174 = false;
            end;

            if p173 ~= u104 and not v174 then
                return;
            end;

            local v175 = u105 - p173.Position.Y;

            if not u107 and math.abs(v175) < 4 then
                return;
            end;

            u107 = true;
            u109 = true;
            local math_clamp_ret = math.clamp(u106 - u124 + v175, -(Hotbar.Size.Y.Offset + 2 + u126), u94);
            local v176;

            if u95 > 0 then
                v176 = u95 < u94 - 8;
            else
                v176 = false;
            end;

            if v176 and math_clamp_ret > 0 then
                local v177 = math_clamp_ret <= (u95 + u94) * 0.5;

                if v177 ~= u99 then
                    layoutChrome(v177);
                    Frame.Position = UDim2.new(0.5, u125, 1, -u126 + math.round(NumberValue.Value));
                end;

                local AbsoluteSize = u54.AbsoluteSize;
                local v178;

                if AbsoluteSize.Y < 480 then
                    v178 = AbsoluteSize.X >= 620;
                else
                    v178 = false;
                end;

                u100 = not v178 and u95 <= math_clamp_ret;
            else
                u100 = false;
            end;

            local math_max_ret = math.max(0, math_clamp_ret);
            Frame.Size = UDim2.fromOffset(u59, math_max_ret);
            NumberValue.Value = math.max(0, -math_clamp_ret);
        end);
        local u191 = UserInputService.InputEnded:Connect(function(p180) -- Line: 751
            -- upvalues: u104 (ref), setOpenMode (copy), u97 (ref), slideShift (copy), u122 (ref), Hotbar (copy), u126 (ref), u107 (ref), u108 (ref), GameAudio (ref), BindableEvent2 (copy), togglePanel (copy), u106 (ref), u124 (ref), Frame (copy), NumberValue (copy), u95 (ref), u94 (ref), u96 (ref), setTucked (copy)
            local v181 = u104;

            if not (v181 and (p180 == v181 or v181.UserInputType == Enum.UserInputType.MouseButton1 and p180.UserInputType == Enum.UserInputType.MouseButton1)) then
                return;
            end;

            u104 = nil;

            if p180.UserInputState == Enum.UserInputState.Cancel then
                setOpenMode(u97, false);
                slideShift(not u122 and 0 or Hotbar.Size.Y.Offset + 2 + u126);

                return;
            end;

            if not u107 then
                if u108 then
                    if u122 then
                        slideShift(0, nil);

                        if u122 ~= false then
                            u122 = false;
                            GameAudio.Play("UiSwoosh");
                            BindableEvent2:Fire(false);

                            return;
                        end;
                    else
                        togglePanel();
                    end;
                end;

                return;
            end;

            local v182 = u106 - u124;
            local v183 = Frame.Size.Y.Offset - NumberValue.Value;
            local v184 = v183 - v182;
            local v185;

            if u95 > 0 then
                v185 = u95 < u94 - 8;
            else
                v185 = false;
            end;

            local v186;

            if v185 then
                v186 = {
                    -(Hotbar.Size.Y.Offset + 2 + u126),
                    0,
                    u95,
                    u94
                };
            else
                v186 = { -(Hotbar.Size.Y.Offset + 2 + u126), 0, u94 };
            end;

            local v187;

            if u122 then
                v187 = v186[1];
            else
                v187 = u96;
            end;

            if v184 >= 24 or v184 <= -24 then
                local v188 = (1 / 0);

                for _, v in ipairs(v186) do
                    local v189;

                    if v184 > 0 then
                        v189 = v182 + 1 < v;
                    else
                        v189 = v < v182 - 1;
                    end;

                    if v189 and math.abs(v - v183) < v188 then
                        v188 = math.abs(v - v183);
                        v187 = v;
                    end;
                end;
            end;

            if v187 < 0 then
                setTucked(true);

                return;
            end;

            if v187 == 0 then
                slideShift(0, nil);

                if u122 ~= false then
                    u122 = false;
                    GameAudio.Play("UiSwoosh");
                    BindableEvent2:Fire(false);
                end;

                setOpenMode("closed", false);

                return;
            end;

            local v190;

            if u95 > 0 then
                v190 = u95 < u94 - 8;
            else
                v190 = false;
            end;

            if v190 and math.abs(v187 - u95) <= 1 then
                slideShift(0, nil);

                if u122 ~= false then
                    u122 = false;
                    GameAudio.Play("UiSwoosh");
                    BindableEvent2:Fire(false);
                end;

                setOpenMode("half", true);

                return;
            end;

            slideShift(0, nil);

            if u122 ~= false then
                u122 = false;
                GameAudio.Play("UiSwoosh");
                BindableEvent2:Fire(false);
            end;

            setOpenMode("full", true);
        end);
        Handle.Activated:Connect(function(p192) -- Line: 798
            -- upvalues: togglePanel (copy)
            if p192.UserInputType == Enum.UserInputType.Gamepad1 then
                togglePanel();
            end;
        end);
        local Favorites = require(script_Parent.Favorites);
        local u193 = Favorites.Of(u53);
        local Transmute = require(script_Parent.Transmute);
        local u194 = Transmute.Parse(u53:GetAttribute(Transmute.ATTRIBUTE));
        local Caption = Buttons.Trash:FindFirstChild("Caption");
        local Icon = Buttons.Trash:FindFirstChild("Icon");
        local Caption2 = Buttons.Star:FindFirstChild("Caption");
        local Icon2 = Buttons.Star:FindFirstChild("Icon");

        local function syncTrashCaption() -- Line: 815
            -- upvalues: FishPrices (ref), u93 (ref), Caption (copy), Icon (copy), InventoryChrome (ref), u193 (ref), Caption2 (copy), Icon2 (copy)
            local v195 = FishPrices.PerLb(u93) ~= nil;

            if Caption then
                Caption.Text = v195 and "SELL" or "TRASH";
            end;

            if Icon then
                InventoryChrome.SetIcon(Icon, v195 and "sell" or "trash");
            end;

            local v196 = u193[u93] == true;

            if Caption2 then
                Caption2.Text = v196 and "UNFAV" or "FAV";
            end;

            if Icon2 then
                InventoryChrome.SetIcon(Icon2, v196 and "star_on" or "star_off");
            end;
        end;

        local function u197() -- Line: 824
        end;

        local function selectItem(p198: number) -- Line: 826
            -- upvalues: u92 (ref), u93 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy)
            if p198 == 18 or p198 == 32 then
                u92[1] = p198;
            end;

            u93 = p198;
            syncTrashCaption();
            u197();
            u55(p198);
        end;

        local function remember(p199: number) -- Line: 834
            -- upvalues: InventoryConfig (ref), ItemAtlas (ref), u92 (ref)
            if p199 == 18 or (p199 == 32 or (p199 == InventoryConfig.GROWPEDIA or ItemAtlas[p199] and ItemAtlas[p199].kind == 20)) then
                return;
            end;

            local table_find_ret = table.find(u92, p199, 2);

            if table_find_ret then
                table.remove(u92, table_find_ret);
            end;

            table.insert(u92, 2, p199);

            if #u92 > 4 then
                table.remove(u92);
            end;
        end;

        local u200 = nil;
        local u201 = 0;

        local function activateItem(p202: number) -- Line: 844
            -- upvalues: GameAudio (ref), InventoryConfig (ref), u57 (copy), u200 (ref), u201 (ref), u1 (ref), DungeonChestConfig (ref), u56 (copy), ItemAtlas (ref), u92 (ref), u93 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy)
            GameAudio.Play("InventorySelect");

            if p202 == InventoryConfig.GROWPEDIA then
                u57("Growpedia", p202);

                return;
            end;

            local os_clock_ret = os.clock();
            local v203;

            if p202 == u200 then
                v203 = os_clock_ret - u201 < 0.45;
            else
                v203 = false;
            end;

            local v204;

            if v203 then
                v204 = nil;
            else
                v204 = p202;
            end;

            u200 = v204;
            u201 = os_clock_ret;

            if v203 and (u1[p202] or DungeonChestConfig.IsChest(p202)) then
                u56(p202);
            end;

            if ItemAtlas[p202].kind == 20 then
                if p202 == 18 or p202 == 32 then
                    u92[1] = p202;
                end;

                u93 = p202;
                syncTrashCaption();
                u197();
                u55(p202);

                if v203 then
                    u56(p202);
                end;

                return;
            end;

            if p202 == u93 then
                p202 = p202 == 18 and 32 or (p202 == 32 and 18 or p202);
            end;

            if p202 == 18 or p202 == 32 then
                u92[1] = p202;
            end;

            u93 = p202;
            syncTrashCaption();
            u197();
            u55(p202);
        end;

        local u205 = false;
        local u206 = nil;
        local u207 = false;

        local function restoreHotbar() -- Line: 876
            -- upvalues: u53 (copy), u205 (ref), u206 (ref), ItemAtlas (ref), InventoryConfig (ref), u93 (ref), u92 (ref)
            local Attribute = u53:GetAttribute("Hotbar");

            if u205 or typeof(Attribute) ~= "string" then
                return;
            end;

            u205 = true;
            u206 = Attribute;
            local v208 = {};

            for i in string.gmatch(Attribute, "[^,]+") do
                local v209 = tonumber(i);

                if v209 and (ItemAtlas[v209] and (#v208 == 0 or InventoryConfig.Count(u53, v209) > 0)) then
                    table.insert(v208, v209);
                end;
            end;

            if v208[1] == 18 or v208[1] == 32 then
                if u93 == 18 or u93 == 32 then
                    v208[1] = u93;
                end;

                u92 = v208;
            end;
        end;

        local function syncHotbar() -- Line: 892
            -- upvalues: u205 (ref), u207 (ref), u92 (ref), u206 (ref), u54 (copy)
            if not u205 or u207 then
                return;
            end;

            u207 = true;
            task.delay(0.5, function() -- Line: 895
                -- upvalues: u207 (ref), u92 (ref), u206 (ref), u54 (ref)
                u207 = false;
                local table_concat_ret = table.concat(u92, ",");

                if table_concat_ret == u206 or not u54.Parent then
                    return;
                end;

                local Events = game:GetService("ReplicatedStorage"):FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("HotbarSet");
                end;

                if Events and Events:IsA("RemoteEvent") then
                    u206 = table_concat_ret;
                    Events:FireServer(table.clone(u92));
                end;
            end);
        end;

        local u210 = nil;
        local u211 = nil;
        local u212 = nil;

        local function gridSlot(u213: number) -- Line: 914
            -- upvalues: slot (ref), Grid (copy), InventoryConfig (ref), u53 (copy), u93 (ref), showTip (copy), UserInputService (ref), remember (copy), activateItem (copy), u210 (ref), u212 (ref), isEquipped (ref), remoteLink (ref), u193 (ref), InventoryChrome (ref), u194 (ref), hint (copy)
            local u214 = nil;
            u214 = slot(Grid, u213, InventoryConfig.Count(u53, u213), u213 == u93, function(p215: userdata?) -- Line: 916
                -- upvalues: showTip (ref), u214 (ref), u213 (copy), UserInputService (ref), u93 (ref), remember (ref), activateItem (ref), u210 (ref), u212 (ref)
                showTip(u214, u213, p215 ~= nil and p215.UserInputType == Enum.UserInputType.Touch and true or UserInputService:GetLastInputType() == Enum.UserInputType.Touch);
                remember(u213);
                activateItem(u213);
                u210();
                u212(u93, u213, u93);
            end, isEquipped(u53, u213), remoteLink(u53, u213), InventoryConfig.Bound(u53, u213) > 0);
            u214:SetAttribute("Keepsake", InventoryConfig.IsKeepsake(u53, u213));

            if u193[u213] then
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "FavoriteStar";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = InventoryChrome.FONT;
                TextLabel.Text = "★";
                TextLabel.TextColor3 = Color3.fromRGB(255, 209, 29);
                TextLabel.TextScaled = true;
                TextLabel.Size = UDim2.fromScale(0.3, 0.3);
                TextLabel.Position = UDim2.fromScale(0.06, 0.04);
                TextLabel.ZIndex = 4;
                TextLabel.Parent = u214;
                InventoryChrome.CountShadow(TextLabel);
            end;

            if u194[u213] then
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "TransmuteDot";
                Frame3.BackgroundColor3 = Color3.fromRGB(196, 140, 255);
                Frame3.BorderSizePixel = 0;
                Frame3.Size = UDim2.fromScale(0.18, 0.18);
                Frame3.SizeConstraint = Enum.SizeConstraint.RelativeXX;
                Frame3.Position = UDim2.fromScale(0.76, 0.06);
                Frame3.ZIndex = 4;
                Frame3.Parent = u214;
                local UICorner = Instance.new("UICorner");
                UICorner.CornerRadius = UDim.new(0.5, 0);
                UICorner.Parent = Frame3;
                local UIStroke = Instance.new("UIStroke");
                UIStroke.Color = Color3.fromRGB(20, 8, 40);
                UIStroke.Thickness = 1;
                UIStroke.Parent = Frame3;
            end;

            hint(u214, u213);

            return u214;
        end;

        local function pocketSlot() -- Line: 962
            -- upvalues: Grid (copy), Sprite (ref), Color3_fromRGB_ret14 (ref)
            local v216 = 7;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "EmptySlot";
            TextButton.Selectable = false;
            TextButton.Active = false;
            TextButton.Text = "";
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.AutoButtonColor = false;
            TextButton.Size = UDim2.fromOffset(68, 68);
            TextButton.Parent = Grid;
            local v217 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v216 % 3, (math.floor(v216 / 3))) * 40, 40, UDim2.fromScale(1, 1));
            v217.AnchorPoint = Vector2.new(0.5, 0.5);
            v217.Position = UDim2.fromScale(0.5, 0.5);
            TextButton.Name = "PocketSlot";

            for _, descendant in ipairs(TextButton:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    descendant.ImageColor3 = Color3_fromRGB_ret14;
                end;
            end;
        end;

        local function pocketFree() -- Line: 970
            -- upvalues: InventoryConfig (ref), u53 (copy)
            local v218 = InventoryConfig.KeepsakeSlots(u53) - InventoryConfig.KeepsakeUsed(u53);

            return math.max(0, v218);
        end;

        local Color3_fromRGB_ret19 = Color3.fromRGB(120, 124, 134);

        local function applyIconDim(p219: userdata, p220) -- Line: 977
            -- upvalues: ItemTint (ref)
            local Attribute = p219:GetAttribute(ItemTint.ANIM_ATTR);

            if Attribute == nil then
                local Attribute2 = p219:GetAttribute("ItemTintOrigColor");

                if typeof(Attribute2) ~= "Color3" then
                    Attribute2 = p219.ImageColor3;
                    p219:SetAttribute("ItemTintOrigColor", Attribute2);
                end;

                if p220 then
                    p219.ImageColor3 = Color3.new(Attribute2.R * p220.R, Attribute2.G * p220.G, Attribute2.B * p220.B);

                    return;
                end;

                p219.ImageColor3 = Attribute2;

                return;
            end;

            p219:SetAttribute(ItemTint.DIM_ATTR, p220);
            local v221 = ItemTint.RainbowColor(os.clock(), Attribute == "RainbowCloth" and 2 or 1);

            if p220 then
                v221 = Color3.new(v221.R * p220.R, v221.G * p220.G, v221.B * p220.B);
            end;

            p219.ImageColor3 = v221;
        end;

        local function riftPetFace(p222: userdata, p223: table) -- Line: 1006
            -- upvalues: ItemAtlas (ref), ItemIcon (ref), applyIconDim (copy), Color3_fromRGB_ret19 (copy), COUNT_FONT (ref), InventoryChrome (ref)
            local v224 = {};

            for _, child in ipairs(p222:GetChildren()) do
                v224[child] = true;
            end;

            local v225 = ItemAtlas[p223.petId];

            if v225 then
                ItemIcon.Draw(p222, v225, UDim2.fromScale(0.8, 0.8), true);
            end;

            local v226 = p223.owned == false;
            local v227 = not v226 and p223.alive == false;

            if v226 or v227 then
                for _, child in ipairs(p222:GetChildren()) do
                    if not v224[child] then
                        local v228 = child;

                        for _, descendant in ipairs(child:GetDescendants()) do
                            if descendant:IsA("ImageLabel") then
                                applyIconDim(descendant, Color3_fromRGB_ret19);
                                descendant.ImageTransparency = 0.35;
                            end;
                        end;

                        if v228:IsA("ImageLabel") then
                            applyIconDim(v228, Color3_fromRGB_ret19);
                            v228.ImageTransparency = 0.35;
                        end;
                    end;
                end;
            end;

            if v226 then
                return;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = COUNT_FONT;
            TextLabel.Text = v227 and "KO" or string.format("Lv %d", tonumber(p223.level) or 1);
            local v229;

            if v227 then
                v229 = Color3.fromRGB(255, 120, 104);
            else
                v229 = Color3.new(1, 1, 1);
            end;

            TextLabel.TextColor3 = v229;
            TextLabel.AnchorPoint = Vector2.new(1, 1);
            TextLabel.Size = UDim2.fromScale(0.86, 0.39);
            TextLabel.Position = UDim2.fromScale(0.94, 0.97);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel.TextScaled = true;
            TextLabel.ZIndex = 4;
            TextLabel.Parent = p222;
            InventoryChrome.CountShadow(TextLabel);
        end;

        local function drawRiftHotbar(p230: table) -- Line: 1049
            -- upvalues: u112 (copy), slot (ref), Strip (copy), InventoryConfig (ref), u53 (copy), u93 (ref), GameAudio (ref), u92 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), u111 (ref), u210 (ref), u60 (ref), Sprite (ref), riftPetFace (copy)
            table.clear(u112);
            local v231 = slot(Strip, 18, InventoryConfig.Count(u53, 18), u93 == 18, function() -- Line: 1051
                -- upvalues: GameAudio (ref), u93 (ref), u92 (ref), syncTrashCaption (ref), u197 (ref), u55 (ref), u111 (ref), u210 (ref)
                GameAudio.Play("InventorySelect");

                if u93 ~= 18 then
                    u92[1] = 18;
                    u93 = 18;
                    syncTrashCaption();
                    u197();
                    u55(18);
                end;

                if u111 then
                    u111(nil, nil);
                end;

                u210();
            end);
            v231.LayoutOrder = 1;
            v231.Size = UDim2.fromOffset(u60, u60);

            for i = 1, 3 do
                local v232 = p230[i];
                local v233 = 7;
                local TextButton = Instance.new("TextButton");
                TextButton.Name = "EmptySlot";
                TextButton.Selectable = false;
                TextButton.Active = false;
                TextButton.Text = "";
                TextButton.BackgroundTransparency = 1;
                TextButton.BorderSizePixel = 0;
                TextButton.AutoButtonColor = false;
                TextButton.Size = UDim2.fromOffset(68, 68);
                TextButton.Parent = Strip;
                local v234 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v233 % 3, (math.floor(v233 / 3))) * 40, 40, UDim2.fromScale(1, 1));
                v234.AnchorPoint = Vector2.new(0.5, 0.5);
                v234.Position = UDim2.fromScale(0.5, 0.5);
                TextButton.LayoutOrder = i + 1;
                TextButton.Size = UDim2.fromOffset(u60, u60);
                local v235;

                if v232 then
                    TextButton.Name = "RiftPet_" .. i;
                    TextButton.Selectable = true;
                    TextButton.Active = true;
                    riftPetFace(TextButton, v232);
                    TextButton.Activated:Connect(function() -- Line: 1069
                        -- upvalues: GameAudio (ref), u111 (ref), i (copy), TextButton (copy)
                        GameAudio.Play("InventorySelect");

                        if u111 then
                            u111(i, TextButton);
                        end;
                    end);
                    u112[i] = TextButton;
                    v235 = i;
                else
                    v235 = i;
                end;
            end;
        end;

        local function drawDinerHotbar(u236: table) -- Line: 1079
            -- upvalues: slot (ref), Strip (copy), InventoryConfig (ref), u53 (copy), u93 (ref), GameAudio (ref), u92 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), u210 (ref), u60 (ref), Sprite (ref), ItemAtlas (ref), ItemIcon (ref), COUNT_FONT (ref), InventoryChrome (ref)
            for i, v in ipairs({ 18, 32 }) do
                local v238 = slot(Strip, v, InventoryConfig.Count(u53, v), u93 == v, function() -- Line: 1081
                    -- upvalues: GameAudio (ref), u93 (ref), v (copy), u92 (ref), syncTrashCaption (ref), u197 (ref), u55 (ref), u210 (ref)
                    GameAudio.Play("InventorySelect");

                    if u93 ~= v then
                        local v237 = v;

                        if v237 == 18 or v237 == 32 then
                            u92[1] = v237;
                        end;

                        u93 = v237;
                        syncTrashCaption();
                        u197();
                        u55(v237);
                    end;

                    u210();
                end);
                v238.LayoutOrder = i;
                v238.Size = UDim2.fromOffset(u60, u60);
            end;

            local v239 = 7;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "EmptySlot";
            TextButton.Selectable = false;
            TextButton.Active = false;
            TextButton.Text = "";
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.AutoButtonColor = false;
            TextButton.Size = UDim2.fromOffset(68, 68);
            TextButton.Parent = Strip;
            local v240 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v239 % 3, (math.floor(v239 / 3))) * 40, 40, UDim2.fromScale(1, 1));
            v240.AnchorPoint = Vector2.new(0.5, 0.5);
            v240.Position = UDim2.fromScale(0.5, 0.5);
            TextButton.Name = "DinerRestock";
            TextButton.LayoutOrder = 3;
            TextButton.Size = UDim2.fromOffset(u60, u60);
            TextButton.Selectable = true;
            TextButton.Active = true;
            local v241 = ItemAtlas[398];

            if v241 then
                ItemIcon.Draw(TextButton, v241, UDim2.fromScale(0.7, 0.7), true);
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = COUNT_FONT;
            TextLabel.Text = "Restock";
            TextLabel.TextColor3 = Color3.new(1, 1, 1);
            TextLabel.AnchorPoint = Vector2.new(0.5, 1);
            TextLabel.Size = UDim2.fromScale(0.92, 0.31200000000000006);
            TextLabel.Position = UDim2.fromScale(0.5, 0.97);
            TextLabel.TextScaled = true;
            TextLabel.ZIndex = 4;
            TextLabel.Parent = TextButton;
            InventoryChrome.CountShadow(TextLabel);
            TextButton.Activated:Connect(function() -- Line: 1110
                -- upvalues: GameAudio (ref), u236 (copy)
                GameAudio.Play("InventorySelect");
                u236.restock();
            end);
        end;

        u210 = function() -- Line: 1116
            -- upvalues: u205 (ref), u207 (ref), u92 (ref), u206 (ref), u54 (copy), Strip (copy), u110 (ref), drawRiftHotbar (copy), u114 (ref), drawDinerHotbar (copy), slot (ref), InventoryConfig (ref), u53 (copy), u93 (ref), u109 (ref), showTip (copy), UserInputService (ref), activateItem (copy), u210 (ref), u212 (ref), isEquipped (ref), remoteLink (ref), hint (copy), beginDrag (copy), u60 (ref)
            if u205 and not u207 then
                u207 = true;
                task.delay(0.5, function() -- Line: 895
                    -- upvalues: u207 (ref), u92 (ref), u206 (ref), u54 (ref)
                    u207 = false;
                    local table_concat_ret = table.concat(u92, ",");

                    if table_concat_ret == u206 or not u54.Parent then
                        return;
                    end;

                    local Events = game:GetService("ReplicatedStorage"):FindFirstChild("Events");

                    if Events then
                        Events = Events:FindFirstChild("HotbarSet");
                    end;

                    if Events and Events:IsA("RemoteEvent") then
                        u206 = table_concat_ret;
                        Events:FireServer(table.clone(u92));
                    end;
                end);
            end;

            for _, child in ipairs(Strip:GetChildren()) do
                if child:IsA("TextButton") then
                    child:Destroy();
                end;
            end;

            if u110 then
                drawRiftHotbar(u110);

                return;
            end;

            if u114 then
                drawDinerHotbar(u114);

                return;
            end;

            for i = 1, 4 do
                local u242 = u92[i];
                local u243 = nil;
                local v244 = not u242 and 0 or InventoryConfig.Count(u53, u242);
                local v246 = u242 and function(p245: userdata?) -- Line: 1132
                    -- upvalues: u109 (ref), showTip (ref), u243 (ref), u242 (copy), UserInputService (ref), u93 (ref), activateItem (ref), u210 (ref), u212 (ref)
                    if u109 then
                        u109 = false;

                        return;
                    end;

                    showTip(u243, u242, p245 ~= nil and p245.UserInputType == Enum.UserInputType.Touch and true or UserInputService:GetLastInputType() == Enum.UserInputType.Touch);
                    activateItem(u242);
                    u210();
                    u212(u93, u242, u93);
                end or nil;
                local v247 = isEquipped(u53, u242);
                local v248 = remoteLink(u53, u242);
                local v249;

                if u242 then
                    v249 = InventoryConfig.Bound(u53, u242) > 0;
                else
                    v249 = false;
                end;

                u243 = slot(Strip, u242, v244, u242 == u93, v246, v247, v248, v249);

                if u242 then
                    hint(u243, u242);
                end;

                u243.InputBegan:Connect(function(p250) -- Line: 1144
                    -- upvalues: beginDrag (ref)
                    beginDrag(p250, false);
                end);
                u243.LayoutOrder = i;
                u243.Size = UDim2.fromOffset(u60, u60);
                local _ = i;
            end;
        end;

        local function u256() -- Line: 1150
            -- upvalues: Grid (copy), InventoryConfig (ref), u53 (copy), ItemAtlas (ref), gridSlot (copy), Sprite (ref), pocketSlot (copy), u211 (ref)
            local CanvasPosition = Grid.CanvasPosition;

            if CanvasPosition.Y > 0 then
                task.defer(function() -- Line: 1155
                    -- upvalues: Grid (ref), CanvasPosition (copy)
                    Grid.CanvasPosition = CanvasPosition;
                end);
            end;

            for _, child in ipairs(Grid:GetChildren()) do
                if child:IsA("TextButton") or child.Name == "PocketGap" then
                    child:Destroy();
                end;
            end;

            local table_clone_ret = table.clone(InventoryConfig.TOOLS);

            for i, v in pairs(u53:GetAttributes()) do
                local v251 = tonumber(i:match("^Inventory_(%d+)$"));

                if v251 and (not table.find(InventoryConfig.TOOLS, v251) and (ItemAtlas[v251] and (typeof(v) == "number" and v > 0))) then
                    table.insert(table_clone_ret, v251);
                end;
            end;

            for _, v in ipairs(table_clone_ret) do
                gridSlot(v);
            end;

            local v252 = InventoryConfig.Slots(u53) - InventoryConfig.Used(u53);

            for i = 1, math.max(0, v252) do
                local v253 = 7;
                local TextButton = Instance.new("TextButton");
                TextButton.Name = "EmptySlot";
                TextButton.Selectable = false;
                TextButton.Active = false;
                TextButton.Text = "";
                TextButton.BackgroundTransparency = 1;
                TextButton.BorderSizePixel = 0;
                TextButton.AutoButtonColor = false;
                TextButton.Size = UDim2.fromOffset(68, 68);
                TextButton.Parent = Grid;
                local v254 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v253 % 3, (math.floor(v253 / 3))) * 40, 40, UDim2.fromScale(1, 1));
                v254.AnchorPoint = Vector2.new(0.5, 0.5);
                v254.Position = UDim2.fromScale(0.5, 0.5);
                local _ = i;
            end;

            local v255 = InventoryConfig.KeepsakeSlots(u53) - InventoryConfig.KeepsakeUsed(u53);

            for i = 1, math.max(0, v255) do
                pocketSlot();
                local _ = i;
            end;

            u211();
        end;

        u212 = function(...) -- Line: 1182
            -- upvalues: Grid (copy), gridSlot (copy)
            local v257 = {};

            for i = 1, select("#", ...) do
                local v258 = select(i, ...);
                local v259;

                if typeof(v258) == "number" and not v257[v258] then
                    v257[v258] = true;
                    local v260 = Grid:FindFirstChild("Item_" .. v258);

                    if v260 and v260:IsA("GuiObject") then
                        local LayoutOrder = v260.LayoutOrder;
                        local Visible = v260.Visible;
                        v260:Destroy();
                        local v261 = gridSlot(v258);
                        v261.LayoutOrder = LayoutOrder;
                        v261.Visible = Visible;
                        v259 = i;
                    else
                        v259 = i;
                    end;
                else
                    v259 = i;
                end;
            end;
        end;

        local function topUp(p262: string, p263: number, p264: function) -- Line: 1199
            -- upvalues: Grid (copy)
            local v265 = {};

            for _, child in ipairs(Grid:GetChildren()) do
                if child:IsA("TextButton") and child.Name == p262 then
                    table.insert(v265, child);
                end;
            end;

            for i = #v265, p263 + 1, -1 do
                v265[i]:Destroy();
                v265[i] = nil;
                local _ = i;
            end;

            for i = #v265 + 1, p263 do
                p264();
                local _ = i;
            end;
        end;

        local function reorderGrid() -- Line: 1210
            -- upvalues: topUp (copy), InventoryConfig (ref), u53 (copy), Grid (copy), Sprite (ref), pocketSlot (copy), u211 (ref)
            local v266 = InventoryConfig.Slots(u53) - InventoryConfig.Used(u53);
            topUp("EmptySlot", math.max(0, v266), function() -- Line: 1211
                -- upvalues: Grid (ref), Sprite (ref)
                local v267 = 7;
                local TextButton = Instance.new("TextButton");
                TextButton.Name = "EmptySlot";
                TextButton.Selectable = false;
                TextButton.Active = false;
                TextButton.Text = "";
                TextButton.BackgroundTransparency = 1;
                TextButton.BorderSizePixel = 0;
                TextButton.AutoButtonColor = false;
                TextButton.Size = UDim2.fromOffset(68, 68);
                TextButton.Parent = Grid;
                local v268 = Sprite(TextButton, "gui_itembox.png", Vector2.new(v267 % 3, (math.floor(v267 / 3))) * 40, 40, UDim2.fromScale(1, 1));
                v268.AnchorPoint = Vector2.new(0.5, 0.5);
                v268.Position = UDim2.fromScale(0.5, 0.5);
            end);
            local v269 = InventoryConfig.KeepsakeSlots(u53) - InventoryConfig.KeepsakeUsed(u53);
            topUp("PocketSlot", math.max(0, v269), pocketSlot);
            u211();
        end;

        local function updateGridSlot(p270: number) -- Line: 1220
            -- upvalues: Grid (copy), ItemAtlas (ref), InventoryConfig (ref), u53 (copy), gridSlot (copy), reorderGrid (copy)
            local v271 = Grid:FindFirstChild("Item_" .. p270);

            if v271 then
                v271:Destroy();
            end;

            if ItemAtlas[p270] and (table.find(InventoryConfig.TOOLS, p270) or InventoryConfig.Count(u53, p270) > 0) then
                gridSlot(p270);
            end;

            reorderGrid();
        end;

        local function setCount(p272: userdata, p273: number, p274: boolean) -- Line: 1230
            -- upvalues: InventoryConfig (ref), u53 (copy), ItemAtlas (ref), isEquipped (ref)
            local v275 = InventoryConfig.Count(u53, p273);
            local v276 = p272:FindFirstChild("Item_" .. p273);

            if not v276 then
                if p274 then
                    p274 = v275 > 0;
                end;

                return not p274;
            end;

            local v277 = ItemAtlas[p273];

            if v275 <= 0 or not v277 then
                return false;
            end;

            local Count = v276:FindFirstChild("Count");
            local v278;

            if v277.kind > 1 and (p273 ~= 5640 and p273 ~= InventoryConfig.GROWPEDIA) then
                local v279 = isEquipped(u53, p273) and v275 <= 1;
                v278 = not v279;
            else
                v278 = false;
            end;

            if Count ~= nil ~= v278 then
                return false;
            end;

            local v280;

            if InventoryConfig.Bound(u53, p273) > 0 and v277.kind > 1 then
                v280 = p273 ~= InventoryConfig.GROWPEDIA;
            else
                v280 = false;
            end;

            if v276:FindFirstChild("BoundMark") ~= nil ~= v280 then
                return false;
            end;

            if Count and Count:IsA("TextLabel") then
                local v281;

                if v277.kind == 64 then
                    v281 = v275 .. "lb";
                else
                    v281 = tostring(v275);
                end;

                Count.Text = v281;
            end;

            return true;
        end;

        local u282 = false;

        local function queueRedraw() -- Line: 1250
            -- upvalues: u282 (ref), u54 (copy), u210 (ref), u256 (ref)
            if u282 then
                return;
            end;

            u282 = true;
            task.defer(function() -- Line: 1253
                -- upvalues: u282 (ref), u54 (ref), u210 (ref), u256 (ref)
                u282 = false;

                if not u54.Parent then
                    return;
                end;

                u210();
                u256();
            end);
        end;

        local Tools = u58.Tools;
        local u283 = GameConsole.Box("ImageLabel", Tools, "Search", Color3_fromRGB_ret2, 0);
        local TextBox = Instance.new("TextBox");
        TextBox.Name = "Query";
        TextBox.BackgroundTransparency = 1;
        TextBox.ClearTextOnFocus = false;
        TextBox.FontFace = InventoryChrome.FONT_BODY;
        TextBox.PlaceholderText = "Enter Item Name";
        TextBox.PlaceholderColor3 = Color3_fromRGB_ret8;
        TextBox.Text = "";
        TextBox.TextColor3 = Color3_fromRGB_ret;
        TextBox.TextStrokeTransparency = 1;
        TextBox.TextXAlignment = Enum.TextXAlignment.Left;
        TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
        TextBox.ZIndex = 3;
        TextBox.Parent = u283;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Clear";
        TextButton.BackgroundTransparency = 1;
        TextButton.FontFace = InventoryChrome.FONT_SEMI;
        TextButton.Text = "×";
        TextButton.TextColor3 = InventoryChrome.ButtonColors.Text;
        TextButton.TextStrokeTransparency = 1;
        TextButton.AnchorPoint = Vector2.new(1, 0.5);
        TextButton.Visible = false;
        TextButton.ZIndex = 3;
        TextButton.Parent = u283;
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "Types";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
        ScrollingFrame.ScrollBarThickness = 0;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.X;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
        ScrollingFrame.Parent = Tools;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.Parent = ScrollingFrame;
        local u284 = {};
        local u285 = "";
        local u286 = "All";
        local u287 = 1;

        for i, v in ipairs(u4) do
            local v288, v289 = GameConsole.PixelButton(ScrollingFrame, v, Color3_fromRGB_ret4);
            v288.LayoutOrder = i;
            v288.Selectable = true;
            v288.AutomaticSize = Enum.AutomaticSize.X;
            v289.FontFace = InventoryChrome.FONT_SEMI;
            v289.Text = v;
            v289.Size = UDim2.fromScale(0, 1);
            v289.AutomaticSize = Enum.AutomaticSize.X;
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingLeft = UDim.new(0, 36);
            UIPadding.PaddingRight = UDim.new(0, 16);
            UIPadding.Parent = v288;
            local v290 = InventoryChrome.Icon(v288, u5[v]);
            v290.AnchorPoint = Vector2.new(0, 0.5);
            v290.Position = UDim2.new(0, -23, 0.5, -1);
            v290.Size = UDim2.fromOffset(16, 16);
            u284[v] = v288;
        end;

        local u291 = InventoryChrome.Icon(u283, "search");
        u291.AnchorPoint = Vector2.new(0, 0.5);
        u291.Size = UDim2.fromOffset(16, 16);
        local u292, u293 = GameConsole.PixelButton(Tools, "Sort", Color3_fromRGB_ret3);
        u292.Selectable = true;
        u293.FontFace = InventoryChrome.FONT_SEMI;
        local u294 = InventoryChrome.Icon(u292, "sort");
        u294.AnchorPoint = Vector2.new(0, 0.5);
        u294.Size = UDim2.fromOffset(16, 16);
        local Empty = u58.Empty;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 10);
        UIListLayout2.Parent = Empty;
        local u295 = textLabel(Empty, UDim2.new(1, -24, 0, 0), "", 14);
        u295.Name = "Message";
        u295.AutomaticSize = Enum.AutomaticSize.Y;
        u295.TextWrapped = true;
        u295.LayoutOrder = 1;
        u295.ZIndex = 6;
        local u296, u297 = GameConsole.PixelButton(Empty, "ClearSearch", Color3_fromRGB_ret3);
        u296.LayoutOrder = 2;
        u296.ZIndex = 6;
        u297.FontFace = InventoryChrome.FONT_SEMI;
        u297.Text = "Clear search";
        u297.ZIndex = 7;
        local u298, u299 = GameConsole.PixelButton(Empty, "ShowPocket", Color3_fromRGB_ret10);
        u298.LayoutOrder = 3;
        u298.ZIndex = 6;
        u298.Visible = false;
        u299.FontFace = InventoryChrome.FONT_SEMI;
        u299.ZIndex = 7;

        local function paintChip(p300: userdata, p301: boolean) -- Line: 1371
            -- upvalues: InventoryChrome (ref)
            local v302;

            if p301 then
                v302 = InventoryChrome.ButtonColors.Primary;
            else
                v302 = InventoryChrome.ButtonColors.Secondary;
            end;

            p300.ImageColor3 = v302;
            local CaptionShadow = p300:FindFirstChild("CaptionShadow");

            if CaptionShadow then
                CaptionShadow.TextTransparency = p301 and 1 or 0.64;
            end;
        end;

        local function sortWidthFor(p303: number) -- Line: 1381
            local v304 = math.round(p303 * 8.4) + 26;

            return math.clamp(v304, 158, 240);
        end;

        local function chipsWidth(p305: number) -- Line: 1384
            -- upvalues: u284 (copy), UIListLayout (copy)
            local v306 = 0;
            local v307 = 0;

            for i, v in pairs(u284) do
                if v.Visible then
                    v306 = v306 + (math.round(#i * p305 * 0.57) + 52);
                    v307 = v307 + 1;
                end;
            end;

            return v306 + math.max(0, v307 - 1) * UIListLayout.Padding.Offset;
        end;

        local u308 = {};
        local u309 = false;
        local u310 = "Backpack";
        local u311 = {
            width = 0,
            textSize = 0,
            rows = 0
        };
        local u312 = false;
        local u313 = 0;

        local function toolRowsFor(p314: number, p315: number) -- Line: 1394
            -- upvalues: chipsWidth (copy)
            local v316 = chipsWidth(p315) + 180;
            local v317 = math.round(p315 * 8.4) + 26;

            return v316 + math.clamp(v317, 158, 240) + 16 + 4 <= p314 and 1 or 2;
        end;

        for i in pairs(u53:GetAttributes()) do
            local v318 = tonumber(i:match("^Bound_(%d+)$"));

            if v318 then
                local v319 = InventoryConfig.Bound(u53, v318);

                if v319 > 0 then
                    u308[v318] = v319;
                end;
            end;
        end;

        local function tabText(p320: userdata, p321: string, p322: userdata?, p323: boolean?) -- Line: 1415
            -- upvalues: InventoryChrome (ref), Color3_fromRGB_ret (ref)
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = p321;
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = p322 or InventoryChrome.FONT_SEMI;
            TextLabel.TextColor3 = Color3_fromRGB_ret;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 3;
            TextLabel.Parent = p320;

            if p323 then
                InventoryChrome.Shadow(TextLabel);
            end;

            return TextLabel;
        end;

        local u324 = {};

        for i, v in ipairs(u6) do
            local v325 = GameConsole.PixelButton(u58.Pockets, v .. "Tab", Color3_fromRGB_ret9);
            v325.LayoutOrder = i;
            v325.Selectable = true;
            local v326 = InventoryChrome.Icon(v325, v == "Backpack" and "backpack" or "keepsake");
            local v327 = tabText(v325, "Title", InventoryChrome.FONT_SEMI, true);
            v327.Text = v;
            local v328 = tabText(v325, "Room", InventoryChrome.FONT_MEDIUM, false);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Matches";
            Frame3.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame3.BorderSizePixel = 0;
            Frame3.Visible = false;
            Frame3.ZIndex = 4;
            Frame3.AnchorPoint = Vector2.new(1, 0);
            Frame3.Size = UDim2.fromOffset(24, 24);
            Frame3.Parent = v325;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(1, 0);
            UICorner.Parent = Frame3;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3.fromRGB(19, 60, 78);
            UIStroke.Thickness = 2;
            UIStroke.Parent = Frame3;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = InventoryChrome.FONT;
            TextLabel.TextColor3 = Color3_fromRGB_ret6;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextSize = 13;
            TextLabel.Size = UDim2.fromScale(1, 1);
            TextLabel.ZIndex = 5;
            TextLabel.Parent = Frame3;
            u324[v] = {
                button = v325,
                icon = v326,
                title = v327,
                room = v328,
                badge = Frame3,
                badgeText = TextLabel
            };
        end;

        local function pocketRoom(p329: string) -- Line: 1466
            -- upvalues: InventoryConfig (ref), u53 (copy)
            if p329 == "Keepsakes" then
                return InventoryConfig.KeepsakeUsed(u53), InventoryConfig.KeepsakeSlots(u53);
            end;

            return InventoryConfig.Used(u53), InventoryConfig.Slots(u53);
        end;

        local function paintTabs() -- Line: 1471
            -- upvalues: u310 (ref), u324 (copy), InventoryChrome (ref), InventoryConfig (ref), u53 (copy), Color3_fromRGB_ret12 (ref), u285 (ref), u313 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u309 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref)
            local v330 = u310 == "Keepsakes" and "Backpack" or "Keepsakes";

            for i, v in pairs(u324) do
                local v331 = i == u310;
                local v332;

                if v331 then
                    v332 = InventoryChrome.ButtonColors.Primary;
                else
                    v332 = InventoryChrome.ButtonColors.Secondary;
                end;

                v.button.ImageColor3 = v332;
                local Text = InventoryChrome.ButtonColors.Text;
                local v333, v334;

                if i == "Keepsakes" then
                    v333 = InventoryConfig.KeepsakeUsed(u53);
                    v334 = InventoryConfig.KeepsakeSlots(u53);
                else
                    v333 = InventoryConfig.Used(u53);
                    v334 = InventoryConfig.Slots(u53);
                end;

                v.title.TextColor3 = Text;
                v.room.Text = string.format("%d/%d", v333, v334);

                if i == "Keepsakes" and v334 < v333 then
                    Text = Color3_fromRGB_ret12;
                end;

                v.room.TextColor3 = Text;
                local v335 = i;
                local v336 = v;

                for _, v2 in ipairs({ v.title, v.room }) do
                    local v337 = v336.button:FindFirstChild(v2.Name .. "Shadow");

                    if v337 then
                        v337.TextTransparency = v331 and 1 or 0.64;
                    end;
                end;

                local v338 = (u285 == "" or v335 ~= v330) and 0 or u313;

                if v338 > 0 then
                    v336.badge.Visible = true;
                    v336.badge.BackgroundColor3 = Color3_fromRGB_ret5;
                    v336.badgeText.Text = v338 > 99 and "99" or tostring(v338);
                    v336.badgeText.TextColor3 = Color3_fromRGB_ret6;
                elseif u285 == "" and (v335 == "Keepsakes" and (u309 and not v331)) then
                    v336.badge.Visible = true;
                    v336.badge.BackgroundColor3 = Color3_fromRGB_ret10;
                    v336.badgeText.Text = "!";
                    v336.badgeText.TextColor3 = Color3_fromRGB_ret11;
                else
                    v336.badge.Visible = false;
                    v336.badge.BackgroundColor3 = Color3_fromRGB_ret5;
                    v336.badgeText.Text = "0";
                    v336.badgeText.TextColor3 = Color3_fromRGB_ret6;
                end;
            end;
        end;

        local u339 = GameConsole.Box("ImageLabel", u58.Pockets, "Held", Color3_fromRGB_ret2, 0);
        u339.Visible = false;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Art";
        Frame3.BackgroundTransparency = 1;
        Frame3.AnchorPoint = Vector2.new(0.5, 0);
        Frame3.ZIndex = 3;
        Frame3.Parent = u339;
        local u340 = tabText(u339, "ItemName", InventoryChrome.FONT_SEMI, false);
        u340.TextWrapped = true;
        u340.TextYAlignment = Enum.TextYAlignment.Top;
        local u341 = tabText(u339, "Amount", InventoryChrome.FONT_MEDIUM, false);
        u341.TextColor3 = Color3_fromRGB_ret7;

        u197 = function() -- Line: 1520
            -- upvalues: u339 (copy), ItemAtlas (ref), u93 (ref), Frame3 (copy), ItemIcon (ref), u340 (copy), InventoryConfig (ref), u53 (copy), u341 (copy), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret10 (ref)
            if not u339.Visible then
                return;
            end;

            local v342 = ItemAtlas[u93];

            for _, child in ipairs(Frame3:GetChildren()) do
                child:Destroy();
            end;

            if not v342 then
                return;
            end;

            local v343 = v342.seed and 0.64 or 1;
            ItemIcon.Draw(Frame3, v342, UDim2.fromScale(v343, v343), true);

            for _, descendant in ipairs(Frame3:GetDescendants()) do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = 2 + descendant.ZIndex;
                end;
            end;

            u340.Text = v342.name;
            local v344 = InventoryConfig.Count(u53, u93);

            if v342.kind <= 1 or u93 == InventoryConfig.GROWPEDIA then
                u341.Text = "";
                u341.TextColor3 = Color3_fromRGB_ret7;

                return;
            end;

            local v345 = InventoryConfig.Bound(u53, u93);
            local v346;

            if v342.kind == 64 then
                v346 = v344 .. " lb";
            else
                v346 = v344 .. " held";
            end;

            if v345 <= 0 then
                u341.Text = v346;
                u341.TextColor3 = Color3_fromRGB_ret7;

                return;
            end;

            local v347;

            if v344 <= v345 then
                v347 = v346 .. " · Bound";
            else
                v347 = string.format("%s (%d bound)", v346, v345);
            end;

            u341.Text = v347;
            u341.TextColor3 = Color3_fromRGB_ret10;
        end;

        u58.SetPockets(function(p348: string, p349: number, p350: number, p351: number, p352: boolean) -- Line: 1549
            -- upvalues: u6 (ref), u324 (copy), u339 (copy), Frame3 (copy), u340 (copy), u341 (copy), u197 (ref)
            local v353 = p348 == "compact_pair" and 4 or 6;
            local v354;

            if p348 == "row" then
                v354 = p350;
            elseif p348 == "compact_pair" then
                v354 = math.min(p350, 48);
            elseif p352 then
                v354 = math.floor((p350 - v353) / 2);
            else
                local math_floor_ret = math.floor((p350 - v353) / 2);
                local math_round_ret = math.round(p350 * 0.3);
                local math_clamp_ret = math.clamp(math_round_ret, 84, 124);
                v354 = math.min(math_floor_ret, math_clamp_ret);
            end;

            local math_max_ret = math.max(32, v354);

            if p352 then
                p351 = math.max(11, p351 - 3);
            end;

            local math_max_ret2 = math.max(11, p351 - 1);

            for i, v in ipairs(u6) do
                local v355 = u324[v];
                v355.title.TextSize = p351;
                v355.room.TextSize = math_max_ret2;

                if p348 == "compact_pair" then
                    local math_floor_ret = math.floor((p349 - v353) / 2);
                    local math_floor_ret2 = math.floor((p350 - math_max_ret) / 2);
                    v355.button.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + v353), math_floor_ret2);
                    v355.button.Size = UDim2.fromOffset(math_floor_ret, math_max_ret);
                    v355.title.Visible = false;
                    v355.icon.AnchorPoint = Vector2.new(0.5, 0);
                    v355.icon.Position = UDim2.new(0.5, -1, 0, 6);
                    v355.icon.Size = UDim2.fromOffset(16, 16);
                    v355.room.TextXAlignment = Enum.TextXAlignment.Center;
                    v355.room.Position = UDim2.fromOffset(2, 26);
                    v355.room.Size = UDim2.new(1, -4, 0, math_max_ret2);
                    v355.badge.Size = UDim2.fromOffset(18, 18);
                    v355.badge.Position = UDim2.new(1, -2, 0, 2);
                    v355.badgeText.TextSize = 11;
                elseif p348 == "row" then
                    local math_floor_ret = math.floor((p349 - v353) / 2);
                    v355.button.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + v353), 0);
                    v355.button.Size = UDim2.fromOffset(math_floor_ret, math_max_ret);
                    v355.title.Visible = true;
                    local v356 = math_max_ret >= 48 and 32 or 16;
                    v355.icon.AnchorPoint = Vector2.new(0, 0.5);
                    v355.icon.Position = UDim2.new(0, 10, 0.5, -1);
                    v355.icon.Size = UDim2.fromOffset(v356, v356);
                    local v357 = v356 + 10 + 8;
                    local v358 = math.floor((math_max_ret - p351 - 2 - math_max_ret2) / 2) - 1;

                    for _, v2 in ipairs({ v355.title, v355.room }) do
                        v2.TextXAlignment = Enum.TextXAlignment.Left;
                        v2.Size = UDim2.new(1, -(v357 + 30), 0, v2.TextSize);
                    end;

                    v355.title.Position = UDim2.fromOffset(v357, v358);
                    v355.room.Position = UDim2.fromOffset(v357, v358 + p351 + 2);
                    v355.badge.Size = UDim2.fromOffset(24, 24);
                    v355.badge.Position = UDim2.new(1, -8, 0.5, -12);
                    v355.badgeText.TextSize = 13;
                else
                    v355.button.Position = UDim2.fromOffset(0, (i - 1) * (math_max_ret + v353));
                    v355.button.Size = UDim2.fromOffset(p349, math_max_ret);
                    v355.title.Visible = true;

                    if math_max_ret < 66 then
                        v355.icon.AnchorPoint = Vector2.new(0, 0.5);
                        v355.icon.Position = UDim2.new(0, 8, 0.5, -1);
                        v355.icon.Size = UDim2.fromOffset(16, 16);
                        local v359 = math.floor((math_max_ret - p351 - 2 - math_max_ret2) / 2) - 1;

                        for _, v2 in ipairs({ v355.title, v355.room }) do
                            v2.TextXAlignment = Enum.TextXAlignment.Left;
                            v2.Size = UDim2.new(1, -36, 0, v2.TextSize);
                        end;

                        v355.title.Position = UDim2.fromOffset(30, v359);
                        v355.room.Position = UDim2.fromOffset(30, v359 + p351 + 2);
                    else
                        local v360 = math_max_ret >= 76 and 32 or 16;
                        local v361 = math.floor((math_max_ret - (v360 + 6 + p351 + 2 + math_max_ret2)) / 2) - 1;
                        v355.icon.AnchorPoint = Vector2.new(0.5, 0);
                        v355.icon.Position = UDim2.new(0.5, -1, 0, v361);
                        v355.icon.Size = UDim2.fromOffset(v360, v360);

                        for _, v2 in ipairs({ v355.title, v355.room }) do
                            v2.TextXAlignment = Enum.TextXAlignment.Center;
                            v2.Size = UDim2.new(1, -8, 0, v2.TextSize);
                        end;

                        v355.title.Position = UDim2.fromOffset(3, v361 + v360 + 6);
                        v355.room.Position = UDim2.fromOffset(3, v361 + v360 + 6 + p351 + 2);
                    end;

                    v355.badge.Size = UDim2.fromOffset(24, 24);
                    v355.badge.Position = UDim2.new(1, -6, 0, 6);
                    v355.badgeText.TextSize = 13;
                end;
            end;

            local v362 = (p348 ~= "side" or p352) and 0 or p350 - math_max_ret * 2 - v353 * 2;
            u339.Visible = v362 >= 130;

            if u339.Visible then
                u339.Position = UDim2.fromOffset(-4, (math_max_ret + v353) * 2);
                u339.Size = UDim2.fromOffset(p349 + 8, v362);
                local math_min_ret = math.min(64, v362 - 70, p349 - 24);
                Frame3.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
                Frame3.Position = UDim2.new(0.5, -1, 0, 16);
                u340.TextSize = p351;
                u340.TextXAlignment = Enum.TextXAlignment.Center;
                u340.Position = UDim2.fromOffset(10, math_min_ret + 16 + 8);
                u340.Size = UDim2.new(1, -22, 0, p351 * 2 + 2);
                u341.TextSize = math_max_ret2;
                u341.TextXAlignment = Enum.TextXAlignment.Center;
                u341.Position = UDim2.fromOffset(10, math_min_ret + 16 + 8 + p351 * 2 + 6);
                u341.Size = UDim2.new(1, -22, 0, math_max_ret2);
                u197();
            end;
        end);
        local u363 = nil;

        local function upgradeSlot() -- Line: 1658
            -- upvalues: u363 (ref), Grid (copy), Sprite (ref), Color3_fromRGB_ret13 (ref), InventoryChrome (ref), COUNT_FONT (ref), GameAudio (ref), showText (copy), u310 (ref), UserInputService (ref), settle (copy), u57 (copy), u68 (ref), u65 (copy)
            local v364 = u363;

            if v364 and v364.Parent == Grid then
                return v364;
            end;

            local v365 = 7;
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = "EmptySlot";
            TextButton2.Selectable = false;
            TextButton2.Active = false;
            TextButton2.Text = "";
            TextButton2.BackgroundTransparency = 1;
            TextButton2.BorderSizePixel = 0;
            TextButton2.AutoButtonColor = false;
            TextButton2.Size = UDim2.fromOffset(68, 68);
            TextButton2.Parent = Grid;
            local v366 = Sprite(TextButton2, "gui_itembox.png", Vector2.new(v365 % 3, (math.floor(v365 / 3))) * 40, 40, UDim2.fromScale(1, 1));
            v366.AnchorPoint = Vector2.new(0.5, 0.5);
            v366.Position = UDim2.fromScale(0.5, 0.5);
            TextButton2.Name = "PocketUpgrade";
            TextButton2.Selectable = true;
            TextButton2.Active = true;

            for _, descendant in ipairs(TextButton2:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    descendant.ImageColor3 = Color3_fromRGB_ret13;
                end;
            end;

            local v367 = InventoryChrome.Icon(TextButton2, "upgrade");
            v367.AnchorPoint = Vector2.new(0.5, 0.5);
            v367.Position = UDim2.fromScale(0.5, 0.42);
            v367.Size = UDim2.fromScale(0.42, 0.42);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Count";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = COUNT_FONT;
            TextLabel.Text = "+10";
            TextLabel.TextColor3 = Color3.new(1, 1, 1);
            TextLabel.TextScaled = true;
            TextLabel.AnchorPoint = Vector2.new(0.5, 1);
            TextLabel.Size = UDim2.fromScale(0.8, 0.28);
            TextLabel.Position = UDim2.fromScale(0.5, 0.96);
            TextLabel.ZIndex = 4;
            TextLabel.Parent = TextButton2;
            InventoryChrome.CountShadow(TextLabel);
            TextButton2.Activated:Connect(function(p368) -- Line: 1685
                -- upvalues: GameAudio (ref), showText (ref), TextButton2 (copy), u310 (ref), UserInputService (ref), settle (ref), u57 (ref)
                GameAudio.Play("InventorySelect");
                showText(TextButton2, u310 == "Keepsakes" and "Keepsake Pocket" or "Backpack Upgrade", "+10 slots in the Gem Store", p368 ~= nil and p368.UserInputType == Enum.UserInputType.Touch and true or UserInputService:GetLastInputType() == Enum.UserInputType.Touch);
                settle(0);
                u57("Upgrade", 0);
            end);
            TextButton2.MouseEnter:Connect(function() -- Line: 1692
                -- upvalues: UserInputService (ref), showText (ref), TextButton2 (copy), u310 (ref)
                if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
                    return;
                end;

                showText(TextButton2, u310 == "Keepsakes" and "Keepsake Pocket" or "Backpack Upgrade", "+10 slots in the Gem Store", false);
            end);
            TextButton2.MouseLeave:Connect(function() -- Line: 1697
                -- upvalues: UserInputService (ref), u68 (ref), u65 (ref)
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                    u68 = u68 + 1;
                    u65.Visible = false;
                end;
            end);
            u363 = TextButton2;

            return TextButton2;
        end;

        u101 = function() -- Line: 1704, Name: filtering
            -- upvalues: u285 (ref), u286 (ref)
            return u285 ~= "" and true or u286 ~= "All";
        end;

        u102 = function() -- Line: 1708
            -- upvalues: TextBox (copy)
            if TextBox:IsFocused() then
                TextBox:ReleaseFocus();
            end;
        end;

        local u369 = false;

        local function before(p370: number, p371: number) -- Line: 1713
            -- upvalues: u193 (ref), InventoryConfig (ref), u3 (ref), u287 (ref), ItemAtlas (ref), u53 (copy)
            local v372 = u193[p370] == true;

            if v372 ~= (u193[p371] == true) and not (table.find(InventoryConfig.TOOLS, p370) or table.find(InventoryConfig.TOOLS, p371)) then
                return v372;
            end;

            local v373 = u3[u287];

            if v373 ~= "Backpack" and not (table.find(InventoryConfig.TOOLS, p370) or table.find(InventoryConfig.TOOLS, p371)) then
                if v373 == "Name" then
                    local v374 = ItemAtlas[p370].name:lower();
                    local v375 = ItemAtlas[p371].name:lower();

                    if v374 ~= v375 then
                        return v374 < v375;
                    end;
                else
                    local v376 = InventoryConfig.Count(u53, p370);
                    local v377 = InventoryConfig.Count(u53, p371);

                    if v376 ~= v377 then
                        return v377 < v376;
                    end;
                end;
            end;

            return InventoryConfig.Less(p370, p371);
        end;

        u211 = function() -- Line: 1732
            -- upvalues: Grid (copy), ItemAtlas (ref), InventoryConfig (ref), u310 (ref), u286 (ref), before (copy), u285 (ref), u53 (copy), upgradeSlot (copy), u313 (ref), paintTabs (copy), u284 (copy), InventoryChrome (ref), u369 (ref), u311 (copy), chipsWidth (copy), u99 (ref), resizeDrawer (copy), u293 (copy), u312 (ref), u3 (ref), u287 (ref), Empty (copy), u296 (copy), u298 (copy), u295 (copy), TextBox (copy), u299 (copy)
            local v378 = {};
            local v379 = {};
            local v380 = {};
            local v381 = {};
            local v382 = {};
            local v383 = {
                Backpack = {},
                Keepsakes = {}
            };

            for _, child in ipairs(Grid:GetChildren()) do
                if child:IsA("TextButton") and child.Name ~= "PocketUpgrade" then
                    local v384 = tonumber(child.Name:match("^Item_(%d+)$"));

                    if v384 and (ItemAtlas[v384] and not v378[v384]) then
                        v378[v384] = child;
                        local v385 = child:GetAttribute("Keepsake") == true;
                        local v386 = v383[v385 and "Keepsakes" or "Backpack"];
                        local v387 = ItemAtlas[v384];
                        local v388;

                        if v387.kind == 64 then
                            v388 = "Fish";
                        else
                            local v389 = InventoryConfig.Category(v387);
                            v388 = (v389 == "Block" or (v389 == "Background" or v389 == "Provider")) and "Blocks" or (v389 == "Seed" and "Seeds" or (v389 == "Clothing" and "Clothes" or (v389 == "Consumable" and "Consumables" or (v389 == "Lock" and "Locks" or "Tools"))));
                        end;

                        v386[v388] = true;
                        local v390;

                        if v385 then
                            v390 = v382;
                        else
                            v390 = v381;
                        end;

                        table.insert(v390, v384);
                    elseif child.Name == "PocketSlot" then
                        table.insert(v380, child);
                    elseif not v384 then
                        table.insert(v379, child);
                    end;
                end;
            end;

            local v391 = v383[u310];

            if u286 ~= "All" and not v391[u286] then
                u286 = "All";
            end;

            table.sort(v381, before);
            table.sort(v382, before);
            local v392 = u285 ~= "" and true or u286 ~= "All";
            local v393 = 0;
            local u394 = 0;

            local function place(p395: userdata, p396: boolean) -- Line: 1761
                -- upvalues: u394 (ref)
                u394 = u394 + 1;

                if p395.Visible ~= p396 then
                    p395.Visible = p396;
                end;

                if p395.LayoutOrder ~= u394 then
                    p395.LayoutOrder = u394;
                end;
            end;

            local function matches(p397: number) -- Line: 1766
                -- upvalues: ItemAtlas (ref), u286 (ref), InventoryConfig (ref), u285 (ref)
                local v398 = ItemAtlas[p397];
                local v399;

                if u286 == "All" then
                    v399 = u285 == "" and true or v398.name:lower():find(u285, 1, true) ~= nil;
                else
                    v399 = false;
                    local v400;

                    if v398.kind == 64 then
                        v400 = "Fish";
                    else
                        local v401 = InventoryConfig.Category(v398);
                        v400 = (v401 == "Block" or (v401 == "Background" or v401 == "Provider")) and "Blocks" or (v401 == "Seed" and "Seeds" or (v401 == "Clothing" and "Clothes" or (v401 == "Consumable" and "Consumables" or (v401 == "Lock" and "Locks" or "Tools"))));
                    end;

                    if v400 == u286 then
                        v399 = u285 == "" and true or v398.name:lower():find(u285, 1, true) ~= nil;
                    end;
                end;

                return v399;
            end;

            local v402 = u310 == "Keepsakes";
            local v403;

            if v402 then
                v403 = v382;
            else
                v403 = v381;
            end;

            if not v402 then
                v381 = v382;
            end;

            local v404 = v402 and "Backpack" or "Keepsakes";
            local v405;

            if v402 then
                if #v382 == 0 then
                    v405 = not v392;
                else
                    v405 = false;
                end;
            else
                v405 = v402;
            end;

            for _, v in ipairs(v403) do
                local v406 = not v392;

                if not v406 then
                    local v407 = ItemAtlas[v];

                    if u286 == "All" then
                        v406 = u285 == "" and true or v407.name:lower():find(u285, 1, true) ~= nil;
                    else
                        v406 = false;
                        local v408;

                        if v407.kind == 64 then
                            v408 = "Fish";
                        else
                            local v409 = InventoryConfig.Category(v407);
                            v408 = (v409 == "Block" or (v409 == "Background" or v409 == "Provider")) and "Blocks" or (v409 == "Seed" and "Seeds" or (v409 == "Clothing" and "Clothes" or (v409 == "Consumable" and "Consumables" or (v409 == "Lock" and "Locks" or "Tools"))));
                        end;

                        if v408 == u286 then
                            v406 = u285 == "" and true or v407.name:lower():find(u285, 1, true) ~= nil;
                        end;
                    end;
                end;

                local v410 = v378[v];
                u394 = u394 + 1;

                if v410.Visible ~= v406 then
                    v410.Visible = v406;
                end;

                if v410.LayoutOrder ~= u394 then
                    v410.LayoutOrder = u394;
                end;

                if v406 then
                    v393 = v393 + 1;
                end;
            end;

            for _, v in ipairs(v379) do
                local v411 = not v402 and not v392;
                u394 = u394 + 1;

                if v.Visible ~= v411 then
                    v.Visible = v411;
                end;

                if v.LayoutOrder ~= u394 then
                    v.LayoutOrder = u394;
                end;
            end;

            for _, v in ipairs(v380) do
                local v412;

                if v402 then
                    v412 = not v392 and not v405;
                else
                    v412 = v402;
                end;

                u394 = u394 + 1;

                if v.Visible ~= v412 then
                    v.Visible = v412;
                end;

                if v.LayoutOrder ~= u394 then
                    v.LayoutOrder = u394;
                end;
            end;

            local v413;

            if v402 then
                v413 = InventoryConfig.KeepsakeSlots(u53) >= InventoryConfig.KEEPSAKE_MAX;
            else
                v413 = InventoryConfig.Slots(u53) >= InventoryConfig.MAX_SLOTS;
            end;

            local v414 = upgradeSlot();
            local v415 = not v413 and (not v392 and not v405);
            u394 = u394 + 1;

            if v414.Visible ~= v415 then
                v414.Visible = v415;
            end;

            if v414.LayoutOrder ~= u394 then
                v414.LayoutOrder = u394;
            end;

            for _, v in ipairs(v381) do
                local v416 = v378[v];
                u394 = u394 + 1;

                if v416.Visible ~= false then
                    v416.Visible = false;
                end;

                if v416.LayoutOrder ~= u394 then
                    v416.LayoutOrder = u394;
                end;
            end;

            local v417 = 0;

            if u285 ~= "" then
                for _, v in ipairs(v381) do
                    if ItemAtlas[v].name:lower():find(u285, 1, true) then
                        v417 = v417 + 1;
                    end;
                end;
            end;

            u313 = v417;
            paintTabs();
            local v418 = false;

            for i, v in pairs(u284) do
                local v419 = i == "All" and true or v391[i] == true;

                if v.Visible ~= v419 then
                    v.Visible = v419;
                    v418 = true;
                end;

                local v420 = i == u286;
                local v421;

                if v420 then
                    v421 = InventoryChrome.ButtonColors.Primary;
                else
                    v421 = InventoryChrome.ButtonColors.Secondary;
                end;

                v.ImageColor3 = v421;
                local CaptionShadow = v:FindFirstChild("CaptionShadow");

                if CaptionShadow then
                    CaptionShadow.TextTransparency = v420 and 1 or 0.64;
                end;
            end;

            local v422 = v392 ~= u369;
            u369 = v392;

            if v418 and u311.rows > 0 then
                local width = u311.width;
                local textSize = u311.textSize;
                local v423 = chipsWidth(textSize) + 180;
                local v424 = math.round(textSize * 8.4) + 26;

                if (v423 + math.clamp(v424, 158, 240) + 16 + 4 <= width and 1 or 2) == u311.rows then
                    if v422 and u99 then
                        task.defer(resizeDrawer);
                    end;
                else
                    task.defer(resizeDrawer);
                end;
            elseif v422 and u99 then
                task.defer(resizeDrawer);
            end;

            u293.Text = u312 and "" or "Sort: " .. u3[u287];
            local v425;

            if v392 then
                v425 = v393 == 0 and true or v405;
            else
                v425 = v405;
            end;

            Empty.Visible = v425;
            u296.Visible = not v405;
            u298.Visible = not v405 and v417 > 0;

            if v405 then
                u295.Text = "Untradeable and bound items land here. They stack to 9,999 and never take backpack room.";
            elseif Empty.Visible then
                local v426;

                if u286 == "All" then
                    v426 = v402 and "keepsakes" or "backpack items";
                else
                    v426 = u286:lower();
                end;

                u295.Text = (u285 == "" and "Nothing here." or string.format("No %s match \"%s\".", v426, TextBox.Text)) .. (v417 <= 0 and "" or string.format("\n%d in %s.", v417, v404));
                u299.Text = "Show " .. v404;
                u298.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                local CaptionShadow = u298:FindFirstChild("CaptionShadow");

                if CaptionShadow then
                    CaptionShadow.TextTransparency = 1;
                end;
            end;
        end;

        local function layoutTools(p427: number, p428: number, p429: number, p430: number, p431: boolean) -- Line: 1835
            -- upvalues: u311 (copy), u312 (ref), TextBox (copy), TextButton (copy), u291 (copy), u293 (copy), u3 (ref), u287 (ref), u294 (copy), u284 (copy), u283 (copy), u292 (copy), chipsWidth (copy), ScrollingFrame (copy), u295 (copy), u297 (copy), u296 (copy), u299 (copy), u298 (copy)
            u311.width = p427;
            u311.textSize = p430;
            u311.rows = p429;
            u312 = p431;
            local v432;

            if p431 then
                v432 = p428;
            else
                local v433 = math.round(p430 * 8.4) + 26;
                v432 = math.clamp(v433, 158, 240);
            end;

            local math_max_ret = math.max(14, p428 - 18);
            TextBox.TextSize = math.min(p430, math_max_ret);
            TextButton.TextSize = math.round(p430 * 1.6);
            TextButton.Size = UDim2.fromOffset(p428, p428);
            TextButton.Position = UDim2.new(1, -2, 0.5, -1);
            u291.Position = UDim2.new(0, 14, 0.5, -1);
            TextBox.Position = UDim2.fromOffset(38, 9);
            TextBox.Size = UDim2.new(1, -(p428 + 38), 1, -20);
            u293.TextSize = p430;
            u293.Text = p431 and "" or "Sort: " .. u3[u287];
            local v434;

            if p431 then
                v434 = UDim2.new(0.5, -9, 0.5, -1);
            else
                v434 = UDim2.new(0, 12, 0.5, -1);
            end;

            u294.Position = v434;
            u293.Position = UDim2.fromOffset(p431 and -1 or 13, -2);

            for _, v in pairs(u284) do
                v.Size = UDim2.fromOffset(0, p428);
                local Caption3 = v:FindFirstChild("Caption");

                if Caption3 then
                    Caption3.TextSize = p430;
                end;
            end;

            u283.Position = UDim2.fromOffset(-4, -2);
            u292.Position = UDim2.fromOffset(p427 - v432, 0);

            if p429 == 1 then
                local v435 = chipsWidth(p430) + 4;
                local math_clamp_ret = math.clamp(p427 - v432 - v435 - 16 - 4, 180, 320);
                u283.Size = UDim2.fromOffset(math_clamp_ret + 10, p428 + 4);
                ScrollingFrame.Position = UDim2.fromOffset(math_clamp_ret + 8 + 4, 0);
                ScrollingFrame.Size = UDim2.fromOffset(math.max(0, p427 - v432 - math_clamp_ret - 16 - 4), p428);
            else
                u283.Size = UDim2.fromOffset(p427 - v432 - 8 + 10, p428 + 4);
                ScrollingFrame.Position = UDim2.fromOffset(0, p428 + 6);
                ScrollingFrame.Size = UDim2.fromOffset(p427, p428);
            end;

            u292.Size = UDim2.fromOffset(v432, p428);
            u295.TextSize = p430;
            u297.TextSize = p430;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_round_ret = math.round(p430 * 9);
            u296.Size = UDim2_fromOffset(math.max(150, math_round_ret), p428);
            u299.TextSize = p430;
            local UDim2_fromOffset2 = UDim2.fromOffset;
            local math_round_ret2 = math.round(p430 * 10);
            u298.Size = UDim2_fromOffset2(math.max(170, math_round_ret2), p428);
        end;

        local v436 = Grid:FindFirstChildOfClass("UIGridLayout");

        if v436 then
            v436:GetPropertyChangedSignal("FillDirectionMaxCells"):Connect(function() -- Line: 1882
                -- upvalues: u211 (ref)
                u211();
            end);
        end;

        TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1887
            -- upvalues: TextBox (copy), TextButton (copy), u285 (ref), u68 (ref), u65 (copy), Grid (copy), u211 (ref)
            local v437 = TextBox.Text:lower():match("^%s*(.-)%s*$") or "";
            TextButton.Visible = TextBox.Text ~= "";

            if v437 == u285 then
                return;
            end;

            u285 = v437;
            u68 = u68 + 1;
            u65.Visible = false;
            Grid.CanvasPosition = Vector2.zero;
            u211();
        end);
        TextBox.FocusLost:Connect(function(p438) -- Line: 1897
            -- upvalues: u285 (ref), Grid (copy), remember (copy), activateItem (copy), u210 (ref), u256 (ref)
            if not p438 or u285 == "" then
                return;
            end;

            local v439 = nil;

            for _, child in ipairs(Grid:GetChildren()) do
                if child:IsA("TextButton") and (child.Visible and (child.Name:match("^Item_") and (not v439 or child.LayoutOrder < v439.LayoutOrder))) then
                    v439 = child;
                end;
            end;

            local v440;

            if v439 then
                v440 = tonumber(v439.Name:match("^Item_(%d+)$"));
            else
                v440 = nil;
            end;

            if not v440 then
                return;
            end;

            remember(v440);
            activateItem(v440);
            u210();
            u256();
        end);
        Frame:GetPropertyChangedSignal("Size"):Connect(function() -- Line: 1914
            -- upvalues: Frame (copy), TextBox (copy)
            if Frame.Size.Y.Offset <= 0 and TextBox:IsFocused() then
                TextBox:ReleaseFocus();
            end;
        end);
        TextButton.Activated:Connect(function() -- Line: 1917, Name: clearSearch
            -- upvalues: TextBox (copy)
            TextBox.Text = "";
        end);
        u296.Activated:Connect(function() -- Line: 1921
            -- upvalues: TextBox (copy), u286 (ref), u211 (ref)
            TextBox.Text = "";
            u286 = "All";
            u211();
        end);

        for i, v in pairs(u284) do
            v.Activated:Connect(function() -- Line: 1927
                -- upvalues: u286 (ref), i (copy), GameAudio (ref), u68 (ref), u65 (copy), Grid (copy), u211 (ref)
                if u286 == i then
                    return;
                end;

                GameAudio.Play("InventorySelect");
                u286 = i;
                u68 = u68 + 1;
                u65.Visible = false;
                Grid.CanvasPosition = Vector2.zero;
                u211();
            end);
        end;

        local function switchPocket(p441: string) -- Line: 1936
            -- upvalues: u310 (ref), GameAudio (ref), u309 (ref), u68 (ref), u65 (copy), Grid (copy), u211 (ref)
            if u310 == p441 then
                return;
            end;

            GameAudio.Play("InventorySelect");
            u310 = p441;

            if p441 == "Keepsakes" then
                u309 = false;
            end;

            u68 = u68 + 1;
            u65.Visible = false;
            Grid.CanvasPosition = Vector2.zero;
            u211();
        end;

        for i, v in pairs(u324) do
            v.button.Activated:Connect(function() -- Line: 1946
                -- upvalues: i (copy), u310 (ref), GameAudio (ref), u309 (ref), u68 (ref), u65 (copy), Grid (copy), u211 (ref), InventoryConfig (ref), u53 (copy), u62 (ref), u58 (copy)
                local v442 = i;

                if u310 ~= v442 then
                    GameAudio.Play("InventorySelect");
                    u310 = v442;

                    if v442 == "Keepsakes" then
                        u309 = false;
                    end;

                    u68 = u68 + 1;
                    u65.Visible = false;
                    Grid.CanvasPosition = Vector2.zero;
                    u211();
                end;

                local v443, v444;

                if i == "Keepsakes" then
                    v443 = InventoryConfig.KeepsakeUsed(u53);
                    v444 = InventoryConfig.KeepsakeSlots(u53);
                else
                    v443 = InventoryConfig.Used(u53);
                    v444 = InventoryConfig.Slots(u53);
                end;

                if i == "Keepsakes" and v444 < v443 then
                    local string_format_ret = string.format("%d keepsake%s using backpack slots. Tap +10 for more room.", v443 - v444, v443 - v444 == 1 and " is" or "s are");
                    u62 = u62 + 1;
                    local u445 = u62;
                    u58.Notice.Visible = string_format_ret ~= nil;

                    if not string_format_ret then
                        return;
                    end;

                    u58.NoticeText.Text = string_format_ret;
                    task.delay(2, function() -- Line: 322
                        -- upvalues: u62 (ref), u445 (copy), u58 (ref)
                        if u62 == u445 then
                            u58.Notice.Visible = false;
                        end;
                    end);
                end;
            end);
            v.button.MouseEnter:Connect(function() -- Line: 1954
                -- upvalues: UserInputService (ref), i (copy), InventoryConfig (ref), u53 (copy), showText (copy), v (copy)
                if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
                    return;
                end;

                local v446, v447;

                if i == "Keepsakes" then
                    v446 = InventoryConfig.KeepsakeUsed(u53);
                    v447 = InventoryConfig.KeepsakeSlots(u53);
                else
                    v446 = InventoryConfig.Used(u53);
                    v447 = InventoryConfig.Slots(u53);
                end;

                showText(v.button, i, i ~= "Keepsakes" and "Your everyday items" or (v447 >= v446 and "Untradeable and bound items" or string.format("%d using backpack slots", v446 - v447)), false);
            end);
            v.button.MouseLeave:Connect(function() -- Line: 1962
                -- upvalues: UserInputService (ref), u68 (ref), u65 (copy)
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                    u68 = u68 + 1;
                    u65.Visible = false;
                end;
            end);
        end;

        u298.Activated:Connect(function() -- Line: 1966
            -- upvalues: u310 (ref), GameAudio (ref), u309 (ref), u68 (ref), u65 (copy), Grid (copy), u211 (ref)
            local v448 = u310 == "Keepsakes" and "Backpack" or "Keepsakes";

            if u310 == v448 then
                return;
            end;

            GameAudio.Play("InventorySelect");
            u310 = v448;

            if v448 == "Keepsakes" then
                u309 = false;
            end;

            u68 = u68 + 1;
            u65.Visible = false;
            Grid.CanvasPosition = Vector2.zero;
            u211();
        end);
        u292.Activated:Connect(function() -- Line: 1970
            -- upvalues: GameAudio (ref), u287 (ref), u3 (ref), u68 (ref), u65 (copy), u211 (ref), u312 (ref), u62 (ref), u58 (copy)
            GameAudio.Play("InventorySelect");
            u287 = u287 % #u3 + 1;
            u68 = u68 + 1;
            u65.Visible = false;
            u211();

            if u312 then
                local v449 = "Sort: " .. u3[u287];
                u62 = u62 + 1;
                local u450 = u62;
                u58.Notice.Visible = v449 ~= nil;

                if not v449 then
                    return;
                end;

                u58.NoticeText.Text = v449;
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u450 (copy), u58 (ref)
                    if u62 == u450 then
                        u58.Notice.Visible = false;
                    end;
                end);
            end;
        end);
        local u451 = false;

        local function queueView() -- Line: 1980
            -- upvalues: u451 (ref), u54 (copy), u211 (ref)
            if u451 then
                return;
            end;

            u451 = true;
            task.defer(function() -- Line: 1983
                -- upvalues: u451 (ref), u54 (ref), u211 (ref)
                u451 = false;

                if u54.Parent then
                    u211();
                end;
            end);
        end;

        Buttons.Info.Activated:Connect(function() -- Line: 1989
            -- upvalues: u57 (copy), u93 (ref)
            u57("Info", u93);
        end);
        Buttons.Store.Activated:Connect(function() -- Line: 1992
            -- upvalues: settle (copy), u57 (copy), u93 (ref)
            settle(0);
            u57("Store", u93);
        end);
        Buttons.Drop.Activated:Connect(function() -- Line: 1996
            -- upvalues: ItemAtlas (ref), u93 (ref), InventoryConfig (ref), u53 (copy), u62 (ref), u58 (copy), script_Parent (ref), u193 (ref), u57 (copy)
            if ItemAtlas[u93].kind <= 1 or InventoryConfig.Count(u53, u93) < 1 then
                u62 = u62 + 1;
                local u452 = u62;
                u58.Notice.Visible = true;
                u58.NoticeText.Text = "Pick an item to drop first";
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u452 (copy), u58 (ref)
                    if u62 == u452 then
                        u58.Notice.Visible = false;
                    end;
                end);

                return;
            end;

            if require(script_Parent.Untradeable).Is(u93, ItemAtlas[u93].itemCategory) then
                u62 = u62 + 1;
                local u453 = u62;
                u58.Notice.Visible = true;
                u58.NoticeText.Text = "You can\'t drop that.";
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u453 (copy), u58 (ref)
                    if u62 == u453 then
                        u58.Notice.Visible = false;
                    end;
                end);

                return;
            end;

            if not require(script_Parent.TradeOnly).Is(u93) then
                if not u193[u93] then
                    u57("Drop", u93);

                    return;
                end;

                u62 = u62 + 1;
                local u454 = u62;
                u58.Notice.Visible = true;
                u58.NoticeText.Text = "That\'s a favorite! Unfav it first";
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u454 (copy), u58 (ref)
                    if u62 == u454 then
                        u58.Notice.Visible = false;
                    end;
                end);

                return;
            end;

            local REFUSAL = require(script_Parent.TradeOnly).REFUSAL;
            u62 = u62 + 1;
            local u455 = u62;
            u58.Notice.Visible = REFUSAL ~= nil;

            if not REFUSAL then
                return;
            end;

            u58.NoticeText.Text = REFUSAL;
            task.delay(2, function() -- Line: 322
                -- upvalues: u62 (ref), u455 (copy), u58 (ref)
                if u62 == u455 then
                    u58.Notice.Visible = false;
                end;
            end);
        end);
        Buttons.Star.Activated:Connect(function() -- Line: 2018
            -- upvalues: ItemAtlas (ref), u93 (ref), InventoryConfig (ref), u53 (copy), u62 (ref), u58 (copy), GameAudio (ref), u193 (ref), u57 (copy)
            local v456 = ItemAtlas[u93];

            if not (v456 and (v456.kind > 1 and (u93 ~= InventoryConfig.GROWPEDIA and InventoryConfig.Count(u53, u93) >= 1))) then
                u62 = u62 + 1;
                local u457 = u62;
                u58.Notice.Visible = true;
                u58.NoticeText.Text = "Pick an item to favorite first";
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u457 (copy), u58 (ref)
                    if u62 == u457 then
                        u58.Notice.Visible = false;
                    end;
                end);

                return;
            end;

            GameAudio.Play("InventorySelect");
            local v458;

            if u193[u93] then
                v458 = v456.name .. " removed from favorites";
            else
                v458 = v456.name .. " favorited: it leads its pocket and won\'t drop or trash";
            end;

            u62 = u62 + 1;
            local u459 = u62;
            u58.Notice.Visible = v458 ~= nil;

            if v458 then
                u58.NoticeText.Text = v458;
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u459 (copy), u58 (ref)
                    if u62 == u459 then
                        u58.Notice.Visible = false;
                    end;
                end);
            end;

            u57("Favorite", u93);
        end);
        Buttons.Trash.Activated:Connect(function() -- Line: 2030
            -- upvalues: ItemAtlas (ref), u93 (ref), FishPrices (ref), InventoryConfig (ref), u53 (copy), u62 (ref), u58 (copy), u193 (ref), u57 (copy)
            local v460 = ItemAtlas[u93];
            local v461 = FishPrices.PerLb(u93) ~= nil;

            if v460.kind > 1 and InventoryConfig.Count(u53, u93) >= 1 then
                if v461 or not u193[u93] then
                    u57(v461 and "Sell" or "Trash", u93);

                    return;
                end;

                u62 = u62 + 1;
                local u462 = u62;
                u58.Notice.Visible = true;
                u58.NoticeText.Text = "That\'s a favorite! Unfav it first";
                task.delay(2, function() -- Line: 322
                    -- upvalues: u62 (ref), u462 (copy), u58 (ref)
                    if u62 == u462 then
                        u58.Notice.Visible = false;
                    end;
                end);

                return;
            end;

            local v463 = v461 and "Pick a fish to sell first" or "Pick an item to trash first";
            u62 = u62 + 1;
            local u464 = u62;
            u58.Notice.Visible = v463 ~= nil;

            if not v463 then
                return;
            end;

            u58.NoticeText.Text = v463;
            task.delay(2, function() -- Line: 322
                -- upvalues: u62 (ref), u464 (copy), u58 (ref)
                if u62 == u464 then
                    u58.Notice.Visible = false;
                end;
            end);
        end);

        local function noteBoundChange(p465: number) -- Line: 2045
            -- upvalues: InventoryConfig (ref), u53 (copy), u308 (copy), u310 (ref), u309 (ref), paintTabs (copy), u96 (ref), ItemAtlas (ref), u62 (ref), u58 (copy)
            local v466 = InventoryConfig.Bound(u53, p465);
            local v467 = u308[p465] or 0;
            u308[p465] = v466;

            if v467 < v466 and (u53:GetAttribute("InventoryReady") == true and u310 ~= "Keepsakes") then
                if InventoryConfig.IsKeepsake(u53, p465) then
                    u309 = true;
                    paintTabs();

                    if u96 > 0 and ItemAtlas[p465] then
                        local v468 = "Bound " .. ItemAtlas[p465].name .. " is in your Keepsakes tab.";
                        u62 = u62 + 1;
                        local u469 = u62;
                        u58.Notice.Visible = v468 ~= nil;

                        if not v468 then
                            return;
                        end;

                        u58.NoticeText.Text = v468;
                        task.delay(2, function() -- Line: 322
                            -- upvalues: u62 (ref), u469 (copy), u58 (ref)
                            if u62 == u469 then
                                u58.Notice.Visible = false;
                            end;
                        end);
                    end;
                elseif u96 > 0 and ItemAtlas[p465] then
                    local v470 = "Bound " .. ItemAtlas[p465].name .. " stacked in your Backpack.";
                    u62 = u62 + 1;
                    local u471 = u62;
                    u58.Notice.Visible = v470 ~= nil;

                    if not v470 then
                        return;
                    end;

                    u58.NoticeText.Text = v470;
                    task.delay(2, function() -- Line: 322
                        -- upvalues: u62 (ref), u471 (copy), u58 (ref)
                        if u62 == u471 then
                            u58.Notice.Visible = false;
                        end;
                    end);
                end;
            end;
        end;

        local Attribute = u53:GetAttribute("MagplantRemoteCount");
        local u472 = typeof(Attribute) ~= "number" and true or Attribute <= 0;
        local u480 = u53.AttributeChanged:Connect(function(p473) -- Line: 2064
            -- upvalues: FisherLevels (ref), Grid (copy), Strip (copy), paintDurability (ref), u205 (ref), restoreHotbar (copy), u210 (ref), u53 (copy), u472 (ref), InventoryConfig (ref), updateGridSlot (copy), u256 (ref), Transmute (copy), u194 (ref), Favorites (copy), u193 (ref), syncTrashCaption (copy), u93 (ref), u197 (ref), noteBoundChange (copy), u92 (ref), u55 (copy), u282 (ref), u54 (copy), setCount (copy), u3 (ref), u287 (ref), u451 (ref), u211 (ref)
            if p473 == FisherLevels.WEAR_ATTRIBUTE then
                for _, v in ipairs({ Grid, Strip }) do
                    for _, child in ipairs(v:GetChildren()) do
                        local v474 = tonumber(child.Name:match("^Item_(%d+)$"));

                        if v474 and FisherLevels.Durability(v474) then
                            paintDurability(child, v474);
                        end;
                    end;
                end;

                return;
            end;

            if p473 == "Hotbar" then
                if not u205 then
                    restoreHotbar();
                    u210();
                end;

                return;
            end;

            if p473 == "MagplantRemoteCount" then
                local Attribute2 = u53:GetAttribute("MagplantRemoteCount");
                local v475 = typeof(Attribute2) ~= "number" and true or Attribute2 <= 0;

                if v475 == u472 then
                    if not v475 then
                        for _, v in ipairs({ Grid, Strip }) do
                            local v476 = v:FindFirstChild("Item_" .. 5640);

                            if v476 then
                                v476 = v476:FindFirstChild("RemoteCount");
                            end;

                            if v476 and v476:IsA("TextLabel") then
                                v476.Text = tostring(Attribute2);
                            end;
                        end;
                    end;

                    return;
                end;

                u472 = v475;
            end;

            if p473 == "MagplantRemoteItem" or p473 == "MagplantRemoteCount" then
                if InventoryConfig.Count(u53, 5640) > 0 then
                    updateGridSlot(5640);

                    if Strip:FindFirstChild("Item_" .. 5640) then
                        u210();
                    end;
                end;

                return;
            end;

            if p473 == "BackpackSlots" or p473 == "KeepsakeSlots" then
                u256();

                return;
            end;

            if p473 == Transmute.ATTRIBUTE then
                u194 = Transmute.Parse(u53:GetAttribute(Transmute.ATTRIBUTE));
                u256();

                return;
            end;

            if p473 == Favorites.ATTRIBUTE then
                u193 = Favorites.Of(u53);
                syncTrashCaption();
                u256();

                return;
            end;

            local v477 = tonumber(p473:match("^Bound_(%d+)$"));

            if v477 then
                updateGridSlot(v477);
                u210();

                if v477 == u93 then
                    u197();
                end;

                noteBoundChange(v477);

                return;
            end;

            local v478 = tonumber(p473:match("^Inventory_(%d+)$"));

            if not v478 then
                return;
            end;

            if v478 ~= 18 and (v478 ~= 32 and InventoryConfig.Count(u53, v478) == 0) then
                local table_find_ret = table.find(u92, v478, 2);

                if table_find_ret then
                    table.remove(u92, table_find_ret);
                end;

                if u93 == v478 then
                    noteBoundChange(v478);
                    u92[1] = 18;
                    u93 = 18;
                    syncTrashCaption();
                    u197();
                    u55(18);

                    if u282 then
                        return;
                    end;

                    u282 = true;
                    task.defer(function() -- Line: 1253
                        -- upvalues: u282 (ref), u54 (ref), u210 (ref), u256 (ref)
                        u282 = false;

                        if not u54.Parent then
                            return;
                        end;

                        u210();
                        u256();
                    end);

                    return;
                end;
            end;

            local v479 = Grid:FindFirstChild("Item_" .. v478);

            if setCount(Grid, v478, true) and (not v479 or v479:GetAttribute("Keepsake") == true == InventoryConfig.IsKeepsake(u53, v478)) then
                if u3[u287] == "Amount" and not u451 then
                    u451 = true;
                    task.defer(function() -- Line: 1983
                        -- upvalues: u451 (ref), u54 (ref), u211 (ref)
                        u451 = false;

                        if u54.Parent then
                            u211();
                        end;
                    end);
                end;
            else
                updateGridSlot(v478);
            end;

            if not setCount(Strip, v478, false) then
                u210();
            end;

            if v478 == u93 then
                u197();
            end;

            noteBoundChange(v478);
        end);
        local u481 = nil;

        local function watchCharacter(u482: userdata?) -- Line: 2163
            -- upvalues: u481 (ref), u2 (ref), u210 (ref), u212 (ref), u256 (ref)
            if u481 then
                u481:Disconnect();
            end;

            u481 = nil;

            if u482 then
                local u483 = {};

                for _, v in ipairs(u2) do
                    local Attribute2 = u482:GetAttribute(v);

                    if typeof(Attribute2) ~= "number" then
                        Attribute2 = nil;
                    end;

                    u483[v] = Attribute2;
                end;

                u481 = u482.AttributeChanged:Connect(function(p484) -- Line: 2172
                    -- upvalues: u2 (ref), u482 (copy), u483 (copy), u210 (ref), u212 (ref)
                    if table.find(u2, p484) then
                        local Attribute2 = u482:GetAttribute(p484);
                        local v485 = u483[p484];

                        if typeof(Attribute2) ~= "number" then
                            Attribute2 = nil;
                        end;

                        u483[p484] = Attribute2;
                        u210();
                        u212(v485, u483[p484]);
                    end;
                end);
            end;

            u210();
            u256();
        end;

        local u486 = u53.CharacterAdded:Connect(watchCharacter);
        watchCharacter(u53.Character);
        u54.Destroying:Once(function() -- Line: 2188
            -- upvalues: u100 (ref), u103 (ref), u123 (ref), u68 (ref), u62 (ref), u91 (copy), u149 (copy), u132 (copy), u150 (copy), u151 (copy), u152 (copy), u179 (copy), u191 (copy), u480 (copy), u486 (copy), u481 (ref)
            u100 = false;

            if u103 then
                u103:Cancel();
                u103 = nil;
            end;

            if u123 then
                u123:Cancel();
            end;

            u68 = u68 + 1;
            u62 = u62 + 1;
            u91:Disconnect();
            u149:Disconnect();
            u132:Disconnect();
            u150:Disconnect();
            u151:Disconnect();
            u152:Disconnect();
            u179:Disconnect();
            u191:Disconnect();
            u480:Disconnect();
            u486:Disconnect();

            if u481 then
                u481:Disconnect();
            end;
        end);
        u58.SetTools(true, layoutTools, toolRowsFor);

        if v436 then
            v436.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        end;

        restoreHotbar();
        u210();
        u256();
        resizeDrawer();

        return {
            Toggle = function() -- Line: 2213, Name: Toggle
                -- upvalues: u61 (ref), togglePanel (copy)
                if u61 then
                    return false;
                end;

                return togglePanel();
            end,

            Close = function() -- Line: 2217, Name: Close
                -- upvalues: u104 (ref), settle (copy)
                u104 = nil;

                return settle(0);
            end,

            IsOpen = function() -- Line: 2221, Name: IsOpen
                -- upvalues: u61 (ref), u96 (ref), Frame2 (copy), u104 (ref)
                return not u61 and (u96 > 0 and true or (Frame2.Visible or u104 ~= nil));
            end,

            SetHidden = function(p487: boolean) -- Line: 2222, Name: SetHidden
                -- upvalues: u61 (ref), u104 (ref), u96 (ref), settle (copy), u68 (ref), u65 (copy), Frame (copy), syncHeightButton (copy)
                local v488 = p487 == true;

                if v488 == u61 then
                    return;
                end;

                u61 = v488;

                if v488 then
                    u104 = nil;

                    if u96 > 0 then
                        settle(0);
                    end;

                    u68 = u68 + 1;
                    u65.Visible = false;
                end;

                Frame.Visible = not v488;
                syncHeightButton();
            end,

            Covers = function(p489) -- Line: 2237, Name: Covers
                -- upvalues: u61 (ref), u104 (ref), Frame2 (copy), Hotbar (copy), Handle (copy), u116 (copy)
                if u61 then
                    return false;
                end;

                if u104 ~= nil then
                    return true;
                end;

                for _, v in ipairs({
                    Frame2,
                    Hotbar,
                    Handle,
                    u116
                }) do
                    if v.Visible and v:IsDescendantOf(game) then
                        local AbsolutePosition = v.AbsolutePosition;
                        local AbsoluteSize = v.AbsoluteSize;

                        if p489.X >= AbsolutePosition.X and (p489.X <= AbsolutePosition.X + AbsoluteSize.X and (p489.Y >= AbsolutePosition.Y and p489.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                            return true;
                        end;
                    end;
                end;

                return false;
            end,

            SelectHotbar = function(p490: number) -- Line: 2251, Name: SelectHotbar
                -- upvalues: u61 (ref), u114 (ref), u93 (ref), u92 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), u210 (ref), u110 (ref), u111 (ref), u112 (copy), activateItem (copy), u256 (ref)
                if u61 then
                    return;
                end;

                local v491 = u114;

                if v491 then
                    if p490 ~= 1 and p490 ~= 2 then
                        if p490 == 3 then
                            v491.restock();
                        end;

                        return;
                    end;

                    local v492 = p490 == 1 and 18 or 32;

                    if u93 ~= v492 then
                        if v492 == 18 or v492 == 32 then
                            u92[1] = v492;
                        end;

                        u93 = v492;
                        syncTrashCaption();
                        u197();
                        u55(v492);
                    end;

                    u210();

                    return;
                end;

                if u110 then
                    if p490 ~= 1 then
                        if u112[p490 - 1] and u111 then
                            u111(p490 - 1, u112[p490 - 1]);
                        end;

                        return;
                    end;

                    if u93 ~= 18 then
                        u92[1] = 18;
                        u93 = 18;
                        syncTrashCaption();
                        u197();
                        u55(18);
                    end;

                    if u111 then
                        u111(nil, nil);
                    end;

                    u210();

                    return;
                end;

                local v493 = u92[p490];

                if not v493 then
                    return;
                end;

                activateItem(v493);
                u210();
                u256();
            end,

            Select = function(p494: number) -- Line: 2282, Name: Select
                -- upvalues: ItemAtlas (ref), u92 (ref), remember (copy), u93 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), u210 (ref), u256 (ref)
                if not ItemAtlas[p494] then
                    return;
                end;

                if not table.find(u92, p494) then
                    remember(p494);
                end;

                if p494 == 18 or p494 == 32 then
                    u92[1] = p494;
                end;

                u93 = p494;
                syncTrashCaption();
                u197();
                u55(p494);
                u210();
                u256();
            end,

            SetTucked = setTucked,

            IsTucked = function() -- Line: 2290, Name: IsTucked
                -- upvalues: u122 (ref)
                return u122;
            end,

            SetRift = function(p495: table?, p496: function?) -- Line: 2296, Name: SetRift
                -- upvalues: u110 (ref), u111 (ref), u113 (ref), u122 (ref), u104 (ref), u96 (ref), settle (copy), slideShift (copy), u93 (ref), u92 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), Hotbar (copy), u126 (ref), Handle (copy), u114 (ref), syncHeightButton (copy), u68 (ref), u65 (copy), u210 (ref), u256 (ref)
                if p495 == nil and u110 == nil then
                    return;
                end;

                local v497;

                if p495 == nil then
                    v497 = false;
                else
                    v497 = u110 == nil;
                end;

                local v498;

                if p495 == nil then
                    v498 = u110 ~= nil;
                else
                    v498 = false;
                end;

                u110 = p495;
                u111 = p496;

                if v497 then
                    u113 = u122;
                    u104 = nil;

                    if u96 > 0 then
                        settle(0);
                    end;

                    if u122 then
                        u122 = false;
                        slideShift(0);
                    end;

                    if u93 ~= 18 then
                        u92[1] = 18;
                        u93 = 18;
                        syncTrashCaption();
                        u197();
                        u55(18);
                    end;
                elseif v498 and (u113 and not u122) then
                    u122 = true;
                    slideShift(Hotbar.Size.Y.Offset + 2 + u126);
                end;

                Handle.Visible = u110 == nil and u114 == nil;
                syncHeightButton();
                u68 = u68 + 1;
                u65.Visible = false;
                u210();

                if v498 then
                    u256();
                end;
            end,

            SetDiner = function(p499: table?) -- Line: 2322, Name: SetDiner
                -- upvalues: u114 (ref), u115 (ref), u122 (ref), u104 (ref), u96 (ref), settle (copy), slideShift (copy), u93 (ref), u92 (ref), syncTrashCaption (copy), u197 (ref), u55 (copy), Hotbar (copy), u126 (ref), Handle (copy), u110 (ref), syncHeightButton (copy), u68 (ref), u65 (copy), u210 (ref), u256 (ref)
                if p499 == nil and u114 == nil then
                    return;
                end;

                local v500;

                if p499 == nil then
                    v500 = false;
                else
                    v500 = u114 == nil;
                end;

                local v501;

                if p499 == nil then
                    v501 = u114 ~= nil;
                else
                    v501 = false;
                end;

                u114 = p499;

                if v500 then
                    u115 = u122;
                    u104 = nil;

                    if u96 > 0 then
                        settle(0);
                    end;

                    if u122 then
                        u122 = false;
                        slideShift(0);
                    end;

                    if u93 ~= 18 then
                        u92[1] = 18;
                        u93 = 18;
                        syncTrashCaption();
                        u197();
                        u55(18);
                    end;
                elseif v501 then
                    if u93 ~= 18 then
                        u92[1] = 18;
                        u93 = 18;
                        syncTrashCaption();
                        u197();
                        u55(18);
                    end;

                    if u115 and not u122 then
                        u122 = true;
                        slideShift(Hotbar.Size.Y.Offset + 2 + u126);
                    end;
                end;

                Handle.Visible = u110 == nil and u114 == nil;
                syncHeightButton();
                u68 = u68 + 1;
                u65.Visible = false;
                u210();

                if v501 then
                    u256();
                end;
            end,

            SetPreferHalf = function(p502: boolean) -- Line: 2349, Name: SetPreferHalf
                -- upvalues: u98 (ref)
                u98 = p502 == true;
            end,

            SetOpenMode = function(p503: string, p504: boolean?) -- Line: 2352, Name: SetOpenMode
                -- upvalues: u110 (ref), u114 (ref), setOpenMode (copy)
                if u110 ~= nil and true or u114 ~= nil then
                    return;
                end;

                setOpenMode(p503, false, p504);
            end,

            OpenMode = function() -- Line: 2356, Name: OpenMode
                -- upvalues: u97 (ref)
                return u97;
            end,

            HeightModeChanged = BindableEvent.Event,
            TuckChanged = BindableEvent2.Event
        };
    end
};