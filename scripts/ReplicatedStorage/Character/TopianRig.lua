-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local ItemAtlas = require(Shared.ItemAtlas);
local SkinPalette = require(Shared.SkinPalette);
local PetItems = require(Shared.PetItems);
local WingItems = require(Shared.WingItems);
local PhainonWings = require(Shared.PhainonWings);
local Glitchboard = require(Shared.Glitchboard);
local ItemEffects = require(Shared.ItemEffects);
local ItemEffectsConfig = require(Shared.ItemEffectsConfig);
local RideStyles = require(Shared.RideStyles);
local Zombie = require(Shared.Zombie);
local CosmicFist = require(Shared.CosmicFist);
local NebulaPickaxe = require(Shared.NebulaPickaxe);
local ClothingSprites = require(Shared.ClothingSprites);
require(Shared.ItemRenderer);
local ItemTint = require(Shared.ItemTint);
local RoleQuests = require(Shared.RoleQuests);
local u1 = {};
u1.__index = u1;
u1.CANVAS_PX = 416;
local TileConfig = require(Shared.TileConfig);
u1.PIXEL_SIZE = TileConfig.TILE_SIZE_Y / 32;
local PIXEL_SIZE = u1.PIXEL_SIZE;
local u2 = {
    sheet = "ld_wn.png",
    x = 0,
    y = 0,
    size = 64,
    height = 64,
    frames = 4,
    columns = 2,
    attachX = 7,
    offsetY = -16,
    scale = 1,
    anim = "legendary",
    fps = 8
};

function u1.WingFor(p3: number?) -- Line: 148
    -- upvalues: WingItems (copy), u2 (copy)
    if not p3 or p3 <= 0 then
        return nil;
    end;

    local v4 = WingItems[p3];

    if not v4 then
        if p3 == 1784 then
            return u2;
        end;

        v4 = nil;
    end;

    return v4;
end;

local u5 = {};

for i, v in pairs(WingItems) do
    local v6 = ItemAtlas[i];

    if v6 then
        u5[v6] = v;
    end;
end;

local u7 = {
    [106] = {
        cell = Vector2.new(2, 0),
        offset = Vector2.new(0, 9)
    },
    [652] = {
        cell = Vector2.new(3, 0),
        offset = Vector2.new(2, 9)
    },
    [1600] = {
        cell = Vector2.new(0, 1),
        offset = Vector2.new(2, 7)
    },
    [2068] = {
        cell = Vector2.new(1, 1),
        offset = Vector2.new(-4, 8)
    },
    [4448] = {
        cell = Vector2.new(0, 2),
        offset = Vector2.new(-5, 8)
    }
};
local u8 = {};
local u9 = {
    Back = 10,
    BackRight = 10,
    BackFront = 31,
    Chest = 37,
    IceCreamTub = 36,
    ShoeWings = 54,
    BackArm = 20,
    BackSleeve = 21,
    Body = 25,
    LegLeft = 26,
    LegRight = 26,
    SoleLeft = 26,
    SoleRight = 26,
    BackFeet = 27,
    PlowChickenBack = 27,
    Pants = 28,
    Feet = 29,
    PlowChickenFront = 29,
    Shirt = 30,
    Head = 25,
    Eyes = 41,
    Face = 42,
    FaceItem = 43,
    Hair = 44,
    Hat = 46,
    Arm = 50,
    Sleeve = 51,
    Punch = 22,
    PunchSleeve = 23,
    Fist = 24,
    BackHand = 22,
    PunchGlove = 24,
    Hand = 52,
    SeatFront = 53
};
local u10 = { "Back", "BackFront", "Chest", "BackFeet", "Pants", "Feet", "Shirt", "FaceItem", "Hair", "Hat", "Hand", "BackHand", "Sleeve", "BackSleeve", "PunchSleeve" };

for _, v in { 17202 } do
    local v11 = ItemAtlas[v];

    if v11 then
        u8[v11] = true;
    end;
end;

local u12 = {};

for i, v in {
    [8422] = 16,
    [10128] = 15,
    [11546] = 16,
    [11720] = 14,
    [11768] = 16,
    [12292] = 16,
    [12294] = 16,
    [14240] = 16,
    [14960] = 16
} do
    local v13 = ItemAtlas[i];

    if v13 then
        u12[v13] = v;
    end;
end;

local u14 = { "Eyes", "Face", "Arm", "Sleeve", "BackArm", "BackSleeve", "Hand", "Punch", "PunchSleeve", "Fist", "Pants", "SeatFront", "BackHand", "PunchGlove", "IceCreamTub" };
local u15 = { "player_arm.png", "player_arm2.png", "player_arm3.png", "player_arm4.png" };
local u16 = {
    [10] = 2,
    [11] = 3,
    [12] = 4
};
local u17 = {
    [0] = 0,
    [1] = 80,
    [2] = 160
};
local u18 = { "player_extraleg.png", "player_extraleg2.png", "player_extraleg3.png", "player_extraleg4.png" };
u1.WALK_PHASES = 16;
u1.FACEPALM_SLAP_TIME = 0.1625;
local u19 = SkinPalette[4];
local u20 = {
    [30] = 0.37254901960784315
};
local Color3_fromRGB_ret = Color3.fromRGB(74, 175, 159);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 240, 220);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 128, 128);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret4 = Color3.fromRGB(91, 65, 53);
local Color3_fromRGB_ret5 = Color3.fromRGB(128, 128, 128);
local Color3_fromRGB_ret6 = Color3.fromRGB(128, 128, 128);
local Color3_fromRGB_ret7 = Color3.fromRGB(128, 128, 128);
local VE_RAINBOW_SHIFT = ItemTint.VE_RAINBOW_SHIFT;

local function rainbowTint(p21: number, p22) -- Line: 317
    -- upvalues: ItemTint (copy)
    local v23 = ItemTint.RainbowColor(p21, 2);

    if p22 then
        return ItemTint.Combine(v23, p22);
    end;

    return v23;
end;

u1.FLOATING_LEAF_ID = 3074;
u1.GHOSTKING_GLORY_ID = 8496;
local Vector2_new_ret = Vector2.new(0, 6);
local Vector2_new_ret2 = Vector2.new(16, -3);
local u24 = {
    ["custom_long.png"] = true
};

local function isLongHand(p25) -- Line: 340
    -- upvalues: u24 (copy)
    return u24[p25.sheet] == true and true or string.find(p25.sheet, "longhand", 1, true) ~= nil;
end;

function u1.new(p26: userdata) -- Line: 447
    -- upvalues: PIXEL_SIZE (copy), u9 (copy), u10 (copy), TileConfig (copy), Color3_new_ret (copy), u1 (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianRig";
    BillboardGui.Adornee = p26;
    BillboardGui.Size = UDim2.fromScale(416 * PIXEL_SIZE, 416 * PIXEL_SIZE);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 0, 0.12);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 200;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    local v27 = BillboardGui:Clone();
    v27.Name = "TopianSeatedBack";
    v27.Enabled = false;
    v27.Parent = p26;
    local v28 = {};

    for i, v in pairs(u9) do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = i;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ZIndex = v;
        ImageLabel.Visible = false;
        ImageLabel.Parent = BillboardGui;
        v28[i] = ImageLabel;
    end;

    local v29 = {};

    for _, v in u10 do
        local v30 = v28[v];
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = v .. "Over";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.ZIndex = v30.ZIndex;
        ImageLabel.Visible = false;
        ImageLabel.Parent = v30;
        v29[v] = ImageLabel;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "FaceSkin";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = u9.Face;
    ImageLabel.Visible = false;
    ImageLabel.Parent = v28.Face;
    BillboardGui.Parent = p26;
    local BillboardGui2 = Instance.new("BillboardGui");
    BillboardGui2.Name = "TopianShadow";
    BillboardGui2.Adornee = p26;
    BillboardGui2.Size = UDim2.fromScale(56 * PIXEL_SIZE, 56 * PIXEL_SIZE);
    BillboardGui2.StudsOffsetWorldSpace = Vector3.new(-4 * PIXEL_SIZE, -4 * PIXEL_SIZE, (TileConfig.BACKGROUND_Z_OFFSET + TileConfig.BACKGROUND_DEPTH / 2 + 2 * (TileConfig.FOREGROUND_DEPTH / 2)) / 3);
    BillboardGui2.LightInfluence = 0;
    BillboardGui2.MaxDistance = BillboardGui.MaxDistance;
    BillboardGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ClipsDescendants = true;
    Frame.Parent = BillboardGui2;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.GroupColor3 = Color3.new(0, 0, 0);
    CanvasGroup.GroupTransparency = 0.5;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.Parent = Frame;
    local v31 = {};
    local v32 = {};

    for i, v in pairs(v28) do
        if i ~= "Eyes" and (i ~= "Face" and i ~= "SeatFront") then
            local v33 = v:Clone();
            v33.ImageColor3 = Color3_new_ret;
            v33.Parent = CanvasGroup;
            v31[i] = v33;

            if v29[i] then
                local v34 = v33:FindFirstChild(i .. "Over");

                if v34 and v34:IsA("ImageLabel") then
                    v34.ImageColor3 = Color3_new_ret;
                    v32[i] = v34;
                end;
            end;
        end;
    end;

    BillboardGui2.Parent = p26;
    local v35 = {
        gui = BillboardGui,
        backGui = v27,
        canvas = nil,
        shadowGui = BillboardGui2,
        shadowClip = Frame,
        silhouette = CanvasGroup,
        labels = v28,
        overlays = v29,
        shadowLabels = v31,
        shadowOverlays = v32,
        equipment = {},
        handSpot = Vector2.zero,
        skin = 0,
        roleSkin = nil,
        handPx = Vector2.zero,
        backHandPx = Vector2.zero,
        handDir = Vector2.new(0, 1),
        armAngles = Vector2.zero,
        punchFistPx = nil,
        nebulaHeadPx = nil,
        frontPivotPx = Vector2.zero,
        backPivotPx = Vector2.zero,
        torsoY = -16,
        frontArmShown = true,
        backArmShown = true,
        backArmZ = 20,
        backDraw = nil,
        chestRotation = 0,
        shadowFrame = { -28, -28, 56, 56 },
        scale = 1,
        scaleLift = 0,
        rodTipPx = Vector2.zero,
        shadowClones = {},
        shadowClonesAt = 0,
        behindSeat = false,
        shadowStale = false,
        shadowNextAt = 0,
        shadowPending = nil,
        lying = nil,
        snore = nil,
        spriteLabels = {},
        spritePose = nil,
        spriteStateAt = 0,
        spriteKey = "",
        auraAntlersGlow = 0,
        auraAntlersAt = 0,
        matrixAura = nil,
        draconicSoulAura = nil,
        ultravioletAura = nil,
        healingTome = nil,
        tsedActive = false,
        velY = 0,
        airJumpAt = 0,
        punchingNow = false,
        setLookPunching = false,
        setLookPunchAt = nil,
        xmlLabels = {},
        xmlShadows = {},
        rainbowLabels = {}
    };

    return setmetatable(v35, u1);
end;

local Vector2_new_ret3 = Vector2.new(15, -8);

function u1.SetScale(p36: any, p37: number) -- Line: 571
    -- upvalues: PIXEL_SIZE (copy)
    if p36.scale == p37 then
        return;
    end;

    p36.scale = p37;
    local UDim2_fromScale_ret = UDim2.fromScale(416 * PIXEL_SIZE * p37, 416 * PIXEL_SIZE * p37);
    local backGui = p36.backGui;
    p36.gui.Size = UDim2_fromScale_ret;
    backGui.Size = UDim2_fromScale_ret;
    p36.scaleLift = -(1 - p37) * 15 * PIXEL_SIZE;
end;

function u1.SetSkinColor(p38: any, p39: number) -- Line: 580
    -- upvalues: SkinPalette (copy)
    if p39 >= 0 and (p39 <= 12 and p39 % 1 == 0) or SkinPalette[p39] ~= nil then
        p38.skin = p39;
    end;
end;

function u1.SetRoleSkin(p40: any, p41: number?) -- Line: 587
    -- upvalues: RoleQuests (copy)
    if typeof(p41) == "number" and RoleQuests.BY_ENUM[p41] then
        p40.roleSkin = p41;

        return;
    end;

    p40.roleSkin = nil;
end;

local u42 = {
    Hat = 0,
    Shirt = 1,
    Pants = 2,
    Feet = 3,
    FaceItem = 4,
    Hand = 5,
    Back = 6,
    Hair = 7,
    Chest = 8
};

local function equip(p43: any, p44: string, p45: number, p46: string) -- Line: 607
    -- upvalues: ItemAtlas (copy), PetItems (copy), u42 (copy)
    if p44 == "Hand" then
        p43.equipment.Pet = nil;
    end;

    if p45 == 0 then
        p43.equipment[p44] = nil;

        return true;
    end;

    local v47 = ItemAtlas[p45];

    if not v47 or v47.kind ~= 20 then
        return false;
    end;

    if p44 == "Hand" and (PetItems[p45] and v47.iconSheet) then
        p43.equipment[p44] = v47;
        p43.equipment.Pet = v47;

        return true;
    end;

    if v47.sheet:match("^player_([a-z]+)") ~= p46 and v47.clothingType ~= u42[p44] then
        return false;
    end;

    p43.equipment[p44] = v47;

    return true;
end;

function u1.EquipShirt(p48: any, p49: number) -- Line: 628
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p49 == 0 then
        p48.equipment.Shirt = nil;

        return true;
    end;

    local v50 = ItemAtlas[p49];

    if not v50 or v50.kind ~= 20 then
        return false;
    end;

    if v50.sheet:match("^player_([a-z]+)") ~= "shirt" and v50.clothingType ~= u42.Shirt then
        return false;
    end;

    p48.equipment.Shirt = v50;

    return true;
end;

function u1.EquipPants(p51: any, p52: number) -- Line: 629
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p52 == 0 then
        p51.equipment.Pants = nil;

        return true;
    end;

    local v53 = ItemAtlas[p52];

    if not v53 or v53.kind ~= 20 then
        return false;
    end;

    if v53.sheet:match("^player_([a-z]+)") ~= "pants" and v53.clothingType ~= u42.Pants then
        return false;
    end;

    p51.equipment.Pants = v53;

    return true;
end;

function u1.EquipHat(p54: any, p55: number) -- Line: 630
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p55 == 0 then
        p54.equipment.Hat = nil;

        return true;
    end;

    local v56 = ItemAtlas[p55];

    if not v56 or v56.kind ~= 20 then
        return false;
    end;

    if v56.sheet:match("^player_([a-z]+)") ~= "hater" and v56.clothingType ~= u42.Hat then
        return false;
    end;

    p54.equipment.Hat = v56;

    return true;
end;

function u1.EquipBack(p57: any, p58: number) -- Line: 631
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p58 == 0 then
        p57.equipment.Back = nil;

        return true;
    end;

    local v59 = ItemAtlas[p58];

    if not v59 or v59.kind ~= 20 then
        return false;
    end;

    if v59.sheet:match("^player_([a-z]+)") ~= "back" and v59.clothingType ~= u42.Back then
        return false;
    end;

    p57.equipment.Back = v59;

    return true;
end;

function u1.EquipFeet(p60: any, p61: number) -- Line: 632
    -- upvalues: ItemAtlas (copy), u42 (copy), RideStyles (copy)
    local v62;

    if p61 == 0 then
        p60.equipment.Feet = nil;
        v62 = true;
    else
        local v63 = ItemAtlas[p61];

        if v63 and v63.kind == 20 and (v63.sheet:match("^player_([a-z]+)") == "feet" or v63.clothingType == u42.Feet) then
            p60.equipment.Feet = v63;
            v62 = true;
        else
            v62 = false;
        end;
    end;

    local v64;

    if p60.equipment.Feet then
        v64 = RideStyles[p61];
    else
        v64 = nil;
    end;

    p60.ride = v64;

    return v62;
end;

function u1.EquipHair(p65: any, p66: number) -- Line: 637
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p66 == 0 then
        p65.equipment.Hair = nil;

        return true;
    end;

    local v67 = ItemAtlas[p66];

    if not v67 or v67.kind ~= 20 then
        return false;
    end;

    if v67.sheet:match("^player_([a-z]+)") ~= "hair" and v67.clothingType ~= u42.Hair then
        return false;
    end;

    p65.equipment.Hair = v67;

    return true;
end;

function u1.EquipFaceItem(p68: any, p69: number) -- Line: 638
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p69 == 0 then
        p68.equipment.FaceItem = nil;

        return true;
    end;

    local v70 = ItemAtlas[p69];

    if not v70 or v70.kind ~= 20 then
        return false;
    end;

    if v70.sheet:match("^player_([a-z]+)") ~= "faceitem" and v70.clothingType ~= u42.FaceItem then
        return false;
    end;

    p68.equipment.FaceItem = v70;

    return true;
end;

function u1.EquipChest(p71: any, p72: number) -- Line: 639
    -- upvalues: ItemAtlas (copy), u42 (copy)
    if p72 == 0 then
        p71.equipment.Chest = nil;

        return true;
    end;

    local v73 = ItemAtlas[p72];

    if not v73 or v73.kind ~= 20 then
        return false;
    end;

    if v73.sheet:match("^player_([a-z]+)") ~= "chestitem" and v73.clothingType ~= u42.Chest then
        return false;
    end;

    p71.equipment.Chest = v73;

    return true;
end;

function u1.EquipAnces(p74: any, p75: number) -- Line: 642
    -- upvalues: ItemAtlas (copy)
    local v76;

    if p75 > 0 then
        v76 = ItemAtlas[p75];
    else
        v76 = nil;
    end;

    p74.equipment.Ances = v76;

    return true;
end;

function u1.EquipHand(p77: any, p78: number) -- Line: 646
    -- upvalues: equip (copy)
    return equip(p77, "Hand", p78, "handitem") or equip(p77, "Hand", p78, "longhanditem");
end;

u1.HIGH_JUMP = table.freeze({
    [160] = true,
    [1140] = true,
    [1762] = true,
    [2050] = true,
    [4880] = true,
    [4946] = true,
    [7152] = true,
    [8054] = true,
    [8892] = true,
    [9136] = true,
    [9138] = true,
    [9742] = true,
    [10718] = true,
    [11668] = true,
    [11750] = true,
    [11752] = true
});
local table_freeze_ret = table.freeze({
    [350] = true,
    [1166] = true,
    [1738] = true,
    [1934] = true,
    [1958] = true,
    [2158] = true,
    [2160] = true,
    [2162] = true,
    [2164] = true,
    [2166] = true,
    [2168] = true,
    [2438] = true,
    [2538] = true,
    [2722] = true,
    [2778] = true,
    [3112] = true,
    [3114] = true,
    [3134] = true,
    [3144] = true,
    [3858] = true,
    [4970] = true,
    [4972] = true,
    [5738] = true,
    [7304] = true,
    [7416] = true,
    [7648] = true,
    [7676] = true,
    [7678] = true,
    [7680] = true,
    [7682] = true,
    [7910] = true,
    [8024] = true,
    [8026] = true,
    [8366] = true,
    [9006] = true,
    [9064] = true,
    [9094] = true,
    [9190] = true,
    [9210] = true,
    [9320] = true,
    [9322] = true,
    [9428] = true,
    [9610] = true,
    [10184] = true,
    [10210] = true,
    [10332] = true,
    [10338] = true,
    [10424] = true,
    [10426] = true,
    [10500] = true,
    [10502] = true,
    [10534] = true,
    [10806] = true,
    [10892] = true,
    [11016] = true,
    [11134] = true,
    [11482] = true,
    [13898] = true,
    [13900] = true
});

function u1.HasDoubleJump(p79: number?) -- Line: 736
    -- upvalues: u1 (copy), table_freeze_ret (copy), ItemAtlas (copy)
    if not (p79 and (p79 > 0 and not u1.HIGH_JUMP[p79])) then
        return false;
    end;

    if p79 == 1784 or (p79 == 17276 or (p79 == 17278 or (p79 == 17282 or (p79 == 17284 or (p79 == 17290 or (p79 == 17292 or table_freeze_ret[p79])))))) then
        return true;
    end;

    local v80 = ItemAtlas[p79];

    if not v80 then
        return false;
    end;

    if v80.clothingType ~= 6 then
        return false;
    end;

    local v81 = v80.name:lower();

    return (v81:find("wing") or v81:find("jetpack")) and true or (v80.visualEffect == 4 or v80.visualEffect == 22);
end;

function u1.MountToCanvas(p82: any, p83: userdata) -- Line: 750
    p82.canvas = p83;

    for _, v in pairs(p82.labels) do
        if v.Parent ~= p83 then
            v.Parent = p83;
        end;
    end;

    for _, v in ipairs(p82.spriteLabels) do
        if v.Parent ~= p83 then
            v.Parent = p83;
        end;
    end;

    for _, v in ipairs(p82.xmlLabels) do
        if v.Parent ~= p83 then
            v.Parent = p83;
        end;
    end;
end;

local function draw(p84: userdata, p85: string, p86: number, p87: number, p88: number, p89: number, p90: number, p91: number, p92: number, p93, p94: number?, p95: boolean?, p96: number?, p97: number?) -- Line: 763
    -- upvalues: AssetImages (copy), Color3_new_ret (copy)
    local v98 = p92 < 0;
    local v99 = p96 or p88;
    local v100 = v98 ~= (p95 == true);
    p84.Image = AssetImages.Get(p85);

    if v100 then
        p86 = p86 + p88;
    end;

    p84.ImageRectOffset = Vector2.new(p86, p87);

    if v100 then
        p88 = -p88;
    end;

    p84.ImageRectSize = Vector2.new(p88, p89);
    p84.Size = UDim2.fromScale(v99 / 416, (p97 or p89) / 416);

    if v98 then
        p90 = -p90 - v99;
    end;

    p84.Position = UDim2.fromScale(p90 / 416 + 0.5, p91 / 416 + 0.5);
    p84.Rotation = (p94 or 0) * p92;
    p84.ImageColor3 = p93 or Color3_new_ret;
    p84.Visible = true;
end;

local function hideOverlay(p101: any, p102: string) -- Line: 779
    local v103 = p101.overlays[p102];

    if v103 then
        v103.Visible = false;
    end;
end;

local function drawOverlay(p104: any, p105: string, p106: number, p107, p108: number?) -- Line: 788
    -- upvalues: Color3_new_ret (copy)
    local v109 = p104.overlays[p105];
    local v110 = p104.labels[p105];

    if not (v109 and v110) then
        return;
    end;

    v109.Image = v110.Image;
    v109.ImageRectOffset = v110.ImageRectOffset + Vector2.new(p106, 0);
    v109.ImageRectSize = v110.ImageRectSize;
    v109.ImageColor3 = p107 or Color3_new_ret;

    if p108 == nil then
        p108 = v110.ImageTransparency;
    end;

    v109.ImageTransparency = p108;
    v109.ZIndex = v110.ZIndex;
    v109.Visible = true;
end;

local function rotateOffset(p111: number, p112: number, p113: number) -- Line: 801
    local math_rad_ret = math.rad(p113);
    local math_sin_ret = math.sin(math_rad_ret);
    local math_cos_ret = math.cos(math_rad_ret);

    return Vector2.new(p111 * math_cos_ret - p112 * math_sin_ret, p111 * math_sin_ret + p112 * math_cos_ret);
end;

local function armTopLeft(p114, p115: number) -- Line: 807
    local math_rad_ret = math.rad(p115);
    local math_sin_ret = math.sin(math_rad_ret);
    local math_cos_ret = math.cos(math_rad_ret);

    return p114 + Vector2.new(math_cos_ret * 1 - math_sin_ret * 4, math_sin_ret * 1 + math_cos_ret * 4) - Vector2.new(4, 5);
end;

local function drawThumbSign(p116: userdata, p117: userdata, p118: string, p119, p120: number, p121, p122: boolean) -- Line: 813
    -- upvalues: draw (copy)
    local X = p119.X;
    local Y = p119.Y;
    draw(p116, p118, 0, 0, 8, 10, X, Y - 9, p120, p121, -90, nil, 14, 16);
    draw(p117, p118, 1, 0, 4, 5, X + 5.5, Y + (p122 and -9.5 or 3.5), p120, p121, p122 and -20 or 200, nil, 5.5, 6.5);
    p117.ImageTransparency = p116.ImageTransparency;
    p117.ZIndex = p116.ZIndex + 2;
end;

local u123 = { "Back", "Shirt", "Chest", "Feet", "FaceItem", "Hat", "Hair", "Ances" };
local u124 = {
    FaceItem = true,
    Hat = true,
    Hair = true
};
local u125 = {
    Back = { "Back", "BackRight", "BackFront" },
    Shirt = {},
    Chest = { "Chest" },
    Feet = { "Feet", "BackFeet" },
    FaceItem = { "FaceItem" },
    Hat = { "Hat" },
    Hair = { "Hair" },
    Ances = {}
};
local Random_new_ret = Random.new();
local u126 = nil;

local function wornSpriteItems(p127: any, p128: boolean, p129: boolean) -- Line: 842
    -- upvalues: u126 (ref), ClothingSprites (copy), ItemAtlas (copy), u123 (copy), u124 (copy)
    local v130 = u126;

    if not v130 then
        v130 = {};

        for _, v in ClothingSprites.Ids() do
            local v131 = ItemAtlas[v];

            if v131 then
                v130[v131] = v;
            end;
        end;

        u126 = v130;
    end;

    local v132 = {};
    local v133 = {};

    for _, v in u123 do
        if not (p128 and not u124[v] or p129 and v == "Feet") then
            local v134 = p127.equipment[v];

            if v134 then
                v134 = v130[v134];
            end;

            if v134 then
                v134 = ClothingSprites.Get(v134);
            end;

            if v134 then
                table.insert(v132, v134);
                table.insert(v133, v);
            end;
        end;
    end;

    return v132, v133;
end;

local function wornSetLook(p135) -- Line: 869
    -- upvalues: ClothingSprites (copy), ItemAtlas (copy)
    for i, v in ClothingSprites.SET_LOOKS do
        local v136 = i;
        local v137 = true;

        for i2, v2 in v.slots do
            local v138 = p135.equipment[i2];

            if v138 == nil or v138 ~= ItemAtlas[v2] then
                v137 = false;
                break;
            end;
        end;

        if v137 then
            return ClothingSprites.SetLook(v136);
        end;
    end;

    return nil;
end;

local function spriteLayer(p139: string, p140: number) -- Line: 886
    -- upvalues: u9 (copy)
    if p140 < 8 then
        return 2 + math.floor(p140);
    end;

    if p140 >= 11 then
        return p140 < 12 and 49 or 59;
    end;

    if p139 == "Shirt" then
        return u9.Shirt;
    end;

    if p139 == "Chest" then
        return u9.Chest;
    end;

    if p139 == "Feet" then
        if p140 < 10 then
            return u9.BackFeet;
        end;

        return u9.Feet;
    end;

    if p139 == "FaceItem" then
        return u9.FaceItem;
    end;

    if p139 == "Hat" then
        return u9.Hat;
    end;

    return p139 ~= "Hair" and 10 or u9.Hair;
end;

local function spriteLabel(p141: any, p142: number) -- Line: 901
    local v143 = p141.canvas or p141.gui;
    local v144 = p141.spriteLabels[p142];

    if v144 then
        if v144.Parent ~= v143 then
            v144.Parent = v143;
        end;

        return v144;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite" .. p142;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Visible = false;
    ImageLabel.Parent = v143;
    p141.spriteLabels[p142] = ImageLabel;

    return ImageLabel;
end;

local function drawCapturedSprite(p145: userdata, p146: any, p147: number, p148: number) -- Line: 920
    -- upvalues: draw (copy)
    local v149 = p146.sw * math.abs(p146.kx);
    local v150 = p146.sh * math.abs(p146.ky);
    local v151 = -16 + p146.x;
    local v152 = p147 + p146.y;
    local v153;

    if p146.kx < 0 then
        v153 = 1 - p146.ax;
    else
        v153 = p146.ax;
    end;

    local v154 = v151 - v153 * v149;
    local v155;

    if p146.ky < 0 then
        v155 = 1 - p146.ay;
    else
        v155 = p146.ay;
    end;

    local v156 = v152 - v155 * v150;

    if p146.r ~= 0 then
        local v157 = v151 + p146.rpx;
        local v158 = v152 + p146.rpy;
        local v159 = v154 + v149 / 2 - v157;
        local v160 = v156 + v150 / 2 - v158;
        local math_rad_ret = math.rad(p146.r);
        local math_sin_ret = math.sin(math_rad_ret);
        local math_cos_ret = math.cos(math_rad_ret);
        local Vector2_new_ret4 = Vector2.new(v159 * math_cos_ret - v160 * math_sin_ret, v159 * math_sin_ret + v160 * math_cos_ret);
        v154 = v157 + Vector2_new_ret4.X - v149 / 2;
        v156 = v158 + Vector2_new_ret4.Y - v150 / 2;
    end;

    local v161 = p146.smooth and 0.5 or 0.25;
    local v162 = p146.sw <= 2 and 0 or v161;
    local v163 = p146.sh <= 2 and 0 or v161;
    local v164 = p146.sy + v163;
    local v165 = p146.sh - v163 * 2;
    draw(p145, p146.sheet, p146.sx + v162, v164, p146.sw - v162 * 2, v165, v154, v156, p148, p146.tint, p146.r, p146.flipX ~= (p146.kx < 0), v149, v150);

    if p146.flipY ~= (p146.ky < 0) then
        p145.ImageRectOffset = Vector2.new(p145.ImageRectOffset.X, v164 + v165);
        p145.ImageRectSize = Vector2.new(p145.ImageRectSize.X, -v165);
    end;

    p145.ImageTransparency = 1 - p146.o;
    local v166;

    if p146.smooth then
        v166 = Enum.ResamplerMode.Default;
    else
        v166 = Enum.ResamplerMode.Pixelated;
    end;

    p145.ResampleMode = v166;
end;

local function drawClothingSprites(p167: any, p168: number, p169: boolean) -- Line: 945
    -- upvalues: ClothingSprites (copy), spriteLabel (copy), drawCapturedSprite (copy), spriteLayer (copy), Random_new_ret (copy), ItemEffects (copy), draw (copy)
    local spritePose = p167.spritePose;
    local v170 = 0;

    if spritePose then
        local state = spritePose.state;
        local v171 = p168 - p167.spriteStateAt;
        local punchAt = spritePose.punchAt;

        if punchAt and p168 - punchAt < ClothingSprites.SET_LOOK_PUNCH then
            v171 = p168 - punchAt;
            state = "Punch";
        end;

        local v172 = state .. ":";
        local v173 = false;

        for _, v in spritePose.items do
            local v174 = ClothingSprites.TimelineFor(v, state);

            if v174 then
                v172 = v172 .. ClothingSprites.FrameIndex(v174, v171) .. ",";
            else
                v173 = true;
            end;
        end;

        if not (p169 or (v173 or v172 ~= p167.spriteKey)) then
            return;
        end;

        p167.spriteKey = v172;
        local v175 = false;
        local v176 = false;
        local v177 = false;
        local v178 = false;
        local v179 = false;

        for i, v in spritePose.items do
            local v180 = spritePose.slots[i];
            local v181 = ClothingSprites.TimelineFor(v, state);
            local legacy = v.legacy;
            local dynamic = v.dynamic;

            if v181 then
                for _, v2 in v181.frames[ClothingSprites.FrameIndex(v181, v171)] do
                    v170 = v170 + 1;
                    local v182 = spriteLabel(p167, v170);
                    drawCapturedSprite(v182, v2, spritePose.torsoY, spritePose.direction);

                    if v2.skin then
                        v182.ImageColor3 = spritePose.skinTint or v182.ImageColor3;
                        v182.ImageTransparency = 1 - v2.o * (1 - (spritePose.skinFade or 0));
                    end;

                    v182.ZIndex = spriteLayer(v180, v2.u);
                end;
            elseif dynamic == "matrixAura" then
                if not (spritePose.dead or (spritePose.zombie or spritePose.headOnly)) then
                    v176 = true;
                    local matrixAura = p167.matrixAura;

                    if not matrixAura then
                        matrixAura = ClothingSprites.NewMatrixAuraState();
                        matrixAura.at = p168;
                        p167.matrixAura = matrixAura;
                    end;

                    local v183 = matrixAura.at <= 0 and 0 or math.clamp(p168 - matrixAura.at, 0, 0.1);
                    matrixAura.at = p168;

                    for _, v2 in ClothingSprites.StepMatrixAura(matrixAura, v183, Random_new_ret, ItemEffects.ParticleRate > 0.1) do
                        v170 = v170 + 1;
                        local v184 = spriteLabel(p167, v170);
                        drawCapturedSprite(v184, v2, spritePose.torsoY, 1);
                        v184.ZIndex = spriteLayer(v180, v2.u);
                    end;
                end;
            elseif dynamic == "draconicSoulAura" then
                if not (spritePose.dead or (spritePose.zombie or spritePose.headOnly)) then
                    v177 = true;
                    local draconicSoulAura = p167.draconicSoulAura;

                    if not draconicSoulAura then
                        draconicSoulAura = ClothingSprites.NewDraconicSoulAuraState();
                        draconicSoulAura.at = p168;
                        p167.draconicSoulAura = draconicSoulAura;
                    end;

                    local v185 = draconicSoulAura.at <= 0 and 0 or math.clamp(p168 - draconicSoulAura.at, 0, 0.1);
                    draconicSoulAura.at = p168;

                    for _, v2 in ClothingSprites.StepDraconicSoulAura(draconicSoulAura, v185, Random_new_ret, p167.punchingNow, ItemEffects.ParticleRate > 0.1, spritePose.clothingTint) do
                        v170 = v170 + 1;
                        local v186 = spriteLabel(p167, v170);
                        drawCapturedSprite(v186, v2, spritePose.torsoY, spritePose.direction);
                        v186.ZIndex = spriteLayer(v180, v2.u);
                    end;
                end;
            elseif dynamic == "ultravioletAura" then
                if not (spritePose.dead or (spritePose.zombie or spritePose.headOnly)) then
                    v178 = true;
                    local ultravioletAura = p167.ultravioletAura;

                    if not ultravioletAura then
                        ultravioletAura = ClothingSprites.NewUltravioletAuraState();
                        ultravioletAura.at = p168;
                        p167.ultravioletAura = ultravioletAura;
                    end;

                    local v187 = ultravioletAura.at <= 0 and 0 or math.clamp(p168 - ultravioletAura.at, 0, 0.1);
                    ultravioletAura.at = p168;

                    for _, v2 in ClothingSprites.StepUltravioletAura(ultravioletAura, p168, v187, Random_new_ret, p167.airJumpAt, ItemEffects.ParticleRate > 0.1) do
                        v170 = v170 + 1;
                        local v188 = spriteLabel(p167, v170);
                        drawCapturedSprite(v188, v2, spritePose.torsoY, spritePose.direction);
                        v188.ZIndex = spriteLayer(v180, v2.u);
                    end;
                end;
            elseif dynamic == "healingTome" then
                if not (spritePose.dead or (spritePose.zombie or spritePose.headOnly)) then
                    v179 = true;
                    local healingTome = p167.healingTome;

                    if not healingTome then
                        healingTome = ClothingSprites.NewHealingTomeState();
                        healingTome.at = p168;
                        p167.healingTome = healingTome;
                    end;

                    local v189 = healingTome.at <= 0 and 0 or math.clamp(p168 - healingTome.at, 0, 0.1);
                    healingTome.at = p168;

                    for _, v2 in ClothingSprites.StepHealingTome(healingTome, p168, v189, Random_new_ret, ItemEffects.ParticleRate > 0.1, spritePose.clothingTint) do
                        v170 = v170 + 1;
                        local v190 = spriteLabel(p167, v170);
                        drawCapturedSprite(v190, v2, spritePose.torsoY, spritePose.direction);
                        v190.ZIndex = spriteLayer(v180, v2.u);
                    end;
                end;
            elseif dynamic == "phoenixArmor" then
                if not (spritePose.dead or (spritePose.zombie or spritePose.headOnly)) then
                    for _, v2 in ClothingSprites.PhoenixArmorSprites(p168, spritePose.direction, spritePose.clothingTint) do
                        v170 = v170 + 1;
                        local v191 = spriteLabel(p167, v170);
                        drawCapturedSprite(v191, v2, spritePose.torsoY, spritePose.direction);
                        v191.ZIndex = spriteLayer(v180, v2.u);
                    end;
                end;
            elseif dynamic == "auraAntlers" then
                v175 = true;
                local v192 = p167.auraAntlersAt <= 0 and 0 or math.clamp(p168 - p167.auraAntlersAt, 0, 0.1);
                p167.auraAntlersAt = p168;
                local v193 = spritePose.dancing and not (spritePose.dead or spritePose.headOnly) and 1 or 0;

                if p167.auraAntlersGlow < v193 then
                    p167.auraAntlersGlow = math.min(v193, p167.auraAntlersGlow + v192);
                elseif v193 < p167.auraAntlersGlow then
                    p167.auraAntlersGlow = math.max(v193, p167.auraAntlersGlow - v192);
                end;

                for _, v2 in ClothingSprites.AuraAntlersSprites(p167.auraAntlersGlow, spritePose.clothingTint) do
                    v170 = v170 + 1;
                    local v194 = spriteLabel(p167, v170);
                    drawCapturedSprite(v194, v2, spritePose.torsoY, spritePose.direction);
                    v194.ZIndex = spriteLayer(v180, v2.u);
                end;
            elseif ClothingSprites.IsAnimalSpirit(dynamic) then
                if not (spritePose.dead or spritePose.headOnly) then
                    local v195 = ClothingSprites.SpiritSprite(dynamic, p168, p167.velY, spritePose.clothingTint);

                    if v195 then
                        v170 = v170 + 1;
                        local v196 = spriteLabel(p167, v170);
                        drawCapturedSprite(v196, v195, spritePose.torsoY, spritePose.direction);
                        v196.ZIndex = spriteLayer(v180, v195.u);
                    end;
                end;
            elseif dynamic == "ghostPirateHead" then
                for _, v2 in ClothingSprites.GhostPirateHeadSprites(p168, spritePose.hasScimitar, spritePose.zombie or spritePose.headOnly, spritePose.dead or spritePose.headOnly, spritePose.clothingTint) do
                    v170 = v170 + 1;
                    local v197 = spriteLabel(p167, v170);
                    drawCapturedSprite(v197, v2, spritePose.torsoY, spritePose.direction);
                    v197.ZIndex = spriteLayer(v180, v2.u);
                end;
            elseif dynamic == "ghostPirateCharm" then
                for _, v2 in ClothingSprites.GhostPirateCharmSprites(p168, spritePose.charmPunch, spritePose.zombie or spritePose.headOnly, spritePose.clothingTint) do
                    v170 = v170 + 1;
                    local v198 = spriteLabel(p167, v170);
                    drawCapturedSprite(v198, v2, spritePose.torsoY, spritePose.direction);
                    v198.ZIndex = spriteLayer(v180, v2.u);
                end;
            elseif dynamic == "floatingThrone" then
                for _, v2 in ClothingSprites.FloatingThroneSprites(state == "Jump" and true or state == "Fall", spritePose.skinTint, spritePose.skinFade, spritePose.clothingTint) do
                    v170 = v170 + 1;
                    local v199 = spriteLabel(p167, v170);
                    drawCapturedSprite(v199, v2, spritePose.torsoY, spritePose.direction);
                    v199.ZIndex = spriteLayer(v180, v2.u);
                end;
            elseif legacy then
                v170 = v170 + 1;
                local v200 = spriteLabel(p167, v170);
                local v201, v202, v203 = ClothingSprites.LegacyFrame(p168, Random_new_ret);
                local LEGACY_CELL = ClothingSprites.LEGACY_CELL;
                local v204 = LEGACY_CELL * v202;
                local v205 = LEGACY_CELL * v203;
                draw(v200, ClothingSprites.LEGACY_SHEET, (legacy.col + v201) * LEGACY_CELL, legacy.row * LEGACY_CELL, LEGACY_CELL, LEGACY_CELL, -v204 / 2, spritePose.torsoY + 32 - ClothingSprites.LEGACY_LIFT - v205 / 2, spritePose.direction, nil, 0, false, v204, v205);
                v200.ImageTransparency = 1 - ClothingSprites.LEGACY_ALPHA;
                v200.ResampleMode = Enum.ResamplerMode.Pixelated;
                v200.ZIndex = 2;
            end;
        end;

        if not v175 then
            p167.auraAntlersGlow = 0;
            p167.auraAntlersAt = 0;
        end;

        if not v176 then
            p167.matrixAura = nil;
        end;

        if not v177 then
            p167.draconicSoulAura = nil;
        end;

        if not v178 then
            p167.ultravioletAura = nil;
        end;

        if not v179 then
            p167.healingTome = nil;
        end;
    else
        p167.auraAntlersGlow = 0;
        p167.auraAntlersAt = 0;
        p167.matrixAura = nil;
        p167.draconicSoulAura = nil;
        p167.ultravioletAura = nil;
        p167.healingTome = nil;
    end;

    for i = v170 + 1, #p167.spriteLabels do
        p167.spriteLabels[i].Visible = false;
        local _ = i;
    end;
end;

local u206 = {
    backRotation = 0,
    chestRotation = 0,
    ringRotation = 0,
    ringGlowRotation = 0,
    orbs = Vector2.zero
};

local function syncShadow(p207: any, p208: string) -- Line: 1181
    -- upvalues: Color3_new_ret (copy)
    local v209 = p207.shadowLabels[p208];

    if not v209 then
        return;
    end;

    local v210 = p207.labels[p208];
    v209.Visible = v210.Visible;

    if not v209.Visible then
        return;
    end;

    local table_unpack_ret, v211, v212, v213 = table.unpack(p207.shadowFrame);
    v209.Image = v210.Image;
    v209.ImageRectOffset = v210.ImageRectOffset;
    v209.ImageRectSize = v210.ImageRectSize;
    v209.ImageTransparency = v210.ImageTransparency;
    v209.Rotation = v210.Rotation;
    v209.Position = UDim2.fromScale(((v210.Position.X.Scale - 0.5) * 416 - table_unpack_ret) / v212, ((v210.Position.Y.Scale - 0.5) * 416 - v211) / v213);
    v209.Size = UDim2.fromScale(v210.Size.X.Scale * 416 / v212, v210.Size.Y.Scale * 416 / v213);
    local v214 = p207.shadowOverlays[p208];

    if v214 then
        local v215 = p207.overlays[p208];
        local v216;

        if v215 == nil then
            v216 = false;
        else
            v216 = v215.Visible;
        end;

        v214.Visible = v216;

        if v214.Visible and v215 then
            v214.Image = v215.Image;
            v214.ImageRectOffset = v215.ImageRectOffset;
            v214.ImageRectSize = v215.ImageRectSize;
            v214.ImageTransparency = v215.ImageTransparency;
            v214.ZIndex = v215.ZIndex;
            v214.ImageColor3 = Color3_new_ret;
        end;
    end;
end;

local function flushShadow(p217) -- Line: 1215
    -- upvalues: PIXEL_SIZE (copy), syncShadow (copy)
    if not (p217.shadowStale and p217.shadowGui.Enabled) then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret < p217.shadowNextAt then
        return;
    end;

    p217.shadowStale = false;
    p217.shadowNextAt = os_clock_ret + 0.05;
    local shadowPending = p217.shadowPending;

    if shadowPending then
        p217.shadowPending = nil;
        local table_unpack_ret, v218, v219, v220, v221, v222, v223, v224, v225 = table.unpack(shadowPending);
        p217.shadowGui.Size = UDim2.fromScale(v219 * PIXEL_SIZE, v220 * PIXEL_SIZE);
        p217.shadowGui.StudsOffsetWorldSpace = Vector3.new((v221 - 4) * PIXEL_SIZE + v223, -(v222 + 4) * PIXEL_SIZE + v224, p217.shadowGui.StudsOffsetWorldSpace.Z);
        p217.shadowClip.Size = UDim2.fromScale(1, v225);
        p217.silhouette.Size = UDim2.fromScale(1, 1 / v225);
        p217.shadowFrame = {
            table_unpack_ret,
            v218,
            v219,
            v220
        };
    end;

    for i in pairs(p217.shadowLabels) do
        syncShadow(p217, i);
    end;
end;

function u1.FlushShadow(p226) -- Line: 1238
    -- upvalues: flushShadow (copy)
    flushShadow(p226);
end;

local function drawBack(p227, p228) -- Line: 1244
    -- upvalues: ItemTint (copy), ItemEffectsConfig (copy), draw (copy), Color3_new_ret (copy)
    local labels = p227.labels;
    local backDraw = p227.backDraw;
    labels.BackRight.Visible = false;
    labels.BackFront.Visible = false;
    labels.BackRight.ImageTransparency = 0;
    labels.Back.ImageTransparency = 0;
    labels.BackFront.ImageTransparency = 0;
    local Back = p227.overlays.Back;

    if Back then
        Back.Visible = false;
    end;

    local BackFront = p227.overlays.BackFront;

    if BackFront then
        BackFront.Visible = false;
    end;

    if not backDraw then
        return 0, 0, 0;
    end;

    local item = backDraw.item;
    local y = backDraw.y;
    local direction = backDraw.direction;
    local v229 = ItemTint.Resolve(item, "worn");
    local v230;

    if v229 and v229.rainbow then
        local os_clock_ret = os.clock();
        local tint = backDraw.tint;
        v230 = ItemTint.RainbowColor(os_clock_ret, 2);

        if tint then
            v230 = ItemTint.Combine(v230, tint);
        end;
    elseif v229 and v229.base then
        v230 = ItemTint.Combine(v229.base, backDraw.tint);
    else
        v230 = backDraw.tint;
    end;

    local v231 = item.x + backDraw.col * 32;
    local recipe = backDraw.recipe;

    if recipe == "orbs" then
        local ORBS = ItemEffectsConfig.ORBS;
        local v232 = -(ORBS.xBase + ORBS.xAmp * p228.orbs.X);
        local v233 = y + 32 - (ORBS.yBase + ORBS.yAmp * p228.orbs.Y);
        draw(labels.Back, item.sheet, v231, item.y, 32, 32, math.round(v232 - 16), math.round(v233 - 16), direction, v230);
        draw(labels.BackRight, item.sheet, v231, item.y, 32, 32, math.round(v232 + ORBS.gap - 16), math.round(v233 - 16), direction, v230);
        local v234 = math.abs(v232) + 16;

        return math.max(v234, v232 + ORBS.gap + 16), v233 - 16, v233 + 16;
    end;

    if recipe == "rings" then
        local RINGS = ItemEffectsConfig.RINGS;
        local v235 = y + RINGS.offsetY;
        draw(labels.Back, item.sheet, v231, item.y, 32, 32, -16, v235, direction, v230, p228.ringRotation);
        local v236 = 32 * RINGS.glowScale;
        draw(labels.BackRight, item.sheet, v231, item.y, 32, 32, -v236 / 2, v235 + 16 - v236 / 2, direction, v230, p228.ringGlowRotation, nil, v236, v236);
        labels.BackRight.ImageTransparency = RINGS.glowTransparency;
        draw(labels.BackFront, item.sheet, item.x + 32, item.y, 32, 32, -16, v235, direction, v230, p228.ringRotation);

        return v236 / 2, v235 + 16 - v236 / 2, v235 + 16 + v236 / 2;
    end;

    if recipe == "razor" then
        local RAZOR = ItemEffectsConfig.RAZOR;
        local v237 = item.x + backDraw.razorK * RAZOR.stride * 32;
        draw(labels.Back, item.sheet, v237, item.y, 32, 32, -RAZOR.offsetX - 16, y, direction, v230);
        draw(labels.BackRight, item.sheet, v237, item.y, 32, 32, RAZOR.offsetX - 16, y, direction, v230, nil, true);

        return RAZOR.offsetX + 16, y, y + 32;
    end;

    if recipe ~= "flap4" then
        draw(labels.Back, item.sheet, v231, item.y, 32, 32, -16, y, direction, v230, p228.backRotation * direction);

        if v229 and v229.hasOverlay then
            local v238 = ItemTint.Combine(v229.overlay, backDraw.tint);
            local Back2 = p227.overlays.Back;
            local Back3 = p227.labels.Back;

            if Back2 and Back3 then
                Back2.Image = Back3.Image;
                Back2.ImageRectOffset = Back3.ImageRectOffset + Vector2.new(32, 0);
                Back2.ImageRectSize = Back3.ImageRectSize;
                Back2.ImageColor3 = v238 or Color3_new_ret;
                Back2.ImageTransparency = 0;
                Back2.ZIndex = Back3.ZIndex;
                Back2.Visible = true;
            end;
        end;

        if backDraw.front then
            draw(labels.BackFront, item.sheet, item.x + 32, item.y, 32, 32, -16, y, direction, v230, p228.backRotation * direction);
        end;

        return 0, 0, 0;
    end;

    local FLAP4 = ItemEffectsConfig.FLAP4;
    local v239 = item.x + backDraw.flapFrame % 2 * 32;
    local v240 = item.y + backDraw.flapFrame // 2 * 32;
    local v241 = y + 32 + FLAP4.offsetY - 16;
    draw(labels.Back, item.sheet, v239, v240, 32, 32, -FLAP4.offsetX - 32, v241, direction, v230);
    draw(labels.BackRight, item.sheet, v239, v240, 32, 32, FLAP4.offsetX, v241, direction, v230, nil, true);

    return FLAP4.offsetX + 32, v241, v241 + 32;
end;

local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);

local function setSnore(p242: any, p243: number?) -- Line: 1324
    -- upvalues: Font_new_ret (copy)
    local snore = p242.snore;

    if not p243 then
        if snore then
            for _, v in snore.tweens do
                v:Cancel();
            end;

            for _, v in snore.labels do
                v.Visible = false;
            end;

            snore.tweens = {};
            snore.generation = snore.generation + 1;
        end;

        return;
    end;

    if not snore then
        local v244 = {};

        for i = 1, 3 do
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Snore" .. i;
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = Font_new_ret;
            TextLabel.Text = i == 2 and "Z" or "z";
            TextLabel.TextScaled = true;
            TextLabel.TextColor3 = Color3.fromRGB(226, 241, 255);
            TextLabel.TextStrokeColor3 = Color3.fromRGB(20, 53, 66);
            TextLabel.TextStrokeTransparency = 0.58;
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            TextLabel.ZIndex = 70;
            TextLabel.Visible = false;
            TextLabel.Parent = p242.gui;
            v244[i] = TextLabel;
            local _ = i;
        end;

        snore = {
            generation = 0,
            labels = v244,
            tweens = {}
        };
        p242.snore = snore;
    end;

    for _, v in snore.tweens do
        v:Cancel();
    end;

    snore.tweens = {};
    snore.generation = snore.generation + 1;
    local generation = snore.generation;
    local TweenService = game:GetService("TweenService");

    for i, v in snore.labels do
        local v245 = (i == 2 and 9 or 7) / 416;
        v.Size = UDim2.fromScale(v245, v245);
        local UDim2_fromScale_ret = UDim2.fromScale(9 * p243 / 416 + 0.5, 0.47836538461538464);
        local UDim2_fromScale_ret2 = UDim2.fromScale(((i - 2) * 2 + 2) * p243 / 416 + 0.5, 0.4326923076923077);
        v.Position = UDim2_fromScale_ret;
        v.TextTransparency = 1;
        v.TextStrokeTransparency = 1;
        v.Visible = true;
        local u246 = TweenService:Create(v, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1), {
            TextTransparency = 1,
            TextStrokeTransparency = 1,
            Position = UDim2_fromScale_ret2
        });
        table.insert(snore.tweens, u246);
        task.delay((i - 1) * 2.4 / 3, function() -- Line: 1376
            -- upvalues: snore (copy), generation (copy), v (copy), UDim2_fromScale_ret (copy), u246 (copy)
            if snore.generation ~= generation then
                return;
            end;

            v.Position = UDim2_fromScale_ret;
            v.TextTransparency = 0;
            v.TextStrokeTransparency = 0.58;
            u246:Play();
        end);
    end;
end;

function u1.ApplyPose(u247: any, p248: table) -- Line: 1385
    -- upvalues: VE_RAINBOW_SHIFT (copy), ItemTint (copy), u206 (copy), ItemAtlas (copy), u1 (copy), Zombie (copy), Color3_fromRGB_ret5 (copy), u16 (copy), u19 (copy), SkinPalette (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), RoleQuests (copy), u20 (copy), Glitchboard (copy), draw (copy), u7 (copy), u18 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), u9 (copy), u12 (copy), u8 (copy), drawOverlay (copy), ItemEffectsConfig (copy), u5 (copy), u2 (copy), PhainonWings (copy), drawBack (copy), NebulaPickaxe (copy), drawThumbSign (copy), u15 (copy), CosmicFist (copy), u17 (copy), AssetImages (copy), Vector2_new_ret3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u24 (copy), TileConfig (copy), u14 (copy), setSnore (copy), wornSpriteItems (copy), u125 (copy), wornSetLook (copy), ClothingSprites (copy), drawClothingSprites (copy), flushShadow (copy)
    local labels = u247.labels;
    local os_clock_ret = os.clock();
    table.clear(u247.rainbowLabels);

    local function applyRainbow(p249: userdata, p250: any, p251) -- Line: 1389
        -- upvalues: VE_RAINBOW_SHIFT (ref), u247 (copy), os_clock_ret (copy), ItemTint (ref)
        if p250.visualEffect ~= VE_RAINBOW_SHIFT then
            return p251;
        end;

        table.insert(u247.rainbowLabels, {
            label = p249,
            baseTint = p251
        });
        local v252 = ItemTint.RainbowColor(os_clock_ret, 2);

        if p251 then
            return ItemTint.Combine(v252, p251);
        end;

        return v252;
    end;

    local itemFx = p248.itemFx;
    local v253 = not itemFx and {} or itemFx.cols;
    local v254 = p248.itemMotion or u206;
    local facing = p248.facing;
    local Feet = u247.equipment.Feet;
    local v255;

    if Feet == nil then
        v255 = false;
    else
        v255 = Feet == ItemAtlas[u1.FLOATING_LEAF_ID];
    end;

    local v256;

    if p248.state == "Walk" then
        v256 = not v255;
    else
        v256 = false;
    end;

    local v257 = p248.state == "Sit";
    local v258;

    if u247.canvas then
        v258 = u247.canvas;
    elseif v257 then
        v258 = u247.backGui;
    else
        v258 = u247.gui;
    end;

    labels.Back.Parent = v258;
    labels.BackRight.Parent = v258;
    local v259 = p248.state == "Jump" and true or p248.state == "Fall";
    local stride = p248.stride;
    local v260;

    if p248.emote == "cheer" and not (p248.dead or v257) then
        local math_sin_ret = math.sin((p248.emotePhase or 0) * 3.141592653589793 / 0.4);
        local v261 = math.abs(math_sin_ret) * 3;
        v260 = math.round(v261);
    else
        v260 = 0;
    end;

    local v262 = (p248.emote ~= "dance" or (p248.danceLeg == nil or (p248.dead or v257))) and 0 or -p248.danceLeg;
    local v263;

    if p248.dead or (p248.state == "Sit" or p248.state == "Swim") then
        v263 = nil;
    else
        v263 = p248.hatToss;
    end;

    local v264 = 0;
    local v265, v266;

    if v263 then
        local function lerp(p267: number, p268: number, p269: number) -- Line: 1422
            return p267 + (p268 - p267) * math.clamp(p269, 0, 1);
        end;

        local function ease(p270: number) -- Line: 1423
            local math_clamp_ret = math.clamp(p270, 0, 1);

            return 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
        end;

        if v263 < 0.07 then
            local math_clamp_ret = math.clamp(v263 / 0.07, 0, 1);
            local v271 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            v265 = v271 * -9;
            v266 = v271 * -4;
            math.round(v271);
            v264 = math.round(v271 * 2);
        elseif v263 < 0.13 then
            local v272 = (v263 - 0.07) / 0.06;
            v265 = math.clamp(v272 * v272, 0, 1) * 20 + -9;
            v266 = math.clamp(v272, 0, 1) * 12 + -4;
            math.round(2 * v272);
        elseif v263 < 0.26 then
            local math_clamp_ret = math.clamp((v263 - 0.13) / 0.13, 0, 1);
            local v273 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            v265 = math.clamp(v273, 0, 1) * -8 + 11;
            v266 = math.clamp(v273, 0, 1) * -4 + 8;
            local _ = v273 < 0.5;
            local _ = v273 < 0.6;
        elseif v263 < 0.4 then
            local math_clamp_ret = math.clamp((v263 - 0.26) / 0.14, 0, 1);
            local v274 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            v265 = math.clamp(v274, 0, 1) * -8 + 3;
            v266 = math.clamp(v274, 0, 1) * -18 + 4;
        else
            local math_clamp_ret = math.clamp((v263 - 0.4) / 0.12, 0, 1);
            local v275 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            v265 = math.clamp(v275, 0, 1) * 5 + -5;
            v266 = math.clamp(v275, 0, 1) * 14 + -14;
        end;
    else
        v266 = 0;
        v265 = 0;
    end;

    local v276 = 0;
    local v277 = 0;
    local math_min_ret = math.min(v264, 1);
    local v278;

    if p248.swimAngle == nil then
        v278 = false;
    else
        v278 = not p248.dead and not p248.burning;
    end;

    local v279;

    if p248.dead or (v257 or v278) then
        v279 = nil;
    else
        v279 = p248.combat;
    end;

    local v280 = not (v279 and v279.lift) and 0 or math.round(v279.lift);
    local u281 = -16 - v260 - v280 + v262 + v276;
    local xmlOptions = p248.xmlOptions;
    local xmlTransforms = p248.xmlTransforms;

    if xmlOptions and (xmlOptions.clothingOffsetFromShoes ~= 0 and not v257) then
        u281 = u281 + xmlOptions.clothingOffsetFromShoes;
    end;

    u247.torsoY = u281;
    local v282 = u281 - 8;
    local v283 = (stride - 1) * 2 * 3.141592653589793 / 16;
    local v284 = not v256 and 0 or math.sin(v283);
    local Shirt = u247.equipment.Shirt;
    local v285;

    if Shirt == nil then
        v285 = false;
    else
        v285 = Shirt.visualEffect == 8;
    end;

    local Hair = u247.equipment.Hair;
    local v286;

    if p248.zombie == true then
        v286 = not p248.dead;
    else
        v286 = false;
    end;

    local v287 = not v286;

    if v287 then
        if Hair == nil then
            v287 = false;
        else
            v287 = Hair == ItemAtlas[1216] and true or Hair == ItemAtlas[2030];
        end;
    end;

    local Hat = u247.equipment.Hat;
    local v288 = not v286;

    if v288 then
        if Hat == nil then
            v288 = false;
        else
            v288 = Hat == ItemAtlas[u1.GHOSTKING_GLORY_ID];
        end;
    end;

    local v289;

    if v288 then
        v289 = not v287;
    else
        v289 = v288;
    end;

    local v290;

    if v286 then
        v290 = Zombie.TINT;
    elseif v287 then
        v290 = Color3_fromRGB_ret5;
    else
        v290 = nil;
    end;

    local v291 = p248.cursed and 0 or u247.skin;
    local v292 = u16[v291] or 1;
    local u293;

    if v287 then
        u293 = Color3_fromRGB_ret5;
    elseif v291 == 0 then
        u293 = u19;
    else
        u293 = SkinPalette[v291] or Color3_new_ret;
    end;

    if p248.cursed then
        u293 = Color3_fromRGB_ret6;
    elseif p248.dead then
        u293 = Color3_fromRGB_ret2;
    elseif p248.playmodTint then
        u293 = p248.playmodTint;
    elseif v286 then
        u293 = Zombie.TINT;
    elseif v289 then
        u293 = Color3_fromRGB_ret;
    end;

    if not (p248.cursed or (p248.dead or (not p248.hurtFlash or p248.hurtFlash <= 0))) then
        u293 = u293:Lerp(Color3_fromRGB_ret3, p248.hurtFlash);
    end;

    local v294;

    if p248.cursed or (u247.roleSkin == nil or v291 ~= 0 and SkinPalette[v291] == nil) then
        v294 = nil;
    else
        v294 = RoleQuests.BY_ENUM[u247.roleSkin];
    end;

    local v295;

    if v294 then
        v295 = v294.skinSheet;
    else
        v295 = (SkinPalette[v291] or v291 == 0) and "player_head.png" or "player_head_skin" .. v291 .. ".png";
    end;

    local u296 = (v287 or (p248.cursed or (p248.dead or (p248.playmodTint or v286)))) and 0 or (v289 and 0.4 or (u20[v291] or 0));
    local v297;

    if Feet and Feet == ItemAtlas[5022] then
        v297 = ItemAtlas[5018];
    else
        v297 = nil;
    end;

    local v298 = v297 ~= nil;
    local v299 = p248.burning and 1 or ((p248.state == "Jump" or v259 and p248.fallProgress < 0.42) and 1 or 0);
    local v300;

    if p248.burning then
        v300 = 1;
    elseif v256 then
        local math_cos_ret = math.cos(v283);
        local v301 = math.max(0, math_cos_ret) * 2;
        v300 = math.round(v301);
    else
        v300 = v299;
    end;

    if p248.burning then
        v299 = 1;
    elseif v256 then
        local v302 = -math.cos(v283);
        local v303 = math.max(0, v302) * 2;
        v299 = math.round(v303);
    end;

    local buildLegs = p248.buildLegs;

    if buildLegs and not p248.burning then
        v300 = buildLegs.X;
        v299 = buildLegs.Y;
    end;

    if v263 and not v259 then
        v299 = math_min_ret + v276;
        v300 = v277 + v276;
    end;

    if v279 and not (v259 or p248.burning) then
        if v279.footFront and v279.footFront > 0 then
            v299 = math.max(v299, v279.footFront);
        end;

        if v279.footBack and v279.footBack > 0 then
            v300 = math.max(v300, v279.footBack);
        end;
    end;

    if itemFx and (itemFx.legFront and (itemFx.legBack and (v256 and not p248.burning))) then
        v299 = -math.round(itemFx.legFront);
        v300 = -math.round(itemFx.legBack);
    end;

    local emote = p248.emote;
    local v304 = p248.emotePhase or 0;

    if emote == "dance" and p248.danceLeg ~= nil then
        v300 = -p248.danceLeg;
        v299 = v300;
    elseif emote == "cheer" then
        v300 = v260 > 1 and 1 or 0;

        if v260 > 1 then
            v299 = 1;
        else
            v299 = 0;
        end;
    end;

    local u305;

    if v257 then
        u305 = nil;
    else
        u305 = u247.ride;
    end;

    local v306;

    if Feet == nil then
        v306 = false;
    else
        v306 = Feet.id == Glitchboard.ITEM;
    end;

    if v306 then
        local v307 = not p248.board and 0 or p248.board.tilt;
        local v308 = not p248.board and 0 or p248.board.tuck * 2;
        local v309 = math.max(0, v307 * 0.1) + v308;
        v300 = math.round(v309);
        local v310 = math.max(0, -v307 * 0.1) + v308;
        v299 = math.round(v310);
    end;

    local v311 = -v299;
    local v312 = -v300;
    local v313, v314, v315;

    if u305 then
        local bodyY = u305.bodyY;
        local v316 = not u305.bodyLeg and 0 or math.min(0, v311, v312);
        local math_floor_ret = math.floor(bodyY + v316 + 0.5);
        v313 = u281 + math_floor_ret;
        v314 = u281 + math_floor_ret;
        v315 = u281 + math_floor_ret;
        v282 = v282 + math_floor_ret;

        if u305.shoeWithBody then
            u281 = v314;
        end;
    else
        v315 = u281;
        v314 = v315;
        v313 = v314;
        local v317 = v315;
        v315 = v313;
        v317 = v314;
        v314 = v315;
        v317 = v313;
    end;

    local v318 = emote == "cheer";
    local v319 = v318 and "player_face1.png" or "player_face.png";
    local v320 = (u247.equipment.Shirt and 32 or 0) + (u247.equipment.Pants and 64 or 0);
    local v321 = p248.headOnly == true;
    labels.Head.Visible = v321 or not v257;
    labels.Body.Visible = not v321 and v257;

    if v321 then
        draw(labels.Head, v295, 0, 0, 32, 16, -16, v315, facing, u293, nil);
    elseif v257 then
        if v294 then
            draw(labels.Body, RoleQuests.SIT_SKIN_SHEET, v294.sitCell.X * 32, v294.sitCell.Y * 32, 32, 32, -16, v282, facing, u293);
        else
            draw(labels.Body, "player_sit.png", 0, 0, 32, 32, -16, v282, facing, u293);
        end;
    else
        draw(labels.Head, v295, v320, u305 and u305.seated and 32 or 0, 32, 28, -16, v315, facing, u293, nil);
    end;

    labels.Head.ImageTransparency = u296;
    labels.Body.ImageTransparency = u296;
    labels.LegLeft.ImageTransparency = u296;
    labels.LegRight.ImageTransparency = u296;
    labels.SoleLeft.ImageTransparency = u296;
    labels.SoleRight.ImageTransparency = u296;
    labels.Arm.ImageTransparency = u296;
    local v322;

    if v257 and p248.seatId then
        v322 = u7[p248.seatId];
    else
        v322 = nil;
    end;

    labels.SeatFront.Visible = v322 ~= nil;

    if v322 then
        draw(labels.SeatFront, "player_sit.png", v322.cell.X * 32, v322.cell.Y * 32, 32, 32, -16 + v322.offset.X, v313 + v322.offset.Y, facing);
    end;

    local v323;

    if xmlOptions == nil then
        v323 = false;
    else
        v323 = xmlOptions.shoesHidesBodyLegs;
    end;

    local v324 = not (v257 or v323) and (u305 == nil and true or u305.legs);
    labels.LegLeft.Visible = v324;
    labels.LegRight.Visible = v324;
    local v325 = not (v257 or v323) and (Feet == nil and true or (v255 or v306));
    labels.SoleLeft.Visible = v325;
    labels.SoleRight.Visible = v325;

    if v324 then
        local v326 = u18[v292];
        local v327 = u305 and not v306 and 2 or math.max(0, 2 - v300);
        local v328 = u305 and not v306 and 2 or math.max(0, 2 - v299);

        if v327 > 0 then
            draw(labels.LegLeft, v326, 0, 0, 6, 1, -8, v313 + 28, facing, u293, nil, nil, 6, v327);
        else
            labels.LegLeft.Visible = false;
        end;

        if v328 > 0 then
            draw(labels.LegRight, v326, 12, 0, 4, 1, 4, v313 + 28, facing, u293, nil, nil, 4, v328);
        else
            labels.LegRight.Visible = false;
        end;
    end;

    if v325 then
        draw(labels.SoleLeft, "player_feet.png", 8, 29, 9, 3, -8, v313 + 29 - v300, facing, u293);
        draw(labels.SoleRight, "player_feet.png", 20, 61, 7, 3, 4, v313 + 29 - v299, facing, u293);
    end;

    local actionFace = p248.actionFace;

    if actionFace == nil and (xmlTransforms and (xmlTransforms.face ~= nil and xmlTransforms.face > 0)) then
        actionFace = xmlTransforms.face;
    end;

    local v329 = v318 and not p248.dead and not p248.burning;
    local v330;

    if p248.dead or v286 then
        v330 = 5;
    elseif v329 then
        v330 = 7;
    elseif p248.burning then
        v330 = 3;
    else
        v330 = p248.talkingFrame;

        if not v330 then
            if actionFace then
                v330 = actionFace % 8;
            else
                v330 = v278 and 4 or (p248.state == "Jump" and 1 or (p248.state == "Fall" and 2 or 0));
            end;
        end;
    end;

    local v331;

    if p248.dead or (p248.burning or v286) then
        v331 = 0;
    elseif v329 or p248.talkingFrame then
        v331 = 1;
    elseif actionFace then
        v331 = actionFace // 8;
    else
        v331 = v278 and 3 or (p248.blinking and v330 == 0 and 4 or 0);
    end;

    local v332;

    if itemFx then
        v332 = itemFx.eyeCell;
    else
        v332 = itemFx;
    end;

    if v332 and not v286 then
        v330 = v332 % 8;
        v331 = v332 // 8;
    end;

    if v286 then
        u293 = Zombie.TINT;
    elseif p248.dead or (p248.burning or (v330 == 3 or v330 == 5)) then
        u293 = nil;
    elseif v331 ~= 4 then
        u293 = nil;
    end;

    local v333;

    if p248.dead or (p248.burning or (v330 == 3 or v330 == 5)) then
        v333 = nil;
    elseif v330 == 0 and v331 == 0 then
        v333 = Color3_fromRGB_ret4;
    else
        v333 = u293;
    end;

    local v334 = v330 == 0 and v331 == 0 and 5 or 0;
    local v335 = not v318 and v331 <= 3;
    local v336 = -16;
    local v337;

    if p248.danceFaceOffset and not (p248.dead or p248.burning) then
        v336 = v336 + p248.danceFaceOffset.X;
        v337 = v315 + p248.danceFaceOffset.Y;
    else
        v337 = v315;
    end;

    if emote == "fp" and not (p248.dead or p248.burning) then
        local v338 = v304 - u1.FACEPALM_SLAP_TIME;

        if v338 >= 0 then
            v336 = v336 + math.sin(6.283185307179586 * (v304 * 1000 % 600) / 600) * 0.75;
            v337 = v337 + math.min(v338, 1.5);
        end;
    end;

    local v339;

    if u293 == nil and not (p248.dead or (p248.burning or (v330 == 3 or v330 == 5))) then
        v339 = p248.eyeColor;
    else
        v339 = nil;
    end;

    draw(labels.Eyes, v318 and "player_eyes1.png" or "player_eyes.png", v330 * 32, v331 * 32 + v334, 32, 9 - v334, v336, v337 + v334, facing, u293 or v339);
    local v340 = p248.muted or p248.cursed;

    if v340 then
        local v341;

        if p248.cursed then
            v341 = Color3_fromRGB_ret7;
        else
            v341 = nil;
        end;

        draw(labels.Face, "player_face.png", 192, 0, 32, 32, -16, v315, facing, v341);
    else
        draw(labels.Face, v319, v330 * 32, v331 * 32, 32, 32, v336, v337, facing, v333);
    end;

    local FaceSkin = labels.Face:FindFirstChild("FaceSkin");

    if FaceSkin then
        if v335 then
            v335 = not v340;
        end;

        FaceSkin.Visible = v335;

        if v335 then
            FaceSkin.Image = labels.Face.Image;
            FaceSkin.ImageRectOffset = labels.Face.ImageRectOffset + Vector2.new(0, 128);
            FaceSkin.ImageRectSize = labels.Face.ImageRectSize;
            FaceSkin.ImageColor3 = u293;
            FaceSkin.ImageTransparency = 1 - (1 - labels.Face.ImageTransparency) * (1 - u296);
        end;
    end;

    local v342 = not v286;

    if v342 then
        if u247.equipment.FaceItem == nil then
            v342 = false;
        else
            v342 = u247.equipment.FaceItem == ItemAtlas[3774];
        end;
    end;

    local v343 = not p248.cursed;

    if v343 then
        if v291 == 9 then
            v343 = false;
        else
            v343 = not v287 and not v342;
        end;
    end;

    labels.Eyes.Visible = v343;
    local v344;

    if v340 == true then
        v344 = true;
    elseif v291 == 9 then
        v344 = false;
    else
        v344 = not v287 and not v342;
    end;

    labels.Face.Visible = v344;

    local function resolveSlotTint(p345: userdata, p346: any, p347) -- Line: 1700
        -- upvalues: ItemTint (ref), u293 (ref), Shirt (copy), VE_RAINBOW_SHIFT (ref), u247 (copy), os_clock_ret (copy), u296 (copy)
        local v348 = ItemTint.Resolve(p346, "worn", u293, Shirt);

        if not v348 then
            return p347, nil, false, 0, 0;
        end;

        if v348.rainbow then
            local v349;

            if p346.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = p345,
                    baseTint = p347
                });
                v349 = ItemTint.RainbowColor(os_clock_ret, 2);

                if p347 then
                    v349 = ItemTint.Combine(v349, p347);
                end;
            else
                v349 = p347;
            end;

            return v349, nil, false, 0, 0;
        end;

        local visualEffect = p346.visualEffect;

        if visualEffect == ItemTint.VE_SKINTINT then
            return u293, nil, false, u296, 0;
        end;

        if visualEffect == ItemTint.VE_COLORIZE_WITH_SKIN then
            return ItemTint.Combine(v348.base, p347), u293, true, 0, u296;
        end;

        local v350 = ItemTint.Combine(v348.base, p347);

        if v348.hasOverlay then
            return v350, ItemTint.Combine(v348.overlay, p347), true, 0, 0;
        end;

        return v350, nil, false, 0, 0;
    end;

    local v351;

    if Hair then
        v351 = Hair.visualEffect;
    else
        v351 = Hair;
    end;

    local FaceItem = u247.equipment.FaceItem;
    local v352;

    if FaceItem then
        v352 = FaceItem.visualEffect;
    else
        v352 = FaceItem;
    end;

    local FaceItem2 = labels.FaceItem;
    local v353;

    if v352 == 13 then
        v353 = 40;
    elseif FaceItem and bit32.btest(FaceItem.itemCategory or 0, 32) then
        v353 = u9.Hat + 1;
    elseif v351 and (v351 >= 15 and (v351 <= 17 and (Hair and not bit32.btest(Hair.itemCategory or 0, 32)))) then
        v353 = u9.Hair + 1;
    else
        v353 = u9.FaceItem;
    end;

    FaceItem2.ZIndex = v353;

    for i, v in pairs({
        Shirt = v314,
        FaceItem = v315 - ((v352 == 23 or v352 == 24) and 16 or (not (FaceItem and u12[FaceItem]) and 0 or u12[FaceItem])),
        Hair = v315 - ((v351 == 12 or v351 == 17) and 0 or (v351 == 47 and 6 or 16)),
        Hat = v315 - 16
    }) do
        local v354 = u247.equipment[i];

        if i == "FaceItem" and (p248.cursed or itemFx and itemFx.hideFaceItem or v352 == 28) then
            v354 = nil;
        end;

        labels[i].Visible = v354 ~= nil;
        local v355 = u247.overlays[i];

        if v355 then
            v355.Visible = false;
        end;

        if v354 then
            local hairColor = p248.hairColor;
            local v356;

            if i == "Hair" and hairColor then
                v356 = ItemTint.Combine(hairColor, v290);
            else
                v356 = v290;
            end;

            local v357, v358, v359, v360, v361 = resolveSlotTint(labels[i], v354, v356);
            local v362;

            if i == "Hat" then
                v362 = u8[v354] == true;
            else
                v362 = false;
            end;

            if v362 then
                v362 = facing < 0;
            end;

            draw(labels[i], v354.sheet, v354.x + (v253[i] or 0) * 32, v354.y, 32, 32, -16, v, facing, v357, nil, v362);
            labels[i].ImageTransparency = v360;

            if v359 then
                drawOverlay(u247, i, 32, v358, v361);
            end;
        end;
    end;

    local Pants = u247.equipment.Pants;
    local v363;

    if u305 then
        v363 = u305.pants;
    else
        v363 = xmlOptions and xmlOptions.hidePants and "hidden" or "normal";
    end;

    local v364;

    if Pants == nil and not v257 then
        v364 = v257;
    else
        v364 = v363 ~= "hidden";
    end;

    labels.Pants.Visible = v364;
    labels.Pants.ZIndex = v363 == "under" and 32 or (v363 ~= "normal" and v363 ~= "hidden" and 35 or u9.Pants);
    local Pants2 = u247.overlays.Pants;

    if Pants2 then
        Pants2.Visible = false;
    end;

    if v257 then
        local v365;

        if Pants then
            v365 = ItemTint.Resolve(Pants, "worn", u293, Shirt);
        else
            v365 = nil;
        end;

        local v366 = false;
        local v367;

        if v365 and v365.rainbow then
            local Pants3 = labels.Pants;
            local v368;

            if Pants.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = Pants3,
                    baseTint = v290
                });
                v368 = ItemTint.RainbowColor(os_clock_ret, 2);

                if v290 then
                    v368 = ItemTint.Combine(v368, v290);
                end;
            else
                v368 = v290;
            end;

            v367 = v368 or Color3_new_ret;
        elseif v365 and v365.base then
            if Pants and Pants.visualEffect == ItemTint.VE_SKINTINT then
                v367 = u293;
                v366 = true;
            else
                v367 = ItemTint.Combine(v365.base, v290);
            end;
        elseif v290 then
            v367 = v290;
        elseif Pants then
            v367 = p248.pantsTint or u293;
            v366 = p248.pantsTint == nil;
        else
            v367 = u293;
            v366 = true;
        end;

        draw(labels.Pants, "player_sit.png", 32, 0, 32, 32, -16, v313 + 9, facing, v367);
        labels.Pants.ImageTransparency = not v366 and 0 or u296;
    elseif Pants and v363 ~= "hidden" then
        local v369, v370, v371, v372, v373 = resolveSlotTint(labels.Pants, Pants, v290);
        draw(labels.Pants, Pants.sheet, Pants.x + (v253.Pants or 0) * 32, Pants.y, 32, 32, -16, v314 + ((v363 == "under" or v363 == "over") and 1 or (v363 == "moto" and -1 or 0)), facing, v369);
        labels.Pants.ImageTransparency = v372;

        if v371 then
            drawOverlay(u247, "Pants", 32, v370, v373);
        end;
    end;

    local Chest = u247.equipment.Chest;
    labels.Chest.Visible = Chest ~= nil;
    local Chest2 = u247.overlays.Chest;

    if Chest2 then
        Chest2.Visible = false;
    end;

    u247.chestRotation = v254.chestRotation;

    if Chest then
        local v374 = Chest.id or 0;
        local v375;

        if itemFx == nil then
            v375 = not ItemEffectsConfig.FRONT_LAYER_EXCLUDE[v374] and (ItemEffectsConfig.FRONT_LAYER_FORCE[v374] == true and true or bit32.btest(Chest.itemCategory or 0, ItemEffectsConfig.FRONT_FLAG));
        else
            v375 = itemFx.chestFront;
        end;

        local v376;

        if v375 then
            v376 = u9.Hat + 1;
        else
            v376 = u9.Chest;
        end;

        labels.Chest.ZIndex = v376;
        local v377, v378, v379, v380, v381 = resolveSlotTint(labels.Chest, Chest, v290);
        draw(labels.Chest, Chest.sheet, Chest.x + (v253.Chest or 0) * 32, Chest.y, 32, 32, -16, v314, facing, v377, v254.chestRotation * facing);
        labels.Chest.ImageTransparency = v380;

        if v379 then
            drawOverlay(u247, "Chest", 32, v378, v381);
        end;
    end;

    local Back = u247.equipment.Back;
    local v382 = 0;
    local v383 = 0;
    local v384 = 0;
    labels.BackRight.Visible = false;
    labels.BackRight.ZIndex = 10;
    labels.BackFront.Visible = false;
    labels.BackRight.ImageTransparency = 0;
    labels.Back.ImageTransparency = 0;
    labels.BackFront.ImageTransparency = 0;
    local Back2 = u247.overlays.Back;

    if Back2 then
        Back2.Visible = false;
    end;

    local BackFront = u247.overlays.BackFront;

    if BackFront then
        BackFront.Visible = false;
    end;

    u247.backDraw = nil;

    if Back then
        local v385 = u5[Back];

        if not v385 then
            if Back.name == "Legendary Wings" or Back.sheet == "ld_wn.png" then
                v385 = u2;
            else
                v385 = nil;
            end;
        end;

        if v385 then
            local v386 = p248.wingFrame or (v385.pairedY and 0 or v385.frames - 1);
            local v387 = v385.cells and v385.cells[v386 + 1];
            local v388, v389;

            if v387 then
                v388 = v385.x + v387[1] * v385.size;
                v389 = v385.y + v387[2] * v385.height;
            else
                local v390 = v386 % v385.frames;
                v388 = v385.x + v390 % v385.columns * v385.size;
                v389 = v385.y + math.floor(v390 / v385.columns) * v385.height;
            end;

            local v391 = v385.size * v385.scale;
            local v392 = v385.height * v385.scale;
            v383 = v314 + v385.offsetY;
            local Back3 = labels.Back;
            local v393;

            if Back.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = Back3,
                    baseTint = v290
                });
                v393 = ItemTint.RainbowColor(os_clock_ret, 2);

                if v290 then
                    v393 = ItemTint.Combine(v393, v290);
                end;
            else
                v393 = v290;
            end;

            if Back.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = labels.BackRight,
                    baseTint = v290
                });
            end;

            local v394 = -v385.attachX - v391;

            if v385.pairedY and (not u247.canvas and workspace.CurrentCamera) then
                local v395 = PhainonWings.Fit(workspace.CurrentCamera.ViewportSize);
                v391 = v391 * v395;
                v392 = v392 * v395;
                v394 = -6 + (v394 + 6) * v395;
                v383 = v314 + 13 + (v385.offsetY - 13) * v395;
            end;

            if v385.pairedY then
                draw(labels.Back, v385.sheet, v388, v389 + v385.pairedY, v385.size, v385.height, -v394 - v391, v383, facing, v393, nil, nil, v391, v392);
                labels.BackRight.ZIndex = 11;
                draw(labels.BackRight, v385.sheet, v388, v389, v385.size, v385.height, v394, v383, facing, v393, nil, nil, v391, v392);
            else
                draw(labels.Back, v385.sheet, v388, v389, v385.size, v385.height, v394, v383, facing, v393, nil, nil, v391, v392);
                draw(labels.BackRight, v385.sheet, v388, v389, v385.size, v385.height, v385.attachX, v383, facing, v393, nil, true, v391, v392);
            end;

            v382 = -v394;
            v384 = v383 + v392;
        else
            local v396;

            if itemFx then
                v396 = v253.Back or 0;
            else
                v396 = (not p248.wingFrame or p248.wingFrame <= 0) and 0 or p248.wingFrame;
            end;

            local v397 = v314 + (Back.name == "Saturday Wings" and 8 or 0);
            local v398 = Back.id or 0;
            local v399;

            if itemFx == nil then
                v399 = ItemEffectsConfig.BACK_RECIPES[v398];
            else
                v399 = itemFx.backRecipe;
            end;

            local v400;

            if itemFx == nil then
                if v399 == "orbs" or (v399 == "razor" or v399 == "flap4") then
                    v400 = false;
                else
                    v400 = not ItemEffectsConfig.FRONT_LAYER_EXCLUDE[v398] and (ItemEffectsConfig.FRONT_LAYER_FORCE[v398] == true and true or bit32.btest(Back.itemCategory or 0, ItemEffectsConfig.FRONT_FLAG));
                end;
            else
                v400 = itemFx.backFront;
            end;

            u247.backDraw = {
                item = Back,
                y = v397,
                direction = facing,
                tint = v290,
                col = v396,
                recipe = v399,
                front = v400,
                razorK = not itemFx and 0 or itemFx.razorK,
                flapFrame = not itemFx and 0 or itemFx.flapFrame
            };
            local v401, v402, v403 = drawBack(u247, v254);

            if labels.BackRight.Visible then
                v382 = v401;
                v384 = v403;
                v383 = v402;
            end;

            if Back.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = labels.Back,
                    baseTint = v290
                });

                if labels.BackFront.Visible then
                    table.insert(u247.rainbowLabels, {
                        label = labels.BackFront,
                        baseTint = v290
                    });
                end;

                if labels.BackRight.Visible then
                    table.insert(u247.rainbowLabels, {
                        label = labels.BackRight,
                        baseTint = v290
                    });
                end;
            end;
        end;
    else
        labels.Back.Visible = false;
    end;

    labels.BackFeet.Visible = false;
    labels.Feet.Visible = false;
    labels.ShoeWings.Visible = false;
    labels.PlowChickenBack.Visible = false;
    labels.PlowChickenFront.Visible = false;
    local BackFeet = u247.overlays.BackFeet;

    if BackFeet then
        BackFeet.Visible = false;
    end;

    local Feet2 = u247.overlays.Feet;

    if Feet2 then
        Feet2.Visible = false;
    end;

    local v404 = (v253.Feet or 0) * 32;
    local v405;

    if u305 == nil then
        v405 = false;
    else
        v405 = u305.overShirt;
    end;

    labels.BackFeet.ZIndex = v405 and 33 or u9.BackFeet;
    labels.Feet.ZIndex = v405 and 34 or u9.Feet;
    labels.PlowChickenBack.ZIndex = v405 and 33 or u9.PlowChickenBack;
    labels.PlowChickenFront.ZIndex = v405 and 34 or u9.PlowChickenFront;

    if Feet and not v257 then
        local v406;

        if u305 and u305.wheel then
            local v407;

            if u305.wheel == "legs" then
                v407 = v311 < -0.5;
            elseif u305.wheel == "jump" then
                v407 = p248.state == "Jump";
            else
                v407 = p248.ridePulse == true;
            end;

            v406 = v407 and 32 or 0;
        else
            v406 = 0;
        end;

        local function rideRowY(p408: number) -- Line: 1933
            -- upvalues: u305 (copy), u281 (ref)
            local v409 = u305;

            return u281 + math.floor(v409.shoeY + v409.shoeLeg * p408 + 0.5);
        end;

        local v410, v411, v412, v413, v414 = resolveSlotTint(labels.Feet, Feet, v290);

        if Feet.visualEffect == VE_RAINBOW_SHIFT and (v297 or Feet.sheet:match("^player_feet")) then
            table.insert(u247.rainbowLabels, {
                label = labels.BackFeet,
                baseTint = v290
            });
        end;

        if v306 then
            local v415 = not p248.board and 0 or p248.board.frame;
            draw(labels.Feet, Glitchboard.SHEET, v415 % 8 * 64, math.floor(v415 / 8) * 64, 64, 64, -32, u281 - 1, facing, v410, not p248.board and 0 or p248.board.tilt);
            labels.Feet.ImageTransparency = v413;
        elseif v297 then
            local v416 = v312 < -0.5 and 32 or 0;
            draw(labels.BackFeet, Feet.sheet, Feet.x + v406, Feet.y * 2, 32, 32, -16, u281, facing, v410);
            draw(labels.Feet, Feet.sheet, Feet.x + v406, Feet.y * 2 + 32, 32, 32, -16, u281, facing, v410);
            labels.BackFeet.ImageTransparency = v413;
            labels.Feet.ImageTransparency = v413;
            draw(labels.PlowChickenBack, v297.sheet, v297.x + v416, v297.y * 2, 32, 32, 4, u281 + math.floor(v311 / 2 + 0.5), facing, v290);
            draw(labels.PlowChickenFront, v297.sheet, v297.x + v416, v297.y * 2 + 32, 32, 32, 4, u281 + math.floor(v312 / 2 + 0.5), facing, v290);
        elseif Feet.sheet:match("^player_feet") then
            local v417 = u281 + (v255 and 2 or 0);
            local v418;

            if u305 then
                v418 = u281 + math.floor(u305.shoeY + u305.shoeLeg * v312 + 0.5);
            else
                v418 = v417 - v300;
            end;

            local v419;

            if u305 then
                v419 = u281 + math.floor(u305.shoeY + u305.shoeLeg * v311 + 0.5);
            else
                v419 = v417 - v299;
            end;

            local v420 = u305 and u305.wide and 0 or -16;
            draw(labels.BackFeet, Feet.sheet, Feet.x + v404 + v406, Feet.y * 2, 32, 32, u305 and u305.wide and -32 or -16, v418, facing, v410);
            draw(labels.Feet, Feet.sheet, Feet.x + v404 + v406, Feet.y * 2 + 32, 32, 32, v420, v419, facing, v410);
            labels.BackFeet.ImageTransparency = v413;
            labels.Feet.ImageTransparency = v413;

            if v412 then
                drawOverlay(u247, "BackFeet", 32, v411, v414);
                drawOverlay(u247, "Feet", 32, v411, v414);
            end;

            local v421;

            if itemFx then
                v421 = itemFx.shoeWing;
            else
                v421 = itemFx;
            end;

            if v421 and not v257 then
                local v422 = Feet.id and ItemEffectsConfig.SHOE_WING_SPECS[Feet.id];

                if v422 then
                    local v423 = v422.frames[v421 + 1] or v422.frames[1];
                    draw(labels.ShoeWings, Feet.sheet, Feet.x + v423[1] * 32, Feet.y * 2 + v423[2] * 32, 32, 32, -16 + (v422.offsetX or 0), v417 + (v422.offsetY or ItemEffectsConfig.SHOE_WINGS.offsetY), facing, v290);
                else
                    draw(labels.ShoeWings, Feet.sheet, Feet.x + 32, Feet.y * 2 + v421 * 32, 32, 32, -16, v417 + ItemEffectsConfig.SHOE_WINGS.offsetY, facing, v290);
                end;
            end;
        else
            draw(labels.Feet, Feet.sheet, Feet.x + v404, Feet.y, 32, 32, -16, v314, facing, v410);
            labels.Feet.ImageTransparency = v413;

            if v412 then
                drawOverlay(u247, "Feet", 32, v411, v414);
            end;
        end;
    end;

    local v424 = v314 + 18;
    local Vector2_new_ret4 = Vector2.new(-7, v424);
    local Vector2_new_ret5 = Vector2.new(8, v424);
    local v425 = p248.armSwing or v284;
    local v426 = -v425 * 30;
    local v427 = -7 + v425 * 30;
    local rideArms = p248.rideArms;

    if rideArms then
        v426 = rideArms.X;
        v427 = rideArms.Y;
    end;

    local v428;

    if v259 then
        local fallProgress = p248.fallProgress;
        v428 = 1 - fallProgress * fallProgress * (3 - fallProgress * 2);
    else
        v428 = 0;
    end;

    local v429 = p248.armAirFront or -119 * v428;
    local v430 = p248.armAirBack or -112 * v428;
    local math_clamp_ret = math.clamp(-v429 / 119, 0, 1);
    local math_clamp_ret2 = math.clamp(-v430 / 112, 0, 1);
    local v431;

    if p248.dead then
        v426 = p248.deadSpin or 0;
        v427 = -v426;
        v431 = Vector2_new_ret5;
    elseif p248.burning then
        v431 = Vector2_new_ret5;
        v427 = -150;
        v426 = -150;
    elseif v257 and (p248.seatId == 106 and (p248.reach == 0 and not p248.firing)) then
        v431 = Vector2_new_ret5;
        v427 = -90;
        v426 = -90;
    elseif v257 then
        v431 = Vector2_new_ret5;
        v427 = -7;
        v426 = 0;
    elseif v278 then
        v426 = p248.swimAngle or 0;
        v427 = v426 + 180;
        v431 = Vector2_new_ret5;
    elseif itemFx and itemFx.armSpin then
        v426 = itemFx.armSpin.X;
        v427 = itemFx.armSpin.Y;
        v431 = Vector2_new_ret5;
    elseif p248.onIce then
        v426 = p248.iceFront or 0;
        v427 = p248.iceBack or 0;
        v431 = Vector2_new_ret5;
    elseif v429 == 0 and v430 == 0 then
        v431 = Vector2_new_ret5;
    else
        v426 = v426 * (1 - math_clamp_ret) + v429;
        v427 = -7 + (v427 + 7) * (1 - math_clamp_ret2) + v430;
        Vector2_new_ret4 = Vector2_new_ret4 + Vector2.new(0, math_clamp_ret * 2);
        v431 = Vector2_new_ret5 + Vector2.new(math_clamp_ret2 * 0.5 - math_clamp_ret2 * 4 * (1 - math_clamp_ret2) * 1.5, math_clamp_ret2 * 2);
    end;

    if emote == "dance" and (p248.danceFront ~= nil and p248.danceBack ~= nil) then
        v426 = p248.danceFront;
        v427 = p248.danceBack;
    elseif emote == "cheer" then
        local math_sin_ret = math.sin(v304 * 2 * 3.141592653589793 / 0.4);
        v426 = -140 - 35 * math_sin_ret;
        v427 = -140 + 35 * math_sin_ret;
    elseif emote == "yes" or (emote == "no" or emote == "shrug") then
        local math_min_ret2 = math.min(v304 / 0.2, (2 - v304) / 0.25);
        local math_clamp_ret3 = math.clamp(math_min_ret2, 0, 1);
        local v432 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);

        if emote == "shrug" then
            local v433 = math.sin(v304 * 2 * 3.141592653589793) + 3;
            v426 = v426 + (110 - v426) * v432;
            v427 = v427 + (-110 - v427) * v432;
            Vector2_new_ret4 = Vector2_new_ret4 + Vector2.new(-2, -v433) * v432;
            v431 = v431 + Vector2.new(2, -v433) * v432;
        else
            v427 = v427 + (-90 - v427) * v432;
            v431 = v431 + Vector2.new(1, emote == "yes" and -2 or 1) * v432;
        end;
    elseif emote == "fp" then
        v426 = -math.min(130, 800 * v304);
        v427 = -7 + math.min(7, 100 * v304);
    end;

    local v434;

    if p248.dead or (v257 or v278) then
        v434 = nil;
    else
        v434 = p248.cosmic;
    end;

    local v435 = false;
    local v436 = 1;

    if v434 and v434.charge then
        v427 = -90 + (v434.tremble or 0) * (1 + 2 * v434.charge);
        v426 = -(v434.spin or 0);
        v435 = true;
    elseif v434 and v434.punch then
        local v437 = p248.target - Vector2.new(v431.X * facing, v431.Y);
        local math_atan2_ret = math.atan2(v437.Y, v437.X * facing);
        local v438 = math.deg(math_atan2_ret) - 90;
        local v439 = (v434.slam or v434.fromCharge) and -90 or -7;
        local punch = v434.punch;
        local v440 = v434.slam and 0.06 or 0.07;
        local v441 = v434.slam and 0.22 or 0.26;
        local v442 = v434.slam and 0.34 or 0.36;
        local v443;

        if punch < v440 then
            v443 = 1 - (1 - punch / v440) ^ 2;
            v427 = v439 + (v438 - v439) * v443;
        elseif punch < v441 then
            v427 = v438 + math.sin((punch - v440) / (v441 - v440) * 3.141592653589793) * 4;
            v443 = 1;
        else
            local math_min_ret2 = math.min(1, (punch - v441) / (v442 - v441));
            v427 = v438 + (-7 - v438) * math_min_ret2;
            v443 = 1 - math_min_ret2;
        end;

        v431 = v431 + Vector2.new((v434.slam and 4 or 2) * v443, 0);
        v426 = 40 * v443;
        v436 = v441 <= punch and 1 or (v434.slam and 1.5 or 1.3);
        v435 = true;
    end;

    local v444;

    if p248.dead or (v257 or v278) then
        v444 = nil;
    else
        v444 = p248.nebula;
    end;

    local v445;

    if u247.equipment.Hand == nil or u247.equipment.Hand ~= ItemAtlas[NebulaPickaxe.ITEM] then
        v445 = nil;
    else
        v445 = NebulaPickaxe.REST_TURN;
    end;

    if v444 and v444.charge then
        local math_clamp_ret3 = math.clamp((v444.charge - 0.15) / 0.13, 0, 1);
        local v446 = 1 - (1 - math_clamp_ret3) * (1 - math_clamp_ret3);
        local REST_TURN = NebulaPickaxe.REST_TURN;
        v426 = v426 + ((NebulaPickaxe.CHARGE_ANGLE - v426) * v446 + (v444.tremble or 0) * (1 + 2 * v444.charge));
        v445 = REST_TURN + (NebulaPickaxe.CHOP_TURN - REST_TURN) * v446;
    elseif v444 and v444.punch then
        local v447 = p248.target - Vector2.new(Vector2_new_ret4.X * facing, Vector2_new_ret4.Y);
        local math_atan2_ret = math.atan2(v447.Y, v447.X * facing);
        local v448 = math.deg(math_atan2_ret) - 90;
        v426, v445 = NebulaPickaxe.Swing(v444.punch, v448, v426, v444.fromCharge == true);
    end;

    local v449;

    if p248.dead or (v257 or v278) then
        v449 = nil;
    else
        v449 = p248.hatToss;
    end;

    if v449 then
        local v450 = p248.target - Vector2.new(v431.X * facing, v431.Y);
        local math_atan2_ret = math.atan2(v450.Y, v450.X * facing);
        local v451 = math.deg(math_atan2_ret) - 90;

        local function _(p452: number) -- Line: 2150
            return 1 - (1 - p452) * (1 - p452);
        end;

        local v453 = 0;

        if v449 < 0.07 then
            local v454 = v449 / 0.07;
            v427 = -7 + 62 * (1 - (1 - v454) * (1 - v454));
        elseif v449 < 0.13 then
            v453 = (v449 - 0.07) / 0.06;
            v427 = 55 + (v451 - 22 - 55) * (v453 * v453);
        elseif v449 < 0.26 then
            local v455 = (v449 - 0.13) / 0.13;
            v427 = v451 - 22 + 22 * (1 - (1 - v455) * (1 - v455));
            v453 = 1 - (v449 - 0.13) / 0.13;
        elseif v449 < 0.38 then
            local v456 = (v449 - 0.26) / 0.12;
            v427 = v451 + (-150 - v451) * (1 - (1 - v456) * (1 - v456));
        elseif v449 < 0.46 then
            v427 = -150 + math.sin((v449 - 0.38) / 0.08 * 3.141592653589793) * 4;
        else
            local math_min_ret2 = math.min(1, (v449 - 0.46) / 0.1);
            v427 = -150 + 143 * (1 - (1 - math_min_ret2) * (1 - math_min_ret2));
        end;

        v431 = v431 + Vector2.new(v453 * 2, 0);
        local v457 = math.min(1, v449 / 0.26) * 3.141592653589793;
        v426 = 15 * math.sin(v457);
    end;

    local v458;

    if p248.dead or (v257 or v278) then
        v458 = nil;
    else
        v458 = p248.rayman;
    end;

    if v458 and v458.charging then
        v426 = 105 + v458.jitter;
        v427 = -15;
    end;

    local v459;

    if u247.equipment.Hand == nil then
        v459 = false;
    else
        v459 = u247.equipment.Hand == ItemAtlas[2592];
    end;

    local v460 = v459 and p248.firing and p248.slash ~= nil;
    local v461 = false;
    local v462 = false;

    if p248.firing and p248.charmPunch ~= nil then
        local v463 = p248.target - Vector2.new(v431.X * facing, v431.Y);
        local math_atan2_ret = math.atan2(v463.Y, v463.X * facing);
        v427 = math.deg(math_atan2_ret) - 90;
        v461 = true;
        v426 = 20;
    elseif p248.firing and p248.blingSpin ~= nil then
        v427 = (v427 + 1500 * p248.blingSpin) % 360;
        v462 = true;
    elseif p248.firing and u247.equipment.Hand then
        local v464 = p248.target - Vector2.new(Vector2_new_ret4.X * facing, Vector2_new_ret4.Y);
        local math_atan2_ret = math.atan2(v464.Y, v464.X * facing);
        v426 = math.deg(math_atan2_ret) - 90;

        if p248.scimitarSpin == nil then
            if v460 then
                local math_min_ret2 = math.min(p248.slash or 1, 1);
                local v465 = 1 - (1 - math_min_ret2) * (1 - math_min_ret2);
                v426 = v426 + (-360 * (1 - v465) + 10 * v465);
            end;
        else
            v426 = v426 - 50 + 1500 * p248.scimitarSpin;
            v427 = 0;
        end;
    end;

    local v466, v467;

    if p248.holdAngle and (u247.equipment.Hand and not (p248.firing or p248.dead)) then
        v426 = p248.holdAngle;
        v466 = p248.holdBack;

        if v466 then
            v467 = v466;
        else
            v467 = v466;
            v466 = v427;
        end;
    else
        v466 = v427;
        v467 = nil;
    end;

    if v279 then
        v466 = v279.swordAngle;
        v426 = v279.offAngle;

        if v279.lunge and v279.lunge ~= 0 then
            v431 = v431 + Vector2.new(v279.lunge, 0);
        end;
    end;

    local v468 = false;

    if xmlTransforms and not p248.dead then
        if xmlTransforms.arm1Target then
            local v469 = p248.target - Vector2.new(v431.X * facing, v431.Y);
            local math_atan2_ret = math.atan2(v469.Y, v469.X * facing);
            v466 = math.deg(math_atan2_ret) - 90 + (xmlTransforms.arm1Offset or 0);
            v468 = true;
        elseif xmlTransforms.arm1Angle ~= nil then
            if xmlTransforms.arm1Additive then
                v466 = v466 + xmlTransforms.arm1Angle;
            else
                v466 = xmlTransforms.arm1Angle;
            end;

            v468 = true;
        end;

        if xmlTransforms.arm2Target then
            local v470 = p248.target - Vector2.new(Vector2_new_ret4.X * facing, Vector2_new_ret4.Y);
            local math_atan2_ret = math.atan2(v470.Y, v470.X * facing);
            v426 = math.deg(math_atan2_ret) - 90 + (xmlTransforms.arm2Offset or 0);
        elseif xmlTransforms.arm2Angle ~= nil then
            if xmlTransforms.arm2Additive then
                v426 = v426 + xmlTransforms.arm2Angle;
            else
                v426 = xmlTransforms.arm2Angle;
            end;
        end;
    end;

    local v471;

    if v467 == nil then
        v471 = false;
    else
        v471 = v467 < -25;
    end;

    local math_rad_ret = math.rad(v426);
    local math_sin_ret = math.sin(math_rad_ret);
    local math_cos_ret = math.cos(math_rad_ret);
    local v472 = Vector2_new_ret4 + Vector2.new(math_cos_ret * 1 - math_sin_ret * 4, math_sin_ret * 1 + math_cos_ret * 4) - Vector2.new(4, 5);
    local v473 = not p248.dead and p248.placing and p248.reach > 0;
    local v474 = not p248.dead;

    if v474 then
        if p248.reach > 0 then
            local v475 = not v473;

            if v475 then
                if xmlOptions == nil then
                    v475 = false;
                else
                    v475 = xmlOptions.renderBackArmBuild == false and true or (xmlOptions.hideAvatar or xmlOptions.hasXmlPunch);
                end;
            end;

            v474 = not v475;
        else
            v474 = false;
        end;
    end;

    local v476;

    if v473 then
        v476 = math.min(p248.reach * 4, 1);
    else
        v476 = v474 and 1 or 0;
    end;

    local v477;

    if u247.equipment.Hand == nil or u247.equipment.Hand ~= ItemAtlas[5480] then
        v477 = false;
    else
        v477 = not v285;

        if v477 then
            local v478;

            if itemFx then
                v478 = itemFx.hideHand;
            else
                v478 = itemFx;
            end;

            v477 = not v478;
        end;
    end;

    local v479 = v285 or v477;
    local v480 = not v479 and v476 < 1;
    local math_rad_ret2 = math.rad(v466);
    local math_sin_ret2 = math.sin(math_rad_ret2);
    local math_cos_ret2 = math.cos(math_rad_ret2);
    local v481 = v431 + Vector2.new(math_cos_ret2 * 1 - math_sin_ret2 * 4, math_sin_ret2 * 1 + math_cos_ret2 * 4) - Vector2.new(4, 5);
    local v482;

    if v259 then
        v482 = v259;
    else
        v482 = not (v257 or v278 or (p248.onIce or p248.dead)) and math_clamp_ret2 > 0.25;
    end;

    local v483 = v279 == nil and not (v482 or (p248.burning or (v471 or (v435 or (v461 or (v462 or (v468 or xmlOptions ~= nil and xmlOptions.renderBackArmInTheFront))))))) and 20 or 38;
    labels.BackArm.ZIndex = v483;
    labels.BackSleeve.ZIndex = v483 + 1;
    labels.BackArm.Visible = v480;
    labels.BackArm.ImageTransparency = 1 - (1 - v476) * (1 - u296);
    labels.Fist.Visible = false;

    if v480 then
        if (emote == "yes" or emote == "no") and (math.abs(v466 + 90) < 1 and not v474) then
            drawThumbSign(labels.BackArm, labels.Fist, u15[v292], v431, facing, u293, emote == "yes");
        else
            draw(labels.BackArm, u15[v292], 0, 0, 8, 10, v481.X, v481.Y, facing, u293, v466);
        end;
    end;

    u247.frontArmShown = not v479;
    local v484;

    if v480 then
        v484 = v476 < 0.5;
    else
        v484 = v480;
    end;

    u247.backArmShown = v484;
    u247.backArmZ = v483;
    labels.Arm.Visible = not v479;

    if not v479 then
        draw(labels.Arm, u15[v292], 0, 0, 8, 10, v472.X, v472.Y, facing, u293, v426);
    end;

    local v485;

    if Shirt == nil then
        v485 = false;
    else
        v485 = v480;
    end;

    labels.BackSleeve.Visible = v485;
    local v486;

    if Shirt == nil then
        v486 = false;
    else
        v486 = not v479;
    end;

    labels.Sleeve.Visible = v486;
    local v487;

    if v474 then
        v487 = not v477;
    else
        v487 = v474;
    end;

    labels.Punch.Visible = v487;
    local v488;

    if Shirt == nil then
        v488 = false;
    elseif v474 then
        v488 = not v477;
    else
        v488 = v474;
    end;

    labels.PunchSleeve.Visible = v488;
    local BackSleeve = u247.overlays.BackSleeve;

    if BackSleeve then
        BackSleeve.Visible = false;
    end;

    local Sleeve = u247.overlays.Sleeve;

    if Sleeve then
        Sleeve.Visible = false;
    end;

    local PunchSleeve = u247.overlays.PunchSleeve;

    if PunchSleeve then
        PunchSleeve.Visible = false;
    end;

    local v489 = Shirt and (Shirt.sheet == "player_shirt.png" and (Shirt.y == 0 and Shirt.x == 64)) and 1 or (Shirt and (Shirt.sheet == "player_shirt.png" and (Shirt.y == 0 and Shirt.x == 96)) and 2 or 0);
    local v490;

    if Shirt then
        v490 = Shirt.sleeveColor;
    else
        v490 = Shirt;
    end;

    local v491 = nil;
    local v492 = 0;

    if Shirt then
        local visualEffect = Shirt.visualEffect;

        if visualEffect == ItemTint.VE_COLORIZE then
            v490 = ItemTint.Combine(Shirt.baseColor or Color3_new_ret, v290);

            if Shirt.overlayColor ~= nil and ItemTint.HasTwoColorSleeve(v489 * 4) then
                v491 = ItemTint.Combine(Shirt.overlayColor, v290);
            end;
        elseif visualEffect == ItemTint.VE_SKINTINT then
            v490 = u293;
            v492 = u296;
        elseif visualEffect == VE_RAINBOW_SHIFT then
            v490 = ItemTint.RainbowColor(os_clock_ret, 2);

            if v290 then
                v490 = ItemTint.Combine(v490, v290);
            end;

            if not v479 then
                table.insert(u247.rainbowLabels, {
                    label = labels.Sleeve,
                    baseTint = v290
                });

                if v480 then
                    table.insert(u247.rainbowLabels, {
                        label = labels.BackSleeve,
                        baseTint = v290
                    });
                end;
            end;

            if v474 and not v477 then
                table.insert(u247.rainbowLabels, {
                    label = labels.PunchSleeve,
                    baseTint = v290
                });
            end;
        elseif v286 then
            local v493 = v490 or Color3_new_ret;
            v490 = Color3.new(v493.R * Zombie.TINT.R, v493.G * Zombie.TINT.G, v493.B * Zombie.TINT.B);
        end;
    end;

    labels.BackSleeve.ImageTransparency = 1 - (1 - v476) * (1 - v492);
    labels.Sleeve.ImageTransparency = v492;

    if Shirt and not v479 then
        if v480 then
            draw(labels.BackSleeve, "player_sleeve.png", 13, 15 + v489 * 32, 8, 10, v481.X, v481.Y, facing, v490, v466);

            if v491 then
                drawOverlay(u247, "BackSleeve", 32, v491, labels.BackSleeve.ImageTransparency);
            end;
        end;

        draw(labels.Sleeve, "player_sleeve.png", 13, 15 + v489 * 32, 8, 10, v472.X, v472.Y, facing, v490, v426);

        if v491 then
            drawOverlay(u247, "Sleeve", 32, v491, labels.Sleeve.ImageTransparency);
        end;
    end;

    labels.PunchGlove.Visible = false;
    local v494;

    if u247.equipment.Hand == nil or u247.equipment.Hand ~= ItemAtlas[CosmicFist.ITEM] then
        v494 = false;
    else
        v494 = not v285;

        if v494 then
            local v495;

            if itemFx then
                v495 = itemFx.hideHand;
            else
                v495 = itemFx;
            end;

            v494 = not v495;
        end;
    end;

    local v496, v497;

    if v474 then
        if v473 then
            Vector2_new_ret5 = v431;
        end;

        local Vector2_new_ret6 = Vector2.new(Vector2_new_ret5.X * facing, Vector2_new_ret5.Y);
        local Vector2_new_ret7 = Vector2.new((Vector2_new_ret5.X - 1) * facing, Vector2_new_ret5.Y);
        local v498 = p248.target - Vector2_new_ret7;
        local v499;

        if v473 then
            local math_rad_ret3 = math.rad(v466);
            v499 = (Vector2.new(-math.sin(math_rad_ret3) * facing, (math.cos(math_rad_ret3))) * 8):Lerp(v498, p248.reach);
        else
            v499 = v498 * p248.reach;
        end;

        local Magnitude = v499.Magnitude;
        local v500;

        if Magnitude > 0.001 then
            v500 = v499.Unit;
        else
            v500 = Vector2.new(facing, 0);
        end;

        local v501;

        if v473 then
            v501 = math.clamp(Magnitude, 1, 112);
        else
            v501 = math.clamp(Magnitude, 1, 178);
        end;

        local v502 = (v473 and 1 or p248.reach * 1.5) * 20;
        local v503 = Vector2_new_ret6 + Vector2.new(0, 1) - v500;
        local v504 = v503 + v500 * (v501 / 2);
        v496 = v503 + v500 * v501;
        v497 = v503 + v500 * (v501 * 40 / 48);
        labels.Punch.ImageTransparency = 1 - v476 * (1 - u296);
        labels.PunchSleeve.ImageTransparency = 1 - v476 * (1 - v492);
        local math_atan2_ret = math.atan2(v500.Y, v500.X);
        local v505 = math.deg(math_atan2_ret) - 90;
        local v506 = facing < 0;
        draw(labels.Punch, "player_puncharm.png", 180, 0, 20, 48, v504.X - v502 / 2, v504.Y - v501 / 2, 1, u293, v505, v506, v502, v501);

        if Shirt then
            draw(labels.PunchSleeve, "player_puncharm.png", u17[v489] or 0, 0, 20, 48, v504.X - v502 / 2, v504.Y - v501 / 2, 1, v490, v505, v506, v502, v501);

            if v491 then
                drawOverlay(u247, "PunchSleeve", 20, v491, labels.PunchSleeve.ImageTransparency);
            end;
        end;

        if v494 then
            local v507 = AssetImages.Get(CosmicFist.SHEET);

            if string.sub(v507, 1, 13) == "rbxassetid://" then
                local glove = CosmicFist.FRAMES.glove;
                draw(labels.PunchGlove, CosmicFist.SHEET, glove.x, glove.y, glove.w, glove.h, v504.X - v502 / 2, v504.Y - v501 / 2, 1, nil, v505, v506, v502, v501);
            else
                local Hand = u247.equipment.Hand;
                local v508 = v502 * 32 / 16;
                local v509 = v503 + v500 * (v501 * 40 / 48) + v500 * (7.5 * v508 / 32);
                draw(labels.PunchGlove, Hand.sheet, Hand.x, Hand.y, 32, 32, v509.X - v508 / 2, v509.Y - v508 / 2, 1, nil, v505, v506, v508, v508);
            end;

            labels.PunchGlove.ImageTransparency = 1 - v476;
        end;
    else
        v497 = nil;
        v496 = nil;
    end;

    local Hand = u247.equipment.Hand;
    u247.hoseNozzle = nil;

    if Hand and (u247.equipment.Pet and not Hand.sheet:match("^player_[a-z]*handitem")) then
        Hand = nil;
    end;

    local v510 = Vector2_new_ret4 + Vector2.new(0, 1);
    local math_rad_ret3 = math.rad(v426);
    local math_sin_ret3 = math.sin(math_rad_ret3);
    local math_cos_ret3 = math.cos(math_rad_ret3);
    local v511 = v510 + Vector2.new(math_cos_ret3 * 0 - 15 * math_sin_ret3, math_sin_ret3 * 0 + 15 * math_cos_ret3);
    u247.handSpot = Vector2.new(v511.X * facing / 416, v511.Y / 416);
    u247.handPx = Vector2.new(v511.X * facing, v511.Y);
    local v512 = v431 + Vector2.new(0, 1);
    local math_rad_ret4 = math.rad(v466);
    local math_sin_ret4 = math.sin(math_rad_ret4);
    local math_cos_ret4 = math.cos(math_rad_ret4);
    local v513 = v512 + Vector2.new(math_cos_ret4 * 0 - 15 * math_sin_ret4, math_sin_ret4 * 0 + 15 * math_cos_ret4);
    u247.backHandPx = Vector2.new(v513.X * facing, v513.Y);
    u247.punchFistPx = v497;
    u247.frontPivotPx = Vector2.new(Vector2_new_ret4.X * facing, Vector2_new_ret4.Y + 1);
    u247.backPivotPx = Vector2.new(v431.X * facing, v431.Y + 1);
    local math_rad_ret5 = math.rad(v426);
    u247.handDir = Vector2.new(-math.sin(math_rad_ret5) * facing, (math.cos(math_rad_ret5)));
    u247.armAngles = Vector2.new(v426, v466);
    local X = Vector2_new_ret3.X;
    local Y = Vector2_new_ret3.Y;
    local math_rad_ret6 = math.rad(v426);
    local math_sin_ret5 = math.sin(math_rad_ret6);
    local math_cos_ret5 = math.cos(math_rad_ret6);
    local v514 = v511 + Vector2.new(X * math_cos_ret5 - Y * math_sin_ret5, X * math_sin_ret5 + Y * math_cos_ret5);
    u247.rodTipPx = Vector2.new(v514.X * facing, v514.Y);

    if itemFx and itemFx.hideHand then
        Hand = nil;
    end;

    local v515 = (v253.Hand or 0) * 32;
    local v516;

    if Hand == nil or Hand.id ~= 11052 then
        v516 = false;
    else
        v516 = not v285 and not v279;
    end;

    local v517;

    if Hand == nil then
        v517 = false;
    else
        v517 = Hand.visualEffect == 11 and true or v516;
    end;

    local v518 = (v494 or v517) and (Hand ~= nil and v480) and not labels.Fist.Visible;

    if not v518 then
        if v477 then
            if Hand == nil then
                v518 = false;
            else
                v518 = not p248.dead;
            end;
        else
            v518 = v477;
        end;
    end;

    labels.BackHand.Visible = v518;
    local BackHand = u247.overlays.BackHand;

    if BackHand then
        BackHand.Visible = false;
    end;

    local Hand2 = u247.overlays.Hand;

    if Hand2 then
        Hand2.Visible = false;
    end;

    local v519;

    if v279 == nil then
        v519 = false;
    else
        v519 = not (v279.hideBlade or v285) and not p248.dead;
    end;

    local v520, v521, v522, v523, v524;

    if Hand and not (v519 or (v459 or v285)) then
        v520, v521, v522, v523, v524 = resolveSlotTint(labels.Hand, Hand, v290);
    else
        v520 = v290;
        v523 = 0;
        v522 = false;
        v521 = nil;
        v524 = 0;
    end;

    labels.IceCreamTub.Visible = v516;

    if v516 and Hand then
        draw(labels.IceCreamTub, Hand.sheet, Hand.x + (not v473 and (p248.firing or v474) and 96 or 64), Hand.y, 32, 32, -14, v314 + 7, facing, v520);
        labels.IceCreamTub.ImageTransparency = v523;
    end;

    if v518 and Hand then
        labels.BackHand.ZIndex = v483 + 2;

        if v477 then
            local v525 = v431 + Vector2.new(0, 1);
            local math_rad_ret7 = math.rad(v466);
            local math_sin_ret6 = math.sin(math_rad_ret7);
            local math_cos_ret6 = math.cos(math_rad_ret7);
            local v526 = v525 + Vector2.new(-3 * math_cos_ret6 - 8.5 * math_sin_ret6, -3 * math_sin_ret6 + 8.5 * math_cos_ret6);
            draw(labels.BackHand, Hand.sheet, Hand.x + 32, Hand.y, 32, 32, v526.X - 16, v526.Y - 16, facing, v290, v466);
            labels.BackHand.ImageTransparency = 0;
        else
            if Hand.visualEffect == VE_RAINBOW_SHIFT then
                table.insert(u247.rainbowLabels, {
                    label = labels.BackHand,
                    baseTint = v290
                });
            end;

            local v527 = v436 * 32;
            draw(labels.BackHand, Hand.sheet, Hand.x + v515, Hand.y, 32, 32, v513.X - v527 / 2, v513.Y - v527 / 2, facing, v520, v466, nil, v527, v527);
            labels.BackHand.ImageTransparency = 1 - (1 - v476) * (1 - v523);

            if v522 then
                drawOverlay(u247, "BackHand", 32, v521, 1 - (1 - v476) * (1 - v524));
            end;
        end;
    end;

    local v528;

    if v519 or Hand ~= nil then
        v528 = not v285;

        if v528 then
            local v529;

            if v477 then
                if v458 == nil then
                    v529 = false;
                else
                    v529 = v458.flying;
                end;
            else
                v529 = v477;
            end;

            v528 = not v529;
        end;
    else
        v528 = false;
    end;

    labels.Hand.Visible = v528;
    local v530;

    if v519 then
        v530 = v483 - 1;
    else
        v530 = v459 and 49 or u9.Hand;
    end;

    labels.Hand.ZIndex = v530;
    local v531 = nil;
    local v532 = nil;
    local v533 = nil;

    if v519 then
        local v534 = v431 + Vector2.new(0, 1);
        local math_rad_ret7 = math.rad(v466);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local v535 = v534 + Vector2.new(math_cos_ret6 * 0 - 7.5 * math_sin_ret6, math_sin_ret6 * 0 + 7.5 * math_cos_ret6);
        local v536 = v466 + (v279.bladeOffset or 55);
        local math_rad_ret8 = math.rad(v536);
        local math_sin_ret7 = math.sin(math_rad_ret8);
        local math_cos_ret7 = math.cos(math_rad_ret8);
        local v537 = v535 + Vector2.new(math_cos_ret7 * 8 - -7 * math_sin_ret7, math_sin_ret7 * 8 + -7 * math_cos_ret7);
        local math_rad_ret9 = math.rad(v536);
        local math_sin_ret8 = math.sin(math_rad_ret9);
        local math_cos_ret8 = math.cos(math_rad_ret9);
        v531 = v535 + Vector2.new(math_cos_ret8 * 20 - -19 * math_sin_ret8, math_sin_ret8 * 20 + -19 * math_cos_ret8);
        draw(labels.Hand, "dungeon_blade.png", 0, 0, 32, 32, v537.X - 16, v537.Y - 16, facing, v290, v536);
        labels.Hand.ImageTransparency = 0;
    elseif p248.crownRod and (Hand and not v285) then
        draw(labels.Hand, "zzz_y_rod_crown.png", 0, 0, 32, 32, v511.X - 16, v511.Y - 16, facing, v290, v426);
        labels.Hand.ImageTransparency = 0;
    elseif p248.spraying and (Hand and not (v285 or p248.dead)) then
        local v538 = Vector2_new_ret4 + Vector2.new(0, 8);
        local v539 = p248.target - Vector2.new(v538.X * facing, v538.Y);
        local math_atan2_ret = math.atan2(v539.Y, v539.X * facing);
        local math_deg_ret = math.deg(math_atan2_ret);
        local math_min_ret2 = math.min(16, v539.Magnitude);
        local math_rad_ret7 = math.rad(math_deg_ret);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local v540 = v538 + Vector2.new(math_min_ret2 * math_cos_ret6 - math_sin_ret6 * 0, math_min_ret2 * math_sin_ret6 + math_cos_ret6 * 0);
        local math_rad_ret8 = math.rad(math_deg_ret);
        local math_sin_ret7 = math.sin(math_rad_ret8);
        local math_cos_ret7 = math.cos(math_rad_ret8);
        local v541 = v540 - Vector2.new(10 * math_cos_ret7 - -8.5 * math_sin_ret7, 10 * math_sin_ret7 + -8.5 * math_cos_ret7);
        u247.hoseNozzle = Vector2.new(v540.X * facing / 416, v540.Y / 416);
        draw(labels.Hand, Hand.sheet, Hand.x + v515, Hand.y, 32, 32, v541.X - 16, v541.Y - 16, facing, v520, math_deg_ret);
        labels.Hand.ImageTransparency = v523;

        if v522 then
            drawOverlay(u247, "Hand", 32, v521, v524);
        end;
    elseif v459 and (Hand and not v285) then
        local v542 = Vector2_new_ret4 + Vector2.new(0, 1);
        local X2 = Vector2_new_ret.X;
        local Y2 = Vector2_new_ret.Y;
        local math_rad_ret7 = math.rad(v426);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local v543 = v542 + Vector2.new(X2 * math_cos_ret6 - Y2 * math_sin_ret6, X2 * math_sin_ret6 + Y2 * math_cos_ret6);

        if v460 then
            v426 = v426 + 90;
        end;

        local X3 = Vector2_new_ret2.X;
        local Y3 = Vector2_new_ret2.Y;
        local math_rad_ret8 = math.rad(v426);
        local math_sin_ret7 = math.sin(math_rad_ret8);
        local math_cos_ret7 = math.cos(math_rad_ret8);
        local v544 = v543 + Vector2.new(X3 * math_cos_ret7 - Y3 * math_sin_ret7, X3 * math_sin_ret7 + Y3 * math_cos_ret7);
        local math_rad_ret9 = math.rad(v426);
        local math_sin_ret8 = math.sin(math_rad_ret9);
        local math_cos_ret8 = math.cos(math_rad_ret9);
        v531 = v543 + Vector2.new(40 * math_cos_ret8 - math_sin_ret8 * 0, 40 * math_sin_ret8 + math_cos_ret8 * 0);
        draw(labels.Hand, "lkat.png", 0, 0, 48, 16, v544.X - 24, v544.Y - 8, facing, v290, v426);
        labels.Hand.ImageTransparency = 0;
    elseif Hand and (not v285 and p248.parasolOpen) then
        local math_rad_ret7 = math.rad(v426);
        local v545 = Vector2_new_ret4 + Vector2.new(-math.sin(math_rad_ret7), (math.cos(math_rad_ret7))) * 8 - Vector2.new(0, 3);
        draw(labels.Hand, Hand.sheet, Hand.x + v515 + 32, Hand.y, 32, 32, v545.X - 16, v545.Y - 16, facing, v520);
        labels.Hand.ImageTransparency = v523;
    elseif Hand and (not v285 and v445 ~= nil) and (u24[Hand.sheet] == true or string.find(Hand.sheet, "longhand", 1, true) ~= nil) then
        local math_rad_ret7 = math.rad(v426);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local v546 = v511 + Vector2.new(math_cos_ret6 * 0 - math_sin_ret6 * -9, math_sin_ret6 * 0 + math_cos_ret6 * -9);
        local v547 = v426 + v445;
        draw(labels.Hand, Hand.sheet, Hand.x * 2 + (v253.Hand or 0) * 64, Hand.y, 64, 32, v546.X - 32, v546.Y - 16, facing, v520, v547);
        labels.Hand.ImageTransparency = v523;

        if v522 then
            drawOverlay(u247, "Hand", 64, v521, v524);
        end;

        local v548 = NebulaPickaxe.HEAD.X - 32;
        local v549 = NebulaPickaxe.HEAD.Y - 16;
        local math_rad_ret8 = math.rad(v547);
        local math_sin_ret7 = math.sin(math_rad_ret8);
        local math_cos_ret7 = math.cos(math_rad_ret8);
        local v550 = v546 + Vector2.new(v548 * math_cos_ret7 - v549 * math_sin_ret7, v548 * math_sin_ret7 + v549 * math_cos_ret7);
        v533 = Vector2.new(v550.X * facing, v550.Y);
        local math_rad_ret9 = math.rad(v547);
        local math_sin_ret8 = math.sin(math_rad_ret9);
        local math_cos_ret8 = math.cos(math_rad_ret9);
        local Vector2_new_ret6 = Vector2.new(math_cos_ret8 * 32 - math_sin_ret8 * 0, math_sin_ret8 * 32 + math_cos_ret8 * 0);
        v532 = { v546 - Vector2_new_ret6, v546 + Vector2_new_ret6 };
    elseif Hand and not v285 and (u24[Hand.sheet] == true or string.find(Hand.sheet, "longhand", 1, true) ~= nil) then
        local math_rad_ret7 = math.rad(v426);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local v551 = v511 + Vector2.new(math_cos_ret6 * 0 - math_sin_ret6 * -9, math_sin_ret6 * 0 + math_cos_ret6 * -9);

        if itemFx then
            itemFx = itemFx.handCell;
        end;

        local v552;

        if itemFx then
            v552 = itemFx[1] * 64;
        else
            v552 = Hand.x * 2 + (v253.Hand or 0) * 64;
        end;

        local v553;

        if itemFx then
            v553 = itemFx[2] * 32;
        else
            v553 = Hand.y;
        end;

        draw(labels.Hand, Hand.sheet, v552, v553, 64, 32, v551.X - 32, v551.Y - 16, facing, v520, v426);
        labels.Hand.ImageTransparency = v523;

        if v522 then
            drawOverlay(u247, "Hand", 64, v521, v524);
        end;

        local math_rad_ret8 = math.rad(v426);
        local math_sin_ret7 = math.sin(math_rad_ret8);
        local math_cos_ret7 = math.cos(math_rad_ret8);
        local Vector2_new_ret6 = Vector2.new(math_cos_ret7 * 32 - math_sin_ret7 * 0, math_sin_ret7 * 32 + math_cos_ret7 * 0);
        v532 = { v551 - Vector2_new_ret6, v551 + Vector2_new_ret6 };
    elseif Hand and not (v285 or v477 and (v458 ~= nil and v458.flying)) then
        draw(labels.Hand, Hand.sheet, Hand.x + v515, Hand.y, 32, 32, v511.X - 16, v511.Y - 16, facing, v520, v426);
        labels.Hand.ImageTransparency = v523;

        if v522 then
            drawOverlay(u247, "Hand", 32, v521, v524);
        end;
    end;

    u247.nebulaHeadPx = v533;
    local v554;

    if v257 then
        v554 = p248.seatId == TileConfig.THEATER_SEAT;
    else
        v554 = v257;
    end;

    if v554 then
        for _, v in u14 do
            labels[v].Visible = false;
        end;
    end;

    if v321 then
        for i, v in pairs(labels) do
            if i ~= "Head" and (i ~= "Eyes" and (i ~= "Face" and (i ~= "FaceItem" and (i ~= "Hair" and i ~= "Hat")))) then
                v.Visible = false;
            end;
        end;
    end;

    if v554 ~= u247.behindSeat then
        u247.behindSeat = v554;
        local canvas = u247.canvas;

        if not canvas then
            if v554 then
                canvas = u247.backGui;
            else
                canvas = u247.gui;
            end;
        end;

        for i, v in labels do
            if i ~= "Back" and i ~= "BackRight" then
                v.Parent = canvas;
            end;
        end;
    end;

    if v263 and (v265 ~= 0 or v266 ~= 0) then
        local math_round_ret = math.round(v265 / 9);
        local v555 = math.clamp(math_round_ret, -1, 1) * facing;
        local v556 = v266 <= -7 and -1 or (v266 >= 7 and 1 or 0);

        for i, v in labels do
            if v.Visible and not (string.find(i, "Leg") or (string.find(i, "Sole") or (string.find(i, "Feet") or (string.find(i, "Pants") or (string.find(i, "Pet") or (string.find(i, "Shoe") or string.find(i, "Plow"))))))) then
                local v557 = i ~= "Eyes" and 0 or v556;

                if v555 ~= 0 or v557 ~= 0 then
                    v.Position = v.Position + UDim2.fromScale(v555 / 416, v557 / 416);
                end;
            end;
        end;
    end;

    if v279 then
        local v558 = (not v279.leanPx or v279.leanPx == 0) and 0 or math.round(v279.leanPx) * facing;
        local v559 = v279.blink == true;

        if v558 ~= 0 or v559 then
            for i, v in labels do
                if v.Visible then
                    if v559 then
                        v.ImageTransparency = math.max(v.ImageTransparency, 0.55);
                        local v560 = u247.overlays[i];

                        if v560 and v560.Visible then
                            v560.ImageTransparency = math.max(v560.ImageTransparency, 0.55);
                        end;
                    end;

                    if v558 ~= 0 and not (string.find(i, "Leg") or (string.find(i, "Sole") or (string.find(i, "Feet") or (string.find(i, "Pants") or (string.find(i, "Pet") or (string.find(i, "Shoe") or string.find(i, "Plow"))))))) then
                        v.Position = v.Position + UDim2.fromScale(v558 / 416, 0);
                    end;
                end;
            end;
        end;
    end;

    local lie = p248.lie;
    local v561;

    if lie then
        v561 = lie;
    elseif v279 and (v279.lean and v279.lean ~= 0) then
        v561 = v279.lean * facing;
    else
        v561 = nil;
    end;

    if v561 then
        local math_rad_ret7 = math.rad(v561);
        local math_cos_ret6 = math.cos(math_rad_ret7);
        local math_sin_ret6 = math.sin(math_rad_ret7);
        local v562 = (lie or not (v279 and v279.lift)) and 0 or v279.lift;

        for _, v in labels do
            if v.Visible then
                local v563 = v.Size.X.Scale * 416;
                local v564 = v.Size.Y.Scale * 416;
                local v565 = (v.Position.X.Scale - 0.5) * 416 + v563 / 2;
                local v566 = (v.Position.Y.Scale - 0.5) * 416 + v564 / 2 - v562;
                v.Position = UDim2.fromScale((v565 * math_cos_ret6 - v566 * math_sin_ret6 - v563 / 2) / 416 + 0.5, (v565 * math_sin_ret6 + v566 * math_cos_ret6 - v564 / 2) / 416 + 0.5);
                v.Rotation = v.Rotation + v561;
            end;
        end;
    elseif v279 and (v279.lift and v279.lift ~= 0) then
        for _, v in labels do
            if v.Visible then
                v.Position = v.Position + UDim2.fromScale(0, -v279.lift / 416);
            end;
        end;
    end;

    if v279 and v279.blink then
        for i, v in labels do
            if v.Visible then
                v.ImageTransparency = math.max(v.ImageTransparency, 0.45);
                local v567 = u247.overlays[i];

                if v567 and v567.Visible then
                    v567.ImageTransparency = math.max(v567.ImageTransparency, 0.45);
                end;
            end;
        end;
    end;

    if lie ~= u247.lying then
        u247.lying = lie;
        setSnore(u247, lie and (lie < 0 and -1 or 1) or nil);
    end;

    local v568, v569 = wornSpriteItems(u247, v321, v257);

    for _, v in v569 do
        for _, v2 in u125[v] do
            labels[v2].Visible = false;
        end;

        if v == "Back" then
            u247.backDraw = nil;
        end;
    end;

    local v570;

    if xmlOptions then
        if xmlOptions.hideAvatar then
            for _, v in pairs(labels) do
                v.Visible = false;
            end;

            u247.backDraw = nil;
            v569 = {};
            v570 = {};
        elseif xmlOptions.hideSlots then
            for i in pairs(xmlOptions.hideSlots) do
                if i == "Back" then
                    labels.Back.Visible = false;
                    labels.BackRight.Visible = false;
                    labels.BackFront.Visible = false;
                    u247.backDraw = nil;
                elseif i == "Feet" then
                    labels.Feet.Visible = false;
                    labels.BackFeet.Visible = false;
                    labels.ShoeWings.Visible = false;
                elseif i == "Hand" and v516 then
                    labels.Hand.Visible = false;
                    labels.BackHand.Visible = false;
                    labels.IceCreamTub.Visible = false;
                elseif i == "FrontArm" then
                    labels.Arm.Visible = false;
                    labels.Sleeve.Visible = false;
                elseif i == "BackArm" then
                    labels.BackArm.Visible = false;
                    labels.BackSleeve.Visible = false;
                    labels.Fist.Visible = false;
                elseif labels[i] then
                    labels[i].Visible = false;
                end;
            end;

            if #v568 > 0 then
                v570 = {};
                v569 = {};

                for i, v in ipairs(v569) do
                    if not xmlOptions.hideSlots[v] then
                        table.insert(v570, v568[i]);
                        table.insert(v569, v);
                    end;
                end;
            else
                v570 = v568;
            end;
        else
            v570 = v568;
        end;
    else
        v570 = v568;
    end;

    local FaceItem3 = u247.equipment.FaceItem;
    local v571;

    if FaceItem3 == nil then
        v571 = nil;
    else
        v571 = FaceItem3 == ItemAtlas[4260] and 0 or (FaceItem3 == ItemAtlas[4288] and 1 or nil);
    end;

    if v571 and not (lie or v554) then
        for _, v in pairs(labels) do
            v.Visible = false;
        end;

        u247.backDraw = nil;
        v570 = {};
        v569 = {};
        local v572 = p248.state == "Jump" and 2 or (p248.state == "Fall" and 3 or (v256 and (v300 > 0 and 2 or (v299 > 0 and 3 or 1)) or 0));
        labels.FaceItem.ZIndex = u9.FaceItem;
        local FaceItem4 = u247.overlays.FaceItem;

        if FaceItem4 then
            FaceItem4.Visible = false;
        end;

        draw(labels.FaceItem, "prez.png", v572 * 32, v571 * 32, 32, 32, -16, v313, facing, v290);
        labels.FaceItem.ImageTransparency = 0;
    end;

    local v573 = not (v286 or (lie or v554) or (v321 or p248.dead or (v257 or v571)));

    if v573 then
        if Shirt == nil then
            v573 = false;
        else
            v573 = Shirt == ItemAtlas[10048];
        end;
    end;

    u247.tsedActive = v573;

    if v573 and Shirt then
        for _, v in pairs(labels) do
            v.Visible = false;
        end;

        u247.backDraw = nil;
        v570 = {};
        v569 = {};
        local v574 = (p248.state == "Walk" or (v259 or v278)) and 2 or 4;
        labels.Shirt.ZIndex = u9.Shirt;
        local Shirt2 = u247.overlays.Shirt;

        if Shirt2 then
            Shirt2.Visible = false;
        end;

        draw(labels.Shirt, Shirt.sheet, Shirt.x, Shirt.y, 32, 32, -16, v313 + v574, facing, v290);
        labels.Shirt.ImageTransparency = 0;
    end;

    local v575;

    if v286 or (lie or (v554 or (v321 or (v571 or v573)))) then
        v575 = nil;
    else
        v575 = wornSetLook(u247);
    end;

    local v576;

    if v575 == nil then
        v576 = false;
    elseif v474 then
        v576 = not v473;
    else
        v576 = v474;
    end;

    if v576 and not u247.setLookPunching then
        u247.setLookPunchAt = os.clock();
    end;

    u247.setLookPunching = v576;

    if v575 then
        for _, v in pairs(labels) do
            v.Visible = false;
        end;

        u247.backDraw = nil;
        v569 = { "Back" };
        v570 = { v575 };
    end;

    local os_clock_ret2 = os.clock();
    local state = p248.state;

    if not u247.spritePose or u247.spritePose.state ~= state then
        u247.spriteStateAt = os_clock_ret2;
    end;

    local v577;

    if u247.equipment.Hand == nil then
        v577 = false;
    else
        v577 = u247.equipment.Hand == ItemAtlas[ClothingSprites.GHOST_PIRATE_SCIMITAR];
    end;

    local v578;

    if #v570 > 0 and not (lie or v554) then
        v578 = {
            torsoY = v314,
            direction = facing,
            state = state,
            items = v570,
            slots = v569,
            hasScimitar = v577,
            zombie = v286,
            dead = p248.dead == true,
            headOnly = v321,
            dancing = p248.emote == "dance",
            clothingTint = v290,
            skinTint = u293,
            skinFade = u296,
            charmPunch = p248.charmPunch
        };
        local v579;

        if v575 then
            v579 = u247.setLookPunchAt;
        else
            v579 = nil;
        end;

        v578.punchAt = v579;
    else
        v578 = nil;
    end;

    u247.spritePose = v578;
    drawClothingSprites(u247, os_clock_ret2, true);
    local v580 = -28;
    local v581 = -28;
    local v582 = 28;
    local v583 = 28;

    if v298 then
        v580 = -36;
        v582 = 36;
    elseif u305 and u305.wide then
        v580 = math.min(v580, -32);
        v582 = math.max(v582, 32);
    end;

    if labels.BackRight.Visible then
        v580 = math.min(v580, -v382);
        v582 = math.max(v582, v382);
        v581 = math.min(v581, v383);
        v583 = math.max(v583, v384);
    end;

    if v496 then
        local v584 = math.floor((v496.X - 18) / 16) * 16;
        v580 = math.min(v580, v584);
        local v585 = math.floor((v496.Y - 18) / 16) * 16;
        v581 = math.min(v581, v585);
        local v586 = math.ceil((v496.X + 18) / 16) * 16;
        v582 = math.max(v582, v586);
        local v587 = math.ceil((v496.Y + 18) / 16) * 16;
        v583 = math.max(v583, v587);
    end;

    if v531 then
        local v588 = math.floor((v531.X - 12) / 16) * 16;
        v580 = math.min(v580, v588);
        local v589 = math.floor((v531.Y - 12) / 16) * 16;
        v581 = math.min(v581, v589);
        local v590 = math.ceil((v531.X + 12) / 16) * 16;
        v582 = math.max(v582, v590);
        local v591 = math.ceil((v531.Y + 12) / 16) * 16;
        v583 = math.max(v583, v591);
    end;

    if v532 then
        for _, v in ipairs(v532) do
            local v592 = math.floor((v.X - 16) / 16) * 16;
            v580 = math.min(v580, v592);
            local v593 = math.floor((v.Y - 16) / 16) * 16;
            v581 = math.min(v581, v593);
            local v594 = math.ceil((v.X + 16) / 16) * 16;
            v582 = math.max(v582, v594);
            local v595 = math.ceil((v.Y + 16) / 16) * 16;
            v583 = math.max(v583, v595);
        end;
    end;

    local v596 = v583 - v581;
    local v597 = p248.seatOffset or Vector2.zero;
    local v598 = not v257;

    if v598 then
        if v255 then
            v288 = v255;
        elseif not v288 then
            if u305 == nil then
                v288 = false;
            else
                v288 = u305.hover > 0;
            end;
        end;
    else
        v288 = v598;
    end;

    u247.shadowPending = {
        v580,
        v581,
        v582 - v580,
        v596,
        (v580 + v582) / 2,
        (v581 + v583) / 2,
        v597.X,
        v597.Y,
        (v259 or (v474 or (v298 or v288))) and 1 or (12 - v581) / v596
    };
    u247.shadowStale = true;
    flushShadow(u247);
end;

local function createXmlShadowSlot(p599: any, p600: userdata) -- Line: 2826
    -- upvalues: PIXEL_SIZE (copy), Color3_new_ret (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "TopianXmlShadow";
    BillboardGui.Adornee = p600;
    BillboardGui.Size = UDim2.fromScale(56 * PIXEL_SIZE, 56 * PIXEL_SIZE);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = p599.gui.MaxDistance;
    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    BillboardGui.Enabled = false;
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.Size = UDim2.fromScale(1, 1);
    CanvasGroup.GroupColor3 = Color3_new_ret;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = BillboardGui;
    local v601 = {};
    local v602 = {};

    for i, v in pairs(p599.labels) do
        if i ~= "Eyes" and (i ~= "Face" and i ~= "SeatFront") then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = i;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ZIndex = v.ZIndex;
            ImageLabel.ImageColor3 = Color3_new_ret;
            ImageLabel.Visible = false;
            ImageLabel.Parent = CanvasGroup;
            v601[i] = ImageLabel;

            if p599.overlays[i] then
                local ImageLabel2 = Instance.new("ImageLabel");
                ImageLabel2.Name = i .. "Over";
                ImageLabel2.BackgroundTransparency = 1;
                ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
                ImageLabel2.Size = UDim2.fromScale(1, 1);
                ImageLabel2.ZIndex = v.ZIndex;
                ImageLabel2.ImageColor3 = Color3_new_ret;
                ImageLabel2.Visible = false;
                ImageLabel2.Parent = ImageLabel;
                v602[i] = ImageLabel2;
            end;
        end;
    end;

    BillboardGui.Parent = p600;

    return {
        shadowId = 0,
        centerX = 0,
        centerY = 0,
        used = false,
        gui = BillboardGui,
        canvas = CanvasGroup,
        masks = v601,
        overlayMasks = v602
    };
end;

local function snapshotXmlShadow(p603: any, p604: table, p605: number) -- Line: 2882
    -- upvalues: PIXEL_SIZE (copy), Color3_new_ret (copy)
    local shadowPending = p603.shadowPending;
    local v606, v607, v608, v609;

    if shadowPending then
        v606 = shadowPending[1];
        v607 = shadowPending[2];
        v608 = shadowPending[3];
        v609 = shadowPending[4];
    else
        v606, v607, v608, v609 = table.unpack(p603.shadowFrame);
    end;

    p604.shadowId = p605;
    p604.centerX = v606 + v608 / 2;
    p604.centerY = v607 + v609 / 2;
    p604.gui.Size = UDim2.fromScale(v608 * PIXEL_SIZE * p603.scale, v609 * PIXEL_SIZE * p603.scale);

    for i, v in pairs(p604.masks) do
        local v610 = p603.labels[i];

        if v610 and v610.Visible then
            v.Visible = true;
            v.ZIndex = v610.ZIndex;
            v.Image = v610.Image;
            v.ImageRectOffset = v610.ImageRectOffset;
            v.ImageRectSize = v610.ImageRectSize;
            v.ImageTransparency = v610.ImageTransparency;
            v.Rotation = v610.Rotation;
            v.Position = UDim2.fromScale(((v610.Position.X.Scale - 0.5) * 416 - v606) / v608, ((v610.Position.Y.Scale - 0.5) * 416 - v607) / v609);
            v.Size = UDim2.fromScale(v610.Size.X.Scale * 416 / v608, v610.Size.Y.Scale * 416 / v609);
            local v611 = p604.overlayMasks[i];

            if v611 then
                local v612 = p603.overlays[i];
                local v613;

                if v612 == nil then
                    v613 = false;
                else
                    v613 = v612.Visible;
                end;

                v611.Visible = v613;

                if v611.Visible and v612 then
                    v611.Image = v612.Image;
                    v611.ImageRectOffset = v612.ImageRectOffset;
                    v611.ImageRectSize = v612.ImageRectSize;
                    v611.ImageTransparency = v612.ImageTransparency;
                    v611.ZIndex = v612.ZIndex;
                    v611.ImageColor3 = Color3_new_ret;
                end;
            end;
        else
            v.Visible = false;
        end;
    end;
end;

function u1.ApplyXmlDraws(p614, p615) -- Line: 2928
    -- upvalues: AssetImages (copy), Color3_new_ret (copy), createXmlShadowSlot (copy), snapshotXmlShadow (copy), PIXEL_SIZE (copy)
    local xmlLabels = p614.xmlLabels;
    local v616 = 0;
    local canvas = p614.canvas;

    if not canvas then
        if p614.behindSeat then
            canvas = p614.backGui;
        else
            canvas = p614.gui;
        end;
    end;

    local xmlShadows = p614.xmlShadows;

    for _, v in ipairs(xmlShadows) do
        v.used = false;
    end;

    local v617 = nil;

    if p615 and (p615.active and not (p614.lying or p614.tsedActive)) then
        for _, v in ipairs(p615.draws) do
            if v.avatarShadow then
                v617 = v617 or {};
                table.insert(v617, v);
            else
                local v618 = AssetImages.Get(v.sheet);

                if string.sub(v618, 1, 13) == "rbxassetid://" then
                    v616 = v616 + 1;
                    local v619 = xmlLabels[v616];

                    if not v619 then
                        v619 = Instance.new("ImageLabel");
                        v619.Name = "XmlSprite" .. v616;
                        v619.BackgroundTransparency = 1;
                        v619.ResampleMode = Enum.ResamplerMode.Pixelated;
                        xmlLabels[v616] = v619;
                    end;

                    if v619.Parent ~= canvas then
                        v619.Parent = canvas;
                    end;

                    v619.Visible = true;
                    v619.ZIndex = v.z;
                    v619.Image = v618;
                    local v620;

                    if v.smooth then
                        v620 = Enum.ResamplerMode.Default;
                    else
                        v620 = Enum.ResamplerMode.Pixelated;
                    end;

                    v619.ResampleMode = v620;
                    local v621 = v.smooth and 0.5 or 0.25;
                    local v622 = v.sw <= 2 and 0 or v621;
                    local v623 = v.sh <= 2 and 0 or v621;
                    local v624 = v.sx + v622;
                    local v625 = v.sy + v623;
                    local v626 = v.sw - v622 * 2;
                    local v627 = v.sh - v623 * 2;

                    if v.flipX then
                        v624 = v624 + v626;
                    end;

                    if v.flipY then
                        v625 = v625 + v627;
                    end;

                    if v.flipX then
                        v626 = -v626;
                    end;

                    if v.flipY then
                        v627 = -v627;
                    end;

                    v619.ImageRectOffset = Vector2.new(v624, v625);
                    v619.ImageRectSize = Vector2.new(v626, v627);
                    v619.ImageColor3 = v.tint or Color3_new_ret;
                    v619.ImageTransparency = math.clamp(1 - v.alpha, 0, 1);
                    v619.Rotation = v.rot;
                    v619.Position = UDim2.fromScale(v.x / 416 + 0.5, v.y / 416 + 0.5);
                    v619.Size = UDim2.fromScale(v.w / 416, v.h / 416);
                end;
            end;
        end;
    end;

    for i = v616 + 1, #xmlLabels do
        xmlLabels[i].Visible = false;
        local _ = i;
    end;

    if v617 then
        local Adornee = p614.gui.Adornee;

        if Adornee and Adornee:IsA("BasePart") then
            local v628 = {};

            for _, v in ipairs(v617) do
                if v.shadowId then
                    v628[v.shadowId] = true;
                end;
            end;

            local StudsOffsetWorldSpace = p614.gui.StudsOffsetWorldSpace;

            for i, v in ipairs(v617) do
                local v629 = v.shadowId or 0;

                if v629 ~= 0 then
                    local v630 = i;
                    local v631 = v;
                    local v632 = nil;

                    for _, v2 in ipairs(xmlShadows) do
                        if v2.shadowId == v629 then
                            v632 = v2;
                            break;
                        end;
                    end;

                    if not v632 then
                        for _, v2 in ipairs(xmlShadows) do
                            if not (v2.used or v628[v2.shadowId]) then
                                v632 = v2;
                                break;
                            end;
                        end;

                        if not v632 and #xmlShadows < 12 then
                            v632 = createXmlShadowSlot(p614, Adornee);
                            table.insert(xmlShadows, v632);
                        end;

                        if v632 then
                            snapshotXmlShadow(p614, v632, v629);
                        end;
                    end;

                    if v632 then
                        v632.used = true;
                        v632.gui.Enabled = p614.gui.Enabled;
                        v632.gui.StudsOffsetWorldSpace = Vector3.new(StudsOffsetWorldSpace.X + (v632.centerX + v631.x) * PIXEL_SIZE * p614.scale, StudsOffsetWorldSpace.Y - (v632.centerY + v631.y) * PIXEL_SIZE * p614.scale, 0.08 - v630 * 0.001);
                        v632.canvas.GroupColor3 = v631.tint or Color3_new_ret;
                        v632.canvas.GroupTransparency = math.clamp(1 - v631.alpha * 0.8, 0, 1);
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(xmlShadows) do
        if not v.used then
            v.gui.Enabled = false;
        end;
    end;
end;

function u1.ApplyItemMotion(p633, p634) -- Line: 3040
    -- upvalues: drawClothingSprites (copy), ItemTint (copy), flushShadow (copy), drawBack (copy)
    if p633.spritePose then
        drawClothingSprites(p633, os.clock(), false);
    end;

    if #p633.rainbowLabels > 0 then
        local os_clock_ret = os.clock();

        for _, v in p633.rainbowLabels do
            if v.label.Visible then
                local label = v.label;
                local baseTint = v.baseTint;
                local v635 = ItemTint.RainbowColor(os_clock_ret, 2);

                if baseTint then
                    v635 = ItemTint.Combine(v635, baseTint);
                end;

                label.ImageColor3 = v635;
            end;
        end;
    end;

    if p633.lying then
        flushShadow(p633);

        return;
    end;

    local backDraw = p633.backDraw;

    if backDraw and (backDraw.recipe == "orbs" or (backDraw.recipe == "rings" or p634.backRotation ~= 0)) then
        drawBack(p633, p634);
        p633.shadowStale = true;
    end;

    local Chest = p633.labels.Chest;

    if Chest.Visible and (p634.chestRotation ~= 0 or p633.chestRotation ~= 0) then
        p633.chestRotation = p634.chestRotation;
        Chest.Rotation = p634.chestRotation;
        p633.shadowStale = true;
    end;

    flushShadow(p633);
end;

function u1.AddShadowClone(p636: any, p637: number) -- Line: 3070
    -- upvalues: ItemEffectsConfig (copy), Color3_new_ret (copy)
    local SHADOW_CLONE = ItemEffectsConfig.SHADOW_CLONE;
    local Adornee = p636.gui.Adornee;

    if #p636.shadowClones >= SHADOW_CLONE.max or not (Adornee and Adornee:IsA("BasePart")) then
        return;
    end;

    local v638 = p636.shadowGui:Clone();
    v638.Name = "TopianShadowClone";
    local v639 = v638:FindFirstChildOfClass("Frame");
    local v640 = v639:FindFirstChildOfClass("CanvasGroup");
    local v641 = {};
    local v642 = {};

    for _, child in v640:GetChildren() do
        if child:IsA("ImageLabel") then
            v641[child.Name] = child;
            local v643 = child:FindFirstChild(child.Name .. "Over");

            if v643 and v643:IsA("ImageLabel") then
                v643.ImageColor3 = Color3_new_ret;
                v642[child.Name] = v643;
            end;
        end;
    end;

    v638.Size = UDim2.fromScale(0, 0);
    v638.Parent = Adornee;
    local Random_new_ret2 = Random.new();
    local shadowClones = p636.shadowClones;
    local v644 = {
        gui = v638,
        clip = v639,
        canvas = v640,
        masks = v641,
        overlayMasks = v642,
        origin = Adornee.Position,
        drift = Vector2.zero,
        vel = Vector2.new(Random_new_ret2:NextNumber(-SHADOW_CLONE.drift, SHADOW_CLONE.drift), Random_new_ret2:NextNumber(-SHADOW_CLONE.drift, SHADOW_CLONE.drift)),
        born = p637
    };
    table.insert(shadowClones, v644);

    if #p636.shadowClones == 1 then
        p636.shadowClonesAt = p637;
    end;
end;

function u1.UpdateShadowClones(p645: any, p646: number) -- Line: 3102
    -- upvalues: ItemEffectsConfig (copy), PIXEL_SIZE (copy), Color3_new_ret (copy)
    local shadowClones = p645.shadowClones;

    if #shadowClones == 0 then
        return;
    end;

    local SHADOW_CLONE = ItemEffectsConfig.SHADOW_CLONE;
    local math_clamp_ret = math.clamp(p646 - p645.shadowClonesAt, 0, 0.1);
    p645.shadowClonesAt = p646;
    local Adornee = p645.gui.Adornee;
    local shadowGui = p645.shadowGui;
    local shadowClip = p645.shadowClip;

    for i = #shadowClones, 1, -1 do
        local v647 = shadowClones[i];
        local v648 = p646 - v647.born;
        local v649;

        if SHADOW_CLONE.life <= v648 or not (Adornee and (Adornee:IsA("BasePart") and Adornee.Parent)) then
            v647.gui:Destroy();
            table.remove(shadowClones, i);
            v649 = i;
        else
            v647.vel = v647.vel + Vector2.new(math.random() * 2 - 1, math.random() * 2 - 1) * SHADOW_CLONE.drift * math_clamp_ret;
            v647.drift = v647.drift + v647.vel * math_clamp_ret;
            local v650 = math.min(v648, SHADOW_CLONE.life - v648) * SHADOW_CLONE.grow;
            local math_clamp_ret2 = math.clamp(v650, 0, 1);
            v647.gui.Size = UDim2.fromScale(shadowGui.Size.X.Scale * math_clamp_ret2, shadowGui.Size.Y.Scale * math_clamp_ret2);
            local StudsOffsetWorldSpace = shadowGui.StudsOffsetWorldSpace;
            local v651 = v647.origin - Adornee.Position;
            v647.gui.StudsOffsetWorldSpace = Vector3.new(v651.X + StudsOffsetWorldSpace.X + v647.drift.X * PIXEL_SIZE, v651.Y + StudsOffsetWorldSpace.Y - v647.drift.Y * PIXEL_SIZE, StudsOffsetWorldSpace.Z);
            v647.gui.Enabled = p645.gui.Enabled;
            v647.clip.Size = shadowClip.Size;
            v647.canvas.Size = p645.silhouette.Size;
            v649 = i;

            for i2, v in v647.masks do
                local v652 = p645.shadowLabels[i2];

                if v652 then
                    v.Visible = v652.Visible;

                    if v652.Visible then
                        v.Image = v652.Image;
                        v.ImageRectOffset = v652.ImageRectOffset;
                        v.ImageRectSize = v652.ImageRectSize;
                        v.ImageTransparency = v652.ImageTransparency;
                        v.Rotation = v652.Rotation;
                        v.Position = v652.Position;
                        v.Size = v652.Size;
                        local v653 = v647.overlayMasks[i2];

                        if v653 then
                            local v654 = p645.shadowOverlays[i2];
                            local v655;

                            if v654 == nil then
                                v655 = false;
                            else
                                v655 = v654.Visible;
                            end;

                            v653.Visible = v655;

                            if v653.Visible and v654 then
                                v653.Image = v654.Image;
                                v653.ImageRectOffset = v654.ImageRectOffset;
                                v653.ImageRectSize = v654.ImageRectSize;
                                v653.ImageTransparency = v654.ImageTransparency;
                                v653.ZIndex = v654.ZIndex;
                                v653.ImageColor3 = Color3_new_ret;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u1.Destroy(p656) -- Line: 3160
    local snore = p656.snore;

    if snore then
        for _, v in snore.tweens do
            v:Cancel();
        end;

        for _, v in snore.labels do
            v.Visible = false;
        end;

        snore.tweens = {};
        snore.generation = snore.generation + 1;
    end;

    for _, v in p656.shadowClones do
        v.gui:Destroy();
    end;

    table.clear(p656.shadowClones);

    for _, v in p656.xmlShadows do
        v.gui:Destroy();
    end;

    table.clear(p656.xmlShadows);

    if p656.canvas then
        for _, v in pairs(p656.labels) do
            v:Destroy();
        end;

        for _, v in ipairs(p656.spriteLabels) do
            v:Destroy();
        end;

        for _, v in ipairs(p656.xmlLabels) do
            v:Destroy();
        end;

        p656.canvas = nil;
    end;

    p656.shadowGui:Destroy();
    p656.backGui:Destroy();
    p656.gui:Destroy();
end;

return u1;