-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local DungeonConfig = require(script.Parent.DungeonConfig);
local FireflyFrames = require(script.Parent.FireflyFrames);
local GameAudio = require(script.Parent.GameAudio);
local TileMath = require(script.Parent.TileMath);
local WorldSprites = require(script.Parent.WorldSprites);
local TILE_SIZE_X = require(script.Parent.TileConfig).TILE_SIZE_X;
local v1 = {};
local u2 = WorldSprites.Layer("FireflyDelve");
local u3 = AssetImages.Get("battle_vfx_anim.png");
local u4 = AssetImages.Get("banner_fyrefly_fx.png");
local u5 = AssetImages.Get("dungeon_fx.png");
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(93, 255, 212);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 220, 107);
local FIREFLY_DIVE_IMPACT = DungeonConfig.FIREFLY_DIVE_IMPACT;
local FIREFLY_DIVE_SHOCK = DungeonConfig.FIREFLY_DIVE_SHOCK;
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 146, 66);
local u6 = {};
local u7 = nil;
local u8 = WorldSprites.Clock();

local function fade(p9: number, p10: number, p11: number) -- Line: 39
    return math.clamp((p9 - p10) / (p11 - p10), 0, 1);
end;

local function draw(p12: table, p13: string, p14: number, p15: number, p16: number, p17: number, p18: number, p19: number, p20: number, p21: number, p22: number, p23: number?, p24) -- Line: 45
    -- upvalues: WorldSprites (copy), u2 (copy), Color3_new_ret (copy), TILE_SIZE_X (copy)
    if p22 <= 0.01 then
        return;
    end;

    local v25 = p12.used + 1;
    local v26 = p12.sprites[v25];

    if not v26 then
        v26 = WorldSprites.Acquire(u2, p12.z, v25 == 1 and 1.75 or 1);

        if not v26 then
            return;
        end;

        p12.sprites[v25] = v26;
    end;

    p12.used = v25;
    WorldSprites.Look(v26, p13, Vector2.new(p14, p15), Vector2.new(p16, p17));
    WorldSprites.Tint(v26, p24 or Color3_new_ret);
    WorldSprites.Style(v26, p23 or 0, 1 - p22);
    WorldSprites.Place(v26, p18 * TILE_SIZE_X, p19 * TILE_SIZE_X, p20 * TILE_SIZE_X, p21 * TILE_SIZE_X);
end;

local function ring(p27: table, p28: number, p29: number, p30: number, p31: number, p32) -- Line: 63
    -- upvalues: draw (copy), u5 (copy)
    draw(p27, u5, 128, 128, 32, 32, p28, p29, p30, p30 * 0.68, p31, 0, p32);
end;

local function ray(p33: table, p34: number, p35: number, p36: number, p37: number, p38: number, p39: number, p40: number) -- Line: 67
    -- upvalues: draw (copy), u4 (copy)
    local v41 = p36 - p34;
    local v42 = p37 - p35;
    local math_sqrt_ret = math.sqrt(v41 * v41 + v42 * v42);

    if math_sqrt_ret < 0.08 then
        return;
    end;

    local math_atan2_ret = math.atan2(v42, v41);
    draw(p33, u4, p40 % 4 * 48 + 168, 226, 48, 20, (p34 + p36) / 2, (p35 + p37) / 2, math_sqrt_ret * 1.18, p38, p39, -math.deg(math_atan2_ret));
end;

local function sound(p43: table, p44: number, p45: number, p46: string, p47: number, p48: number) -- Line: 75
    -- upvalues: FIREFLY_DIVE_IMPACT (copy), GameAudio (copy), TILE_SIZE_X (copy)
    if p45 <= p43.last or (p44 < p45 or p44 - p45 > 0.18) then
        return;
    end;

    local v49;

    if FIREFLY_DIVE_IMPACT <= p45 then
        v49 = p43.x;
    else
        v49 = p43.ox;
    end;

    local v50;

    if FIREFLY_DIVE_IMPACT <= p45 then
        v50 = p43.y;
    else
        v50 = p43.oy;
    end;

    GameAudio.Play(p46, Vector3.new(v49 * TILE_SIZE_X, v50 * TILE_SIZE_X, p43.z), p47, p48);
end;

local function marks(p51: table, p52: number, p53: boolean) -- Line: 83
    -- upvalues: draw (copy), u3 (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    for i, v in p51.targets do
        if (p53 and 1 or 5) < i then
            break;
        end;

        local v54 = p52 - (i - 1) * 0.021;

        if v54 < 0 then
            break;
        end;

        local v55 = v[1];
        local v56 = v[2];

        if i == 1 and v54 < 0.5 then
            local v57 = 1 - math.clamp((v54 - 0.32) / 0.18, 0, 1);
            local v58 = p53 and 0 or (1 - math.clamp((v54 - 0.09) / 0.12, 0, 1)) * 0.3;
            draw(p51, u3, 0, 256, 64, 64, v55, v56 + 0.75 + v58, 1.27, 1.27, v57);
        end;

        if p53 then
            break;
        end;

        local math_clamp_ret = math.clamp((v54 - 0.04) / 0.16999999999999998, 0, 1);

        if math_clamp_ret > 0 and math_clamp_ret < 1 then
            local v59 = v55 - p51.ox;
            local v60 = v56 - p51.oy - 0.61;
            local v61 = i % 2 == 1 and 0.82 or 0.4;
            local math_atan2_ret = math.atan2(v60 + v61 * 4 * (1 - math_clamp_ret * 2), v59);
            local v62 = -math.deg(math_atan2_ret);
            local v63 = math.floor(math_clamp_ret * 4) * 64;
            local v64;

            if i == 1 then
                v64 = Color3_fromRGB_ret2;
            else
                v64 = Color3_new_ret;
            end;

            draw(p51, u3, v63, 512, 64, 64, p51.ox + v59 * math_clamp_ret, p51.oy + 0.61 + v60 * math_clamp_ret + v61 * 4 * math_clamp_ret * (1 - math_clamp_ret), 1.25, 1.25, 0.93, v62, v64);
        elseif math_clamp_ret == 1 and v54 < 0.36 then
            local v65 = (v54 - 0.21) / 0.15;
            draw(p51, u3, 256, 448, 64, 64, v55, v56, 1.26, 1.26, 1 - v65, v65 * 70);
        end;
    end;
end;

local function sweep(p66: table, p67: number, p68: boolean) -- Line: 110
    -- upvalues: sound (copy), DungeonConfig (copy), draw (copy), u3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), ray (copy), marks (copy)
    sound(p66, p67, 0.055, "BattleSlash", 0.78, 0.86);
    local math_clamp_ret = math.clamp((p67 - 0.04) / 0.26, 0, 1);

    if math_clamp_ret < 1 then
        local v69 = p68 and 2 or math.floor(math_clamp_ret * 5);
        local FIREFLY_SWEEP_RADIUS = DungeonConfig.FIREFLY_SWEEP_RADIUS;
        local v70 = p68 and 1 or 1 - (1 - math.clamp((p67 - 0.02) / 0.14, 0, 1)) ^ 2;
        local v71 = 2 + (FIREFLY_SWEEP_RADIUS * 2 - 2) * v70;
        local v72 = p66.oy + 0.41;
        local dir = p66.dir;
        draw(p66, u3, (v69 + (dir < 0 and 1 or 0)) * 64, 192, dir * 64, 64, p66.ox, v72, v71, 2.95, (p68 and 0.68 or 0.95) * (1 - math_clamp_ret ^ 4));

        if not p68 then
            for i = 1, 2 do
                local v73 = (p67 - i * 0.067) / 0.166;
                local v74;

                if v73 >= 0 and v73 < 1 then
                    local v75;

                    if i == 1 then
                        v75 = -dir;
                    else
                        v75 = dir;
                    end;

                    local v76 = (math.floor(v73 * 5) + (v75 < 0 and 1 or 0)) * 64;
                    local v77;

                    if i == 1 then
                        v77 = Color3_fromRGB_ret2;
                    else
                        v77 = Color3_fromRGB_ret;
                    end;

                    draw(p66, u3, v76, 192, v75 * 64, 64, p66.ox, v72 + (i == 1 and 0.26 or -0.26), v71, 1.75, (1 - v73 ^ 3) * 0.68, v75 * 9, v77);
                    v74 = i;
                else
                    v74 = i;
                end;
            end;

            for i = -1, 1, 2 do
                local v78 = i * FIREFLY_SWEEP_RADIUS * v70;
                local v79 = dir * i * (0.86 - math_clamp_ret * 0.67);
                ray(p66, p66.ox + v78 * 0.23, v72 - v79 * 0.2, p66.ox + v78, v72 + v79, 0.88, 1 - math.clamp((p67 - 0.15) / 0.11000000000000001, 0, 1), (math.floor(math_clamp_ret * 9)));
                local _ = i;
            end;
        end;
    end;

    marks(p66, p67, p68);
end;

local function ignite(p80: table, p81: number, p82: boolean) -- Line: 147
    -- upvalues: sound (copy), draw (copy), u3 (copy), u4 (copy), marks (copy)
    sound(p80, p81, 0, "BattleSkillConfirm", 0.79, 1.1);
    sound(p80, p81, 0.155, "BattleFireRelease", 0.87, 1.13);

    if p82 then
        draw(p80, u3, 256, 448, 64, 64, p80.ox, p80.oy + 0.83, 2.2, 2.2, (1 - p81 / 0.4) * 0.84);
    elseif p81 < 0.43 then
        local math_clamp_ret = math.clamp((p81 - 0.04) / 0.39, 0, 1);
        local math_floor_ret = math.floor(math_clamp_ret * 8);
        local v83 = (1 - (1 - math_clamp_ret) ^ 3) * 3.4 + 3.2;
        draw(p80, u4, math_floor_ret % 4 * 128, math.floor(math_floor_ret / 4) * 112, 128, 112, p80.ox, p80.oy + 0.81 + math_clamp_ret * 0.44, v83, v83 * 0.875, (1 - math_clamp_ret ^ 2) * 0.72);
        draw(p80, u3, 384, 448, 64, 64, p80.ox, p80.oy - 0.37, v83, v83 * 0.24, (1 - math_clamp_ret) * 0.9);
    end;

    marks(p80, p81, p82);
end;

local function arc(p84: table, p85: number) -- Line: 168
    -- upvalues: FIREFLY_DIVE_IMPACT (copy)
    local v86 = p84.x - p84.ox;

    if p85 < 0.21 then
        local v87 = 1 - (1 - math.clamp((p85 - 0) / 0.16, 0, 1)) ^ 2;

        return p84.ox + v86 * 0.2 * v87, p84.oy + 0.97 + (p84.peak + 0.32 - p84.oy) * v87;
    end;

    local v88 = math.clamp((p85 - 0.21) / (FIREFLY_DIVE_IMPACT - 0.21), 0, 1) ^ 2;

    return p84.ox + v86 * (v88 * 0.8 + 0.2), p84.peak + 1.29 + (p84.y - p84.peak - 0.95) * v88;
end;

local function wake(p89: table, p90: number) -- Line: 178
    -- upvalues: arc (copy), ray (copy), draw (copy), u3 (copy), FIREFLY_DIVE_IMPACT (copy), Color3_fromRGB_ret (copy)
    local math_floor_ret = math.floor(p90 * 28);

    if p90 < 0.22 then
        local v91 = p90 / 0.22;
        local v92, v93 = arc(p89, p90);
        ray(p89, p89.ox, p89.oy - 0.4, v92, v93, 1.9, (1 - v91 ^ 2) * 0.92, math_floor_ret);

        for i = -1, 1, 2 do
            local v94 = i * (1 - v91 * 0.52);
            ray(p89, p89.ox + v94 * 0.43, p89.oy - 0.28, v92 + v94, v93 - 0.44, 0.65, (1 - v91) * 0.87, math_floor_ret + 1);
            local _ = i;
        end;
    end;

    if p90 > 0.108 and p90 < 0.32 then
        local v95 = (p90 - 0.108) / 0.212;
        local v96 = 1 - (1 - 1) ^ 2;
        local v97 = p89.ox + (p89.x - p89.ox) * 0.2 * v96;
        local v98 = p89.oy + 0.97 + (p89.peak + 0.32 - p89.oy) * v96;
        local v99 = math.sin(v95 * 3.141592653589793) * 3.8;
        draw(p89, u3, 320, 448, 64, 64, v97, v98, v99, v99, 0.93, v95 * 68);
    end;

    local v100 = p89.eidolon >= 2;
    local v101 = v100 and 0.185 or 0.106;

    if p90 > 0.21 and p90 < FIREFLY_DIVE_IMPACT + v101 then
        local v102, v103 = arc(p89, p90);
        local v104, v105 = arc(p89, (math.max(0.21, p90 - v101 - 0.021)));
        local v106 = FIREFLY_DIVE_IMPACT;
        local v107 = 1 - math.clamp((p90 - v106) / (FIREFLY_DIVE_IMPACT + v101 - v106), 0, 1);
        local v108 = math.atan2(v103 - v105, v102 - v104) + 1.5707963267948966;
        local math_cos_ret = math.cos(v108);
        local math_sin_ret = math.sin(v108);
        ray(p89, v104, v105, v102, v103, 2.15, v107, math_floor_ret);

        if v100 then
            draw(p89, u3, 256, 448, 64, 64, v104, v105, 1.8, 1.8, v107, math_floor_ret * 11, Color3_fromRGB_ret);
        end;

        for i = -1, 1, 2 do
            local v109 = i * (0.96 - math.clamp((p90 - 0.24) / 0.16000000000000003, 0, 1) * 0.34);
            local v110 = math_cos_ret * v109;
            local v111 = math_sin_ret * v109;
            ray(p89, v104 + v110, v105 + v111, v102 + v110 * 0.41, v103 + v111 * 0.41, 0.8, v107 * 0.94, math_floor_ret + i);
            local _ = i;
        end;
    end;
end;

local function impact(p112: table, p113: number, p114: boolean) -- Line: 217
    -- upvalues: FIREFLY_DIVE_IMPACT (copy), FIREFLY_DIVE_SHOCK (copy), DungeonConfig (copy), draw (copy), u3 (copy), Color3_fromRGB_ret (copy), u5 (copy), Color3_fromRGB_ret2 (copy), ray (copy), Color3_new_ret (copy)
    local x = p112.x;
    local v115 = p112.y - 0.42;
    local v116 = FIREFLY_DIVE_IMPACT;
    local math_clamp_ret = math.clamp((p113 - v116) / (FIREFLY_DIVE_IMPACT + 0.29 - v116), 0, 1);
    local v117 = FIREFLY_DIVE_SHOCK;
    local math_clamp_ret2 = math.clamp((p113 - v117) / (FIREFLY_DIVE_SHOCK + 0.32 - v117), 0, 1);
    local v118 = DungeonConfig.FIREFLY_DIVE_RADIUS * 2;

    if math_clamp_ret < 1 then
        draw(p112, u3, (p114 and 1 or math.floor(math_clamp_ret * 5)) * 64, 128, 64, 64, x, v115 + 0.88, p114 and 4.5 or math_clamp_ret * 1.64 + 5.8, 3.3, (p114 and 0.65 or 1) * (1 - math_clamp_ret ^ 3));
    end;

    if FIREFLY_DIVE_SHOCK <= p113 and math_clamp_ret2 < 1 then
        draw(p112, u3, (p114 and 1 or math.floor(math_clamp_ret2 * 8)) * 64, 320, 64, 64, x, p112.y + 0.59, p114 and 3.3 or 5.2, p114 and 2.5 or 3.91, (p114 and 0.72 or 1) * (1 - math_clamp_ret2 ^ 3));
        local v119 = p114 and 4 or 2.5 + (v118 - 2.5) * (1 - (1 - math_clamp_ret2) ^ 3);
        draw(p112, u5, 128, 128, 32, 32, x, v115, v119, v119 * 0.68, (1 - math_clamp_ret2) * 0.86, 0, Color3_fromRGB_ret);
    end;

    if p114 then
        return;
    end;

    if math_clamp_ret < 1 then
        local v120 = 2 + (v118 - 2) * (1 - (1 - math_clamp_ret) ^ 2);
        draw(p112, u5, 128, 128, 32, 32, x, v115, v120, v120 * 0.68, 1 - math_clamp_ret, 0, Color3_fromRGB_ret2);
    end;

    for i = -1, 1, 2 do
        if math_clamp_ret < 1 then
            local v121 = i * DungeonConfig.FIREFLY_DIVE_RADIUS * (1 - (1 - math_clamp_ret) ^ 3);
            ray(p112, x + v121 * math_clamp_ret, v115, x + v121, v115 + 0.18 + math_clamp_ret * 0.55, 1.07, 1 - math_clamp_ret ^ 2, (math.floor(math_clamp_ret * 8)));
        end;

        local v122 = i;

        for i2 = 1, 3 do
            local v123 = i2 * 0.012;
            local math_clamp_ret3 = math.clamp((p113 - FIREFLY_DIVE_IMPACT - v123) / (i2 * 0.05 + 0.28 - v123), 0, 1);
            local v124;

            if math_clamp_ret3 > 0 and math_clamp_ret3 < 1 then
                local v125 = 0.96 - math_clamp_ret3 * 0.51;
                local v126;

                if i2 == 2 then
                    v126 = Color3_fromRGB_ret;
                else
                    v126 = Color3_new_ret;
                end;

                draw(p112, u3, 256, 448, 64, 64, x + v122 * ((4.95 - i2 * 0.79) * math_clamp_ret3 + 0.52), v115 + (i2 * 0.48 + 0.6 + v122 * 0.1) * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), v125, v125, 1 - math_clamp_ret3 ^ 2, math_clamp_ret3 * 150 * v122, v126);
                v124 = i2;
            else
                v124 = i2;
            end;
        end;
    end;
end;

local function scorchedGround(p127: table, p128: number, p129: boolean) -- Line: 260
    -- upvalues: DungeonConfig (copy), FIREFLY_DIVE_SHOCK (copy), draw (copy), u3 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local v130 = p127.y - 0.4;
    local FIREFLY_DIVE_RADIUS = DungeonConfig.FIREFLY_DIVE_RADIUS;
    local v131 = FIREFLY_DIVE_SHOCK;
    local math_clamp_ret = math.clamp((p128 - v131) / (FIREFLY_DIVE_SHOCK + 0.3 - v131), 0, 1);
    local v132 = p127.life - 0.2;
    local v133 = math_clamp_ret * (1 - math.clamp((p128 - v132) / (p127.life - v132), 0, 1));
    draw(p127, u3, 384, 448, 64, 64, p127.x, v130, FIREFLY_DIVE_RADIUS * 2, 0.81, v133 * 0.48, 0, Color3_fromRGB_ret3);

    if p129 then
        return;
    end;

    local v134 = p127.eidolon >= 5 and 7 or 4;

    for i = 1, v134 do
        local v135 = (p128 - FIREFLY_DIVE_SHOCK - i * 0.1) / 0.24;
        local v136;

        if v135 >= 0 and v135 < 1 then
            local v137 = (i % 2 == 0 and 1 or -1) * math.ceil(i / 2) * FIREFLY_DIVE_RADIUS * (v134 == 7 and 0.22 or 0.37);
            draw(p127, u3, math.floor(v135 * 8) * 64, 320, 64, 64, p127.x + v137, v130 + 0.71 + v135 * 0.51, 2.37, 2.42, 0.86 * (1 - v135 ^ 2), 0, Color3_fromRGB_ret2);
            v136 = i;
        else
            v136 = i;
        end;
    end;

    if p128 < 1.5 then
        return;
    end;

    local v138 = (p128 - 1.5) % 1;

    if v138 > 0.33 then
        return;
    end;

    local v139 = v138 / 0.33;

    for i = -1, 1 do
        draw(p127, u3, math.floor(v139 * 5) * 64, 128, 64, 64, p127.x + i * FIREFLY_DIVE_RADIUS * 0.6, v130 + 0.22, 2.55, 0.99, v133 * 0.66 * (1 - v139 ^ 2), 0, Color3_fromRGB_ret2);
        local _ = i;
    end;
end;

local function spread(p140: table, p141: number, p142: boolean) -- Line: 285
    -- upvalues: Color3_fromRGB_ret3 (copy), draw (copy), u5 (copy), u3 (copy), Color3_fromRGB_ret2 (copy)
    local math_clamp_ret = math.clamp((p141 - 0) / (p140.life - 0), 0, 1);
    local v143 = p142 and 3 or (1 - (1 - math_clamp_ret) ^ 3) * 6.8 + 1.2;
    draw(p140, u5, 128, 128, 32, 32, p140.x, p140.y, v143, v143 * 0.68, (1 - math_clamp_ret) * 0.68, 0, Color3_fromRGB_ret3);

    if not p142 then
        draw(p140, u3, 256, 448, 64, 64, p140.x, p140.y, 2, 2, (1 - math_clamp_ret) * 0.85, math_clamp_ret * 45, Color3_fromRGB_ret2);
    end;
end;

local function phantom(p144: table, p145: number, p146: number, p147: number, p148, p149: boolean) -- Line: 296
    -- upvalues: sound (copy), FireflyFrames (copy), draw (copy), ray (copy), Color3_fromRGB_ret (copy), u3 (copy), Color3_new_ret (copy), u5 (copy)
    local v150 = p145 - p146;

    if v150 < -0.5 or v150 >= 0.32 then
        return;
    end;

    sound(p144, p145, p146, "BattleFireImpact", 0.63, p147 == p144.dir and 1.34 or 0.96);

    if not p149 and v150 < 0.14 then
        local math_clamp_ret = math.clamp((v150 - -0.5) / 0.21999999999999997, 0, 1);
        local math_clamp_ret2 = math.clamp((v150 - -0.28) / 0.28, 0, 1);
        local v151 = math_clamp_ret2 ^ 2;
        local v152 = 1 - (1 - math.clamp((v150 - 0) / 0.14, 0, 1)) ^ 2;
        local v153 = math.clamp((v150 - -0.5) / 0.09999999999999998, 0, 1) * (1 - v152) * 0.93;
        local v154 = p144.x + p147 * ((4.4 - math_clamp_ret * 0.4) * (1 - v151) + 0.97 - v152 * 1.65);
        local v155 = p144.y + 0.58 + (math_clamp_ret * 0.48 + 2.58) * (1 - v151) + v152 * 0.24;
        local v156, v157, v158 = FireflyFrames.Get("SAM", v150 < -0.35 and "hover" or (v150 < -0.22 and "glide" or "boost"), (v150 + 0.5) * 1.9);
        local v159 = -p147 * 37 * math.clamp((v150 - -0.35) / 0.17999999999999997, 0, 1);
        local v160;

        if p147 > 0 then
            v160 = v157.X + v158.X;
        else
            v160 = v157.X;
        end;

        local v161 = (math_clamp_ret * 0.13 + 0.87) / 32;
        draw(p144, v156, v160, v157.Y, -p147 * v158.X, v158.Y, v154, v155, v158.X * v161, v158.Y * v161, v153, v159, p148);

        if math_clamp_ret2 > 0.22 then
            local v162 = math_clamp_ret2 * 3.3 * (1 - v152);
            ray(p144, v154 + p147 * v162, v155 + v162 * 0.765, v154, v155, 1.34, v153 * 0.8, (math.floor(p145 * 32)));
            draw(p144, v156, v160, v157.Y, -p147 * v158.X, v158.Y, v154 + p147 * v162 * 0.41, v155 + v162 * 0.31, v158.X * v161, v158.Y * v161, v153 * 0.32, v159, Color3_fromRGB_ret);
        else
            draw(p144, u3, 256, 448, 64, 64, v154 + p147 * 0.52, v155 + 0.54, 2.8, 2.8, math.sin(math_clamp_ret * 3.141592653589793), p147 * math_clamp_ret * 90, Color3_new_ret);
        end;
    end;

    if v150 < 0 then
        return;
    end;

    local v163 = v150 / 0.32;
    local v164 = p149 and 4 or (1 - (1 - v163) ^ 3) * 8 + 2;
    draw(p144, u5, 128, 128, 32, 32, p144.x, p144.y - 0.37, v164, v164 * 0.68, (1 - v163) * 0.78, 0, p148);

    if not p149 and v163 < 0.62 then
        ray(p144, p144.x + p147 * 3.65, p144.y + 2.75, p144.x - p147 * 1.24, p144.y - 0.44, 1.72, 1 - v163 / 0.62, (math.floor(v163 * 10)));
    end;
end;

local function butterfly(p165: table, p166: number, p167: boolean) -- Line: 336
    -- upvalues: draw (copy), u3 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    if p166 < 0 or p166 >= 0.63 then
        return;
    end;

    local v168 = 1 - math.clamp((p166 - 0.26) / 0.37, 0, 1);
    local v169 = p165.y + 1.07;

    for i = -1, 1, 2 do
        local v170 = i;

        for i2 = 0, p167 and 1 or 2 do
            local v171;

            if p167 then
                v171 = 1;
            else
                local v172 = i2 * 0.033;
                v171 = 1 - (1 - math.clamp((p166 - v172) / (i2 * 0.033 + 0.19 - v172), 0, 1)) ^ 3;
            end;

            local v173;

            if v171 < 0.01 then
                v173 = i2;
            else
                local v174 = (i2 == 0 and 36 or (i2 == 1 and -16 or 12)) + (1 - v171) * 46;
                local v175 = (i2 == 0 and 4.8 or (i2 == 1 and 3.2 or 4.4)) * v171;

                if p167 then
                    v175 = v175 * 0.58;
                else
                    v174 = v174 - (1 - v168) * 24;
                end;

                local math_rad_ret = math.rad(v174);
                local v176 = v170 * math.cos(math_rad_ret) * v175;
                local math_rad_ret2 = math.rad(v174);
                local v177 = math.sin(math_rad_ret2) * v175;
                local v178;

                if i2 == 2 then
                    v178 = Color3_fromRGB_ret;
                else
                    v178 = Color3_new_ret;
                end;

                draw(p165, u3, v170 < 0 and 128 or 64, 384, v170 * 64, 64, p165.x + v176 * 0.54, v169 + v177 * 0.54, v175, v175, v168 * (p167 and 0.52 or 0.88), v170 * (45 - v174), v178);

                if p167 or i2 ~= 0 then
                    v173 = i2;
                else
                    draw(p165, u3, 256, 448, 64, 64, p165.x + v176, v169 + v177, 1.7, 1.7, v168 * v171, v170 * p166 * 150, Color3_fromRGB_ret2);
                    v173 = i2;
                end;
            end;
        end;
    end;

    draw(p165, u3, 256, 448, 64, 64, p165.x, v169, 1.4, 3, v168 * 0.84, 0, Color3_new_ret);
end;

local function dive(p179: table, p180: number, p181: boolean) -- Line: 361
    -- upvalues: sound (copy), FIREFLY_DIVE_IMPACT (copy), FIREFLY_DIVE_SHOCK (copy), Color3_fromRGB_ret (copy), draw (copy), u5 (copy), u3 (copy), impact (copy), phantom (copy), butterfly (copy), wake (copy), scorchedGround (copy)
    sound(p179, p180, 0, "BattleAirRelease", 0.87, 1.27);
    sound(p179, p180, FIREFLY_DIVE_IMPACT, "BattleEarthImpact", 0.97, 0.86);
    sound(p179, p180, FIREFLY_DIVE_SHOCK, "BattleFireImpact", 0.93, 1.2);

    if p180 < FIREFLY_DIVE_IMPACT then
        local v182 = p181 and 1 or math.clamp((p180 - 0) / (FIREFLY_DIVE_IMPACT - 0), 0, 1);
        local v183 = 4.9 - v182 * 1.03;
        draw(p179, u5, 128, 128, 32, 32, p179.x, p179.y - 0.42, v183, v183 * 0.68, 1, 0, Color3_fromRGB_ret);
        draw(p179, u3, 0, 448, 64, 64, p179.x, p179.y + (p181 and 0 or (1 - v182 ^ 2) * 0.6) - 0.17, 1.8, 1.8, 0.95);
    elseif p180 < FIREFLY_DIVE_SHOCK + 0.32 then
        impact(p179, p180, p181);
    end;

    if p179.eidolon >= 6 then
        phantom(p179, p180, 0.84, p179.dir, Color3_fromRGB_ret, p181);
        phantom(p179, p180, 1.28, -p179.dir, Color3.fromRGB(255, 236, 171), p181);
        butterfly(p179, p180 - 1.28, p181);
    end;

    if not p181 and p180 < FIREFLY_DIVE_IMPACT + 0.185 then
        wake(p179, p180);
    end;

    if FIREFLY_DIVE_SHOCK <= p180 then
        scorchedGround(p179, p180, p181);
    end;
end;

local function release(p184: table, p185: number) -- Line: 382
    -- upvalues: WorldSprites (copy)
    for i = #p184.sprites, p185 + 1, -1 do
        WorldSprites.Release(p184.sprites[i]);
        p184.sprites[i] = nil;
        local _ = i;
    end;
end;

local function cancelled(p186: table, p187: number) -- Line: 389
    -- upvalues: FIREFLY_DIVE_SHOCK (copy)
    local actor = p186.actor;

    if not actor then
        return false;
    end;

    if not actor.Parent then
        return true;
    end;

    if p186.tag == "fireflyDive" and p186.observed then
        local Attribute = actor:GetAttribute("DungeonFireflyEidolon");

        if typeof(Attribute) ~= "number" or Attribute < p186.eidolon then
            return true;
        end;
    end;

    if p186.tag == "fireflyDive" and p187 < FIREFLY_DIVE_SHOCK then
        if actor:GetAttribute("DungeonDiveAt") == p186.at then
            p186.observed = true;
        elseif p186.observed then
            return true;
        end;
    end;

    return false;
end;

local function step() -- Line: 409
    -- upvalues: GuiService (copy), WorldSprites (copy), u2 (copy), u6 (copy), cancelled (copy), release (copy), dive (copy), spread (copy), sweep (copy), ignite (copy), u7 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    WorldSprites.Fit(u2);

    for i = #u6, 1, -1 do
        local v188 = u6[i];
        local math_max_ret = math.max(0, ServerTimeNow - v188.at);
        local v189;

        if v188.life <= math_max_ret or cancelled(v188, math_max_ret) then
            release(v188, 0);
            table.remove(u6, i);
            v189 = i;
        else
            v188.used = 0;

            if v188.tag == "fireflyDive" then
                dive(v188, math_max_ret, ReducedMotionEnabled);
            elseif v188.tag == "fireflySpread" then
                spread(v188, math_max_ret, ReducedMotionEnabled);
            elseif v188.tag == "fireflySweep" then
                sweep(v188, math_max_ret, ReducedMotionEnabled);
            else
                ignite(v188, math_max_ret, ReducedMotionEnabled);
            end;

            v188.last = math_max_ret;
            release(v188, v188.used);
            v189 = i;
        end;
    end;

    if #u6 == 0 and u7 then
        u7:Disconnect();
        u7 = nil;
    end;
end;

function v1.Play(p190: string, p191: number, p192: number, p193: any) -- Line: 435
    -- upvalues: Players (copy), u6 (copy), TileMath (copy), u7 (ref), RunService (copy), WorldSprites (copy), u8 (copy), step (copy)
    if p190 ~= "fireflyDive" and (p190 ~= "fireflySweep" and (p190 ~= "fireflyIgnite" and p190 ~= "fireflySpread")) then
        return;
    end;

    local v194;

    if p193.uid then
        v194 = Players:GetPlayerByUserId(p193.uid);
    else
        v194 = nil;
    end;

    local v195 = p193.eidolon or 0;
    local v196 = {
        last = -1,
        observed = false,
        used = 0,
        eidolon = v195,
        tag = p190,
        at = p193.at or workspace:GetServerTimeNow()
    };
    local v197;

    if p190 == "fireflyDive" then
        v197 = v195 >= 5 and 6.7 or 3.7;
    else
        v197 = p190 == "fireflySpread" and 0.32 or 0.5;
    end;

    v196.life = v197;
    v196.ox = p191;
    v196.oy = p192;
    v196.x = p193.x or p191;
    v196.y = p193.y or p192;
    v196.z = TileMath.PlaneZ() + 0.32;
    v196.peak = p193.peak or p192;
    v196.dir = p193.dir == -1 and -1 or 1;
    v196.targets = p193.targets or {};
    local v198;

    if v194 then
        v198 = v194.Character;
    else
        v198 = nil;
    end;

    v196.actor = v198;
    v196.sprites = {};
    table.insert(u6, v196);

    if not u7 then
        u7 = RunService.RenderStepped:Connect(function() -- Line: 448
            -- upvalues: WorldSprites (ref), u8 (ref), step (ref)
            if WorldSprites.Due(u8, os.clock(), WorldSprites.Interval()) then
                step();
            end;
        end);
    end;

    step();
end;

function v1.Clear() -- Line: 455
    -- upvalues: u7 (ref), u6 (copy), WorldSprites (copy), u2 (copy)
    if u7 then
        u7:Disconnect();
    end;

    u7 = nil;
    table.clear(u6);
    WorldSprites.Clear(u2);
end;

return table.freeze(v1);