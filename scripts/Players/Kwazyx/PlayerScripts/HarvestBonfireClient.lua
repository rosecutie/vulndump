-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared.AssetImages);
local HarvestBonfireConfig = require(Shared.HarvestBonfireConfig);
local HarvestBonfirePanel = require(Shared.HarvestBonfirePanel);
local TileConfig = require(Shared.TileConfig);
local TileIndex = require(Shared.TileIndex);
local WorldNames = require(Shared.WorldNames);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local v1 = ReplicatedStorage:WaitForChild("Events"):WaitForChild(HarvestBonfireConfig.REMOTE);
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "HarvestBonfireGui";
ScreenGui.DisplayOrder = 35;
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = false;
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
ScreenGui.Parent = PlayerGui;
local u2 = HarvestBonfirePanel.Mount(ScreenGui, v1);
v1.OnClientEvent:Connect(function(p3, p4) -- Line: 36
    -- upvalues: u2 (copy)
    if typeof(p3) ~= "string" then
        return;
    end;

    if p3 ~= "Open" then
        if p3 == "State" then
            if typeof(p4) == "table" then
                u2.Update(p4);

                return;
            end;
        elseif p3 == "BurnResult" or p3 == "BuyResult" then
            if typeof(p4) == "table" then
                u2.ShowBanner(p4.ok == true, (tostring(p4.message or "Done!")));

                return;
            end;
        elseif p3 == "Error" then
            u2.ShowBanner(false, (tostring(p4 or "Couldn\'t reach the hearth right now.")));
        end;

        return;
    end;

    local Open = u2.Open;

    if typeof(p4) ~= "table" then
        p4 = nil;
    end;

    Open(p4);
end);
local HEARTH_MONUMENT = HarvestBonfireConfig.ITEMS.HEARTH_MONUMENT;
local u5 = AssetImages.Get("harvest_monument_anim.png");
local Folder = Instance.new("Folder");
Folder.Name = "BonfireMonuments";
Folder.Parent = workspace;
local u6 = {};

local function tileKey(p7) -- Line: 73
    return string.format("%d_%d", p7.x, p7.y);
end;

local function isBonfireWorld() -- Line: 77
    -- upvalues: TileIndex (copy), WorldNames (copy), HarvestBonfireConfig (copy)
    local v8 = TileIndex.Current();
    local v9;

    if v8 == nil then
        v9 = false;
    else
        v9 = WorldNames.Base(v8.Name) == HarvestBonfireConfig.WORLD_NAME;
    end;

    return v9;
end;

local function removeVisual(p10: string) -- Line: 82
    -- upvalues: u6 (copy)
    local v11 = u6[p10];

    if v11 then
        v11.part:Destroy();
        u6[p10] = nil;
    end;
end;

local function clearAllVisuals() -- Line: 90
    -- upvalues: u6 (copy)
    for i, v in pairs(u6) do
        v.part:Destroy();
        u6[i] = nil;
    end;
end;

local function spawnVisual(p12) -- Line: 97
    -- upvalues: TileConfig (copy), HEARTH_MONUMENT (copy), u6 (copy), TileIndex (copy), WorldNames (copy), HarvestBonfireConfig (copy), Folder (copy), u5 (copy)
    if p12.layer ~= TileConfig.Layers.FOREGROUND or p12.id ~= HEARTH_MONUMENT then
        return;
    end;

    local string_format_ret = string.format("%d_%d", p12.x, p12.y);

    if u6[string_format_ret] then
        return;
    end;

    local v13 = TileIndex.Current();
    local v14;

    if v13 == nil then
        v14 = false;
    else
        v14 = WorldNames.Base(v13.Name) == HarvestBonfireConfig.WORLD_NAME;
    end;

    local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
    local v15;

    if v14 then
        v15 = TILE_SIZE_X * 3.15;
    else
        v15 = TILE_SIZE_X * 1.55;
    end;

    local Part = Instance.new("Part");
    Part.Name = "Monument_" .. string_format_ret;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(v15, v15, 0.1);
    Part.CFrame = CFrame.new(p12.Position.X, p12.Position.Y + ((v15 - TILE_SIZE_X) * 0.5 - (v14 and 0.25 or 0.12)), (p12.faceZ or 0) + 0.14);
    Part.Parent = Folder;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "FlameSurface";
    SurfaceGui.Face = Enum.NormalId.Front;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 32;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.AlwaysOnTop = false;
    SurfaceGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Anim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u5;
    ImageLabel.ImageRectSize = Vector2.new(128, 128);
    ImageLabel.ImageRectOffset = Vector2.zero;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.Parent = SurfaceGui;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3.fromRGB(255, 162, 68);
    PointLight.Range = v14 and 28 or 14;
    PointLight.Brightness = v14 and 1.65 or 1.1;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    u6[string_format_ret] = {
        part = Part,
        image = ImageLabel,
        light = PointLight,
        baseBrightness = PointLight.Brightness,
        phase = (p12.x * 13 + p12.y * 7) % 16 * 0.25
    };
end;

local function rescanWorld() -- Line: 154
    -- upvalues: u6 (copy), TileIndex (copy), HEARTH_MONUMENT (copy), spawnVisual (copy), TileConfig (copy)
    for i, v in pairs(u6) do
        v.part:Destroy();
        u6[i] = nil;
    end;

    TileIndex.ForEach(function(p16) -- Line: 156
        -- upvalues: HEARTH_MONUMENT (ref), spawnVisual (ref)
        if p16.id == HEARTH_MONUMENT then
            spawnVisual(p16);
        end;
    end, nil, TileConfig.Layers.FOREGROUND);
end;

TileIndex.Added(function(p17) -- Line: 163
    -- upvalues: HEARTH_MONUMENT (copy), spawnVisual (copy)
    if p17.id == HEARTH_MONUMENT then
        spawnVisual(p17);
    end;
end);
TileIndex.Removed(function(p18) -- Line: 167
    -- upvalues: TileConfig (copy), u6 (copy)
    if p18.layer == TileConfig.Layers.FOREGROUND then
        local string_format_ret = string.format("%d_%d", p18.x, p18.y);
        local v19 = u6[string_format_ret];

        if v19 then
            v19.part:Destroy();
            u6[string_format_ret] = nil;
        end;
    end;
end);
TileIndex.Changed(function(p20, p21) -- Line: 173
    -- upvalues: TileConfig (copy), HEARTH_MONUMENT (copy), spawnVisual (copy), u6 (copy)
    if p20.layer ~= TileConfig.Layers.FOREGROUND then
        return;
    end;

    if p21 == "ItemId" then
        local string_format_ret = string.format("%d_%d", p20.x, p20.y);

        if p20.id == HEARTH_MONUMENT then
            spawnVisual(p20);

            return;
        end;

        local v22 = u6[string_format_ret];

        if v22 then
            v22.part:Destroy();
            u6[string_format_ret] = nil;
        end;
    end;
end);
TileIndex.WorldChanged(function() -- Line: 185
    -- upvalues: u6 (copy), TileIndex (copy), HEARTH_MONUMENT (copy), spawnVisual (copy), TileConfig (copy)
    for i, v in pairs(u6) do
        v.part:Destroy();
        u6[i] = nil;
    end;

    TileIndex.ForEach(function(p23) -- Line: 156
        -- upvalues: HEARTH_MONUMENT (ref), spawnVisual (ref)
        if p23.id == HEARTH_MONUMENT then
            spawnVisual(p23);
        end;
    end, nil, TileConfig.Layers.FOREGROUND);
end);

for i, v in pairs(u6) do
    v.part:Destroy();
    u6[i] = nil;
end;

TileIndex.ForEach(function(p24) -- Line: 156
    -- upvalues: HEARTH_MONUMENT (copy), spawnVisual (copy)
    if p24.id == HEARTH_MONUMENT then
        spawnVisual(p24);
    end;
end, nil, TileConfig.Layers.FOREGROUND);
local u25 = 0;
RunService.Heartbeat:Connect(function(p26) -- Line: 193
    -- upvalues: u6 (copy), u25 (ref), GuiService (copy)
    if next(u6) == nil then
        return;
    end;

    u25 = u25 + p26;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    for _, v in pairs(u6) do
        if ReducedMotionEnabled then
            v.image.ImageRectOffset = Vector2.zero;
            v.light.Brightness = v.baseBrightness;
        else
            local v27 = math.floor((u25 + v.phase) * 12) % 8;
            v.image.ImageRectOffset = Vector2.new(v27 % 4 * 128, v27 // 4 * 128);
            v.light.Brightness = v.baseBrightness + math.sin((u25 + v.phase) * 7.5) * 0.18;
        end;
    end;
end);