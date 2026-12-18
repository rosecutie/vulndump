-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local PetSprites = require(Shared:WaitForChild("PetSprites"));
local RiftConfig = require(Shared:WaitForChild("RiftConfig"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local WorldSprites = require(Shared:WaitForChild("WorldSprites"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local RiftRoom = ReplicatedStorage:WaitForChild("Events"):WaitForChild("RiftRoom");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local u1 = TILE_SIZE_X / 32;
local u2 = {
    combat = Color3.fromRGB(60, 190, 220),
    elite = Color3.fromRGB(225, 70, 90),
    mystery = Color3.fromRGB(160, 90, 225),
    treasure = Color3.fromRGB(235, 185, 60),
    rest = Color3.fromRGB(70, 200, 140),
    boss = Color3.fromRGB(190, 50, 40),
    rift = Color3.fromRGB(70, 110, 235)
};
local Color3_fromRGB_ret = Color3.fromRGB(120, 120, 140);
local Color3_new_ret = Color3.new(1, 1, 1);
local u3 = AssetImages.Get("gui_event_npchealth_bar.png");
local Vector2_new_ret = Vector2.new(2, 1);
local Vector2_new_ret2 = Vector2.new(4, 4);
local u4 = WorldSprites.Layer("RiftMonsters");
local u5 = WorldSprites.Clock();
local u6 = {
    GuiService = game:GetService("GuiService"),
    UserInputService = game:GetService("UserInputService"),
    Chrome = require(Shared:WaitForChild("InventoryChrome")),
    StarlightChrome = require(Shared:WaitForChild("StarlightChrome")),
    RiftRankConfig = require(Shared:WaitForChild("RiftRankConfig")),
    TopianRig = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("TopianRig")),
    ItemTint = require(Shared:WaitForChild("ItemTint")),
    PetBattleGuideModal = require(Shared:WaitForChild("PetBattleGuideModal")),
    WorldLandmark = require(Shared:WaitForChild("WorldLandmark")),
    landmarkLayer = nil,
    folder = nil,
    startFolder = nil,
    sprites = {},
    statues = {},
    data = nil,
    riftRemote = nil,
    guideGui = nil,
    guideHandle = nil,
    worldConn = nil,
    boardCountdownLbl = nil,
    boardSeasonEndsAt = 0,
    nextBoardTick = 0,
    WHITE = Color3.new(1, 1, 1),
    STAR_CARD = Color3.fromRGB(13, 30, 44),
    STAR_WELL = Color3.fromRGB(9, 24, 38),
    WELL = Color3.fromRGB(18, 66, 88),
    INSET = Color3.fromRGB(12, 48, 64),
    MUTED = Color3.fromRGB(190, 222, 235),
    OPEN_SLOT = Color3.fromRGB(168, 208, 224),
    GOLD = Color3.fromRGB(255, 216, 112),
    SILVER = Color3.fromRGB(220, 238, 251),
    BRONZE = Color3.fromRGB(255, 184, 133),
    CYAN = Color3.fromRGB(154, 223, 255),
    MINT = Color3.fromRGB(141, 242, 214),
    ROW_P1 = Color3.fromRGB(62, 51, 22),
    ROW_P2 = Color3.fromRGB(32, 58, 79),
    ROW_P3 = Color3.fromRGB(61, 40, 29),
    FILL_GATE = Color3.fromRGB(29, 37, 84),
    FILL_ARRIVAL = Color3.fromRGB(23, 58, 82),
    FILL_SHRINE = Color3.fromRGB(23, 62, 68),
    FILL_ORACLE = Color3.fromRGB(25, 56, 78),
    FILL_CHAMP1 = Color3.fromRGB(58, 44, 20),
    FILL_CHAMP2 = Color3.fromRGB(27, 51, 72),
    FILL_CHAMP3 = Color3.fromRGB(58, 37, 27),
    ORBIT_SHEET = AssetImages.Get("pet_orbit_ring.png"),
    ORBIT_RECT = Vector2.new(0, 0),
    ORBIT_SIZE = Vector2.new(128, 128),
    FX_SHEET = AssetImages.Get("dungeon_fx.png"),
    FX_CELL = Vector2.new(32, 32),
    PET_SHEET = AssetImages.Get("flytopian_pets.png"),
    LANDMARK_SHEET = AssetImages.Get("starlight_landmarks.png"),
    LANDMARK_CELL = Vector2.new(64, 64),
    LANDMARK_FPS = 6,
    TREE_FPS = 5,
    PEDESTAL_FPS = 2.2,
    TREES = { { -28, 2 }, { -20, 2 }, { -15, 3 }, { -3, 3 }, { 1, 5 }, { 9, 5 }, { 13, 3 }, { 19, 3 }, { 22, 4 }, { 32, 4 } },
    SHARE_HUB = 3
};
u6.WORLD = u6.RiftRankConfig.HUB_WORLD;
u6.landmarkLayer = u6.WorldLandmark.Layer("RiftLandmarks");
u6.BADGE_SHEET = AssetImages.Get(u6.RiftRankConfig.RANK_BADGES_SHEET);
u6.ICON_SHEET = AssetImages.Get(u6.RiftRankConfig.UI_ICONS_SHEET);
u6.FONT = u6.Chrome.FONT;
u6.BODY = u6.Chrome.FONT_BODY;
u6.PODIUM_FILLS = { u6.ROW_P1, u6.ROW_P2, u6.ROW_P3 };
u6.PODIUM_TEXT = { u6.GOLD, u6.SILVER, u6.BRONZE };
u6.TIER_COLORS = {};
local u7 = nil;
local u8 = {};
local u9 = nil;
local u10 = nil;
local u11 = false;
local u12 = {
    combat = 0,
    elite = 1,
    mystery = 2,
    treasure = 3,
    rest = 4,
    boss = 5,
    rift = 6
};
local u13 = nil;
local u14 = {};
local u15 = nil;
local u16 = { 1.5, 4 };
local u17 = {
    combat = 4702,
    elite = 380,
    mystery = 120,
    treasure = 596,
    rest = 1048,
    boss = 2026
};
local u18 = {
    chest = 596,
    mystery = 120,
    campfire = 1048
};

for _, v in ipairs(u6.RiftRankConfig.RANKS) do
    u6.TIER_COLORS[v.tier] = v.color;
end;

local u25 = {
    gateHalo = nil,
    gateTop = nil,
    treeL = nil,
    treeR = nil,
    plaqueFolder = nil,
    wayPart = nil,
    wayGui = nil,
    wayLbl = nil,
    wayBorders = nil,
    chipText = "",
    PORTAL_LABEL = {
        combat = "COMBAT PORTAL",
        elite = "ELITE PORTAL",
        mystery = "MYSTERY PORTAL",
        treasure = "TREASURE PORTAL",
        rest = "REST SHRINE",
        boss = "BOSS PORTAL",
        rift = "STARLIGHT RIFT"
    },
    GATE_LABEL = {
        chest = "STARLIGHT CHEST",
        mystery = "MYSTERY ORACLE",
        campfire = "REST SHRINE"
    },
    STRIP_BG = Color3.fromRGB(8, 20, 34),
    GOLD_RIM = Color3.fromRGB(246, 206, 108),
    CYAN_RIM = Color3.fromRGB(118, 224, 255),
    BOSS_RIM = Color3.fromRGB(255, 134, 112),
    LOCKED_RIM = Color3.fromRGB(122, 148, 174),

    makeHairline = function(p19: userdata, p20, p21: number, p22: number) -- Line: 196, Name: makeHairline
        local v23 = {
            {
                pos = UDim2.fromOffset(0, 0),
                sz = UDim2.new(1, 0, 0, 1),
                anc = Vector2.new(0, 0)
            },
            {
                pos = UDim2.fromScale(0, 1),
                sz = UDim2.new(1, 0, 0, 1),
                anc = Vector2.new(0, 1)
            },
            {
                pos = UDim2.fromOffset(0, 1),
                sz = UDim2.new(0, 1, 1, -2),
                anc = Vector2.new(0, 0)
            },
            {
                pos = UDim2.new(1, 0, 0, 1),
                sz = UDim2.new(0, 1, 1, -2),
                anc = Vector2.new(1, 0)
            }
        };
        local v24 = {};

        for _, v in ipairs(v23) do
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = p20;
            Frame.BackgroundTransparency = p21;
            Frame.BorderSizePixel = 0;
            Frame.AnchorPoint = v.anc;
            Frame.Position = v.pos;
            Frame.Size = v.sz;
            Frame.ZIndex = p22;
            Frame.Parent = p19;
            table.insert(v24, Frame);
        end;

        return v24;
    end
};

function u25.clearGateExtras() -- Line: 219
    -- upvalues: u25 (copy), u6 (copy)
    if u25.gateHalo then
        u6.WorldLandmark.Release(u25.gateHalo);
        u25.gateHalo = nil;
    end;

    if u25.gateTop then
        u6.WorldLandmark.Release(u25.gateTop);
        u25.gateTop = nil;
    end;

    if u25.treeL then
        u6.WorldLandmark.Release(u25.treeL);
        u25.treeL = nil;
    end;

    if u25.treeR then
        u6.WorldLandmark.Release(u25.treeR);
        u25.treeR = nil;
    end;
end;

function u25.clearPlaques() -- Line: 226
    -- upvalues: u25 (copy)
    if u25.plaqueFolder then
        u25.plaqueFolder:Destroy();
        u25.plaqueFolder = nil;
    end;
end;

function u25.clear() -- Line: 233
    -- upvalues: u25 (copy)
    u25.clearGateExtras();
    u25.clearPlaques();
    u25.chipText = "";

    if u25.wayGui then
        u25.wayGui.Enabled = false;
    end;
end;

function u25.addPlaque(p26: userdata, p27: string, p28: number, p29: number, p30: number, p31: string, p32: string?, p33, p34) -- Line: 242
    -- upvalues: u25 (copy), u6 (copy)
    local Part = Instance.new("Part");
    Part.Name = p27;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Position = Vector3.new(p28, p29, p30);
    Part.Parent = p26;
    local v35;

    if typeof(p32) == "string" then
        v35 = p32 ~= "";
    else
        v35 = false;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "Plaque";
    BillboardGui.Size = UDim2.fromOffset(146, v35 and 36 or 22);
    BillboardGui.MaxDistance = 95;
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local Frame = Instance.new("Frame");
    Frame.BackgroundColor3 = u25.STRIP_BG;
    Frame.BackgroundTransparency = 0.22;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 2;
    Frame.Parent = BillboardGui;
    u25.makeHairline(Frame, p33, 0.28, 3);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = u6.FONT;
    TextLabel.Text = p31;
    TextLabel.TextSize = 11;
    TextLabel.TextColor3 = p34;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.Position = UDim2.fromOffset(4, v35 and 2 or 0);
    TextLabel.Size = UDim2.new(1, -8, 0, v35 and 16 or 22);
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;

    if v35 then
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = u6.BODY;
        TextLabel2.Text = p32;
        TextLabel2.TextSize = 10;
        TextLabel2.TextColor3 = p33;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.Position = UDim2.fromOffset(4, 18);
        TextLabel2.Size = UDim2.new(1, -8, 0, 15);
        TextLabel2.ZIndex = 4;
        TextLabel2.Parent = Frame;
    end;
end;

function u25.rebuildPlaques(p36: table) -- Line: 302
    -- upvalues: u25 (copy), TileMath (copy), u14 (copy), u2 (copy), Color3_new_ret (copy), TILE_SIZE_X (copy), u6 (copy)
    u25.clearPlaques();
    local Folder = Instance.new("Folder");
    Folder.Name = "RiftRoomPlaques";
    Folder.Parent = workspace;
    u25.plaqueFolder = Folder;
    local v37 = TileMath.PlaneZ() + 0.09;

    for _, v in ipairs(u14) do
        local v38 = u25.PORTAL_LABEL[v.kind] or "RIFT PORTAL";
        local v39;

        if v.open then
            v39 = u2[v.kind] or u25.CYAN_RIM;
        else
            v39 = u25.LOCKED_RIM;
        end;

        local v40 = v.open and "WALK IN" or "SEALED";
        local v41;

        if v.open then
            v41 = Color3_new_ret;
        else
            v41 = Color3.fromRGB(168, 186, 206);
        end;

        u25.addPlaque(Folder, "Portal_" .. tostring(v.index), (v.x + 0.5) * TILE_SIZE_X, (v.y + 3.15) * TILE_SIZE_X, v37, v38, v40, v39, v41);
    end;

    local gate = p36.gate;
    local v42 = typeof(gate) == "table" and (gate.kind ~= "enemy" and u25.GATE_LABEL[gate.kind]);

    if v42 then
        local v43;

        if gate.kind == "chest" then
            v43 = u25.GOLD_RIM;
        elseif gate.kind == "campfire" then
            v43 = u6.MINT;
        else
            v43 = u25.CYAN_RIM;
        end;

        u25.addPlaque(Folder, "GatePlaque", gate.x * TILE_SIZE_X, (gate.y + 1.95) * TILE_SIZE_X, v37, v42, "WALK UP", v43, Color3_new_ret);
    end;
end;

local function portalArt() -- Line: 330
    -- upvalues: AssetImages (copy)
    local v44 = AssetImages.Get("rift_portals.png");

    if string.find(v44, "rbxassetid://", 1, true) then
        return v44;
    end;

    return nil;
end;

local function release(p45) -- Line: 335
    -- upvalues: WorldSprites (copy)
    if p45 then
        WorldSprites.Release(p45);
    end;
end;

local function clearPortals() -- Line: 339
    -- upvalues: u14 (copy), u6 (copy)
    for _, v in ipairs(u14) do
        u6.WorldLandmark.Release(v.glow);
        u6.WorldLandmark.Release(v.art);
    end;

    table.clear(u14);
end;

local function clearAll() -- Line: 347
    -- upvalues: clearPortals (copy), u6 (copy), u7 (ref), u25 (copy), u8 (copy), WorldSprites (copy), u15 (ref), u9 (ref)
    clearPortals();
    u6.WorldLandmark.Release(u7);
    u7 = nil;
    u25.clear();

    for _, v in pairs(u8) do
        local sprite = v.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;
    end;

    table.clear(u8);
    u15 = nil;

    if u9 then
        u9.Enabled = false;
    end;
end;

local u46 = nil;
local u47 = nil;

local function chip(p48: table?) -- Line: 365
    -- upvalues: u46 (ref), PlayerGui (copy), u6 (copy), u25 (copy), Color3_new_ret (copy), Shared (copy), LocalPlayer (copy), u47 (ref)
    local v49;

    if p48 then
        v49 = p48.room;
    else
        v49 = p48;
    end;

    if typeof(v49) ~= "number" then
        if u46 then
            u46.Enabled = false;
        end;

        return;
    end;

    if not u46 then
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "RiftRoomChip";
        ScreenGui.DisplayOrder = 6;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
        ScreenGui.Parent = PlayerGui;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Rift";
        TextButton.AnchorPoint = Vector2.new(0.5, 0);
        TextButton.Position = UDim2.new(0.5, 0, 0, 6);
        TextButton.Size = UDim2.fromOffset(324, 34);
        TextButton.BackgroundColor3 = u6.Chrome.ButtonColors.Secondary;
        TextButton.BorderSizePixel = 0;
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        TextButton.ZIndex = 3;
        TextButton.Parent = ScreenGui;
        u25.makeHairline(TextButton, u25.GOLD_RIM, 0.28, 4);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Caption";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = u6.FONT;
        TextLabel.TextSize = 13;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.Position = UDim2.fromOffset(10, 0);
        TextLabel.Size = UDim2.new(1, -20, 1, 0);
        TextLabel.ZIndex = 5;
        TextLabel.Parent = TextButton;
        u6.Chrome.Shadow(TextLabel);
        TextButton.Activated:Connect(function() -- Line: 406
            -- upvalues: Shared (ref), PlayerGui (ref), LocalPlayer (ref)
            local RiftPanel = Shared:FindFirstChild("RiftPanel");

            if not RiftPanel then
                return;
            end;

            local success, result = pcall(function() -- Line: 409
                -- upvalues: RiftPanel (copy), PlayerGui (ref), LocalPlayer (ref)
                require(RiftPanel).Get(PlayerGui, LocalPlayer).Open();
            end);

            if not success then
                warn("[RiftRoomPresentation] " .. tostring(result));
            end;
        end);
        u46 = ScreenGui;
        u47 = TextLabel;
    end;

    u46.Enabled = true;
    local string_format_ret = string.format("%s · Room %d", typeof(p48.world) ~= "string" and "Starlight Rift" or p48.world, v49);
    local left = p48.left;

    if typeof(left) == "number" and left > 0 then
        string_format_ret = string_format_ret .. string.format(" · %d enem%s left", left, left == 1 and "y" or "ies");
    end;

    u25.chipText = string_format_ret;

    if u47 then
        u47.Text = string_format_ret;
    end;
end;

local function planeZ() -- Line: 429
    -- upvalues: TileMath (copy)
    return TileMath.PlaneZ();
end;

local function far(p50: number, p51: number, p52: number, p53: number) -- Line: 433
    return math.abs(p50 - p52) > 80 and true or math.abs(p51 - p53) > 50;
end;

local function itemLookLandmark(p54: any, p55: number) -- Line: 437
    -- upvalues: ItemAtlas (copy), u6 (copy), AssetImages (copy)
    local v56 = ItemAtlas[p55];

    if not v56 then
        return;
    end;

    u6.WorldLandmark.Look(p54, AssetImages.Get(v56.sheet), Vector2.new(v56.x, v56.y), Vector2.new(32, 32));
end;

local function enemyLookLandmark(p57: any, p58: number, p59: string, p60: number, p61: number) -- Line: 443
    -- upvalues: PetSprites (copy), u6 (copy), AssetImages (copy), u1 (copy)
    local v62 = PetSprites[p58];

    if v62 then
        v62 = v62.big;
    end;

    if not v62 then
        return nil;
    end;

    local v63 = v62.cellSize or 32;
    local v64 = v62[p59] or v62.idle;
    local v65 = v64.x + p60 % (v64.frames or 1) * v63;

    if p61 < 0 then
        u6.WorldLandmark.Look(p57, AssetImages.Get(v62.sheet), Vector2.new(v65 + v63, v64.y), Vector2.new(-v63, v63));
    else
        u6.WorldLandmark.Look(p57, AssetImages.Get(v62.sheet), Vector2.new(v65, v64.y), Vector2.new(v63, v63));
    end;

    return v63 * u1 * (v62.scale or 1);
end;

local function enemyLook(p66: any, p67: number, p68: string, p69: number, p70: number) -- Line: 460
    -- upvalues: PetSprites (copy), WorldSprites (copy), AssetImages (copy), u1 (copy)
    local v71 = PetSprites[p67];

    if v71 then
        v71 = v71.big;
    end;

    if not v71 then
        return nil;
    end;

    local v72 = v71.cellSize or 32;
    local v73 = v71[p68] or v71.idle;
    local v74 = v73.x + p69 % (v73.frames or 1) * v72;

    if p70 < 0 then
        WorldSprites.Look(p66, AssetImages.Get(v71.sheet), Vector2.new(v74 + v72, v73.y), Vector2.new(-v72, v72));
    else
        WorldSprites.Look(p66, AssetImages.Get(v71.sheet), Vector2.new(v74, v73.y), Vector2.new(v72, v72));
    end;

    return v72 * u1 * (v71.scale or 1);
end;

local function drawPortals(p75: number, p76: number) -- Line: 476
    -- upvalues: u6 (copy), AssetImages (copy), u14 (copy), TILE_SIZE_X (copy), u12 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), u1 (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u2 (copy), itemLookLandmark (copy), u17 (copy)
    local WorldLandmark = u6.WorldLandmark;
    local v77 = AssetImages.Get("rift_portals.png");

    if not string.find(v77, "rbxassetid://", 1, true) then
        v77 = nil;
    end;

    for _, v in ipairs(u14) do
        local v78 = (v.x + 0.5) * TILE_SIZE_X;
        local v79 = (v.y - 0.5) * TILE_SIZE_X;

        if v77 then
            if not v.art then
                v.art = WorldLandmark.Acquire(u6.landmarkLayer, p76 + 0.06);
            end;

            local art = v.art;

            if art then
                local v80 = not v.open and 0 or math.floor(p75 * 8) % 6;
                WorldLandmark.Look(art, v77, Vector2.new(v80 * 64, (u12[v.kind] or 0) * 96), Vector2.new(64, 96));
                local v81;

                if v.open then
                    v81 = Color3_new_ret;
                else
                    v81 = Color3_fromRGB_ret;
                end;

                WorldLandmark.Tint(art, v81);
                WorldLandmark.Place(art, v78, v79 + 96 * u1 / 2, 64 * u1, 96 * u1, p76 + 0.06);
                WorldLandmark.Style(art, 0, v.open and 0 or 0.3);
            end;
        else
            if not v.glow then
                v.glow = WorldLandmark.Acquire(u6.landmarkLayer, p76 + 0.06);
            end;

            if not v.art then
                v.art = WorldLandmark.Acquire(u6.landmarkLayer, p76 + 0.06 + 0.005);
            end;

            local glow = v.glow;
            local art = v.art;

            if glow then
                WorldLandmark.Look(glow, u3, Vector2_new_ret, Vector2_new_ret2);
                local v82;

                if v.open then
                    v82 = u2[v.kind] or Color3_new_ret;
                else
                    v82 = Color3_fromRGB_ret;
                end;

                WorldLandmark.Tint(glow, v82);
                local v83 = not v.open and 0.65 or math.sin(p75 * 3) * 0.1 + 0.35;
                WorldLandmark.Place(glow, v78, v79 + 1.5 * TILE_SIZE_X, 2 * TILE_SIZE_X, 3 * TILE_SIZE_X, p76 + 0.06);
                WorldLandmark.Style(glow, 0, v83);
            end;

            if art then
                itemLookLandmark(art, u17[v.kind] or 120);
                local v84 = not v.open and 0 or math.sin(p75 * 2.4) * 0.15 * TILE_SIZE_X;
                local v85;

                if v.open then
                    v85 = Color3_new_ret;
                else
                    v85 = Color3_fromRGB_ret;
                end;

                WorldLandmark.Tint(art, v85);
                WorldLandmark.Place(art, v78, v79 + 1.5 * TILE_SIZE_X + v84, TILE_SIZE_X, TILE_SIZE_X, p76 + 0.06 + 0.005);
                WorldLandmark.Style(art, 0, v.open and 0 or 0.4);
            end;
        end;
    end;
end;

local function drawGate(p86: number, p87: number) -- Line: 513
    -- upvalues: u6 (copy), u15 (ref), u7 (ref), u25 (copy), TILE_SIZE_X (copy), PetSprites (copy), enemyLookLandmark (copy), Color3_new_ret (copy), itemLookLandmark (copy), u18 (copy)
    local WorldLandmark = u6.WorldLandmark;
    local v88 = u15 and u15.gate;

    if not v88 then
        WorldLandmark.Release(u7);
        u7 = nil;
        u25.clearGateExtras();

        return;
    end;

    local v89 = v88.x * TILE_SIZE_X;
    local v90 = (v88.y - 0.5) * TILE_SIZE_X;

    if not u7 then
        u7 = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06 + 0.01);
    end;

    local v91 = u7;

    if not v91 then
        return;
    end;

    if v88.kind == "enemy" then
        if u25.gateHalo then
            WorldLandmark.Release(u25.gateHalo);
            u25.gateHalo = nil;
        end;

        if u25.gateTop then
            WorldLandmark.Release(u25.gateTop);
            u25.gateTop = nil;
        end;

        local v92 = PetSprites[v88.enemy];
        local v93 = enemyLookLandmark(v91, v88.enemy, "idle", math.floor(p86 * (v92 and v92.big and (v92.big.idleFps or 6) or 6)), -1);

        if v93 then
            WorldLandmark.Place(v91, v89, v90 + v93 / 2, v93, v93, p87 + 0.06 + 0.01);
            WorldLandmark.Style(v91, 0, 0);
        end;
    elseif v88.kind == "mystery" then
        if u25.gateHalo then
            WorldLandmark.Release(u25.gateHalo);
            u25.gateHalo = nil;
        end;

        if u25.gateTop then
            WorldLandmark.Release(u25.gateTop);
            u25.gateTop = nil;
        end;

        local v94 = math.floor(p86 * u6.LANDMARK_FPS) % 6;
        WorldLandmark.Look(v91, u6.LANDMARK_SHEET, Vector2.new(v94 * 64, 64), u6.LANDMARK_CELL);
        WorldLandmark.Tint(v91, Color3_new_ret);
        WorldLandmark.Place(v91, v89, v90 + TILE_SIZE_X, 2 * TILE_SIZE_X, 2 * TILE_SIZE_X, p87 + 0.06 + 0.01);
        WorldLandmark.Style(v91, 0, 0);
    elseif v88.kind == "campfire" then
        if u25.gateTop then
            WorldLandmark.Release(u25.gateTop);
            u25.gateTop = nil;
        end;

        local v95 = math.floor(p86 * u6.LANDMARK_FPS) % 6;
        WorldLandmark.Look(v91, u6.LANDMARK_SHEET, Vector2.new(v95 * 64, 0), u6.LANDMARK_CELL);
        WorldLandmark.Tint(v91, Color3_new_ret);
        WorldLandmark.Place(v91, v89, v90 + TILE_SIZE_X, 2 * TILE_SIZE_X, 2 * TILE_SIZE_X, p87 + 0.06 + 0.01);
        WorldLandmark.Style(v91, 0, 0);

        if not u25.gateHalo then
            u25.gateHalo = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06);
        end;

        if u25.gateHalo then
            WorldLandmark.Look(u25.gateHalo, u6.ORBIT_SHEET, u6.ORBIT_RECT, u6.ORBIT_SIZE);
            WorldLandmark.Tint(u25.gateHalo, u6.MINT);
            WorldLandmark.Place(u25.gateHalo, v89, v90 + 1.05 * TILE_SIZE_X, 2.5 * TILE_SIZE_X, 2.5 * TILE_SIZE_X, p87 + 0.06);
            WorldLandmark.Style(u25.gateHalo, p86 * 28 % 360, 0.42);
        end;
    elseif v88.kind == "chest" then
        local v96 = math.floor(p86 * u6.PEDESTAL_FPS) % 2;
        WorldLandmark.Look(v91, u6.LANDMARK_SHEET, Vector2.new(v96 * 64, 192), u6.LANDMARK_CELL);
        WorldLandmark.Tint(v91, Color3_new_ret);
        WorldLandmark.Place(v91, v89, v90 + TILE_SIZE_X, 2 * TILE_SIZE_X, 2 * TILE_SIZE_X, p87 + 0.06 + 0.01);
        WorldLandmark.Style(v91, 0, 0);

        if not u25.gateHalo then
            u25.gateHalo = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06);
        end;

        if u25.gateHalo then
            WorldLandmark.Look(u25.gateHalo, u6.ORBIT_SHEET, u6.ORBIT_RECT, u6.ORBIT_SIZE);
            WorldLandmark.Tint(u25.gateHalo, u6.GOLD);
            WorldLandmark.Place(u25.gateHalo, v89, v90 + 1.25 * TILE_SIZE_X, 2.4 * TILE_SIZE_X, 2.4 * TILE_SIZE_X, p87 + 0.06);
            WorldLandmark.Style(u25.gateHalo, p86 * 34 % 360, 0.36);
        end;

        if not u25.gateTop then
            u25.gateTop = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06 + 0.02);
        end;

        if u25.gateTop then
            local v97 = math.sin(p86 * 3) * 0.1 * TILE_SIZE_X;
            WorldLandmark.Look(u25.gateTop, u6.ICON_SHEET, Vector2.new(96, 32), Vector2.new(32, 32));
            WorldLandmark.Tint(u25.gateTop, Color3_new_ret);
            WorldLandmark.Place(u25.gateTop, v89, v90 + 1.38 * TILE_SIZE_X + v97, 1.05 * TILE_SIZE_X, 1.05 * TILE_SIZE_X, p87 + 0.06 + 0.02);
            WorldLandmark.Style(u25.gateTop, 0, 0);
        end;
    else
        if u25.gateHalo then
            WorldLandmark.Release(u25.gateHalo);
            u25.gateHalo = nil;
        end;

        if u25.gateTop then
            WorldLandmark.Release(u25.gateTop);
            u25.gateTop = nil;
        end;

        itemLookLandmark(v91, u18[v88.kind] or 120);
        WorldLandmark.Place(v91, v89, v90 + TILE_SIZE_X / 2, TILE_SIZE_X, TILE_SIZE_X, p87 + 0.06 + 0.01);
        WorldLandmark.Style(v91, 0, 0);
    end;

    local v98 = u15 and u15.theme;

    if v98 == "garden" or v98 == "void" then
        local v99 = math.floor(p86 * u6.TREE_FPS) % 6;

        if not u25.treeL then
            u25.treeL = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06);
        end;

        if not u25.treeR then
            u25.treeR = WorldLandmark.Acquire(u6.landmarkLayer, p87 + 0.06);
        end;

        if u25.treeL then
            WorldLandmark.Look(u25.treeL, u6.LANDMARK_SHEET, Vector2.new(v99 * 64, 128), u6.LANDMARK_CELL);
            WorldLandmark.Tint(u25.treeL, Color3_new_ret);
            WorldLandmark.Place(u25.treeL, (v88.x - 3) * TILE_SIZE_X, v90 + TILE_SIZE_X, 2 * TILE_SIZE_X, 2 * TILE_SIZE_X, p87 + 0.06);
            WorldLandmark.Style(u25.treeL, 0, 0);
        end;

        if u25.treeR then
            WorldLandmark.Look(u25.treeR, u6.LANDMARK_SHEET, Vector2.new((v99 + 3) % 6 * 64, 128), u6.LANDMARK_CELL);
            WorldLandmark.Tint(u25.treeR, Color3_new_ret);
            WorldLandmark.Place(u25.treeR, (v88.x + 3) * TILE_SIZE_X, v90 + TILE_SIZE_X, 2 * TILE_SIZE_X, 2 * TILE_SIZE_X, p87 + 0.06);
            WorldLandmark.Style(u25.treeR, 0, 0);
        end;
    else
        if u25.treeL then
            WorldLandmark.Release(u25.treeL);
            u25.treeL = nil;
        end;

        if u25.treeR then
            WorldLandmark.Release(u25.treeR);
            u25.treeR = nil;
        end;
    end;
end;

function u25.dirTag(p100: number, p101: number) -- Line: 615
    if math.sqrt(p100 * p100 + p101 * p101) < 3.5 then
        return "HERE";
    end;

    local math_abs_ret = math.abs(p100);
    local math_abs_ret2 = math.abs(p101);

    return math_abs_ret * 1.8 < math_abs_ret2 and (p101 > 0 and "^" or "v") or (math_abs_ret2 * 1.8 < math_abs_ret and (p100 > 0 and "-->" or "<--") or (p101 > 0 and (p100 > 0 and "/^" or "\\^") or (p100 > 0 and "\\v" or "/v")));
end;

function u25.updateWayfinder(p102: number, p103: number, p104: number) -- Line: 630
    -- upvalues: u15 (ref), u25 (copy), LocalPlayer (copy), PlayerGui (copy), TILE_SIZE_X (copy), u8 (copy), u6 (copy), u14 (copy), u47 (ref), Color3_new_ret (copy)
    local v105 = u15;

    if not v105 then
        if u25.wayGui then
            u25.wayGui.Enabled = false;
        end;

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if not Character or PlayerGui:GetAttribute("PetBattleCamera") == true then
        if u25.wayGui then
            u25.wayGui.Enabled = false;
        end;

        return;
    end;

    local v106 = Character.Position.X / TILE_SIZE_X;
    local v107 = Character.Position.Y / TILE_SIZE_X;
    local CYAN_RIM = u25.CYAN_RIM;
    local v108 = 0;
    local v109 = (1 / 0);
    local v110 = nil;
    local v111 = nil;
    local v112 = "";

    for _, v in pairs(u8) do
        v108 = v108 + 1;
        local v113 = position(v, p103);
        local y = v.y;
        local v114 = (v113 - v106) * (v113 - v106) + (y - v107) * (y - v107);

        if v114 < v109 then
            v111 = y;
            v110 = v113;
            v109 = v114;
        end;
    end;

    if v108 > 0 then
        v112 = string.format("Defeat %d enem%s", v108, v108 == 1 and "y" or "ies");
        CYAN_RIM = u25.GOLD_RIM;
    elseif typeof(v105.gate) == "table" then
        local gate = v105.gate;
        v110 = gate.x;
        v111 = gate.y + 0.6;

        if gate.kind == "enemy" then
            v112 = v105.kind == "boss" and "Boss Ahead" or "Defeat Guardian";
            CYAN_RIM = u25.BOSS_RIM;
        else
            v112 = u25.GATE_LABEL[gate.kind] or "Objective";

            if gate.kind == "chest" then
                CYAN_RIM = u25.GOLD_RIM;
            else
                CYAN_RIM = u6.MINT;
            end;
        end;
    else
        for _, v in ipairs(u14) do
            if v.open then
                local v115 = v.x + 0.5;
                local v116 = v.y + 1.2;
                local v117 = (v115 - v106) * (v115 - v106) + (v116 - v107) * (v116 - v107);

                if v117 < v109 then
                    v111 = v116;
                    v110 = v115;
                    v109 = v117;
                end;
            end;
        end;

        if v110 ~= nil then
            CYAN_RIM = u25.CYAN_RIM;
            v112 = "Enter Portal";
        end;
    end;

    local v118 = tonumber(v105.room) or 1;

    if v110 == nil or v111 == nil then
        if u25.wayGui then
            u25.wayGui.Enabled = false;
        end;
    else
        local v119 = v110 - v106;
        local v120 = v111 - v107;
        local math_sqrt_ret = math.sqrt(v119 * v119 + v120 * v120);
        local v121 = u25.dirTag(v119, v120);
        local string_format_ret = string.format("Room %d · %s  [%s]", v118, v112, v121);

        if u25.chipText ~= string_format_ret then
            u25.chipText = string_format_ret;

            if u47 then
                u47.Text = string_format_ret;
                u47.TextColor3 = Color3_new_ret;
            end;
        end;

        if math_sqrt_ret > 4.5 then
            if not u25.wayPart then
                local Part = Instance.new("Part");
                Part.Name = "RiftWayfinder";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Transparency = 1;
                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                Part.Parent = workspace;
                local BillboardGui = Instance.new("BillboardGui");
                BillboardGui.Name = "WayfinderGui";
                BillboardGui.Size = UDim2.fromOffset(64, 22);
                BillboardGui.AlwaysOnTop = true;
                BillboardGui.LightInfluence = 0;
                BillboardGui.Adornee = Part;
                BillboardGui.Parent = Part;
                local Frame = Instance.new("Frame");
                Frame.BackgroundColor3 = u25.STRIP_BG;
                Frame.BackgroundTransparency = 0.24;
                Frame.BorderSizePixel = 0;
                Frame.Size = UDim2.fromScale(1, 1);
                Frame.ZIndex = 2;
                Frame.Parent = BillboardGui;
                u25.wayBorders = u25.makeHairline(Frame, u25.GOLD_RIM, 0.2, 3);
                local TextLabel = Instance.new("TextLabel");
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = u6.FONT;
                TextLabel.TextSize = 11;
                TextLabel.TextColor3 = u25.GOLD_RIM;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.Size = UDim2.fromScale(1, 1);
                TextLabel.ZIndex = 4;
                TextLabel.Parent = Frame;
                u25.wayPart = Part;
                u25.wayGui = BillboardGui;
                u25.wayLbl = TextLabel;
            end;

            local v122 = math.sin(p102 * 4) * 0.14;
            u25.wayPart.Position = Vector3.new((v106 + v119 / math_sqrt_ret * 1.85) * TILE_SIZE_X, (v107 + 0.55 + v120 / math_sqrt_ret * 1.55 + v122) * TILE_SIZE_X, p104 + 0.22);
            u25.wayLbl.Text = string.format("%s %d", v121, (math.floor(math_sqrt_ret + 0.5)));
            u25.wayLbl.TextColor3 = CYAN_RIM;

            if u25.wayBorders then
                for _, v in ipairs(u25.wayBorders) do
                    v.BackgroundColor3 = CYAN_RIM;
                end;
            end;

            u25.wayGui.Enabled = true;

            return;
        end;

        if u25.wayGui then
            u25.wayGui.Enabled = false;
        end;
    end;
end;

local function _(p123: table, p124: number) -- Line: 771
    if p123.dur <= 0 then
        return p123.x1;
    end;

    return p123.x0 + (p123.x1 - p123.x0) * math.clamp((p124 - p123.t0) / p123.dur, 0, 1);
end;

local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);

local function showAlert(p125: table?, p126: number, p127: number, p128: number) -- Line: 779
    -- upvalues: u13 (ref), Font_new_ret (copy), u9 (ref), TileMath (copy)
    if not (p125 and (p125.alertAt and p128 - p125.alertAt <= 0.7)) then
        return false;
    end;

    if not u13 then
        local Part = Instance.new("Part");
        Part.Name = "RiftAlert";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Parent = workspace;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromOffset(40, 48);
        BillboardGui.AlwaysOnTop = true;
        BillboardGui.LightInfluence = 0;
        BillboardGui.Adornee = Part;
        BillboardGui.Parent = Part;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.FontFace = Font_new_ret;
        TextLabel.Text = "!";
        TextLabel.TextScaled = true;
        TextLabel.TextColor3 = Color3.fromRGB(255, 214, 72);
        TextLabel.TextStrokeColor3 = Color3.fromRGB(60, 20, 10);
        TextLabel.TextStrokeTransparency = 0.78;
        TextLabel.Parent = BillboardGui;
        u13 = Part;
        u9 = BillboardGui;
    end;

    local v129 = p128 - p125.alertAt;
    local v130 = TileMath.PlaneZ() + 0.2;
    u13.Position = Vector3.new(p126, p127 + 0.6 + (v129 >= 0.15 and 1 or v129 / 0.15) * 0.5, v130);
    u9.Enabled = true;

    return true;
end;

local function drawMonsters(p131: number, p132: number, p133: number, p134: number, p135: number) -- Line: 816
    -- upvalues: u8 (copy), TILE_SIZE_X (copy), WorldSprites (copy), u4 (copy), PetSprites (copy), enemyLook (copy), showAlert (copy), u9 (ref)
    local v136 = false;

    for _, v in pairs(u8) do
        local v137;

        if v.dur <= 0 then
            v137 = v.x1;
        else
            v137 = v.x0 + (v.x1 - v.x0) * math.clamp((p132 - v.t0) / v.dur, 0, 1);
        end;

        local v138 = v137 * TILE_SIZE_X;
        local v139 = (v.y - 0.5) * TILE_SIZE_X;

        if v.flying then
            v139 = v139 + (0.4 * TILE_SIZE_X + math.sin(p131 * 3 + v.phase) * 0.12 * TILE_SIZE_X);
        end;

        if math.abs(v138 - p134) > 80 and true or math.abs(v139 - p135) > 50 then
            local sprite = v.sprite;

            if sprite then
                WorldSprites.Release(sprite);
            end;

            v.sprite = nil;
        else
            if not v.sprite then
                v.sprite = WorldSprites.Acquire(u4, p133 + 0.1, 2);
            end;

            local sprite = v.sprite;

            if sprite then
                local v140;

                if v.dur > 0 then
                    v140 = p132 < v.t0 + v.dur;
                else
                    v140 = false;
                end;

                local v141 = PetSprites[v.id];
                local v142 = enemyLook(sprite, v.id, v140 and "walk" or "idle", math.floor(p131 * (v140 and (v.state == 2 and 12 or 8) or (v141 and v141.big and (v141.big.idleFps or 6) or 6)) + v.phase), v.facing);

                if v142 then
                    WorldSprites.Place(sprite, v138, v139 + v142 / 2, v142, v142);
                    WorldSprites.Style(sprite, 0, 0);

                    if not v136 and showAlert(v, v138, v139 + v142, p131) then
                        v136 = true;
                    end;
                end;
            end;
        end;
    end;

    if not v136 and u9 then
        u9.Enabled = false;
    end;
end;

local function busy() -- Line: 844
    -- upvalues: u15 (ref), u14 (copy), u10 (ref), u6 (copy)
    return (u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD;
end;

local function step() -- Line: 848
    -- upvalues: u15 (ref), u14 (copy), u10 (ref), u6 (copy), u11 (ref), RunService (copy), TileMath (copy), drawPortals (copy), drawGate (copy), u8 (copy), WorldSprites (copy), u5 (copy), u4 (copy), drawMonsters (copy), u25 (copy)
    local os_clock_ret = os.clock();

    if u15 == nil and #u14 <= 0 and u10 ~= u6.WORLD then
        if u11 then
            u11 = false;
            RunService:UnbindFromRenderStep("RiftRoomPresentation");
        end;

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local X = workspace_CurrentCamera.CFrame.Position.X;
    local Y = workspace_CurrentCamera.CFrame.Position.Y;
    local v143 = TileMath.PlaneZ();
    drawPortals(os_clock_ret, v143);
    drawGate(os_clock_ret, v143);
    u6.step(os_clock_ret, v143);

    if next(u8) ~= nil and WorldSprites.Due(u5, os_clock_ret, WorldSprites.Interval()) then
        WorldSprites.Fit(u4);
        drawMonsters(os_clock_ret, workspace:GetServerTimeNow(), v143, X, Y);
    end;

    u25.updateWayfinder(os_clock_ret, workspace:GetServerTimeNow(), v143);
end;

local function updateStepping() -- Line: 873
    -- upvalues: u15 (ref), u14 (copy), u10 (ref), u6 (copy), u11 (ref), RunService (copy), step (copy)
    if ((u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD) and not u11 then
        u11 = true;
        RunService:BindToRenderStep("RiftRoomPresentation", Enum.RenderPriority.Camera.Value + 2, step);
    end;
end;

script.Destroying:Connect(function() -- Line: 881
    -- upvalues: u11 (ref), RunService (copy), u6 (copy)
    if u11 then
        u11 = false;
        RunService:UnbindFromRenderStep("RiftRoomPresentation");
    end;

    u6.WorldLandmark.Clear(u6.landmarkLayer);
end);

function u6.comma(p144: number) -- Line: 892
    local math_max_ret = math.max(0, p144);
    local math_floor_ret = math.floor(math_max_ret);
    local v145 = tostring(math_floor_ret);
    local v146;

    repeat
        v145, v146 = string.gsub(v145, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v146 == 0;

    return v145;
end;

function u6.decodeRgb(p147) -- Line: 901
    if typeof(p147) ~= "number" or (p147 < 0 or (p147 >= 16777215 or p147 % 1 ~= 0)) then
        return nil;
    end;

    local Color3_fromRGB = Color3.fromRGB;
    local bit32_rshift_ret = bit32.rshift(p147, 16);
    local bit32_rshift_ret2 = bit32.rshift(p147, 8);

    return Color3_fromRGB(bit32_rshift_ret, bit32.band(bit32_rshift_ret2, 255), (bit32.band(p147, 255)));
end;

function u6.solid(p148: userdata, p149: string, p150, p151: number?, p152: number?) -- Line: 906
    local Frame = Instance.new("Frame");
    Frame.Name = p149;
    Frame.BackgroundColor3 = p150;
    Frame.BackgroundTransparency = p152 or 0;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p151 or 2;
    Frame.Parent = p148;

    return Frame;
end;

function u6.boxShell(p153: userdata, p154: string, p155, p156: number, p157: number, p158: boolean?) -- Line: 917
    -- upvalues: u6 (copy), GameConsole (copy)
    local v159;

    if p158 then
        v159 = u6.StarlightChrome.Box("ImageLabel", p153, p154, "starlight", p155, p156);
    else
        v159 = GameConsole.Box("ImageLabel", p153, p154, p155, p156);
    end;

    v159.ZIndex = p157;
    local ChatFill = v159:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = p157;

    return v159, ChatFill;
end;

function u6.label(p160: userdata, p161: string, p162: string, p163: number, p164, p165: number, p166: boolean) -- Line: 928
    -- upvalues: u6 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p161;
    TextLabel.BackgroundTransparency = 1;
    local v167;

    if p166 then
        v167 = u6.FONT;
    else
        v167 = u6.BODY;
    end;

    TextLabel.FontFace = v167;
    TextLabel.Text = p162;
    TextLabel.TextSize = p163;
    TextLabel.TextColor3 = p164;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p165;
    TextLabel.Parent = p160;

    if p166 then
        u6.Chrome.Shadow(TextLabel);

        return TextLabel;
    end;

    TextLabel.TextStrokeTransparency = 1;

    return TextLabel;
end;

function u6.drawIcon(p168: userdata, p169: string, p170: number, p171: number, p172) -- Line: 948
    -- upvalues: u6 (copy)
    local v173, v174 = u6.RiftRankConfig.IconRect(p169);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon_" .. p169;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u6.ICON_SHEET;
    ImageLabel.ImageRectOffset = v173;
    ImageLabel.ImageRectSize = v174;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;

    if p172 then
        ImageLabel.ImageColor3 = p172;
    end;

    ImageLabel.Size = UDim2.fromOffset(p170, p170);
    ImageLabel.ZIndex = p171;
    ImageLabel.Parent = p168;

    return ImageLabel;
end;

function u6.drawBadge(p175: userdata, p176: number, p177: number, p178: number) -- Line: 965
    -- upvalues: u6 (copy)
    local v179, v180 = u6.RiftRankConfig.BadgeRect(p176);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Badge";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u6.BADGE_SHEET;
    ImageLabel.ImageRectOffset = v179;
    ImageLabel.ImageRectSize = v180;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p177, p177);
    ImageLabel.ZIndex = p178;
    ImageLabel.Parent = p175;

    return ImageLabel;
end;

function u6.makePlaque(p181: userdata, p182: number, p183: number, p184: number, p185: number, p186: string, p187: string?, p188, p189: string?, p190, p191: boolean?, p192, p193) -- Line: 981
    -- upvalues: TILE_SIZE_X (copy), TileMath (copy), u6 (copy)
    local math_max_ret = math.max(p185, p187 and 60 or 48);
    local Part = Instance.new("Part");
    Part.Name = "Plaque_" .. p186;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local v194 = TileMath.PlaneZ() + 0.09;
    Part.Position = Vector3.new(p182 * TILE_SIZE_X, p183 * TILE_SIZE_X, v194);
    Part.Parent = p181;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(p184, math_max_ret);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.MaxDistance = 120;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local v195, v196 = u6.boxShell(BillboardGui, "TagBox", p190, 0.06, 1, p191);
    v195.Size = UDim2.fromScale(1, 1);
    local v197;

    if p189 then
        local v198 = u6.solid(v196, "IconWell", u6.INSET, 2);
        v198.AnchorPoint = Vector2.new(0, 0.5);
        v198.Position = UDim2.new(0, 8, 0.5, 0);
        v198.Size = UDim2.fromOffset(32, 32);
        local v199 = u6.drawIcon(v198, p189, 26, 4, p192);
        v199.AnchorPoint = Vector2.new(0.5, 0.5);
        v199.Position = UDim2.fromScale(0.5, 0.5);
        v197 = 50;
    else
        v197 = 10;
    end;

    local v200 = u6.label(v196, "T", p186, 14, p193 or u6.WHITE, 4, true);
    local v201;

    if p189 then
        v201 = Enum.TextXAlignment.Left;
    else
        v201 = Enum.TextXAlignment.Center;
    end;

    v200.TextXAlignment = v201;
    v200.TextTruncate = Enum.TextTruncate.AtEnd;

    if not p187 then
        v200.Position = UDim2.new(0, v197, 0, 0);
        v200.Size = UDim2.new(1, -(v197 + 8), 1, 0);

        return BillboardGui;
    end;

    v200.Position = UDim2.new(0, v197, 0.5, -16);
    v200.Size = UDim2.new(1, -(v197 + 8), 0, 18);
    local v202 = u6.label(v196, "S", p187, 11, p188, 4, false);
    local v203;

    if p189 then
        v203 = Enum.TextXAlignment.Left;
    else
        v203 = Enum.TextXAlignment.Center;
    end;

    v202.TextXAlignment = v203;
    v202.TextTruncate = Enum.TextTruncate.AtEnd;
    v202.Position = UDim2.new(0, v197, 0.5, 3);
    v202.Size = UDim2.new(1, -(v197 + 8), 0, 15);

    return BillboardGui;
end;

function u6.applyStatuePose(p204: any, p205: number, p206: boolean?) -- Line: 1037
    -- upvalues: u6 (copy)
    local ReducedMotionEnabled = u6.GuiService.ReducedMotionEnabled;
    local v207;

    if p204.wingDef then
        v207 = ReducedMotionEnabled and 0 or math.floor(p205 * (p204.wingDef.fps or 8)) % (p204.wingDef.frames or 4);
    else
        v207 = nil;
    end;

    local v208;

    if ReducedMotionEnabled then
        v208 = false;
    else
        v208 = (p205 + p204.place * 1.37) % 4.6 < 0.14;
    end;

    if not (p206 or (v207 ~= p204.lastWing or v208 ~= p204.lastBlink)) then
        return;
    end;

    p204.lastWing = v207;
    p204.lastBlink = v208;
    pcall(p204.rig.ApplyPose, p204.rig, {
        state = "Idle",
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        facing = p204.facing,
        blinking = v208,
        wingFrame = v207,
        target = Vector2.zero,
        jitter = Vector2.zero,
        hairColor = p204.hairColor,
        eyeColor = p204.eyeColor
    });

    if p206 then
        pcall(p204.rig.FlushShadow, p204.rig);
    end;
end;

function u6.applyLeadPetFrame(p209: any, p210: number, p211: boolean) -- Line: 1065
    local spec = p209.spec;
    local img = p209.img;
    local facing = p209.facing;
    local big = spec.big;

    if big then
        local v212 = big.cellSize or 64;
        local v213 = big.idle or big.walk;
        local math_max_ret = math.max(1, v213.frames or 1);
        local v214 = p211 and 0 or math.floor(p210 * (big.idleFps or 8) + p209.phase) % math_max_ret;
        local v215 = v213.x + v214 * v212;

        if facing < 0 then
            img.ImageRectOffset = Vector2.new(v215 + v212, v213.y);
            img.ImageRectSize = Vector2.new(-v212, v212);

            return;
        end;

        img.ImageRectOffset = Vector2.new(v215, v213.y);
        img.ImageRectSize = Vector2.new(v212, v212);

        return;
    end;

    local sheet = spec.sheet;

    if not sheet then
        local v216 = 0;

        if not p211 then
            if spec.flying then
                v216 = math.floor(p210 * 8 + p209.phase) % 3;
            else
                v216 = spec.chew and (math.floor(p210 * 2 + p209.phase) % 4 == 0 and 4 or 0) or v216;
            end;
        end;

        local v217 = spec.x + v216 * 32;

        if facing < 0 then
            img.ImageRectOffset = Vector2.new(v217 + 32, spec.y);
            img.ImageRectSize = Vector2.new(-32, 32);

            return;
        end;

        img.ImageRectOffset = Vector2.new(v217, spec.y);
        img.ImageRectSize = Vector2.new(32, 32);

        return;
    end;

    local v218 = sheet.stand or sheet.move;
    local v219, v220;

    if v218 and (v218.keys and #v218.keys > 0) then
        local v221 = v218.keys[1];

        if not p211 and (v218.period or 0) > 0 then
            local v222 = (p210 * 1000 + p209.phase * 180) % v218.period;

            for i = #v218.keys, 1, -1 do
                if v218.keys[i][1] <= v222 then
                    v221 = v218.keys[i];
                    break;
                end;

                local _ = i;
            end;
        end;

        v219 = v221[2] or 0;
        v220 = v221[3] or 0;
    else
        v219 = 0;
        v220 = 0;
    end;

    local v223 = v219 * 32;
    local v224 = v220 * 32;

    if facing < 0 then
        img.ImageRectOffset = Vector2.new(v223 + 32, v224);
        img.ImageRectSize = Vector2.new(-32, 32);

        return;
    end;

    img.ImageRectOffset = Vector2.new(v223, v224);
    img.ImageRectSize = Vector2.new(32, 32);
end;

function u6.pedestalLayout(p225) -- Line: 1131
    -- upvalues: TILE_SIZE_X (copy)
    local v226 = p225.place == 1 and 2.75 or 2.05;
    local v227 = (v226 * 0.46875 + 3.5) * TILE_SIZE_X;

    return v226 * TILE_SIZE_X, v227, v227 + 0.5 * TILE_SIZE_X;
end;

function u6.attachLeadPet(p228: userdata, p229: any, p230: any, p231: number, p232: number) -- Line: 1142
    -- upvalues: PetSprites (copy), TILE_SIZE_X (copy), AssetImages (copy), u6 (copy)
    if typeof(p230) ~= "number" then
        return nil;
    end;

    local math_floor_ret = math.floor(p230);
    local v233 = PetSprites[math_floor_ret];

    if not v233 or v233.legendary then
        return nil;
    end;

    local v234 = (p229.x + (p229.place == 2 and 1 or -1) * 0.88) * TILE_SIZE_X;
    local v235 = p232 + 0.65 * TILE_SIZE_X;
    local Part = Instance.new("Part");
    Part.Name = "ChampionLeadPet_" .. tostring(p229.place);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Position = Vector3.new(v234, v235, p231 + 0.095);
    Part.Parent = p228;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromScale(TILE_SIZE_X * 1.15, TILE_SIZE_X * 1.15);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 120;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "LeadPetSprite";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;

    if v233.big then
        ImageLabel.Image = AssetImages.Get(v233.big.sheet);
    elseif v233.sheet then
        ImageLabel.Image = AssetImages.Get(v233.sheet.sheet);
    else
        ImageLabel.Image = u6.PET_SHEET;

        if v233.rainbow then
            pcall(u6.ItemTint.TrackRainbow, ImageLabel, 2);
        elseif v233.tint then
            ImageLabel.ImageColor3 = v233.tint;
        end;
    end;

    ImageLabel.Parent = BillboardGui;
    local v236 = {
        nextAt = 0,
        part = Part,
        img = ImageLabel,
        spec = v233,
        baseX = v234,
        baseY = v235,
        facing = p229.facing or (p229.place == 2 and 1 or -1),
        phase = p229.place * 1.4 + math_floor_ret % 7 * 0.5
    };
    u6.applyLeadPetFrame(v236, os.clock(), u6.GuiService.ReducedMotionEnabled);

    return v236;
end;

function u6.clearStartPlaque() -- Line: 1202
    -- upvalues: u6 (copy)
    if u6.startFolder then
        u6.startFolder:Destroy();
        u6.startFolder = nil;
    end;
end;

function u6.syncStartPlaque(p237: boolean) -- Line: 1209
    -- upvalues: u6 (copy), RiftConfig (copy)
    u6.clearStartPlaque();

    if not p237 then
        return;
    end;

    local HUB_PORTAL = RiftConfig.HUB_PORTAL;
    local Folder = Instance.new("Folder");
    Folder.Name = "StarlightStartPlaque";
    Folder.Parent = workspace;
    u6.startFolder = Folder;
    u6.makePlaque(Folder, HUB_PORTAL.x + 0.5, HUB_PORTAL.y + 2.8, 188, 62, "STARLIGHT", "Rift Observatory", u6.CYAN, "rift_gate", u6.FILL_GATE, false, nil, u6.GOLD);
end;

function u6.formatSeasonCountdown(p238: number) -- Line: 1224
    if p238 <= 0 then
        return "";
    end;

    local v239 = p238 - os.time();
    local math_floor_ret = math.floor(v239);

    if math_floor_ret <= 0 then
        return "Season rolling over...";
    end;

    local v240 = math_floor_ret // 86400;
    local v241 = math_floor_ret % 86400 // 3600;

    if v240 > 0 then
        return string.format("Resets in %dd %dh", v240, v241);
    end;

    return string.format("Resets in %dh %dm", v241, math_floor_ret % 3600 // 60);
end;

function u6.clear() -- Line: 1237
    -- upvalues: u6 (copy)
    u6.boardCountdownLbl = nil;
    u6.boardSeasonEndsAt = 0;

    for _, v in ipairs(u6.sprites) do
        u6.WorldLandmark.Release(v);
    end;

    table.clear(u6.sprites);

    for _, v in ipairs(u6.statues) do
        pcall(v.rig.Destroy, v.rig);
    end;

    table.clear(u6.statues);

    if u6.folder then
        u6.folder:Destroy();
        u6.folder = nil;
    end;
end;

function u6.buildRankBoard(p242: userdata, p243: any) -- Line: 1252
    -- upvalues: u6 (copy), TILE_SIZE_X (copy), TileMath (copy), LocalPlayer (copy)
    local RiftRankConfig = u6.RiftRankConfig;
    local data = u6.data;
    local v244 = RiftRankConfig.SeasonAt();
    local v245;

    if data and (typeof(data.seasonLabel) == "string" and data.seasonLabel ~= "") then
        v245 = data.seasonLabel;
    else
        v245 = v244.label;
    end;

    local v246;

    if data and (typeof(data.seasonEndsAt) == "number" and data.seasonEndsAt > 0) then
        v246 = data.seasonEndsAt;
    else
        v246 = v244.endsAt;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StarlightRankBoard";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local v247 = p243.x * TILE_SIZE_X;
    local v248 = (p243.y + 3.55) * TILE_SIZE_X;
    local v249 = TileMath.PlaneZ() + 0.09;
    Part.Position = Vector3.new(v247, v248, v249);
    Part.Parent = p242;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(284, 304);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.MaxDistance = 120;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Adornee = Part;
    BillboardGui.Parent = Part;
    local v250, v251 = u6.boxShell(BillboardGui, "Board", u6.STAR_CARD, 0.05, 1, true);
    v250.Size = UDim2.fromScale(1, 1);
    local v252 = u6.solid(v251, "HeaderWell", u6.STAR_WELL, 2);
    v252.Position = UDim2.fromOffset(8, 6);
    v252.Size = UDim2.new(1, -16, 0, 32);
    u6.drawIcon(v252, "champion_crown", 20, 4).Position = UDim2.fromOffset(8, 6);
    local v253 = u6.drawIcon(v252, "champion_crown", 20, 4);
    v253.AnchorPoint = Vector2.new(1, 0);
    v253.Position = UDim2.new(1, -8, 0, 6);
    local v254 = u6.label(v252, "Head", string.upper(v245) .. " ASTRAL BOARD", 12, u6.GOLD, 4, true);
    v254.TextXAlignment = Enum.TextXAlignment.Center;
    v254.TextTruncate = Enum.TextTruncate.AtEnd;
    v254.Position = UDim2.fromOffset(30, 2);
    v254.Size = UDim2.new(1, -60, 0, 16);
    local v255 = u6.formatSeasonCountdown(v246);
    local v256 = u6.label(v252, "Sub", v255 == "" and "TOP 10 RIFT TACTICIANS" or v255, 9, u6.MUTED, 4, false);
    v256.TextXAlignment = Enum.TextXAlignment.Center;
    v256.Position = UDim2.fromOffset(30, 18);
    v256.Size = UDim2.new(1, -60, 0, 12);
    u6.boardCountdownLbl = v256;
    u6.boardSeasonEndsAt = v246;
    u6.nextBoardTick = os.clock() + 1;
    local v257 = u6.solid(v251, "Cols", u6.INSET, 2);
    v257.Position = UDim2.fromOffset(8, 41);
    v257.Size = UDim2.new(1, -16, 0, 16);
    local v258 = u6.label(v257, "C1", "#", 10, u6.MUTED, 3, true);
    v258.Position = UDim2.fromOffset(6, 0);
    v258.Size = UDim2.fromOffset(22, 16);
    local v259 = u6.label(v257, "C2", "PLAYER", 10, u6.MUTED, 3, true);
    v259.Position = UDim2.fromOffset(50, 0);
    v259.Size = UDim2.fromOffset(130, 16);
    local v260 = u6.label(v257, "C3", "RP", 10, u6.MUTED, 3, true);
    v260.TextXAlignment = Enum.TextXAlignment.Right;
    v260.Position = UDim2.new(1, -62, 0, 0);
    v260.Size = UDim2.fromOffset(56, 16);
    local v261 = data and typeof(data.top10) == "table" and (data.top10 or {}) or {};

    for i = 1, 10 do
        local v262 = v261[i];
        local v263;

        if v262 then
            v263 = u6.PODIUM_FILLS[i];

            if not v263 then
                if i % 2 == 1 then
                    v263 = u6.WELL;
                else
                    v263 = u6.INSET;
                end;
            end;
        else
            v263 = u6.STAR_WELL;
        end;

        local v264 = u6.solid(v251, "Row_" .. tostring(i), v263, 2, v262 and 0 or 0.25);
        v264.Position = UDim2.fromOffset(8, (i - 1) * 20 + 60);
        v264.Size = UDim2.new(1, -16, 0, 18);
        local v265 = u6.PODIUM_TEXT[i] or u6.MUTED;
        local v266 = u6.label(v264, "Pos", "#" .. tostring(i), 11, v265, 4, true);
        v266.Position = UDim2.fromOffset(4, 0);
        v266.Size = UDim2.fromOffset(24, 18);
        local v267;

        if v262 then
            local v268 = tonumber(v262.rp) or 0;
            local v269 = RiftRankConfig.RankOf(v268, i);
            local v270;

            if typeof(v262.emblem) == "number" then
                v270 = v262.emblem;
            else
                v270 = v269.def.emblem;
            end;

            local TIER_COLORS = u6.TIER_COLORS;
            local v271;

            if typeof(v262.tier) == "number" then
                v271 = v262.tier;
            else
                v271 = v269.def.tier;
            end;

            local v272 = TIER_COLORS[v271] or v269.def.color;
            u6.drawBadge(v264, v270, 18, 4).Position = UDim2.fromOffset(28, 0);
            local v273 = u6.label(v264, "Nm", tostring(v262.name or "Stargazer"), 11, v272, 4, true);
            v273.TextTruncate = Enum.TextTruncate.AtEnd;
            v273.Position = UDim2.fromOffset(50, 0);
            v273.Size = UDim2.new(1, -114, 1, 0);
            local label = u6.label;
            local v274 = u6.comma(v268);

            if i > 3 then
                v265 = v272;
            end;

            local v275 = label(v264, "Rp", v274, 11, v265, 4, true);
            v275.TextXAlignment = Enum.TextXAlignment.Right;
            v275.Position = UDim2.new(1, -62, 0, 0);
            v275.Size = UDim2.fromOffset(58, 18);
            v267 = i;
        else
            local v276 = u6.label(v264, "Open", "- Open Rank Slot -", 10, u6.OPEN_SLOT, 3, false);
            v276.Position = UDim2.fromOffset(50, 0);
            v276.Size = UDim2.new(1, -58, 1, 0);
            v267 = i;
        end;
    end;

    if data then
        data = data.selfRow;
    end;

    local v277 = tonumber(LocalPlayer:GetAttribute(RiftRankConfig.ATTR_RP)) or 0;
    local v278 = tonumber(LocalPlayer:GetAttribute(RiftRankConfig.ATTR_TIER)) or 1;

    if data and typeof(data.rp) == "number" then
        v277 = data.rp;
    end;

    local v279;

    if data and (typeof(data.pos) == "number" and data.pos > 0) then
        v279 = data.pos;
    else
        v279 = nil;
    end;

    local v280 = RiftRankConfig.RankOf(v277, v279);
    local v281;

    if data and typeof(data.tier) == "number" then
        v281 = data.tier;
    else
        v281 = math.max(v278, v280.def.tier);
    end;

    local v282 = u6.TIER_COLORS[v281] or v280.def.color;
    local v283;

    if data and typeof(data.emblem) == "number" then
        v283 = data.emblem;
    elseif v281 >= 6 then
        v283 = RiftRankConfig.CELESTIAL_RANK.emblem;
    else
        v283 = v280.def.emblem;
    end;

    local v284;

    if data and (typeof(data.rankName) == "string" and data.rankName ~= "") then
        v284 = data.rankName;
    else
        local v285 = LocalPlayer:GetAttribute(RiftRankConfig.ATTR_RANK) or v280.def.name;
        v284 = tostring(v285);
    end;

    local v286 = u6.solid(v251, "Foot", u6.STAR_WELL, 3);
    v286.Position = UDim2.new(0, 8, 1, -36);
    v286.Size = UDim2.new(1, -16, 0, 30);
    local v287 = u6.solid(v286, "TierAccent", v282, 4);
    v287.Position = UDim2.fromOffset(0, 0);
    v287.Size = UDim2.new(1, 0, 0, 2);
    u6.drawBadge(v286, v283, 20, 4).Position = UDim2.fromOffset(6, 6);
    local v288;

    if v279 then
        v288 = string.format("You · #%d %s", v279, v284);
    else
        v288 = "You · " .. v284;
    end;

    local v289 = u6.label(v286, "F", v288, 11, u6.WHITE, 4, true);
    v289.Position = UDim2.fromOffset(30, 2);
    v289.Size = UDim2.new(1, -108, 1, -2);
    v289.TextTruncate = Enum.TextTruncate.AtEnd;
    local v290 = u6.label(v286, "RP", u6.comma(v277) .. " RP", 12, u6.GOLD, 4, true);
    v290.TextXAlignment = Enum.TextXAlignment.Right;
    v290.Position = UDim2.new(1, -78, 0, 2);
    v290.Size = UDim2.fromOffset(72, 28);
end;

function u6.rebuild() -- Line: 1404
    -- upvalues: u6 (copy), u10 (ref), TileMath (copy), TILE_SIZE_X (copy), PetSprites (copy)
    u6.clear();

    if u10 ~= u6.WORLD then
        return;
    end;

    local RiftRankConfig = u6.RiftRankConfig;
    local HUB_SPOTS = RiftRankConfig.HUB_SPOTS;
    local data = u6.data;
    local v291;

    if data and (typeof(data.season) == "string" and data.season ~= "") then
        v291 = data.season;
    else
        v291 = RiftRankConfig.SEASON;
    end;

    local v292 = tostring(v291);
    local Folder = Instance.new("Folder");
    Folder.Name = "StarlightHubVisuals";
    Folder.Parent = workspace;
    u6.folder = Folder;
    u6.makePlaque(Folder, HUB_SPOTS.mainDoor.x, HUB_SPOTS.mainDoor.y + 2.5, 204, 62, "Arrival Terrace", "Starlight Observatory", u6.CYAN, "star_rp", u6.FILL_ARRIVAL, false);
    u6.makePlaque(Folder, HUB_SPOTS.teamShrine.x, HUB_SPOTS.teamShrine.y + 2.65, 204, 62, "Team Shrine", "Tune Battle Team", u6.MINT, "team_shrine", u6.FILL_SHRINE, false);
    u6.makePlaque(Folder, HUB_SPOTS.oracle.x, HUB_SPOTS.oracle.y + 2.65, 216, 62, "Reactions Oracle", "15 Combos & Guide", u6.CYAN, "oracle_book", u6.FILL_ORACLE, false);
    u6.makePlaque(Folder, HUB_SPOTS.riftGate.x, HUB_SPOTS.riftGate.y + 3.9, 216, 64, "STARLIGHT RIFT", "Enter Rift Run", u6.GOLD, "rift_gate", u6.FILL_GATE, true);
    u6.buildRankBoard(Folder, HUB_SPOTS.rankBoard);
    local v293 = data and typeof(data.champions) == "table" and (data.champions or {}) or {};
    local v294 = {};

    for _, v in ipairs(v293) do
        if typeof(v) == "table" and typeof(v.place) == "number" then
            v294[v.place] = v;
        end;
    end;

    local v295 = TileMath.PlaneZ();

    for _, v in ipairs(HUB_SPOTS.champions) do
        local v296 = v294[v.place];
        local v297 = v.place == 1;
        local v298;

        if v297 then
            v298 = u6.GOLD;
        elseif v.place == 2 then
            v298 = u6.SILVER;
        else
            v298 = u6.BRONZE;
        end;

        local v299;

        if v297 then
            v299 = u6.FILL_CHAMP1;
        elseif v.place == 2 then
            v299 = u6.FILL_CHAMP2;
        else
            v299 = u6.FILL_CHAMP3;
        end;

        local v300;

        if v297 then
            v300 = nil;
        elseif v.place == 2 then
            v300 = u6.SILVER;
        else
            v300 = u6.BRONZE;
        end;

        local _, _, v301 = u6.pedestalLayout(v);
        local v302 = not v296 and "Open Pedestal" or "#" .. tostring(v.place) .. "  " .. tostring(v296.name or "Champion");
        local v303;

        if v296 and v296.live then
            v303 = string.format("S%s · %s · %s RP", string.gsub(tostring(v296.season or v292), "r(%d+)$", " R%1"), tostring(v296.rankName or "Stardust III"), u6.comma(tonumber(v296.rp) or 0));
        else
            v303 = not v296 and "Push Ranked Rift!" or string.format("S%s Champ · %s", string.gsub(tostring(v296.season or "2.2"), "r(%d+)$", " R%1"), (tostring(v296.rankName or "Celestial")));
        end;

        u6.makePlaque(Folder, v.x, v.y + (v297 and 2.85 or 2.65), v297 and 196 or 172, v297 and 56 or 52, v302, v303, v298, v297 and "champion_crown" or "season_trophy", v299, v297, v300);

        if v296 then
            local Part = Instance.new("Part");
            Part.Name = "AstralChampion_" .. tostring(v.place);
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(0.2, 0.2, 0.2);
            Part.Position = Vector3.new(v.x * TILE_SIZE_X, v301, v295);
            Part.Parent = Folder;
            local v304 = u6.TopianRig.new(Part);
            local v305 = v.scale or (v297 and 1.18 or 1.05);
            v304:SetScale(v305);
            v304.gui.StudsOffsetWorldSpace = Vector3.new(0, v304.scaleLift, 0.09);
            v304.shadowGui.Enabled = true;
            local v306 = typeof(v296.outfit) ~= "table" and {} or v296.outfit;
            v304:SetSkinColor(tonumber(v306.skin) or 0);
            v304:EquipShirt(tonumber(v306.shirt) or 0);
            v304:EquipPants(tonumber(v306.pants) or 0);
            v304:EquipHat(tonumber(v306.hat) or 0);
            local v307 = tonumber(v306.back) or 0;
            v304:EquipBack(v307);
            v304:EquipFeet(tonumber(v306.feet) or 0);
            v304:EquipHair(tonumber(v306.hair) or 0);
            v304:EquipFaceItem(tonumber(v306.face) or 0);
            v304:EquipChest(tonumber(v306.chest) or 0);
            v304:EquipAnces(tonumber(v306.ances) or 0);
            local v308 = tonumber(v306.hand) or 0;

            if v308 > 0 and (not PetSprites[v308] or PetSprites[v308].big == nil) then
                v304:EquipHand(v308);
            end;

            local v309 = {
                lastWing = nil,
                lastBlink = nil,
                nextAt = 0,
                place = v.place,
                x = v.x,
                y = v.y,
                statueY = v301,
                facing = v.facing or (v.place == 2 and 1 or -1),
                scale = v305,
                rig = v304,
                part = Part,
                wingDef = u6.TopianRig.WingFor(v307),
                hairColor = u6.decodeRgb(v306.hairRgb),
                eyeColor = u6.decodeRgb(v306.eyeRgb),
                leadPet = u6.attachLeadPet(Folder, v, v306.leadPetId, v295, v301)
            };
            table.insert(u6.statues, v309);
            u6.applyStatuePose(v309, os.clock(), true);
        end;
    end;
end;

function u6.step(p310: number, u311: number) -- Line: 1525
    -- upvalues: u10 (ref), u6 (copy), TILE_SIZE_X (copy), Color3_new_ret (copy), AssetImages (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u2 (copy), LocalPlayer (copy), u1 (copy)
    if u10 ~= u6.WORLD then
        return;
    end;

    if u6.boardCountdownLbl and (u6.boardCountdownLbl.Parent and (u6.boardSeasonEndsAt > 0 and u6.nextBoardTick <= p310)) then
        u6.nextBoardTick = p310 + 1;
        local v312 = u6.formatSeasonCountdown(u6.boardSeasonEndsAt);

        if v312 ~= "" then
            u6.boardCountdownLbl.Text = v312;
        end;
    end;

    local WorldLandmark = u6.WorldLandmark;
    local RiftRankConfig = u6.RiftRankConfig;
    local HUB_SPOTS = RiftRankConfig.HUB_SPOTS;
    local ReducedMotionEnabled = u6.GuiService.ReducedMotionEnabled;
    local u313 = 0;

    local function nextSpr(p314: number) -- Line: 1540
        -- upvalues: u313 (ref), u6 (ref), WorldLandmark (copy), u311 (copy)
        u313 = u313 + 1;
        local v315 = u6.sprites[u313];

        if not v315 then
            v315 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + p314);
            u6.sprites[u313] = v315;
        end;

        return v315;
    end;

    local v316 = ReducedMotionEnabled and 0 or math.floor(p310 * 6) % 2;
    local v317 = ReducedMotionEnabled and 0 or math.floor(p310 * u6.LANDMARK_FPS) % 6;
    local LANDMARK_SHEET = u6.LANDMARK_SHEET;
    local v318 = string.find(LANDMARK_SHEET, "rbxassetid://", 1, true) ~= nil;

    if v318 then
        local v319 = TILE_SIZE_X * 2.45;
        local v320 = 0.6484375 * TILE_SIZE_X;

        for i, v in ipairs(u6.TREES) do
            local v321 = v[1] * TILE_SIZE_X;
            local v322 = v[2] * TILE_SIZE_X + v320;
            u313 = u313 + 1;
            local v323 = u6.sprites[u313];

            if not v323 then
                v323 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06);
                u6.sprites[u313] = v323;
            end;

            if v323 then
                local v324 = ReducedMotionEnabled and 0 or math.floor(p310 * u6.TREE_FPS + i * 1.1) % 6;
                WorldLandmark.Look(v323, LANDMARK_SHEET, Vector2.new(v324 * 64, 128), u6.LANDMARK_CELL);
                WorldLandmark.Tint(v323, Color3_new_ret);
                WorldLandmark.Place(v323, v321, v322, v319, v319, u311 + 0.06);
                WorldLandmark.Style(v323, 0, 0);
            end;
        end;
    end;

    local teamShrine = HUB_SPOTS.teamShrine;
    local v325 = TILE_SIZE_X * 2.25;
    local v326 = teamShrine.x * TILE_SIZE_X;
    local v327 = (teamShrine.y - 0.5 + 1.0546875) * TILE_SIZE_X;
    u313 = u313 + 1;
    local v328 = u6.sprites[u313];

    if not v328 then
        v328 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06);
        u6.sprites[u313] = v328;
    end;

    if v328 then
        local v329 = ReducedMotionEnabled and 0.55 or math.sin(p310 * 2.2) * 0.08 + 0.5;
        WorldLandmark.Look(v328, u6.ORBIT_SHEET, u6.ORBIT_RECT, u6.ORBIT_SIZE);
        WorldLandmark.Tint(v328, u6.MINT);
        WorldLandmark.Place(v328, v326, v327 + TILE_SIZE_X * 0.15, TILE_SIZE_X * 2.1, TILE_SIZE_X * 2.1, u311 + 0.06);
        WorldLandmark.Style(v328, ReducedMotionEnabled and 0 or p310 * 18 % 360, v329);
    end;

    if v318 then
        u313 = u313 + 1;
        local v330 = u6.sprites[u313];

        if not v330 then
            v330 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06999999999999999);
            u6.sprites[u313] = v330;
        end;

        if v330 then
            WorldLandmark.Look(v330, LANDMARK_SHEET, Vector2.new(v317 * 64, 0), u6.LANDMARK_CELL);
            WorldLandmark.Tint(v330, Color3_new_ret);
            WorldLandmark.Place(v330, v326, v327, v325, v325, u311 + 0.06 + 0.01);
            WorldLandmark.Style(v330, 0, 0);
        end;
    end;

    local oracle = HUB_SPOTS.oracle;
    local v331 = TILE_SIZE_X * 2.25;
    local v332 = oracle.x * TILE_SIZE_X;
    local v333 = (oracle.y - 0.5 + 1.0546875) * TILE_SIZE_X;
    u313 = u313 + 1;
    local v334 = u6.sprites[u313];

    if not v334 then
        v334 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06);
        u6.sprites[u313] = v334;
    end;

    if v334 then
        local v335 = ReducedMotionEnabled and 1 or math.sin(p310 * 2.4) * 0.06 + 1;
        local v336 = ReducedMotionEnabled and 0.54 or math.sin(p310 * 2.4) * 0.08 + 0.5;
        WorldLandmark.Look(v334, u6.ORBIT_SHEET, u6.ORBIT_RECT, u6.ORBIT_SIZE);
        WorldLandmark.Tint(v334, u6.CYAN);
        WorldLandmark.Place(v334, v332, v333 + TILE_SIZE_X * 0.12, TILE_SIZE_X * 2.05 * v335, TILE_SIZE_X * 2.05 * v335, u311 + 0.06);
        WorldLandmark.Style(v334, ReducedMotionEnabled and 0 or -p310 * 16 % 360, v336);
    end;

    if v318 then
        u313 = u313 + 1;
        local v337 = u6.sprites[u313];

        if not v337 then
            v337 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06999999999999999);
            u6.sprites[u313] = v337;
        end;

        if v337 then
            WorldLandmark.Look(v337, LANDMARK_SHEET, Vector2.new(v317 * 64, 64), u6.LANDMARK_CELL);
            WorldLandmark.Tint(v337, Color3_new_ret);
            WorldLandmark.Place(v337, v332, v333, v331, v331, u311 + 0.06 + 0.01);
            WorldLandmark.Style(v337, 0, 0);
        end;
    end;

    local riftGate = HUB_SPOTS.riftGate;
    local v338 = riftGate.x * TILE_SIZE_X;
    local v339 = (riftGate.y + 1.375) * TILE_SIZE_X;
    local v340 = AssetImages.Get("rift_portals.png");

    if not string.find(v340, "rbxassetid://", 1, true) then
        v340 = nil;
    end;

    u313 = u313 + 1;
    local v341 = u6.sprites[u313];

    if not v341 then
        v341 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06999999999999999);
        u6.sprites[u313] = v341;
    end;

    if v341 then
        if v340 then
            local v342 = ReducedMotionEnabled and 0 or math.floor(p310 * 8) % 6;
            WorldLandmark.Look(v341, v340, Vector2.new(v342 * 64, 576), Vector2.new(64, 96));
            WorldLandmark.Tint(v341, Color3_new_ret);
            WorldLandmark.Place(v341, v338, v339, TILE_SIZE_X * 2.5, TILE_SIZE_X * 3.75, u311 + 0.06 + 0.01);
            WorldLandmark.Style(v341, 0, 0);
        else
            WorldLandmark.Look(v341, u3, Vector2_new_ret, Vector2_new_ret2);
            WorldLandmark.Tint(v341, u2.rift);
            WorldLandmark.Place(v341, v338, v339, TILE_SIZE_X * 2.5, TILE_SIZE_X * 3.75, u311 + 0.06 + 0.01);
            WorldLandmark.Style(v341, 0, 0.3);
        end;
    end;

    local v343 = tonumber(LocalPlayer:GetAttribute(RiftRankConfig.ATTR_TIER)) or 1;
    local math_floor_ret = math.floor(v343);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 6);
    local v344 = tonumber(LocalPlayer:GetAttribute(RiftRankConfig.ATTR_RP)) or 0;
    local def = RiftRankConfig.RankOf(v344).def;
    local v345;

    if math_clamp_ret >= 6 then
        v345 = 18;
    else
        local math_max_ret = math.max(def.id + 1, math_clamp_ret * 3 - 1);
        v345 = math.clamp(math_max_ret, 2, 16);
    end;

    local v346 = u6.TIER_COLORS[math_clamp_ret] or def.color;

    for i = 1, v345 do
        local v347 = i / v345 * 3.141592653589793 * 2;

        if not ReducedMotionEnabled then
            v347 = p310 * 1.35 + v347;
        end;

        u313 = u313 + 1;
        local v348 = u6.sprites[u313];

        if not v348 then
            v348 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.08);
            u6.sprites[u313] = v348;
        end;

        local v349;

        if v348 then
            WorldLandmark.Look(v348, u6.FX_SHEET, Vector2.new((v316 + i) % 2 * 32 + 192, 128), u6.FX_CELL);
            WorldLandmark.Tint(v348, v346);
            WorldLandmark.Place(v348, v338 + math.cos(v347) * TILE_SIZE_X * 1.48, v339 + math.sin(v347) * TILE_SIZE_X * 1.88, TILE_SIZE_X * 0.54, TILE_SIZE_X * 0.54, u311 + 0.06 + 0.02);
            WorldLandmark.Style(v348, 0, 0.04);
            v349 = i;
        else
            v349 = i;
        end;
    end;

    local v350 = {};

    for _, v in ipairs(u6.statues) do
        v350[v.place] = true;
        local v351 = (v.place ~= 1 or ReducedMotionEnabled) and 0 or math.sin(p310 * 2.2 + v.place) * 1 * u1;

        if v.part and v.part.Parent then
            v.part.Position = Vector3.new(v.x * TILE_SIZE_X, v.statueY, u311);
        end;

        v.rig.gui.StudsOffsetWorldSpace = Vector3.new(0, v.rig.scaleLift + v351, 0.09);

        if v.nextAt <= p310 then
            v.nextAt = p310 + 0.125;
            u6.applyStatuePose(v, p310, false);
        end;

        local leadPet = v.leadPet;

        if leadPet and (leadPet.part and leadPet.part.Parent) then
            local v352 = ReducedMotionEnabled and 0 or math.sin(p310 * 2.4 + v.place * 1.3) * 0.1 * TILE_SIZE_X;
            leadPet.part.Position = Vector3.new(leadPet.baseX, leadPet.baseY + v352, u311 + 0.095);

            if leadPet.nextAt <= p310 then
                leadPet.nextAt = p310 + 0.1;
                u6.applyLeadPetFrame(leadPet, p310, ReducedMotionEnabled);
            end;
        end;
    end;

    for _, v in ipairs(HUB_SPOTS.champions) do
        local v353 = v.x * TILE_SIZE_X;
        local v354, v355, v356 = u6.pedestalLayout(v);
        local v357 = v.place == 1;
        local v358 = v350[v.place] == true;
        local v359;

        if v357 then
            v359 = u6.GOLD;
        elseif v.place == 2 then
            v359 = u6.SILVER;
        else
            v359 = u6.BRONZE;
        end;

        local v360 = ReducedMotionEnabled and 1 or math.sin(p310 * 2.6 + v.place) * 0.06 + 1;

        if v357 and v358 then
            u313 = u313 + 1;
            local v361 = u6.sprites[u313];

            if not v361 then
                v361 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06);
                u6.sprites[u313] = v361;
            end;

            if v361 then
                WorldLandmark.Look(v361, u6.ORBIT_SHEET, u6.ORBIT_RECT, u6.ORBIT_SIZE);
                WorldLandmark.Tint(v361, u6.GOLD);
                WorldLandmark.Place(v361, v353, v356 + TILE_SIZE_X * 0.35, TILE_SIZE_X * 2.3 * v360, TILE_SIZE_X * 2.3 * v360, u311 + 0.06);
                WorldLandmark.Style(v361, ReducedMotionEnabled and 0 or p310 * 16 % 360, 0.36);
            end;
        end;

        if v318 then
            u313 = u313 + 1;
            local v362 = u6.sprites[u313];

            if not v362 then
                v362 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.06999999999999999);
                u6.sprites[u313] = v362;
            end;

            if v362 then
                local v363 = v357 and 0 or (v.place == 2 and 2 or 4);
                local v364 = ReducedMotionEnabled and 0 or math.floor(p310 * u6.PEDESTAL_FPS + v.place * 0.7) % 2;
                WorldLandmark.Look(v362, LANDMARK_SHEET, Vector2.new((v363 + v364) * 64, 192), u6.LANDMARK_CELL);
                WorldLandmark.Tint(v362, Color3_new_ret);
                WorldLandmark.Place(v362, v353, v355, v354, v354, u311 + 0.06 + 0.01);
                WorldLandmark.Style(v362, 0, 0);
            end;
        end;

        local v365 = v357 and v358 and 5 or (v358 and 3 or 1);
        local v366 = (v357 and 1.25 or 1) * TILE_SIZE_X;
        local v367 = (v357 and 1.05 or 0.85) * TILE_SIZE_X;
        local v368 = v;

        for i = 1, v365 do
            local v369 = v368.place * 1.1 + i / v365 * 3.141592653589793 * 2;

            if not ReducedMotionEnabled then
                v369 = p310 * (v357 and 1.55 or 1.25) + v369;
            end;

            u313 = u313 + 1;
            local v370 = u6.sprites[u313];

            if not v370 then
                v370 = WorldLandmark.Acquire(u6.landmarkLayer, u311 + 0.08);
                u6.sprites[u313] = v370;
            end;

            local v371;

            if v370 then
                WorldLandmark.Look(v370, u6.FX_SHEET, Vector2.new((v316 + i) % 2 * 32 + 192, 128), u6.FX_CELL);
                WorldLandmark.Tint(v370, v359);
                WorldLandmark.Place(v370, v353 + math.cos(v369) * v366, v356 + TILE_SIZE_X * 0.15 + math.sin(v369) * v367, TILE_SIZE_X * 0.44, TILE_SIZE_X * 0.44, u311 + 0.06 + 0.02);
                WorldLandmark.Style(v370, 0, v358 and 0.1 or 0.45);
                v371 = i;
            else
                v371 = i;
            end;
        end;
    end;

    for i = #u6.sprites, u313 + 1, -1 do
        WorldLandmark.Release(u6.sprites[i]);
        table.remove(u6.sprites, i);
        local _ = i;
    end;
end;

function u6.openGuide() -- Line: 1739
    -- upvalues: u6 (copy), PlayerGui (copy)
    if not u6.guideHandle then
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "StarlightHubGuide";
        ScreenGui.DisplayOrder = 18;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
        ScreenGui:SetAttribute("TransientModal", true);
        ScreenGui.Parent = PlayerGui;
        local u372 = u6.PetBattleGuideModal.Create(ScreenGui);
        ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1749
            -- upvalues: u372 (copy)
            if u372.IsOpen() then
                u372.Layout();
            end;
        end);
        u6.guideGui = ScreenGui;
        u6.guideHandle = u372;
    end;

    u6.guideHandle.Open();
end;

function u6.closeGuide() -- Line: 1758
    -- upvalues: u6 (copy)
    if u6.guideHandle and u6.guideHandle.IsOpen() then
        u6.guideHandle.Close();
    end;
end;

function u6.requestSync() -- Line: 1764
    -- upvalues: u10 (ref), u6 (copy), RiftRoom (copy)
    if u10 ~= u6.WORLD then
        return;
    end;

    if u6.riftRemote then
        u6.riftRemote:FireServer("HubSync");

        return;
    end;

    RiftRoom:FireServer("sync");
end;

function u6.onWorldChanged(p373: string?) -- Line: 1773
    -- upvalues: u6 (copy), GameAudio (copy), u15 (ref), u14 (copy), u10 (ref), u11 (ref), RunService (copy), step (copy), u16 (copy)
    local v374 = p373 == u6.WORLD;
    GameAudio.SetRiftMusic("world", v374);

    if not v374 then
        u6.data = nil;
        u6.closeGuide();

        return;
    end;

    u6.rebuild();

    if ((u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD) and not u11 then
        u11 = true;
        RunService:BindToRenderStep("RiftRoomPresentation", Enum.RenderPriority.Camera.Value + 2, step);
    end;

    u6.requestSync();

    for _, v in ipairs(u16) do
        task.delay(v, function() -- Line: 1785
            -- upvalues: u10 (ref), u6 (ref)
            if u10 == u6.WORLD and u6.data == nil then
                u6.requestSync();
            end;
        end);
    end;
end;

u6.UserInputService.InputBegan:Connect(function(p375: userdata, p376: boolean) -- Line: 1793
    -- upvalues: u6 (copy)
    if p376 or u6.UserInputService:GetFocusedTextBox() then
        return;
    end;

    if p375.KeyCode == Enum.KeyCode.Escape or p375.KeyCode == Enum.KeyCode.ButtonB then
        u6.closeGuide();
    end;
end);
LocalPlayer:GetAttributeChangedSignal(u6.RiftRankConfig.ATTR_RP):Connect(function() -- Line: 1801
    -- upvalues: u10 (ref), u6 (copy)
    if u10 == u6.WORLD then
        u6.rebuild();
    end;
end);
LocalPlayer:GetAttributeChangedSignal(u6.RiftRankConfig.ATTR_TIER):Connect(function() -- Line: 1804
    -- upvalues: u10 (ref), u6 (copy)
    if u10 == u6.WORLD then
        u6.rebuild();
    end;
end);
task.spawn(function() -- Line: 1809
    -- upvalues: ReplicatedStorage (copy), u6 (copy), u10 (ref)
    local Rift = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Rift", 120);

    if not (Rift and Rift:IsA("RemoteEvent")) then
        return;
    end;

    u6.riftRemote = Rift;
    Rift.OnClientEvent:Connect(function(p377, p378) -- Line: 1814
        -- upvalues: u6 (ref), u10 (ref)
        if p377 == "OpenGuide" then
            u6.openGuide();

            return;
        end;

        if (p377 == "Hub" or p377 == "hub") and typeof(p378) == "table" then
            u6.data = p378;

            if u10 == u6.WORLD then
                u6.rebuild();
            end;
        end;
    end);

    if u10 == u6.WORLD then
        Rift:FireServer("HubSync");
    end;
end);

local function readMonsters(p379: table, p380: boolean) -- Line: 1830
    -- upvalues: u8 (copy), WorldSprites (copy)
    if p380 then
        for _, v in pairs(u8) do
            local sprite = v.sprite;

            if sprite then
                WorldSprites.Release(sprite);
            end;
        end;

        table.clear(u8);
    end;

    for i = 1, #p379 - 8, 9 do
        local v381 = p379[i];
        local v382 = u8[v381];

        if not v382 then
            v382 = {
                state = 0,
                x0 = 0,
                x1 = 0,
                y = 0,
                t0 = 0,
                dur = 0,
                facing = 1,
                flying = false,
                sprite = nil,
                alertAt = nil,
                index = v381,
                id = p379[i + 1],
                phase = v381 * 1.7
            };
            u8[v381] = v382;
        end;

        local v383 = p379[i + 2];
        v382.id = p379[i + 1];
        v382.state = v383;
        local v384 = p379[i + 4];
        local v385 = p379[i + 5];
        v382.x0 = p379[i + 3];
        v382.x1 = v384;
        v382.y = v385;
        local v386 = p379[i + 7];
        v382.t0 = p379[i + 6];
        v382.dur = v386;
        local v387 = p379[i + 8];
        v382.flying = v387 >= 9;

        if v387 >= 9 then
            v387 = v387 - 10;
        end;

        v382.facing = v387;
        local _ = i;
    end;
end;

local function apply(p388: table) -- Line: 1855
    -- upvalues: u15 (ref), clearPortals (copy), u14 (copy), readMonsters (copy), u25 (copy), chip (copy), u10 (ref), u6 (copy), u11 (ref), RunService (copy), step (copy)
    u15 = p388;
    clearPortals();

    for _, v in ipairs(p388.portals or {}) do
        table.insert(u14, {
            glow = nil,
            art = nil,
            index = v.index,
            x = v.x,
            y = v.y,
            kind = v.kind,
            open = v.open == true
        });
    end;

    readMonsters(p388.monsters or {}, true);
    u25.rebuildPlaques(p388);
    chip(p388);

    if ((u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD) and not u11 then
        u11 = true;
        RunService:BindToRenderStep("RiftRoomPresentation", Enum.RenderPriority.Camera.Value + 2, step);
    end;
end;

RiftRoom.OnClientEvent:Connect(function(p389, p390, p391) -- Line: 1867
    -- upvalues: u6 (copy), u10 (ref), apply (copy), readMonsters (copy), u8 (copy), LocalPlayer (copy), GameAudio (copy)
    if p389 == "hub" then
        if typeof(p391) ~= "table" then
            if typeof(p390) == "table" then
                p391 = p390;
            else
                p391 = nil;
            end;
        end;

        if typeof(p390) ~= "string" then
            p390 = u6.WORLD;
        end;

        if p391 and p390 == u6.WORLD then
            u6.data = p391;

            if u10 == u6.WORLD then
                u6.rebuild();
            end;
        end;

        return;
    end;

    if typeof(p390) ~= "string" or p390 ~= u10 then
        return;
    end;

    if p389 == "room" and typeof(p391) == "table" then
        apply(p391);

        return;
    end;

    if p389 == "mon" and typeof(p391) == "table" then
        readMonsters(p391, false);

        return;
    end;

    local v392 = p389 == "alert" and (typeof(p391) == "number" and u8[p391]);

    if v392 then
        v392.alertAt = os.clock();
        v392.state = 1;
        local v393 = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart;
        local v394;

        if v393 then
            v394 = v393.Position;
        else
            v394 = nil;
        end;

        GameAudio.Play("Beep", v394);
    end;
end);

local function mayEnter() -- Line: 1898
    -- upvalues: RiftConfig (copy), RunService (copy), LocalPlayer (copy)
    return (RiftConfig.OPEN or RunService:IsStudio()) and true or ((LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam" or LocalPlayer:GetAttribute("IsAdmin") == true) and true or LocalPlayer:GetAttribute("Admin") == true);
end;

local function showHubPortal() -- Line: 1904
    -- upvalues: RiftConfig (copy), u15 (ref), u6 (copy), u10 (ref), RunService (copy), LocalPlayer (copy), u14 (copy), clearPortals (copy), u11 (ref), step (copy)
    local HUB_PORTAL = RiftConfig.HUB_PORTAL;

    if u15 ~= nil then
        u6.syncStartPlaque(false);

        return;
    end;

    local v395;

    if u10 == HUB_PORTAL.world then
        v395 = (RiftConfig.OPEN or RunService:IsStudio()) and true or ((LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam" or LocalPlayer:GetAttribute("IsAdmin") == true) and true or LocalPlayer:GetAttribute("Admin") == true);
    else
        v395 = false;
    end;

    local v396;

    if u14[1] == nil then
        v396 = false;
    else
        v396 = u14[1].kind == "rift";
    end;

    if v395 ~= v396 then
        clearPortals();

        if v395 then
            table.insert(u14, {
                index = 0,
                kind = "rift",
                open = true,
                glow = nil,
                art = nil,
                x = HUB_PORTAL.x,
                y = HUB_PORTAL.y
            });

            if ((u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD) and not u11 then
                u11 = true;
                RunService:BindToRenderStep("RiftRoomPresentation", Enum.RenderPriority.Camera.Value + 2, step);
            end;
        end;
    end;

    u6.syncStartPlaque(v395);
end;

LocalPlayer:GetAttributeChangedSignal("StaffRole"):Connect(showHubPortal);

local function inRift(p397: string?) -- Line: 1923
    -- upvalues: WorldNames (copy)
    return WorldNames.IsRiftRoom(p397);
end;

local function roomMusic() -- Line: 1929
    -- upvalues: u10 (ref), WorldNames (copy), GameAudio (copy)
    if WorldNames.IsRiftRoom(u10) then
        GameAudio.SetRiftMusic("room", true);

        return;
    end;

    task.delay(2.5, function() -- Line: 1934
        -- upvalues: u10 (ref), WorldNames (ref), GameAudio (ref)
        if not WorldNames.IsRiftRoom(u10) then
            GameAudio.SetRiftMusic("room", false);
        end;
    end);
end;

local function watchWorld() -- Line: 1939
    -- upvalues: LocalPlayer (copy), u10 (ref), u6 (copy), u15 (ref), u14 (copy), u11 (ref), RunService (copy), step (copy), clearAll (copy), u46 (ref), showHubPortal (copy), WorldNames (copy), GameAudio (copy), RiftRoom (copy), u16 (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) ~= "string" then
        Character = nil;
    end;

    if Character == u10 then
        if Character == u6.WORLD and not (u6.folder and u6.folder.Parent) then
            u6.rebuild();

            if ((u15 ~= nil or #u14 > 0) and true or u10 == u6.WORLD) and not u11 then
                u11 = true;
                RunService:BindToRenderStep("RiftRoomPresentation", Enum.RenderPriority.Camera.Value + 2, step);
            end;
        end;

        return;
    end;

    u10 = Character;
    clearAll();
    u6.clear();
    u6.clearStartPlaque();

    if u46 then
        u46.Enabled = false;
    end;

    showHubPortal();

    if WorldNames.IsRiftRoom(u10) then
        GameAudio.SetRiftMusic("room", true);
    else
        task.delay(2.5, function() -- Line: 1934
            -- upvalues: u10 (ref), WorldNames (ref), GameAudio (ref)
            if not WorldNames.IsRiftRoom(u10) then
                GameAudio.SetRiftMusic("room", false);
            end;
        end);
    end;

    u6.onWorldChanged(Character);

    if Character and WorldNames.IsRiftRoom(Character) then
        RiftRoom:FireServer("sync");

        for _, v in ipairs(u16) do
            task.delay(v, function() -- Line: 1961
                -- upvalues: u10 (ref), Character (copy), u15 (ref), RiftRoom (ref)
                if u10 == Character and u15 == nil then
                    RiftRoom:FireServer("sync");
                end;
            end);
        end;
    end;
end;

local function hook(p398: userdata) -- Line: 1968
    -- upvalues: u6 (copy), watchWorld (copy)
    if u6.worldConn then
        u6.worldConn:Disconnect();
        u6.worldConn = nil;
    end;

    u6.worldConn = p398:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
    watchWorld();
end;

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;

    if u6.worldConn then
        u6.worldConn:Disconnect();
        u6.worldConn = nil;
    end;

    u6.worldConn = Character:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
    watchWorld();
end;

LocalPlayer.CharacterAdded:Connect(hook);