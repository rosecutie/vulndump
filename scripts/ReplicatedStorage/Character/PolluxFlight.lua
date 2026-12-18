-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Shared = script.Parent.Parent.Shared;
local PolluxRig = require(Shared.PolluxRig);
local PolluxWake = require(script.Parent.PolluxWake);
local u1 = require(Shared.TileConfig).TILE_SIZE_Y / 32;
local u2 = {};
u2.__index = u2;

function u2.new(p3: userdata, p4: userdata) -- Line: 19
    -- upvalues: PolluxRig (copy), PolluxWake (copy), u2 (copy)
    p4.ImageTransparency = 1;
    local v5 = {
        origin = nil,
        side = 0,
        speed = 0,
        idle = 0,
        pitch = 0,
        face = 1,
        readyAt = 0,
        rig = PolluxRig.new(p4, 9),
        wake = PolluxWake.new(p3),
        sprite = p4,
        pose = {
            bank = 0,
            glide = 0,
            dive = 0,
            look = 0,
            aim = 0,
            cast = 0,
            kick = 0
        },
        velocity = Vector2.zero,
        clock = math.random() * 4
    };

    return setmetatable(v5, u2);
end;

function u2.Hide(p6) -- Line: 29
    if p6.origin then
        p6.wake:Hide();
    end;

    p6.origin = nil;
end;

function u2.Destroy(p7) -- Line: 34
    p7.wake:Destroy();
    p7.rig:Destroy();
end;

local function follow(p8: number, p9: number, p10: number, p11: number) -- Line: 39
    return p9 + (p8 - p9) * math.exp(-p10 * p11);
end;

local function rotate(p12, p13: number) -- Line: 43
    local math_cos_ret = math.cos(p13);
    local math_sin_ret = math.sin(p13);

    return Vector2.new(math_cos_ret * p12.X - math_sin_ret * p12.Y, math_sin_ret * p12.X + math_cos_ret * p12.Y);
end;

function u2.Step(p14: any, p15: number, p16: number, p17, p18, p19: number, p20: string, p21: number, p22: number, p23: vector?, p24: number?, p25: vector?) -- Line: 48
    -- upvalues: GuiService (copy), u1 (copy)
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local origin = p14.origin;
    local pose = p14.pose;
    p14.origin = p18;

    if origin and (p18 - origin).Magnitude <= 350 then
        if p16 > 0 then
            local v26 = (p18 - origin) / p16;
            local Vector2_new_ret = Vector2.new(math.clamp(v26.X, -370, 370), (math.clamp(v26.Y, -430, 430)));
            p14.velocity = p14.velocity:Lerp(Vector2_new_ret, 1 - math.exp(p16 * -11));
        end;
    else
        if origin then
            p14.wake:Hide();
        end;

        p14.velocity = Vector2.zero;
        p14.side = -p19 * 69;
        p14.speed = 0;
        p14.face = p19;
        p14.pitch = 0;
        p14.idle = 0;
        p14.readyAt = p15;
        pose.glide = 0;
        pose.dive = 0;
        pose.look = 0;
        pose.aim = 0;
        pose.cast = 0;
        pose.kick = 0;
    end;

    local v27 = -p19 * 69;
    local v28 = p14.side - v27;
    local v29 = ReducedMotionEnabled and 9 or 10;
    local math_exp_ret = math.exp(-v29 * p16);
    local v30 = (p14.speed + v29 * v28) * p16;
    p14.side = v27 + (v28 + v30) * math_exp_ret;
    p14.speed = (p14.speed - v29 * v30) * math_exp_ret;
    local v31 = p14.velocity.X / 270;
    local v32 = p14.velocity.Y / 320;
    local v33 = p14.side - (ReducedMotionEnabled and 0 or 14 * v31);
    local math_max_ret = math.max(0, 1 - (v33 / 69) ^ 2);
    local math_clamp_ret = math.clamp(p14.speed / 490, -1, 1);
    local v34 = (p20 == "Walk" or (p20 == "Jump" or (p20 == "Fall" or p14.velocity.Magnitude > 32))) and true or math.abs(math_clamp_ret) > 0.1;
    local math_max_ret2 = math.max(p22, p24 or 0);
    local v35 = p22 < math_max_ret2;

    if not v35 then
        p25 = p23;
    end;

    local v36 = p15 - math_max_ret2;
    local v37;

    if p25 and (p14.readyAt < math_max_ret2 and (v36 >= 0 and v36 < 0.45)) then
        v37 = Vector2.new(p25.X, -p25.Y) / u1;
    else
        v37 = nil;
    end;

    local v38;

    if v37 == nil then
        v38 = false;
    else
        v38 = v36 < 0.23;
    end;

    local v39 = v38 and 1 or 0;
    pose.aim = v39 + (pose.aim - v39) * math.exp(-(v38 and 46 or 14) * p16);
    local v40 = v38 and v36 < 0.19 and 1 or 0;
    pose.cast = v40 + (pose.cast - v40) * math.exp(p16 * -25);
    local v41 = v38 and (v36 > 0.075 and v36 < 0.14) and 1 or 0;
    pose.kick = v41 + (pose.kick - v41) * math.exp(p16 * -21);
    p14.idle = (v34 or v37) and 0 or p14.idle + p16;
    local v42 = 1 - math.abs(p14.idle % 6.8 - 3.8);
    local math_clamp_ret2 = math.clamp(v42, 0, 1);
    local v43 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    pose.look = v43 + (pose.look - v43) * math.exp(p16 * -9);
    pose.bank = math_clamp_ret;
    pose.dive = math.clamp(v32, 0, 1);
    local v44 = math.abs(v31) * 0.66 + math.abs(math_clamp_ret) * 0.42 + pose.dive;
    local math_clamp_ret3 = math.clamp(v44, 0, 1);
    pose.glide = math_clamp_ret3 + (pose.glide - math_clamp_ret3) * math.exp(p16 * -8);
    p14.clock = p14.clock + p16 * (math.abs(math_clamp_ret) * 0.35 + 1 + math.max(0, -v32) * 0.45 - 0.47 * pose.glide);
    local v45 = -32 - math_max_ret * (ReducedMotionEnabled and 16 or 40);

    if not ReducedMotionEnabled then
        v45 = v45 + (math.sin(p14.clock * 2.9) * 3.5 - 15 * v32 * (1 - math_max_ret) + 9 * pose.look - 5 * pose.aim);
        v33 = v33 + (-p14.side / 69 * (14 * pose.look - 4 * pose.kick) + math.sin(p14.clock * 1.9) * 3);
    end;

    local v46 = p18 + Vector2.new(v33, v45);
    local v47;

    if v37 then
        v47 = v37 - v46;
    else
        v47 = Vector2.zero;
    end;

    if v37 and v36 < 0.31 then
        if math.abs(v47.X) > 4 then
            p14.face = math.sign(v47.X);
        end;
    elseif math.abs(v33) > 3 then
        p14.face = -math.sign(v33);
    end;

    local Y = v47.Y;
    local math_abs_ret = math.abs(v47.X);
    local math_atan2_ret = math.atan2(Y, math_abs_ret);
    local math_deg_ret = math.deg(math_atan2_ret);
    local v48 = 22 * v32 + 0.056 * v33 * math_clamp_ret - math.abs(math_clamp_ret) * 8;
    local math_clamp_ret4 = math.clamp(v48, -26, 25);
    local math_clamp_ret5 = math.clamp(math_deg_ret * 0.51, -39, 39);
    local v49 = p14.face * (math_clamp_ret4 + (math_clamp_ret5 - math_clamp_ret4) * pose.aim);
    p14.pitch = ReducedMotionEnabled and 0 or v49 + (p14.pitch - v49) * math.exp(-(v38 and 32 or 11) * p16);
    local v50 = p14.rig:Step(p14.clock, p14.face, "world", 0, ReducedMotionEnabled, math_deg_ret - p14.pitch * p14.face, pose);
    local v51;

    if ReducedMotionEnabled then
        v51 = 1;
    else
        local v52 = math.abs(v33) / 48;
        v51 = math.min(1, v52);
    end;

    local v53 = Vector2.new((v51 * 0.62 * (2 - v51) + 0.38) * 144, 96) * p21;
    local Vector2_new_ret = Vector2.new(0.5, 0.5);
    local math_rad_ret = math.rad(p14.pitch);
    local v54 = (v50 - Vector2_new_ret) * v53;
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);
    local Vector2_new_ret2 = Vector2.new(math_cos_ret * v54.X - math_sin_ret * v54.Y, math_sin_ret * v54.X + math_cos_ret * v54.Y);
    local v55 = (p14.rig.tailTip - Vector2_new_ret) * v53;
    local math_cos_ret2 = math.cos(math_rad_ret);
    local math_sin_ret2 = math.sin(math_rad_ret);
    local Vector2_new_ret3 = Vector2.new(math_cos_ret2 * v55.X - math_sin_ret2 * v55.Y, math_sin_ret2 * v55.X + math_cos_ret2 * v55.Y);
    p14.sprite.Size = UDim2.fromScale(v53.X / p17.X, v53.Y / p17.Y);
    p14.sprite.Position = UDim2.fromScale(0.5 + v33 / p17.X, 0.5 + v45 / p17.Y);
    p14.sprite.Rotation = p14.pitch;
    p14.wake:Step(p15, p17, p18, v46 + Vector2_new_ret2, v46 + Vector2_new_ret3, v34, ReducedMotionEnabled, not v37 and 0 or math_max_ret2, v37, v35);

    return v46, Vector2_new_ret2;
end;

return u2;