-- Decompiled with Potassium's decompiler.

local u1 = require(script.Parent.AssetImages).Get("pollux_dragon.png");
local math_sin = math.sin;
local math_cos = math.cos;
local math_rad = math.rad;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(168, 154, 208);
local Color3_fromRGB_ret2 = Color3.fromRGB(151, 145, 184);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 124, 175);
local u2 = {};
u2.__index = u2;
local u3 = { { "FarArm", "FarWing", "FarFingers", "FarEdge" }, { "Fan", "TailTip", "TailMid", "TailBase", "Talons", "Spine" }, { "Gorget", "Neck", "Pulse", "Throat", "Crest", "Jaw", "Cheek", "Skull", "Eye", "Lid" }, { "WingArm", "Wing", "Fingers", "Edge" }, { "Breath", "Ember" } };

local function ease(p4: number, p5: number, p6: number) -- Line: 41
    local math_clamp_ret = math.clamp((p4 - p5) / (p6 - p5), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function arc(p7: number, p8: number, p9: number, p10: number, p11: number) -- Line: 46
    local math_clamp_ret = math.clamp((p7 - p8) / (p9 - p8), 0, 1);
    local math_clamp_ret2 = math.clamp((p7 - p10) / (p11 - p10), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
end;

local function point(p12, p13: number, p14: number, p15: number) -- Line: 50
    -- upvalues: math_rad (copy), math_cos (copy), math_sin (copy)
    local v16 = math_rad(p15);
    local v17 = math_cos(v16);
    local v18 = math_sin(v16);

    return p12 + Vector2.new(p13 * v17 - p14 * v18, p13 * v18 + p14 * v17);
end;

local function piece(p19: any, p20: string, p21, p22: number, p23: number, p24: number, p25: number, p26: number, p27: number, p28: number, p29: number?, p30: number?, p31: number?, p32) -- Line: 58
    -- upvalues: math_rad (copy), math_cos (copy), math_sin (copy)
    local v33 = p19.parts[p20];

    if p31 and p31 < 0.015 or p30 and math.abs(p30) < 0.018 then
        v33.Visible = false;

        return;
    end;

    local v34 = p29 or 1;
    local v35 = p30 or 1;
    local v36 = (p25 * 0.5 - p27) * v34;
    local v37 = (p26 * 0.5 - p28) * v35;
    local v38 = math_rad(p22);
    local v39 = math_cos(v38);
    local v40 = math_sin(v38);
    local v41 = p21 + Vector2.new(v36 * v39 - v37 * v40, v36 * v40 + v37 * v39);
    local dir = p19.dir;

    if dir ~= 1 then
        p23 = p23 + p25;
    end;

    if v35 < 0 then
        p24 = p24 + p26;
    end;

    local Vector2_new_ret = Vector2.new(p23, p24);
    local v42;

    if v35 < 0 then
        v42 = -p26;
    else
        v42 = p26;
    end;

    local Vector2_new_ret2 = Vector2.new(p25 * dir, v42);

    if v33.ImageRectOffset ~= Vector2_new_ret then
        v33.ImageRectOffset = Vector2_new_ret;
    end;

    if v33.ImageRectSize ~= Vector2_new_ret2 then
        v33.ImageRectSize = Vector2_new_ret2;
    end;

    v33.Size = UDim2.fromScale(p25 * v34 / 144, p26 * math.abs(v35) / 96);
    v33.Position = UDim2.fromScale(0.5 + (v41.X - 72) * dir / 144, v41.Y / 96);
    v33.Rotation = dir * p22;
    v33.ImageColor3 = p32 or p19.tint;
    v33.ImageTransparency = 1 - (p31 or 1) * p19.opacity;
    v33.Visible = true;
end;

local function socket(p43: any, p44) -- Line: 81
    return Vector2.new(0.5 + p43.dir * (p44.X - 72) / 144, p44.Y / 96);
end;

local function wing(p45: any, p46, p47: number, p48: boolean, p49: number, p50: number, p51: number, p52: number) -- Line: 88
    -- upvalues: math_sin (copy), math_cos (copy), math_rad (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), piece (copy)
    local v53 = p47 + (p48 and 0.39 or -0.19);
    local v54 = v53 - math_sin(v53) * 0.22;
    local v55 = 1 - p52;
    local v56 = math_sin(v54 + 0.37) * v55;
    local v57 = math_sin(v54 - 0.14) * v55;
    local v58 = math_sin(v54 - 0.61) * v55;
    local v59 = p49 * (p48 and 1 or -1);
    local v60 = (1 - p51 * 0.39) * v55;
    local v61 = v57 * (1 - p50 * 0.36 - p51 * 0.27) + v55 * (p50 * 0.51 + v59 * 0.25);
    local v62 = (p48 and 0.97 or 1.16) * (1 - p52 * 0.35 - p51 * 0.25 + p50 * 0.09);
    local v63 = v62 * (1 - math_cos(v54 + 0.2) * 0.15 * v55 + v59 * 0.065);
    local v64 = v62 * (p48 and -1.06 or 1) * (v61 + p52 * 0.24);
    local v65 = v55 * ((p48 and 23 or -2) + v59 * 14 + p50 * 12 - p51 * 17);
    local v66 = v65 + v56 * 31 * v60 + p52 * 8;
    local v67 = v65 + v57 * 15 * v60 + p52 * 5;
    local v68 = v65 + (v58 * 29 - v56 * 16) * v60 + p52 * 4;
    local v69 = p48 and 192 or 256;
    local v70 = p48 and 30 or 36;
    local v71 = p48 and 66 or 48;
    local v72 = p48 and 32 or 31;
    local v73 = p48 and 2 or 33;
    local v74 = p48 and 17 or 15;
    local v75 = p48 and 19 or 12;
    local v76 = (28 - v72) * v63;
    local v77 = (v74 - v73) * v64;
    local v78 = math_rad(v66);
    local v79 = math_cos(v78);
    local v80 = math_sin(v78);
    local v81 = p46 + Vector2.new(v76 * v79 - v77 * v80, v76 * v80 + v77 * v79);
    local v82 = v63 * -12;
    local v83 = (v75 - v74) * v64;
    local v84 = math_rad(v67);
    local v85 = math_cos(v84);
    local v86 = math_sin(v84);
    local v87 = v81 + Vector2.new(v82 * v85 - v83 * v86, v82 * v86 + v83 * v85);
    local v88 = v63 * -15;
    local v89 = ((p48 and 28 or 1) - v75) * v64;
    local v90 = math_rad(v68);
    local v91 = math_cos(v90);
    local v92 = math_sin(v90);
    local v93 = v87 + Vector2.new(v88 * v91 - v89 * v92, v88 * v92 + v89 * v91);
    local v94 = v63 * -16;
    local v95 = -v75 * v64;
    local v96 = math_rad(v68);
    local v97 = math_cos(v96);
    local v98 = math_sin(v96);
    local v99 = v87 + Vector2.new(v94 * v97 - v95 * v98, v94 * v98 + v95 * v97);
    local v100 = v63 * -16;
    local v101 = (v70 - v75) * v64;
    local v102 = math_rad(v68);
    local v103 = math_cos(v102);
    local v104 = math_sin(v102);
    local v105 = v87 + Vector2.new(v100 * v103 - v101 * v104, v100 * v104 + v101 * v103);
    local v106 = v63 * 16;
    local v107 = -v74 * v64;
    local v108 = math_rad(v66);
    local v109 = math_cos(v108);
    local v110 = math_sin(v108);
    local v111 = v81 + Vector2.new(v106 * v109 - v107 * v110, v106 * v110 + v107 * v109);
    local v112 = v63 * 16;
    local v113 = (v70 - v74) * v64;
    local v114 = math_rad(v66);
    local v115 = math_cos(v114);
    local v116 = math_sin(v114);
    local v117 = v81 + Vector2.new(v112 * v115 - v113 * v116, v112 * v116 + v113 * v115);
    local math_min_ret = math.min(v99.Y, v105.Y, v111.Y, v117.Y);
    local math_max_ret = math.max(v99.Y, v105.Y, v111.Y, v117.Y);
    local v118 = math_min_ret >= 4 and 1 or (p46.Y - 4) / (p46.Y - math_min_ret);

    if math_max_ret > 93 then
        v118 = math.min(v118, (93 - p46.Y) / (math_max_ret - p46.Y));
    end;

    if v118 < 1 then
        v63 = v63 * v118;
        v64 = v64 * v118;
        v81 = p46:Lerp(v81, v118);
        v87 = p46:Lerp(v87, v118);
        v93 = p46:Lerp(v93, v118);
    end;

    local v119;

    if p48 then
        v119 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, p52);
    else
        v119 = p45.tint;
    end;

    piece(p45, p48 and "FarArm" or "WingArm", p46, v66, v69 + 23, v71, (p48 and 46 or 45) - 23, v70, v72 - 23, v73, v63, v64, 1, v119);
    piece(p45, p48 and "FarWing" or "Wing", v81, v67, v69 + 12, v71, 20, v70, 16, v74, v63, v64, 1, v119);
    piece(p45, p48 and "FarFingers" or "Fingers", v87, v68, v69, v71, 20, v70, 16, v75, v63, v64, 1, v119);
    local v120 = (math.abs(v61) - 0.05) / 0.29000000000000004;
    local math_clamp_ret = math.clamp(v120, 0, 1);
    piece(p45, p48 and "FarEdge" or "Edge", p46, v67, 128, 53, 50, 29, 37, 14, v63 * 0.93, 0.17, (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) * v55, v119);

    if not p48 then
        p45.wingTip = Vector2.new(0.5 + p45.dir * (v93.X - 72) / 144, v93.Y / 96);
    end;
end;

local function tail(p121: any, p122, p123: number, p124: number, p125: number, p126: number, p127: number) -- Line: 153
    -- upvalues: math_sin (copy), math_rad (copy), math_cos (copy), piece (copy)
    local v128 = 1 - p125;
    local v129 = p123 * 0.61 + math_sin(p124) * 13 * v128 - p125 * 12 + p126 * 13 + p127 * 6;
    local v130 = p123 * 0.27 + math_sin(p124 - 0.66) * 23 * v128 - p125 * 13 + p126 * 22 + p127 * 10;
    local v131 = math_sin(p124 - 1.23) * 34 * v128 + p125 * 8 + p126 * 39 + p127 * 12;
    local v132 = math_sin(p124 - 1.94) * 47 * v128 + p125 * 34 + p126 * 58 + p127 * 18;
    local v133 = math_rad(v129);
    local v134 = math_cos(v133);
    local v135 = math_sin(v133);
    local v136 = p122 + Vector2.new(v134 * -13 - v135 * 4, v135 * -13 + v134 * 4);
    local v137 = math_rad(v130);
    local v138 = math_cos(v137);
    local v139 = math_sin(v137);
    local v140 = v136 + Vector2.new(v138 * -10 - v139 * 1, v139 * -10 + v138 * 1);
    local v141 = math_rad(v131);
    local v142 = math_cos(v141);
    local v143 = math_sin(v141);
    local v144 = v140 + Vector2.new(v142 * -7 - v143 * -1, v143 * -7 + v142 * -1);

    if v144.Y < 23 then
        local v145 = (p122.Y - 23) / (p122.Y - v144.Y);
        v136 = p122:Lerp(v136, v145);
        v140 = p122:Lerp(v140, v145);
        v144 = p122:Lerp(v144, v145);
    end;

    piece(p121, "TailBase", p122, v129, 33, 19, 17, 17, 15, 8);
    piece(p121, "TailMid", v136, v130, 23, 23, 15, 14, 12, 8);
    piece(p121, "TailTip", v140, v131, 16, 23, 13, 14, 9, 9);
    piece(p121, "Fan", v144, v132, 3, 16, 19, 20, 15, 15);
    local v146 = math_rad(v132);
    local v147 = math_cos(v146);
    local v148 = math_sin(v146);
    local v149 = v144 + Vector2.new(v147 * -13 - v148 * -13, v148 * -13 + v147 * -13);
    p121.tailTip = Vector2.new(0.5 + p121.dir * (v149.X - 72) / 144, v149.Y / 96);
end;

local function head(p150: any, p151, p152: number, p153: number, p154: number, p155: number, p156: number, p157: number, p158: number) -- Line: 177
    -- upvalues: math_rad (copy), math_cos (copy), math_sin (copy), piece (copy)
    local v159 = math_rad(p152);
    local v160 = math_cos(v159);
    local v161 = math_sin(v159);
    local v162 = p151 + Vector2.new(v160 * 10 - v161 * -9, v161 * 10 + v160 * -9);
    local v163 = math_rad(p152);
    local v164 = math_cos(v163);
    local v165 = math_sin(v163);
    local v166 = p151 + Vector2.new(v164 * 13 - v165 * 1, v165 * 13 + v164 * 1);
    local v167 = p152 - 40 + p153 * 58;
    piece(p150, "Crest", v162, p152 + p154, 84, 54, 24, 12, 14, 10);
    piece(p150, "Jaw", v166, v167, 99, 74, 16, 12, 2, 0);
    piece(p150, "Cheek", p151, p152, 87, 73, 15, 10, 1, 0);
    piece(p150, "Skull", p151, p152, 84, 62, 37, 12, 4, 11);
    local v168 = math_rad(p152);
    local v169 = math_cos(v168);
    local v170 = math_sin(v168);
    local v171 = p151 + Vector2.new(v169 * 17 - v170 * -4.5, v170 * 17 + v169 * -4.5);
    local v172 = math_sin(p158 * 26) * 0.5 + 0.5;
    local math_max_ret = math.max(p155, p156);
    piece(p150, "Eye", v171, p152, 0, 96, 64, 48, 52, 24, math_max_ret * 0.18 + 0.11, math_max_ret * 0.09 + 0.05, (math_max_ret * 0.67 + 0.19 + v172 * 0.13) * (1 - p157));
    piece(p150, "Lid", v171, p152, 104, 70, 4, 1, 2, 0.5, 1.4, 2.5, p157);
    local v173 = math_rad(p152);
    local v174 = math_cos(v173);
    local v175 = math_sin(v173);
    local v176 = p151 + Vector2.new(v174 * 30 - v175 * 0.5, v175 * 30 + v174 * 0.5);
    local v177 = math_rad(v167);
    local v178 = math_cos(v177);
    local v179 = math_sin(v177);
    local v180 = v166 + Vector2.new(v178 * 11 - v179 * 9, v179 * 11 + v178 * 9);
    local v181 = v176 * 0.58 + v180 * 0.42;
    local v182 = math_max_ret * 12 + 7 + v172 * 4;
    piece(p150, "Throat", v166, p152, 0, 96, 64, 48, 50, 24, v172 * 0.1 + 0.36, p153 * 0.14 + 0.18, math_max_ret * (v172 * 0.26 + 0.56));
    piece(p150, "Ember", v181, p152, 0, 96, 64, 48, 51, 24, v182 / 64, v182 / 48, math_max_ret);
    piece(p150, "Breath", v181, p152, 0, 96, 64, 48, 50, 24, v172 * 0.09 + 0.41, v172 * 0.09 + 0.3, p156);

    return v181;
end;

function u2.Step(p183: any, p184: number, p185: number, p186: string, p187: number, p188: boolean, p189: number?, p190: table?) -- Line: 209
    -- upvalues: math_sin (copy), math_cos (copy), math_rad (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), wing (copy), tail (copy), piece (copy), head (copy), socket (copy)
    p183.dir = p185 < 0 and -1 or 1;
    local math_clamp_ret = math.clamp(p187, 0, 1);
    local v191 = p186 == "basic";
    local v192 = p186 == "ultimate";
    local v193 = p186 == "surge";
    local v194 = p186 == "torrent";
    local v195 = p186 == "channel";
    local v196 = p186 == "victory";
    local v197;

    if p186 == "ko" then
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.77, 0, 1);
        v197 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    else
        v197 = 0;
    end;

    local v198;

    if p186 == "hurt" then
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.12, 0, 1);
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.16) / 0.7, 0, 1);
        v198 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
    else
        v198 = 0;
    end;

    local v199 = p188 and 0 or 1 - v197;
    local v200 = p188 and 0 or p184;
    local v201 = 0;
    local v202 = 0;
    local v203 = 0;
    local v204 = 0;
    local v205 = 0;
    local v206 = 0;
    local v207 = 0;
    local v208 = 0;
    local v209 = 0;
    local v210 = 0;
    local v211 = 0;
    local v212 = 0;
    local v213 = 0;
    local v214 = 0;

    if p190 then
        v205 = p190.cast * 0.6;
        v203 = p190.cast;
        v204 = p190.kick;
        v210 = p190.aim;
        v206 = p190.cast + 0.17 * p190.look;
        v214 = math.max(0.28 * p190.look, p190.cast, 0.5 * p190.aim);
        v207 = p190.bank - 0.32 * p190.kick;
        v209 = 0.48 * p190.dive + 0.21 * p190.kick;
        v208 = 0.6 * p190.bank + 0.52 * p190.dive - 0.33 * p190.look;
        v213 = -4 * p190.glide + 9 * p190.look;
        v211 = p190.look;
    elseif v191 then
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.01) / 0.22999999999999998, 0, 1);
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.28) / 0.20999999999999996, 0, 1);
        v202 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
        local math_clamp_ret4 = math.clamp((math_clamp_ret - 0.29) / 0.25000000000000006, 0, 1);
        local math_clamp_ret5 = math.clamp((math_clamp_ret - 0.57) / 0.32000000000000006, 0, 1);
        v205 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2);
        local math_clamp_ret6 = math.clamp((math_clamp_ret - 0.11) / 0.245, 0, 1);
        local math_clamp_ret7 = math.clamp((math_clamp_ret - 0.451) / 0.09900000000000003, 0, 1);
        local math_clamp_ret8 = math.clamp((math_clamp_ret - 0.585) / 0.125, 0, 1);
        local math_clamp_ret9 = math.clamp((math_clamp_ret - 0.735) / 0.20499999999999996, 0, 1);
        v206 = math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) - math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) + (math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2) - math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2)) * 0.19;
        local math_clamp_ret10 = math.clamp((math_clamp_ret - 0.55) / 0.1399999999999999, 0, 1);
        local math_clamp_ret11 = math.clamp((math_clamp_ret - 0.695) / 0.2350000000000001, 0, 1);
        v204 = math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2) - math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2);
        v207 = v202 * 0.5 - v205 * 0.78 + v204 * 0.28;
        local math_clamp_ret12 = math.clamp((math_clamp_ret - 0.26) / 0.22999999999999998, 0, 1);
        local math_clamp_ret13 = math.clamp((math_clamp_ret - 0.57) / 0.2300000000000001, 0, 1);
        v209 = (math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2) - math_clamp_ret13 * math_clamp_ret13 * (3 - math_clamp_ret13 * 2)) * 0.84;
        local math_clamp_ret14 = math.clamp((math_clamp_ret - 0.08) / 0.24, 0, 1);
        local math_clamp_ret15 = math.clamp((math_clamp_ret - 0.36) / 0.25, 0, 1);
        local math_clamp_ret16 = math.clamp((math_clamp_ret - 0.44) / 0.24999999999999994, 0, 1);
        local math_clamp_ret17 = math.clamp((math_clamp_ret - 0.72) / 0.26, 0, 1);
        v208 = (math_clamp_ret14 * math_clamp_ret14 * (3 - math_clamp_ret14 * 2) - math_clamp_ret15 * math_clamp_ret15 * (3 - math_clamp_ret15 * 2)) * -0.63 + (math_clamp_ret16 * math_clamp_ret16 * (3 - math_clamp_ret16 * 2) - math_clamp_ret17 * math_clamp_ret17 * (3 - math_clamp_ret17 * 2)) * 0.85;
        local math_clamp_ret18 = math.clamp((math_clamp_ret - 0.67) / 0.16999999999999993, 0, 1);
        local math_clamp_ret19 = math.clamp((math_clamp_ret - 0.85) / 0.15000000000000002, 0, 1);
        v211 = math_clamp_ret18 * math_clamp_ret18 * (3 - math_clamp_ret18 * 2) - math_clamp_ret19 * math_clamp_ret19 * (3 - math_clamp_ret19 * 2);
        v214 = v202 * 0.32;
        local math_clamp_ret20 = math.clamp((math_clamp_ret - 0.27) / 0.19999999999999996, 0, 1);
        local math_clamp_ret21 = math.clamp((math_clamp_ret - 0.57) / 0.27, 0, 1);
        v210 = math_clamp_ret20 * math_clamp_ret20 * (3 - math_clamp_ret20 * 2) - math_clamp_ret21 * math_clamp_ret21 * (3 - math_clamp_ret21 * 2);
    elseif p186 == "skill" or (v193 or (v194 or v192)) then
        local v215 = v192 and 0.48 or 0.4;
        local v216 = v192 and 0.7 or 0.6;
        local v217 = v192 and 0.8 or 0.78;
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.23, 0, 1);
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.76) / 0.24, 0, 1);
        local v218 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
        local v219 = v215 - 0.045;
        local v220 = v215 + 0.07;
        local math_clamp_ret4 = math.clamp((math_clamp_ret - v219) / (v215 + 0.058 - v219), 0, 1);
        local math_clamp_ret5 = math.clamp((math_clamp_ret - v220) / (v216 + 0.05 - v220), 0, 1);
        local v221 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2);
        local math_clamp_ret6 = math.clamp((math_clamp_ret - 0.01) / 0.095, 0, 1);
        local math_clamp_ret7 = math.clamp((math_clamp_ret - 0.11) / 0.13, 0, 1);
        local v222 = math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) - math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2);
        local v223 = v215 - 0.04;
        local v224 = v217 - 0.026;
        local math_clamp_ret8 = math.clamp((math_clamp_ret - v223) / (v215 + 0.07 - v223), 0, 1);
        local math_clamp_ret9 = math.clamp((math_clamp_ret - v224) / (v217 + 0.11 - v224), 0, 1);
        local v225 = math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2) - math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2);
        local math_clamp_ret10 = math.clamp((math_clamp_ret - v215) / (v216 - v215), 0, 1);
        local math_clamp_ret11 = math.clamp((math_clamp_ret - v216) / (v217 - v216), 0, 1);
        local v226 = v192 and 0.23 or 0.1;
        local v227 = v215 - 0.018;
        local math_clamp_ret12 = math.clamp((math_clamp_ret - v226) / (v215 - 0.039 - v226), 0, 1);
        local math_clamp_ret13 = math.clamp((math_clamp_ret - v227) / (v215 + 0.084 - v227), 0, 1);
        v202 = math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2) - math_clamp_ret13 * math_clamp_ret13 * (3 - math_clamp_ret13 * 2);
        local v228 = v215 - 0.018;
        local math_clamp_ret14 = math.clamp((math_clamp_ret - v228) / (v215 + 0.013 - v228), 0, 1);
        local math_clamp_ret15 = math.clamp((math_clamp_ret - v217) / (v217 + 0.034 - v217), 0, 1);
        v203 = math_clamp_ret14 * math_clamp_ret14 * (3 - math_clamp_ret14 * 2) - math_clamp_ret15 * math_clamp_ret15 * (3 - math_clamp_ret15 * 2);
        v205 = v225 * 0.54 + v221 * 0.46;
        local v229 = v217 - 0.018;
        local v230 = v217 + 0.07;
        local math_clamp_ret16 = math.clamp((math_clamp_ret - v229) / (v217 + 0.044 - v229), 0, 1);
        local math_clamp_ret17 = math.clamp((math_clamp_ret - v230) / (0.97 - v230), 0, 1);
        v204 = math_clamp_ret16 * math_clamp_ret16 * (3 - math_clamp_ret16 * 2) - math_clamp_ret17 * math_clamp_ret17 * (3 - math_clamp_ret17 * 2);
        local v231 = v217 + 0.034;
        local math_clamp_ret18 = math.clamp((math_clamp_ret - v231) / (0.93 - v231), 0, 1);
        local math_clamp_ret19 = math.clamp((math_clamp_ret - 0.94) / 0.06000000000000005, 0, 1);
        v211 = math_clamp_ret18 * math_clamp_ret18 * (3 - math_clamp_ret18 * 2) - math_clamp_ret19 * math_clamp_ret19 * (3 - math_clamp_ret19 * 2);
        local v232 = v215 - 0.16;
        local v233 = v217 + 0.008;
        local math_clamp_ret20 = math.clamp((math_clamp_ret - v232) / (v215 + 0.006 - v232), 0, 1);
        local math_clamp_ret21 = math.clamp((math_clamp_ret - v233) / (v217 + 0.14 - v233), 0, 1);
        v206 = math_clamp_ret20 * math_clamp_ret20 * (3 - math_clamp_ret20 * 2) - math_clamp_ret21 * math_clamp_ret21 * (3 - math_clamp_ret21 * 2);
        local v234 = v215 - 0.1;
        local math_clamp_ret22 = math.clamp((math_clamp_ret - v234) / (v215 + 0.014 - v234), 0, 1);
        local math_clamp_ret23 = math.clamp((math_clamp_ret - v217) / (v217 + 0.13 - v217), 0, 1);
        v210 = math_clamp_ret22 * math_clamp_ret22 * (3 - math_clamp_ret22 * 2) - math_clamp_ret23 * math_clamp_ret23 * (3 - math_clamp_ret23 * 2);
        v212 = (math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2) * 2 + -1 - math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2)) * v225;
        v214 = math.max(v202, v203 * 0.82, v222 * 0.43, v218 * 0.55 * (v192 and 1 or 0));

        if v193 then
            v201 = v218 * 0.83 - v222 * 0.37;
            v213 = v218 * -14 + v225 * 18 + v204 * 4;
            v207 = v218 * -0.95 + v225 * 0.62 + v212 * 0.24;
            local math_clamp_ret24 = math.clamp((math_clamp_ret - 0.36) / 0.25, 0, 1);
            local math_clamp_ret25 = math.clamp((math_clamp_ret - 0.68) / 0.2599999999999999, 0, 1);
            v208 = v218 * -0.82 + (math_clamp_ret24 * math_clamp_ret24 * (3 - math_clamp_ret24 * 2) - math_clamp_ret25 * math_clamp_ret25 * (3 - math_clamp_ret25 * 2)) * 1.27;
            v209 = v222 * 0.43;
        elseif v194 then
            local math_clamp_ret24 = math.clamp((math_clamp_ret - 0.01) / 0.19999999999999998, 0, 1);
            local math_clamp_ret25 = math.clamp((math_clamp_ret - 0.29) / 0.23000000000000004, 0, 1);
            v201 = (math_clamp_ret24 * math_clamp_ret24 * (3 - math_clamp_ret24 * 2) - math_clamp_ret25 * math_clamp_ret25 * (3 - math_clamp_ret25 * 2)) * 0.98 + v225 * 0.2;
            v213 = v218 * -7 + v225 * 23 + v222 * 5 - v211 * 7;
            v207 = v218 * 0.92 - v225 * 1.64 + v212 * 0.28;
            local math_clamp_ret26 = math.clamp((math_clamp_ret - 0.16) / 0.30999999999999994, 0, 1);
            local math_clamp_ret27 = math.clamp((math_clamp_ret - 0.66) / 0.18999999999999995, 0, 1);
            v208 = (math_clamp_ret26 * math_clamp_ret26 * (3 - math_clamp_ret26 * 2) - math_clamp_ret27 * math_clamp_ret27 * (3 - math_clamp_ret27 * 2)) * 0.99 - v204 * 0.43;
            local math_clamp_ret28 = math.clamp((math_clamp_ret - 0.26) / 0.18, 0, 1);
            local math_clamp_ret29 = math.clamp((math_clamp_ret - 0.63) / 0.20999999999999996, 0, 1);
            v209 = (math_clamp_ret28 * math_clamp_ret28 * (3 - math_clamp_ret28 * 2) - math_clamp_ret29 * math_clamp_ret29 * (3 - math_clamp_ret29 * 2)) * 0.83;
        elseif v192 then
            v201 = v218 * 1.1 - v222 * 0.52;
            v213 = v222 * 9 - v218 * 14 + v225 * 24 + v221 * 7 - v204 * 4;
            v207 = v218 * 0.72 - v225 * 1.17 + v212 * 0.41;
            local math_clamp_ret24 = math.clamp((math_clamp_ret - 0.07) / 0.21999999999999997, 0, 1);
            local math_clamp_ret25 = math.clamp((math_clamp_ret - 0.37) / 0.21999999999999997, 0, 1);
            local math_clamp_ret26 = math.clamp((math_clamp_ret - 0.42) / 0.21000000000000002, 0, 1);
            local math_clamp_ret27 = math.clamp((math_clamp_ret - 0.7) / 0.24, 0, 1);
            v208 = (math_clamp_ret24 * math_clamp_ret24 * (3 - math_clamp_ret24 * 2) - math_clamp_ret25 * math_clamp_ret25 * (3 - math_clamp_ret25 * 2)) * -0.74 + (math_clamp_ret26 * math_clamp_ret26 * (3 - math_clamp_ret26 * 2) - math_clamp_ret27 * math_clamp_ret27 * (3 - math_clamp_ret27 * 2)) * 0.91;
            v209 = v222 * 0.56 + v221 * 0.38;
        else
            v201 = v218 * 0.33 - v222 * 0.24;
            v213 = v222 * 7 - v218 * 3 + v225 * 6;
            v207 = v202 * 0.56 - v225 * 0.64 + v212 * 0.32;
            local math_clamp_ret24 = math.clamp((math_clamp_ret - 0.12) / 0.18, 0, 1);
            local math_clamp_ret25 = math.clamp((math_clamp_ret - 0.36) / 0.18000000000000005, 0, 1);
            local math_clamp_ret26 = math.clamp((math_clamp_ret - 0.35) / 0.26, 0, 1);
            local math_clamp_ret27 = math.clamp((math_clamp_ret - 0.68) / 0.21999999999999997, 0, 1);
            v208 = (math_clamp_ret24 * math_clamp_ret24 * (3 - math_clamp_ret24 * 2) - math_clamp_ret25 * math_clamp_ret25 * (3 - math_clamp_ret25 * 2)) * -0.51 + (math_clamp_ret26 * math_clamp_ret26 * (3 - math_clamp_ret26 * 2) - math_clamp_ret27 * math_clamp_ret27 * (3 - math_clamp_ret27 * 2)) * 0.68;
            v209 = v221 * 0.44;
        end;
    elseif v195 then
        local v235 = math_sin(v200 * 5) * 0.5 + 0.5;
        v202 = v235 * 0.25 + 0.37;
        v214 = v235 * 0.41 + 0.55;
        v206 = v235 * 0.17 + 0.21;
        v207 = math_sin(v200 * 3.2) * 0.44;
        v208 = -0.28 - v235 * 0.25;
        v201 = v235 * 0.15 + 0.21;
    elseif v196 then
        local math_clamp_ret2 = math.clamp((math_clamp_ret - 0) / 0.34, 0, 1);
        local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.67) / 0.32999999999999996, 0, 1);
        v201 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
        local math_clamp_ret4 = math.clamp((math_clamp_ret - 0.19) / 0.16999999999999998, 0, 1);
        local math_clamp_ret5 = math.clamp((math_clamp_ret - 0.63) / 0.24, 0, 1);
        v206 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2);
        v214 = v206 * 0.75;
        v213 = v201 * -13;
        v208 = v201 * -0.6;
        v207 = math_sin(math_clamp_ret * 3.141592653589793 * 2) * 0.54 * v201;
        local math_clamp_ret6 = math.clamp((math_clamp_ret - 0.66) / 0.15999999999999992, 0, 1);
        local math_clamp_ret7 = math.clamp((math_clamp_ret - 0.85) / 0.15000000000000002, 0, 1);
        v211 = math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) - math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2);
    end;

    local v236 = (p188 and 0.93 or v200 * 6.613879270715354 + math_sin(v200 * 2.1) * 0.35 + math_sin(v200 * 3.67) * 0.19) + v199 * (v202 * 0.39 - v205 * 0.28 + v204 * 0.2);
    local v237 = (math_sin(v200 * 3.13) * 0.5 + 0.5) * v199;
    local v238 = math_sin(v236 - 0.57) + math_sin(2 * v236 - 0.34) * 0.14;
    local v239 = math_sin(v200 * 1.93);
    local v240 = (v207 + math_sin(v236 - 0.36) * 0.22 + v239 * 0.16) * v199;
    local v241 = v199 * ((v191 and 5 or 3.4) * v205 - (v193 and 5.5 or 4.7) * v202 - v204 * 3.3 - v198 * 5 + math_cos(v236 - 0.27) * 1.48 + v211 * 1.35) + 72;
    local v242 = v199 * (v213 + (p186 == "fly" and -3 or 0) + math_sin(v236 - 1.04) * 5.3 - v202 * 7 + v205 * 3.4 - v204 * 5 + v211 * 4 - v198 * 10) + v197 * 7;
    local Vector2_new_ret = Vector2.new(v241, v199 * (v238 * 4.45 + v239 * 1.2 - v201 * 8.6 - v202 * 1.8 + v198 * 2 - v204 * 2 + v211 * 1.2) + 54 + v197 * 17);
    local v243 = math_rad(v242);
    local v244 = math_cos(v243);
    local v245 = math_sin(v243);
    local v246 = Vector2_new_ret + Vector2.new(v244 * 3 - v245 * 0, v245 * 3 + v244 * 0);
    local v247 = v199 * (math_sin(v236 - 0.82) * 4 + v240 * 3) * 0.52 + 5;
    local v248 = -4 - v199 * math_sin(v236 + 0.3) * 3;
    local v249 = math_rad(v242);
    local v250 = math_cos(v249);
    local v251 = math_sin(v249);
    local v252 = Vector2_new_ret + Vector2.new(v247 * v250 - v248 * v251, v247 * v251 + v248 * v250);
    local v253 = v199 * math.clamp(v202 * 0.78 + v201 * 0.3 + v204 * 0.17, 0, 1);

    if p190 then
        v253 = v199 * math.clamp(0.85 * p190.glide + 0.24 * p190.aim, 0, 1);
    end;

    local v254 = p188 and 0 or math.min(0.92, v209 + v198 * 0.5);
    p183.tint = Color3_new_ret:Lerp(Color3_fromRGB_ret3, v198 * 0.76):Lerp(Color3_fromRGB_ret2, v197);
    local v255 = v240 * 2 + 7;
    local v256 = -3 - v240 * 3;
    local v257 = math_rad(v242);
    local v258 = math_cos(v257);
    local v259 = math_sin(v257);
    wing(p183, v252 + Vector2.new(v255 * v258 - v256 * v259, v255 * v259 + v256 * v258), v236, true, v240, v253, v254, v197);
    local v260 = math_rad(v242);
    local v261 = math_cos(v260);
    local v262 = math_sin(v260);
    tail(p183, Vector2_new_ret + Vector2.new(v261 * -13 - v262 * 0, v262 * -13 + v261 * 0), v242, p188 and 0.34 or v200 * 4.14 + v239 * 0.48, v197, v208 * v199, v199 * (v205 - v204 * 0.41 + v240 * 0.46));
    local v263 = math_rad(v242);
    local v264 = math_cos(v263);
    local v265 = math_sin(v263);
    piece(p183, "Talons", Vector2_new_ret + Vector2.new(v264 * -9 - v265 * 8, v265 * -9 + v264 * 8), v242 + v199 * (math_sin(v236 - 1.68) * 14 + v205 * 12 - v202 * 9) - v197 * 12, 32, 34, 32, 13, 20, 1);
    piece(p183, "Spine", Vector2_new_ret, v242, 46, 15, 19, 21, 15, 12);
    local math_clamp_ret2 = math.clamp(p189 or ((v192 or v194) and 17 or (v193 and 11 or 1)) + v212 * 12, -34, 34);
    local v266 = v210 * v199;
    local v267 = v242 * 0.74 + v199 * (math_sin(v236 + 0.21) * 2.1 - v202 * 4 + v205 * 3);
    local v268 = v199 * (v205 * 0.07 - v202 * 0.13 - v204 * 0.06 + v239 * 0.024) + 1;
    local v269 = v237 * 0.047 + 1 + v199 * (v214 * 0.13 - v205 * 0.04);
    local v270 = v268 * 14;
    local v271 = math_rad(v267);
    local v272 = math_cos(v271);
    local v273 = math_sin(v271);
    local v274 = v246 + Vector2.new(v270 * v272 - v273 * 0, v270 * v273 + v272 * 0);
    local v275 = v267 * 0.51 + v199 * (math_sin(v236 - 0.22) * 5 - v202 * 9 + v211 * 6 + v240 * 5) + v266 * 0.31 * math_clamp_ret2;
    local v276 = v268 * 10;
    local v277 = v269 * -2;
    local v278 = math_rad(v275);
    local v279 = math_cos(v278);
    local v280 = math_sin(v278);
    local v281 = v274 + Vector2.new(v276 * v279 - v277 * v280, v276 * v280 + v277 * v279);
    local v282 = v275 * 0.56 + 6 + v199 * (math_sin(v236 - 1.04) * 4.4 + math_sin(v200 * 2.7) * 3 - v202 * 10 + v198 * 6 - v204 * 9 + v211 * 6 - (not v196 and 0 or v201 * 15)) + v197 * 10;
    local v283;

    if p188 then
        v283 = 0;
    else
        local v284 = v200 % 4.7;
        local math_clamp_ret3 = math.clamp((v284 - 0.78) / 0.04999999999999993, 0, 1);
        local math_clamp_ret4 = math.clamp((v284 - 0.89) / 0.05999999999999994, 0, 1);
        v283 = (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)) * (1 - v214);
    end;

    piece(p183, "Gorget", v246, v267, 64, 62, 18, 27, 0, 13, v268, v269);
    piece(p183, "Neck", v274, v275, 75, 62, 19, 27, 3, 13, v268, v269);
    local v285 = math_sin(v200 * 11) * 0.5 + 0.5;
    local v286 = math_rad(v267);
    local v287 = math_cos(v286);
    local v288 = math_sin(v286);
    piece(p183, "Pulse", v246 + Vector2.new(v287 * 13 - v288 * 6, v288 * 13 + v287 * 6), v267 - 29, 0, 96, 64, 48, 48, 24, v214 * 0.13 + 0.21, v214 * 0.18 + 0.28, (v237 * 0.19 + 0.08 + v214 * (v285 * 0.2 + 0.52)) * (1 - v197));
    local v289 = head(p183, v281, v282 + (math_clamp_ret2 - v282) * v266, math.clamp(v206 + v237 * 0.085 + v198 * 0.28 - v203 * 0.058 * v285, 0, 1), v199 * (math_sin(v236 - 1.66) * 7 + v202 * 9 - v205 * 10 - v198 * 12 + v211 * 4), v214, v203, math.max(v197, v198, v283), v200);
    wing(p183, v252, v236, false, v240, v253, v254, v197);

    return socket(p183, v289);
end;

function u2.Destroy(p290) -- Line: 365
    p290.root:Destroy();
    table.clear(p290.parts);
end;

function u2.new(p291: userdata, p292: number) -- Line: 370
    -- upvalues: u3 (copy), u1 (copy), Color3_new_ret (copy), u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "PolluxRig";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p292;
    local v293 = {};

    for i, v in u3 do
        local v294 = i;

        for _, v2 in v do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = v2;
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.Image = u1;
            ImageLabel.ZIndex = p292 + v294 - 1;
            ImageLabel.Parent = Frame;
            v293[v2] = ImageLabel;
        end;
    end;

    local v295 = setmetatable({
        dir = 1,
        opacity = 1,
        root = Frame,
        parts = v293,
        tint = Color3_new_ret,
        wingTip = Vector2.zero,
        tailTip = Vector2.zero
    }, u2);
    v295:Step(0, 1, "idle", 0, false);
    Frame.Parent = p291;

    return v295;
end;

return u2;