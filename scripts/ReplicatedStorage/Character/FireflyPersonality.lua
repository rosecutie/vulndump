-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = script.Parent.Parent.Shared;
local FireflyFrames = require(Shared.FireflyFrames);
local TileIndex = require(Shared.TileIndex);
local TileMath = require(Shared.TileMath);
local AssetImages = require(Shared.AssetImages);
local CANVAS_PX = require(script.Parent.TopianRig).CANVAS_PX;
local u1 = FireflyFrames.Get("Firefly", "idle", 0);
local u2 = AssetImages.Get("battle_vfx_anim.png");
local u3 = AssetImages.Get("tiles_page1.png");
local math_sin = math.sin;
local math_round = math.round;
local v4 = {};
local u5 = {
    Hair = 2.08,
    Light = 2.86,
    Snack = 3.52,
    Wave = 1.92,
    Gaze = 2.76,
    Rest = 5.8,
    Sleep = 6.8
};
local u6 = { "Light", "Hair", "Snack", "Hair", "Rest", "Light", "Sleep" };

function v4.New(p7: userdata, p8: number) -- Line: 37
    return {
        count = 0,
        dir = 1,
        name = "",
        seen = 0,
        index = 0,
        gui = p7,
        layers = {},
        at = p8,
        nextAt = p8 + 5,
        surveyAt = p8 + 2.8,
        waveAt = p8,
        gazeAt = p8
    };
end;

function v4.Destroy(p9: table) -- Line: 44
    for _, v in p9.layers do
        v:Destroy();
    end;

    table.clear(p9.layers);
end;

local function ease(p10: number, p11: number, p12: number) -- Line: 49
    local math_clamp_ret = math.clamp((p10 - p11) / (p12 - p11), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function part(p13: table, p14: number, p15: string, p16: number, p17: number, p18: number, p19: number, p20: number, p21: number, p22: number?, p23: number?, p24: number?, p25: number?) -- Line: 54
    -- upvalues: math_round (copy), CANVAS_PX (copy)
    if p25 and p25 <= 0.03 then
        return;
    end;

    p13.count = p13.count + 1;
    local v26 = p13.layers[p13.count];

    if not v26 then
        v26 = Instance.new("ImageLabel");
        v26.Name = "FireflyDetail" .. p13.count;
        v26.AnchorPoint = Vector2.new(0.5, 0.5);
        v26.BackgroundTransparency = 1;
        v26.ResampleMode = Enum.ResamplerMode.Pixelated;
        v26.Parent = p13.gui;
        p13.layers[p13.count] = v26;
    end;

    if v26.Image ~= p15 then
        v26.Image = p15;
    end;

    local dir = p13.dir;
    local v27 = math_round(p23 or p18);
    local v28 = math_round(p24 or p19);
    local v29 = math_round(p20 * dir - v27 / 2);
    local v30 = math_round(p21 + 16 - v28 / 2);

    if dir < 0 then
        p16 = p16 + p18;
    end;

    v26.ImageRectOffset = Vector2.new(p16, p17);
    v26.ImageRectSize = Vector2.new(p18 * dir, p19);
    v26.Position = UDim2.fromScale(0.5 + (v29 + v27 / 2) / CANVAS_PX, 0.5 + (v30 + v28 / 2) / CANVAS_PX);
    v26.Size = UDim2.fromScale(v27 / CANVAS_PX, v28 / CANVAS_PX);
    v26.Rotation = dir * (p22 or 0);
    v26.ImageTransparency = 1 - (p25 or 1);
    v26.ZIndex = p14;
    v26.Visible = true;
end;

local function glint(p31: table, p32: number, p33: number, p34: number, p35: number, p36: number) -- Line: 82
    -- upvalues: part (copy), u2 (copy)
    part(p31, 70, u2, 256, 448, 64, 64, p32, p33, p36, p34, p34, p35);
end;

local function sleeve(p37: table, p38: number, p39: number, p40: number, p41: number) -- Line: 89
    -- upvalues: part (copy), u1 (copy)
    local v42 = p40 - p38;
    local v43 = p41 - p39;
    local math_atan2_ret = math.atan2(v43, v42);
    local v44 = math.deg(math_atan2_ret) - 90;
    local v45 = math.sqrt(v42 * v42 + v43 * v43) + 3;
    part(p37, 65, u1, 230, 654, 5, 7, (p38 + p40) / 2, (p39 + p41) / 2, v44 - 17, 5, (math.max(5, v45)));
end;

local function arm(p46: table, p47: number, p48: number, p49: number, p50: number, p51: number) -- Line: 96
    -- upvalues: sleeve (copy), part (copy), u1 (copy), math_sin (copy)
    sleeve(p46, 6, -43, p47, p48);
    sleeve(p46, p47, p48, p49, p50);
    local math_rad_ret = math.rad(p51);
    part(p46, 68, u1, 251, 660, 8, 5, p49 + math.cos(math_rad_ret) * 2, p50 + math_sin(math_rad_ret) * 2, p51);
end;

local function portrait(p52: table, p53: number, p54: number, p55: boolean) -- Line: 103
    -- upvalues: part (copy), u1 (copy)
    part(p52, 67, u1, p55 and 240 or 0, 0, 30, 24, p53 * 0.13 + -1, p54 + -58, p53);
end;

local function standing(p56: table, p57: number, p58: number, p59: boolean) -- Line: 109
    -- upvalues: part (copy), u1 (copy)
    part(p56, 64, u1, 0, 43, 30, 28, -1, -13);
    part(p56, 66, u1, 224, 647, 22, 14, -4, -40);
    part(p56, 66, u1, 224, 661, 25, 8, -2.5, -29);
    part(p56, 67, u1, p59 and 240 or 0, 0, 30, 24, p57 * 0.13 + -1, p58 + -58, p57);
end;

local function light(p60: table, p61: number) -- Line: 116
    -- upvalues: FireflyFrames (copy), part (copy), u1 (copy), math_sin (copy), u2 (copy)
    local math_clamp_ret = math.clamp((p61 - 0) / 0.68, 0, 1);
    local math_clamp_ret2 = math.clamp((p61 - 2.08) / 0.7799999999999998, 0, 1);
    local v62 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local _, v63, v64, v65 = FireflyFrames.Get("Firefly", "palm", v62);
    part(p60, 64, u1, v63.X, v63.Y, v64.X, v64.Y, v64.X / 2 - v65.X, v64.Y / 2 - v65.Y);
    local v66 = (1 - v62) ^ 2;
    local v67 = math_sin(p61 * 13) * 0.5 + 0.5;
    local v68 = v67 * 9 + 13;
    part(p60, 70, u2, 256, 448, 64, 64, v66 * 17 + 21, -39 - v66 * 13, p61 * 90, v68, v68, v62 * 0.62);

    for i = 1, 3 do
        local v69 = (p61 * 0.69 + i / 3) % 1;
        local v70 = math_sin(i * 4 + p61 * 3) * (v69 * 5 + 6) + 22;
        local v71 = i + 7;
        local v72 = v62 * math_sin(3.141592653589793 * v69);
        part(p60, 70, u2, 256, 448, 64, 64, v70, -40 - v69 * 18, i * 45, v71, v71, v72);
        local _ = i;
    end;
end;

local function wave(p73: table, p74: number) -- Line: 131
    -- upvalues: math_sin (copy), standing (copy), arm (copy)
    local math_clamp_ret = math.clamp((p74 - 0.16) / 0.42999999999999994, 0, 1);
    local math_clamp_ret2 = math.clamp((p74 - 1.39) / 0.4700000000000002, 0, 1);
    local v75 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local v76 = math_sin((p74 - 0.58) * 13) * v75;
    local math_clamp_ret3 = math.clamp((p74 - 0.02) / 0.17, 0, 1);
    local math_clamp_ret4 = math.clamp((p74 - 0.22) / 0.29000000000000004, 0, 1);
    local v77 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local v78;

    if v77 > 0.79 then
        v78 = true;
    elseif p74 > 1.5 then
        v78 = p74 < 1.63;
    else
        v78 = false;
    end;

    standing(p73, v77 * 7 - v75 * 6, v77 * 2, v78);
    arm(p73, v75 * 5 + 8, -36 - v75 * 4, (v76 * 4 + 6) * v75 + 10, -31 - v75 * 18, v75 * -82 + v76 * 24);
end;

local function hair(p79: table, p80: number) -- Line: 139
    -- upvalues: standing (copy), part (copy), u1 (copy), arm (copy), math_sin (copy), u2 (copy)
    local math_clamp_ret = math.clamp((p80 - 0.1) / 0.56, 0, 1);
    local math_clamp_ret2 = math.clamp((p80 - 1.31) / 0.6299999999999999, 0, 1);
    local v81 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((p80 - 0.62) / 0.6, 0, 1);
    local math_clamp_ret4 = math.clamp((p80 - 1.4) / 0.4700000000000002, 0, 1);
    local v82 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local math_clamp_ret5 = math.clamp((p80 - 0.34) / 0.5900000000000001, 0, 1);
    local math_clamp_ret6 = math.clamp((p80 - 1.1) / 0.8499999999999999, 0, 1);
    local v83 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2);
    local v84;

    if p80 > 0.68 then
        v84 = p80 < 1;
    else
        v84 = false;
    end;

    standing(p79, v83 * -8 + v82 * 5, v83, v84);
    local math_clamp_ret7 = math.clamp((p80 - 0.58) / 0.59, 0, 1);
    local math_clamp_ret8 = math.clamp((p80 - 1.23) / 0.74, 0, 1);
    local v85 = math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2);
    part(p79, 62, u1, 0, 364, 19, 12, -8 - v85 * 7, -50 - v85 * 3, v85 * 21 + -25, 18, 12, v85);
    arm(p79, v81 * 5 + 8 + v82 * 3, -36 - v81 * 9, 10 - v81 + v82 * 6, -31 - v81 * 21 + v82 * 5, v81 * -105 + v82 * 28);
    local math_clamp_ret9 = math.clamp((p80 - 0.73) / 0.5800000000000001, 0, 1);
    local v86 = math_sin(3.141592653589793 * (math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2))) * 0.83;
    part(p79, 70, u2, 256, 448, 64, 64, 7 - v83, -62, p80 * 120, 14, 14, v86);
end;

local function snack(p87: table, p88: number) -- Line: 152
    -- upvalues: math_sin (copy), standing (copy), arm (copy), part (copy), u3 (copy)
    local math_clamp_ret = math.clamp((p88 - 0) / 0.39, 0, 1);
    local math_clamp_ret2 = math.clamp((p88 - 2.98) / 0.5, 0, 1);
    local v89 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((p88 - 0.5) / 0.38, 0, 1);
    local math_clamp_ret4 = math.clamp((p88 - 1.17) / 0.3900000000000001, 0, 1);
    local math_clamp_ret5 = math.clamp((p88 - 1.99) / 0.30999999999999983, 0, 1);
    local math_clamp_ret6 = math.clamp((p88 - 2.61) / 0.33000000000000007, 0, 1);
    local v90 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) + (math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2));
    local v91 = math_sin(p88 * 20);
    local math_clamp_ret7 = math.clamp((p88 - 1) / 0.18999999999999995, 0, 1);
    local math_clamp_ret8 = math.clamp((p88 - 1.64) / 0.25, 0, 1);
    local math_clamp_ret9 = math.clamp((p88 - 2.55) / 0.18000000000000016, 0, 1);
    local math_clamp_ret10 = math.clamp((p88 - 3) / 0.29000000000000004, 0, 1);
    local v92;

    if v90 > 0.89 then
        v92 = true;
    elseif p88 > 3.05 then
        v92 = p88 < 3.2;
    else
        v92 = false;
    end;

    standing(p87, v89 * 5 - v90 * 7, v89 + v91 * (math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2) + math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2) - math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2)), v92);
    local v93 = v89 * 4 + 10 - v90 * 4;
    local v94 = -31 - v89 * 5 - v90 * 11;
    arm(p87, v89 * 3 + 9 + v90 * 3, -36 - v89 * 2 - v90 * 2, v93, v94, v89 * -20 - v90 * 82);
    local math_clamp_ret11 = math.clamp((p88 - 1) / 0.1399999999999999, 0, 1);
    local math_clamp_ret12 = math.clamp((p88 - 2.44) / 0.14000000000000012, 0, 1);
    local v95 = 14 - math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2) * 5 - math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2) * 4;
    local math_clamp_ret13 = math.clamp((p88 - 2.52) / 0.14000000000000012, 0, 1);
    part(p87, 69, u3, 480, 992, 32, 22, v93 + 3 - v90 * 3, v94 - 5, -12 - v90 * 10, v95, v95 * 0.72, v89 * (1 - math_clamp_ret13 * math_clamp_ret13 * (3 - math_clamp_ret13 * 2)));

    for i = 0, 3 do
        local v96 = (p88 - (p88 < 2 and 1 or 2.45) - i * 0.041) / 0.45;
        local v97;

        if v96 <= 0 or v96 >= 1 then
            v97 = i;
        else
            part(p87, 70, u3, i + 492, 998, 3, 3, (i * 3 + 3) * v96 + 10, -49 - math_sin(3.141592653589793 * v96) * 6 + v96 * 21 * v96, v96 * 230, i % 2 + 2, 2, 1 - v96 * v96);
            v97 = i;
        end;
    end;
end;

local function gaze(p98: table, p99: number) -- Line: 174
    -- upvalues: standing (copy), part (copy), u1 (copy), sleeve (copy), math_sin (copy), u2 (copy)
    local math_clamp_ret = math.clamp((p99 - 0.13) / 0.66, 0, 1);
    local math_clamp_ret2 = math.clamp((p99 - 2.03) / 0.6600000000000001, 0, 1);
    local v100 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local v101;

    if p99 > 1.6 then
        v101 = p99 < 1.8;
    else
        v101 = false;
    end;

    standing(p98, v100 * 11, v100 * 2, v101);
    local v102 = v100 + 9;
    local v103 = v100 * 3 + 10;
    local v104 = -31 - v100;
    local v105 = v102 - 6;
    local math_atan2_ret = math.atan2(7, v105);
    local v106 = math.deg(math_atan2_ret) - 90;
    local v107 = math.sqrt(v105 * v105 + 49) + 3;
    part(p98, 65, u1, 230, 654, 5, 7, (v102 + 6) / 2, -39.5, v106 - 17, 5, (math.max(5, v107)));
    sleeve(p98, v102, -36, v103, v104);
    part(p98, 68, u1, 251, 660, 8, 5, v103 + 1.9562952014676114, v104 + -0.4158233816355187, -12);

    for i = 1, 3 do
        part(p98, 70, u2, 256, 448, 64, 64, i * 6 + 20, math_sin(i + p99 * 3) * 2 + -5, 45, 11, 11, v100 * math_sin((p99 * 0.9 + i / 3) % 1 * 3.141592653589793) * 0.8);
        local _ = i;
    end;
end;

local function seated(p108: table, p109: number, p110: boolean, p111: boolean, p112: boolean, p113: number) -- Line: 184
    -- upvalues: math_sin (copy), part (copy), u1 (copy)
    local v114 = p110 and -18 or p113 * 14 + -21;
    local v115 = p112 and 0 or math_sin(p109 * 2.6);
    local v116;

    if p111 then
        v116 = p111;
    else
        v116 = not p112 and (p109 + 0.6) % 3.2 < 0.16;
    end;

    for i = 0, 1 do
        local v117 = v114 + i;
        local v118 = i * 4 + 6 + p113 * 3;
        local v119;

        if p110 then
            v119 = i * 17 + -14 + v115 * 6;
        else
            v119 = p113 * -89 + i * 4;
        end;

        local math_rad_ret = math.rad(v119);
        part(p108, i + 61, u1, 10, 44, 6, 11, v118 - 6, v117, -83, 7, 15);
        part(p108, i + 62, u1, 5, 53, 11, 18, v118 - math_sin(math_rad_ret) * 8, v117 + math.cos(math_rad_ret) * 8, v119);
        local _ = i;
    end;

    local v120 = p111 and 3 or 0;
    part(p108, 64, u1, 0, 21, 30, 23, -1, v114 - 9);
    part(p108, 65, u1, v116 and 240 or 0, 0, 30, 24, v120 - 1, v114 - 30 + v120 + v115 * 0.68, v120 * 4 + 3);
end;

local function bed(p121: table, p122: number, p123: boolean) -- Line: 204
    -- upvalues: math_sin (copy), part (copy), u1 (copy)
    part(p121, 64, u1, 240, 0, 30, 71, 1, (p123 and 0 or math_sin(p122 * 2.4) * 0.65) + -20, -90, 23, 57);
end;

local function surroundings(p124: table, p125: userdata, p126: number, p127: number) -- Line: 212
    -- upvalues: Players (copy), TileMath (copy), TileIndex (copy)
    local Adornee = p124.gui.Adornee;

    if not (Adornee and Adornee:IsA("BasePart")) then
        return nil, p127;
    end;

    local Position = Adornee.Position;

    if p124.waveAt <= p126 then
        local Attribute = p125:GetAttribute("WorldName");

        for _, v in Players:GetPlayers() do
            local Character = v.Character;

            if Character and (Character ~= p125 and (Character:GetAttribute("FireflyForm") == "Firefly" and Character:GetAttribute("WorldName") == Attribute)) then
                local PrimaryPart = Character.PrimaryPart;

                if PrimaryPart then
                    local v128 = PrimaryPart.Position - Position;

                    if math.abs(v128.X) > 1 and (math.abs(v128.Y) < 4 and v128.Magnitude <= 13) then
                        local v129 = "Wave";

                        if v128.X < 0 then
                            return v129, -1;
                        end;

                        return v129, 1;
                    end;
                end;
            end;
        end;
    end;

    if p124.gazeAt <= p126 then
        local v130, v131 = TileMath.WorldToGrid(Position);

        for _, v in { p127, -p127 } do
            local v132 = v;

            for i = 1, 2 do
                local v133 = v130 + v132 * i;

                if TileIndex.At("Water", v133, v131 - 1) and not TileIndex.At("Foreground", v133, v131 - 1) then
                    return "Gaze", v132;
                end;

                local _ = i;
            end;
        end;
    end;

    return nil, p127;
end;

local function choose(p134: table, p135: userdata, p136: number, p137: number, p138: boolean) -- Line: 244
    -- upvalues: u5 (copy), surroundings (copy), u6 (copy)
    local Attribute = p135:GetAttribute("FireflyMomentAt");

    if typeof(Attribute) == "number" and (p134.seen < Attribute and Attribute <= p136) then
        local Attribute2 = p135:GetAttribute("FireflyMoment");

        if typeof(Attribute2) == "string" and u5[Attribute2] then
            p134.seen = Attribute;

            if p138 and p136 - Attribute < 0.55 then
                p134.name = Attribute2;
                p134.at = Attribute;
                p134.dir = p137;
            end;
        end;
    end;

    if p138 then
        if p134.name ~= "" and p136 - p134.at >= u5[p134.name] then
            local v139 = p136 + 7.5 + p134.index % 4;
            p134.name = "";
            p134.nextAt = v139;
            p134.surveyAt = p136 + 5;
        end;

        if p134.name ~= "" then
            return;
        end;

        if p134.surveyAt <= p136 then
            p134.surveyAt = p136 + 2.2;
            local v140, v141 = surroundings(p134, p135, p136, p137);

            if v140 then
                if v140 == "Wave" then
                    p134.waveAt = p136 + 50;
                else
                    p134.gazeAt = p136 + 46;
                end;

                p134.name = v140;
                p134.at = p136;
                p134.dir = v141;

                return;
            end;
        end;

        if p134.nextAt <= p136 then
            p134.index = p134.index % #u6 + 1;
            p134.name = u6[p134.index];
            p134.at = p136;
            p134.dir = p137;
        end;

        return;
    end;

    p134.name = "";
    p134.nextAt = p136 + 5;
    p134.surveyAt = p136 + 2.8;
end;

function v4.Step(p142: table, p143: userdata, p144: number, p145: number, p146: boolean, p147: string?, p148: boolean) -- Line: 280
    -- upvalues: choose (copy), math_sin (copy), part (copy), u1 (copy), seated (copy), light (copy), hair (copy), wave (copy), snack (copy), gaze (copy), u5 (copy), FireflyFrames (copy)
    if p146 then
        if p147 == nil then
            p146 = not p148;
        else
            p146 = false;
        end;
    end;

    choose(p142, p143, p144, p145, p146);
    local count = p142.count;
    p142.count = 0;

    if p147 then
        p142.dir = p145;

        if p147 == "Bed" then
            part(p142, 64, u1, 240, 0, 30, 71, 1, (p148 and 0 or math_sin(p144 * 2.4) * 0.65) + -20, -90, 23, 57);
        else
            seated(p142, p144, true, false, p148, 1);
        end;
    elseif p142.name ~= "" then
        local v149 = p144 - p142.at;

        if p142.name == "Light" then
            light(p142, v149);
        elseif p142.name == "Hair" then
            hair(p142, v149);
        elseif p142.name == "Wave" then
            wave(p142, v149);
        elseif p142.name == "Snack" then
            snack(p142, v149);
        elseif p142.name == "Gaze" then
            gaze(p142, v149);
        else
            local math_min_ret = math.min(v149, u5[p142.name] - v149);

            if math_min_ret < 0.29 then
                local Get = FireflyFrames.Get;
                local math_clamp_ret = math.clamp((math_min_ret - 0) / 0.29, 0, 1);
                local _, v150, v151, v152 = Get("Firefly", "land", 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.74);
                part(p142, 64, u1, v150.X, v150.Y, v151.X, v151.Y, v151.X / 2 - v152.X, v151.Y / 2 - v152.Y);
            else
                local v153;

                if p142.name == "Sleep" then
                    v153 = math_min_ret > 0.81;
                else
                    v153 = false;
                end;

                local math_clamp_ret = math.clamp((math_min_ret - 0.29) / 0.27999999999999997, 0, 1);
                seated(p142, v149, false, v153, false, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
            end;
        end;
    end;

    for i = p142.count + 1, count do
        p142.layers[i].Visible = false;
        local _ = i;
    end;

    local v154;

    if p142.count > 0 then
        v154 = p142.layers[1].IsLoaded;
    else
        v154 = false;
    end;

    return v154;
end;

return v4;