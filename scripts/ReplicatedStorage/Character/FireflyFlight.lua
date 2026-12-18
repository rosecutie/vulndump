-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local FireflyFrames = require(Shared.FireflyFrames);
local CANVAS_PX = require(script.Parent.TopianRig).CANVAS_PX;
local u1 = AssetImages.Get("battle_vfx_anim.png");
local u2 = AssetImages.Get("banner_fyrefly_fx.png");
local u3 = AssetImages.Get("battle_particle_smoke.png");
local Color3_fromRGB_ret = Color3.fromRGB(120, 255, 209);
local Color3_fromRGB_ret2 = Color3.fromRGB(55, 255, 158);
local Color3_fromRGB_ret3 = Color3.fromRGB(83, 240, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(200, 255, 251);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 195, 89);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret6 = Color3.fromRGB(235, 212, 171);
local math_sin = math.sin;
local math_cos = math.cos;
local math_round = math.round;
local math_abs = math.abs;
local u4 = {};
local u5 = {
    hover = { { 1, -41, 3, -49, -13, -14 }, { 1, -41, 3, -49, -13, -14 }, { 1, -40, 3, -48, -13, -13 }, { 1, -40, 3, -48, -12, -12 }, { 1, -40, 3, -48, -12, -12 }, { 1, -40, 3, -47, -12, -11 }, { 1, -40, 3, -47, -11, -11 }, { 1, -41, 3, -47, -11, -11 }, { 1, -41, 3, -47, -11, -12 }, { 1, -41, 3, -47, -11, -12 }, { 1, -42, 3, -48, -11, -13 }, { 1, -42, 3, -48, -12, -14 }, { 1, -42, 3, -48, -12, -14 }, { 1, -42, 3, -49, -12, -15 }, { 1, -42, 3, -49, -13, -15 }, { 1, -41, 3, -49, -13, -15 } },
    glide = { { 5, -41, 10, -49, -24, -19 }, { 5, -41, 10, -49, -23, -18 }, { 5, -40, 10, -48, -23, -17 }, { 6, -40, 12, -48, -22, -16 }, { 6, -40, 12, -48, -21, -16 }, { 6, -40, 12, -48, -21, -15 }, { 6, -40, 12, -48, -20, -15 }, { 6, -40, 12, -48, -20, -15 }, { 6, -40, 12, -48, -20, -15 }, { 5, -41, 10, -49, -20, -16 }, { 5, -41, 10, -49, -20, -17 }, { 5, -41, 10, -49, -21, -18 }, { 5, -42, 10, -50, -21, -19 }, { 4, -42, 9, -50, -22, -20 }, { 4, -42, 9, -50, -23, -20 }, { 4, -42, 9, -50, -23, -21 }, { 4, -42, 9, -50, -24, -21 }, { 4, -42, 9, -50, -24, -21 }, { 4, -42, 9, -50, -24, -21 }, { 5, -41, 10, -49, -24, -20 } },
    boost = { { 8, -37, 18, -43, -35, -33 }, { 8, -37, 18, -43, -35, -32 }, { 8, -36, 18, -42, -35, -31 }, { 9, -35, 20, -41, -34, -30 }, { 9, -35, 20, -41, -34, -30 }, { 9, -35, 20, -41, -34, -29 }, { 9, -34, 20, -40, -33, -28 }, { 9, -34, 20, -40, -33, -27 }, { 9, -34, 20, -40, -33, -27 }, { 9, -35, 20, -41, -33, -27 }, { 8, -35, 18, -41, -33, -27 }, { 8, -35, 18, -41, -33, -28 }, { 8, -36, 18, -42, -33, -29 }, { 7, -37, 17, -43, -34, -30 }, { 7, -37, 17, -43, -34, -30 }, { 7, -37, 17, -43, -34, -31 }, { 7, -38, 17, -44, -35, -32 }, { 7, -38, 17, -44, -35, -33 }, { 7, -38, 17, -44, -35, -33 }, { 7, -37, 17, -43, -35, -33 } },
    rise = { { 1, -41, 3, -48, -12, -14 }, { 2, -39, 4, -46, -11, -15 }, { 2, -38, 4, -45, -10, -16 }, { 3, -40, 6, -47, -11, -14 }, { 3, -42, 6, -49, -13, -12 }, { 4, -43, 7, -50, -14, -13 }, { 4, -43, 8, -50, -15, -14 }, { 4, -42, 8, -49, -14, -15 } },
    dip = { { 4, -41, 8, -48, -14, -15 }, { 4, -41, 8, -48, -16, -16 }, { 5, -40, 10, -48, -18, -17 }, { 5, -39, 10, -47, -19, -17 }, { 4, -39, 8, -46, -18, -16 }, { 4, -38, 8, -45, -16, -15 }, { 3, -38, 6, -45, -14, -14 }, { 3, -38, 6, -45, -13, -14 } },
    brake = { { 3, -38, 6, -45, -12, -14 }, { 2, -37, 4, -44, -10, -15 }, { 1, -37, 2, -44, -8, -16 }, { 0, -38, 0, -45, -7, -17 }, { 0, -41, 1, -48, -8, -16 }, { 0, -43, 1, -50, -10, -15 }, { 1, -42, 3, -49, -11, -14 }, { 1, -41, 3, -48, -12, -14 } },
    fly = { { 4, -41, 8, -48, -14, -13 }, { 3, -41, 6, -48, -14, -12 }, { 3, -42, 6, -49, -13, -10 }, { 2, -42, 4, -49, -11, -9 }, { 2, -41, 4, -48, -10, -9 }, { 3, -40, 6, -47, -10, -10 }, { 4, -39, 8, -46, -13, -11 }, { 5, -39, 10, -47, -17, -13 }, { 6, -40, 12, -48, -21, -16 }, { 7, -40, 14, -48, -24, -19 }, { 7, -39, 14, -47, -25, -20 }, { 6, -38, 13, -46, -25, -19 }, { 6, -37, 12, -45, -24, -17 }, { 6, -37, 12, -45, -22, -15 }, { 5, -38, 10, -46, -19, -13 }, { 4, -39, 8, -46, -16, -11 }, { 3, -40, 6, -47, -14, -12 }, { 3, -41, 6, -48, -13, -13 } },
    punch = { { 1, -41, 3, -48, -12, -14 }, { -2, -41, -1, -48, -11, -15 }, { -4, -42, -4, -49, -10, -16 }, { -4, -43, -4, -50, -10, -16 }, { 4, -42, 7, -49, -14, -15 }, { 9, -41, 14, -49, -17, -14 }, { 8, -41, 12, -48, -18, -14 }, { 5, -40, 8, -47, -17, -14 }, { 3, -40, 5, -47, -15, -14 }, { 1, -41, 3, -48, -13, -14 } },
    palm = { { 1, -41, 3, -48, -13, -14 }, { 1, -41, 3, -48, -13, -14 }, { 1, -41, 3, -48, -13, -13 }, { 1, -41, 3, -48, -12, -12 }, { 1, -41, 3, -47, -12, -12 }, { 1, -41, 3, -47, -12, -11 }, { 1, -41, 3, -46, -11, -11 }, { 1, -41, 3, -46, -11, -11 } }
};

function u4.Pose(p6: string, p7: number) -- Line: 74
    -- upvalues: u5 (copy)
    local v8 = u5[p6] or u5.hover;
    local v9 = math.floor(p7 * #v8) + 1;

    return v8[math.clamp(v9, 1, #v8)];
end;

local function ease(p10: number, p11: number, p12: number) -- Line: 96
    local math_clamp_ret = math.clamp((p10 - p11) / (p12 - p11), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function draw(p13: table, p14: number, p15: string, p16: number, p17: number, p18: number, p19: number, p20: number, p21: number, p22: number, p23: number, p24: number, p25: number, p26, p27: boolean?, p28: boolean?) -- Line: 103
    -- upvalues: math_round (copy), CANVAS_PX (copy), Color3_new_ret (copy)
    local v29 = p25 * p13.opacity;

    if v29 < 0.025 or (p22 < 1 or p23 < 1) then
        return;
    end;

    local rotation = p13.rotation;
    local v30;

    if rotation and (rotation.angle ~= 0 and not p28) then
        v30 = p20 * rotation.c - p21 * rotation.s + rotation.dx;
        p21 = p20 * rotation.s + p21 * rotation.c + rotation.dy;
        p24 = p24 + rotation.angle;
    else
        v30 = p20;
    end;

    p13.used = p13.used + 1;
    local v31 = p13.sprites[p13.used];

    if not v31 then
        v31 = Instance.new("ImageLabel");
        v31.Name = "Plume" .. p13.used;
        v31.BackgroundTransparency = 1;
        v31.AnchorPoint = Vector2.new(0.5, 0.5);
        v31.ResampleMode = Enum.ResamplerMode.Pixelated;
        v31.Parent = p13.root;
        p13.sprites[p13.used] = v31;
    end;

    if v31.Image ~= p15 then
        v31.Image = p15;
    end;

    if p27 then
        p16 = p16 + p18;
    end;

    v31.ImageRectOffset = Vector2.new(p16, p17);

    if p27 then
        p18 = -p18;
    end;

    v31.ImageRectSize = Vector2.new(p18, p19);
    v31.Position = UDim2.fromScale(0.5 + math_round(v30) / CANVAS_PX, 0.5 + math_round(p21) / CANVAS_PX);
    v31.Size = UDim2.fromScale(math_round(p22) / CANVAS_PX, math_round(p23) / CANVAS_PX);
    v31.Rotation = p24;
    v31.ImageColor3 = p26 or Color3_new_ret;
    v31.ImageTransparency = 1 - math.min(v29, 1);
    v31.ZIndex = p14;
    v31.Visible = true;
end;

u4.Draw = draw;

function u4.Begin(p32: userdata, p33: number) -- Line: 138
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyFlight";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p32;

    return {
        used = 0,
        opacity = 1,
        last = (-1 / 0),
        turnAt = (-1 / 0),
        stopAt = (-1 / 0),
        movingAt = (-1 / 0),
        speed = 0,
        heading = 0,
        back = 64,
        heel = 70,
        power = 0,
        braking = 0,
        dash = 0,
        dashAt = (-1 / 0),
        dashDir = 1,
        sampled = 0,
        grounded = false,
        launchAt = (-1 / 0),
        launch = Vector3.new(0, 0, 0),
        pose = nil,
        facing = 0,
        burning = false,
        reduced = false,
        eidolon = 0,
        gui = p32,
        at = p33,
        root = Frame,
        sprites = {},
        rotation = {
            angle = 0,
            c = 1,
            s = 0,
            dx = 0,
            dy = 0
        },
        echoes = {}
    };
end;

function u4.Finish(p34) -- Line: 155
    p34.root:Destroy();
    table.clear(p34.sprites);
    table.clear(p34.echoes);
end;

function u4.Tilt(p35) -- Line: 161
    return not p35.rotation and 0 or p35.rotation.angle;
end;

local function bank(p36: any, p37: number, p38: string, p39: number, p40: number) -- Line: 167
    -- upvalues: FireflyFrames (copy), math_cos (copy), math_sin (copy)
    local rotation = p36.rotation;
    rotation.angle = p37;

    if p37 == 0 then
        return;
    end;

    local _, _, v41, v42 = FireflyFrames.Get("SAM", p38, p39);
    local v43 = p40 * (v41.X * 0.5 - v42.X);
    local v44 = v41.Y * 0.5 - v42.Y;
    local math_rad_ret = math.rad(p37);
    local v45 = math_cos(math_rad_ret);
    local v46 = math_sin(math_rad_ret);
    rotation.c = v45;
    rotation.s = v46;
    local v47 = v44 - v43 * rotation.s - v44 * rotation.c;
    rotation.dx = v43 - v43 * rotation.c + v44 * rotation.s;
    rotation.dy = v47;
end;

local function steer(p48: any, p49: number, p50: number, p51: string, p52: number, p53: number, p54: number, p55: number) -- Line: 180
    -- upvalues: math_abs (copy), math_sin (copy), math_cos (copy), u4 (copy), bank (copy), math_round (copy)
    local v56 = math_abs(p54);

    if p50 > 0.25 then
        p48.speed = v56;
        p48.heading = 0;
        p48.turnAt = (-1 / 0);
        p48.stopAt = (-1 / 0);
    end;

    if v56 > 55 then
        local math_sign_ret = math.sign(p54);

        if math_sign_ret == -p48.heading and p49 - p48.movingAt < 0.22 then
            p48.turnAt = p49;
        end;

        p48.heading = math_sign_ret;
        p48.movingAt = p49;
    elseif p48.speed > 65 and p48.movingAt > p48.stopAt then
        p48.stopAt = p49;
    end;

    local math_clamp_ret = math.clamp((v56 - p48.speed) / 190, -1, 1);
    p48.speed = p48.speed + (v56 - p48.speed) * (1 - math.exp(p50 * -11));
    local v57 = p49 - p48.turnAt;
    local math_clamp_ret2 = math.clamp((v57 - 0) / 0.08, 0, 1);
    local math_clamp_ret3 = math.clamp((v57 - 0.08) / 0.15000000000000002, 0, 1);
    local math_clamp_ret4 = math.clamp((v57 - 0.09) / 0.13, 0, 1);
    local math_clamp_ret5 = math.clamp((v57 - 0.22) / 0.13999999999999999, 0, 1);
    local v58 = p49 - p48.stopAt;
    local math_clamp_ret6 = math.clamp((v58 - 0) / 0.055, 0, 1);
    local math_clamp_ret7 = math.clamp((v58 - 0.07) / 0.24, 0, 1);
    local math_max_ret = math.max(math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2), math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) - math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2));

    if p51 == "brake" then
        local v59 = math_sin(3.141592653589793 * p52);
        math_max_ret = math.max(math_max_ret, v59);
    end;

    local math_clamp_ret8 = math.clamp((v56 - 16) / 254, 0, 1);
    local v60 = math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2);
    local math_clamp_ret9 = math.clamp(p55 / 280, -1, 1);
    local math_max_ret2 = math.max(v60, p48.dash);
    local v61 = 66 - math_max_ret2 * 45 + math_clamp_ret9 * 13;

    if p51 == "fly" then
        v61 = v61 + math_cos(p52 * 3.141592653589793 * 2) * 12;
    end;

    if p51 == "punch" then
        v61 = math.min(v61, 30);
    end;

    local v62 = math_max_ret * (1 - p48.dash);
    p48.braking = v62;
    local math_clamp_ret10 = math.clamp(v61 - (p51 ~= "boost" and 0 or math_max_ret2) * 25 - math_clamp_ret * 5, -8, 84);
    local math_clamp_ret11 = math.clamp(v61 + 6 + math_clamp_ret9 * 5 - math_max_ret2 * 10, 8, 92);
    p48.back = p48.back + (math_clamp_ret10 + (77 - math_clamp_ret10) * v62 - p48.back) * (1 - math.exp(p50 * -29));
    p48.heel = p48.heel + (math_clamp_ret11 + (96 - math_clamp_ret11) * v62 - p48.heel) * (1 - math.exp(p50 * -17));
    local math_max_ret3 = math.max(math_clamp_ret9, 0);
    local math_max_ret4 = math.max(math_max_ret2, 0.75 * v62, math_max_ret3);
    p48.power = p48.power + (math_max_ret4 - p48.power) * (1 - math.exp(p50 * -17));
    local v63 = math.clamp(math_clamp_ret * 11 + v60 * 4 - math_clamp_ret9 * 7 - 12 * v62 + (math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2)) * 7 + 3 * p48.dash, -16, 13) * p53;
    local v64 = u4.Tilt(p48) + (v63 - u4.Tilt(p48)) * (1 - math.exp(p50 * -23));
    bank(p48, math_round((p51 == "punch" or p51 == "palm") and 0 or v64), p51, p52, p53);
end;

function u4.Jets(p65: table, p66: table, p67: number, p68: number, p69: number?, p70: any, p71: number?) -- Line: 231
    -- upvalues: Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), math_sin (copy), math_cos (copy), draw (copy), u1 (copy), Color3_fromRGB_ret2 (copy), u2 (copy)
    local v72 = p69 ~= nil;
    local v73 = not p70 and (p71 or 0) or p70.power;
    local v74 = not p70 and 0 or p70.dash;
    local v75;

    if p69 then
        v75 = Color3_fromRGB_ret:Lerp(Color3_new_ret, p69);
    else
        v75 = Color3_fromRGB_ret3;
    end;

    local v76;

    if p69 then
        v76 = Color3_new_ret:Lerp(Color3_fromRGB_ret5, p69);
    else
        v76 = Color3_fromRGB_ret4;
    end;

    local v77;

    if v72 then
        if p70 == nil then
            v77 = false;
        else
            v77 = p70.eidolon >= 2;
        end;
    else
        v77 = v72;
    end;

    for i = 0, 1 do
        local v78 = i == 0;
        local v79;

        if v78 then
            v79 = p66[1] - 12;
        else
            v79 = p66[5];
        end;

        local v80 = p68 * v79;
        local v81;

        if v78 then
            v81 = p66[2] + 3;
        else
            v81 = p66[6];
        end;

        local v82;

        if p70 then
            if v78 then
                v82 = p70.back;
            else
                v82 = p70.heel;
            end;
        else
            v82 = 65 - (v78 and 65 or 49) * v73;
        end;

        local v83 = p67 * (v78 and 23 or 17) + i * 1.7;
        local v84 = v82 + math_sin(v83) * 2;
        local math_rad_ret = math.rad(v84);
        local v85 = -p68 * math_cos(math_rad_ret);
        local v86 = math_sin(math_rad_ret);
        local v87 = math.floor(v83) % 4;
        local v88;

        if v78 then
            v88 = 38 + 36 * v73 + 29 * v74;
        else
            v88 = 21 + 21 * v73 + 18 * v74;
        end;

        local v89;

        if v78 then
            v89 = 19 + 7 * v73 + 9 * v74;
        else
            v89 = 11 + 4 * v73 + 6 * v74;
        end;

        if v72 then
            v88 = v88 + (v78 and 12 or 7);
            v89 = v89 + (v78 and 6 or 4);

            if v77 then
                local v90 = v88 * (1.3 + v73 * 0.4);
                draw(p65, 57, u1, v87 * 64, 512, 64, 64, v80 + v85 * v90 * 0.52, v81 + v86 * v90 * 0.52, v90, v89 * 1.13, -p68 * v84, 0.9, Color3_fromRGB_ret2);
                v88 = v88 * 1.14;
            end;
        end;

        local v91 = v88 + math_sin(v83 * 1.17) * 2;
        local v92 = v91 * 0.38;

        if v72 then
            draw(p65, 61, u1, v87 * 64, 512, 64, 64, v80 + v85 * v92, v81 + v86 * v92, v91, v89, -p68 * v84, 0.98, v75);
            draw(p65, 62, u2, v87 * 48 + 168, 226, 48, 20, v80 + v85 * v92, v81 + v86 * v92, v91, v89 * 0.8, -p68 * v84, 0.98, v76);
        else
            local v93 = -p68 * (90 + v84);
            draw(p65, 61, u2, v87 * 24 + 68, 226, 24, 32, v80 + v85 * v92, v81 + v86 * v92, v89, v91, v93, 0.92, v75);
            draw(p65, 62, u2, v87 * 24 + 68, 232, 24, 24, v80 + v85 * v92 * 0.78, v81 + v86 * v92 * 0.78, v89 * 0.56, v91 * 0.74, v93, 0.98, v76);
        end;

        local _ = i;

        for i2 = 0, 1 do
            local v94 = (v83 * 0.13 + i2 * 0.5) % 1;
            local v95 = (i2 == 0 and -1 or 1) * (v89 * 0.16 + v94 * 4);
            local v96 = v91 * (v94 * 0.6 + 0.38);
            draw(p65, 58, u1, 75, 236, 40, 9, v80 + v85 * v96 - v86 * v95, v81 + v86 * v96 + v85 * v95, v91 * (0.54 - v94 * 0.24), 4 + 3 * v73, -p68 * v84 + i2 * 180, (0.26 + 0.23 * v73) * math_sin(3.141592653589793 * v94), v76);
            local _ = i2;
        end;
    end;
end;

local function vanes(p97: any, p98: table, p99: number) -- Line: 295
    -- upvalues: math_cos (copy), math_sin (copy), draw (copy), u1 (copy), Color3_fromRGB_ret4 (copy)
    local braking = p97.braking;

    if braking < 0.04 then
        return;
    end;

    for i = -1, 1, 2 do
        local v100 = 57 - 39 * braking;
        local math_rad_ret = math.rad(v100);
        local v101 = 10 + 8 * braking;
        draw(p97, 60, u1, 22, 389, 38, 30, p99 * p98[1] + i * (6 + v101 * math_cos(math_rad_ret)), p98[2] - v101 * math_sin(math_rad_ret), v101 * 1.65, v101 * 1.3, i * (38 - v100), braking, Color3_fromRGB_ret4, i < 0);
        local _ = i;
    end;
end;

local function dust(p102: any, p103: number, p104: vector, p105: number, p106: number, p107: number) -- Line: 311
    -- upvalues: math_abs (copy), draw (copy), u3 (copy), Color3_fromRGB_ret6 (copy), u1 (copy), Color3_fromRGB_ret4 (copy)
    local v108 = (p102.launch.X - p104.X) / p105 - p106;
    local v109 = (p104.Y - p102.launch.Y) / p105 + 16 - p107;

    if math_abs(v108) > 140 or math_abs(v109) > 162 then
        return;
    end;

    for i = -1, 1, 2 do
        local v110 = i;

        for i2 = 0, 1 do
            local v111 = (p103 - i2 * 0.046) / 0.32;
            local v112;

            if v111 < 0 or v111 >= 1 then
                v112 = i2;
            else
                local math_floor_ret = math.floor(v111 * 4);
                local math_min_ret = math.min(3, math_floor_ret);
                local v113 = v111 * 8 + 10;
                draw(p102, 55, u3, math_min_ret % 2 * 64, math.floor(math_min_ret / 2) * 64, 64, 64, v108 + v110 * ((i2 == 0 and 38 or 23) * (1 - (1 - v111) ^ 3) + 3), v109 - 3 - v111 * 6, v113 * 1.56, v113, v110 * 12 * v111, (1 - v111 * v111) * 0.71, Color3_fromRGB_ret6, v110 < 0, true);
                v112 = i2;
            end;
        end;
    end;

    local math_clamp_ret = math.clamp((p103 - 0) / 0.26, 0, 1);
    local v114 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    draw(p102, 56, u1, 75, 236, 40, 9, v108, v109 - 2, v114 * 71 + 19, 6, 0, (1 - v114) * 0.81, Color3_fromRGB_ret4, false, true);
end;

local function afterimages(p115: any, p116: number, p117: vector, p118: number, p119: number, p120: number, p121: string, p122: number, p123: number) -- Line: 332
    -- upvalues: FireflyFrames (copy), u4 (copy), math_abs (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), draw (copy), u1 (copy), Color3_new_ret (copy)
    local v124 = p116 - p115.dashAt;
    local v125 = math.floor(v124 / 0.052) + 1;

    if p115.sampled < v125 and v125 <= 3 then
        local v126, v127, v128, v129 = FireflyFrames.Get("SAM", p121, p122);
        p115.echoes[v125] = {
            at = p116,
            position = p117,
            image = v126,
            uv = v127,
            size = v128,
            center = Vector2.new(p119 + p123 * (v128.X * 0.5 - v129.X), p120 + v128.Y * 0.5 - v129.Y),
            angle = u4.Tilt(p115),
            dir = p123
        };
        p115.sampled = v125;
    end;

    for i, v in p115.echoes do
        local v130 = (p116 - v.at) / 0.172;

        if v130 < 1 then
            local v131 = (v.position.X - p117.X) / p118;
            local v132 = (p117.Y - v.position.Y) / p118;

            if math_abs(v131) <= 135 and math_abs(v132) <= 111 then
                local v133 = (math_abs(v131) - 4) / 13;
                local math_clamp_ret = math.clamp(v133, 0, 1);
                local v134;

                if p115.burning and i == 2 then
                    v134 = Color3_fromRGB_ret5;
                else
                    v134 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, 1 - v130);
                end;

                draw(p115, 54, v.image, v.uv.X, v.uv.Y, v.size.X, v.size.Y, v131 + v.center.X - p119, v132 + v.center.Y - p120, v.size.X, v.size.Y, v.angle, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.52 * (1 - v130 * v130), v134, v.dir < 0, true);
            end;
        end;
    end;

    local math_clamp_ret = math.clamp((v124 - 0) / 0.22, 0, 1);
    local v135 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v136;

    if p115.burning then
        v136 = Color3_new_ret;
    else
        v136 = Color3_fromRGB_ret3;
    end;

    draw(p115, 57, u1, 384, 448, 64, 64, -p115.dashDir * (v135 * 42 + 12), -36, v135 * 13 + 15, v135 * 49 + 37, -9 * p115.dashDir, (1 - v135) * 0.89, v136, false, true);
end;

local function extraWings(p137: any, p138: table, p139: number, p140: number, p141: string) -- Line: 369
    -- upvalues: math_sin (copy), math_cos (copy), draw (copy), u1 (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), u2 (copy)
    local v142 = p139 * p138[1];
    local v143 = p138[2];
    local v144 = p137.reduced and 0 or p137.power;
    local v145 = p137.reduced and 0 or math_sin(p140 * 3.141592653589793 * 1.25 - 0.9);
    local v146;

    if p137.reduced then
        v146 = 1;
    else
        local math_clamp_ret = math.clamp((p140 - 0) / 0.22, 0, 1);
        v146 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    end;

    local v147 = p137.eidolon >= 6;

    for i = -1, 1, 2 do
        local v148 = v142 + i * 5 - p139 * v144 * 10;
        local v149 = i == p139;
        local v150 = i;

        for i2 = 0, 1 do
            local v151;

            if v149 then
                v151 = v144 * (118 - i2 * 32);
            else
                v151 = -v144 * (i2 * 12 + 13);
            end;

            local v152 = i2 * 20 + 23 + v145 * 4 + (1 - v146) * 32 + v151;
            local math_rad_ret = math.rad(v152);
            local v153 = (v147 and 46 or 40) * (1 - i2 * 0.23) * v146;
            local v154 = v150 * math_cos(math_rad_ret) * v153 * 0.55;
            local v155 = math_sin(math_rad_ret) * v153 * 0.55;
            local v156 = (0.96 - i2 * 0.19) * (not v149 and 1 or 1 - 0.34 * v144);
            local v157;

            if v147 then
                v157 = Color3_new_ret;
            else
                v157 = Color3_fromRGB_ret;
            end;

            draw(p137, 58, u1, 64, 384, 64, 64, v148 + v154, v143 + 3 + v155, v153, v153, v150 * (v152 + 45), v156, v157, v150 < 0);
            local v158;

            if i2 == 0 then
                local v159;

                if v147 then
                    v159 = Color3_fromRGB_ret5;
                else
                    v159 = Color3_fromRGB_ret4;
                end;

                draw(p137, 59, u1, 256, 448, 64, 64, v148 + v154 * 2, v143 + 3 + v155 * 2, 17, 17, v150 * v152, v146 * v156, v159);
                v158 = i2;
            else
                v158 = i2;
            end;
        end;
    end;

    if not v147 then
        return;
    end;

    local v160 = p141 == "boost" and 54 or 0;
    local v161 = p137.reduced and 0.65 or math_cos(p140 * 3.141592653589793 * 2.5) * 0.34 + 0.58;
    draw(p137, 68, u2, 190, 233, 23, 6, p139 * p138[3], p138[4], 10, 2, p139 * 40, 1, Color3_new_ret);
    draw(p137, 68, u2, 190, 233, 23, 6, v142 - p139 * 2, v143 + 1, 11, 2, p139 * (38 - v160), 1, Color3_new_ret);
    draw(p137, 68, u2, 190, 233, 23, 6, v142 + p139 * 3, v143 + 3, 8, 2, p139 * (-65 - v160), 1, Color3_new_ret);
    draw(p137, 69, u1, 256, 448, 64, 64, v142 + p139, v143 + 3, 21, 21, 45, v161, Color3_new_ret);
    draw(p137, 68, u1, 256, 448, 64, 64, p139 * p138[5], p138[6], 17, 17, 0, 1 - v161 * 0.5, Color3_fromRGB_ret5);
end;

function u4.Step(p162: any, p163: number, p164: number, p165: number, p166: number, p167: string, p168: number, p169: number, p170: number, p171: boolean, p172: number?, p173: boolean?, p174: boolean?, p175: number?, p176: number?) -- Line: 405
    -- upvalues: u4 (copy), math_round (copy), CANVAS_PX (copy), math_abs (copy), steer (copy), bank (copy), vanes (copy), dust (copy), afterimages (copy), extraWings (copy)
    local v177 = u4.Pose(p167, p168);
    local v178 = p163 - p162.last;
    local v179 = p173 == true;
    local v180 = p174 == true;
    local v181 = p172 or (-1 / 0);
    local v182;

    if p162.dashAt < v181 and v181 <= p163 then
        v182 = p163 - v181 < 0.32;
    else
        v182 = false;
    end;

    p162.root.Position = UDim2.fromScale(math_round(p166) / CANVAS_PX, math_round(p165) / CANVAS_PX);

    if not (p175 or (v182 or (v178 >= 0.03125 or (v177 ~= p162.pose or (p164 ~= p162.facing or (p162.grounded ~= v180 or (p162.burning ~= v179 or (p162.reduced ~= p171 or p162.eidolon ~= (p176 or 0))))))))) then
        return;
    end;

    p162.eidolon = p176 or 0;
    p162.pose = v177;
    p162.last = p163;
    p162.facing = p164;
    p162.burning = v179;
    p162.reduced = p171;
    local used = p162.used;
    p162.used = 0;

    if v182 then
        p162.dashAt = v181;
        p162.dashDir = p164;
        p162.sampled = 0;
        table.clear(p162.echoes);
    end;

    local v183 = p163 - p162.dashAt;

    if p171 then
        p162.rotation.angle = 0;
        p162.launchAt = (-1 / 0);
        p162.dash = 0;
        p162.power = 0;
        p162.braking = 0;
        p162.speed = math_abs(p169);
        p162.heading = 0;
        p162.sampled = 3;
        p162.turnAt = (-1 / 0);
        p162.stopAt = (-1 / 0);
        table.clear(p162.echoes);
    else
        local math_clamp_ret = math.clamp((v183 - 0.1) / 0.18000000000000002, 0, 1);
        p162.dash = 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
        steer(p162, p163, v178, p167, p168, p164, p169, p170);

        if p175 then
            bank(p162, math_round(p175), p167, p168, p164);
            p162.back = -4;
            p162.heel = 8;
            p162.power = 1;
        end;

        if not v179 then
            u4.Jets(p162, v177, p163 - p162.at, p164, nil, p162);
            vanes(p162, v177, p164);
        end;

        local v184 = not v180 and p162.grounded;

        if v184 then
            if p170 > 20 then
                v184 = v178 < 0.15;
            else
                v184 = false;
            end;
        end;

        if v184 or (v180 or (p163 - p162.launchAt < 0.37 or v183 < 0.32)) then
            local gui = p162.gui;
            local v185;

            if gui:IsA("BillboardGui") then
                v185 = gui.Adornee;
            else
                v185 = nil;
            end;

            local v186 = gui.Size.X.Scale / CANVAS_PX;

            if v185 and (v185:IsA("BasePart") and v186 > 0) then
                local v187 = v185.Position + gui.StudsOffsetWorldSpace;

                if v180 then
                    p162.launch = v187;
                elseif v184 then
                    p162.launchAt = p163;
                end;

                if p163 - p162.launchAt < 0.37 then
                    dust(p162, p163 - p162.launchAt, v187, v186, p166, p165);
                end;

                if v183 < 0.32 then
                    afterimages(p162, p163, v187, v186, p166, p165, p167, p168, p164);
                end;
            end;
        end;
    end;

    if v179 and p162.eidolon >= 4 then
        extraWings(p162, v177, p164, p163 - p162.at, p167);
    end;

    p162.grounded = v180;

    for i = p162.used + 1, used do
        p162.sprites[i].Visible = false;
        local _ = i;
    end;
end;

return u4;