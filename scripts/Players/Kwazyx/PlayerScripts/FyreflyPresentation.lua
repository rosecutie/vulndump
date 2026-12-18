-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require((Shared:WaitForChild("AssetImages")));
local InventoryChrome = require((Shared:WaitForChild("InventoryChrome")));
local FyreflyCoreConfig = require((Shared:WaitForChild("FyreflyCoreConfig")));
local FyreflyPanel = require((Shared:WaitForChild("FyreflyPanel")));
local GameAudio = require((Shared:WaitForChild("GameAudio")));
local GameConsole = require((Shared:WaitForChild("GameConsole")));
local PetCompanion = require((Shared:WaitForChild("PetCompanion")));
local TileConfig = require((Shared:WaitForChild("TileConfig")));
local TileMath = require((Shared:WaitForChild("TileMath")));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = ReplicatedStorage:WaitForChild("Events"):WaitForChild(FyreflyCoreConfig.REMOTE_NAME);
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local Color3_fromRGB_ret = Color3.fromRGB(54, 224, 174);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 214, 118);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 242, 186);
local Color3_fromRGB_ret4 = Color3.fromRGB(224, 255, 240);
local Color3_fromRGB_ret5 = Color3.fromRGB(247, 253, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(182, 238, 222);
local Color3_fromRGB_ret7 = Color3.fromRGB(6, 18, 24);
local Color3_fromRGB_ret8 = Color3.fromRGB(10, 28, 38);
local Color3_fromRGB_ret9 = Color3.fromRGB(14, 44, 58);
local Color3_fromRGB_ret10 = Color3.fromRGB(18, 66, 56);
local Color3_fromRGB_ret11 = Color3.fromRGB(78, 28, 34);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Primary = InventoryChrome.ButtonColors.Primary;
local v2 = AssetImages.Get("fyrefly_type_iv.png");
local u3 = FyreflyPanel.Get(PlayerGui, LocalPlayer);
local u4 = nil;
task.spawn(function() -- Line: 85
    -- upvalues: u4 (ref), GameConsole (copy)
    u4 = GameConsole.WaitForMount();
end);

local function writeConsole(p5: string) -- Line: 89
    -- upvalues: u4 (ref)
    if u4 then
        u4.Write(p5);
    end;
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "FyreflyTileMarkers";
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.DisplayOrder = 18;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
ScreenGui.Parent = PlayerGui;
local Frame = Instance.new("Frame");
Frame.Name = "PulseLayer";
Frame.BackgroundTransparency = 1;
Frame.Size = UDim2.fromScale(1, 1);
Frame.ZIndex = 6;
Frame.Parent = ScreenGui;
local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "FyreflyMarkBanner";
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui2.DisplayOrder = 19;
ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
ScreenGui2.Parent = PlayerGui;
local u6 = GameConsole.Box("ImageLabel", ScreenGui2, "BannerBox", Color3_fromRGB_ret9, 0.06);
u6.AnchorPoint = Vector2.new(0.5, 0);
u6.ImageColor3 = Color3_fromRGB_ret;
u6.Active = true;
u6.Visible = false;
u6.ZIndex = 10;
local ChatFill = u6:FindFirstChild("ChatFill");

if ChatFill then
    ChatFill.ZIndex = 10;
end;

local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "FyreflyIcon";
ImageLabel.BackgroundTransparency = 1;
ImageLabel.Image = v2;
ImageLabel.ImageRectOffset = Vector2.new(384, 128);
ImageLabel.ImageRectSize = Vector2.new(64, 64);
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.ZIndex = 12;
ImageLabel.Parent = u6;
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Title";
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = InventoryChrome.FONT;
TextLabel.TextColor3 = Color3_fromRGB_ret5;
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel.Text = "FYREFLY MARK MODE (0/6)";
TextLabel.ZIndex = 12;
TextLabel.Parent = u6;
InventoryChrome.Shadow(TextLabel);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Subtitle";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = InventoryChrome.FONT_SEMI;
TextLabel2.TextColor3 = Color3_fromRGB_ret6;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel2.Text = "Tap tiles";
TextLabel2.Visible = false;
TextLabel2.ZIndex = 12;
TextLabel2.Parent = u6;
InventoryChrome.Shadow(TextLabel2);
local u7, v8 = GameConsole.PixelButton(u6, "ClearButton", Disabled);
u7.ZIndex = 12;
v8.ZIndex = 13;
v8.Text = "Clear";
v8.TextSize = 14;
u7.Selectable = true;
local u9, v10 = GameConsole.PixelButton(u6, "DoneButton", Primary);
u9.ZIndex = 12;
v10.ZIndex = 13;
v10.Text = "Done";
v10.TextSize = 14;
u9.Selectable = true;
local u11 = GameConsole.Box("ImageLabel", ScreenGui2, "MarkToast", Color3_fromRGB_ret10, 0.08);
u11.AnchorPoint = Vector2.new(0.5, 0);
u11.ImageColor3 = Color3_fromRGB_ret;
u11.Active = false;
u11.Visible = false;
u11.ZIndex = 14;
local ChatFill2 = u11:FindFirstChild("ChatFill");

if ChatFill2 then
    ChatFill2.ZIndex = 14;
end;

local TextLabel3 = Instance.new("TextLabel");
TextLabel3.Name = "Message";
TextLabel3.BackgroundTransparency = 1;
TextLabel3.Position = UDim2.fromOffset(12, 4);
TextLabel3.Size = UDim2.new(1, -24, 1, -10);
TextLabel3.FontFace = InventoryChrome.FONT_SEMI;
TextLabel3.TextSize = 13;
TextLabel3.TextColor3 = Color3_fromRGB_ret5;
TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
TextLabel3.Text = "";
TextLabel3.ZIndex = 15;
TextLabel3.Parent = u11;
InventoryChrome.Shadow(TextLabel3);
local u12 = nil;
local u13 = {};
local u14 = false;
local u15 = FyreflyCoreConfig.MaxMarks(LocalPlayer:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR));
local u16 = FyreflyCoreConfig.IsSovereign(LocalPlayer:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR));
local u17 = nil;
local u18 = false;
local u19 = 0;
local u20 = 0;
local u21 = 0;
local u22 = nil;
local u23 = false;
local u24 = {};
local u25 = {};

local function makeBar(p26: userdata, p27: string, p28, p29: number, p30: number) -- Line: 222
    local Frame2 = Instance.new("Frame");
    Frame2.Name = p27;
    Frame2.BackgroundColor3 = p28;
    Frame2.BackgroundTransparency = p29;
    Frame2.BorderSizePixel = 0;
    Frame2.Active = false;
    Frame2.ZIndex = p30;
    Frame2.Parent = p26;

    return Frame2;
end;

local function createMarkerWidget(p31: number) -- Line: 234
    -- upvalues: ScreenGui (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), InventoryChrome (copy), Color3_fromRGB_ret5 (copy)
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Marker_" .. tostring(p31);
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Active = false;
    Frame2.Visible = false;
    Frame2.ZIndex = 2;
    Frame2.Parent = ScreenGui;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Tint";
    Frame3.Position = UDim2.fromOffset(2, 2);
    Frame3.Size = UDim2.new(1, -4, 1, -4);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.BackgroundTransparency = 0.88;
    Frame3.BorderSizePixel = 0;
    Frame3.Active = false;
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame2;
    local v32 = {
        Vector2.new(0, 0),
        Vector2.new(0, 0),
        Vector2.new(1, 0),
        Vector2.new(1, 0),
        Vector2.new(0, 1),
        Vector2.new(0, 1),
        Vector2.new(1, 1),
        Vector2.new(1, 1)
    };
    local v33 = {
        UDim2.fromScale(0, 0),
        UDim2.fromScale(0, 0),
        UDim2.fromScale(1, 0),
        UDim2.fromScale(1, 0),
        UDim2.fromScale(0, 1),
        UDim2.fromScale(0, 1),
        UDim2.fromScale(1, 1),
        UDim2.fromScale(1, 1)
    };
    local v34 = {};
    local v35 = {};

    for i = 1, 8 do
        local v36 = "Sh_" .. tostring(i);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = v36;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame4.BackgroundTransparency = 0.32;
        Frame4.BorderSizePixel = 0;
        Frame4.Active = false;
        Frame4.ZIndex = 3;
        Frame4.Parent = Frame2;
        Frame4.AnchorPoint = v32[i];
        Frame4.Position = v33[i] + UDim2.fromOffset(1, 1);
        v34[i] = Frame4;
        local v37 = "Bar_" .. tostring(i);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = v37;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret;
        Frame5.BackgroundTransparency = 0;
        Frame5.BorderSizePixel = 0;
        Frame5.Active = false;
        Frame5.ZIndex = 4;
        Frame5.Parent = Frame2;
        Frame5.AnchorPoint = v32[i];
        Frame5.Position = v33[i];
        v35[i] = Frame5;
        local _ = i;
    end;

    local Frame4 = Instance.new("Frame");
    Frame4.Name = "SlotBadge";
    Frame4.Position = UDim2.fromOffset(3, 3);
    Frame4.Size = UDim2.fromOffset(16, 16);
    Frame4.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame4.BackgroundTransparency = 0.12;
    Frame4.BorderSizePixel = 0;
    Frame4.Active = false;
    Frame4.ZIndex = 5;
    Frame4.Parent = Frame2;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "BTop";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret;
    Frame5.BackgroundTransparency = 0;
    Frame5.BorderSizePixel = 0;
    Frame5.Active = false;
    Frame5.ZIndex = 6;
    Frame5.Parent = Frame4;
    Frame5.Size = UDim2.new(1, 0, 0, 1);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "BBot";
    Frame6.BackgroundColor3 = Color3_fromRGB_ret;
    Frame6.BackgroundTransparency = 0;
    Frame6.BorderSizePixel = 0;
    Frame6.Active = false;
    Frame6.ZIndex = 6;
    Frame6.Parent = Frame4;
    Frame6.AnchorPoint = Vector2.new(0, 1);
    Frame6.Position = UDim2.fromScale(0, 1);
    Frame6.Size = UDim2.new(1, 0, 0, 1);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "BLeft";
    Frame7.BackgroundColor3 = Color3_fromRGB_ret;
    Frame7.BackgroundTransparency = 0;
    Frame7.BorderSizePixel = 0;
    Frame7.Active = false;
    Frame7.ZIndex = 6;
    Frame7.Parent = Frame4;
    Frame7.Size = UDim2.new(0, 1, 1, 0);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "BRight";
    Frame8.BackgroundColor3 = Color3_fromRGB_ret;
    Frame8.BackgroundTransparency = 0;
    Frame8.BorderSizePixel = 0;
    Frame8.Active = false;
    Frame8.ZIndex = 6;
    Frame8.Parent = Frame4;
    Frame8.AnchorPoint = Vector2.new(1, 0);
    Frame8.Position = UDim2.fromScale(1, 0);
    Frame8.Size = UDim2.new(0, 1, 1, 0);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Num";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Size = UDim2.fromScale(1, 1);
    TextLabel4.FontFace = InventoryChrome.FONT;
    TextLabel4.TextColor3 = Color3_fromRGB_ret5;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextSize = 11;
    TextLabel4.Text = tostring(p31);
    TextLabel4.ZIndex = 7;
    TextLabel4.Parent = Frame4;

    return {
        lastArm = -1,
        lastBadge = -1,
        lastAccent = nil,
        slotIndex = p31,
        root = Frame2,
        fill = Frame3,
        bars = v35,
        shadows = v34,
        badge = Frame4,
        badgeBorders = {
            Frame5,
            Frame6,
            Frame7,
            Frame8
        },
        badgeLabel = TextLabel4
    };
end;

local function ensureMarkerWidget(p38: number) -- Line: 335
    -- upvalues: u25 (copy), createMarkerWidget (copy)
    local v39 = u25[p38];

    if v39 then
        return v39;
    end;

    local v40 = createMarkerWidget(p38);
    u25[p38] = v40;

    return v40;
end;

local function hideAllMarkers() -- Line: 345
    -- upvalues: u25 (copy)
    for _, v in ipairs(u25) do
        v.root.Visible = false;
    end;
end;

local function isSpecialWorldName(p41) -- Line: 351
    if typeof(p41) == "string" then
        return (string.sub(p41, 1, 5) == "RIFT_" or (string.sub(p41, 1, 6) == "DINER_" or string.sub(p41, 1, 13) == "FIREFLYDINER_")) and true or string.sub(p41, 1, 8) == "DUNGEON_";
    end;

    return false;
end;

local function inSpecialMode() -- Line: 361
    -- upvalues: PlayerGui (copy), LocalPlayer (copy)
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");
    local Character = LocalPlayer.Character;

    if FireflyTopia_HUD and (FireflyTopia_HUD:GetAttribute("DungeonMode") == true or (FireflyTopia_HUD:GetAttribute("RiftMode") == true or FireflyTopia_HUD:GetAttribute("DinerMode") == true)) then
        return true;
    end;

    if PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PetBattleCamera") == true or LocalPlayer:GetAttribute("PetBattleActive") == true) then
        return true;
    end;

    if not Character then
        return false;
    end;

    if Character:GetAttribute("DungeonGuard") ~= true then
        local Attribute = Character:GetAttribute("WorldName");
        local v42;

        if typeof(Attribute) == "string" then
            v42 = (string.sub(Attribute, 1, 5) == "RIFT_" or (string.sub(Attribute, 1, 6) == "DINER_" or string.sub(Attribute, 1, 13) == "FIREFLYDINER_")) and true or string.sub(Attribute, 1, 8) == "DUNGEON_";
        else
            v42 = false;
        end;

        if not v42 then
            return false;
        end;
    end;

    return true;
end;

local function canShowOverlay() -- Line: 384
    -- upvalues: inSpecialMode (copy), LocalPlayer (copy), u17 (ref)
    if inSpecialMode() then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return false;
    end;

    local Attribute = Character:GetAttribute("WorldName");

    return not (u17 and (typeof(Attribute) == "string" and (Attribute ~= "" and Attribute ~= u17)));
end;

local function isMarkModeActive() -- Line: 399
    -- upvalues: PlayerGui (copy)
    return PlayerGui:GetAttribute("FyreflyMarkMode") == true;
end;

local function layoutBanner() -- Line: 403
    -- upvalues: ScreenGui2 (copy), GuiService (copy), u13 (copy), u6 (copy), ImageLabel (copy), TextLabel (copy), u15 (ref), TextLabel2 (copy), u7 (copy), u9 (copy), Secondary (copy), Disabled (copy), u11 (copy)
    local AbsoluteSize = ScreenGui2.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local v43 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
    local v44 = math.round(v43) + 6;
    local math_max_ret = math.max(8, v44);
    local v45 = #u13;

    if AbsoluteSize.X < 520 then
        local math_clamp_ret = math.clamp(AbsoluteSize.X - 16, 280, 374);
        u6.Size = UDim2.fromOffset(math_clamp_ret, 96);
        u6.Position = UDim2.new(0.5, 0, 0, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(22, 22);
        ImageLabel.Position = UDim2.fromOffset(10, 9);
        TextLabel.Text = string.format("FYREFLY MARK MODE (%d/%d)", v45, u15);
        TextLabel.TextSize = 13;
        TextLabel.Position = UDim2.fromOffset(36, 9);
        TextLabel.Size = UDim2.new(1, -110, 0, 22);
        TextLabel2.Visible = true;
        TextLabel2.Text = "Tap tiles";
        TextLabel2.TextSize = 12;
        TextLabel2.Position = UDim2.new(1, -74, 0, 9);
        TextLabel2.Size = UDim2.fromOffset(62, 22);
        local v46 = math_clamp_ret - 26;
        local math_floor_ret = math.floor((v46 - 8) / 2);
        u7.Size = UDim2.fromOffset(math_floor_ret, 44);
        u7.Position = UDim2.fromOffset(10, 38);
        u9.Size = UDim2.fromOffset(v46 - 8 - math_floor_ret, 44);
        u9.Position = UDim2.fromOffset(math_floor_ret + 10 + 8, 38);
    else
        local v47 = AbsoluteSize.X < 840;
        local math_clamp_ret = math.clamp(AbsoluteSize.X - 24, 448, v47 and 496 or 544);
        u6.Size = UDim2.fromOffset(math_clamp_ret, 62);
        u6.Position = UDim2.new(0.5, 0, 0, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(26, 26);
        ImageLabel.Position = UDim2.fromOffset(12, 16);
        TextLabel2.Visible = false;
        TextLabel.Text = string.format("FYREFLY MARK MODE (%d/%d) · Tap tiles to mark", v45, u15);
        TextLabel.TextSize = v47 and 13 or 14;
        TextLabel.Position = UDim2.fromOffset(44, 10);
        TextLabel.Size = UDim2.new(1, -210, 0, 38);
        u7.Size = UDim2.fromOffset(68, 44);
        u7.Position = UDim2.new(1, -158, 0, 8);
        u9.Size = UDim2.fromOffset(72, 44);
        u9.Position = UDim2.new(1, -84, 0, 8);
    end;

    local v48;

    if v45 > 0 then
        v48 = Secondary;
    else
        v48 = Disabled;
    end;

    u7.ImageColor3 = v48;
    local math_clamp_ret = math.clamp(AbsoluteSize.X - 32, 240, 380);
    u11.Size = UDim2.fromOffset(math_clamp_ret, 34);
    u11.Position = UDim2.new(0.5, 0, 0, math_max_ret + u6.Size.Y.Offset + 4);
end;

local function showMarkToast(p49: string, p50: boolean) -- Line: 475
    -- upvalues: PlayerGui (copy), u6 (copy), u21 (ref), TextLabel3 (copy), u11 (copy), Color3_fromRGB_ret (copy), ChatFill2 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), layoutBanner (copy)
    if PlayerGui:GetAttribute("FyreflyMarkMode") ~= true or not u6.Visible then
        return;
    end;

    u21 = u21 + 1;
    local u51 = u21;
    TextLabel3.Text = p49;
    local v52;

    if p50 then
        v52 = Color3_fromRGB_ret;
    else
        v52 = Color3.fromRGB(255, 118, 118);
    end;

    u11.ImageColor3 = v52;

    if ChatFill2 then
        local v53;

        if p50 then
            v53 = Color3_fromRGB_ret10;
        else
            v53 = Color3_fromRGB_ret11;
        end;

        ChatFill2.BackgroundColor3 = v53;
    end;

    u11.Visible = true;
    layoutBanner();
    task.delay(2.6, function() -- Line: 488
        -- upvalues: u21 (ref), u51 (copy), u11 (ref)
        if u21 == u51 then
            u11.Visible = false;
        end;
    end);
end;

local function destroyPulse(p54: table) -- Line: 495
    if p54.root.Parent then
        p54.root:Destroy();
    end;

    if p54.beamOuter and p54.beamOuter.Parent then
        p54.beamOuter:Destroy();
    end;

    if p54.beamInner and p54.beamInner.Parent then
        p54.beamInner:Destroy();
    end;
end;

local function clearAllPulses() -- Line: 507
    -- upvalues: u24 (copy), destroyPulse (copy)
    for _, v in ipairs(u24) do
        destroyPulse(v);
    end;

    table.clear(u24);
end;

local function getTilePixels(p55: userdata, p56: vector, p57: vector) -- Line: 514
    -- upvalues: PlayerGui (copy), TILE_SIZE_X (copy)
    local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");

    if typeof(Attribute) == "number" and Attribute >= 8 then
        return math.clamp(Attribute, 20, 160);
    end;

    local v58 = p55:WorldToViewportPoint(p56 + Vector3.new(TILE_SIZE_X, 0, 0)).X - p57.X;
    local math_abs_ret = math.abs(v58);

    return math.clamp(math_abs_ret, 20, 160);
end;

local function updateMarkerAppearance(p59: table, p60, p61: number, p62: number) -- Line: 523
    local math_round_ret = math.round(p61 * 0.28);
    local math_clamp_ret = math.clamp(math_round_ret, 6, 16);

    if p59.lastArm ~= math_clamp_ret then
        p59.lastArm = math_clamp_ret;

        for i = 1, 8 do
            local v63;

            if i % 2 == 1 then
                v63 = UDim2.fromOffset(math_clamp_ret, 2);
            else
                v63 = UDim2.fromOffset(2, math_clamp_ret);
            end;

            p59.bars[i].Size = v63;
            p59.shadows[i].Size = v63;
            local _ = i;
        end;
    end;

    local math_round_ret2 = math.round(p61 * 0.34);
    local math_clamp_ret2 = math.clamp(math_round_ret2, 13, 20);

    if p59.lastBadge ~= math_clamp_ret2 then
        p59.lastBadge = math_clamp_ret2;
        local v64;

        if p59.slotIndex >= 10 then
            v64 = math.round(math_clamp_ret2 * 1.25);
        else
            v64 = math_clamp_ret2;
        end;

        p59.badge.Size = UDim2.fromOffset(v64, math_clamp_ret2);
        p59.badgeLabel.TextSize = math.clamp(math_clamp_ret2 - 4, 9, 13);
    end;

    if p59.lastAccent ~= p60 then
        p59.lastAccent = p60;
        p59.fill.BackgroundColor3 = p60;
        p59.bars[1].BackgroundColor3 = p60;
        p59.bars[2].BackgroundColor3 = p60;
        p59.bars[3].BackgroundColor3 = p60;
        p59.bars[4].BackgroundColor3 = p60;
        p59.bars[5].BackgroundColor3 = p60;
        p59.bars[6].BackgroundColor3 = p60;
        p59.bars[7].BackgroundColor3 = p60;
        p59.bars[8].BackgroundColor3 = p60;

        for _, v in ipairs(p59.badgeBorders) do
            v.BackgroundColor3 = p60;
        end;
    end;

    p59.fill.BackgroundTransparency = p62;
end;

local u65 = nil;

local function renderStep() -- Line: 559
    -- upvalues: inSpecialMode (copy), LocalPlayer (copy), u17 (ref), u25 (copy), u24 (copy), destroyPulse (copy), u65 (ref), TileMath (copy), u14 (ref), u16 (ref), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), GuiService (copy), u13 (copy), createMarkerWidget (copy), PlayerGui (copy), TILE_SIZE_X (copy), updateMarkerAppearance (copy), Players (copy)
    local v66;

    if inSpecialMode() then
        v66 = false;
    else
        local Character = LocalPlayer.Character;

        if Character then
            local Attribute = Character:GetAttribute("WorldName");
            v66 = not (u17 and (typeof(Attribute) == "string" and (Attribute ~= "" and Attribute ~= u17)));
        else
            v66 = false;
        end;
    end;

    if not v66 then
        for _, v in ipairs(u25) do
            v.root.Visible = false;
        end;

        if #u24 > 0 then
            for _, v in ipairs(u24) do
                destroyPulse(v);
            end;

            table.clear(u24);
        end;

        u65();

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        for _, v in ipairs(u25) do
            v.root.Visible = false;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v67 = TileMath.PlaneZ();
    local v68;

    if u14 then
        if u16 then
            v68 = Color3_fromRGB_ret3;
        else
            v68 = Color3_fromRGB_ret2;
        end;
    else
        v68 = Color3_fromRGB_ret;
    end;

    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v69;

    if u14 and u16 then
        v69 = ReducedMotionEnabled and 0.82 or math.sin(os_clock_ret * 6.5) * 0.06 + 0.78;
    else
        v69 = not u14 and 0.88 or (ReducedMotionEnabled and 0.88 or math.sin(os_clock_ret * 5.2) * 0.04 + 0.85);
    end;

    local v70 = #u13;

    for i = 1, v70 do
        local v71 = u13[i];
        local v72 = u25[i];

        if not v72 then
            v72 = createMarkerWidget(i);
            u25[i] = v72;
        end;

        local v73 = TileMath.GridToWorld(v71.x, v71.y, nil, v67);
        local v74, v75 = workspace_CurrentCamera:WorldToViewportPoint(v73);
        local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");
        local v76;

        if typeof(Attribute) == "number" and Attribute >= 8 then
            v76 = math.clamp(Attribute, 20, 160);
        else
            local v77 = workspace_CurrentCamera:WorldToViewportPoint(v73 + Vector3.new(TILE_SIZE_X, 0, 0)).X - v74.X;
            local math_abs_ret = math.abs(v77);
            v76 = math.clamp(math_abs_ret, 20, 160);
        end;

        if v74.Z > 0 then
            if not v75 then
                if v74.X >= -v76 and (v74.X <= ViewportSize.X + v76 and v74.Y >= -v76) then
                    v75 = v74.Y <= ViewportSize.Y + v76;
                else
                    v75 = false;
                end;
            end;
        else
            v75 = false;
        end;

        local v78;

        if v75 then
            local math_round_ret = math.round(v76);
            v72.root.Visible = true;
            v72.root.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
            v72.root.Position = UDim2.fromOffset(math.round(v74.X), (math.round(v74.Y)));
            updateMarkerAppearance(v72, v68, v76, v69);
            v78 = i;
        else
            v72.root.Visible = false;
            v78 = i;
        end;
    end;

    for i = v70 + 1, #u25 do
        u25[i].root.Visible = false;
        local _ = i;
    end;

    if #u24 > 0 then
        local function casterOriginFor(p79: number?) -- Line: 614
            -- upvalues: Players (ref), LocalPlayer (ref)
            local v80;

            if p79 then
                v80 = Players:GetPlayerByUserId(p79);
            else
                v80 = LocalPlayer;
            end;

            if v80 then
                v80 = v80.Character;
            end;

            local v81;

            if v80 then
                v81 = v80:FindFirstChild("HumanoidRootPart");
            else
                v81 = v80;
            end;

            if not (v81 and v81:IsA("BasePart")) then
                return nil;
            end;

            local v82 = v80 and v80:GetAttribute("TopianFacing") == -1 and -1 or 1;

            return v81.Position + Vector3.new(-v82 * 2.1, 1.7, 0);
        end;

        local v83 = 1;

        while v83 <= #u24 do
            local v84 = u24[v83];
            local v85 = os_clock_ret - v84.bornAt;

            if v85 >= 0.34 then
                destroyPulse(v84);
                table.remove(u24, v83);
            else
                local math_clamp_ret = math.clamp(v85 / 0.34, 0, 1);
                local v86 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
                local v87 = TileMath.GridToWorld(v84.gx, v84.gy, nil, v67);
                local v88 = workspace_CurrentCamera:WorldToViewportPoint(v87);

                if v88.Z > 0 then
                    local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");
                    local v89;

                    if typeof(Attribute) == "number" and Attribute >= 8 then
                        v89 = math.clamp(Attribute, 20, 160);
                    else
                        local v90 = workspace_CurrentCamera:WorldToViewportPoint(v87 + Vector3.new(TILE_SIZE_X, 0, 0)).X - v88.X;
                        local math_abs_ret = math.abs(v90);
                        v89 = math.clamp(math_abs_ret, 20, 160);
                    end;

                    local v91;

                    if v84.sovereign then
                        v91 = v86 * 0.34 + 0.94;
                    else
                        v91 = v86 * 0.26 + 0.96;
                    end;

                    local math_round_ret = math.round(v89 * v91);
                    v84.root.Visible = true;
                    v84.root.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
                    v84.root.Position = UDim2.fromOffset(math.round(v88.X), (math.round(v88.Y)));
                    local v92;

                    if v84.sovereign then
                        v92 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret2, (math.min(1, math_clamp_ret * 1.2)));
                    else
                        v92 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret, (math.min(1, math_clamp_ret * 1.4)));
                    end;

                    local math_clamp_ret2 = math.clamp(math_clamp_ret * math_clamp_ret, 0, 1);

                    for _, v in ipairs(v84.edges) do
                        v.BackgroundColor3 = v92;
                        v.BackgroundTransparency = math_clamp_ret2;
                    end;

                    local math_clamp_ret3 = math.clamp(v85 / 0.22, 0, 1);
                    local v93 = v84.sovereign and 3 or 2;
                    local math_round_ret2 = math.round(v89 * ((v84.sovereign and 0.58 or 0.52) - math_clamp_ret * 0.16));
                    local math_max_ret = math.max(8, math_round_ret2);
                    v84.crossH.Size = UDim2.fromOffset(math_max_ret, v93);
                    v84.crossV.Size = UDim2.fromOffset(v93, math_max_ret);
                    v84.crossH.BackgroundTransparency = math_clamp_ret3;
                    v84.crossV.BackgroundTransparency = math_clamp_ret3;

                    if v84.beamOuter and v84.beamInner then
                        local v94;

                        if v85 < 0.18 and not ReducedMotionEnabled then
                            v94 = casterOriginFor(v84.ownerUserId);
                        else
                            v94 = nil;
                        end;

                        if v94 then
                            local v95 = workspace_CurrentCamera:WorldToViewportPoint(v94);

                            if v95.Z > 0 then
                                local v96 = v88.X - v95.X;
                                local v97 = v88.Y - v95.Y;
                                local math_sqrt_ret = math.sqrt(v96 * v96 + v97 * v97);
                                local math_round_ret3 = math.round((v95.X + v88.X) * 0.5);
                                local math_round_ret4 = math.round((v95.Y + v88.Y) * 0.5);
                                local math_atan2_ret = math.atan2(v97, v96);
                                local math_deg_ret = math.deg(math_atan2_ret);
                                local math_clamp_ret4 = math.clamp(v85 / 0.18, 0, 1);
                                local math_round_ret5 = math.round(math_sqrt_ret);
                                local math_max_ret2 = math.max(2, math_round_ret5);
                                local v98 = v84.sovereign and 6 or 4;
                                local v99 = v84.sovereign and 3 or 2;
                                local v100 = v84.sovereign and 0.12 or 0.2;
                                v84.beamOuter.Visible = true;
                                v84.beamOuter.Position = UDim2.fromOffset(math_round_ret3, math_round_ret4);
                                v84.beamOuter.Size = UDim2.fromOffset(math_max_ret2, v98);
                                v84.beamOuter.Rotation = math_deg_ret;
                                v84.beamOuter.BackgroundTransparency = v100 + (1 - v100) * math_clamp_ret4;
                                v84.beamInner.Visible = true;
                                v84.beamInner.Position = UDim2.fromOffset(math_round_ret3, math_round_ret4);
                                v84.beamInner.Size = UDim2.fromOffset(math_max_ret2, v99);
                                v84.beamInner.Rotation = math_deg_ret;
                                v84.beamInner.BackgroundTransparency = math_clamp_ret4;
                            else
                                v84.beamOuter.Visible = false;
                                v84.beamInner.Visible = false;
                            end;
                        else
                            v84.beamOuter.Visible = false;
                            v84.beamInner.Visible = false;
                        end;
                    end;
                else
                    v84.root.Visible = false;

                    if v84.beamOuter then
                        v84.beamOuter.Visible = false;
                    end;

                    if v84.beamInner then
                        v84.beamInner.Visible = false;
                    end;
                end;

                v83 = v83 + 1;
            end;
        end;
    end;

    if #u13 == 0 and #u24 == 0 then
        u65();
    end;
end;

u65 = function() -- Line: 710
    -- upvalues: u13 (copy), u24 (copy), inSpecialMode (copy), LocalPlayer (copy), u17 (ref), u18 (ref), RunService (copy), renderStep (copy), u25 (copy)
    local v101;

    if #u13 <= 0 and #u24 <= 0 or inSpecialMode() then
        v101 = false;
    else
        local Character = LocalPlayer.Character;

        if Character then
            local Attribute = Character:GetAttribute("WorldName");
            v101 = not (u17 and (typeof(Attribute) == "string" and (Attribute ~= "" and Attribute ~= u17)));
        else
            v101 = false;
        end;
    end;

    if v101 and not u18 then
        u18 = true;
        RunService:BindToRenderStep("FyreflyTileMarkers", Enum.RenderPriority.Camera.Value + 1, renderStep);

        return;
    end;

    if v101 or not u18 then
        if not v101 then
            for _, v in ipairs(u25) do
                v.root.Visible = false;
            end;
        end;

        return;
    end;

    u18 = false;
    RunService:UnbindFromRenderStep("FyreflyTileMarkers");

    for _, v in ipairs(u25) do
        v.root.Visible = false;
    end;
end;

local function spawnPlacementPulse(p102: number, p103: number, p104: number?, p105: boolean?) -- Line: 724
    -- upvalues: inSpecialMode (copy), LocalPlayer (copy), u17 (ref), u24 (copy), destroyPulse (copy), Frame (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), GuiService (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u20 (ref), GameAudio (copy), TileMath (copy), u65 (ref)
    local v106;

    if inSpecialMode() then
        v106 = false;
    else
        local Character = LocalPlayer.Character;

        if Character then
            local Attribute = Character:GetAttribute("WorldName");
            v106 = not (u17 and (typeof(Attribute) == "string" and (Attribute ~= "" and Attribute ~= u17)));
        else
            v106 = false;
        end;
    end;

    if not v106 then
        return;
    end;

    local v107;

    if p105 == true then
        v107 = true;
    else
        v107 = false;
    end;

    while #u24 >= 18 do
        local table_remove_ret = table.remove(u24, 1);

        if table_remove_ret then
            destroyPulse(table_remove_ret);
        end;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "PlacePulse";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Active = false;
    Frame2.Visible = false;
    Frame2.ZIndex = 7;
    Frame2.Parent = Frame;
    local v108 = v107 and 3 or 2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Top";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame3.BackgroundTransparency = 0;
    Frame3.BorderSizePixel = 0;
    Frame3.Active = false;
    Frame3.ZIndex = 7;
    Frame3.Parent = Frame2;
    Frame3.Size = UDim2.new(1, 0, 0, v108);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Bot";
    Frame4.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame4.BackgroundTransparency = 0;
    Frame4.BorderSizePixel = 0;
    Frame4.Active = false;
    Frame4.ZIndex = 7;
    Frame4.Parent = Frame2;
    Frame4.AnchorPoint = Vector2.new(0, 1);
    Frame4.Position = UDim2.fromScale(0, 1);
    Frame4.Size = UDim2.new(1, 0, 0, v108);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Left";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame5.BackgroundTransparency = 0;
    Frame5.BorderSizePixel = 0;
    Frame5.Active = false;
    Frame5.ZIndex = 7;
    Frame5.Parent = Frame2;
    Frame5.Size = UDim2.new(0, v108, 1, 0);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Right";
    Frame6.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame6.BackgroundTransparency = 0;
    Frame6.BorderSizePixel = 0;
    Frame6.Active = false;
    Frame6.ZIndex = 7;
    Frame6.Parent = Frame2;
    Frame6.AnchorPoint = Vector2.new(1, 0);
    Frame6.Position = UDim2.fromScale(1, 0);
    Frame6.Size = UDim2.new(0, v108, 1, 0);
    local v109;

    if v107 then
        v109 = Color3_fromRGB_ret4;
    else
        v109 = Color3_fromRGB_ret5;
    end;

    local v110 = v107 and 3 or 2;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "CrossH";
    Frame7.BackgroundColor3 = v109;
    Frame7.BackgroundTransparency = 0;
    Frame7.BorderSizePixel = 0;
    Frame7.Active = false;
    Frame7.ZIndex = 8;
    Frame7.Parent = Frame2;
    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame7.Position = UDim2.fromScale(0.5, 0.5);
    Frame7.Size = UDim2.fromOffset(14, v110);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "CrossV";
    Frame8.BackgroundColor3 = v109;
    Frame8.BackgroundTransparency = 0;
    Frame8.BorderSizePixel = 0;
    Frame8.Active = false;
    Frame8.ZIndex = 8;
    Frame8.Parent = Frame2;
    Frame8.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame8.Position = UDim2.fromScale(0.5, 0.5);
    Frame8.Size = UDim2.fromOffset(v110, 14);
    local v111, v112;

    if GuiService.ReducedMotionEnabled then
        v111 = nil;
        v112 = nil;
    else
        local v113;

        if v107 then
            v113 = Color3_fromRGB_ret2;
        else
            v113 = Color3_fromRGB_ret;
        end;

        v111 = Instance.new("Frame");
        v111.Name = "ZapBeamOuter";
        v111.BackgroundColor3 = v113;
        v111.BackgroundTransparency = v107 and 0.12 or 0.2;
        v111.BorderSizePixel = 0;
        v111.Active = false;
        v111.ZIndex = 6;
        v111.Parent = Frame;
        v111.AnchorPoint = Vector2.new(0.5, 0.5);
        v111.Visible = false;
        local v114;

        if v107 then
            v114 = Color3_fromRGB_ret4;
        else
            v114 = Color3_fromRGB_ret3;
        end;

        v112 = Instance.new("Frame");
        v112.Name = "ZapBeamInner";
        v112.BackgroundColor3 = v114;
        v112.BackgroundTransparency = 0;
        v112.BorderSizePixel = 0;
        v112.Active = false;
        v112.ZIndex = 7;
        v112.Parent = Frame;
        v112.AnchorPoint = Vector2.new(0.5, 0.5);
        v112.Visible = false;
    end;

    local v115 = {
        gx = p102,
        gy = p103,
        ownerUserId = p104,
        sovereign = v107,
        bornAt = os.clock(),
        root = Frame2,
        edges = {
            Frame3,
            Frame4,
            Frame5,
            Frame6
        },
        crossH = Frame7,
        crossV = Frame8,
        beamOuter = v111,
        beamInner = v112
    };
    table.insert(u24, v115);
    local v116 = p104 == nil and true or p104 == LocalPlayer.UserId;
    local os_clock_ret = os.clock();

    if v116 and os_clock_ret - u20 >= 0.12 then
        u20 = os_clock_ret;
        GameAudio.Play("TilePlace", TileMath.GridToWorld(p102, p103, nil, TileMath.PlaneZ()), 0.44, 1.14);
    end;

    u65();
end;

local function applyState(p117) -- Line: 820
    -- upvalues: u12 (ref), u13 (copy), u14 (ref), FyreflyCoreConfig (copy), LocalPlayer (copy), u15 (ref), u16 (ref), u17 (ref), u6 (copy), layoutBanner (copy), u65 (ref)
    u12 = p117;
    table.clear(u13);
    u14 = false;
    local v118 = FyreflyCoreConfig.TierFor(LocalPlayer:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR));
    u15 = v118.maxMarks;
    u16 = v118.sovereign;
    u17 = nil;

    if typeof(p117) == "table" then
        if typeof(p117.maxMarks) == "number" and p117.maxMarks > 0 then
            local math_floor_ret = math.floor(p117.maxMarks);
            u15 = math.clamp(math_floor_ret, 1, FyreflyCoreConfig.MAX_MARKS_CAP);
        elseif typeof(p117.resonance) == "number" then
            u15 = FyreflyCoreConfig.MaxMarks(p117.resonance);
        end;

        if p117.sovereign ~= nil or typeof(p117.resonance) == "number" then
            local v119;

            if p117.sovereign == true then
                v119 = true;
            elseif typeof(p117.resonance) == "number" then
                v119 = p117.resonance >= FyreflyCoreConfig.OVERDRIVE_RESONANCE;
            else
                v119 = false;
            end;

            u16 = v119;
        end;

        u14 = (p117.autoOn == true or (p117.autoPlace == true or p117.enabled == true)) and true or p117.auto == true;

        if typeof(p117.worldName) == "string" and p117.worldName ~= "" then
            u17 = p117.worldName;
        end;

        local marks = p117.marks;

        if typeof(marks) == "table" then
            for _, v in ipairs(marks) do
                if u15 <= #u13 then
                    break;
                end;

                if typeof(v) == "table" then
                    local v120;

                    if typeof(v.x) == "number" then
                        v120 = v.x;
                    elseif typeof(v.gx) == "number" then
                        v120 = v.gx;
                    else
                        v120 = nil;
                    end;

                    local v121;

                    if typeof(v.y) == "number" then
                        v121 = v.y;
                    elseif typeof(v.gy) == "number" then
                        v121 = v.gy;
                    else
                        v121 = nil;
                    end;

                    if v120 and v121 then
                        local v122 = {
                            x = math.floor(v120),
                            y = math.floor(v121)
                        };
                        table.insert(u13, v122);
                    end;
                end;
            end;
        end;
    end;

    if u6.Visible then
        layoutBanner();
    end;

    u65();
end;

local function exitMarkMode(p123: boolean) -- Line: 870
    -- upvalues: PlayerGui (copy), u6 (copy), u11 (copy), inSpecialMode (copy), u1 (copy)
    if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
        PlayerGui:SetAttribute("FyreflyMarkMode", nil);
    end;

    u6.Visible = false;
    u11.Visible = false;

    if p123 and not inSpecialMode() then
        u1:FireServer("Open");
    end;
end;

local function syncMarkModeUi() -- Line: 881
    -- upvalues: PlayerGui (copy), inSpecialMode (copy), u6 (copy), u11 (copy), u23 (ref), PetCompanion (copy), LocalPlayer (copy), layoutBanner (copy), u65 (ref)
    local v124 = PlayerGui:GetAttribute("FyreflyMarkMode") == true and not inSpecialMode();

    if PlayerGui:GetAttribute("FyreflyMarkMode") == true and inSpecialMode() then
        if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
            PlayerGui:SetAttribute("FyreflyMarkMode", nil);
        end;

        u6.Visible = false;
        u11.Visible = false;

        return;
    end;

    u6.Visible = v124;

    if v124 then
        u23 = PetCompanion.HasMeteoricStrike(LocalPlayer.Character);
        layoutBanner();
    else
        u11.Visible = false;
    end;

    u65();
end;

local function requestSync() -- Line: 897
    -- upvalues: u19 (ref), u1 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u19 < 0.25 then
        return;
    end;

    u19 = os_clock_ret;
    u1:FireServer("Sync");
end;

u7.Activated:Connect(function() -- Line: 907
    -- upvalues: u6 (copy), GameAudio (copy), u1 (copy)
    if not u6.Visible then
        return;
    end;

    GameAudio.Play("Click");
    u1:FireServer("ClearMarks");
end);
u9.Activated:Connect(function() -- Line: 915
    -- upvalues: u6 (copy), GameAudio (copy), PlayerGui (copy), u11 (copy), inSpecialMode (copy), u1 (copy)
    if not u6.Visible then
        return;
    end;

    GameAudio.Play("Click");

    if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
        PlayerGui:SetAttribute("FyreflyMarkMode", nil);
    end;

    u6.Visible = false;
    u11.Visible = false;

    if not inSpecialMode() then
        u1:FireServer("Open");
    end;
end);
UserInputService.InputBegan:Connect(function(p125: userdata, p126: boolean) -- Line: 924
    -- upvalues: PlayerGui (copy), UserInputService (copy), GameAudio (copy), u6 (copy), u11 (copy), inSpecialMode (copy), u1 (copy), GuiService (copy), TileMath (copy)
    if PlayerGui:GetAttribute("FyreflyMarkMode") ~= true or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local KeyCode = p125.KeyCode;

    if KeyCode ~= Enum.KeyCode.Escape and KeyCode ~= Enum.KeyCode.ButtonB then
        if p126 then
            return;
        end;

        if inSpecialMode() or (PlayerGui:GetAttribute("DialogOpen") == true or (PlayerGui:GetAttribute("StoreOpen") == true or PlayerGui:GetAttribute("PhoneChatOpen") == true)) then
            return;
        end;

        if p125.UserInputType == Enum.UserInputType.MouseButton1 or p125.UserInputType == Enum.UserInputType.Touch then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not workspace_CurrentCamera then
                return;
            end;

            local v127;

            if p125.UserInputType == Enum.UserInputType.Touch then
                v127 = Vector2.new(p125.Position.X, p125.Position.Y) + GuiService:GetGuiInset();
            else
                v127 = UserInputService:GetMouseLocation();
            end;

            local v128, v129 = TileMath.ScreenToGrid(workspace_CurrentCamera, v127, TileMath.PlaneZ());

            if v128 ~= nil and (v129 ~= nil and TileMath.IsInsideWorld(v128, v129)) then
                GameAudio.Play("Click", nil, 0.7);
                u1:FireServer("ToggleMark", v128, v129);
            end;
        end;

        return;
    end;

    GameAudio.Play("Click");

    if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
        PlayerGui:SetAttribute("FyreflyMarkMode", nil);
    end;

    u6.Visible = false;
    u11.Visible = false;

    if not inSpecialMode() then
        u1:FireServer("Open");
    end;
end);
u1.OnClientEvent:Connect(function(p130, p131, p132, p133, p134, p135) -- Line: 961
    -- upvalues: PlayerGui (copy), applyState (copy), u3 (copy), u4 (ref), showMarkToast (copy), GameAudio (copy), spawnPlacementPulse (copy)
    if p130 ~= "Open" then
        if p130 == "State" then
            applyState(p131);

            if u3.IsOpen() then
                u3.Update(p131);

                return;
            end;
        elseif p130 == "Notice" then
            local v136 = typeof(p131) ~= "string" and "" or p131;
            local v137 = p132 ~= false;

            if v136 == "" then
                return;
            end;

            if u3.IsOpen() then
                u3.Notice(v136, v137);

                return;
            end;

            if u4 then
                u4.Write(v136);
            end;

            if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
                showMarkToast(v136, v137);
            end;

            if not v137 then
                GameAudio.Play("UiBlocked");

                return;
            end;
        elseif p130 == "Placed" then
            if typeof(p134) ~= "number" then
                p134 = nil;
            end;

            local v138 = p135 == true;

            if typeof(p131) == "number" and typeof(p132) == "number" then
                spawnPlacementPulse(math.floor(p131), math.floor(p132), p134, v138);
            end;
        end;

        return;
    end;

    if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
        PlayerGui:SetAttribute("FyreflyMarkMode", nil);
    end;

    applyState(p131);
    u3.Open(p131);
end);
local u139 = {};

local function checkCompanionActive() -- Line: 1005
    -- upvalues: PetCompanion (copy), LocalPlayer (copy), PlayerGui (copy), u23 (ref), u6 (copy), u11 (copy)
    local v140 = PetCompanion.HasMeteoricStrike(LocalPlayer.Character);

    if PlayerGui:GetAttribute("FyreflyMarkMode") == true and (u23 and not v140) then
        if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
            PlayerGui:SetAttribute("FyreflyMarkMode", nil);
        end;

        u6.Visible = false;
        u11.Visible = false;
    end;

    u23 = v140;
end;

local function onWorldChanged(p141: userdata) -- Line: 1013
    -- upvalues: u22 (ref), PlayerGui (copy), u6 (copy), u11 (copy), u13 (copy), u24 (copy), destroyPulse (copy), u65 (ref), u19 (ref), u1 (copy), syncMarkModeUi (copy)
    local Attribute = p141:GetAttribute("WorldName");

    if typeof(Attribute) ~= "string" or Attribute == "" then
        Attribute = nil;
    end;

    if Attribute == u22 then
        syncMarkModeUi();
    else
        local v142 = u22 ~= nil;
        u22 = Attribute;

        if v142 then
            if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
                PlayerGui:SetAttribute("FyreflyMarkMode", nil);
            end;

            u6.Visible = false;
            u11.Visible = false;
            table.clear(u13);

            for _, v in ipairs(u24) do
                destroyPulse(v);
            end;

            table.clear(u24);
        end;

        u65();

        if Attribute then
            local v143;

            if typeof(Attribute) == "string" then
                v143 = (string.sub(Attribute, 1, 5) == "RIFT_" or (string.sub(Attribute, 1, 6) == "DINER_" or string.sub(Attribute, 1, 13) == "FIREFLYDINER_")) and true or string.sub(Attribute, 1, 8) == "DUNGEON_";
            else
                v143 = false;
            end;

            if not v143 then
                local os_clock_ret = os.clock();

                if os_clock_ret - u19 < 0.25 then
                    return;
                end;

                u19 = os_clock_ret;
                u1:FireServer("Sync");
            end;
        end;
    end;
end;

local function watchCharacter(u144: userdata?) -- Line: 1033
    -- upvalues: u139 (copy), PlayerGui (copy), u6 (copy), u11 (copy), u65 (ref), onWorldChanged (copy), checkCompanionActive (copy), syncMarkModeUi (copy), u23 (ref), PetCompanion (copy), u19 (ref), u1 (copy)
    for _, v in ipairs(u139) do
        v:Disconnect();
    end;

    table.clear(u139);

    if not u144 then
        if PlayerGui:GetAttribute("FyreflyMarkMode") == true then
            PlayerGui:SetAttribute("FyreflyMarkMode", nil);
        end;

        u6.Visible = false;
        u11.Visible = false;
        u65();

        return;
    end;

    local AttributeChangedSignal = u144:GetAttributeChangedSignal("WorldName");
    table.insert(u139, AttributeChangedSignal:Connect(function() -- Line: 1043
        -- upvalues: onWorldChanged (ref), u144 (copy)
        onWorldChanged(u144);
    end));
    local AttributeChangedSignal2 = u144:GetAttributeChangedSignal("HandId");
    table.insert(u139, AttributeChangedSignal2:Connect(checkCompanionActive));
    local AttributeChangedSignal3 = u144:GetAttributeChangedSignal("DungeonGuard");
    table.insert(u139, AttributeChangedSignal3:Connect(syncMarkModeUi));
    u23 = PetCompanion.HasMeteoricStrike(u144);
    onWorldChanged(u144);
    local os_clock_ret = os.clock();

    if os_clock_ret - u19 < 0.25 then
        return;
    end;

    u19 = os_clock_ret;
    u1:FireServer("Sync");
end;

LocalPlayer.CharacterAdded:Connect(watchCharacter);
PlayerGui:GetAttributeChangedSignal("FyreflyMarkMode"):Connect(syncMarkModeUi);

for _, v in ipairs({ PetCompanion.OUT, "PetLeash" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(checkCompanionActive);
end;

LocalPlayer:GetAttributeChangedSignal("PetBattleActive"):Connect(syncMarkModeUi);
LocalPlayer:GetAttributeChangedSignal(FyreflyCoreConfig.RESONANCE_ATTR):Connect(function() -- Line: 1060
    -- upvalues: FyreflyCoreConfig (copy), LocalPlayer (copy), u16 (ref), u15 (ref), u6 (copy), layoutBanner (copy)
    local v145 = FyreflyCoreConfig.TierFor(LocalPlayer:GetAttribute(FyreflyCoreConfig.RESONANCE_ATTR));
    u16 = v145.sovereign;
    u15 = v145.maxMarks;

    if u6.Visible then
        layoutBanner();
    end;
end);

for _, v in ipairs({ "WorldMenuOpen", "PetBattleCamera" }) do
    PlayerGui:GetAttributeChangedSignal(v):Connect(syncMarkModeUi);
end;

local function watchHud(p146: userdata) -- Line: 1072
    -- upvalues: syncMarkModeUi (copy)
    if p146.Name ~= "FireflyTopia_HUD" then
        return;
    end;

    for _, v in ipairs({ "DungeonMode", "RiftMode", "DinerMode" }) do
        p146:GetAttributeChangedSignal(v):Connect(syncMarkModeUi);
    end;

    syncMarkModeUi();
end;

local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

if FireflyTopia_HUD then
    watchHud(FireflyTopia_HUD);
end;

PlayerGui.ChildAdded:Connect(watchHud);
ScreenGui2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1088
    -- upvalues: u6 (copy), layoutBanner (copy)
    if u6.Visible then
        layoutBanner();
    end;
end);
GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- Line: 1093
    -- upvalues: u6 (copy), layoutBanner (copy)
    if u6.Visible then
        layoutBanner();
    end;
end);
watchCharacter(LocalPlayer.Character);
syncMarkModeUi();