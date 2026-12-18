-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local GraphicsSettings = require(script_Parent.GraphicsSettings);
local WeatherCatalog = require(script_Parent.WeatherCatalog);
local WeatherRenderer = require(script_Parent.WeatherRenderer);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(48, 63, 76);
local Color3_fromRGB_ret2 = Color3.fromRGB(64, 84, 92);
local Color3_fromRGB_ret3 = Color3.fromRGB(29, 40, 53);
local Color3_fromRGB_ret4 = Color3.fromRGB(141, 102, 68);
local Color3_fromRGB_ret5 = Color3.fromRGB(72, 116, 110);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 194, 107);
local Color3_fromRGB_ret7 = Color3.fromRGB(12, 22, 48);

local function skyCoordinate(p2: number) -- Line: 30
    return (p2 - 0.5) / 1.26 + 0.5;
end;

local function buildWeather(p3: userdata, p4: function) -- Line: 34
    -- upvalues: Color3_fromRGB_ret7 (copy), WeatherRenderer (copy), WeatherCatalog (copy), GraphicsSettings (copy)
    local u5 = p4({
        Name = "NightWeather",
        Transparency = 1
    }, p3);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "WeatherCanvas";
    SurfaceGui.Face = Enum.NormalId.Back;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.Parent = u5;
    local Frame = Instance.new("Frame");
    Frame.Name = "WeatherLayers";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.BorderSizePixel = 0;
    Frame.Parent = SurfaceGui;
    local u6 = WeatherRenderer.new(Frame);
    local v7 = WeatherCatalog.Get(2);
    local u8 = assert(v7, "Night weather is missing");
    local u9 = nil;

    local function configure() -- Line: 54
        -- upvalues: u8 (copy), GraphicsSettings (ref), u9 (ref), u6 (copy)
        local table_clone_ret = table.clone(u8);
        local v10 = {};
        table_clone_ret.layers = v10;

        for _, v in ipairs(u8.layers) do
            local table_clone_ret2 = table.clone(v);

            if table_clone_ret2.kind == "fill" then
                table_clone_ret2.heightRatio = 1;
                table_clone_ret2.yRatio = 0;
                table_clone_ret2.tint = { 107, 146, 208 };
            elseif table_clone_ret2.kind == "nightstars" then
                local v11 = 104 * GraphicsSettings.WeatherParticles();
                table_clone_ret2.count = math.floor(v11);
            elseif table_clone_ret2.image == "moon.png" then
                table_clone_ret2.sizing = "height";
                table_clone_ret2.reference = 512;
                table_clone_ret2.scale = 0.7;
                table_clone_ret2.x = 0.77;
                table_clone_ret2.y = 0.155;
                table_clone_ret2.anchorX = 0.5;
                table_clone_ret2.anchorY = 0.5;
                table_clone_ret2.parallax = 0.075;
                u9 = table_clone_ret2;
            elseif table_clone_ret2.kind == "tile" then
                local v12 = tonumber(string.match(table_clone_ret2.image, "%d")) or 1;
                table_clone_ret2.sizing = "height";
                table_clone_ret2.reference = 512;
                table_clone_ret2.scale = (v12 == 1 and 1.16 or 0.93) / 1.26;
                table_clone_ret2.offsetY = 0;
                table_clone_ret2.y = ((v12 == 3 and 0.74 or (v12 == 2 and 0.83 or 0.9)) - 0.5) / 1.26 + 0.5;
                table_clone_ret2.x = v12 == 3 and 0.07 or (v12 == 2 and 0.28 or -0.16);
                table_clone_ret2.tint = v12 == 3 and { 98, 121, 145 } or (v12 == 2 and { 73, 98, 121 } or { 49, 78, 104 });
            end;

            if table_clone_ret2.kind ~= "nightstars" or not GraphicsSettings.PlainSky() then
                table.insert(v10, table_clone_ret2);
            end;
        end;

        if not GraphicsSettings.PlainSky() then
            table.insert(v10, 4, {
                image = "cloud_monochrome.png",
                kind = "cloud",
                w = 256,
                h = 128,
                count = 5,
                scale = 0.2619047619047619,
                parallax = 0.13,
                drift = -0.004,
                alpha = 0.21,
                y = 0.23015873015873017,
                tint = { 106, 128, 176 }
            });
        end;

        u6:Set(table_clone_ret, nil, nil, nil, nil, {
            seed = 32893
        });
    end;

    local u13 = 0;
    local Vector2_zero = Vector2.zero;

    return function() -- Line: 126
        -- upvalues: configure (copy), u13 (ref)
        configure();
        u13 = 0;
    end, function(p14: userdata, p15: number, p16: boolean) -- Line: 101, Name: update
        -- upvalues: u5 (copy), u13 (ref), Vector2_zero (ref), GraphicsSettings (ref), SurfaceGui (copy), u9 (ref), u6 (copy)
        local ViewportSize = p14.ViewportSize;

        if ViewportSize.X < 2 or ViewportSize.Y < 2 then
            return;
        end;

        local math_rad_ret = math.rad(p14.FieldOfView * 0.5);
        local v17 = math.tan(math_rad_ret) * 349.8 * 1.26;
        u5.Size = Vector3.new(v17 * ViewportSize.X / ViewportSize.Y, v17, 0.2);
        u5.CFrame = p14.CFrame * CFrame.new(0, 0, -175);
        local math_min_ret = math.min(1.26, 1440 / ViewportSize.X, 880 / ViewportSize.Y);
        local Vector2_new_ret = Vector2.new(math.round(ViewportSize.X * math_min_ret), (math.round(ViewportSize.Y * math_min_ret)));

        if p15 < u13 and Vector2_new_ret == Vector2_zero then
            return;
        end;

        u13 = p15 + GraphicsSettings.WeatherInterval();

        if Vector2_new_ret ~= Vector2_zero then
            SurfaceGui.CanvasSize = Vector2_new_ret;
        end;

        Vector2_zero = Vector2_new_ret;

        if u9 then
            local math_clamp_ret = math.clamp((0.94 - ViewportSize.X / ViewportSize.Y) / 0.42, 0, 1);
            u9.x = (0.77 - math_clamp_ret * 0.06 - 0.5) / 1.26 + 0.5;
            u9.y = (math_clamp_ret * 0.14 + 0.155 - 0.5) / 1.26 + 0.5;
            u9.scale = (0.7 - math_clamp_ret * 0.18) / 1.26;
        end;

        local LookVector = p14.CFrame.LookVector;
        u6:Update(Vector2_new_ret, math.atan2(LookVector.X, -LookVector.Z) * Vector2_new_ret.X * 0.54, p16 and 0 or p15);
    end;
end;

local function light(p18: userdata, p19, p20: number, p21: number) -- Line: 132
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p19;
    PointLight.Range = p20;
    PointLight.Brightness = p21;
    PointLight.Parent = p18;

    return PointLight;
end;

function v1.Open(p22: userdata, p23: vector, u24: function) -- Line: 141
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), AssetImages (copy), Lighting (copy), buildWeather (copy), GraphicsSettings (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "Mooncourt";
    Folder.Parent = p22;
    local CFrame_new_ret = CFrame.new(p23);
    local Random_new_ret = Random.new(33041);

    local function piece(p25: string, p26, p27: vector, p28, p29: any, p30: boolean?) -- Line: 148
        -- upvalues: u24 (copy), Folder (copy)
        return u24({
            Name = p25,
            CFrame = p26,
            Size = p27,
            Color = p28,
            Material = p29 or Enum.Material.Slate,
            CastShadow = p30 == true
        }, Folder);
    end;

    local function disc(p31: string, p32: number, p33: number, p34: number, p35, p36: any) -- Line: 154
        -- upvalues: u24 (copy), CFrame_new_ret (copy), Folder (copy)
        return u24({
            Name = p31,
            Shape = Enum.PartType.Cylinder,
            Size = Vector3.new(p33, p32, p32),
            CFrame = CFrame_new_ret * CFrame.new(0, p34 - p33 * 0.5, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
            Color = p35,
            Material = p36
        }, Folder);
    end;

    disc("TerraceFoot", 77, 3.5, -3.8, Color3_fromRGB_ret3, Enum.Material.Rock);
    disc("Foundation", 68, 4.2, -0.47, Color3_fromRGB_ret3, Enum.Material.Basalt);
    disc("LowerCornice", 67, 0.22, -0.7, Color3_fromRGB_ret2, Enum.Material.Slate);
    disc("RaisedRim", 65.5, 0.44, -0.025, Color3_fromRGB_ret2, Enum.Material.Slate);
    disc("CourtFloor", 63.1, 0.12, 0.01, Color3_fromRGB_ret, Enum.Material.Slate);
    disc("MosaicBed", 12.2, 0.07, 0.085, Color3_fromRGB_ret3, Enum.Material.Slate);
    disc("CopperMedallion", 11.85, 0.045, 0.1, Color3_fromRGB_ret4, Enum.Material.Metal);
    disc("Keystone", 11.25, 0.053, 0.121, Color3.fromRGB(53, 88, 91), Enum.Material.Slate);

    for i = -5, 5 do
        local v37 = i;

        for i2 = -5, 5 do
            local v38 = (i2 + (v37 % 2 == 0 and 0 or 0.5)) * 5.2;
            local v39 = v37 * 5.2;
            local Magnitude = Vector2.new(v38, v39).Magnitude;
            local v40;

            if Magnitude >= 7.7 and Magnitude < 27.6 then
                local v41 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, Random_new_ret:NextNumber(0.04, 0.62));
                u24({
                    Name = "Flagstone",
                    Size = Vector3.new(5.095, 0.05, 5.095),
                    CastShadow = false,
                    CFrame = CFrame_new_ret * CFrame.new(v38, 0.035, v39),
                    Color = v41,
                    Material = Enum.Material.Slate
                }, Folder);
                v40 = i2;
            else
                v40 = i2;
            end;
        end;
    end;

    for i = 0, 39 do
        local v42 = CFrame_new_ret * CFrame.Angles(0, i * 3.141592653589793 * 2 / 40, 0);
        u24({
            Name = "CopperBorder",
            Size = Vector3.new(4.68, 0.055, 0.16),
            CastShadow = false,
            CFrame = v42 * CFrame.new(0, 0.065, -30.7),
            Color = Color3_fromRGB_ret4,
            Material = Enum.Material.Metal or Enum.Material.Slate
        }, Folder);
        local v43;

        if i % 5 == 0 then
            u24({
                Name = "InsetMarker",
                Size = Vector3.new(0.74, 0.06, 0.74),
                CastShadow = false,
                CFrame = v42 * CFrame.new(0, 0.078, -29.8) * CFrame.Angles(0, 0.7853981633974483, 0),
                Color = Color3_fromRGB_ret5,
                Material = Enum.Material.Metal or Enum.Material.Slate
            }, Folder);
            v43 = i;
        else
            v43 = i;
        end;
    end;

    for _, v in ipairs({ -1, 1 }) do
        local v44 = v;

        for i = 1, 2 do
            local v45 = CFrame_new_ret * CFrame.new(v44 * (i * 0.22 + 1.75), 0.14, (i - 1.5) * 2.55) * CFrame.Angles(0, v44 * (i == 1 and 0.65 or -0.73), 0);
            u24({
                Name = "FireflyWing",
                CastShadow = false,
                CFrame = v45,
                Size = Vector3.new(3.45 - i * 0.26, 0.04, 0.9),
                Color = Color3_fromRGB_ret4,
                Material = Enum.Material.Metal or Enum.Material.Slate
            }, Folder);
            u24({
                Name = "WingInset",
                CastShadow = false,
                CFrame = v45 * CFrame.new(0, 0.027, 0),
                Size = Vector3.new(2.65 - i * 0.26, 0.028, 0.51),
                Color = Color3_fromRGB_ret5,
                Material = Enum.Material.Metal or Enum.Material.Slate
            }, Folder);
            local _ = i;
        end;
    end;

    for i = -1, 1 do
        local v46 = CFrame_new_ret * CFrame.new(0, 0.148, i * 1.12) * CFrame.Angles(0, 0.7853981633974483, 0);
        local v47;

        if i == -1 then
            v47 = Color3_fromRGB_ret6;
        else
            v47 = Color3_fromRGB_ret4;
        end;

        local v48;

        if i == -1 then
            v48 = Enum.Material.Neon;
        else
            v48 = Enum.Material.Metal;
        end;

        u24({
            Name = "FireflyBody",
            Size = Vector3.new(0.92, 0.055, 0.92),
            CastShadow = false,
            CFrame = v46,
            Color = v47,
            Material = v48 or Enum.Material.Slate
        }, Folder);
        local _ = i;
    end;

    local function lantern(p49, p50: boolean) -- Line: 210
        -- upvalues: Color3_fromRGB_ret3 (ref), u24 (copy), Folder (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret6 (ref)
        local v51 = p50 and 3.7 or 2.75;
        u24({
            Name = "LanternPost",
            CastShadow = true,
            CFrame = p49 * CFrame.new(0, v51 * 0.45, 0),
            Size = Vector3.new(0.58, v51 * 0.9, 0.58),
            Color = Color3_fromRGB_ret3,
            Material = Enum.Material.Basalt or Enum.Material.Slate
        }, Folder);
        u24({
            Name = "LanternBase",
            Size = Vector3.new(1.35, 0.48, 1.35),
            CastShadow = false,
            CFrame = p49 * CFrame.new(0, 0.24, 0),
            Color = Color3_fromRGB_ret2,
            Material = Enum.Material.Slate
        }, Folder);
        u24({
            Name = "LanternSill",
            Size = Vector3.new(1.33, 0.22, 1.33),
            CastShadow = false,
            CFrame = p49 * CFrame.new(0, v51, 0),
            Color = Color3_fromRGB_ret4,
            Material = Enum.Material.Metal or Enum.Material.Slate
        }, Folder);
        local v52 = u24({
            Name = "LanternGlass",
            Size = Vector3.new(0.69, 0.96, 0.69),
            CastShadow = false,
            CFrame = p49 * CFrame.new(0, v51 + 0.57, 0),
            Color = Color3_fromRGB_ret6,
            Material = Enum.Material.Neon or Enum.Material.Slate
        }, Folder);

        for _, v in ipairs({ -0.46, 0.46 }) do
            local v53 = v;

            for _, v2 in ipairs({ -0.46, 0.46 }) do
                u24({
                    Name = "LanternFrame",
                    Size = Vector3.new(0.13, 1.18, 0.13),
                    CastShadow = false,
                    CFrame = p49 * CFrame.new(v53, v51 + 0.56, v2),
                    Color = Color3_fromRGB_ret4,
                    Material = Enum.Material.Metal or Enum.Material.Slate
                }, Folder);
            end;
        end;

        u24({
            Name = "LanternHood",
            Size = Vector3.new(1.38, 0.24, 1.38),
            CastShadow = false,
            CFrame = p49 * CFrame.new(0, v51 + 1.16, 0),
            Color = Color3_fromRGB_ret3,
            Material = Enum.Material.Metal or Enum.Material.Slate
        }, Folder);
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret6;
        PointLight.Range = p50 and 13 or 9;
        PointLight.Brightness = p50 and 1.25 or 0.8;
        PointLight.Parent = v52;
    end;

    local function arch(p54, p55: number, p56: number, p57: number, p58: number, p59: number) -- Line: 229
        -- upvalues: Color3_fromRGB_ret3 (ref), u24 (copy), Folder (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref)
        for _, v in ipairs({ -1, 1 }) do
            local v60 = p54 * CFrame.new(v * p55, 0, 0);
            u24({
                Name = "PierPlinth",
                CastShadow = false,
                CFrame = v60 * CFrame.new(0, 0.55, 0),
                Size = Vector3.new(p57 + 1.5, 1.1, p58 + 0.9),
                Color = Color3_fromRGB_ret3,
                Material = Enum.Material.Slate
            }, Folder);
            u24({
                Name = "Pier",
                CastShadow = true,
                CFrame = v60 * CFrame.new(0, p56 * 0.5, 0),
                Size = Vector3.new(p57, p56, p58),
                Color = Color3_fromRGB_ret,
                Material = Enum.Material.Slate
            }, Folder);
            u24({
                Name = "PierFace",
                CastShadow = false,
                CFrame = v60 * CFrame.new(0, p56 * 0.51, p58 * 0.51),
                Size = Vector3.new(p57 * 0.35, p56 * 0.57, 0.14),
                Color = Color3_fromRGB_ret2,
                Material = Enum.Material.Slate
            }, Folder);
            u24({
                Name = "PierCap",
                CastShadow = false,
                CFrame = v60 * CFrame.new(0, p56 - 0.22, 0),
                Size = Vector3.new(p57 + 0.7, 0.58, p58 + 0.65),
                Color = Color3_fromRGB_ret2,
                Material = Enum.Material.Slate
            }, Folder);
            u24({
                Name = "CapitalBand",
                CastShadow = false,
                CFrame = v60 * CFrame.new(0, p56 - 0.65, 0),
                Size = Vector3.new(p57 + 0.25, 0.11, p58 + 0.25),
                Color = Color3_fromRGB_ret4,
                Material = Enum.Material.Metal or Enum.Material.Slate
            }, Folder);
        end;

        local v61 = 3.141592653589793 / p59;

        for i = 1, p59 do
            local v62 = (i - 0.5) * v61;
            local v63 = p54 * CFrame.new(p55 * math.cos(v62), p56 + p55 * math.sin(v62), 0) * CFrame.Angles(0, 0, v62);
            local v64 = p55 * 2 * math.tan(v61 * 0.5);
            local v65 = i == (p59 + 1) * 0.5;
            local Vector3_new_ret = Vector3.new(p57, v64 + 0.12, p58);
            local v66;

            if v65 then
                v66 = Color3_fromRGB_ret2;
            else
                v66 = Color3_fromRGB_ret;
            end;

            u24({
                Name = "ArchStone",
                CastShadow = true,
                CFrame = v63,
                Size = Vector3_new_ret,
                Color = v66,
                Material = Enum.Material.Slate
            }, Folder);
            local v67 = v63 * CFrame.new(0.16, 0, p58 * 0.51);
            local Vector3_new_ret2 = Vector3.new(p57 * 0.53, v64 - 0.11, 0.18);
            local v68;

            if v65 then
                v68 = Color3_fromRGB_ret4;
            else
                v68 = Color3_fromRGB_ret2;
            end;

            u24({
                Name = "ArchFace",
                CastShadow = false,
                CFrame = v67,
                Size = Vector3_new_ret2,
                Color = v68,
                Material = Enum.Material.Slate
            }, Folder);
            local _ = i;
        end;
    end;

    local v69 = CFrame_new_ret * CFrame.Angles(0, -0.13962634015954636, 0) * CFrame.new(0, 0, -42);

    for i = 1, 4 do
        local v70 = v69 * CFrame.new(0, i * 0.23 - 0.24, 8.5 - i * 1.35);
        local Vector3_new_ret = Vector3.new(19 - i * 0.75, 0.45, 4.2);
        local v71;

        if i % 2 == 0 then
            v71 = Color3_fromRGB_ret;
        else
            v71 = Color3_fromRGB_ret2;
        end;

        u24({
            Name = "GateStep",
            CastShadow = false,
            CFrame = v70,
            Size = Vector3_new_ret,
            Color = v71,
            Material = Enum.Material.Slate
        }, Folder);
        local _ = i;
    end;

    arch(v69, 8, 8.1, 2.55, 3.25, 13);

    for _, v in ipairs({ -1, 1 }) do
        lantern(v69 * CFrame.new(v * 10.4, 0, 4.7), true);
        u24({
            Name = "GateButtress",
            Size = Vector3.new(2.3, 5, 4.8),
            CastShadow = true,
            CFrame = v69 * CFrame.new(v * 10, 2.5, -1.5),
            Color = Color3_fromRGB_ret3,
            Material = Enum.Material.Basalt or Enum.Material.Slate
        }, Folder);
    end;

    for _, v in ipairs({ -74, -59, -44, 13, 28, 43, 58, 73 }) do
        local v72 = CFrame_new_ret * CFrame.Angles(0, math.rad(v), 0) * CFrame.new(0, 0, -38.3);
        u24({
            Name = "GalleryWall",
            Size = Vector3.new(10.05, 3.65, 4.1),
            CastShadow = true,
            CFrame = v72 * CFrame.new(0, 0.6, 0),
            Color = Color3_fromRGB_ret3,
            Material = Enum.Material.Slate
        }, Folder);
        u24({
            Name = "GalleryRailing",
            Size = Vector3.new(10.1, 0.38, 4.35),
            CastShadow = false,
            CFrame = v72 * CFrame.new(0, 2.56, 0),
            Color = Color3_fromRGB_ret2,
            Material = Enum.Material.Slate
        }, Folder);
        u24({
            Name = "GalleryCornice",
            Size = Vector3.new(10.1, 0.13, 0.16),
            CastShadow = false,
            CFrame = v72 * CFrame.new(0, 1.98, 2.1),
            Color = Color3_fromRGB_ret4,
            Material = Enum.Material.Metal or Enum.Material.Slate
        }, Folder);
        local v73 = v;

        for _, v2 in ipairs({ -1, 1 }) do
            local v74 = v72 * CFrame.new(2.48 * v2, 1.35, 2.13);
            u24({
                Name = "GalleryFrieze",
                Size = Vector3.new(3.88, 0.79, 0.2),
                CastShadow = false,
                CFrame = v74,
                Color = Color3_fromRGB_ret,
                Material = Enum.Material.Slate
            }, Folder);
            u24({
                Name = "FriezeInlay",
                Size = Vector3.new(3.12, 0.08, 0.055),
                CastShadow = false,
                CFrame = v74 * CFrame.new(0, 0, 0.115),
                Color = Color3_fromRGB_ret5,
                Material = Enum.Material.Metal or Enum.Material.Slate
            }, Folder);
        end;

        if v73 == -59 or (v73 == 28 or v73 == 58) then
            arch(v72 * CFrame.new(0, 2.62, -0.84), 3.65, 3.35, 1.27, 1.55, 7);
        end;

        if v73 == -74 or (v73 == -44 or (v73 == 13 or (v73 == 43 or v73 == 73))) then
            lantern(v72 * CFrame.new(0, 2.65, 0.7), false);
        end;

        for i = 1, 3 do
            local v75 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret5, Random_new_ret:NextNumber(0.48, 0.83));
            local v76 = v72 * CFrame.new(i * 1.6 + -3.4, 0.24, 4.5 + Random_new_ret:NextNumber(-0.4, 0.6)) * CFrame.Angles(0, Random_new_ret:NextNumber(-1.3, 1.3), 0);
            local v77 = Random_new_ret:NextNumber(1, 1.7);
            local v78 = Random_new_ret:NextNumber(0.25, 0.68);
            u24({
                Name = "MossyStone",
                CastShadow = false,
                CFrame = v76,
                Size = Vector3.new(v77, v78, Random_new_ret:NextNumber(0.62, 1.15)),
                Color = v75,
                Material = Enum.Material.Rock or Enum.Material.Slate
            }, Folder);
            local _ = i;
        end;
    end;

    local v79 = u24({
        Name = "ValleyHaze",
        Size = Vector3.new(95, 5, 16),
        Transparency = 1,
        CFrame = CFrame_new_ret * CFrame.new(0, -1, -52)
    }, Folder);
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(91, 137, 159), Color3.fromRGB(55, 79, 126));
    ParticleEmitter.Size = NumberSequence.new(16, 32);
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.38, 0.89), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(9, 15);
    ParticleEmitter.Speed = NumberRange.new(1.2, 2.9);
    ParticleEmitter.SpreadAngle = Vector2.new(35, 6);
    ParticleEmitter.EmissionDirection = Enum.NormalId.Right;
    ParticleEmitter.LightInfluence = 0.2;
    ParticleEmitter.Parent = v79;
    local u80 = {};

    for i = 1, 13 do
        local v81 = Random_new_ret:NextNumber(-37, 37);
        local v82 = Random_new_ret:NextNumber(1, 9);
        local v83 = p23 + Vector3.new(v81, v82, Random_new_ret:NextNumber(-38, -14));
        local v84 = u24({
            Name = "Firefly",
            Size = Vector3.new(0.1, 0.1, 0.1),
            Transparency = 1,
            Position = v83
        }, Folder);
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Size = UDim2.fromScale(0.66, 0.66);
        BillboardGui.LightInfluence = 0;
        BillboardGui.Parent = v84;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("stars.png");
        ImageLabel.ImageRectSize = Vector2.new(16, 16);
        local v85;

        if i % 3 == 0 then
            v85 = Color3.fromRGB(167, 229, 200);
        else
            v85 = Color3_fromRGB_ret6;
        end;

        ImageLabel.ImageColor3 = v85;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = BillboardGui;
        u80[i] = {
            marker = v84,
            sprite = BillboardGui,
            image = ImageLabel,
            position = v83,
            phase = Random_new_ret:NextNumber(0, 15)
        };
        local _ = i;
    end;

    local v86 = u24({
        Name = "CombatLight",
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        Position = p23 + Vector3.new(0, 24, 5)
    }, Folder);
    local Color3_fromRGB_ret8 = Color3.fromRGB(220, 240, 255);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret8;
    PointLight.Range = 47;
    PointLight.Brightness = 2.4;
    PointLight.Parent = v86;
    local v87 = u24({
        Name = "Moonlight",
        Transparency = 1,
        Size = Vector3.new(1, 1, 1),
        Position = p23 + Vector3.new(14, 29, -30)
    }, Folder);
    local SpotLight = Instance.new("SpotLight");
    SpotLight.Face = Enum.NormalId.Bottom;
    SpotLight.Angle = 111;
    SpotLight.Range = 54;
    SpotLight.Brightness = 2.65;
    SpotLight.Color = Color3.fromRGB(140, 180, 255);
    SpotLight.Parent = v87;
    local ClockTime = Lighting.ClockTime;
    local Brightness = Lighting.Brightness;
    local Ambient = Lighting.Ambient;
    local OutdoorAmbient = Lighting.OutdoorAmbient;
    local GlobalShadows = Lighting.GlobalShadows;
    local EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale;
    local EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale;
    local ColorShift_Top = Lighting.ColorShift_Top;
    Lighting.ClockTime = 19.25;
    Lighting.Brightness = 1.28;
    Lighting.Ambient = Color3.fromRGB(108, 117, 138);
    Lighting.OutdoorAmbient = Color3.fromRGB(96, 109, 131);
    Lighting.GlobalShadows = false;
    Lighting.EnvironmentDiffuseScale = 0.58;
    Lighting.EnvironmentSpecularScale = 0.56;
    Lighting.ColorShift_Top = Color3.fromRGB(47, 61, 103);
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "PetBattleGrade";
    ColorCorrectionEffect.Contrast = 0.035;
    ColorCorrectionEffect.Saturation = -0.04;
    ColorCorrectionEffect.TintColor = Color3.fromRGB(243, 248, 255);
    local BloomEffect = Instance.new("BloomEffect");
    BloomEffect.Name = "PetBattleBloom";
    BloomEffect.Intensity = 0.26;
    BloomEffect.Size = 22;
    BloomEffect.Threshold = 1.3;
    local u88, u89 = buildWeather(Folder, u24);

    local function settingsChanged() -- Line: 374
        -- upvalues: GraphicsSettings (ref), SpotLight (copy), BloomEffect (copy), ParticleEmitter (copy), u80 (copy), u88 (copy)
        local v90 = not GraphicsSettings.PlainSky();
        SpotLight.Shadows = v90;
        BloomEffect.Enabled = v90;
        ParticleEmitter.Rate = v90 and 1.3 or 0;
        local v91 = #u80 * GraphicsSettings.WeatherParticles();
        local math_floor_ret = math.floor(v91);

        for i, v in ipairs(u80) do
            v.sprite.Enabled = i <= math_floor_ret;
        end;

        u88();
    end;

    settingsChanged();
    local u92 = GraphicsSettings.Changed:Connect(settingsChanged);
    local u93 = 0;

    return {
        Light = PointLight,

        Update = function(p94: userdata, p95: number, p96: boolean) -- Line: 389, Name: Update
            -- upvalues: ColorCorrectionEffect (copy), BloomEffect (copy), u89 (copy), u93 (ref), GraphicsSettings (ref), u80 (copy)
            if ColorCorrectionEffect.Parent ~= p94 then
                ColorCorrectionEffect.Parent = p94;
            end;

            if BloomEffect.Parent ~= p94 then
                BloomEffect.Parent = p94;
            end;

            u89(p94, p95, p96);

            if p95 < u93 then
                return;
            end;

            u93 = p95 + GraphicsSettings.WeatherInterval();
            local v97 = p96 and 0 or p95;

            for _, v in ipairs(u80) do
                if v.sprite.Enabled then
                    local v98 = v97 * 0.78 + v.phase;
                    local marker = v.marker;
                    local position = v.position;
                    local v99 = math.sin(v98) * 2.1;
                    local v100 = math.sin(v98 * 1.34) * 0.64;
                    local v101 = math.cos(v98 * 0.73) * 1.1;
                    marker.Position = position + Vector3.new(v99, v100, v101);
                    v.image.ImageTransparency = (math.sin(v98 * 1.9) * 0.5 + 0.5) * 0.42 + 0.18;
                end;
            end;
        end,

        Close = function() -- Line: 405, Name: Close
            -- upvalues: u92 (copy), ColorCorrectionEffect (copy), BloomEffect (copy), Lighting (ref), ClockTime (copy), Brightness (copy), Ambient (copy), OutdoorAmbient (copy), GlobalShadows (copy), EnvironmentDiffuseScale (copy), EnvironmentSpecularScale (copy), ColorShift_Top (copy), Folder (copy)
            u92:Disconnect();
            ColorCorrectionEffect:Destroy();
            BloomEffect:Destroy();
            Lighting.ClockTime = ClockTime;
            Lighting.Brightness = Brightness;
            Lighting.Ambient = Ambient;
            Lighting.OutdoorAmbient = OutdoorAmbient;
            Lighting.GlobalShadows = GlobalShadows;
            Lighting.EnvironmentDiffuseScale = EnvironmentDiffuseScale;
            Lighting.EnvironmentSpecularScale = EnvironmentSpecularScale;
            Lighting.ColorShift_Top = ColorShift_Top;
            Folder:Destroy();
        end
    };
end;

return v1;