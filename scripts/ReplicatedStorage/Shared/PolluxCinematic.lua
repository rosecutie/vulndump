-- Decompiled with Potassium's decompiler.

local PolluxBreath = require(script.Parent.PolluxBreath);
require(script.Parent.PolluxRig);
local u1 = {};
local u2 = {
    basic = 1.34,
    skill = 2.46,
    surge = 2.06,
    torrent = 2.78,
    ultimate = 6.12
};

local function ease(p3: number, p4: number, p5: number) -- Line: 29
    local math_clamp_ret = math.clamp((p3 - p4) / (p5 - p4), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function pulse(p6: number, p7: number, p8: number, p9: number, p10: number) -- Line: 34
    local math_clamp_ret = math.clamp((p6 - p7) / (p8 - p7), 0, 1);
    local math_clamp_ret2 = math.clamp((p6 - p9) / (p10 - p9), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
end;

local function star(p11: userdata, p12: string, p13) -- Line: 38
    local Part = Instance.new("Part");
    Part.Name = p12;
    local Neon = Enum.Material.Neon;
    Part.Color = p13;
    Part.Material = Neon;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Parent = p11;

    return Part;
end;

local function eclipse(p14: userdata, p15: userdata) -- Line: 47
    local Color3_fromRGB_ret = Color3.fromRGB(203, 142, 255);
    local Part = Instance.new("Part");
    Part.Name = "BlackSun";
    local Neon = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Material = Neon;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Parent = p14;
    local Color3_fromRGB_ret2 = Color3.fromRGB(18, 5, 42);
    local Part2 = Instance.new("Part");
    Part2.Name = "Umbra";
    local Neon2 = Enum.Material.Neon;
    Part2.Color = Color3_fromRGB_ret2;
    Part2.Material = Neon2;
    Part2.Transparency = 1;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanTouch = false;
    Part2.CanQuery = false;
    Part2.CastShadow = false;
    Part2.Parent = Part;
    local Cylinder = Enum.PartType.Cylinder;
    Part.Shape = Enum.PartType.Cylinder;
    Part2.Shape = Cylinder;
    local v16 = {};

    for i = 1, 28 do
        local v17;

        if i % 4 == 0 then
            v17 = Color3.fromRGB(164, 254, 255);
        else
            v17 = Part.Color;
        end;

        local Part3 = Instance.new("Part");
        Part3.Name = "Ray";
        local Neon3 = Enum.Material.Neon;
        Part3.Color = v17;
        Part3.Material = Neon3;
        Part3.Transparency = 1;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanTouch = false;
        Part3.CanQuery = false;
        Part3.CastShadow = false;
        Part3.Parent = Part;
        v16[i] = Part3;
        local _ = i;
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "PolluxTwilight";
    ColorCorrectionEffect.Parent = p15;

    return {
        rim = Part,
        moon = Part2,
        glints = v16,
        grade = ColorCorrectionEffect
    };
end;

local function shade(p18: table, p19: userdata, p20: vector, p21: number) -- Line: 61
    local math_clamp_ret = math.clamp((p21 - 0.02) / 0.26, 0, 1);
    local math_clamp_ret2 = math.clamp((p21 - 0.71) / 0.25, 0, 1);
    local v22 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
    local math_clamp_ret3 = math.clamp((p21 - 0.672) / 0.03599999999999992, 0, 1);
    local math_clamp_ret4 = math.clamp((p21 - 0.71) / 0.07700000000000007, 0, 1);
    p18.grade.Brightness = v22 * -0.13 + math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)) * 0.25;
    p18.grade.Contrast = v22 * 0.17;
    p18.grade.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(219, 181, 255), v22);
    local math_clamp_ret5 = math.clamp((p21 - 0.068) / 0.182, 0, 1);
    local math_clamp_ret6 = math.clamp((p21 - 0.47) / 0.08700000000000008, 0, 1);
    local v23 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2));
    local math_clamp_ret7 = math.clamp((p21 - 0.28) / 0.11599999999999999, 0, 1);
    local math_clamp_ret8 = math.clamp((p21 - 0.407) / 0.07, 0, 1);
    local v24 = v23 * 14 * (math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) * (1 - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2)) * 0.18 + 1) + 0.05;
    local v25 = CFrame.new(p20) * p19.CFrame.Rotation * CFrame.new(-2.6, 1.4, -9);
    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
    p18.rim.Size = Vector3.new(0.1, v24, v24);
    p18.rim.CFrame = v25 * CFrame_Angles_ret;
    p18.moon.Size = Vector3.new(0.12, v24 * 0.96, v24 * 0.96);
    local moon = p18.moon;
    local CFrame_new = CFrame.new;
    local math_clamp_ret9 = math.clamp((p21 - 0.1) / 0.33999999999999997, 0, 1);
    moon.CFrame = v25 * CFrame_new((1 - math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2)) * v24 * 0.21, v24 * 0.013, 0.16) * CFrame_Angles_ret;
    local moon2 = p18.moon;
    p18.rim.Transparency = 1 - v23;
    moon2.Transparency = 1 - v23;

    for i, v in p18.glints do
        local v26 = i * 0.618034 % 1;
        local v27 = v26 * 0.074 + 0.411;
        local math_clamp_ret10 = math.clamp((p21 - v27) / (v26 * 0.07 + 0.566 - v27), 0, 1);
        local v28 = math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2);
        local v29 = v26 * 0.1 + 0.081;
        local v30 = v26 * 0.065 + 0.505;
        local math_clamp_ret11 = math.clamp((p21 - v29) / (v26 * 0.128 + 0.212 - v29), 0, 1);
        local math_clamp_ret12 = math.clamp((p21 - v30) / (v26 * 0.068 + 0.593 - v30), 0, 1);
        local v31 = math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2) * (1 - math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2));
        local v32 = (math.sin(p21 * 38 + i) * 0.28 + 0.72) * (i % 7 == 0 and 2.55 or (i % 2 == 0 and 1.1 or 0.45)) * v31 + 0.06;
        v.Size = Vector3.new(v28 * 0.1 + 0.115, v32 + v28 * 0.42, 0.12);
        v.Transparency = 1 - v31 * 0.91;
        v.CFrame = v25 * CFrame.Angles(0, 0, i * 3.141592653589793 / 14 + p21 * 1.6 + v28 * (v26 * 0.61 + 0.22)) * CFrame.new(0, (1 - v28) * (v24 * 0.54 + v32 / 2) + v28 * (v26 * 8 + 11), v28 * (v26 * 6 + 2)) * CFrame.Angles(0, 0, v28 * (v26 * 3 + 2));
    end;
end;

local function ribbon(p33: userdata, p34, p35: number) -- Line: 92
    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    Attachment.Parent = p33;
    Attachment2.Parent = p33;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.FaceCamera = true;
    Trail.Enabled = false;
    Trail.Color = ColorSequence.new(p34, Color3.fromRGB(147, 64, 252));
    Trail.Lifetime = 0.23 / p35;
    Trail.MaxLength = 7;
    Trail.MinLength = 0.035;
    Trail.WidthScale = NumberSequence.new(1, 0.05);
    Trail.Transparency = NumberSequence.new(0.21, 1);
    Trail.LightEmission = 0.62;
    Trail.LightInfluence = 0;
    Trail.Parent = p33;

    return {
        top = Attachment,
        base = Attachment2,
        trail = Trail
    };
end;

local function makeWake(p36: userdata, p37: number) -- Line: 107
    -- upvalues: ribbon (copy)
    local Color3_new_ret = Color3.new(1, 1, 1);
    local Part = Instance.new("Part");
    Part.Name = "PolluxWake";
    local Neon = Enum.Material.Neon;
    Part.Color = Color3_new_ret;
    Part.Material = Neon;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Parent = p36;
    Part.Position = Vector3.new(0, 6000, -6000);

    return {
        origin = Part,
        wing = ribbon(Part, Color3.fromRGB(146, 240, 255), p37),
        tail = ribbon(Part, Color3.fromRGB(255, 158, 231), p37)
    };
end;

local function trace(p38: table, p39: vector, p40: vector, p41: boolean) -- Line: 114
    local base = p38.base;
    p38.top.WorldPosition = p39 + p40;
    base.WorldPosition = p39 - p40;
    p38.trail.Enabled = p41;
end;

function u1.start(p42: any, p43: userdata, p44: string, p45: table, p46: number, p47: boolean) -- Line: 119
    -- upvalues: u2 (copy), PolluxBreath (copy), makeWake (copy), eclipse (copy)
    local v48 = p44 == "ultimate";
    local v49 = Vector3.new(0, 0, 0);

    for _, v in p45 do
        v49 = v49 + v;
    end;

    table.sort(p45, function(p50, p51) -- Line: 124
        return p50.Z < p51.Z;
    end);
    local v52 = u2[p44];
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v53 = {
        finished = false,
        body = p42,
        kind = p44,
        started = os.clock(),
        duration = v52 / p46,
        impact = v48 and 0.7 or (p44 == "basic" and 0.55 or 0.6 - 0.1 / v52),
        center = v49 / #p45,
        far = p45[1],
        near = p45[#p45],
        reduced = p47,
        effect = PolluxBreath.new(p43, p44, p45, p47)
    };
    local v54;

    if p47 then
        v54 = nil;
    else
        v54 = makeWake(p43, p46);
    end;

    v53.wake = v54;
    local v55;

    if v48 and (workspace_CurrentCamera and not p47) then
        v55 = eclipse(p43, workspace_CurrentCamera);
    else
        v55 = nil;
    end;

    v53.eclipse = v55;

    return v53;
end;

function u1.finish(p56: table) -- Line: 138
    if p56.finished then
        return;
    end;

    p56.finished = true;
    p56.effect:Destroy();

    if p56.wake then
        p56.wake.origin:Destroy();
    end;

    if p56.eclipse then
        p56.eclipse.rim:Destroy();
        p56.eclipse.grade:Destroy();
    end;
end;

function u1.waitUntil(p57: table, p58: number) -- Line: 151
    local v59 = p57.started + p57.duration * p58;

    while not p57.finished and os.clock() < v59 do
        task.wait();
    end;
end;

local function shot(p60: userdata, p61: vector, p62: vector, p63: number, p64: number, p65: number) -- Line: 158
    local ViewportSize = p60.ViewportSize;
    local v66 = p64 * ViewportSize.Y / math.max(1, ViewportSize.X);
    local math_max_ret = math.max(p63, v66);
    local math_rad_ret = math.rad(p60.FieldOfView / 2);
    local v67 = math_max_ret / (math.tan(math_rad_ret) * 2);

    return CFrame.lookAt(p61 + p62.Unit * v67, p61) * CFrame.Angles(0, 0, p65);
end;

local u68 = {
    skill = { { 0, 0, 0, 0 }, { 0.09, -0.6, -0.68, 0.55 }, { 0.265, -2.1, 2.3, 1.8 }, { 0.36, -1.6, 3.45, 1.3 }, { 0.443, 1.15, 3.3, 0.55 }, { 0.522, -0.2, 2.6, -0.65 }, { 0.648, 0.56, 2.3, -1.4 }, { 0.79, 1.68, 1.4, -1.1 }, { 0.894, 0.65, 0.13, -0.52 }, { 1, 0, 0, 0 } },
    surge = { { 0, 0, 0, 0 }, { 0.132, -1.4, 0.52, -1.55 }, { 0.29, -0.92, -0.8, -2.96 }, { 0.426, 1.84, 0.4, -1.45 }, { 0.524, 0.23, 1.47, -0.44 }, { 0.72, -1.05, 4.55, 1.9 }, { 0.804, -0.3, 4.5, 2.46 }, { 0.928, 0.62, 0.88, 0.56 }, { 1, 0, 0, 0 } },
    torrent = { { 0, 0, 0, 0 }, { 0.087, -1, -0.61, 0.4 }, { 0.236, -2.45, 5.65, 2.44 }, { 0.337, -1.68, 7.58, 1.88 }, { 0.45, 1.52, 6.37, -0.11 }, { 0.524, 0.42, 5.42, -1.26 }, { 0.72, 2.94, 1.24, -2.88 }, { 0.818, 3.12, 0.46, -2.04 }, { 0.91, 0.42, 1.6, -0.44 }, { 1, 0, 0, 0 } },
    ultimate = { { 0, 0, 0, 0 }, { 0.058, -0.7, -1.01, 0.6 }, { 0.148, -2.82, 5.36, 3.37 }, { 0.244, -1.79, 9.28, 0.64 }, { 0.33, -0.33, 8.34, -1.52 }, { 0.424, -1.54, 9.56, -0.4 }, { 0.495, 1.9, 8.41, 0.62 }, { 0.548, 0.18, 7.73, 1.39 }, { 0.636, 0.96, 6.13, 0.04 }, { 0.702, 2.82, 4.33, -1.82 }, { 0.747, 1.35, 4.18, -2.32 }, { 0.806, 1.76, 3.07, -2.22 }, { 0.876, -1.86, 4.82, -0.01 }, { 0.959, -0.69, 0.2, 0.44 }, { 1, 0, 0, 0 } }
};

local function knot(p69: table) -- Line: 194
    return Vector3.new(p69[2], p69[3], p69[4]);
end;

local function flight(p70: table, p71: number) -- Line: 198
    for i = 2, #p70 do
        local v72 = p70[i - 1];
        local v73 = p70[i];

        if v73[1] >= p71 then
            local v74 = v73[1] - v72[1];
            local v75 = (p71 - v72[1]) / v74;
            local v76 = p70[i - 2];
            local v77 = p70[i + 1];
            local v78 = not v76 and Vector3.new(0, 0, 0) or (Vector3.new(v73[2], v73[3], v73[4]) - Vector3.new(v76[2], v76[3], v76[4])) * (v74 / (v73[1] - v76[1]));
            local v79 = not v77 and Vector3.new(0, 0, 0) or (Vector3.new(v77[2], v77[3], v77[4]) - Vector3.new(v72[2], v72[3], v72[4])) * (v74 / (v77[1] - v72[1]));

            return Vector3.new(v72[2], v72[3], v72[4]):Lerp(Vector3.new(v73[2], v73[3], v73[4]), v75 * v75 * (3 - v75 * 2)) + (v78 * (1 - v75) - v79 * v75) * (v75 * (1 - v75));
        end;

        local _ = i;
    end;

    return Vector3.new(0, 0, 0);
end;

local function track(p80: table, p81: userdata, p82: vector, p83: number, p84: number) -- Line: 212
    -- upvalues: shot (copy), flight (copy), u68 (copy), shade (copy)
    local center = p80.center;
    local v85 = Vector3.new(1, 0, 0) * p84;
    local Magnitude = (center - p82).Magnitude;
    local CFrame2 = p81.CFrame;

    if p80.reduced then
        return p82, 1;
    end;

    if p80.kind == "basic" then
        local math_clamp_ret = math.clamp((p83 - 0.207) / 0.3420000000000001, 0, 1);
        local math_clamp_ret2 = math.clamp((p83 - 0.582) / 0.40800000000000003, 0, 1);
        local v86 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
        local math_clamp_ret3 = math.clamp((p83 - 0) / 0.207, 0, 1);
        local math_clamp_ret4 = math.clamp((p83 - 0.225) / 0.221, 0, 1);
        local math_sin_ret = math.sin(v86 * 3.141592653589793);
        local v87 = shot(p81, p82:Lerp(center, v86 * 0.25 + 0.51), Vector3.new((v86 * 0.37 + -0.34) * p84, v86 * 0.18 + 0.24, 1), 20 - v86 * 5, Magnitude + 14 - v86 * 12, p84 * -0.047 * v86);
        local math_clamp_ret5 = math.clamp((p83 - 0) / 0.43, 0, 1);
        local math_clamp_ret6 = math.clamp((p83 - 0.64) / 0.36, 0, 1);
        p81.CFrame = CFrame2:Lerp(v87, math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2)));

        return p82:Lerp(center - p81.CFrame.RightVector * (p84 * 6.25) + Vector3.new(0, 0.52, 0), v86) + (p83 < 0.55 and Vector3.new(0, 2.05, 1.68) or Vector3.new(0, 3, -2.3)) * math_sin_ret - (v85 * 2 + Vector3.new(0, 0.47, 0)) * (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2))), 1;
    end;

    local v88 = p80.kind == "ultimate";
    local v89 = p80.kind == "surge";
    local v90 = p80.kind == "torrent";
    local v91 = flight(u68[p80.kind], p83);
    local v92 = p82 + Vector3.new(v91.X * p84, v91.Y, v91.Z);
    local math_clamp_ret = math.clamp((p83 - 0.035) / 0.225, 0, 1);
    local math_clamp_ret2 = math.clamp((p83 - 0.742) / 0.253, 0, 1);
    local v93 = (v88 and 0.45 or (v90 and 0.24 or 0.105)) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2))) + 1;
    local Magnitude2 = (p80.near - p80.far).Magnitude;
    local v94 = v92:Lerp(center, 0.456) - Vector3.new(0, 1, 0) * (v88 and 0.12 or 1.37);
    local v95 = (v92 - center).Magnitude + (v88 and 22 or 18) + 0.38 * Magnitude2;
    local v96 = v89 and -1 or 1;
    local math_clamp_ret3 = math.clamp((p83 - 0.38) / 0.42500000000000004, 0, 1);
    local v97 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
    local v98 = shot(p81, v94, Vector3.new((v96 * (0.22 - v97 * 0.43) + -0.09) * p84, 0.28 - v97 * 0.09, 1), v88 and 24 or 22, v95, v96 * 0.026 * math.sin(p83 * 8) * p84);

    if not v88 then
        local v99 = shot(p81, v92 + v85 * 3.4, Vector3.new(v96 * -0.33 * p84, v90 and -0.13 or 0.16, 1), v90 and 16 or 18.5, 24, v96 * -0.042 * p84);
        local math_clamp_ret4 = math.clamp((p83 - 0.26) / 0.247, 0, 1);
        local v100 = v99:Lerp(v98, math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2));
        local math_clamp_ret5 = math.clamp((p83 - 0) / 0.25, 0, 1);
        local math_clamp_ret6 = math.clamp((p83 - 0.757) / 0.243, 0, 1);
        p81.CFrame = CFrame2:Lerp(v100, math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2)) * (v89 and 0.77 or 1));

        return v92, v93;
    end;

    local math_clamp_ret4 = math.clamp((p83 - 0.09) / 0.374, 0, 1);
    local v101 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local v102 = shot(p81, v92 + v85 * (v101 * 5.58 + 1.8) + Vector3.new(0, 0.8, 0), Vector3.new((0.7 - v101 * 1.06) * p84, v101 * 0.41 + -0.24, 1), 22.5 - v101 * 11.8, 27 - v101 * 11, (0.066 - v101 * 0.128) * p84);
    local math_clamp_ret5 = math.clamp((v92.Z - p80.far.Z) / 32, -0.16, 0.46);
    local v103 = shot(p81, v92:Lerp(center, 0.46), Vector3.new((math_clamp_ret5 - 0.16) * p84, 0.17, 1), 20.8, math.max(36, v95 * 0.81), p84 * -0.067);
    local math_clamp_ret6 = math.clamp((p83 - 0.392) / 0.131, 0, 1);
    local v104 = v102:Lerp(v103, math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2));
    local math_clamp_ret7 = math.clamp((p83 - 0.521) / 0.19499999999999995, 0, 1);
    local v105 = v104:Lerp(v98, math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2));
    local math_clamp_ret8 = math.clamp((p83 - 0.685) / 0.03499999999999992, 0, 1);
    local math_clamp_ret9 = math.clamp((p83 - 0.726) / 0.07400000000000007, 0, 1);
    local v106 = math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2) * (1 - math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2));
    local v107 = v105 * CFrame.new(0, math.sin(p83 * 197) * 0.22 * v106, v106 * 1.6);
    local math_clamp_ret10 = math.clamp((p83 - 0) / 0.195, 0, 1);
    local math_clamp_ret11 = math.clamp((p83 - 0.808) / 0.19199999999999995, 0, 1);
    p81.CFrame = CFrame2:Lerp(v107, math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2) * (1 - math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2)));

    if p80.eclipse then
        shade(p80.eclipse, p81, v92, p83);
    end;

    return v92, v93;
end;

function u1.render(p108: table, p109: number, p110: userdata, p111: userdata, p112: userdata, p113: number) -- Line: 268
    -- upvalues: track (copy), u2 (copy), u1 (copy)
    local math_clamp_ret = math.clamp((p109 - p108.started) / p108.duration, 0, 1);
    local u114, v115 = track(p108, p110, p111.Position, math_clamp_ret, p113);
    p111.Position = u114;
    local u116 = p112.Size.Y.Scale * v115;
    p112.Size = UDim2.fromScale(1.5 * u116, u116);
    local v117 = p108.kind == "ultimate";
    local v118 = v117 and 0.504 or 0.432;
    local math_clamp_ret2 = math.clamp((math_clamp_ret - v118) / ((v117 and 0.681 or 0.613) - v118), 0, 1);
    local v119 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);

    if p108.kind == "surge" then
        v119 = 1 - v119;
    end;

    local v120 = p108.far:Lerp(p108.near, v119);
    local center = p108.center;
    local v121 = v117 and 0.673 or 0.602;
    local math_clamp_ret3 = math.clamp((math_clamp_ret - v121) / (0.769 - v121), 0, 1);
    local v122 = v120:Lerp(center, math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2));

    if p108.kind ~= "basic" and not p108.reduced then
        local math_clamp_ret4 = math.clamp((math_clamp_ret - 0.61) / 0.16800000000000004, 0, 1);
        v122 = v122 + (Vector3.new(0, 1, 0) * (p108.kind == "torrent" and 2.3 or 1.16) + Vector3.new(0.93, 0, 0)) * ((1 - v119 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)));
    end;

    local RightVector = p110.CFrame.RightVector;
    local UpVector = p110.CFrame.UpVector;

    local function project(p123) -- Line: 284
        -- upvalues: u114 (copy), RightVector (copy), u116 (copy), UpVector (copy)
        return u114 + RightVector * ((p123.X - 0.5) * u116 * 1.5) + UpVector * ((0.5 - p123.Y) * u116);
    end;

    local v124 = p110:WorldToViewportPoint(v122);
    local v125 = p110:WorldToViewportPoint(u114 + RightVector * (u116 * 0.3 * p113));
    local v126 = v124.Y - v125.Y;
    local math_max_ret = math.max(1, p113 * (v124.X - v125.X));
    local math_atan2_ret = math.atan2(v126, math_max_ret);
    local math_deg_ret = math.deg(math_atan2_ret);
    local v127 = p108.body:Step(p109, p113, p108.kind, math_clamp_ret, p108.reduced, math_deg_ret);
    local v128 = u114 + RightVector * ((v127.X - 0.5) * u116 * 1.5) + UpVector * ((0.5 - v127.Y) * u116);
    local wake = p108.wake;

    if wake then
        local v129;

        if math_clamp_ret > 0.085 then
            v129 = math_clamp_ret < 0.878;
        else
            v129 = false;
        end;

        local wing = wake.wing;
        local wingTip = p108.body.wingTip;
        local v130 = u114 + RightVector * ((wingTip.X - 0.5) * u116 * 1.5) + UpVector * ((0.5 - wingTip.Y) * u116);
        local v131 = (RightVector * p113 + UpVector) * (0.016 * u116);
        local base = wing.base;
        wing.top.WorldPosition = v130 + v131;
        base.WorldPosition = v130 - v131;
        wing.trail.Enabled = v129;
        local tail = wake.tail;
        local tailTip = p108.body.tailTip;
        local v132 = u114 + RightVector * ((tailTip.X - 0.5) * u116 * 1.5) + UpVector * ((0.5 - tailTip.Y) * u116);
        local v133 = UpVector * (0.014 * u116);
        local base2 = tail.base;
        tail.top.WorldPosition = v132 + v133;
        base2.WorldPosition = v132 - v133;
        tail.trail.Enabled = v129;
    end;

    if p108.reduced then
        v122 = p108.center;
    end;

    p108.effect:Step(math_clamp_ret * u2[p108.kind], math_clamp_ret, v128, v122);

    if math_clamp_ret >= 1 then
        u1.finish(p108);
    end;
end;

return u1;