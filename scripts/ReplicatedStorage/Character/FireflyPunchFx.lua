-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local Shared = script.Parent.Parent.Shared;
local FireflySwordLevels = require(Shared.FireflySwordLevels);
local AssetImages = require(Shared.AssetImages);
local LocalActions = require(Shared.LocalActions);
local WorldSprites = require(Shared.WorldSprites);
local TileMath = require(Shared.TileMath);
local u1 = require(Shared.TileConfig).TILE_SIZE_Y / 32;
local u2 = AssetImages.Get("banner_fyrefly_fx.png");
local u3 = AssetImages.Get("battle_vfx_anim.png");
local u4 = AssetImages.Get("sam_wings_particles.png");
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(114, 255, 211);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 204, 122);
local math_cos = math.cos;
local math_sin = math.sin;
local u5 = WorldSprites.Layer("FireflyPunch");
local u6 = WorldSprites.Clock();
local v7 = {};
local u8 = {};

local function begin(p9: userdata, p10: userdata, p11: boolean, p12: number, p13: number) -- Line: 38
    -- upvalues: u8 (copy), GuiService (copy), u1 (copy), TileMath (copy)
    local Adornee = p9.Adornee;

    if not (Adornee and (Adornee:IsA("BasePart") and (p13 > p12 and (#u8 < 32 and not GuiService.ReducedMotionEnabled)))) then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return nil;
    end;

    local v14 = workspace_CurrentCamera:WorldToViewportPoint(Adornee.Position);
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v15 = ViewportSize.Y * 0.6;

    if v14.Z <= 0 or (v14.X < -v15 or (v14.X > ViewportSize.X + v15 or (v14.Y < -v15 or v14.Y > ViewportSize.Y + v15))) then
        return nil;
    end;

    local v16 = {
        motion = nil,
        broken = false,
        tile = nil,
        dir = 1,
        used = 0,
        anchor = Adornee,
        gui = p9,
        label = p10,
        sam = p11,
        born = os.clock() - p12,
        life = p13,
        center = Adornee.Position,
        pixel = u1,
        z = TileMath.PlaneZ() + 0.08,
        sprites = {}
    };
    table.insert(u8, v16);

    return v16;
end;

function v7.Swing(p17: userdata, p18: userdata, p19: string, p20: number, p21: table) -- Line: 62
    -- upvalues: begin (copy), u1 (copy)
    local v22 = begin(p17, p18, p19 == "SAM", p21.time, 0.55);

    if not v22 then
        return;
    end;

    local dir = p21.dir;
    v22.pixel = u1 * p20;
    v22.motion = p21;
    v22.dir = dir;
end;

local function visibleForm(p23: userdata?) -- Line: 69
    -- upvalues: FireflySwordLevels (copy), GuiService (copy)
    if not (p23 and (FireflySwordLevels.IsSword(p23:GetAttribute("HandId")) and not GuiService.ReducedMotionEnabled)) then
        return nil, nil;
    end;

    local Attribute = p23:GetAttribute("FireflyForm");

    if Attribute ~= "Firefly" and Attribute ~= "SAM" then
        return nil, nil;
    end;

    local TopianVisualRoot = p23:FindFirstChild("TopianVisualRoot");

    if TopianVisualRoot then
        TopianVisualRoot = TopianVisualRoot:FindFirstChild("TopianRig");
    end;

    local v24;

    if TopianVisualRoot then
        v24 = TopianVisualRoot:FindFirstChild("Firefly" .. Attribute);
    else
        v24 = TopianVisualRoot;
    end;

    if TopianVisualRoot and (TopianVisualRoot:IsA("BillboardGui") and (TopianVisualRoot.Enabled and (v24 and (v24:IsA("ImageLabel") and (v24.Visible and math.abs(v24.ImageRectSize.X) > 1))))) then
        return TopianVisualRoot, v24;
    end;

    return nil, nil;
end;

function v7.Active(p25: userdata?) -- Line: 85
    -- upvalues: visibleForm (copy)
    return visibleForm(p25) ~= nil;
end;

function v7.Impact(p26: table, p27: vector, p28: boolean) -- Line: 89
    -- upvalues: Players (copy), visibleForm (copy), LocalActions (copy), begin (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p26.userId);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    if not PlayerByUserId or PlayerByUserId:GetAttribute("FireflyForm") ~= p26.form then
        return false;
    end;

    local v29, v30 = visibleForm(PlayerByUserId);

    if not (v29 and v30) then
        return false;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v31 = ServerTimeNow - p26.at;

    if v31 < -0.15 or v31 > 0.8 then
        return false;
    end;

    local v32 = LocalActions.Own("Punch", PlayerByUserId, p26.at);

    if v32 and (v32.at <= p26.at and (v32.target - p27).Magnitude < 1) then
        v31 = ServerTimeNow - v32.at;
    end;

    local v33 = begin(v29, v30, p26.form == "SAM", math.clamp(v31, 0, 0.11), p28 and 0.78 or 0.41);

    if not v33 then
        return false;
    end;

    v33.tile = p27;
    v33.broken = p28;
    v33.dir = p27.X < v33.anchor.Position.X and -1 or 1;

    return true;
end;

local function draw(p34: table, p35: string, p36: number, p37: number, p38: number, p39: number, p40: number, p41: number, p42: number, p43: number, p44: number, p45: number?, p46) -- Line: 112
    -- upvalues: WorldSprites (copy), u5 (copy), Color3_new_ret (copy)
    if p44 < 0.035 or (p42 < 1 or p43 < 1) then
        return;
    end;

    local v47 = p34.used + 1;
    local v48 = p34.sprites[v47] or WorldSprites.Acquire(u5, p34.z, 0.72);

    if not v48 then
        return;
    end;

    local sprites = p34.sprites;
    p34.used = v47;
    sprites[v47] = v48;
    local dir = p34.dir;

    if dir < 0 then
        p36 = p36 + p38;
    end;

    WorldSprites.Look(v48, p35, Vector2.new(p36, p37), Vector2.new(dir * p38, p39));
    WorldSprites.Place(v48, p34.center.X + p40 * dir * p34.pixel, p34.center.Y - p41 * p34.pixel, p42 * p34.pixel, p43 * p34.pixel);
    WorldSprites.Style(v48, (p45 or 0) * dir, 1 - p44);
    WorldSprites.Tint(v48, p46 or Color3_new_ret);
end;

local function glint(p49: table, p50: number, p51: number, p52: number, p53: number, p54: number) -- Line: 127
    -- upvalues: draw (copy), u3 (copy)
    draw(p49, u3, 256, 448, 64, 64, p50, p51, p52, p52, p53, p54);
end;

local function firefly(p55: table, p56: number, p57: number, p58: number, p59: number, p60: number) -- Line: 131
    -- upvalues: draw (copy), u2 (copy)
    draw(p55, u2, math.floor(p60 * 24) % 4 * 16, 226, 16, 16, p56, p57, p58, p58, p59);
end;

local function streak(p61: table, p62: number, p63: number, p64: number, p65: number, p66: number) -- Line: 135
    -- upvalues: draw (copy), u2 (copy)
    draw(p61, u2, 168, 226, 48, 20, p62, p63, p64, p64 * 0.39, p65, p66);
end;

local function tip(p67: boolean, p68: number, p69: number) -- Line: 141
    -- upvalues: math_cos (copy), math_sin (copy)
    if p67 then
        local v70 = 87 - p68 * 100;
        local math_rad_ret = math.rad(v70);

        return (p69 + 44) * math_cos(math_rad_ret) + 7, (p69 + 39) * math_sin(math_rad_ret) + -49, v70 - 90;
    end;

    local v71 = (1 - (1 - p68) ^ 1.4) * 178 + -108;
    local math_rad_ret = math.rad(v71);

    return (p69 + 45) * math_cos(math_rad_ret) + 9, (p69 + 35) * math_sin(math_rad_ret) + -39, v71 + 90;
end;

local u72 = {
    Vector2.new(-16, -26),
    Vector2.new(-33, -28),
    Vector2.new(-45, -47),
    Vector2.new(-45, -65),
    Vector2.new(-28, -75)
};
local u73 = { Vector3.new(-12, -29, 22), Vector3.new(-12, -27, 9), Vector3.new(-12, -30, -32), Vector3.new(-11, -35, -57), Vector3.new(4, -31, 16), Vector3.new(11, -32, 40), Vector3.new(8, -31, 40), Vector3.new(1, -28, 37) };

local function twinCut(p74: table, p75: number) -- Line: 168
    -- upvalues: u73 (copy), math_cos (copy), math_sin (copy), draw (copy), u2 (copy), Color3_fromRGB_ret2 (copy), u3 (copy), Color3_fromRGB_ret (copy)
    if p75 <= 1 or p75 >= 7 then
        return;
    end;

    local v76 = math.clamp((p75 - 1) / 1.7, 0, 1) * math.clamp((7 - p75) / 2.3, 0, 1);
    local v77 = math.floor(p75) + 1;
    local v78 = u73[v77]:Lerp(u73[v77 + 1], p75 % 1);
    local math_rad_ret = math.rad(v78.Z);
    local v79 = v76 * 12 + 30;
    local v80 = v78.X + v79 * math_cos(math_rad_ret);
    local v81 = v78.Y + v79 * math_sin(math_rad_ret);
    draw(p74, u2, 168, 226, 48, 20, v80, v81, 39, 16, v76, v78.Z, Color3_fromRGB_ret2);
    draw(p74, u3, 256, 448, 64, 64, v80, v81, 22, 22, v76, v78.Z);

    for i = 1, 7 do
        local v82 = (p75 - 2.8 - i * 0.24) / 2.35;
        local v83;

        if v82 <= 0 or v82 >= 1 then
            v83 = i;
        else
            local v84 = v82 * 119 + -62;
            local math_rad_ret2 = math.rad(v84);
            local v85 = v76 * math_sin(3.141592653589793 * v82) ^ 0.55 * (1 - i * 0.105);
            local v86 = math_sin(3.141592653589793 * v82) * 5 + 38 + i * 1.2;
            local v87 = 34 - i * 2;
            local v88 = v86 * math_cos(math_rad_ret2) + -2 + v82 * 10;
            local v89 = v86 * 0.84 * math_sin(math_rad_ret2) + -33;
            local v90;

            if i <= 3 then
                v90 = Color3_fromRGB_ret2;
            else
                v90 = Color3_fromRGB_ret;
            end;

            draw(p74, u2, 168, 226, 48, 20, v88, v89, v87, v87 * 0.46, v85, v84 + 90, v90);
            v83 = i;
        end;
    end;
end;

local function swing(p91: table, p92: table) -- Line: 195
    -- upvalues: twinCut (copy), math_sin (copy), draw (copy), u2 (copy), u72 (copy), u3 (copy), tip (copy), u4 (copy), math_cos (copy)
    local time = p92.time;
    local sam = p91.sam;
    local v93;

    if sam then
        v93 = (p92.pose - 3.55) / 2.12;
    else
        v93 = (p92.pose - 4) / 5.2;
    end;

    local v94 = p92.air and not sam and 5 or 2;

    if sam then
        if p92.burning then
            twinCut(p91, p92.pose);
        end;

        for i = -1, 1, 2 do
            local math_clamp_ret = math.clamp((time - 0.035 - i * 0.015) / 0.308, 0, 1);
            local v95 = math_sin(3.141592653589793 * math_clamp_ret) ^ 2;
            local v96 = v95 * 36 + 15;
            draw(p91, u2, math.floor(time * 22 + i) % 4 * 24 + 68, 226, 24, 32, -20 - i * 4 - v96 * 0.27, i * 10 + -28 + v95 * 6, v95 * 7 + 10, v96, v95, -104 - i * 12 + math_clamp_ret * 18);
            local _ = i;
        end;
    elseif p92.pose < 4 then
        local v97 = math.floor(p92.pose) + 1;
        local v98 = u72[v97]:Lerp(u72[v97 + 1], p92.pose % 1);
        local v99 = math_sin(3.141592653589793 * p92.pose / 4);
        local v100 = v99 * 11 + 11;
        draw(p91, u3, 256, 448, 64, 64, v98.X, v98.Y, v100, v100, v99, p92.pose * 35);
    end;

    for i = 0, 5 do
        local v101 = v93 - i * 0.069;
        local v102;

        if v101 <= 0 or v101 >= 1 then
            v102 = i;
        else
            local v103, v104, v105 = tip(sam, v101, v94 + i * 0.55);
            local v106 = math.min(1, v101 * 6, (1 - v101) * 5) * (1 - i * 0.133);

            if i == 0 then
                local v107 = sam and 32 or 26;
                draw(p91, u3, 256, 448, 64, 64, v103, v104, v107, v107, v106, v101 * 79 + 18);
                v102 = i;
            elseif sam or i % 2 == 1 then
                local v108 = (sam and 30 or 23) - i * 2;
                draw(p91, u2, 168, 226, 48, 20, v103, v104, v108, v108 * 0.39, v106, v105);
                v102 = i;
            else
                draw(p91, u4, 160, 0, 32, 32, v103, v104, 16, 16, v106, v105);
                v102 = i;
            end;
        end;
    end;

    for i = 0, 6 do
        local v109 = (i + 1) / 8;
        local v110 = (time - 0.119 - v109 * (sam and 0.092 or 0.139)) / (i % 3 * 0.026 + 0.195);
        local v111;

        if v110 <= 0 or v110 >= 1 then
            v111 = i;
        else
            local v112, v113 = tip(sam, v109, v94 + 2);
            local v114 = 1 - (1 - v110) ^ 2;
            local v115 = v112 + (math_sin(i * 2.3) * 11 + 7) * v114;
            local v116 = v113 + ((sam and -24 or 12) * v114 + (sam and 13 or -29) * v110 * v110 + math_cos(i) * 4 * v110);
            local v117 = math_sin(3.141592653589793 * v110) ^ 0.68;

            if sam or i % 2 ~= 1 then
                local v118;

                if sam then
                    v118 = i % 2 == 1;
                else
                    v118 = sam;
                end;

                local v119 = (v118 and 20 or 16) - v110 * 9;
                local v120;

                if v118 then
                    v120 = math.floor(i / 2) % 2 + 3;
                else
                    v120 = i % 3 + 5;
                end;

                draw(p91, u4, v120 * 32, 0, 32, 32, v115, v116, v119, v119, v117, i * 37 + v110 * 119);
                v111 = i;
            else
                local v121 = 18 - v110 * 5;
                draw(p91, u2, math.floor((time + v109) * 24) % 4 * 16, 226, 16, 16, v115, v116, v121, v121, v117);
                v111 = i;
            end;
        end;
    end;

    if p92.follow then
        local math_clamp_ret = math.clamp((time - p92.follow) / (0.448 - p92.follow), 0, 1);
        local v122, v123, v124 = tip(sam, 1 - math_clamp_ret, math_sin(math_clamp_ret * 3.141592653589793) * 7 + 5);
        draw(p91, u2, 168, 226, 48, 20, v122, v123, 29, 11.31, math_sin(math_clamp_ret * 3.141592653589793), v124 + 180);
        draw(p91, u3, 256, 448, 64, 64, v122, v123, 22, 22, math_sin(math_clamp_ret * 3.141592653589793), v124);
    end;
end;

local function impact(p125: table, p126: number) -- Line: 259
    -- upvalues: u1 (copy), draw (copy), u2 (copy), u3 (copy), math_sin (copy), math_cos (copy), u4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local center = p125.center;
    local v127 = p125.anchor.Position + p125.gui.StudsOffsetWorldSpace;
    local v128 = (v127.X - center.X) / u1 * p125.dir;
    local v129 = (center.Y - v127.Y) / u1 - (p125.sam and 43 or 22);
    local v130 = p126 - 0.11;

    if v130 < 0 then
        local math_sqrt_ret = math.sqrt(v128 * v128 + v129 * v129);

        if math_sqrt_ret > 38 then
            local v131 = (1 - p126 / 0.11) * (1 - 17 / math_sqrt_ret);
            local math_min_ret = math.min(math_sqrt_ret * 0.63, 42);
            local math_atan2_ret = math.atan2(-v129, -v128);
            local math_deg_ret = math.deg(math_atan2_ret);
            draw(p125, u2, 168, 226, 48, 20, v128 * v131, v129 * v131, math_min_ret, math_min_ret * 0.39, 0.94, math_deg_ret);
        end;

        return;
    end;

    local broken = p125.broken;
    local sam = p125.sam;
    local math_clamp_ret = math.clamp(v130 / (broken and 0.38 or 0.26), 0, 1);
    local v132 = 1 - (1 - math_clamp_ret) ^ 3;

    if math_clamp_ret < 1 then
        local v133 = ((broken and 82 or 52) - 17) * v132 + 17;
        local math_floor_ret = math.floor(math_clamp_ret * 8);
        local math_min_ret = math.min(7, math_floor_ret);
        draw(p125, u3, math_min_ret * 64, 320, 64, 64, 0, 0, v133, v133, 1 - math_clamp_ret * math_clamp_ret);
        local v134 = v133 * 1.07;
        draw(p125, u3, 256, 448, 64, 64, 0, 0, v134, v134, math.max(0, 1 - math_clamp_ret * 2.3), sam and 45 or 18);

        if sam then
            local v135 = math.floor(math_clamp_ret * 7) + 1;
            draw(p125, u3, math.min(6, v135) * 64, 384, 64, 64, 0, 0, v133, v133, 1 - math_clamp_ret * math_clamp_ret);

            if broken then
                draw(p125, u2, math_min_ret % 4 * 128, math.floor(math_min_ret / 4) * 112, 128, 112, 0, 0, v133 * 1.12, v133, math_sin(3.141592653589793 * math_clamp_ret) * 0.72);
            end;
        elseif broken then
            local math_floor_ret2 = math.floor(math_clamp_ret * 4);
            draw(p125, u3, math.min(3, math_floor_ret2) * 64, 448, 64, 64, 0, v132 * -6, v133, v133 * 0.82, (math_sin(3.141592653589793 * math_clamp_ret)));
        else
            draw(p125, u2, 168, 226, 48, 20, 0, 0, v133, v133 * 0.39, 1 - math_clamp_ret, 48);
        end;
    end;

    local v136 = broken and 10 or 5;

    for i = 1, v136 do
        local math_clamp_ret2 = math.clamp((v130 - i % 3 * 0.013) / (broken and 0.43 or 0.25), 0, 1);
        local v137;

        if math_clamp_ret2 <= 0 or math_clamp_ret2 >= 1 then
            v137 = i;
        else
            local v138 = i * 3.141592653589793 * 2 / v136 + (sam and 0.31 or 0.86);
            local v139 = ((broken and 29 or 13) + i % 3 * 5) * (1 - (1 - math_clamp_ret2) ^ 2) + 5;
            local v140 = math_cos(v138) * v139;
            local v141 = math_sin(v138) * v139 - math_clamp_ret2 * 12 + math_clamp_ret2 * 20 * math_clamp_ret2;
            local math_min_ret = math.min(1, 2 - math_clamp_ret2 * 2);

            if sam and math_clamp_ret2 < 0.46 then
                local v142 = (broken and 30 or 21) * (1 - math_clamp_ret2);
                local math_deg_ret = math.deg(v138);
                draw(p125, u2, 168, 226, 48, 20, v140, v141, v142, v142 * 0.39, math_min_ret, math_deg_ret);
                v137 = i;
            elseif sam or i % 2 ~= 0 then
                local v143 = (broken and 25 or 18) * (1 - math_clamp_ret2 * 0.45);
                local v144;

                if sam then
                    v144 = Color3_fromRGB_ret2;
                else
                    v144 = Color3_fromRGB_ret;
                end;

                draw(p125, u4, (i % 2 == 0 and 6 or 5) * 32, 0, 32, 32, v140, v141, v143, v143, math_min_ret, math_clamp_ret2 * 180, v144);
                v137 = i;
            else
                draw(p125, u2, math.floor((p126 + i * 0.13) * 24) % 4 * 16, 226, 16, 16, v140, v141 - math_clamp_ret2 * 14 * math_clamp_ret2, 17, 17, math_min_ret);
                v137 = i;
            end;
        end;
    end;

    if broken and v130 > 0.19 then
        local math_clamp_ret2 = math.clamp((v130 - 0.19) / 0.48, 0, 1);
        local v145 = v128 * math_clamp_ret2;
        local v146 = v129 * math_clamp_ret2 - math_sin(3.141592653589793 * math_clamp_ret2) * 25;
        draw(p125, u3, 256, 448, 64, 64, v145, v146, 24, 24, math_sin(3.141592653589793 * math_clamp_ret2), math_clamp_ret2 * 45);

        if not sam then
            local v147 = math_sin(3.141592653589793 * math_clamp_ret2);
            draw(p125, u2, math.floor(p126 * 24) % 4 * 16, 226, 16, 16, v145, v146, 21, 21, v147);
        end;
    end;
end;

function v7.Step(p148: number) -- Line: 332
    -- upvalues: u5 (copy), u8 (copy), WorldSprites (copy), u6 (copy), GuiService (copy), impact (copy), swing (copy)
    if not next(u5.canvases) and #u8 == 0 then
        return;
    end;

    if not WorldSprites.Due(u6, p148, WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(u5);

    for i = #u8, 1, -1 do
        local v149 = u8[i];
        local v150 = p148 - v149.born;
        v149.used = 0;
        local motion = v149.motion;

        if v149.life > v150 and (not motion or motion.live) and (v149.label.Parent and (v149.label.Visible and (v149.gui.Enabled and (v149.anchor.Parent and not GuiService.ReducedMotionEnabled)))) then
            if v149.tile then
                v149.center = v149.tile;
                impact(v149, v150);
            elseif motion then
                v149.center = v149.anchor.Position + v149.gui.StudsOffsetWorldSpace + Vector3.new(motion.offset.X, -motion.sole - motion.offset.Y, 0) * v149.pixel;
                swing(v149, motion);
            end;
        else
            table.remove(u8, i);
        end;

        local _ = i;

        for i2 = #v149.sprites, v149.used + 1, -1 do
            WorldSprites.Release(v149.sprites[i2]);
            v149.sprites[i2] = nil;
            local _ = i2;
        end;
    end;
end;

function v7.Clear() -- Line: 359
    -- upvalues: u8 (copy), WorldSprites (copy), u5 (copy)
    table.clear(u8);
    WorldSprites.Clear(u5);
end;

return v7;