-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local StarterGui = game:GetService("StarterGui");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
local Shared = ReplicatedStorage.Shared;
local TileConfig = require(Shared.TileConfig);
local GrowtopiaText = require(Shared.GrowtopiaText);
local GameAudio = require(Shared.GameAudio);
local TileMath = require(Shared.TileMath);
local TileIndex = require(Shared.TileIndex);
local Kinematics2D = require(Shared.Kinematics2D);
local ItemAtlas = require(Shared.ItemAtlas);
local TileAnimations = require(Shared.TileAnimations);
local WeatherCatalog = require(Shared.WeatherCatalog);
local InventoryPanel = require(Shared.InventoryPanel);
local DialogRequest = require(Shared.DialogRequest);
local InventoryConfig = require(Shared.InventoryConfig);
local AssetImages = require(Shared.AssetImages);
local GameConsole = require(Shared.GameConsole);
local HudActions = require(Shared.HudActions);
local Keybinds = require(Shared.Keybinds);
local WorldMenuPanel = require(Shared.WorldMenuPanel);
local WorldPauseMenu = require(Shared.WorldPauseMenu);
local WorldNames = require(Shared.WorldNames);
local ItemIcon = require(Shared.ItemIcon);
local TopianChat = require(Shared.TopianChat);
local Fade = require(Shared.Fade);
local Zombie = require(Shared.Zombie);
local Rings = require(Shared.Rings);
local PunchRange = require(Shared.PunchRange);
local LocalActions = require(Shared.LocalActions);
local PunchPrediction = require(Shared.PunchPrediction);
local CosmicFist = require(Shared.CosmicFist);
local NebulaPickaxe = require(Shared.NebulaPickaxe);
local RaymanFist = require(Shared.RaymanFist);
local u1 = nil;
local u2 = nil;
local BowFx = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("BowFx"));
local PunchRenderer = require(ReplicatedStorage:WaitForChild("Character"):WaitForChild("PunchRenderer"));
local TilePuffs = require(Shared.TilePuffs);
local FireflyPunchFx = require(ReplicatedStorage.Character.FireflyPunchFx);
local TileBreaks = require(Shared.TileBreaks);
local MovePrediction = require(Shared.MovePrediction);
local DungeonChestConfig = require(Shared:WaitForChild("DungeonChestConfig"));
local u3 = AssetImages.Get("particles.png");
task.spawn(function() -- Line: 69
    -- upvalues: u3 (copy), ContentProvider (copy), AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = u3;
    ContentProvider:PreloadAsync({
        AssetImages.Get("crack.png"),
        AssetImages.Get("seed.png"),
        AssetImages.Get("player_puncharm.png"),
        ImageLabel,
        AssetImages.Get("tile_grid_overlay.png")
    });
    ImageLabel:Destroy();
end);
local LocalPlayer = Players.LocalPlayer;
local u4 = workspace.CurrentCamera or workspace:WaitForChild("Camera");
local Events = ReplicatedStorage:WaitForChild("Events");
local EquipInventoryItem = Events:WaitForChild("EquipInventoryItem");
local InventoryAction = Events:WaitForChild("InventoryAction");
local ItemCollected = Events:WaitForChild("ItemCollected");
local WrenchMode = Events:WaitForChild("WrenchMode");
local WrenchPlayer = Events:WaitForChild("WrenchPlayer");
local OpenFriends = Events:WaitForChild("OpenFriends");
local ChatTyping = Events:WaitForChild("ChatTyping");
local PunchTile = Events:WaitForChild("PunchTile");
local PlaceTile = Events:WaitForChild("PlaceTile");
local TilePlaced = Events:WaitForChild("TilePlaced");
local TileDamaged = Events:WaitForChild("TileDamaged");
local TileDestroyed = Events:WaitForChild("TileDestroyed");
local UseWorldFixture = Events:WaitForChild("UseWorldFixture");
local u5 = nil;
local u6 = nil;
local u7 = false;
local u8 = false;
local u9 = 0;
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local Folder = Instance.new("Folder");
Folder.Name = "InteractionIndicator";
Folder.Parent = workspace;
local u10 = 0;
local Part = Instance.new("Part");
Part.Name = "SelectionIndicatorPart";
Part.Anchored = true;
Part.CanCollide = false;
Part.CanTouch = false;
Part.CanQuery = false;
Part.CastShadow = false;
Part.Transparency = 1;
Part.Position = Vector3.new(0, -999, 0);
Part.Parent = Folder;
local SurfaceGui = Instance.new("SurfaceGui");
SurfaceGui.Name = "PlacementGuide";
SurfaceGui.Face = Enum.NormalId.Back;
SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
SurfaceGui.LightInfluence = 0;
SurfaceGui.Enabled = false;
SurfaceGui.Parent = Part;
local u11 = {};

local function setGuideReach(p12: number) -- Line: 140
    -- upvalues: u10 (ref), Part (copy), TileConfig (copy), SurfaceGui (copy), u11 (copy), AssetImages (copy)
    if p12 == u10 then
        return;
    end;

    u10 = p12;
    local v13 = p12 * 2 + 1;
    Part.Size = Vector3.new(TileConfig.TILE_SIZE_X * v13, TileConfig.TILE_SIZE_Y * v13, 0.02);
    SurfaceGui.CanvasSize = Vector2.new(v13 * 32, v13 * 32);

    for _, v in ipairs(u11) do
        v.image:Destroy();
    end;

    table.clear(u11);

    for i = -p12, p12 do
        local v14 = i;

        for i2 = -p12, p12 do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = string.format("Cell_%d_%d", i2, v14);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromOffset(32, 32);
            ImageLabel.Position = UDim2.fromOffset((i2 + p12) * 32, (p12 - v14) * 32);
            ImageLabel.Image = AssetImages.Get("tile_grid_overlay.png");
            ImageLabel.ImageRectOffset = Vector2.new(32, 0);
            ImageLabel.ImageRectSize = Vector2.new(32, 32);
            ImageLabel.ImageTransparency = 0.84;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.Parent = SurfaceGui;
            table.insert(u11, {
                x = i2,
                y = v14,
                image = ImageLabel
            });
            local _ = i2;
        end;
    end;
end;

setGuideReach(TileConfig.PLACE_REACH_TILES);
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "FireflyTopia_HUD";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 10;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.Parent = PlayerGui;

local function syncDialogVisibility() -- Line: 183
    -- upvalues: ScreenGui (copy), PlayerGui (copy)
    local v15;

    if PlayerGui:GetAttribute("DialogVisible") == true then
        v15 = false;
    else
        v15 = not PlayerGui:GetAttribute("WorldMenuOpen") and PlayerGui:GetAttribute("PetBattleCamera") ~= true;
    end;

    ScreenGui.Enabled = v15;
end;

local u16 = PlayerGui:GetAttributeChangedSignal("DialogVisible"):Connect(syncDialogVisibility);
local u17 = PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(syncDialogVisibility);
local u18 = PlayerGui:GetAttributeChangedSignal("PetBattleCamera"):Connect(syncDialogVisibility);
ScreenGui.Destroying:Once(function() -- Line: 190
    -- upvalues: u16 (copy), u17 (copy), u18 (copy)
    u16:Disconnect();
    u17:Disconnect();
    u18:Disconnect();
end);
local v19;

if PlayerGui:GetAttribute("DialogVisible") == true then
    v19 = false;
else
    v19 = not PlayerGui:GetAttribute("WorldMenuOpen") and PlayerGui:GetAttribute("PetBattleCamera") ~= true;
end;

ScreenGui.Enabled = v19;
local u20 = GameConsole.mount(ScreenGui);
local v21, v22, v23, v24, v25, v26 = HudActions.mount(ScreenGui, LocalPlayer);
TopianChat.mount(LocalPlayer, u20, v21, ChatTyping);
local Write = u20.Write;
local u27 = 18;
local u28 = false;
local u29 = nil;

local function showFeedback(p30: string) -- Line: 207
    -- upvalues: u29 (ref), Write (copy)
    if p30 == u29 then
        return;
    end;

    u29 = p30;
    Write(p30);
end;

ItemCollected.OnClientEvent:Connect(function(p31: number, p32: number) -- Line: 213
    -- upvalues: ItemAtlas (copy), Write (copy)
    local v33 = ItemAtlas[p31];

    if not v33 then
        return;
    end;

    Write(string.format("Collected `w%d %s``.%s", p32, v33.name, not (v33.rarity and (v33.rarity < 999 and v33.rarity > 0)) and "" or " Rarity: `w" .. v33.rarity .. "``"));
end);

local function isFireflyTeam() -- Line: 220
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam";
end;

local u39 = InventoryPanel.new(LocalPlayer, ScreenGui, function(p34) -- Line: 224
    -- upvalues: ItemAtlas (copy), u27 (ref), InventoryAction (copy), PlayerGui (copy), u28 (ref), WrenchMode (copy), FOREGROUND (ref), TileConfig (copy), LocalPlayer (copy), u29 (ref)
    if ItemAtlas[u27].seed or (ItemAtlas[p34].seed or (u27 == 5640 or p34 == 5640)) then
        InventoryAction:FireServer("SelectFarmSeed", p34);
    end;

    u27 = p34;
    PlayerGui:SetAttribute("SelectedItem", p34);
    local v35 = p34 == 32;

    if v35 ~= u28 then
        u28 = v35;
        WrenchMode:FireServer(v35);
    end;

    FOREGROUND = TileConfig.GetPlacementLayer(p34, LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam") or TileConfig.Layers.FOREGROUND;
    u29 = nil;
end, function(p36) -- Line: 238
    -- upvalues: EquipInventoryItem (copy)
    EquipInventoryItem:FireServer(p36);
end, function(p37, p38) -- Line: 240
    -- upvalues: LocalPlayer (copy), Events (copy), u8 (ref), Shared (copy), InventoryAction (copy)
    if p37 == "Store" then
        local Character = LocalPlayer.Character;

        if Character then
            Events:WaitForChild("StoreAction"):FireServer("Navigate", "main_menu", Character:GetAttribute("WorldEpoch"));
        end;
    elseif p37 == "Upgrade" then
        local Character = LocalPlayer.Character;

        if Character then
            Events:WaitForChild("StoreAction"):FireServer("Navigate", "locks_menu", Character:GetAttribute("WorldEpoch"));
        end;
    else
        if p37 == "Growpedia" then
            u8 = false;
            require(Shared.GrowpediaPanel).Open();

            return;
        end;

        InventoryAction:FireServer(p37, p38);
    end;
end);
local InventoryDock = ScreenGui:FindFirstChild("InventoryDock");

local function syncStoreOpen() -- Line: 263
    -- upvalues: PlayerGui (copy), u8 (ref), u20 (copy), u39 (copy), InventoryDock (copy), ScreenGui (copy)
    local v40 = PlayerGui:GetAttribute("StoreOpen") == true;

    if v40 then
        u8 = false;
        u20.Close();
        u39.Close();
    end;

    if InventoryDock then
        InventoryDock.Visible = not v40;
    end;

    ScreenGui:SetAttribute("StoreOpen", v40 and true or nil);
end;

PlayerGui:GetAttributeChangedSignal("StoreOpen"):Connect(syncStoreOpen);
local v41 = PlayerGui:GetAttribute("StoreOpen") == true;

if v41 then
    u8 = false;
    u20.Close();
    u39.Close();
end;

if InventoryDock then
    InventoryDock.Visible = not v41;
end;

ScreenGui:SetAttribute("StoreOpen", v41 and true or nil);
local ClientSettings = require(Shared.ClientSettings);
DialogRequest.mount(PlayerGui, Events:WaitForChild("DialogRequest"), Events:WaitForChild("DialogResponse"), function(p42: boolean?) -- Line: 278
    -- upvalues: u8 (ref), u20 (copy), ClientSettings (copy), PlayerGui (copy), u39 (copy)
    u8 = false;
    u20.Close();
    local v43;

    if p42 == true then
        v43 = ClientSettings.Get("ko") ~= false;
    else
        v43 = false;
    end;

    if not v43 then
        PlayerGui:SetAttribute("DialogKeepInventory", nil);
        u39.Close();
    end;
end);
local u44 = require(Shared.FriendsPanel).mount(PlayerGui, LocalPlayer, OpenFriends, function() -- Line: 289
    -- upvalues: u8 (ref), u20 (copy), u39 (copy)
    u8 = false;
    u20.Close();
    u39.Close();
end);
local u45 = require(Shared.GuildPanel).mount(PlayerGui, LocalPlayer);
local u46 = require(Shared.SocialMenu).mount(ScreenGui, v23, LocalPlayer, {
    friends = function() -- Line: 296, Name: friends
        -- upvalues: LocalPlayer (copy), PlayerGui (copy), u44 (copy)
        if LocalPlayer.Character and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) then
            u44.Open();
        end;
    end,

    guild = function() -- Line: 302, Name: guild
        -- upvalues: PlayerGui (copy), u8 (ref), u20 (copy), u39 (copy), u45 (copy)
        if PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen") then
            return;
        end;

        u8 = false;
        u20.Close();
        u39.Close();
        u45.Open();
    end
});
v23.Activated:Connect(function() -- Line: 310
    -- upvalues: LocalPlayer (copy), PlayerGui (copy), u46 (copy)
    if LocalPlayer.Character and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) then
        u46.Toggle();
    end;
end);
local RequestWarpWorld = Events:WaitForChild("RequestWarpWorld");
v24.Activated:Connect(function() -- Line: 318, Name: openStore
    -- upvalues: LocalPlayer (copy), PlayerGui (copy), GameAudio (copy), Events (copy)
    local Character = LocalPlayer.Character;

    if Character and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) then
        GameAudio.Play("Click");
        Events:WaitForChild("StoreAction"):FireServer("Navigate", "main_menu", Character:GetAttribute("WorldEpoch"));
    end;
end);
v25.Activated:Connect(function() -- Line: 329
    -- upvalues: LocalPlayer (copy), PlayerGui (copy), GameAudio (copy), u8 (ref), Events (copy)
    if LocalPlayer.Character and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) then
        GameAudio.Play("Click");
        u8 = false;
        local BannerAction = Events:FindFirstChild("BannerAction");

        if BannerAction and BannerAction:IsA("RemoteEvent") then
            BannerAction:FireServer("Open");
        end;
    end;
end);

local function _() -- Line: 340
    return false;
end;

local u47 = nil;
local u48 = require(Shared.ProfileCard).mount(ScreenGui, LocalPlayer, function() -- Line: 346
    -- upvalues: LocalPlayer (copy), PlayerGui (copy), WrenchPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character and not (PlayerGui:GetAttribute("DialogOpen") or PlayerGui:GetAttribute("WorldMenuOpen")) then
        WrenchPlayer:FireServer(LocalPlayer.UserId, Character:GetAttribute("WorldEpoch"));
    end;
end);
local u49 = require(Shared.LanternPanel).Get(PlayerGui, LocalPlayer);
local u50 = require(Shared.EventsPanel).Get(PlayerGui, LocalPlayer);
require(Shared.SpecialPassPopup).Mount(PlayerGui, LocalPlayer);

local function bindTownOrders(p51: userdata) -- Line: 359
    -- upvalues: u8 (ref), u49 (copy)
    if not p51:IsA("RemoteEvent") then
        return;
    end;

    p51.OnClientEvent:Connect(function(p52) -- Line: 361
        -- upvalues: u8 (ref), u49 (ref)
        if p52 == "Open" then
            u8 = false;
            u49.Open("orders");
        end;
    end);
end;

local TownOrders = Events:FindFirstChild("TownOrders");

if TownOrders then
    if TownOrders:IsA("RemoteEvent") then
        TownOrders.OnClientEvent:Connect(function(p53) -- Line: 361
            -- upvalues: u8 (ref), u49 (copy)
            if p53 == "Open" then
                u8 = false;
                u49.Open("orders");
            end;
        end);
    end;
else
    local u54 = nil;
    u54 = Events.ChildAdded:Connect(function(p55: userdata) -- Line: 373
        -- upvalues: u54 (ref), u8 (ref), u49 (copy)
        if p55.Name == "TownOrders" and p55:IsA("RemoteEvent") then
            if u54 then
                u54:Disconnect();
                u54 = nil;
            end;

            if not p55:IsA("RemoteEvent") then
                return;
            end;

            p55.OnClientEvent:Connect(function(p56) -- Line: 361
                -- upvalues: u8 (ref), u49 (ref)
                if p56 == "Open" then
                    u8 = false;
                    u49.Open("orders");
                end;
            end);
        end;
    end);
end;

require(Shared.SuggestionPanel).Listen(PlayerGui);
require(Shared.SongMarketPanel).Listen(PlayerGui);
local u58 = require(Shared.HudShortcuts).mount(ScreenGui, {
    lantern = function() -- Line: 387, Name: lantern
        -- upvalues: u8 (ref), u49 (copy)
        u8 = false;
        u49.Open();
    end,

    events = function() -- Line: 391, Name: events
        -- upvalues: u8 (ref), u50 (copy)
        u8 = false;
        u50.Open();
    end,

    pets = function() -- Line: 395, Name: pets
        -- upvalues: u8 (ref), ReplicatedStorage (copy)
        u8 = false;
        local Events2 = ReplicatedStorage:FindFirstChild("Events");

        if Events2 then
            Events2 = Events2:FindFirstChild("PetBattle");
        end;

        if Events2 and Events2:IsA("RemoteEvent") then
            Events2:FireServer("MenuOpen");
        end;
    end,

    onFyrefly = function(p57: userdata) -- Line: 403, Name: onFyrefly
        -- upvalues: u8 (ref), u47 (ref)
        u8 = false;

        if u47 then
            u47.ToggleNear(p57);
        end;
    end
});

local function openRift() -- Line: 413
    -- upvalues: GameAudio (copy), u8 (ref), Shared (copy), PlayerGui (copy), LocalPlayer (copy)
    GameAudio.Play("Click");
    u8 = false;
    local success, result = pcall(function() -- Line: 416
        -- upvalues: Shared (ref), PlayerGui (ref), LocalPlayer (ref)
        require(Shared.RiftPanel).Get(PlayerGui, LocalPlayer).Open();
    end);

    if not success then
        warn("[InteractionController] Rift screen: " .. tostring(result));
    end;
end;

local u59 = require(Shared.RiftHud).mount(ScreenGui, LocalPlayer, openRift);
v26.Activated:Connect(openRift);
local u60 = require(Shared.DinerHud).mount(ScreenGui, LocalPlayer);
local Wrench = u60.Wrench;
local u61 = false;

local function chatDock() -- Line: 427
    -- upvalues: ClientSettings (copy)
    local v62 = ClientSettings.Get("cp");

    return v62 ~= "left" and v62 ~= "right" and "top" or v62;
end;

local function applyChatLook() -- Line: 432
    -- upvalues: u20 (copy), ClientSettings (copy)
    u20.SetCustomSize(ClientSettings.Get("cw"), (ClientSettings.Get("ch")));
    u20.SetLook(ClientSettings.Get("cs") * 0.6 + 0.7, (ClientSettings.Get("cb")));
end;

u20.SizeChanged:Connect(function(p63, p64) -- Line: 436
    -- upvalues: ClientSettings (copy)
    ClientSettings.Set("cw", p63);
    ClientSettings.Set("ch", p64);
end);
pcall(function() -- Line: 441
    -- upvalues: Shared (copy), PlayerGui (copy), LocalPlayer (copy)
    require(Shared.DungeonPanel).Get(PlayerGui, LocalPlayer);
end);

local function applyLayout() -- Line: 442
    -- upvalues: u59 (copy), u60 (copy), ScreenGui (copy), u58 (copy), u48 (copy), u20 (copy), ClientSettings (copy), applyChatLook (copy), u61 (ref), u39 (copy)
    local v65 = u59.Active();
    local v66 = u60.Active();
    local v67 = ScreenGui:GetAttribute("DungeonMode") == true;
    local v68 = not v65 and (not v66 and not v67);

    if not v65 then
        u59.Apply();
    end;

    if not v66 then
        u60.Apply();
    end;

    if not v68 then
        u58.SetVisible(false);
        u48.SetVisible(false);
    end;

    if v65 then
        u59.Apply();
    end;

    if v66 then
        u60.Apply();
    end;

    if v68 then
        u48.SetVisible(true);
        u58.SetVisible(true);
    end;

    local SetDock = u20.SetDock;
    local v69 = ClientSettings.Get("cp");
    SetDock(v69 ~= "left" and v69 ~= "right" and "top" or v69);
    applyChatLook();
    u61 = true;
    u39.SetPreferHalf(ClientSettings.Get("bh") == true);
    local SetTucked = u39.SetTucked;
    local v70;

    if ClientSettings.Get("ht") == true then
        v70 = not v65 and (not v66 and not v67);
    else
        v70 = false;
    end;

    SetTucked(v70, true);
    u61 = false;
    u39.SetRift(v65 and (u59.Team() or {}) or nil, u59.Pick);
    local SetDiner = u39.SetDiner;
    local v71;

    if v66 then
        v71 = u60.Hotbar();
    else
        v71 = nil;
    end;

    SetDiner(v71);
    u39.SetHidden(v67);
end;

u59.Changed:Connect(applyLayout);
u60.Changed:Connect(applyLayout);
ScreenGui:GetAttributeChangedSignal("DungeonMode"):Connect(applyLayout);
u39.TuckChanged:Connect(function(p72) -- Line: 475
    -- upvalues: u61 (ref), ClientSettings (copy)
    if not u61 then
        ClientSettings.Set("ht", p72);
    end;
end);
u39.HeightModeChanged:Connect(function(p73) -- Line: 478
    -- upvalues: u61 (ref), ClientSettings (copy)
    if not u61 then
        ClientSettings.Set("bh", p73);
    end;
end);
u20.DockChanged:Connect(function(p74) -- Line: 482
    -- upvalues: ClientSettings (copy)
    ClientSettings.Set("cp", p74 == "top" and "" or p74);
end);

local function applyHudHidden() -- Line: 487
    -- upvalues: ScreenGui (copy), ClientSettings (copy)
    ScreenGui:SetAttribute("HudHidden", ClientSettings.Get("hh") == true and true or nil);
end;

require(Shared.HudHideButton).mount(ScreenGui, function() -- Line: 490
    -- upvalues: GameAudio (copy), ClientSettings (copy)
    GameAudio.Play("UiSwoosh");
    ClientSettings.Set("hh", ClientSettings.Get("hh") ~= true);
end);
ScreenGui:SetAttribute("HudHidden", ClientSettings.Get("hh") == true and true or nil);
ClientSettings.Changed:Connect(function(p75) -- Line: 495
    -- upvalues: ScreenGui (copy), ClientSettings (copy), applyLayout (copy), u20 (copy), u39 (copy), applyChatLook (copy)
    if p75 == nil or p75 == "hh" then
        ScreenGui:SetAttribute("HudHidden", ClientSettings.Get("hh") == true and true or nil);
    end;

    if p75 == nil then
        applyLayout();

        return;
    end;

    if p75 ~= "cp" then
        if p75 == "bh" then
            u39.SetPreferHalf(ClientSettings.Get("bh") == true);

            return;
        end;

        if p75 == "cw" or (p75 == "ch" or (p75 == "cs" or p75 == "cb")) then
            applyChatLook();
        end;

        return;
    end;

    local SetDock = u20.SetDock;
    local v76 = ClientSettings.Get("cp");
    SetDock(v76 ~= "left" and v76 ~= "right" and "top" or v76);
end);
applyLayout();
local v77 = WorldMenuPanel.mount(LocalPlayer, PlayerGui, Events:WaitForChild("WorldMenu"), RequestWarpWorld, function() -- Line: 510
    -- upvalues: u8 (ref), u20 (copy), u39 (copy), TilePuffs (copy)
    u8 = false;
    u20.Close();
    u39.Close();
    TilePuffs.Clear();
end, u20);
WorldPauseMenu.mount(LocalPlayer, PlayerGui, v22, RequestWarpWorld, v77, function() -- Line: 516
    -- upvalues: u8 (ref), u20 (copy), u39 (copy)
    u8 = false;
    u20.SetComposerOpen(false);
    u39.Close();
end);

local function inputBlocked() -- Line: 522
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)
    local Character = LocalPlayer.Character;
    local v78;

    if PlayerGui:GetAttribute("FireflyPreview") == true or (PlayerGui:GetAttribute("DialogOpen") == true or (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PhoneChatOpen") == true or (PlayerGui:GetAttribute("FyreflyMarkMode") == true or (PlayerGui:GetAttribute("FyreflyPanelOpen") == true or PlayerGui:GetAttribute("WinterToolsOpen") == true))))) then
        v78 = true;
    elseif Character == nil then
        v78 = false;
    else
        v78 = Character:GetAttribute("TradeLocked") == true;
    end;

    return v78;
end;

local u79 = require(Shared.MeteoricStrikeHud).mount(ScreenGui, LocalPlayer, PlayerGui, Write, inputBlocked, function() -- Line: 533, Name: worldEpoch
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        return Character:GetAttribute("WorldEpoch");
    end;

    return nil;
end);
u47 = require((Shared:WaitForChild("FyreflyQuickMenu"))).Mount(PlayerGui, LocalPlayer, u79);
local v80 = require(Shared.FyreflyPanel).Get(PlayerGui, LocalPlayer);

if typeof(v80.BindStrike) == "function" then
    v80.BindStrike(u79);
end;

local u81 = require(Shared.MomentumHud).mount(ScreenGui, LocalPlayer, PlayerGui);
ScreenGui.Destroying:Once(function() -- Line: 546
    -- upvalues: u47 (ref), u79 (copy), u81 (copy)
    if u47 and typeof(u47.Destroy) == "function" then
        u47.Destroy();
    end;

    u79.Destroy();
    u81.Destroy();
end);

local function GetCharacterRootPart() -- Line: 558
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        return Character:FindFirstChild("HumanoidRootPart");
    end;

    return nil;
end;

local function drawnRootPosition() -- Line: 568
    -- upvalues: LocalPlayer (copy), MovePrediction (copy)
    local Character = LocalPlayer.Character;
    local v82;

    if Character then
        v82 = Character:FindFirstChild("HumanoidRootPart");
    else
        v82 = nil;
    end;

    if not v82 then
        return nil;
    end;

    local Current = MovePrediction.Current;
    local v83;

    if Current and Current.character == v82.Parent then
        v83 = Current.RenderPosition();
    else
        v83 = nil;
    end;

    return v83 or v82.Position;
end;

local function currentFacing(p84: userdata) -- Line: 577
    -- upvalues: MovePrediction (copy)
    local Current = MovePrediction.Current;
    local v85;

    if Current and Current.character == p84 then
        v85 = Current.Pose();
    else
        v85 = nil;
    end;

    return not v85 and (p84:GetAttribute("TopianFacing") == -1 and -1 or 1) or v85.facing;
end;

local function mayAct() -- Line: 587
    -- upvalues: LocalPlayer (copy), WorldNames (copy)
    local Character = LocalPlayer.Character;
    local v86;

    if Character == nil then
        v86 = false;
    else
        v86 = false;
        local Character2 = LocalPlayer.Character;
        local v87;

        if Character2 then
            v87 = Character2:FindFirstChild("HumanoidRootPart");
        else
            v87 = nil;
        end;

        if v87 ~= nil then
            if WorldNames.Folder(LocalPlayer) == nil or (WorldNames.Current(LocalPlayer) == "HELL" or LocalPlayer:GetAttribute("StaffCursedUntil") ~= nil) then
                v86 = false;
            else
                v86 = Character:GetAttribute("TopianRespawning") ~= true;
            end;
        end;
    end;

    return v86;
end;

local function startAction(p88: any, p89: number, p90: number, p91: number?) -- Line: 594
    -- upvalues: mayAct (copy), LocalPlayer (copy), WorldNames (copy), MovePrediction (copy), TileMath (copy), LocalActions (copy)
    if not mayAct() then
        return false;
    end;

    local Character = LocalPlayer.Character;
    local Character2 = LocalPlayer.Character;
    local v92;

    if Character2 then
        v92 = Character2:FindFirstChild("HumanoidRootPart");
    else
        v92 = nil;
    end;

    local v93 = WorldNames.Folder(LocalPlayer);
    local Current = MovePrediction.Current;
    local v94;

    if Current and Current.character == Character then
        v94 = Current.RenderPosition();
    else
        v94 = nil;
    end;

    local v95 = v94 or v92.Position;
    local v96 = TileMath.GridToWorld(p89, p90, nil, v93:GetAttribute("WorldPlaneZ"));

    if p88 == "Punch" then
        local Punch = LocalActions.Punch;
        local Current2 = MovePrediction.Current;
        local v97;

        if Current2 and Current2.character == Character then
            v97 = Current2.Pose();
        else
            v97 = nil;
        end;

        local v98;

        if v97 then
            v98 = v97.facing;
        else
            v98 = Character:GetAttribute("TopianFacing") == -1 and -1 or 1;
        end;

        Punch(Character, v95, v96, p91, v98);
    else
        local Place = LocalActions.Place;
        local Current2 = MovePrediction.Current;
        local v99;

        if Current2 and Current2.character == Character then
            v99 = Current2.Pose();
        else
            v99 = nil;
        end;

        local v100;

        if v99 then
            v100 = v99.facing;
        else
            v100 = Character:GetAttribute("TopianFacing") == -1 and -1 or 1;
        end;

        Place(Character, v95, v96, v100);
    end;

    return true;
end;

local Rect_new_ret = Rect.new(9, 9, 22, 22);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local u101 = {
    fill = Color3.fromRGB(100, 20, 123),
    rim = Color3.fromRGB(228, 96, 238)
};
local u102 = {
    fill = Color3.fromRGB(96, 54, 26),
    rim = Color3.fromRGB(206, 140, 84)
};
local u103 = {
    fill = Color3.fromRGB(24, 24, 24),
    rim = Color3.fromRGB(120, 120, 120)
};
local u104 = {
    fill = Color3.fromRGB(78, 98, 128),
    rim = Color3.fromRGB(120, 255, 195)
};
local u105 = {
    fill = Color3.fromRGB(33, 107, 29),
    rim = Color3.fromRGB(42, 177, 35)
};
local u106 = {
    fill = Color3.fromRGB(74, 54, 34),
    rim = Color3.fromRGB(196, 143, 89)
};

local function buildPlate(p107: userdata, p108: userdata?) -- Line: 642
    -- upvalues: AssetImages (copy), Rect_new_ret (copy), Font_new_ret (copy)
    p107.AnchorPoint = Vector2.new(0.5, 0.5);
    p107.Position = UDim2.new(0.5, 2, 0.5, 2);
    p107.Size = UDim2.fromScale(1, 1);
    p107.BackgroundTransparency = 1;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Rim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 1;
    ImageLabel.Parent = p107;
    local Frame = Instance.new("Frame");
    Frame.Name = "Line";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.Position = UDim2.fromOffset(5, 5);
    Frame.Size = UDim2.new(1, -15, 1, -15);
    Frame.ZIndex = 2;
    Frame.Parent = p107;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BorderSizePixel = 0;
    Frame2.Position = UDim2.fromOffset(7, 7);
    Frame2.Size = UDim2.new(1, -17, 1, -17);
    Frame2.ZIndex = 3;
    Frame2.Parent = p107;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Face";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p108 or Font_new_ret;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextSize = 18;
    TextLabel.TextWrapped = true;
    TextLabel.Position = UDim2.fromOffset(7, 6);
    TextLabel.Size = UDim2.new(1, -17, 1, -17);
    TextLabel.ZIndex = 5;
    TextLabel.Parent = p107;
    local v109 = TextLabel:Clone();
    v109.Name = "FaceShadow";
    v109.RichText = false;
    v109.TextColor3 = Color3.fromRGB(4, 12, 20);
    v109.TextTransparency = 0.64;
    v109.ZIndex = 4;
    v109.Parent = p107;

    return {
        rim = ImageLabel,
        fill = Frame2,
        face = TextLabel,
        shadow = v109
    };
end;

local function stylePlate(p110: table, p111: table) -- Line: 695
    p110.fill.BackgroundColor3 = p111.fill;
    p110.rim.ImageColor3 = p111.rim;
end;

local function setPlateText(p112: table, p113: string, p114: string, p115: number) -- Line: 700
    p112.face.RichText = true;
    p112.face.Text = p113;
    p112.face.TextSize = p115;
    p112.shadow.Text = p114;
    p112.shadow.TextSize = p115;
    p112.shadow.Position = p112.face.Position + UDim2.fromOffset(1, 1);
end;

local u116 = TileConfig.TILE_SIZE_Y * 1.3;
local Part2 = Instance.new("Part");
Part2.Name = "ExitLabelAnchor";
Part2.Anchored = true;
Part2.CanCollide = false;
Part2.CanTouch = false;
Part2.CanQuery = false;
Part2.CastShadow = false;
Part2.Transparency = 1;
Part2.Size = Vector3.new(0.1, 0.1, 0.1);
Part2.Position = Vector3.new(0, -999, 0);
Part2.Parent = Folder;
local BillboardGui = Instance.new("BillboardGui");
BillboardGui.Name = "MainDoorExit";
BillboardGui.Adornee = Part2;
BillboardGui.AlwaysOnTop = true;
BillboardGui.LightInfluence = 0;
BillboardGui.ResetOnSpawn = false;
BillboardGui.Active = true;
BillboardGui.ClipsDescendants = false;
BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, u116, 0);
BillboardGui.Size = UDim2.fromOffset(96, 46);
BillboardGui.Enabled = false;
BillboardGui.Parent = PlayerGui;
local u117 = nil;
local TextButton = Instance.new("TextButton");
TextButton.Name = "ExitButton";
TextButton.Text = "";
TextButton.AutoButtonColor = false;
TextButton.Selectable = false;
TextButton.Parent = BillboardGui;
local u118 = buildPlate(TextButton, Font_new_ret2);
local v119 = {
    fill = require(Shared.InventoryChrome).ButtonColors.Secondary,
    rim = Color3.fromRGB(111, 156, 151)
};
u118.fill.BackgroundColor3 = v119.fill;
u118.rim.ImageColor3 = v119.rim;
u118.face.TextWrapped = false;
u118.shadow.TextWrapped = false;
u118.face.RichText = true;
u118.face.Text = "EXIT";
u118.face.TextSize = 20;
u118.shadow.Text = "EXIT";
u118.shadow.TextSize = 20;
u118.shadow.Position = u118.face.Position + UDim2.fromOffset(1, 1);
GameConsole.Pressable(TextButton);
local u121 = Fade.new(TextButton, function(p120) -- Line: 755
    -- upvalues: BillboardGui (copy)
    BillboardGui.Enabled = p120;
end, true);
local u122 = nil;
local u123 = nil;

local function tileAtRoot(p124: boolean?) -- Line: 764
    -- upvalues: LocalPlayer (copy), WorldNames (copy), Shared (copy), TileMath (copy), TileIndex (copy), TileConfig (copy)
    local Character = LocalPlayer.Character;
    local v125;

    if Character then
        v125 = Character:FindFirstChild("HumanoidRootPart");
    else
        v125 = nil;
    end;

    if v125 and (WorldNames.Folder(LocalPlayer) and (LocalPlayer.Character and LocalPlayer.Character:GetAttribute("TopianRespawning") ~= true)) then
        local Position = v125.Position;

        if p124 then
            local Current = require(Shared.MovePrediction).Current;

            if Current and Current.character == v125.Parent then
                Position = Current.RenderPosition() or Position;
            end;
        end;

        local v126, v127 = TileMath.WorldToGrid(Position);
        local v128 = TileIndex.At(TileConfig.Layers.FOREGROUND, v126, v127);

        if v128 then
            return v128;
        end;
    end;

    return nil;
end;

local function isDoor(p129) -- Line: 782
    local v130;

    if p129 == nil then
        v130 = false;
    else
        v130 = p129:GetAttribute("extra_type") == 1;
    end;

    return v130;
end;

local function isPortal(p131) -- Line: 787
    -- upvalues: ItemAtlas (copy), TileConfig (copy)
    local Attribute = p131:GetAttribute("ItemId");
    local v132;

    if typeof(Attribute) == "number" then
        v132 = ItemAtlas[Attribute];
    else
        v132 = nil;
    end;

    local v133;

    if v132 == nil then
        v133 = false;
    else
        v133 = v132.kind == TileConfig.ActionType.PORTAL;
    end;

    return v133;
end;

local function enterDoor(p134) -- Line: 793
    -- upvalues: ItemAtlas (copy), TileConfig (copy), u8 (ref), UseWorldFixture (copy), LocalPlayer (copy)
    if p134 then
        local v135;

        if p134 == nil then
            v135 = false;
        else
            v135 = p134:GetAttribute("extra_type") == 1;
        end;

        if v135 then
            local Attribute = p134:GetAttribute("ItemId");
            local v136;

            if typeof(Attribute) == "number" then
                v136 = ItemAtlas[Attribute];
            else
                v136 = nil;
            end;

            local v137;

            if v136 == nil then
                v137 = false;
            else
                v137 = v136.kind == TileConfig.ActionType.PORTAL;
            end;

            if not v137 then
                u8 = false;
                local x = p134.x;
                local y = p134.y;
                local Character = LocalPlayer.Character;
                local v138;

                if Character then
                    v138 = Character:GetAttribute("WorldEpoch");
                else
                    v138 = nil;
                end;

                UseWorldFixture:FireServer(x, y, false, v138);

                return true;
            end;
        end;
    end;

    return false;
end;

local function isMainDoorId(p139) -- Line: 800
    return p139 == 6 and true or p139 == 6548;
end;

local function updateExitBadge(p140) -- Line: 804
    -- upvalues: u117 (ref), inputBlocked (copy), u123 (ref), Part2 (copy), u121 (copy), u4 (copy), TileConfig (copy), BillboardGui (copy), u118 (copy), u122 (ref), u116 (copy), TweenService (copy)
    if p140 then
        local v141;

        if p140 == nil then
            v141 = false;
        else
            v141 = p140:GetAttribute("extra_type") == 1;
        end;

        if v141 then
            local Attribute = p140:GetAttribute("ItemId");

            if Attribute ~= 6 and Attribute ~= 6548 or p140:GetAttribute("target_world") ~= "EXIT" then
                p140 = nil;
            end;
        else
            p140 = nil;
        end;
    else
        p140 = nil;
    end;

    u117 = p140;
    local v142;

    if p140 == nil then
        v142 = false;
    else
        v142 = not inputBlocked();
    end;

    if v142 and p140 ~= u123 then
        u123 = p140;
        local Position = p140.Position;
        Part2.Position = Vector3.new(Position.X, Position.Y, p140.faceZ);
    end;

    local v143 = u123;

    if not (v143 and v143.alive) then
        u121:Hide();

        return;
    end;

    local v144 = u4:WorldToViewportPoint(Part2.Position);
    local v145 = u4:WorldToViewportPoint(Part2.Position + Vector3.new(TileConfig.TILE_SIZE_X, 0, 0)).X - v144.X;
    local math_clamp_ret = math.clamp(v145, 64, 120);
    local v146 = math.round(math_clamp_ret) + 4;
    local math_max_ret = math.max(38, v146 * 0.46);
    local math_round_ret = math.round(math_max_ret);

    if BillboardGui.Size.X.Offset ~= v146 or BillboardGui.Size.Y.Offset ~= math_round_ret then
        BillboardGui.Size = UDim2.fromOffset(v146, math_round_ret);
        local v147 = u118;
        local math_round_ret2 = math.round((math_round_ret - 17) * 0.78);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 14, 30);
        v147.face.RichText = true;
        v147.face.Text = "EXIT";
        v147.face.TextSize = math_clamp_ret2;
        v147.shadow.Text = "EXIT";
        v147.shadow.TextSize = math_clamp_ret2;
        v147.shadow.Position = v147.face.Position + UDim2.fromOffset(1, 1);
    end;

    if not v142 then
        u121:Hide();

        return;
    end;

    if not BillboardGui.Enabled then
        if u122 then
            u122:Cancel();
        end;

        if game:GetService("GuiService").ReducedMotionEnabled then
            BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, u116, 0);
        else
            BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, u116 - 0.35, 0);
            local v148 = TweenService:Create(BillboardGui, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                StudsOffsetWorldSpace = Vector3.new(0, u116, 0)
            });
            u122 = v148;
            v148:Play();
        end;
    end;

    u121:Show();
end;

TextButton.Activated:Connect(function() -- Line: 850
    -- upvalues: u117 (ref), inputBlocked (copy), tileAtRoot (copy), ItemAtlas (copy), TileConfig (copy), u8 (ref), UseWorldFixture (copy), LocalPlayer (copy)
    local v149 = u117;

    if not inputBlocked() and (v149 and (v149 == tileAtRoot() and v149)) then
        local v150;

        if v149 == nil then
            v150 = false;
        else
            v150 = v149:GetAttribute("extra_type") == 1;
        end;

        if v150 then
            local Attribute = v149:GetAttribute("ItemId");
            local v151;

            if typeof(Attribute) == "number" then
                v151 = ItemAtlas[Attribute];
            else
                v151 = nil;
            end;

            local v152;

            if v151 == nil then
                v152 = false;
            else
                v152 = v151.kind == TileConfig.ActionType.PORTAL;
            end;

            if v152 then
                return;
            end;

            u8 = false;
            local x = v149.x;
            local y = v149.y;
            local Character = LocalPlayer.Character;
            local v153;

            if Character then
                v153 = Character:GetAttribute("WorldEpoch");
            else
                v153 = nil;
            end;

            UseWorldFixture:FireServer(x, y, false, v153);
        end;
    end;
end);
local BillboardGui2 = Instance.new("BillboardGui");
BillboardGui2.Name = "SignBubble";
BillboardGui2.Enabled = false;
BillboardGui2.AlwaysOnTop = true;
BillboardGui2.ClipsDescendants = false;
BillboardGui2.LightInfluence = 0;
BillboardGui2.StudsOffsetWorldSpace = Vector3.new(0, TileConfig.TILE_SIZE_Y * 0.64, 0);
BillboardGui2.SizeOffset = Vector2.new(0, 0.5);
BillboardGui2.Parent = PlayerGui;
local Part3 = Instance.new("Part");
Part3.Name = "SignBubbleAnchor";
Part3.Anchored = true;
Part3.CanCollide = false;
Part3.CanTouch = false;
Part3.CanQuery = false;
Part3.CastShadow = false;
Part3.Transparency = 1;
Part3.Size = Vector3.new(TileConfig.TILE_SIZE_X, TileConfig.TILE_SIZE_Y, TileConfig.FOREGROUND_DEPTH);
Part3.Position = Vector3.new(0, -999, 0);
Part3.Parent = Folder;
local Frame = Instance.new("Frame");
Frame.Name = "SignPlate";
Frame.Parent = BillboardGui2;
local u154 = buildPlate(Frame);
u154.face.Position = UDim2.fromOffset(16, 12);
u154.face.Size = UDim2.new(1, -35, 1, -29);
u154.shadow.Size = u154.face.Size;
local u155 = 48;
local u156 = 32;
local UIScale = Instance.new("UIScale");
UIScale.Name = "SignZoomScale";
UIScale.Parent = Frame;

local function signZoomScale() -- Line: 893
    -- upvalues: PlayerGui (copy)
    local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");

    return (typeof(Attribute) ~= "number" or Attribute <= 1) and 1 or math.clamp(0.4 + 0.6 * (Attribute / 64), 0.6, 1.12);
end;

local function applySignScale() -- Line: 898
    -- upvalues: PlayerGui (copy), UIScale (copy), Frame (copy), u155 (ref), u156 (ref), BillboardGui2 (copy)
    local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");
    local v157 = (typeof(Attribute) ~= "number" or Attribute <= 1) and 1 or math.clamp(0.4 + 0.6 * (Attribute / 64), 0.6, 1.12);

    if UIScale.Scale ~= v157 then
        UIScale.Scale = v157;
    end;

    local math_round_ret = math.round(v157 * 2);
    local UDim2_new_ret = UDim2.new(0.5, math_round_ret, 0.5, math_round_ret);

    if Frame.Position ~= UDim2_new_ret then
        Frame.Position = UDim2_new_ret;
    end;

    local UDim2_fromOffset_ret = UDim2.fromOffset(u155, u156);

    if Frame.Size ~= UDim2_fromOffset_ret then
        Frame.Size = UDim2_fromOffset_ret;
    end;

    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret2 = math.round(u155 * v157);
    local math_max_ret = math.max(24, math_round_ret2);
    local math_round_ret3 = math.round(u156 * v157);
    local v158 = UDim2_fromOffset(math_max_ret, (math.max(18, math_round_ret3)));

    if BillboardGui2.Size ~= v158 then
        BillboardGui2.Size = v158;
    end;
end;

applySignScale();
PlayerGui:GetAttributeChangedSignal("WorldPixelsPerTile"):Connect(function() -- Line: 920
    -- upvalues: BillboardGui2 (copy), applySignScale (copy)
    if BillboardGui2.Enabled then
        applySignScale();
    end;
end);
local u159 = nil;
local u161 = Fade.new(Frame, function(p160) -- Line: 926
    -- upvalues: BillboardGui2 (copy)
    BillboardGui2.Enabled = p160;
end, true);
local u162 = {};
task.spawn(function() -- Line: 931
    -- upvalues: Events (copy), u162 (copy)
    local SignDraftPreview = Events:WaitForChild("SignDraftPreview", 30);

    if not (SignDraftPreview and SignDraftPreview:IsA("RemoteEvent")) then
        return;
    end;

    SignDraftPreview.OnClientEvent:Connect(function(p163, p164, p165, p166, p167, p168, p169) -- Line: 934
        -- upvalues: u162 (ref)
        if p163 == "clear" and (typeof(p164) == "string" and (typeof(p165) == "number" and typeof(p166) == "number")) then
            u162[p164 .. ":" .. p165 .. "," .. p166] = nil;

            return;
        end;

        if p163 == "set" and (typeof(p164) == "string" and (typeof(p165) == "number" and (typeof(p166) == "number" and (typeof(p168) == "string" and typeof(p169) == "number")))) then
            local v170 = {
                text = p168,
                publishAt = p169
            };

            if typeof(p167) ~= "string" then
                p167 = nil;
            end;

            v170.kind = p167;
            u162[p164 .. ":" .. p165 .. "," .. p166] = v170;
        end;
    end);
end);

local function escapeRich(p171: string) -- Line: 949
    return p171:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function vendLabel(p172) -- Line: 954
    -- upvalues: ItemAtlas (copy)
    local Attribute = p172:GetAttribute("vend_item_id");
    local Attribute2 = p172:GetAttribute("vend_price");
    local Attribute3 = p172:GetAttribute("vend_stock");
    local v173;

    if typeof(Attribute) == "number" then
        v173 = ItemAtlas[Attribute];
    else
        v173 = nil;
    end;

    if not (v173 and (typeof(Attribute2) == "number" and (Attribute2 ~= 0 and (typeof(Attribute3) == "number" and Attribute3 > 0)))) then
        return "<font color=\"#7dff5a\">Vending Machine</font>\nOUT OF ORDER", "Vending Machine\nOUT OF ORDER";
    end;

    local v174;

    if Attribute2 > 0 then
        v174 = string.format("%d World Lock%s each", Attribute2, Attribute2 == 1 and "" or "s");
    else
        v174 = string.format("%d per World Lock", -Attribute2);
    end;

    local v175 = v173.name .. " Vending Machine";

    return "<font color=\"#7dff5a\">" .. v175:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;") .. "</font>\n" .. v174, v175 .. "\n" .. v174;
end;

local function updateSignBubble(p176) -- Line: 966
    -- upvalues: TileConfig (copy), u117 (ref), u162 (copy), vendLabel (copy), GrowtopiaText (copy), inputBlocked (copy), u161 (copy), BillboardGui2 (copy), u105 (copy), u106 (copy), u104 (copy), u103 (copy), u101 (copy), u102 (copy), u154 (copy), u159 (ref), u4 (copy), TextService (copy), u155 (ref), u156 (ref), applySignScale (copy), Part3 (copy)
    local v177;

    if p176 then
        v177 = p176:GetAttribute("sign_text");
    else
        v177 = nil;
    end;

    local v178;

    if p176 then
        v178 = p176:GetAttribute("ItemId");
    else
        v178 = nil;
    end;

    if typeof(v178) == "number" and TileConfig.DOOR_MARKERS[v178] then
        v177 = nil;
    end;

    local v179;

    if p176 == nil or (p176 == u117 or p176 == nil) then
        v179 = false;
    else
        v179 = p176:GetAttribute("extra_type") == 1;
    end;

    if v179 then
        v177 = p176:GetAttribute("door_label");

        if typeof(v177) ~= "string" or v177 == "" then
            v177 = p176:GetAttribute("target_world");
        end;
    end;

    local v180;

    if p176 == nil then
        v180 = false;
    else
        v180 = p176:GetAttribute("extra_type") == 3;
    end;

    local v181;

    if p176 == nil then
        v181 = false;
    else
        v181 = v178 == 3724;
    end;

    if v181 then
        local Attribute = p176:GetAttribute("Spirits");
        local v182 = (typeof(Attribute) ~= "number" and 0 or Attribute) * 5;

        if v182 > 100 then
            v177 = string.format("`2Spirit Storage``\n`4%d%% of Capacity``\n`4RISK OF EXPLOSION``", v182);
        else
            v177 = string.format("`2Spirit Storage``\n%d%% of Capacity", v182);
        end;
    end;

    local v183;

    if p176 == nil then
        v183 = false;
    else
        v183 = p176:GetAttribute("extra_type") == TileConfig.TileDataType.HEART_MONITOR;
    end;

    if v183 then
        local Attribute = p176:GetAttribute("heart_monitor_name");

        if typeof(Attribute) == "string" and Attribute ~= "" then
            local Attribute2 = p176:GetAttribute("TileFlags");
            local v184;

            if typeof(Attribute2) == "number" then
                v184 = bit32.band(Attribute2, TileConfig.TileFlag.OPEN) ~= 0;
            else
                v184 = false;
            end;

            v177 = string.format("%s\nStatus: %s", Attribute, v184 and "Online" or "`4Offline``");
        else
            v177 = nil;
        end;
    end;

    if p176 and (p176.world and not (v180 or (v181 or v183))) then
        local v185 = p176.world.Name .. ":" .. p176.x .. "," .. p176.y;
        local v186 = u162[v185];

        if v186 then
            local ServerTimeNow = workspace:GetServerTimeNow();

            if v186.publishAt + 15 < ServerTimeNow then
                u162[v185] = nil;
            else
                local math_ceil_ret = math.ceil(v186.publishAt - ServerTimeNow);
                local math_max_ret = math.max(0, math_ceil_ret);
                local v187 = math_max_ret <= 0 and "\n`o(Publishing...)``" or string.format("\n`o(Publishes in %ds)``", math_max_ret);
                v177 = v186.text .. v187;
            end;
        end;
    end;

    local v188;

    if v180 then
        v177, v188 = vendLabel(p176);
    elseif typeof(v177) == "string" then
        v188 = GrowtopiaText.Strip(v177);
        v177 = GrowtopiaText.ToRichText(v177);
    else
        v188 = v177;
    end;

    if inputBlocked() or (typeof(v177) ~= "string" or v177 == "") then
        u161:Hide(function() -- Line: 1024
            -- upvalues: BillboardGui2 (ref)
            BillboardGui2.Adornee = nil;
        end);

        return;
    end;

    local v189;

    if p176 == nil then
        v189 = nil;
    else
        v189 = p176:GetAttribute("extra_type");
    end;

    local v190 = v189 == TileConfig.TileDataType.PORTRAIT and true or v189 == 35;
    local v191;

    if v183 then
        v191 = u105;
    elseif v190 then
        v191 = u106;
    elseif v181 then
        v191 = u104;
    elseif v180 then
        v191 = u103;
    elseif v179 then
        v191 = u101;
    else
        v191 = u102;
    end;

    local v192 = u154;
    v192.fill.BackgroundColor3 = v191.fill;
    v192.rim.ImageColor3 = v191.rim;

    if u159 ~= v177 then
        u159 = v177;
        local math_max_ret = math.max(180, u4.ViewportSize.X - 64);
        local math_min_ret = math.min(300, math_max_ret);
        local TextSize = TextService:GetTextSize(v188, 22, Enum.Font.GothamBold, Vector2.new(math_min_ret, 1000));
        local v193 = math.ceil(TextSize.X) + 2 + 18 + 17;
        u155 = math.max(48, v193) + 4;
        u156 = math.ceil(TextSize.Y) + 12 + 17;
        local v194 = u154;
        v194.face.RichText = true;
        v194.face.Text = v177;
        v194.face.TextSize = 22;
        v194.shadow.Text = v188;
        v194.shadow.TextSize = 22;
        v194.shadow.Position = v194.face.Position + UDim2.fromOffset(1, 1);
    end;

    applySignScale();
    local Position = p176.Position;
    local Vector3_new_ret = Vector3.new(Position.X, Position.Y, p176.faceZ);

    if Part3.Position ~= Vector3_new_ret then
        Part3.Position = Vector3_new_ret;
    end;

    BillboardGui2.Adornee = Part3;
    u161:Show();
end;

local function GetTopianBounds(p195: boolean?) -- Line: 1053
    -- upvalues: WorldNames (copy), LocalPlayer (copy), Players (copy), MovePrediction (copy), Kinematics2D (copy)
    local v196 = WorldNames.Current(LocalPlayer);
    local v197 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        if WorldNames.Current(v) == v196 then
            local Character = v.Character;

            if Character then
                Character = Character.PrimaryPart;
            end;

            if Character then
                local v198;

                if v == LocalPlayer then
                    local Character2 = LocalPlayer.Character;
                    local v199;

                    if Character2 then
                        v199 = Character2:FindFirstChild("HumanoidRootPart");
                    else
                        v199 = nil;
                    end;

                    local v200;

                    if v199 then
                        local Current = MovePrediction.Current;
                        local v201;

                        if Current and Current.character == v199.Parent then
                            v201 = Current.RenderPosition();
                        else
                            v201 = nil;
                        end;

                        v200 = v201 or v199.Position;
                    else
                        v200 = nil;
                    end;

                    v198 = v200 or Character.Position;
                else
                    v198 = Character.Position;
                end;

                local v202, v203 = Kinematics2D.Bounds(v198);
                table.insert(v197, {
                    min = v202,
                    max = v203
                });

                if p195 and v198 ~= Character.Position then
                    local v204, v205 = Kinematics2D.Bounds(Character.Position);
                    table.insert(v197, {
                        min = v204,
                        max = v205
                    });
                end;
            end;
        end;
    end;

    return v197;
end;

local function IsGuideCellAvailable(p206: number, p207: number, p208: table, p209: boolean) -- Line: 1073
    -- upvalues: TileMath (copy), TileIndex (copy), TileConfig (copy)
    if not TileMath.IsInsideWorld(p206, p207) then
        return false;
    end;

    local v210 = TileIndex.At(TileConfig.Layers.FOREGROUND, p206, p207);

    if p209 and v210 then
        local Attribute = v210:GetAttribute("PlantedAt");
        local Attribute2 = v210:GetAttribute("GrowTime");
        local v211;

        if typeof(Attribute) == "number" and typeof(Attribute2) == "number" then
            v211 = workspace:GetServerTimeNow() - Attribute < Attribute2;
        else
            v211 = false;
        end;

        return v211;
    end;

    if v210 or not p209 and TileIndex.At(TileConfig.Layers.BACKGROUND, p206, p207) then
        return false;
    end;

    if p209 then
        local v212 = TileIndex.At(TileConfig.Layers.FOREGROUND, p206, p207 - 1);

        if v212 then
            v212 = v212:GetAttribute("ItemId");
        end;

        if typeof(v212) ~= "number" or not TileConfig.IsSeedSupport(v212) then
            return false;
        end;
    end;

    if p209 then
        return true;
    end;

    for _, v in ipairs(p208) do
        if TileMath.OverlapsTileXY(p206, p207, v.min, v.max) then
            return false;
        end;
    end;

    return true;
end;

local u213 = nil;
local u214 = nil;
local u215 = nil;
local u216 = false;

local function inReach(p217: number, p218: number) -- Line: 1104
    -- upvalues: LocalPlayer (copy), MovePrediction (copy), u27 (ref), InventoryConfig (copy), TileMath (copy), Rings (copy), PunchRange (copy)
    local Character = LocalPlayer.Character;
    local v219;

    if Character then
        v219 = Character:FindFirstChild("HumanoidRootPart");
    else
        v219 = nil;
    end;

    local v220;

    if v219 then
        local Current = MovePrediction.Current;
        local v221;

        if Current and Current.character == v219.Parent then
            v221 = Current.RenderPosition();
        else
            v221 = nil;
        end;

        v220 = v221 or v219.Position;
    else
        v220 = nil;
    end;

    if not v220 then
        return false;
    end;

    local Character2 = LocalPlayer.Character;

    if u27 == InventoryConfig.FIST then
        return TileMath.IsInPunchRange(v220, p217, p218, Rings.PunchReach(Character2) + PunchRange.Bonus(Character2));
    end;

    return TileMath.IsInPlacementRange(v220, p217, p218, Rings.PlaceReach(Character2));
end;

local function UpdateHoverTarget() -- Line: 1113
    -- upvalues: u213 (ref), UserInputService (copy), LocalPlayer (copy), SurfaceGui (copy), u5 (ref), u6 (ref), u7 (ref), TileMath (copy), u4 (copy), TileConfig (copy), u27 (ref), ItemAtlas (copy), TileIndex (copy), inputBlocked (copy), Rings (copy), Shared (copy), setGuideReach (copy), MovePrediction (copy), GetTopianBounds (copy), Part (copy), u10 (ref), u215 (ref), u216 (ref), u11 (copy), IsGuideCellAvailable (copy), inReach (copy)
    local v222 = u213;
    local v223;

    if v222 then
        v223 = Vector2.new(v222.Position.X, v222.Position.Y) + game:GetService("GuiService"):GetGuiInset();
    else
        v223 = UserInputService:GetMouseLocation();
    end;

    local Character = LocalPlayer.Character;
    local v224;

    if Character then
        v224 = Character:FindFirstChild("HumanoidRootPart");
    else
        v224 = nil;
    end;

    if not v224 then
        SurfaceGui.Enabled = false;
        u5 = nil;
        u6 = nil;
        u7 = false;

        return;
    end;

    local v225, v226 = TileMath.ScreenToGrid(u4, v223, TileMath.PlaneZ());
    local v227 = TileConfig.GetPlacementLayer(u27, LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam") ~= nil;
    local v228 = ItemAtlas[u27].seed ~= nil;
    local v229 = false;
    local v230 = TileIndex.Current();
    local v231 = v227 and not inputBlocked() and v230 ~= nil;
    SurfaceGui.Enabled = v231;

    if SurfaceGui.Enabled and v230 then
        local Character2 = LocalPlayer.Character;
        local v232 = Rings.PlaceReach(Character2);

        if Rings.STAFF_REACH <= v232 then
            v232 = require(Shared.PetCompanion).PlaceReach(Character2);
        end;

        setGuideReach((math.clamp(TileConfig.PLACE_REACH_TILES + v232, TileConfig.PLACE_REACH_TILES, 8)));
        local WorldToGrid = TileMath.WorldToGrid;
        local Character3 = LocalPlayer.Character;
        local v233;

        if Character3 then
            v233 = Character3:FindFirstChild("HumanoidRootPart");
        else
            v233 = nil;
        end;

        local v234;

        if v233 then
            local Current = MovePrediction.Current;
            local v235;

            if Current and Current.character == v233.Parent then
                v235 = Current.RenderPosition();
            else
                v235 = nil;
            end;

            v234 = v235 or v233.Position;
        else
            v234 = nil;
        end;

        local v236, v237 = WorldToGrid(v234 or v224.Position);
        local v238 = GetTopianBounds();
        Part.Position = TileMath.GridToWorld(v236, v237) + Vector3.new(0, 0, 0.085);
        local table_create_ret = table.create(#v238);

        for i, v in ipairs(v238) do
            local v239, v240 = TileMath.WorldToGrid(v.min);
            local v241, v242 = TileMath.WorldToGrid(v.max);
            table_create_ret[i] = `{v239},{v240},{v241},{v242}`;
        end;

        local v243 = TileIndex.Version();
        local v244 = os.clock() * 2;
        local v245 = `{v236},{v237},{u10},{v225},{v226},{u27},{v243},{math.floor(v244)}|` .. table.concat(table_create_ret, ";");

        if v245 ~= u215 then
            u215 = v245;
            u216 = false;
            local v246 = false;

            for _, v in ipairs(u11) do
                local v247 = v236 + v.x;
                local v248 = v237 + v.y;
                local v249;

                if v247 == v225 then
                    v249 = v248 == v226;
                else
                    v249 = false;
                end;

                local v250 = IsGuideCellAvailable(v247, v248, v238, v228);
                v.image.Visible = v250;

                if v250 then
                    v.image.ImageTransparency = v249 and 0.58 or 0.84;
                end;

                if v249 then
                    v246 = true;
                    u216 = v250;
                end;
            end;

            if not v246 and (v225 and v226) then
                u216 = IsGuideCellAvailable(v225, v226, v238, v228);
            end;
        end;

        v229 = u216;
    else
        u215 = nil;
    end;

    if v225 == nil or (v226 == nil or not TileMath.IsInsideWorld(v225, v226)) then
        u5 = nil;
        u6 = nil;
        u7 = false;

        return;
    end;

    u5 = v225;
    u6 = v226;
    u7 = inReach(v225, v226);

    if v228 then
        u7 = u7 and v229;
    end;
end;

local u251 = nil;
local u252 = nil;
local u253 = nil;

local function punch(p254: number, p255: number, p256: boolean?, p257: boolean?, p258: boolean?) -- Line: 1199
    -- upvalues: WorldNames (copy), LocalPlayer (copy), TileMath (copy), PlayerGui (copy), Shared (copy), u252 (ref), u251 (ref), TileIndex (copy), TileConfig (copy), MovePrediction (copy), Zombie (copy), PunchTile (copy), FOREGROUND (ref), Rings (copy), PunchRange (copy), Players (copy), CosmicFist (copy), GameAudio (copy), TileAnimations (copy), PunchPrediction (copy), RaymanFist (copy), startAction (copy), u253 (ref), NebulaPickaxe (copy)
    if WorldNames.IsDungeon(WorldNames.Current(LocalPlayer)) or LocalPlayer.Character and LocalPlayer.Character:GetAttribute("DungeonGuard") == true then
        return;
    end;

    local Character = LocalPlayer.Character;
    local v259;

    if Character then
        v259 = Character:GetAttribute("WorldEpoch");
    else
        v259 = nil;
    end;

    if not (v259 and TileMath.IsInsideWorld(p254, p255)) then
        return;
    end;

    local v260 = `{v259}:{p254}:{p255}`;

    if PlayerGui:GetAttribute("MaestroDomain") and not require(Shared.WinterTools).Allows(p254, p255) then
        return;
    end;

    local v261;

    if p256 then
        v261 = u252;
    else
        v261 = u251;
    end;

    local v262 = v260 == v261;

    if p256 then
        u252 = v260;
    else
        u251 = v260;
    end;

    local v263 = TileIndex.Current() ~= nil;
    local v264 = TileIndex.At(TileConfig.Layers.FOREGROUND, p254, p255);
    local Character2 = LocalPlayer.Character;
    local v265;

    if Character2 then
        v265 = Character2:FindFirstChild("HumanoidRootPart");
    else
        v265 = nil;
    end;

    local Character3 = LocalPlayer.Character;
    local Character4 = LocalPlayer.Character;
    local v266;

    if Character4 then
        v266 = Character4:FindFirstChild("HumanoidRootPart");
    else
        v266 = nil;
    end;

    local v267;

    if v266 then
        local Current = MovePrediction.Current;
        local v268;

        if Current and Current.character == v266.Parent then
            v268 = Current.RenderPosition();
        else
            v268 = nil;
        end;

        v267 = v268 or v266.Position;
    else
        v267 = nil;
    end;

    local v269;

    if Character3 then
        v269 = Zombie.Worn(Character3, "HandId");
    else
        v269 = nil;
    end;

    local v270 = v269 == TileConfig.FIRE_HOSE and true or v269 == TileConfig.NEUTRON_GUN;

    if v269 == TileConfig.NEUTRON_GUN and (Character3 and Zombie.Worn(Character3, "BackId") ~= TileConfig.NEUTRON_PACK) then
        PunchTile:FireServer(p254, p255, FOREGROUND, v259, false, v262, false);

        return;
    end;

    local v271 = Rings.PunchReach(Character3) + PunchRange.Bonus(Character3);
    local v272 = false;

    if not v270 and (v265 and (v263 and not v264)) then
        local v273 = WorldNames.Current(LocalPlayer);
        local v274 = Rings.PlayerPunchReach(Character3) + PunchRange.Bonus(Character3);

        for _, v in ipairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and WorldNames.Current(v) == v273 then
                local v275 = v.Character and v.Character.PrimaryPart;

                if v275 and TileMath.IsPlayerPunchTarget(v265.Position, v275.Position, p254, p255, v274) then
                    v272 = true;
                    break;
                end;
            end;
        end;
    end;

    local v276 = not v270;

    if v276 then
        if v263 then
            v263 = not v272;
        end;
    else
        v263 = v276;
    end;

    local v277 = CosmicFist.Charger(Character3);
    local v278;

    if p257 == true and Character3 ~= nil then
        v278 = not v270;

        if v278 then
            if v277 == nil then
                v278 = false;
            elseif v263 then
                if v265 == nil or v264 == nil and TileIndex.At(TileConfig.Layers.BACKGROUND, p254, p255) == nil then
                    v278 = false;
                else
                    v278 = TileMath.IsInPunchRange(v267 or v265.Position, p254, p255, v271);
                end;
            else
                v278 = v263;
            end;
        end;
    else
        v278 = false;
    end;

    local v279;

    if v278 and v277 then
        v279 = v277.SLAM_SOUND;
    elseif v263 and Character3 then
        v279 = require(Shared.PunchEffects).Sound(Character3);
    else
        v279 = nil;
    end;

    if v279 then
        GameAudio.Play(v279);
    end;

    if not (v270 or (v262 or not (v264 and v265))) and TileMath.IsInPunchRange(v267 or v265.Position, p254, p255, v271) then
        local Attribute = v264:GetAttribute("ItemId");
        local v280;

        if typeof(Attribute) == "number" then
            v280 = TileAnimations[Attribute];
        else
            v280 = nil;
        end;

        local Attribute2 = v264:GetAttribute("TileFlags");
        local v281;

        if v280 == nil or (v280.mode ~= "Dice" or typeof(Attribute2) == "number" and bit32.band(Attribute2, TileConfig.TileFlag.PUBLIC) ~= 0) then
            v281 = true;
        elseif TileIndex.World() == nil then
            v281 = false;
        else
            v281 = PunchPrediction.MayBuild(TileIndex.World(), p254, p255);
        end;

        if v280 and (v280.duration_ms and v281) then
            local ServerTimeNow = workspace:GetServerTimeNow();
            local Attribute3 = v264:GetAttribute("TilePunchedAt");

            if typeof(Attribute3) ~= "number" or ServerTimeNow - Attribute3 >= v280.duration_ms / 1000 then
                v264:SetAttribute("PredictedTilePunchAt", ServerTimeNow);
            end;
        end;
    end;

    local v282;

    if p258 == true and Character3 ~= nil then
        v282 = not v270 and RaymanFist.Worn(Character3);
    else
        v282 = false;
    end;

    local v283;

    if v278 and v277 then
        v283 = v277.SLAM;
    elseif v282 then
        v283 = RaymanFist.GoldEffect(Character3);
    else
        v283 = nil;
    end;

    startAction("Punch", p254, p255, v283);

    if not (v270 or (v272 or not (v265 and Character3))) and TileMath.IsInPunchRange(v267 or v265.Position, p254, p255, v271) then
        local v284 = PunchPrediction.Punch(p254, p255, v278);

        if v284 then
            u253(v284);
        end;

        local FarPunch = require(Shared.FarPunch);
        local v285 = FarPunch.Range(Character3, FarPunch.HasWorldAccess(TileIndex.World(), LocalPlayer.UserId));

        if v285 > 1 or v278 and NebulaPickaxe.Worn(Character3) then
            local FacingToward = TileMath.FacingToward;
            local X = (v267 or v265.Position).X;
            local v286 = p254 * TileConfig.TILE_SIZE_X;
            local Current = MovePrediction.Current;
            local v287;

            if Current and Current.character == Character3 then
                v287 = Current.Pose();
            else
                v287 = nil;
            end;

            local v288;

            if v287 then
                v288 = v287.facing;
            else
                v288 = Character3:GetAttribute("TopianFacing") == -1 and -1 or 1;
            end;

            local v289 = FacingToward(X, v286, v288);
            local v290 = FarPunch.Extra(v265.Position, p254, p255, v285, v289);
            local v291;

            if v278 then
                v291 = NebulaPickaxe.Worn(Character3);
            else
                v291 = v278;
            end;

            if v278 then
                v290 = CosmicFist.SlamCells(Character3, v290, p254, p255);
            end;

            for _, v in ipairs(v290) do
                if not (v291 and (v264 and not TileIndex.At(TileConfig.Layers.FOREGROUND, v.X, v.Y)) or PlayerGui:GetAttribute("MaestroDomain") and not require(Shared.WinterTools).Allows(v.X, v.Y)) then
                    local v292 = PunchPrediction.Punch(v.X, v.Y, v278, true);

                    if v292 then
                        u253(v292);
                    end;
                end;
            end;
        end;
    end;

    PunchTile:FireServer(p254, p255, FOREGROUND, v259, v263, v262, v278, v282);
end;

local u293 = Events:WaitForChild(CosmicFist.REMOTE);

local function startCosmicCharge(p294: boolean) -- Line: 1301
    -- upvalues: LocalPlayer (copy), u1 (ref), LocalActions (copy), u293 (copy)
    local Character = LocalPlayer.Character;

    if u1 or not Character then
        return;
    end;

    u1 = {
        at = os.clock(),
        mobile = p294
    };
    LocalActions.Charge(Character, workspace:GetServerTimeNow());
    u293:FireServer("Start");
end;

local function cancelCosmicCharge() -- Line: 1308
    -- upvalues: u1 (ref), LocalActions (copy), LocalPlayer (copy), u293 (copy)
    if not u1 then
        return;
    end;

    u1 = nil;
    LocalActions.Charge(LocalPlayer.Character, nil);
    u293:FireServer("Cancel");
end;

local function releaseCosmicCharge(p295: number?, p296: number?) -- Line: 1314
    -- upvalues: u1 (ref), u9 (ref), TileConfig (copy), LocalActions (copy), LocalPlayer (copy), u293 (copy), CosmicFist (copy), punch (copy)
    local v297 = u1;

    if not v297 then
        return;
    end;

    if not (p295 and (p296 and tick() - u9 >= TileConfig.PUNCH_COOLDOWN)) then
        if not u1 then
            return;
        end;

        u1 = nil;
        LocalActions.Charge(LocalPlayer.Character, nil);
        u293:FireServer("Cancel");

        return;
    end;

    u1 = nil;
    LocalActions.Charge(LocalPlayer.Character, nil);
    u9 = tick();
    local v298 = CosmicFist.Charger(LocalPlayer.Character);
    local mobile = v297.mobile;
    local v299 = os.clock() - v297.at;
    local v300;

    if v298 then
        v300 = v298.CHARGE_TIME;
    else
        v300 = CosmicFist.CHARGE_TIME;
    end;

    punch(p295, p296, mobile, v300 <= v299);
end;

local u301 = Events:WaitForChild(RaymanFist.REMOTE);

local function startRaymanCharge(p302: boolean) -- Line: 1332
    -- upvalues: LocalPlayer (copy), u2 (ref), LocalActions (copy), u301 (copy)
    local Character = LocalPlayer.Character;

    if u2 or not Character then
        return;
    end;

    u2 = {
        at = os.clock(),
        mobile = p302
    };
    LocalActions.Charge(Character, workspace:GetServerTimeNow());
    u301:FireServer("Start");
end;

local function cancelRaymanCharge() -- Line: 1339
    -- upvalues: u2 (ref), BowFx (copy), LocalPlayer (copy), LocalActions (copy), u301 (copy)
    if not u2 then
        return;
    end;

    u2 = nil;
    BowFx.SetAim(LocalPlayer.Character, nil, nil);
    LocalActions.Charge(LocalPlayer.Character, nil);
    u301:FireServer("Cancel");
end;

local function releaseRaymanCharge(p303: number?, p304: number?) -- Line: 1346
    -- upvalues: u2 (ref), u9 (ref), TileConfig (copy), BowFx (copy), LocalPlayer (copy), LocalActions (copy), u301 (copy), punch (copy), RaymanFist (copy)
    local v305 = u2;

    if not v305 then
        return;
    end;

    if p303 and (p304 and tick() - u9 >= TileConfig.PUNCH_COOLDOWN) then
        u2 = nil;
        BowFx.SetAim(LocalPlayer.Character, nil, nil);
        LocalActions.Charge(LocalPlayer.Character, nil);
        u9 = tick();
        punch(p303, p304, v305.mobile, false, os.clock() - v305.at >= RaymanFist.GoldTime(LocalPlayer.Character));

        return;
    end;

    if not u2 then
        return;
    end;

    u2 = nil;
    BowFx.SetAim(LocalPlayer.Character, nil, nil);
    LocalActions.Charge(LocalPlayer.Character, nil);
    u301:FireServer("Cancel");
end;

local u306 = nil;
local u307 = nil;
local u308 = {};
local u309 = nil;
local u310 = {};

local function queueDragPath(p311: number, p312: number) -- Line: 1374
    -- upvalues: u309 (ref), u308 (copy)
    local v313 = u309;
    local Vector2_new_ret = Vector2.new(p311, p312);

    if v313 == Vector2_new_ret then
        return;
    end;

    u309 = Vector2_new_ret;

    if not v313 then
        if not table.find(u308, Vector2_new_ret) then
            table.insert(u308, Vector2_new_ret);
        end;

        return;
    end;

    local X = v313.X;
    local Y = v313.Y;
    local math_abs_ret = math.abs(p311 - X);
    local v314 = -math.abs(p312 - Y);
    local v315 = X < p311 and 1 or -1;
    local v316 = Y < p312 and 1 or -1;
    local v317 = math_abs_ret + v314;

    for i = 1, 64 do
        if X == p311 and Y == p312 then
            break;
        end;

        local v318 = v317 * 2;

        if v314 <= v318 then
            v317 = v317 + v314;
            X = X + v315;
        end;

        if v318 <= math_abs_ret then
            v317 = v317 + math_abs_ret;
            Y = Y + v316;
        end;

        local Vector2_new_ret2 = Vector2.new(X, Y);
        local v319;

        if table.find(u308, Vector2_new_ret2) then
            v319 = i;
        else
            table.insert(u308, Vector2_new_ret2);
            v319 = i;
        end;
    end;

    while #u308 > 32 do
        table.remove(u308, 1);
    end;
end;

local u320 = nil;

local function pointerViewportPos() -- Line: 1408
    -- upvalues: u213 (ref), GuiService (copy), UserInputService (copy)
    local v321 = u213;

    if not v321 then
        return UserInputService:GetMouseLocation();
    end;

    local GuiInset = GuiService:GetGuiInset();

    return Vector2.new(v321.Position.X, v321.Position.Y) + GuiInset;
end;

local function hitOwnFyrefly(p322) -- Line: 1419
    -- upvalues: u47 (ref), u79 (copy), LocalPlayer (copy), PunchRenderer (copy), MovePrediction (copy), TileConfig (copy), u4 (copy), PlayerGui (copy)
    if not (u47 and u79) then
        return nil;
    end;

    local CanUse = u79.CanUse;

    if typeof(CanUse) ~= "function" or not CanUse() then
        return nil;
    end;

    local Character = LocalPlayer.Character;

    if not Character then
        return nil;
    end;

    local v323 = PunchRenderer.PetMouths[Character];
    local v324 = nil;

    if v323 and (typeof(v323.center) == "Vector3" and os.clock() - (v323.at or 0) < 0.35) then
        v324 = v323.center;
    else
        local Character2 = LocalPlayer.Character;
        local v325;

        if Character2 then
            v325 = Character2:FindFirstChild("HumanoidRootPart");
        else
            v325 = nil;
        end;

        local v326;

        if v325 then
            local Current = MovePrediction.Current;
            local v327;

            if Current and Current.character == v325.Parent then
                v327 = Current.RenderPosition();
            else
                v327 = nil;
            end;

            v326 = v327 or v325.Position;
        else
            v326 = nil;
        end;

        if v326 then
            local Current = MovePrediction.Current;
            local v328;

            if Current and Current.character == Character then
                v328 = Current.Pose();
            else
                v328 = nil;
            end;

            local v329;

            if v328 then
                v329 = v328.facing;
            else
                v329 = Character:GetAttribute("TopianFacing") == -1 and -1 or 1;
            end;

            local v330 = TileConfig.TILE_SIZE_Y / 32;
            v324 = v326 + Vector3.new(-v329 * 40 * v330, 20 * v330, 0);
        end;
    end;

    if not v324 then
        return nil;
    end;

    local v331 = workspace.CurrentCamera or u4;
    local v332, v333 = v331:WorldToViewportPoint(v324);

    if not v333 or v332.Z <= 0 then
        return nil;
    end;

    local Attribute = PlayerGui:GetAttribute("WorldPixelsPerTile");
    local v334;

    if typeof(Attribute) == "number" and Attribute > 4 then
        v334 = Attribute * 0.95;
    else
        local v335 = v331:WorldToViewportPoint(v324 + Vector3.new(TileConfig.TILE_SIZE_X, 0, 0)).X - v332.X;
        v334 = math.abs(v335) * 0.95;
    end;

    local math_max_ret = math.max(30, v334);
    local Vector2_new_ret = Vector2.new(v332.X, v332.Y);

    if (p322 - Vector2_new_ret).Magnitude <= math_max_ret then
        return Vector2_new_ret;
    end;

    return nil;
end;

local function ExecuteAction(u336: boolean?, p337: number?, p338: number?) -- Line: 1468
    -- upvalues: inputBlocked (copy), u39 (copy), u213 (ref), GuiService (copy), UserInputService (copy), u27 (ref), hitOwnFyrefly (copy), u5 (ref), u6 (ref), u4 (copy), TileMath (copy), TileIndex (copy), TileConfig (copy), u8 (ref), u47 (ref), LocalPlayer (copy), MovePrediction (copy), DungeonChestConfig (copy), inReach (copy), u7 (ref), u9 (ref), InventoryConfig (copy), ItemAtlas (copy), u29 (ref), Write (copy), PlaceTile (copy), FOREGROUND (ref), WorldNames (copy), Players (copy), Kinematics2D (copy), WrenchPlayer (copy), u320 (ref), WeatherCatalog (copy), Wrench (ref), Shared (copy), UseWorldFixture (copy), tileAtRoot (copy), CosmicFist (copy), startCosmicCharge (copy), RaymanFist (copy), startRaymanCharge (copy), punch (copy), u308 (copy), u310 (copy), u309 (ref), queueDragPath (copy), Rings (copy), Events (copy), u306 (ref), u307 (ref)
    if inputBlocked() then
        return;
    end;

    if u39.IsOpen() then
        local v339 = u213;
        local v340;

        if v339 then
            local GuiInset = GuiService:GetGuiInset();
            v340 = Vector2.new(v339.Position.X, v339.Position.Y) + GuiInset;
        else
            v340 = UserInputService:GetMouseLocation();
        end;

        if u39.Covers(v340) then
            return;
        end;
    end;

    if u336 == true and (p337 == nil and (p338 == nil and (u27 == 32 or u27 == 18))) then
        local v341 = u213;
        local v342;

        if v341 then
            local GuiInset = GuiService:GetGuiInset();
            v342 = Vector2.new(v341.Position.X, v341.Position.Y) + GuiInset;
        else
            v342 = UserInputService:GetMouseLocation();
        end;

        local v343 = hitOwnFyrefly(v342);

        if v343 then
            local v344 = u27 == 32;

            if not v344 then
                local v345 = u5;
                local v346 = u6;

                if v345 == nil or v346 == nil then
                    v345, v346 = TileMath.ScreenToGrid(workspace.CurrentCamera or u4, v342, TileMath.PlaneZ());
                end;

                local v347;

                if v345 and v346 then
                    v347 = TileIndex.At(TileConfig.Layers.FOREGROUND, v345, v346);
                else
                    v347 = nil;
                end;

                local v348;

                if v345 and v346 then
                    v348 = TileIndex.At(TileConfig.Layers.BACKGROUND, v345, v346);
                else
                    v348 = nil;
                end;

                if v347 == nil then
                    v344 = v348 == nil;
                else
                    v344 = false;
                end;
            end;

            if v344 then
                u8 = false;
                local OpenAt = u47.OpenAt;
                local Character = LocalPlayer.Character;
                local v349;

                if Character then
                    v349 = Character:FindFirstChild("HumanoidRootPart");
                else
                    v349 = nil;
                end;

                local v350;

                if v349 then
                    local Current = MovePrediction.Current;
                    local v351;

                    if Current and Current.character == v349.Parent then
                        v351 = Current.RenderPosition();
                    else
                        v351 = nil;
                    end;

                    v350 = v351 or v349.Position;
                else
                    v350 = nil;
                end;

                OpenAt(v343, v350);

                return;
            end;
        end;
    end;

    local v352 = DungeonChestConfig.IsChest(u27);
    local u353 = p337 or u5;
    local u354 = p338 or u6;

    if u353 and u354 then
        local v355;

        if p337 and p338 then
            v355 = inReach(p337, p338);
        else
            v355 = u7;
        end;

        if v355 then
            if u27 == 32 and u336 then
                local v356 = u213;
                local v357;

                if v356 then
                    v357 = Vector2.new(v356.Position.X, v356.Position.Y) + game:GetService("GuiService"):GetGuiInset();
                else
                    v357 = UserInputService:GetMouseLocation();
                end;

                local _, _, v358 = TileMath.ScreenToGrid(u4, v357, TileMath.PlaneZ());
                local v359 = WorldNames.Current(LocalPlayer);

                if v358 and v359 then
                    for _, v in ipairs(Players:GetPlayers()) do
                        if v ~= LocalPlayer and WorldNames.Current(v) == v359 then
                            local v360 = v.Character and v.Character.PrimaryPart;

                            if v360 then
                                local v361, v362 = Kinematics2D.Bounds(v360.Position);

                                if v358.X >= v361.X and (v358.X <= v362.X and (v358.Y >= v361.Y and v358.Y <= v362.Y)) then
                                    u8 = false;
                                    local UserId = v.UserId;
                                    local Character = LocalPlayer.Character;
                                    local v363;

                                    if Character then
                                        v363 = Character:GetAttribute("WorldEpoch");
                                    else
                                        v363 = nil;
                                    end;

                                    WrenchPlayer:FireServer(UserId, v363);

                                    return;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            local u364 = tick();

            local function tooSoon(p365: number) -- Line: 1549
                -- upvalues: u364 (copy), u9 (ref), u336 (copy), u320 (ref), u353 (copy), u354 (copy)
                if p365 <= u364 - u9 then
                    return false;
                end;

                if u336 then
                    u320 = {
                        x = u353,
                        y = u354,
                        at = u364
                    };
                end;

                return true;
            end;

            local v366 = TileIndex.At(TileConfig.Layers.FOREGROUND, u353, u354);
            local v367;

            if v366 then
                v367 = v366:GetAttribute("ItemId");
            else
                v367 = v366;
            end;

            local v368;

            if typeof(v367) == "number" then
                v368 = ItemAtlas[v367];
            else
                v368 = nil;
            end;

            local v369;

            if v368 == nil then
                v369 = false;
            else
                v369 = v368.kind == TileConfig.ActionType.LOCK;
            end;

            local v370;

            if typeof(v367) == "number" then
                v370 = TileConfig.WrenchPublicKind(v367) ~= nil;
            else
                v370 = false;
            end;

            local v371;

            if v366 == nil or v366:GetAttribute("extra_type") == nil then
                v371 = false;
            else
                v371 = not (v367 == 6 and true or v367 == 6548);
            end;

            local v372;

            if typeof(v367) == "number" then
                v372 = WeatherCatalog.ItemToWeather[v367] ~= nil and true or v367 == 10058;
            else
                v372 = false;
            end;

            local v373;

            if typeof(v367) == "number" then
                v373 = TileConfig.CanFlipSeat(v367);
            else
                v373 = false;
            end;

            local v374 = (v368 ~= nil and (v368.kind == 52 or v368.kind == 53) or (v367 == 1790 or (v367 == 1902 or (v367 == 4296 or (v367 == 1900 or (v367 == 8558 or v368 ~= nil and (v368.kind == 120 and (v367 >= 6428 and v367 <= 6498)))))) or (v367 == 4322 or (v367 == 3354 or (v367 == 9170 or (v367 == 4582 or (v367 == 4264 or (v367 == 17274 or (v367 == 3682 or (v367 == 6016 or (v367 == 3142 or (v367 == 6142 or (v367 == 2072 or (v367 == 6954 or v367 == 6062)))))))))))))) and true or v367 == 6060;
            local v375;

            if v368 == nil then
                v375 = false;
            else
                v375 = v368.kind == 39;
            end;

            local v376;

            if v367 == 5086 then
                v376 = true;
            elseif v368 == nil then
                v376 = false;
            else
                v376 = v368.kind == 56;
            end;

            if u27 == 32 and (u336 and Wrench(u353, u354)) then
                u8 = false;

                return;
            end;

            if u27 == 32 and (v368 ~= nil and v368.kind == 98) then
                if u336 then
                    u8 = false;
                    require(Shared.OvenView).Wrench(u353, u354);
                end;

                return;
            end;

            if (v371 or (v369 or (v370 or (v372 or (v373 or (v367 == 3898 or (v374 or (v375 or v376)))))))) and u27 == 32 then
                if u336 then
                    u8 = false;
                    local Character = LocalPlayer.Character;
                    local v377;

                    if Character then
                        v377 = Character:GetAttribute("WorldEpoch");
                    else
                        v377 = nil;
                    end;

                    UseWorldFixture:FireServer(u353, u354, u27 == 32, v377);
                end;

                return;
            end;

            if u336 then
                local v378 = tileAtRoot();

                if v366 == v378 then
                    local v379;

                    if v378 then
                        local v380;

                        if v378 == nil then
                            v380 = false;
                        else
                            v380 = v378:GetAttribute("extra_type") == 1;
                        end;

                        if v380 then
                            local Attribute = v378:GetAttribute("ItemId");
                            local v381;

                            if typeof(Attribute) == "number" then
                                v381 = ItemAtlas[Attribute];
                            else
                                v381 = nil;
                            end;

                            local v382;

                            if v381 == nil then
                                v382 = false;
                            else
                                v382 = v381.kind == TileConfig.ActionType.PORTAL;
                            end;

                            if v382 then
                                v379 = false;
                            else
                                u8 = false;
                                local x = v378.x;
                                local y = v378.y;
                                local Character = LocalPlayer.Character;
                                local v383;

                                if Character then
                                    v383 = Character:GetAttribute("WorldEpoch");
                                else
                                    v383 = nil;
                                end;

                                UseWorldFixture:FireServer(x, y, false, v383);
                                v379 = true;
                            end;
                        else
                            v379 = false;
                        end;
                    else
                        v379 = false;
                    end;

                    if v379 then
                        return;
                    end;
                end;
            end;

            if u27 == 32 then
                local v384 = TileIndex.At(FOREGROUND, u353, u354);

                if v384 ~= nil or (FOREGROUND ~= TileConfig.Layers.BACKGROUND or (v366 == nil or v366:GetAttribute("TileBound") ~= true)) then
                    if v384 == nil and FOREGROUND == TileConfig.Layers.FOREGROUND then
                        v366 = TileIndex.At(TileConfig.Layers.BACKGROUND, u353, u354);

                        if v366 == nil then
                            v366 = v384;
                        elseif v366:GetAttribute("TileBound") ~= true then
                            v366 = v384;
                        end;
                    else
                        v366 = v384;
                    end;
                end;

                local v385;

                if v366 then
                    v385 = v366:GetAttribute("ItemId");
                else
                    v385 = v366;
                end;

                local v386;

                if typeof(v385) == "number" then
                    v386 = ItemAtlas[v385];
                else
                    v386 = nil;
                end;

                if not (v386 and (v366 and v366:GetAttribute("TileBound") == true)) then
                    if not v386 then
                        if u29 == "No tile on the selected layer." then
                            return;
                        end;

                        u29 = "No tile on the selected layer.";
                        Write("No tile on the selected layer.");

                        return;
                    end;

                    local string_format_ret = string.format("`w%s`` · ID %d · Rarity %d", v386.name, v385, v386.rarity);

                    if string_format_ret == u29 then
                        return;
                    end;

                    u29 = string_format_ret;
                    Write(string_format_ret);

                    return;
                end;

                local Attribute = v366:GetAttribute("BoundOwner");

                if typeof(Attribute) ~= "string" or Attribute == "" then
                    Attribute = (Attribute == nil or tostring(Attribute) == "") and "its owner" or tostring(Attribute);
                end;

                local string_format_ret = string.format("`w%s`` · ID %d · Rarity %d · `6Account-Bound to %s`` (returns to owner if broken)", v386.name, v385, v386.rarity, Attribute);

                if string_format_ret == u29 then
                    return;
                end;

                u29 = string_format_ret;
                Write(string_format_ret);

                return;
            end;

            if not v352 and (WorldNames.IsDungeon(WorldNames.Current(LocalPlayer)) or LocalPlayer.Character and LocalPlayer.Character:GetAttribute("DungeonGuard") == true) then
                return;
            end;

            if u27 == 18 then
                if CosmicFist.Charger(LocalPlayer.Character) then
                    if u336 then
                        startCosmicCharge(false);
                    end;

                    return;
                end;

                if RaymanFist.Worn(LocalPlayer.Character) then
                    if u336 then
                        startRaymanCharge(false);
                    end;

                    return;
                end;

                local v387;

                if TileConfig.PUNCH_COOLDOWN <= u364 - u9 then
                    v387 = false;
                elseif u336 then
                    u320 = {
                        x = u353,
                        y = u354,
                        at = u364
                    };
                    v387 = true;
                else
                    v387 = true;
                end;

                if v387 then
                    return;
                end;

                u9 = u364;
                punch(u353, u354);

                return;
            end;

            if v368 ~= nil and (v368.kind == 98 and (u27 ~= 5640 and not (v352 or not require(Shared.Cooking).IsCookable(u27) and TileConfig.GetPlacementLayer(u27) == TileConfig.Layers.BACKGROUND))) then
                if u336 and inReach(u353, u354) then
                    local v388;

                    if TileConfig.PLACE_COOLDOWN <= u364 - u9 then
                        v388 = false;
                    elseif u336 then
                        u320 = {
                            x = u353,
                            y = u354,
                            at = u364
                        };
                        v388 = true;
                    else
                        v388 = true;
                    end;

                    if not v388 then
                        u9 = u364;
                        u8 = false;
                        require(Shared.OvenView).Use(u353, u354, u27);
                    end;
                end;

                return;
            end;

            local v389 = ItemAtlas[u27];
            local v390;

            if v367 == 4582 and u27 ~= 5640 then
                v390 = not v352;
            else
                v390 = false;
            end;

            if not v390 then
                if v368 == nil then
                    v390 = false;
                elseif v368.kind == TileConfig.ActionType.DISPLAY_BLOCK then
                    v390 = true;
                elseif v368.kind == 49 and v389 ~= nil then
                    v390 = v389.kind == 20;
                else
                    v390 = false;
                end;
            end;

            if v390 and not u336 then
                return;
            end;

            if not u336 and (v352 or TileConfig.IsConsumable(u27) and (u27 ~= TileConfig.WATER_BUCKET and u27 ~= TileConfig.POCKET_LIGHTER)) then
                return;
            end;

            if not (v390 or (u27 == 5640 or (v352 or TileConfig.IsConsumable(u27))) or TileConfig.GetPlacementLayer(u27, LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam")) then
                return;
            end;

            local v391;

            if u27 == 5640 then
                v391 = LocalPlayer:GetAttribute("MagplantRemoteItem");
            else
                v391 = nil;
            end;

            local v392;

            if u27 == 5640 then
                v392 = LocalPlayer:GetAttribute("MagplantRemoteCount");
            else
                v392 = nil;
            end;

            if u27 == 5640 and (typeof(v391) ~= "number" or not (ItemAtlas[v391] and (typeof(v392) == "number" and v392 > 0))) then
                if u336 then
                    local v393;

                    if TileConfig.PLACE_COOLDOWN <= u364 - u9 then
                        v393 = false;
                    elseif u336 then
                        u320 = {
                            x = u353,
                            y = u354,
                            at = u364
                        };
                        v393 = true;
                    else
                        v393 = true;
                    end;

                    if not v393 and InventoryConfig.Count(LocalPlayer, u27) > 0 then
                        u9 = u364;
                        u8 = false;
                        local Character = LocalPlayer.Character;
                        local v394;

                        if Character then
                            v394 = Character:GetAttribute("WorldEpoch");
                        else
                            v394 = nil;
                        end;

                        PlaceTile:FireServer(u353, u354, FOREGROUND, u27, v394);

                        return;
                    end;
                end;

                return;
            end;

            if typeof(v391) ~= "number" or not ItemAtlas[v391] then
                v391 = u27;
            end;

            local v395;

            if v391 == u27 then
                v395 = FOREGROUND;
            else
                v395 = TileConfig.GetPlacementLayer(v391, LocalPlayer:GetAttribute("StaffRole") == "FireflyTeam") or TileConfig.Layers.FOREGROUND;
            end;

            local v396 = ItemAtlas[v391];
            local v397;

            if v396 == nil then
                v397 = false;
            else
                v397 = v396.seed ~= nil;
            end;

            local v398 = not (v390 or (v352 or TileConfig.IsConsumable(u27)));

            if v398 then
                if v396 == nil then
                    v398 = false;
                else
                    v398 = u27 ~= 5640 and true or v391 ~= u27;
                end;
            end;

            if v398 and u336 then
                table.clear(u308);
                table.clear(u310);
                u309 = Vector2.new(u353, u354);
                local v399;

                if TileConfig.PLACE_COOLDOWN <= u364 - u9 then
                    v399 = false;
                elseif u336 then
                    u320 = {
                        x = u353,
                        y = u354,
                        at = u364
                    };
                    v399 = true;
                else
                    v399 = true;
                end;

                if v399 then
                    return;
                end;

                u310[`{u353},{u354}`] = {
                    tries = 1,
                    at = u364
                };
            elseif v398 then
                queueDragPath(u353, u354);

                if u364 - u9 < TileConfig.PLACE_COOLDOWN then
                    return;
                end;

                local Character = LocalPlayer.Character;
                local v400;

                if Character then
                    v400 = Character:FindFirstChild("HumanoidRootPart");
                else
                    v400 = nil;
                end;

                local v401;

                if v400 then
                    local Current = MovePrediction.Current;
                    local v402;

                    if Current and Current.character == v400.Parent then
                        v402 = Current.RenderPosition();
                    else
                        v402 = nil;
                    end;

                    v401 = v402 or v400.Position;
                else
                    v401 = nil;
                end;

                local v403 = 1;
                u353 = nil;

                while u308[v403] do
                    local v404 = u308[v403];
                    local v405 = `{v404.X},{v404.Y}`;
                    local v406 = u310[v405];
                    local v407;

                    if v397 then
                        v407 = TileConfig.Layers.FOREGROUND;
                    else
                        v407 = v395;
                    end;

                    local v408;

                    if TileMath.IsInsideWorld(v404.X, v404.Y) then
                        v408 = TileIndex.At(v407, v404.X, v404.Y) or nil;
                    else
                        v408 = nil;
                    end;

                    local v409;

                    if v408 then
                        v409 = v408:GetAttribute("ItemId");
                    else
                        v409 = v408;
                    end;

                    local v410;

                    if typeof(v409) == "number" then
                        v410 = ItemAtlas[v409];
                    else
                        v410 = nil;
                    end;

                    local v411;

                    if v397 then
                        if v410 == nil or v410.seed == nil then
                            v411 = false;
                        else
                            v411 = v409 ~= v391;
                        end;
                    else
                        v411 = v397;
                    end;

                    local v412 = not TileMath.IsInsideWorld(v404.X, v404.Y);

                    if not v412 then
                        if v408 == nil then
                            v412 = false;
                        else
                            v412 = not v411;
                        end;
                    end;

                    local v413 = TileIndex.At(TileConfig.Layers.FOREGROUND, v404.X, v404.Y - 1);

                    if v413 then
                        v413 = v413:GetAttribute("ItemId");
                    end;

                    local v414 = v397 and not v411 and (typeof(v413) ~= "number" and true or not TileConfig.IsSeedSupport(v413));

                    if v412 or (v414 or v406 and (v411 and 1 or 3) <= v406.tries) then
                        table.remove(u308, v403);
                    else
                        if v401 and (TileMath.IsInPlacementRange(v401, v404.X, v404.Y, Rings.PlaceReach(LocalPlayer.Character)) and (not v406 or u364 - v406.at >= 0.6)) then
                            u310[v405] = {
                                at = u364,
                                tries = (not v406 and 0 or v406.tries) + 1
                            };
                            u353 = v404.X;
                            u354 = v404.Y;
                            break;
                        end;

                        v403 = v403 + 1;
                    end;
                end;

                if not (u353 and u354) then
                    return;
                end;
            else
                local v415;

                if TileConfig.PLACE_COOLDOWN <= u364 - u9 then
                    v415 = false;
                elseif u336 then
                    u320 = {
                        x = u353,
                        y = u354,
                        at = u364
                    };
                    v415 = true;
                else
                    v415 = true;
                end;

                if v415 then
                    return;
                end;
            end;

            u9 = u364;

            if InventoryConfig.Count(LocalPlayer, u27) <= 0 then
                local v416 = "Out of `w" .. ItemAtlas[u27].name .. "``.";

                if v416 == u29 then
                    return;
                end;

                u29 = v416;
                Write(v416);

                return;
            end;

            if u27 == 3552 then
                local PetBattle = Events:FindFirstChild("PetBattle");

                if PetBattle and PetBattle:IsA("RemoteEvent") then
                    PetBattle:FireServer("MenuOpen");
                end;

                return;
            end;

            if v352 then
                u8 = false;
            end;

            u306(u353, u354, v395, v391);
            local Character = LocalPlayer.Character;
            local v417;

            if Character then
                v417 = Character:GetAttribute("WorldEpoch");
            else
                v417 = nil;
            end;

            PlaceTile:FireServer(u353, u354, FOREGROUND, u27, v417);

            if v391 == u27 then
                u307(u353, u354, FOREGROUND, u27);
            end;

            return;
        end;
    end;

    if v352 and u336 then
        local v418 = tick();

        if v418 - u9 < TileConfig.PLACE_COOLDOWN then
            return;
        end;

        if InventoryConfig.Count(LocalPlayer, u27) <= 0 then
            local v419 = "Out of `w" .. ItemAtlas[u27].name .. "``.";

            if v419 == u29 then
                return;
            end;

            u29 = v419;
            Write(v419);

            return;
        end;

        if not (u353 and (u354 and TileMath.IsInsideWorld(u353, u354))) then
            u353 = TileConfig.World.MinX;
            u354 = TileConfig.World.MinY;
        end;

        u9 = v418;
        u8 = false;
        local Character = LocalPlayer.Character;
        local v420;

        if Character then
            v420 = Character:GetAttribute("WorldEpoch");
        else
            v420 = nil;
        end;

        PlaceTile:FireServer(u353, u354, FOREGROUND, u27, v420);
    end;
end;

local function tileAhead(p421: userdata) -- Line: 1787
    -- upvalues: Shared (copy), TileMath (copy), TileConfig (copy), TileIndex (copy), WorldNames (copy), LocalPlayer (copy), Players (copy)
    local Current = require(Shared.MovePrediction).Current;
    local v422;

    if Current and Current.character == p421.Parent then
        v422 = Current.Pose();
    else
        v422 = nil;
    end;

    local v423;

    if v422 then
        v423 = v422.facing;
    else
        v423 = p421.Parent and p421.Parent:GetAttribute("TopianFacing") == -1 and -1 or 1;
    end;

    local v424;

    if v422 and Current then
        v424 = Current.RenderPosition();
    else
        v424 = nil;
    end;

    local v425, v426 = TileMath.WorldToGrid(v424 or p421.Position);
    local FOREGROUND2 = TileConfig.Layers.FOREGROUND;
    local BACKGROUND = TileConfig.Layers.BACKGROUND;
    local v427 = v425 + v423;

    if not (TileIndex.At(FOREGROUND2, v427, v426) or TileIndex.At(BACKGROUND, v427, v426)) then
        local v428 = v425 + 2 * v423;
        local v429 = (TileIndex.At(FOREGROUND2, v428, v426) or TileIndex.At(BACKGROUND, v428, v426)) and 2 or nil;

        if v429 then
            local v430 = WorldNames.Current(LocalPlayer);
            local v431 = false;

            for _, v in ipairs(Players:GetPlayers()) do
                local v432;

                if v == LocalPlayer then
                    v432 = false;
                else
                    v432 = v.Character and v.Character.PrimaryPart;
                end;

                if v432 and (WorldNames.Current(v) == v430 and TileMath.IsPlayerPunchTarget(p421.Position, v432.Position, v427, v426)) then
                    v431 = true;
                    break;
                end;
            end;

            if not v431 then
                v427 = v425 + v429 * v423;
            end;
        end;
    end;

    return v427, v426;
end;

RunService.RenderStepped:Connect(function() -- Line: 1825
    -- upvalues: PunchPrediction (copy), Shared (copy), tileAtRoot (copy), PlayerGui (copy), updateExitBadge (copy), updateSignBubble (copy), UpdateHoverTarget (copy), u214 (ref), u8 (ref), u213 (ref), u320 (ref), u27 (ref), InventoryConfig (copy), TileConfig (copy), inputBlocked (copy), u9 (ref), ExecuteAction (copy), u1 (ref), LocalPlayer (copy), CosmicFist (copy), LocalActions (copy), u293 (copy), releaseCosmicCharge (copy), u5 (ref), u6 (ref), tileAhead (copy), u2 (ref), RaymanFist (copy), BowFx (copy), u301 (copy), releaseRaymanCharge (copy), UserInputService (copy), WorldNames (copy), startCosmicCharge (copy), startRaymanCharge (copy), punch (copy)
    PunchPrediction.Step();
    require(Shared.PlacePrediction).Step();
    local v433 = tileAtRoot();
    local v434;

    if v433 == nil then
        v434 = false;
    else
        v434 = v433:GetAttribute("extra_type") == 1;
    end;

    if PlayerGui:GetAttribute("StandingOnDoor") ~= v434 then
        PlayerGui:SetAttribute("StandingOnDoor", v434);
    end;

    updateExitBadge(v433);
    updateSignBubble((tileAtRoot(true)));
    UpdateHoverTarget();
    local v435 = u214;

    if u8 and (v435 and (v435.UserInputState == Enum.UserInputState.End or v435.UserInputState == Enum.UserInputState.Cancel)) then
        u8 = false;
        u213 = nil;
        u214 = nil;
    end;

    local v436 = u320;

    if v436 then
        local v437 = tick();
        local v438;

        if u27 == InventoryConfig.FIST then
            v438 = TileConfig.PUNCH_COOLDOWN;
        else
            v438 = TileConfig.PLACE_COOLDOWN;
        end;

        if inputBlocked() or v437 - v436.at > 0.3 then
            u320 = nil;
        elseif v438 <= v437 - u9 then
            u320 = nil;
            ExecuteAction(true, v436.x, v436.y);
        end;
    end;

    if u8 and not inputBlocked() then
        ExecuteAction();
    end;

    local v439 = u1;

    if v439 then
        local Character = LocalPlayer.Character;
        local v440;

        if v439.mobile then
            v440 = PlayerGui:GetAttribute("PunchHeld") == true;
        else
            v440 = u8;
        end;

        if not inputBlocked() and (CosmicFist.Charger(Character) and (v439.mobile or u27 == 18)) and ((Character == nil or Character:GetAttribute("TopianRespawning") ~= true) and os.clock() - v439.at <= CosmicFist.MAX_HOLD) then
            if not v440 then
                local Character2 = LocalPlayer.Character;
                local v441;

                if Character2 then
                    v441 = Character2:FindFirstChild("HumanoidRootPart");
                else
                    v441 = nil;
                end;

                if v439.mobile then
                    if v441 then
                        local v442, v443 = tileAhead(v441);
                        releaseCosmicCharge(v442, v443);
                    elseif u1 then
                        u1 = nil;
                        LocalActions.Charge(LocalPlayer.Character, nil);
                        u293:FireServer("Cancel");
                    end;
                else
                    releaseCosmicCharge(u5, u6);
                end;
            end;
        elseif u1 then
            u1 = nil;
            LocalActions.Charge(LocalPlayer.Character, nil);
            u293:FireServer("Cancel");
        end;
    end;

    local v444 = u2;

    if v444 then
        local Character = LocalPlayer.Character;
        local v445;

        if v444.mobile then
            v445 = PlayerGui:GetAttribute("PunchHeld") == true;
        else
            v445 = u8;
        end;

        if not inputBlocked() and (RaymanFist.Worn(Character) and (v444.mobile or u27 == 18)) and ((Character == nil or Character:GetAttribute("TopianRespawning") ~= true) and os.clock() - v444.at <= RaymanFist.MAX_HOLD) then
            if v445 and RaymanFist.WornBow(Character) then
                local v446 = u5;
                local v447 = u6;

                if v444.mobile then
                    local Character2 = LocalPlayer.Character;
                    local v448;

                    if Character2 then
                        v448 = Character2:FindFirstChild("HumanoidRootPart");
                    else
                        v448 = nil;
                    end;

                    if v448 then
                        v446, v447 = tileAhead(v448);
                    end;
                end;

                if v446 and (v447 and (v446 ~= v444.aimX or v447 ~= v444.aimY)) then
                    v444.aimX = v446;
                    v444.aimY = v447;
                    BowFx.SetAim(Character, v446, v447);
                    u301:FireServer("Aim", v446, v447);
                end;
            elseif not v445 then
                local Character2 = LocalPlayer.Character;
                local v449;

                if Character2 then
                    v449 = Character2:FindFirstChild("HumanoidRootPart");
                else
                    v449 = nil;
                end;

                if v444.mobile then
                    if v449 then
                        local v450, v451 = tileAhead(v449);
                        releaseRaymanCharge(v450, v451);
                    elseif u2 then
                        u2 = nil;
                        BowFx.SetAim(LocalPlayer.Character, nil, nil);
                        LocalActions.Charge(LocalPlayer.Character, nil);
                        u301:FireServer("Cancel");
                    end;
                else
                    releaseRaymanCharge(u5, u6);
                end;
            end;
        elseif u2 then
            u2 = nil;
            BowFx.SetAim(LocalPlayer.Character, nil, nil);
            LocalActions.Charge(LocalPlayer.Character, nil);
            u301:FireServer("Cancel");
        end;
    end;

    if PlayerGui:GetAttribute("PunchHeld") == true and not (v434 or (inputBlocked() or (UserInputService:GetFocusedTextBox() or (WorldNames.IsDungeon(WorldNames.Current(LocalPlayer)) or LocalPlayer.Character and LocalPlayer.Character:GetAttribute("DungeonGuard") == true)))) then
        local Character = LocalPlayer.Character;
        local v452;

        if Character then
            v452 = Character:FindFirstChild("HumanoidRootPart");
        else
            v452 = nil;
        end;

        local v453 = tick();

        if CosmicFist.Charger(LocalPlayer.Character) then
            if not u1 then
                startCosmicCharge(true);
            end;
        elseif RaymanFist.Worn(LocalPlayer.Character) then
            if not u2 then
                startRaymanCharge(true);
            end;
        elseif v452 and v453 - u9 >= TileConfig.PUNCH_COOLDOWN then
            u9 = v453;
            local v454, v455 = tileAhead(v452);
            punch(v454, v455, true);
        end;
    end;
end);
PlayerGui:GetAttributeChangedSignal("PunchHeld"):Connect(function() -- Line: 1942
    -- upvalues: u252 (ref), PlayerGui (copy), inputBlocked (copy), u39 (copy), tileAtRoot (copy), ItemAtlas (copy), TileConfig (copy), u8 (ref), UseWorldFixture (copy), LocalPlayer (copy)
    u252 = nil;
    local v456 = PlayerGui:GetAttribute("PunchHeld") == true and not inputBlocked() and (not u39.IsOpen() and tileAtRoot());

    if v456 then
        local v457;

        if v456 == nil then
            v457 = false;
        else
            v457 = v456:GetAttribute("extra_type") == 1;
        end;

        if v457 then
            local Attribute = v456:GetAttribute("ItemId");
            local v458;

            if typeof(Attribute) == "number" then
                v458 = ItemAtlas[Attribute];
            else
                v458 = nil;
            end;

            local v459;

            if v458 == nil then
                v459 = false;
            else
                v459 = v458.kind == TileConfig.ActionType.PORTAL;
            end;

            if v459 then
                return;
            end;

            u8 = false;
            local x = v456.x;
            local y = v456.y;
            local Character = LocalPlayer.Character;
            local v460;

            if Character then
                v460 = Character:GetAttribute("WorldEpoch");
            else
                v460 = nil;
            end;

            UseWorldFixture:FireServer(x, y, false, v460);
        end;
    end;
end);
UserInputService.TextBoxFocused:Connect(function() -- Line: 1952
    -- upvalues: u8 (ref)
    u8 = false;
end);
UserInputService.InputBegan:Connect(function(p461: userdata, p462: boolean) -- Line: 1956
    -- upvalues: inputBlocked (copy), UserInputService (copy), Keybinds (copy), u39 (copy), u27 (ref), u8 (ref), PlayerGui (copy), tileAtRoot (copy), ItemAtlas (copy), TileConfig (copy), UseWorldFixture (copy), LocalPlayer (copy), u214 (ref), u213 (ref), u251 (ref), UpdateHoverTarget (copy), ExecuteAction (copy), FOREGROUND (ref), u29 (ref), Write (copy)
    if inputBlocked() or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local KeyCode = p461.KeyCode;

    if Keybinds.Matches("Wrench", KeyCode) and not (UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt)) then
        u39.Select(u27 == 18 and 32 or 18);

        return;
    end;

    if p462 then
        return;
    end;

    if Keybinds.Matches("Inventory", KeyCode) then
        u8 = false;
        u39.Toggle();

        return;
    end;

    local v463 = KeyCode == Enum.KeyCode.Return and true or KeyCode == Enum.KeyCode.KeypadEnter;

    if Keybinds.Matches("Door", KeyCode) and (not v463 or PlayerGui:GetAttribute("ChatAvailable") ~= true) then
        local v464 = tileAtRoot();

        if v464 then
            local v465;

            if v464 == nil then
                v465 = false;
            else
                v465 = v464:GetAttribute("extra_type") == 1;
            end;

            if v465 then
                local Attribute = v464:GetAttribute("ItemId");
                local v466;

                if typeof(Attribute) == "number" then
                    v466 = ItemAtlas[Attribute];
                else
                    v466 = nil;
                end;

                local v467;

                if v466 == nil then
                    v467 = false;
                else
                    v467 = v466.kind == TileConfig.ActionType.PORTAL;
                end;

                if v467 then
                    return;
                end;

                u8 = false;
                local x = v464.x;
                local y = v464.y;
                local Character = LocalPlayer.Character;
                local v468;

                if Character then
                    v468 = Character:GetAttribute("WorldEpoch");
                else
                    v468 = nil;
                end;

                UseWorldFixture:FireServer(x, y, false, v468);
            end;
        end;

        return;
    end;

    if p461.UserInputType ~= Enum.UserInputType.MouseButton1 and p461.UserInputType ~= Enum.UserInputType.Touch then
        if not Keybinds.Matches("Layer", KeyCode) then
            if p461.KeyCode.Value >= Enum.KeyCode.One.Value and p461.KeyCode.Value <= Enum.KeyCode.Nine.Value then
                u39.SelectHotbar(p461.KeyCode.Value - Enum.KeyCode.One.Value + 1);
            end;

            return;
        end;

        if u27 ~= 18 and u27 ~= 32 then
            return;
        end;

        FOREGROUND = FOREGROUND == TileConfig.Layers.FOREGROUND and TileConfig.Layers.BACKGROUND or TileConfig.Layers.FOREGROUND;
        local v469 = "Inspecting the " .. FOREGROUND:lower() .. " layer.";

        if v469 == u29 then
            return;
        end;

        u29 = v469;
        Write(v469);

        return;
    end;

    local v470 = u214;

    if u8 and (v470 and (v470 ~= p461 and (v470.UserInputState ~= Enum.UserInputState.End and v470.UserInputState ~= Enum.UserInputState.Cancel))) then
        return;
    end;

    local v471;

    if p461.UserInputType == Enum.UserInputType.Touch then
        v471 = Vector2.new(p461.Position.X, p461.Position.Y) + game:GetService("GuiService"):GetGuiInset();
    else
        v471 = UserInputService:GetMouseLocation();
    end;

    if u39.IsOpen() and u39.Covers(v471) then
        return;
    end;

    local v472;

    if p461.UserInputType == Enum.UserInputType.Touch then
        v472 = p461;
    else
        v472 = nil;
    end;

    u213 = v472;
    u214 = p461;
    u251 = nil;
    u8 = true;
    UpdateHoverTarget();
    ExecuteAction(true);
end);
UserInputService.InputEnded:Connect(function(p473: userdata, p474: boolean) -- Line: 2010
    -- upvalues: u213 (ref), u214 (ref), u8 (ref), u29 (ref)
    if p473.UserInputType == Enum.UserInputType.MouseButton1 or p473.UserInputType == Enum.UserInputType.Touch then
        if u213 and p473 ~= u213 then
            return;
        end;

        u213 = nil;
        u214 = nil;
        u8 = false;
        u29 = nil;
    end;
end);

u253 = function(p475) -- Line: 2027
    -- upvalues: TileMath (copy), TileBreaks (copy), GameAudio (copy), FireflyPunchFx (copy), LocalPlayer (copy), TilePuffs (copy)
    local v476 = TileMath.GridToWorld(p475.x, p475.y, p475.layer);

    if p475.kind == "break" then
        TileBreaks.Note(v476);
    end;

    GameAudio.Play(p475.cue, v476);

    if not FireflyPunchFx.Active(LocalPlayer.Character) then
        TilePuffs.Break(v476, true);
    end;
end;

TileDamaged.OnClientEvent:Connect(function(p477: string, p478: number, p479: number, p480: any, p481: number, p482: number, p483: string?, p484: any) -- Line: 2036
    -- upvalues: WorldNames (copy), LocalPlayer (copy), PunchPrediction (copy), inputBlocked (copy), TileMath (copy), FireflyPunchFx (copy), GameAudio (copy), TilePuffs (copy)
    if p477 ~= WorldNames.Current(LocalPlayer) then
        return;
    end;

    local v485 = PunchPrediction.Damaged(p478, p479, p480, p481, p482);

    if inputBlocked() then
        return;
    end;

    local v486 = TileMath.GridToWorld(p478, p479, p480);

    if p484 then
        if p481 > 0 then
            p484 = FireflyPunchFx.Impact(p484, v486, false);
        else
            p484 = false;
        end;
    end;

    if v485 then
        return;
    end;

    if p483 then
        GameAudio.Play(p483, v486);
    end;

    if not p484 then
        TilePuffs.Break(v486);
    end;
end);
TileDestroyed.OnClientEvent:Connect(function(p487: string, p488: number, p489: number, p490: any, p491: number, p492: string?, p493: any) -- Line: 2048
    -- upvalues: WorldNames (copy), LocalPlayer (copy), TileMath (copy), TileBreaks (copy), PunchPrediction (copy), inputBlocked (copy), FireflyPunchFx (copy), GameAudio (copy), TilePuffs (copy)
    if p487 ~= WorldNames.Current(LocalPlayer) then
        return;
    end;

    local v494 = TileMath.GridToWorld(p488, p489, p490);
    TileBreaks.Note(v494);
    local v495 = PunchPrediction.Destroyed(p488, p489, p490);

    if inputBlocked() then
        return;
    end;

    if p493 then
        p493 = FireflyPunchFx.Impact(p493, v494, true);
    end;

    if v495 then
        return;
    end;

    if p492 then
        GameAudio.Play(p492, v494);
    end;

    if not p493 then
        TilePuffs.Break(v494);
    end;
end);
local u496 = {};
local u497 = nil;
local MayBuild = PunchPrediction.MayBuild;

local function predictable(p498: number, p499: number, p500: any, p501: number) -- Line: 2076
    -- upvalues: ItemAtlas (copy), TileConfig (copy), InventoryConfig (copy), LocalPlayer (copy), TileMath (copy), TileIndex (copy), GetTopianBounds (copy), MayBuild (copy)
    local v502 = ItemAtlas[p501];
    local Item = TileConfig.GetItem(p501);

    if not (v502 and (Item and TileConfig.GetPlacementLayer(p501) == p500)) then
        return false;
    end;

    if TileConfig.IsConsumable(p501) or (TileConfig.IsLock(p501) or p501 == 5640) then
        return false;
    end;

    if InventoryConfig.IsBoundPlace(LocalPlayer, p501) and Item.farmable ~= true then
        local v503;

        if v502.seed == nil then
            v503 = false;
        else
            v503 = TileConfig.GetItem(p501 - 1) and TileConfig.GetItem(p501 - 1).farmable == true;
        end;

        if not v503 then
            return false;
        end;
    end;

    if not TileMath.IsInsideWorld(p498, p499) or TileIndex.At(p500, p498, p499) then
        return false;
    end;

    local v504 = TileIndex.At(TileConfig.Layers.FOREGROUND, p498, p499);

    if v504 and v504:GetAttribute("extra_type") ~= nil then
        return false;
    end;

    if v502.seed then
        local v505 = TileIndex.At(TileConfig.Layers.FOREGROUND, p498, p499 - 1);

        if v505 then
            v505 = v505:GetAttribute("ItemId");
        end;

        if typeof(v505) ~= "number" or not TileConfig.IsSeedSupport(v505) then
            return false;
        end;
    end;

    if p500 == TileConfig.Layers.FOREGROUND and Item.solid then
        for _, v in ipairs((GetTopianBounds(true))) do
            if TileMath.OverlapsTileXY(p498, p499, v.min, v.max) then
                return false;
            end;
        end;
    end;

    local v506 = TileIndex.World();
    local v507;

    if v506 == nil then
        v507 = false;
    else
        v507 = MayBuild(v506, p498, p499);
    end;

    return v507;
end;

u306 = function(p508: number, p509: number, p510: any, p511: number) -- Line: 2102
    -- upvalues: u496 (copy), LocalActions (copy), predictable (copy), ItemAtlas (copy), mayAct (copy), startAction (copy), u497 (ref), LocalPlayer (copy), GameAudio (copy), TileMath (copy), TilePuffs (copy), Shared (copy)
    local os_clock_ret = os.clock();

    for i, v in pairs(u496) do
        if os_clock_ret - v > LocalActions.ECHO_SECONDS then
            u496[i] = nil;
        end;
    end;

    local v512 = `{p510}:{p508}:{p509}`;

    if u496[v512] or not predictable(p508, p509, p510, p511) then
        return;
    end;

    local seed = ItemAtlas[p511].seed;
    local v513;

    if seed then
        v513 = mayAct();
    else
        v513 = startAction("Place", p508, p509);
    end;

    if not v513 then
        return;
    end;

    u496[v512] = os_clock_ret;

    if seed then
        if u497 then
            u497(p511, p508, p509, p510, LocalPlayer.UserId, "Plant");
        end;
    else
        GameAudio.Play("TilePlace", TileMath.GridToWorld(p508, p509, p510));
        TilePuffs.Build(TileMath.GridToWorld(p508, p509, p510), true);
    end;

    require(Shared.PlacePrediction).Place(p508, p509, p510, p511);
end;

u307 = function(p514: number, p515: number, p516: any, p517: number) -- Line: 2128
    -- upvalues: LocalPlayer (copy), Shared (copy), InventoryConfig (copy), predictable (copy), TilePuffs (copy), TileMath (copy)
    local Character = LocalPlayer.Character;
    local Character2 = LocalPlayer.Character;
    local v518;

    if Character2 then
        v518 = Character2:FindFirstChild("HumanoidRootPart");
    else
        v518 = nil;
    end;

    local v519 = require(Shared.PetCompanion).FarPlace(Character);

    if v519 <= 1 or not (Character and v518) then
        return;
    end;

    local v520 = InventoryConfig.Count(LocalPlayer, p517) - 1;
    local v521 = Character:GetAttribute("TopianFacing") == -1 and -1 or 1;

    for _, v in ipairs(require(Shared.FarPunch).Extra(v518.Position, p514, p515, v519, v521)) do
        if v520 <= 0 then
            break;
        end;

        if predictable(v.X, v.Y, p516, p517) then
            v520 = v520 - 1;
            TilePuffs.Build(TileMath.GridToWorld(v.X, v.Y, p516), true);
            require(Shared.PlacePrediction).Place(v.X, v.Y, p516, p517);
        end;
    end;
end;

local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "SeedFlyFx";
ScreenGui2.IgnoreGuiInset = true;
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.DisplayOrder = 40;
ScreenGui2.Parent = PlayerGui;

local function flySeed(p522: number, u523: number, u524: number, u525: any, p526: number?, u527: string?) -- Line: 2158
    -- upvalues: GameAudio (copy), TileMath (copy), ItemAtlas (copy), Players (copy), ItemIcon (copy), ScreenGui2 (copy), RunService (copy)
    local function _() -- Line: 2160
        -- upvalues: GameAudio (ref), u527 (copy), TileMath (ref), u523 (copy), u524 (copy), u525 (copy)
        GameAudio.Play(u527 == "Splice" and "SpliceSuccess" or "Plant", TileMath.GridToWorld(u523, u524, u525));
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v528 = ItemAtlas[p522];
    local v529;

    if typeof(p526) == "number" then
        v529 = Players:GetPlayerByUserId(p526);
    else
        v529 = nil;
    end;

    local u530 = v529 and v529.Character and v529.Character:FindFirstChild("HumanoidRootPart");

    if not (workspace_CurrentCamera and (v528 and u530)) then
        GameAudio.Play(u527 == "Splice" and "SpliceSuccess" or "Plant", TileMath.GridToWorld(u523, u524, u525));

        return;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.BackgroundTransparency = 1;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Size = UDim2.fromOffset(26, 26);
    ItemIcon.Draw(Frame2, v528, UDim2.fromScale(1, 1), true);
    Frame2.Parent = ScreenGui2;
    local os_clock_ret = os.clock();
    local u531 = nil;
    u531 = RunService.PreRender:Connect(function() -- Line: 2178
        -- upvalues: os_clock_ret (copy), workspace_CurrentCamera (copy), u530 (copy), TileMath (ref), u523 (copy), u524 (copy), u525 (copy), Frame2 (copy), u531 (ref), GameAudio (ref), u527 (copy)
        local v532 = (os.clock() - os_clock_ret) / 0.35;
        local math_clamp_ret = math.clamp(v532, 0, 1);
        local v533 = workspace_CurrentCamera:WorldToViewportPoint(u530.Position);
        local v534 = workspace_CurrentCamera:WorldToViewportPoint(TileMath.GridToWorld(u523, u524, u525));
        local v535 = Vector2.new(v533.X, v533.Y):Lerp(Vector2.new(v534.X, v534.Y), 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret)) + Vector2.new(0, math.sin(3.141592653589793 * math_clamp_ret) * -22);
        Frame2.Position = UDim2.fromOffset(v535.X, v535.Y);
        local v536 = math_clamp_ret * -10 + 26;
        Frame2.Size = UDim2.fromOffset(v536, v536);

        if math_clamp_ret >= 1 then
            u531:Disconnect();
            Frame2:Destroy();
            GameAudio.Play(u527 == "Splice" and "SpliceSuccess" or "Plant", TileMath.GridToWorld(u523, u524, u525));
        end;
    end);
end;

u497 = flySeed;
TilePlaced.OnClientEvent:Connect(function(p537: string, p538: number, p539: number, p540: any, p541: number, p542: string?, p543: number?, p544: number?) -- Line: 2199
    -- upvalues: WorldNames (copy), LocalPlayer (copy), inputBlocked (copy), u496 (copy), LocalActions (copy), flySeed (copy), GameAudio (copy), TileMath (copy), TilePuffs (copy)
    if p537 ~= WorldNames.Current(LocalPlayer) or inputBlocked() then
        return;
    end;

    local v545 = `{p540}:{p538}:{p539}`;
    local v546 = u496[v545];

    if v546 and p543 == LocalPlayer.UserId then
        u496[v545] = nil;

        if os.clock() - v546 <= LocalActions.ECHO_SECONDS and p542 ~= "Splice" then
            return;
        end;
    end;

    if p542 == "Plant" or p542 == "Splice" then
        flySeed(p544 or p541, p538, p539, p540, p543, p542);

        return;
    end;

    if p542 then
        GameAudio.Play(p542, TileMath.GridToWorld(p538, p539, p540));
    end;

    TilePuffs.Build(TileMath.GridToWorld(p538, p539, p540), p543 == LocalPlayer.UserId);
end);