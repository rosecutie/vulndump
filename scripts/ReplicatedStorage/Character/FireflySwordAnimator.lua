-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TopianRig = require(script.Parent.TopianRig);
local FireflyMetamorphosis = require(script.Parent.FireflyMetamorphosis);
local FireflyCombustion = require(script.Parent.FireflyCombustion);
local FireflyFlight = require(script.Parent.FireflyFlight);
local FireflyPersonality = require(script.Parent.FireflyPersonality);
local FireflyPunchFx = require(script.Parent.FireflyPunchFx);
local Shared = script.Parent.Parent.Shared;
local FireflySwordLevels = require(Shared.FireflySwordLevels);
local FireflyFrames = require(Shared.FireflyFrames);
require(Shared.ItemRenderer);
local runSpeed = require(Shared.Kinematics2D).GAME.runSpeed;
local FIREFLY_DURATION = require(Shared.DungeonConfig).FIREFLY_DURATION;
local v1 = {};
local CANVAS_PX = TopianRig.CANVAS_PX;
local u2 = {
    hover = 19,
    glide = 25,
    boost = 30,
    fly = 30,
    rise = 27,
    dip = 23,
    brake = 19,
    punch = 22,
    palm = 19
};
local u3 = FireflyFrames.Get("Firefly", "idle", 0);
local u4 = FireflyFrames.Get("SAM", "hover", 0);
local u5 = FireflyFrames.Get("Sword", "idle", 0);
local u6 = { -44, -78, -122, -93, -70, -41, -28, -31, -37 };
local u7 = { 0, 0.033, 0.068, 0.101, 0.126, 0.146, 0.167, 0.195, 0.232, 0.283, 0.34, 0.398 };
local u8 = { 0, 0.041, 0.077, 0.109, 0.137, 0.162, 0.217, 0.276, 0.337, 0.407 };
local Color3_new_ret = Color3.new(1, 1, 1);

local function create(p9: number) -- Line: 75
    return {
        labels = {},
        current = nil,
        form = "",
        active = false,
        body = false,
        facing = 1,
        anchor = Vector2.zero,
        size = Vector2.zero,
        arm = -37,
        lastMotion = "",
        motionAt = p9,
        idleAt = p9,
        stride = 0,
        running = false,
        landingAt = -100,
        dropSpeed = 0,
        impactSpeed = 0,
        lastStrike = -100,
        swing = nil,
        wasFlying = false,
        dungeon = false,
        offset = Vector2.zero,
        wasMoving = false,
        stopAt = -100,
        updatedAt = p9,
        altitude = 19,
        lift = 0,
        transform = nil,
        lastStamp = nil,
        burn = nil,
        coolingAt = nil,
        flight = nil,
        personality = nil
    };
end;

local function layer(p10: table, p11: any, p12: string, p13: string) -- Line: 86
    local v14 = p10.labels[p12];

    if not v14 then
        v14 = Instance.new("ImageLabel");
        v14.Name = "Firefly" .. p12;
        v14.BackgroundTransparency = 1;
        v14.Visible = false;
        v14.ResampleMode = Enum.ResamplerMode.Pixelated;
        v14.ZIndex = p12 == "Sword" and 37 or 64;
        v14.Parent = p11.gui;
        p10.labels[p12] = v14;
    end;

    if v14.Image ~= p13 then
        v14.Image = p13;
    end;

    return v14;
end;

local function frame(p15: userdata, p16: number, p17, p18) -- Line: 102
    -- upvalues: CANVAS_PX (copy)
    if p16 < 0 then
        p17 = p17 + Vector2.new(p18.X, 0);
    end;

    local v19;

    if p16 < 0 then
        v19 = Vector2.new(-p18.X, p18.Y);
    else
        v19 = p18;
    end;

    if p15.ImageRectOffset ~= p17 then
        p15.ImageRectOffset = p17;
    end;

    if p15.ImageRectSize ~= v19 then
        p15.ImageRectSize = v19;
        p15.Size = UDim2.fromScale(p18.X / CANVAS_PX, p18.Y / CANVAS_PX);
    end;
end;

local function pin(p20: userdata, p21: number, p22, p23, p24: number, p25: number) -- Line: 112
    -- upvalues: CANVAS_PX (copy)
    local v26;

    if p21 < 0 then
        v26 = p23.X - p22.X;
    else
        v26 = p22.X;
    end;

    local UDim2_fromScale_ret = UDim2.fromScale(0.5 + math.round(p24 - v26) / CANVAS_PX, 0.5 + math.round(p25 - p22.Y) / CANVAS_PX);

    if p20.Position ~= UDim2_fromScale_ret then
        p20.Position = UDim2_fromScale_ret;
    end;

    if not p20.Visible then
        p20.Visible = true;
    end;
end;

local function finishTransform(p27: table) -- Line: 119
    -- upvalues: FireflyMetamorphosis (copy)
    if p27.transform then
        FireflyMetamorphosis.Finish(p27.transform);
        p27.transform = nil;

        for _, v in p27.labels do
            v.Visible = false;
        end;
    end;
end;

local function finishBurn(p28: table) -- Line: 127
    -- upvalues: FireflyCombustion (copy)
    if p28.burn then
        FireflyCombustion.Finish(p28.burn);
    end;

    p28.burn = nil;
    p28.coolingAt = nil;
end;

local function finishForm(p29: table) -- Line: 132
    -- upvalues: FireflyCombustion (copy), FireflyFlight (copy), FireflyPersonality (copy)
    if p29.burn then
        FireflyCombustion.Finish(p29.burn);
    end;

    p29.burn = nil;
    p29.coolingAt = nil;

    if p29.flight then
        FireflyFlight.Finish(p29.flight);
        p29.flight = nil;
        p29.labels.SAM.Rotation = 0;
    end;

    if p29.personality then
        FireflyPersonality.Destroy(p29.personality);
        p29.personality = nil;
    end;
end;

local function endSwing(p30: table) -- Line: 145
    if p30.swing then
        p30.swing.live = false;
        p30.swing = nil;
    end;
end;

function v1.Destroy(p31: table) -- Line: 152
    -- upvalues: FireflyMetamorphosis (copy), FireflyCombustion (copy), FireflyFlight (copy), FireflyPersonality (copy)
    if p31.swing then
        p31.swing.live = false;
        p31.swing = nil;
    end;

    if p31.transform then
        FireflyMetamorphosis.Finish(p31.transform);
        p31.transform = nil;

        for _, v in p31.labels do
            v.Visible = false;
        end;
    end;

    if p31.burn then
        FireflyCombustion.Finish(p31.burn);
    end;

    p31.burn = nil;
    p31.coolingAt = nil;

    if p31.flight then
        FireflyFlight.Finish(p31.flight);
        p31.flight = nil;
        p31.labels.SAM.Rotation = 0;
    end;

    if p31.personality then
        FireflyPersonality.Destroy(p31.personality);
        p31.personality = nil;
    end;

    for _, v in p31.labels do
        v:Destroy();
    end;
end;

local function ease(p32: number, p33: number, p34: number) -- Line: 159
    local math_clamp_ret = math.clamp((p32 - p33) / (p34 - p33), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function poseAt(p35: table, p36: number) -- Line: 165
    for i = 2, #p35 do
        if p36 < p35[i] then
            return i - 2 + (p36 - p35[i - 1]) / (p35[i] - p35[i - 1]);
        end;

        local _ = i;
    end;

    return #p35 - 1;
end;

local function bodySwing(p37: table, p38: number, p39: boolean, p40: number, p41: boolean, p42: boolean, p43: boolean) -- Line: 174
    -- upvalues: u8 (copy), u7 (copy), poseAt (copy)
    if p39 and (p37.lastStrike + 0.12 < p40 and (p37.lastStamp or 0) <= p40) then
        p37.lastStrike = p40;
        local swing = p37.swing;

        if swing and (p40 - swing.at < 0.31 and swing.dir == p37.facing) then
            swing.follow = p40 - swing.at;
        else
            if p37.swing then
                p37.swing.live = false;
                p37.swing = nil;
            end;

            p37.swing = {
                time = 0,
                pose = 0,
                follow = nil,
                live = true,
                sole = 16,
                at = p40,
                dir = p37.facing,
                air = p41,
                burning = p43,
                offset = Vector2.zero
            };
        end;
    end;

    local swing = p37.swing;

    if not swing then
        return nil;
    end;

    local math_max_ret = math.max(0, p38 - swing.at);

    if swing.follow then
        local follow = swing.follow;
        local math_clamp_ret = math.clamp((math_max_ret - follow) / (swing.follow + 0.18 - follow), 0, 1);
        math_max_ret = math_max_ret + math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.034;
    end;

    if math_max_ret >= 0.46 or not (p39 or not p42 and swing.air == p41) and math_max_ret >= 0.32 then
        if p37.swing then
            p37.swing.live = false;
            p37.swing = nil;
        end;

        return nil;
    end;

    p37.facing = swing.dir;
    swing.air = p41;
    swing.time = math_max_ret;
    local v44 = p37.form == "SAM";
    local v45;

    if v44 then
        v45 = u8;
    else
        v45 = u7;
    end;

    swing.pose = poseAt(v45, math_max_ret);
    local math_clamp_ret = math.clamp((math_max_ret - 0) / 0.1, 0, 1);
    local math_clamp_ret2 = math.clamp((math_max_ret - 0.1) / 0.07499999999999998, 0, 1);
    local v46 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((math_max_ret - 0.098) / 0.10400000000000001, 0, 1);
    local math_clamp_ret4 = math.clamp((math_max_ret - 0.214) / 0.232, 0, 1);
    local v47 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local math_clamp_ret5 = math.clamp((math_max_ret - 0.224) / 0.11200000000000002, 0, 1);
    local math_clamp_ret6 = math.clamp((math_max_ret - 0.336) / 0.124, 0, 1);
    local v48 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) - math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2);
    local v49 = 0;
    local v50 = 0;

    if v44 then
        v49 = v46 * -5 + v47 * 11 - v48 * 2;
        v50 = v46 * 3 - v47 * 7 + v48 * 2;

        if swing.burning then
            local math_clamp_ret7 = math.clamp((math_max_ret - 0.066) / 0.067, 0, 1);
            local math_clamp_ret8 = math.clamp((math_max_ret - 0.133) / 0.07299999999999998, 0, 1);
            v49 = v49 + (v47 * 5 - v46 * 3);
            v50 = v50 + ((math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2)) * 6 - v47 * 4);
        end;
    elseif p41 then
        v49 = v46 * -3 + v47 * 6;
        v50 = v46 * -4 + v47 * 3;
    end;

    if p42 and math_max_ret > 0.25 then
        local math_clamp_ret7 = math.clamp((math_max_ret - 0.25) / 0.07, 0, 1);
        local v51 = 1 - math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2);
        v49 = v49 * v51;
        v50 = v50 * v51;
    end;

    swing.offset = Vector2.new(swing.dir * math.round(v49), (math.round(v50)));

    return (swing.pose + 0.5) / #v45;
end;

local function clip(p52: table, p53: number, p54: number, p55: string, p56: number, p57: number, p58: boolean, p59: boolean, p60: boolean, p61: number, p62: boolean, p63: number?, p64: boolean) -- Line: 234
    -- upvalues: runSpeed (copy), GuiService (copy), bodySwing (copy), u6 (copy)
    local v65 = p52.form == "SAM";
    local v66 = p55 == "Idle" and true or p55 == "Walk";
    local v67;

    if p55 == "Walk" then
        v67 = true;
    elseif p58 then
        v67 = math.abs(p56) > 10;
    else
        v67 = p58;
    end;

    if p55 ~= p52.lastMotion or p59 then
        if v66 and (p52.lastMotion == "Jump" or p52.lastMotion == "Fall") then
            p52.landingAt = p53;
        end;

        p52.lastMotion = p55;
        p52.motionAt = p53;
    end;

    if p52.wasFlying and not p58 then
        p52.landingAt = p53;
    end;

    if p52.landingAt == p53 then
        p52.impactSpeed = p52.dropSpeed;
    end;

    p52.dropSpeed = (p55 ~= "Fall" or p58) and 0 or math.max(-p57, p52.dropSpeed);

    if p52.wasMoving and not v67 then
        p52.stopAt = p53;
    end;

    p52.wasMoving = v67;
    p52.wasFlying = p58;
    local v68 = p58 or not v66;

    if v67 or (v68 or (p62 or p60)) then
        p52.idleAt = p53;
    end;

    local v69 = p53 - p52.idleAt;
    local v70 = p53 - p52.motionAt;

    if v67 and p52.form == "Firefly" then
        if p63 ~= nil then
            p52.running = math.abs(p56) > runSpeed * (p52.running and 1.08 or 1.2);
            local v71 = p52.running and 0.56 or 1;
            p52.stride = (p52.stride + math.min(p54, 0.05) / v71) % 1;
        end;
    elseif v67 then
        p52.running = math.abs(p56) > (p52.running and 85 or 110);
        p52.stride = (p52.stride + (p63 or 0) / (p52.running and 64 or 32)) % 1;
    elseif v66 then
        p52.stride = p52.form == "Firefly" and 0.25 or 0;
        p52.running = false;
    end;

    p52.arm = -37;

    if p52.body and not (p62 or GuiService.ReducedMotionEnabled) then
        local v72 = bodySwing(p52, p53, p60, p61, v68, v67, p64);

        if v72 then
            return v68 and not v65 and "airPunch" or "punch", v72;
        end;
    elseif p52.swing then
        p52.swing.live = false;
        p52.swing = nil;
    end;

    if not (p60 and (not p52.body or GuiService.ReducedMotionEnabled)) then
        if p62 then
            p52.arm = -58;
            local v73 = p52.body and "palm" or "idle";

            if p52.body then
                return v73, 0.62;
            end;

            return v73, 0;
        end;

        if v65 then
            if p58 then
                if p57 > 30 then
                    return "rise", p53 % 0.52 / 0.52;
                end;

                if p57 < -30 then
                    return "dip", p53 % 0.52 / 0.52;
                end;

                return v67 and "fly" or "hover", p53 % 1.6 / 1.6;
            end;

            if p55 == "Jump" then
                return "rise", math.min(1, v70 / 0.28);
            end;

            if p55 == "Fall" then
                return "dip", math.min(1, v70 / 0.32);
            end;

            local v74 = p53 - math.max(p52.landingAt, p52.stopAt);

            if v74 < 0.25 and not v67 then
                return "brake", v74 / 0.25;
            end;

            if v67 then
                local v75 = p52.running and 0.68 or 1;

                return p52.running and "boost" or "glide", p53 % v75 / v75;
            end;
        else
            if p58 then
                p52.arm = -72;

                return "fly", p53 % 1.6 / 1.6;
            end;

            if p55 == "Jump" then
                p52.arm = -95;

                return "jump", math.min(1, v70 / 0.31);
            end;

            if p55 == "Fall" then
                p52.arm = -78;

                return "fall", math.min(1, v70 / 0.32);
            end;

            local v76 = p53 - p52.landingAt;

            if p52.form == "Firefly" and not GuiService.ReducedMotionEnabled then
                local math_clamp_ret = math.clamp((p52.impactSpeed - 185) / 205, 0, 1);
                local v77 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                local v78 = v77 * 0.16 + 0.14;

                if v76 < v78 and not (v67 and (v77 <= 0.7 or v76 >= 0.072)) then
                    local v79 = (1 - v77) * 0.57;
                    local v80 = v76 / v78;

                    return "land", v79 + (1 - v79) * (v80 - v77 * 0.09 * math.sin(3.141592653589793 * v80));
                end;
            elseif v76 < 0.18 and not v67 then
                return "land", v76 / 0.18;
            end;

            if v67 then
                local v81 = math.cos(p52.stride * 3.141592653589793 * 2) * 15;
                p52.arm = -38 - math.round(v81);

                return p52.running and "run" or "walk", p52.stride;
            end;
        end;

        if v65 and not (p52.dungeon or (v69 < 5 or (v69 >= 7.4 or GuiService.ReducedMotionEnabled))) then
            return "palm", math.min(1, (v69 - 5) / 0.55, (7.4 - v69) / 0.45);
        end;

        local v82 = v65 and 1.6 or (p52.body and 3 or 2.4);

        return v65 and "hover" or "idle", v69 % v82 / v82;
    end;

    if p52.lastStrike + 0.12 < p61 or p61 < p52.lastStrike then
        p52.lastStrike = p61;
    end;

    local math_max_ret = math.max(0, p53 - p52.lastStrike);
    local v83;

    if math_max_ret < 0.1 then
        v83 = math_max_ret * 5;
    else
        v83 = (math_max_ret - 0.1) / 0.3 + 0.5;
    end;

    local math_min_ret = math.min(1, v83);
    local v84 = math.floor(math_min_ret * #u6) + 1;
    p52.arm = u6[math.min(#u6, v84)];

    return v68 and p52.form == "Firefly" and "airPunch" or "punch", math_min_ret;
end;

local function combatClip(p85: table, p86: string?, p87: number, p88: number, p89: boolean, p90: string, p91: number) -- Line: 347
    -- upvalues: GuiService (copy)
    if not (p86 and (p87 >= 0 and p87 <= 0.85)) then
        return p90, p91;
    end;

    local v92 = p85.form == "SAM";
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    if p86 ~= "slash1" and (p86 ~= "slash2" and p86 ~= "slash3") then
        if p86 == "dash" and p87 < 0.26 then
            p85.facing = p88;

            if not ReducedMotionEnabled then
                if p87 < 0.17 or p89 then
                    return v92 and "boost" or "fly", math.min(1, p87 / 0.26);
                end;

                return v92 and "brake" or "land", (p87 - 0.17) * 0.65 / 0.09 + 0.35;
            end;
        elseif p86 == "special" and p87 < 0.38 then
            p85.facing = p88;

            if v92 then
                if ReducedMotionEnabled then
                    return "hover", 0;
                end;

                local v93 = p87 < 0.2 and "rise" or "brake";

                if p87 < 0.2 then
                    return v93, p87 / 0.2;
                end;

                return v93, (p87 - 0.2) / 0.18;
            end;

            if p87 < 0.2 and not p89 then
                return "palm", p87 / 0.2;
            end;
        else
            if p86 == "hurt" and (p87 < 0.21 and not ReducedMotionEnabled) then
                local math_clamp_ret = math.clamp((p87 - 0) / 0.21, 0, 1);
                p85.offset = Vector2.new(-p88 * math.round((1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) * 4), 0);

                return p90, p91;
            end;

            if p86 == "clear" and not (p89 or ReducedMotionEnabled) then
                return "palm", math.min(1, p87 / 0.29, (0.85 - p87) / 0.23);
            end;
        end;

        return p90, p91;
    end;

    local v94 = p86 == "slash3";
    local v95 = p87 / (v94 and 0.36 or 0.24);

    if v95 >= 1 then
        return p90, p91;
    end;

    p85.facing = p88;
    local v96 = p86 == "slash2";
    local math_clamp_ret = math.clamp((v95 - 0.12) / 0.34, 0, 1);
    local math_clamp_ret2 = math.clamp((v95 - 0.56) / 0.41999999999999993, 0, 1);
    local v97 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((v95 - 0) / 0.21, 0, 1);
    local math_clamp_ret4 = math.clamp((v95 - 0.21) / 0.26, 0, 1);
    local v98 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);

    if not ReducedMotionEnabled then
        local v99 = (v94 and 6 or 3) * v97 - v98 * 2;
        local v100;

        if v94 then
            v100 = v98 * -7;
        else
            v100 = not v96 and 0 or v97 * -3;
        end;

        if v92 and not p89 then
            v99 = v99 + (v94 and 6 or 3) * v97;
            v100 = (v94 and 5 or 3) * v97 - (v94 and 4 or 1) * v98;
        end;

        p85.offset = Vector2.new(p88 * math.round(v99), (math.round(v100)));
    end;

    local v101;

    if v95 < 0.42 then
        v101 = v95 * 0.62 / 0.42;
    else
        v101 = (v95 - 0.42) * 0.38 / 0.58 + 0.62;
    end;

    if v96 ~= v92 then
        v101 = 1 - v101;
    end;

    return p89 and not v92 and "airPunch" or "punch", v101;
end;

local function sweep(p102: table, p103: number, p104: number, p105: boolean) -- Line: 405
    -- upvalues: GuiService (copy)
    p102.facing = p104;
    local math_clamp_ret = math.clamp((p103 - 0) / 0.066, 0, 1);
    local math_clamp_ret2 = math.clamp((p103 - 0.066) / 0.047, 0, 1);
    local v106 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((p103 - 0.062) / 0.07300000000000001, 0, 1);
    local math_clamp_ret4 = math.clamp((p103 - 0.175) / 0.125, 0, 1);
    local v107 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) - math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);

    if not GuiService.ReducedMotionEnabled then
        p102.offset = Vector2.new(p104 * math.round(v107 * 7 - v106 * 4), (math.round(v106 * -3)));
    end;

    local math_clamp_ret5 = math.clamp((p103 - 0) / 0.079, 0, 1);
    local math_clamp_ret6 = math.clamp((p103 - 0.079) / 0.10099999999999999, 0, 1);
    local math_clamp_ret7 = math.clamp((p103 - 0.18) / 0.12, 0, 1);

    return p105 and "airPunch" or "punch", math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * 0.34 + math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2) * 0.43 + math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2) * 0.23;
end;

local function meteor(p108: table, p109: number, p110: number) -- Line: 417
    -- upvalues: GuiService (copy)
    p108.facing = p110;

    if GuiService.ReducedMotionEnabled then
        local v111 = p109 < 0.4 and "dip" or "brake";

        if p109 < 0.4 then
            return v111, 0.65;
        end;

        return v111, (p109 - 0.4) / 0.25;
    end;

    if p109 < 0.16 then
        return "rise", p109 / 0.16;
    end;

    if p109 < 0.21 then
        return "dip", (p109 - 0.16) / 0.05;
    end;

    if p109 < 0.4 then
        return "boost", (p109 - 0.21) / 0.19;
    end;

    if p109 < 0.51 then
        return "punch", (p109 - 0.4) * 0.46 / 0.11 + 0.54;
    end;

    return "brake", (p109 - 0.51) / 0.14;
end;

local function castAge(p112: userdata, p113: string, p114: number, p115: number) -- Line: 429
    local Attribute = p112:GetAttribute(p113);

    if typeof(Attribute) == "number" and (Attribute <= p114 and p114 - Attribute < p115) then
        return p114 - Attribute;
    end;

    return nil;
end;

local function prepare(p116: table, p117: any, p118: string, p119: string) -- Line: 436
    -- upvalues: layer (copy), frame (copy), pin (copy)
    local v120 = layer(p116, p117, p118, p119);

    if not v120.IsLoaded then
        frame(v120, 1, Vector2.zero, Vector2.one);
        pin(v120, 1, Vector2.zero, Vector2.one, 0, 0);
    end;
end;

local function burnStep(p121: table, p122: any, p123: userdata, p124: number, p125: boolean, p126: string, p127: number, p128: number, p129: number, p130: boolean, p131: number?) -- Line: 444
    -- upvalues: GuiService (copy), FireflyCombustion (copy)
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;

    if p125 and (not p121.burn or p121.coolingAt) then
        if p121.burn then
            FireflyCombustion.Finish(p121.burn);
        end;

        p121.burn = nil;
        p121.coolingAt = nil;
        local v132 = p131 or p123:GetAttribute("FireflyCombustionAt");
        local v133;

        if typeof(v132) == "number" then
            v133 = math.min(p124, v132);
        else
            v133 = p124;
        end;

        if p130 or (ReducedMotionEnabled or p124 - v133 > 0.4) then
            v133 = p124 - 2;
        end;

        p121.burn = FireflyCombustion.Begin(p122.gui, v133);
    end;

    if not p121.burn then
        return;
    end;

    local v134;

    if p125 then
        v134 = nil;
    else
        local v135 = p121.coolingAt or p124;
        p121.coolingAt = v135;
        v134 = p124 - v135;

        if ReducedMotionEnabled or v134 >= 0.35 then
            if p121.burn then
                FireflyCombustion.Finish(p121.burn);
            end;

            p121.burn = nil;
            p121.coolingAt = nil;

            return;
        end;
    end;

    local offset = p121.offset;
    FireflyCombustion.Step(p121.burn, p124, p121.facing, 16 - p121.lift + offset.Y, offset.X, p126, p127, p128, p129, ReducedMotionEnabled, v134, p121.flight);
end;

function v1.Update(p136: table?, p137: any, p138: userdata, p139: number, p140: string, p141: number, p142: number, p143: number, p144: boolean, p145: boolean, p146: boolean, p147: number, p148: boolean, p149: number?, p150: number, p151: string?, p152: boolean?, p153: number?, p154: string?, p155: number?) -- Line: 470
    -- upvalues: create (copy), FIREFLY_DURATION (copy), GuiService (copy), prepare (copy), u5 (copy), u3 (copy), u4 (copy), FireflyMetamorphosis (copy), Color3_new_ret (copy), FireflyCombustion (copy), FireflyFlight (copy), FireflyPersonality (copy), FireflySwordLevels (copy), clip (copy), meteor (copy), sweep (copy), combatClip (copy), u2 (copy), FireflyFrames (copy), frame (copy), FireflyPunchFx (copy), burnStep (copy), pin (copy)
    local v156 = p136 or create(p139);
    local math_max_ret = math.max(0, p139 - v156.updatedAt);
    v156.updatedAt = p139;
    local v157 = p153 ~= nil;
    local v158 = v156.dungeon ~= v157;
    local v159;

    if v157 then
        v159 = p138:GetAttribute("DungeonFireflyUntil");
    else
        v159 = nil;
    end;

    local v160;

    if v157 then
        v160 = p138:GetAttribute("DungeonFireflyStartedAt");
    else
        v160 = nil;
    end;

    if typeof(v159) == "number" and p139 < v159 then
        if typeof(v160) ~= "number" then
            v160 = v159 - FIREFLY_DURATION;
        end;
    else
        v160 = nil;
    end;

    local v161;

    if v160 then
        local Attribute = p138:GetAttribute("DungeonDiveAt");

        if typeof(Attribute) == "number" and (Attribute <= p139 and p139 - Attribute < 0.65) then
            v161 = p139 - Attribute;
        else
            v161 = nil;
        end;
    else
        v161 = nil;
    end;

    local v162;

    if v157 and not v160 then
        local Attribute = p138:GetAttribute("DungeonSweepAt");

        if typeof(Attribute) == "number" and (Attribute <= p139 and p139 - Attribute < 0.3) then
            v162 = p139 - Attribute;
        else
            v162 = nil;
        end;
    else
        v162 = nil;
    end;

    local v163;

    if v157 then
        v163 = v160 and "SAM" or "Firefly";
    else
        v163 = p138:GetAttribute("FireflyForm");
    end;

    local v164 = v163 ~= "Firefly" and v163 ~= "SAM" and "Sword" or v163;
    local v165;

    if v157 then
        v165 = v160;
    else
        v165 = p138:GetAttribute("FireflyFormAt");
    end;

    local v166;

    if v164 == "SAM" then
        v166 = v157 or p138:GetAttribute("FireflyCombustion") == true;
    else
        v166 = false;
    end;

    local v167 = v157 or (v158 or (p146 or (p148 or (p151 ~= nil and true or GuiService.ReducedMotionEnabled))));

    if v157 then
        p148 = false;
        p146 = false;
    end;

    if not p136 then
        prepare(v156, p137, "Sword", u5);
        prepare(v156, p137, "Firefly", u3);
        prepare(v156, p137, "SAM", u4);
        FireflyMetamorphosis.Warm();
    end;

    if v164 == v156.form and not v158 then
        if v157 then
            local transform = v156.transform;

            if transform and (GuiService.ReducedMotionEnabled or (v162 or p154 ~= "special" and (p153 or -1) > transform.at)) and v156.transform then
                FireflyMetamorphosis.Finish(v156.transform);
                v156.transform = nil;

                for _, v in v156.labels do
                    v.Visible = false;
                end;
            end;
        elseif (v167 or v166) and v156.transform then
            FireflyMetamorphosis.Finish(v156.transform);
            v156.transform = nil;

            for _, v in v156.labels do
                v.Visible = false;
            end;
        end;
    else
        if v156.dungeon and v156.current then
            v156.current.ImageColor3 = Color3_new_ret;
        end;

        if v156.swing then
            v156.swing.live = false;
            v156.swing = nil;
        end;

        if v156.transform then
            FireflyMetamorphosis.Finish(v156.transform);
            v156.transform = nil;

            for _, v in v156.labels do
                v.Visible = false;
            end;
        end;

        if v156.burn then
            FireflyCombustion.Finish(v156.burn);
        end;

        v156.burn = nil;
        v156.coolingAt = nil;

        if v156.flight then
            FireflyFlight.Finish(v156.flight);
            v156.flight = nil;
            v156.labels.SAM.Rotation = 0;
        end;

        if v156.personality then
            FireflyPersonality.Destroy(v156.personality);
            v156.personality = nil;
        end;

        local v168;

        if typeof(v165) == "number" and v165 ~= v156.lastStamp then
            v168 = math.min(p139, v165);
        else
            v168 = p139;
        end;

        if v157 and (v156.active and not (v158 or GuiService.ReducedMotionEnabled)) then
            local v169 = v160 or (v156.suitDeadline or -100);

            if p139 - v169 >= 0 and (p139 - v169 < 0.32 and not v162) then
                local v170 = FireflyMetamorphosis.Begin(p137.gui, v169, v156.form, v164);
                v170.ignited = true;
                v156.transform = v170;
            end;
        elseif v156.active and not (v167 or (v166 or (p139 - v168 >= 0.4 or v164 == "Sword" and not FireflySwordLevels.IsSword(p150)))) then
            v156.transform = FireflyMetamorphosis.Begin(p137.gui, v168, v156.form, v164);
        end;

        v156.form = v164;
        v156.idleAt = p139;
        v156.dungeon = v157;
        v156.lastStamp = nil;
    end;

    if typeof(v165) == "number" then
        v156.lastStamp = v165;
    end;

    if not v160 or typeof(v159) ~= "number" then
        v159 = nil;
    end;

    v156.suitDeadline = v159;
    v156.body = v164 ~= "Sword";
    v156.facing = p141;
    local swing = v156.swing;
    local v171, v172 = clip(v156, p139, math_max_ret, p140, p142, p143, p144, p145, p146, p147, p148, p149, v166);
    local v173;

    if v156.swing then
        v173 = v156.swing.offset;
    else
        v173 = Vector2.zero;
    end;

    v156.offset = v173;
    local v174 = p139 - (p153 or -1);
    local v175 = nil;

    if v157 then
        local v176 = (p155 or p141) < 0 and -1 or 1;
        local v177 = p144 or (p140 == "Jump" and true or p140 == "Fall");

        if v161 then
            local Attribute = p138:GetAttribute("DungeonDivePath");
            local Attribute2 = p138:GetAttribute("DungeonDiveOrigin");

            if typeof(Attribute) == "Vector3" and typeof(Attribute2) == "Vector2" then
                local v178 = (Attribute.X - Attribute2.X) * 0.8;

                if math.abs(v178) > 0.01 then
                    v176 = math.sign(v178);
                end;

                local v179 = Attribute.Z - Attribute.Y + 0.85;
                local math_abs_ret = math.abs(v178);
                v175 = math.atan2(v179, math_abs_ret);
            end;

            v171, v172 = meteor(v156, v161, v176);
        elseif v162 then
            v171, v172 = sweep(v156, v162, v176, v177);
        else
            v171, v172 = combatClip(v156, p154, v174, v176, v177, v171, v172);
        end;
    end;

    local facing = v156.facing;
    local v180 = nil;
    local v181 = nil;

    if v164 == "SAM" then
        if v157 then
            if p154 ~= "dash" then
                p153 = nil;
            end;
        else
            p153 = p138:GetAttribute("FireflyDashAt");
        end;

        if typeof(p153) == "number" and (v156.lastStamp or 0) <= p153 then
            local v182 = p139 - p153;

            if v182 >= 0 and (v182 < 0.16 and not (v167 or v156.swing)) then
                v172 = v182 / 0.32;
                v171 = "boost";
            end;
        else
            p153 = v180;
        end;

        local v183;

        if v157 then
            if v171 == "punch" and (p140 == "Idle" or p140 == "Walk") then
                v183 = not p144 and not GuiService.ReducedMotionEnabled;
            else
                v183 = false;
            end;
        else
            v183 = v157;
        end;

        v156.altitude = v156.altitude + ((v183 and 9 or (u2[v171] or 19)) - v156.altitude) * (1 - math.exp(math_max_ret * -12));
        local v184 = GuiService.ReducedMotionEnabled and 0 or math.sin(p139 % 1.6 * 3.9269908169872414) * 2;
        v156.lift = math.round(v156.altitude + v184);

        if v161 and not GuiService.ReducedMotionEnabled then
            local math_clamp_ret = math.clamp((v161 - 0.21) / 0.19000000000000003, 0, 1);
            local v185 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
            local math_clamp_ret2 = math.clamp((v161 - 0.46) / 0.18, 0, 1);
            local math_clamp_ret3 = math.clamp((v161 - 0) / 0.16, 0, 1);
            local v186 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2) * 9 + 19 - v185 * 28 + math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) * 19;
            local math_clamp_ret4 = math.clamp((v161 - 0.51) / 0.07999999999999996, 0, 1);
            local math_clamp_ret5 = math.clamp((v161 - 0.59) / 0.06000000000000005, 0, 1);
            v156.lift = math.round(v186 + (math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2) - math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2)) * 5);
            v156.altitude = v186;

            if v175 and (v161 >= 0.16 and v161 < 0.4) then
                local math_clamp_ret6 = math.clamp((v161 - 0.16) / 0.07400000000000001, 0, 1);
                local v187 = v175 * (math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2));
                v181 = facing * math.deg(v187);
                local lift = v156.lift;
                local v188 = math.sin(v187) * 60 - 31;
                local v189 = math.max(0, v188) * v185;
                v156.lift = lift + math.round(v189);
                v180 = p153;
            else
                v180 = p153;
            end;
        else
            v180 = p153;
        end;
    else
        v156.altitude = 19;
        v156.lift = 0;
    end;

    local v190 = v156.labels[v164];

    if v156.current and v156.current ~= v190 then
        v156.current.Visible = false;
    end;

    v156.current = v190;
    local transform = v156.transform;

    if transform then
        local v191;

        if v157 then
            local math_max_ret2 = math.max((p139 - transform.at) / (v164 == "SAM" and 0.38 or 0.24), (v161 or 0) / 0.15);
            v191 = transform.at + math_max_ret2 * transform.clock.duration;
        else
            v191 = p139;
        end;

        if v190.IsLoaded or p139 - transform.at >= 0.32 then
            if v190.IsLoaded and FireflyMetamorphosis.Step(transform, v191, facing, 16, v156.lift, v156.labels.Firefly, v156.labels.SAM, v171, v172) then
                v156.body = FireflyMetamorphosis.Body(transform, v191);
                v156.active = true;

                if v156.body then
                    v156.labels.Sword.Visible = false;
                    v156.current = nil;

                    return v156;
                end;

                if v164 ~= "Sword" then
                    v172 = p139 % 2.4 / 2.4;
                    v190 = v156.labels.Sword;
                    v156.current = v190;
                    v164 = "Sword";
                    v171 = "idle";
                end;
            elseif v156.transform then
                FireflyMetamorphosis.Finish(v156.transform);
                v156.transform = nil;

                for _, v in v156.labels do
                    v.Visible = false;
                end;
            end;
        else
            v164 = transform.from;
            v156.body = v164 ~= "Sword";
            v190 = v156.labels[v164];
            v171 = v164 == "SAM" and "hover" or "idle";
            v156.lift = v164 == "SAM" and 19 or 0;
            v156.current = v190;
            v172 = 0;
        end;
    end;

    local v192 = v190.IsLoaded and (v156.body or FireflySwordLevels.IsSword(p150));
    v156.active = v192;

    if v156.active then
        local _, v193, v194, v195 = FireflyFrames.Get(v164, v171, v172);
        v156.anchor = v195;
        v156.size = v194;
        frame(v190, facing, v193, v194);

        if v157 then
            local v196;

            if p154 == "hurt" and v174 >= 0 then
                local math_clamp_ret = math.clamp((v174 - 0) / 0.24, 0, 1);
                v196 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * 0.45 + 0.55;
            else
                v196 = 1;
            end;

            local v197;

            if v196 < 1 then
                v197 = Color3.new(1, v196, v196);
            else
                v197 = Color3_new_ret;
            end;

            v190.ImageColor3 = v197;
        end;

        if v156.swing then
            v156.swing.sole = 16 - v156.lift;

            if swing ~= v156.swing then
                FireflyPunchFx.Swing(p137.gui, v190, v164, p137.scale, v156.swing);
            end;
        end;

        if v164 == "SAM" and not v156.transform then
            local v198 = v156.flight or FireflyFlight.Begin(p137.gui, p139);
            v156.flight = v198;
            local offset = v156.offset;
            local v199;

            if v160 then
                v199 = tonumber(p138:GetAttribute("DungeonFireflyEidolon"));
            else
                v199 = nil;
            end;

            FireflyFlight.Step(v198, p139, v156.facing, 16 - v156.lift + offset.Y, offset.X, v171, v172, p142, p143, GuiService.ReducedMotionEnabled, v180, v166 or v156.burn ~= nil, not p144 and (p140 == "Idle" and true or p140 == "Walk"), v181, v199);
            v190.Rotation = FireflyFlight.Tilt(v198);

            if v166 or v156.burn then
                burnStep(v156, p137, p138, p139, v166, v171, v172, p142, p143, p136 == nil and true or v157, v160);

                return v156;
            end;
        elseif v164 == "Firefly" and not (v157 or v156.transform) then
            local v200 = v156.personality or FireflyPersonality.New(p137.gui, p139);
            v156.personality = v200;
            local v201 = not (p146 or p148) and (not v156.swing and not p144);
            local v202;

            if v201 then
                if p140 == "Idle" and v171 == "idle" then
                    v202 = not p152;
                else
                    v202 = false;
                end;
            else
                v202 = v201;
            end;

            if not v201 then
                p151 = nil;
            end;

            if FireflyPersonality.Step(v200, p138, p139, facing, v202, p151, GuiService.ReducedMotionEnabled) then
                v190.Visible = false;
                v156.current = nil;

                return v156;
            end;
        end;
    else
        if v156.burn then
            FireflyCombustion.Finish(v156.burn);
        end;

        v156.burn = nil;
        v156.coolingAt = nil;

        if v156.flight then
            FireflyFlight.Finish(v156.flight);
            v156.flight = nil;
            v156.labels.SAM.Rotation = 0;
        end;

        if v156.personality then
            FireflyPersonality.Destroy(v156.personality);
            v156.personality = nil;
        end;

        if not v190.IsLoaded then
            frame(v190, 1, Vector2.zero, Vector2.one);
            pin(v190, 1, Vector2.zero, Vector2.one, 0, 0);

            return v156;
        end;

        v190.Visible = false;
    end;

    return v156;
end;

function v1.Override(p203: table, p204: any) -- Line: 690
    p204.active = true;
    p204.options.hasXmlPunch = true;

    if not p203.body then
        if not p204.options.hideAvatar then
            p204.transforms.arm1Angle = p203.arm;
            p204.transforms.arm1Additive = false;
            p204.transforms.arm1Target = false;
        end;

        return;
    end;

    p204.options.hideAvatar = true;
    local v205;

    if p203.transform then
        v205 = p203.transform.nameOffset;
    else
        v205 = p203.form == "SAM" and 64 or 36;
    end;

    if p203.burn then
        local math_clamp_ret = math.clamp((p203.updatedAt - p203.burn.at - 0.04) / 0.26, 0, 1);
        local v206 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);

        if p203.coolingAt then
            local math_clamp_ret2 = math.clamp((p203.updatedAt - p203.coolingAt - 0.04) / 0.31, 0, 1);
            v206 = v206 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
        end;

        v205 = v205 + math.round(v206 * 24);
    end;

    p204.options.userNameOffset = v205;
end;

function v1.Draw(p207: table, p208: any, p209: any) -- Line: 711
    -- upvalues: pin (copy)
    local current = p207.current;

    if not current then
        return;
    end;

    if p207.body then
        local offset = p207.offset;
        pin(current, p207.facing, p207.anchor, p207.size, offset.X, 16 - p207.lift + offset.Y);

        return;
    end;

    if p209.options.hideAvatar or not p208.labels.BackArm.Visible then
        current.Visible = false;

        return;
    end;

    local v210 = p208.backPivotPx:Lerp(p208.backHandPx, 0.4);
    pin(current, p207.facing, p207.anchor, p207.size, v210.X, v210.Y);
end;

return v1;