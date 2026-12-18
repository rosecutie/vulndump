-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local ContentProvider = game:GetService("ContentProvider");
local SoundService = game:GetService("SoundService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage.Shared;
local AssetAudio = require(Shared.AssetAudio);
local WeatherCatalog = require(Shared.WeatherCatalog);
local GameAudio = require(Shared.GameAudio);
local GraphicsSettings = require(Shared.GraphicsSettings);
local WeatherRenderer = require(Shared.WeatherRenderer);
local ShaderMaterials = require(Shared.ShaderMaterials);
local TileConfig = require(Shared.TileConfig);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local World = TileConfig.World;
local u1 = World.MinY + World.Height - 1;
local u2 = {
    left = 0,
    top = 0,
    zoom = 1,
    worldWidth = World.Width * 32,
    worldHeight = World.Height * 32
};

local function weatherSeed(p3: string, p4: number) -- Line: 31
    local v5 = 5381;

    for i = 1, #p3 do
        v5 = (v5 * 33 + string.byte(p3, i)) % 2147483647;
        local _ = i;
    end;

    return (v5 + p4 * 7919) % 2147483647;
end;

local function decodeRGB(p6) -- Line: 38
    if typeof(p6) == "number" then
        return Color3.fromRGB(bit32.extract(p6, 8, 8), bit32.extract(p6, 16, 8), (bit32.extract(p6, 24, 8)));
    end;

    return nil;
end;

local u7 = nil;
local u8 = nil;

local function setAmbient(p9: string?) -- Line: 46
    -- upvalues: u8 (ref), u7 (ref), AssetAudio (copy), SoundService (copy)
    if p9 == u8 then
        return;
    end;

    u8 = p9;

    if u7 then
        u7:Destroy();
        u7 = nil;
    end;

    local v10;

    if p9 then
        v10 = AssetAudio.Get(p9);
    else
        v10 = nil;
    end;

    if not v10 then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "WeatherAmbient";
    Sound.SoundId = v10;
    Sound.Looped = true;
    Sound.Volume = 0.25;
    Sound:SetAttribute("Music", true);
    Sound.Parent = SoundService;
    Sound:Play();
    u7 = Sound;
end;

Lighting.ClockTime = 12;
Lighting.GeographicLatitude = 0;
Lighting.GlobalShadows = false;
Lighting.Brightness = 1;
Lighting.Ambient = Color3.fromRGB(130, 130, 130);
Lighting.OutdoorAmbient = Color3.fromRGB(130, 130, 130);
Lighting.ExposureCompensation = 0;
local u11 = 0;

local function configureToneBalance() -- Line: 84
    -- upvalues: GraphicsSettings (copy), Lighting (copy), ShaderMaterials (copy), u11 (ref)
    local v12 = GraphicsSettings.Shaders();
    local v13 = Lighting:FindFirstChildOfClass("Atmosphere");

    if v13 then
        v13.Density = 0;
    end;

    local v14 = Lighting:FindFirstChildOfClass("DepthOfFieldEffect");

    if v14 then
        v14.Enabled = false;
    end;

    local RetroToneMap = Lighting:FindFirstChild("RetroToneMap");

    if not (RetroToneMap and RetroToneMap:IsA("ColorGradingEffect")) then
        RetroToneMap = Instance.new("ColorGradingEffect");
        RetroToneMap.Name = "RetroToneMap";
        RetroToneMap.Parent = Lighting;
    end;

    RetroToneMap.TonemapperPreset = Enum.TonemapperPreset.Retro;
    RetroToneMap.Enabled = true;
    local RetroColorCorrection = Lighting:FindFirstChild("RetroColorCorrection");

    if not RetroColorCorrection then
        RetroColorCorrection = Instance.new("ColorCorrectionEffect");
        RetroColorCorrection.Name = "RetroColorCorrection";
        RetroColorCorrection.Parent = Lighting;
    end;

    local ShaderBloom = Lighting:FindFirstChild("ShaderBloom");

    if not v12 then
        Lighting.ClockTime = 12;
        Lighting.GeographicLatitude = 0;
        Lighting.GlobalShadows = false;
        Lighting.Brightness = 1;
        Lighting.Ambient = Color3.fromRGB(130, 130, 130);
        Lighting.OutdoorAmbient = Color3.fromRGB(130, 130, 130);
        Lighting.ExposureCompensation = 0;

        if RetroColorCorrection:IsA("ColorCorrectionEffect") then
            RetroColorCorrection.Brightness = 0;
            RetroColorCorrection.Contrast = 0;
            RetroColorCorrection.Saturation = 0;
            RetroColorCorrection.TintColor = Color3.new(1, 1, 1);
            RetroColorCorrection.Enabled = false;
        end;

        if ShaderBloom and ShaderBloom:IsA("BloomEffect") then
            ShaderBloom.Enabled = false;
        end;

        for _, child in ipairs(Lighting:GetChildren()) do
            if (child:IsA("BloomEffect") or child:IsA("SunRaysEffect")) and child.Enabled then
                child.Enabled = false;
            end;
        end;

        return;
    end;

    local v15 = ShaderMaterials.WeatherProfile(u11);
    Lighting.ClockTime = v15.clockTime;
    Lighting.GeographicLatitude = v15.latitude;
    Lighting.GlobalShadows = false;
    Lighting.Brightness = v15.brightness;
    Lighting.Ambient = v15.ambient;
    Lighting.OutdoorAmbient = v15.outdoorAmbient;
    Lighting.ExposureCompensation = 0;

    if RetroColorCorrection:IsA("ColorCorrectionEffect") then
        RetroColorCorrection.Brightness = v15.ccBrightness;
        RetroColorCorrection.Contrast = v15.ccContrast;
        RetroColorCorrection.Saturation = v15.ccSaturation;
        RetroColorCorrection.TintColor = v15.ccTint;
        RetroColorCorrection.Enabled = true;
    end;

    if not (ShaderBloom and ShaderBloom:IsA("BloomEffect")) then
        ShaderBloom = Instance.new("BloomEffect");
        ShaderBloom.Name = "ShaderBloom";
        ShaderBloom.Parent = Lighting;
    end;

    ShaderBloom.Intensity = v15.bloomIntensity;
    ShaderBloom.Size = v15.bloomSize;
    ShaderBloom.Threshold = v15.bloomThreshold;
    ShaderBloom.Enabled = true;

    for _, child in ipairs(Lighting:GetChildren()) do
        if child ~= ShaderBloom and (child:IsA("BloomEffect") or child:IsA("SunRaysEffect")) and child.Enabled then
            child.Enabled = false;
        end;
    end;
end;

configureToneBalance();
local u16 = Lighting.ChildAdded:Connect(configureToneBalance);

local function createPanel(p17: string, p18: boolean) -- Line: 186
    local Part = Instance.new("Part");
    Part.Name = p17;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "WeatherCanvas";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.Enabled = false;
    SurfaceGui.Parent = Part;
    local Frame = Instance.new("Frame");
    Frame.Name = p18 and "SkyFill" or "ForegroundFill";
    Frame.BackgroundTransparency = p18 and 0 or 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = SurfaceGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "WeatherLayers";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(0.7142857142857143, 0.7142857142857143);
    Frame2.Parent = Frame;
    Part.Parent = workspace;

    return Part, SurfaceGui, Frame, Frame2;
end;

local u19, u20, u21, u22 = createPanel("TopianWeatherBackdrop", true);
local u23, u24, _, u25 = createPanel("TopianWeatherForeground", false);
local u26 = WeatherRenderer.new(u22, u25);

local function snowCap() -- Line: 230
    -- upvalues: GraphicsSettings (copy), UserInputService (copy)
    return GraphicsSettings.Boost() and 50 or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 90 or nil);
end;

u26.particleScale = GraphicsSettings.WeatherParticles();
u26.snowCap = GraphicsSettings.Boost() and 50 or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 90 or nil);
local u27 = GraphicsSettings.WeatherInterval();
local u28 = 0;
local u29 = Vector3.new(0, 0, 0);
local Vector2_zero = Vector2.zero;
local Color3_fromRGB_ret = Color3.fromRGB(96, 215, 242);
local Color3_fromRGB_ret2 = Color3.fromRGB(87, 213, 241);
local u30 = {
    [11] = Color3_fromRGB_ret2,
    [13] = Color3_fromRGB_ret2
};
local u31 = GraphicsSettings.PlainSky();
u26.lightweight = u31;
local u32 = GraphicsSettings.Changed:Connect(function() -- Line: 258
    -- upvalues: u26 (copy), GraphicsSettings (copy), UserInputService (copy), u27 (ref), u28 (ref), u31 (ref), u20 (copy), ShaderMaterials (copy), u11 (ref), configureToneBalance (copy)
    u26.particleScale = GraphicsSettings.WeatherParticles();
    u26.snowCap = GraphicsSettings.Boost() and 50 or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 90 or nil);
    u27 = GraphicsSettings.WeatherInterval();
    u28 = 0;
    u31 = GraphicsSettings.PlainSky();
    u26.lightweight = u31;
    u20.Brightness = not GraphicsSettings.Shaders() and 1 or ShaderMaterials.WeatherProfile(u11).backdropBrightness;
    configureToneBalance();
end);

local function setAttribute(p33: userdata, p34: string, p35: any) -- Line: 270
    if p33:GetAttribute(p34) ~= p35 then
        p33:SetAttribute(p34, p35);
    end;
end;

local u36 = nil;
local u37 = nil;
local u38 = nil;
local u39 = nil;
local u40 = nil;
local u41 = nil;
local u42 = nil;
local u43 = nil;
local u44 = false;

local function hide() -- Line: 283
    -- upvalues: u20 (copy), u24 (copy), u8 (ref), u7 (ref), u36 (ref), u26 (copy), u37 (ref), u19 (copy), u23 (copy)
    u20.Enabled = false;
    u24.Enabled = false;

    if u8 ~= nil then
        u8 = nil;

        if u7 then
            u7:Destroy();
            u7 = nil;
        end;
    end;

    if u36 then
        u26:Clear();
        u36 = nil;
        u37 = nil;

        for _, v in ipairs({ u19, u23 }) do
            v:SetAttribute("WorldName", nil);
            v:SetAttribute("WorldPlaneZ", nil);
            v:SetAttribute("WeatherId", nil);
        end;
    end;
end;

local function fitPanel(p45: userdata, p46: userdata, p47: userdata, p48, p49: number, p50: number) -- Line: 299
    local Position = p47.CFrame.Position;
    local v51 = 2 * (Position.Z - p49) * p50;
    p45.Size = Vector3.new(v51 * p48.X / p48.Y * 1.4, v51 * 1.4, 0.05);
    p45.Position = Vector3.new(Position.X, Position.Y, p49);
    p46.CanvasSize = p48 * 1.4;
end;

RunService:BindToRenderStep("TopianBackdrop", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 307
    -- upvalues: WorldNames (copy), LocalPlayer (copy), hide (copy), WeatherCatalog (copy), u36 (ref), u37 (ref), u38 (ref), u39 (ref), u40 (ref), u41 (ref), u42 (ref), u31 (ref), u43 (ref), u11 (ref), GraphicsSettings (copy), u20 (copy), ShaderMaterials (copy), configureToneBalance (copy), u21 (copy), u30 (copy), Color3_fromRGB_ret (copy), u22 (copy), u26 (copy), u28 (ref), u25 (copy), u44 (ref), ContentProvider (copy), setAmbient (copy), GameAudio (copy), u19 (copy), u23 (copy), u24 (copy), TILE_SIZE_X (copy), u2 (copy), World (copy), u1 (copy), u27 (ref), Vector2_zero (ref), u29 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v52 = WorldNames.Folder(LocalPlayer);
    local v53;

    if v52 then
        v53 = v52:GetAttribute("WorldPlaneZ");
    else
        v53 = v52;
    end;

    if not (workspace_CurrentCamera and (v52 and typeof(v53) == "number")) then
        hide();

        return;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local Position = workspace_CurrentCamera.CFrame.Position;
    local v54 = math.rad(workspace_CurrentCamera.FieldOfView) * 0.5;
    local math_tan_ret = math.tan(v54);
    local v55 = 2 * (Position.Z - v53) * math_tan_ret;

    if ViewportSize.X <= 0 or (ViewportSize.Y <= 0 or (v55 <= 0 or Position.Z <= v53 + 1)) then
        hide();

        return;
    end;

    local Attribute = v52:GetAttribute("WeatherId");
    local v56 = (typeof(Attribute) ~= "number" or not WeatherCatalog.IsSupported(Attribute)) and 0 or Attribute;
    local Attribute2 = v52:GetAttribute("WeatherItemId");
    local Attribute3 = v52:GetAttribute("WeatherGravity");

    if typeof(Attribute2) ~= "number" then
        Attribute2 = nil;
    end;

    if typeof(Attribute3) ~= "number" then
        Attribute3 = nil;
    end;

    local v57 = v52:GetAttribute("WeatherSpin") == true;
    local v58 = v52:GetAttribute("WeatherInvert") == true;
    local Attribute4 = v52:GetAttribute("WeatherRGB");

    if typeof(Attribute4) ~= "number" then
        Attribute4 = nil;
    end;

    if v52 ~= u36 or (v56 ~= u37 or (Attribute2 ~= u38 or (Attribute3 ~= u39 or (v57 ~= u40 or (v58 ~= u41 or (Attribute4 ~= u42 or u31 ~= u43)))))) then
        local v59 = WeatherCatalog.Get(v56) or WeatherCatalog.Get(0);
        local v60;

        if u36 == v52 and (u37 ~= nil and u31 == u43) then
            local v61;

            if u37 == 0 and v56 == 4 then
                v61 = true;
            elseif u37 == 4 then
                v61 = v56 == 0;
            else
                v61 = false;
            end;

            v60 = not v61;
        else
            v60 = false;
        end;

        u36 = v52;
        u37 = v56;
        u38 = Attribute2;
        u39 = Attribute3;
        u40 = v57;
        u41 = v58;
        u42 = Attribute4;
        u43 = u31;
        u11 = v56;

        if GraphicsSettings.Shaders() then
            u20.Brightness = ShaderMaterials.WeatherProfile(v56).backdropBrightness;
            configureToneBalance();
        else
            u20.Brightness = 1;
        end;

        local v62;

        if v59.customColor and typeof(Attribute4) == "number" then
            v62 = Color3.fromRGB(bit32.extract(Attribute4, 8, 8), bit32.extract(Attribute4, 16, 8), (bit32.extract(Attribute4, 24, 8)));
        else
            v62 = nil;
        end;

        local color = v59.color;

        if v62 then
            color = Color3.fromRGB(math.floor(v62.R * 128), math.floor(v62.G * 128), (math.floor(v62.B * 128)));
        elseif typeof(color) ~= "Color3" then
            if u30[v56] then
                color = u30[v56];
            elseif typeof(color) == "table" then
                color = Color3.fromRGB(color[1], color[2], color[3]);
            else
                color = Color3_fromRGB_ret;
            end;
        end;

        u21.BackgroundColor3 = color;
        u22.BackgroundTransparency = v59.party and 0 or 1;
        local Name = v52.Name;
        local v63 = 5381;
        local v64 = {};

        for i = 1, #Name do
            v63 = (v63 * 33 + string.byte(Name, i)) % 2147483647;
            local _ = i;
        end;

        v64.seed = (v63 + v56 * 7919) % 2147483647;
        v64.transition = v60;
        v64.color = v62;
        u26:Set(v59, Attribute2, Attribute3, v57, v58, v64);
        u28 = 0;
        local u65 = {};

        for _, v in ipairs({ u22, u25 }) do
            for _, descendant in ipairs(v:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    table.insert(u65, descendant);
                end;
            end;
        end;

        task.spawn(function() -- Line: 371
            -- upvalues: u44 (ref), ContentProvider (ref), u65 (copy)
            if not u44 then
                pcall(function() -- Line: 372
                    -- upvalues: ContentProvider (ref), u65 (ref)
                    ContentProvider:PreloadAsync(u65);
                end);
            end;
        end);
        setAmbient(v59.ambient);

        if v60 then
            GameAudio.Play("Terraform");
        end;
    end;

    for _, v in ipairs({ u19, u23 }) do
        local Name = v52.Name;

        if v:GetAttribute("WorldName") ~= Name then
            v:SetAttribute("WorldName", Name);
        end;

        if v:GetAttribute("WorldPlaneZ") ~= v53 then
            v:SetAttribute("WorldPlaneZ", v53);
        end;

        if v:GetAttribute("WeatherId") ~= v56 then
            v:SetAttribute("WeatherId", v56);
        end;
    end;

    local v66 = u19;
    local v67 = v53 - 22;
    local Position2 = workspace_CurrentCamera.CFrame.Position;
    local v68 = 2 * (Position2.Z - v67) * math_tan_ret;
    v66.Size = Vector3.new(v68 * ViewportSize.X / ViewportSize.Y * 1.4, v68 * 1.4, 0.05);
    v66.Position = Vector3.new(Position2.X, Position2.Y, v67);
    u20.CanvasSize = ViewportSize * 1.4;
    local v69 = u23;
    local v70 = v53 + 1;
    local Position3 = workspace_CurrentCamera.CFrame.Position;
    local v71 = 2 * (Position3.Z - v70) * math_tan_ret;
    v69.Size = Vector3.new(v71 * ViewportSize.X / ViewportSize.Y * 1.4, v71 * 1.4, 0.05);
    v69.Position = Vector3.new(Position3.X, Position3.Y, v70);
    u24.CanvasSize = ViewportSize * 1.4;
    local v72 = ViewportSize.Y / v55;
    local v73 = v72 * TILE_SIZE_X / 32;
    u2.zoom = v73;
    u2.left = (Position.X + TILE_SIZE_X / 2 - World.MinX * TILE_SIZE_X) * 32 / TILE_SIZE_X - ViewportSize.X / 2 / v73;
    u2.top = ((u1 + 0.5) * TILE_SIZE_X - Position.Y) * 32 / TILE_SIZE_X - ViewportSize.Y / 2 / v73;
    local os_clock_ret = os.clock();

    if u27 <= 0 or (u28 <= os_clock_ret or (ViewportSize ~= Vector2_zero or (Position - u29).Magnitude > 0.01)) then
        u28 = os_clock_ret + u27;
        u29 = Position;
        Vector2_zero = ViewportSize;
        u26:Update(ViewportSize, Position.X * v72, workspace.DistributedGameTime, u2);
    end;

    if not u20.Enabled then
        u20.Enabled = true;
    end;

    if not u24.Enabled then
        u24.Enabled = true;
    end;
end);
script.Destroying:Connect(function() -- Line: 400
    -- upvalues: u44 (ref), RunService (copy), u16 (copy), u32 (copy), u8 (ref), u7 (ref), u26 (copy), u19 (copy), u23 (copy)
    u44 = true;
    RunService:UnbindFromRenderStep("TopianBackdrop");
    u16:Disconnect();
    u32:Disconnect();

    if u8 ~= nil then
        u8 = nil;

        if u7 then
            u7:Destroy();
            u7 = nil;
        end;
    end;

    u26:Clear();
    u19:Destroy();
    u23:Destroy();
end);