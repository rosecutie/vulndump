-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local GameAudio = require(script.Parent.GameAudio);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(62, 19, 109);
local Color3_fromRGB_ret2 = Color3.fromRGB(156, 59, 250);
local Color3_fromRGB_ret3 = Color3.fromRGB(221, 160, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 241, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(66, 242, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 37, 113);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 213, 122);
local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
local u2 = AssetImages.Get("pollux_dragon.png");
local u3 = AssetImages.Get("battle_vfx_anim.png");
local u4 = AssetImages.Get("battle_particle_spark.png");
local u5 = AssetImages.Get("enemy_vfx.png");

local function ease(p6: number, p7: number, p8: number) -- Line: 28
    local math_clamp_ret = math.clamp((p8 - p6) / (p7 - p6), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function part(p9: userdata, p10: string, p11) -- Line: 33
    local Part = Instance.new("Part");
    Part.Name = p10;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Material = Enum.Material.Neon;
    Part.Color = p11;
    Part.Transparency = 1;
    Part.Parent = p9;

    return Part;
end;

local function pin(p12: userdata, p13: vector) -- Line: 45
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p13 - p12.Position;
    Attachment.Parent = p12;

    return Attachment;
end;

local function image(p14: userdata, p15: string, p16, p17) -- Line: 52
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = p15;
    ImageLabel.ImageRectOffset = p16;
    ImageLabel.ImageRectSize = p17;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = p14;

    return ImageLabel;
end;

local function sprite(p18: userdata, p19: boolean) -- Line: 63
    -- upvalues: u2 (copy), u3 (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = p19 and "DragonFire" or "Impact";
    BillboardGui.LightInfluence = 0;
    BillboardGui.Enabled = false;
    BillboardGui.Adornee = p18;
    BillboardGui.StudsOffset = Vector3.new(0, 0, p19 and 0.42 or 0.85);
    BillboardGui.Brightness = p19 and 1.25 or 1.7;
    BillboardGui.Parent = p18;
    local v20;

    if p19 then
        local Vector2_new_ret = Vector2.new(0, 96);
        local Vector2_new_ret2 = Vector2.new(64, 48);
        v20 = Instance.new("ImageLabel");
        v20.BackgroundTransparency = 1;
        v20.Size = UDim2.fromScale(1, 1);
        v20.Image = u2;
        v20.ImageRectOffset = Vector2_new_ret;
        v20.ImageRectSize = Vector2_new_ret2;
        v20.ResampleMode = Enum.ResamplerMode.Pixelated;
        v20.Parent = BillboardGui;
    else
        local Vector2_new_ret = Vector2.new(256, 448);
        local Vector2_new_ret2 = Vector2.new(64, 64);
        v20 = Instance.new("ImageLabel");
        v20.BackgroundTransparency = 1;
        v20.Size = UDim2.fromScale(1, 1);
        v20.Image = u3;
        v20.ImageRectOffset = Vector2_new_ret;
        v20.ImageRectSize = Vector2_new_ret2;
        v20.ResampleMode = Enum.ResamplerMode.Pixelated;
        v20.Parent = BillboardGui;
    end;

    return {
        at = p18,
        gui = BillboardGui,
        img = v20
    };
end;

local function sparks(p21: userdata, p22: boolean) -- Line: 78
    -- upvalues: u4 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Texture = u4;
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
    ParticleEmitter.FlipbookStartRandom = true;
    ParticleEmitter.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret4), ColorSequenceKeypoint.new(0.3, Color3_fromRGB_ret7), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });
    ParticleEmitter.LightEmission = 0.72;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Lifetime = NumberRange.new(0.22, p22 and 0.94 or 0.48);
    ParticleEmitter.SpreadAngle = Vector2.new(140, 140);
    ParticleEmitter.Speed = NumberRange.new(6, p22 and 19 or 12);
    ParticleEmitter.Acceleration = Vector3.new(0, -10, 0);
    ParticleEmitter.Drag = 3;
    ParticleEmitter.Size = NumberSequence.new(p22 and 0.82 or 0.58, 0);
    ParticleEmitter.Transparency = NumberSequence.new(0, 0.9);
    ParticleEmitter.Parent = p21;

    return ParticleEmitter;
end;

local function ribbon(p23: userdata, p24: string, p25, p26, p27: number) -- Line: 101
    -- upvalues: Color3_fromRGB_ret (copy)
    local Position = p23.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Position - p23.Position;
    Attachment.Parent = p23;
    local Position2 = p23.Position;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Position2 - p23.Position;
    Attachment2.Parent = p23;
    local Beam = Instance.new("Beam");
    Beam.Name = p24;
    Beam.Enabled = false;
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.FaceCamera = true;
    Beam.Segments = 6;
    Beam.Color = ColorSequence.new(p25, p26);
    Beam.Transparency = NumberSequence.new(p27);
    Beam.LightInfluence = 0;
    Beam.LightEmission = p25 == Color3_fromRGB_ret and 0 or 0.48;
    Beam.Parent = p23;

    return {
        a = Attachment,
        b = Attachment2,
        line = Beam
    };
end;

local function tangent(p28: vector, p29: vector) -- Line: 116
    -- upvalues: CFrame_Angles_ret (copy)
    local v30 = math.abs(p29.Y) > 0.99 * p29.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    if p29.Magnitude < 0.002 then
        return CFrame.new(p28);
    end;

    return CFrame.lookAt(p28, p28 + p29, v30) * CFrame_Angles_ret;
end;

local function bend(p31: table, p32: vector, p33: vector, p34: vector, p35: vector, p36: number, p37: number) -- Line: 122
    -- upvalues: CFrame_Angles_ret (copy)
    local a = p31.a;
    local b = p31.b;
    local v38 = math.abs(p34.Y) > 0.99 * p34.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local v39;

    if p34.Magnitude < 0.002 then
        v39 = CFrame.new(p32);
    else
        v39 = CFrame.lookAt(p32, p32 + p34, v38) * CFrame_Angles_ret;
    end;

    local v40 = math.abs(p35.Y) > 0.99 * p35.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    local v41;

    if p35.Magnitude < 0.002 then
        v41 = CFrame.new(p33);
    else
        v41 = CFrame.lookAt(p33, p33 + p35, v40) * CFrame_Angles_ret;
    end;

    a.WorldCFrame = v39;
    b.WorldCFrame = v41;
    local line = p31.line;
    local Magnitude = p35.Magnitude;
    p31.line.CurveSize0 = p34.Magnitude;
    line.CurveSize1 = Magnitude;
    local line2 = p31.line;
    p31.line.Width0 = p36;
    line2.Width1 = p37;
    p31.line.Enabled = true;
end;

local function ground(p42: userdata, p43: vector, p44: number) -- Line: 129
    -- upvalues: Color3_fromRGB_ret (copy), u5 (copy), Color3_fromRGB_ret3 (copy)
    local Part = Instance.new("Part");
    Part.Name = "Eclipse";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Transparency = 1;
    Part.Parent = p42;
    Part.Size = Vector3.new(p44, 0.06, p44);
    Part.Position = Vector3.new(p43.X, 6000.34, p43.Z);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Top;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 1.75;
    SurfaceGui.CanvasSize = Vector2.new(256, 256);
    SurfaceGui.Parent = Part;
    local Vector2_new_ret = Vector2.new(0, 128);
    local v45 = Vector2.one * 64;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = u5;
    ImageLabel.ImageRectOffset = Vector2_new_ret;
    ImageLabel.ImageRectSize = v45;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = SurfaceGui;
    local Vector2_new_ret2 = Vector2.new(128, 64);
    local v46 = Vector2.one * 64;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.Image = u5;
    ImageLabel2.ImageRectOffset = Vector2_new_ret2;
    ImageLabel2.ImageRectSize = v46;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.Parent = SurfaceGui;
    local v47 = Vector2.one * 0.5;
    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.AnchorPoint = v47;
    ImageLabel2.Position = UDim2_fromScale_ret;
    ImageLabel2.Size = UDim2.fromScale(0.69, 0.69);
    ImageLabel.ImageColor3 = Color3_fromRGB_ret3;
    ImageLabel.ImageTransparency = 1;
    ImageLabel2.ImageTransparency = 1;

    return {
        seal = ImageLabel,
        dial = ImageLabel2,
        plate = Part,
        diameter = p44
    };
end;

local function path(p48: userdata, p49: number) -- Line: 153
    local v50 = {};
    local v51 = {};
    local v52 = {};

    for i = 1, p49 + 1 do
        local Position = p48.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Position - p48.Position;
        Attachment.Parent = p48;
        v50[i] = Attachment;
        v51[i] = p48.Position;
        v52[i] = 0;
        local _ = i;
    end;

    return {
        shown = false,
        pins = v50,
        points = v51,
        radii = v52,
        layers = {}
    };
end;

local function layer(p53: table, p54: string, p55, p56: number, p57: number, p58: number) -- Line: 165
    local v59 = {};

    for i = 1, #p53.pins - 1 do
        local Beam = Instance.new("Beam");
        Beam.Name = p54;
        Beam.Enabled = false;
        local v60 = p53.pins[i + 1];
        Beam.Attachment0 = p53.pins[i];
        Beam.Attachment1 = v60;
        Beam.FaceCamera = true;
        Beam.Segments = 5;
        local ColorSequence_new_ret = ColorSequence.new(p55);
        local NumberSequence_new_ret = NumberSequence.new(p56);
        Beam.Color = ColorSequence_new_ret;
        Beam.Transparency = NumberSequence_new_ret;
        Beam.LightInfluence = 0;
        Beam.LightEmission = (p54 == "Heart" or p54 == "Mantle") and 0 or 0.25;
        Beam.Brightness = p54 == "Heart" and 1.12 or 1.32;
        Beam.ZOffset = p58;
        Beam.Parent = p53.pins[i];
        v59[i] = Beam;
        local _ = i;
    end;

    table.insert(p53.layers, {
        lines = v59,
        scale = p57
    });

    return v59;
end;

local function paint(p61: table, p62: boolean) -- Line: 182
    -- upvalues: CFrame_Angles_ret (copy)
    if p61.shown ~= p62 then
        p61.shown = p62;

        for _, v in p61.layers do
            for _, v2 in v.lines do
                v2.Enabled = p62;
            end;
        end;
    end;

    if not p62 then
        return;
    end;

    local points = p61.points;
    local radii = p61.radii;
    local v63 = #points;
    local v64 = 0;

    for i, v in p61.pins do
        local v65;

        if i == 1 then
            v65 = (points[2] - points[1]) / 3;
        elseif i == v63 then
            v65 = (points[v63] - points[v63 - 1]) / 3;
        else
            v65 = (points[i + 1] - points[i - 1]) / 6;
        end;

        local v66 = points[i];
        local v67 = math.abs(v65.Y) > 0.99 * v65.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
        local v68;

        if v65.Magnitude < 0.002 then
            v68 = CFrame.new(v66);
        else
            v68 = CFrame.lookAt(v66, v66 + v65, v67) * CFrame_Angles_ret;
        end;

        v.WorldCFrame = v68;
        local Magnitude = v65.Magnitude;

        if i > 1 then
            local v69 = i;

            for _, v2 in p61.layers do
                local v70 = v2.lines[v69 - 1];
                v70.CurveSize0 = v64;
                v70.CurveSize1 = Magnitude;
                local v71 = radii[v69] * v2.scale;
                v70.Width0 = radii[v69 - 1] * v2.scale;
                v70.Width1 = v71;
            end;
        end;

        v64 = Magnitude;
    end;
end;

local function strike(p72: userdata, p73: vector, p74: boolean, p75: boolean) -- Line: 209
    -- upvalues: sprite (copy), u5 (copy), sparks (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p73 - p72.Position;
    Attachment.Parent = p72;
    local v76 = sprite(Attachment, false);
    local v77;

    if p75 then
        v77 = nil;
    else
        local gui = v76.gui;
        local Vector2_new_ret = Vector2.new(64, 64);
        local v78 = Vector2.one * 64;
        v77 = Instance.new("ImageLabel");
        v77.BackgroundTransparency = 1;
        v77.Size = UDim2.fromScale(1, 1);
        v77.Image = u5;
        v77.ImageRectOffset = Vector2_new_ret;
        v77.ImageRectSize = v78;
        v77.ResampleMode = Enum.ResamplerMode.Pixelated;
        v77.Parent = gui;
    end;

    local v79;

    if p75 then
        v79 = nil;
    else
        v79 = sparks(Attachment, p74);
    end;

    if v77 then
        local v80 = Vector2.one * 0.5;
        local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
        v77.AnchorPoint = v80;
        v77.Position = UDim2_fromScale_ret;
        v77.ImageTransparency = 1;
    end;

    return {
        burst = v76,
        dust = v79,
        rim = v77
    };
end;

function v1.new(p81: userdata, p82: string, p83: table, u84: boolean) -- Line: 221
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), strike (copy), ground (copy), Color3_fromRGB_ret2 (copy), u5 (copy), path (copy), layer (copy), sprite (copy), Color3_fromRGB_ret7 (copy), ribbon (copy), Color3_fromRGB_ret4 (copy), GameAudio (copy), CFrame_Angles_ret (copy), paint (copy)
    local u85 = p82 == "basic";
    local u86 = p82 == "ultimate";
    local u87 = p82 == "surge";
    local u88 = p82 == "torrent";
    local u89 = u86 and 0.23 or 0.1;
    local u90 = u86 and 0.48 or 0.4;
    local u91 = u86 and 0.8 or 0.78;
    local u92 = u85 and 0.55 or (u86 and 0.7 or 0.6);
    local u93 = u86 and 1.25 or (u88 and 1.11 or (u87 and 0.97 or 0.85));
    local u94 = u86 and 5 or (u88 and 4 or (u87 and 3 or 2));
    local v95;

    if u87 then
        v95 = Color3_fromRGB_ret5;
    elseif u88 then
        v95 = Color3_fromRGB_ret6;
    else
        v95 = Color3_fromRGB_ret3;
    end;

    local Part = Instance.new("Part");
    Part.Name = "PolluxBreath";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Transparency = 1;
    Part.Parent = p81;
    local math_min_ret = math.min(#p83, 5);
    local v96 = Vector3.new(0, 0, 0);

    for i = 1, math_min_ret do
        v96 = v96 + p83[i];
        local _ = i;
    end;

    local u97 = math_min_ret <= 0 and Vector3.new(0, 6000.34, -6000) or v96 / math_min_ret;
    Part.Position = u97;
    local u98 = {};

    for i = 1, math_min_ret do
        u98[i] = strike(Part, p83[i], u86 or u88, u84);
        local _ = i;
    end;

    local u99;

    if u85 or math_min_ret <= 0 then
        u99 = nil;
    else
        u99 = ground(Part, u97, math.min(18, math_min_ret * 3 + 6) * u93);
    end;

    local Part2 = Instance.new("Part");
    Part2.Name = "Pearl";
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanTouch = false;
    Part2.CanQuery = false;
    Part2.CastShadow = false;
    Part2.Size = Vector3.new(0.1, 0.1, 0.1);
    Part2.Material = Enum.Material.Neon;
    Part2.Color = Color3_fromRGB_ret5;
    Part2.Transparency = 1;
    Part2.Parent = Part;
    Part2.Shape = Enum.PartType.Ball;
    local v100;

    if u88 then
        v100 = Color3_fromRGB_ret6;
    else
        v100 = Color3_fromRGB_ret2;
    end;

    local Part3 = Instance.new("Part");
    Part3.Name = "Corona";
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanTouch = false;
    Part3.CanQuery = false;
    Part3.CastShadow = false;
    Part3.Size = Vector3.new(0.1, 0.1, 0.1);
    Part3.Material = Enum.Material.Neon;
    Part3.Color = v100;
    Part3.Transparency = 1;
    Part3.Parent = Part;
    Part3.Shape = Enum.PartType.Ball;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = v95;
    PointLight.Range = 10;
    PointLight.Brightness = 0;
    PointLight.Parent = Part2;
    local u101, u102, u103;

    if (u86 or u88) and not u84 then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = u97 - Part.Position;
        Attachment.Parent = Part;
        u101 = Instance.new("BillboardGui");
        u101.Name = "LastStar";
        u101.Adornee = Attachment;
        u101.Enabled = false;
        u101.LightInfluence = 0;
        u101.Brightness = 1.78;
        u101.Parent = Attachment;
        local Vector2_new_ret = Vector2.new(192, 256);
        local v104 = Vector2.one * 64;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = u5;
        ImageLabel.ImageRectOffset = Vector2_new_ret;
        ImageLabel.ImageRectSize = v104;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = u101;
        u102 = ImageLabel;
        local Vector2_new_ret2 = Vector2.new(64, 64);
        local v105 = Vector2.one * 64;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Size = UDim2.fromScale(1, 1);
        ImageLabel2.Image = u5;
        ImageLabel2.ImageRectOffset = Vector2_new_ret2;
        ImageLabel2.ImageRectSize = v105;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.Parent = u101;
        u103 = ImageLabel2;
        local v106;

        if u86 then
            v106 = Color3_fromRGB_ret3;
        else
            v106 = Color3_fromRGB_ret5;
        end;

        u102.ImageColor3 = Color3_fromRGB_ret6;
        u103.ImageColor3 = v106;
    else
        u102 = nil;
        u103 = nil;
        u101 = nil;
    end;

    local u107 = {};
    local u108 = {};
    local u109 = {};
    local u110 = {};
    local u111 = u84 and 1 or 6;
    local u112;

    if u85 then
        u112 = nil;
    else
        local v113 = path(Part, u111);
        u112 = v113;
        local v114;

        if u88 then
            v114 = Color3_fromRGB_ret6;
        else
            v114 = Color3_fromRGB_ret;
        end;

        layer(v113, "Mantle", v114, 0.24, 1.68, 0);
        local v115;

        if u87 then
            v115 = Color3.fromRGB(95, 107, 254);
        else
            v115 = Color3_fromRGB_ret2;
        end;

        layer(v113, "Plasma", v115, 0.13, 1.13, 0.09);
        layer(v113, "Heart", Color3_fromRGB_ret5, 0.02, 0.43, 0.2);

        for i = 1, u84 and 1 or ((u86 or u88) and 4 or 3) do
            local Attachment = Instance.new("Attachment");
            Attachment.Position = u97 - Part.Position;
            Attachment.Parent = Part;
            u110[i] = sprite(Attachment, true);
            local _ = i;
        end;

        if not u84 then
            for i = 1, 2 do
                local v116 = path(Part, u111);
                local v117;

                if i == 1 then
                    v117 = v95;
                else
                    v117 = Color3_fromRGB_ret2;
                end;

                layer(v116, "Filament", v117, 0.08, 1, 0.05);
                u107[i] = v116;
                local _ = i;
            end;
        end;
    end;

    if not u84 then
        for i = 1, u85 and 8 or (u86 and 18 or (u88 and 16 or 12)) do
            local v118;

            if i % 5 == 0 then
                v118 = Color3_fromRGB_ret7;
            elseif i % 3 == 0 then
                v118 = Color3_fromRGB_ret6;
            elseif i % 2 == 0 then
                v118 = Color3_fromRGB_ret5;
            else
                v118 = Color3_fromRGB_ret2;
            end;

            local Part4 = Instance.new("Part");
            Part4.Name = "Spark";
            Part4.Anchored = true;
            Part4.CanCollide = false;
            Part4.CanTouch = false;
            Part4.CanQuery = false;
            Part4.CastShadow = false;
            Part4.Size = Vector3.new(0.1, 0.1, 0.1);
            Part4.Material = Enum.Material.Neon;
            Part4.Color = v118;
            Part4.Transparency = 1;
            Part4.Parent = Part;
            u109[i] = Part4;
            local _ = i;
        end;

        for i = 1, u85 and 3 or 4 do
            local v119;

            if i % 2 == 0 then
                v119 = Color3_fromRGB_ret5;
            else
                v119 = Color3_fromRGB_ret4;
            end;

            local v120;

            if i % 2 == 0 then
                v120 = Color3_fromRGB_ret2;
            else
                v120 = Color3_fromRGB_ret6;
            end;

            local v121 = ribbon(Part, u85 and "Claw" or "Crescent", v119, v120, 0.06);
            v121.line.ZOffset = u85 and 1 or 0.28;
            u108[i] = v121;
            local _ = i;
        end;
    end;

    local u122 = -1;
    local u123 = false;

    local function sound(p124: number, p125: number, p126: string, p127: number, p128: number) -- Line: 301
        -- upvalues: u122 (ref), GameAudio (ref), u84 (copy)
        if u122 < p125 and (p125 <= p124 and p124 < p125 + 0.12) then
            GameAudio.Play(p126, nil, p127 * (u84 and 0.64 or 1), p128);
        end;
    end;

    local function timeline(p129: number) -- Line: 307
        -- upvalues: u85 (copy), u122 (ref), GameAudio (ref), u84 (copy), u92 (copy), u86 (copy), u89 (copy), u87 (copy), u90 (copy), u88 (copy)
        if u85 then
            if u122 < 0.29 and (p129 >= 0.29 and p129 < 0.41) then
                GameAudio.Play("BattleAirRelease", nil, (u84 and 0.64 or 1) * 0.42, 1.23);
            end;

            if u122 < 0.44 and (p129 >= 0.44 and p129 < 0.56) then
                GameAudio.Play("BattleSlash", nil, (u84 and 0.64 or 1) * 0.78, 1.17);
            end;

            local v130 = u92;

            if u122 < v130 and (v130 <= p129 and p129 < v130 + 0.12) then
                GameAudio.Play("BattleFireImpact", nil, (u84 and 0.64 or 1) * 0.58, 0.83);
            end;

            return;
        end;

        if u86 and (u122 < 0.06 and (p129 >= 0.06 and p129 < 0.18)) then
            GameAudio.Play("BattleGong", nil, (u84 and 0.64 or 1) * 0.56, 0.72);
        end;

        local v131 = u89;
        local v132 = u86 and 0.64 or (u87 and 1.3 or 0.94);

        if u122 < v131 and (v131 <= p129 and p129 < v131 + 0.12) then
            GameAudio.Play("BattleAirRelease", nil, (u84 and 0.64 or 1) * 0.74, v132);
        end;

        local v133 = u90 - 0.095;
        local v134 = u88 and 0.9 or 1.32;

        if u122 < v133 and (v133 <= p129 and p129 < v133 + 0.12) then
            GameAudio.Play("BattleShield", nil, (u84 and 0.64 or 1) * 0.49, v134);
        end;

        local v135 = u90;
        local v136 = u86 and 0.66 or (u87 and 1.16 or (u88 and 0.76 or 0.9));

        if u122 < v135 and (v135 <= p129 and p129 < v135 + 0.12) then
            GameAudio.Play("BattleFireRelease", nil, (u84 and 0.64 or 1) * 1.05, v136);
        end;

        if u87 then
            if u122 < 0.52 and (p129 >= 0.52 and p129 < 0.64) then
                GameAudio.Play("BattleSlash", nil, (u84 and 0.64 or 1) * 0.47, 1.34);
            end;
        elseif u88 then
            if u122 < 0.33 and (p129 >= 0.33 and p129 < 0.45) then
                GameAudio.Play("BattleGong", nil, (u84 and 0.64 or 1) * 0.36, 1.23);
            end;

            if u122 < 0.52 and (p129 >= 0.52 and p129 < 0.64) then
                GameAudio.Play("BattleAirImpact", nil, (u84 and 0.64 or 1) * 0.48, 0.92);
            end;

            local v137 = u92;

            if u122 < v137 and (v137 <= p129 and p129 < v137 + 0.12) then
                GameAudio.Play("BattleEarthImpact", nil, (u84 and 0.64 or 1) * 0.54, 0.89);
            end;
        elseif u86 then
            if u122 < 0.59 and (p129 >= 0.59 and p129 < 0.71) then
                GameAudio.Play("BattleAirImpact", nil, (u84 and 0.64 or 1) * 0.57, 0.71);
            end;

            local v138 = u92;

            if u122 < v138 and (v138 <= p129 and p129 < v138 + 0.12) then
                GameAudio.Play("BattleEarthImpact", nil, (u84 and 0.64 or 1) * 0.76, 0.7);
            end;

            if u122 < 0.773 and (p129 >= 0.773 and p129 < 0.893) then
                GameAudio.Play("BattleAirRelease", nil, (u84 and 0.64 or 1) * 0.42, 0.78);
            end;
        end;

        local v139 = u92;
        local v140 = u86 and 0.78 or (u87 and 1.24 or (u88 and 0.87 or 1.06));

        if u122 < v139 and (v139 <= p129 and p129 < v139 + 0.12) then
            GameAudio.Play("BattleFireImpact", nil, (u84 and 0.64 or 1) * 0.92, v140);
        end;
    end;

    local function impacts(p141: number, p142: number) -- Line: 332
        -- upvalues: u101 (ref), u102 (ref), u103 (ref), u92 (copy), u86 (copy), u112 (ref), u122 (ref), u111 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret4 (ref), Part3 (copy), PointLight (copy), u99 (copy), u90 (copy), u91 (copy), u84 (copy), u98 (copy), u85 (copy), Color3_fromRGB_ret5 (ref), u88 (copy), Color3_fromRGB_ret2 (ref), u93 (copy), u87 (copy), Color3_fromRGB_ret3 (ref)
        if u101 and (u102 and u103) then
            local v143 = (p142 - u92 + 0.008) / (u86 and 0.182 or 0.253);
            local v144;

            if v143 >= 0 then
                v144 = v143 < 1;
            else
                v144 = false;
            end;

            u101.Enabled = v144;

            if u101.Enabled then
                local v145 = (u86 and 19 or 13) * (1 - (1 - v143) ^ 3) + 4;
                u101.Size = UDim2.fromScale(v145, v145);
                u102.Rotation = v143 * 46;
                u103.Rotation = -v143 * 74;
                local math_clamp_ret = math.clamp((v143 - 0.25) / 0.75, 0, 1);
                u102.ImageTransparency = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                local math_clamp_ret2 = math.clamp((v143 - 0.11) / 0.67, 0, 1);
                u103.ImageTransparency = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 0.85 + 0.15;
            end;
        end;

        if u86 and (u112 and (u122 < u92 and u92 <= p142)) then
            for i, v in u112.layers[1].lines do
                if u111 / 2 < i then
                    v.Color = ColorSequence.new(Color3_fromRGB_ret6);
                end;
            end;

            for i, v in u112.layers[2].lines do
                if u111 - 1 <= i then
                    v.Color = ColorSequence.new(Color3_fromRGB_ret6, Color3_fromRGB_ret4);
                end;
            end;

            Part3.Color = Color3_fromRGB_ret6;
            PointLight.Color = Color3_fromRGB_ret6;
        end;

        if u99 then
            local v146 = u90;
            local math_clamp_ret = math.clamp((p142 - v146) / (u92 - v146), 0, 1);
            local v147 = u91;
            local math_clamp_ret2 = math.clamp((p142 - v147) / (0.98 - v147), 0, 1);
            local v148 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
            u99.seal.ImageTransparency = 1 - v148 * (u84 and 0.33 or 0.61);
            u99.dial.ImageTransparency = 1 - v148 * 0.41;

            if not u84 then
                local diameter = u99.diameter;
                local v149 = u92;
                local math_clamp_ret3 = math.clamp((p142 - v149) / (u92 + 0.19 - v149), 0, 1);
                local v150 = diameter * (v148 * 0.53 + 0.39 + math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 0.37);
                u99.plate.Size = Vector3.new(v150, 0.06, v150);
                u99.seal.Rotation = p141 * 31;
                u99.dial.Rotation = p141 * -46;
            end;
        end;

        for i, v in u98 do
            local v151 = u92 + (i - 1) * (u84 and 0 or (u86 and 0.006 or 0.012));
            local v152 = (p142 - v151) / (u86 and 0.138 or (u85 and 0.31 or 0.245));
            local burst = v.burst;
            local v153;

            if v152 >= 0 then
                v153 = v152 < 1;
            else
                v153 = false;
            end;

            burst.gui.Enabled = v153;

            if burst.gui.Enabled then
                if u84 then
                    burst.gui.Size = UDim2.fromScale(3.3, 3.3);
                    burst.img.ImageTransparency = v152 * 0.62 + 0.38;
                else
                    if u122 < v151 and v.dust then
                        local v154;

                        if i % 2 == 0 then
                            v154 = Color3_fromRGB_ret5;
                        else
                            v154 = Color3_fromRGB_ret4;
                        end;

                        local v155;

                        if u86 or u88 then
                            v155 = Color3_fromRGB_ret6;
                        else
                            v155 = Color3_fromRGB_ret2;
                        end;

                        v.dust.Color = ColorSequence.new(v154, v155);
                        v.dust:Emit(u86 and 16 or (u85 and 8 or (u88 and 14 or 11)));
                    end;

                    local math_floor_ret = math.floor(v152 ^ 0.72 * 4);
                    local math_min_ret2 = math.min(3, math_floor_ret);
                    local v156 = (u85 and 6.8 or u93 * 7.7) * ((1 - (1 - v152) ^ 4) * 0.67 + 0.54);
                    burst.gui.Size = UDim2.fromScale(v156, v156);
                    burst.img.ImageRectOffset = Vector2.new(math_min_ret2 * 64 + 256, 448);
                    burst.img.Rotation = (i % 2 == 0 and -1 or 1) * v152 * 63;
                    local img = burst.img;
                    local math_clamp_ret = math.clamp((v152 - 0.32) / 0.6000000000000001, 0, 1);
                    img.ImageTransparency = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

                    if v.rim then
                        local v157 = (1 - (1 - v152) ^ 2) * 0.91 + 0.36;
                        v.rim.Rotation = -v152 * 65;
                        local v158;

                        if u86 or u88 then
                            v158 = Color3_fromRGB_ret6;
                        elseif u85 or u87 then
                            v158 = Color3_fromRGB_ret5;
                        else
                            v158 = Color3_fromRGB_ret3;
                        end;

                        v.rim.ImageColor3 = v158;
                        v.rim.Size = UDim2.fromScale(v157, v157);
                        local rim = v.rim;
                        local math_clamp_ret2 = math.clamp((v152 - 0.11) / 0.77, 0, 1);
                        rim.ImageTransparency = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 0.72 + 0.28;
                    end;
                end;
            end;
        end;
    end;

    local u159 = nil;

    local function bite(p160: number, p161: vector, p162: vector) -- Line: 402
        -- upvalues: u84 (copy), u159 (ref), u108 (copy), CFrame_Angles_ret (ref), u92 (copy), u109 (copy)
        if u84 then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v163 = not workspace_CurrentCamera and Vector3.new(1, 0, 0) or workspace_CurrentCamera.CFrame.RightVector;
        local v164 = not workspace_CurrentCamera and Vector3.new(0, 1, 0) or workspace_CurrentCamera.CFrame.UpVector;

        if not u159 then
            u159 = (p162 - p161):Dot(v163) < 0 and -1 or 1;
        end;

        local v165 = v163 * u159;

        for i, v in u108 do
            local v166 = (p160 - 0.421 - i * 0.028) / 0.32;

            if v166 <= 0 or v166 >= 1 then
                v.line.Enabled = false;
            else
                local v167 = v164 * (i == 3 and -2.25 or 2.55) - v165 * 1.24;
                local v168 = p162 + v165 * ((i - 2) * 0.86 + v166 * 0.48);
                local v169 = v165 * (math.sin(v166 * 3.141592653589793) * 0.6 + 1.7);
                local math_clamp_ret = math.clamp((v166 - 0.36) / 0.64, 0, 1);
                local v170 = v168 + v167 * (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 1.75);
                local math_clamp_ret2 = math.clamp((v166 - 0) / 0.53, 0, 1);
                local v171 = v168 + v167 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 2);
                local v172 = v169 - v167 * 0.42;
                local v173 = -v169 - v167 * 0.42;
                local v174 = math.sin(v166 * 3.141592653589793) * 0.56;
                local a = v.a;
                local b = v.b;
                local v175 = math.abs(v172.Y) > 0.99 * v172.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                local v176;

                if v172.Magnitude < 0.002 then
                    v176 = CFrame.new(v170);
                else
                    v176 = CFrame.lookAt(v170, v170 + v172, v175) * CFrame_Angles_ret;
                end;

                local v177 = math.abs(v173.Y) > 0.99 * v173.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                local v178;

                if v173.Magnitude < 0.002 then
                    v178 = CFrame.new(v171);
                else
                    v178 = CFrame.lookAt(v171, v171 + v173, v177) * CFrame_Angles_ret;
                end;

                a.WorldCFrame = v176;
                b.WorldCFrame = v178;
                local line = v.line;
                local Magnitude = v173.Magnitude;
                v.line.CurveSize0 = v172.Magnitude;
                line.CurveSize1 = Magnitude;
                local line2 = v.line;
                v.line.Width0 = v174;
                line2.Width1 = 0.01;
                v.line.Enabled = true;
            end;
        end;

        local math_clamp_ret = math.clamp((p160 - u92) / 0.32, 0, 1);

        for i, v in u109 do
            local v179 = i * 6.283185307179586 / #u109;
            local v180 = v164 * math.sin(v179) + v165 * math.cos(v179);
            local v181 = p162 + v180 * ((1 - (1 - math_clamp_ret) ^ 3) * (i % 2 == 0 and 4.2 or 3.5));
            v.CFrame = CFrame.lookAt(v181, v181 + v180, v163:Cross(v164));
            v.Size = Vector3.new(0.13, 0.13, 1.5 - math_clamp_ret * 1.35);
            v.Transparency = 1 - math.sin(math_clamp_ret * 3.141592653589793);
        end;
    end;

    return {
        Step = function(p182: table, p183: number, p184: number, p185: vector, p186: vector) -- Line: 432, Name: step
            -- upvalues: u123 (ref), Part (copy), timeline (copy), impacts (copy), u122 (ref), u112 (ref), bite (copy), u89 (copy), u90 (copy), u91 (copy), u94 (copy), u93 (copy), u84 (copy), Part2 (copy), Part3 (copy), PointLight (copy), u86 (copy), u111 (copy), u87 (copy), u107 (copy), u88 (copy), paint (ref), u109 (copy), u92 (copy), u97 (ref), u108 (copy), u110 (copy), CFrame_Angles_ret (ref)
            if u123 or not Part.Parent then
                return;
            end;

            timeline(p184);
            impacts(p183, p184);
            u122 = math.max(u122, p184);
            local v187 = u112;

            if not v187 then
                bite(p184, p185, p186);

                return;
            end;

            local v188 = p186 - p185;
            local v189 = v188.Magnitude <= 0.01 and Vector3.new(1, 0, 0) or v188.Unit;
            local Unit = v189:Cross(math.abs(v189.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0)).Unit;
            local v190 = Unit:Cross(v189);
            local math_clamp_ret = math.clamp((p184 - u89) / (u90 - u89), 0, 1);
            local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.8, 0, 1);
            local v191 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
            local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.74) / 0.26, 0, 1);
            local v192 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
            local v193 = u91 - 0.027;
            local math_clamp_ret4 = math.clamp((p184 - v193) / (u91 + 0.028 - v193), 0, 1);
            local v194 = 1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
            local v195 = u90;
            local math_clamp_ret5 = math.clamp((p184 - v195) / (u90 + 0.028 - v195), 0, 1);
            local v196 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * v194;
            local v197 = (p184 - u90) / (u91 - u90) * u94;
            local v198 = u93 * (u84 and 0.52 or 1);
            local v199 = u84 and 1 or math.sin(v197 * 6.283185307179586) * 0.16 + 1;
            local v200 = p185 + v189 * (u84 and 0 or (v191 * 1.75 + 0.6 - v192 * 1.87) * u93);
            local v201 = v198 * v191 * v194 * (1.58 - v192 * 1.04 + v196 * 0.25) * v199;

            if v201 > 0.025 then
                Part2.Position = v200;
                Part3.Position = v200;
                Part2.Size = Vector3.new(1, 1, 1) * v201;
                Part3.Size = Vector3.new(1, 1, 1) * (v201 * (v192 * 0.44 + 1.52));
                Part2.Transparency = 0.08;
                Part3.Transparency = 0.61;
                PointLight.Brightness = u84 and 0 or (v191 + v192 * 1.25) * v194 * v199;
            else
                Part2.Transparency = 1;
                Part3.Transparency = 1;
                PointLight.Brightness = 0;
            end;

            local v202;

            if u84 then
                v202 = 1;
            else
                local v203 = u90;
                local math_clamp_ret6 = math.clamp((p184 - v203) / (u90 + (u86 and 0.056 or 0.081) - v203), 0, 1);
                v202 = math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2);
            end;

            local v204 = v188 * v202;
            local v205;

            if v196 > 0.012 then
                v205 = v204.Magnitude > 0.1;
            else
                v205 = false;
            end;

            local v206;

            if math_clamp_ret > 0 and math_clamp_ret < 1 then
                v206 = not u84;
            else
                v206 = false;
            end;

            local v207 = v197 * 6.283185307179586;
            local v208 = u84 and 0 or u93 * v196 * math.min(1, v204.Magnitude / 12) * (u86 and 0.66 or 0.84);

            for i = 0, u111 do
                local v209 = i / u111;
                local v210 = v207 - 6.283185307179586 * v209;
                local math_cos_ret = math.cos(v210);
                local v211 = math.max(0, math_cos_ret) ^ 2;
                local math_sin_ret = math.sin(v209 * 3.141592653589793);
                local v212 = v190 * math.sin(v210) + Unit * (math.cos(v210 + 0.36) * 0.72);
                local v213 = p185 + v204 * v209 + v212 * (v208 * math_sin_ret * (u87 and 1.19 or 0.87));
                local math_clamp_ret6 = math.clamp((v209 - 0.78) / 0.21999999999999997, 0, 1);
                local v214 = v198 * v196 * ((v209 * 1.48 + 0.46 + math_sin_ret * 0.38) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) * 0.62)) * (u84 and 1 or v211 * 0.55 + 0.79);
                local radii = v187.radii;
                v187.points[i + 1] = v213;
                radii[i + 1] = v214;
                local v215 = i;

                for i2, v in u107 do
                    local v216;

                    if v206 then
                        v216 = math_clamp_ret * 7.5 - v209 * 5.2;
                    else
                        v216 = v209 * 8.7 - v207 * 0.77;
                    end;

                    local v217 = v216 + (i2 - 1) * 3.141592653589793;
                    local v218 = v190 * math.sin(v217) + Unit * math.cos(v217);

                    if v206 then
                        v.points[v215 + 1] = v200 + (v189 * 1.7 + v218) * (v198 * (1 - v209) * (3.18 - v192 * 2.58));
                        v.radii[v215 + 1] = math_sin_ret * 0.18 * math.sin(math_clamp_ret * 3.141592653589793);
                    else
                        v.points[v215 + 1] = v213 + v218 * (v214 * 0.83 + (u88 and 0.89 or 0.56) * math_sin_ret * v196);
                        v.radii[v215 + 1] = v198 * v196 * (math_sin_ret * 0.27 + 0.035);
                    end;
                end;
            end;

            paint(v187, v205);

            for _, v in u107 do
                paint(v, v205 or v206);
            end;

            for i, v in u109 do
                local v219, v220, v221, v222, v223;
                local v224 = 0;

                while true do
                    if v224 == 0 then
                        v224 = -1;
                        v219 = i * 0.618034 % 1;
                        v220 = i * 2.4;

                        if v206 then
                            v224 = 1;
                            continue;
                        end;

                        if u92 <= p184 and (not v205 or i % 2 == 0) then
                            local math_clamp_ret6 = math.clamp((p184 - u92) / (1 - u92), 0, 1);
                            local v225 = v190 * (u86 and 5 or 3.4);
                            local v226 = (v189 * math.sin(v220) + Unit * math.cos(v220)) * (v219 * 3 + 3);
                            v222 = u97 + v226 * (math_clamp_ret6 * (2 - math_clamp_ret6)) + v225 * math.sin(3.141592653589793 * math_clamp_ret6);
                            v221 = v226 * (2 - math_clamp_ret6 * 2) + v225 * (3.141592653589793 * math.cos(3.141592653589793 * math_clamp_ret6));
                            v223 = math.sin(3.141592653589793 * math_clamp_ret6);
                            v224 = 2;
                            continue;
                        end;

                        if v205 then
                            local v227 = (v197 * (v219 * 0.43 + 0.71) + v219) % 1;
                            local v228 = math.floor(v227 * u111) + 1;
                            local math_min_ret2 = math.min(u111, v228);
                            local v229 = v190 * math.sin(v220 + v227 * 2) + Unit * math.cos(v220 + v227 * 2);
                            local v230 = v187.points[math_min_ret2 + 1] - v187.points[math_min_ret2];
                            v222 = v187.points[math_min_ret2] + v230 * (v227 * u111 - math_min_ret2 + 1) + v229 * (v227 * (v219 + 2.11) + 0.32) * v198;
                            v221 = v230 + v229 * 0.32;
                            v223 = math.sin(v227 * 3.141592653589793) * v196;
                            v224 = 2;
                            continue;
                        end;

                        v.Transparency = 1;
                        v224 = 3;
                        continue;
                    elseif v224 == 1 then
                        v224 = -1;
                        local math_clamp_ret6 = math.clamp((math_clamp_ret - v219 * 0.33) / (i % 3 * 0.047 + 0.57), 0, 1);
                        local v231 = v220 + math_clamp_ret6 * 6.9;
                        local v232 = v190 * (math.sin(v231) * 0.58) + Unit * math.cos(v231);
                        local v233 = v190 * (math.cos(v231) * 0.58) - Unit * math.sin(v231);
                        v222 = v200 + (v232 + v189 * (v219 + 0.6)) * ((1 - math_clamp_ret6) * (v219 * 4 + 4) * u93);
                        v221 = v233 * ((1 - math_clamp_ret6) * 6.9) - v232 - v189 * (v219 + 0.6);
                        v223 = math.sin(math_clamp_ret6 * 3.141592653589793);
                        v224 = 2;
                        continue;
                    elseif v224 == 2 then
                        v224 = -1;
                        local v234 = v219 * 0.104 + 0.07;
                        v.Transparency = 1 - v223;
                        v.Size = Vector3.new(v234, v234, v234 + v223 * (v219 * 1.35 + 0.53));
                        local v235 = math.abs(v221.Y) > 0.99 * v221.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                        v.CFrame = CFrame.lookAt(v222, v222 + v221, v235);
                        v224 = 3;
                        continue;
                    elseif v224 == 3 then
                        v224 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;

            if not v205 then
                for _, v in u108 do
                    v.line.Enabled = false;
                end;

                for _, v in u110 do
                    v.gui.Enabled = false;
                end;

                return;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            for i, v in u110 do
                local v236 = i == 1 and 1 or (v197 + (i - 2) / (#u110 - 1)) % 1;
                local v237 = math.floor(v236 * u111) + 1;
                local math_min_ret2 = math.min(u111, v237);
                local v238 = v187.points[math_min_ret2 + 1] - v187.points[math_min_ret2];
                local v239;

                if workspace_CurrentCamera then
                    v239 = workspace_CurrentCamera.CFrame:VectorToObjectSpace(v238);
                else
                    v239 = v238;
                end;

                local v240 = i == 1 and 1 or math.sin(v236 * 3.141592653589793);
                local v241 = v198 * (v236 * 4.1 + 2) * v196 * (i ~= 1 and 1 or v199);
                v.at.WorldPosition = v187.points[math_min_ret2] + v238 * (v236 * u111 - math_min_ret2 + 1) - v189 * math.min(v241 * 0.22, v204.Magnitude * v236 * 0.3);
                v.gui.Size = UDim2.fromScale(v241, v241 * 0.75);
                local img = v.img;
                local math_atan2_ret = math.atan2(-v239.Y, v239.X);
                img.Rotation = math.deg(math_atan2_ret);
                v.img.ImageTransparency = 1 - v240 * (i == 1 and 0.91 or 0.53);
                v.gui.Enabled = true;
            end;

            for i, v in u108 do
                local v242 = (v197 + (i > 2 and 0.5 or 0)) % 1;
                local v243 = math.floor(v242 * u111) + 1;
                local math_min_ret2 = math.min(u111, v243);
                local v244 = v187.points[math_min_ret2] + (v187.points[math_min_ret2 + 1] - v187.points[math_min_ret2]) * (v242 * u111 - math_min_ret2 + 1);
                local v245 = v242 * 1.7 + (i > 2 and 1.2 or 0) + (i % 2 == 0 and 3.141592653589793 or 0);
                local v246 = v198 * (v242 * (u87 and 3.7 or 3.05) + 0.49) * v202;
                local v247 = (v190 * math.cos(v245) + Unit * math.sin(v245)) * v246;
                local v248 = (Unit * math.cos(v245) - v190 * math.sin(v245) - v189 * 0.51) * (v246 * 1.47);
                local v249 = math.sin(3.141592653589793 * v242) * 0.29 * v196;
                local v250 = v244 + v247;
                local v251 = v244 - v247;
                local v252 = -v248;
                local a = v.a;
                local b = v.b;
                local v253 = math.abs(v248.Y) > 0.99 * v248.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                local v254;

                if v248.Magnitude < 0.002 then
                    v254 = CFrame.new(v250);
                else
                    v254 = CFrame.lookAt(v250, v250 + v248, v253) * CFrame_Angles_ret;
                end;

                local v255 = math.abs(v252.Y) > 0.99 * v252.Magnitude and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
                local v256;

                if v252.Magnitude < 0.002 then
                    v256 = CFrame.new(v251);
                else
                    v256 = CFrame.lookAt(v251, v251 + v252, v255) * CFrame_Angles_ret;
                end;

                a.WorldCFrame = v254;
                b.WorldCFrame = v256;
                local line = v.line;
                local Magnitude = v252.Magnitude;
                v.line.CurveSize0 = v248.Magnitude;
                line.CurveSize1 = Magnitude;
                local line2 = v.line;
                v.line.Width0 = v249;
                line2.Width1 = 0;
                v.line.Enabled = true;
            end;
        end,

        Destroy = function(p257: table) -- Line: 582, Name: Destroy
            -- upvalues: u123 (ref), Part (copy)
            if u123 then
                return;
            end;

            u123 = true;
            Part:Destroy();
        end
    };
end;

return v1;