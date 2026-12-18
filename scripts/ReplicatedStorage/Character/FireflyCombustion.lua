-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local GameAudio = require(Shared.GameAudio);
local FireflyFlight = require(script.Parent.FireflyFlight);
local Draw = FireflyFlight.Draw;
local CANVAS_PX = require(script.Parent.TopianRig).CANVAS_PX;
local u1 = AssetImages.Get("battle_vfx_anim.png");
local u2 = AssetImages.Get("banner_fyrefly_fx.png");
local u3 = AssetImages.Get("sam_wings_particles.png");
local Color3_fromRGB_ret = Color3.fromRGB(120, 255, 209);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 195, 89);
local Color3_new_ret = Color3.new(1, 1, 1);
local math_sin = math.sin;
local math_cos = math.cos;
local math_round = math.round;
local v7 = {
    Begin = function(p4: userdata, p5: number) -- Line: 26, Name: Begin
        local Frame = Instance.new("Frame");
        Frame.Name = "FireflyCombustion";
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.Parent = p4;

        return {
            used = 0,
            opacity = 1,
            observed = false,
            fired = false,
            last = (-1 / 0),
            bank = 0,
            speed = 0,
            pose = nil,
            facing = 0,
            reduced = false,
            cooling = false,
            dx = 0,
            dy = 0,
            at = p5,
            root = Frame,
            sprites = {}
        };
    end,

    Finish = function(p6: table) -- Line: 39, Name: Finish
        p6.root:Destroy();
        table.clear(p6.sprites);
    end
};

local function ease(p8: number, p9: number, p10: number) -- Line: 44
    local math_clamp_ret = math.clamp((p8 - p9) / (p10 - p9), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function wings(p11: table, p12: number, p13: number, p14: number, p15: number, p16: number) -- Line: 51
    -- upvalues: math_sin (copy), math_cos (copy), Draw (copy), u1 (copy)
    local bank = p11.bank;
    local v17 = p12 * 2 * 3.141592653589793 / 1.6;

    for i = -1, 1, 2 do
        local v18 = i == p13;
        local math_clamp_ret = math.clamp((bank - 0.04) / 0.75, 0, 1);
        local v19 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
        local v20 = p14 + i * 4 - p13 * v19 * (v18 and 14 or 5);
        local v21 = i;

        for i2 = 0, 2 do
            local v22 = p12 - i2 * 0.055;
            local v23;

            if p11.reduced then
                v23 = 1;
            else
                local math_clamp_ret2 = math.clamp((v22 - 0.075) / 0.265, 0, 1);
                v23 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * (1 - p16);
            end;

            local v24;

            if v23 <= 0 then
                v24 = i2;
            else
                local v25 = p11.reduced and 0 or math_sin(v17 - i2 * 0.55) * (i2 + 4);
                local v26 = 57 - i2 * 25 + v25 + (1 - v23) * 33;
                local v27 = (45 - i2 * 7) * (v23 * 0.77 + 0.23);
                local v28, v29;

                if v18 then
                    v28 = v26 + v19 * (i2 * 40 + 69);
                    v29 = v27 * (1 - v19 * 0.12);
                else
                    v28 = v26 - bank * (29 - i2 * 5);
                    v29 = v27 * (bank * 0.18 + 1);
                end;

                local math_rad_ret = math.rad(v28);
                local v30 = v21 * math_cos(math_rad_ret) * v29 * 0.56;
                local v31 = -math_sin(math_rad_ret) * v29 * 0.56;
                local v32 = p15 + i2 * 3;
                local v33 = v23 * (1 - i2 * 0.095) * (not v18 and 1 or 1 - bank * 0.28);
                Draw(p11, v18 and 59 or 60, u1, 64, 384, 64, 64, v20 + v30, v32 + v31, v29, v29, v21 * (45 - v28), v33, nil, v21 < 0);

                if i2 == 0 and not p11.reduced then
                    local v34 = (math_cos(v17 * 2 - v21 * 0.7) * 0.5 + 0.5) ^ 4;
                    Draw(p11, 61, u1, 256, 448, 64, 64, v20 + v30 * 2, v32 + v31 * 2, 18, 18, v21 * 22, v34 * v33);
                    v24 = i2;
                else
                    v24 = i2;
                end;
            end;
        end;
    end;
end;

local function wake(p35: table, p36: number, p37: number, p38: number, p39: number, p40: number) -- Line: 91
    -- upvalues: math_sin (copy), Draw (copy), u2 (copy), math_cos (copy), Color3_new_ret (copy), Color3_fromRGB_ret (copy)
    if p35.speed < 0.04 then
        return;
    end;

    local math_sqrt_ret = math.sqrt(p39 * p39 + p40 * p40);

    if math_sqrt_ret >= 15 then
        p35.dx = -p39 / math_sqrt_ret;
        p35.dy = p40 / math_sqrt_ret;
    end;

    local dx = p35.dx;
    local dy = p35.dy;
    local math_atan2_ret = math.atan2(-dy, -dx);
    local math_deg_ret = math.deg(math_atan2_ret);

    for i = 0, 5 do
        local v41 = (p36 * 2.55 + i / 6) % 1;
        local v42 = v41 * (p35.speed * 57 + 53) + 41;
        local v43 = p36 * 9 - v41 * 6;
        local v44 = math_sin(v43) * (v41 * 7 + 2);
        local v45 = math_deg_ret - math_cos(v43) * 14;
        local speed = p35.speed;
        local math_clamp_ret = math.clamp((v41 - 0) / 0.15, 0, 1);
        Draw(p35, 57, u2, i % 4 * 48 + 168, 226, 48, 20, p37 + v42 * dx - v44 * dy, p38 + v42 * dy + v44 * dx, 34 - v41 * 15, 14 - v41 * 9, v45, speed * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) * (1 - v41 * v41), Color3_new_ret:Lerp(Color3_fromRGB_ret, v41));
        local _ = i;
    end;
end;

local function armor(p46: table, p47: table, p48: number, p49: number, p50: string) -- Line: 113
    -- upvalues: math_sin (copy), Draw (copy), u2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u1 (copy)
    local v51 = p49 * p47[1];
    local v52 = p47[2];
    local v53 = p49 * p47[3];
    local v54 = p47[4];
    local v55 = p46.reduced and 0.5 or math_sin(p48 * 5) * 0.5 + 0.5;
    local v56 = p50 == "boost" and 54 or 0;
    Draw(p46, 65, u2, 190, 233, 23, 6, v51 - p49 * 2, v52 + 1, 8, 2, p49 * (38 - v56), v55 * 0.24 + 0.7, Color3_fromRGB_ret2);
    Draw(p46, 65, u2, 190, 233, 23, 6, v51 + p49 * 3, v52 + 3, 5, 2, p49 * (-65 - v56), 0.9 - v55 * 0.19, Color3_fromRGB_ret);
    Draw(p46, 66, u2, 190, 233, 23, 6, v53, v54, 6, 2, p49 * 40, 1, Color3_fromRGB_ret);
    Draw(p46, 67, u1, 256, 448, 64, 64, v53 + p49, v54, v55 * 6 + 12, 10, p49 * 6, 0.78);
end;

local function ignite(p57: table, p58: number, p59: number, p60: table) -- Line: 129
    -- upvalues: Draw (copy), u1 (copy), math_sin (copy), math_cos (copy), u3 (copy)
    local v61 = p59 * p60[1];
    local v62 = p60[2];
    local math_clamp_ret = math.clamp((p58 - 0) / 0.18, 0, 1);
    local math_clamp_ret2 = math.clamp((p58 - 0.18) / 0.13, 0, 1);
    local v63 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    Draw(p57, 68, u1, 256, 448, 64, 64, p60[3] * p59, p60[4], v63 * 78, v63 * 33, 9, v63);
    local math_clamp_ret3 = math.clamp((p58 - 0.08) / 0.43, 0, 1);
    local v64 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
    local v65 = v64 * 121 + 26;
    local math_clamp_ret4 = math.clamp((p58 - 0.06) / 0.09, 0, 1);
    Draw(p57, 58, u1, 384, 448, 64, 64, v61, v62, v65, v65, v64 * 122, (1 - v64) * (math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)));

    for i = 0, 7 do
        local v66 = (p58 - 0.18 - i % 3 * 0.026) / 0.61;
        local v67;

        if v66 <= 0 or v66 >= 1 then
            v67 = i;
        else
            local v68 = i * 3.141592653589793 * 0.25 - 0.3 + v66 * 0.42;
            local v69 = (math_sin(i * 5) * 11 + 52) * (1 - (1 - v66) ^ 3) + 18;
            local v70 = v61 + v69 * math_cos(v68);
            local v71 = v62 + v69 * 0.74 * math_sin(v68) - v66 * 19 + v66 * 21 * v66;
            local v72 = 30 - v66 * 17;
            local v73;

            if v66 < 0.57 then
                v73 = i % 5;
            else
                v73 = i % 3 + 5;
            end;

            local v74 = math.deg(v68) + v66 * 132;
            local math_clamp_ret5 = math.clamp((v66 - 0) / 0.09, 0, 1);
            local math_clamp_ret6 = math.clamp((v66 - 0.55) / 0.44999999999999996, 0, 1);
            Draw(p57, 63, u3, v73 * 32, 0, 32, 32, v70, v71, v72, v72, v74, math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2)));
            v67 = i;
        end;
    end;
end;

function v7.Step(p75: table, p76: number, p77: number, p78: number, p79: number, p80: string, p81: number, p82: number, p83: number, p84: boolean, p85: number?, p86: any) -- Line: 150
    -- upvalues: FireflyFlight (copy), math_round (copy), CANVAS_PX (copy), GameAudio (copy), wings (copy), armor (copy), math_sin (copy), wake (copy), ignite (copy)
    local math_max_ret = math.max(0, p76 - p75.at);
    local v87 = p85 ~= nil;
    local math_clamp_ret = math.clamp(((p85 or 0) - 0) / 0.35, 0, 1);
    local v88 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v89 = FireflyFlight.Pose(p80, p81);
    local v90;

    if p86 then
        v90 = p86.rotation;
    else
        v90 = nil;
    end;

    p75.rotation = v90;
    p75.root.Position = UDim2.fromScale(math_round(p79) / CANVAS_PX, math_round(p78) / CANVAS_PX);
    local v91 = p76 - p75.last;

    if v91 < 0.03125 and (p75.pose == v89 and (p75.facing == p77 and (p75.reduced == p84 and (p75.cooling == v87 and v88 < 1)))) then
        return;
    end;

    p75.last = p76;
    p75.pose = v89;
    p75.facing = p77;
    p75.reduced = p84;
    p75.cooling = v87;
    p75.opacity = 1 - v88;

    if p84 or v87 then
        p75.fired = true;
    elseif math_max_ret < 0.18 then
        p75.observed = true;
    elseif not p75.fired then
        p75.fired = true;
        local Parent = p75.root.Parent;
        local v92;

        if Parent and Parent:IsA("BillboardGui") then
            v92 = Parent.Adornee;
        else
            v92 = nil;
        end;

        if p75.observed and (math_max_ret < 0.32999999999999996 and (v92 and v92:IsA("BasePart"))) then
            GameAudio.Play("BattleAirRelease", v92.Position, 0.78, 0.91);
        end;
    end;

    local used = p75.used;
    p75.used = 0;
    local v93 = p80 == "boost" and 1 or (p80 == "glide" and 0.63 or (p80 == "fly" and 0.77 or (p80 == "punch" and 0.16 or 0)));

    if p86 then
        v93 = v93 * (1 - 0.77 * p86.braking);
    end;

    local v94 = (math.sqrt(p82 * p82 + p83 * p83) - 94) / 121;
    local math_clamp_ret2 = math.clamp(v94, 0, 1);
    local v95 = 1 - math.exp(v91 * -12);
    p75.bank = p84 and 0 or p75.bank + (v93 - p75.bank) * v95;
    p75.speed = p84 and 0 or p75.speed + (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - p75.speed) * v95;
    wings(p75, math_max_ret, p77, p77 * v89[1], v89[2], v88);
    armor(p75, v89, math_max_ret, p77, p80);

    if not p84 then
        local math_clamp_ret3 = math.clamp((math_max_ret - 0.09) / 0.31000000000000005, 0, 1);
        local v96 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * (math_sin(math_max_ret * 4.2) * 0.38 + 0.62) * (1 - v88);
        FireflyFlight.Jets(p75, v89, math_max_ret, p77, v96, p86, p75.bank);
        wake(p75, math_max_ret, p77 * (v89[1] - 12), v89[2] + 3, p82, p83);

        if math_max_ret < 0.85 and not v87 then
            ignite(p75, math_max_ret, p77, v89);
        end;
    end;

    for i = p75.used + 1, used do
        p75.sprites[i].Visible = false;
        local _ = i;
    end;
end;

return v7;