-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local InventoryChrome = require(Shared.InventoryChrome);
local DialogMotion = require(Shared.DialogMotion);
local GameAudio = require(Shared.GameAudio);
local GameConsole = require(Shared.GameConsole);
local GloomConfig = require(Shared.GloomConfig);
local GloomPanel = require(Shared.GloomPanel);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Gloom = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Gloom");
local FONT = InventoryChrome.FONT;
local Color3_fromRGB_ret = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret2 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 246, 228);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 180, 190);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 214, 140);
local Color3_fromRGB_ret6 = Color3.fromRGB(120, 230, 170);
local Color3_fromRGB_ret7 = Color3.fromRGB(190, 140, 255);
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;

local function make(p1: string, p2: table, p3: userdata?) -- Line: 46
    local Instance_new_ret = Instance.new(p1);

    for i, v in pairs(p2) do
        Instance_new_ret[i] = v;
    end;

    if p3 then
        Instance_new_ret.Parent = p3;
    end;

    return Instance_new_ret;
end;

local function currentWorld() -- Line: 53
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) == "string" then
        return Character;
    end;

    return nil;
end;

local function planeZ() -- Line: 59
    -- upvalues: LocalPlayer (copy), TileConfig (copy)
    local v4 = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart;

    if v4 then
        return v4.Position.Z;
    end;

    return TileConfig.Z_PLANE;
end;

local ScreenGui = Instance.new("ScreenGui");

for i, v in pairs({
    Name = "GloomToast",
    ResetOnSpawn = false,
    DisplayOrder = 46,
    IgnoreGuiInset = true
}) do
    ScreenGui[i] = v;
end;

if PlayerGui then
    ScreenGui.Parent = PlayerGui;
end;

local v5 = {
    BackgroundTransparency = 0.1,
    TextSize = 16,
    Visible = false,
    Text = "",
    BackgroundColor3 = Color3_fromRGB_ret2,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret3,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 0.82, 0),
    AutomaticSize = Enum.AutomaticSize.XY,
    Size = UDim2.new()
};
local TextLabel = Instance.new("TextLabel");

for i, v in pairs(v5) do
    TextLabel[i] = v;
end;

if ScreenGui then
    TextLabel.Parent = ScreenGui;
end;

local v6 = {
    CornerRadius = UDim.new(0, 6)
};
local UICorner = Instance.new("UICorner");

for i, v in pairs(v6) do
    UICorner[i] = v;
end;

if TextLabel then
    UICorner.Parent = TextLabel;
end;

local v7 = {
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 12),
    PaddingTop = UDim.new(0, 6),
    PaddingBottom = UDim.new(0, 6)
};
local UIPadding = Instance.new("UIPadding");

for i, v in pairs(v7) do
    UIPadding[i] = v;
end;

if TextLabel then
    UIPadding.Parent = TextLabel;
end;

local u8 = 0;

local function showToast(p9: string) -- Line: 76
    -- upvalues: u8 (ref), TextLabel (copy)
    u8 = u8 + 1;
    local u10 = u8;
    TextLabel.Text = p9;
    TextLabel.Visible = true;
    task.delay(3, function() -- Line: 81
        -- upvalues: u8 (ref), u10 (copy), TextLabel (ref)
        if u8 == u10 then
            TextLabel.Visible = false;
        end;
    end);
end;

local l_workspace = workspace;
local Folder = Instance.new("Folder");

for i, v in pairs({
    Name = "GloomPads"
}) do
    Folder[i] = v;
end;

if l_workspace then
    Folder.Parent = l_workspace;
end;

local u11 = {};

local function clearMarkers() -- Line: 93
    -- upvalues: u11 (ref)
    for _, v in ipairs(u11) do
        v:Destroy();
    end;

    u11 = {};
end;

local function placeMarkers(p12: table) -- Line: 98
    -- upvalues: clearMarkers (copy), ItemAtlas (copy), GloomConfig (copy), TileMath (copy), Folder (copy), TileConfig (copy), PlayerGui (copy), ItemIcon (copy), u11 (ref)
    clearMarkers();
    local v13 = ItemAtlas[GloomConfig.GHOST_JAR];

    for _, v in ipairs(p12) do
        local v14 = {
            Name = "GloomPad",
            Anchored = true,
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            CastShadow = false,
            Size = Vector3.new(1, 1, 0.1),
            Position = TileMath.GridToWorld(v.x, v.y)
        };
        local v15 = Folder;
        local Part = Instance.new("Part");

        for i, v2 in pairs(v14) do
            Part[i] = v2;
        end;

        if v15 then
            Part.Parent = v15;
        end;

        local v16 = {
            Name = "PadMarker",
            AlwaysOnTop = false,
            LightInfluence = 0,
            StudsOffsetWorldSpace = Vector3.new(0, 0, 0.3),
            ResetOnSpawn = false,
            Size = UDim2.fromScale(TileConfig.TILE_SIZE_X * 0.8, TileConfig.TILE_SIZE_Y * 0.8),
            Adornee = Part
        };
        local v17 = PlayerGui;
        local BillboardGui = Instance.new("BillboardGui");

        for i, v2 in pairs(v16) do
            BillboardGui[i] = v2;
        end;

        if v17 then
            BillboardGui.Parent = v17;
        end;

        if v13 then
            local v18 = {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1)
            };
            local Frame = Instance.new("Frame");

            for i, v2 in pairs(v18) do
                Frame[i] = v2;
            end;

            if BillboardGui then
                Frame.Parent = BillboardGui;
            end;

            ItemIcon.Draw(Frame, v13, UDim2.fromScale(1, 1), true);

            for _, descendant in ipairs(Frame:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    descendant.ImageTransparency = 0.6;
                end;
            end;
        end;

        table.insert(u11, Part);
        table.insert(u11, BillboardGui);
    end;
end;

local v19 = {
    Name = "GloomAtticHud",
    ResetOnSpawn = false,
    DisplayOrder = 4,
    IgnoreGuiInset = true,
    Enabled = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
};
local ScreenGui2 = Instance.new("ScreenGui");

for i, v in pairs(v19) do
    ScreenGui2[i] = v;
end;

if PlayerGui then
    ScreenGui2.Parent = PlayerGui;
end;

local v20 = {
    Name = "Dark",
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ZIndex = 0,
    BackgroundColor3 = Color3.new(0, 0, 0),
    Size = UDim2.fromScale(1, 1)
};
local Frame = Instance.new("Frame");

for i, v in pairs(v20) do
    Frame[i] = v;
end;

if ScreenGui2 then
    Frame.Parent = ScreenGui2;
end;

local u21 = GameConsole.Box("ImageLabel", ScreenGui2, "Top", Color3_fromRGB_ret, 0.3);
u21.AnchorPoint = Vector2.new(0.5, 0);
u21.ZIndex = 2;
local v22 = {
    Name = "Well",
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ZIndex = 3,
    BackgroundColor3 = Color3_fromRGB_ret2,
    Position = UDim2.fromOffset(12, 12),
    Size = UDim2.new(1, -24, 1, -24)
};
local Frame2 = Instance.new("Frame");

for i, v in pairs(v22) do
    Frame2[i] = v;
end;

if u21 then
    Frame2.Parent = u21;
end;

local v23 = {
    CornerRadius = UDim.new(0, 6)
};
local UICorner2 = Instance.new("UICorner");

for i, v in pairs(v23) do
    UICorner2[i] = v;
end;

if Frame2 then
    UICorner2.Parent = Frame2;
end;

local function hudLabel(p24: string, p25: number, p26, p27: number, p28: any) -- Line: 134
    -- upvalues: FONT (copy), Frame2 (copy)
    local v29 = {
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 4,
        Name = p24,
        FontFace = FONT,
        TextSize = p25,
        TextColor3 = p26,
        TextXAlignment = p28 or Enum.TextXAlignment.Left,
        Position = UDim2.fromOffset(10, p27),
        Size = UDim2.new(1, -20, 0, p25 + 4),
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local v30 = Frame2;
    local TextLabel2 = Instance.new("TextLabel");

    for i, v in pairs(v29) do
        TextLabel2[i] = v;
    end;

    if v30 then
        TextLabel2.Parent = v30;
    end;

    return TextLabel2;
end;

local u31 = hudLabel("King", 18, Color3_fromRGB_ret7, 6);
InventoryChrome.Shadow(u31);
local u32 = hudLabel("Dawn", 15, Color3_fromRGB_ret5, 8, Enum.TextXAlignment.Right);
local v33 = {
    Name = "Bar",
    BorderSizePixel = 0,
    ZIndex = 4,
    BackgroundColor3 = Color3.fromRGB(20, 20, 30),
    Position = UDim2.fromOffset(10, 32),
    Size = UDim2.new(1, -20, 0, 12)
};
local Frame3 = Instance.new("Frame");

for i, v in pairs(v33) do
    Frame3[i] = v;
end;

if Frame2 then
    Frame3.Parent = Frame2;
end;

local v34 = {
    CornerRadius = UDim.new(0, 4)
};
local UICorner3 = Instance.new("UICorner");

for i, v in pairs(v34) do
    UICorner3[i] = v;
end;

if Frame3 then
    UICorner3.Parent = Frame3;
end;

local v35 = {
    Name = "Fill",
    BorderSizePixel = 0,
    ZIndex = 5,
    BackgroundColor3 = Color3_fromRGB_ret7,
    Size = UDim2.fromScale(1, 1)
};
local Frame4 = Instance.new("Frame");

for i, v in pairs(v35) do
    Frame4[i] = v;
end;

if Frame3 then
    Frame4.Parent = Frame3;
end;

local v36 = {
    CornerRadius = UDim.new(0, 4)
};
local UICorner4 = Instance.new("UICorner");

for i, v in pairs(v36) do
    UICorner4[i] = v;
end;

if Frame4 then
    UICorner4.Parent = Frame4;
end;

local u37 = hudLabel("Phase", 14, Color3_fromRGB_ret4, 48);
local u38 = hudLabel("Goal", 15, Color3_fromRGB_ret3, 66);
local v39 = {
    Name = "Charges",
    BackgroundTransparency = 1,
    ZIndex = 4,
    Position = UDim2.fromOffset(10, 88),
    Size = UDim2.new(1, -20, 0, 26)
};
local Frame5 = Instance.new("Frame");

for i, v in pairs(v39) do
    Frame5[i] = v;
end;

if Frame2 then
    Frame5.Parent = Frame2;
end;

local v40 = {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 4),
    VerticalAlignment = Enum.VerticalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
};
local UIListLayout = Instance.new("UIListLayout");

for i, v in pairs(v40) do
    UIListLayout[i] = v;
end;

if Frame5 then
    UIListLayout.Parent = Frame5;
end;

local v41 = {
    BackgroundTransparency = 1,
    TextSize = 13,
    Text = "Spirit Charges",
    LayoutOrder = 0,
    ZIndex = 4,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret4,
    Size = UDim2.fromOffset(100, 24),
    TextXAlignment = Enum.TextXAlignment.Left
};
local TextLabel2 = Instance.new("TextLabel");

for i, v in pairs(v41) do
    TextLabel2[i] = v;
end;

if Frame5 then
    TextLabel2.Parent = Frame5;
end;

local u42 = {};

for i = 1, GloomConfig.MAX_CHARGES do
    local v43 = {
        BackgroundTransparency = 1,
        ZIndex = 4,
        Name = "Charge" .. i,
        Size = UDim2.fromOffset(24, 24),
        LayoutOrder = i
    };
    local Frame6 = Instance.new("Frame");

    for i2, v in pairs(v43) do
        Frame6[i2] = v;
    end;

    if Frame5 then
        Frame6.Parent = Frame5;
    end;

    local v44 = ItemAtlas[GloomConfig.GHOST_IN_A_JAR];

    if v44 then
        ItemIcon.Draw(Frame6, v44, UDim2.fromScale(1, 1), true);
    end;

    for _, descendant in ipairs(Frame6:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 5;
        end;
    end;

    u42[i] = Frame6;
end;

local v45 = {
    Name = "Banner",
    BackgroundTransparency = 1,
    TextSize = 40,
    Text = "",
    Visible = false,
    ZIndex = 6,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret7,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.4),
    Size = UDim2.new(1, 0, 0, 50)
};
local TextLabel3 = Instance.new("TextLabel");

for i, v in pairs(v45) do
    TextLabel3[i] = v;
end;

if ScreenGui2 then
    TextLabel3.Parent = ScreenGui2;
end;

InventoryChrome.Shadow(TextLabel3);
local u46 = GameConsole.Box("ImageLabel", ScreenGui2, "Over", Color3_fromRGB_ret, 0.3);
u46.AnchorPoint = Vector2.new(0.5, 0.5);
u46.Position = UDim2.fromScale(0.5, 0.55);
u46.Visible = false;
u46.ZIndex = 7;
u46.Size = UDim2.new(0.8, 0, 0, 160);
local v47 = {
    MinSize = Vector2.new(280, 160),
    MaxSize = Vector2.new(440, 160)
};
local UISizeConstraint = Instance.new("UISizeConstraint");

for i, v in pairs(v47) do
    UISizeConstraint[i] = v;
end;

if u46 then
    UISizeConstraint.Parent = u46;
end;

local u48 = false;
local u49 = false;

local function showResult(p50: boolean) -- Line: 183
    -- upvalues: u48 (ref), u46 (copy), DialogMotion (copy), u49 (ref), ScreenGui2 (copy)
    if p50 == u48 then
        return;
    end;

    u48 = p50;
    u46.Interactable = p50;

    if p50 then
        DialogMotion.Open(u46);

        return;
    end;

    DialogMotion.Close(u46, nil, function() -- Line: 190
        -- upvalues: u49 (ref), ScreenGui2 (ref)
        if not u49 then
            ScreenGui2.Enabled = false;
        end;
    end);
end;

local v51 = {
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    ZIndex = 8,
    BackgroundColor3 = Color3_fromRGB_ret2,
    Position = UDim2.fromOffset(12, 12),
    Size = UDim2.new(1, -24, 1, -24)
};
local Frame6 = Instance.new("Frame");

for i, v in pairs(v51) do
    Frame6[i] = v;
end;

if u46 then
    Frame6.Parent = u46;
end;

local v52 = {
    CornerRadius = UDim.new(0, 6)
};
local UICorner5 = Instance.new("UICorner");

for i, v in pairs(v52) do
    UICorner5[i] = v;
end;

if Frame6 then
    UICorner5.Parent = Frame6;
end;

local v53 = {
    BackgroundTransparency = 1,
    TextSize = 26,
    Text = "",
    ZIndex = 9,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret6,
    Position = UDim2.fromOffset(0, 10),
    Size = UDim2.new(1, 0, 0, 30)
};
local TextLabel4 = Instance.new("TextLabel");

for i, v in pairs(v53) do
    TextLabel4[i] = v;
end;

if Frame6 then
    TextLabel4.Parent = Frame6;
end;

InventoryChrome.Shadow(TextLabel4);
local v54 = {
    BackgroundTransparency = 1,
    TextSize = 15,
    Text = "",
    TextWrapped = true,
    ZIndex = 9,
    FontFace = FONT,
    TextColor3 = Color3_fromRGB_ret3,
    Position = UDim2.fromOffset(12, 44),
    Size = UDim2.new(1, -24, 0, 44)
};
local TextLabel5 = Instance.new("TextLabel");

for i, v in pairs(v54) do
    TextLabel5[i] = v;
end;

if Frame6 then
    TextLabel5.Parent = Frame6;
end;

local v55 = {
    BackgroundTransparency = 1,
    ZIndex = 9,
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -10),
    Size = UDim2.new(1, -20, 0, 38)
};
local Frame7 = Instance.new("Frame");

for i, v in pairs(v55) do
    Frame7[i] = v;
end;

if Frame6 then
    Frame7.Parent = Frame6;
end;

local v56 = {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 10),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
};
local UIListLayout2 = Instance.new("UIListLayout");

for i, v in pairs(v56) do
    UIListLayout2[i] = v;
end;

if Frame7 then
    UIListLayout2.Parent = Frame7;
end;

local function cardButton(p57: string, p58, p59: number, u60: string) -- Line: 207
    -- upvalues: GameConsole (copy), Frame7 (copy), u48 (ref), GameAudio (copy), Gloom (copy)
    local v61, v62 = GameConsole.PixelButton(Frame7, "B" .. p59, p58);
    v62.Text = p57;
    v62.TextSize = 16;
    v62.ZIndex = 11;
    v61.ZIndex = 10;
    v61.LayoutOrder = p59;
    v61.Size = UDim2.fromOffset(150, 36);
    v61.Activated:Connect(function() -- Line: 215
        -- upvalues: u48 (ref), GameAudio (ref), Gloom (ref), u60 (copy)
        if not u48 then
            return;
        end;

        GameAudio.Play("DialogConfirm");
        Gloom:FireServer(u60);
    end);

    return v61, v62;
end;

local _, u63 = cardButton("Try again", GameConsole.ACCENT, 1, "Retry");
cardButton("Leave", InventoryChrome.ButtonColors.Danger, 2, "Leave");
local u64 = false;

local function layout() -- Line: 229
    -- upvalues: ScreenGui2 (copy), u64 (ref), Frame2 (copy), u21 (copy), u31 (copy), u32 (copy), Frame3 (copy), u38 (copy), Frame5 (copy), TextLabel2 (copy), u42 (copy), u37 (copy)
    local AbsoluteSize = ScreenGui2.AbsoluteSize;

    if AbsoluteSize.X < 1 then
        return;
    end;

    u64 = AbsoluteSize.Y < 600 and true or game:GetService("UserInputService").TouchEnabled;
    local v65 = u64 and 6 or 12;
    Frame2.Position = UDim2.fromOffset(v65, v65);
    Frame2.Size = UDim2.new(1, v65 * -2, 1, v65 * -2);

    local function row(p66: userdata, p67: number, p68: number) -- Line: 237
        p66.TextSize = p67;
        p66.Position = UDim2.fromOffset(8, p68);
        p66.Size = UDim2.new(1, -16, 0, p67 + 4);
    end;

    if not u64 then
        local math_round_ret = math.round(AbsoluteSize.X * 0.55);
        local math_clamp_ret = math.clamp(math_round_ret, 280, 520);
        u21.Size = UDim2.fromOffset(math_clamp_ret, 140);
        u21.Position = UDim2.new(0.5, 0, 0, 64);
        local v69 = u31;
        v69.TextSize = 18;
        v69.Position = UDim2.fromOffset(8, 6);
        v69.Size = UDim2.new(1, -16, 0, 22);
        local v70 = u32;
        v70.TextSize = 15;
        v70.Position = UDim2.fromOffset(8, 8);
        v70.Size = UDim2.new(1, -16, 0, 19);
        Frame3.Position = UDim2.fromOffset(10, 32);
        Frame3.Size = UDim2.new(1, -20, 0, 12);
        local v71 = u37;
        v71.TextSize = 14;
        v71.Position = UDim2.fromOffset(8, 48);
        v71.Size = UDim2.new(1, -16, 0, 18);
        local v72 = u38;
        v72.TextSize = 15;
        v72.Position = UDim2.fromOffset(8, 66);
        v72.Size = UDim2.new(1, -16, 0, 19);
        Frame5.Position = UDim2.fromOffset(10, 88);
        Frame5.Size = UDim2.new(1, -20, 0, 26);
        TextLabel2.Visible = true;

        for _, v in ipairs(u42) do
            v.Size = UDim2.fromOffset(24, 24);
        end;

        u37.Visible = true;

        return;
    end;

    local math_round_ret = math.round(AbsoluteSize.X * 0.42);
    local math_clamp_ret = math.clamp(math_round_ret, 260, 380);
    u21.Size = UDim2.fromOffset(math_clamp_ret, 84);
    u21.Position = UDim2.new(0.5, 0, 0, 44);
    local v73 = u31;
    v73.TextSize = 14;
    v73.Position = UDim2.fromOffset(8, 2);
    v73.Size = UDim2.new(1, -16, 0, 18);
    local v74 = u32;
    v74.TextSize = 13;
    v74.Position = UDim2.fromOffset(8, 3);
    v74.Size = UDim2.new(1, -16, 0, 17);
    Frame3.Position = UDim2.fromOffset(8, 22);
    Frame3.Size = UDim2.new(1, -16, 0, 7);
    local v75 = u38;
    v75.TextSize = 12;
    v75.Position = UDim2.fromOffset(8, 32);
    v75.Size = UDim2.new(1, -16, 0, 16);
    local AtEnd = Enum.TextTruncate.AtEnd;
    u38.TextWrapped = false;
    u38.TextTruncate = AtEnd;
    Frame5.Position = UDim2.fromOffset(8, 50);
    Frame5.Size = UDim2.new(1, -16, 0, 18);
    TextLabel2.Visible = false;

    for _, v in ipairs(u42) do
        v.Size = UDim2.fromOffset(18, 18);
    end;

    u37.Visible = false;
end;

ScreenGui2:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
layout();
local u76 = nil;
local u77 = 0;

local function paint() -- Line: 280
    -- upvalues: u76 (ref), u49 (ref), LocalPlayer (copy), u48 (ref), u46 (copy), DialogMotion (copy), ScreenGui2 (copy), u31 (copy), u64 (ref), Frame4 (copy), Color3_fromRGB_ret7 (copy), u37 (copy), u42 (copy), u38 (copy), TweenService (copy), Frame (copy), u77 (ref), TextLabel3 (copy), GameConsole (copy), TextLabel4 (copy), Color3_fromRGB_ret6 (copy), TextLabel5 (copy), u63 (copy), Color3_fromRGB_ret5 (copy)
    local v78 = u76;
    local v79;

    if v78 == nil then
        v79 = false;
    else
        v79 = not v78.closed;

        if v79 then
            local world = v78.world;
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:GetAttribute("WorldName");
            end;

            if typeof(Character) ~= "string" then
                Character = nil;
            end;

            v79 = world == Character;
        end;
    end;

    u49 = v79;

    if not u49 then
        if u48 ~= false then
            u48 = false;
            u46.Interactable = false;
            DialogMotion.Close(u46, nil, function() -- Line: 190
                -- upvalues: u49 (ref), ScreenGui2 (ref)
                if not u49 then
                    ScreenGui2.Enabled = false;
                end;
            end);
        end;

        if not u46.Visible then
            ScreenGui2.Enabled = false;
        end;

        return;
    end;

    ScreenGui2.Enabled = true;
    u31.Text = (v78.mode == "nightmare" and "NIGHTMARE GHOSTKING" or "THE GHOSTKING") .. (not u64 and "" or string.format("  ·  %d/%d", v78.phase or 1, v78.phases or 3));
    local v80;

    if v78.hp and (v78.max and v78.max > 0) then
        v80 = math.clamp(v78.hp / v78.max, 0, 1);
    else
        v80 = v78.coming and 1 or 0;
    end;

    Frame4.Size = UDim2.fromScale(v80, 1);
    Frame4.BackgroundColor3 = Color3_fromRGB_ret7:Lerp(Color3.fromRGB(240, 80, 80), 1 - v80);
    u37.Text = string.format("Phase %d/%d  ·  %s", v78.phase or 1, v78.phases or 3, (tostring(v78.title or "")));

    for i, v in ipairs(u42) do
        local v81 = i <= (v78.charges or 0);

        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = v81 and 0 or 0.75;
            end;
        end;
    end;

    local v82 = v78.over == "win" and "Busted!" or (v78.over == "dawn" and "Dawn broke. He got away... this time." or (v78.coming and "Something big is coming down the chimney..." or (v78.armed and ((v78.powered or 0) >= 4 and "Drag the Ghostking into the field and hold him there!" or ((v78.charges or 0) > 0 and "Walk up to a dark node to power it." or "Step on a jar pad, step off, then drag a ghost over it.")) or "Wear your Neutron Pack and hold the Neutron Gun!")));

    if v78.dark and not v78.over then
        v82 = v82 .. " Dodge the green shadows!";
    end;

    u38.Text = v82;
    local v83 = v78.dark and not v78.over;
    TweenService:Create(Frame, TweenInfo.new(0.6), {
        BackgroundTransparency = v83 and 0.45 or 1
    }):Play();

    if v78.phase and (v78.phase ~= u77 and not v78.over) then
        if u77 ~= 0 or v78.phase > 1 then
            TextLabel3.Text = tostring(v78.title or "");
            TextLabel3.Visible = true;
            GameConsole.Pop(TextLabel3, 1.4);
            local phase = v78.phase;
            task.delay(1.8, function() -- Line: 327
                -- upvalues: u76 (ref), phase (copy), TextLabel3 (ref)
                if u76 and u76.phase == phase then
                    TextLabel3.Visible = false;
                end;
            end);
        end;

        u77 = v78.phase;
    end;

    if v78.over == "win" then
        TextLabel4.Text = "THE GHOSTKING IS BUSTED!";
        TextLabel4.TextColor3 = Color3_fromRGB_ret6;
        TextLabel5.Text = not v78.rewards and "Gus is already polishing the crown." or "You got " .. v78.rewards .. ".";
        u63.Text = "Fight again";
    elseif v78.over == "dawn" then
        TextLabel4.Text = "DAWN BREAKS";
        TextLabel4.TextColor3 = Color3_fromRGB_ret5;
        TextLabel5.Text = "The Ghostking fades into the rafters. No harm done: try again as often as you like.";
        u63.Text = "Try again";
    end;

    local v84 = v78.over ~= nil;

    if v84 == u48 then
        return;
    end;

    u48 = v84;
    u46.Interactable = v84;

    if v84 then
        DialogMotion.Open(u46);

        return;
    end;

    DialogMotion.Close(u46, nil, function() -- Line: 190
        -- upvalues: u49 (ref), ScreenGui2 (ref)
        if not u49 then
            ScreenGui2.Enabled = false;
        end;
    end);
end;

RunService.Heartbeat:Connect(function() -- Line: 347
    -- upvalues: u76 (ref), ScreenGui2 (copy), u32 (copy), Color3_fromRGB_ret5 (copy)
    local v85 = u76;

    if not (v85 and ScreenGui2.Enabled) then
        return;
    end;

    if v85.over then
        u32.Text = "";

        return;
    end;

    local v86 = (v85.endsAt or 0) - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v86);
    u32.Text = string.format("Dawn %d:%02d", math_max_ret // 60, (math.floor(math_max_ret % 60)));
    local v87;

    if math_max_ret < 60 then
        v87 = Color3.fromRGB(255, 140, 120);
    else
        v87 = Color3_fromRGB_ret5;
    end;

    u32.TextColor3 = v87;
end);
local l_workspace2 = workspace;
local Folder2 = Instance.new("Folder");

for i, v in pairs({
    Name = "GloomGlobs"
}) do
    Folder2[i] = v;
end;

if l_workspace2 then
    Folder2.Parent = l_workspace2;
end;

local function glob(u88: number, p89: number, p90: number) -- Line: 365
    -- upvalues: LocalPlayer (copy), TileConfig (copy), TILE_SIZE_Y (copy), Folder2 (copy), GloomConfig (copy), PlayerGui (copy), Color3_fromRGB_ret6 (copy), TweenService (copy)
    local v91 = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart;
    local v92;

    if v91 then
        v92 = v91.Position.Z;
    else
        v92 = TileConfig.Z_PLANE;
    end;

    local u93 = v92 + 0.3;
    local u94 = p89 - TILE_SIZE_Y / 2 + 0.2;
    local v95 = p90 - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0.15, v95);
    local v96 = {
        Anchored = true,
        Transparency = 1,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Size = Vector3.new(1, 1, 0.1),
        Position = Vector3.new(u88, u94, u93)
    };
    local v97 = Folder2;
    local Part = Instance.new("Part");

    for i, v in pairs(v96) do
        Part[i] = v;
    end;

    if v97 then
        Part.Parent = v97;
    end;

    local u98 = GloomConfig.GLOB_RADIUS * 2 * TileConfig.TILE_SIZE_X;
    local v99 = {
        AlwaysOnTop = false,
        LightInfluence = 0,
        ResetOnSpawn = false,
        Size = UDim2.fromScale(u98 * 0.4, 1),
        Adornee = Part
    };
    local v100 = PlayerGui;
    local BillboardGui = Instance.new("BillboardGui");

    for i, v in pairs(v99) do
        BillboardGui[i] = v;
    end;

    if v100 then
        BillboardGui.Parent = v100;
    end;

    local v101 = {
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret6,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame8 = Instance.new("Frame");

    for i, v in pairs(v101) do
        Frame8[i] = v;
    end;

    if BillboardGui then
        Frame8.Parent = BillboardGui;
    end;

    local v102 = {
        CornerRadius = UDim.new(1, 0)
    };
    local UICorner6 = Instance.new("UICorner");

    for i, v in pairs(v102) do
        UICorner6[i] = v;
    end;

    if Frame8 then
        UICorner6.Parent = Frame8;
    end;

    TweenService:Create(BillboardGui, TweenInfo.new(math_max_ret), {
        Size = UDim2.fromScale(u98, 1.2)
    }):Play();
    local v103 = {
        Anchored = true,
        Transparency = 1,
        CanCollide = false,
        CanQuery = false,
        CanTouch = false,
        CastShadow = false,
        Size = Vector3.new(1, 1, 0.1),
        Position = Vector3.new(u88, u94 + 14, u93)
    };
    local v104 = Folder2;
    local Part2 = Instance.new("Part");

    for i, v in pairs(v103) do
        Part2[i] = v;
    end;

    if v104 then
        Part2.Parent = v104;
    end;

    local v105 = {
        AlwaysOnTop = false,
        LightInfluence = 0,
        ResetOnSpawn = false,
        Enabled = false,
        Size = UDim2.fromScale(2.4, 2.4),
        Adornee = Part2
    };
    local v106 = PlayerGui;
    local BillboardGui2 = Instance.new("BillboardGui");

    for i, v in pairs(v105) do
        BillboardGui2[i] = v;
    end;

    if v106 then
        BillboardGui2.Parent = v106;
    end;

    local v107 = {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3_fromRGB_ret6,
        Size = UDim2.fromScale(1, 1)
    };
    local Frame9 = Instance.new("Frame");

    for i, v in pairs(v107) do
        Frame9[i] = v;
    end;

    if BillboardGui2 then
        Frame9.Parent = BillboardGui2;
    end;

    local v108 = {
        CornerRadius = UDim.new(1, 0)
    };
    local UICorner7 = Instance.new("UICorner");

    for i, v in pairs(v108) do
        UICorner7[i] = v;
    end;

    if Frame9 then
        UICorner7.Parent = Frame9;
    end;

    task.delay(math.max(0, math_max_ret - 0.3), function() -- Line: 384
        -- upvalues: BillboardGui2 (copy), TweenService (ref), Part2 (copy), u88 (copy), u94 (copy), u93 (copy)
        BillboardGui2.Enabled = true;
        TweenService:Create(Part2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Position = Vector3.new(u88, u94 + 0.6, u93)
        }):Play();
    end);
    task.delay(math_max_ret + 0.05, function() -- Line: 389
        -- upvalues: TweenService (ref), BillboardGui2 (copy), u98 (copy), Frame9 (copy), Frame8 (copy), BillboardGui (copy), Part (copy), Part2 (copy)
        TweenService:Create(BillboardGui2, TweenInfo.new(0.4), {
            Size = UDim2.fromScale(u98, 0.8)
        }):Play();
        TweenService:Create(Frame9, TweenInfo.new(0.5), {
            BackgroundTransparency = 1
        }):Play();
        TweenService:Create(Frame8, TweenInfo.new(0.5), {
            BackgroundTransparency = 1
        }):Play();
        task.delay(0.6, function() -- Line: 393
            -- upvalues: BillboardGui (ref), BillboardGui2 (ref), Part (ref), Part2 (ref)
            BillboardGui:Destroy();
            BillboardGui2:Destroy();
            Part:Destroy();
            Part2:Destroy();
        end);
    end);
end;

Gloom.OnClientEvent:Connect(function(p109, p110, p111, p112) -- Line: 406
    -- upvalues: GloomPanel (copy), u8 (ref), TextLabel (copy), u76 (ref), u77 (ref), paint (copy), glob (copy)
    if p109 == "Open" then
        GloomPanel.Open(p110);

        return;
    end;

    if p109 == "State" then
        GloomPanel.Update(p110);

        return;
    end;

    if p109 == "Toast" then
        if typeof(p110) == "string" then
            u8 = u8 + 1;
            local u113 = u8;
            TextLabel.Text = p110;
            TextLabel.Visible = true;
            task.delay(3, function() -- Line: 81
                -- upvalues: u8 (ref), u113 (copy), TextLabel (ref)
                if u8 == u113 then
                    TextLabel.Visible = false;
                end;
            end);
        end;
    else
        if p109 == "Fight" then
            if typeof(p110) ~= "table" then
                return;
            end;

            if p110.closed then
                u76 = nil;
                u77 = 0;
            else
                if not u76 or u76.world ~= p110.world then
                    u77 = 0;
                end;

                u76 = p110;
            end;

            paint();

            return;
        end;

        if p109 == "Glob" and (typeof(p110) == "number" and (typeof(p111) == "number" and typeof(p112) == "number")) then
            glob(p110, p111, p112);
        end;
    end;
end);

local function follow() -- Line: 428
    -- upvalues: LocalPlayer (copy), WorldNames (copy), GloomConfig (copy), placeMarkers (copy), clearMarkers (copy), u76 (ref), u77 (ref), paint (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) ~= "string" then
        Character = nil;
    end;

    if Character and WorldNames.Base(Character) == GloomConfig.WORLD then
        placeMarkers(GloomConfig.PADS);
    elseif GloomConfig.IsAttic(Character) then
        placeMarkers(GloomConfig.Attic().pads);
    else
        clearMarkers();
    end;

    if u76 and u76.world ~= Character then
        u76 = nil;
        u77 = 0;
    end;

    paint();
end;

TileIndex.WorldChanged(function() -- Line: 443
    -- upvalues: follow (copy)
    follow();
end);
follow();