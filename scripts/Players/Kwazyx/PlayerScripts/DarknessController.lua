-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FireflySwordLevels = require(Shared.FireflySwordLevels);
local DarknessConfig = require(Shared:WaitForChild("DarknessConfig"));
local GraphicsSettings = require(Shared:WaitForChild("GraphicsSettings"));
local ScreenOverscan = require(Shared:WaitForChild("ScreenOverscan"));
local StaffVisibility = require(Shared:WaitForChild("StaffVisibility"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local TILE_SIZE_Y = TileConfig.TILE_SIZE_Y;
local MinX = TileConfig.World.MinX;
local u1 = TileConfig.World.MinX + TileConfig.World.Width - 1;
local MinY = TileConfig.World.MinY;
local u2 = TileConfig.World.MinY + TileConfig.World.Height - 1;
local MAX_LIGHT_RADIUS = DarknessConfig.MAX_LIGHT_RADIUS;
local u3 = { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } };

local function keyOf(p4: number, p5: number) -- Line: 62
    return (p4 + 4096) * 8192 + (p5 + 4096);
end;

local function chunkKey(p6: number, p7: number) -- Line: 66
    return (p6 + 512) * 1024 + (p7 + 512);
end;

local u8 = nil;
local u9 = nil;
local u10 = {};
local u11 = 0;
local u12 = {};
local u13 = {};
local u14 = {};
local u15 = true;
local u16 = 0;
local u17 = nil;
local u18 = "";
local u19 = {};
local u20 = nil;

local function ensureFolder() -- Line: 84
    -- upvalues: u9 (ref)
    local v21 = u9;

    if v21 and v21.Parent then
        return v21;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "DarknessChunks";
    Folder.Parent = workspace;
    u9 = Folder;

    return Folder;
end;

local function destroyChunk(p22: number) -- Line: 94
    -- upvalues: u14 (copy)
    local v23 = u14[p22];

    if not v23 then
        return;
    end;

    u14[p22] = nil;
    v23.part:Destroy();
end;

local function ensureChunk(p24: number, p25: number, p26: number) -- Line: 101
    -- upvalues: u14 (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), u9 (ref)
    local v27 = (p24 + 512) * 1024 + (p25 + 512);
    local v28 = u14[v27];

    if v28 then
        return v28;
    end;

    local Part = Instance.new("Part");
    Part.Name = `DarkChunk_{p24}_{p25}`;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(8 * TILE_SIZE_X + 0.004, 8 * TILE_SIZE_Y + 0.004, 0.02);
    Part.Position = Vector3.new((p24 * 8 + 3.5) * TILE_SIZE_X, (p25 * 8 + 3.5) * TILE_SIZE_Y, p26 + 0.86 - 0.01);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "DarknessSurface";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(256, 256);
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = false;
    SurfaceGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local v29 = u9;

    if not (v29 and v29.Parent) then
        v29 = Instance.new("Folder");
        v29.Name = "DarknessChunks";
        v29.Parent = workspace;
        u9 = v29;
    end;

    Part.Parent = v29;
    local v30 = {
        visible = false,
        cx = p24,
        cy = p25,
        key = v27,
        part = Part,
        gui = SurfaceGui,
        frames = {},
        transparencies = {}
    };
    u14[v27] = v30;

    return v30;
end;

local function makeDarkFrame(p31: table, p32: number, p33: number, p34: number) -- Line: 149
    if p31.frames[p32] then
        return;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = `D_{p33}_{p34}`;
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromOffset(32, 32);
    Frame.Position = UDim2.fromOffset(p33 % 8 * 32, (7 - p34 % 8) * 32);
    Frame.Visible = true;
    Frame.Parent = p31.gui;
    p31.frames[p32] = Frame;
    p31.transparencies[p32] = 0;
end;

local function populateChunkFrames(p35: table) -- Line: 164
    -- upvalues: MinX (copy), u1 (copy), MinY (copy), u2 (copy), u10 (copy), makeDarkFrame (copy)
    local math_max_ret = math.max(p35.cx * 8, MinX);
    local math_min_ret = math.min(p35.cx * 8 + 8 - 1, u1);
    local math_max_ret2 = math.max(p35.cy * 8, MinY);
    local math_min_ret2 = math.min(p35.cy * 8 + 8 - 1, u2);

    for i = math_max_ret, math_min_ret do
        local v36 = i;

        for i2 = math_max_ret2, math_min_ret2 do
            local v37 = (v36 + 4096) * 8192 + (i2 + 4096);
            local v38;

            if u10[v37] then
                makeDarkFrame(p35, v37, v36, i2);
                v38 = i2;
            else
                v38 = i2;
            end;
        end;
    end;
end;

local function setDarkCell(p39: number, p40: number, p41: boolean) -- Line: 179
    -- upvalues: u10 (copy), u11 (ref), u12 (copy), u14 (copy), makeDarkFrame (copy), u15 (ref)
    local v42 = (p39 + 4096) * 8192 + (p40 + 4096);

    if u10[v42] == true == p41 then
        return;
    end;

    local v43 = (p39 // 8 + 512) * 1024 + (p40 // 8 + 512);

    if p41 then
        u10[v42] = true;
        u11 = u11 + 1;
        u12[v43] = (u12[v43] or 0) + 1;
        local v44 = u14[v43];

        if v44 then
            makeDarkFrame(v44, v42, p39, p40);
        end;
    else
        u10[v42] = nil;
        u11 = math.max(0, u11 - 1);
        local v45 = (u12[v43] or 1) - 1;

        if v45 <= 0 then
            u12[v43] = nil;
            local v46 = u14[v43];

            if v46 then
                u14[v43] = nil;
                v46.part:Destroy();
            end;
        else
            u12[v43] = v45;
            local v47 = u14[v43];
            local v48 = v47 and v47.frames[v42];

            if v48 then
                v47.frames[v42] = nil;
                v47.transparencies[v42] = nil;
                v48:Destroy();
            end;
        end;
    end;

    u15 = true;
end;

local function bordersDarkCell(p49: number, p50: number) -- Line: 216
    -- upvalues: u3 (copy), u10 (copy)
    for _, v in ipairs(u3) do
        if u10[(p49 + v[1] + 4096) * 8192 + (p50 + v[2] + 4096)] then
            return true;
        end;
    end;

    return false;
end;

local function updateLightTile(p51) -- Line: 223
    -- upvalues: DarknessConfig (copy), u13 (copy), u15 (ref)
    local v52 = (p51.x + 4096) * 8192 + (p51.y + 4096);
    local alive = p51.alive;

    if alive then
        if p51.code == 0 then
            alive = DarknessConfig.IsLightCandidate(p51.id) or p51:GetAttribute("HasFire") == true;
        else
            alive = false;
        end;
    end;

    if alive then
        if u13[v52] ~= p51 then
            u13[v52] = p51;
            u15 = true;
        end;
    elseif u13[v52] == p51 then
        u13[v52] = nil;
        u15 = true;
    end;
end;

local function onTileAdded(p53) -- Line: 239
    -- upvalues: u8 (ref), WorldNames (copy), DarknessConfig (copy), u10 (copy), u11 (ref), u12 (copy), u14 (copy), makeDarkFrame (copy), u15 (ref), updateLightTile (copy), bordersDarkCell (copy)
    if p53.world ~= u8 or not p53.alive then
        return;
    end;

    if u8 and WorldNames.IsRiftRoom(u8.Name) then
        return;
    end;

    if p53.code == 1 then
        if DarknessConfig.IsDarkBackground(p53.id) then
            local x = p53.x;
            local y = p53.y;
            local v54 = (x + 4096) * 8192 + (y + 4096);

            if u10[v54] == true == true then
                return;
            end;

            local v55 = (x // 8 + 512) * 1024 + (y // 8 + 512);
            u10[v54] = true;
            u11 = u11 + 1;
            u12[v55] = (u12[v55] or 0) + 1;
            local v56 = u14[v55];

            if v56 then
                makeDarkFrame(v56, v54, x, y);
            end;

            u15 = true;
        end;
    elseif p53.code == 0 then
        updateLightTile(p53);

        if bordersDarkCell(p53.x, p53.y) then
            u15 = true;
        end;
    end;
end;

local function onTileRemoved(p57) -- Line: 254
    -- upvalues: u8 (ref), setDarkCell (copy), u13 (copy), u15 (ref), bordersDarkCell (copy)
    if p57.world ~= u8 then
        return;
    end;

    if p57.code == 1 then
        setDarkCell(p57.x, p57.y, false);

        return;
    end;

    if p57.code == 0 then
        local v58 = (p57.x + 4096) * 8192 + (p57.y + 4096);

        if u13[v58] == p57 then
            u13[v58] = nil;
            u15 = true;
        end;

        if bordersDarkCell(p57.x, p57.y) then
            u15 = true;
        end;
    end;
end;

local function onTileChanged(p59: any, p60: string) -- Line: 270
    -- upvalues: u8 (ref), WorldNames (copy), setDarkCell (copy), DarknessConfig (copy), updateLightTile (copy), u15 (ref)
    if p59.world ~= u8 or not p59.alive then
        return;
    end;

    if u8 and WorldNames.IsRiftRoom(u8.Name) then
        return;
    end;

    if p59.code == 1 and p60 == "ItemId" then
        setDarkCell(p59.x, p59.y, DarknessConfig.IsDarkBackground(p59.id));

        return;
    end;

    if p59.code == 0 and (p60 == "ItemId" or (p60 == "TileFlags" or p60 == "HasFire")) then
        updateLightTile(p59);
        u15 = true;
    end;
end;

local function hideAllChunks() -- Line: 283
    -- upvalues: u14 (copy)
    for _, v in pairs(u14) do
        if v.visible then
            v.visible = false;
            v.gui.Enabled = false;
        end;
    end;
end;

local function getNightVisionOverlay() -- Line: 292
    -- upvalues: u20 (ref), PlayerGui (copy)
    if u20 and u20.Parent then
        return u20;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "NightVisionOverlay";
    ScreenGui.DisplayOrder = -5;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.Enabled = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "Wash";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.fromRGB(36, 230, 82);
    Frame.BackgroundTransparency = 0.92;
    Frame.BorderSizePixel = 0;
    Frame.Active = false;
    Frame.Interactable = false;
    Frame.Parent = ScreenGui;
    local v61 = {
        {
            name = "Top",
            rot = 90,
            pos = UDim2.fromScale(0, 0),
            size = UDim2.fromScale(1, 0.1)
        },
        {
            name = "Bottom",
            rot = 270,
            pos = UDim2.fromScale(0, 0.9),
            size = UDim2.fromScale(1, 0.1)
        },
        {
            name = "Left",
            rot = 0,
            pos = UDim2.fromScale(0, 0),
            size = UDim2.fromScale(0.06, 1)
        },
        {
            name = "Right",
            rot = 180,
            pos = UDim2.fromScale(0.94, 0),
            size = UDim2.fromScale(0.06, 1)
        }
    };

    for _, v in ipairs(v61) do
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Vignette" .. v.name;
        Frame2.Position = v.pos;
        Frame2.Size = v.size;
        Frame2.BackgroundColor3 = Color3.fromRGB(8, 52, 20);
        Frame2.BackgroundTransparency = 0.68;
        Frame2.BorderSizePixel = 0;
        Frame2.Active = false;
        Frame2.Interactable = false;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = v.rot;
        UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(0.6, 0.78), NumberSequenceKeypoint.new(1, 1) });
        UIGradient.Parent = Frame2;
        Frame2.Parent = ScreenGui;
    end;

    ScreenGui.Parent = PlayerGui;
    u20 = ScreenGui;

    return ScreenGui;
end;

local function setNightVisionVisible(p62: boolean) -- Line: 343
    -- upvalues: u20 (ref), getNightVisionOverlay (copy)
    if not p62 then
        if u20 then
            u20.Enabled = false;
        end;

        return;
    end;

    local v63 = getNightVisionOverlay();

    if not v63.Enabled then
        v63.Enabled = true;
    end;
end;

local function clearWorld() -- Line: 352
    -- upvalues: u9 (ref), u14 (copy), u10 (copy), u12 (copy), u13 (copy), u19 (copy), u11 (ref), u17 (ref), u18 (ref), u15 (ref), u20 (ref)
    if u9 then
        u9:Destroy();
        u9 = nil;
    end;

    table.clear(u14);
    table.clear(u10);
    table.clear(u12);
    table.clear(u13);
    table.clear(u19);
    u11 = 0;
    u17 = nil;
    u18 = "";
    u15 = true;

    if u20 then
        u20.Enabled = false;
    end;
end;

local function setWorld(p64) -- Line: 369
    -- upvalues: u8 (ref), u9 (ref), u14 (copy), u10 (copy), u12 (copy), u13 (copy), u19 (copy), u11 (ref), u17 (ref), u18 (ref), u15 (ref), u20 (ref), WorldNames (copy), TileIndex (copy), onTileAdded (copy)
    if p64 == u8 then
        return;
    end;

    if u9 then
        u9:Destroy();
        u9 = nil;
    end;

    table.clear(u14);
    table.clear(u10);
    table.clear(u12);
    table.clear(u13);
    table.clear(u19);
    u11 = 0;
    u17 = nil;
    u18 = "";
    u15 = true;

    if u20 then
        u20.Enabled = false;
    end;

    u8 = p64;

    if p64 and not WorldNames.IsRiftRoom(p64.Name) then
        TileIndex.ForEach(onTileAdded, p64);
    end;
end;

local v65 = TileIndex.Current();

if v65 ~= u8 then
    if u9 then
        u9:Destroy();
        u9 = nil;
    end;

    table.clear(u14);
    table.clear(u10);
    table.clear(u12);
    table.clear(u13);
    table.clear(u19);
    u11 = 0;
    u17 = nil;
    u18 = "";
    u15 = true;

    if u20 then
        u20.Enabled = false;
    end;

    u8 = v65;

    if v65 and not WorldNames.IsRiftRoom(v65.Name) then
        TileIndex.ForEach(onTileAdded, v65);
    end;
end;

local u66 = TileIndex.WorldChanged(setWorld);
local u67 = TileIndex.Added(onTileAdded);
local u68 = TileIndex.Removed(onTileRemoved);
local u69 = TileIndex.Changed(onTileChanged);
local u70 = LocalPlayer:GetAttributeChangedSignal("ActiveTileCheckpoint"):Connect(function() -- Line: 384
    -- upvalues: u15 (ref)
    u15 = true;
end);

local function isSolidForeground(p71: number, p72: number) -- Line: 388
    -- upvalues: TileIndex (copy), TileConfig (copy)
    local v73 = TileIndex.At("Foreground", p71, p72);

    if not (v73 and (v73.alive and v73.id)) then
        return false;
    end;

    local Item = TileConfig.GetItem(v73.id);
    local v74;

    if Item == nil then
        v74 = false;
    else
        v74 = Item.collisionType == TileConfig.CollisionType.SOLID;
    end;

    return v74;
end;

local function boundsEqual(p75: table?, p76: table) -- Line: 395
    local v77;

    if p75 == nil or (p75.left ~= p76.left or (p75.right ~= p76.right or p75.bottom ~= p76.bottom)) then
        v77 = false;
    else
        v77 = p75.top == p76.top;
    end;

    return v77;
end;

RunService:BindToRenderStep("DarknessController", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 399, Name: stepDarkness
    -- upvalues: u8 (ref), u11 (ref), u14 (copy), u20 (ref), LocalPlayer (copy), DarknessConfig (copy), PlayerGui (copy), getNightVisionOverlay (copy), ScreenOverscan (copy), TileMath (copy), GraphicsSettings (copy), MinX (copy), u1 (copy), MinY (copy), u2 (copy), u12 (copy), ensureChunk (copy), populateChunkFrames (copy), u15 (ref), u16 (ref), GuiService (copy), MAX_LIGHT_RADIUS (copy), u13 (copy), Players (copy), WorldNames (copy), StaffVisibility (copy), TILE_SIZE_X (copy), TILE_SIZE_Y (copy), FireflySwordLevels (copy), u19 (copy), u17 (ref), u18 (ref), u3 (copy), u10 (copy), TileIndex (copy), TileConfig (copy)
    local v78 = u8;

    if not v78 or u11 == 0 then
        if next(u14) ~= nil then
            for _, v in pairs(u14) do
                if v.visible then
                    v.visible = false;
                    v.gui.Enabled = false;
                end;
            end;
        end;

        if u20 then
            u20.Enabled = false;
        end;

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (workspace_CurrentCamera and (workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable and workspace_CurrentCamera.ViewportSize.Y > 0)) then
        return;
    end;

    if DarknessConfig.HasNightVision(LocalPlayer.Character) then
        for _, v in pairs(u14) do
            if v.visible then
                v.visible = false;
                v.gui.Enabled = false;
            end;
        end;

        local v79;

        if PlayerGui:GetAttribute("WorldMenuOpen") == true then
            v79 = false;
        else
            v79 = PlayerGui:GetAttribute("PetBattleCamera") ~= true;
        end;

        if v79 then
            local v80 = getNightVisionOverlay();

            if not v80.Enabled then
                v80.Enabled = true;
            end;
        elseif u20 then
            u20.Enabled = false;

            return;
        end;

        return;
    end;

    if u20 then
        u20.Enabled = false;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v81 = Position.Z - v78.planeZ + 1;
    local math_rad_ret = math.rad(workspace_CurrentCamera.FieldOfView / 2);
    local v82 = v81 * math.tan(math_rad_ret);

    if v82 <= 0 then
        return;
    end;

    local v83 = v82 * workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y;
    local v84 = 2 * v82 / workspace_CurrentCamera.ViewportSize.Y;
    local v85, v86 = ScreenOverscan.Horizontal(workspace_CurrentCamera);
    local v87, v88 = TileMath.WorldToGrid(Position - Vector3.new(v83 + v85 * v84, v82, 0));
    local v89, v90 = TileMath.WorldToGrid(Position + Vector3.new(v83 + v86 * v84, v82, 0));
    local v91 = GraphicsSettings.CullMargin();
    local v92 = {
        left = math.max(v87 - v91, MinX),
        right = math.min(v89 + v91, u1),
        bottom = math.max(v88 - v91, MinY),
        top = math.min(v90 + v91, u2)
    };
    local v93 = v92.bottom // 8;
    local v94 = v92.top // 8;
    local v95 = {};
    local v96 = false;

    for i = v92.left // 8, v92.right // 8 do
        local v97 = i;

        for i2 = v93, v94 do
            local v98 = (v97 + 512) * 1024 + (i2 + 512);
            local v99;

            if u12[v98] then
                v96 = true;
                local v100 = u14[v98];

                if not v100 then
                    v100 = ensureChunk(v97, i2, v78.planeZ);
                    populateChunkFrames(v100);
                    u15 = true;
                end;

                v95[v98] = v100;

                if v100.visible then
                    v99 = i2;
                else
                    v100.visible = true;
                    v100.gui.Enabled = true;
                    u15 = true;
                    v99 = i2;
                end;
            else
                v99 = i2;
            end;
        end;
    end;

    for i, v in pairs(u14) do
        if not v95[i] and v.visible then
            v.visible = false;
            v.gui.Enabled = false;
        end;
    end;

    if not v96 then
        return;
    end;

    local os_clock_ret = os.clock();
    local v101 = GraphicsSettings.Boost() and 0.08333333333333333 or 0.05;

    if not u15 and os_clock_ret < u16 then
        return;
    end;

    local Name = v78.Name;
    local Attribute = LocalPlayer:GetAttribute("ActiveTileCheckpoint");
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v102 = v92.left - MAX_LIGHT_RADIUS;
    local v103 = v92.right + MAX_LIGHT_RADIUS;
    local v104 = v92.bottom - MAX_LIGHT_RADIUS;
    local v105 = v92.top + MAX_LIGHT_RADIUS;
    local v106 = {};
    local v107 = {};
    local v108 = false;
    local v109 = false;

    for _, v in pairs(u13) do
        if v102 <= v.x and (v.x <= v103 and (v104 <= v.y and v.y <= v105)) then
            local v110;

            if typeof(Attribute) == "string" then
                v110 = v.Name == Attribute;
            else
                v110 = false;
            end;

            local v111, v112 = DarknessConfig.BlockLight(v.id, v:GetAttribute("TileFlags"), v:GetAttribute("HasFire") == true, v110);

            if v111 then
                if v112 and not ReducedMotionEnabled then
                    v111 = v111 + math.sin(os_clock_ret * 3.1 + v.x * 0.7 + v.y * 1.1) * 0.35;
                    v109 = true;
                end;

                table.insert(v106, {
                    s = 1,
                    x = v.x,
                    y = v.y,
                    r = v111
                });
                local v113 = `{v.x},{v.y}:{math.round(v111 * 10)}`;
                table.insert(v107, v113);
            end;
        end;
    end;

    local v114 = {};

    for _, v in ipairs(Players:GetPlayers()) do
        if WorldNames.Current(v) == Name and StaffVisibility.SeenBy(v, LocalPlayer) then
            local Character = v.Character;

            if Character and Character:GetAttribute("TopianRespawning") ~= true then
                local TopianVisualRoot = Character:FindFirstChild("TopianVisualRoot");

                if not (TopianVisualRoot and TopianVisualRoot:IsA("BasePart")) then
                    TopianVisualRoot = Character.PrimaryPart;
                end;

                if TopianVisualRoot then
                    local v115 = TopianVisualRoot.Position.X / TILE_SIZE_X;
                    local v116 = TopianVisualRoot.Position.Y / TILE_SIZE_Y;

                    if v115 >= v102 and (v103 >= v115 and (v116 >= v104 and v105 >= v116)) then
                        local v117 = DarknessConfig.ClothingLight(Character);

                        if Character and (FireflySwordLevels.IsSword(Character:GetAttribute("HandId")) and Character:GetAttribute("FireflyForm")) then
                            v117 = math.max(v117 or 0, 4);
                        end;

                        local v118;

                        if v117 or v ~= LocalPlayer then
                            v118 = 1;
                        else
                            v117 = DarknessConfig.SELF_HALO_RADIUS;
                            v118 = DarknessConfig.SELF_HALO_STRENGTH;
                        end;

                        if v117 then
                            v114[v] = true;
                            local v119 = u19[v];

                            if not v119 or (v119.X - v115) ^ 2 + (v119.Y - v116) ^ 2 > 0.0064 then
                                u19[v] = Vector2.new(v115, v116);
                                v108 = true;
                            end;

                            table.insert(v106, {
                                x = v115,
                                y = v116,
                                r = v117,
                                s = v118
                            });
                            local v120 = `P{v.UserId}:{math.round(v117 * 10)}:{math.round(v118 * 100)}`;
                            table.insert(v107, v120);
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u19) do
        if not v114[i] then
            u19[i] = nil;
            v108 = true;
        end;
    end;

    table.sort(v107);
    local table_concat_ret = table.concat(v107, ";");
    local v121 = u17;
    local v122;

    if v121 == nil or (v121.left ~= v92.left or (v121.right ~= v92.right or v121.bottom ~= v92.bottom)) then
        v122 = false;
    else
        v122 = v121.top == v92.top;
    end;

    if not (u15 or (not v122 or (v108 or (v109 or table_concat_ret ~= u18)))) then
        u16 = os_clock_ret + v101;

        return;
    end;

    u15 = false;
    u17 = v92;
    u18 = table_concat_ret;
    u16 = os_clock_ret + v101;
    local v123 = #v106;
    local OPEN_AIR_BLEED = DarknessConfig.OPEN_AIR_BLEED;

    for _, v in pairs(v95) do
        local transparencies = v.transparencies;

        for i, v2 in pairs(v.frames) do
            local v124 = i // 8192 - 4096;
            local v125 = i % 8192 - 4096;

            if v124 >= v92.left and (v92.right >= v124 and (v125 >= v92.bottom and v92.top >= v125)) then
                local v126 = v2;
                local v127 = i;
                local v128 = 0;

                for _, v3 in ipairs(u3) do
                    local v129 = v124 + v3[1];
                    local v130 = v125 + v3[2];

                    if not u10[(v129 + 4096) * 8192 + (v130 + 4096)] then
                        local v131 = TileIndex.At("Foreground", v129, v130);
                        local v132;

                        if v131 and (v131.alive and v131.id) then
                            local Item = TileConfig.GetItem(v131.id);

                            if Item == nil then
                                v132 = false;
                            else
                                v132 = Item.collisionType == TileConfig.CollisionType.SOLID;
                            end;
                        else
                            v132 = false;
                        end;

                        if not v132 then
                            v128 = OPEN_AIR_BLEED;
                            break;
                        end;
                    end;
                end;

                for i2 = 1, v123 do
                    local v133 = v106[i2];
                    local r = v133.r;
                    local math_abs_ret = math.abs(v124 - v133.x);
                    local v134;

                    if r < math_abs_ret then
                        v134 = i2;
                    else
                        local math_abs_ret2 = math.abs(v125 - v133.y);

                        if r < math_abs_ret2 then
                            v134 = i2;
                        else
                            local v135 = math_abs_ret * math_abs_ret + math_abs_ret2 * math_abs_ret2;

                            if r * r <= v135 then
                                v134 = i2;
                            else
                                local math_sqrt_ret = math.sqrt(v135);
                                local v136 = r * 0.42;
                                local v137;

                                if math_sqrt_ret <= v136 then
                                    v137 = v133.s;
                                else
                                    local v138 = (math_sqrt_ret - v136) / (r - v136);
                                    v137 = v133.s * (1 - v138 * v138 * (3 - v138 * 2));
                                end;

                                if v128 < v137 then
                                    if v137 >= 1 then
                                        v128 = v137;
                                        break;
                                    end;

                                    v128 = v137;
                                    v134 = i2;
                                else
                                    v134 = i2;
                                end;
                            end;
                        end;
                    end;
                end;

                local v139 = (1 - math.clamp(1 - v128, 0, 1)) * 50;
                local v140 = math.round(v139) / 50;

                if transparencies[v127] ~= v140 then
                    transparencies[v127] = v140;

                    if v140 >= 0.98 then
                        if v126.Visible then
                            v126.Visible = false;
                        end;
                    else
                        if not v126.Visible then
                            v126.Visible = true;
                        end;

                        v126.BackgroundTransparency = v140;
                    end;
                end;
            end;
        end;
    end;
end);
script.Destroying:Connect(function() -- Line: 620
    -- upvalues: RunService (copy), u66 (copy), u67 (copy), u68 (copy), u69 (copy), u70 (copy), u9 (ref), u14 (copy), u10 (copy), u12 (copy), u13 (copy), u19 (copy), u11 (ref), u17 (ref), u18 (ref), u15 (ref), u20 (ref)
    RunService:UnbindFromRenderStep("DarknessController");
    u66();
    u67();
    u68();
    u69();
    u70:Disconnect();

    if u9 then
        u9:Destroy();
        u9 = nil;
    end;

    table.clear(u14);
    table.clear(u10);
    table.clear(u12);
    table.clear(u13);
    table.clear(u19);
    u11 = 0;
    u17 = nil;
    u18 = "";
    u15 = true;

    if u20 then
        u20.Enabled = false;
    end;

    if u20 then
        u20:Destroy();
        u20 = nil;
    end;
end);