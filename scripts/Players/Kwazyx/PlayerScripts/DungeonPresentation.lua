-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local BowFx = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("BowFx"));
local InventoryChrome = require(Shared:WaitForChild("InventoryChrome"));
local DialogMotion = require(Shared:WaitForChild("DialogMotion"));
local DungeonConfig = require(Shared:WaitForChild("DungeonConfig"));
local DungeonUiScale = require(Shared:WaitForChild("DungeonUiScale"));
local DungeonHudView = require(Shared:WaitForChild("DungeonHudView"));
local DungeonPanel = require(Shared:WaitForChild("DungeonPanel"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemIcon = require(Shared:WaitForChild("ItemIcon"));
local MovePrediction = require(Shared:WaitForChild("MovePrediction"));
local GraphicsSettings = require(Shared:WaitForChild("GraphicsSettings"));
local PetSprites = require(Shared:WaitForChild("PetSprites"));
local PetUiKit = require(Shared:WaitForChild("PetUiKit"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local WorldSprites = require(Shared:WaitForChild("WorldSprites"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Dungeon = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Dungeon");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local u1 = TILE_SIZE_X / 32;
local u2 = AssetImages.Get("gui_event_npchealth_bar.png");
local Vector2_new_ret = Vector2.new(2, 1);
local Vector2_new_ret2 = Vector2.new(4, 4);
local u3 = AssetImages.Get("dungeon_gate.png");
local u4 = AssetImages.Get("dungeon_slashes.png");
local u5 = AssetImages.Get("dungeon_fx.png");
local u6 = AssetImages.Get("heartbow_icon.png");
local Vector2_new_ret3 = Vector2.new(32, 32);
local FONT = InventoryChrome.FONT;
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_BODY2 = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(12, 48, 64);
local ButtonColors = InventoryChrome.ButtonColors;
local Color3_fromRGB_ret5 = Color3.fromRGB(170, 120, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret7 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret8 = Color3.fromRGB(228, 76, 76);
local Color3_fromRGB_ret9 = Color3.fromRGB(8, 22, 32);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret11 = Color3.fromRGB(145, 224, 255);
local u7 = { 1.2, 3.5 };
local u8 = WorldSprites.Layer("DungeonMobs");
local u9 = WorldSprites.Layer("DungeonFx");
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = {};
local u14 = {};
local u15 = {};
local u16 = {};
local u17 = {};
local u18 = {};
local u19 = {};
local u20 = {};
local u21 = nil;
local u22 = nil;
local u23 = 0;
local u24 = 0;
local u25 = false;
local u26 = 0;
local u27 = 0;
local u28 = 1;
local u29 = 0;
local u30 = 0;
local u31 = 0;
local u32 = 0;
local u33 = 1;

local function release(p34) -- Line: 133
    -- upvalues: WorldSprites (copy)
    if p34 then
        WorldSprites.Release(p34);
    end;
end;

local function comma(p35: number) -- Line: 137
    local math_max_ret = math.max(0, p35);
    local math_floor_ret = math.floor(math_max_ret);
    local v36 = tostring(math_floor_ret);
    local v37;

    repeat
        v36, v37 = string.gsub(v36, "^(-?%d+)(%d%d%d)", "%1,%2");
    until v37 == 0;

    return v36;
end;

local function dropMob(p38: table) -- Line: 146
    -- upvalues: WorldSprites (copy)
    local body = p38.body;

    if body then
        WorldSprites.Release(body);
    end;

    local back = p38.back;

    if back then
        WorldSprites.Release(back);
    end;

    local fill = p38.fill;

    if fill then
        WorldSprites.Release(fill);
    end;

    local tBack = p38.tBack;

    if tBack then
        WorldSprites.Release(tBack);
    end;

    local tFill = p38.tFill;

    if tFill then
        WorldSprites.Release(tFill);
    end;

    local tele = p38.tele;

    if tele then
        WorldSprites.Release(tele);
    end;

    local badge = p38.badge;

    if badge then
        WorldSprites.Release(badge);
    end;

    local auraGlow = p38.auraGlow;

    if auraGlow then
        WorldSprites.Release(auraGlow);
    end;

    local auraBg = p38.auraBg;

    if auraBg then
        WorldSprites.Release(auraBg);
    end;

    local auraPip = p38.auraPip;

    if auraPip then
        WorldSprites.Release(auraPip);
    end;

    local shieldRing = p38.shieldRing;

    if shieldRing then
        WorldSprites.Release(shieldRing);
    end;

    p38.body = nil;
    p38.back = nil;
    p38.fill = nil;
    p38.tBack = nil;
    p38.tFill = nil;
    p38.tele = nil;
    p38.badge = nil;
    p38.auraGlow = nil;
    p38.auraBg = nil;
    p38.auraPip = nil;
    p38.shieldRing = nil;
end;

local u39 = {
    specToastUntil = 0,
    specShakeUntil = 0,
    specFlashUntil = 0,
    atkFlashUntil = 0,
    specialAt = 0,
    specialCastAt = 0,
    specialCd = 8,
    touchCombatAttr = false,
    touchCombatHud = nil,
    combatKeysBound = false,
    clusterMode = nil,
    hudLayoutKey = nil,
    pipsSig = nil,
    partySig = nil,
    atkHoldInput = nil,
    atkHoldFromCursor = false,
    dashPressInput = nil,
    specPressInput = nil,
    slotTweens = {},
    BOW_FLASH = Color3.fromRGB(255, 146, 206),
    FIREFLY_MINT = DungeonConfig.SPECIAL_WEAPONS.firefly_sword.accent,
    FIREFLY_IDLE = Color3.fromRGB(13, 72, 75),
    ROSE_GOLD = Color3.fromRGB(255, 198, 224),
    CINDER_SHEET = AssetImages.Get("dungeon_cinder_fx.png"),
    FIRE_TINT = Color3.fromRGB(255, 142, 74),
    SOLAR_TINT = Color3.fromRGB(255, 224, 118),
    CURSE_TINT = Color3.fromRGB(214, 104, 245),
    TopianRig = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("TopianRig")),
    HatFx = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("HatFx")),
    FireflyDelveFx = require(Shared:WaitForChild("FireflyDelveFx")),
    HAT_ICON = AssetImages.Get("maestro_icon.png"),
    PET_BURST_READY = Color3.fromRGB(242, 184, 48),
    PET_BURST_CHARGING = Color3.fromRGB(24, 54, 74),
    PET_BURST_FILL = Color3.fromRGB(88, 200, 240),
    ELEM_FX_SHEET = AssetImages.Get("dungeon_elem_fx.png"),
    ENEMY_FX_SHEET = AssetImages.Get("enemy_vfx.png"),
    ENEMY_FX_CELL = Vector2.new(64, 64),
    TIDE_TINT = Color3.fromRGB(88, 255, 231),
    bossTick = nil,
    altarSprite = nil,
    hubCountdownLbl = nil,
    hubSeasonEndsAt = 0,
    nextHubTick = 0,
    lastPetBurstReady = false,
    specToastMsg = nil,
    lastStep = os.clock(),
    lastKillAudioAt = 0,
    lastHitAudioAt = 0,
    localCombatSeq = 0,
    SCEPTER_ICON = AssetImages.Get("eclipsebane_scepter_icon.png"),
    SCEPTER_FLASH = Color3.fromRGB(204, 152, 255),
    SCEPTER_INK = Color3.fromRGB(224, 186, 255),
    SCYTHE_ICON = AssetImages.Get("eclipse_scythe_icon.png"),
    SCYTHE_FX = AssetImages.Get("eclipse_scythe_fx.png"),
    SCYTHE_FLASH = Color3.fromRGB(255, 118, 152),
    SCYTHE_INK = Color3.fromRGB(255, 174, 196),
    GOLD_INK = Color3.fromRGB(255, 224, 128),
    SUPER_VIOLET = Color3.fromRGB(198, 136, 255),
    TOUGH_FILL = Color3.fromRGB(246, 240, 222),
    TOUGH_BROKEN = Color3.fromRGB(204, 130, 255),
    localEncoreUntil = 0,
    champStatues = {},
    customFx = {},
    PEDESTAL_GOLD = Color3.fromRGB(255, 214, 92),
    PEDESTAL_SILVER = Color3.fromRGB(205, 232, 255),
    PEDESTAL_BRONZE = Color3.fromRGB(238, 158, 102),
    MAX_BURSTS = 48,
    MAX_SLASHES = 16,
    MAX_ORBS = 24,
    MAX_CUSTOM_FX = 32,
    SHARE_CRITICAL = 3.5,
    SHARE_FX = 1.2,
    lastSummonAudioAt = 0,
    lastChargeAudioAt = 0,
    WINDUP_CHARGE_TINT = Color3.fromRGB(255, 176, 128),
    WINDUP_LEAP_TINT = Color3.fromRGB(255, 224, 140),
    WINDUP_SUMMON_TINT = Color3.fromRGB(230, 178, 255),
    TELE_CHARGE_TINT = Color3.fromRGB(255, 162, 96),
    TELE_LEAP_MOB_TINT = Color3.fromRGB(255, 212, 108),
    TELE_LEAP_BOSS_TINT = Color3.fromRGB(190, 242, 255),
    TELE_SUMMON_FROST_TINT = Color3.fromRGB(180, 210, 255),
    TELE_SUMMON_CINDER_TINT = Color3.fromRGB(255, 196, 110),
    BURST_SUMMON_FROST_TINT = Color3.fromRGB(178, 206, 255),
    BURST_SUMMON_CINDER_TINT = Color3.fromRGB(255, 176, 92),
    BURST_CHARGE_TINT = Color3.fromRGB(255, 184, 112),
    ElementalReactions = require(Shared:WaitForChild("ElementalReactions")),
    WorldLandmark = require(Shared:WaitForChild("WorldLandmark")),
    landmarkLayer = nil,
    LANDMARKS_SHEET = AssetImages.Get("dungeon_landmarks.png"),
    LANDMARK_CELL = Vector2.new(64, 64),
    lobbySprites = {},
    lobbyTagFolder = nil,
    lobbyTagShrineActive = nil,
    petTeam = nil,
    activePetSlot = 1,
    lastReactScan = 0,
    lastReactSig = ""
};
u39.landmarkLayer = u39.WorldLandmark.Layer("DungeonLandmarks");

local function setDungeonTouchCombat(p40: boolean) -- Line: 263
    -- upvalues: PlayerGui (copy), u39 (copy)
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if not FireflyTopia_HUD then
        u39.touchCombatHud = nil;
        u39.touchCombatAttr = false;

        return;
    end;

    if u39.touchCombatHud == FireflyTopia_HUD and u39.touchCombatAttr == p40 then
        return;
    end;

    u39.touchCombatHud = FireflyTopia_HUD;
    u39.touchCombatAttr = p40;
    FireflyTopia_HUD:SetAttribute("DungeonTouchCombat", p40 and true or nil);
end;

local function setDungeonMode(p41: boolean) -- Line: 276
    -- upvalues: PlayerGui (copy), u39 (copy)
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD then
        FireflyTopia_HUD:SetAttribute("DungeonMode", p41 and true or nil);
    end;

    if not p41 then
        local FireflyTopia_HUD2 = PlayerGui:FindFirstChild("FireflyTopia_HUD");

        if FireflyTopia_HUD2 then
            if u39.touchCombatHud ~= FireflyTopia_HUD2 or u39.touchCombatAttr ~= false then
                u39.touchCombatHud = FireflyTopia_HUD2;
                u39.touchCombatAttr = false;
                FireflyTopia_HUD2:SetAttribute("DungeonTouchCombat", nil);
            end;
        else
            u39.touchCombatHud = nil;
            u39.touchCombatAttr = false;
        end;

        if u39.setDungeonCombatInput then
            u39.setDungeonCombatInput(false);
        end;
    end;
end;

local function clearCombatWorld() -- Line: 289
    -- upvalues: u13 (copy), dropMob (copy), u39 (copy), u14 (copy), WorldSprites (copy), u15 (copy), u16 (copy), u17 (copy), u18 (copy), u20 (copy)
    for _, v in pairs(u13) do
        dropMob(v);
    end;

    table.clear(u13);
    u39.lastMobTick = nil;

    if u39.enemyGuide then
        u39.enemyGuide.Visible = false;
    end;

    for _, v in pairs(u14) do
        local art = v.art;

        if art then
            WorldSprites.Release(art);
        end;

        local mark = v.mark;

        if mark then
            WorldSprites.Release(mark);
        end;
    end;

    table.clear(u14);

    for _, v in pairs(u15) do
        local ring = v.ring;

        if ring then
            WorldSprites.Release(ring);
        end;
    end;

    table.clear(u15);

    for _, v in ipairs(u16) do
        local art = v.art;

        if art then
            WorldSprites.Release(art);
        end;
    end;

    table.clear(u16);

    for _, v in ipairs(u17) do
        local art = v.art;

        if art then
            WorldSprites.Release(art);
        end;
    end;

    table.clear(u17);

    for _, v in ipairs(u18) do
        local art = v.art;

        if art then
            WorldSprites.Release(art);
        end;
    end;

    table.clear(u18);

    for _, v in pairs(u20) do
        if v then
            WorldSprites.Release(v);
        end;
    end;

    table.clear(u20);

    for _, v in ipairs(u39.customFx) do
        local art = v.art;

        if art then
            WorldSprites.Release(art);
        end;
    end;

    table.clear(u39.customFx);
    local altarSprite = u39.altarSprite;

    if altarSprite then
        WorldSprites.Release(altarSprite);
    end;

    u39.altarSprite = nil;
    u39.bossTick = nil;

    if u39.clearLobbyVisuals then
        u39.clearLobbyVisuals();
    end;

    if u39.HatFx then
        u39.HatFx.Clear();
    end;

    u39.FireflyDelveFx.Clear();
end;

local function spawnBurst(p42: string, p43: number, p44: number, p45: number?, p46: number?, p47: number?, p48) -- Line: 319
    -- upvalues: WorldSprites (copy), u39 (copy), u18 (copy)
    local v49 = WorldSprites.Budget() * 0.4;
    local math_floor_ret = math.floor(v49);

    while math.clamp(math_floor_ret, 10, u39.MAX_BURSTS) <= #u18 do
        local table_remove_ret = table.remove(u18, 1);

        if table_remove_ret then
            local art = table_remove_ret.art;

            if art then
                WorldSprites.Release(art);
            end;
        end;
    end;

    local v50 = {
        art = nil,
        x = p43,
        y = p44,
        kind = p42,
        dir = p45 or 1,
        born = os.clock(),
        life = p46 or 0.28,
        size = p47 or 1.25,
        tint = p48
    };
    table.insert(u18, v50);
end;

function u39.pushSlash(p51: table) -- Line: 331
    -- upvalues: u39 (copy), u17 (copy), WorldSprites (copy)
    while u39.MAX_SLASHES <= #u17 do
        local table_remove_ret = table.remove(u17, 1);

        if table_remove_ret then
            local art = table_remove_ret.art;

            if art then
                WorldSprites.Release(art);
            end;
        end;
    end;

    table.insert(u17, p51);
end;

function u39.weaponIcons(p52: string, p53: boolean) -- Line: 341
    -- upvalues: u39 (copy), Shared (copy), u6 (copy)
    local v54 = p53 and "sam" or p52;

    if u39.iconKind == v54 then
        return;
    end;

    u39.iconKind = v54;
    local atkBowIcon = u39.atkBowIcon;
    local specBowIcon = u39.specBowIcon;

    if p52 ~= "firefly" then
        local v55;

        if p52 == "hat" then
            v55 = u39.HAT_ICON;
        elseif p52 == "scepter" then
            v55 = u39.SCEPTER_ICON;
        elseif p52 == "scythe" then
            v55 = u39.SCYTHE_ICON;
        else
            v55 = u6;
        end;

        for _, v in { atkBowIcon, specBowIcon } do
            local Vector2_zero = Vector2.zero;
            v.ImageRectOffset = Vector2.zero;
            v.ImageRectSize = Vector2_zero;
            v.Image = v55;
        end;

        return;
    end;

    local FireflyFrames = require(Shared:WaitForChild("FireflyFrames"));
    local v56, v57, v58 = FireflyFrames.Get("Icons", "Sword", 0);
    atkBowIcon.Image = v56;
    atkBowIcon.ImageRectOffset = v57;
    atkBowIcon.ImageRectSize = v58;
    local v59, v60, v61 = FireflyFrames.Get("Icons", p53 and "SAM" or "Firefly", 0);
    specBowIcon.Image = v59;
    specBowIcon.ImageRectOffset = v60;
    specBowIcon.ImageRectSize = v61;
end;

function u39.pushOrb(p62: table) -- Line: 362
    -- upvalues: u39 (copy), u16 (copy), WorldSprites (copy)
    while u39.MAX_ORBS <= #u16 do
        local table_remove_ret = table.remove(u16, 1);

        if table_remove_ret then
            local art = table_remove_ret.art;

            if art then
                WorldSprites.Release(art);
            end;
        end;
    end;

    table.insert(u16, p62);
end;

function u39.pushCustomFx(p63: table) -- Line: 371
    -- upvalues: u39 (copy), WorldSprites (copy)
    while u39.MAX_CUSTOM_FX <= #u39.customFx do
        local table_remove_ret = table.remove(u39.customFx, 1);

        if table_remove_ret then
            local art = table_remove_ret.art;

            if art then
                WorldSprites.Release(art);
            end;
        end;
    end;

    table.insert(u39.customFx, p63);
end;

local function clearHubVisuals() -- Line: 380
    -- upvalues: u19 (copy), u39 (copy), u21 (ref)
    for _, v in ipairs(u19) do
        u39.WorldLandmark.Release(v);
    end;

    table.clear(u19);

    for _, v in ipairs(u39.champStatues) do
        pcall(v.rig.Destroy, v.rig);
    end;

    table.clear(u39.champStatues);

    if u21 then
        u21:Destroy();
        u21 = nil;
    end;

    u39.hubCountdownLbl = nil;
    u39.hubSeasonEndsAt = 0;
end;

local function blank(p64: userdata, p65: string, p66: number?) -- Line: 398
    local Frame = Instance.new("Frame");
    Frame.Name = p65;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p66 or 4;
    Frame.Parent = p64;

    return Frame;
end;

local function solid(p67: userdata, p68: string, p69, p70: number?, p71: number?) -- Line: 408
    local Frame = Instance.new("Frame");
    Frame.Name = p68;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p70 or 4;
    Frame.Parent = p67;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p69;

    if p71 and p71 > 0 then
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, p71);
        UICorner.Parent = Frame;
    end;

    return Frame;
end;

local function lbl(p72: userdata, p73: string, p74: string, p75: number, p76, p77: number?, p78: string?) -- Line: 420
    -- upvalues: FONT_BODY (copy), FONT_BODY2 (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p73;
    TextLabel.BackgroundTransparency = 1;
    local v79;

    if p78 == "body" then
        v79 = FONT_BODY;
    elseif p78 == "num" then
        v79 = FONT_BODY2;
    else
        v79 = FONT;
    end;

    TextLabel.FontFace = v79;
    TextLabel.Text = p74;
    TextLabel.TextSize = p75;
    TextLabel.TextColor3 = p76;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = p77 or 5;
    TextLabel.Parent = p72;

    if p78 == "body" then
        TextLabel.TextStrokeTransparency = 1;

        return TextLabel;
    end;

    InventoryChrome.Shadow(TextLabel);

    return TextLabel;
end;

local function boxShell(p80: userdata, p81: string, p82, p83: number, p84: number) -- Line: 440
    -- upvalues: GameConsole (copy)
    local v85 = GameConsole.Box("ImageLabel", p80, p81, p82, p83);
    v85.ZIndex = p84;
    local ChatFill = v85:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ZIndex = p84;

    return v85, ChatFill;
end;

local function pixBtn(p86: userdata, p87: string, p88: string, p89, p90: number, u91: function) -- Line: 449
    -- upvalues: GameConsole (copy), FONT (copy), GameAudio (copy)
    local u92, v93 = GameConsole.PixelButton(p86, p87, p89);
    u92.Selectable = true;
    u92.ZIndex = p90;
    v93.ZIndex = p90 + 1;
    v93.Text = p88;
    v93.FontFace = FONT;
    u92.Activated:Connect(function() -- Line: 456
        -- upvalues: u92 (copy), GameAudio (ref), u91 (copy)
        if not u92.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u91();
    end);

    return u92, v93;
end;

local u95 = DungeonHudView.Create({
    playerGui = PlayerGui,
    player = LocalPlayer,
    remote = Dungeon,

    onModalVisibilityChanged = function(p94: boolean) -- Line: 471, Name: onModalVisibilityChanged
        -- upvalues: u39 (copy)
        if p94 and u39.clearCombatPresses then
            u39.clearCombatPresses();
        end;
    end
});

if typeof(u95.SetPetCallbacks) == "function" then
    u95:SetPetCallbacks(function(p96: number) -- Line: 480
        -- upvalues: u39 (copy), Dungeon (copy)
        if u39.triggerPetSwap then
            u39.triggerPetSwap(p96);

            return;
        end;

        Dungeon:FireServer("petSwap", p96);
    end, function() -- Line: 487
        -- upvalues: u39 (copy), Dungeon (copy)
        if u39.triggerPetSkill then
            u39.triggerPetSkill();

            return;
        end;

        Dungeon:FireServer("petSkill");
    end, function() -- Line: 494
        -- upvalues: u39 (copy), Dungeon (copy)
        if u39.triggerPetBurst then
            u39.triggerPetBurst();

            return;
        end;

        Dungeon:FireServer("petBurst");
    end);
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "DungeonCombatControls";
ScreenGui.ResetOnSpawn = false;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.DisplayOrder = 9;
ScreenGui.Enabled = false;
ScreenGui.Parent = PlayerGui;
DungeonUiScale.Attach(ScreenGui);
local Frame = Instance.new("Frame");
Frame.Name = "CombatActionBar";
Frame.BackgroundTransparency = 1;
Frame.AnchorPoint = Vector2.new(0.5, 1);
Frame.Position = UDim2.new(0.5, 0, 1, -14);
Frame.Size = UDim2.fromOffset(252, 78);
Frame.ZIndex = 5;
Frame.Parent = ScreenGui;
u39.bar = Frame;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom;
UIListLayout.Padding = UDim.new(0, 10);
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Parent = Frame;
u39.layout = UIListLayout;

local function makeActionSlot(p97: string, p98: number, p99, p100: string, p101: string) -- Line: 534
    -- upvalues: GameConsole (copy), Frame (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), FONT_BODY2 (copy), InventoryChrome (copy), FONT (copy), ButtonColors (copy)
    local v102 = GameConsole.Box("ImageButton", Frame, p97, p99, 0.06);
    v102.LayoutOrder = p98;
    v102.Size = UDim2.fromOffset(76, 76);
    v102.ZIndex = 6;
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "PressScale";
    UIScale.Scale = 1;
    UIScale.Parent = v102;
    local ChatFill = v102:FindFirstChild("ChatFill");
    ChatFill.Name = "Fill";
    ChatFill.ClipsDescendants = true;
    ChatFill.ZIndex = 6;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "KeyBadge";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 9;
    Frame2.Parent = ChatFill;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 4);
    UICorner.Parent = Frame2;
    Frame2.Position = UDim2.fromOffset(3, 3);
    Frame2.Size = UDim2.fromOffset(#p100 >= 4 and 36 or (#p100 >= 2 and 24 or 18), 14);
    Frame2.BackgroundTransparency = 0.12;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "K";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_BODY2;
    TextLabel.Text = p100;
    TextLabel.TextSize = 9;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.ZIndex = 10;
    TextLabel.Parent = Frame2;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Caption";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = p101;
    TextLabel2.TextSize = 10;
    TextLabel2.TextScaled = true;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.TextColor3 = ButtonColors.Text;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.AnchorPoint = Vector2.new(0.5, 1);
    TextLabel2.Position = UDim2.new(0.5, 0, 1, -2);
    TextLabel2.Size = UDim2.new(1, -4, 0, 13);
    TextLabel2.ZIndex = 10;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 7;
    UITextSizeConstraint.MaxTextSize = 10;
    UITextSizeConstraint.Parent = TextLabel2;
    TextLabel2.Parent = ChatFill;
    InventoryChrome.Shadow(TextLabel2);

    return v102, ChatFill, TextLabel2, TextLabel, UITextSizeConstraint;
end;

local v103, v104, v105, v106, v107 = makeActionSlot("AttackSlot", 1, ButtonColors.Primary, "F", "ATTACK");
local v108 = DungeonPanel.DrawUiIcon(v104, "dmg", 30, 8);
v108.AnchorPoint = Vector2.new(0.5, 0.5);
v108.Position = UDim2.new(0.5, 0, 0.48, 0);
local ImageLabel = Instance.new("ImageLabel");
ImageLabel.Name = "BowIcon";
ImageLabel.BackgroundTransparency = 1;
ImageLabel.Image = u6;
ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel.Position = UDim2.new(0.5, 0, 0.48, 0);
ImageLabel.Size = UDim2.fromOffset(32, 32);
ImageLabel.ZIndex = 8;
ImageLabel.Visible = false;
ImageLabel.Parent = v104;
local Frame2 = Instance.new("Frame");
Frame2.Name = "ComboPips";
Frame2.BackgroundTransparency = 1;
Frame2.BorderSizePixel = 0;
Frame2.ZIndex = 9;
Frame2.Parent = v104;
Frame2.AnchorPoint = Vector2.new(1, 0);
Frame2.Position = UDim2.new(1, -4, 0, 5);
Frame2.Size = UDim2.fromOffset(22, 7);
local v109 = {};

for i = 1, 3 do
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "P" .. i;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 10;
    Frame3.Parent = Frame2;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret9;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 99);
    UICorner.Parent = Frame3;
    Frame3.Position = UDim2.fromOffset((i - 1) * 8, 0);
    Frame3.Size = UDim2.fromOffset(6, 6);
    table.insert(v109, Frame3);
    local _ = i;
end;

u39.atkBtn = v103;
u39.atkFill = v104;
u39.atkCap = v105;
u39.atkKeyLbl = v106;
u39.atkCapLimit = v107;
u39.atkIcon = v108;
u39.atkBowIcon = ImageLabel;
u39.comboPips = v109;
u39.comboPipsWrap = Frame2;
local v110, v111, v112, v113, v114 = makeActionSlot("DashSlot", 2, ButtonColors.Secondary, "SHIFT", "DASH");
local ImageLabel2 = Instance.new("ImageLabel");
ImageLabel2.Name = "DashIcon";
ImageLabel2.BackgroundTransparency = 1;
ImageLabel2.Image = u5;
ImageLabel2.ImageRectOffset = Vector2.new(0, 160);
ImageLabel2.ImageRectSize = Vector2_new_ret3;
ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel2.Position = UDim2.new(0.5, 0, 0.48, 0);
ImageLabel2.Size = UDim2.fromOffset(32, 32);
ImageLabel2.ZIndex = 8;
ImageLabel2.Parent = v111;
local Frame3 = Instance.new("Frame");
Frame3.Name = "Sweep";
Frame3.BackgroundTransparency = 1;
Frame3.BorderSizePixel = 0;
Frame3.ZIndex = 9;
Frame3.Parent = v111;
Frame3.BackgroundTransparency = 0;
Frame3.BackgroundColor3 = Color3_fromRGB_ret9;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 4);
UICorner.Parent = Frame3;
Frame3.BackgroundTransparency = 0.38;
Frame3.AnchorPoint = Vector2.new(0, 1);
Frame3.Position = UDim2.fromScale(0, 1);
Frame3.Size = UDim2.fromScale(1, 0);
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "CdText";
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = FONT_BODY2;
TextLabel.Text = "";
TextLabel.TextSize = 15;
TextLabel.TextColor3 = Color3_new_ret;
TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel.ZIndex = 12;
TextLabel.Parent = v111;
InventoryChrome.Shadow(TextLabel);
TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
TextLabel.Position = UDim2.new(0.5, 0, 0.47, 0);
TextLabel.Size = UDim2.new(1, -4, 0, 22);
TextLabel.Visible = false;
u39.dashBtn = v110;
u39.dashFill = v111;
u39.dashCap = v112;
u39.dashKeyLbl = v113;
u39.dashCapLimit = v114;
u39.dashIcon = ImageLabel2;
u39.dashSweep = Frame3;
u39.dashCdLbl = TextLabel;
local v115, v116, v117, v118, v119 = makeActionSlot("SpecialSlot", 3, ButtonColors.Disabled, "R", "SPECIAL");
local ROSE_GOLD = u39.ROSE_GOLD;
local Frame4 = Instance.new("Frame");
Frame4.Name = "SpecReadyBar";
Frame4.BackgroundTransparency = 1;
Frame4.BorderSizePixel = 0;
Frame4.ZIndex = 9;
Frame4.Parent = v116;
Frame4.BackgroundTransparency = 0;
Frame4.BackgroundColor3 = ROSE_GOLD;
Frame4.Position = UDim2.fromOffset(0, 0);
Frame4.Size = UDim2.new(1, 0, 0, 2);
Frame4.Visible = false;
local v120 = DungeonPanel.DrawUiIcon(v116, "critdmg", 28, 8, Color3.fromRGB(150, 175, 196));
v120.AnchorPoint = Vector2.new(0.5, 0.5);
v120.Position = UDim2.new(0.5, 0, 0.48, 0);
v120.ImageTransparency = 0.35;
local ImageLabel3 = Instance.new("ImageLabel");
ImageLabel3.Name = "SpecBowIcon";
ImageLabel3.BackgroundTransparency = 1;
ImageLabel3.Image = u6;
ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel3.Position = UDim2.new(0.5, 0, 0.48, 0);
ImageLabel3.Size = UDim2.fromOffset(32, 32);
ImageLabel3.ZIndex = 8;
ImageLabel3.Visible = false;
ImageLabel3.Parent = v116;
local ImageLabel4 = Instance.new("ImageLabel");
ImageLabel4.Name = "SpecPetIcon";
ImageLabel4.BackgroundTransparency = 1;
ImageLabel4.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel4.Position = UDim2.new(0.5, 0, 0.44, 0);
ImageLabel4.Size = UDim2.fromOffset(26, 26);
ImageLabel4.ZIndex = 8;
ImageLabel4.Visible = false;
ImageLabel4.Parent = v116;
local PET_BURST_FILL = u39.PET_BURST_FILL;
local Frame5 = Instance.new("Frame");
Frame5.Name = "PetChargeFill";
Frame5.BackgroundTransparency = 1;
Frame5.BorderSizePixel = 0;
Frame5.ZIndex = 7;
Frame5.Parent = v116;
Frame5.BackgroundTransparency = 0;
Frame5.BackgroundColor3 = PET_BURST_FILL;
Frame5.BackgroundTransparency = 0.65;
Frame5.AnchorPoint = Vector2.new(0, 1);
Frame5.Position = UDim2.fromScale(0, 1);
Frame5.Size = UDim2.fromScale(1, 0);
Frame5.Visible = false;
local PET_BURST_READY = u39.PET_BURST_READY;
local Frame6 = Instance.new("Frame");
Frame6.Name = "PetSyncPip";
Frame6.BackgroundTransparency = 1;
Frame6.BorderSizePixel = 0;
Frame6.ZIndex = 11;
Frame6.Parent = v116;
Frame6.BackgroundTransparency = 0;
Frame6.BackgroundColor3 = PET_BURST_READY;
Frame6.AnchorPoint = Vector2.new(1, 0);
Frame6.Position = UDim2.new(1, -3, 0, 19);
Frame6.Size = UDim2.fromOffset(18, 18);
Frame6.Visible = false;
local ImageLabel5 = Instance.new("ImageLabel");
ImageLabel5.Name = "El";
ImageLabel5.BackgroundTransparency = 1;
ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
ImageLabel5.Position = UDim2.fromScale(0.5, 0.5);
ImageLabel5.Size = UDim2.fromOffset(14, 14);
ImageLabel5.ZIndex = 12;
ImageLabel5.Parent = Frame6;
local Frame7 = Instance.new("Frame");
Frame7.Name = "Sweep";
Frame7.BackgroundTransparency = 1;
Frame7.BorderSizePixel = 0;
Frame7.ZIndex = 9;
Frame7.Parent = v116;
Frame7.BackgroundTransparency = 0;
Frame7.BackgroundColor3 = Color3_fromRGB_ret9;
local UICorner2 = Instance.new("UICorner");
UICorner2.CornerRadius = UDim.new(0, 4);
UICorner2.Parent = Frame7;
Frame7.BackgroundTransparency = 0.38;
Frame7.AnchorPoint = Vector2.new(0, 1);
Frame7.Position = UDim2.fromScale(0, 1);
Frame7.Size = UDim2.fromScale(1, 0);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "CdText";
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = FONT_BODY2;
TextLabel2.Text = "";
TextLabel2.TextSize = 15;
TextLabel2.TextColor3 = Color3_new_ret;
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel2.ZIndex = 12;
TextLabel2.Parent = v116;
InventoryChrome.Shadow(TextLabel2);
TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
TextLabel2.Position = UDim2.new(0.5, 0, 0.47, 0);
TextLabel2.Size = UDim2.new(1, -4, 0, 22);
TextLabel2.Visible = false;
local Frame8 = Instance.new("Frame");
Frame8.Name = "LockTag";
Frame8.BackgroundTransparency = 1;
Frame8.BorderSizePixel = 0;
Frame8.ZIndex = 9;
Frame8.Parent = v116;
Frame8.BackgroundTransparency = 0;
Frame8.BackgroundColor3 = Color3_fromRGB_ret4;
local UICorner3 = Instance.new("UICorner");
UICorner3.CornerRadius = UDim.new(0, 4);
UICorner3.Parent = Frame8;
Frame8.AnchorPoint = Vector2.new(1, 0);
Frame8.Position = UDim2.new(1, -3, 0, 3);
Frame8.Size = UDim2.fromOffset(36, 14);
Frame8.BackgroundTransparency = 0.15;
local TextLabel3 = Instance.new("TextLabel");
TextLabel3.Name = "T";
TextLabel3.BackgroundTransparency = 1;
TextLabel3.FontFace = FONT;
TextLabel3.Text = "LOCKED";
TextLabel3.TextSize = 8;
TextLabel3.TextColor3 = Color3_fromRGB_ret6;
TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel3.ZIndex = 10;
TextLabel3.Parent = Frame8;
InventoryChrome.Shadow(TextLabel3);
TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
TextLabel3.Size = UDim2.fromScale(1, 1);
local v121 = GameConsole.Box("ImageLabel", ScreenGui, "SpecialToast", Color3_fromRGB_ret3, 0.06);
v121.ZIndex = 12;
local ChatFill = v121:FindFirstChild("ChatFill");
ChatFill.Name = "Fill";
ChatFill.ZIndex = 12;
local v122 = v121;
local v123 = ChatFill;
v122.AnchorPoint = Vector2.new(0.5, 1);
v122.Position = UDim2.new(0.5, 0, 1, -98);
v122.Size = UDim2.fromOffset(348, 34);
v122.Visible = false;
local v124 = DungeonPanel.DrawUiIcon(v123, "critdmg", 18, 13, Color3_fromRGB_ret6);
v124.AnchorPoint = Vector2.new(0, 0.5);
v124.Position = UDim2.new(0, 10, 0.5, 0);
local TextLabel4 = Instance.new("TextLabel");
TextLabel4.Name = "Txt";
TextLabel4.BackgroundTransparency = 1;
TextLabel4.FontFace = FONT;
TextLabel4.Text = "Equip a Special Weapon in /dungeon -> Profile to unlock!";
TextLabel4.TextSize = 11;
TextLabel4.TextColor3 = Color3_fromRGB_ret6;
TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel4.ZIndex = 13;
TextLabel4.Parent = v123;
InventoryChrome.Shadow(TextLabel4);
TextLabel4.Position = UDim2.fromOffset(34, 0);
TextLabel4.Size = UDim2.new(1, -42, 1, 0);
TextLabel4.TextWrapped = false;
TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
u39.specBtn = v115;
u39.specFill = v116;
u39.specCap = v117;
u39.specKeyLbl = v118;
u39.specCapLimit = v119;
u39.specReadyBar = Frame4;
u39.specIcon = v120;
u39.specBowIcon = ImageLabel3;
u39.specSweep = Frame7;
u39.specCdLbl = TextLabel2;
u39.specPetIcon = ImageLabel4;
u39.specPetChargeFill = Frame5;
u39.specPetPip = Frame6;
u39.specPetPipIcon = ImageLabel5;
u39.specLockTag = Frame8;
u39.specLockLbl = TextLabel3;
u39.specToast = v122;
u39.specToastLbl = TextLabel4;
u39.FLASK_READY = ButtonColors.Primary;
u39.FLASK_URGENT = ButtonColors.Danger;
u39.FLASK_URGENT_BRIGHT = Color3.fromRGB(183, 58, 83);
u39.FLASK_CD = Color3.fromRGB(24, 54, 72);
u39.FLASK_EMPTY = Color3.fromRGB(34, 42, 54);
u39.UI_ICON_SHEET = AssetImages.Get("dungeon_ui_icons.png");
u39.flaskCharges = 0;
u39.flaskMax = 3;
u39.flaskReadyAt = 0;
u39.flaskCooldown = 10;
u39.hpFrac = 1;
u39.flaskPressInput = nil;
local v125, v126, v127, v128, v129 = makeActionSlot("FlaskSlot", 5, u39.FLASK_READY, "H", "FLASK");
local v130 = DungeonPanel.DrawUiIcon(v126, "heal", 28, 8);
v130.AnchorPoint = Vector2.new(0.5, 0.5);
v130.Position = UDim2.new(0.5, 0, 0.44, 0);
local Frame9 = Instance.new("Frame");
Frame9.Name = "ChargeBadge";
Frame9.BackgroundTransparency = 1;
Frame9.BorderSizePixel = 0;
Frame9.ZIndex = 10;
Frame9.Parent = v126;
Frame9.BackgroundTransparency = 0;
Frame9.BackgroundColor3 = Color3_fromRGB_ret4;
Frame9.AnchorPoint = Vector2.new(1, 0);
Frame9.Position = UDim2.new(1, -3, 0, 3);
Frame9.Size = UDim2.fromOffset(22, 15);
Frame9.BackgroundTransparency = 0.12;
local TextLabel5 = Instance.new("TextLabel");
TextLabel5.Name = "Count";
TextLabel5.BackgroundTransparency = 1;
TextLabel5.FontFace = FONT_BODY2;
TextLabel5.Text = "x3";
TextLabel5.TextSize = 10;
TextLabel5.TextColor3 = Color3_new_ret;
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel5.ZIndex = 11;
TextLabel5.Parent = Frame9;
InventoryChrome.Shadow(TextLabel5);
TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
TextLabel5.Size = UDim2.fromScale(1, 1);
local Frame10 = Instance.new("Frame");
Frame10.Name = "Sweep";
Frame10.BackgroundTransparency = 1;
Frame10.BorderSizePixel = 0;
Frame10.ZIndex = 9;
Frame10.Parent = v126;
Frame10.BackgroundTransparency = 0;
Frame10.BackgroundColor3 = Color3_fromRGB_ret9;
Frame10.BackgroundTransparency = 0.38;
Frame10.AnchorPoint = Vector2.new(0, 1);
Frame10.Position = UDim2.fromScale(0, 1);
Frame10.Size = UDim2.fromScale(1, 0);
local TextLabel6 = Instance.new("TextLabel");
TextLabel6.Name = "CdText";
TextLabel6.BackgroundTransparency = 1;
TextLabel6.FontFace = FONT_BODY2;
TextLabel6.Text = "";
TextLabel6.TextSize = 15;
TextLabel6.TextColor3 = Color3_new_ret;
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel6.ZIndex = 11;
TextLabel6.Parent = v126;
InventoryChrome.Shadow(TextLabel6);
TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
TextLabel6.AnchorPoint = Vector2.new(0.5, 0.5);
TextLabel6.Position = UDim2.new(0.5, 0, 0.47, 0);
TextLabel6.Size = UDim2.new(1, -4, 0, 22);
TextLabel6.Visible = false;
v125.Visible = false;
u39.flaskBtn = v125;
u39.flaskFill = v126;
u39.flaskCap = v127;
u39.flaskKeyLbl = v128;
u39.flaskCapLimit = v129;
u39.flaskIcon = v130;
u39.flaskBadgeBg = Frame9;
u39.flaskBadgeLbl = TextLabel5;
u39.flaskCdFill = Frame10;
u39.flaskCdLbl = TextLabel6;
local u131, u132, u133, v134, v135 = makeActionSlot("IgniteSlot", 4, u39.FIREFLY_IDLE, "Z", "IGNITE");
u131.Visible = false;
u39.ultBtn = u131;
u39.ultKeyLbl = v134;
u39.ultCapLimit = v135;
v134.Parent.Size = UDim2.fromOffset(18, 11);
u133.Position = UDim2.new(0.5, 0, 1, -3);
u133.Size = UDim2.new(1, -6, 0, 11);
local u136 = lbl(u132, "GaugeValue", "", 15, Color3_new_ret, 10, "title");
u136.AnchorPoint = Vector2.new(0.5, 0.5);
u136.Position = UDim2.fromScale(0.5, 0.5);
u136.Size = UDim2.new(1, -6, 0, 16);
u136.TextXAlignment = Enum.TextXAlignment.Center;
local u137 = lbl(u132, "Heat", "HEAT", 9, u39.FIREFLY_MINT, 10, "title");
u137.TextXAlignment = Enum.TextXAlignment.Center;
u137.Size = UDim2.fromOffset(26, 11);
local u138 = blank(u132, "DiveCharges", 10);
u138.Size = UDim2.fromOffset(16, 5);
local u139 = {};

for i = 1, 3 do
    local v140 = solid(u138, "Dive" .. i, Color3_fromRGB_ret9, 10);
    v140.Size = UDim2.fromOffset(4, 5);
    v140.Position = UDim2.fromOffset((i - 1) * 6, 0);
    u139[i] = v140;
    local _ = i;
end;

local u141 = {};

for i, v in ipairs({
    Vector2.zero,
    Vector2.xAxis,
    Vector2.one,
    Vector2.yAxis
}) do
    local v142 = solid(u132, "HeatEdge" .. i, Color3_fromRGB_ret6, 11);
    v142.AnchorPoint = v;
    v142.Position = UDim2.fromScale(v.X, v.Y);
    u141[i] = v142;
end;

function u39.paintIgnite(p143: number, p144: number, p145: number, p146: boolean) -- Line: 822
    -- upvalues: Color3_fromRGB_ret6 (copy), u39 (copy), LocalPlayer (copy), DungeonConfig (copy), u132 (copy), ButtonColors (copy), Color3_fromRGB_ret4 (copy), u133 (copy), u136 (copy), u131 (copy), u137 (copy), u138 (copy), u139 (copy), Color3_fromRGB_ret9 (copy), u141 (copy)
    local v147 = p144 > 0;
    local v148;

    if p143 >= 100 then
        v148 = not v147;
    else
        v148 = false;
    end;

    local v149;

    if v147 or v148 then
        v149 = Color3_fromRGB_ret6;
    else
        v149 = u39.FIREFLY_MINT;
    end;

    local Character = LocalPlayer.Character;
    local v150;

    if Character then
        v150 = Character:GetAttribute("DungeonFireflyStartedAt");
    else
        v150 = Character;
    end;

    if Character then
        Character = Character:GetAttribute("DungeonFireflyUntil");
    end;

    local v151;

    if typeof(v150) == "number" and typeof(Character) == "number" then
        v151 = math.max(DungeonConfig.FIREFLY_DURATION, Character - v150);
    else
        v151 = DungeonConfig.FIREFLY_DURATION;
    end;

    local v152;

    if v147 then
        v152 = p144 / v151;
    else
        v152 = p143 / 100;
    end;

    local v153;

    if v148 then
        v153 = ButtonColors.Primary;
    elseif v147 then
        v153 = u39.FIREFLY_IDLE;
    else
        v153 = Color3_fromRGB_ret4;
    end;

    u132.BackgroundColor3 = v153;
    u133.Text = v147 and "SAM" or "IGNITE";
    u136.TextSize = u131.Size.Y.Offset < 64 and 12 or 16;
    local v154;

    if v147 then
        v154 = string.format("%.1fs", math.ceil(p144 * 10) / 10);
    else
        v154 = tostring(p143) .. "%";
    end;

    u136.Text = v154;
    local v155 = p146 and 0.5 or 1;
    local v156 = p146 and 0 or -4;
    u137.Visible = not v147 and (p146 or u131.Size.X.Offset >= 70);
    u137.AnchorPoint = Vector2.new(v155, 0);
    u137.Position = UDim2.new(v155, v156, 0, 3);
    u138.Visible = v147;
    u138.AnchorPoint = Vector2.new(v155, 0);
    u138.Position = UDim2.new(v155, v156, 0, 6);

    for i, v in ipairs(u139) do
        local v157;

        if p145 < i then
            v157 = Color3_fromRGB_ret9;
        else
            v157 = u39.FIREFLY_MINT;
        end;

        v.BackgroundColor3 = v157;
    end;

    for i, v in ipairs(u141) do
        local math_clamp_ret = math.clamp(v152 * 4 - (i - 1), 0, 1);
        local v158;

        if i % 2 == 1 then
            v158 = UDim2.new(math_clamp_ret, 0, 0, 2);
        else
            v158 = UDim2.new(0, 2, math_clamp_ret, 0);
        end;

        v.Size = v158;
        v.BackgroundColor3 = v149;
    end;
end;

local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "DungeonModals";
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.IgnoreGuiInset = true;
ScreenGui2.DisplayOrder = 15;
ScreenGui2.Enabled = true;
ScreenGui2.Parent = PlayerGui;
DungeonUiScale.Attach(ScreenGui2);
local Color3_fromRGB_ret12 = Color3.fromRGB(8, 30, 42);
local Frame11 = Instance.new("Frame");
Frame11.Name = "Backdrop";
Frame11.BackgroundTransparency = 1;
Frame11.BorderSizePixel = 0;
Frame11.ZIndex = 1;
Frame11.Parent = ScreenGui2;
Frame11.BackgroundTransparency = 0;
Frame11.BackgroundColor3 = Color3_fromRGB_ret12;
Frame11.BackgroundTransparency = 0.45;
Frame11.Size = UDim2.fromScale(1, 1);
Frame11.Visible = false;
local u159 = GameConsole.Box("ImageLabel", Frame11, "Box", Color3_fromRGB_ret2, 0.05);
u159.ZIndex = 2;
local ChatFill2 = u159:FindFirstChild("ChatFill");
ChatFill2.Name = "Fill";
ChatFill2.ZIndex = 2;
local v160 = ChatFill2;
u159.AnchorPoint = Vector2.new(0.5, 0.5);
u159.Position = UDim2.fromScale(0.5, 0.5);
local Frame12 = Instance.new("Frame");
Frame12.Name = "Content";
Frame12.BackgroundTransparency = 1;
Frame12.BorderSizePixel = 0;
Frame12.ZIndex = 3;
Frame12.Parent = u159;
Frame12.Position = v160.Position;
Frame12.Size = v160.Size;
ScreenGui2.Destroying:Once(function() -- Line: 878
    -- upvalues: DialogMotion (copy), u159 (copy)
    DialogMotion.Stop(u159);
end);
local u161 = nil;

local function resizeRecap() -- Line: 885
    -- upvalues: u161 (ref), Frame12 (copy), DialogMotion (copy), u159 (copy), resizeRecap (copy), DungeonUiScale (copy), ScreenGui2 (copy)
    if u161 ~= "results" or not Frame12:FindFirstChild("Preview") then
        return;
    end;

    if DialogMotion.DeferLayout(u159, resizeRecap) then
        return;
    end;

    local v162 = DungeonUiScale.View(ScreenGui2);
    u159.Size = UDim2.fromOffset(math.clamp(v162.X - 32, 280, 560), (math.clamp(v162.Y - 24, 260, 548)));
end;

Frame11:GetPropertyChangedSignal("AbsoluteSize"):Connect(resizeRecap);

local function beginModal(p163: string, p164: number, p165: number) -- Line: 893
    -- upvalues: u161 (ref), Frame11 (copy), u39 (copy), DialogMotion (copy), u159 (copy), Frame12 (copy)
    local v166 = u161 ~= p163 and true or (not Frame11.Visible or u39.modalClosing == true);
    u39.modalSeq = (u39.modalSeq or 0) + 1;
    u39.modalClosing = false;
    u161 = p163;

    if v166 then
        DialogMotion.Stop(u159);
    end;

    Frame11.Visible = true;
    u159.Visible = true;

    for _, child in ipairs(Frame12:GetChildren()) do
        child:Destroy();
    end;

    if not DialogMotion.IsAnimating(u159) then
        u159.Size = UDim2.fromOffset(p164, p165);
    end;

    return v166;
end;

local function closeModal(p167: boolean?) -- Line: 910
    -- upvalues: u39 (copy), u161 (ref), Frame11 (copy), DialogMotion (copy), u159 (copy), Frame12 (copy)
    if u39.modalClosing and not p167 then
        return;
    end;

    if u161 == nil and not (Frame11.Visible or u39.modalClosing) then
        return;
    end;

    u39.modalSeq = (u39.modalSeq or 0) + 1;
    local modalSeq = u39.modalSeq;
    u161 = nil;

    if p167 ~= true then
        u39.modalClosing = true;
        DialogMotion.Close(u159, {
            shade = Frame11
        }, function() -- Line: 926
            -- upvalues: modalSeq (copy), u39 (ref), Frame11 (ref), Frame12 (ref)
            if modalSeq ~= u39.modalSeq then
                return;
            end;

            u39.modalClosing = false;
            Frame11.Visible = false;

            for _, child in ipairs(Frame12:GetChildren()) do
                child:Destroy();
            end;
        end);

        return;
    end;

    u39.modalClosing = false;
    DialogMotion.Stop(u159);
    u159.Visible = false;
    Frame11.Visible = false;
    Frame11.BackgroundTransparency = 0.45;

    for _, child in ipairs(Frame12:GetChildren()) do
        child:Destroy();
    end;
end;

local function buffRarity(p168: string, p169: string, p170: string?) -- Line: 934
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy)
    if p169 == "life" or p170 == "`2" then
        return "MYTHIC", Color3.fromRGB(28, 84, 74), Color3.fromRGB(110, 245, 175);
    end;

    if string.find(p168, "Epic", 1, true) or p170 == "`5" then
        return "EPIC", Color3.fromRGB(48, 34, 96), Color3_fromRGB_ret5;
    end;

    if string.find(p168, "Rare", 1, true) or p170 == "`c" then
        return "RARE", Color3.fromRGB(22, 74, 114), Color3.fromRGB(115, 220, 255);
    end;

    return "COMMON", Color3_fromRGB_ret3, Color3.fromRGB(178, 210, 224);
end;

local function buffIconKey(p171: string) -- Line: 945
    return p171 == "hp" and "hp" or (p171 == "dmg" and "dmg" or (p171 == "def" and "def" or (p171 == "break" and "break" or (p171 == "crit" and "crit" or (p171 == "critdmg" and "critdmg" or (p171 == "heal" and "heal" or (p171 == "life" and "life" or "souls")))))));
end;

local function openLichShop(p172: table) -- Line: 958
    -- upvalues: DungeonUiScale (copy), ScreenGui2 (copy), beginModal (copy), DungeonPanel (copy), Frame12 (copy), Color3_fromRGB_ret5 (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret4 (copy), comma (copy), FONT_BODY2 (copy), ButtonColors (copy), closeModal (copy), GameConsole (copy), GameAudio (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), DungeonConfig (copy), buffRarity (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), Dungeon (copy), u39 (copy), DialogMotion (copy), u159 (copy), Frame11 (copy)
    local v173 = DungeonUiScale.View(ScreenGui2);
    local v174 = v173.X <= 0 and 800 or v173.X;
    local v175 = v173.Y <= 0 and 600 or v173.Y;
    local v176 = v174 < 520;
    local v177 = not v176 and v175 < 440;
    local v178;

    if v176 then
        v178 = math.clamp(v174 - 24, 336, 480);
    elseif v177 then
        v178 = math.clamp(v174 - 28, 488, 680);
    else
        v178 = math.clamp(v174 - 32, 488, 680);
    end;

    local v179;

    if v176 then
        v179 = math.clamp(v175 - 40, 440, 560);
    elseif v177 then
        v179 = math.clamp(v175 - 20, 316, 340);
    else
        v179 = math.clamp(v175 - 40, 396, 426);
    end;

    local v180 = beginModal("shop", v178, v179);
    local v181 = v176 and 8 or (v177 and 10 or 12);
    local v182 = DungeonPanel.DrawUiIcon(Frame12, "souls", v176 and 20 or (v177 and 22 or 24), 5);
    local v183;

    if v176 then
        v183 = UDim2.fromOffset(8, 16);
    elseif v177 then
        v183 = UDim2.fromOffset(10, 12);
    else
        v183 = UDim2.fromOffset(12, 14);
    end;

    v182.Position = v183;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Head";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = v176 and "Lich\'s Table" or "The Lich\'s Table";
    TextLabel7.TextSize = v176 and 15 or (v177 and 17 or 18);
    TextLabel7.TextColor3 = Color3_fromRGB_ret5;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 4;
    TextLabel7.Parent = Frame12;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;

    if v176 then
        TextLabel7.Position = UDim2.fromOffset(32, 13);
        TextLabel7.Size = UDim2.new(1, -206, 0, 26);
    elseif v177 then
        TextLabel7.Position = UDim2.fromOffset(38, 10);
        TextLabel7.Size = UDim2.new(1, -234, 0, 26);
    else
        TextLabel7.Position = UDim2.fromOffset(42, 12);
        TextLabel7.Size = UDim2.new(1, -248, 0, 26);
    end;

    local Frame13 = Instance.new("Frame");
    Frame13.Name = "SoulsPill";
    Frame13.BackgroundTransparency = 1;
    Frame13.BorderSizePixel = 0;
    Frame13.ZIndex = 4;
    Frame13.Parent = Frame12;
    Frame13.BackgroundTransparency = 0;
    Frame13.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame13.AnchorPoint = Vector2.new(1, 0);

    if v176 then
        Frame13.Position = UDim2.new(1, -56, 0, 10);
        Frame13.Size = UDim2.fromOffset(114, 32);
    elseif v177 then
        Frame13.Position = UDim2.new(1, -56, 0, 8);
        Frame13.Size = UDim2.fromOffset(128, 32);
    else
        Frame13.Position = UDim2.new(1, -60, 0, 10);
        Frame13.Size = UDim2.fromOffset(132, 32);
    end;

    local v184 = DungeonPanel.DrawUiIcon(Frame13, "souls", v176 and 16 or 18, 6);
    v184.AnchorPoint = Vector2.new(0, 0.5);
    v184.Position = UDim2.new(0, 7, 0.5, 0);
    local string_format_ret = string.format("%s Souls", comma(tonumber(p172.souls) or 0));
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Souls";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_BODY2;
    TextLabel8.Text = string_format_ret;
    TextLabel8.TextSize = v176 and 12 or 14;
    TextLabel8.TextColor3 = Color3_fromRGB_ret5;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 6;
    TextLabel8.Parent = Frame13;
    InventoryChrome.Shadow(TextLabel8);
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.Position = UDim2.fromOffset(v176 and 26 or 29, 0);
    TextLabel8.Size = UDim2.new(1, -(v176 and 30 or 34), 1, 0);
    local u185 = closeModal;
    local u186, v187 = GameConsole.PixelButton(Frame12, "Close", ButtonColors.Secondary);
    u186.Selectable = true;
    u186.ZIndex = 5;
    v187.ZIndex = 6;
    v187.Text = "X";
    v187.FontFace = FONT;
    u186.Activated:Connect(function() -- Line: 456
        -- upvalues: u186 (copy), GameAudio (ref), u185 (copy)
        if not u186.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u185();
    end);
    u186.AnchorPoint = Vector2.new(1, 0);
    local v188;

    if v176 then
        v188 = UDim2.new(1, -6, 0, 4);
    elseif v177 then
        v188 = UDim2.new(1, -6, 0, 2);
    else
        v188 = UDim2.new(1, -8, 0, 4);
    end;

    u186.Position = v188;
    u186.Size = UDim2.fromOffset(44, 44);
    v187.TextSize = 15;
    local v189 = p172.offers or {};
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "Cards";
    Frame14.BackgroundTransparency = 1;
    Frame14.BorderSizePixel = 0;
    Frame14.ZIndex = 4;
    Frame14.Parent = Frame12;

    if v176 then
        Frame14.Position = UDim2.fromOffset(v181, 52);
        Frame14.Size = UDim2.new(1, -v181 * 2, 1, -170);
    elseif v177 then
        Frame14.Position = UDim2.fromOffset(v181, 48);
        Frame14.Size = UDim2.new(1, -v181 * 2, 1, -140);
    else
        Frame14.Position = UDim2.fromOffset(v181, 52);
        Frame14.Size = UDim2.new(1, -v181 * 2, 1, -152);
    end;

    local Color3_fromRGB_ret13 = Color3.fromRGB(145, 245, 185);

    if #v189 == 0 then
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "Empty";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.FontFace = FONT_BODY;
        TextLabel9.Text = "The Lich has nothing more to offer this run.";
        TextLabel9.TextSize = 14;
        TextLabel9.TextColor3 = Color3_fromRGB_ret;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel9.ZIndex = 5;
        TextLabel9.Parent = Frame14;
        TextLabel9.TextStrokeTransparency = 1;
        TextLabel9.TextWrapped = true;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel9.Size = UDim2.fromScale(1, 1);
    else
        local v190 = #v189;
        local v191 = v179 - 18 - 170;
        local v192 = v191 < 280 and 6 or 8;
        local v193 = (v191 - v192 * math.max(0, v190 - 1)) / math.max(1, v190);
        local math_floor_ret = math.floor(v193);
        local math_clamp_ret = math.clamp(math_floor_ret, 80, 108);
        local v194 = (v191 - (math_clamp_ret * v190 + v192 * math.max(0, v190 - 1))) / 2;
        local math_floor_ret2 = math.floor(v194);
        local math_max_ret = math.max(0, math_floor_ret2);
        local v195 = tonumber(p172.hp) or 0;
        local v196 = tonumber(p172.maxHp) or 1;
        local v197 = math.max(1, v196) <= v195;

        for i, v in ipairs(v189) do
            local u198 = (tonumber(p172.souls) or 0) >= (tonumber(v.price) or 0);
            local v199;

            if typeof(v.icon) == "number" then
                v199 = DungeonConfig.Buff(v.icon);
            else
                v199 = nil;
            end;

            local v200 = tostring(v.kind or (not v199 and "" or v199.kind));
            local v201;

            if v200 == "heal" then
                v201 = v197;
            else
                v201 = false;
            end;

            if u198 then
                u198 = not v201;
            end;

            local v202 = v201 and "Full HP" or string.format("%d Souls", tonumber(v.price) or 0);
            local v203;

            if typeof(v.color) == "string" then
                v203 = v.color;
            elseif v199 then
                v203 = v199.color;
            else
                v203 = nil;
            end;

            local v204, v205, v206 = buffRarity(tostring(v.name or ""), v200, v203);
            local v207;

            if v.temporary == true or v199 ~= nil and v199.temporary == true then
                v207 = v200 == "heal";
            else
                v207 = false;
            end;

            local v208;

            if v207 then
                v208 = v176 and "Restocks" or "1 per Lobby";
            else
                v208 = string.format("Owned %d/%d", tonumber(v.owned) or 0, tonumber(v.max) or 1);
            end;

            local v209;

            if v207 then
                v209 = Color3_fromRGB_ret13;
            else
                v209 = Color3_fromRGB_ret;
            end;

            local v210 = GameConsole.Box("ImageLabel", Frame14, "Ware_" .. i, v205, 0.08);
            v210.ZIndex = 5;
            local ChatFill3 = v210:FindFirstChild("ChatFill");
            ChatFill3.Name = "Fill";
            ChatFill3.ZIndex = 5;
            local Frame15 = Instance.new("Frame");
            Frame15.Name = "RarityBar";
            Frame15.BackgroundTransparency = 1;
            Frame15.BorderSizePixel = 0;
            Frame15.ZIndex = 6;
            Frame15.Parent = ChatFill3;
            Frame15.BackgroundTransparency = 0;
            Frame15.BackgroundColor3 = v206;
            Frame15.Position = UDim2.fromOffset(0, 0);
            Frame15.Size = UDim2.new(0, 3, 1, 0);

            if v176 then
                v210.Position = UDim2.fromOffset(0, math_max_ret + (i - 1) * (math_clamp_ret + v192));
                v210.Size = UDim2.new(1, 0, 0, math_clamp_ret);
                local Frame16 = Instance.new("Frame");
                Frame16.Name = "IconWell";
                Frame16.BackgroundTransparency = 1;
                Frame16.BorderSizePixel = 0;
                Frame16.ZIndex = 6;
                Frame16.Parent = ChatFill3;
                Frame16.BackgroundTransparency = 0;
                Frame16.BackgroundColor3 = Color3_fromRGB_ret4;
                Frame16.AnchorPoint = Vector2.new(0, 0.5);
                Frame16.Position = UDim2.new(0, 8, 0.5, 0);
                Frame16.Size = UDim2.fromOffset(48, 48);
                local v211 = DungeonPanel.DrawUiIcon(Frame16, v200 == "hp" and "hp" or (v200 == "dmg" and "dmg" or (v200 == "def" and "def" or (v200 == "break" and "break" or (v200 == "crit" and "crit" or (v200 == "critdmg" and "critdmg" or (v200 == "heal" and "heal" or (v200 == "life" and "life" or "souls"))))))), 36, 7);
                v211.AnchorPoint = Vector2.new(0.5, 0.5);
                v211.Position = UDim2.fromScale(0.5, 0.5);
                local Frame17 = Instance.new("Frame");
                Frame17.Name = "Info";
                Frame17.BackgroundTransparency = 1;
                Frame17.BorderSizePixel = 0;
                Frame17.ZIndex = 6;
                Frame17.Parent = ChatFill3;
                Frame17.AnchorPoint = Vector2.new(0, 0.5);
                Frame17.Position = UDim2.new(0, 62, 0.5, 0);
                Frame17.Size = UDim2.new(1, -162, 0, 62);
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "Rar";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT;
                TextLabel9.Text = v204;
                TextLabel9.TextSize = 10;
                TextLabel9.TextColor3 = v206;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel9.ZIndex = 7;
                TextLabel9.Parent = Frame17;
                InventoryChrome.Shadow(TextLabel9);
                TextLabel9.Position = UDim2.fromOffset(0, 0);
                TextLabel9.Size = UDim2.new(1, 0, 0, 13);
                TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
                local v212 = tostring(v.name or "");
                local v213;

                if u198 then
                    v213 = Color3_new_ret;
                else
                    v213 = Color3_fromRGB_ret;
                end;

                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Name";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT;
                TextLabel10.Text = v212;
                TextLabel10.TextSize = 13;
                TextLabel10.TextColor3 = v213;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel10.ZIndex = 7;
                TextLabel10.Parent = Frame17;
                InventoryChrome.Shadow(TextLabel10);
                TextLabel10.Position = UDim2.fromOffset(0, 14);
                TextLabel10.Size = UDim2.new(1, 0, 0, 17);
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                local v214 = tostring(v.desc or "");
                local TextLabel11 = Instance.new("TextLabel");
                TextLabel11.Name = "Desc";
                TextLabel11.BackgroundTransparency = 1;
                TextLabel11.FontFace = FONT_BODY2;
                TextLabel11.Text = v214;
                TextLabel11.TextSize = 12;
                TextLabel11.TextColor3 = Color3_fromRGB_ret6;
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel11.ZIndex = 7;
                TextLabel11.Parent = Frame17;
                InventoryChrome.Shadow(TextLabel11);
                TextLabel11.Position = UDim2.fromOffset(0, 32);
                TextLabel11.Size = UDim2.new(1, 0, 0, 16);
                TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
                local TextLabel12 = Instance.new("TextLabel");
                TextLabel12.Name = "Owned";
                TextLabel12.BackgroundTransparency = 1;
                TextLabel12.FontFace = FONT_BODY;
                TextLabel12.Text = v208;
                TextLabel12.TextSize = 11;
                TextLabel12.TextColor3 = v209;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel12.ZIndex = 7;
                TextLabel12.Parent = Frame17;
                TextLabel12.TextStrokeTransparency = 1;
                TextLabel12.Position = UDim2.fromOffset(0, 49);
                TextLabel12.Size = UDim2.new(1, 0, 0, 13);
                TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
                local v215;

                if u198 then
                    v215 = ButtonColors.Primary;
                else
                    v215 = ButtonColors.Disabled;
                end;

                local function u216() -- Line: 1115
                    -- upvalues: u198 (copy), Dungeon (ref), v (copy)
                    if u198 then
                        Dungeon:FireServer("shopBuy", v.icon);
                    end;
                end;

                local u217, v218 = GameConsole.PixelButton(ChatFill3, "Buy", v215);
                u217.Selectable = true;
                u217.ZIndex = 7;
                v218.ZIndex = 8;
                v218.Text = v202;
                v218.FontFace = FONT;
                u217.Activated:Connect(function() -- Line: 456
                    -- upvalues: u217 (copy), GameAudio (ref), u216 (copy)
                    if not u217.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    u216();
                end);
                u217.Interactable = u198;
                u217.AnchorPoint = Vector2.new(1, 0.5);
                u217.Position = UDim2.new(1, -6, 0.5, 0);
                u217.Size = UDim2.fromOffset(88, 44);
                v218.TextSize = 12;
            elseif v177 then
                v210.Size = UDim2.new(1 / v190, -8, 1, 0);
                v210.Position = UDim2.new((i - 1) / v190, 4, 0, 0);
                local Frame16 = Instance.new("Frame");
                Frame16.Name = "IconWell";
                Frame16.BackgroundTransparency = 1;
                Frame16.BorderSizePixel = 0;
                Frame16.ZIndex = 6;
                Frame16.Parent = ChatFill3;
                Frame16.BackgroundTransparency = 0;
                Frame16.BackgroundColor3 = Color3_fromRGB_ret4;
                Frame16.Position = UDim2.fromOffset(8, 8);
                Frame16.Size = UDim2.fromOffset(38, 38);
                local v219 = DungeonPanel.DrawUiIcon(Frame16, v200 == "hp" and "hp" or (v200 == "dmg" and "dmg" or (v200 == "def" and "def" or (v200 == "break" and "break" or (v200 == "crit" and "crit" or (v200 == "critdmg" and "critdmg" or (v200 == "heal" and "heal" or (v200 == "life" and "life" or "souls"))))))), 28, 7);
                v219.AnchorPoint = Vector2.new(0.5, 0.5);
                v219.Position = UDim2.fromScale(0.5, 0.5);
                local Frame17 = Instance.new("Frame");
                Frame17.Name = "Rar";
                Frame17.BackgroundTransparency = 1;
                Frame17.BorderSizePixel = 0;
                Frame17.ZIndex = 6;
                Frame17.Parent = ChatFill3;
                Frame17.BackgroundTransparency = 0;
                Frame17.BackgroundColor3 = Color3_fromRGB_ret4;
                Frame17.Position = UDim2.fromOffset(52, 6);
                Frame17.Size = UDim2.fromOffset(60, 14);
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "T";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT;
                TextLabel9.Text = v204;
                TextLabel9.TextSize = 9;
                TextLabel9.TextColor3 = v206;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel9.ZIndex = 7;
                TextLabel9.Parent = Frame17;
                InventoryChrome.Shadow(TextLabel9);
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel9.Size = UDim2.fromScale(1, 1);
                local v220 = tostring(v.name or "");
                local v221;

                if u198 then
                    v221 = Color3_new_ret;
                else
                    v221 = Color3_fromRGB_ret;
                end;

                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Name";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT;
                TextLabel10.Text = v220;
                TextLabel10.TextSize = 12;
                TextLabel10.TextColor3 = v221;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = ChatFill3;
                InventoryChrome.Shadow(TextLabel10);
                TextLabel10.TextWrapped = true;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel10.Position = UDim2.fromOffset(52, 22);
                TextLabel10.Size = UDim2.new(1, -58, 0, 32);
                local Frame18 = Instance.new("Frame");
                Frame18.Name = "MidBand";
                Frame18.BackgroundTransparency = 1;
                Frame18.BorderSizePixel = 0;
                Frame18.ZIndex = 6;
                Frame18.Parent = ChatFill3;
                Frame18.Position = UDim2.fromOffset(8, 54);
                Frame18.Size = UDim2.new(1, -16, 1, -104);
                local v222 = tostring(v.desc or "");
                local TextLabel11 = Instance.new("TextLabel");
                TextLabel11.Name = "Desc";
                TextLabel11.BackgroundTransparency = 1;
                TextLabel11.FontFace = FONT_BODY2;
                TextLabel11.Text = v222;
                TextLabel11.TextSize = 13;
                TextLabel11.TextColor3 = Color3_fromRGB_ret6;
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel11.ZIndex = 6;
                TextLabel11.Parent = Frame18;
                InventoryChrome.Shadow(TextLabel11);
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel11.Position = UDim2.new(0, 0, 0.5, -17);
                TextLabel11.Size = UDim2.new(1, 0, 0, 18);
                local TextLabel12 = Instance.new("TextLabel");
                TextLabel12.Name = "Owned";
                TextLabel12.BackgroundTransparency = 1;
                TextLabel12.FontFace = FONT_BODY;
                TextLabel12.Text = v208;
                TextLabel12.TextSize = 11;
                TextLabel12.TextColor3 = v209;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel12.ZIndex = 6;
                TextLabel12.Parent = Frame18;
                TextLabel12.TextStrokeTransparency = 1;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel12.Position = UDim2.new(0, 0, 0.5, 2);
                TextLabel12.Size = UDim2.new(1, 0, 0, 15);
                local v223;

                if u198 then
                    v223 = ButtonColors.Primary;
                else
                    v223 = ButtonColors.Disabled;
                end;

                local function u224() -- Line: 1165
                    -- upvalues: u198 (copy), Dungeon (ref), v (copy)
                    if u198 then
                        Dungeon:FireServer("shopBuy", v.icon);
                    end;
                end;

                local u225, v226 = GameConsole.PixelButton(ChatFill3, "Buy", v223);
                u225.Selectable = true;
                u225.ZIndex = 7;
                v226.ZIndex = 8;
                v226.Text = v202;
                v226.FontFace = FONT;
                u225.Activated:Connect(function() -- Line: 456
                    -- upvalues: u225 (copy), GameAudio (ref), u224 (copy)
                    if not u225.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    u224();
                end);
                u225.Interactable = u198;
                u225.AnchorPoint = Vector2.new(0.5, 1);
                u225.Position = UDim2.new(0.5, 0, 1, -4);
                u225.Size = UDim2.new(1, -16, 0, 44);
                v226.TextSize = 13;
            else
                v210.Size = UDim2.new(1 / v190, -8, 1, 0);
                v210.Position = UDim2.new((i - 1) / v190, 4, 0, 0);
                local Frame16 = Instance.new("Frame");
                Frame16.Name = "Rar";
                Frame16.BackgroundTransparency = 1;
                Frame16.BorderSizePixel = 0;
                Frame16.ZIndex = 6;
                Frame16.Parent = ChatFill3;
                Frame16.BackgroundTransparency = 0;
                Frame16.BackgroundColor3 = Color3_fromRGB_ret4;
                Frame16.AnchorPoint = Vector2.new(0.5, 0);
                Frame16.Position = UDim2.new(0.5, 0, 0, 6);
                Frame16.Size = UDim2.fromOffset(78, 16);
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "T";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT;
                TextLabel9.Text = v204;
                TextLabel9.TextSize = 10;
                TextLabel9.TextColor3 = v206;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel9.ZIndex = 7;
                TextLabel9.Parent = Frame16;
                InventoryChrome.Shadow(TextLabel9);
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel9.Size = UDim2.fromScale(1, 1);
                local Frame17 = Instance.new("Frame");
                Frame17.Name = "IconWell";
                Frame17.BackgroundTransparency = 1;
                Frame17.BorderSizePixel = 0;
                Frame17.ZIndex = 6;
                Frame17.Parent = ChatFill3;
                Frame17.BackgroundTransparency = 0;
                Frame17.BackgroundColor3 = Color3_fromRGB_ret4;
                Frame17.AnchorPoint = Vector2.new(0.5, 0);
                Frame17.Position = UDim2.new(0.5, 0, 0, 26);
                Frame17.Size = UDim2.fromOffset(52, 52);
                local v227 = DungeonPanel.DrawUiIcon(Frame17, v200 == "hp" and "hp" or (v200 == "dmg" and "dmg" or (v200 == "def" and "def" or (v200 == "break" and "break" or (v200 == "crit" and "crit" or (v200 == "critdmg" and "critdmg" or (v200 == "heal" and "heal" or (v200 == "life" and "life" or "souls"))))))), 40, 7);
                v227.AnchorPoint = Vector2.new(0.5, 0.5);
                v227.Position = UDim2.fromScale(0.5, 0.5);
                local v228 = tostring(v.name or "");
                local v229;

                if u198 then
                    v229 = Color3_new_ret;
                else
                    v229 = Color3_fromRGB_ret;
                end;

                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "Name";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT;
                TextLabel10.Text = v228;
                TextLabel10.TextSize = 13;
                TextLabel10.TextColor3 = v229;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel10.ZIndex = 6;
                TextLabel10.Parent = ChatFill3;
                InventoryChrome.Shadow(TextLabel10);
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel10.TextWrapped = true;
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel10.Position = UDim2.fromOffset(8, 82);
                TextLabel10.Size = UDim2.new(1, -16, 0, 32);
                local v230 = tostring(v.desc or "");
                local TextLabel11 = Instance.new("TextLabel");
                TextLabel11.Name = "Desc";
                TextLabel11.BackgroundTransparency = 1;
                TextLabel11.FontFace = FONT_BODY2;
                TextLabel11.Text = v230;
                TextLabel11.TextSize = 12;
                TextLabel11.TextColor3 = Color3_fromRGB_ret6;
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel11.ZIndex = 6;
                TextLabel11.Parent = ChatFill3;
                InventoryChrome.Shadow(TextLabel11);
                TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel11.Position = UDim2.fromOffset(8, 116);
                TextLabel11.Size = UDim2.new(1, -16, 0, 18);
                local TextLabel12 = Instance.new("TextLabel");
                TextLabel12.Name = "Owned";
                TextLabel12.BackgroundTransparency = 1;
                TextLabel12.FontFace = FONT_BODY;
                TextLabel12.Text = v208;
                TextLabel12.TextSize = 11;
                TextLabel12.TextColor3 = v209;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel12.ZIndex = 6;
                TextLabel12.Parent = ChatFill3;
                TextLabel12.TextStrokeTransparency = 1;
                TextLabel12.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel12.Position = UDim2.fromOffset(8, 136);
                TextLabel12.Size = UDim2.new(1, -16, 0, 16);
                local v231;

                if u198 then
                    v231 = ButtonColors.Primary;
                else
                    v231 = ButtonColors.Disabled;
                end;

                local function u232() -- Line: 1213
                    -- upvalues: u198 (copy), Dungeon (ref), v (copy)
                    if u198 then
                        Dungeon:FireServer("shopBuy", v.icon);
                    end;
                end;

                local u233, v234 = GameConsole.PixelButton(ChatFill3, "Buy", v231);
                u233.Selectable = true;
                u233.ZIndex = 7;
                v234.ZIndex = 8;
                v234.Text = v202;
                v234.FontFace = FONT;
                u233.Activated:Connect(function() -- Line: 456
                    -- upvalues: u233 (copy), GameAudio (ref), u232 (copy)
                    if not u233.Interactable then
                        return;
                    end;

                    GameAudio.Play("Click");
                    u232();
                end);
                u233.Interactable = u198;
                u233.AnchorPoint = Vector2.new(0.5, 1);
                u233.Position = UDim2.new(0.5, 0, 1, -6);
                u233.Size = UDim2.new(1, -16, 0, 44);
                v234.TextSize = 13;
            end;
        end;
    end;

    local Frame15 = Instance.new("Frame");
    Frame15.Name = "StatsWell";
    Frame15.BackgroundTransparency = 1;
    Frame15.BorderSizePixel = 0;
    Frame15.ZIndex = 4;
    Frame15.Parent = Frame12;
    Frame15.BackgroundTransparency = 0;
    Frame15.BackgroundColor3 = Color3_fromRGB_ret4;
    local string_format_ret2 = string.format("+%d%%", tonumber(p172.breakBonus) or 0);

    if v176 then
        Frame15.Position = UDim2.new(0, v181, 1, -112);
        Frame15.Size = UDim2.new(1, -v181 * 2, 0, 54);
        local v235 = {};
        local v236 = {
            key = "hp",
            w = 0.34,
            val = string.format("%d/%d", tonumber(p172.hp) or 0, tonumber(p172.maxHp) or 0),
            col = Color3.fromRGB(255, 140, 155)
        };
        local v237 = {
            key = "dmg",
            w = 0.22
        };
        local v238 = tonumber(p172.damage) or 0;
        v237.val = tostring(v238);
        v237.col = Color3_new_ret;
        local v239 = {
            key = "def",
            w = 0.22
        };
        local v240 = tonumber(p172.defense) or 0;
        v239.val = tostring(v240);
        v239.col = Color3.fromRGB(165, 220, 255);
        local v241 = {
            key = "life",
            w = 0.22
        };
        local v242 = tonumber(p172.lives) or 0;
        v241.val = "x" .. tostring(v242);
        v241.col = Color3_fromRGB_ret13;
        v235[1], v235[2], v235[3], v235[4] = v236, v237, v239, v241;
        local v243 = {
            {
                key = "crit",
                w = 0.33,
                val = string.format("%d%%", tonumber(p172.crit) or 0),
                col = Color3_fromRGB_ret6
            },
            {
                key = "critdmg",
                w = 0.34,
                val = string.format("x%d%%", tonumber(p172.critDamage) or 150),
                col = Color3.fromRGB(255, 180, 100)
            },
            {
                key = "break",
                w = 0.33,
                val = string_format_ret2,
                col = u39.TOUGH_BROKEN
            }
        };

        for i, v in ipairs({ v235, v243 }) do
            local v244 = i == 1 and 2 or 28;
            local v245 = 0;

            for _, v2 in ipairs(v) do
                local v246 = "St_" .. v2.key;
                local Frame16 = Instance.new("Frame");
                Frame16.Name = v246;
                Frame16.BackgroundTransparency = 1;
                Frame16.BorderSizePixel = 0;
                Frame16.ZIndex = 5;
                Frame16.Parent = Frame15;
                Frame16.Position = UDim2.new(v245, 0, 0, v244);
                Frame16.Size = UDim2.new(v2.w, 0, 0, 24);
                v245 = v245 + v2.w;
                local v247 = DungeonPanel.DrawUiIcon(Frame16, v2.key, 15, 6);
                v247.AnchorPoint = Vector2.new(0, 0.5);
                v247.Position = UDim2.new(0, 5, 0.5, 0);
                local val = v2.val;
                local col = v2.col;
                local TextLabel9 = Instance.new("TextLabel");
                TextLabel9.Name = "V";
                TextLabel9.BackgroundTransparency = 1;
                TextLabel9.FontFace = FONT_BODY2;
                TextLabel9.Text = val;
                TextLabel9.TextSize = 11;
                TextLabel9.TextColor3 = col;
                TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
                TextLabel9.ZIndex = 6;
                TextLabel9.Parent = Frame16;
                InventoryChrome.Shadow(TextLabel9);
                TextLabel9.Position = UDim2.fromOffset(22, 0);
                TextLabel9.Size = UDim2.new(1, -24, 1, 0);
                TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
            end;
        end;
    else
        local v248;

        if v177 then
            v248 = UDim2.new(0, v181, 1, -86);
        else
            v248 = UDim2.new(0, v181, 1, -94);
        end;

        Frame15.Position = v248;
        Frame15.Size = UDim2.new(1, -v181 * 2, 0, v177 and 30 or 34);
        local v249 = {};
        local v250 = {
            key = "hp",
            w = 0.2,
            val = string.format("%d/%d", tonumber(p172.hp) or 0, tonumber(p172.maxHp) or 0),
            col = Color3.fromRGB(255, 140, 155)
        };
        local v251 = {
            key = "dmg",
            w = 0.13
        };
        local v252 = tonumber(p172.damage) or 0;
        v251.val = tostring(v252);
        v251.col = Color3_new_ret;
        local v253 = {
            key = "def",
            w = 0.13
        };
        local v254 = tonumber(p172.defense) or 0;
        v253.val = tostring(v254);
        v253.col = Color3.fromRGB(165, 220, 255);
        local v255 = {
            key = "crit",
            w = 0.13,
            val = string.format("%d%%", tonumber(p172.crit) or 0),
            col = Color3_fromRGB_ret6
        };
        local v256 = {
            key = "critdmg",
            w = 0.14,
            val = string.format("x%d%%", tonumber(p172.critDamage) or 150),
            col = Color3.fromRGB(255, 180, 100)
        };
        local v257 = {
            key = "break",
            w = 0.14,
            val = string_format_ret2,
            col = u39.TOUGH_BROKEN
        };
        local v258 = {
            key = "life",
            w = 0.13
        };
        local v259 = tonumber(p172.lives) or 0;
        v258.val = "x" .. tostring(v259);
        v258.col = Color3_fromRGB_ret13;
        v249[1], v249[2], v249[3], v249[4], v249[5], v249[6], v249[7] = v250, v251, v253, v255, v256, v257, v258;
        local v260 = 0;
        local v261 = v177 and 14 or 15;

        for _, v in ipairs(v249) do
            local v262 = "St_" .. v.key;
            local Frame16 = Instance.new("Frame");
            Frame16.Name = v262;
            Frame16.BackgroundTransparency = 1;
            Frame16.BorderSizePixel = 0;
            Frame16.ZIndex = 5;
            Frame16.Parent = Frame15;
            Frame16.Position = UDim2.fromScale(v260, 0);
            Frame16.Size = UDim2.fromScale(v.w, 1);
            v260 = v260 + v.w;
            local v263 = DungeonPanel.DrawUiIcon(Frame16, v.key, v261, 6);
            v263.AnchorPoint = Vector2.new(0, 0.5);
            v263.Position = UDim2.new(0, 4, 0.5, 0);
            local val = v.val;
            local col = v.col;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "V";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT_BODY2;
            TextLabel9.Text = val;
            TextLabel9.TextSize = v177 and 11 or 12;
            TextLabel9.TextColor3 = col;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 6;
            TextLabel9.Parent = Frame16;
            InventoryChrome.Shadow(TextLabel9);
            TextLabel9.Position = UDim2.fromOffset(v261 + 6, 0);
            TextLabel9.Size = UDim2.new(1, -(v261 + 8), 1, 0);
            TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
        end;
    end;

    local v264 = tonumber(p172.rerollPrice) or DungeonConfig.REROLL_PRICE;
    local u265 = v264 <= (tonumber(p172.souls) or 0);
    local v266;

    if v176 then
        v266 = string.format("Reroll (%d)", v264);
    else
        v266 = string.format("Reroll (%d Souls)", v264);
    end;

    local v267;

    if u265 then
        v267 = ButtonColors.Secondary;
    else
        v267 = ButtonColors.Disabled;
    end;

    local function u268() -- Line: 1297
        -- upvalues: u265 (copy), Dungeon (ref)
        if u265 then
            Dungeon:FireServer("shopReroll");
        end;
    end;

    local u269, v270 = GameConsole.PixelButton(Frame12, "Reroll", v267);
    u269.Selectable = true;
    u269.ZIndex = 5;
    v270.ZIndex = 6;
    v270.Text = v266;
    v270.FontFace = FONT;
    u269.Activated:Connect(function() -- Line: 456
        -- upvalues: u269 (copy), GameAudio (ref), u268 (copy)
        if not u269.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u268();
    end);
    u269.Interactable = u265;
    local v271 = p172.ready and "Ready (Cancel)" or (v176 and "Ready!" or "Ready for Next Room");

    local function u272() -- Line: 1306
        -- upvalues: Dungeon (ref), closeModal (ref)
        Dungeon:FireServer("ready");
        closeModal();
    end;

    local u273, v274 = GameConsole.PixelButton(Frame12, "Ready", ButtonColors.Primary);
    u273.Selectable = true;
    u273.ZIndex = 5;
    v274.ZIndex = 6;
    v274.Text = v271;
    v274.FontFace = FONT;
    u273.Activated:Connect(function() -- Line: 456
        -- upvalues: u273 (copy), GameAudio (ref), u272 (copy)
        if not u273.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u272();
    end);
    u273.AnchorPoint = Vector2.new(1, 0);

    if v176 then
        u269.Position = UDim2.new(0, v181, 1, -50);
        u269.Size = UDim2.new(0.46, -14, 0, 44);
        v270.TextSize = 12;
        u273.Position = UDim2.new(1, -v181, 1, -50);
        u273.Size = UDim2.new(0.54, -14, 0, 44);
        v274.TextSize = 13;
    elseif v177 then
        u269.Position = UDim2.new(0, v181, 1, -48);
        u269.Size = UDim2.fromOffset(176, 44);
        v270.TextSize = 13;
        u273.Position = UDim2.new(1, -v181, 1, -48);
        u273.Size = UDim2.fromOffset(204, 44);
        v274.TextSize = 13;
    else
        u269.Position = UDim2.new(0, v181, 1, -52);
        u269.Size = UDim2.fromOffset(184, 44);
        v270.TextSize = 13;
        u273.Position = UDim2.new(1, -v181, 1, -52);
        u273.Size = UDim2.fromOffset(208, 44);
        v274.TextSize = 13;
    end;

    if v180 then
        DialogMotion.Open(u159, {
            shadeAlpha = 0.45,
            shade = Frame11
        });
    end;
end;

local function openDeadModal(p275: table) -- Line: 1339
    -- upvalues: DungeonUiScale (copy), ScreenGui2 (copy), beginModal (copy), Frame12 (copy), Color3_fromRGB_ret8 (copy), FONT (copy), InventoryChrome (copy), DungeonConfig (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), LocalPlayer (copy), comma (copy), Color3_fromRGB_ret6 (copy), FONT_BODY2 (copy), ButtonColors (copy), Dungeon (copy), GameConsole (copy), GameAudio (copy), closeModal (copy), DialogMotion (copy), u159 (copy), Frame11 (copy)
    local v276 = DungeonUiScale.View(ScreenGui2);
    local v277 = v276.Y <= 0 and 600 or v276.Y;
    local math_max_ret = math.max(300, (v276.X <= 0 and 800 or v276.X) - 32);
    local math_min_ret = math.min(410, math_max_ret);
    local math_max_ret2 = math.max(228, v277 - 24);
    local v278 = beginModal("dead", math_min_ret, (math.min(244, math_max_ret2)));
    local v279 = p275.status == "downed";
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Head";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = v279 and "You Are Downed" or "You Have Fallen";
    TextLabel7.TextSize = 19;
    TextLabel7.TextColor3 = Color3_fromRGB_ret8;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 4;
    TextLabel7.Parent = Frame12;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel7.Position = UDim2.fromOffset(12, 10);
    TextLabel7.Size = UDim2.new(1, -24, 0, 24);
    local v280;

    if v279 then
        v280 = string.format("A teammate can revive you by standing beside you for 3s (%ds left).", tonumber(p275.downedLeft) or 0);
    else
        v280 = DungeonConfig.TEXT.dead;
    end;

    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Desc";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_BODY;
    TextLabel8.Text = v280;
    TextLabel8.TextSize = 13;
    TextLabel8.TextColor3 = Color3_fromRGB_ret;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 4;
    TextLabel8.Parent = Frame12;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.TextWrapped = true;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel8.Position = UDim2.fromOffset(16, 36);
    TextLabel8.Size = UDim2.new(1, -32, 0, 38);
    local v281 = tonumber(p275.revivesUsed) or 0;
    local v282 = tonumber(p275.freeRevives) or DungeonConfig.FREE_REVIVES_PER_RUN;
    local v283 = tonumber(p275.maxRevives) or DungeonConfig.REVIVE_MAX_PER_RUN;
    local v284 = v281 < v282 and 0 or (tonumber(p275.reviveCost) or DungeonConfig.REVIVE_GEM_COST);
    local v285 = tonumber(p275.gems) or (tonumber(LocalPlayer:GetAttribute("Gems")) or 0);
    local v286;

    if v283 <= v281 then
        v286 = "No self-revives left this run (teammates can still revive you).";
    elseif p275.domains then
        v286 = string.format("Studio preview · %d free revives left", v283 - v281);
    else
        v286 = v284 == 0 and "1 Free Self-Revive available this run!" or string.format("Self-Revive cost: %s Gems  ·  Your Gems: %s", comma(v284), comma(v285));
    end;

    local v287;

    if v283 <= v281 then
        v287 = Color3_fromRGB_ret;
    elseif v284 == 0 or v284 <= v285 then
        v287 = Color3_fromRGB_ret6;
    else
        v287 = Color3.fromRGB(255, 168, 168);
    end;

    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "ReviveStatus";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT_BODY2;
    TextLabel9.Text = v286;
    TextLabel9.TextSize = 12;
    TextLabel9.TextColor3 = v287;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel9.ZIndex = 4;
    TextLabel9.Parent = Frame12;
    InventoryChrome.Shadow(TextLabel9);
    TextLabel9.TextWrapped = true;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel9.Position = UDim2.fromOffset(16, 78);
    TextLabel9.Size = UDim2.new(1, -32, 0, 32);
    local u288;

    if v281 < v283 then
        u288 = v284 == 0 and true or v284 <= v285;
    else
        u288 = false;
    end;

    local v289 = v283 <= v281 and "No Revives Left" or (v284 == 0 and "Revive (FREE)" or string.format("Revive (%s Gems)", comma(v284)));
    local v290;

    if u288 then
        v290 = ButtonColors.Primary;
    else
        v290 = ButtonColors.Disabled;
    end;

    local function u291() -- Line: 1389
        -- upvalues: u288 (copy), Dungeon (ref)
        if u288 then
            Dungeon:FireServer("revive");
        end;
    end;

    local u292, v293 = GameConsole.PixelButton(Frame12, "Revive", v290);
    u292.Selectable = true;
    u292.ZIndex = 5;
    v293.ZIndex = 6;
    v293.Text = v289;
    v293.FontFace = FONT;
    u292.Activated:Connect(function() -- Line: 456
        -- upvalues: u292 (copy), GameAudio (ref), u291 (copy)
        if not u292.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u291();
    end);
    u292.Interactable = u288;
    u292.AnchorPoint = Vector2.new(0.5, 0);
    u292.Position = UDim2.new(0.5, 0, 0, 116);
    u292.Size = UDim2.new(1, -48, 0, 44);
    v293.TextSize = 14;

    local function u294() -- Line: 1400
        -- upvalues: Dungeon (ref), closeModal (ref)
        Dungeon:FireServer("leaveRun");
        closeModal();
    end;

    local u295, v296 = GameConsole.PixelButton(Frame12, "Leave", ButtonColors.Danger);
    u295.Selectable = true;
    u295.ZIndex = 5;
    v296.ZIndex = 6;
    v296.Text = "Leave Dungeon & Claim Score";
    v296.FontFace = FONT;
    u295.Activated:Connect(function() -- Line: 456
        -- upvalues: u295 (copy), GameAudio (ref), u294 (copy)
        if not u295.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u294();
    end);
    u295.AnchorPoint = Vector2.new(0.5, 0);
    u295.Position = UDim2.new(0.5, 0, 0, 168);
    u295.Size = UDim2.new(1, -48, 0, 44);
    v296.TextSize = 13;

    if v278 then
        DialogMotion.Open(u159, {
            shadeAlpha = 0.45,
            shade = Frame11
        });
    end;
end;

function u39.openShrineModal(p297: table) -- Line: 1413
    -- upvalues: DungeonUiScale (copy), ScreenGui2 (copy), beginModal (copy), Frame12 (copy), u39 (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), GameConsole (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy), ButtonColors (copy), Dungeon (copy), closeModal (copy), GameAudio (copy), DialogMotion (copy), u159 (copy), Frame11 (copy)
    local v298 = DungeonUiScale.View(ScreenGui2);
    local v299 = v298.X <= 0 and 800 or v298.X;
    local v300 = v298.Y <= 0 and 600 or v298.Y;
    local v301 = v299 < 520;
    local v302 = not v301 and v300 < 440;
    local v303;

    if v301 then
        v303 = math.clamp(v299 - 24, 336, 480);
    elseif v302 then
        v303 = math.clamp(v299 - 28, 488, 660);
    else
        v303 = math.clamp(v299 - 32, 488, 640);
    end;

    local v304;

    if v301 then
        v304 = math.clamp(v300 - 36, 430, 520);
    elseif v302 then
        v304 = math.clamp(v300 - 20, 316, 340);
    else
        v304 = math.clamp(v300 - 40, 344, 372);
    end;

    local v305 = beginModal("shrine", v303, v304);
    local CURSE_TINT = u39.CURSE_TINT;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Head";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = "THE CURSED SHRINE";
    TextLabel7.TextSize = v302 and 16 or (v301 and 17 or 18);
    TextLabel7.TextColor3 = CURSE_TINT;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 4;
    TextLabel7.Parent = Frame12;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel7.Position = UDim2.fromOffset(12, v302 and 4 or 8);
    TextLabel7.Size = UDim2.new(1, -24, 0, v302 and 20 or 24);
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Sub";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_BODY;
    TextLabel8.Text = "Choose one Pact before entering the next room (cannot be undone).";
    TextLabel8.TextSize = (v301 or v302) and 11 or 12;
    TextLabel8.TextColor3 = Color3_fromRGB_ret;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 4;
    TextLabel8.Parent = Frame12;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel8.TextWrapped = true;
    TextLabel8.Position = UDim2.fromOffset(12, v302 and 24 or 32);
    TextLabel8.Size = UDim2.new(1, -24, 0, v301 and 28 or (v302 and 16 or 18));
    local v306 = v301 and 8 or (v302 and 10 or 12);
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "Pacts";
    Frame13.BackgroundTransparency = 1;
    Frame13.BorderSizePixel = 0;
    Frame13.ZIndex = 4;
    Frame13.Parent = Frame12;

    if v301 then
        Frame13.Position = UDim2.fromOffset(v306, 64);
        Frame13.Size = UDim2.new(1, -v306 * 2, 1, -122);
    elseif v302 then
        Frame13.Position = UDim2.fromOffset(v306, 44);
        Frame13.Size = UDim2.new(1, -v306 * 2, 1, -100);
    else
        Frame13.Position = UDim2.fromOffset(v306, 58);
        Frame13.Size = UDim2.new(1, -v306 * 2, 1, -118);
    end;

    local v307 = {
        {
            key = "blood",
            title = "Blood Pact",
            tag = "HIGH RISK",
            desc = "+45% Damage\n+180 Souls\n\nCost: -30% Max HP",
            compactDesc = "+45% DMG · +180 Souls\nCost: -30% Max HP",
            col = Color3.fromRGB(244, 92, 92),
            bg = Color3.fromRGB(72, 22, 28)
        },
        {
            key = "gamble",
            title = "Fools\' Gold",
            tag = "65% LUCK",
            desc = "65%: +1 Bonus Loot Roll\n& +25% Damage\n35%: -35% Current HP\n\nCost: up to 150 Souls",
            compactDesc = "65%: +1 Loot Roll & +25% DMG\n35%: -35% HP · Up to 150 Souls",
            col = Color3_fromRGB_ret6,
            bg = Color3.fromRGB(68, 52, 20)
        },
        {
            key = "sanctuary",
            title = "Sanctuary Vow",
            tag = "SAFE",
            desc = "+1 Extra Life\nFull HP Restore\n+120 Souls\n\nZero Downside",
            compactDesc = "+1 Life · Full Heal · +120 Souls\nZero Downside",
            col = Color3_fromRGB_ret7,
            bg = Color3.fromRGB(20, 68, 52)
        }
    };
    local v308 = v304 - 18 - 122;
    local v309 = v308 < 300 and 6 or 8;
    local math_floor_ret = math.floor((v308 - v309 * 2) / 3);
    local math_clamp_ret = math.clamp(math_floor_ret, 86, 116);
    local math_floor_ret2 = math.floor((v308 - (math_clamp_ret * 3 + v309 * 2)) / 2);
    local math_max_ret = math.max(0, math_floor_ret2);

    for i, v in ipairs(v307) do
        local v310 = GameConsole.Box("ImageLabel", Frame13, "Pact_" .. v.key, v.bg, 0.08);
        v310.ZIndex = 5;
        local ChatFill3 = v310:FindFirstChild("ChatFill");
        ChatFill3.Name = "Fill";
        ChatFill3.ZIndex = 5;

        if v301 then
            v310.Position = UDim2.fromOffset(0, math_max_ret + (i - 1) * (math_clamp_ret + v309));
            v310.Size = UDim2.new(1, 0, 0, math_clamp_ret);
            local col = v.col;
            local Frame14 = Instance.new("Frame");
            Frame14.Name = "Accent";
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 6;
            Frame14.Parent = ChatFill3;
            Frame14.BackgroundTransparency = 0;
            Frame14.BackgroundColor3 = col;
            Frame14.Position = UDim2.fromOffset(0, 0);
            Frame14.Size = UDim2.new(0, 3, 1, 0);
            local Frame15 = Instance.new("Frame");
            Frame15.Name = "Tag";
            Frame15.BackgroundTransparency = 1;
            Frame15.BorderSizePixel = 0;
            Frame15.ZIndex = 6;
            Frame15.Parent = ChatFill3;
            Frame15.BackgroundTransparency = 0;
            Frame15.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame15.Position = UDim2.fromOffset(10, 5);
            Frame15.Size = UDim2.fromOffset(66, 14);
            local tag = v.tag;
            local col2 = v.col;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "T";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = tag;
            TextLabel9.TextSize = 9;
            TextLabel9.TextColor3 = col2;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 7;
            TextLabel9.Parent = Frame15;
            InventoryChrome.Shadow(TextLabel9);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Size = UDim2.fromScale(1, 1);
            local title = v.title;
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Title";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = title;
            TextLabel10.TextSize = 13;
            TextLabel10.TextColor3 = Color3_new_ret;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel10.ZIndex = 6;
            TextLabel10.Parent = ChatFill3;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.Position = UDim2.fromOffset(82, 3);
            TextLabel10.Size = UDim2.new(1, -184, 0, 18);
            local compactDesc = v.compactDesc;
            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "Desc";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_BODY;
            TextLabel11.Text = compactDesc;
            TextLabel11.TextSize = 11;
            TextLabel11.TextColor3 = Color3_fromRGB_ret;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel11.ZIndex = 6;
            TextLabel11.Parent = ChatFill3;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.TextWrapped = true;
            TextLabel11.Position = UDim2.fromOffset(10, 23);
            TextLabel11.Size = UDim2.new(1, -112, 1, -26);

            local function u311() -- Line: 1519
                -- upvalues: Dungeon (ref), v (copy), closeModal (ref)
                Dungeon:FireServer("shrinePick", v.key);
                closeModal();
            end;

            local u312, v313 = GameConsole.PixelButton(ChatFill3, "Pick", ButtonColors.Primary);
            u312.Selectable = true;
            u312.ZIndex = 7;
            v313.ZIndex = 8;
            v313.Text = "Accept";
            v313.FontFace = FONT;
            u312.Activated:Connect(function() -- Line: 456
                -- upvalues: u312 (copy), GameAudio (ref), u311 (copy)
                if not u312.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u311();
            end);
            u312.AnchorPoint = Vector2.new(1, 0.5);
            u312.Position = UDim2.new(1, -6, 0.5, 0);
            u312.Size = UDim2.fromOffset(92, 44);
            v313.TextSize = 13;
        elseif v302 then
            v310.Size = UDim2.new(0.3333333333333333, -6, 1, 0);
            v310.Position = UDim2.new((i - 1) / 3, 3, 0, 0);
            local Frame14 = Instance.new("Frame");
            Frame14.Name = "Tag";
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 6;
            Frame14.Parent = ChatFill3;
            Frame14.BackgroundTransparency = 0;
            Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame14.AnchorPoint = Vector2.new(0.5, 0);
            Frame14.Position = UDim2.new(0.5, 0, 0, 5);
            Frame14.Size = UDim2.fromOffset(80, 14);
            local tag = v.tag;
            local col = v.col;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "T";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = tag;
            TextLabel9.TextSize = 9;
            TextLabel9.TextColor3 = col;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 7;
            TextLabel9.Parent = Frame14;
            InventoryChrome.Shadow(TextLabel9);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Size = UDim2.fromScale(1, 1);
            local title = v.title;
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Title";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = title;
            TextLabel10.TextSize = 13;
            TextLabel10.TextColor3 = Color3_new_ret;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel10.ZIndex = 6;
            TextLabel10.Parent = ChatFill3;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.Position = UDim2.fromOffset(6, 21);
            TextLabel10.Size = UDim2.new(1, -12, 0, 18);
            local desc = v.desc;
            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "Desc";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_BODY;
            TextLabel11.Text = desc;
            TextLabel11.TextSize = 10;
            TextLabel11.TextColor3 = Color3_fromRGB_ret;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel11.ZIndex = 6;
            TextLabel11.Parent = ChatFill3;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.TextWrapped = true;
            TextLabel11.Position = UDim2.fromOffset(6, 41);
            TextLabel11.Size = UDim2.new(1, -12, 1, -95);

            local function u314() -- Line: 1552
                -- upvalues: Dungeon (ref), v (copy), closeModal (ref)
                Dungeon:FireServer("shrinePick", v.key);
                closeModal();
            end;

            local u315, v316 = GameConsole.PixelButton(ChatFill3, "Pick", ButtonColors.Primary);
            u315.Selectable = true;
            u315.ZIndex = 7;
            v316.ZIndex = 8;
            v316.Text = "Accept Pact";
            v316.FontFace = FONT;
            u315.Activated:Connect(function() -- Line: 456
                -- upvalues: u315 (copy), GameAudio (ref), u314 (copy)
                if not u315.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u314();
            end);
            u315.AnchorPoint = Vector2.new(0.5, 1);
            u315.Position = UDim2.new(0.5, 0, 1, -4);
            u315.Size = UDim2.new(1, -14, 0, 44);
            v316.TextSize = 12;
        else
            v310.Size = UDim2.new(0.3333333333333333, -6, 1, 0);
            v310.Position = UDim2.new((i - 1) / 3, 3, 0, 0);
            local Frame14 = Instance.new("Frame");
            Frame14.Name = "Tag";
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.ZIndex = 6;
            Frame14.Parent = ChatFill3;
            Frame14.BackgroundTransparency = 0;
            Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame14.AnchorPoint = Vector2.new(0.5, 0);
            Frame14.Position = UDim2.new(0.5, 0, 0, 8);
            Frame14.Size = UDim2.fromOffset(82, 16);
            local tag = v.tag;
            local col = v.col;
            local TextLabel9 = Instance.new("TextLabel");
            TextLabel9.Name = "T";
            TextLabel9.BackgroundTransparency = 1;
            TextLabel9.FontFace = FONT;
            TextLabel9.Text = tag;
            TextLabel9.TextSize = 10;
            TextLabel9.TextColor3 = col;
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel9.ZIndex = 7;
            TextLabel9.Parent = Frame14;
            InventoryChrome.Shadow(TextLabel9);
            TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel9.Size = UDim2.fromScale(1, 1);
            local title = v.title;
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Title";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = title;
            TextLabel10.TextSize = 14;
            TextLabel10.TextColor3 = Color3_new_ret;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel10.ZIndex = 6;
            TextLabel10.Parent = ChatFill3;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.Position = UDim2.fromOffset(6, 28);
            TextLabel10.Size = UDim2.new(1, -12, 0, 22);
            local desc = v.desc;
            local TextLabel11 = Instance.new("TextLabel");
            TextLabel11.Name = "Desc";
            TextLabel11.BackgroundTransparency = 1;
            TextLabel11.FontFace = FONT_BODY;
            TextLabel11.Text = desc;
            TextLabel11.TextSize = 11;
            TextLabel11.TextColor3 = Color3_fromRGB_ret;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel11.ZIndex = 6;
            TextLabel11.Parent = ChatFill3;
            TextLabel11.TextStrokeTransparency = 1;
            TextLabel11.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.TextWrapped = true;
            TextLabel11.Position = UDim2.fromOffset(8, 54);
            TextLabel11.Size = UDim2.new(1, -16, 1, -112);

            local function u317() -- Line: 1585
                -- upvalues: Dungeon (ref), v (copy), closeModal (ref)
                Dungeon:FireServer("shrinePick", v.key);
                closeModal();
            end;

            local u318, v319 = GameConsole.PixelButton(ChatFill3, "Pick", ButtonColors.Primary);
            u318.Selectable = true;
            u318.ZIndex = 7;
            v319.ZIndex = 8;
            v319.Text = "Accept Pact";
            v319.FontFace = FONT;
            u318.Activated:Connect(function() -- Line: 456
                -- upvalues: u318 (copy), GameAudio (ref), u317 (copy)
                if not u318.Interactable then
                    return;
                end;

                GameAudio.Play("Click");
                u317();
            end);
            u318.AnchorPoint = Vector2.new(0.5, 1);
            u318.Position = UDim2.new(0.5, 0, 1, -8);
            u318.Size = UDim2.new(1, -16, 0, 44);
            v319.TextSize = 13;
        end;
    end;

    local u320 = closeModal;
    local u321, v322 = GameConsole.PixelButton(Frame12, "Skip", ButtonColors.Secondary);
    u321.Selectable = true;
    u321.ZIndex = 5;
    v322.ZIndex = 6;
    v322.Text = "Leave Shrine (Decide Later)";
    v322.FontFace = FONT;
    u321.Activated:Connect(function() -- Line: 456
        -- upvalues: u321 (copy), GameAudio (ref), u320 (copy)
        if not u321.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u320();
    end);
    u321.AnchorPoint = Vector2.new(0.5, 1);
    u321.Position = UDim2.new(0.5, 0, 1, v302 and -6 or (v301 and -8 or -10));
    local v323;

    if v301 then
        v323 = UDim2.new(1, -24, 0, 44);
    else
        v323 = UDim2.fromOffset(230, 44);
    end;

    u321.Size = v323;
    v322.TextSize = (v301 or v302) and 12 or 13;

    if v305 then
        DialogMotion.Open(u159, {
            shadeAlpha = 0.45,
            shade = Frame11
        });
    end;
end;

local function openResultsModal(u324: table) -- Line: 1606
    -- upvalues: DungeonUiScale (copy), ScreenGui2 (copy), DungeonConfig (copy), beginModal (copy), Frame12 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), Shared (copy), ButtonColors (copy), closeModal (copy), GameConsole (copy), GameAudio (copy), DialogMotion (copy), u159 (copy), Frame11 (copy), Color3_fromRGB_ret3 (copy), comma (copy), FONT_BODY2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), TweenService (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret11 (copy), DungeonPanel (copy), ItemAtlas (copy), ItemIcon (copy)
    local v325 = DungeonUiScale.View(ScreenGui2);
    local v326 = v325.Y <= 0 and 600 or v325.Y;
    local math_clamp_ret = math.clamp((v325.X <= 0 and 800 or v325.X) - 32, u324.preview and 280 or 330, 560);
    local v327 = math_clamp_ret < 420;
    local v328 = tonumber(u324.weeklyPtsGained) or 0;
    local v329 = tonumber(u324.weeklyPts) or 0;
    local v330 = tonumber(u324.weeklyCap) or DungeonConfig.WEEKLY_POINTS_CAP;
    local v331 = tonumber(u324.delveXpGained) or 0;
    local v332 = tonumber(u324.oldDelveLevel) or 0;
    local v333 = tonumber(u324.newDelveLevel) or 0;
    local v334 = tonumber(u324.delveLevelMax) or DungeonConfig.DELVE_LEVEL_MAX;
    local v335 = tonumber(u324.delveXpInLevel) or 0;
    local v336 = tonumber(u324.delveXpNeeded) or DungeonConfig.DELVE_XP_PER_LEVEL;
    local v337 = tonumber(u324.accountXp) or 0;
    local v338 = tonumber(u324.unclaimedRewards) or 0;
    local v339 = u324.rewards or {};
    local math_min_ret = math.min(8, #v339);
    local v340;

    if v327 then
        local math_min_ret2 = math.min(2, math_min_ret);
        v340 = math.max(1, math_min_ret2);
    elseif math_min_ret <= 2 then
        v340 = math.max(1, math_min_ret);
    else
        v340 = math_min_ret == 4 and 2 or math.min(3, math_min_ret);
    end;

    local v341 = math_min_ret == 0 and 1 or math.ceil(math_min_ret / v340);
    local v342 = v341 == 1 and 44 or (v341 == 2 and 36 or 32);
    local v343 = math_min_ret == 0 and 64 or v341 * v342 + 24 + math.max(0, v341 - 1) * 4 + 6;
    local v344;

    if u324.ranked == false or typeof(u324.cw) ~= "table" then
        v344 = nil;
    else
        v344 = u324.cw;
    end;

    local v345 = v344 == nil and 0 or 56;
    local v346 = (v337 > 0 and 22 or 0) + 76 + (v338 > 0 and 28 or 0);
    local v347 = v343 + 94 + 6 + 66 + (v345 <= 0 and 0 or v345 + 6) + 6 + v346;
    local v348 = v347 + 74 + 58;
    local v349;

    if u324.preview then
        v349 = math.clamp(v326 - 24, 260, 548);
    else
        local math_max_ret = math.max(300, v326 - 24);
        v349 = math.min(v348, math_max_ret);
    end;

    local v350 = beginModal("results", math_clamp_ret, v349);
    local v351 = u324.won == true;
    local v352;

    if v351 then
        v352 = Color3_fromRGB_ret6;
    else
        v352 = Color3_new_ret;
    end;

    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Head";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = v351 and "Dungeon Conquered!" or "Dungeon Run Complete";
    TextLabel7.TextSize = v327 and 18 or 20;
    TextLabel7.TextColor3 = v352;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.ZIndex = 4;
    TextLabel7.Parent = Frame12;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel7.Position = UDim2.fromOffset(12, 8);
    TextLabel7.Size = UDim2.new(1, -24, 0, 26);
    local string_format_ret = string.format("%s · %d/%d Rooms · %dm %02ds", tostring(u324.difficulty or "Normal"), tonumber(u324.rooms) or 0, tonumber(u324.totalRooms) or 6, (tonumber(u324.elapsed) or 0) // 60, (tonumber(u324.elapsed) or 0) % 60);
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Sub";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT_BODY;
    TextLabel8.Text = string_format_ret;
    TextLabel8.TextSize = v327 and 12 or 13;
    TextLabel8.TextColor3 = Color3_fromRGB_ret;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel8.ZIndex = 4;
    TextLabel8.Parent = Frame12;
    TextLabel8.TextStrokeTransparency = 1;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel8.Position = UDim2.fromOffset(12, 34);
    TextLabel8.Size = UDim2.new(1, -24, 0, 18);

    if u324.preview == true then
        require(Shared.DelveDomainView).Recap(Frame12, u324.route or {}, u324.builds or {}, u324.stats or {});
        local u353 = closeModal;
        local u354, v355 = GameConsole.PixelButton(Frame12, "Ok", ButtonColors.Primary);
        u354.Selectable = true;
        u354.ZIndex = 5;
        v355.ZIndex = 6;
        v355.Text = "Continue";
        v355.FontFace = FONT;
        u354.Activated:Connect(function() -- Line: 456
            -- upvalues: u354 (copy), GameAudio (ref), u353 (copy)
            if not u354.Interactable then
                return;
            end;

            GameAudio.Play("Click");
            u353();
        end);
        u354.AnchorPoint = Vector2.new(0.5, 1);
        u354.Position = UDim2.new(0.5, 0, 1, -8);
        u354.Size = UDim2.fromOffset(180, 44);
        v355.TextSize = 15;

        if v350 then
            DialogMotion.Open(u159, {
                shadeAlpha = 0.45,
                shade = Frame11
            });
        end;

        return;
    end;

    local v356 = v349 - 18 - 56 - 58 < v347;
    local v357 = v356 and 8 or 0;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "BodyScroll";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Position = UDim2.fromOffset(10, 56);
    ScrollingFrame.Size = UDim2.new(1, -20, 1, -114);
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v347);
    ScrollingFrame.ScrollingEnabled = v356;
    ScrollingFrame.ScrollBarThickness = v356 and 4 or 0;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ZIndex = 4;
    ScrollingFrame.Parent = Frame12;
    local v358 = 0;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "Stats";
    Frame13.BackgroundTransparency = 1;
    Frame13.BorderSizePixel = 0;
    Frame13.ZIndex = 4;
    Frame13.Parent = ScrollingFrame;
    Frame13.BackgroundTransparency = 0;
    Frame13.BackgroundColor3 = Color3_fromRGB_ret3;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim.new(0, 8);
    UICorner4.Parent = Frame13;
    Frame13.Position = UDim2.fromOffset(0, v358);
    Frame13.Size = UDim2.new(1, -v357, 0, 34);
    local string_format_ret2 = string.format("Damage: %s  ·  Souls: %s  ·  Slain: %d  ·  Deaths: %d", comma(tonumber(u324.damage) or 0), comma(tonumber(u324.souls) or 0), tonumber(u324.kills) or 0, tonumber(u324.deaths) or 0);
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Txt";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT_BODY2;
    TextLabel9.Text = string_format_ret2;
    TextLabel9.TextSize = v327 and 11 or 12;
    TextLabel9.TextColor3 = Color3_new_ret;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel9.ZIndex = 5;
    TextLabel9.Parent = Frame13;
    InventoryChrome.Shadow(TextLabel9);
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel9.Position = UDim2.fromOffset(8, 0);
    TextLabel9.Size = UDim2.new(1, -16, 1, 0);
    local v359 = v358 + 40;
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "ScoreWell";
    Frame14.BackgroundTransparency = 1;
    Frame14.BorderSizePixel = 0;
    Frame14.ZIndex = 4;
    Frame14.Parent = ScrollingFrame;
    Frame14.BackgroundTransparency = 0;
    Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim.new(0, 8);
    UICorner5.Parent = Frame14;
    Frame14.Position = UDim2.fromOffset(0, v359);
    Frame14.Size = UDim2.new(1, -v357, 0, 48);
    local v360 = tonumber(u324.score) or 0;
    local v361 = tonumber(u324.scoreMax) or DungeonConfig.SCORE_MAX;
    local math_max_ret = math.max(1, v361);
    local string_format_ret3 = string.format("Score: %s / %s", comma(v360), comma(math_max_ret));
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "Head";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.FontFace = FONT_BODY2;
    TextLabel10.Text = string_format_ret3;
    TextLabel10.TextSize = v327 and 12 or 13;
    TextLabel10.TextColor3 = Color3_fromRGB_ret6;
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel10.ZIndex = 5;
    TextLabel10.Parent = Frame14;
    InventoryChrome.Shadow(TextLabel10);
    TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel10.Position = UDim2.fromOffset(10, 4);
    TextLabel10.Size = UDim2.new(1, -20, 0, 18);
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "Track";
    Frame15.BackgroundTransparency = 1;
    Frame15.BorderSizePixel = 0;
    Frame15.ZIndex = 5;
    Frame15.Parent = Frame14;
    Frame15.BackgroundTransparency = 0;
    Frame15.BackgroundColor3 = Color3_fromRGB_ret9;
    local UICorner6 = Instance.new("UICorner");
    UICorner6.CornerRadius = UDim.new(0, 4);
    UICorner6.Parent = Frame15;
    Frame15.Position = UDim2.fromOffset(10, 26);
    Frame15.Size = UDim2.new(1, -20, 0, 13);
    local Frame16 = Instance.new("Frame");
    Frame16.Name = "Fill";
    Frame16.BackgroundTransparency = 1;
    Frame16.BorderSizePixel = 0;
    Frame16.ZIndex = 6;
    Frame16.Parent = Frame15;
    Frame16.BackgroundTransparency = 0;
    Frame16.BackgroundColor3 = Color3_fromRGB_ret6;
    local UICorner7 = Instance.new("UICorner");
    UICorner7.CornerRadius = UDim.new(0, 4);
    UICorner7.Parent = Frame16;
    Frame16.Size = UDim2.fromScale(0, 1);

    for i = 1, 4 do
        local Frame17 = Instance.new("Frame");
        Frame17.Name = "Tick" .. i;
        Frame17.BackgroundTransparency = 1;
        Frame17.BorderSizePixel = 0;
        Frame17.ZIndex = 7;
        Frame17.Parent = Frame15;
        Frame17.BackgroundTransparency = 0;
        Frame17.BackgroundColor3 = Color3_new_ret;
        Frame17.BackgroundTransparency = 0.55;
        Frame17.Position = UDim2.fromScale(i / 5, 0);
        Frame17.Size = UDim2.new(0, 2, 1, 0);
        local _ = i;
    end;

    TweenService:Create(Frame16, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(math.clamp(v360 / math_max_ret, 0, 1), 1)
    }):Play();
    local v362 = v359 + 54;
    local Frame17 = Instance.new("Frame");
    Frame17.Name = "RewWell";
    Frame17.BackgroundTransparency = 1;
    Frame17.BorderSizePixel = 0;
    Frame17.ZIndex = 4;
    Frame17.Parent = ScrollingFrame;
    Frame17.BackgroundTransparency = 0;
    Frame17.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame17.Position = UDim2.fromOffset(0, v362);
    Frame17.Size = UDim2.new(1, -v357, 0, v343);
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "T";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.FontFace = FONT;
    TextLabel11.Text = "Rewards Collected";
    TextLabel11.TextSize = 12;
    TextLabel11.TextColor3 = Color3_fromRGB_ret;
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel11.ZIndex = 5;
    TextLabel11.Parent = Frame17;
    InventoryChrome.Shadow(TextLabel11);
    TextLabel11.Position = UDim2.fromOffset(10, 4);
    TextLabel11.Size = UDim2.new(1, -20, 0, 16);
    local v363 = {
        common = Color3_fromRGB_ret,
        uncommon = Color3_fromRGB_ret7,
        rare = Color3_fromRGB_ret5,
        mythic = Color3_fromRGB_ret6
    };

    if math_min_ret == 0 then
        local TextLabel12 = Instance.new("TextLabel");
        TextLabel12.Name = "None";
        TextLabel12.BackgroundTransparency = 1;
        TextLabel12.FontFace = FONT_BODY;
        TextLabel12.Text = "Clear at least one room to earn dungeon rewards.";
        TextLabel12.TextSize = 12;
        TextLabel12.TextColor3 = Color3_fromRGB_ret;
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel12.ZIndex = 5;
        TextLabel12.Parent = Frame17;
        TextLabel12.TextStrokeTransparency = 1;
        TextLabel12.TextWrapped = true;
        TextLabel12.Position = UDim2.fromOffset(10, 26);
        TextLabel12.Size = UDim2.new(1, -20, 0, 30);
    else
        local math_floor_ret = math.floor((math_clamp_ret - 17 - 20 - v357 - 20 - (v340 - 1) * 6) / v340);

        for i = 1, math_min_ret do
            local v364 = v339[i];
            local math_floor_ret2 = math.floor((i - 1) / v340);
            local v365 = tostring(v364.rarity or "common");
            local v366;

            if v364.kind == "essence" then
                v366 = Color3_fromRGB_ret6;
            elseif v364.kind == "lunarium" then
                v366 = Color3_fromRGB_ret11;
            else
                v366 = v363[v365] or Color3_fromRGB_ret;
            end;

            local Frame18 = Instance.new("Frame");
            Frame18.Name = "R" .. i;
            Frame18.BackgroundTransparency = 1;
            Frame18.BorderSizePixel = 0;
            Frame18.ZIndex = 5;
            Frame18.Parent = Frame17;
            Frame18.BackgroundTransparency = 0;
            Frame18.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame18.ClipsDescendants = true;
            Frame18.Position = UDim2.fromOffset((i - 1) % v340 * (math_floor_ret + 6) + 10, math_floor_ret2 * (v342 + 4) + 24);
            Frame18.Size = UDim2.fromOffset(math_floor_ret, v342);
            local Frame19 = Instance.new("Frame");
            Frame19.Name = "Accent";
            Frame19.BackgroundTransparency = 1;
            Frame19.BorderSizePixel = 0;
            Frame19.ZIndex = 6;
            Frame19.Parent = Frame18;
            Frame19.BackgroundTransparency = 0;
            Frame19.BackgroundColor3 = v366;
            Frame19.Position = UDim2.fromOffset(0, 0);
            Frame19.Size = UDim2.new(0, 3, 1, 0);
            local v367 = v342 >= 40 and 22 or (v342 >= 34 and 20 or 18);
            local Frame20 = Instance.new("Frame");
            Frame20.Name = "Ic";
            Frame20.BackgroundTransparency = 1;
            Frame20.BorderSizePixel = 0;
            Frame20.ZIndex = 6;
            Frame20.Parent = Frame18;
            Frame20.AnchorPoint = Vector2.new(0, 0.5);
            Frame20.Position = UDim2.new(0, 7, 0.5, 0);
            Frame20.Size = UDim2.fromOffset(v367, v367);
            local v368;

            if v364.kind == "essence" then
                local v369 = DungeonPanel.DrawUiIcon(Frame20, "souls", v367, 7, Color3_fromRGB_ret6);
                v369.AnchorPoint = Vector2.new(0.5, 0.5);
                v369.Position = UDim2.fromScale(0.5, 0.5);
                v368 = i;
            else
                local v370 = ItemAtlas[v364.kind == "lunarium" and 9508 or (tonumber(v364.id) or 112)];

                if v370 then
                    local Draw = ItemIcon.Draw;
                    local UDim2_fromOffset_ret = UDim2.fromOffset(v367, v367);
                    pcall(Draw, Frame20, v370, UDim2_fromOffset_ret, true);
                    v368 = i;

                    for _, child in ipairs(Frame20:GetChildren()) do
                        if child:IsA("GuiObject") then
                            child.ZIndex = 7 + child.ZIndex;
                        end;
                    end;
                else
                    v368 = i;
                end;
            end;

            local string_gsub_ret = string.gsub(tostring(v364.label), "Dungeons %- ", "");
            local v371;

            if v365 == "mythic" then
                v371 = Color3_fromRGB_ret6;
            else
                v371 = Color3_new_ret;
            end;

            local TextLabel12 = Instance.new("TextLabel");
            TextLabel12.Name = "L";
            TextLabel12.BackgroundTransparency = 1;
            TextLabel12.FontFace = FONT_BODY2;
            TextLabel12.Text = string_gsub_ret;
            TextLabel12.TextSize = v342 >= 40 and 11 or 10;
            TextLabel12.TextColor3 = v371;
            TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel12.ZIndex = 6;
            TextLabel12.Parent = Frame18;
            InventoryChrome.Shadow(TextLabel12);
            TextLabel12.TextWrapped = v342 >= 36;
            TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel12.Position = UDim2.fromOffset(v367 + 11, 0);
            TextLabel12.Size = UDim2.new(1, -(v367 + 15), 1, 0);
        end;
    end;

    local v372 = v362 + (v343 + 6);
    local Frame18 = Instance.new("Frame");
    Frame18.Name = "RpWell";
    Frame18.BackgroundTransparency = 1;
    Frame18.BorderSizePixel = 0;
    Frame18.ZIndex = 4;
    Frame18.Parent = ScrollingFrame;
    Frame18.BackgroundTransparency = 0;
    Frame18.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner8 = Instance.new("UICorner");
    UICorner8.CornerRadius = UDim.new(0, 8);
    UICorner8.Parent = Frame18;
    Frame18.Position = UDim2.fromOffset(0, v372);
    Frame18.Size = UDim2.new(1, -v357, 0, 66);
    local v373 = u324.ranked ~= false;
    local color = DungeonConfig.RankOf(tonumber(u324.newRp) or 0).def.color;
    DungeonPanel.DrawEmblem(Frame18, tostring(u324.newEmblem or "spark"), color, 36, 5).Position = UDim2.fromOffset(10, 15);

    if v373 then
        local v374 = not u324.promoted and "" or string.format("  PROMOTED to %s!", (tostring(u324.promoted)));
        local string_format_ret4 = string.format("+%s RP  ·  %s (%s RP)%s", comma(tonumber(u324.rpGained) or 0), tostring(u324.newRank or "Glimmer III"), comma(tonumber(u324.newRp) or 0), v374);
        local v375;

        if u324.promoted then
            v375 = Color3_fromRGB_ret6;
        else
            v375 = Color3_new_ret;
        end;

        local TextLabel12 = Instance.new("TextLabel");
        TextLabel12.Name = "RpHead";
        TextLabel12.BackgroundTransparency = 1;
        TextLabel12.FontFace = FONT;
        TextLabel12.Text = string_format_ret4;
        TextLabel12.TextSize = v327 and 12 or 13;
        TextLabel12.TextColor3 = v375;
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel12.ZIndex = 5;
        TextLabel12.Parent = Frame18;
        InventoryChrome.Shadow(TextLabel12);
        TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel12.Position = UDim2.fromOffset(54, 10);
        TextLabel12.Size = UDim2.new(1, -64, 0, 20);
        local rankGap = u324.rankGap;

        if typeof(rankGap) == "table" then
            local v376;

            if rankGap.carried then
                v376 = string.format("Carried (%d-tier gap): RP %d%%, run progress %d%%", tonumber(rankGap.gap) or 0, tonumber(rankGap.rpPct) or 100, tonumber(rankGap.rewardPct) or 100);
            else
                v376 = string.format("Rank gap (%d tiers): RP %d%%", tonumber(rankGap.gap) or 0, tonumber(rankGap.rpPct) or 100);
            end;

            local TextLabel13 = Instance.new("TextLabel");
            TextLabel13.Name = "RankGap";
            TextLabel13.BackgroundTransparency = 1;
            TextLabel13.FontFace = FONT_BODY;
            TextLabel13.Text = v376;
            TextLabel13.TextSize = 11;
            TextLabel13.TextColor3 = Color3_fromRGB_ret6;
            TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel13.ZIndex = 5;
            TextLabel13.Parent = Frame18;
            TextLabel13.TextStrokeTransparency = 1;
            TextLabel13.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel13.Position = UDim2.fromOffset(54, 50);
            TextLabel13.Size = UDim2.new(1, -64, 0, 14);
        end;

        local Frame19 = Instance.new("Frame");
        Frame19.Name = "Track";
        Frame19.BackgroundTransparency = 1;
        Frame19.BorderSizePixel = 0;
        Frame19.ZIndex = 5;
        Frame19.Parent = Frame18;
        Frame19.BackgroundTransparency = 0;
        Frame19.BackgroundColor3 = Color3_fromRGB_ret9;
        local UICorner9 = Instance.new("UICorner");
        UICorner9.CornerRadius = UDim.new(0, 4);
        UICorner9.Parent = Frame19;
        Frame19.Position = UDim2.fromOffset(54, 36);
        Frame19.Size = UDim2.new(1, -64, 0, 12);
        local Frame20 = Instance.new("Frame");
        Frame20.Name = "Fill";
        Frame20.BackgroundTransparency = 1;
        Frame20.BorderSizePixel = 0;
        Frame20.ZIndex = 6;
        Frame20.Parent = Frame19;
        Frame20.BackgroundTransparency = 0;
        Frame20.BackgroundColor3 = color;
        local UICorner10 = Instance.new("UICorner");
        UICorner10.CornerRadius = UDim.new(0, 4);
        UICorner10.Parent = Frame20;
        local UDim2_fromScale = UDim2.fromScale;
        local v377 = tonumber(u324.oldProgress) or 0;
        Frame20.Size = UDim2_fromScale(math.clamp(v377, 0.02, 1), 1);
        task.delay(0.3, function() -- Line: 1840
            -- upvalues: Frame20 (copy), TweenService (ref), u324 (copy)
            if Frame20.Parent then
                local TweenInfo_new_ret = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                local v378 = {};
                local UDim2_fromScale2 = UDim2.fromScale;
                local v379 = tonumber(u324.newProgress) or 0;
                v378.Size = UDim2_fromScale2(math.clamp(v379, 0.02, 1), 1);
                TweenService:Create(Frame20, TweenInfo_new_ret, v378):Play();
            end;
        end);
    else
        local v380 = tonumber(u324.corruption) or 0;
        local v381 = v380 <= 0 and "Chill Play · Casual Loot Run (Unranked)" or string.format("Chill Play · %s (Unranked)", (tostring(u324.corruptionName or "Corruption " .. v380)));
        local TextLabel12 = Instance.new("TextLabel");
        TextLabel12.Name = "RpHead";
        TextLabel12.BackgroundTransparency = 1;
        TextLabel12.FontFace = FONT;
        TextLabel12.Text = v381;
        TextLabel12.TextSize = v327 and 12 or 13;
        TextLabel12.TextColor3 = Color3_fromRGB_ret7;
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel12.ZIndex = 5;
        TextLabel12.Parent = Frame18;
        InventoryChrome.Shadow(TextLabel12);
        TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel12.Position = UDim2.fromOffset(54, 8);
        TextLabel12.Size = UDim2.new(1, -64, 0, 20);
        local string_format_ret4 = string.format("Season Standing unchanged (%s · %s RP). Switch to Standard Play to push Rank!", tostring(u324.newRank or "Glimmer III"), comma(tonumber(u324.newRp) or 0));
        local TextLabel13 = Instance.new("TextLabel");
        TextLabel13.Name = "RpSub";
        TextLabel13.BackgroundTransparency = 1;
        TextLabel13.FontFace = FONT_BODY;
        TextLabel13.Text = string_format_ret4;
        TextLabel13.TextSize = 11;
        TextLabel13.TextColor3 = Color3_fromRGB_ret;
        TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel13.ZIndex = 5;
        TextLabel13.Parent = Frame18;
        TextLabel13.TextStrokeTransparency = 1;
        TextLabel13.TextWrapped = true;
        TextLabel13.Position = UDim2.fromOffset(54, 29);
        TextLabel13.Size = UDim2.new(1, -64, 0, 30);
    end;

    local v382 = v372 + 72;

    if v344 ~= nil then
        local Frame19 = Instance.new("Frame");
        Frame19.Name = "CwWell";
        Frame19.BackgroundTransparency = 1;
        Frame19.BorderSizePixel = 0;
        Frame19.ZIndex = 4;
        Frame19.Parent = ScrollingFrame;
        Frame19.BackgroundTransparency = 0;
        Frame19.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame19.Position = UDim2.fromOffset(0, v382);
        Frame19.Size = UDim2.new(1, -v357, 0, v345);
        local v383 = tonumber(v344.stars) or 0;
        local math_clamp_ret2 = math.clamp(v383, 0, 3);
        local v384 = tonumber(v344.vitalityPct) or 0;
        local math_clamp_ret3 = math.clamp(v384, 0, 100);
        local v385 = v344.ascensionCleared == true;
        local v386 = v344.ascensionUnlocked == true;
        local v387;

        if v385 then
            v387 = Color3_fromRGB_ret6;
        elseif v386 then
            v387 = Color3.fromRGB(255, 92, 118);
        elseif math_clamp_ret2 == 3 then
            v387 = Color3_fromRGB_ret6;
        elseif math_clamp_ret2 == 2 then
            v387 = Color3.fromRGB(255, 192, 92);
        else
            v387 = Color3_fromRGB_ret;
        end;

        local Frame20 = Instance.new("Frame");
        Frame20.Name = "Accent";
        Frame20.BackgroundTransparency = 1;
        Frame20.BorderSizePixel = 0;
        Frame20.ZIndex = 5;
        Frame20.Parent = Frame19;
        Frame20.BackgroundTransparency = 0;
        Frame20.BackgroundColor3 = v387;
        Frame20.Size = UDim2.new(0, 3, 1, 0);
        local v388 = math_clamp_ret2 <= 0 and "NO DEMOTION" or string.rep("★", math_clamp_ret2) .. string.rep("☆", 3 - math_clamp_ret2);
        local v389 = math_clamp_ret2 <= 0 and "0 Stars · Rank Protected" or string.format("Vitality %d%% · +%d Step%s", math_clamp_ret3, tonumber(v344.stepsGained) or 0, (tonumber(v344.stepsGained) or 0) == 1 and "" or "s");
        local TextLabel12 = Instance.new("TextLabel");
        TextLabel12.Name = "TopL";
        TextLabel12.BackgroundTransparency = 1;
        TextLabel12.FontFace = FONT;
        TextLabel12.Text = v388;
        TextLabel12.TextSize = v327 and 13 or 15;
        TextLabel12.TextColor3 = v387;
        TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel12.ZIndex = 5;
        TextLabel12.Parent = Frame19;
        InventoryChrome.Shadow(TextLabel12);
        TextLabel12.Position = UDim2.fromOffset(10, 6);
        TextLabel12.Size = UDim2.new(0.45, -10, 0, 20);
        local TextLabel13 = Instance.new("TextLabel");
        TextLabel13.Name = "TopR";
        TextLabel13.BackgroundTransparency = 1;
        TextLabel13.FontFace = FONT_BODY2;
        TextLabel13.Text = v389;
        TextLabel13.TextSize = v327 and 10 or 12;
        TextLabel13.TextColor3 = Color3_new_ret;
        TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel13.ZIndex = 5;
        TextLabel13.Parent = Frame19;
        InventoryChrome.Shadow(TextLabel13);
        TextLabel13.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel13.Position = UDim2.new(0.45, 0, 0, 6);
        TextLabel13.Size = UDim2.new(0.55, -10, 0, 20);
        TextLabel13.TextTruncate = Enum.TextTruncate.AtEnd;
        local v390 = tostring(v344.oldCode or "A0-1");
        local v391 = tostring(v344.newCode or v390);
        local v392 = tostring(v344.newDivName or "Ash Iron");
        local v393;

        if v385 then
            v393 = string.format("ASCENSION CLEARED! %s -> %s (%s)", v390, v391, v392);
        elseif v386 then
            v393 = string.format("ASCENSION MATCH UNLOCKED! (%s · %s)", v391, v392);
        elseif v390 == v391 then
            v393 = string.format("Ascension Protocol: %s (%s)", v391, v392);
        else
            v393 = string.format("Ascension Protocol: %s -> %s (%s)", v390, v391, v392);
        end;

        if not (v385 or v386) then
            v387 = Color3.fromRGB(224, 240, 250);
        end;

        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Bot";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT_BODY;
        TextLabel14.Text = v393;
        TextLabel14.TextSize = v327 and 11 or 12;
        TextLabel14.TextColor3 = v387;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel14.ZIndex = 5;
        TextLabel14.Parent = Frame19;
        TextLabel14.TextStrokeTransparency = 1;
        TextLabel14.Position = UDim2.fromOffset(10, 30);
        TextLabel14.Size = UDim2.new(1, -20, 0, 18);
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        v382 = v382 + (v345 + 6);
    end;

    local Frame19 = Instance.new("Frame");
    Frame19.Name = "ProgWell";
    Frame19.BackgroundTransparency = 1;
    Frame19.BorderSizePixel = 0;
    Frame19.ZIndex = 4;
    Frame19.Parent = ScrollingFrame;
    Frame19.BackgroundTransparency = 0;
    Frame19.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner9 = Instance.new("UICorner");
    UICorner9.CornerRadius = UDim.new(0, 8);
    UICorner9.Parent = Frame19;
    Frame19.Position = UDim2.fromOffset(0, v382);
    Frame19.Size = UDim2.new(1, -v357, 0, v346);
    local v394 = "Weekly Delve  +" .. comma(v328) .. " pts";
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "WkLeft";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.FontFace = FONT;
    TextLabel12.Text = v394;
    TextLabel12.TextSize = v327 and 11 or 12;
    TextLabel12.TextColor3 = Color3_fromRGB_ret11;
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel12.ZIndex = 5;
    TextLabel12.Parent = Frame19;
    InventoryChrome.Shadow(TextLabel12);
    TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel12.Position = UDim2.fromOffset(10, 6);
    TextLabel12.Size = UDim2.new(0.58, -10, 0, 16);
    local string_format_ret4 = string.format("%s / %s", comma(v329), comma(v330));
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "WkRight";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT_BODY2;
    TextLabel13.Text = string_format_ret4;
    TextLabel13.TextSize = v327 and 11 or 12;
    TextLabel13.TextColor3 = Color3_new_ret;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel13.ZIndex = 5;
    TextLabel13.Parent = Frame19;
    InventoryChrome.Shadow(TextLabel13);
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel13.Position = UDim2.new(0.58, 0, 0, 6);
    TextLabel13.Size = UDim2.new(0.42, -10, 0, 16);
    local Frame20 = Instance.new("Frame");
    Frame20.Name = "WkTrack";
    Frame20.BackgroundTransparency = 1;
    Frame20.BorderSizePixel = 0;
    Frame20.ZIndex = 5;
    Frame20.Parent = Frame19;
    Frame20.BackgroundTransparency = 0;
    Frame20.BackgroundColor3 = Color3_fromRGB_ret9;
    local UICorner10 = Instance.new("UICorner");
    UICorner10.CornerRadius = UDim.new(0, 4);
    UICorner10.Parent = Frame20;
    Frame20.Position = UDim2.fromOffset(10, 24);
    Frame20.Size = UDim2.new(1, -20, 0, 10);
    local Frame21 = Instance.new("Frame");
    Frame21.Name = "Fill";
    Frame21.BackgroundTransparency = 1;
    Frame21.BorderSizePixel = 0;
    Frame21.ZIndex = 6;
    Frame21.Parent = Frame20;
    Frame21.BackgroundTransparency = 0;
    Frame21.BackgroundColor3 = Color3_fromRGB_ret11;
    local UICorner11 = Instance.new("UICorner");
    UICorner11.CornerRadius = UDim.new(0, 4);
    UICorner11.Parent = Frame21;
    Frame21.Size = UDim2.fromScale(0, 1);
    local TweenInfo_new_ret = TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v395 = {};
    local UDim2_fromScale = UDim2.fromScale;
    local v396 = v329 / math.max(1, v330);
    v395.Size = UDim2_fromScale(math.clamp(v396, 0, 1), 1);
    TweenService:Create(Frame21, TweenInfo_new_ret, v395):Play();
    local v397 = v332 < v333;
    local v398;

    if v397 then
        v398 = string.format("DELVE LEVEL UP!  Lv.%d -> Lv.%d  (+%s XP)", v332, v333, comma(v331));
    else
        v398 = string.format("Delve Lv.%d/%d  +%s XP", v333, v334, comma(v331));
    end;

    local v399;

    if v397 then
        v399 = Color3_fromRGB_ret6;
    else
        v399 = Color3_new_ret;
    end;

    local TextLabel14 = Instance.new("TextLabel");
    TextLabel14.Name = "DlLbl";
    TextLabel14.BackgroundTransparency = 1;
    TextLabel14.FontFace = FONT;
    TextLabel14.Text = v398;
    TextLabel14.TextSize = v327 and 11 or 12;
    TextLabel14.TextColor3 = v399;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel14.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel14.ZIndex = 5;
    TextLabel14.Parent = Frame19;
    InventoryChrome.Shadow(TextLabel14);
    TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel14.Position = UDim2.fromOffset(10, 40);
    TextLabel14.Size = UDim2.new(1, -20, 0, 16);
    local v400;

    if v334 <= v333 then
        v400 = 1;
    else
        local v401 = v335 / math.max(1, v336);
        v400 = math.clamp(v401, 0, 1);
    end;

    local Frame22 = Instance.new("Frame");
    Frame22.Name = "DlTrack";
    Frame22.BackgroundTransparency = 1;
    Frame22.BorderSizePixel = 0;
    Frame22.ZIndex = 5;
    Frame22.Parent = Frame19;
    Frame22.BackgroundTransparency = 0;
    Frame22.BackgroundColor3 = Color3_fromRGB_ret9;
    local UICorner12 = Instance.new("UICorner");
    UICorner12.CornerRadius = UDim.new(0, 4);
    UICorner12.Parent = Frame22;
    Frame22.Position = UDim2.fromOffset(10, 58);
    Frame22.Size = UDim2.new(1, -20, 0, 10);
    local v402;

    if v397 then
        v402 = Color3_fromRGB_ret6;
    else
        v402 = Color3_fromRGB_ret5;
    end;

    local Frame23 = Instance.new("Frame");
    Frame23.Name = "Fill";
    Frame23.BackgroundTransparency = 1;
    Frame23.BorderSizePixel = 0;
    Frame23.ZIndex = 6;
    Frame23.Parent = Frame22;
    Frame23.BackgroundTransparency = 0;
    Frame23.BackgroundColor3 = v402;
    local UICorner13 = Instance.new("UICorner");
    UICorner13.CornerRadius = UDim.new(0, 4);
    UICorner13.Parent = Frame23;
    Frame23.Size = UDim2.fromScale(0, 1);
    TweenService:Create(Frame23, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(v400, 1)
    }):Play();
    local v403 = 74;

    if v337 > 0 then
        local TextLabel15 = Instance.new("TextLabel");
        TextLabel15.Name = "AcctXpLeft";
        TextLabel15.BackgroundTransparency = 1;
        TextLabel15.FontFace = FONT;
        TextLabel15.Text = "Player Level";
        TextLabel15.TextSize = v327 and 11 or 12;
        TextLabel15.TextColor3 = Color3_fromRGB_ret;
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel15.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel15.ZIndex = 5;
        TextLabel15.Parent = Frame19;
        InventoryChrome.Shadow(TextLabel15);
        TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel15.Position = UDim2.fromOffset(10, v403);
        TextLabel15.Size = UDim2.new(0.45, -10, 0, 16);
        local string_format_ret5 = string.format("+%s Account XP", comma(v337));
        local TextLabel16 = Instance.new("TextLabel");
        TextLabel16.Name = "AcctXpRight";
        TextLabel16.BackgroundTransparency = 1;
        TextLabel16.FontFace = FONT;
        TextLabel16.Text = string_format_ret5;
        TextLabel16.TextSize = v327 and 11 or 12;
        TextLabel16.TextColor3 = Color3_fromRGB_ret7;
        TextLabel16.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel16.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel16.ZIndex = 5;
        TextLabel16.Parent = Frame19;
        InventoryChrome.Shadow(TextLabel16);
        TextLabel16.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel16.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel16.Position = UDim2.new(0.45, 0, 0, v403);
        TextLabel16.Size = UDim2.new(0.55, -10, 0, 16);
        v403 = v403 + 22;
    end;

    if v338 > 0 then
        local Color3_fromRGB_ret13 = Color3.fromRGB(48, 36, 12);
        local Frame24 = Instance.new("Frame");
        Frame24.Name = "RewardReady";
        Frame24.BackgroundTransparency = 1;
        Frame24.BorderSizePixel = 0;
        Frame24.ZIndex = 5;
        Frame24.Parent = Frame19;
        Frame24.BackgroundTransparency = 0;
        Frame24.BackgroundColor3 = Color3_fromRGB_ret13;
        Frame24.Position = UDim2.fromOffset(10, v403);
        Frame24.Size = UDim2.new(1, -20, 0, 22);
        local Frame25 = Instance.new("Frame");
        Frame25.Name = "Accent";
        Frame25.BackgroundTransparency = 1;
        Frame25.BorderSizePixel = 0;
        Frame25.ZIndex = 6;
        Frame25.Parent = Frame24;
        Frame25.BackgroundTransparency = 0;
        Frame25.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame25.Position = UDim2.fromOffset(0, 0);
        Frame25.Size = UDim2.new(0, 3, 1, 0);
        local string_format_ret5 = string.format("%d Reward%s Ready! Open /dungeon -> Rewards", v338, v338 == 1 and "" or "s");
        local TextLabel15 = Instance.new("TextLabel");
        TextLabel15.Name = "Txt";
        TextLabel15.BackgroundTransparency = 1;
        TextLabel15.FontFace = FONT;
        TextLabel15.Text = string_format_ret5;
        TextLabel15.TextSize = v327 and 11 or 12;
        TextLabel15.TextColor3 = Color3_fromRGB_ret6;
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel15.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel15.ZIndex = 6;
        TextLabel15.Parent = Frame24;
        InventoryChrome.Shadow(TextLabel15);
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel15.Position = UDim2.fromOffset(8, 0);
        TextLabel15.Size = UDim2.new(1, -14, 1, 0);
    end;

    local u404 = closeModal;
    local u405, v406 = GameConsole.PixelButton(Frame12, "Ok", ButtonColors.Primary);
    u405.Selectable = true;
    u405.ZIndex = 5;
    v406.ZIndex = 6;
    v406.Text = "Continue";
    v406.FontFace = FONT;
    u405.Activated:Connect(function() -- Line: 456
        -- upvalues: u405 (copy), GameAudio (ref), u404 (copy)
        if not u405.Interactable then
            return;
        end;

        GameAudio.Play("Click");
        u404();
    end);
    u405.AnchorPoint = Vector2.new(0.5, 1);
    u405.Position = UDim2.new(0.5, 0, 1, -8);
    u405.Size = UDim2.fromOffset(180, 44);
    v406.TextSize = 15;

    if v350 then
        DialogMotion.Open(u159, {
            shadeAlpha = 0.45,
            shade = Frame11
        });
    end;
end;

local ScreenGui3 = Instance.new("ScreenGui");
ScreenGui3.Name = "DungeonInviteGui";
ScreenGui3.ResetOnSpawn = false;
ScreenGui3.IgnoreGuiInset = true;
ScreenGui3.DisplayOrder = 18;
ScreenGui3.Enabled = true;
ScreenGui3.Parent = PlayerGui;
DungeonUiScale.Attach(ScreenGui3);
local u407 = GameConsole.Box("ImageLabel", ScreenGui3, "InviteToast", Color3_fromRGB_ret2, 0.06);
u407.ZIndex = 12;
local ChatFill3 = u407:FindFirstChild("ChatFill");
ChatFill3.Name = "Fill";
ChatFill3.ZIndex = 12;
u407.AnchorPoint = Vector2.new(1, 0);
u407.Position = UDim2.new(1, -14, 0, 56);
u407.Size = UDim2.fromOffset(320, 172);
u407.Visible = false;
DungeonPanel.DrawUiIcon(ChatFill3, "party", 26, 13).Position = UDim2.fromOffset(10, 8);
local TextLabel7 = Instance.new("TextLabel");
TextLabel7.Name = "T";
TextLabel7.BackgroundTransparency = 1;
TextLabel7.FontFace = FONT;
TextLabel7.Text = "Dungeon Party Invite";
TextLabel7.TextSize = 13;
TextLabel7.TextColor3 = Color3_fromRGB_ret5;
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel7.ZIndex = 13;
TextLabel7.Parent = ChatFill3;
InventoryChrome.Shadow(TextLabel7);
TextLabel7.Position = UDim2.fromOffset(42, 6);
TextLabel7.Size = UDim2.new(1, -110, 0, 18);
local TextLabel8 = Instance.new("TextLabel");
TextLabel8.Name = "More";
TextLabel8.BackgroundTransparency = 1;
TextLabel8.FontFace = FONT;
TextLabel8.Text = "";
TextLabel8.TextSize = 11;
TextLabel8.TextColor3 = Color3_fromRGB_ret6;
TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel8.ZIndex = 13;
TextLabel8.Parent = ChatFill3;
InventoryChrome.Shadow(TextLabel8);
TextLabel8.TextXAlignment = Enum.TextXAlignment.Right;
TextLabel8.Position = UDim2.new(1, -72, 0, 6);
TextLabel8.Size = UDim2.fromOffset(62, 18);
local TextLabel9 = Instance.new("TextLabel");
TextLabel9.Name = "Name";
TextLabel9.BackgroundTransparency = 1;
TextLabel9.FontFace = FONT;
TextLabel9.Text = "";
TextLabel9.TextSize = 15;
TextLabel9.TextColor3 = Color3_new_ret;
TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel9.ZIndex = 13;
TextLabel9.Parent = ChatFill3;
InventoryChrome.Shadow(TextLabel9);
TextLabel9.Position = UDim2.fromOffset(42, 24);
TextLabel9.Size = UDim2.new(1, -52, 0, 20);
TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
local TextLabel10 = Instance.new("TextLabel");
TextLabel10.Name = "Rank";
TextLabel10.BackgroundTransparency = 1;
TextLabel10.FontFace = FONT_BODY;
TextLabel10.Text = "";
TextLabel10.TextSize = 12;
TextLabel10.TextColor3 = Color3_fromRGB_ret;
TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel10.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel10.ZIndex = 13;
TextLabel10.Parent = ChatFill3;
TextLabel10.TextStrokeTransparency = 1;
TextLabel10.Position = UDim2.fromOffset(42, 44);
TextLabel10.Size = UDim2.new(1, -52, 0, 16);
TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
local TextLabel11 = Instance.new("TextLabel");
TextLabel11.Name = "B";
TextLabel11.BackgroundTransparency = 1;
TextLabel11.FontFace = FONT_BODY;
TextLabel11.Text = "";
TextLabel11.TextSize = 12;
TextLabel11.TextColor3 = Color3_fromRGB_ret5;
TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel11.ZIndex = 13;
TextLabel11.Parent = ChatFill3;
TextLabel11.TextStrokeTransparency = 1;
TextLabel11.Position = UDim2.fromOffset(10, 64);
TextLabel11.Size = UDim2.new(1, -20, 0, 16);
TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
local TextLabel12 = Instance.new("TextLabel");
TextLabel12.Name = "Gap";
TextLabel12.BackgroundTransparency = 1;
TextLabel12.FontFace = FONT_BODY;
TextLabel12.Text = "";
TextLabel12.TextSize = 11;
TextLabel12.TextColor3 = Color3_fromRGB_ret6;
TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
TextLabel12.TextYAlignment = Enum.TextYAlignment.Center;
TextLabel12.ZIndex = 13;
TextLabel12.Parent = ChatFill3;
TextLabel12.TextStrokeTransparency = 1;
TextLabel12.Position = UDim2.fromOffset(10, 81);
TextLabel12.Size = UDim2.new(1, -20, 0, 16);
TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
local Frame13 = Instance.new("Frame");
Frame13.Name = "Timer";
Frame13.BackgroundColor3 = Color3_fromRGB_ret9;
Frame13.BorderSizePixel = 0;
Frame13.Position = UDim2.fromOffset(10, 102);
Frame13.Size = UDim2.new(1, -20, 0, 4);
Frame13.ZIndex = 13;
Frame13.Parent = ChatFill3;
local Frame14 = Instance.new("Frame");
Frame14.Name = "Fill";
Frame14.BackgroundColor3 = Color3_fromRGB_ret5;
Frame14.BorderSizePixel = 0;
Frame14.Size = UDim2.fromScale(1, 1);
Frame14.ZIndex = 14;
Frame14.Parent = Frame13;
local u408 = {};
local u409 = 0;
local u410 = nil;

local function showNext() -- Line: 2064
    -- upvalues: u408 (copy), u409 (ref), u407 (copy), u410 (ref), TextLabel9 (copy), TextLabel10 (copy), TextLabel11 (copy), TextLabel12 (copy), TextLabel8 (copy), RunService (copy), showNext (copy), Frame14 (copy)
    local os_clock_ret = os.clock();

    for i = #u408, 1, -1 do
        local v411;

        if u408[i].expiresAt <= os_clock_ret then
            table.remove(u408, i);
            v411 = i;
        else
            v411 = i;
        end;
    end;

    local v412 = u408[#u408];

    if not v412 then
        u409 = 0;
        u407.Visible = false;

        if u410 then
            u410:Disconnect();
            u410 = nil;
        end;

        return;
    end;

    local data = v412.data;
    u409 = tonumber(data.leaderId) or 0;
    TextLabel9.Text = tostring(data.leaderName or "Delver");
    local v413 = tonumber(data.leaderLevel) or 0;
    local v414 = tostring(data.leaderRank or "");
    TextLabel10.Text = (v413 <= 0 and "" or "Lv." .. v413) .. (v413 > 0 and v414 ~= "" and " · " or "") .. v414 .. (data.crossServer and " · other server" or "");
    TextLabel11.Text = string.format("%s · party %d/4", tostring(data.diff or "Normal"), tonumber(data.count) or 1);
    local v415 = tonumber(data.gapRpPct) or 100;
    local v416;

    if data.carried then
        v416 = string.format("Rank gap: you\'d earn %d%% rewards and RP.", v415);
    else
        v416 = not data.carrier and "" or string.format("Rank gap: you\'d earn %d%% RP.", v415);
    end;

    TextLabel12.Text = v416;
    TextLabel12.Visible = TextLabel12.Text ~= "";
    TextLabel8.Text = #u408 <= 1 and "" or "+" .. #u408 - 1 .. " more";
    u407.Visible = true;

    if not u410 then
        u410 = RunService.Heartbeat:Connect(function() -- Line: 2093
            -- upvalues: u408 (ref), showNext (ref), Frame14 (ref)
            local v417 = u408[#u408];

            if not v417 then
                showNext();

                return;
            end;

            local v418 = v417.expiresAt - os.clock();

            if v418 > 0 then
                Frame14.Size = UDim2.fromScale(math.clamp(v418 / v417.ttl, 0, 1), 1);

                return;
            end;

            table.remove(u408);
            showNext();
        end);
    end;
end;

local function dropShown() -- Line: 2107
    -- upvalues: u408 (copy), u409 (ref), showNext (copy)
    for i = #u408, 1, -1 do
        local v419;

        if (tonumber(u408[i].data.leaderId) or 0) == u409 then
            table.remove(u408, i);
            v419 = i;
        else
            v419 = i;
        end;
    end;

    showNext();
end;

local function u420() -- Line: 2114
    -- upvalues: u409 (ref), Dungeon (copy), u408 (copy), showNext (copy)
    if u409 ~= 0 then
        Dungeon:FireServer("partyAccept", u409);
    end;

    table.clear(u408);
    showNext();
end;

local u421, v422 = GameConsole.PixelButton(ChatFill3, "Join", ButtonColors.Primary);
u421.Selectable = true;
u421.ZIndex = 13;
v422.ZIndex = 14;
v422.Text = "Join Party";
v422.FontFace = FONT;
u421.Activated:Connect(function() -- Line: 456
    -- upvalues: u421 (copy), GameAudio (copy), u420 (copy)
    if not u421.Interactable then
        return;
    end;

    GameAudio.Play("Click");
    u420();
end);
u421.Position = UDim2.fromOffset(10, 116);
u421.Size = UDim2.new(0.5, -15, 0, 44);
v422.TextSize = 13;

local function u423() -- Line: 2123
    -- upvalues: u409 (ref), Dungeon (copy), dropShown (copy)
    if u409 ~= 0 then
        Dungeon:FireServer("partyDecline", u409);
    end;

    dropShown();
end;

local u424, v425 = GameConsole.PixelButton(ChatFill3, "No", ButtonColors.Secondary);
u424.Selectable = true;
u424.ZIndex = 13;
v425.ZIndex = 14;
v425.Text = "Ignore";
v425.FontFace = FONT;
u424.Activated:Connect(function() -- Line: 456
    -- upvalues: u424 (copy), GameAudio (copy), u423 (copy)
    if not u424.Interactable then
        return;
    end;

    GameAudio.Play("Click");
    u423();
end);
u424.Position = UDim2.new(0.5, 5, 0, 116);
u424.Size = UDim2.new(0.5, -15, 0, 44);
v425.TextSize = 13;

function u39.showInvite(p426: table) -- Line: 2131
    -- upvalues: u408 (copy), GameAudio (copy), showNext (copy)
    local v427 = tonumber(p426.leaderId) or 0;

    for i = #u408, 1, -1 do
        local v428;

        if (tonumber(u408[i].data.leaderId) or 0) == v427 then
            table.remove(u408, i);
            v428 = i;
        else
            v428 = i;
        end;
    end;

    local v429 = tonumber(p426.expiresIn) or 45;
    local math_clamp_ret = math.clamp(v429, 5, 120);
    local v430 = {
        data = p426,
        expiresAt = os.clock() + math_clamp_ret,
        ttl = math_clamp_ret
    };
    table.insert(u408, v430);
    GameAudio.Play("Notification");
    showNext();
end;

function u39.syncInvites(p431: table, p432: boolean) -- Line: 2141
    -- upvalues: u408 (copy), showNext (copy)
    local v433 = {};

    for _, v in ipairs(p431) do
        if typeof(v) == "table" then
            v433[tonumber(v.leaderId) or 0] = true;
        end;
    end;

    local v434 = false;

    for i = #u408, 1, -1 do
        local v435;

        if v433[tonumber(u408[i].data.leaderId) or 0] then
            v435 = i;
        else
            table.remove(u408, i);
            v435 = i;
            v434 = true;
        end;
    end;

    if v434 then
        showNext();
    end;
end;

function u39.dismissInvite(p436: number) -- Line: 2156
    -- upvalues: u408 (copy), showNext (copy)
    for i = #u408, 1, -1 do
        local v437;

        if (tonumber(u408[i].data.leaderId) or 0) == p436 then
            table.remove(u408, i);
            v437 = i;
        else
            v437 = i;
        end;
    end;

    showNext();
end;

local function popNumber(p438: number, p439: number, p440: number, p441: number, p442: boolean) -- Line: 2167
    -- upvalues: GraphicsSettings (copy), u23 (ref), u22 (ref), TILE_SIZE_X (copy), TileMath (copy), u39 (copy), FONT_BODY2 (copy), comma (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), TweenService (copy)
    if GraphicsSettings.HideDamageNumbers() then
        return;
    end;

    if u23 >= 28 and (u23 >= 56 or p441 == 0 and not p442) then
        return;
    end;

    if not (u22 and u22.Parent) then
        local Folder = Instance.new("Folder");
        Folder.Name = "DungeonNumbers";
        Folder.Parent = workspace;
        u22 = Folder;
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    local v443 = p438 * TILE_SIZE_X + (math.random() - 0.5) * TILE_SIZE_X * 0.35;
    local v444 = TileMath.PlaneZ() + 0.55;
    Part.Position = Vector3.new(v443, p439 * TILE_SIZE_X, v444);
    local v445;

    if p441 >= 101 and p441 <= 115 then
        v445 = not p442;
    else
        v445 = false;
    end;

    local v446;

    if v445 then
        v446 = u39.ElementalReactions.ReactionFromId(p441 - 100);
    else
        v446 = nil;
    end;

    local v447;

    if p441 == 6 then
        v447 = not p442;
    else
        v447 = false;
    end;

    local v448;

    if p441 == 5 then
        v448 = not p442;
    else
        v448 = false;
    end;

    local v449;

    if p441 == 4 then
        v449 = not p442;
    else
        v449 = false;
    end;

    local v450;

    if p441 == 3 then
        v450 = not p442;
    else
        v450 = false;
    end;

    local v451;

    if p441 == 2 then
        v451 = not p442;
    else
        v451 = false;
    end;

    local v452;

    if p441 == 1 then
        v452 = not p442;
    else
        v452 = false;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    local v453;

    if v450 or v446 ~= nil then
        v453 = UDim2.fromOffset(290, 50);
    elseif v451 then
        v453 = UDim2.fromOffset(230, 44);
    elseif v449 or (v447 or v448) then
        v453 = UDim2.fromOffset(220, 44);
    else
        v453 = UDim2.fromOffset(150, 42);
    end;

    BillboardGui.Size = v453;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Parent = Part;
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.Size = UDim2.fromScale(1, 1);
    TextLabel13.FontFace = FONT_BODY2;
    TextLabel13.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel13.TextStrokeTransparency = (v450 or v446 ~= nil) and 0.72 or 0.82;

    if p440 == -1 then
        TextLabel13.TextSize = 18;
        TextLabel13.TextColor3 = Color3.fromRGB(165, 215, 255);
        TextLabel13.Text = "BLOCKED";
    elseif v446 == nil then
        if v447 then
            TextLabel13.TextSize = 18;
            TextLabel13.TextColor3 = Color3.fromRGB(224, 138, 255);
            TextLabel13.Text = "WARD " .. comma(p440);
        elseif v448 then
            TextLabel13.TextSize = 17;
            TextLabel13.TextColor3 = Color3.fromRGB(148, 194, 224);
            TextLabel13.Text = "RESIST " .. comma(p440);
        elseif v450 then
            TextLabel13.TextSize = 26;
            TextLabel13.TextColor3 = Color3.fromRGB(255, 224, 96);
            TextLabel13.TextStrokeColor3 = Color3.fromRGB(64, 18, 124);
            TextLabel13.Text = "SUPER BREAK! " .. comma(p440);
        elseif v451 then
            TextLabel13.TextSize = 23;
            TextLabel13.TextColor3 = Color3.fromRGB(255, 240, 165);
            TextLabel13.TextStrokeColor3 = Color3.fromRGB(48, 28, 92);
            TextLabel13.Text = "BREAK! " .. comma(p440);
        elseif v449 then
            TextLabel13.TextSize = 22;
            TextLabel13.TextColor3 = Color3.fromRGB(196, 255, 118);
            TextLabel13.TextStrokeColor3 = Color3.fromRGB(58, 18, 92);
            TextLabel13.Text = "SPORE! " .. comma(p440);
        else
            TextLabel13.TextSize = v452 and 28 or 20;
            local v454;

            if p442 then
                v454 = Color3_fromRGB_ret8;
            elseif v452 then
                v454 = Color3_fromRGB_ret6;
            else
                v454 = Color3_new_ret;
            end;

            TextLabel13.TextColor3 = v454;
            TextLabel13.Text = (p442 and "-" or "") .. tostring(p440) .. (v452 and "!" or "");
        end;
    else
        TextLabel13.TextSize = 24;
        TextLabel13.TextColor3 = v446.color;
        TextLabel13.TextStrokeColor3 = Color3.fromRGB(10, 14, 24);
        TextLabel13.Text = v446.label .. " " .. comma(p440);
    end;

    TextLabel13.Parent = BillboardGui;
    Part.Parent = u22;
    local v455 = (v450 or v446 ~= nil) and 0.98 or ((v451 or v449) and 0.88 or 0.75);
    local v456;

    if v450 or v446 ~= nil then
        v456 = TILE_SIZE_X * 1.25;
    else
        v456 = TILE_SIZE_X * 0.95;
    end;

    local v457 = TweenService:Create(Part, TweenInfo.new(v455, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = Part.Position + Vector3.new(0, v456, 0)
    });
    local v458 = TweenService:Create(TextLabel13, TweenInfo.new(v455, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    });
    v457:Play();
    v458:Play();
    u23 = u23 + 1;
    task.delay(v455 + 0.05, function() -- Line: 2254
        -- upvalues: u23 (ref), Part (copy)
        u23 = u23 - 1;
        Part:Destroy();
    end);
end;

local function makeWorldTag(p459: userdata, p460: number, p461: number, p462: number, p463: number, p464: string, p465: string?, p466, p467: string?, p468, p469) -- Line: 2263
    -- upvalues: TILE_SIZE_X (copy), TileMath (copy), Color3_fromRGB_ret2 (copy), GameConsole (copy), Color3_fromRGB_ret4 (copy), DungeonPanel (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), FONT_BODY (copy)
    local math_max_ret = math.max(p463, p465 and 62 or 48);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local v470 = TileMath.PlaneZ() + 0.09;
    Part.Position = Vector3.new(p460 * TILE_SIZE_X, p461 * TILE_SIZE_X, v470);
    Part.Parent = p459;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(p462, math_max_ret);
    BillboardGui.AlwaysOnTop = false;
    BillboardGui.MaxDistance = 120;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Parent = Part;
    local v471 = GameConsole.Box("ImageLabel", BillboardGui, "TagBox", p468 or Color3_fromRGB_ret2, 0.08);
    v471.ZIndex = 1;
    local ChatFill4 = v471:FindFirstChild("ChatFill");
    ChatFill4.Name = "Fill";
    ChatFill4.ZIndex = 1;
    v471.Size = UDim2.fromScale(1, 1);
    local v472;

    if p467 then
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "IconWell";
        Frame15.BackgroundTransparency = 1;
        Frame15.BorderSizePixel = 0;
        Frame15.ZIndex = 2;
        Frame15.Parent = ChatFill4;
        Frame15.BackgroundTransparency = 0;
        Frame15.BackgroundColor3 = Color3_fromRGB_ret4;
        local UICorner4 = Instance.new("UICorner");
        UICorner4.CornerRadius = UDim.new(0, 5);
        UICorner4.Parent = Frame15;
        Frame15.AnchorPoint = Vector2.new(0, 0.5);
        Frame15.Position = UDim2.new(0, 8, 0.5, 0);
        Frame15.Size = UDim2.fromOffset(32, 32);
        local v473 = DungeonPanel.DrawUiIcon(Frame15, p467, 26, 4, p469);
        v473.AnchorPoint = Vector2.new(0.5, 0.5);
        v473.Position = UDim2.fromScale(0.5, 0.5);
        v472 = 50;
    else
        v472 = 10;
    end;

    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "T";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT;
    TextLabel13.Text = p464;
    TextLabel13.TextSize = 14;
    TextLabel13.TextColor3 = Color3_new_ret;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel13.ZIndex = 3;
    TextLabel13.Parent = ChatFill4;
    InventoryChrome.Shadow(TextLabel13);
    local v474;

    if p467 then
        v474 = Enum.TextXAlignment.Left;
    else
        v474 = Enum.TextXAlignment.Center;
    end;

    TextLabel13.TextXAlignment = v474;
    TextLabel13.TextTruncate = Enum.TextTruncate.AtEnd;

    if not p465 then
        TextLabel13.Position = UDim2.new(0, v472, 0, 0);
        TextLabel13.Size = UDim2.new(1, -(v472 + 10), 1, 0);

        return BillboardGui;
    end;

    TextLabel13.Position = UDim2.new(0, v472, 0.5, -16);
    TextLabel13.Size = UDim2.new(1, -(v472 + 10), 0, 18);
    local TextLabel14 = Instance.new("TextLabel");
    TextLabel14.Name = "S";
    TextLabel14.BackgroundTransparency = 1;
    TextLabel14.FontFace = FONT_BODY;
    TextLabel14.Text = p465;
    TextLabel14.TextSize = 11;
    TextLabel14.TextColor3 = p466;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel14.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel14.ZIndex = 3;
    TextLabel14.Parent = ChatFill4;
    TextLabel14.TextStrokeTransparency = 1;
    local v475;

    if p467 then
        v475 = Enum.TextXAlignment.Left;
    else
        v475 = Enum.TextXAlignment.Center;
    end;

    TextLabel14.TextXAlignment = v475;
    TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel14.Position = UDim2.new(0, v472, 0.5, 3);
    TextLabel14.Size = UDim2.new(1, -(v472 + 10), 0, 15);

    return BillboardGui;
end;

function u39.decodeRgb(p476) -- Line: 2316
    if typeof(p476) ~= "number" or (p476 < 0 or (p476 >= 16777215 or p476 % 1 ~= 0)) then
        return nil;
    end;

    local Color3_fromRGB = Color3.fromRGB;
    local bit32_rshift_ret = bit32.rshift(p476, 16);
    local bit32_rshift_ret2 = bit32.rshift(p476, 8);

    return Color3_fromRGB(bit32_rshift_ret, bit32.band(bit32_rshift_ret2, 255), (bit32.band(p476, 255)));
end;

function u39.applyStatuePose(p477: any, p478: number, p479: boolean?) -- Line: 2321
    local v480;

    if p477.wingDef then
        v480 = math.floor(p478 * (p477.wingDef.fps or 8)) % (p477.wingDef.frames or 4);
    else
        v480 = nil;
    end;

    local v481 = (p478 + p477.place * 1.37) % 4.6 < 0.14;

    if not (p479 or (v480 ~= p477.lastWing or v481 ~= p477.lastBlink)) then
        return;
    end;

    p477.lastWing = v480;
    p477.lastBlink = v481;
    pcall(p477.rig.ApplyPose, p477.rig, {
        state = "Idle",
        stride = 1,
        reach = 0,
        placing = false,
        fallProgress = 0,
        facing = p477.facing,
        blinking = v481,
        wingFrame = v480,
        target = Vector2.zero,
        jitter = Vector2.zero,
        hairColor = p477.hairColor,
        eyeColor = p477.eyeColor
    });

    if p479 then
        pcall(p477.rig.FlushShadow, p477.rig);
    end;
end;

function u39.pedestalLayout(p482) -- Line: 2348
    -- upvalues: TILE_SIZE_X (copy)
    local v483 = p482.place == 1 and 2.35 or 2.05;

    return v483 * TILE_SIZE_X, (p482.y - 0.5 + v483 * 0.46875) * TILE_SIZE_X, (p482.y + v483 * 0.28125) * TILE_SIZE_X;
end;

function u39.clearLobbyVisuals() -- Line: 2355
    -- upvalues: u39 (copy)
    for _, v in ipairs(u39.lobbySprites) do
        u39.WorldLandmark.Release(v);
    end;

    table.clear(u39.lobbySprites);

    if u39.lobbyTagFolder then
        u39.lobbyTagFolder:Destroy();
        u39.lobbyTagFolder = nil;
    end;

    u39.lobbyTagShrineActive = nil;
end;

function u39.syncLobbyTags(p484: boolean) -- Line: 2365
    -- upvalues: u39 (copy), DungeonConfig (copy), makeWorldTag (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy)
    if u39.lobbyTagFolder and (u39.lobbyTagFolder.Parent and u39.lobbyTagShrineActive == p484) then
        return;
    end;

    if u39.lobbyTagFolder then
        u39.lobbyTagFolder:Destroy();
        u39.lobbyTagFolder = nil;
    end;

    u39.lobbyTagShrineActive = p484;
    local Folder = Instance.new("Folder");
    Folder.Name = "DungeonLobbyVisuals";
    Folder.Parent = workspace;
    u39.lobbyTagFolder = Folder;
    local SHOPKEEPER = DungeonConfig.SHOPKEEPER;
    makeWorldTag(Folder, SHOPKEEPER.x, SHOPKEEPER.y + 2.85, 206, 62, "THE LICH", "Soul Wares · Click or Tap", Color3_fromRGB_ret5, "souls", Color3.fromRGB(36, 26, 68));
    local LOBBY_SHRINE = DungeonConfig.LOBBY_SHRINE;
    local x = LOBBY_SHRINE.x;
    local v485 = LOBBY_SHRINE.y + 2.85;
    local v486;

    if p484 then
        v486 = Color3.fromRGB(255, 112, 134);
    else
        v486 = Color3_fromRGB_ret;
    end;

    local v487;

    if p484 then
        v487 = Color3.fromRGB(72, 22, 34);
    else
        v487 = Color3_fromRGB_ret4;
    end;

    local v488;

    if p484 then
        v488 = Color3.fromRGB(255, 112, 134);
    else
        v488 = Color3.fromRGB(150, 158, 176);
    end;

    makeWorldTag(Folder, x, v485, 224, 62, "CURSED BLOOD SHRINE", p484 and "Active Pact · Click to Offer" or "Dormant Altar", v486, "boss", v487, v488);
end;

function u39.drawLobbySprites(p489: number, u490: number) -- Line: 2398
    -- upvalues: u11 (ref), u39 (copy), TILE_SIZE_X (copy), DungeonConfig (copy), u5 (copy), Vector2_new_ret3 (copy), Color3_fromRGB_ret5 (copy), Color3_new_ret (copy)
    if u11 == nil or u11.phase ~= "lobby" then
        if u39.lobbyTagFolder ~= nil or #u39.lobbySprites > 0 then
            u39.clearLobbyVisuals();
        end;

        return;
    end;

    local v491 = u11.shrineAvailable == true;
    u39.syncLobbyTags(v491);
    local WorldLandmark = u39.WorldLandmark;
    local u492 = 0;

    local function nextLobbySpr(p493: number) -- Line: 2410
        -- upvalues: u492 (ref), u39 (ref), WorldLandmark (copy), u490 (copy)
        u492 = u492 + 1;
        local v494 = u39.lobbySprites[u492];

        if not v494 then
            v494 = WorldLandmark.Acquire(u39.landmarkLayer, u490 + p493);
            u39.lobbySprites[u492] = v494;
        end;

        return v494;
    end;

    local v495 = 2.3 * TILE_SIZE_X;
    local v496 = math.floor(p489 * 5.5) % 6;
    local v497 = math.floor(p489 * 6) % 2;
    local v498 = math.sin(p489 * 2.8) * 0.06 + 1;
    local SHOPKEEPER = DungeonConfig.SHOPKEEPER;
    local v499 = (SHOPKEEPER.y - 0.5 + 1.078125) * TILE_SIZE_X;
    u492 = u492 + 1;
    local v500 = u39.lobbySprites[u492];

    if not v500 then
        v500 = WorldLandmark.Acquire(u39.landmarkLayer, u490 + 0.06);
        u39.lobbySprites[u492] = v500;
    end;

    if v500 then
        WorldLandmark.Look(v500, u5, Vector2.new(v497 * 32 + 128, 128), Vector2_new_ret3);
        WorldLandmark.Tint(v500, Color3_fromRGB_ret5);
        WorldLandmark.Place(v500, SHOPKEEPER.x * TILE_SIZE_X, (SHOPKEEPER.y - 0.44) * TILE_SIZE_X, TILE_SIZE_X * 2.35 * v498, TILE_SIZE_X * 1.05 * v498, u490 + 0.06);
        WorldLandmark.Style(v500, 0, 0.25);
    end;

    u492 = u492 + 1;
    local v501 = u39.lobbySprites[u492];

    if not v501 then
        v501 = WorldLandmark.Acquire(u39.landmarkLayer, u490 + 0.06999999999999999);
        u39.lobbySprites[u492] = v501;
    end;

    if v501 then
        WorldLandmark.Look(v501, u39.LANDMARKS_SHEET, Vector2.new(v496 * 64, 0), u39.LANDMARK_CELL);
        WorldLandmark.Tint(v501, Color3_new_ret);
        WorldLandmark.Place(v501, SHOPKEEPER.x * TILE_SIZE_X, v499, v495, v495, u490 + 0.06 + 0.01);
        WorldLandmark.Style(v501, 0, 0);
    end;

    local LOBBY_SHRINE = DungeonConfig.LOBBY_SHRINE;
    local v502 = (LOBBY_SHRINE.y - 0.5 + 1.078125) * TILE_SIZE_X;
    u492 = u492 + 1;
    local v503 = u39.lobbySprites[u492];

    if not v503 then
        v503 = WorldLandmark.Acquire(u39.landmarkLayer, u490 + 0.06);
        u39.lobbySprites[u492] = v503;
    end;

    if v503 then
        WorldLandmark.Look(v503, u5, Vector2.new(v497 * 32 + 128, 128), Vector2_new_ret3);
        local Tint = WorldLandmark.Tint;
        local v504;

        if v491 then
            v504 = Color3.fromRGB(240, 56, 86);
        else
            v504 = Color3.fromRGB(92, 92, 118);
        end;

        Tint(v503, v504);
        WorldLandmark.Place(v503, LOBBY_SHRINE.x * TILE_SIZE_X, (LOBBY_SHRINE.y - 0.44) * TILE_SIZE_X, TILE_SIZE_X * 2.35 * v498, TILE_SIZE_X * 1.05 * v498, u490 + 0.06);
        WorldLandmark.Style(v503, 0, v491 and 0.14 or 0.62);
    end;

    u492 = u492 + 1;
    local v505 = u39.lobbySprites[u492];

    if not v505 then
        v505 = WorldLandmark.Acquire(u39.landmarkLayer, u490 + 0.06999999999999999);
        u39.lobbySprites[u492] = v505;
    end;

    if v505 then
        if not v491 then
            v496 = math.floor(p489 * 2) % 6;
        end;

        WorldLandmark.Look(v505, u39.LANDMARKS_SHEET, Vector2.new(v496 * 64, 64), u39.LANDMARK_CELL);
        local Tint = WorldLandmark.Tint;
        local v506;

        if v491 then
            v506 = Color3_new_ret;
        else
            v506 = Color3.fromRGB(130, 128, 154);
        end;

        Tint(v505, v506);
        WorldLandmark.Place(v505, LOBBY_SHRINE.x * TILE_SIZE_X, v502, v495, v495, u490 + 0.06 + 0.01);
        WorldLandmark.Style(v505, 0, 0);
    end;

    for i = #u39.lobbySprites, u492 + 1, -1 do
        WorldLandmark.Release(u39.lobbySprites[i]);
        table.remove(u39.lobbySprites, i);
        local _ = i;
    end;
end;

local function rebuildHubVisuals() -- Line: 2469
    -- upvalues: clearHubVisuals (copy), u10 (ref), DungeonConfig (copy), u21 (ref), makeWorldTag (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), TILE_SIZE_X (copy), TileMath (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), DungeonPanel (copy), u12 (ref), DungeonHudView (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), u39 (copy), Color3_fromRGB_ret4 (copy), FONT_BODY2 (copy), Color3_new_ret (copy), comma (copy), PetSprites (copy)
    clearHubVisuals();

    if u10 ~= DungeonConfig.START_PORTAL.world and u10 ~= DungeonConfig.HUB_WORLD then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "DungeonHubVisuals";
    Folder.Parent = workspace;
    u21 = Folder;

    if u10 == DungeonConfig.START_PORTAL.world then
        local START_PORTAL = DungeonConfig.START_PORTAL;
        makeWorldTag(Folder, START_PORTAL.x + 0.5, START_PORTAL.y + 2.8, 180, 60, "DELVE", "Dungeon Hub", Color3.fromRGB(218, 194, 255), "gate", Color3.fromRGB(36, 42, 92));

        return;
    end;

    local DELVE = DungeonConfig.DELVE;
    makeWorldTag(Folder, DELVE.dummy.x, DELVE.dummy.y + 2.4, 212, 62, "Training Dummy", "Practice Attack & Dash", Color3_fromRGB_ret6, "dummy", Color3_fromRGB_ret2);
    makeWorldTag(Folder, DELVE.partyBench.x, DELVE.partyBench.y + 2.2, 200, 62, "Party Bench", "Group Up · 1-4 Delvers", Color3_fromRGB_ret7, "party", Color3_fromRGB_ret2);
    makeWorldTag(Folder, DELVE.gate.x, DELVE.gate.y + 3.9, 204, 64, "THE GATE", "Enter Dungeon", Color3.fromRGB(220, 198, 255), "gate", Color3.fromRGB(36, 42, 92));
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    local v507 = DELVE.rankBoard.x * TILE_SIZE_X;
    local v508 = (DELVE.rankBoard.y + 2.8) * TILE_SIZE_X;
    local v509 = TileMath.PlaneZ() + 0.09;
    Part.Position = Vector3.new(v507, v508, v509);
    Part.Parent = Folder;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(292, 344);
    BillboardGui.MaxDistance = 115;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Parent = Part;
    local v510 = GameConsole.Box("ImageLabel", BillboardGui, "Board", Color3_fromRGB_ret2, 0.05);
    v510.ZIndex = 1;
    local ChatFill4 = v510:FindFirstChild("ChatFill");
    ChatFill4.Name = "Fill";
    ChatFill4.ZIndex = 1;
    v510.Size = UDim2.fromScale(1, 1);
    local Frame15 = Instance.new("Frame");
    Frame15.Name = "HeaderWell";
    Frame15.BackgroundTransparency = 1;
    Frame15.BorderSizePixel = 0;
    Frame15.ZIndex = 2;
    Frame15.Parent = ChatFill4;
    Frame15.BackgroundTransparency = 0;
    Frame15.BackgroundColor3 = Color3_fromRGB_ret3;
    local UICorner4 = Instance.new("UICorner");
    UICorner4.CornerRadius = UDim.new(0, 6);
    UICorner4.Parent = Frame15;
    Frame15.Position = UDim2.fromOffset(8, 8);
    Frame15.Size = UDim2.new(1, -16, 0, 38);
    DungeonPanel.DrawUiIcon(Frame15, "trophy", 24, 4).Position = UDim2.fromOffset(8, 7);
    local v511 = DungeonPanel.DrawUiIcon(Frame15, "trophy", 24, 4);
    v511.AnchorPoint = Vector2.new(1, 0);
    v511.Position = UDim2.new(1, -8, 0, 7);
    local v512 = DungeonConfig.SeasonAt();
    local v513;

    if u12 and (typeof(u12.seasonLabel) == "string" and u12.seasonLabel ~= "") then
        v513 = u12.seasonLabel;
    else
        v513 = v512.label;
    end;

    local v514;

    if u12 and (typeof(u12.seasonEndsAt) == "number" and u12.seasonEndsAt > 0) then
        v514 = u12.seasonEndsAt;
    else
        v514 = v512.endsAt;
    end;

    local v515 = DungeonHudView.FormatSeasonCountdown(v514);
    local v516 = string.upper(v513) .. " LEADERBOARD";
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "Head";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT;
    TextLabel13.Text = v516;
    TextLabel13.TextSize = 13;
    TextLabel13.TextColor3 = Color3_fromRGB_ret6;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel13.ZIndex = 4;
    TextLabel13.Parent = Frame15;
    InventoryChrome.Shadow(TextLabel13);
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel13.Position = UDim2.fromOffset(34, 4);
    TextLabel13.Size = UDim2.new(1, -68, 0, 17);
    local TextLabel14 = Instance.new("TextLabel");
    TextLabel14.Name = "Sub";
    TextLabel14.BackgroundTransparency = 1;
    TextLabel14.FontFace = FONT_BODY;
    TextLabel14.Text = v515 == "" and "TOP 10 DELVERS" or v515;
    TextLabel14.TextSize = 10;
    TextLabel14.TextColor3 = Color3_fromRGB_ret;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel14.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel14.ZIndex = 4;
    TextLabel14.Parent = Frame15;
    TextLabel14.TextStrokeTransparency = 1;
    TextLabel14.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel14.Position = UDim2.fromOffset(34, 21);
    TextLabel14.Size = UDim2.new(1, -68, 0, 13);
    u39.hubCountdownLbl = TextLabel14;
    u39.hubSeasonEndsAt = v514;
    u39.nextHubTick = os.clock() + 1;
    local Frame16 = Instance.new("Frame");
    Frame16.Name = "Cols";
    Frame16.BackgroundTransparency = 1;
    Frame16.BorderSizePixel = 0;
    Frame16.ZIndex = 2;
    Frame16.Parent = ChatFill4;
    Frame16.BackgroundTransparency = 0;
    Frame16.BackgroundColor3 = Color3_fromRGB_ret4;
    local UICorner5 = Instance.new("UICorner");
    UICorner5.CornerRadius = UDim.new(0, 4);
    UICorner5.Parent = Frame16;
    Frame16.Position = UDim2.fromOffset(8, 50);
    Frame16.Size = UDim2.new(1, -16, 0, 18);
    local TextLabel15 = Instance.new("TextLabel");
    TextLabel15.Name = "C1";
    TextLabel15.BackgroundTransparency = 1;
    TextLabel15.FontFace = FONT;
    TextLabel15.Text = "#";
    TextLabel15.TextSize = 10;
    TextLabel15.TextColor3 = Color3_fromRGB_ret;
    TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel15.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel15.ZIndex = 3;
    TextLabel15.Parent = Frame16;
    InventoryChrome.Shadow(TextLabel15);
    TextLabel15.Position = UDim2.fromOffset(8, 0);
    TextLabel15.Size = UDim2.fromOffset(24, 18);
    local TextLabel16 = Instance.new("TextLabel");
    TextLabel16.Name = "C2";
    TextLabel16.BackgroundTransparency = 1;
    TextLabel16.FontFace = FONT;
    TextLabel16.Text = "DELVER";
    TextLabel16.TextSize = 10;
    TextLabel16.TextColor3 = Color3_fromRGB_ret;
    TextLabel16.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel16.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel16.ZIndex = 3;
    TextLabel16.Parent = Frame16;
    InventoryChrome.Shadow(TextLabel16);
    TextLabel16.Position = UDim2.fromOffset(54, 0);
    TextLabel16.Size = UDim2.fromOffset(130, 18);
    local TextLabel17 = Instance.new("TextLabel");
    TextLabel17.Name = "C3";
    TextLabel17.BackgroundTransparency = 1;
    TextLabel17.FontFace = FONT;
    TextLabel17.Text = "RP";
    TextLabel17.TextSize = 10;
    TextLabel17.TextColor3 = Color3_fromRGB_ret;
    TextLabel17.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel17.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel17.ZIndex = 3;
    TextLabel17.Parent = Frame16;
    InventoryChrome.Shadow(TextLabel17);
    TextLabel17.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel17.Position = UDim2.new(1, -64, 0, 0);
    TextLabel17.Size = UDim2.fromOffset(56, 18);
    local v517 = { Color3.fromRGB(72, 64, 28), Color3.fromRGB(46, 68, 86), Color3.fromRGB(70, 50, 38) };
    local v518 = { Color3_fromRGB_ret6, Color3.fromRGB(216, 232, 246), Color3.fromRGB(236, 168, 114) };
    local v519 = u12 and u12.top10 or {};

    for i = 1, 10 do
        local v520 = v519[i];
        local v521 = v517[i];

        if not v521 then
            if i % 2 == 1 then
                v521 = Color3_fromRGB_ret3;
            else
                v521 = Color3_fromRGB_ret4;
            end;
        end;

        local Frame17 = Instance.new("Frame");
        Frame17.Name = "Row_" .. i;
        Frame17.BackgroundTransparency = 1;
        Frame17.BorderSizePixel = 0;
        Frame17.ZIndex = 2;
        Frame17.Parent = ChatFill4;
        Frame17.BackgroundTransparency = 0;
        Frame17.BackgroundColor3 = v521;
        local UICorner6 = Instance.new("UICorner");
        UICorner6.CornerRadius = UDim.new(0, 4);
        UICorner6.Parent = Frame17;
        Frame17.Position = UDim2.fromOffset(8, (i - 1) * 23 + 71);
        Frame17.Size = UDim2.new(1, -16, 0, 21);

        if not v520 then
            Frame17.BackgroundTransparency = 0.35;
        end;

        local v522 = v518[i] or Color3_fromRGB_ret;
        local v523 = "#" .. tostring(i);
        local TextLabel18 = Instance.new("TextLabel");
        TextLabel18.Name = "Pos";
        TextLabel18.BackgroundTransparency = 1;
        TextLabel18.FontFace = FONT_BODY2;
        TextLabel18.Text = v523;
        TextLabel18.TextSize = 11;
        TextLabel18.TextColor3 = v522;
        TextLabel18.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel18.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel18.ZIndex = 4;
        TextLabel18.Parent = Frame17;
        InventoryChrome.Shadow(TextLabel18);
        TextLabel18.Position = UDim2.fromOffset(6, 0);
        TextLabel18.Size = UDim2.fromOffset(24, 21);
        local v524;

        if v520 then
            local v525 = tonumber(v520.rp) or 0;
            local v526 = DungeonConfig.RankOf(v525, i);
            DungeonPanel.DrawEmblem(Frame17, v526.def.emblem, v526.def.color, 17, 4).Position = UDim2.fromOffset(30, 2);
            local v527 = tostring(v520.name);
            local v528;

            if i <= 3 then
                v528 = Color3_new_ret;
            else
                v528 = Color3.fromRGB(228, 244, 252);
            end;

            local TextLabel19 = Instance.new("TextLabel");
            TextLabel19.Name = "Nm";
            TextLabel19.BackgroundTransparency = 1;
            TextLabel19.FontFace = FONT;
            TextLabel19.Text = v527;
            TextLabel19.TextSize = 11;
            TextLabel19.TextColor3 = v528;
            TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel19.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel19.ZIndex = 4;
            TextLabel19.Parent = Frame17;
            InventoryChrome.Shadow(TextLabel19);
            TextLabel19.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel19.Position = UDim2.fromOffset(52, 0);
            TextLabel19.Size = UDim2.new(1, -118, 1, 0);
            local v529 = comma(v525);

            if i > 3 then
                v522 = v526.def.color;
            end;

            local TextLabel20 = Instance.new("TextLabel");
            TextLabel20.Name = "Rp";
            TextLabel20.BackgroundTransparency = 1;
            TextLabel20.FontFace = FONT_BODY2;
            TextLabel20.Text = v529;
            TextLabel20.TextSize = 11;
            TextLabel20.TextColor3 = v522;
            TextLabel20.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel20.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel20.ZIndex = 4;
            TextLabel20.Parent = Frame17;
            InventoryChrome.Shadow(TextLabel20);
            TextLabel20.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel20.Position = UDim2.new(1, -64, 0, 0);
            TextLabel20.Size = UDim2.fromOffset(58, 21);
            v524 = i;
        else
            local Color3_fromRGB_ret13 = Color3.fromRGB(110, 152, 172);
            local TextLabel19 = Instance.new("TextLabel");
            TextLabel19.Name = "Open";
            TextLabel19.BackgroundTransparency = 1;
            TextLabel19.FontFace = FONT_BODY;
            TextLabel19.Text = "- Open Rank Slot -";
            TextLabel19.TextSize = 10;
            TextLabel19.TextColor3 = Color3_fromRGB_ret13;
            TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel19.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel19.ZIndex = 3;
            TextLabel19.Parent = Frame17;
            TextLabel19.TextStrokeTransparency = 1;
            TextLabel19.Position = UDim2.fromOffset(52, 0);
            TextLabel19.Size = UDim2.new(1, -60, 1, 0);
            v524 = i;
        end;
    end;

    local v530 = u12 and u12.selfRow;
    local v531 = v530 and (tonumber(v530.rp) or 0) or 0;
    local v532;

    if v530 and typeof(v530.pos) == "number" then
        v532 = v530.pos;
    else
        v532 = nil;
    end;

    local v533 = DungeonConfig.RankOf(v531, v532);
    local Frame17 = Instance.new("Frame");
    Frame17.Name = "Foot";
    Frame17.BackgroundTransparency = 1;
    Frame17.BorderSizePixel = 0;
    Frame17.ZIndex = 3;
    Frame17.Parent = ChatFill4;
    Frame17.BackgroundTransparency = 0;
    Frame17.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame17.Position = UDim2.new(0, 8, 1, -36);
    Frame17.Size = UDim2.new(1, -16, 0, 28);
    local color = v533.def.color;
    local Frame18 = Instance.new("Frame");
    Frame18.Name = "RankBar";
    Frame18.BackgroundTransparency = 1;
    Frame18.BorderSizePixel = 0;
    Frame18.ZIndex = 4;
    Frame18.Parent = Frame17;
    Frame18.BackgroundTransparency = 0;
    Frame18.BackgroundColor3 = color;
    Frame18.Position = UDim2.fromOffset(0, 0);
    Frame18.Size = UDim2.new(0, 3, 1, 0);
    DungeonPanel.DrawEmblem(Frame17, v533.def.emblem, v533.def.color, 20, 4).Position = UDim2.fromOffset(7, 4);
    local v534 = not (v530 and (typeof(v530.prevRank) == "string" and v530.prevRank ~= "")) and "" or " · Last: " .. v530.prevRank;
    local v535 = not v530 and "Walk up to open Ranks" or "You · " .. tostring(v530.rankName or v533.def.name) .. v534;
    local TextLabel18 = Instance.new("TextLabel");
    TextLabel18.Name = "F";
    TextLabel18.BackgroundTransparency = 1;
    TextLabel18.FontFace = FONT;
    TextLabel18.Text = v535;
    TextLabel18.TextSize = 11;
    TextLabel18.TextColor3 = Color3_new_ret;
    TextLabel18.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel18.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel18.ZIndex = 4;
    TextLabel18.Parent = Frame17;
    InventoryChrome.Shadow(TextLabel18);
    TextLabel18.Position = UDim2.fromOffset(31, 0);
    TextLabel18.Size = UDim2.new(1, -101, 1, 0);
    TextLabel18.TextTruncate = Enum.TextTruncate.AtEnd;
    local v536 = not v530 and "" or comma(v531) .. " RP";
    local TextLabel19 = Instance.new("TextLabel");
    TextLabel19.Name = "RP";
    TextLabel19.BackgroundTransparency = 1;
    TextLabel19.FontFace = FONT_BODY2;
    TextLabel19.Text = v536;
    TextLabel19.TextSize = 12;
    TextLabel19.TextColor3 = Color3_fromRGB_ret6;
    TextLabel19.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel19.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel19.ZIndex = 4;
    TextLabel19.Parent = Frame17;
    InventoryChrome.Shadow(TextLabel19);
    TextLabel19.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel19.Position = UDim2.new(1, -72, 0, 0);
    TextLabel19.Size = UDim2.fromOffset(66, 28);
    local v537 = {};

    for _, v in ipairs(u12 and u12.champions or {}) do
        v537[v.place] = v;
    end;

    local v538 = TileMath.PlaneZ();

    for _, v in ipairs(DELVE.champions) do
        local v539 = v537[v.place];
        local v540 = v.place == 1;
        local v541;

        if v540 then
            v541 = u39.PEDESTAL_GOLD;
        elseif v.place == 2 then
            v541 = u39.PEDESTAL_SILVER;
        else
            v541 = u39.PEDESTAL_BRONZE;
        end;

        local v542;

        if v540 then
            v542 = Color3.fromRGB(64, 54, 24);
        elseif v.place == 2 then
            v542 = Color3.fromRGB(38, 60, 82);
        else
            v542 = Color3.fromRGB(58, 42, 34);
        end;

        local v543;

        if v540 then
            v543 = nil;
        elseif v.place == 2 then
            v543 = Color3.fromRGB(210, 230, 250);
        else
            v543 = Color3.fromRGB(235, 160, 105);
        end;

        local _, _, v544 = u39.pedestalLayout(v);
        local v545;

        if v539 then
            v545 = "#" .. v.place .. " " .. tostring(v539.name);
        else
            v545 = "Champion #" .. v.place;
        end;

        local v546;

        if v539 and v539.live then
            v546 = string.format("S%s · %s · %s RP", string.gsub(tostring(v539.season or DungeonConfig.SEASON), "r(%d+)$", " R%1"), tostring(v539.rankName), comma(tonumber(v539.rp) or 0));
        elseif v539 then
            v546 = string.format("S%s Champ · %s", string.gsub(tostring(v539.season or "2.2"), "r(%d+)$", " R%1"), (tostring(v539.rankName)));
        elseif v540 then
            v546 = "Claim #1 in Season " .. DungeonConfig.SEASON;
        else
            v546 = "Season " .. DungeonConfig.SEASON .. " Top 3";
        end;

        makeWorldTag(Folder, v.x, v.y + (v540 and 3.55 or 3.05), v540 and 224 or 196, v540 and 64 or 60, v545, v546, v541, v540 and "crown" or "trophy", v542, v543);

        if v539 then
            local Part2 = Instance.new("Part");
            Part2.Name = "ChampionStatue_" .. v.place;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Transparency = 1;
            Part2.Size = Vector3.new(0.2, 0.2, 0.2);
            Part2.Position = Vector3.new(v.x * TILE_SIZE_X, v544, v538);
            Part2.Parent = Folder;
            local v547 = u39.TopianRig.new(Part2);
            local v548 = v540 and 1.18 or 1.05;
            v547:SetScale(v548);
            v547.gui.StudsOffsetWorldSpace = Vector3.new(0, v547.scaleLift, 0.09);
            v547.shadowGui.Enabled = true;
            local v549 = typeof(v539.outfit) ~= "table" and {} or v539.outfit;
            v547:SetSkinColor(tonumber(v549.skin) or 0);
            v547:EquipShirt(tonumber(v549.shirt) or 0);
            v547:EquipPants(tonumber(v549.pants) or 0);
            v547:EquipHat(tonumber(v549.hat) or 0);
            local v550 = tonumber(v549.back) or 0;
            v547:EquipBack(v550);
            v547:EquipFeet(tonumber(v549.feet) or 0);
            v547:EquipHair(tonumber(v549.hair) or 0);
            v547:EquipFaceItem(tonumber(v549.face) or 0);
            v547:EquipChest(tonumber(v549.chest) or 0);
            v547:EquipAnces(tonumber(v549.ances) or 0);
            local v551 = tonumber(v549.hand) or 0;

            if v551 > 0 and (not PetSprites[v551] or PetSprites[v551].big == nil) then
                v547:EquipHand(v551);
            end;

            local v552 = {
                lastWing = nil,
                lastBlink = nil,
                nextAt = 0,
                place = v.place,
                x = v.x,
                y = v.y,
                statueY = v544,
                facing = v.place == 2 and 1 or -1,
                scale = v548,
                rig = v547,
                part = Part2,
                wingDef = u39.TopianRig.WingFor(v550),
                hairColor = u39.decodeRgb(v549.hairRgb),
                eyeColor = u39.decodeRgb(v549.eyeRgb)
            };
            table.insert(u39.champStatues, v552);
            u39.applyStatuePose(v552, os.clock(), true);
        end;
    end;
end;

local function drawHubSprites(p553: number, u554: number) -- Line: 2707
    -- upvalues: u10 (ref), DungeonConfig (copy), u39 (copy), u19 (copy), TILE_SIZE_X (copy), u3 (copy), Color3_new_ret (copy), LocalPlayer (copy), u5 (copy), Vector2_new_ret3 (copy), u27 (ref), u28 (ref), Color3_fromRGB_ret10 (copy), u1 (copy)
    if u10 ~= DungeonConfig.START_PORTAL.world and u10 ~= DungeonConfig.HUB_WORLD then
        return;
    end;

    local WorldLandmark = u39.WorldLandmark;
    local u555 = 0;

    local function nextSpr(p556: number) -- Line: 2711
        -- upvalues: u555 (ref), u19 (ref), WorldLandmark (copy), u39 (ref), u554 (copy)
        u555 = u555 + 1;
        local v557 = u19[u555];

        if not v557 then
            v557 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + p556);
            u19[u555] = v557;
        end;

        return v557;
    end;

    local v558 = math.floor(p553 * 8) % 6;

    if u10 == DungeonConfig.START_PORTAL.world then
        local START_PORTAL = DungeonConfig.START_PORTAL;
        local v559 = (START_PORTAL.x + 0.5) * TILE_SIZE_X;
        local v560 = (START_PORTAL.y + 1) * TILE_SIZE_X;
        u555 = u555 + 1;
        local v561 = u19[u555];

        if not v561 then
            v561 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.06);
            u19[u555] = v561;
        end;

        if v561 then
            WorldLandmark.Look(v561, u3, Vector2.new(v558 * 64, 0), Vector2.new(64, 96));
            WorldLandmark.Tint(v561, Color3_new_ret);
            WorldLandmark.Place(v561, v559, v560, TILE_SIZE_X * 2, TILE_SIZE_X * 3, u554 + 0.06);
            WorldLandmark.Style(v561, 0, 0);
        end;
    elseif u10 == DungeonConfig.HUB_WORLD then
        local gate = DungeonConfig.DELVE.gate;
        local v562 = gate.x * TILE_SIZE_X;
        local v563 = (gate.y + 1.45) * TILE_SIZE_X;
        u555 = u555 + 1;
        local v564 = u19[u555];

        if not v564 then
            v564 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.06);
            u19[u555] = v564;
        end;

        if v564 then
            WorldLandmark.Look(v564, u3, Vector2.new(v558 * 64, 0), Vector2.new(64, 96));
            WorldLandmark.Tint(v564, Color3_new_ret);
            WorldLandmark.Place(v564, v562, v563, TILE_SIZE_X * 2.5, TILE_SIZE_X * 3.75, u554 + 0.06);
            WorldLandmark.Style(v564, 0, 0);
        end;

        local v565 = tonumber(LocalPlayer:GetAttribute("DungeonRP")) or 0;
        local def = DungeonConfig.RankOf(v565).def;
        local math_clamp_ret = math.clamp(def.fireflies, 3, 18);
        local v566 = math.floor(p553 * 6) % 2;

        for i = 1, math_clamp_ret do
            local v567 = p553 * 1.4 + i / math_clamp_ret * 3.141592653589793 * 2;
            u555 = u555 + 1;
            local v568 = u19[u555];

            if not v568 then
                v568 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.08);
                u19[u555] = v568;
            end;

            local v569;

            if v568 then
                WorldLandmark.Look(v568, u5, Vector2.new((v566 + i) % 2 * 32 + 192, 128), Vector2_new_ret3);
                WorldLandmark.Tint(v568, def.color);
                WorldLandmark.Place(v568, v562 + math.cos(v567) * TILE_SIZE_X * 1.42, v563 + math.sin(v567) * TILE_SIZE_X * 1.85, TILE_SIZE_X * 0.56, TILE_SIZE_X * 0.56, u554 + 0.06 + 0.02);
                WorldLandmark.Style(v568, 0, 0);
                v569 = i;
            else
                v569 = i;
            end;
        end;

        local dummy = DungeonConfig.DELVE.dummy;
        u555 = u555 + 1;
        local v570 = u19[u555];

        if not v570 then
            v570 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.06999999999999999);
            u19[u555] = v570;
        end;

        if v570 then
            local v571 = p553 >= u27 and 0 or math.sin((u27 - p553) * 45) * 14 * u28;
            local v572 = math.floor(p553 * 6) % 6;
            local v573 = (dummy.y - 0.5 + 1.0078125) * TILE_SIZE_X;
            WorldLandmark.Look(v570, u39.LANDMARKS_SHEET, Vector2.new(v572 * 64, 128), u39.LANDMARK_CELL);
            local v574;

            if p553 < u27 - 0.12 then
                v574 = Color3_fromRGB_ret10;
            else
                v574 = Color3_new_ret;
            end;

            WorldLandmark.Tint(v570, v574);
            WorldLandmark.Place(v570, dummy.x * TILE_SIZE_X, v573, 2.15 * TILE_SIZE_X, 2.15 * TILE_SIZE_X, u554 + 0.06 + 0.01);
            WorldLandmark.Style(v570, v571, 0);
        end;

        local v575 = {};

        for _, v in ipairs(u39.champStatues) do
            v575[v.place] = true;
            local v576 = v.place ~= 1 and 0 or math.sin(p553 * 2.2 + v.place) * 1 * u1;

            if v.part and v.part.Parent then
                v.part.Position = Vector3.new(v.x * TILE_SIZE_X, v.statueY or v.y * TILE_SIZE_X, u554);
            end;

            v.rig.gui.StudsOffsetWorldSpace = Vector3.new(0, v.rig.scaleLift + v576, 0.09);

            if v.nextAt <= p553 then
                v.nextAt = p553 + 0.125;
                u39.applyStatuePose(v, p553, false);
            end;
        end;

        for _, v in ipairs(DungeonConfig.DELVE.champions) do
            local v577 = v.place == 1;
            local v578 = v575[v.place] == true;
            local v579;

            if v577 then
                v579 = u39.PEDESTAL_GOLD;
            elseif v.place == 2 then
                v579 = u39.PEDESTAL_SILVER;
            else
                v579 = u39.PEDESTAL_BRONZE;
            end;

            local v580 = math.sin(p553 * 2.6 + v.place) * 0.06 + 1;
            local v581, v582, v583 = u39.pedestalLayout(v);
            local v584 = (v577 and 2.35 or 1.95) * TILE_SIZE_X * v580;
            local v585 = (v577 and 1.05 or 0.88) * TILE_SIZE_X * v580;
            u555 = u555 + 1;
            local v586 = u19[u555];

            if not v586 then
                v586 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.06);
                u19[u555] = v586;
            end;

            if v586 then
                WorldLandmark.Look(v586, u5, Vector2.new(v566 * 32 + 128, 128), Vector2_new_ret3);
                WorldLandmark.Tint(v586, v579);
                WorldLandmark.Place(v586, v.x * TILE_SIZE_X, (v.y - 0.46) * TILE_SIZE_X, v584, v585, u554 + 0.06);
                WorldLandmark.Style(v586, 0, v578 and 0.14 or 0.52);
            end;

            u555 = u555 + 1;
            local v587 = u19[u555];

            if not v587 then
                v587 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.06999999999999999);
                u19[u555] = v587;
            end;

            if v587 then
                local v588 = v577 and 0 or (v.place == 2 and 2 or 4);
                local v589 = math.floor(p553 * 2.2 + v.place * 0.7) % 2;
                WorldLandmark.Look(v587, u39.LANDMARKS_SHEET, Vector2.new((v588 + v589) * 64, 192), u39.LANDMARK_CELL);
                WorldLandmark.Tint(v587, Color3_new_ret);
                WorldLandmark.Place(v587, v.x * TILE_SIZE_X, v582, v581, v581, u554 + 0.06 + 0.01);
                WorldLandmark.Style(v587, 0, 0);
            end;

            if v577 and v578 then
                u555 = u555 + 1;
                local v590 = u19[u555];

                if not v590 then
                    v590 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.08);
                    u19[u555] = v590;
                end;

                if v590 then
                    WorldLandmark.Look(v590, u39.CINDER_SHEET, Vector2.new(v566 * 32 + 64, 96), Vector2_new_ret3);
                    WorldLandmark.Tint(v590, u39.PEDESTAL_GOLD);
                    WorldLandmark.Place(v590, v.x * TILE_SIZE_X, v583 + 0.3 * TILE_SIZE_X, TILE_SIZE_X * 2.15 * v580, TILE_SIZE_X * 2.15 * v580, u554 + 0.06 + 0.02);
                    WorldLandmark.Style(v590, 0, 0.4);
                end;
            end;

            local v591 = v577 and v578 and 5 or (v578 and 3 or 1);
            local v592 = (v577 and 1.15 or 0.95) * TILE_SIZE_X;
            local v593 = (v577 and 1.05 or 0.85) * TILE_SIZE_X;
            local v594 = v;

            for i = 1, v591 do
                local v595 = p553 * (v577 and 1.55 or 1.25) + v594.place * 1.1 + i / v591 * 3.141592653589793 * 2;
                u555 = u555 + 1;
                local v596 = u19[u555];

                if not v596 then
                    v596 = WorldLandmark.Acquire(u39.landmarkLayer, u554 + 0.09);
                    u19[u555] = v596;
                end;

                local v597;

                if v596 then
                    WorldLandmark.Look(v596, u5, Vector2.new((v566 + i) % 2 * 32 + 192, 128), Vector2_new_ret3);
                    WorldLandmark.Tint(v596, v579);
                    WorldLandmark.Place(v596, v594.x * TILE_SIZE_X + math.cos(v595) * v592, v583 + 0.25 * TILE_SIZE_X + math.sin(v595) * v593, TILE_SIZE_X * 0.48, TILE_SIZE_X * 0.48, u554 + 0.06 + 0.03);
                    WorldLandmark.Style(v596, 0, v578 and 0.06 or 0.45);
                    v597 = i;
                else
                    v597 = i;
                end;
            end;
        end;
    end;

    for i = #u19, u555 + 1, -1 do
        WorldLandmark.Release(u19[i]);
        table.remove(u19, i);
        local _ = i;
    end;
end;

local function paintHud(p598: number) -- Line: 2848
    -- upvalues: u11 (ref), DungeonConfig (copy), LocalPlayer (copy), u39 (copy), u95 (copy), Frame11 (copy)
    local v599 = u11;

    if v599 and v599.phase ~= "over" then
        local v600, v601 = DungeonConfig.WeaponOfPlayer(LocalPlayer);

        if v600 and v601 > 0 then
            if typeof(v599.specialCooldown) == "number" and v599.specialCooldown > 0 then
                u39.specialCd = v599.specialCooldown;
            end;

            if typeof(v599.specialReadyAt) == "number" then
                local ServerTimeNow = workspace:GetServerTimeNow();
                local math_max_ret = math.max(0, v599.specialReadyAt - ServerTimeNow);

                if math_max_ret > 0.05 or p598 - (u39.specialCastAt or 0) >= 0.35 then
                    u39.specialAt = p598 + math_max_ret;
                end;
            end;
        end;
    end;

    u95:Paint(v599, p598, Frame11.Visible);
end;

local function playerWorldPos() -- Line: 2872
    -- upvalues: LocalPlayer (copy), TILE_SIZE_X (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    if Character then
        return Character.Position.X / TILE_SIZE_X, Character.Position.Y / TILE_SIZE_X;
    end;

    return nil, nil;
end;

local function nearDummy() -- Line: 2879
    -- upvalues: u10 (ref), DungeonConfig (copy), LocalPlayer (copy), TILE_SIZE_X (copy)
    if u10 ~= DungeonConfig.HUB_WORLD then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v602, v603;

    if Character then
        v602 = Character.Position.X / TILE_SIZE_X;
        v603 = Character.Position.Y / TILE_SIZE_X;
    else
        v602 = nil;
        v603 = nil;
    end;

    if not (v602 and v603) then
        return false;
    end;

    local spawn = DungeonConfig.DELVE.spawn;

    if math.abs(v602 - spawn.x) <= 1.25 and math.abs(v603 - spawn.y) <= 1.6 then
        return false;
    end;

    local dummy = DungeonConfig.DELVE.dummy;
    local v604 = DungeonConfig.WeaponOfPlayer(LocalPlayer);
    local v605 = (not v604 or v604.kind == "firefly") and 5.8 or math.max(12.5, v604.range + 1);
    local v606 = v604 and v604.kind ~= "firefly" and 5.2 or 3.5;
    local v607;

    if math.abs(v602 - dummy.x) <= v605 then
        v607 = math.abs(v603 - dummy.y) <= v606;
    else
        v607 = false;
    end;

    return v607;
end;

local function combatActive() -- Line: 2894
    -- upvalues: u11 (ref), nearDummy (copy)
    return u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy();
end;

local function isCombatUiBlocked() -- Line: 2899
    -- upvalues: u161 (ref), u95 (copy), PlayerGui (copy)
    if u161 ~= nil or u95:IsCurioOpen() then
        return true;
    end;

    if PlayerGui:GetAttribute("DungeonPanelOpen") == true or (PlayerGui:GetAttribute("DialogOpen") == true or (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PhoneChatOpen") == true or (PlayerGui:GetAttribute("EditTouchLayout") == true or PlayerGui:GetAttribute("FishingReel") == true)))) then
        return true;
    end;

    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    return FireflyTopia_HUD and FireflyTopia_HUD:GetAttribute("InventoryOpen") == true and true or false;
end;

local function aimDirection(p608: boolean) -- Line: 2917
    -- upvalues: LocalPlayer (copy), TILE_SIZE_X (copy), u33 (ref), UserInputService (copy), TileMath (copy), u10 (ref), DungeonConfig (copy), u13 (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v609, v610;

    if Character then
        v609 = Character.Position.X / TILE_SIZE_X;
        v610 = Character.Position.Y / TILE_SIZE_X;
    else
        v609 = nil;
        v610 = nil;
    end;

    if not (v609 and v610) then
        return u33;
    end;

    local v611 = p608 and workspace.CurrentCamera;

    if v611 then
        local MouseLocation = UserInputService:GetMouseLocation();
        local v612 = TileMath.ScreenToGrid(v611, MouseLocation, TileMath.PlaneZ());

        if v612 then
            u33 = v609 <= v612 and 1 or -1;

            return u33;
        end;
    end;

    if u10 == DungeonConfig.HUB_WORLD then
        u33 = v609 <= DungeonConfig.DELVE.dummy.x and 1 or -1;

        return u33;
    end;

    local v613 = DungeonConfig.WeaponOfPlayer(LocalPlayer);
    local v614 = (not v613 or v613.kind == "firefly") and 5.5 or v613.range + 1.5;
    local v615 = u33;

    for _, v in pairs(u13) do
        local math_sqrt_ret = math.sqrt((v.x - v609) ^ 2 + (v.y - v610) ^ 2);

        if math_sqrt_ret < v614 then
            if v609 <= v.x then
                v614 = math_sqrt_ret;
                v615 = 1;
            else
                v614 = math_sqrt_ret;
                v615 = -1;
            end;
        end;
    end;

    u33 = v615;

    return v615;
end;

local function predictCombatPose(p616: string, p617: number) -- Line: 2951
    -- upvalues: LocalPlayer (copy), u39 (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    u39.localCombatSeq = (u39.localCombatSeq or 0) + 1;
    local v618 = p617 >= 0 and 1 or -1;
    Character:SetAttribute("TopianFacing", v618);
    Character:SetAttribute("LocalDungeonCombat", string.format("%s,%d,%d,%.3f", p616, v618, u39.localCombatSeq, workspace:GetServerTimeNow()));
end;

local function triggerAttack(p619: boolean) -- Line: 2960
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u31 (ref), DungeonConfig (copy), LocalPlayer (copy), u30 (ref), u29 (ref), aimDirection (copy), u39 (copy), predictCombatPose (copy), Dungeon (copy), GameAudio (copy), TILE_SIZE_X (copy)
    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret < u31 then
        return;
    end;

    local v620 = DungeonConfig.WeaponOfPlayer(LocalPlayer);
    local v621;

    if v620 == nil then
        v621 = false;
    else
        v621 = v620.kind == "bow";
    end;

    local v622;

    if v620 == nil then
        v622 = false;
    else
        v622 = v620.kind == "hat";
    end;

    local v623;

    if v620 == nil then
        v623 = false;
    else
        v623 = v620.kind == "scepter";
    end;

    local v624;

    if v620 == nil then
        v624 = false;
    else
        v624 = v620.kind == "scythe";
    end;

    local v625 = os_clock_ret > u30 and 1 or u29 % 3 + 1;
    u29 = v625;
    local v626;

    if v620 then
        v626 = v620.comboCooldowns;
    else
        v626 = DungeonConfig.COMBO_COOLDOWNS;
    end;

    u31 = os_clock_ret + (v626[v625] or 0.24);
    u30 = u31 + DungeonConfig.COMBO_WINDOW;
    local v627 = aimDirection(p619);
    u39.atkFlashUntil = os_clock_ret + 0.14;
    predictCombatPose((v621 and "bow" or (v622 and "hat" or (v623 and "scepter" or (v624 and "scythe" or "slash")))) .. v625, v627);
    Dungeon:FireServer("attack", v627);

    if v621 then
        local v628 = v625 == 3 and 1.24 or v625 * 0.08 + 1.18 + math.random() * 0.06;
        GameAudio.Play(v625 == 3 and "DungeonCrit" or "DungeonSlash" .. tostring(v625), nil, v625 == 3 and 0.72 or 0.78, v628);

        return;
    end;

    if v622 then
        local v629 = v625 == 3 and 1.32 or v625 * 0.08 + 1.12 + math.random() * 0.06;
        GameAudio.Play(v625 == 3 and "DungeonCrit" or "DungeonDash", nil, v625 == 3 and 0.78 or 0.72, v629);

        return;
    end;

    if v623 then
        local v630 = v625 == 3 and 1.18 or v625 * 0.06 + 1.02 + math.random() * 0.05;
        GameAudio.Play(v625 == 3 and "DungeonCrit" or "Forcefield", nil, 0.72, v630);

        return;
    end;

    if v624 then
        local v631 = v625 == 3 and 0.86 or 0.9 + math.random() * 0.08;
        GameAudio.Play("DungeonSlash" .. tostring(v625), nil, 1, v631);

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v632, v633;

    if Character then
        v632 = Character.Position.X / TILE_SIZE_X;
        v633 = Character.Position.Y / TILE_SIZE_X;
    else
        v632 = nil;
        v633 = nil;
    end;

    if v632 and (v633 and (not v620 or v620.kind ~= "firefly")) then
        u39.pushSlash({
            art = nil,
            x = v632 + v627 * 1.15,
            y = v633 + 0.15,
            dir = v627,
            step = v625,
            born = os_clock_ret + 0.05
        });
    end;

    local v634 = 0.96 + math.random() * 0.08;
    GameAudio.Play("DungeonSlash" .. tostring(v625), nil, 1, v634);
end;

local function triggerDash() -- Line: 3006
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u32 (ref), DungeonConfig (copy), u33 (ref), LocalPlayer (copy), predictCombatPose (copy), MovePrediction (copy), Dungeon (copy), TILE_SIZE_X (copy), u39 (copy), GameAudio (copy)
    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret < u32 then
        return;
    end;

    u32 = os_clock_ret + DungeonConfig.DASH_COOLDOWN;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("TopianFacing");
    end;

    local v635 = typeof(Character) == "number" and Character ~= 0 and (Character > 0 and 1 or -1) or u33;
    predictCombatPose("dash", v635);

    if MovePrediction.Current and MovePrediction.Current.Dash then
        MovePrediction.Current.Dash(v635);
    end;

    Dungeon:FireServer("dash", v635);
    local v636 = DungeonConfig.WeaponOfPlayer(LocalPlayer);
    local Character2 = LocalPlayer.Character;

    if Character2 then
        Character2 = Character2.PrimaryPart;
    end;

    local v637, v638;

    if Character2 then
        v637 = Character2.Position.X / TILE_SIZE_X;
        v638 = Character2.Position.Y / TILE_SIZE_X;
    else
        v637 = nil;
        v638 = nil;
    end;

    if v637 and (v638 and (not v636 or v636.kind ~= "firefly")) then
        for i = 0, 2 do
            u39.pushSlash({
                step = 99,
                art = nil,
                x = v637 + v635 * (i * 0.75),
                y = v638,
                dir = v635,
                born = os_clock_ret + i * 0.04
            });
            local _ = i;
        end;
    end;

    GameAudio.Play("DungeonDash", nil, 1, 0.97 + math.random() * 0.06);
end;

function u39.fireflyState() -- Line: 3033
    -- upvalues: LocalPlayer (copy), DungeonConfig (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("DungeonFireflyUntil");
    end;

    local v639 = (tonumber(Character) or 0) - ServerTimeNow;
    local math_clamp_ret = math.clamp(v639, 0, DungeonConfig.FIREFLY_DURATION + DungeonConfig.FIREFLY_EXTENSION);
    local v640 = tonumber(LocalPlayer:GetAttribute("DungeonFireflyHeat")) or DungeonConfig.FIREFLY_START_HEAT;
    local math_clamp_ret2 = math.clamp(v640, 0, 100);
    local v641 = tonumber(LocalPlayer:GetAttribute("DungeonFireflyDives")) or 0;
    local math_clamp_ret3 = math.clamp(v641, 0, 3);
    local v642 = (tonumber(LocalPlayer:GetAttribute("DungeonFireflyReadyAt")) or 0) - ServerTimeNow;
    local math_max_ret = math.max(0, v642);
    local v643;

    if DungeonConfig.FIREFLY_DIVE_SHOCK < math_clamp_ret then
        v643 = math_clamp_ret3 > 0;
    else
        v643 = false;
    end;

    return math_clamp_ret2, math_clamp_ret, math_clamp_ret3, math_max_ret, math_clamp_ret == 0 and true or v643;
end;

local function triggerSpecial(p644: boolean?) -- Line: 3045
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), DungeonConfig (copy), LocalPlayer (copy), u39 (copy), Dungeon (copy), GameAudio (copy), u31 (ref), u30 (ref), Shared (copy), aimDirection (copy), predictCombatPose (copy)
    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    local os_clock_ret = os.clock();
    local v645, v646 = DungeonConfig.WeaponOfPlayer(LocalPlayer);

    if v645 and (v645.kind == "firefly" and v646 > 0) then
        local v647, v648, _, v649, v650 = u39.fireflyState();

        if p644 then
            if v648 > 0 then
                return;
            end;

            if v647 < 100 then
                u39.specToastMsg = "Land attacks and Sweeps to reach 100 Heat.";
                u39.specToastUntil = os_clock_ret + 1.8;

                return;
            end;

            Dungeon:FireServer("fireflyUlt");
        else
            if not v650 or v649 > 0 then
                u39.specShakeUntil = os_clock_ret + 0.14;
                GameAudio.Play("Click", nil, 0.75, 0.82);

                return;
            end;

            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:GetAttribute("TopianLocalAxis");
            end;

            Dungeon:FireServer("special", typeof(Character) ~= "number" and 0 or math.sign(Character));
        end;

        u31 = math.max(u31, os_clock_ret + (v648 <= 0 and 0.3 or DungeonConfig.FIREFLY_DIVE_RECOVERY));

        if p644 or v648 > 0 then
            u30 = 0;
        end;

        return;
    end;

    if p644 then
        return;
    end;

    if not v645 or v646 <= 0 then
        local Keybinds = require(Shared:WaitForChild("Keybinds"));
        u39.specToastMsg = string.format("Equip a Special Weapon for [%s]. Use [%s] for Pet Burst!", Keybinds.Short("DSpecial"), Keybinds.Short("DPetBurst"));
        u39.specToastUntil = os_clock_ret + 2.4;
        u39.specShakeUntil = os_clock_ret + 0.22;
        GameAudio.Play("Click", nil, 0.85, 0.72);

        return;
    end;

    if os_clock_ret < u39.specialAt then
        u39.specShakeUntil = os_clock_ret + 0.14;
        GameAudio.Play("Click", nil, 0.75, 0.82);

        return;
    end;

    local v651 = v645.specialCooldownByLevel[v646] or 8;
    u39.specialCd = v651;
    u39.specialCastAt = os_clock_ret;
    u39.specialAt = os_clock_ret + v651;
    u39.specFlashUntil = os_clock_ret + 0.26;
    predictCombatPose("special", (aimDirection(false)));
    Dungeon:FireServer("special");
    GameAudio.Play("DungeonDash", nil, 0.95, 1.32);
    GameAudio.Play("DungeonCrit", nil, 0.95, 1.16);
end;

local ContextActionService = game:GetService("ContextActionService");
local Keybinds = require(Shared:WaitForChild("Keybinds"));
local TweenInfo_new_ret = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u652 = Enum.ContextActionPriority.High.Value + 50;
local u653 = {};

local function isPressInput(p654: userdata) -- Line: 3120
    local UserInputType = p654.UserInputType;

    return UserInputType == Enum.UserInputType.Touch and true or UserInputType == Enum.UserInputType.MouseButton1;
end;

local function sameInput(p655: userdata?, p656: userdata) -- Line: 3125
    if not p655 then
        return false;
    end;

    if p655 == p656 then
        return true;
    end;

    if p655.UserInputType == Enum.UserInputType.MouseButton1 and p656.UserInputType == Enum.UserInputType.MouseButton1 then
        return true;
    end;

    local v657;

    if p655.UserInputType == p656.UserInputType and p655.KeyCode ~= Enum.KeyCode.Unknown then
        v657 = p655.KeyCode == p656.KeyCode;
    else
        v657 = false;
    end;

    return v657;
end;

local function setSlotPressed(p658: userdata, p659: boolean) -- Line: 3137
    -- upvalues: u39 (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local PressScale = p658:FindFirstChild("PressScale");

    if not PressScale then
        return;
    end;

    local v660 = p659 and 0.91 or 1;
    local v661 = u39.slotTweens[p658];

    if v661 then
        v661:Cancel();
        u39.slotTweens[p658] = nil;
    end;

    if GuiService.ReducedMotionEnabled then
        PressScale.Scale = v660;

        return;
    end;

    local v662 = TweenService:Create(PressScale, TweenInfo_new_ret, {
        Scale = v660
    });
    u39.slotTweens[p658] = v662;
    v662:Play();
end;

local function clearCombatPresses() -- Line: 3155
    -- upvalues: u39 (copy), setSlotPressed (copy), u653 (copy)
    if u39.atkHoldInput ~= nil then
        u39.atkHoldInput = nil;
        u39.atkHoldFromCursor = false;
        setSlotPressed(u39.atkBtn, false);
    end;

    if u39.dashPressInput ~= nil then
        u39.dashPressInput = nil;
        setSlotPressed(u39.dashBtn, false);
    end;

    if u39.specPressInput ~= nil then
        u39.specPressInput = nil;
        setSlotPressed(u39.specBtn, false);
    end;

    if u39.ultPressInput ~= nil then
        u39.ultPressInput = nil;
        setSlotPressed(u39.ultBtn, false);
    end;

    if u39.flaskPressInput ~= nil then
        u39.flaskPressInput = nil;
        setSlotPressed(u39.flaskBtn, false);
    end;

    table.clear(u653);
end;

local function canHandleCombatKey() -- Line: 3209
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy)
    local v663 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    return v663;
end;

local function onAttackAction(p664: string, p665: any, p666: userdata) -- Line: 3213
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), u39 (copy), setSlotPressed (copy), triggerAttack (copy), sameInput (copy)
    if p665 ~= Enum.UserInputState.Begin then
        if p665 ~= Enum.UserInputState.End and p665 ~= Enum.UserInputState.Cancel then
            if u653[p666] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v667 = u653[p666] == true;
        u653[p666] = nil;

        if sameInput(u39.atkHoldInput, p666) or p665 == Enum.UserInputState.Cancel then
            u39.atkHoldInput = nil;
            u39.atkHoldFromCursor = false;
            setSlotPressed(u39.atkBtn, false);
        end;

        if v667 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v668 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v668 then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p666] = true;
    u39.atkHoldInput = p666;
    u39.atkHoldFromCursor = false;
    setSlotPressed(u39.atkBtn, true);
    triggerAttack(false);

    return Enum.ContextActionResult.Sink;
end;

local function onDashAction(p669: string, p670: any, p671: userdata) -- Line: 3235
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), u39 (copy), setSlotPressed (copy), triggerDash (copy), sameInput (copy)
    if p670 ~= Enum.UserInputState.Begin then
        if p670 ~= Enum.UserInputState.End and p670 ~= Enum.UserInputState.Cancel then
            if u653[p671] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v672 = u653[p671] == true;
        u653[p671] = nil;

        if sameInput(u39.dashPressInput, p671) or p670 == Enum.UserInputState.Cancel then
            u39.dashPressInput = nil;
            setSlotPressed(u39.dashBtn, false);
        end;

        if v672 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v673 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v673 then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p671] = true;
    u39.dashPressInput = p671;
    setSlotPressed(u39.dashBtn, true);
    triggerDash();

    return Enum.ContextActionResult.Sink;
end;

local function onSpecialAction(p674: string, p675: any, p676: userdata) -- Line: 3255
    -- upvalues: u39 (copy), u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), setSlotPressed (copy), triggerSpecial (copy), sameInput (copy)
    local v677 = p674 == "DungeonCombat_Ignite";
    local v678;

    if v677 then
        v678 = u39.ultBtn;
    else
        v678 = u39.specBtn;
    end;

    local v679 = v677 and "ultPressInput" or "specPressInput";

    if p675 ~= Enum.UserInputState.Begin then
        if p675 ~= Enum.UserInputState.End and p675 ~= Enum.UserInputState.Cancel then
            if u653[p676] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v680 = u653[p676] == true;
        u653[p676] = nil;

        if sameInput(u39[v679], p676) or p675 == Enum.UserInputState.Cancel then
            u39[v679] = nil;
            setSlotPressed(v678, false);
        end;

        if v680 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v681 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v681 then
        return Enum.ContextActionResult.Pass;
    end;

    if v677 and not v678.Visible then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p676] = true;
    u39[v679] = p676;
    setSlotPressed(v678, true);
    triggerSpecial(v677);

    return Enum.ContextActionResult.Sink;
end;

local function triggerFlask() -- Line: 3279
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), Dungeon (copy), setSlotPressed (copy)
    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    if u11 == nil then
        return;
    end;

    if (u39.flaskCharges or 0) <= 0 then
        return;
    end;

    if workspace:GetServerTimeNow() < (u39.flaskReadyAt or 0) then
        return;
    end;

    if (u39.hpFrac or 1) >= 0.999 then
        return;
    end;

    Dungeon:FireServer("flask");

    if u39.flaskBtn then
        setSlotPressed(u39.flaskBtn, true);
        task.delay(0.1, function() -- Line: 3288
            -- upvalues: u39 (ref), setSlotPressed (ref)
            if u39.flaskPressInput == nil and u39.flaskBtn then
                setSlotPressed(u39.flaskBtn, false);
            end;
        end);
    end;
end;

u39.triggerFlask = triggerFlask;

local function onFlaskAction(p682: string, p683: any, p684: userdata) -- Line: 3297
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), u39 (copy), setSlotPressed (copy), triggerFlask (copy), sameInput (copy)
    if p683 ~= Enum.UserInputState.Begin then
        if p683 ~= Enum.UserInputState.End and p683 ~= Enum.UserInputState.Cancel then
            if u653[p684] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v685 = u653[p684] == true;
        u653[p684] = nil;

        if sameInput(u39.flaskPressInput, p684) or p683 == Enum.UserInputState.Cancel then
            u39.flaskPressInput = nil;
            setSlotPressed(u39.flaskBtn, false);
        end;

        if v685 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v686 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v686 or u11 == nil then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p684] = true;
    u39.flaskPressInput = p684;
    setSlotPressed(u39.flaskBtn, true);
    triggerFlask();

    return Enum.ContextActionResult.Sink;
end;

local function isMovementKey(p687) -- Line: 3317
    -- upvalues: Keybinds (copy)
    return Keybinds.Matches("Left", p687) or Keybinds.Matches("Right", p687) or (Keybinds.Matches("Jump", p687) or Keybinds.Matches("Down", p687));
end;

local function collectKeys(p688: table, p689: table, p690: any) -- Line: 3322
    -- upvalues: Keybinds (copy)
    local u691 = {};
    local u692 = {};

    local function add(p693) -- Line: 3325
        -- upvalues: u691 (copy), u692 (copy)
        if not u691[p693] then
            u691[p693] = true;
            table.insert(u692, p693);
        end;
    end;

    for _, v in ipairs(p688) do
        if not u691[v] then
            u691[v] = true;
            table.insert(u692, v);
        end;
    end;

    for _, v in ipairs(p689) do
        if not (Keybinds.Matches("Left", v) or Keybinds.Matches("Right", v) or (Keybinds.Matches("Jump", v) or Keybinds.Matches("Down", v)) or u691[v]) then
            u691[v] = true;
            table.insert(u692, v);
        end;
    end;

    if p690 then
        for _, v in ipairs(Keybinds.Keys(p690)) do
            if not u691[v] then
                u691[v] = true;
                table.insert(u692, v);
            end;
        end;
    end;

    return u692;
end;

local function syncCombatKeyLabels() -- Line: 3342
    -- upvalues: UserInputService (copy), Keybinds (copy), u39 (copy)
    local u694 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;

    local function set(p695: userdata?, p696: any, p697: string) -- Line: 3344
        -- upvalues: Keybinds (ref), u694 (copy)
        if not p695 then
            return;
        end;

        local v698 = Keybinds.Short(p696);
        local v699 = p696 == "DDash" and Keybinds.IsDefault("DDash") and "SHIFT" or v698;

        if not u694 then
            p697 = v699 == "" and "-" or v699;
        end;

        p695.Text = p697;
    end;

    local atkKeyLbl = u39.atkKeyLbl;

    if atkKeyLbl then
        local v700 = Keybinds.Short("DAttack");
        atkKeyLbl.Text = u694 and "X" or (v700 == "" and "-" or v700);
    end;

    local dashKeyLbl = u39.dashKeyLbl;

    if dashKeyLbl then
        local v701 = Keybinds.Short("DDash");
        local v702 = Keybinds.IsDefault("DDash") and "SHIFT" or v701;
        dashKeyLbl.Text = u694 and "B" or (v702 == "" and "-" or v702);
    end;

    local specKeyLbl = u39.specKeyLbl;

    if specKeyLbl then
        local v703 = Keybinds.Short("DSpecial");
        specKeyLbl.Text = u694 and "Y" or (v703 == "" and "-" or v703);
    end;

    local ultKeyLbl = u39.ultKeyLbl;

    if ultKeyLbl then
        local v704 = Keybinds.Short("DFireflyUlt");
        ultKeyLbl.Text = u694 and "R2" or (v704 == "" and "-" or v704);
    end;

    local flaskKeyLbl = u39.flaskKeyLbl;

    if flaskKeyLbl then
        local v705 = Keybinds.Short("DFlask");
        flaskKeyLbl.Text = u694 and "L1" or (v705 == "" and "-" or v705);
    end;

    u39.specToastMsg = string.format("Equip a Special Weapon for [%s]. Use [%s] for Pet Burst!", Keybinds.Short("DSpecial"), Keybinds.Short("DPetBurst"));
end;

local function triggerPetSwap(p706: number) -- Line: 3359
    -- upvalues: u39 (copy), GameAudio (copy), Dungeon (copy)
    local petTeam = u39.petTeam;

    if typeof(petTeam) ~= "table" or (p706 < 1 or #petTeam < p706) then
        return;
    end;

    if p706 == (tonumber(u39.activePetSlot) or 1) then
        GameAudio.Play("Click", nil, 0.65, 0.95);

        return;
    end;

    Dungeon:FireServer("petSwap", p706);
    GameAudio.Play("Click", nil, 0.9, 1.38);
end;

local function triggerPetCycle() -- Line: 3371
    -- upvalues: u39 (copy), triggerPetSwap (copy)
    local petTeam = u39.petTeam;

    if typeof(petTeam) ~= "table" or #petTeam < 2 then
        return;
    end;

    local v707 = tonumber(u39.activePetSlot) or 1;
    local petReactions = u39.petReactions;

    if typeof(petReactions) == "table" then
        for i = 1, #petTeam do
            if i ~= v707 and petReactions[i] ~= nil then
                triggerPetSwap(i);

                return;
            end;

            local _ = i;
        end;
    end;

    triggerPetSwap(v707 % #petTeam + 1);
end;

local function triggerPetBurst() -- Line: 3394
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), u95 (copy), Keybinds (copy), GameAudio (copy), aimDirection (copy), predictCombatPose (copy), Dungeon (copy)
    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    local petTeam = u39.petTeam;

    if typeof(petTeam) ~= "table" or #petTeam == 0 then
        u95:ShowNotice("Leash a Battle Pet to unlock [" .. Keybinds.Short("DPetBurst") .. "] Pet Burst!", false);
        GameAudio.Play("Click", nil, 0.75, 0.82);

        return;
    end;

    local v708 = tonumber(u39.activePetSlot) or 1;
    local v709 = petTeam[math.clamp(v708, 1, #petTeam)];

    if typeof(v709) ~= "table" then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v710 = tonumber(v709.burstReadyAt) or 0;

    if ServerTimeNow + 0.05 < v710 then
        u95:ShowNotice(string.format("Pet Burst ready in %.1fs.", v710 - ServerTimeNow), false);
        GameAudio.Play("Click", nil, 0.75, 0.82);

        return;
    end;

    local v711 = tonumber(v709.energy) or 0;

    if v711 < 100 then
        u95:ShowNotice(string.format("Pet Burst charging (%d%%)! Swap & trigger Reactions to charge.", (math.floor(v711))), false);
        GameAudio.Play("Click", nil, 0.75, 0.82);

        return;
    end;

    predictCombatPose("special", (aimDirection(false)));
    Dungeon:FireServer("petBurst");
    GameAudio.Play("DungeonDash", nil, 0.95, 1.32);
    GameAudio.Play("DungeonCrit", nil, 0.95, 1.16);
end;

u39.triggerPetSwap = triggerPetSwap;
u39.triggerPetSlot = triggerPetSwap;
u39.triggerPetCycle = triggerPetCycle;

function u39.triggerPetSkill() -- Line: 3388
    -- upvalues: u39 (copy), Dungeon (copy)
    local petTeam = u39.petTeam;

    if typeof(petTeam) ~= "table" or #petTeam == 0 then
        return;
    end;

    Dungeon:FireServer("petSkill");
end;

u39.triggerPetBurst = triggerPetBurst;

local function makePetSwapAction(u712: number) -- Line: 3431
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), triggerPetSwap (copy)
    return function(p713: string, p714: any, p715: userdata) -- Line: 3432
        -- upvalues: u11 (ref), nearDummy (ref), isCombatUiBlocked (ref), UserInputService (ref), u653 (ref), triggerPetSwap (ref), u712 (copy)
        if p714 ~= Enum.UserInputState.Begin then
            if p714 ~= Enum.UserInputState.End and p714 ~= Enum.UserInputState.Cancel then
                if u653[p715] then
                    return Enum.ContextActionResult.Sink;
                end;

                return Enum.ContextActionResult.Pass;
            end;

            local v716 = u653[p715] == true;
            u653[p715] = nil;

            if v716 then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v717 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

        if not v717 then
            return Enum.ContextActionResult.Pass;
        end;

        u653[p715] = true;
        triggerPetSwap(u712);

        return Enum.ContextActionResult.Sink;
    end;
end;

local u718 = makePetSwapAction(1);
local u719 = makePetSwapAction(2);
local u720 = makePetSwapAction(3);

local function onPetCycleAction(p721: string, p722: any, p723: userdata) -- Line: 3451
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), triggerPetCycle (copy)
    if p722 ~= Enum.UserInputState.Begin then
        if p722 ~= Enum.UserInputState.End and p722 ~= Enum.UserInputState.Cancel then
            if u653[p723] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v724 = u653[p723] == true;
        u653[p723] = nil;

        if v724 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v725 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v725 then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p723] = true;
    triggerPetCycle();

    return Enum.ContextActionResult.Sink;
end;

local function onPetSkillAction(p726: string, p727: any, p728: userdata) -- Line: 3465
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), u39 (copy), Dungeon (copy)
    if p727 ~= Enum.UserInputState.Begin then
        if p727 ~= Enum.UserInputState.End and p727 ~= Enum.UserInputState.Cancel then
            if u653[p728] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v729 = u653[p728] == true;
        u653[p728] = nil;

        if v729 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v730 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v730 then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p728] = true;
    local petTeam = u39.petTeam;

    if typeof(petTeam) == "table" and #petTeam ~= 0 then
        Dungeon:FireServer("petSkill");
    end;

    return Enum.ContextActionResult.Sink;
end;

local function onPetBurstAction(p731: string, p732: any, p733: userdata) -- Line: 3479
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), UserInputService (copy), u653 (copy), triggerPetBurst (copy)
    if p732 ~= Enum.UserInputState.Begin then
        if p732 ~= Enum.UserInputState.End and p732 ~= Enum.UserInputState.Cancel then
            if u653[p733] then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v734 = u653[p733] == true;
        u653[p733] = nil;

        if v734 then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    local v735 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not isCombatUiBlocked() and UserInputService:GetFocusedTextBox() == nil;

    if not v735 then
        return Enum.ContextActionResult.Pass;
    end;

    u653[p733] = true;
    triggerPetBurst();

    return Enum.ContextActionResult.Sink;
end;

local function bindCombatActions() -- Line: 3493
    -- upvalues: ContextActionService (copy), collectKeys (copy), Keybinds (copy), u652 (copy), onAttackAction (copy), onDashAction (copy), onSpecialAction (copy), onFlaskAction (copy), u718 (copy), u719 (copy), u720 (copy), onPetCycleAction (copy), onPetSkillAction (copy), onPetBurstAction (copy), syncCombatKeyLabels (copy)
    ContextActionService:UnbindAction("DungeonCombat_Attack");
    ContextActionService:UnbindAction("DungeonCombat_Dash");
    ContextActionService:UnbindAction("DungeonCombat_Special");
    ContextActionService:UnbindAction("DungeonCombat_Ignite");
    ContextActionService:UnbindAction("DungeonCombat_Flask");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap1");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap2");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap3");
    ContextActionService:UnbindAction("DungeonCombat_PetCycle");
    ContextActionService:UnbindAction("DungeonCombat_PetSkill");
    ContextActionService:UnbindAction("DungeonCombat_PetBurst");

    local function keysOf(p736: any, p737: table, p738: any) -- Line: 3508
        -- upvalues: collectKeys (ref), Keybinds (ref)
        local v739 = Keybinds.Keys(p736);

        if not (p738 and Keybinds.IsDefault(p736)) then
            p738 = nil;
        end;

        return collectKeys(p737, v739, p738);
    end;

    local v740 = collectKeys({ Enum.KeyCode.ButtonX }, Keybinds.Keys("DAttack"), Keybinds.IsDefault("DAttack") and "Punch" or nil);
    local v741 = collectKeys({ Enum.KeyCode.ButtonB }, Keybinds.Keys("DDash"), Keybinds.IsDefault("DDash") and "Sit" or nil);
    local v742 = collectKeys({ Enum.KeyCode.ButtonY }, Keybinds.Keys("DSpecial"), nil);
    local v743 = collectKeys({ Enum.KeyCode.ButtonR2 }, Keybinds.Keys("DFireflyUlt"), nil);
    local v744 = collectKeys({ Enum.KeyCode.ButtonL1 }, Keybinds.Keys("DFlask"), nil);

    local function bindKeys(p745: string, p746: any, p747: any) -- Line: 3516
        -- upvalues: Keybinds (ref), ContextActionService (ref), u652 (ref)
        local v748 = Keybinds.Keys(p747);

        if #v748 > 0 then
            ContextActionService:BindActionAtPriority(p745, p746, false, u652, table.unpack(v748));
        end;
    end;

    ContextActionService:BindActionAtPriority("DungeonCombat_Attack", onAttackAction, false, u652, table.unpack(v740));
    ContextActionService:BindActionAtPriority("DungeonCombat_Dash", onDashAction, false, u652, table.unpack(v741));
    ContextActionService:BindActionAtPriority("DungeonCombat_Special", onSpecialAction, false, u652, table.unpack(v742));
    ContextActionService:BindActionAtPriority("DungeonCombat_Ignite", onSpecialAction, false, u652, table.unpack(v743));
    ContextActionService:BindActionAtPriority("DungeonCombat_Flask", onFlaskAction, false, u652, table.unpack(v744));
    local v749 = u718;
    local v750 = Keybinds.Keys("DPet1");

    if #v750 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetSwap1", v749, false, u652, table.unpack(v750));
    end;

    local v751 = u719;
    local v752 = Keybinds.Keys("DPet2");

    if #v752 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetSwap2", v751, false, u652, table.unpack(v752));
    end;

    local v753 = u720;
    local v754 = Keybinds.Keys("DPet3");

    if #v754 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetSwap3", v753, false, u652, table.unpack(v754));
    end;

    local v755 = onPetCycleAction;
    local v756 = Keybinds.Keys("DPetCycle");

    if #v756 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetCycle", v755, false, u652, table.unpack(v756));
    end;

    local v757 = onPetSkillAction;
    local v758 = Keybinds.Keys("DPetSkill");

    if #v758 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetSkill", v757, false, u652, table.unpack(v758));
    end;

    local v759 = onPetBurstAction;
    local v760 = Keybinds.Keys("DPetBurst");

    if #v760 > 0 then
        ContextActionService:BindActionAtPriority("DungeonCombat_PetBurst", v759, false, u652, table.unpack(v760));
    end;

    syncCombatKeyLabels();
end;

local function unbindCombatActions() -- Line: 3537
    -- upvalues: ContextActionService (copy), u653 (copy)
    ContextActionService:UnbindAction("DungeonCombat_Attack");
    ContextActionService:UnbindAction("DungeonCombat_Dash");
    ContextActionService:UnbindAction("DungeonCombat_Special");
    ContextActionService:UnbindAction("DungeonCombat_Ignite");
    ContextActionService:UnbindAction("DungeonCombat_Flask");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap1");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap2");
    ContextActionService:UnbindAction("DungeonCombat_PetSwap3");
    ContextActionService:UnbindAction("DungeonCombat_PetCycle");
    ContextActionService:UnbindAction("DungeonCombat_PetSkill");
    ContextActionService:UnbindAction("DungeonCombat_PetBurst");
    table.clear(u653);
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(syncCombatKeyLabels);
Keybinds.Changed:Connect(function() -- Line: 3565
    -- upvalues: syncCombatKeyLabels (copy), u39 (copy), bindCombatActions (copy)
    syncCombatKeyLabels();

    if u39.combatKeysBound then
        bindCombatActions();
    end;
end);
u39.setSlotPressed = setSlotPressed;
u39.clearCombatPresses = clearCombatPresses;

function u39.sweepEndedCombatPresses() -- Line: 3180
    -- upvalues: u39 (copy), setSlotPressed (copy)
    local function ended(p761: userdata?) -- Line: 3181
        if not p761 then
            return false;
        end;

        local UserInputState = p761.UserInputState;

        return UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    end;

    local atkHoldInput = u39.atkHoldInput;
    local v762;

    if atkHoldInput then
        local UserInputState = atkHoldInput.UserInputState;
        v762 = UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    else
        v762 = false;
    end;

    if v762 then
        u39.atkHoldInput = nil;
        u39.atkHoldFromCursor = false;
        setSlotPressed(u39.atkBtn, false);
    end;

    local dashPressInput = u39.dashPressInput;
    local v763;

    if dashPressInput then
        local UserInputState = dashPressInput.UserInputState;
        v763 = UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    else
        v763 = false;
    end;

    if v763 then
        u39.dashPressInput = nil;
        setSlotPressed(u39.dashBtn, false);
    end;

    local specPressInput = u39.specPressInput;
    local v764;

    if specPressInput then
        local UserInputState = specPressInput.UserInputState;
        v764 = UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    else
        v764 = false;
    end;

    if v764 then
        u39.specPressInput = nil;
        setSlotPressed(u39.specBtn, false);
    end;

    local ultPressInput = u39.ultPressInput;
    local v765;

    if ultPressInput then
        local UserInputState = ultPressInput.UserInputState;
        v765 = UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    else
        v765 = false;
    end;

    if v765 then
        u39.ultPressInput = nil;
        setSlotPressed(u39.ultBtn, false);
    end;

    local flaskPressInput = u39.flaskPressInput;
    local v766;

    if flaskPressInput then
        local UserInputState = flaskPressInput.UserInputState;
        v766 = UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
    else
        v766 = false;
    end;

    if v766 then
        u39.flaskPressInput = nil;
        setSlotPressed(u39.flaskBtn, false);
    end;
end;

function u39.setDungeonCombatInput(p767: boolean) -- Line: 3552
    -- upvalues: u39 (copy), PlayerGui (copy), bindCombatActions (copy), unbindCombatActions (copy), clearCombatPresses (copy)
    if u39.combatKeysBound == p767 then
        return;
    end;

    u39.combatKeysBound = p767;
    PlayerGui:SetAttribute("DungeonCombatActive", p767 and true or nil);

    if p767 then
        bindCombatActions();

        return;
    end;

    unbindCombatActions();
    clearCombatPresses();
end;

local atkBtn = u39.atkBtn;
local dashBtn = u39.dashBtn;
local specBtn = u39.specBtn;
local ultBtn = u39.ultBtn;
local flaskBtn = u39.flaskBtn;
atkBtn.InputBegan:Connect(function(p768: userdata) -- Line: 3583
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), setSlotPressed (copy), atkBtn (copy), triggerAttack (copy)
    local UserInputType = p768.UserInputType;

    if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    u39.atkHoldInput = p768;
    u39.atkHoldFromCursor = false;
    setSlotPressed(atkBtn, true);
    triggerAttack(false);
end);
dashBtn.InputBegan:Connect(function(p769: userdata) -- Line: 3592
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), setSlotPressed (copy), dashBtn (copy), triggerDash (copy)
    local UserInputType = p769.UserInputType;

    if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    u39.dashPressInput = p769;
    setSlotPressed(dashBtn, true);
    triggerDash();
end);
specBtn.InputBegan:Connect(function(p770: userdata) -- Line: 3600
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), setSlotPressed (copy), specBtn (copy), triggerSpecial (copy)
    local UserInputType = p770.UserInputType;

    if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    u39.specPressInput = p770;
    setSlotPressed(specBtn, true);
    triggerSpecial();
end);
ultBtn.InputBegan:Connect(function(p771: userdata) -- Line: 3608
    -- upvalues: ultBtn (copy), u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), setSlotPressed (copy), DungeonConfig (copy), LocalPlayer (copy), Dungeon (copy), u31 (ref), u30 (ref)
    local UserInputType = p771.UserInputType;

    if not ((UserInputType == Enum.UserInputType.Touch or UserInputType == Enum.UserInputType.MouseButton1) and ultBtn.Visible) then
        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    u39.ultPressInput = p771;
    setSlotPressed(ultBtn, true);

    if u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy() then
        if isCombatUiBlocked() then
            return;
        end;

        local os_clock_ret = os.clock();
        local v772, v773 = DungeonConfig.WeaponOfPlayer(LocalPlayer);

        if v772 and (v772.kind == "firefly" and v773 > 0) then
            local v774, v775, _, _, _ = u39.fireflyState();

            if v775 > 0 then
                return;
            end;

            if v774 < 100 then
                u39.specToastMsg = "Land attacks and Sweeps to reach 100 Heat.";
                u39.specToastUntil = os_clock_ret + 1.8;

                return;
            end;

            Dungeon:FireServer("fireflyUlt");
            u31 = math.max(u31, os_clock_ret + (v775 <= 0 and 0.3 or DungeonConfig.FIREFLY_DIVE_RECOVERY));
            u30 = 0;
        end;
    end;
end);
flaskBtn.InputBegan:Connect(function(p776: userdata) -- Line: 3616
    -- upvalues: u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), setSlotPressed (copy), flaskBtn (copy), triggerFlask (copy)
    local UserInputType = p776.UserInputType;

    if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    u39.flaskPressInput = p776;
    setSlotPressed(flaskBtn, true);
    triggerFlask();
end);
UserInputService.InputEnded:Connect(function(p777: userdata) -- Line: 3624
    -- upvalues: sameInput (copy), u39 (copy), setSlotPressed (copy)
    if sameInput(u39.atkHoldInput, p777) then
        u39.atkHoldInput = nil;
        u39.atkHoldFromCursor = false;
        setSlotPressed(u39.atkBtn, false);
    end;

    if sameInput(u39.dashPressInput, p777) then
        u39.dashPressInput = nil;
        setSlotPressed(u39.dashBtn, false);
    end;

    if sameInput(u39.specPressInput, p777) then
        u39.specPressInput = nil;
        setSlotPressed(u39.specBtn, false);
    end;

    if sameInput(u39.ultPressInput, p777) then
        u39.ultPressInput = nil;
        setSlotPressed(u39.ultBtn, false);
    end;

    if sameInput(u39.flaskPressInput, p777) then
        u39.flaskPressInput = nil;
        setSlotPressed(u39.flaskBtn, false);
    end;
end);
UserInputService.WindowFocusReleased:Connect(clearCombatPresses);
UserInputService.TextBoxFocused:Connect(clearCombatPresses);
UserInputService.InputBegan:Connect(function(p778, p779) -- Line: 3652
    -- upvalues: UserInputService (copy), u95 (copy), u161 (ref), closeModal (copy), u11 (ref), nearDummy (copy), isCombatUiBlocked (copy), u39 (copy), triggerAttack (copy)
    if p779 or UserInputService:GetFocusedTextBox() ~= nil then
        return;
    end;

    if p778.KeyCode == Enum.KeyCode.Escape then
        if u95:IsPopoverOpen() then
            u95:ClosePopover();

            return;
        end;

        if u161 ~= nil then
            closeModal();

            return;
        end;
    end;

    if p778.KeyCode == Enum.KeyCode.C and (u11 ~= nil and (not u95:IsCurioOpen() and u161 == nil)) then
        u95:TogglePopover();

        return;
    end;

    if p778.KeyCode == Enum.KeyCode.V and (u11 ~= nil and (not u95:IsCurioOpen() and u161 == nil)) then
        u95:ToggleFocus();

        return;
    end;

    if not (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") or nearDummy()) or isCombatUiBlocked() then
        return;
    end;

    if p778.UserInputType == Enum.UserInputType.MouseButton1 then
        u39.atkHoldInput = p778;
        u39.atkHoldFromCursor = true;
        u39.setSlotPressed(u39.atkBtn, true);
        triggerAttack(true);
    end;
end);
u39.bossKeys = {};

local function bodyLook(p780: any, p781: table, p782: number) -- Line: 3683
    -- upvalues: ItemAtlas (copy), WorldSprites (copy), AssetImages (copy), TILE_SIZE_X (copy), PetSprites (copy), u1 (copy)
    if p781.sprite < 0 then
        local v783 = ItemAtlas[-p781.sprite];

        if v783 then
            WorldSprites.Look(p780, AssetImages.Get(v783.sheet), Vector2.new(v783.x, v783.y), Vector2.new(32, 32));
        end;

        return TILE_SIZE_X * p781.size;
    end;

    local v784 = PetSprites[p781.sprite];

    if v784 then
        v784 = v784.big;
    end;

    if not v784 then
        return TILE_SIZE_X * p781.size;
    end;

    local v785 = v784.cellSize or 32;
    local v786 = math.abs(p781.tx - p781.x) > 0.02;
    local v787;

    if p781.state >= 1 and (p781.state <= 7 and p781.state ~= 3) or p781.state >= 12 and p781.state <= 15 then
        v787 = true;
    elseif p781.state >= 17 then
        v787 = p781.state <= 19;
    else
        v787 = false;
    end;

    local v788 = p781.state == 9;
    local v789 = p781.state == 10 and true or p781.state == 8;
    local v790 = p781.state == 11;
    local idle = v784.idle;
    local v791 = v784.idleFps or 6;
    local v792 = p782 - (p781.stateAt or 0);

    if p781.bossPhase >= 1 then
        if v790 and v784.skill then
            idle = v784.skill;
            v791 = 8.5;
        elseif v788 then
            idle = v784.run or v784.skill;

            if v784.run then
                v791 = 7;
            else
                v791 = 12;
            end;
        elseif v789 and v784.jump then
            idle = v784.jump;
            v791 = 4;
        elseif v787 and v784.attack then
            idle = v784.attack;
            v791 = 5;
        else
            idle = v784.idle;
            v791 = v784.idleFps or 5;
        end;
    elseif v788 and v784.skill then
        idle = v784.skill;
        v791 = 9;
    elseif v789 and v784.ultimate then
        idle = v784.ultimate;
        v791 = 6;
    elseif v787 and v784.attack then
        idle = v784.attack;
        v791 = 6;
    elseif v786 then
        idle = v784.walk or v784.idle;
        v791 = 10;
    end;

    local v793 = idle.frames or 1;
    local v794;

    if v788 or (v790 or v787) then
        local v795 = math.max(0, v792) * v791;
        local math_floor_ret = math.floor(v795);
        v794 = math.min(v793 - 1, math_floor_ret);
    else
        v794 = math.floor(p782 * v791 + p781.phase) % v793;
    end;

    local v796 = idle.x + v794 * v785;

    if p781.facing < 0 then
        WorldSprites.Look(p780, AssetImages.Get(v784.sheet), Vector2.new(v796 + v785, idle.y), Vector2.new(-v785, v785));
    else
        WorldSprites.Look(p780, AssetImages.Get(v784.sheet), Vector2.new(v796, idle.y), Vector2.new(v785, v785));
    end;

    return v785 * u1 * (v784.scale or 1) * math.max(1, p781.size / ((v784.scale or 1) * v785 / 32));
end;

for _, v in ipairs(DungeonConfig.BOSSES) do
    local sprite = DungeonConfig.MOBS[v].sprite;

    if sprite then
        u39.bossKeys[sprite] = v;
    end;
end;

function u39.bossThemeForMob(p797: table) -- Line: 3755
    -- upvalues: DungeonHudView (copy), u39 (copy), u11 (ref)
    return DungeonHudView.BossTheme(u39.bossKeys[p797.sprite] or u11 and u11.bossKey);
end;

function u39.resolveElemKey(p798) -- Line: 3759
    -- upvalues: u39 (copy)
    if typeof(p798) == "string" and p798 ~= "" then
        return p798;
    end;

    if typeof(p798) == "number" and p798 > 0 then
        return u39.ElementalReactions.FromId(p798);
    end;

    return nil;
end;

local function drawMobs(p799: number, p800: number, p801: number) -- Line: 3765
    -- upvalues: GuiService (copy), u13 (copy), WorldSprites (copy), u8 (copy), u39 (copy), bodyLook (copy), TILE_SIZE_X (copy), Color3_new_ret (copy), Color3_fromRGB_ret10 (copy), u9 (copy), DungeonConfig (copy), u5 (copy), Vector2_new_ret3 (copy), u2 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret8 (copy), u11 (ref), PetUiKit (copy)
    local v802 = 1 - math.exp(p800 * -22);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v803 = ReducedMotionEnabled and 0 or math.floor(p799 * 6) % 2;

    for _, v in pairs(u13) do
        local v804 = not v.flying;

        if v804 then
            if math.abs(v.ty - v.y) > 0.14 then
                v804 = not ReducedMotionEnabled;
            else
                v804 = false;
            end;
        end;

        if v.hitStopUntil <= p799 then
            v.x = v.x + (v.tx - v.x) * v802;
            v.y = v.y + (v.ty - v.y) * v802;
        end;

        if not v.body then
            v.body = WorldSprites.Acquire(u8, p801 + 0.1, u39.SHARE_CRITICAL);
        end;

        local body = v.body;

        if body then
            local v805 = bodyLook(body, v, p799);
            local v806 = v.x * TILE_SIZE_X;
            local v807 = (v.y - 0.5) * TILE_SIZE_X;

            if v.flying and not ReducedMotionEnabled then
                v807 = v807 + math.sin(p799 * 3.5 + v.phase) * 0.14 * TILE_SIZE_X;
            end;

            local v808 = v807 + v805 * 0.5;
            local v809;

            if v804 then
                v809 = v805 * 0.92;
            else
                v809 = v805;
            end;

            local v810;

            if v804 then
                v810 = v805 * 1.1;
            else
                v810 = v805;
            end;

            WorldSprites.Place(body, v806, v807 + v810 * 0.5, v809, v810);
            local v811 = v.flag or 0;
            local v812 = bit32.btest(v811, 2048) and v.state ~= 16;
            local bit32_btest_ret = bit32.btest(v811, 16);
            local bit32_band_ret = bit32.band(v811, 15);
            local v813;

            if v.state >= 1 and (v.state <= 7 and v.state ~= 3) or v.state >= 12 and v.state <= 15 then
                v813 = true;
            elseif v.state >= 17 then
                v813 = v.state <= 19;
            else
                v813 = false;
            end;

            local v814 = v.state == 16;
            local v815 = Color3_new_ret;

            if p799 < v.flashUntil or v.state == 3 then
                v815 = Color3_fromRGB_ret10;
            elseif v814 then
                if math.floor(p799 * 8) % 2 == 0 then
                    v815 = Color3.fromRGB(238, 206, 255);
                else
                    v815 = Color3.fromRGB(255, 232, 168);
                end;
            elseif v813 then
                if v.state == 19 then
                    v815 = u39.WINDUP_SUMMON_TINT;
                elseif v.state == 17 then
                    v815 = u39.WINDUP_CHARGE_TINT;
                elseif v.state == 18 then
                    v815 = u39.WINDUP_LEAP_TINT;
                elseif v.bossPhase > 0 and (v.state == 2 or v.state == 15) then
                    v815 = u39.bossThemeForMob(v).accentColor;
                elseif v.state >= 12 then
                    v815 = Color3.fromRGB(255, 206, 152);
                else
                    v815 = Color3.fromRGB(255, 195, 195);
                end;
            elseif v.state == 8 then
                v815 = Color3.fromRGB(255, 232, 160);
            elseif bit32_btest_ret then
                if math.floor(p799 * 7) % 2 == 0 then
                    v815 = Color3.fromRGB(196, 255, 165);
                else
                    v815 = Color3.fromRGB(238, 178, 255);
                end;
            elseif bit32_band_ret == 1 then
                v815 = Color3.fromRGB(165, 240, 255);
            elseif bit32_band_ret == 2 then
                v815 = Color3.fromRGB(205, 222, 245);
            elseif bit32_band_ret == 3 then
                v815 = Color3.fromRGB(255, 185, 138);
            elseif bit32_band_ret == 5 then
                v815 = Color3.fromRGB(224, 138, 255);
            elseif bit32_band_ret == 6 then
                local v816 = math.sin(p799 * 6 + v.phase) * 0.5 + 0.5;
                v815 = Color3.fromRGB(196, 255, 140):Lerp(Color3.fromRGB(228, 148, 255), v816 * 0.45);
            end;

            WorldSprites.Tint(body, v815);
            local v817 = v.facing < 0 and -1 or 1;
            local v818;

            if v814 then
                v818 = ReducedMotionEnabled and 0 or math.sin(p799 * 20 + v.phase) * 7;
            else
                v818 = not v804 and 0 or v817 * 6;
            end;

            WorldSprites.Style(body, v818, p799 < v.flashUntil and 0.1 or 0);

            if v813 or v812 then
                if not v.tele then
                    v.tele = WorldSprites.Acquire(u9, p801 + 0.06 + 0.02, u39.SHARE_CRITICAL);
                end;

                local tele = v.tele;

                if tele then
                    WorldSprites.Tint(tele, Color3_new_ret);
                    local v819 = u39.bossKeys[v.sprite];
                    local v820 = (v.y + (v.size - 1) * 0.5) * TILE_SIZE_X;

                    if (v.state == 2 or v812) and v.sprite == DungeonConfig.MOBS.basalt_sentinel.sprite or v812 and v819 == "clockwork_arbiter" then
                        WorldSprites.Look(tele, u39.ENEMY_FX_SHEET, Vector2.new(192, 320), u39.ENEMY_FX_CELL);
                        WorldSprites.Place(tele, v806, (v.y - 0.1) * TILE_SIZE_X, TILE_SIZE_X * 5.6, TILE_SIZE_X * 1.45);
                        WorldSprites.Style(tele, 0, 0.16);
                    elseif v.state == 2 or v812 then
                        local v821 = v.teleX * TILE_SIZE_X - v806;
                        local v822 = v.teleY * TILE_SIZE_X - v820;
                        local v823;

                        if v821 == 0 and v822 == 0 then
                            v823 = v817 < 0 and 3.141592653589793 or 0;
                        else
                            v823 = math.atan2(v822, v821);
                        end;

                        local v824 = TILE_SIZE_X * (v.bossPhase > 0 and 2.8 or 1.9);
                        local v825 = v824 * 0.5 + v805 * 0.32;
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32 + 128, 96), Vector2_new_ret3);
                        WorldSprites.Place(tele, v806 + math.cos(v823) * v825, v820 + math.sin(v823) * v825, v824, TILE_SIZE_X * 0.85);
                        WorldSprites.Style(tele, -math.deg(v823), 0.06);
                    elseif v.state == 4 then
                        local v826 = v.teleX * TILE_SIZE_X;
                        local v827 = v.teleY * TILE_SIZE_X;
                        local v828 = v826 - v806;
                        local v829 = v827 - v808;
                        local math_sqrt_ret = math.sqrt(v828 * v828 + v829 * v829);
                        local math_max_ret = math.max(TILE_SIZE_X * 1.4, math_sqrt_ret);
                        local math_atan2_ret = math.atan2(v829, v828);
                        local v830 = -math.deg(math_atan2_ret);
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32 + 128, 96), Vector2_new_ret3);
                        WorldSprites.Place(tele, (v806 + v826) * 0.5, (v808 + v827) * 0.5, math_max_ret, TILE_SIZE_X * 0.65);
                        WorldSprites.Style(tele, v830, 0.12);
                    elseif v.state == 5 then
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32, 96), Vector2_new_ret3);
                        WorldSprites.Place(tele, v.teleX * TILE_SIZE_X, (v.teleY - 0.1) * TILE_SIZE_X, TILE_SIZE_X * 1.45, TILE_SIZE_X * 1.45);
                        WorldSprites.Style(tele, 0, 0.08);
                    elseif v.state == 6 then
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32 + 64, 96), Vector2_new_ret3);
                        WorldSprites.Place(tele, v.teleX * TILE_SIZE_X, (v.teleY + 0.1) * TILE_SIZE_X, TILE_SIZE_X * 1.5, TILE_SIZE_X * 1.5);
                        WorldSprites.Style(tele, ReducedMotionEnabled and 0 or p799 * 90 % 360, 0.08);
                    elseif v.state == 12 then
                        WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v803 * 32 + 192, 32), Vector2_new_ret3);
                        WorldSprites.Place(tele, v.teleX * TILE_SIZE_X, (v.teleY + 0.1) * TILE_SIZE_X, TILE_SIZE_X * 1.75, TILE_SIZE_X * 1.75);
                        WorldSprites.Style(tele, ReducedMotionEnabled and 0 or p799 * 110 % 360, 0.06);
                    elseif v.state == 13 then
                        local v831 = v803 * 32 + 64;

                        if v.facing < 0 then
                            WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v831 + 32, 64), Vector2.new(-32, 32));
                        else
                            WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v831, 64), Vector2_new_ret3);
                        end;

                        WorldSprites.Place(tele, v806 + v.facing * (TILE_SIZE_X * 1.35), v807 + v805 * 0.45, TILE_SIZE_X * 2.5, TILE_SIZE_X * 1.15);
                        WorldSprites.Style(tele, 0, 0.1);
                    elseif v.state == 14 then
                        WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v803 * 32, 64), Vector2_new_ret3);
                        WorldSprites.Place(tele, v.teleX * TILE_SIZE_X, (v.teleY - 0.1) * TILE_SIZE_X, TILE_SIZE_X * 1.85, TILE_SIZE_X * 1.85);
                        WorldSprites.Style(tele, 0, 0.06);
                    elseif v.state == 15 and (v819 == "clockwork_arbiter" or v819 == "tidecaller") then
                        local v832 = v819 == "clockwork_arbiter";
                        local v833;

                        if v832 then
                            v833 = Vector2.new(128, 64);
                        else
                            v833 = Vector2.new(64, 320);
                        end;

                        WorldSprites.Look(tele, u39.ENEMY_FX_SHEET, v833, u39.ENEMY_FX_CELL);
                        WorldSprites.Place(tele, v806, v820, TILE_SIZE_X * 4.6, TILE_SIZE_X * 4.6);
                        WorldSprites.Style(tele, ReducedMotionEnabled and 0 or p799 * (v832 and 60 or -45) % 360, 0.04);
                    elseif v.state == 15 then
                        WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v803 * 32 + 128, 32), Vector2_new_ret3);
                        WorldSprites.Place(tele, v806, v807 + v805 * 0.45, TILE_SIZE_X * 4.5, TILE_SIZE_X * 4.5);
                        WorldSprites.Style(tele, ReducedMotionEnabled and 0 or p799 * 45 % 360, 0.18);
                    elseif v.state == 17 then
                        local v834 = v806 + v817 * (TILE_SIZE_X * 0.6);
                        local v835 = v.teleX * TILE_SIZE_X - v834;
                        local v836 = v.teleY * TILE_SIZE_X - v808;

                        if v817 * v835 <= TILE_SIZE_X * 0.25 then
                            v835 = v817 * (TILE_SIZE_X * 2.4);
                            v836 = 0;
                        end;

                        local math_sqrt_ret = math.sqrt(v835 * v835 + v836 * v836);
                        local math_min_ret = math.min(TILE_SIZE_X * 5, math_sqrt_ret);
                        local math_max_ret = math.max(TILE_SIZE_X * 2.4, math_min_ret);
                        local v837 = 1 / math.max(math_sqrt_ret, 0.001);
                        local math_atan2_ret = math.atan2(v836, v835);
                        local v838 = -math.deg(math_atan2_ret);
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32 + 128, 96), Vector2_new_ret3);
                        WorldSprites.Tint(tele, u39.TELE_CHARGE_TINT);
                        WorldSprites.Place(tele, v834 + v835 * v837 * (math_max_ret * 0.5), v808 + v836 * v837 * (math_max_ret * 0.5), math_max_ret, TILE_SIZE_X * 0.95);
                        WorldSprites.Style(tele, v838, 0.08);
                    elseif v.state == 18 then
                        local v839 = v.bossPhase >= 1;
                        local v840;

                        if v839 then
                            v840 = TILE_SIZE_X * 3.6;
                        else
                            v840 = TILE_SIZE_X * 1.6;
                        end;

                        local v841;

                        if ReducedMotionEnabled then
                            v841 = 1;
                        else
                            local math_sin_ret = math.sin(p799 * 9 + v.phase);
                            v841 = math.abs(math_sin_ret) * 0.1 + 0.94;
                        end;

                        local v842 = v840 * v841;
                        WorldSprites.Look(tele, u5, Vector2.new(v803 * 32, 96), Vector2_new_ret3);
                        local v843;

                        if v839 then
                            v843 = u39.TELE_LEAP_BOSS_TINT;
                        else
                            v843 = u39.TELE_LEAP_MOB_TINT;
                        end;

                        WorldSprites.Tint(tele, v843);
                        WorldSprites.Place(tele, v.teleX * TILE_SIZE_X, (v.teleY - 0.1) * TILE_SIZE_X, v842, v842);
                        WorldSprites.Style(tele, 0, v839 and 0.06 or 0.08);
                    elseif v.state == 19 then
                        local v844 = u39.bossThemeForMob(v);
                        WorldSprites.Look(tele, u39.CINDER_SHEET, Vector2.new(v803 * 32 + 128, 32), Vector2_new_ret3);
                        WorldSprites.Tint(tele, v844.fxColor);
                        WorldSprites.Place(tele, v806, v808 + TILE_SIZE_X * 0.2, TILE_SIZE_X * 4.2, TILE_SIZE_X * 4.2);
                        WorldSprites.Style(tele, ReducedMotionEnabled and 0 or p799 * 60 % 360, 0.12);
                    else
                        local v845;

                        if v.state == 7 then
                            v845 = TILE_SIZE_X * 2.8;
                        else
                            v845 = TILE_SIZE_X * 1.6;
                        end;

                        local v846;

                        if v.state == 7 then
                            v846 = TILE_SIZE_X * 1.05;
                        else
                            v846 = TILE_SIZE_X * 0.72;
                        end;

                        local v847 = v803 * 32 + 128;

                        if v.facing < 0 then
                            WorldSprites.Look(tele, u5, Vector2.new(v847 + 32, 96), Vector2.new(-32, 32));
                        else
                            WorldSprites.Look(tele, u5, Vector2.new(v847, 96), Vector2_new_ret3);
                        end;

                        WorldSprites.Place(tele, v806 + v.facing * (v845 * 0.52), v807 + TILE_SIZE_X * 0.52, v845, v846);
                        WorldSprites.Style(tele, 0, 0.15);
                    end;
                end;
            elseif v.tele then
                local tele = v.tele;

                if tele then
                    WorldSprites.Release(tele);
                end;

                v.tele = nil;
            end;

            if bit32_band_ret == 4 or (bit32_band_ret == 2 or v.state == 8) then
                if not v.badge then
                    v.badge = WorldSprites.Acquire(u9, p801 + 0.14, u39.SHARE_CRITICAL);
                end;

                local badge = v.badge;

                if badge then
                    local v848 = v.state == 8;
                    WorldSprites.Look(badge, u5, Vector2.new(v848 and 96 or 64, 128), Vector2_new_ret3);
                    WorldSprites.Tint(badge, Color3_new_ret);
                    local v849;

                    if v848 then
                        v849 = v806;
                    else
                        v849 = v806 + v.facing * (v805 * 0.44);
                    end;

                    local v850;

                    if v848 then
                        v850 = v807 + v805 + TILE_SIZE_X * 0.45;
                    else
                        v850 = v807 + v805 * 0.55;
                    end;

                    WorldSprites.Place(badge, v849, v850, TILE_SIZE_X * 0.68, TILE_SIZE_X * 0.68);
                    WorldSprites.Style(badge, (not v848 or ReducedMotionEnabled) and 0 or math.sin(p799 * 16) * 8, 0);
                end;
            elseif bit32_band_ret == 5 then
                if not v.badge then
                    v.badge = WorldSprites.Acquire(u9, p801 + 0.14, u39.SHARE_CRITICAL);
                end;

                local badge = v.badge;

                if badge then
                    WorldSprites.Look(badge, u39.CINDER_SHEET, Vector2.new(192, 96), Vector2_new_ret3);
                    WorldSprites.Tint(badge, Color3.fromRGB(238, 118, 255));
                    local v851 = ReducedMotionEnabled and 0 or math.sin(p799 * 5 + v.phase) * TILE_SIZE_X * 0.04;
                    WorldSprites.Place(badge, v806, v807 + v805 + TILE_SIZE_X * 0.68 + v851, TILE_SIZE_X * 0.68, TILE_SIZE_X * 0.68);
                    WorldSprites.Style(badge, ReducedMotionEnabled and 0 or math.sin(p799 * 4 + v.phase) * 8, 0);
                end;
            elseif v.badge then
                local badge = v.badge;

                if badge then
                    WorldSprites.Release(badge);
                end;

                v.badge = nil;
            end;

            if v.hp < 1 or v.sprite > 0 then
                if not v.back then
                    v.back = WorldSprites.Acquire(u8, p801 + 0.14, u39.SHARE_CRITICAL);
                end;

                if not v.fill then
                    v.fill = WorldSprites.Acquire(u8, p801 + 0.14 + 0.005, u39.SHARE_CRITICAL);
                end;

                local math_max_ret = math.max(TILE_SIZE_X * 0.9, v805 * 0.72);
                local v852 = v807 + v805 + TILE_SIZE_X * 0.14;
                local v853 = bit32.btest(v811, 1024) and not v814;

                if v.back then
                    WorldSprites.Look(v.back, u2, Vector2_new_ret, Vector2_new_ret2);

                    if v853 then
                        local v854;

                        if ReducedMotionEnabled then
                            v854 = 0.55;
                        else
                            local math_sin_ret = math.sin(p799 * 6.5 + v.phase);
                            v854 = math.abs(math_sin_ret) * 0.4 + 0.35;
                        end;

                        WorldSprites.Tint(v.back, Color3_fromRGB_ret9:Lerp(Color3.fromRGB(255, 178, 56), v854));
                        WorldSprites.Place(v.back, v806, v852, math_max_ret + TILE_SIZE_X * 0.06, TILE_SIZE_X * 0.17);
                        WorldSprites.Style(v.back, 0, 0.08);
                    else
                        WorldSprites.Tint(v.back, Color3_fromRGB_ret9);
                        WorldSprites.Place(v.back, v806, v852, math_max_ret, TILE_SIZE_X * 0.14);
                        WorldSprites.Style(v.back, 0, 0.18);
                    end;
                end;

                if v.fill then
                    local v855 = math_max_ret * math.clamp(v.hp, 0, 1);
                    local v856 = bit32.btest(v811, 512) and not v814;
                    local v857;

                    if bit32_band_ret == 5 then
                        v857 = Color3.fromRGB(232, 110, 255);
                    elseif v856 then
                        v857 = Color3.fromRGB(232, 118, 214);
                    elseif bit32_band_ret > 0 and (bit32_band_ret ~= 4 and bit32_band_ret ~= 6) then
                        v857 = Color3_fromRGB_ret6;
                    else
                        v857 = Color3_fromRGB_ret8;
                    end;

                    WorldSprites.Look(v.fill, u2, Vector2_new_ret, Vector2_new_ret2);
                    WorldSprites.Tint(v.fill, v857);
                    WorldSprites.Place(v.fill, v806 - math_max_ret / 2 + v855 / 2, v852, math.max(0.01, v855), TILE_SIZE_X * 0.1);
                    WorldSprites.Style(v.fill, 0, 0);
                end;

                if v.tough >= 0 then
                    if not v.tBack then
                        v.tBack = WorldSprites.Acquire(u8, p801 + 0.14, u39.SHARE_CRITICAL);
                    end;

                    if not v.tFill then
                        v.tFill = WorldSprites.Acquire(u8, p801 + 0.14 + 0.005, u39.SHARE_CRITICAL);
                    end;

                    local v858 = v852 + TILE_SIZE_X * 0.13;

                    if v.tBack then
                        WorldSprites.Look(v.tBack, u2, Vector2_new_ret, Vector2_new_ret2);
                        WorldSprites.Tint(v.tBack, Color3_fromRGB_ret9);
                        WorldSprites.Place(v.tBack, v806, v858, math_max_ret, TILE_SIZE_X * 0.08);
                        WorldSprites.Style(v.tBack, 0, 0.2);
                    end;

                    if v.tFill then
                        local v859 = v.state == 16;
                        local v860 = math_max_ret * (v859 and 1 or math.clamp(v.tough, 0, 1));
                        WorldSprites.Look(v.tFill, u2, Vector2_new_ret, Vector2_new_ret2);
                        local v861;

                        if v859 then
                            v861 = u39.TOUGH_BROKEN;
                        else
                            v861 = u39.TOUGH_FILL;
                        end;

                        WorldSprites.Tint(v.tFill, v861);
                        WorldSprites.Place(v.tFill, v806 - math_max_ret / 2 + v860 / 2, v858, math.max(0.01, v860), TILE_SIZE_X * 0.055);
                        local Style = WorldSprites.Style;
                        local tFill = v.tFill;
                        local v862;

                        if v859 then
                            local math_sin_ret = math.sin(p799 * 9);
                            v862 = math.abs(math_sin_ret) * 0.25 + 0.15;
                        else
                            v862 = 0;
                        end;

                        Style(tFill, 0, v862);
                    end;
                elseif v.tBack or v.tFill then
                    local tBack = v.tBack;

                    if tBack then
                        WorldSprites.Release(tBack);
                    end;

                    local tFill = v.tFill;

                    if tFill then
                        WorldSprites.Release(tFill);
                    end;

                    v.tBack = nil;
                    v.tFill = nil;
                end;

                local v863;

                if v.bossPhase >= 1 then
                    v863 = tonumber(u39.bossTick and u39.bossTick.bossElemShield or u11 and u11.bossElemShield) or 0;
                else
                    v863 = 0;
                end;

                if v863 > 0 then
                    if not v.shieldRing then
                        v.shieldRing = WorldSprites.Acquire(u9, p801 + 0.06 + 0.04, u39.SHARE_CRITICAL);
                    end;

                    if v.shieldRing then
                        local v864 = u39.resolveElemKey(u39.bossTick and u39.bossTick.bossElemShieldEl or u11 and u11.bossElemShieldEl) or u39.bossThemeForMob(v).element;
                        local v865 = u39.ElementalReactions.INFO[v864];
                        local v866;

                        if v865 then
                            v866 = Color3_new_ret:Lerp(v865.color, 0.35);
                        else
                            v866 = Color3_new_ret;
                        end;

                        local v867 = ReducedMotionEnabled and 1 or math.sin(p799 * 5) * 0.06 + 0.96;
                        WorldSprites.Look(v.shieldRing, u39.ELEM_FX_SHEET, Vector2.new((((v864 == "Ice" or (v864 == "Nature" or (v864 == "Water" or v864 == "Air"))) and true or v864 == "Earth") and 192 or 128) + v803 * 32, 32), Vector2_new_ret3);
                        WorldSprites.Tint(v.shieldRing, v866);
                        WorldSprites.Place(v.shieldRing, v806, v808, v805 * 1.18 * v867, v805 * 1.18 * v867);
                        WorldSprites.Style(v.shieldRing, ReducedMotionEnabled and 0 or p799 * 35 % 360, 0.1);
                    end;
                elseif v.shieldRing then
                    local shieldRing = v.shieldRing;

                    if shieldRing then
                        WorldSprites.Release(shieldRing);
                    end;

                    v.shieldRing = nil;
                end;

                local bit32_rshift_ret = bit32.rshift(v811, 5);
                local bit32_band_ret2 = bit32.band(bit32_rshift_ret, 15);
                local v868;

                if bit32_band_ret2 > 0 then
                    v868 = u39.ElementalReactions.FromId(bit32_band_ret2);
                else
                    v868 = nil;
                end;

                local v869;

                if v868 then
                    v869 = PetUiKit.IconRect(v868);
                else
                    v869 = nil;
                end;

                if v.auraPip or (v.auraBg or v.auraGlow) then
                    local auraGlow = v.auraGlow;

                    if auraGlow then
                        WorldSprites.Release(auraGlow);
                    end;

                    local auraBg = v.auraBg;

                    if auraBg then
                        WorldSprites.Release(auraBg);
                    end;

                    local auraPip = v.auraPip;

                    if auraPip then
                        WorldSprites.Release(auraPip);
                    end;

                    v.auraGlow = nil;
                    v.auraBg = nil;
                    v.auraPip = nil;
                end;
            end;
        end;
    end;
end;

function u39.scanPetReactions(p870: number) -- Line: 4147
    -- upvalues: u39 (copy), u95 (copy), u11 (ref), u13 (copy), DungeonConfig (copy)
    if p870 - (u39.lastReactScan or 0) < 0.1 then
        return;
    end;

    u39.lastReactScan = p870;
    local UpdatePetReactions = u95.UpdatePetReactions;

    if typeof(UpdatePetReactions) ~= "function" then
        return;
    end;

    local petTeam = u39.petTeam;

    if typeof(petTeam) ~= "table" or (#petTeam == 0 or (u11 == nil or u11.phase ~= "fight")) then
        u39.petReactions = nil;

        if u39.lastReactSig ~= "" then
            u39.lastReactSig = "";
            UpdatePetReactions(u95, nil);
        end;

        return;
    end;

    local v871 = {};
    local v872 = {};

    for _, v in pairs(u13) do
        if v.hp > 0 then
            local bit32_rshift_ret = bit32.rshift(v.flag or 0, 5);
            local bit32_band_ret = bit32.band(bit32_rshift_ret, 15);

            if bit32_band_ret > 0 then
                local v873 = u39.ElementalReactions.FromId(bit32_band_ret);

                if v873 and not v871[v873] then
                    v871[v873] = true;
                    table.insert(v872, v873);
                end;
            end;
        end;
    end;

    if #v872 == 0 then
        u39.petReactions = nil;

        if u39.lastReactSig ~= "" then
            u39.lastReactSig = "";
            UpdatePetReactions(u95, nil);
        end;

        return;
    end;

    table.sort(v872);
    local v874 = {};
    local v875 = {};

    for i, v in ipairs(petTeam) do
        local v876;

        if typeof(v) == "table" and typeof(v.element) == "string" then
            v876 = v.element;
        else
            v876 = nil;
        end;

        if v876 and v876 ~= "" then
            local v877 = i;

            for _, v2 in ipairs(v872) do
                local v878 = DungeonConfig.BestReactionForAura(v2, v876);

                if v878 then
                    v874[v877] = v878;
                    local v879 = tostring(v877) .. ":" .. v878.key;
                    table.insert(v875, v879);
                    break;
                end;
            end;
        end;
    end;

    local table_concat_ret = table.concat(v875, "|");
    local v880;

    if table_concat_ret == "" then
        v880 = nil;
    else
        v880 = v874;
    end;

    u39.petReactions = v880;

    if table_concat_ret ~= u39.lastReactSig then
        u39.lastReactSig = table_concat_ret;

        if table_concat_ret == "" then
            v874 = nil;
        end;

        UpdatePetReactions(u95, v874);
    end;
end;

local u881 = {
    [0] = {
        u = 0,
        v = 0,
        w = 0.85,
        h = 0.85,
        aim = true
    },
    [1] = {
        u = 192,
        v = 0,
        w = 1.15,
        h = 0.85,
        aim = true
    },
    [2] = {
        u = 64,
        v = 32,
        w = 1.25,
        h = 1.15,
        aim = false
    },
    [3] = {
        u = 128,
        v = 0,
        w = 1.05,
        h = 0.72,
        aim = true
    },
    [4] = {
        u = 64,
        v = 0,
        w = 0.9,
        h = 0.9,
        aim = true
    },
    [5] = {
        u = 0,
        v = 32,
        w = 1.25,
        h = 0.9,
        aim = true
    },
    [6] = {
        u = 192,
        v = 32,
        w = 0.8,
        h = 0.8,
        aim = true
    },
    [7] = {
        u = 0,
        v = 0,
        w = 1,
        h = 0.85,
        aim = true,
        sheet = u39.CINDER_SHEET
    },
    [8] = {
        u = 64,
        v = 0,
        w = 1.25,
        h = 1.25,
        aim = true,
        sheet = u39.CINDER_SHEET
    },
    [9] = {
        u = 128,
        v = 0,
        w = 1.35,
        h = 1.2,
        aim = false,
        sheet = u39.CINDER_SHEET
    },
    [10] = {
        u = 192,
        v = 0,
        w = 0.98,
        h = 0.98,
        aim = true,
        sheet = u39.CINDER_SHEET
    },
    [11] = {
        u = 0,
        v = 0,
        w = 1.25,
        h = 0.85,
        aim = true,
        sheet = u39.ELEM_FX_SHEET
    },
    [12] = {
        u = 64,
        v = 0,
        w = 1.35,
        h = 1.15,
        aim = false,
        sheet = u39.ELEM_FX_SHEET
    },
    [13] = {
        u = 128,
        v = 0,
        w = 0.95,
        h = 0.95,
        aim = true,
        sheet = u39.ELEM_FX_SHEET
    },
    [14] = {
        u = 128,
        v = 0,
        w = 1.04,
        h = 1.04,
        aim = false,
        large = true,
        spin = 180,
        sheet = u39.ENEMY_FX_SHEET
    },
    [15] = {
        u = 128,
        v = 64,
        w = 1.1,
        h = 1.1,
        aim = true,
        sheet = u39.ELEM_FX_SHEET,
        tint = u39.TIDE_TINT
    },
    [16] = {
        u = 128,
        v = 96,
        w = 1.1,
        h = 0.94,
        aim = true,
        sheet = u39.ELEM_FX_SHEET,
        tint = Color3.fromRGB(242, 176, 255)
    },
    [17] = {
        u = 192,
        v = 320,
        w = 1.42,
        h = 1.45,
        aim = false,
        large = true,
        sheet = u39.ENEMY_FX_SHEET
    }
};

local function drawShotsAndHazards(p882: number, p883: number, p884: number) -- Line: 4232
    -- upvalues: GuiService (copy), u14 (copy), WorldSprites (copy), u9 (copy), u39 (copy), u881 (copy), Vector2_new_ret3 (copy), u5 (copy), Color3_new_ret (copy), TILE_SIZE_X (copy), u15 (copy)
    local v885 = 1 - math.exp(p883 * -33);
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v886 = ReducedMotionEnabled and 0 or math.floor(p882 * 9) % 2;

    for _, v in pairs(u14) do
        local x = v.x;
        local y = v.y;
        v.x = v.x + (v.tx - v.x) * v885;
        v.y = v.y + (v.ty - v.y) * v885;
        local v887 = v.x - x;
        local v888 = v.y - y;

        if math.abs(v887) + math.abs(v888) > 0.001 then
            v.vx = v887;
            v.vy = v888;
        end;

        if not v.art then
            v.art = WorldSprites.Acquire(u9, p884 + 0.16, u39.SHARE_CRITICAL);
        end;

        local art = v.art;

        if art then
            local v889 = u881[v.kind] or u881[0];
            local v890;

            if v889.large then
                v890 = u39.ENEMY_FX_CELL;
            else
                v890 = Vector2_new_ret3;
            end;

            local v891;

            if v889.large then
                v891 = v889.u;
            else
                v891 = v889.u + v886 * 32;
            end;

            local v892;

            if v889.aim then
                local math_atan2_ret = math.atan2(v.vy, v.vx);
                v892 = -math.deg(math_atan2_ret);
            else
                v892 = (not v889.spin or ReducedMotionEnabled) and 0 or p882 * v889.spin % 360;
            end;

            if v889.aim or v.vx >= 0 then
                WorldSprites.Look(art, v889.sheet or u5, Vector2.new(v891, v889.v), v890);
            else
                WorldSprites.Look(art, v889.sheet or u5, Vector2.new(v891 + v890.X, v889.v), Vector2.new(-v890.X, v890.Y));
            end;

            WorldSprites.Tint(art, v889.tint or Color3_new_ret);
            WorldSprites.Place(art, v.x * TILE_SIZE_X, v.y * TILE_SIZE_X, TILE_SIZE_X * v889.w, TILE_SIZE_X * v889.h);
            WorldSprites.Style(art, v892, 0);
        end;

        if not (v.kind ~= 3 and (v.kind ~= 8 and v.kind ~= 16) or v.landX == 0 and v.landY == 0) then
            if not v.mark then
                v.mark = WorldSprites.Acquire(u9, p884 + 0.06 + 0.01, u39.SHARE_CRITICAL);
            end;

            if v.mark then
                local v893;

                if v.kind == 8 then
                    v893 = u39.CINDER_SHEET;
                else
                    v893 = u5;
                end;

                local v894;

                if v.kind == 8 then
                    v894 = TILE_SIZE_X * 1.75;
                else
                    v894 = TILE_SIZE_X * 1.35;
                end;

                WorldSprites.Look(v.mark, v893, Vector2.new(v886 * 32, v.kind == 8 and 64 or 96), Vector2_new_ret3);
                WorldSprites.Tint(v.mark, Color3_new_ret);
                WorldSprites.Place(v.mark, v.landX * TILE_SIZE_X, (v.landY - 0.15) * TILE_SIZE_X, v894, v894);
                WorldSprites.Style(v.mark, 0, 0.08);
            end;
        end;
    end;

    for _, v in pairs(u15) do
        if not v.ring then
            v.ring = WorldSprites.Acquire(u9, p884 + 0.06 + 0.02, u39.SHARE_CRITICAL);
        end;

        if v.ring then
            if v.kind == 1 then
                local v895 = v.radius * 2 * TILE_SIZE_X;
                WorldSprites.Look(v.ring, u5, Vector2.new(v886 * 32 + 128, 32), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.2) * TILE_SIZE_X, v895, TILE_SIZE_X * 1.05);
                WorldSprites.Style(v.ring, 0, v.prog <= 0.8 and 0.05 or (v.prog - 0.8) * 4.5);
            elseif v.kind == 2 then
                local v896 = v.radius * 2.1 * TILE_SIZE_X;
                WorldSprites.Look(v.ring, u39.CINDER_SHEET, Vector2.new(v886 * 32, 32), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.2) * TILE_SIZE_X, v896, TILE_SIZE_X * 1.15);
                WorldSprites.Style(v.ring, 0, v.prog <= 0.82 and 0.04 or (v.prog - 0.82) * 5);
            elseif v.kind == 3 then
                local v897 = v.radius * 2 * TILE_SIZE_X * (v.prog * 0.45 + 0.55);
                WorldSprites.Look(v.ring, u39.CINDER_SHEET, Vector2.new(v886 * 32 + 128, 32), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, v.y * TILE_SIZE_X, v897, v897);
                WorldSprites.Style(v.ring, 0, 0.1 - v.prog * 0.08);
            elseif v.kind == 4 then
                local v898 = v.radius * 2 * TILE_SIZE_X * (v.prog * 0.45 + 0.55);
                WorldSprites.Look(v.ring, u5, Vector2.new(v886 * 32 + 192, 96), Vector2_new_ret3);
                local Tint = WorldSprites.Tint;
                local ring = v.ring;
                local v899;

                if v886 == 0 then
                    v899 = Color3.fromRGB(190, 255, 118);
                else
                    v899 = Color3.fromRGB(224, 118, 255);
                end;

                Tint(ring, v899);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, v.y * TILE_SIZE_X, v898, v898);
                WorldSprites.Style(v.ring, 0, (math.clamp(0.12 - v.prog * 0.1, 0, 1)));
            elseif v.kind == 5 then
                local v900;

                if ReducedMotionEnabled then
                    v900 = 1;
                else
                    local math_sin_ret = math.sin(p882 * (v.prog * 8 + 6));
                    v900 = math.abs(math_sin_ret) * 0.18 + 0.9;
                end;

                local v901 = TILE_SIZE_X * (v.prog * 0.3 + 1) * v900;
                WorldSprites.Look(v.ring, u39.ELEM_FX_SHEET, Vector2.new(v886 * 32 + 192, 0), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.35) * TILE_SIZE_X, v901, v901);
                WorldSprites.Style(v.ring, 0, 0.04);
            elseif v.kind == 6 then
                local v902 = v.radius * 2.1 * TILE_SIZE_X;
                WorldSprites.Look(v.ring, u39.ELEM_FX_SHEET, Vector2.new(v886 * 32, 32), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.2) * TILE_SIZE_X, v902, TILE_SIZE_X * 1.15);
                WorldSprites.Style(v.ring, 0, v.prog <= 0.82 and 0.05 or (v.prog - 0.82) * 5);
            elseif v.kind == 7 then
                local v903 = v.radius * 2.1 * TILE_SIZE_X;
                WorldSprites.Look(v.ring, u39.ELEM_FX_SHEET, Vector2.new(v886 * 32 + 64, 32), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.2) * TILE_SIZE_X, v903, TILE_SIZE_X * 1.15);
                WorldSprites.Style(v.ring, 0, v.prog <= 0.82 and 0.05 or (v.prog - 0.82) * 5);
            elseif v.kind == 8 then
                local v904;

                if ReducedMotionEnabled then
                    v904 = 1;
                else
                    local math_sin_ret = math.sin(p882 * 5.2 + v.uid);
                    v904 = math.abs(math_sin_ret) * 0.14 + 0.94;
                end;

                local v905 = ReducedMotionEnabled and 0 or math.sin(p882 * 4.5 + v.uid) * 0.12;
                local v906 = TILE_SIZE_X * 0.92 * v904;
                local v907 = v.prog > 0.75 and (math.floor(p882 * 10) % 2 == 0 and 0.55 or 0.08) or 0.04;
                WorldSprites.Look(v.ring, u39.UI_ICON_SHEET, Vector2.new(0, 0), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3.fromRGB(255, 118, 148));
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, (v.y + 0.42 + v905) * TILE_SIZE_X, v906, v906);
                WorldSprites.Style(v.ring, 0, v907);
            else
                local v908 = v.radius * 2 * TILE_SIZE_X * (v.prog * 0.45 + 0.55);
                WorldSprites.Look(v.ring, u5, Vector2.new(v886 * 32 + 192, 96), Vector2_new_ret3);
                WorldSprites.Tint(v.ring, Color3_new_ret);
                WorldSprites.Place(v.ring, v.x * TILE_SIZE_X, v.y * TILE_SIZE_X, v908, v908);
                WorldSprites.Style(v.ring, 0, 0.12 - v.prog * 0.1);
            end;
        end;
    end;
end;

local u909 = {
    hitSpark = {
        u = 0,
        v = 64
    },
    critBurst = {
        u = 64,
        v = 64
    },
    block = {
        u = 128,
        v = 64
    },
    slimeSplit = {
        u = 192,
        v = 64
    },
    frostShatter = {
        u = 64,
        v = 160
    },
    mimic = {
        u = 128,
        v = 160
    },
    heal = {
        u = 192,
        v = 160
    },
    firePillar = {
        u = 64,
        v = 32,
        cinder = true
    },
    fireBlast = {
        u = 128,
        v = 64,
        cinder = true
    },
    fireBlinkPoof = {
        u = 192,
        v = 64,
        cinder = true
    },
    burnSparks = {
        u = 0,
        v = 96,
        cinder = true
    },
    vaultSparkle = {
        u = 64,
        v = 96,
        cinder = true
    },
    shrineBurst = {
        u = 128,
        v = 96,
        cinder = true
    },
    ambushCrest = {
        u = 192,
        v = 96,
        cinder = true
    },
    summonCast = {
        u = 64,
        v = 96,
        tint = u39.BURST_SUMMON_FROST_TINT
    },
    summonCastFire = {
        u = 192,
        v = 32,
        cinder = true,
        tint = u39.BURST_SUMMON_CINDER_TINT
    },
    chargeImpact = {
        u = 128,
        v = 64,
        tint = u39.BURST_CHARGE_TINT
    },
    elemShieldBreak = {
        u = 0,
        v = 64,
        elem = true
    },
    altarHit = {
        u = 64,
        v = 64,
        elem = true
    },
    altarBurst = {
        u = 64,
        v = 64,
        elem = true
    },
    petBurst = {
        u = 128,
        v = 64,
        elem = true
    },
    crystallizeHalo = {
        u = 192,
        v = 64,
        elem = true
    },
    overloadNova = {
        u = 0,
        v = 96,
        elem = true
    },
    quantumSingul = {
        u = 64,
        v = 96,
        elem = true
    }
};

local function drawFx(p910: number, p911: number, p912: number) -- Line: 4379
    -- upvalues: u17 (copy), WorldSprites (copy), u9 (copy), u39 (copy), u5 (copy), Vector2_new_ret3 (copy), Color3_new_ret (copy), TILE_SIZE_X (copy), u4 (copy), u18 (copy), u909 (copy), spawnBurst (copy), Color3_fromRGB_ret6 (copy), LocalPlayer (copy), u16 (copy), u11 (ref), u20 (copy), GuiService (copy)
    local v913 = math.floor(p910 * 8) % 2;

    for i = #u17, 1, -1 do
        local v914 = u17[i];
        local v915 = p910 - v914.born;
        local v916;

        if v915 < 0 then
            v916 = i;
        else
            local v917 = v914.step == 99 and 0.28 or 0.18;

            if v917 < v915 then
                local art = v914.art;

                if art then
                    WorldSprites.Release(art);
                end;

                table.remove(u17, i);
                v916 = i;
            else
                if not v914.art then
                    v914.art = WorldSprites.Acquire(u9, p912 + 0.16 + 0.02, u39.SHARE_FX);
                end;

                if v914.art then
                    local v918 = v915 / v917;

                    if v914.step == 99 then
                        local v919 = v918 < 0.5 and 0 or 32;

                        if v914.dir < 0 then
                            WorldSprites.Look(v914.art, u5, Vector2.new(v919 + 32, 160), Vector2.new(-32, 32));
                        else
                            WorldSprites.Look(v914.art, u5, Vector2.new(v919, 160), Vector2_new_ret3);
                        end;

                        WorldSprites.Tint(v914.art, Color3_new_ret);
                        WorldSprites.Place(v914.art, v914.x * TILE_SIZE_X, v914.y * TILE_SIZE_X, TILE_SIZE_X * 1.45, TILE_SIZE_X * 1.45);
                        WorldSprites.Style(v914.art, 0, v918 * 0.72 + 0.22);
                        v916 = i;
                    else
                        local v920 = math.clamp((v914.step or 1) - 1, 0, 2) * 48;

                        if v914.dir < 0 then
                            WorldSprites.Look(v914.art, u4, Vector2.new(v920 + 48, 0), Vector2.new(-48, 32));
                        else
                            WorldSprites.Look(v914.art, u4, Vector2.new(v920, 0), Vector2.new(48, 32));
                        end;

                        local v921 = TILE_SIZE_X * (v914.step == 3 and 2.6 or 2);
                        local v922 = TILE_SIZE_X * (v914.step == 3 and 1.75 or 1.35);
                        WorldSprites.Tint(v914.art, Color3_new_ret);
                        WorldSprites.Place(v914.art, v914.x * TILE_SIZE_X, v914.y * TILE_SIZE_X, v921 * (v918 * 0.25 + 0.85), v922);
                        WorldSprites.Style(v914.art, 0, v918 * 0.72);
                        v916 = i;
                    end;
                else
                    v916 = i;
                end;
            end;
        end;
    end;

    for i = #u18, 1, -1 do
        local v923 = u18[i];
        local v924 = p910 - v923.born;
        local v925;

        if v923.life < v924 then
            local art = v923.art;

            if art then
                WorldSprites.Release(art);
            end;

            table.remove(u18, i);
            v925 = i;
        else
            if not v923.art then
                v923.art = WorldSprites.Acquire(u9, p912 + 0.16 + 0.04, u39.SHARE_FX);
            end;

            if v923.art then
                local v926 = v924 / v923.life;
                local v927 = u909[v923.kind] or u909.hitSpark;
                local v928;

                if v927.elem then
                    v928 = u39.ELEM_FX_SHEET;
                elseif v927.cinder then
                    v928 = u39.CINDER_SHEET;
                else
                    v928 = u5;
                end;

                local v929 = v927.u + (v926 < 0.45 and 0 or 1) * 32;

                if v923.dir < 0 then
                    WorldSprites.Look(v923.art, v928, Vector2.new(v929 + 32, v927.v), Vector2.new(-32, 32));
                else
                    WorldSprites.Look(v923.art, v928, Vector2.new(v929, v927.v), Vector2_new_ret3);
                end;

                local v930 = v923.size * (v926 * 0.45 + 0.85);
                local v931 = v923.kind ~= "heal" and v923.kind ~= "mimic" and 0 or v926 * 0.6;
                WorldSprites.Tint(v923.art, v923.tint or (v927.tint or Color3_new_ret));
                WorldSprites.Place(v923.art, v923.x * TILE_SIZE_X, (v923.y + v931) * TILE_SIZE_X, TILE_SIZE_X * v930, TILE_SIZE_X * v930);
                WorldSprites.Style(v923.art, 0, (math.max(0, (v926 - 0.55) * 2.1)));
                v925 = i;
            else
                v925 = i;
            end;
        end;
    end;

    for i = #u39.customFx, 1, -1 do
        local v932 = u39.customFx[i];
        local v933 = p910 - v932.born;
        local v934;

        if v933 < 0 then
            v934 = i;
        elseif v932.life <= v933 then
            local art = v932.art;

            if art then
                WorldSprites.Release(art);
            end;

            if v932.kind == "scepterOrb" and v932.burst then
                spawnBurst(v932.heavy and "shrineBurst" or "critBurst", v932.x1, v932.y1, 1, 0.3, v932.heavy and 1.55 or 1.05);
            end;

            table.remove(u39.customFx, i);
            v934 = i;
        else
            if not v932.art then
                v932.art = WorldSprites.Acquire(u9, p912 + 0.16 + 0.05, u39.SHARE_FX);
            end;

            if v932.art then
                local v935 = v933 / v932.life;

                if v932.kind == "scepterOrb" then
                    local v936 = v932.x0 + (v932.x1 - v932.x0) * v935;
                    local v937 = v932.y0 + (v932.y1 - v932.y0) * v935;
                    local v938 = math.floor(p910 * 16) % 2 * 32;
                    WorldSprites.Look(v932.art, u5, Vector2.new(v938 + 64, 0), Vector2_new_ret3);
                    local v939;

                    if v932.heavy then
                        v939 = u39.SCEPTER_FLASH;
                    else
                        v939 = Color3_new_ret;
                    end;

                    WorldSprites.Tint(v932.art, v939);
                    local v940 = TILE_SIZE_X * (v932.heavy and 1.35 or 1) * (math.sin(v935 * 3.141592653589793) * 0.25 + 0.9);
                    WorldSprites.Place(v932.art, v936 * TILE_SIZE_X, v937 * TILE_SIZE_X, v940, v940);
                    WorldSprites.Style(v932.art, v933 * 420, v935 <= 0.85 and 0 or (v935 - 0.85) * 6);
                    v934 = i;
                elseif v932.kind == "scepterRift" then
                    local v941 = TILE_SIZE_X * (v932.size or 1.6) * (math.sin(v935 * 3.141592653589793) * 0.45 + 0.65);
                    WorldSprites.Look(v932.art, u5, Vector2.new(v913 * 32 + 192, 96), Vector2_new_ret3);
                    WorldSprites.Tint(v932.art, u39.SCEPTER_INK);
                    WorldSprites.Place(v932.art, v932.x0 * TILE_SIZE_X, v932.y0 * TILE_SIZE_X, v941, v941);
                    WorldSprites.Style(v932.art, v933 * 260, (math.clamp((v935 - 0.55) * 2.2, 0.08, 1)));
                    v934 = i;
                elseif v932.kind == "scytheSlash" then
                    local math_floor_ret = math.floor(v935 * 8);
                    local v942 = math.clamp(math_floor_ret, 0, 7) * 64;

                    if (v932.dir or 1) < 0 then
                        WorldSprites.Look(v932.art, u39.SCYTHE_FX, Vector2.new(v942 + 64, 0), Vector2.new(-64, 64));
                    else
                        WorldSprites.Look(v932.art, u39.SCYTHE_FX, Vector2.new(v942, 0), Vector2.new(64, 64));
                    end;

                    WorldSprites.Tint(v932.art, Color3_new_ret);
                    WorldSprites.Place(v932.art, v932.x0 * TILE_SIZE_X, v932.y0 * TILE_SIZE_X, TILE_SIZE_X * (v932.w or 3.4) * (0.88 + 0.22 * v935), TILE_SIZE_X * (v932.h or 2.6));
                    WorldSprites.Style(v932.art, 0, v935 <= 0.65 and 0 or (v935 - 0.65) * 2.6);
                    v934 = i;
                elseif v932.kind == "scytheHit" then
                    local math_floor_ret = math.floor(v935 * 8);
                    local math_clamp_ret = math.clamp(math_floor_ret, 0, 7);
                    WorldSprites.Look(v932.art, u39.SCYTHE_FX, Vector2.new(math_clamp_ret * 64, v932.heavy and 320 or 256), Vector2.new(64, 64));
                    WorldSprites.Tint(v932.art, Color3_new_ret);
                    local v943 = TILE_SIZE_X * (v932.size or 2.1);
                    WorldSprites.Place(v932.art, v932.x0 * TILE_SIZE_X, v932.y0 * TILE_SIZE_X, v943, v943);
                    WorldSprites.Style(v932.art, 0, v935 <= 0.7 and 0 or (v935 - 0.7) * 3);
                    v934 = i;
                elseif v932.kind == "scytheRing" then
                    local v944 = TILE_SIZE_X * (v932.size or 5.5) * (0.45 + 0.65 * v935);
                    WorldSprites.Look(v932.art, u5, Vector2.new(v913 * 32 + 192, 96), Vector2_new_ret3);
                    WorldSprites.Tint(v932.art, u39.SCYTHE_FLASH);
                    WorldSprites.Place(v932.art, v932.x0 * TILE_SIZE_X, v932.y0 * TILE_SIZE_X, v944, v944);
                    WorldSprites.Style(v932.art, -v933 * 300, (math.clamp(0.15 + v935 * 0.85, 0, 1)));
                    v934 = i;
                elseif v932.kind == "elemBolt" then
                    local v945 = v932.x0 + (v932.x1 - v932.x0) * v935;
                    local v946 = math.sin(v935 * 3.141592653589793) * (v932.arc or 0.65);
                    local v947 = v932.y0 + (v932.y1 - v932.y0) * v935 + v946;
                    local v948 = math.floor(p910 * 16) % 2 * 32;
                    WorldSprites.Look(v932.art, u5, Vector2.new(v948, 128), Vector2_new_ret3);
                    WorldSprites.Tint(v932.art, v932.tint or Color3_new_ret);
                    local v949 = TILE_SIZE_X * (v932.size or 0.95) * (math.sin(v935 * 3.141592653589793) * 0.3 + 0.85);
                    WorldSprites.Place(v932.art, v945 * TILE_SIZE_X, v947 * TILE_SIZE_X, v949, v949);
                    WorldSprites.Style(v932.art, v933 * 460, v935 <= 0.82 and 0 or (v935 - 0.82) * 5.2);
                    v934 = i;
                elseif v932.kind == "reactionRing" then
                    local v950 = TILE_SIZE_X * (v932.size or 3.2) * (0.35 + 0.8 * v935);
                    WorldSprites.Look(v932.art, u5, Vector2.new(v913 * 32 + 192, 96), Vector2_new_ret3);
                    WorldSprites.Tint(v932.art, v932.tint or Color3_fromRGB_ret6);
                    WorldSprites.Place(v932.art, v932.x0 * TILE_SIZE_X, v932.y0 * TILE_SIZE_X, v950, v950);
                    WorldSprites.Style(v932.art, v933 * 260, (math.clamp(0.1 + v935 * 0.9, 0, 1)));
                    v934 = i;
                else
                    v934 = i;
                end;
            else
                v934 = i;
            end;
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v951, v952;

    if Character then
        v951 = Character.Position.X / TILE_SIZE_X;
        v952 = Character.Position.Y / TILE_SIZE_X;
    else
        v951 = nil;
        v952 = nil;
    end;

    for i = #u16, 1, -1 do
        local v953 = u16[i];
        local v954;

        if p910 - v953.born > 0.7 or not (v951 and v952) then
            local art = v953.art;

            if art then
                WorldSprites.Release(art);
            end;

            table.remove(u16, i);
            v954 = i;
        else
            v953.x = v953.x + (v951 - v953.x) * math.min(1, p911 * 8.5);
            v953.y = v953.y + (v952 - v953.y) * math.min(1, p911 * 8.5);

            if not v953.art then
                v953.art = WorldSprites.Acquire(u9, p912 + 0.16 + 0.03, u39.SHARE_FX);
            end;

            if v953.art then
                WorldSprites.Look(v953.art, u5, Vector2.new(v913 * 32, 128), Vector2_new_ret3);
                WorldSprites.Tint(v953.art, Color3_new_ret);
                WorldSprites.Place(v953.art, v953.x * TILE_SIZE_X, v953.y * TILE_SIZE_X, TILE_SIZE_X * 0.85, TILE_SIZE_X * 0.85);
                WorldSprites.Style(v953.art, 0, 0);
                v954 = i;
            else
                v954 = i;
            end;
        end;
    end;

    local v955 = {};

    if u11 and typeof(u11.party) == "table" then
        for _, v in ipairs(u11.party) do
            if v.status == "downed" then
                v955[v.userId] = true;
                local v956 = u20[v.userId];

                if not v956 then
                    v956 = WorldSprites.Acquire(u9, p912 + 0.06 + 0.03, u39.SHARE_CRITICAL);
                    u20[v.userId] = v956;
                end;

                if v956 then
                    local v957 = math.sin(p910 * 6) * 0.08 + 1;
                    WorldSprites.Look(v956, u5, Vector2.new((v.reviveProg or 0) > 0 and 160 or 128, 128), Vector2_new_ret3);
                    WorldSprites.Tint(v956, Color3_new_ret);
                    WorldSprites.Place(v956, (v.downedX or 0) * TILE_SIZE_X, ((v.downedY or 0) - 0.15) * TILE_SIZE_X, TILE_SIZE_X * 3.2 * v957, TILE_SIZE_X * 1.45 * v957);
                    WorldSprites.Style(v956, 0, 0.12);
                end;
            end;
        end;
    end;

    for i, v in pairs(u20) do
        if not v955[i] then
            if v then
                WorldSprites.Release(v);
            end;

            u20[i] = nil;
        end;
    end;

    local v958 = u11 and u11.altar;

    if typeof(v958) == "table" and (typeof(v958.x) == "number" and typeof(v958.y) == "number") then
        if not u39.altarSprite then
            u39.altarSprite = WorldSprites.Acquire(u9, p912 + 0.06 + 0.04, u39.SHARE_CRITICAL);
        end;

        if u39.altarSprite then
            local v959 = u39.resolveElemKey(v958.firstEl);
            local v960;

            if v959 then
                v960 = u39.ElementalReactions.INFO[v959];
            else
                v960 = nil;
            end;

            local v961;

            if v960 then
                v961 = Color3_new_ret:Lerp(v960.color, 0.45);
            else
                v961 = Color3_new_ret;
            end;

            local v962 = GuiService.ReducedMotionEnabled and 0 or math.sin(p910 * 3.5) * TILE_SIZE_X * 0.08;
            WorldSprites.Look(u39.altarSprite, u39.ELEM_FX_SHEET, Vector2.new(v913 * 32 + 64, 64), Vector2_new_ret3);
            WorldSprites.Tint(u39.altarSprite, v961);
            WorldSprites.Place(u39.altarSprite, v958.x * TILE_SIZE_X, (v958.y + 0.45) * TILE_SIZE_X + v962, TILE_SIZE_X * 1.45, TILE_SIZE_X * 1.45);
            WorldSprites.Style(u39.altarSprite, 0, 0);
        end;
    elseif u39.altarSprite then
        local altarSprite = u39.altarSprite;

        if altarSprite then
            WorldSprites.Release(altarSprite);
        end;

        u39.altarSprite = nil;
    end;
end;

local u963, v964 = boxShell(ScreenGui, "EnemyGuide", Color3_fromRGB_ret4, 0.04, 3);
u963:SetAttribute("WinterCap", false);
u963.Size = UDim2.fromOffset(68, 36);
u963.Visible = false;
u963.Interactable = false;
u39.enemyGuide = u963;
local u965 = lbl(v964, "Tiles", "", 13, Color3_new_ret, 4, "title");
u965.Size = UDim2.fromOffset(29, 18);
u965.TextXAlignment = Enum.TextXAlignment.Center;
local ImageLabel6 = Instance.new("ImageLabel");
ImageLabel6.Name = "Direction";
ImageLabel6.BackgroundTransparency = 1;
ImageLabel6.ImageColor3 = Color3_fromRGB_ret6;
ImageLabel6.ImageRectSize = Vector2.new(136, 96);
ImageLabel6.ResampleMode = Enum.ResamplerMode.Pixelated;
ImageLabel6.Size = UDim2.fromOffset(20, 14);
ImageLabel6.ZIndex = 4;
ImageLabel6.Parent = v964;

local function nearestOffscreen(p966: number, p967: number, p968: boolean) -- Line: 4627
    -- upvalues: u13 (copy), DungeonConfig (copy)
    local v969 = (1 / 0);
    local v970 = nil;

    for _, v in pairs(u13) do
        if v.sprite >= 0 or p968 and v.sprite == -(DungeonConfig.MOBS.vault_chest.itemSprite or 0) then
            local body = v.body;

            if body and body.shown then
                if math.abs(body.x - 0.5) <= (1 + body.w) * 0.5 and math.abs(body.y - 0.5) <= (1 + body.h) * 0.5 then
                    return nil;
                end;

                local v971 = (v.tx - p966) ^ 2 + (v.ty - p967) ^ 2;

                if v971 < v969 then
                    v970 = v;
                    v969 = v971;
                end;
            end;
        end;
    end;

    return v970;
end;

local function positionGuide(p972: boolean, p973: userdata?, p974: userdata?) -- Line: 4645
    -- upvalues: DungeonUiScale (copy), ScreenGui (copy), PlayerGui (copy), u11 (ref), u39 (copy)
    local v975 = DungeonUiScale.View(ScreenGui);
    local u976 = DungeonUiScale.Of(ScreenGui);
    local v977;

    if p974 then
        v977 = p974:GetAttribute("HudRailLeft");
    else
        v977 = p974;
    end;

    if p974 then
        p974 = p974:GetAttribute("HudColumnBottom");
    end;

    local v978;

    if typeof(v977) == "number" and v977 > 0 then
        v978 = math.min(v975.X, v977 / u976);
    else
        v978 = v975.X;
    end;

    local v979;

    if typeof(p974) == "number" then
        v979 = p974 / u976;
    else
        v979 = v975.Y;
    end;

    local u980 = 6;
    local DungeonHud = PlayerGui:FindFirstChild("DungeonHud");
    local v981 = u11 and u11.party;
    local v982;

    if DungeonHud and (v981 and #v981 > 1) then
        v982 = DungeonHud:FindFirstChild("PartyBars");
    else
        v982 = nil;
    end;

    if DungeonHud then
        DungeonHud = DungeonHud:FindFirstChild("PetPartyHud");
    end;

    local function overlaps(p983: userdata?, p984: number) -- Line: 4657
        -- upvalues: ScreenGui (ref), u976 (copy), u980 (ref)
        if not (p983 and (p983:IsA("GuiObject") and p983.Visible)) then
            return false;
        end;

        local v985 = (p983.AbsolutePosition - ScreenGui.AbsolutePosition) / u976;
        local v986 = p983.AbsoluteSize / u976;
        local v987;

        if u980 < v985.X + v986.X + 6 and (u980 + 68 > v985.X - 6 and p984 < v985.Y + v986.Y + 6) then
            v987 = p984 + 36 > v985.Y - 6;
        else
            v987 = false;
        end;

        return v987;
    end;

    for _, v in ipairs({ 0, -42, 42, -84, 84, -126, 126 }) do
        local v988 = math.round((v975.Y - 36) * 0.5) + v;

        if p972 then
            local v989;

            if v979 + 6 < v988 then
                v989 = v975.X;
            else
                v989 = v978;
            end;

            u980 = v989 - 68 - 6;
        end;

        if v988 >= 92 and (v988 + 36 <= v975.Y - 8 and not (overlaps(DungeonHud, v988) or (overlaps(v982, v988) or p973 and (overlaps(p973:FindFirstChild("MovePad"), v988) or (overlaps(p973:FindFirstChild("Jump"), v988) or (overlaps(p973:FindFirstChild("Down"), v988) or (overlaps(u39.atkBtn, v988) or (overlaps(u39.flaskBtn, v988) or (overlaps(u39.specBtn, v988) or (overlaps(u39.ultBtn, v988) or overlaps(u39.dashBtn, v988))))))))))) and (u980 >= 0 and u980 + 68 <= v975.X) then
            return UDim2.fromOffset(math.round(u980), v988);
        end;
    end;

    return nil;
end;

local u990 = 0;
local u991 = false;

function u39.paintEnemyGuide(p992: number, p993: userdata?) -- Line: 4679
    -- upvalues: u11 (ref), ScreenGui (copy), u39 (copy), u95 (copy), GuiService (copy), PlayerGui (copy), u963 (copy), LocalPlayer (copy), TILE_SIZE_X (copy), nearestOffscreen (copy), u991 (ref), u990 (ref), positionGuide (copy), ImageLabel6 (copy), AssetImages (copy), u965 (copy)
    local v994 = u11;

    if not (ScreenGui.Enabled and (v994 and (v994.phase == "fight" and (v994.status == "alive" and (u39.lastMobTick and (p992 - u39.lastMobTick <= 0.5 and not (u95:IsPopoverOpen() or (GuiService.MenuIsOpen or (PlayerGui:GetAttribute("StoreOpen") or PlayerGui:GetAttribute("DialogVisible")))))))))) then
        u963.Visible = false;

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character.PrimaryPart;
    end;

    local v995, v996;

    if Character then
        v995 = Character.Position.X / TILE_SIZE_X;
        v996 = Character.Position.Y / TILE_SIZE_X;
    else
        v995 = nil;
        v996 = nil;
    end;

    if not (v995 and v996) then
        u963.Visible = false;

        return;
    end;

    local v997 = nearestOffscreen(v995, v996, v994.activeEvent == "vault");

    if not v997 then
        u963.Visible = false;

        return;
    end;

    local v998 = v995 <= v997.tx;

    if u963.Visible and (v998 == u991 and p992 < u990) then
        return;
    end;

    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD and FireflyTopia_HUD:GetAttribute("HudHidden") then
        u963.Visible = false;

        return;
    end;

    local v999 = positionGuide(v998, p993, FireflyTopia_HUD);

    if not v999 then
        u963.Visible = false;

        return;
    end;

    u990 = p992 + 0.1;
    u991 = v998;
    ImageLabel6.Image = AssetImages.Get(v998 and "right_arrow.png" or "left_arrow.png");
    ImageLabel6.Position = UDim2.fromOffset(v998 and 31 or 0, 2);
    u965.Position = UDim2.fromOffset(v998 and 0 or 22, 0);
    local string_format = string.format;
    local math_sqrt_ret = math.sqrt((v997.tx - v995) ^ 2 + (v997.ty - v996) ^ 2);
    local math_round_ret = math.round(math_sqrt_ret);
    u965.Text = string_format("%dt", (math.max(1, math_round_ret)));
    u963.Position = v999;
    u963.Visible = true;
end;

function u39.petBounds() -- Line: 4712
    -- upvalues: PlayerGui (copy), DungeonUiScale (copy), ScreenGui (copy)
    local DungeonHud = PlayerGui:FindFirstChild("DungeonHud");

    if DungeonHud then
        DungeonHud = DungeonHud:FindFirstChild("PetPartyHud");
    end;

    if not (DungeonHud and (DungeonHud:IsA("GuiObject") and DungeonHud.Visible)) then
        return nil;
    end;

    local v1000 = DungeonUiScale.Of(ScreenGui);
    local v1001 = (DungeonHud.AbsolutePosition - ScreenGui.AbsolutePosition) / v1000;

    return Rect.new(v1001, v1001 + DungeonHud.AbsoluteSize / v1000);
end;

local function step() -- Line: 4721
    -- upvalues: u39 (copy), u10 (ref), DungeonConfig (copy), u11 (ref), ScreenGui (copy), PlayerGui (copy), u25 (ref), RunService (copy), TileMath (copy), u18 (copy), u17 (copy), u16 (copy), WorldSprites (copy), u8 (copy), u9 (copy), drawHubSprites (copy), DungeonHudView (copy), drawMobs (copy), drawShotsAndHazards (copy), drawFx (copy), paintHud (copy), isCombatUiBlocked (copy), nearDummy (copy), UserInputService (copy), u31 (ref), triggerAttack (copy), LocalPlayer (copy), DungeonUiScale (copy), u30 (ref), u29 (ref), GuiService (copy), ButtonColors (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret9 (copy), u32 (ref), Color3_fromRGB_ret (copy), Color3_new_ret (copy), u26 (ref)
    local os_clock_ret = os.clock();
    local math_min_ret = math.min(0.1, os_clock_ret - u39.lastStep);
    u39.lastStep = os_clock_ret;
    local v1002 = u10 == DungeonConfig.START_PORTAL.world and true or u10 == DungeonConfig.HUB_WORLD;

    if u11 == nil and not v1002 then
        ScreenGui.Enabled = false;
        u39.clearCombatPresses();
        u39.setDungeonCombatInput(false);
        local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

        if FireflyTopia_HUD then
            if u39.touchCombatHud ~= FireflyTopia_HUD or u39.touchCombatAttr ~= false then
                u39.touchCombatHud = FireflyTopia_HUD;
                u39.touchCombatAttr = false;
                FireflyTopia_HUD:SetAttribute("DungeonTouchCombat", nil);
            end;
        else
            u39.touchCombatHud = nil;
            u39.touchCombatAttr = false;
        end;

        if u25 then
            u25 = false;
            RunService:UnbindFromRenderStep("DungeonPresentation");
        end;

        return;
    end;

    local v1003 = TileMath.PlaneZ();

    if u11 ~= nil or (#u18 > 0 or (#u17 > 0 or (#u16 > 0 or #u39.customFx > 0))) then
        WorldSprites.Fit(u8);
        WorldSprites.Fit(u9);
    end;

    if v1002 then
        drawHubSprites(os_clock_ret, v1003);

        if u39.hubCountdownLbl and (u39.hubCountdownLbl.Parent and (u39.hubSeasonEndsAt > 0 and u39.nextHubTick <= os_clock_ret)) then
            u39.nextHubTick = os_clock_ret + 1;
            local v1004 = DungeonHudView.FormatSeasonCountdown(u39.hubSeasonEndsAt);

            if v1004 ~= "" then
                u39.hubCountdownLbl.Text = v1004;
            end;
        end;
    end;

    if u11 == nil then
        if u39.lobbyTagFolder ~= nil or #u39.lobbySprites > 0 then
            u39.clearLobbyVisuals();
        end;

        drawFx(os_clock_ret, math_min_ret, v1003);
    else
        u39.drawLobbySprites(os_clock_ret, v1003);
        drawMobs(os_clock_ret, math_min_ret, v1003);
        u39.scanPetReactions(os_clock_ret);
        drawShotsAndHazards(os_clock_ret, math_min_ret, v1003);
        drawFx(os_clock_ret, math_min_ret, v1003);
        paintHud(os_clock_ret);
    end;

    local v1005 = isCombatUiBlocked();
    local v1006 = (u11 ~= nil and (u11.phase == "fight" and u11.status == "alive") and true or nearDummy()) and not v1005;
    local TopianTouchControls = PlayerGui:FindFirstChild("TopianTouchControls");
    local v1007;

    if TopianTouchControls == nil then
        v1007 = false;
    else
        v1007 = UserInputService.TouchEnabled;
    end;

    ScreenGui.Enabled = v1006;
    u39.setDungeonCombatInput(v1006);
    local v1008 = v1006 and v1007;
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD then
        if u39.touchCombatHud ~= FireflyTopia_HUD or u39.touchCombatAttr ~= v1008 then
            u39.touchCombatHud = FireflyTopia_HUD;
            u39.touchCombatAttr = v1008;
            FireflyTopia_HUD:SetAttribute("DungeonTouchCombat", v1008 and true or nil);
        end;
    else
        u39.touchCombatHud = nil;
        u39.touchCombatAttr = false;
    end;

    if v1006 then
        u39.sweepEndedCombatPresses();

        if u39.atkHoldInput ~= nil and u31 <= os_clock_ret then
            triggerAttack(u39.atkHoldFromCursor == true);
        end;

        local v1009, v1010 = DungeonConfig.WeaponOfPlayer(LocalPlayer);
        local v1011;

        if v1009 == nil then
            v1011 = false;
        else
            v1011 = v1009.kind == "bow";
        end;

        local v1012;

        if v1009 == nil then
            v1012 = false;
        else
            v1012 = v1009.kind == "hat";
        end;

        local v1013;

        if v1009 == nil then
            v1013 = false;
        else
            v1013 = v1009.kind == "scepter";
        end;

        local v1014;

        if v1009 == nil then
            v1014 = false;
        else
            v1014 = v1009.kind == "scythe";
        end;

        local v1015;

        if v1009 == nil then
            v1015 = false;
        else
            v1015 = v1009.kind == "firefly";
        end;

        local v1016 = v1011 or (v1012 or (v1013 or (v1014 or v1015)));
        local v1017;

        if v1016 then
            if v1009 == nil then
                v1017 = false;
            else
                v1017 = v1010 > 0;
            end;
        else
            v1017 = v1016;
        end;

        local v1018 = v1015 and v1017;
        u39.ultBtn.Visible = v1018;
        local u1019;

        if u11 then
            u1019 = u39.petBounds();
        else
            u1019 = nil;
        end;

        local v1020;

        if u11 == nil or (typeof(u11.petEl) ~= "string" or u11.petEl == "") then
            v1020 = nil;
        else
            v1020 = u11.petEl;
        end;

        local v1021 = v1020 ~= nil;
        local v1022;

        if u11 == nil then
            v1022 = 0;
        else
            local v1023 = tonumber(u11.petCharge) or 0;
            v1022 = math.clamp(v1023, 0, 100);
        end;

        if v1021 then
            v1021 = v1022 >= 100;
        end;

        if v1021 and not u39.lastPetBurstReady then
            u39.specFlashUntil = math.max(u39.specFlashUntil, os_clock_ret + 0.22);
        end;

        u39.lastPetBurstReady = v1021;
        local v1024;

        if os_clock_ret < u39.localEncoreUntil then
            v1024 = true;
        elseif u11 == nil then
            v1024 = false;
        else
            v1024 = u11.encoreActive == true;
        end;

        local v1025 = DungeonUiScale.View(ScreenGui);
        local math_max_ret = math.max(320, v1025.X);
        local math_max_ret2 = math.max(240, v1025.Y);
        local v1026 = v1007 and "touch" or "desktop";

        if u39.clusterMode ~= v1026 then
            u39.clusterMode = v1026;
            local v1027 = {
                u39.atkBtn,
                u39.dashBtn,
                u39.specBtn,
                u39.ultBtn,
                u39.flaskBtn
            };

            if v1007 then
                u39.bar.Visible = false;

                for _, v in ipairs(v1027) do
                    v.AnchorPoint = Vector2.new(0.5, 0.5);
                    v.Parent = ScreenGui;
                end;

                u39.comboPipsWrap.AnchorPoint = Vector2.new(0.5, 0);
                u39.comboPipsWrap.Position = UDim2.new(0.5, 0, 0, 4);
                u39.specLockTag.Visible = false;
            else
                u39.bar.Visible = true;

                for _, v in ipairs(v1027) do
                    v.AnchorPoint = Vector2.new(0, 0);
                    v.Parent = u39.bar;
                end;

                u39.specBtn.Visible = true;
                u39.comboPipsWrap.AnchorPoint = Vector2.new(1, 0);
                u39.comboPipsWrap.Position = UDim2.new(1, -4, 0, 5);
                u39.specLockTag.Visible = true;
            end;

            local v1028 = not v1007;

            if u39.atkKeyLbl.Parent then
                u39.atkKeyLbl.Parent.Visible = v1028;
            end;

            if u39.dashKeyLbl.Parent then
                u39.dashKeyLbl.Parent.Visible = v1028;
            end;

            if u39.specKeyLbl.Parent then
                u39.specKeyLbl.Parent.Visible = v1028;
            end;

            if u39.ultKeyLbl.Parent then
                u39.ultKeyLbl.Parent.Visible = v1028;
            end;

            if u39.flaskKeyLbl.Parent then
                u39.flaskKeyLbl.Parent.Visible = v1028;
            end;
        end;

        local v1029;

        if v1007 and TopianTouchControls then
            local u1030 = DungeonUiScale.Of(ScreenGui);

            local function readTouchRect(p1031: string, p1032: string) -- Line: 4842
                -- upvalues: TopianTouchControls (copy), u1030 (copy), ScreenGui (ref)
                local Attribute = TopianTouchControls:GetAttribute(p1031);

                if typeof(Attribute) == "Rect" and (Attribute.Width > 4 and Attribute.Height > 4) then
                    if u1030 == 1 then
                        return Attribute;
                    end;

                    return Rect.new(Attribute.Min / u1030, Attribute.Max / u1030);
                end;

                local v1033 = TopianTouchControls:FindFirstChild(p1032);

                if v1033 and v1033:IsA("GuiObject") then
                    local AbsoluteSize = v1033.AbsoluteSize;

                    if AbsoluteSize.X > 4 and AbsoluteSize.Y > 4 then
                        local v1034 = v1033.AbsolutePosition - ScreenGui.AbsolutePosition;

                        return Rect.new(v1034.X / u1030, v1034.Y / u1030, (v1034.X + AbsoluteSize.X) / u1030, (v1034.Y + AbsoluteSize.Y) / u1030);
                    end;
                end;

                return nil;
            end;

            local v1035 = readTouchRect("PunchRect", "Punch") or Rect.new(math_max_ret - 8 - 84, math_max_ret2 - 8 - 84, math_max_ret - 8, math_max_ret2 - 8);
            local v1036 = readTouchRect("JumpRect", "Jump");
            local u1037 = readTouchRect("MoveRect", "MovePad");
            local math_min_ret2 = math.min(v1035.Width, v1035.Height);
            local math_round_ret = math.round(math_min_ret2);
            local math_ceil_ret = math.ceil(44 / u1030);
            local math_max_ret3 = math.max(44, math_ceil_ret);
            local math_clamp_ret = math.clamp(math_round_ret, math_max_ret3, 112);
            local math_clamp_ret2 = math.clamp(v1035.Min.X + v1035.Width * 0.5, math_clamp_ret * 0.5 + 6, math_max_ret - math_clamp_ret * 0.5 - 6);
            local math_clamp_ret3 = math.clamp(v1035.Min.Y + v1035.Height * 0.5, math_clamp_ret * 0.5 + 48, math_max_ret2 - math_clamp_ret * 0.5 - 6);
            u39.atkBtn.Position = UDim2.fromOffset(math.round(math_clamp_ret2), (math.round(math_clamp_ret3)));
            u39.atkBtn.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            local math_ceil_ret2 = math.ceil(44 / u1030);
            local math_max_ret4 = math.max(v1018 and 56 or 54, math_ceil_ret2);
            local math_round_ret2 = math.round(math_clamp_ret * 0.78);
            local math_clamp_ret4 = math.clamp(math_round_ret2, math_max_ret4, 76);
            local math_round_ret3 = math.round(math_clamp_ret * 0.12);
            local math_clamp_ret5 = math.clamp(math_round_ret3, 8, 12);
            local v1038;

            if v1036 then
                v1038 = v1036.Height;
            else
                v1038 = math_clamp_ret;
            end;

            local v1039;

            if v1036 then
                v1039 = v1036.Min.X + v1036.Width * 0.5;
            else
                v1039 = math_clamp_ret2 - math_clamp_ret - math_clamp_ret5;
            end;

            local v1040;

            if v1036 then
                v1040 = v1036.Min.Y + v1036.Height * 0.5;
            else
                v1040 = math_clamp_ret3;
            end;

            local math_min_ret3 = math.min(math_clamp_ret3 - math_clamp_ret * 0.5, v1040 - v1038 * 0.5);
            local math_max_ret5 = math.max(54, u11 == nil and 58 or 108);
            local v1041 = math_min_ret3 - math_clamp_ret5 - math_clamp_ret4 * 0.5;
            local v1042 = math.max(math_clamp_ret3 + math_clamp_ret * 0.5, v1040 + v1038 * 0.5) + math_clamp_ret5 + math_clamp_ret4 * 0.5;

            if v1041 - math_clamp_ret4 * 0.5 < math_max_ret5 then
                if v1042 + math_clamp_ret4 * 0.5 > math_max_ret2 - 8 then
                    v1042 = v1041;
                end;
            else
                v1042 = v1041;
            end;

            local math_clamp_ret6 = math.clamp(v1042, math_clamp_ret4 * 0.5 + 48, math_max_ret2 - math_clamp_ret4 * 0.5 - 8);
            u39.specBtn.Visible = v1017;
            local math_clamp_ret7 = math.clamp(math_clamp_ret2, math_clamp_ret4 * 0.5 + 8, math_max_ret - math_clamp_ret4 * 0.5 - 8);

            if v1017 then
                local FireflyTopia_HUD2 = PlayerGui:FindFirstChild("FireflyTopia_HUD");
                local v1043;

                if FireflyTopia_HUD2 then
                    v1043 = FireflyTopia_HUD2:GetAttribute("HudRailLeft");
                else
                    v1043 = nil;
                end;

                local v1044;

                if FireflyTopia_HUD2 then
                    v1044 = FireflyTopia_HUD2:GetAttribute("HudColumnBottom");
                else
                    v1044 = nil;
                end;

                if typeof(v1043) == "number" and typeof(v1044) == "number" then
                    local v1045 = v1043 / u1030;

                    if math_clamp_ret7 + math_clamp_ret4 * 0.5 > v1045 - 6 and math_clamp_ret6 - math_clamp_ret4 * 0.5 < v1044 / u1030 + 6 then
                        math_clamp_ret7 = math.max(math_clamp_ret4 * 0.5 + 8, v1045 - 8 - math_clamp_ret4 * 0.5);
                    end;
                end;

                if u1019 and (math_clamp_ret6 - math_clamp_ret4 * 0.5 < u1019.Max.Y + 4 and math_clamp_ret6 + math_clamp_ret4 * 0.5 > u1019.Min.Y - 4) then
                    local math_max_ret6 = math.max(math_clamp_ret4 * 0.5 + 8, u1019.Min.X - math_clamp_ret5 - math_clamp_ret4 * 0.5);
                    math_clamp_ret7 = math.clamp(math_clamp_ret7, math_clamp_ret4 * 0.5 + 8, math_max_ret6);
                end;

                u39.specBtn.Position = UDim2.fromOffset(math.round(math_clamp_ret7), (math.round(math_clamp_ret6)));
                u39.specBtn.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret4);
            end;

            local v1046 = math_clamp_ret4 * 0.5 + 8;
            local v1047 = math_max_ret - math_clamp_ret4 * 0.5 - 8;

            if u39.specBtn.Visible then
                local math_min_ret4 = math.min(v1047, math_clamp_ret7 - math_clamp_ret4 - math_clamp_ret5);
                v1047 = math.max(v1046, math_min_ret4);
            elseif u1019 and (math_clamp_ret6 - math_clamp_ret4 * 0.5 < u1019.Max.Y + 4 and math_clamp_ret6 + math_clamp_ret4 * 0.5 > u1019.Min.Y - 4) then
                local math_min_ret4 = math.min(v1047, u1019.Min.X - math_clamp_ret5 - math_clamp_ret4 * 0.5);
                v1047 = math.max(v1046, math_min_ret4);
            end;

            local v1048 = v1039 + math.round(math_clamp_ret4 * 0.08);
            local math_clamp_ret8 = math.clamp(v1048, v1046, v1047);

            if u1037 and (math_clamp_ret6 + math_clamp_ret4 * 0.5 > u1037.Min.Y - 4 and math_clamp_ret6 - math_clamp_ret4 * 0.5 < u1037.Max.Y + 4) then
                local v1049 = u1037.Max.X + math_clamp_ret5 + math_clamp_ret4 * 0.5;

                if v1049 <= v1047 then
                    math_clamp_ret8 = math.max(math_clamp_ret8, v1049);
                end;
            end;

            u39.dashBtn.Position = UDim2.fromOffset(math.round(math_clamp_ret8), (math.round(math_clamp_ret6)));
            u39.dashBtn.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret4);
            local v1050 = u11 ~= nil;
            u39.flaskBtn.Visible = v1050;
            local u1051 = math_clamp_ret8;
            local u1052 = math_clamp_ret6;

            local function sideSlot(p1053: userdata) -- Line: 4940
                -- upvalues: math_clamp_ret4 (copy), u1051 (ref), u1052 (ref), math_clamp_ret5 (copy), u1037 (copy), u1019 (copy), math_clamp_ret8 (ref)
                local u1054 = math_clamp_ret4 * 0.5;

                local function blocked(p1055) -- Line: 4942
                    -- upvalues: u1051 (ref), u1054 (copy), u1052 (ref)
                    local v1056;

                    if p1055 == nil or (u1051 + u1054 <= p1055.Min.X - 4 or (u1051 - u1054 >= p1055.Max.X + 4 or u1052 + u1054 <= p1055.Min.Y - 4)) then
                        v1056 = false;
                    else
                        v1056 = u1052 - u1054 < p1055.Max.Y + 4;
                    end;

                    return v1056;
                end;

                u1051 = u1051 - (math_clamp_ret4 + math_clamp_ret5);
                local v1057, v1058;

                if u1051 < u1054 + 8 then
                    u1051 = math_clamp_ret8;
                    u1052 = math.max(u1054 + 48, u1052 - math_clamp_ret4 - math_clamp_ret5);

                    if u1019 then
                        v1057 = u1019;

                        if v1057 == nil or (u1051 + u1054 <= v1057.Min.X - 4 or (u1051 - u1054 >= v1057.Max.X + 4 or u1052 + u1054 <= v1057.Min.Y - 4)) then
                            v1058 = false;
                        else
                            v1058 = u1052 - u1054 < v1057.Max.Y + 4;
                        end;

                        if v1058 then
                            u1051 = math.max(u1054 + 8, u1019.Min.X - math_clamp_ret5 - u1054);
                        end;
                    end;
                else
                    local v1059 = u1037;
                    local v1060;

                    if v1059 == nil or (u1051 + u1054 <= v1059.Min.X - 4 or (u1051 - u1054 >= v1059.Max.X + 4 or u1052 + u1054 <= v1059.Min.Y - 4)) then
                        v1060 = false;
                    else
                        v1060 = u1052 - u1054 < v1059.Max.Y + 4;
                    end;

                    if v1060 then
                        u1051 = math_clamp_ret8;
                        u1052 = math.max(u1054 + 48, u1052 - math_clamp_ret4 - math_clamp_ret5);

                        if u1019 then
                            v1057 = u1019;

                            if v1057 == nil or (u1051 + u1054 <= v1057.Min.X - 4 or (u1051 - u1054 >= v1057.Max.X + 4 or u1052 + u1054 <= v1057.Min.Y - 4)) then
                                v1058 = false;
                            else
                                v1058 = u1052 - u1054 < v1057.Max.Y + 4;
                            end;

                            if v1058 then
                                u1051 = math.max(u1054 + 8, u1019.Min.X - math_clamp_ret5 - u1054);
                            end;
                        end;
                    else
                        local v1061 = u1019;
                        local v1062;

                        if v1061 == nil or (u1051 + u1054 <= v1061.Min.X - 4 or (u1051 - u1054 >= v1061.Max.X + 4 or u1052 + u1054 <= v1061.Min.Y - 4)) then
                            v1062 = false;
                        else
                            v1062 = u1052 - u1054 < v1061.Max.Y + 4;
                        end;

                        if v1062 then
                            u1051 = math_clamp_ret8;
                            u1052 = math.max(u1054 + 48, u1052 - math_clamp_ret4 - math_clamp_ret5);

                            if u1019 then
                                v1057 = u1019;

                                if v1057 == nil or (u1051 + u1054 <= v1057.Min.X - 4 or (u1051 - u1054 >= v1057.Max.X + 4 or u1052 + u1054 <= v1057.Min.Y - 4)) then
                                    v1058 = false;
                                else
                                    v1058 = u1052 - u1054 < v1057.Max.Y + 4;
                                end;

                                if v1058 then
                                    u1051 = math.max(u1054 + 8, u1019.Min.X - math_clamp_ret5 - u1054);
                                end;
                            end;
                        end;
                    end;
                end;

                p1053.Position = UDim2.fromOffset(math.round(u1051), (math.round(u1052)));
                p1053.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret4);
            end;

            if v1018 then
                sideSlot(u39.ultBtn);
            end;

            if v1050 then
                sideSlot(u39.flaskBtn);
            end;

            local math_round_ret4 = math.round(math_clamp_ret * 0.44);
            local math_min_ret4 = math.min(42, math_clamp_ret - 30);
            local math_clamp_ret9 = math.clamp(math_round_ret4, 14, math_min_ret4);
            local v1063 = math_clamp_ret < 60 and 0.36 or 0.45;
            u39.comboPipsWrap.Position = UDim2.new(0.5, 0, 0, math_clamp_ret < 60 and 1 or 4);
            local math_round_ret5 = math.round(math_clamp_ret4 * 0.42);
            local math_clamp_ret10 = math.clamp(math_round_ret5, 22, 32);
            u39.atkIcon.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            u39.atkIcon.Position = UDim2.new(0.5, 0, v1063, 0);
            u39.atkBowIcon.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            u39.atkBowIcon.Position = UDim2.new(0.5, 0, v1063, 0);
            u39.dashIcon.Size = UDim2.fromOffset(math_clamp_ret10, math_clamp_ret10);
            u39.dashIcon.Position = UDim2.new(0.5, 0, 0.41, 0);
            u39.specIcon.Size = UDim2.fromOffset(math_clamp_ret10, math_clamp_ret10);
            u39.specBowIcon.Size = UDim2.fromOffset(math_clamp_ret10, math_clamp_ret10);
            u39.specPetIcon.Size = UDim2.fromOffset(math_clamp_ret10, math_clamp_ret10);
            u39.flaskIcon.Size = UDim2.fromOffset(math_clamp_ret10, math_clamp_ret10);
            u39.flaskIcon.Position = UDim2.new(0.5, 0, 0.41, 0);
            local v1064 = math_clamp_ret4 <= 62 and 13 or 15;
            u39.dashCdLbl.TextSize = v1064;
            u39.specCdLbl.TextSize = v1064;
            u39.flaskCdLbl.TextSize = v1064;
            u39.atkCapLimit.MaxTextSize = 10;
            u39.dashCapLimit.MaxTextSize = 10;
            u39.specCapLimit.MaxTextSize = 10;
            u39.ultCapLimit.MaxTextSize = 10;
            u39.flaskCapLimit.MaxTextSize = 10;
            local math_round_ret6 = math.round(math_max_ret2 - (math_clamp_ret6 - math_clamp_ret4 * 0.5) + 12);
            v1029 = -math.max(98, math_round_ret6);
        else
            local v1065 = math_max_ret < 920 and true or math_max_ret2 < 480;
            local v1066 = v1065 and 60 or (math_max_ret < 1100 and 72 or 80);
            local v1067 = v1065 and 6 or 10;
            local v1068;

            if u11 == nil then
                v1068 = v1065 and -98 or -110;
            else
                v1068 = v1065 and -10 or -14;
            end;

            local v1069 = u11 ~= nil;
            u39.flaskBtn.Visible = v1069;
            local v1070 = (v1069 and 1 or 0) + 3 + (v1018 and 1 or 0);
            local math_floor_ret = math.floor((math_max_ret - 12 - v1067 * (v1070 - 1)) / v1070);
            local math_min_ret2 = math.min(v1065 and 60 or (math_max_ret < 1100 and 72 or 82), math_floor_ret);
            local v1071 = math_min_ret2 * v1070 + v1067 * (v1070 - 1);

            if u1019 and (u1019.Min.X < (math_max_ret + v1071) * 0.5 and u1019.Max.Y > math_max_ret2 + v1068 - v1066 - 6) then
                v1068 = math.round(u1019.Min.Y - math_max_ret2 - 8);
            end;

            u39.bar.Position = UDim2.new(0.5, 0, 1, v1068);
            u39.bar.Size = UDim2.fromOffset(v1071, v1066 + 2);
            u39.layout.Padding = UDim.new(0, v1067);
            u39.atkBtn.Size = UDim2.fromOffset(math_min_ret2, v1066);
            u39.dashBtn.Size = UDim2.fromOffset(math_min_ret2, v1066);
            u39.specBtn.Size = UDim2.fromOffset(math_min_ret2, v1066);
            u39.ultBtn.Size = UDim2.fromOffset(math_min_ret2, v1066);
            u39.flaskBtn.Size = UDim2.fromOffset(math_min_ret2, v1066);
            u39.specBtn.Visible = true;
            u39.atkIcon.Size = UDim2.fromOffset(30, 30);
            u39.atkIcon.Position = UDim2.new(0.5, 0, 0.48, 0);
            u39.atkBowIcon.Size = UDim2.fromOffset(32, 32);
            u39.atkBowIcon.Position = UDim2.new(0.5, 0, 0.48, 0);
            u39.dashIcon.Size = UDim2.fromOffset(32, 32);
            u39.dashIcon.Position = UDim2.new(0.5, 0, 0.48, 0);
            u39.specIcon.Size = UDim2.fromOffset(28, 28);
            u39.specBowIcon.Size = UDim2.fromOffset(32, 32);
            u39.specPetIcon.Size = UDim2.fromOffset(28, 28);
            u39.flaskIcon.Size = UDim2.fromOffset(28, 28);
            u39.flaskIcon.Position = UDim2.new(0.5, 0, 0.44, 0);
            u39.dashCdLbl.TextSize = 15;
            u39.specCdLbl.TextSize = 15;
            u39.flaskCdLbl.TextSize = 15;
            local v1072 = v1065 and 10 or 11;
            u39.atkCapLimit.MaxTextSize = v1072;
            u39.dashCapLimit.MaxTextSize = v1072;
            u39.specCapLimit.MaxTextSize = v1072;
            u39.ultCapLimit.MaxTextSize = v1072;
            u39.flaskCapLimit.MaxTextSize = v1072;
            v1029 = v1068 - v1066 - 10;
        end;

        local v1073 = os_clock_ret < u39.atkFlashUntil;
        u39.atkIcon.Visible = not v1016;
        u39.atkBowIcon.Visible = v1016;
        local v1074, v1075, v1076, v1077;

        if v1018 then
            local v1078;
            v1078, v1074, v1075, v1076, v1077 = u39.fireflyState();
            u39.paintIgnite(v1078, v1074, v1075, v1007);
        else
            v1074 = 0;
            v1076 = 0;
            v1077 = true;
            v1075 = 0;
        end;

        local v1079 = v1074 > 0;

        if v1016 and v1009 then
            u39.weaponIcons(v1009.kind, v1079);
        end;

        local v1080 = os_clock_ret <= u30;
        local v1081;

        if v1012 then
            v1081 = v1080 and u29 == 2 and "BOUNCE" or "HAT TOSS";
        else
            v1081 = not v1009 and "ATTACK" or v1009.attackShort;
        end;

        u39.atkCap.Text = v1081;
        local v1082;

        if v1073 and not GuiService.ReducedMotionEnabled then
            v1082 = ButtonColors.Pressed;
        else
            v1082 = ButtonColors.Primary;
        end;

        u39.atkFill.BackgroundColor3 = v1082;

        for i, v in ipairs(u39.comboPips) do
            if v1080 and i <= u29 then
                local v1083;

                if u29 == 3 then
                    v1083 = Color3_fromRGB_ret6;
                elseif v1011 then
                    v1083 = u39.BOW_FLASH;
                elseif v1012 then
                    v1083 = u39.GOLD_INK;
                elseif v1013 then
                    v1083 = u39.SCEPTER_FLASH;
                elseif v1014 then
                    v1083 = u39.SCYTHE_FLASH;
                elseif v1015 then
                    v1083 = u39.FIREFLY_MINT;
                else
                    v1083 = Color3_fromRGB_ret5;
                end;

                v.BackgroundColor3 = v1083;
            else
                v.BackgroundColor3 = Color3_fromRGB_ret9;
            end;
        end;

        local math_max_ret3 = math.max(0, u32 - os_clock_ret);
        local math_clamp_ret = math.clamp(math_max_ret3 / DungeonConfig.DASH_COOLDOWN, 0, 1);
        u39.dashSweep.Size = UDim2.fromScale(1, math_clamp_ret);

        if math_max_ret3 > 0.02 then
            u39.dashFill.BackgroundColor3 = ButtonColors.Disabled;
            u39.dashIcon.ImageTransparency = 0.45;
            u39.dashCdLbl.Visible = true;
            u39.dashCdLbl.Text = string.format("%.1f", math_max_ret3);
        else
            u39.dashFill.BackgroundColor3 = ButtonColors.Secondary;
            u39.dashIcon.ImageTransparency = 0;
            u39.dashCdLbl.Visible = false;
        end;

        u39.specLockTag.Visible = not v1007 and not v1015;
        local v1084;

        if os_clock_ret < u39.specShakeUntil and not GuiService.ReducedMotionEnabled then
            local v1085 = math.sin(os_clock_ret * 75) * 4;
            v1084 = math.round(v1085);
        else
            v1084 = 0;
        end;

        local v1086 = v1007 and 0.41 or 0.48;

        if v1017 and v1009 then
            u39.specIcon.Visible = false;
            u39.specPetIcon.Visible = false;
            u39.specPetChargeFill.Visible = false;
            u39.specBowIcon.Visible = true;
            u39.specBowIcon.Position = UDim2.new(0.5, v1084, v1086, 0);
            local v1087;

            if v1012 then
                v1087 = u39.GOLD_INK;
            elseif v1013 then
                v1087 = u39.SCEPTER_INK;
            elseif v1014 then
                v1087 = u39.SCYTHE_INK;
            elseif v1015 then
                v1087 = u39.FIREFLY_MINT;
            else
                v1087 = u39.ROSE_GOLD;
            end;

            local v1088;

            if v1079 then
                v1088 = "DIVE x" .. v1075;
            else
                v1088 = v1009.specialShort;
            end;

            u39.specCap.Text = v1088;
            u39.specLockTag.Size = UDim2.fromOffset(28, 14);
            u39.specLockLbl.Text = v1009.maxLevel <= 1 and "F2P" or "LV." .. tostring(v1010);
            u39.specLockLbl.TextColor3 = v1087;
            local v1089;

            if v1079 then
                v1089 = DungeonConfig.FIREFLY_DIVE_CD;
            elseif v1015 then
                v1089 = DungeonConfig.FIREFLY_SWEEP_CD;
            else
                v1089 = math.max(0.5, v1009.specialCooldownByLevel[v1010] or u39.specialCd);
            end;

            if not v1015 then
                v1076 = math.max(0, u39.specialAt - os_clock_ret);
            end;

            local math_clamp_ret2 = math.clamp(v1076 / v1089, 0, 1);
            u39.specSweep.Size = UDim2.fromScale(1, math_clamp_ret2);
            local v1090;

            if v1077 then
                v1090 = v1076 <= 0.02;
            else
                v1090 = v1077;
            end;

            u39.specReadyBar.Visible = v1090;
            u39.specReadyBar.BackgroundColor3 = v1087;
            u39.specPetPip.Visible = false;

            if v1015 then
                local v1091;

                if v1090 then
                    v1091 = ButtonColors.Primary;
                else
                    v1091 = ButtonColors.Disabled;
                end;

                u39.specFill.BackgroundColor3 = v1091;
                u39.specBowIcon.ImageTransparency = v1090 and 0 or 0.48;

                if v1077 then
                    v1077 = not v1090;
                end;

                u39.specCdLbl.Visible = v1077;
                u39.specCdLbl.Text = string.format("%.1f", math.ceil(v1076 * 10) / 10);
            elseif os_clock_ret < u39.specFlashUntil then
                u39.specFill.BackgroundColor3 = ButtonColors.Pressed;
                u39.specBowIcon.ImageTransparency = 0;
                u39.specCdLbl.Visible = false;
            elseif v1012 and v1024 then
                u39.specFill.BackgroundColor3 = ButtonColors.Hover;
                u39.specBowIcon.ImageTransparency = 0;
                u39.specCdLbl.Visible = v1076 > 0.02;
                u39.specCdLbl.Text = string.format("%.1f", v1076);
            elseif v1076 > 0.02 then
                u39.specFill.BackgroundColor3 = ButtonColors.Disabled;
                u39.specBowIcon.ImageTransparency = 0.48;
                u39.specCdLbl.Visible = true;
                u39.specCdLbl.Text = string.format("%.1f", v1076);
            else
                u39.specFill.BackgroundColor3 = ButtonColors.Primary;
                u39.specBowIcon.ImageTransparency = 0;
                u39.specCdLbl.Visible = false;
            end;
        else
            u39.specIcon.Visible = true;
            u39.specBowIcon.Visible = false;
            u39.specPetIcon.Visible = false;
            u39.specPetChargeFill.Visible = false;
            u39.specPetPip.Visible = false;
            u39.specReadyBar.Visible = false;
            u39.specIcon.Position = UDim2.new(0.5, v1084, v1086, 0);
            u39.specFill.BackgroundColor3 = ButtonColors.Disabled;
            u39.specCap.Text = "SPECIAL";
            u39.specLockTag.Size = UDim2.fromOffset(36, 14);
            u39.specLockLbl.Text = "GEAR";
            u39.specLockLbl.TextColor3 = Color3_fromRGB_ret6;
            u39.specSweep.Size = UDim2.fromScale(1, 0);
            u39.specCdLbl.Visible = false;
        end;

        if u39.flaskBtn.Visible then
            local v1092 = tonumber(u39.flaskCharges) or 0;
            local math_floor_ret = math.floor(v1092);
            local math_max_ret4 = math.max(0, math_floor_ret);
            local ServerTimeNow = workspace:GetServerTimeNow();
            local v1093 = tonumber(u39.flaskCooldown) or 10;
            local math_max_ret5 = math.max(0.5, v1093);
            local v1094 = (tonumber(u39.flaskReadyAt) or 0) - ServerTimeNow;
            local math_max_ret6 = math.max(0, v1094);
            local v1095 = tonumber(u39.hpFrac) or 1;
            local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
            u39.flaskBadgeLbl.Text = "x" .. tostring(math_max_ret4);

            if math_max_ret4 <= 0 then
                u39.flaskCdFill.Size = UDim2.fromScale(1, 0);
                u39.flaskCdLbl.Visible = false;
                u39.flaskFill.BackgroundColor3 = u39.FLASK_EMPTY;
                u39.flaskIcon.ImageTransparency = 0.55;
                u39.flaskCap.Text = "EMPTY";
                u39.flaskBadgeLbl.TextColor3 = Color3_fromRGB_ret;
            elseif math_max_ret6 > 0.02 then
                u39.flaskCdFill.Size = UDim2.fromScale(1, (math.clamp(math_max_ret6 / math_max_ret5, 0, 1)));
                u39.flaskCdLbl.Visible = true;
                u39.flaskCdLbl.Text = string.format("%.1f", math_max_ret6);
                u39.flaskFill.BackgroundColor3 = u39.FLASK_CD;
                u39.flaskIcon.ImageTransparency = 0.45;
                u39.flaskCap.Text = "FLASK";
                u39.flaskBadgeLbl.TextColor3 = Color3_new_ret;
            elseif v1095 <= 0.45 then
                u39.flaskCdFill.Size = UDim2.fromScale(1, 0);
                u39.flaskCdLbl.Visible = false;

                if ReducedMotionEnabled then
                    u39.flaskFill.BackgroundColor3 = u39.FLASK_URGENT;
                else
                    u39.flaskFill.BackgroundColor3 = u39.FLASK_URGENT:Lerp(u39.FLASK_URGENT_BRIGHT, math.sin(os_clock_ret * 8) * 0.5 + 0.5);
                end;

                u39.flaskIcon.ImageTransparency = 0;
                u39.flaskCap.Text = "HEAL!";
                u39.flaskBadgeLbl.TextColor3 = Color3_new_ret;
            elseif v1095 >= 0.999 then
                u39.flaskCdFill.Size = UDim2.fromScale(1, 0);
                u39.flaskCdLbl.Visible = false;
                u39.flaskFill.BackgroundColor3 = u39.FLASK_CD;
                u39.flaskIcon.ImageTransparency = 0.25;
                u39.flaskCap.Text = "FULL";
                u39.flaskBadgeLbl.TextColor3 = Color3_new_ret;
            else
                u39.flaskCdFill.Size = UDim2.fromScale(1, 0);
                u39.flaskCdLbl.Visible = false;
                u39.flaskFill.BackgroundColor3 = u39.FLASK_READY;
                u39.flaskIcon.ImageTransparency = 0;
                u39.flaskCap.Text = "FLASK";
                u39.flaskBadgeLbl.TextColor3 = Color3_new_ret;
            end;
        end;

        u39.specToast.Visible = os_clock_ret < u39.specToastUntil;

        if u39.specToast.Visible then
            u39.specToast.Position = UDim2.new(0.5, 0, 1, v1029);
            local specToast = u39.specToast;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret4 = math.max(240, math_max_ret - 24);
            specToast.Size = UDim2_fromOffset(math.min(356, math_max_ret4), 34);
            u39.specToastLbl.Text = u39.specToastMsg or "Equip a Special Weapon for [R]. Use [T] for Pet Burst!";
        end;
    else
        u39.clearCombatPresses();
        u39.specToast.Visible = false;
    end;

    if not v1007 then
        TopianTouchControls = nil;
    end;

    u39.paintEnemyGuide(os_clock_ret, TopianTouchControls);
    local v1096 = os_clock_ret < u26 and (not GuiService.ReducedMotionEnabled and workspace.CurrentCamera);

    if v1096 then
        local v1097 = (u26 - os_clock_ret) / 0.12 * 0.32;
        v1096.CFrame = v1096.CFrame * CFrame.new((math.random() - 0.5) * v1097, (math.random() - 0.5) * v1097, 0);
    end;
end;

local function ensureStepping() -- Line: 5229
    -- upvalues: u25 (ref), u39 (copy), RunService (copy), step (copy)
    if not u25 then
        u39.lastStep = os.clock();
        u25 = true;
        RunService:BindToRenderStep("DungeonPresentation", Enum.RenderPriority.Camera.Value + 2, step);
    end;
end;

script.Destroying:Connect(function() -- Line: 5238
    -- upvalues: u25 (ref), RunService (copy), u39 (copy)
    if u25 then
        u25 = false;
        RunService:UnbindFromRenderStep("DungeonPresentation");
    end;

    u39.WorldLandmark.Clear(u39.landmarkLayer);
end);

local function readTick(p1098: table, p1099: table, p1100: table?) -- Line: 5249
    -- upvalues: u24 (ref), u39 (copy), u13 (copy), spawnBurst (copy), GameAudio (copy), dropMob (copy), u14 (copy), WorldSprites (copy), u15 (copy)
    u24 = u24 + 1;
    local os_clock_ret = os.clock();
    u39.lastMobTick = os_clock_ret;

    for i = 1, #p1098 - 12, 13 do
        local v1101 = p1098[i];
        local v1102 = u13[v1101];
        local v1103 = p1098[i + 2];
        local v1104 = p1098[i + 3];

        if not v1102 then
            v1102 = {
                facing = 1,
                flying = false,
                state = 0,
                hp = 1,
                tough = -1,
                size = 1,
                flag = 0,
                bossPhase = 0,
                hitStopUntil = 0,
                flashUntil = 0,
                body = nil,
                back = nil,
                fill = nil,
                tBack = nil,
                tFill = nil,
                tele = nil,
                badge = nil,
                auraGlow = nil,
                auraBg = nil,
                auraPip = nil,
                shieldRing = nil,
                seen = 0,
                uid = v1101,
                sprite = p1098[i + 1],
                x = v1103,
                y = v1104,
                tx = v1103,
                ty = v1104,
                stateAt = os_clock_ret,
                teleX = v1103,
                teleY = v1104,
                phase = v1101 * 1.7
            };
            u13[v1101] = v1102;
        end;

        local hp = v1102.hp;
        local state = v1102.state;
        v1102.sprite = p1098[i + 1];
        v1102.tx = v1103;
        v1102.ty = v1104;
        local v1105 = p1098[i + 4];
        v1102.flying = v1105 >= 9;

        if v1105 >= 9 then
            v1105 = v1105 - 10;
        end;

        v1102.facing = v1105;
        local v1106 = p1098[i + 6];
        local v1107 = p1098[i + 7];
        v1102.state = p1098[i + 5];
        v1102.hp = v1106;
        v1102.size = v1107;

        if v1102.state ~= state then
            v1102.stateAt = os_clock_ret;

            if v1102.bossPhase >= 1 and (v1102.state == 9 and state ~= 18) then
                local v1108 = u39.bossThemeForMob(v1102);
                spawnBurst(v1108.element == "Fire" and "fireBlast" or (v1108.element == "Lightning" and "overloadNova" or (v1108.element == "Earth" and "critBurst" or (v1108.element == "Water" and "petBurst" or "frostShatter"))), v1102.x + v1102.facing * 1.2, v1102.y, v1102.facing, 0.36, 2.2, v1108.fxColor);
                GameAudio.Play("DungeonBossSlam", nil, 1, 0.96 + math.random() * 0.08);
            end;
        end;

        local v1109 = p1098[i + 9];
        local v1110 = p1098[i + 10];
        local v1111 = p1098[i + 11];
        v1102.flag = p1098[i + 8];
        v1102.bossPhase = v1109;
        v1102.teleX = v1110;
        v1102.teleY = v1111;
        v1102.tough = p1098[i + 12];

        if v1102.hp < hp - 0.001 then
            v1102.hitStopUntil = os_clock_ret + 0.05;
            v1102.flashUntil = os_clock_ret + 0.12;
        end;

        v1102.seen = u24;
        local _ = i;
    end;

    for i, v in pairs(u13) do
        if v.seen ~= u24 then
            dropMob(v);
            u13[i] = nil;
        end;
    end;

    for i = 1, #p1099 - 5, 6 do
        local v1112 = p1099[i];
        local v1113 = u14[v1112];
        local v1114 = p1099[i + 1];
        local v1115 = p1099[i + 2];

        if not v1113 then
            v1113 = {
                vx = 1,
                vy = 0,
                art = nil,
                mark = nil,
                seen = 0,
                uid = v1112,
                x = v1114,
                y = v1115,
                tx = v1114,
                ty = v1115,
                kind = p1099[i + 3],
                landX = p1099[i + 4],
                landY = p1099[i + 5]
            };
            u14[v1112] = v1113;
        end;

        local v1116 = p1099[i + 3];
        local v1117 = p1099[i + 4];
        local v1118 = p1099[i + 5];
        v1113.tx = v1114;
        v1113.ty = v1115;
        v1113.kind = v1116;
        v1113.landX = v1117;
        v1113.landY = v1118;
        v1113.seen = u24;
        local _ = i;
    end;

    for i, v in pairs(u14) do
        if v.seen ~= u24 then
            local art = v.art;

            if art then
                WorldSprites.Release(art);
            end;

            local mark = v.mark;

            if mark then
                WorldSprites.Release(mark);
            end;

            u14[i] = nil;
        end;
    end;

    if p1100 then
        for i = 1, #p1100 - 5, 6 do
            local v1119 = p1100[i];
            local v1120 = u15[v1119];

            if not v1120 then
                v1120 = {
                    ring = nil,
                    seen = 0,
                    uid = v1119,
                    x = p1100[i + 1],
                    y = p1100[i + 2],
                    radius = p1100[i + 3],
                    prog = p1100[i + 4],
                    kind = p1100[i + 5]
                };
                u15[v1119] = v1120;
            end;

            local v1121 = p1100[i + 2];
            local v1122 = p1100[i + 3];
            local v1123 = p1100[i + 4];
            local v1124 = p1100[i + 5];
            v1120.x = p1100[i + 1];
            v1120.y = v1121;
            v1120.radius = v1122;
            v1120.prog = v1123;
            v1120.kind = v1124;
            v1120.seen = u24;
            local _ = i;
        end;

        for i, v in pairs(u15) do
            if v.seen ~= u24 then
                local ring = v.ring;

                if ring then
                    WorldSprites.Release(ring);
                end;

                u15[i] = nil;
            end;
        end;
    end;
end;

local function updateDungeonMusic() -- Line: 5342
    -- upvalues: u10 (ref), DungeonConfig (copy), GameAudio (copy), WorldNames (copy), u11 (ref)
    if u10 == DungeonConfig.HUB_WORLD then
        GameAudio.SetDungeonMusic("world", "DungeonHub");

        return;
    end;

    if not (u10 and WorldNames.IsDungeon(u10)) then
        GameAudio.SetDungeonMusic("world", nil);

        return;
    end;

    if u11 and u11.phase == "cleared" then
        return;
    end;

    local v1125;

    if u11 and typeof(u11.room) == "number" then
        v1125 = u11.room;
    else
        v1125 = tonumber(string.match(u10, "^DUNGEON_(%d+)_")) or 0;
    end;

    local v1126;

    if u11 and typeof(u11.rooms) == "number" then
        v1126 = u11.rooms;
    else
        v1126 = DungeonConfig.ROOMS;
    end;

    if u11 and u11.phase == "lobby" or v1125 == 0 then
        GameAudio.SetDungeonMusic("world", "DungeonHub");

        return;
    end;

    if math.max(2, v1126 - 1) <= v1125 then
        GameAudio.SetDungeonMusic("world", "DungeonBattle2");

        return;
    end;

    GameAudio.SetDungeonMusic("world", "DungeonBattle1");
end;

Dungeon.OnClientEvent:Connect(function(p1127, p1128, p1129, p1130, p1131, p1132) -- Line: 5367
    -- upvalues: u11 (ref), u39 (copy), u95 (copy), clearCombatWorld (copy), PlayerGui (copy), u161 (ref), closeModal (copy), updateDungeonMusic (copy), GameAudio (copy), openResultsModal (copy), openLichShop (copy), u12 (ref), u10 (ref), DungeonConfig (copy), rebuildHubVisuals (copy), u25 (ref), RunService (copy), step (copy), paintHud (copy), openDeadModal (copy), Color3_fromRGB_ret6 (copy), LocalPlayer (copy), TILE_SIZE_X (copy), spawnBurst (copy), readTick (copy), popNumber (copy), u26 (ref), u27 (ref), u28 (ref), TileMath (copy), BowFx (copy), Color3_new_ret (copy), GuiService (copy)
    if p1127 ~= "state" or (typeof(p1129) ~= "table" or p1129.phase ~= "over") then
        if p1127 == "results" and typeof(p1128) == "table" then
            GameAudio.DuckDungeonMusic(0.28, 2.2);
            u95:CloseCurioModal(true);
            openResultsModal(p1128);

            return;
        end;

        if p1127 == "shopOpen" and typeof(p1128) == "table" then
            openLichShop(p1128);

            return;
        end;

        if p1127 == "shrineOpen" and (typeof(p1128) == "table" and u39.openShrineModal) then
            u39.openShrineModal(p1128);

            return;
        end;

        if p1127 == "notice" and typeof(p1128) == "string" then
            if u11 ~= nil then
                local v1133;

                if typeof(p1129) == "boolean" then
                    v1133 = p1129;
                else
                    v1133 = nil;
                end;

                u95:ShowNotice(p1128, v1133);
                GameAudio.Play("Click", nil, 0.85, p1129 == true and 1.12 or 0.72);
            end;

            return;
        end;

        if p1127 == "hub" and typeof(p1128) == "table" then
            u12 = p1128;

            if u10 == DungeonConfig.HUB_WORLD then
                rebuildHubVisuals();
            end;

            return;
        end;

        if p1127 == "invite" and typeof(p1128) == "table" then
            u39.showInvite(p1128);

            return;
        end;

        if p1127 == "screen" and (typeof(p1128) == "table" and (typeof(p1128.party) == "table" and (typeof(p1128.party.invites) == "table" and u39.syncInvites))) then
            u39.syncInvites(p1128.party.invites, p1128.party.inParty == true);
        end;

        if typeof(p1128) ~= "string" or p1128 ~= u10 then
            return;
        end;

        if p1127 == "state" and typeof(p1129) == "table" then
            local v1134 = u11 and u11.phase;
            u11 = p1129;
            u39.flaskCharges = tonumber(p1129.flaskCharges) or 0;
            u39.flaskMax = tonumber(p1129.flaskMax) or 3;
            u39.flaskReadyAt = tonumber(p1129.flaskReadyAt) or 0;
            u39.flaskCooldown = tonumber(p1129.flaskCooldown) or 10;
            local v1135 = tonumber(p1129.hp) or 0;
            local v1136 = tonumber(p1129.maxHp) or 1;
            local v1137 = v1135 / math.max(1, v1136);
            u39.hpFrac = math.clamp(v1137, 0, 1);

            if typeof(p1129.petTeam) == "table" then
                u39.petTeam = p1129.petTeam;
            end;

            if typeof(p1129.activePetSlot) == "number" then
                u39.activePetSlot = p1129.activePetSlot;
            end;

            if p1129.phase == "lobby" and v1134 ~= "lobby" then
                clearCombatWorld();
            end;

            if p1129.phase == "cleared" and v1134 ~= "cleared" then
                GameAudio.DuckDungeonMusic(0.32, 1.15);
            end;

            updateDungeonMusic();
            local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

            if FireflyTopia_HUD then
                FireflyTopia_HUD:SetAttribute("DungeonMode", true);
            end;

            if not u25 then
                u39.lastStep = os.clock();
                u25 = true;
                RunService:BindToRenderStep("DungeonPresentation", Enum.RenderPriority.Camera.Value + 2, step);
            end;

            paintHud(os.clock());

            if not p1129.domains then
                if typeof(p1129.curioOffers) == "table" and #p1129.curioOffers > 0 then
                    u95:OpenCurioModal(p1129.curioOffers, tonumber(p1129.curioRerolls) or 0);
                elseif u95:IsCurioOpen() then
                    u95:CloseCurioModal();
                end;
            end;

            if u161 == "shop" then
                if p1129.phase == "lobby" then
                    openLichShop(p1129);
                else
                    closeModal();
                end;
            elseif u161 == "shrine" and (p1129.phase ~= "lobby" or not p1129.shrineAvailable) then
                closeModal();
            end;

            if p1129.status == "dead" or p1129.status == "downed" then
                openDeadModal(p1129);

                return;
            end;

            if u161 == "dead" and p1129.status == "alive" then
                closeModal();

                return;
            end;
        else
            if p1127 == "eventBanner" and typeof(p1129) == "string" then
                local v1138;

                if p1129 == "swarmSurge" then
                    v1138 = Color3.fromRGB(255, 118, 148);
                elseif p1129 == "frenziedRoom" then
                    v1138 = Color3.fromRGB(255, 86, 112);
                elseif p1129 == "ascensionBanner" then
                    v1138 = Color3.fromRGB(255, 196, 86);
                else
                    v1138 = Color3_fromRGB_ret6;
                end;

                u95:ShowClearBanner(tostring(p1130 or "Special Event!"), v1138, 3);
                local Character = LocalPlayer.Character;

                if Character then
                    Character = Character.PrimaryPart;
                end;

                local v1139, v1140;

                if Character then
                    v1139 = Character.Position.X / TILE_SIZE_X;
                    v1140 = Character.Position.Y / TILE_SIZE_X;
                else
                    v1139 = nil;
                    v1140 = nil;
                end;

                if v1139 and v1140 then
                    if p1129 == "swarmSurge" or (p1129 == "frenziedRoom" or p1129 == "ascensionBanner") then
                        spawnBurst("ambushCrest", v1139, v1140 + 0.6, 1, 0.55, 2);
                    else
                        spawnBurst(p1129 == "vault" and "vaultSparkle" or "ambushCrest", v1139, v1140 + 0.6, 1, 0.55, 1.85);
                    end;
                end;

                if p1129 == "swarmSurge" or (p1129 == "frenziedRoom" or p1129 == "ascensionBanner") then
                    GameAudio.Play("DungeonBossSlam", nil, 0.75, p1129 == "ascensionBanner" and 1.05 or 1.25);

                    return;
                end;

                GameAudio.Play("Notification");

                return;
            end;

            if p1127 == "tick" and (typeof(p1129) == "table" and typeof(p1130) == "table") then
                if typeof(p1131) ~= "table" then
                    p1131 = nil;
                end;

                readTick(p1129, p1130, p1131);

                if typeof(p1132) == "table" then
                    u39.bossTick = p1132;
                    u95:PaintBoss(p1132, os.clock());

                    return;
                end;
            else
                if p1127 == "hit" and typeof(p1129) == "table" then
                    local v1141 = false;

                    for i = 1, #p1129 - 4, 5 do
                        local v1142 = tonumber(p1129[i + 3]) or 0;
                        local v1143 = p1129[i + 4] == 1;
                        popNumber(p1129[i], p1129[i + 1], p1129[i + 2], v1142, v1143);

                        if v1142 >= 1 and not v1143 then
                            local os_clock_ret = os.clock();
                            u26 = math.max(u26, os_clock_ret + (v1142 == 3 and 0.16 or 0.12));
                        end;

                        local v1144;

                        if v1143 and not v1141 then
                            u95:FlashHurt(os.clock());
                            GameAudio.Play("DungeonPlayerHurt", nil, 1, 0.96 + math.random() * 0.08);
                            v1144 = i;
                            v1141 = true;
                        else
                            v1144 = i;
                        end;
                    end;

                    return;
                end;

                if p1127 == "fx" and typeof(p1129) == "string" then
                    local os_clock_ret = os.clock();

                    if p1129 == "soulOrb" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                        u39.pushOrb({
                            art = nil,
                            x = p1130,
                            y = p1131,
                            born = os_clock_ret
                        });

                        if os_clock_ret - u39.lastKillAudioAt >= 0.09 then
                            u39.lastKillAudioAt = os_clock_ret;
                            GameAudio.Play("DungeonMobKill", nil, 1, 0.95 + math.random() * 0.1);

                            return;
                        end;
                    else
                        if p1129 == "dummyHit" then
                            u27 = os_clock_ret + 0.25;
                            u28 = -u28;

                            if typeof(p1130) == "number" and typeof(p1131) == "number" then
                                spawnBurst("hitSpark", p1130, p1131 + 0.25, 1, 0.24, 1.35);
                            end;

                            GameAudio.Play("DungeonHit", nil, 0.9, 0.94 + math.random() * 0.12);

                            return;
                        end;

                        if p1129 == "mimic" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                            spawnBurst("mimic", p1130, p1131 + 0.6, 1, 0.55, 1.45);
                            GameAudio.Play("DungeonMimic");

                            return;
                        end;

                        if p1129 == "block" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                            spawnBurst("block", p1130, p1131, typeof(p1132) ~= "number" and 1 or p1132, 0.28, 1.35);
                            GameAudio.Play("DungeonBlock", nil, 1, 0.95 + math.random() * 0.1);

                            return;
                        end;

                        if p1129 == "hitSpark" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                            spawnBurst("hitSpark", p1130, p1131, 1, 0.22, 1.25);

                            if os_clock_ret - u39.lastHitAudioAt >= 0.05 then
                                u39.lastHitAudioAt = os_clock_ret;
                                GameAudio.Play("DungeonHit", nil, 1, 0.94 + math.random() * 0.12);

                                return;
                            end;
                        else
                            if p1129 == "critBurst" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("critBurst", p1130, p1131, 1, 0.3, 1.75);
                                u39.lastHitAudioAt = os_clock_ret;
                                GameAudio.Play("DungeonCrit", nil, 1, 0.97 + math.random() * 0.07);

                                return;
                            end;

                            if p1129 == "slimeSplit" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("slimeSplit", p1130, p1131, 1, 0.36, 1.65);
                                GameAudio.Play("DungeonSlimeSplit", nil, 1, 0.95 + math.random() * 0.1);

                                return;
                            end;

                            if p1129 == "swarmSplit" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("slimeSplit", p1130, p1131, 1, 0.42, 1.9);
                                GameAudio.Play("DungeonSlimeSplit", nil, 1, 1.22);

                                return;
                            end;

                            if p1129 == "sporeBurst" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("shrineBurst", p1130, p1131, 1, 0.44, 2.05);
                                GameAudio.Play("DungeonSlimeSplit", nil, 0.95, 0.85);

                                return;
                            end;

                            if p1129 == "frostShatter" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("frostShatter", p1130, p1131, 1, 0.42, 2.4);
                                GameAudio.Play("DungeonBossSlam", nil, 1.05, 0.92 + math.random() * 0.08);

                                return;
                            end;

                            if p1129 == "firePillar" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("firePillar", p1130, p1131, 1, 0.42, 2.1);
                                GameAudio.Play("DungeonBossSlam", nil, 0.85, 1.15);

                                return;
                            end;

                            if p1129 == "fireBlast" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("fireBlast", p1130, p1131, 1, 0.4, 2.45);
                                GameAudio.Play("DungeonBossSlam", nil, 1, 1.05);

                                return;
                            end;

                            if p1129 == "fireBlinkPoof" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("fireBlinkPoof", p1130, p1131, 1, 0.36, 1.8);

                                return;
                            end;

                            if p1129 == "burnSparks" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("burnSparks", p1130, p1131, 1, 0.28, 1.25);

                                return;
                            end;

                            if p1129 == "vaultSparkle" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("vaultSparkle", p1130, p1131, 1, 0.38, 1.55);
                                GameAudio.Play("DungeonMobKill", nil, 1, 1.22);

                                return;
                            end;

                            if p1129 == "shrineBurst" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("shrineBurst", p1130, p1131, 1, 0.48, 1.75);
                                GameAudio.Play("DungeonHealBuff", nil, 1, 0.92);

                                return;
                            end;

                            if p1129 == "ambushCrest" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("ambushCrest", p1130, p1131, 1, 0.48, 1.85);

                                return;
                            end;

                            if (p1129 == "heal" or p1129 == "revive") and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("heal", p1130, p1131 + 0.3, 1, 0.48, 1.5);
                                GameAudio.Play("DungeonHealBuff");

                                return;
                            end;

                            if p1129 == "summonCast" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                local v1145 = p1132 == 1;
                                local v1146;

                                if v1145 then
                                    v1146 = u39.BURST_SUMMON_CINDER_TINT;
                                else
                                    v1146 = u39.BURST_SUMMON_FROST_TINT;
                                end;

                                spawnBurst(v1145 and "summonCastFire" or "summonCast", p1130, p1131, 1, 0.42, 2.4, v1146);

                                if os_clock_ret - u39.lastSummonAudioAt >= 0.16 then
                                    u39.lastSummonAudioAt = os_clock_ret;
                                    GameAudio.Play("DungeonBossSlam", nil, 0.78, v1145 and 1.18 or 0.88);

                                    return;
                                end;
                            elseif p1129 == "chargeImpact" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                spawnBurst("chargeImpact", p1130, p1131, typeof(p1132) == "number" and p1132 < 0 and -1 or 1, 0.28, 1.9, u39.BURST_CHARGE_TINT);

                                if os_clock_ret - u39.lastChargeAudioAt >= 0.1 then
                                    u39.lastChargeAudioAt = os_clock_ret;
                                    GameAudio.Play("BattleBreak", nil, 0.65, 0.95 + math.random() * 0.1);

                                    return;
                                end;
                            else
                                if (p1129 == "fireflyIgnite" or (p1129 == "fireflySweep" or (p1129 == "fireflyDive" or p1129 == "fireflySpread"))) and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                    u39.FireflyDelveFx.Play(p1129, p1130, p1131, p1132);

                                    return;
                                end;

                                if p1129 == "bowShot" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                    local v1147 = tonumber(p1132.step) or 1;
                                    local v1148 = tonumber(p1132.dir) and tonumber(p1132.dir) < 0 and -1 or 1;
                                    local v1149 = tonumber(p1132.level) or 5;
                                    local v1150 = TileMath.PlaneZ() + 0.35;
                                    local Vector3_new_ret = Vector3.new((p1130 + v1148 * 0.55) * TILE_SIZE_X, (p1131 + 0.15) * TILE_SIZE_X, v1150);
                                    local targets = p1132.targets;

                                    if typeof(targets) == "table" then
                                        for i, v in ipairs(targets) do
                                            if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                local Vector3_new_ret2 = Vector3.new(v[1] * TILE_SIZE_X, v[2] * TILE_SIZE_X, v1150);
                                                BowFx.DungeonArrow(Vector3_new_ret, Vector3_new_ret2, v1147 == 3, v1147 == 3, (i - 1) * 0.055, v1149);
                                            end;
                                        end;

                                        return;
                                    end;
                                else
                                    if p1129 == "bowSpecial" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                        local v1151 = tonumber(p1132.level) or 5;
                                        local v1152 = TileMath.PlaneZ() + 0.35;
                                        local Vector3_new_ret = Vector3.new(p1130 * TILE_SIZE_X, p1131 * TILE_SIZE_X, v1152);
                                        local v1153 = {};
                                        local targets = p1132.targets;

                                        if typeof(targets) == "table" then
                                            for _, v in ipairs(targets) do
                                                if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                    local Vector3_new_ret2 = Vector3.new(v[1] * TILE_SIZE_X, v[2] * TILE_SIZE_X, v1152);
                                                    table.insert(v1153, Vector3_new_ret2);
                                                end;
                                            end;
                                        end;

                                        BowFx.DungeonStarfall(Vector3_new_ret, v1153, v1151);
                                        u26 = os_clock_ret + 0.18;
                                        GameAudio.Play("DungeonCrit", nil, 1.05, 1.06);

                                        return;
                                    end;

                                    if p1129 == "hatToss" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                        local v1154 = tonumber(p1132.step) or 1;
                                        local v1155 = tonumber(p1132.dir) and tonumber(p1132.dir) < 0 and -1 or 1;
                                        local v1156 = tonumber(p1132.level) or 6;
                                        local v1157 = TileMath.PlaneZ() + 0.35;
                                        local Vector3_new_ret = Vector3.new(p1130 * TILE_SIZE_X, (p1131 + 0.55) * TILE_SIZE_X, v1157);
                                        local v1158 = {};

                                        if typeof(p1132.targets) == "table" then
                                            for _, v in ipairs(p1132.targets) do
                                                if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                    local Vector3_new_ret2 = Vector3.new(v[1] * TILE_SIZE_X, v[2] * TILE_SIZE_X, v1157);
                                                    table.insert(v1158, Vector3_new_ret2);
                                                end;
                                            end;
                                        end;

                                        local Character = LocalPlayer.Character;

                                        if Character then
                                            Character = Character.PrimaryPart;
                                        end;

                                        local v1159, v1160;

                                        if Character then
                                            v1159 = Character.Position.X / TILE_SIZE_X;
                                            v1160 = Character.Position.Y / TILE_SIZE_X;
                                        else
                                            v1159 = nil;
                                            v1160 = nil;
                                        end;

                                        local v1161;

                                        if v1159 == nil or (v1160 == nil or math.abs(v1159 - p1130) > 1.6) then
                                            v1161 = false;
                                        else
                                            v1161 = math.abs(v1160 - p1131) <= 1.6;
                                        end;

                                        local v1162;

                                        if v1161 then
                                            v1162 = LocalPlayer.Character;
                                        else
                                            v1162 = nil;
                                        end;

                                        u39.HatFx.DungeonToss(Vector3_new_ret, v1158, v1154, v1156, v1155, v1162);

                                        return;
                                    end;

                                    if p1129 == "hatEncore" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                        local v1163 = tonumber(p1132.level) or 6;
                                        local v1164 = tonumber(p1132.duration) or 10;
                                        local v1165 = TileMath.PlaneZ() + 0.35;
                                        local Vector3_new_ret = Vector3.new(p1130 * TILE_SIZE_X, p1131 * TILE_SIZE_X, v1165);
                                        local v1166 = tonumber(p1132.centerX) or p1130;
                                        local v1167 = tonumber(p1132.centerY) or p1131;
                                        local Vector3_new_ret2 = Vector3.new(v1166 * TILE_SIZE_X, v1167 * TILE_SIZE_X, v1165);
                                        local v1168 = {};

                                        if typeof(p1132.targets) == "table" then
                                            for _, v in ipairs(p1132.targets) do
                                                if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                    local Vector3_new_ret3 = Vector3.new(v[1] * TILE_SIZE_X, v[2] * TILE_SIZE_X, v1165);
                                                    table.insert(v1168, Vector3_new_ret3);
                                                end;
                                            end;
                                        end;

                                        u39.localEncoreUntil = math.max(u39.localEncoreUntil, os_clock_ret + v1164);
                                        u39.HatFx.DungeonEncore(Vector3_new_ret, Vector3_new_ret2, v1168, v1163, v1164);
                                        u26 = os_clock_ret + 0.22;
                                        GameAudio.Play("DungeonHealBuff", nil, 0.95, 1.18);
                                        GameAudio.Play("DungeonCrit", nil, 1.05, 1.12);

                                        return;
                                    end;

                                    if p1129 == "scepterBolt" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                        local v1169 = tonumber(p1132.step) or 1;
                                        local v1170 = tonumber(p1132.dir) and tonumber(p1132.dir) < 0 and -1 or 1;

                                        if typeof(p1132.targets) == "table" then
                                            for i, v in ipairs(p1132.targets) do
                                                if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                    u39.pushCustomFx({
                                                        kind = "scepterOrb",
                                                        life = 0.2,
                                                        burst = true,
                                                        art = nil,
                                                        x0 = p1130 + v1170 * 0.65,
                                                        y0 = p1131 + 0.25,
                                                        x1 = v[1],
                                                        y1 = v[2],
                                                        born = os_clock_ret + (i - 1) * 0.04,
                                                        heavy = v1169 == 3
                                                    });
                                                end;
                                            end;

                                            return;
                                        end;
                                    else
                                        if p1129 == "scepterSpecial" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                            u39.pushCustomFx({
                                                kind = "scepterRift",
                                                life = 0.55,
                                                size = 2.1,
                                                art = nil,
                                                x0 = p1130,
                                                y0 = p1131 + 1.1,
                                                born = os_clock_ret
                                            });

                                            if typeof(p1132.targets) == "table" then
                                                for i, v in ipairs(p1132.targets) do
                                                    if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                        local v1171 = (i - 1) * 0.06;
                                                        u39.pushCustomFx({
                                                            kind = "scepterRift",
                                                            life = 0.42,
                                                            size = 1.45,
                                                            art = nil,
                                                            x0 = v[1],
                                                            y0 = v[2] + 1.6,
                                                            born = os_clock_ret + v1171
                                                        });
                                                        u39.pushCustomFx({
                                                            kind = "scepterOrb",
                                                            life = 0.18,
                                                            heavy = true,
                                                            burst = true,
                                                            art = nil,
                                                            x0 = v[1] + (math.random() - 0.5) * 0.6,
                                                            y0 = v[2] + 3.2,
                                                            x1 = v[1],
                                                            y1 = v[2],
                                                            born = os_clock_ret + v1171
                                                        });
                                                    end;
                                                end;
                                            end;

                                            u26 = math.max(u26, os_clock_ret + 0.16);
                                            GameAudio.Play("Forcefield", nil, 0.9, 1.12);
                                            GameAudio.Play("DungeonCrit", nil, 0.9, 1.08);

                                            return;
                                        end;

                                        if p1129 == "scytheSlash" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                            local v1172 = tonumber(p1132.step) or 1;
                                            local v1173 = tonumber(p1132.dir) and tonumber(p1132.dir) < 0 and -1 or 1;
                                            local v1174 = tonumber(p1132.range) or 4.4;
                                            u39.pushCustomFx({
                                                kind = "scytheSlash",
                                                life = 0.25,
                                                art = nil,
                                                x0 = p1130 + v1173 * (v1174 * 0.48),
                                                y0 = p1131 + 0.15,
                                                dir = v1173,
                                                w = v1174 * (v1172 == 3 and 1.05 or 0.88),
                                                h = v1172 == 3 and 3.2 or 2.5,
                                                born = os_clock_ret
                                            });

                                            if p1132.hit == true then
                                                u39.pushCustomFx({
                                                    kind = "scytheHit",
                                                    life = 0.3,
                                                    art = nil,
                                                    x0 = p1130 + v1173 * (v1174 * 0.62),
                                                    y0 = p1131 + 0.2,
                                                    size = v1172 == 3 and 2.4 or 1.8,
                                                    heavy = v1172 == 3,
                                                    born = os_clock_ret + 0.04
                                                });

                                                return;
                                            end;
                                        else
                                            if p1129 == "scytheSpecial" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                local v1175 = tonumber(p1132.range) or 6.5;
                                                u39.pushCustomFx({
                                                    kind = "scytheRing",
                                                    life = 0.48,
                                                    art = nil,
                                                    x0 = p1130,
                                                    y0 = p1131 + 0.15,
                                                    size = v1175 * 1.45,
                                                    born = os_clock_ret
                                                });
                                                u39.pushCustomFx({
                                                    kind = "scytheSlash",
                                                    dir = 1,
                                                    w = 4.6,
                                                    h = 3.4,
                                                    life = 0.3,
                                                    art = nil,
                                                    x0 = p1130 + 1.8,
                                                    y0 = p1131 + 0.2,
                                                    born = os_clock_ret
                                                });
                                                u39.pushCustomFx({
                                                    kind = "scytheSlash",
                                                    dir = -1,
                                                    w = 4.6,
                                                    h = 3.4,
                                                    life = 0.3,
                                                    art = nil,
                                                    x0 = p1130 - 1.8,
                                                    y0 = p1131 + 0.2,
                                                    born = os_clock_ret + 0.06
                                                });

                                                if typeof(p1132.targets) == "table" then
                                                    for i, v in ipairs(p1132.targets) do
                                                        if typeof(v) == "table" and (typeof(v[1]) == "number" and typeof(v[2]) == "number") then
                                                            u39.pushCustomFx({
                                                                kind = "scytheHit",
                                                                size = 2.3,
                                                                heavy = true,
                                                                life = 0.34,
                                                                art = nil,
                                                                x0 = v[1],
                                                                y0 = v[2],
                                                                born = os_clock_ret + (i - 1) * 0.05
                                                            });
                                                        end;
                                                    end;
                                                end;

                                                u26 = math.max(u26, os_clock_ret + 0.2);
                                                GameAudio.Play("DungeonSlash3", nil, 1.05, 0.78);
                                                GameAudio.Play("DungeonCrit", nil, 1, 0.96);

                                                return;
                                            end;

                                            if p1129 == "breakBurst" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                local v1176 = TileMath.PlaneZ() + 0.36;
                                                u39.HatFx.SuperBreakBurst(Vector3.new(p1130 * TILE_SIZE_X, p1131 * TILE_SIZE_X, v1176), false);
                                                u26 = math.max(u26, os_clock_ret + 0.14);
                                                GameAudio.Play("DungeonCrit", nil, 1, 1.24);

                                                return;
                                            end;

                                            if p1129 == "superBreak" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                local v1177 = TileMath.PlaneZ() + 0.38;
                                                u39.HatFx.SuperBreakBurst(Vector3.new(p1130 * TILE_SIZE_X, p1131 * TILE_SIZE_X, v1177), true);
                                                u26 = math.max(u26, os_clock_ret + 0.16);
                                                GameAudio.Play("DungeonCrit", nil, 1.1, 0.92 + math.random() * 0.08);

                                                return;
                                            end;

                                            if p1129 == "reaction" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                local v1178 = u39.ElementalReactions.ReactionFromId(tonumber(p1132) or 0);
                                                local v1179;

                                                if v1178 then
                                                    v1179 = v1178.color;
                                                else
                                                    v1179 = Color3_fromRGB_ret6;
                                                end;

                                                u39.pushCustomFx({
                                                    kind = "reactionRing",
                                                    life = 0.36,
                                                    art = nil,
                                                    x0 = p1130,
                                                    y0 = p1131,
                                                    size = v1178 and (v1178.key == "Overload" or (v1178.key == "Burgeon" or (v1178.key == "Swirl" or v1178.key == "Superconduct"))) and 4.6 or 3,
                                                    tint = v1179,
                                                    born = os_clock_ret
                                                });
                                                spawnBurst("critBurst", p1130, p1131, 1, 0.32, 1.45, v1179);
                                                u26 = math.max(u26, os_clock_ret + 0.12);
                                                GameAudio.Play("DungeonCrit", nil, 0.95, 1.04 + math.random() * 0.12);

                                                return;
                                            end;

                                            if (p1129 == "petAssist" or p1129 == "petBasic") and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                local v1180 = tonumber(p1132.tx);
                                                local v1181 = tonumber(p1132.ty);

                                                if v1180 and v1181 then
                                                    local v1182 = u39.ElementalReactions.FromId(tonumber(p1132.el) or 0);
                                                    local v1183;

                                                    if v1182 then
                                                        v1183 = u39.ElementalReactions.INFO[v1182];
                                                    else
                                                        v1183 = nil;
                                                    end;

                                                    local v1184;

                                                    if v1183 then
                                                        v1184 = v1183.color;
                                                    else
                                                        v1184 = Color3_fromRGB_ret6;
                                                    end;

                                                    local v1185 = p1132.combustion == true;
                                                    local v1186;

                                                    if v1185 then
                                                        v1186 = Color3.fromRGB(54, 224, 174):Lerp(v1184, 0.45);
                                                    else
                                                        v1186 = v1184;
                                                    end;

                                                    u39.pushCustomFx({
                                                        kind = "elemBolt",
                                                        life = 0.22,
                                                        art = nil,
                                                        x0 = p1130,
                                                        y0 = p1131,
                                                        x1 = v1180,
                                                        y1 = v1181,
                                                        size = v1185 and 1.4 or 1.05,
                                                        arc = v1185 and 0.55 or 0.95,
                                                        tint = v1186,
                                                        born = os_clock_ret
                                                    });

                                                    if v1185 then
                                                        spawnBurst("critBurst", v1180, v1181, 1, 0.3, 1.45, v1184);

                                                        return;
                                                    end;

                                                    spawnBurst("hitSpark", v1180, v1181, 1, 0.26, 1.15, v1184);

                                                    return;
                                                end;
                                            else
                                                if p1129 == "combustion" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                    local Color3_fromRGB_ret13 = Color3.fromRGB(54, 224, 174);
                                                    local Color3_fromRGB_ret14 = Color3.fromRGB(255, 118, 56);
                                                    u39.pushCustomFx({
                                                        kind = "reactionRing",
                                                        size = 6.2,
                                                        life = 0.46,
                                                        art = nil,
                                                        x0 = p1130,
                                                        y0 = p1131,
                                                        tint = Color3_fromRGB_ret13,
                                                        born = os_clock_ret
                                                    });
                                                    u39.pushCustomFx({
                                                        kind = "reactionRing",
                                                        size = 4.6,
                                                        life = 0.4,
                                                        art = nil,
                                                        x0 = p1130,
                                                        y0 = p1131,
                                                        tint = Color3_fromRGB_ret14,
                                                        born = os_clock_ret + 0.05
                                                    });
                                                    spawnBurst("petBurst", p1130, p1131, 1, 0.5, 2.8, Color3_new_ret:Lerp(Color3_fromRGB_ret13, 0.5));
                                                    u26 = math.max(u26, os_clock_ret + 0.22);
                                                    GameAudio.Play("BattleBreak", nil, 1.05, 1.08);
                                                    GameAudio.Play("DungeonCrit", nil, 1.1, 1.02);

                                                    return;
                                                end;

                                                if p1129 == "fireImplant" and not (GuiService.ReducedMotionEnabled or (typeof(p1130) ~= "number" or typeof(p1131) ~= "number")) then
                                                    local Color3_fromRGB_ret13 = Color3.fromRGB(255, 108, 62);
                                                    u39.pushCustomFx({
                                                        kind = "reactionRing",
                                                        size = 2.4,
                                                        life = 0.3,
                                                        art = nil,
                                                        x0 = p1130,
                                                        y0 = p1131,
                                                        tint = Color3_fromRGB_ret13,
                                                        born = os_clock_ret
                                                    });
                                                    spawnBurst("hitSpark", p1130, p1131, 1, 0.24, 1.15, Color3_fromRGB_ret13);

                                                    return;
                                                end;

                                                if p1129 == "hyperbloomBolt" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                    local v1187 = tonumber(p1132.tx);
                                                    local v1188 = tonumber(p1132.ty);

                                                    if v1187 and v1188 then
                                                        local Color3_fromRGB_ret13 = Color3.fromRGB(116, 255, 186);
                                                        u39.pushCustomFx({
                                                            kind = "elemBolt",
                                                            size = 1.25,
                                                            arc = 1.35,
                                                            life = 0.24,
                                                            art = nil,
                                                            x0 = p1130,
                                                            y0 = p1131 + 0.3,
                                                            x1 = v1187,
                                                            y1 = v1188,
                                                            tint = Color3_fromRGB_ret13,
                                                            born = os_clock_ret
                                                        });
                                                        spawnBurst("critBurst", v1187, v1188, 1, 0.32, 1.5, Color3_fromRGB_ret13);

                                                        return;
                                                    end;
                                                elseif p1129 == "chainArc" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                    local v1189 = tonumber(p1132.tx);
                                                    local v1190 = tonumber(p1132.ty);

                                                    if v1189 and v1190 then
                                                        local Color3_fromRGB_ret13 = Color3.fromRGB(204, 140, 255);
                                                        u39.pushCustomFx({
                                                            kind = "elemBolt",
                                                            size = 0.9,
                                                            arc = 0.45,
                                                            life = 0.16,
                                                            art = nil,
                                                            x0 = p1130,
                                                            y0 = p1131,
                                                            x1 = v1189,
                                                            y1 = v1190,
                                                            tint = Color3_fromRGB_ret13,
                                                            born = os_clock_ret
                                                        });
                                                        spawnBurst("hitSpark", v1189, v1190, 1, 0.24, 1.1, Color3_fromRGB_ret13);

                                                        return;
                                                    end;
                                                else
                                                    if p1129 == "elemShieldBreak" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                        local v1191 = u39.resolveElemKey(p1132);
                                                        local v1192;

                                                        if v1191 then
                                                            v1192 = u39.ElementalReactions.INFO[v1191];
                                                        else
                                                            v1192 = nil;
                                                        end;

                                                        local v1193;

                                                        if v1192 then
                                                            v1193 = Color3_new_ret:Lerp(v1192.color, 0.45);
                                                        else
                                                            v1193 = Color3_fromRGB_ret6;
                                                        end;

                                                        spawnBurst("elemShieldBreak", p1130, p1131, 1, 0.46, 2.7, v1193);
                                                        u39.pushCustomFx({
                                                            kind = "reactionRing",
                                                            size = 4.8,
                                                            life = 0.4,
                                                            art = nil,
                                                            x0 = p1130,
                                                            y0 = p1131,
                                                            tint = v1193,
                                                            born = os_clock_ret
                                                        });
                                                        u26 = math.max(u26, os_clock_ret + 0.2);
                                                        GameAudio.Play("BattleBreak", nil, 1, 1.04);
                                                        GameAudio.Play("DungeonBossSlam", nil, 0.9, 1.15);

                                                        return;
                                                    end;

                                                    if p1129 == "petBurst" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                        local v1194 = u39.resolveElemKey(p1132.el);
                                                        local v1195;

                                                        if v1194 then
                                                            v1195 = u39.ElementalReactions.INFO[v1194];
                                                        else
                                                            v1195 = nil;
                                                        end;

                                                        local v1196;

                                                        if v1195 then
                                                            v1196 = v1195.color;
                                                        else
                                                            v1196 = Color3_fromRGB_ret6;
                                                        end;

                                                        spawnBurst("petBurst", p1130, p1131, 1, 0.44, 2.4, Color3_new_ret:Lerp(v1196, 0.4));
                                                        local v1197 = tonumber(p1132.tx);
                                                        local v1198 = tonumber(p1132.ty);

                                                        if v1197 and v1198 then
                                                            u39.pushCustomFx({
                                                                kind = "elemBolt",
                                                                size = 1.45,
                                                                arc = 0.85,
                                                                life = 0.24,
                                                                art = nil,
                                                                x0 = p1130,
                                                                y0 = p1131,
                                                                x1 = v1197,
                                                                y1 = v1198,
                                                                tint = v1196,
                                                                born = os_clock_ret
                                                            });
                                                            spawnBurst("petBurst", v1197, v1198, 1, 0.4, 2.1, v1196);
                                                        end;

                                                        u26 = math.max(u26, os_clock_ret + 0.18);
                                                        GameAudio.Play("DungeonCrit", nil, 1.05, 1.14);

                                                        return;
                                                    end;

                                                    if p1129 == "petSwap" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                        local v1199;

                                                        if typeof(p1132) == "table" then
                                                            v1199 = u39.resolveElemKey(p1132.el);
                                                        else
                                                            v1199 = u39.resolveElemKey(p1132);
                                                        end;

                                                        local v1200;

                                                        if v1199 then
                                                            v1200 = u39.ElementalReactions.INFO[v1199];
                                                        else
                                                            v1200 = nil;
                                                        end;

                                                        local v1201;

                                                        if v1200 then
                                                            v1201 = v1200.color;
                                                        else
                                                            v1201 = Color3_fromRGB_ret6;
                                                        end;

                                                        u39.pushCustomFx({
                                                            kind = "reactionRing",
                                                            size = 2.6,
                                                            life = 0.3,
                                                            art = nil,
                                                            x0 = p1130,
                                                            y0 = p1131 + 0.15,
                                                            tint = v1201,
                                                            born = os_clock_ret
                                                        });
                                                        spawnBurst("petBurst", p1130, p1131 + 0.2, 1, 0.32, 1.55, Color3_new_ret:Lerp(v1201, 0.5));
                                                        GameAudio.Play("TabSwitch", nil, 0.92, 1.1);

                                                        return;
                                                    end;

                                                    if p1129 == "petSkill" and (typeof(p1130) == "number" and (typeof(p1131) == "number" and typeof(p1132) == "table")) then
                                                        local v1202 = u39.resolveElemKey(p1132.el);
                                                        local v1203;

                                                        if v1202 then
                                                            v1203 = u39.ElementalReactions.INFO[v1202];
                                                        else
                                                            v1203 = nil;
                                                        end;

                                                        local v1204;

                                                        if v1203 then
                                                            v1204 = v1203.color;
                                                        else
                                                            v1204 = Color3_fromRGB_ret6;
                                                        end;

                                                        local v1205 = tonumber(p1132.tx);
                                                        local v1206 = tonumber(p1132.ty);

                                                        if v1205 and v1206 then
                                                            u39.pushCustomFx({
                                                                kind = "elemBolt",
                                                                size = 1.25,
                                                                arc = 0.85,
                                                                life = 0.22,
                                                                art = nil,
                                                                x0 = p1130,
                                                                y0 = p1131 + 0.25,
                                                                x1 = v1205,
                                                                y1 = v1206,
                                                                tint = v1204,
                                                                born = os_clock_ret
                                                            });
                                                            u39.pushCustomFx({
                                                                kind = "reactionRing",
                                                                size = 3.8,
                                                                life = 0.36,
                                                                art = nil,
                                                                x0 = v1205,
                                                                y0 = v1206,
                                                                tint = v1204,
                                                                born = os_clock_ret + 0.08
                                                            });
                                                            spawnBurst("hitSpark", v1205, v1206, 1, 0.3, 1.45, v1204);
                                                        else
                                                            u39.pushCustomFx({
                                                                kind = "reactionRing",
                                                                size = 3.4,
                                                                life = 0.36,
                                                                art = nil,
                                                                x0 = p1130,
                                                                y0 = p1131 + 0.15,
                                                                tint = v1204,
                                                                born = os_clock_ret
                                                            });
                                                            spawnBurst("petBurst", p1130, p1131 + 0.2, 1, 0.36, 1.75, v1204);
                                                        end;

                                                        if p1132.role == "Mender" then
                                                            spawnBurst("heal", p1130, p1131 + 0.3, 1, 0.42, 1.35, Color3.fromRGB(110, 245, 175));
                                                        end;

                                                        GameAudio.Play("DungeonCrit", nil, 0.88, 1.18);

                                                        return;
                                                    end;

                                                    if p1129 == "altarHit" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                        local v1207 = u39.resolveElemKey(p1132);
                                                        local v1208;

                                                        if v1207 then
                                                            v1208 = u39.ElementalReactions.INFO[v1207];
                                                        else
                                                            v1208 = nil;
                                                        end;

                                                        local v1209;

                                                        if v1208 then
                                                            v1209 = v1208.color;
                                                        else
                                                            v1209 = Color3_fromRGB_ret6;
                                                        end;

                                                        spawnBurst("altarHit", p1130, p1131, 1, 0.36, 1.65, v1209);
                                                        GameAudio.Play("DungeonHit", nil, 0.95, 1.18);

                                                        return;
                                                    end;

                                                    if p1129 == "altarBurst" and (typeof(p1130) == "number" and typeof(p1131) == "number") then
                                                        spawnBurst("altarBurst", p1130, p1131, 1, 0.52, 2.8, Color3_fromRGB_ret6);
                                                        u39.pushCustomFx({
                                                            kind = "reactionRing",
                                                            size = 5.4,
                                                            life = 0.44,
                                                            art = nil,
                                                            x0 = p1130,
                                                            y0 = p1131,
                                                            tint = Color3_fromRGB_ret6,
                                                            born = os_clock_ret
                                                        });
                                                        u26 = math.max(u26, os_clock_ret + 0.2);
                                                        GameAudio.Play("DungeonHealBuff", nil, 1.05, 1.08);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        return;
    end;

    u11 = nil;
    u39.petTeam = nil;
    u39.activePetSlot = 1;
    u39.lastReactSig = "";
    u39.flaskCharges = 0;
    u39.flaskReadyAt = 0;
    u39.hpFrac = 1;

    if typeof(u95.UpdatePetReactions) == "function" then
        u95:UpdatePetReactions(nil);
    end;

    clearCombatWorld();
    u95:SetVisible(false);
    u95:CloseCurioModal(true);
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD then
        FireflyTopia_HUD:SetAttribute("DungeonMode", nil);
    end;

    local FireflyTopia_HUD2 = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD2 then
        if u39.touchCombatHud ~= FireflyTopia_HUD2 or u39.touchCombatAttr ~= false then
            u39.touchCombatHud = FireflyTopia_HUD2;
            u39.touchCombatAttr = false;
            FireflyTopia_HUD2:SetAttribute("DungeonTouchCombat", nil);
        end;
    else
        u39.touchCombatHud = nil;
        u39.touchCombatAttr = false;
    end;

    if u39.setDungeonCombatInput then
        u39.setDungeonCombatInput(false);
    end;

    if u161 == "shop" or (u161 == "dead" or u161 == "shrine") then
        closeModal();
    end;

    updateDungeonMusic();
end);

local function watchWorld() -- Line: 5888
    -- upvalues: LocalPlayer (copy), u10 (ref), clearCombatWorld (copy), clearHubVisuals (copy), u11 (ref), u39 (copy), u95 (copy), PlayerGui (copy), u161 (ref), closeModal (copy), WorldNames (copy), updateDungeonMusic (copy), Dungeon (copy), u7 (copy), DungeonConfig (copy), rebuildHubVisuals (copy), u25 (ref), RunService (copy), step (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) ~= "string" then
        Character = nil;
    end;

    if Character == u10 then
        return;
    end;

    u10 = Character;
    clearCombatWorld();
    clearHubVisuals();
    u11 = nil;
    u39.petTeam = nil;
    u39.activePetSlot = 1;
    u39.lastReactSig = "";
    u39.flaskCharges = 0;
    u39.flaskReadyAt = 0;
    u39.hpFrac = 1;
    u95:SetVisible(false);
    u95:CloseCurioModal(true);
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD then
        FireflyTopia_HUD:SetAttribute("DungeonMode", nil);
    end;

    local FireflyTopia_HUD2 = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD2 then
        if u39.touchCombatHud ~= FireflyTopia_HUD2 or u39.touchCombatAttr ~= false then
            u39.touchCombatHud = FireflyTopia_HUD2;
            u39.touchCombatAttr = false;
            FireflyTopia_HUD2:SetAttribute("DungeonTouchCombat", nil);
        end;
    else
        u39.touchCombatHud = nil;
        u39.touchCombatAttr = false;
    end;

    if u39.setDungeonCombatInput then
        u39.setDungeonCombatInput(false);
    end;

    if u161 == "shop" or (u161 == "dead" or u161 == "shrine") then
        closeModal(true);
    end;

    if not (Character and WorldNames.IsDungeon(Character)) then
        if Character == DungeonConfig.START_PORTAL.world or Character == DungeonConfig.HUB_WORLD then
            rebuildHubVisuals();

            if not u25 then
                u39.lastStep = os.clock();
                u25 = true;
                RunService:BindToRenderStep("DungeonPresentation", Enum.RenderPriority.Camera.Value + 2, step);
            end;

            updateDungeonMusic();

            if Character == DungeonConfig.HUB_WORLD then
                Dungeon:FireServer("sync");

                return;
            end;
        else
            updateDungeonMusic();
        end;

        return;
    end;

    local FireflyTopia_HUD3 = PlayerGui:FindFirstChild("FireflyTopia_HUD");

    if FireflyTopia_HUD3 then
        FireflyTopia_HUD3:SetAttribute("DungeonMode", true);
    end;

    updateDungeonMusic();
    Dungeon:FireServer("sync");

    for _, v in ipairs(u7) do
        task.delay(v, function() -- Line: 5913
            -- upvalues: u10 (ref), Character (copy), u11 (ref), Dungeon (ref)
            if u10 == Character and u11 == nil then
                Dungeon:FireServer("sync");
            end;
        end);
    end;
end;

local function hook(p1210: userdata) -- Line: 5929
    -- upvalues: watchWorld (copy)
    p1210:GetAttributeChangedSignal("WorldName"):Connect(watchWorld);
    watchWorld();
end;

if LocalPlayer.Character then
    hook(LocalPlayer.Character);
end;

LocalPlayer.CharacterAdded:Connect(hook);