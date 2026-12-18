-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local FireflyFrames = require(Shared.FireflyFrames);
local GameAudio = require(Shared.GameAudio);
local CANVAS_PX = require(script.Parent.TopianRig).CANVAS_PX;
local u1 = AssetImages.Get("banner_fyrefly_fx.png");
local u2 = AssetImages.Get("battle_vfx_anim.png");
local u3 = AssetImages.Get("firefly_henshin.png");
local u4 = AssetImages.Get("sam_wings_triple_fx_8f.png");
local u5 = AssetImages.Get("sam_wings_particles.png");
local u6 = FireflyFrames.Get("SAM", "hover", 0);
local math_round = math.round;
local math_sin = math.sin;
local math_cos = math.cos;
local u7 = {};
local u8 = {
    Sword = {
        Firefly = {
            cut = 0.36,
            duration = 0.94,
            beat = 0.36,
            cue = "TitleFirstLight",
            gain = 0.82,
            pitch = 1.16
        },
        SAM = {
            cut = 0.26,
            duration = 1.02,
            beat = 0.38,
            cue = "BattleAirRelease",
            gain = 0.6,
            pitch = 1.31
        }
    },
    Firefly = {
        Sword = {
            cut = 0.54,
            duration = 0.88,
            beat = 0.65,
            cue = "TitleFirstLight",
            gain = 0.68,
            pitch = 1.32
        },
        SAM = {
            cut = 0,
            duration = 1.52,
            beat = 0.78,
            cue = "BattleAirRelease",
            gain = 0.68,
            pitch = 1.16
        }
    },
    SAM = {
        Firefly = {
            cut = 0.34,
            duration = 1.24,
            beat = 0.34,
            cue = "TitleFirstLight",
            gain = 0.78,
            pitch = 0.94
        },
        Sword = {
            cut = 0.46,
            duration = 0.86,
            beat = 0.46,
            cue = "BattleAirRelease",
            gain = 0.48,
            pitch = 0.9
        }
    }
};
local u9 = false;

function u7.Warm() -- Line: 52
    -- upvalues: u9 (ref), u6 (copy), u1 (copy), u2 (copy), u3 (copy), u4 (copy), u5 (copy), ContentProvider (copy)
    if u9 then
        return;
    end;

    u9 = true;
    task.defer(function() -- Line: 55
        -- upvalues: u6 (ref), u1 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref), ContentProvider (ref), u9 (ref)
        local u10 = {};

        for _, v in {
            u6,
            u1,
            u2,
            u3,
            u4,
            u5
        } do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Image = v;
            table.insert(u10, ImageLabel);
        end;

        local success = pcall(function() -- Line: 63
            -- upvalues: ContentProvider (ref), u10 (copy)
            ContentProvider:PreloadAsync(u10);
        end);

        for _, v in u10 do
            v:Destroy();
        end;

        if not success then
            u9 = false;
        end;
    end);
end;

function u7.Begin(p11: userdata, p12: number, p13: string, p14: string) -- Line: 69
    -- upvalues: u7 (copy), u8 (copy)
    u7.Warm();
    local Frame = Instance.new("Frame");
    Frame.Name = "FireflyMetamorphosis";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = p11;

    return {
        used = 0,
        ignited = false,
        root = Frame,
        at = p12,
        from = p13,
        to = p14,
        clock = u8[p13][p14],
        sprites = {},
        nameOffset = p13 == "SAM" and 64 or 36
    };
end;

function u7.Body(p15: table, p16: number) -- Line: 82
    if p15.from == "Sword" then
        return p16 - p15.at >= p15.clock.cut;
    end;

    return p15.to ~= "Sword" and true or p16 - p15.at < p15.clock.cut;
end;

function u7.Finish(p17: table) -- Line: 88
    p17.root:Destroy();
end;

local function ramp(p18: number, p19: number, p20: number) -- Line: 92
    return math.clamp((p18 - p19) / (p20 - p19), 0, 1);
end;

local function smooth(p21: number, p22: number, p23: number) -- Line: 96
    local math_clamp_ret = math.clamp((p21 - p22) / (p23 - p22), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function sprite(p24: table, p25: number, p26: string, p27: number, p28: number, p29: number, p30: number, p31: number, p32: number, p33: number, p34: number, p35: number, p36: number?) -- Line: 103
    -- upvalues: math_round (copy), CANVAS_PX (copy)
    if p35 < 0.025 or (p33 < 1 or p34 < 1) then
        return;
    end;

    p24.used = p24.used + 1;
    local v37 = p24.sprites[p24.used];

    if not v37 then
        v37 = Instance.new("ImageLabel");
        v37.Name = "Ember" .. p24.used;
        v37.AnchorPoint = Vector2.new(0.5, 0.5);
        v37.BackgroundTransparency = 1;
        v37.ResampleMode = Enum.ResamplerMode.Pixelated;
        v37.Parent = p24.root;
        p24.sprites[p24.used] = v37;
    end;

    if v37.Image ~= p26 then
        v37.Image = p26;
    end;

    v37.ImageRectOffset = Vector2.new(p27, p28);
    v37.ImageRectSize = Vector2.new(p29, p30);
    v37.Position = UDim2.fromScale(0.5 + math_round(p31) / CANVAS_PX, 0.5 + math_round(p32) / CANVAS_PX);
    v37.Size = UDim2.fromScale(math_round(p33) / CANVAS_PX, math_round(p34) / CANVAS_PX);
    v37.Rotation = p36 or 0;
    v37.ImageTransparency = 1 - math.clamp(p35, 0, 1);
    v37.ZIndex = p25;
    v37.Visible = true;
end;

local function body(p38: userdata, p39: string, p40: string, p41: number, p42: number, p43: number, p44: number, p45: boolean) -- Line: 131
    -- upvalues: FireflyFrames (copy), math_round (copy), CANVAS_PX (copy)
    local _, v46, v47, v48 = FireflyFrames.Get(p39, p40, p41);
    local v49 = math_round(p43) - v48.Y;
    local v50 = math_round(p44) - v49;
    local math_clamp_ret = math.clamp(v50, 0, v47.Y);
    local v51 = p45 and 0 or math_clamp_ret;

    if not p45 then
        math_clamp_ret = v47.Y - math_clamp_ret;
    end;

    p38.Visible = math_clamp_ret > 0;

    if math_clamp_ret <= 0 then
        return;
    end;

    local v52;

    if p42 < 0 then
        v52 = v48.X - v47.X;
    else
        v52 = -v48.X;
    end;

    p38.ImageRectOffset = v46 + Vector2.new(p42 >= 0 and 0 or v47.X, v51);
    p38.ImageRectSize = Vector2.new(p42 * v47.X, math_clamp_ret);
    p38.Size = UDim2.fromScale(v47.X / CANVAS_PX, math_clamp_ret / CANVAS_PX);
    p38.Position = UDim2.fromScale(0.5 + v52 / CANVAS_PX, 0.5 + (v49 + v51) / CANVAS_PX);
end;

local function kindle(p53: table, p54: number, p55: number, p56: number) -- Line: 147
    -- upvalues: math_sin (copy), sprite (copy), u3 (copy), u1 (copy), u2 (copy)
    local math_clamp_ret = math.clamp((p54 - 0) / 0.22, 0, 1);
    local v57 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p54 - 0.24) / 0.22999999999999998, 0, 1);
    local v58 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local v59 = p55 * ((1 - v57) * 24 + 22 - v58 * 20);
    local v60 = p56 - 39 - (1 - v57) * 16 - math_sin(3.141592653589793 * v58) * 10;
    local v61 = math.floor(p54 * 24) % 4;
    local math_clamp_ret3 = math.clamp((p54 - 0.39) / 0.14, 0, 1);
    local v62 = 1 - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
    local math_clamp_ret4 = math.clamp((p54 - 0.12) / 0.21000000000000002, 0, 1);
    local v63 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) * 18 + 13;
    local math_clamp_ret5 = math.clamp((p54 - 0.15) / 0.11000000000000001, 0, 1);
    sprite(p53, 65, u3, v61 * 48, 0, 48, 48, v59, v60, v63, v63, math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * v62);
    sprite(p53, 66, u1, v61 * 16, 226, 16, 16, v59, v60, 18, 18, 1 - v58);
    sprite(p53, 67, u2, 256, 448, 64, 64, v59, v60, v58 * 26 + 12, v58 * 26 + 12, v62);
end;

local function reactor(p64: table, p65: number, p66: number) -- Line: 161
    -- upvalues: sprite (copy), u1 (copy), math_cos (copy), math_sin (copy)
    local math_clamp_ret = math.clamp((p65 - 0.19) / 0.31, 0, 1);
    local v67 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p65 - 0.54) / 0.22999999999999998, 0, 1);
    local v68 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local v69 = math.floor(p65 * 18) % 8;
    local v70 = v67 * 86 + 38 - v68 * 65;
    sprite(p64, 59, u1, v69 % 4 * 128, math.floor(v69 / 4) * 112, 128, 112, 0, p66, v70, v70 * 0.875, v67 * 0.78 * (1 - v68));

    for i = 0, 11 do
        local v71 = i % 6 * 0.033 + 0.04;
        local math_clamp_ret3 = math.clamp((p65 - v71) / (i % 6 * 0.022 + 0.66 - v71), 0, 1);
        local v72;

        if math_clamp_ret3 <= 0 or math_clamp_ret3 >= 1 then
            v72 = i;
        else
            local v73 = math_clamp_ret3 * 3.141592653589793 * 2.25 + (i < 6 and 0 or 3.141592653589793);
            local v74 = math_cos(v73) * (43 - math_clamp_ret3 * 33);
            local v75 = p66 + 30 - math_clamp_ret3 * 68 + math_sin(v73) * 6;
            local v76 = math_sin(3.141592653589793 * math_clamp_ret3) ^ 0.5;
            local v77 = math_sin(v73) > 0 and 66 or 60;

            if i % 3 == 0 then
                sprite(p64, v77, u1, math.floor(p65 * 22 + i) % 4 * 16, 226, 16, 16, v74, v75, 14, 14, v76);
                v72 = i;
            else
                sprite(p64, v77, u1, 76, 24, 5, 5, v74, v75, 5, 5, v76);
                v72 = i;
            end;
        end;
    end;
end;

local function forge(p78: table, p79: number, p80: number) -- Line: 185
    -- upvalues: math_sin (copy), sprite (copy), u1 (copy), u2 (copy)
    local v81 = math_sin(math.clamp((p79 - 0.42) / 0.36000000000000004, 0, 1) * 3.141592653589793);
    local v82 = math.floor(p79 * 26) % 4;

    for _, v in { -1, 1 } do
        sprite(p78, 68, u1, v82 * 48 + 168, 226, 48, 20, v * 15, p80, v81 * 25 + 27, 12, v81 ^ 0.4, v == 1 and 180 or 0);
        local v83 = v;

        for i = 0, 2 do
            local v84 = i * 0.09 + 0.34;
            local math_clamp_ret = math.clamp((p79 - v84) / (i * 0.09 + 0.53 - v84), 0, 1);
            local v85;

            if math_clamp_ret <= 0 or math_clamp_ret >= 1 then
                v85 = i;
            else
                sprite(p78, 63, u1, v82 * 48 + 168, 226, 48, 20, v83 * ((1 - math_clamp_ret * math_clamp_ret) * 62 + 9), p80 - 12 + i * 7, 28, 11, math_sin(math_clamp_ret * 3.141592653589793) ^ 0.5, (v83 == 1 and 180 or 0) - v83 * (18 - i * 15));
                v85 = i;
            end;
        end;
    end;

    sprite(p78, 69, u2, 256, 448, 64, 64, 0, p80, 32, 23, v81);
end;

local function exhaust(p86: table, p87: number, p88: number, p89: number) -- Line: 204
    -- upvalues: sprite (copy), u4 (copy)
    if p87 < 0.76 then
        sprite(p86, 62, u4, 0, 0, 1, 1, 0, p88, 1, 1, 1);

        return;
    end;

    local v90 = math.clamp((p87 - 0.76) / 0.48, 0, 1) * 8;
    local math_floor_ret = math.floor(v90);
    local math_min_ret = math.min(7, math_floor_ret);
    local v91 = math.floor(math_min_ret / 4) * 192;
    local math_clamp_ret = math.clamp((p87 - 0.75) / 0.06999999999999995, 0, 1);
    local math_clamp_ret2 = math.clamp((p87 - 1.14) / 0.1200000000000001, 0, 1);
    sprite(p86, 62, u4, math_min_ret % 4 * 192, v91, 192, 192, 0, p88 - 4, 168, (p89 - p88 + 2) * 2, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)));
end;

local function ignite(p92: table, p93: number, p94: number, p95: number, p96: number) -- Line: 218
    -- upvalues: sprite (copy), u2 (copy), math_cos (copy), math_sin (copy), u1 (copy), u5 (copy)
    local math_clamp_ret = math.clamp((p93 - 0.7) / 0.5800000000000001, 0, 1);
    local v97 = 1 - (1 - math_clamp_ret) ^ 4;
    local v98 = v97 * 39 + 33;
    local v99 = math_clamp_ret < 0.12 and 0 or (math_clamp_ret < 0.25 and 1 or (math_clamp_ret < 0.72 and 2 or 3));
    local math_clamp_ret2 = math.clamp((p93 - 0.9) / 0.23999999999999988, 0, 1);
    local v100 = (1 - v97) * -22 + math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 13;
    local math_rad_ret = math.rad(v100);

    for _, v in { -1, 1 } do
        local v101 = v * (v98 * 0.5 * math_cos(math_rad_ret) + 6);
        local v102 = p94 + v98 * 0.5 * math_sin(math_rad_ret);
        local math_clamp_ret3 = math.clamp((p93 - 0.7) / 0.1100000000000001, 0, 1);
        local math_clamp_ret4 = math.clamp((p93 - 1.01) / 0.27, 0, 1);
        sprite(p92, 61, u2, v99 * 64 + (v < 0 and 0 or 35), 448, 29, 64, v101, v102, v98, v98 * 1.62, math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 0.87 * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)), v100 * v);
    end;

    local v103 = math.clamp((p93 - 0.69) / 0.27, 0, 1) * 2 - 1;
    local v104 = 1 - math.abs(v103);
    sprite(p92, 68, u2, 256, 448, 64, 64, p95 * 8, p94 - 13, 55, 22, v104);
    local math_clamp_ret3 = math.clamp((p93 - 0.63) / 0.29000000000000004, 0, 1);
    local math_floor_ret = math.floor(math_clamp_ret3 * 8);
    sprite(p92, 62, u2, math.min(7, math_floor_ret) * 64, 320, 64, 64, 0, p96 - 12, math_clamp_ret3 * 148 + 42, math_clamp_ret3 * 23 + 16, 1 - math_clamp_ret3);

    for i = 0, 15 do
        local v105 = i % 2 == 0 and -1 or 1;
        local v106 = i % 5 * 0.021 + 0.755;
        local math_clamp_ret4 = math.clamp((p93 - v106) / (1.52 - i % 4 * 0.042 - v106), 0, 1);
        local v107;

        if math_clamp_ret4 <= 0 or math_clamp_ret4 >= 1 then
            v107 = i;
        else
            local v108 = (math.floor(i / 2) - 4) * 0.3;
            local v109 = (i % 3 * 12 + 45) * (1 - (1 - math_clamp_ret4) ^ 3) + 12;
            local v110 = v105 * (math_cos(v108) * v109 + math_sin(math_clamp_ret4 * 7 + i) * 3);
            local v111 = p94 + math_sin(v108) * v109 + math_clamp_ret4 * math_clamp_ret4 * 22;
            local math_clamp_ret5 = math.clamp((math_clamp_ret4 - 0) / 0.1, 0, 1);
            local math_clamp_ret6 = math.clamp((math_clamp_ret4 - 0.46) / 0.54, 0, 1);
            local v112 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2));
            local v113 = math_clamp_ret4 < 0.22 and 63 or 65;

            if i % 3 == 0 then
                sprite(p92, v113, u1, math.floor(p93 * 23 + i) % 4 * 16, 226, 16, 16, v110, v111, 15 - math_clamp_ret4 * 5, 15 - math_clamp_ret4 * 5, v112, v105 * 20);
                v107 = i;
            elseif math_clamp_ret4 < 0.46 then
                local v114 = 25 - math_clamp_ret4 * 16;
                sprite(p92, v113, u5, i % 5 * 32, 0, 32, 32, v110, v111, v114, v114, v112, v105 * (math_clamp_ret4 * 145 - 25));
                v107 = i;
            else
                local v115 = math_cos(i * 10 + math_clamp_ret4 * 24) * 7 + 20;
                sprite(p92, 65, u5, (i % 2 + 5) * 32, 0, 32, 32, v110, v111, v115, v115, v112);
                v107 = i;
            end;
        end;
    end;
end;

local function launch(p116: table, p117: number, p118: number, p119: number, p120: number, p121: userdata, p122: userdata, p123: string, p124: number) -- Line: 265
    -- upvalues: math_round (copy), body (copy), exhaust (copy), kindle (copy), reactor (copy), forge (copy), ignite (copy)
    local math_clamp_ret = math.clamp((p117 - 0.99) / 0.29000000000000004, 0, 1);
    local v125 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p117 - 0.23) / 0.35, 0, 1);
    local math_clamp_ret3 = math.clamp((p117 - 0.77) / 0.20999999999999996, 0, 1);
    local math_clamp_ret4 = math.clamp((p117 - 0.2) / 0.46, 0, 1);
    p116.nameOffset = math_round(math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) * 28) + 36;
    local v126 = p119 - (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 18 + math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 12);
    local v127 = (v126 - 6) * (1 - v125) + (p119 - p120) * v125;
    local math_clamp_ret5 = math.clamp((p117 - 0.42) / 0.36000000000000004, 0, 1);
    local v128 = v126 + 2 - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * 76;
    local v129 = v127 - 34;

    if p117 < 0.26 then
        body(p121, "Firefly", "palm", math.clamp((p117 - 0) / 0.21, 0, 1), p118, v126, v128, true);
    else
        local math_clamp_ret6 = math.clamp((p117 - 0.26) / 0.36, 0, 1);
        body(p121, "Firefly", "jump", math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) * 0.56 + 0.26, p118, v126, v128, true);
    end;

    if p117 < 0.97 then
        local math_clamp_ret6 = math.clamp((p117 - 0.56) / 0.4099999999999999, 0, 1);
        body(p122, "SAM", "rise", math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2), p118, v127, v128, false);
    elseif p117 < 1.2 then
        body(p122, "SAM", "brake", math.clamp((p117 - 0.97) / 0.22999999999999998, 0, 1), p118, v127, v128, false);
    else
        body(p122, "SAM", p123, p124, p118, v127, v128, false);
    end;

    if p117 < 1.26 then
        exhaust(p116, p117, v129, p119);
    end;

    if p117 < 0.53 then
        kindle(p116, p117, p118, v126);
    end;

    if p117 < 0.78 then
        reactor(p116, p117, v129);
    end;

    if p117 > 0.34 and p117 < 0.78 then
        forge(p116, p117, v128);
    end;

    if p117 > 0.63 then
        ignite(p116, p117, v129, p118, p119);
    end;
end;

local function gleam(p130: table, p131: number, p132: number, p133: number, p134: number, p135: number) -- Line: 293
    -- upvalues: sprite (copy), u2 (copy)
    sprite(p130, 68, u2, 256, 448, 64, 64, p131, p132, p133, p133, p134, p135);
end;

local function shed(p136: table, p137: number, p138: number, p139: number) -- Line: 300
    -- upvalues: FireflyFrames (copy), sprite (copy), u5 (copy), u2 (copy)
    local v140, v141, v142, v143 = FireflyFrames.Get("SAM", "palm", 1);

    for i = 0, 8 do
        local math_floor_ret = math.floor(i / 3);
        local v144 = i % 3;
        local v145 = math_floor_ret ~= 2 and 19 or v142.Y - 38;
        local v146 = v144 * 14 + 7 - v143.X;
        local v147 = math_floor_ret * 19 + v145 * 0.5 - v143.Y;
        local v148 = v146 < 0 and -1 or 1;
        local math_clamp_ret = math.clamp((p137 - 0) / (i % 4 * 0.074 + 0.51 - 0), 0, 1);
        local v149 = 1 - (1 - math_clamp_ret) ^ 3;
        local v150 = p138 * (v146 + v148 * (i % 4 * 6 + 29) * v149);
        local v151 = p139 + v147 + (math_floor_ret * 13 - 27) * v149 + math_clamp_ret * 23 * math_clamp_ret;
        local v152 = p138 * v148 * math_clamp_ret * (math_floor_ret * 17 + 92);
        local v153 = v141.X + v144 * 14 + (p138 < 0 and 14 or 0);
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.03) / 0.49, 0, 1);
        local v154 = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
        sprite(p136, 65, v140, v153, v141.Y + math_floor_ret * 19, p138 * 14, v145, v150, v151, v154 * 14, v145 * v154, v154, v152);
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0) / 0.13, 0, 1);
        local math_clamp_ret4 = math.clamp((math_clamp_ret - 0.37) / 0.63, 0, 1);
        local v155 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2));
        sprite(p136, 66, u5, i % 5 * 32, 0, 32, 32, v150, v151, 27 - math_clamp_ret * 18, 27 - math_clamp_ret * 18, v155, v152);
        local v156 = 19 - math_clamp_ret * 11;
        sprite(p136, 68, u2, 256, 448, 64, 64, v150, v151, v156, v156, v155, -v152);
        local _ = i;
    end;
end;

local function descend(p157: table, p158: number, p159: number, p160: number, p161: userdata, p162: userdata, p163: string, p164: number) -- Line: 321
    -- upvalues: math_round (copy), body (copy), shed (copy), sprite (copy), u2 (copy)
    local cut = p157.clock.cut;
    local math_clamp_ret = math.clamp((p158 - cut) / (0.95 - cut), 0, 1);
    local v165 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p158 - 0) / 0.25, 0, 1);
    local v166 = p160 - 19 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 5 + v165 * 24;
    p157.nameOffset = 64 - math_round(v165 * 28);

    if p158 < 0.11 then
        body(p162, "SAM", "brake", math.clamp((p158 - 0) / 0.11, 0, 1) * 0.65 + 0.35, p159, v166, p160, true);
    elseif p158 < cut then
        body(p162, "SAM", "palm", math.clamp((p158 - 0.11) / 0.2, 0, 1), p159, v166, p160, true);
    else
        if p158 < 1.08 then
            body(p161, "Firefly", "palm", 1 - math.clamp((p158 - 0.84) / 0.2400000000000001, 0, 1), p159, v166, p160, true);
        else
            body(p161, "Firefly", p163, p164, p159, p160, p160, true);
        end;

        if p158 < 1.08 then
            shed(p157, p158 - cut, p159, p160 - 24);
        end;

        local math_clamp_ret3 = math.clamp((p158 - cut) / (0.69 - cut), 0, 1);
        local math_floor_ret = math.floor(math_clamp_ret3 * 8);
        sprite(p157, 62, u2, math.min(7, math_floor_ret) * 64, 320, 64, 64, 0, v166 - 33, math_clamp_ret3 * 98 + 38, math_clamp_ret3 * 72 + 29, (1 - math_clamp_ret3) * 0.9);
    end;

    local math_clamp_ret3 = math.clamp((p158 - 0.22) / (cut - 0.22), 0, 1);
    local math_clamp_ret4 = math.clamp((p158 - cut) / (0.76 - cut), 0, 1);
    local v167 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2));
    local v168 = v167 * 25 + 15;
    sprite(p157, 68, u2, 256, 448, 64, 64, p159 * 21, v166 - 39, v168, v168, v167, p158 * 130);
end;

local function unfurl(p169: table, p170: number, p171: number, p172: number, p173: userdata, p174: string, p175: number) -- Line: 348
    -- upvalues: body (copy), math_cos (copy), math_sin (copy), sprite (copy), u2 (copy), u5 (copy)
    if p169.clock.cut <= p170 then
        if p170 < 0.78 then
            body(p173, "Firefly", "palm", 1 - math.clamp((p170 - 0.57) / 0.21000000000000008, 0, 1), p171, p172, p172, true);
        else
            body(p173, "Firefly", p174, p175, p171, p172, p172, true);
        end;
    end;

    for i = 0, 12 do
        local math_clamp_ret = math.clamp((p170 - i * 0.019 - 0) / (p169.clock.cut - 0), 0, 1);
        local v176;

        if math_clamp_ret <= 0 or math_clamp_ret >= 1 then
            v176 = i;
        else
            local v177 = math_clamp_ret * 2 * 3.141592653589793;
            local v178 = p171 * (math_cos(v177) * (math_clamp_ret * 4 + 17) + math_sin(v177) * 40);
            local v179 = p172 - 11 - math_clamp_ret * 28 - math_sin(math_clamp_ret * 3.141592653589793) * 42 + math_sin(v177) * 5;
            local v180 = math_cos(v177) < 0 and 60 or 67;
            local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.09, 0, 1);
            local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.81) / 0.18999999999999995, 0, 1);
            local v181 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2));

            if i == 0 then
                local v182 = math_cos(p170 * 24);
                sprite(p169, v180, u2, 128, 448, 64, 64, v178, v179, math.abs(v182) * 24 + 9, 27, v181, p171 * math_sin(v177) * 33);
                sprite(p169, v180, u2, 256, 448, 64, 64, v178, v179, 18, 18, v181);
                v176 = i;
            else
                local v183 = 14 - i * 0.65;
                sprite(p169, v180, u5, (i % 2 + 5) * 32, 0, 32, 32, v178, v179, v183, v183, v181, i * 30);
                v176 = i;
            end;
        end;
    end;

    local math_clamp_ret = math.clamp((p170 - 0.18) / 0.22000000000000003, 0, 1);
    local v184 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v185 = v184 * 100 + 50;
    local v186 = math.floor(v184 * 2) * 64;
    local math_clamp_ret2 = math.clamp((p170 - 0.42) / 0.39000000000000007, 0, 1);
    sprite(p169, 61, u2, v186, 448, 64, 64, 0, p172 - 36, v185, v185 * 0.84, v184 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)));
    local math_clamp_ret3 = math.clamp((p170 - 0.3) / 0.07, 0, 1);
    local math_clamp_ret4 = math.clamp((p170 - 0.42) / 0.15999999999999998, 0, 1);
    sprite(p169, 68, u2, 256, 448, 64, 64, p171 * 21, p172 - 39, 38, 38, math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (1 - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)), p170 * 160);
    local math_clamp_ret5 = math.clamp((p170 - 0.42) / (p169.clock.duration - 0.42), 0, 1);
    sprite(p169, 62, u2, 192, 448, 64, 64, 0, p172 - 39 - math_clamp_ret5 * 18, 154, 115, (math_sin(3.141592653589793 * math_clamp_ret5)));
end;

local function returnLight(p187: table, p188: number, p189: number, p190: number, p191: userdata) -- Line: 385
    -- upvalues: body (copy), math_sin (copy), sprite (copy), u2 (copy)
    local cut = p187.clock.cut;

    if p188 < cut then
        local math_clamp_ret = math.clamp((p188 - 0.27) / (cut - 0.27), 0, 1);
        local v192 = p190 + 1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 48;
        body(p191, "Firefly", "palm", math.clamp((p188 - 0) / 0.23, 0, 1), p189, p190, v192, true);
        local v193 = math_sin(3.141592653589793 * math.clamp((p188 - 0.27) / (cut - 0.27), 0, 1));
        sprite(p187, 67, u2, 256, 448, 64, 64, p189 * 2, v192, 77, 28, v193);
    end;

    local math_clamp_ret = math.clamp((p188 - cut) / (0.72 - cut), 0, 1);
    local v194 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v195 = p189 * (21 - v194 * 4 + math_sin(3.141592653589793 * v194) * 10);
    local v196 = p190 - 39 + v194 * 28;

    for i = 0, 17 do
        local v197 = i % 7 * 0.034 + 0.27;
        local math_clamp_ret2 = math.clamp((p188 - v197) / (i % 5 * 0.011 + 0.67 - v197), 0, 1);
        local v198;

        if math_clamp_ret2 <= 0 or math_clamp_ret2 >= 1 then
            v198 = i;
        else
            local v199 = math_sin(3.141592653589793 * math_clamp_ret2);
            local math_clamp_ret3 = math.clamp((v197 - 0.27) / (cut - 0.27), 0, 1);
            local v200 = i % 4 * 3 + 9;
            sprite(p187, 68, u2, 256, 448, 64, 64, p189 * ((i % 2 == 0 and 1 or -1) * (i % 4 * 3 + 5 + v199 * 26)) * (1 - math_clamp_ret2) + v195 * math_clamp_ret2, (p190 - (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 48 + v199 * 18)) * (1 - math_clamp_ret2) + v196 * math_clamp_ret2, v200, v200, v199 ^ 0.5, math_clamp_ret2 * 100 + i * 11);
            v198 = i;
        end;
    end;

    local math_clamp_ret2 = math.clamp((p188 - 0.17) / 0.12999999999999998, 0, 1);
    local math_clamp_ret3 = math.clamp((p188 - 0.71) / (p187.clock.duration - 0.71), 0, 1);
    local v201 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2));
    local v202 = math_sin(3.141592653589793 * v194) * 24 + 24;
    sprite(p187, 68, u2, 256, 448, 64, 64, v195, v196, v202, v202, v201, v194 * 180);
    local math_clamp_ret4 = math.clamp((p188 - 0.27) / 0.22999999999999998, 0, 1);
    sprite(p187, 67, u2, 128, 448, 64, 64, v195, v196, 37 - v194 * 31, 30 - v194 * 20, v201 * (math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)), p189 * 16);
end;

local function core(p203: table, p204: number, p205: number, p206: number, p207: number, p208: number, p209: number) -- Line: 416
    -- upvalues: sprite (copy), u1 (copy), math_cos (copy), math_sin (copy), u2 (copy)
    local v210 = math.floor(p204 * 22) % 8;
    local v211 = p208 * 114 + 18;
    sprite(p203, 61, u1, v210 % 4 * 128, math.floor(v210 / 4) * 112, 128, 112, p206, p207, v211, v211 * 0.875, p209, p205 * (1 - p208) * 90);

    for i = 0, 5 do
        local v212 = i * 60 + p205 * (1 - p208) * 110;
        local v213 = p208 * 49 + 5;
        sprite(p203, 66, u1, v210 % 4 * 48 + 168, 226, 48, 20, p206 + math_cos((math.rad(v212))) * v213, p207 + math_sin((math.rad(v212))) * v213 * 0.77, p208 * 25 + 17, 11, p209, v212);
        local _ = i;
    end;

    local v214 = p208 * 23 + 33;
    sprite(p203, 68, u2, 256, 448, 64, 64, p206, p207, v214, v214, p209, p208 * 145);
end;

local function deploy(p215: table, p216: number, p217: number, p218: number, p219: number, p220: userdata, p221: string, p222: number) -- Line: 431
    -- upvalues: math_round (copy), body (copy), exhaust (copy), core (copy), ignite (copy)
    local cut = p215.clock.cut;
    local math_clamp_ret = math.clamp((p216 - 0.02) / (cut - 0.02), 0, 1);
    local v223 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p216 - 0.56) / 0.29999999999999993, 0, 1);
    local math_clamp_ret3 = math.clamp((p216 - cut) / (0.56 - cut), 0, 1);
    local v224 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 23 + 9;
    local v225 = p218 - v224 - (p219 - v224) * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
    local v226 = v225 - 34;
    p215.nameOffset = math_round(v223 * 28) + 36;

    if cut <= p216 then
        if p216 < 0.56 then
            body(p220, "SAM", "rise", math.clamp((p216 - cut) / (0.56 - cut), 0, 1), p217, v225, p218, true);
        elseif p216 < 0.78 then
            body(p220, "SAM", "brake", math.clamp((p216 - 0.56) / 0.21999999999999997, 0, 1), p217, v225, p218, true);
        else
            body(p220, "SAM", p221, p222, p217, v225, p218, true);
        end;
    end;

    local v227 = (p216 - p215.clock.beat) * 0.74 / (p215.clock.duration - p215.clock.beat) + 0.78;

    if v227 < 1.26 then
        exhaust(p215, v227, v226, p218);
    end;

    if p216 < 0.46 then
        local math_clamp_ret4 = math.clamp((p216 - 0) / 0.09, 0, 1);
        local math_clamp_ret5 = math.clamp((p216 - cut) / (0.46 - cut), 0, 1);
        core(p215, p216, p217, p217 * 17 * (1 - v223), (p218 - 11) * (1 - v223) + v226 * v223, v223, math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) * (1 - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2)));
    end;

    if v227 > 0.63 then
        ignite(p215, v227, v226, p217, p218);
    end;
end;

local function fold(p228: table, p229: number, p230: number, p231: number, p232: userdata) -- Line: 459
    -- upvalues: body (copy), core (copy), sprite (copy), u2 (copy), math_sin (copy)
    local cut = p228.clock.cut;
    local math_clamp_ret = math.clamp((p229 - 0.22) / 0.45000000000000007, 0, 1);
    local v233 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local math_clamp_ret2 = math.clamp((p229 - 0) / 0.17, 0, 1);
    local v234 = p231 - 19 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 4 + v233 * 16;

    if p229 < cut then
        body(p232, "SAM", "brake", math.clamp((p229 - 0) / 0.31, 0, 1), p230, v234, p231, true);
    end;

    local v235 = p230 * 17 * v233;
    local v236 = (v234 - 34) * (1 - v233) + (p231 - 11) * v233;
    local math_clamp_ret3 = math.clamp((p229 - 0) / 0.16, 0, 1);
    local math_clamp_ret4 = math.clamp((p229 - 0) / 0.17, 0, 1);
    local math_clamp_ret5 = math.clamp((p229 - 0.64) / (p228.clock.duration - 0.64), 0, 1);
    core(p228, p229, p230, v235, v236, (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 0.39 + 0.61) * (1 - v233), math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) * (1 - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2)));
    local math_floor_ret = math.floor((1 - v233) * 8);
    local math_min_ret = math.min(7, math_floor_ret);
    local v237 = (1 - v233) * 89 + 28;
    sprite(p228, 67, u2, math_min_ret * 64, 320, 64, 64, v235, v236, v237, v237 * 0.92, (math_sin(3.141592653589793 * v233)));
    local math_clamp_ret6 = math.clamp((p229 - 0.65) / (p228.clock.duration - 0.65), 0, 1);
    local v238 = 28 - math_clamp_ret6 * 11;
    sprite(p228, 68, u2, 256, 448, 64, 64, v235 + p230 * 24 * math_clamp_ret6, v236 - math_clamp_ret6 * 8, v238, v238, math_sin(3.141592653589793 * math_clamp_ret6), math_clamp_ret6 * 180);
end;

function u7.Step(p239: table, p240: number, p241: number, p242: number, p243: number, p244: userdata, p245: userdata, p246: string, p247: number) -- Line: 477
    -- upvalues: GameAudio (copy), deploy (copy), unfurl (copy), fold (copy), returnLight (copy), launch (copy), descend (copy)
    local math_max_ret = math.max(0, p240 - p239.at);
    local clock = p239.clock;

    if clock.duration <= math_max_ret then
        return false;
    end;

    if clock.beat <= math_max_ret and not p239.ignited then
        p239.ignited = true;
        local Parent = p239.root.Parent;
        local v248;

        if Parent and Parent:IsA("BillboardGui") then
            v248 = Parent.Adornee;
        else
            v248 = nil;
        end;

        if math_max_ret < clock.beat + 0.18 and (v248 and v248:IsA("BasePart")) then
            GameAudio.Play(clock.cue, v248.Position, clock.gain, clock.pitch);
        end;
    end;

    local used = p239.used;
    p239.used = 0;
    p244.Visible = false;
    p245.Visible = false;

    if p239.from == "Sword" then
        if p239.to == "SAM" then
            deploy(p239, math_max_ret, p241, p242, p243, p245, p246, p247);
        else
            unfurl(p239, math_max_ret, p241, p242, p244, p246, p247);
        end;
    elseif p239.to == "Sword" then
        if p239.from == "SAM" then
            fold(p239, math_max_ret, p241, p242, p245);
        else
            returnLight(p239, math_max_ret, p241, p242, p244);
        end;
    elseif p239.to == "SAM" then
        launch(p239, math_max_ret, p241, p242, p243, p244, p245, p246, p247);
    else
        descend(p239, math_max_ret, p241, p242, p244, p245, p246, p247);
    end;

    for i = p239.used + 1, used do
        p239.sprites[i].Visible = false;
        local _ = i;
    end;

    return true;
end;

return u7;