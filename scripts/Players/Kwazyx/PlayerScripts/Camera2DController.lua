-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local Shared = game:GetService("ReplicatedStorage").Shared;
local GraphicsSettings = require(Shared.GraphicsSettings);
local Keybinds = require(Shared.Keybinds);
local ScreenOverscan = require(Shared.ScreenOverscan);
local TileConfig = require(Shared.TileConfig);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

local function lockLandscape() -- Line: 26
    -- upvalues: PlayerGui (copy)
    if PlayerGui.ScreenOrientation ~= Enum.ScreenOrientation.LandscapeSensor then
        PlayerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor;
    end;
end;

if PlayerGui.ScreenOrientation ~= Enum.ScreenOrientation.LandscapeSensor then
    PlayerGui.ScreenOrientation = Enum.ScreenOrientation.LandscapeSensor;
end;

PlayerGui:GetPropertyChangedSignal("ScreenOrientation"):Connect(lockLandscape);
local u1 = workspace.CurrentCamera or workspace:WaitForChild("Camera");
local u2 = {
    FIELD_OF_VIEW = 60,
    VERTICAL_OFFSET = 0,
    TARGET_VERTICAL_TILES = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 13 or 10
};
local World = TileConfig.World;
local Vector2_new_ret = Vector2.new(World.Width * TileConfig.TILE_SIZE_X, World.Height * TileConfig.TILE_SIZE_Y);
local Vector2_new_ret2 = Vector2.new((World.MinX - 0.5) * TileConfig.TILE_SIZE_X, (World.MinY - 0.5) * TileConfig.TILE_SIZE_Y);
local u3 = Vector2_new_ret2 + Vector2_new_ret;
local math_rad_ret = math.rad(u2.FIELD_OF_VIEW * 0.5);
local math_tan_ret = math.tan(math_rad_ret);
local u4 = nil;
local u5 = nil;
local TARGET_VERTICAL_TILES = u2.TARGET_VERTICAL_TILES;
local u6 = TARGET_VERTICAL_TILES;
local u7 = 0;
local u8 = 0;
local u9 = 0;
local u10 = nil;
local u11 = 0;

local function smoothstep(p12: number) -- Line: 72
    return p12 * p12 * (3 - p12 * 2);
end;

local function easeOutCubic(p13: number) -- Line: 76
    return 1 - (1 - p13) ^ 3;
end;

local function updateTravel() -- Line: 80
    -- upvalues: PlayerGui (copy), GuiService (copy), u9 (ref), u10 (ref), u11 (ref)
    local Attribute = PlayerGui:GetAttribute("TravelZoomIn");
    local Attribute2 = PlayerGui:GetAttribute("TravelZoomOut");

    if typeof(Attribute) ~= "number" then
        Attribute = nil;
    end;

    if typeof(Attribute2) ~= "number" then
        Attribute2 = nil;
    end;

    local v14;

    if Attribute and (not Attribute2 or Attribute2 < Attribute) then
        v14 = Attribute;
    else
        v14 = Attribute2;
    end;

    if GuiService.ReducedMotionEnabled or not v14 then
        u9 = 0;
        u10 = nil;

        return 0;
    end;

    if v14 ~= u10 then
        local Attribute3 = PlayerGui:GetAttribute("TravelZoomOutFrom");
        u10 = v14;
        local v15;

        if v14 == Attribute2 and typeof(Attribute3) == "number" then
            v15 = math.clamp(Attribute3, 0, 1);
        else
            v15 = u9;
        end;

        u11 = v15;
    end;

    local os_clock_ret = os.clock();

    if v14 == Attribute then
        local math_clamp_ret = math.clamp((os_clock_ret - v14) / 0.45, 0, 1);
        u9 = u11 + (1 - u11) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
    else
        u9 = u11 * (1 - (1 - (1 - math.clamp((os_clock_ret - v14) / 0.85, 0, 1)) ^ 3));
    end;

    return u9;
end;

local function isStaff() -- Line: 111
    -- upvalues: Players (copy)
    local LocalPlayer2 = Players.LocalPlayer;
    local Attribute = LocalPlayer2:GetAttribute("StaffRole");

    return (Attribute == "FireflyTeam" or (Attribute == "Moderator" or LocalPlayer2:GetAttribute("IsAdmin") == true)) and true or LocalPlayer2:GetAttribute("Admin") == true;
end;

local function maxZoomTiles() -- Line: 117
    -- upvalues: Players (copy), TileConfig (copy), GraphicsSettings (copy)
    local LocalPlayer2 = Players.LocalPlayer;
    local Attribute = LocalPlayer2:GetAttribute("StaffRole");

    if (Attribute == "FireflyTeam" or (Attribute == "Moderator" or LocalPlayer2:GetAttribute("IsAdmin") == true)) and true or LocalPlayer2:GetAttribute("Admin") == true then
        return math.max(TileConfig.World.Width, TileConfig.World.Height);
    end;

    return GraphicsSettings.MaxZoomTiles();
end;

local function clampZoom(p16: number) -- Line: 121
    -- upvalues: maxZoomTiles (copy)
    local math_max_ret = math.max(5, maxZoomTiles());

    return math.clamp(p16, 5, math_max_ret);
end;

local function zoom(p17: number) -- Line: 125
    -- upvalues: TARGET_VERTICAL_TILES (ref), maxZoomTiles (copy)
    local math_max_ret = math.max(5, maxZoomTiles());
    TARGET_VERTICAL_TILES = math.clamp(TARGET_VERTICAL_TILES * 1.16 ^ (-p17), 5, math_max_ret);
end;

GraphicsSettings.Changed:Connect(function() -- Line: 129
    -- upvalues: TARGET_VERTICAL_TILES (ref), maxZoomTiles (copy)
    local math_max_ret = math.max(5, maxZoomTiles());
    TARGET_VERTICAL_TILES = math.clamp(TARGET_VERTICAL_TILES, 5, math_max_ret);
end);
UserInputService.InputChanged:Connect(function(p18, p19) -- Line: 133
    -- upvalues: PlayerGui (copy), TARGET_VERTICAL_TILES (ref), maxZoomTiles (copy)
    if not (p19 or (PlayerGui:GetAttribute("WorldMenuOpen") or p18.UserInputType ~= Enum.UserInputType.MouseWheel)) then
        local v20 = TARGET_VERTICAL_TILES * 1.16 ^ (-p18.Position.Z);
        local math_max_ret = math.max(5, maxZoomTiles());
        TARGET_VERTICAL_TILES = math.clamp(v20, 5, math_max_ret);
    end;
end);
local u21 = {};
UserInputService.TouchStarted:Connect(function(p22, p23) -- Line: 150
    -- upvalues: u21 (copy)
    u21[p22] = {
        onGui = p23,
        start = p22.Position
    };
end);
UserInputService.TouchEnded:Connect(function(p24) -- Line: 153
    -- upvalues: u21 (copy)
    u21[p24] = nil;
end);

local function worldTouches() -- Line: 156
    -- upvalues: u21 (copy)
    local v25 = 0;
    local v26 = 0;

    for i, v in u21 do
        local UserInputState = i.UserInputState;

        if UserInputState == Enum.UserInputState.End or UserInputState == Enum.UserInputState.Cancel then
            u21[i] = nil;
        else
            if v.onGui then
                return 0, false;
            end;

            v25 = v25 + 1;

            if (i.Position - v.start).Magnitude >= 30 then
                v26 = v26 + 1;
            end;
        end;
    end;

    local v27;

    if v25 == 2 then
        v27 = v26 >= 2;
    else
        v27 = false;
    end;

    return v25, v27;
end;

local u28 = nil;
local u29 = nil;
UserInputService.TouchPinch:Connect(function(p30, p31, p32, p33, p34) -- Line: 175
    -- upvalues: worldTouches (copy), u28 (ref), PlayerGui (copy), TARGET_VERTICAL_TILES (ref), u29 (ref), maxZoomTiles (copy)
    if p33 == Enum.UserInputState.Begin then
        local v35 = worldTouches();
        local v36;

        if p34 or (PlayerGui:GetAttribute("WorldMenuOpen") or v35 ~= 2) then
            v36 = nil;
        else
            v36 = TARGET_VERTICAL_TILES;
        end;

        u28 = v36;
        u29 = nil;

        return;
    end;

    if p33 ~= Enum.UserInputState.Change then
        u28 = nil;
        u29 = nil;

        return;
    end;

    if not u28 then
        return;
    end;

    local v37, v38 = worldTouches();

    if v37 ~= 2 then
        u28 = nil;
        u29 = nil;

        return;
    end;

    if p31 <= 0 then
        return;
    end;

    if not u29 then
        if not v38 then
            return;
        end;

        local math_log_ret = math.log(p31);

        if math.abs(math_log_ret) < 0.12 then
            return;
        end;

        u29 = p31;
    end;

    local math_max_ret = math.max(5, maxZoomTiles());
    TARGET_VERTICAL_TILES = math.clamp(u28 / (p31 / u29), 5, math_max_ret);
end);
UserInputService.InputBegan:Connect(function(p39, p40) -- Line: 201
    -- upvalues: PlayerGui (copy), Keybinds (copy), TARGET_VERTICAL_TILES (ref), maxZoomTiles (copy)
    if p40 or (PlayerGui:GetAttribute("WorldMenuOpen") or (PlayerGui:GetAttribute("DialogOpen") or p39.UserInputType ~= Enum.UserInputType.Keyboard)) then
        return;
    end;

    if not Keybinds.Matches("ZoomIn", p39.KeyCode) then
        if Keybinds.Matches("ZoomOut", p39.KeyCode) then
            local math_max_ret = math.max(5, maxZoomTiles());
            TARGET_VERTICAL_TILES = math.clamp(TARGET_VERTICAL_TILES * 1.16, 5, math_max_ret);
        end;

        return;
    end;

    local math_max_ret = math.max(5, maxZoomTiles());
    TARGET_VERTICAL_TILES = math.clamp(TARGET_VERTICAL_TILES * 0.8620689655172414, 5, math_max_ret);
end);

local function OnCharacterAdded(p41: userdata) -- Line: 213
    -- upvalues: u5 (ref), u4 (ref), u2 (copy)
    u5 = p41:WaitForChild("HumanoidRootPart", 10);

    if u5 then
        local Position = u5.Position;
        u4 = Vector3.new(Position.X, Position.Y + u2.VERTICAL_OFFSET, Position.Z);
    end;
end;

if LocalPlayer.Character then
    task.spawn(OnCharacterAdded, LocalPlayer.Character);
end;

LocalPlayer.CharacterAdded:Connect(OnCharacterAdded);
local u42 = -1;

local function frameDive(p43: userdata, p44: number, p45: vector, p46: number, p47: number) -- Line: 231
    -- upvalues: TileConfig (copy)
    local v48 = workspace:GetServerTimeNow() - p44;

    if v48 <= 0 or v48 >= 0.52 then
        return p45;
    end;

    local Attribute = p43:GetAttribute("DungeonDiveOrigin");
    local Attribute2 = p43:GetAttribute("DungeonDivePath");

    if typeof(Attribute) ~= "Vector2" or typeof(Attribute2) ~= "Vector3" then
        return p45;
    end;

    local math_min_ret = math.min(1, v48 / 0.48);
    local v49 = math_min_ret * math_min_ret * (3 - 2 * math_min_ret);
    local v50 = Attribute2.Z - math.max(Attribute2.Y, Attribute.Y);
    local math_max_ret = math.max(0, v50);
    local v51 = (Attribute.Y + (Attribute2.Y - Attribute.Y) * v49 + math_max_ret * 1.6 * v49 * (1 - v49)) * TileConfig.TILE_SIZE_Y;
    local math_clamp_ret = math.clamp((Attribute.X + (Attribute2.X - Attribute.X) * v49) * TileConfig.TILE_SIZE_X - p45.X, -p46 * 0.65, p46 * 0.65);
    local math_clamp_ret2 = math.clamp(v51 - p45.Y, -p47 * 0.5, p47 * 0.5);

    return p45 + Vector3.new(math_clamp_ret, math_clamp_ret2, 0) * math.clamp((0.52 - v48) / 0.12, 0, 1);
end;

RunService:BindToRenderStep("FireflyTopia_Camera2D", Enum.RenderPriority.Camera.Value, function(p52: number) -- Line: 249, Name: UpdateCamera
    -- upvalues: PlayerGui (copy), u1 (ref), u5 (ref), LocalPlayer (copy), u4 (ref), u2 (copy), updateTravel (copy), GuiService (copy), u7 (ref), u6 (ref), TARGET_VERTICAL_TILES (ref), TileConfig (copy), Vector2_new_ret (copy), frameDive (copy), u42 (ref), ScreenOverscan (copy), Vector2_new_ret2 (copy), u3 (copy), u8 (ref), math_tan_ret (copy)
    if PlayerGui:GetAttribute("PetBattleCamera") == true then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        u1 = workspace_CurrentCamera;
    end;

    if not u1 then
        return;
    end;

    if not (u5 and u5.Parent) then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        if not (Character and Character:IsA("BasePart")) then
            return;
        end;

        u5 = Character;
        local Position = Character.Position;
        u4 = Vector3.new(Position.X, Position.Y + u2.VERTICAL_OFFSET, Position.Z);
    end;

    local ViewportSize = u1.ViewportSize;

    if ViewportSize.X <= 0 or ViewportSize.Y <= 0 then
        return;
    end;

    if u1.CameraType ~= Enum.CameraType.Scriptable then
        u1.CameraType = Enum.CameraType.Scriptable;
    end;

    if u1.FieldOfViewMode ~= Enum.FieldOfViewMode.Vertical then
        u1.FieldOfViewMode = Enum.FieldOfViewMode.Vertical;
    end;

    if u1.FieldOfView ~= u2.FIELD_OF_VIEW then
        u1.FieldOfView = u2.FIELD_OF_VIEW;
    end;

    local Parent = u5.Parent;
    local v53;

    if Parent then
        v53 = Parent:FindFirstChild("TopianVisualRoot");
    else
        v53 = Parent;
    end;

    local v54;

    if v53 and v53:IsA("BasePart") then
        v54 = v53.Position;
    else
        v54 = u5.Position;
    end;

    local v55 = updateTravel();
    local Attribute = PlayerGui:GetAttribute("WorldExitZoom");
    local v56;

    if typeof(Attribute) == "Vector3" and not GuiService.ReducedMotionEnabled then
        v56 = Attribute;
    else
        v56 = nil;
    end;

    if Attribute == true or v56 then
        u7 = u7 + (1 - u7) * (1 - math.exp(p52 * -9));
    elseif PlayerGui:GetAttribute("WorldMenuOpen") == true then
        u7 = 0;
    else
        u7 = u7 * math.exp(p52 * -12);
    end;

    local math_max_ret = math.max(u7, v55);
    local v57 = v56 or v54;
    local Z = v54.Z;
    u4 = Vector3.new(v57.X, v57.Y + u2.VERTICAL_OFFSET * (1 - math_max_ret), Z);
    u6 = u6 + (TARGET_VERTICAL_TILES - u6) * (1 - math.exp(p52 * -16));
    local v58 = ViewportSize.X / ViewportSize.Y;
    local v59 = u6 * (1 - math.max(u7 * 0.46, v55 * 0.55)) * TileConfig.TILE_SIZE_Y;
    local v60 = math.min(v59, Vector2_new_ret.Y, Vector2_new_ret.X / v58) * 0.5;
    local math_min_ret = math.min(v60 * v58, Vector2_new_ret.X * 0.5);
    local v61;

    if Parent then
        v61 = Parent:GetAttribute("DungeonDiveAt");
    else
        v61 = Parent;
    end;

    if Parent and (typeof(v61) == "number" and math_max_ret < 0.01) then
        u4 = frameDive(Parent, v61, u4, math_min_ret, v60);
    end;

    local v62 = v60 * 2 / ViewportSize.Y;
    local v63 = TileConfig.TILE_SIZE_Y / math.max(0.0001, v62);

    if math.abs(v63 - u42) >= 0.2 then
        u42 = v63;
        PlayerGui:SetAttribute("WorldPixelsPerTile", v63);
    end;

    local v64, v65 = ScreenOverscan.Horizontal(u1);
    local v66 = Vector2_new_ret2.X + (math_min_ret + v64 * v62);
    local v67 = u3.X - (math_min_ret + v65 * v62);
    local v68;

    if v67 < v66 then
        v68 = (v66 + v67) / 2;
        v67 = (v66 + v67) / 2;
    else
        v68 = v66;
    end;

    local math_clamp_ret = math.clamp(u4.X, v68, v67);
    local math_clamp_ret2 = math.clamp(u4.Y, Vector2_new_ret2.Y + v60, u3.Y - v60);
    u4 = Vector3.new(math_clamp_ret, math_clamp_ret2, Z);
    local FireflyTopia_HUD = PlayerGui:FindFirstChild("FireflyTopia_HUD");
    local v69;

    if PlayerGui:GetAttribute("DialogVisible") == true and PlayerGui:GetAttribute("DialogKeepInventory") == true then
        v69 = not PlayerGui:GetAttribute("WorldMenuOpen") and not PlayerGui:GetAttribute("StoreOpen");
    else
        v69 = false;
    end;

    if not v69 then
        local v70 = 0;

        if FireflyTopia_HUD and (FireflyTopia_HUD:IsA("ScreenGui") and (FireflyTopia_HUD.Enabled and not (PlayerGui:GetAttribute("WorldMenuOpen") or (PlayerGui:GetAttribute("StoreOpen") or PlayerGui:GetAttribute("DialogVisible"))))) then
            local Attribute2 = FireflyTopia_HUD:GetAttribute("ConsolePanHeight");
            local Attribute3 = FireflyTopia_HUD:GetAttribute("InventoryPanHeight");

            if typeof(Attribute2) == "number" then
                v70 = v70 + Attribute2;
            end;

            if typeof(Attribute3) == "number" then
                v70 = v70 - Attribute3;
            end;
        end;

        local v71 = v70 / ViewportSize.Y * v60 * (1 - math_max_ret);

        if GuiService.ReducedMotionEnabled then
            u8 = v71;
        else
            u8 = u8 + (v71 - u8) * (1 - math.exp(p52 * -28));
        end;
    end;

    local v72 = u4 + Vector3.new(0, u8, 0);
    local v73 = v72 + Vector3.new(0, 0, v60 / math_tan_ret);
    local Attribute2 = PlayerGui:GetAttribute("CameraKickAt");

    if typeof(Attribute2) == "number" and not GuiService.ReducedMotionEnabled then
        local v74 = os.clock() - Attribute2;

        if v74 >= 0 and v74 < 0.2 then
            local Attribute3 = PlayerGui:GetAttribute("CameraKickPower");
            local v75 = (typeof(Attribute3) ~= "number" and 0.15 or Attribute3) * TileConfig.TILE_SIZE_Y * (1 - v74 / 0.2) ^ 2;
            local v76 = math.sin(v74 * 90) * v75;
            local v77 = math.cos(v74 * 70) * v75 * 0.6;
            local Vector3_new_ret = Vector3.new(v76, v77, 0);
            v72 = v72 + Vector3_new_ret;
            v73 = v73 + Vector3_new_ret;
        end;
    end;

    u1.CFrame = CFrame.lookAt(v73, v72, Vector3.new(0, 1, 0));
end);
script.Destroying:Connect(function() -- Line: 372
    -- upvalues: RunService (copy), u1 (ref)
    RunService:UnbindFromRenderStep("FireflyTopia_Camera2D");
    u1.CameraType = Enum.CameraType.Custom;
end);