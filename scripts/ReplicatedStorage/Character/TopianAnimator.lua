-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TopianRig = require(script.Parent.TopianRig);
local FireflySwordAnimator = require(script.Parent.FireflySwordAnimator);
local PetRenderer = require(script.Parent.PetRenderer);
local CosmicFistFx = require(script.Parent.CosmicFistFx);
local NebulaPickaxeFx = require(script.Parent.NebulaPickaxeFx);
local RaymanFistFx = require(script.Parent.RaymanFistFx);
local ExscWingsFx = require(script.Parent.ExscWingsFx);
local PhainonWingsFx = require(script.Parent.PhainonWingsFx);
local GlitchboardFx = require(script.Parent.GlitchboardFx);
local GuiService = game:GetService("GuiService");
local FrostWingsFx = require(script.Parent.FrostWingsFx);
local BowFx = require(script.Parent.BowFx);
local HatFx = require(script.Parent.HatFx);
local BowLevels = require(script.Parent.Parent.Shared.BowLevels);
local RadiationGlitch = require(script.Parent.RadiationGlitch);
local Shared = script.Parent.Parent.Shared;
local FireflySwordLevels = require(Shared.FireflySwordLevels);
local PetSprites = require(Shared.PetSprites);
local PetCompanion = require(Shared.PetCompanion);
local TileConfig = require(Shared.TileConfig);
local NativePunchSprites = require(Shared.NativePunchSprites);
local PunchEffects = require(Shared.PunchEffects);
local SeatedPantsColors = require(Shared.SeatedPantsColors);
local ChatEmotions = require(Shared.ChatEmotions);
local ItemEffects = require(Shared.ItemEffects);
local Zombie = require(Shared.Zombie);
local Transmute = require(Shared.Transmute);
local Rings = require(Shared.Rings);
local FishingPose = require(Shared.FishingPose);
local ItemEffectsConfig = require(Shared.ItemEffectsConfig);
local StaffVisibility = require(Shared.StaffVisibility);
local LocalActions = require(Shared.LocalActions);
local RideStyles = require(Shared.RideStyles);
local GameAudio = require(Shared.GameAudio);
local CosmicFist = require(Shared.CosmicFist);
local NebulaPickaxe = require(Shared.NebulaPickaxe);
local RaymanFist = require(Shared.RaymanFist);
local ExscWings = require(Shared.ExscWings);
local PhainonWings = require(Shared.PhainonWings);
local Glitchboard = require(Shared.Glitchboard);
local PlaymodItems = require(Shared.PlaymodItems);
local ItemRenderer = require(Shared.ItemRenderer);
local MoveCommand = require(Shared.MoveCommand);
local TileBreaks = require(Shared.TileBreaks);
local WorldNames = require(Shared.WorldNames);
local u1 = TileConfig.PUNCH_COOLDOWN + 0.1;
local math_min_ret = math.min(0.2, TileConfig.PUNCH_COOLDOWN);
local u2 = 250 * TileConfig.TILE_SIZE_X / 32;
local u3 = {
    [5418] = 800,
    [10492] = 400
};

local function bigPet(p4: number?) -- Line: 73
    -- upvalues: PetSprites (copy)
    if p4 then
        p4 = PetSprites[p4];
    end;

    local v5;

    if p4 == nil then
        v5 = false;
    else
        v5 = p4.big ~= nil;
    end;

    return v5;
end;

local function turnToward(p6: number, p7: number, p8: number) -- Line: 78
    local v9 = (p7 - p6) % 360;

    if v9 > 180 then
        v9 = v9 - 360;
    end;

    if math.abs(v9) <= p8 then
        return p7;
    end;

    if v9 <= 0 then
        p8 = -p8;
    end;

    return (p6 + p8) % 360;
end;

local function turnAngleTowardDegrees(p10: number, p11: number, p12: number) -- Line: 88
    local math_abs_ret = math.abs(p11 - p10);

    if math_abs_ret < p12 then
        p12 = math_abs_ret;
    end;

    if math_abs_ret < 180 then
        if p10 < p11 then
            return p10 + p12;
        end;

        return p10 - p12;
    end;

    if p11 < p10 then
        local v13 = p10 + p12;

        while v13 >= 360 do
            v13 = v13 - 360;
        end;

        return v13;
    end;

    local v14 = p10 - p12;

    if v14 < 0 then
        v14 = v14 + 360;
    end;

    return v14;
end;

local function setFloatWithTarget(p15: number, p16: number, p17: number) -- Line: 116
    if p16 < p15 then
        local v18 = p15 - p17;

        if v18 < p16 then
            return p16;
        end;

        p16 = v18;
    else
        local v19 = p15 + p17;

        if p16 >= v19 then
            p16 = v19;
        end;
    end;

    return p16;
end;

local u20 = {
    [1570] = true,
    [1710] = true,
    [1712] = true,
    [6044] = true,
    [10526] = true,
    [12992] = true
};
local u21 = {
    [7246] = true,
    [7996] = true
};
local u22 = {
    [10390] = true,
    [13120] = true
};
local u23 = {
    board = {
        front = 45,
        back = -45,
        rate = 300
    },
    reins = {
        front = -60,
        back = -30,
        rate = 900
    },
    rest = {
        front = 0,
        back = -7,
        rate = 900
    }
};

local function turnBy(p24: number, p25: number, p26: number) -- Line: 165
    local v27 = p25 - p24;

    if math.abs(v27) <= p26 then
        return p25;
    end;

    return p24 + math.sign(v27) * p26;
end;

local function ease(p28: number) -- Line: 171
    local math_clamp_ret = math.clamp(p28, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local u29 = {
    [1020] = true,
    [1876] = true
};

local function springStep(p30: number, p31: number, p32: number, p33: number, p34: number, p35: number) -- Line: 199
    local math_ceil_ret = math.ceil(p35 / 0.008333333333333333);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v36 = p35 / math_max_ret;

    for i = 1, math_max_ret do
        p31 = p31 + (p33 * p33 * (p32 - p30) - p34 * 2 * p33 * p31) * v36;
        p30 = p30 + p31 * v36;
        local _ = i;
    end;

    if math.abs(p32 - p30) < 0.01 and math.abs(p31) < 0.1 then
        return p32, 0;
    end;

    return p30, p31;
end;

local u37 = {};
u37.__index = u37;

function u37.new(p38: userdata, p39: userdata) -- Line: 286
    -- upvalues: TopianRig (copy), ItemEffects (copy), ItemRenderer (copy), u37 (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v40 = {
        rig = TopianRig.new(p39),
        character = p38,
        lastPose = "",
        startedAt = ServerTimeNow,
        blinkOrigin = ServerTimeNow,
        lastState = "",
        walkDistance = 0,
        rideDistance = 0,
        rideFront = 0,
        rideBack = -7,
        rideUpdatedAt = ServerTimeNow,
        wingProgress = 3,
        wingState = 0,
        wingUpdatedAt = ServerTimeNow,
        wingBackId = 0,
        wingAirJumpAt = 0,
        wingDoubleJumped = false,
        wingTimeline = 0,
        wingTimelineAt = ServerTimeNow,
        swimAngle = 0,
        swimUpdatedAt = ServerTimeNow,
        iceFront = 0,
        iceBack = 0,
        iceUpdatedAt = ServerTimeNow,
        danceEmoteAt = 0,
        danceUpdatedAt = ServerTimeNow,
        danceStep = 0,
        danceSub = 0,
        danceTimer = 0,
        danceLeg = 0,
        danceLegTarget = 1,
        danceArm1 = 0,
        danceArm2 = 0,
        danceFaceOffsetX = 0,
        danceFaceOffsetY = 0,
        armAirFront = 0,
        armAirBack = 0,
        cosmicSpin = 0,
        cosmicSpinAt = ServerTimeNow,
        cosmicChargeSeen = (-1 / 0),
        hatTossAt = nil,
        nebulaChargeSeen = (-1 / 0),
        armVelFront = 0,
        armVelBack = 0,
        armAirVy = 0,
        armLandAt = (-1 / 0),
        armLandImpact = 0,
        armSwingPhase = 0,
        armSwingWeight = 0,
        armUpdatedAt = ServerTimeNow,
        effects = ItemEffects.new(p39),
        xmlAvatar = ItemRenderer.NewAvatar(),
        userNameOffset = 0,
        breakSeenAt = ServerTimeNow,
        brokenSeq = 0,
        brokenPx = Vector2.zero
    };

    return setmetatable(v40, u37);
end;

function u37.GetUserNameOffset(p41) -- Line: 348
    return p41.userNameOffset;
end;

local function clearObservedFx(p42: userdata) -- Line: 352
    -- upvalues: CosmicFistFx (copy), NebulaPickaxeFx (copy), RaymanFistFx (copy), ExscWingsFx (copy), HatFx (copy), BowFx (copy)
    if CosmicFistFx.Watching(p42) then
        CosmicFistFx.Observe(p42, {
            now = 0,
            charge = 0,
            worn = false,
            visible = false,
            center = Vector3.new(0, 0, 0),
            scale = 0,
            facing = 1,
            hand = Vector2.zero,
            backHand = Vector2.zero,
            pivot = Vector2.zero
        });
    end;

    if NebulaPickaxeFx.Watching(p42) then
        NebulaPickaxeFx.Observe(p42, {
            charge = 0,
            worn = false,
            visible = false,
            center = Vector3.new(0, 0, 0),
            scale = 0,
            facing = 1,
            pivot = Vector2.zero
        });
    end;

    if RaymanFistFx.Watching(p42) then
        RaymanFistFx.Observe(p42, {
            charging = false,
            stage = 0,
            age = 0,
            worn = false,
            visible = false,
            center = Vector3.new(0, 0, 0),
            scale = 0,
            facing = 1,
            hand = Vector2.zero
        });
    end;

    if ExscWingsFx.Watching(p42) then
        ExscWingsFx.Observe(p42, {
            now = 0,
            worn = false,
            visible = false,
            state = "",
            facing = 1,
            velX = 0,
            velY = 0,
            center = Vector3.new(0, 0, 0),
            scale = 0,
            airJumpAt = 0
        });
    end;

    if HatFx.Watching(p42) then
        HatFx.Observe(p42, {
            worn = false,
            visible = false,
            facing = 1,
            center = Vector3.new(0, 0, 0),
            scale = 0
        });
    end;

    if BowFx.Watching(p42) then
        BowFx.Observe(p42, {
            worn = false,
            visible = false,
            charging = false,
            stage = 0,
            age = 0,
            center = Vector3.new(0, 0, 0),
            scale = 0,
            armAngle = 0,
            facing = 1,
            state = "",
            hand = Vector2.zero,
            pivot = Vector2.zero
        });
    end;
end;

function u37.SetEffectsVisible(p43: any, p44: boolean) -- Line: 392
    -- upvalues: ItemEffects (copy), PhainonWingsFx (copy), GlitchboardFx (copy), clearObservedFx (copy)
    ItemEffects.SetVisible(p43.effects, p44);

    if not p44 then
        if p43.phainon then
            PhainonWingsFx.Clear(p43.phainon);
        end;

        if p43.board then
            GlitchboardFx.Clear(p43.board);
        end;

        clearObservedFx(p43.character);
    end;
end;

function u37.Destroy(p45) -- Line: 401
    -- upvalues: clearObservedFx (copy), GlitchboardFx (copy), PhainonWingsFx (copy), FireflySwordAnimator (copy), ItemEffects (copy), RadiationGlitch (copy)
    clearObservedFx(p45.character);

    if p45.board then
        GlitchboardFx.Clear(p45.board);
        p45.board = nil;
    end;

    if p45.phainon then
        PhainonWingsFx.Clear(p45.phainon);
        p45.phainon = nil;
    end;

    if p45.firefly then
        FireflySwordAnimator.Destroy(p45.firefly);
        p45.firefly = nil;
    end;

    ItemEffects.Destroy(p45.effects);

    if p45.glitch then
        RadiationGlitch.Destroy(p45.glitch);
        p45.glitch = nil;
    end;
end;

local function numericAttribute(p46: userdata, p47: string) -- Line: 422
    -- upvalues: Zombie (copy)
    if Zombie.CLOTHING[p47] and p46:GetAttribute(Zombie.ATTRIBUTE) == true then
        return 0;
    end;

    local Attribute = p46:GetAttribute(p47);

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

local function wornLook(p48: userdata, p49: string) -- Line: 432
    -- upvalues: Zombie (copy), Transmute (copy)
    local v50;

    if Zombie.CLOTHING[p49] and p48:GetAttribute(Zombie.ATTRIBUTE) == true then
        v50 = 0;
    else
        local Attribute = p48:GetAttribute(p49);
        v50 = typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    if v50 == 0 then
        return 0;
    end;

    local v51 = Transmute.LOOK[p49];
    local v52;

    if v51 then
        v52 = p48:GetAttribute(v51);
    else
        v52 = nil;
    end;

    if typeof(v52) == "number" and v52 > 0 then
        return v52;
    end;

    return v50;
end;

local function zombieLook(p53: userdata) -- Line: 443
    -- upvalues: Transmute (copy), RideStyles (copy)
    local v54 = {};

    for _, v in { "Shirt", "Hat", "Back", "Feet", "Hair", "FaceItem", "Hand", "Chest" } do
        local v55 = Transmute.LOOK[v .. "Id"];
        local v56;

        if v55 then
            v56 = p53:GetAttribute(v55);
        else
            v56 = nil;
        end;

        if typeof(v56) ~= "number" or v56 <= 0 then
            v56 = p53:GetAttribute(v .. "Id");
        end;

        v54[v] = typeof(v56) ~= "number" and 0 or v56;
    end;

    if RideStyles[v54.Feet] then
        v54.Feet = 0;
    end;

    return v54;
end;

local function legendaryWingFrame(p57: any, p58: number, p59: string, p60: string, p61: number, p62: number, p63: number) -- Line: 460
    local math_max_ret = math.max(0, p58 - p57.wingUpdatedAt);
    p57.wingUpdatedAt = p58;

    if p57.wingBackId ~= p61 then
        p57.wingBackId = p61;
        p57.wingProgress = p63;
        p57.wingState = 0;
        p57.wingDoubleJumped = false;
        math_max_ret = 0;
    end;

    local v64;

    if p59 == "Jump" then
        v64 = false;
    else
        v64 = p59 ~= "Fall";
    end;

    local v65 = p57.wingAirJumpAt < p62;
    p57.wingAirJumpAt = p62;

    if v64 then
        p57.wingState = 0;
        p57.wingDoubleJumped = false;
    else
        local v66;

        if p59 == "Jump" then
            v66 = (p60 == "Idle" or p60 == "Walk") and true or p60 == "Sit";
        else
            v66 = false;
        end;

        if v66 or v65 then
            p57.wingState = 2;
        end;

        if v65 then
            p57.wingDoubleJumped = true;
        end;

        if p57.wingState == 0 then
            p57.wingState = 1;
        end;

        if p57.wingState == 1 and p57.wingDoubleJumped then
            p57.wingState = 4;
        end;
    end;

    local wingState = p57.wingState;
    local math_clamp_ret = math.clamp(p57.wingProgress + math_max_ret * (v64 and 16 or (wingState == 1 and -16 or (wingState == 2 and -90 or (wingState == 3 and 48 or (wingState == 4 and 24 or (wingState == 5 and -24 or 0)))))) * (p63 / 3), 0, p63 + 0.9);
    p57.wingProgress = math_clamp_ret;

    if wingState == 2 and math_clamp_ret <= 0 then
        p57.wingState = 3;
    elseif wingState == 3 and p63 <= math_clamp_ret then
        p57.wingState = 1;
    elseif wingState == 4 and p63 <= math_clamp_ret then
        p57.wingState = 5;
    elseif wingState == 5 and math_clamp_ret <= 0 then
        p57.wingState = 4;
    end;

    return math.floor(math_clamp_ret);
end;

local function wingTimelineFrame(p67: any, p68: number, p69: number, p70: table, p71: number) -- Line: 501
    if p67.wingTimeline ~= p69 then
        p67.wingTimeline = p69;
        p67.wingTimelineAt = p68;
    end;

    local v72 = (p68 - p67.wingTimelineAt) * 1000;

    if p71 > 0 then
        v72 = v72 % p71;
    end;

    local v73 = p70[1][2];

    for _, v in p70 do
        if v72 < v[1] then
            break;
        end;

        v73 = v[2];
    end;

    return v73;
end;

local function stepDanceLeg(p74: any, p75: number, p76: number) -- Line: 515
    -- upvalues: u22 (copy)
    if u22[p76] then
        p74.danceLeg = 0;

        return;
    end;

    local danceLeg = p74.danceLeg;
    local danceLegTarget = p74.danceLegTarget;
    local v77 = p75 * 10;

    if danceLegTarget < danceLeg then
        local v78 = danceLeg - v77;

        if v78 >= danceLegTarget then
            danceLegTarget = v78;
        end;
    else
        local v79 = danceLeg + v77;

        if danceLegTarget >= v79 then
            danceLegTarget = v79;
        end;
    end;

    p74.danceLeg = danceLegTarget;

    if p74.danceLeg == p74.danceLegTarget then
        p74.danceLegTarget = p74.danceLegTarget == -2 and 1 or -2;
    end;
end;

local function stepDance(p80: any, p81: number, p82: number, p83: number, p84: number) -- Line: 528
    -- upvalues: u20 (copy), turnAngleTowardDegrees (copy), u22 (copy), u21 (copy)
    p80.danceFaceOffsetX = 0;
    p80.danceFaceOffsetY = 0;

    if u20[p82] then
        p80.danceTimer = p80.danceTimer + p81;
        local v85 = 26 + p80.danceStep % 2;
        p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, 260, p81 * 600);
        local v86 = p80.danceSub == 0 and 315 or 345;
        p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, v86, p81 * 200);

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v87 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v88 = danceLeg - v87;

                if v88 >= danceLegTarget then
                    danceLegTarget = v88;
                end;
            else
                local v89 = danceLeg + v87;

                if danceLegTarget >= v89 then
                    danceLegTarget = v89;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceArm2 >= v86 - 1 and p80.danceArm2 <= v86 + 1 then
            p80.danceSub = 1 - p80.danceSub;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = (p80.danceStep + 1) % 4;
        end;

        return v85, nil;
    end;

    if p82 == 1714 then
        p80.danceStep = p80.danceStep % 2;
        p80.danceTimer = p80.danceTimer + p81;
        p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, 330, p81 * 70);
        local v90;

        if p80.danceStep == 0 then
            v90 = p80.danceSub == 0 and 135 or 160;
        else
            v90 = p80.danceSub == 0 and 45 or 70;
        end;

        p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, v90, p81 * 300);

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v91 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v92 = danceLeg - v91;

                if v92 >= danceLegTarget then
                    danceLegTarget = v92;
                end;
            else
                local v93 = danceLeg + v91;

                if danceLegTarget >= v93 then
                    danceLegTarget = v93;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceArm2 >= v90 - 1 and p80.danceArm2 <= v90 + 1 then
            p80.danceSub = 1 - p80.danceSub;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = 1 - p80.danceStep;
        end;

        return 8, nil;
    end;

    if p82 == 4644 then
        p80.danceStep = p80.danceStep % 2;
        p80.danceTimer = p80.danceTimer + p81;
        p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, p80.danceSub == 0 and 120 or 140, (p80.danceArm1 >= 120 and p80.danceArm1 <= 140 and 20 or 600) * p81);
        local v94 = p80.danceSub == 0 and 300 or 290;
        p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, v94, (p80.danceArm2 >= 290 and p80.danceArm2 <= 300 and 20 or 600) * p81);
        local v95 = p80.danceArm2 - 295;
        p80.danceFaceOffsetY = math.clamp(v95 / 5, -2, 2);
        p80.danceFaceOffsetX = math.clamp(v95 / 10, -1, 1);

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v96 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v97 = danceLeg - v96;

                if v97 >= danceLegTarget then
                    danceLegTarget = v97;
                end;
            else
                local v98 = danceLeg + v96;

                if danceLegTarget >= v98 then
                    danceLegTarget = v98;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceArm2 >= v94 - 1 and p80.danceArm2 <= v94 + 1 then
            p80.danceSub = 1 - p80.danceSub;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = 1 - p80.danceStep;
        end;

        return 28, nil;
    end;

    if p82 == 9618 or p82 == 9620 then
        p80.danceStep = p80.danceStep % 2;
        p80.danceTimer = p80.danceTimer + p81;
        p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, p80.danceSub == 0 and -130 or -140, (p80.danceArm1 >= -140 and p80.danceArm1 <= -130 and 20 or 600) * p81);
        local v99 = p80.danceSub == 0 and 10 or -10;
        local v100 = math.abs(p80.danceArm2) > 10 and 600 or 20;
        p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, v99, v100 * p81);

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v101 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v102 = danceLeg - v101;

                if v102 >= danceLegTarget then
                    danceLegTarget = v102;
                end;
            else
                local v103 = danceLeg + v101;

                if danceLegTarget >= v103 then
                    danceLegTarget = v103;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = 1 - p80.danceStep;
        end;

        return p82 == 9620 and 28 or nil, nil;
    end;

    if p82 == 10816 then
        p80.danceStep = p80.danceStep % 2;
        p80.danceTimer = p80.danceTimer + p81;

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v104 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v105 = danceLeg - v104;

                if v105 >= danceLegTarget then
                    danceLegTarget = v105;
                end;
            else
                local v106 = danceLeg + v104;

                if danceLegTarget >= v106 then
                    danceLegTarget = v106;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = 1 - p80.danceStep;
        end;

        return 28, nil;
    end;

    if u21[p82] then
        p80.danceStep = p80.danceStep % 2;
        p80.danceTimer = p80.danceTimer + p81;
        local v107 = 26 + p80.danceStep;
        local v108 = p80.danceSub == 0 and 300 or 290;
        p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, v108, (p80.danceArm2 >= 290 and p80.danceArm2 <= 300 and 20 or 600) * p81);
        p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, 0, p81 * 600);

        if u22[p84] then
            p80.danceLeg = 0;
        else
            local danceLeg = p80.danceLeg;
            local danceLegTarget = p80.danceLegTarget;
            local v109 = p81 * 10;

            if danceLegTarget < danceLeg then
                local v110 = danceLeg - v109;

                if v110 >= danceLegTarget then
                    danceLegTarget = v110;
                end;
            else
                local v111 = danceLeg + v109;

                if danceLegTarget >= v111 then
                    danceLegTarget = v111;
                end;
            end;

            p80.danceLeg = danceLegTarget;

            if p80.danceLeg == p80.danceLegTarget then
                p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
            end;
        end;

        if p80.danceArm2 >= v108 - 1 and p80.danceArm2 <= v108 + 1 then
            p80.danceSub = 1 - p80.danceSub;
        end;

        if p80.danceTimer >= 1 then
            p80.danceTimer = p80.danceTimer - 1;
            p80.danceStep = 1 - p80.danceStep;
        end;

        return v107, nil;
    end;

    local v112 = p80.danceStep > 1 and -1 or 1;
    local v113;

    if p80.danceStep == 0 or p80.danceStep == 2 then
        v113 = p80.danceSub == 0 and 135 or 225;
    else
        v113 = p80.danceSub == 0 and 45 or 315;
    end;

    local math_abs_ret = math.abs(v113 - p80.danceArm1);
    local v114 = math_abs_ret < 180 and math_abs_ret > 90 and 1000 or 560;
    p80.danceArm1 = turnAngleTowardDegrees(p80.danceArm1, v113, v114 * p81);
    p80.danceArm2 = turnAngleTowardDegrees(p80.danceArm2, 360 - v113, v114 * p81);

    if u22[p84] then
        p80.danceLeg = 0;
    else
        local danceLeg = p80.danceLeg;
        local danceLegTarget = p80.danceLegTarget;
        local v115 = p81 * 10;

        if danceLegTarget < danceLeg then
            local v116 = danceLeg - v115;

            if v116 >= danceLegTarget then
                danceLegTarget = v116;
            end;
        else
            local v117 = danceLeg + v115;

            if danceLegTarget >= v117 then
                danceLegTarget = v117;
            end;
        end;

        p80.danceLeg = danceLegTarget;

        if p80.danceLeg == p80.danceLegTarget then
            p80.danceLegTarget = p80.danceLegTarget == -2 and 1 or -2;
        end;
    end;

    if p80.danceArm1 >= v113 - 1 and p80.danceArm1 <= v113 + 1 then
        p80.danceSub = 1 - p80.danceSub;
    end;

    p80.danceTimer = p80.danceTimer + p81;

    if p80.danceTimer >= 1 then
        p80.danceTimer = p80.danceTimer - 1;
        p80.danceStep = (p80.danceStep + 1) % 4;
    end;

    return (p82 == 3300 or p83 == 7670) and 17 or 8, v112;
end;

function u37.Update(u118: any, p119: number, p120: vector, p121: boolean?, p122: boolean?, p123: boolean?) -- Line: 658
    -- upvalues: Rings (copy), Zombie (copy), Transmute (copy), u29 (copy), TopianRig (copy), FishingPose (copy), PlaymodItems (copy), Glitchboard (copy), RideStyles (copy), TileConfig (copy), u2 (copy), springStep (copy), LocalActions (copy), PunchEffects (copy), NativePunchSprites (copy), math_min_ret (copy), CosmicFist (copy), Players (copy), NebulaPickaxe (copy), RaymanFist (copy), BowLevels (copy), HatFx (copy), BowFx (copy), ItemEffectsConfig (copy), u1 (copy), u3 (copy), MoveCommand (copy), PhainonWings (copy), stepDance (copy), ChatEmotions (copy), ItemEffects (copy), zombieLook (copy), wingTimelineFrame (copy), legendaryWingFrame (copy), FireflySwordLevels (copy), FireflySwordAnimator (copy), GlitchboardFx (copy), GuiService (copy), PhainonWingsFx (copy), TileBreaks (copy), ItemRenderer (copy), WorldNames (copy), ExscWings (copy), GameAudio (copy), u23 (copy), turnBy (copy), StaffVisibility (copy), PetCompanion (copy), bigPet (copy), SeatedPantsColors (copy), CosmicFistFx (copy), NebulaPickaxeFx (copy), RaymanFistFx (copy), ExscWingsFx (copy), FrostWingsFx (copy), PetSprites (copy), PetRenderer (copy), RadiationGlitch (copy)
    local character = u118.character;
    local rig = u118.rig;
    local override = u118.override;
    rig:SetScale(not Rings.Worn(character, Rings.SHRINKING) and 1 or Rings.SHRINK_SCALE);
    local v124;

    if override then
        v124 = override.motion;
    else
        v124 = character:GetAttribute("TopianMotion");
    end;

    local v125 = typeof(v124) ~= "string" and "Fall" or v124;

    local function motionNumber(p126: string) -- Line: 665
        -- upvalues: override (copy), u118 (copy), character (copy), Zombie (ref)
        if override then
            if p126 == "TopianMoveX" then
                return override.vx;
            end;

            if p126 == "TopianMoveY" then
                return override.vy;
            end;

            if p126 == "TopianFacing" then
                return override.facing;
            end;
        end;

        local velocity = u118.velocity;

        if velocity then
            if p126 == "TopianMoveX" then
                return velocity.X;
            end;

            if p126 == "TopianMoveY" then
                return velocity.Y;
            end;
        end;

        local v127 = character;

        if Zombie.CLOTHING[p126] and v127:GetAttribute(Zombie.ATTRIBUTE) == true then
            return 0;
        end;

        local Attribute = v127:GetAttribute(p126);

        return typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local v128;

    if override then
        v128 = override.onIce;
    else
        v128 = character:GetAttribute("TopianOnIce") == true;
    end;

    local v129 = Zombie.RiftHand(character);
    local v130;

    if v129 == nil then
        if Zombie.CLOTHING.HandId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v130 = 0;
        else
            local Attribute = character:GetAttribute("HandId");
            v130 = typeof(Attribute) ~= "number" and 0 or Attribute;
        end;

        if v130 == 0 then
            v130 = 0;
        else
            local HandId = Transmute.LOOK.HandId;
            local v131;

            if HandId then
                v131 = character:GetAttribute(HandId);
            else
                v131 = nil;
            end;

            if typeof(v131) == "number" and v131 > 0 then
                v130 = v131;
            end;
        end;
    else
        v130 = v129;
    end;

    local v132;

    if override then
        v132 = override.glide == true;
    else
        v132 = character:GetAttribute("TopianGlide") == true;
    end;

    local v133;

    if v132 then
        if v125 == "Fall" then
            v133 = u29[v130] == true;
        else
            v133 = false;
        end;
    else
        v133 = v132;
    end;

    local lastState = u118.lastState;

    if u118.lastState ~= v125 then
        u118.lastState = v125;
        u118.startedAt = p119;
    end;

    local v134 = p119 - u118.startedAt;
    local math_max_ret = math.max(0, p119 - u118.swimUpdatedAt);
    u118.swimUpdatedAt = p119;

    if v125 == "Swim" then
        local v135;

        if override then
            v135 = override.vx;
        else
            local velocity = u118.velocity;

            if velocity then
                v135 = velocity.X;
            elseif Zombie.CLOTHING.TopianMoveX and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v135 = 0;
            else
                local Attribute = character:GetAttribute("TopianMoveX");
                v135 = typeof(Attribute) ~= "number" and 0 or Attribute;
            end;
        end;

        local v136 = v135 / TopianRig.PIXEL_SIZE;
        local v137;

        if override then
            v137 = override.vy;
        else
            local velocity = u118.velocity;

            if velocity then
                v137 = velocity.Y;
            elseif Zombie.CLOTHING.TopianMoveY and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v137 = 0;
            else
                local Attribute = character:GetAttribute("TopianMoveY");
                v137 = typeof(Attribute) ~= "number" and 0 or Attribute;
            end;
        end;

        local v138 = v137 / TopianRig.PIXEL_SIZE;
        u118.swimAngle = (u118.swimAngle + math_max_ret * math.sqrt(v136 * v136 + v138 * v138) * 1.5) % 360;
    end;

    local v139;

    if override then
        v139 = override.facing;
    else
        local _ = u118.velocity;

        if Zombie.CLOTHING.TopianFacing and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v139 = 0;
        else
            local Attribute = character:GetAttribute("TopianFacing");
            v139 = typeof(Attribute) ~= "number" and 0 or Attribute;
        end;
    end;

    local v140 = v125 == "Sit" and (character:GetAttribute("TopianSeatFlipped") == true and -1 or 1) or (v139 < 0 and -1 or 1);
    local v141;

    if v125 == "Sit" then
        v141 = nil;
    else
        v141 = FishingPose.lines[character];
    end;

    local v142 = v141 and (v141.water.X < p120.X and -1 or 1) or v140;
    local v143;

    if PlaymodItems.PreviewingGlitchboard(character) then
        v143 = Glitchboard.ITEM;
    else
        if Zombie.CLOTHING.FeetId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v143 = 0;
        else
            local Attribute = character:GetAttribute("FeetId");
            v143 = typeof(Attribute) ~= "number" and 0 or Attribute;
        end;

        if v143 == 0 then
            v143 = 0;
        else
            local FeetId = Transmute.LOOK.FeetId;
            local v144;

            if FeetId then
                v144 = character:GetAttribute(FeetId);
            else
                v144 = nil;
            end;

            if typeof(v144) == "number" and v144 > 0 then
                v143 = v144;
            end;
        end;
    end;

    local v145;

    if Zombie.CLOTHING.HatId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v145 = 0;
    else
        local Attribute = character:GetAttribute("HatId");
        v145 = typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    if v145 == 0 then
        v145 = 0;
    else
        local HatId = Transmute.LOOK.HatId;
        local v146;

        if HatId then
            v146 = character:GetAttribute(HatId);
        else
            v146 = nil;
        end;

        if typeof(v146) == "number" and v146 > 0 then
            v145 = v146;
        end;
    end;

    local v147;

    if v143 == TopianRig.FLOATING_LEAF_ID and v125 ~= "Sit" then
        v147 = character:GetAttribute("TopianRespawning") ~= true;
    else
        v147 = false;
    end;

    local v148;

    if v145 == TopianRig.GHOSTKING_GLORY_ID and (v125 ~= "Sit" and character:GetAttribute("TopianRespawning") ~= true) then
        v148 = character:GetAttribute(Zombie.ATTRIBUTE) ~= true;
    else
        v148 = false;
    end;

    local v149 = not (v147 or v148) and 0 or 5 - math.sin(p119 % 1 * 2 * 3.141592653589793) * 2;
    local v150;

    if v125 == "Sit" then
        v150 = nil;
    else
        v150 = RideStyles[v143];
    end;

    if v150 and (v150.hover > 0 and character:GetAttribute("TopianRespawning") ~= true) then
        v149 = v149 + (v150.hover + (not v150.hoverPulse and 0 or (v150.hoverAmp or 1) * math.sin(p119 % 1 * 2 * 3.141592653589793)));
    end;

    if v141 then
        v149 = v149 + v141.lift;
    end;

    local Vector2_zero = Vector2.zero;
    local v151;

    if v125 == "Sit" and (not Zombie.CLOTHING.TopianSeatId or character:GetAttribute(Zombie.ATTRIBUTE) ~= true) then
        local Attribute = character:GetAttribute("TopianSeatId");
        v151 = typeof(Attribute) ~= "number" and 0 or Attribute;
    else
        v151 = 0;
    end;

    local v152;

    if v125 == "Sit" then
        v152 = TileConfig.IsBed(v151);
    else
        v152 = false;
    end;

    if v125 == "Sit" then
        local Attribute = character:GetAttribute("TopianSeatAnchor");

        if typeof(Attribute) == "Vector2" then
            Vector2_zero = Attribute + TileConfig.GetSittingOffset(v151, v142) * TopianRig.PIXEL_SIZE;
        end;
    end;

    local Vector3_new_ret = Vector3.new(Vector2_zero.X, Vector2_zero.Y + v149 * TopianRig.PIXEL_SIZE + rig.scaleLift, rig.gui.StudsOffsetWorldSpace.Z);

    if rig.gui.StudsOffsetWorldSpace ~= Vector3_new_ret then
        rig.gui.StudsOffsetWorldSpace = Vector3_new_ret;
    end;

    local v153;

    if v125 == "Sit" then
        v153 = not v152 and rig.gui.Enabled;
    else
        v153 = false;
    end;

    rig.backGui.Enabled = v153;
    local v154 = v152 and "Idle" or v125;

    if v153 then
        rig.backGui.StudsOffsetWorldSpace = Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, TileConfig.FOREGROUND_DEPTH / 4);
        rig.backGui.Size = rig.gui.Size;
    end;

    local lastRenderPosition = u118.lastRenderPosition;
    u118.lastRenderPosition = p120;

    if v154 == "Walk" and (not v128 and lastRenderPosition) then
        local math_abs_ret = math.abs(p120.X - lastRenderPosition.X);

        if character:GetAttribute("TopianPortalWalk") == true then
            math_abs_ret = math_max_ret * u2;
        end;

        u118.walkDistance = (u118.walkDistance + math.min(math_abs_ret, 1.5)) % 6.4;
        u118.rideDistance = (u118.rideDistance + math.min(math_abs_ret, 1.5)) % 12.8;
    end;

    local v155 = v154 ~= "Walk" and 1 or math.floor(u118.walkDistance / 6.4 * 16) + 1;
    local v156;

    if v154 == "Fall" then
        local math_floor_ret = math.floor(v134 * 60);
        v156 = math.clamp(math_floor_ret, 0, 24);
    else
        v156 = 0;
    end;

    local math_clamp_ret = math.clamp(p119 - u118.armUpdatedAt, 0, 0.1);
    u118.armUpdatedAt = p119;
    local v157;

    if override then
        v157 = override.vy;
    else
        local velocity = u118.velocity;

        if velocity then
            v157 = velocity.Y;
        elseif Zombie.CLOTHING.TopianMoveY and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v157 = 0;
        else
            local Attribute = character:GetAttribute("TopianMoveY");
            v157 = typeof(Attribute) ~= "number" and 0 or Attribute;
        end;
    end;

    local v158 = v157 / TopianRig.PIXEL_SIZE;
    local v159 = v154 == "Idle" and true or v154 == "Walk";

    if v154 == "Jump" or v154 == "Fall" then
        u118.armAirVy = v158;
    elseif v159 and (lastState ~= v154 and (lastState == "Jump" or lastState == "Fall")) then
        local math_clamp_ret2 = math.clamp(-u118.armAirVy / 400, 0, 1);
        u118.armLandAt = p119;
        u118.armLandImpact = math_clamp_ret2;
        u118.armVelFront = u118.armVelFront + math_clamp_ret2 * 600;
        u118.armVelBack = u118.armVelBack + math_clamp_ret2 * 600;
    end;

    local v160 = 0;
    local v161 = 0;

    if v133 then
        v160 = -160;
        v161 = -153;
    elseif v154 == "Jump" then
        local math_clamp_ret2 = math.clamp(v158 / 450, 0, 1);
        v160 = -122 - math_clamp_ret2 * 32;
        v161 = -105 - math_clamp_ret2 * 30;
    elseif v154 == "Fall" then
        local math_clamp_ret2 = math.clamp(v134 / 0.35, 0, 1);
        local v162 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
        local v163 = math.clamp(-v158 / 400, 0, 1) * 10 * math.sin(v134 * 2 * 3.141592653589793 * 2.2);
        v160 = v162 * 34 + -122 + v163;
        v161 = v162 * 50 + -105 - v163;
    elseif v159 and p119 - u118.armLandAt < 0.1 then
        v160 = 22 * u118.armLandImpact;
        v161 = 16 * u118.armLandImpact;
    end;

    local v164, v165 = springStep(u118.armAirFront, u118.armVelFront, v160, 22, 0.6, math_clamp_ret);
    u118.armAirFront = v164;
    u118.armVelFront = v165;
    local v166, v167 = springStep(u118.armAirBack, u118.armVelBack, v161, 17, 0.55, math_clamp_ret);
    u118.armAirBack = v166;
    u118.armVelBack = v167;
    local v168;

    if v154 == "Walk" then
        v168 = not v147;

        if v168 then
            local v169;

            if v150 then
                v169 = v150.arms;
            else
                v169 = v150;
            end;

            v168 = not v169;
        end;
    else
        v168 = false;
    end;

    if v168 then
        u118.armSwingPhase = math.sin((v155 - 1) * 2 * 3.141592653589793 / TopianRig.WALK_PHASES);
    end;

    local v170 = 1 - math.exp(-math_clamp_ret / 0.06);
    u118.armSwingWeight = u118.armSwingWeight + ((v168 and 1 or 0) - u118.armSwingWeight) * v170;

    if not v168 and u118.armSwingWeight < 0.01 then
        u118.armSwingWeight = 0;
    end;

    if v168 and u118.armSwingWeight > 0.99 then
        u118.armSwingWeight = 1;
    end;

    local v171 = u118.armSwingPhase * u118.armSwingWeight;
    local v172;

    if Zombie.CLOTHING.TopianPunchAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v172 = 0;
    else
        local Attribute = character:GetAttribute("TopianPunchAt");
        v172 = typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local v173;

    if Zombie.CLOTHING.TopianPlaceAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v173 = 0;
    else
        local Attribute = character:GetAttribute("TopianPlaceAt");
        v173 = typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local v174;

    if Zombie.CLOTHING.TopianPunchEffect and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v174 = 0;
    else
        local Attribute = character:GetAttribute("TopianPunchEffect");
        v174 = typeof(Attribute) ~= "number" and 0 or Attribute;
    end;

    local Attribute = character:GetAttribute("TopianPunchTarget");
    local Attribute2 = character:GetAttribute("TopianPlaceTarget");
    local v175;

    if Zombie.CLOTHING.TopianPlaceDirection and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v175 = 0;
    else
        local Attribute3 = character:GetAttribute("TopianPlaceDirection");
        v175 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local v176 = LocalActions.Own("Punch", character, v172);

    if v176 then
        v172 = v176.at;
        v174 = v176.effect;
        Attribute = v176.target;
    end;

    local v177 = LocalActions.Own("Place", character, v173);

    if v177 then
        v173 = v177.at;
        Attribute2 = v177.target;
        v175 = v177.direction;
    end;

    local v178 = v172 < v173;
    local v179 = p119 - math.max(v172, v173);
    local v180;

    if v178 then
        if v179 >= 0 then
            v180 = v179 < 0.5;
        else
            v180 = false;
        end;
    else
        v180 = v178;
    end;

    local v181 = v174 == PunchEffects.Items[TileConfig.FIRE_HOSE];
    local v182 = v130 == TileConfig.FIRE_HOSE;
    local v183 = not v178;

    if v183 then
        if v179 >= 0 and v179 < 0.25 then
            v183 = NativePunchSprites.IsSupported(v174) and (not v181 or v182);
        else
            v183 = false;
        end;
    end;

    local v184 = v183 and v181;
    local v185;

    if v183 and (v174 == 43 or v174 == 239) then
        local math_floor_ret = math.floor(v179 / 0.009);
        v185 = math.min(math_floor_ret, 24) / 24;
    else
        v185 = nil;
    end;

    local v186;

    if v183 and v174 == 237 then
        local math_floor_ret = math.floor(v179 * 60);
        v186 = math.min(math_floor_ret, 15) / 60;
    else
        v186 = nil;
    end;

    local v187;

    if v183 and v174 == 238 then
        local math_floor_ret = math.floor(v179 * 20);
        v187 = math.min(math_floor_ret, 5) / 20;
    else
        v187 = nil;
    end;

    local v188;

    if v183 and v174 == 248 then
        local math_floor_ret = math.floor(v179 * 60);
        v188 = math.min(math_floor_ret, 15) / 60;
    else
        v188 = nil;
    end;

    local v189;

    if v183 or (NativePunchSprites.IsPetPunch(v174) or (v178 or (v179 < 0 or v179 >= math_min_ret + 0.03))) then
        v189 = 0;
    else
        local v190;

        if v179 < math_min_ret then
            v190 = v179 / math_min_ret;
        else
            v190 = 1 - (v179 - math_min_ret) * 0.8 / 0.03;
        end;

        local math_round_ret = math.round(v190 * 64);
        v189 = math.max(1, math_round_ret);
    end;

    local v191 = nil;
    local v192 = nil;
    local v193;

    if v130 == CosmicFist.ITEM then
        local v194;

        if Players.LocalPlayer == nil then
            v194 = false;
        else
            v194 = Players.LocalPlayer.Character == character;
        end;

        local v195;

        if v194 then
            v195 = LocalActions.Charging(character);
        else
            local ATTRIBUTE = CosmicFist.ATTRIBUTE;

            if Zombie.CLOTHING[ATTRIBUTE] and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v195 = 0;
            else
                local Attribute3 = character:GetAttribute(ATTRIBUTE);
                v195 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            end;
        end;

        if v195 and (v195 > 0 and (v172 <= v195 and (v195 <= p119 and p119 - v195 >= CosmicFist.TAP_GRACE))) then
            v191 = CosmicFist.Level(v195, p119);
        elseif not (v178 or (v179 < 0 or (v179 >= CosmicFist.PUNCH_TIME or v174 ~= CosmicFist.PUNCH and v174 ~= CosmicFist.SLAM))) then
            v192 = v179;
        end;

        local math_clamp_ret2 = math.clamp(p119 - u118.cosmicSpinAt, 0, 0.1);

        if v191 then
            u118.cosmicSpin = (u118.cosmicSpin + math_clamp_ret2 * 360 * (1.2 + 2.8 * v191)) % 360;
            u118.cosmicChargeSeen = p119;
        else
            u118.cosmicSpin = 0;
        end;

        if v192 == nil then
            v193 = false;
        else
            v193 = v172 - u118.cosmicChargeSeen < 0.25;
        end;

        v189 = 0;
    else
        v193 = false;
    end;

    u118.cosmicSpinAt = p119;
    local v196 = nil;
    local v197 = nil;
    local v198;

    if v130 == NebulaPickaxe.ITEM then
        local v199;

        if Players.LocalPlayer == nil then
            v199 = false;
        else
            v199 = Players.LocalPlayer.Character == character;
        end;

        local v200;

        if v199 then
            v200 = LocalActions.Charging(character);
        else
            local ATTRIBUTE = CosmicFist.ATTRIBUTE;

            if Zombie.CLOTHING[ATTRIBUTE] and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v200 = 0;
            else
                local Attribute3 = character:GetAttribute(ATTRIBUTE);
                v200 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            end;
        end;

        if v200 and (v200 > 0 and (v172 <= v200 and (v200 <= p119 and p119 - v200 >= CosmicFist.TAP_GRACE))) then
            v196 = NebulaPickaxe.Level(v200, p119);
        elseif not (v178 or (v179 < 0 or (v179 >= NebulaPickaxe.PUNCH_TIME or v174 ~= NebulaPickaxe.PUNCH and v174 ~= NebulaPickaxe.SLAM))) then
            v197 = v179;
        end;

        if v196 then
            u118.nebulaChargeSeen = p119;
        end;

        if v197 == nil then
            v198 = false;
        else
            v198 = v172 - u118.nebulaChargeSeen < 0.25;
        end;

        v189 = 0;
    else
        v198 = false;
    end;

    local v201 = nil;
    local v202 = 0;
    local v203 = false;

    if v130 == RaymanFist.ITEM then
        local v204;

        if Players.LocalPlayer == nil then
            v204 = false;
        else
            v204 = Players.LocalPlayer.Character == character;
        end;

        local v205;

        if v204 then
            v205 = LocalActions.Charging(character);
        else
            local ATTRIBUTE = RaymanFist.ATTRIBUTE;

            if Zombie.CLOTHING[ATTRIBUTE] and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v205 = 0;
            else
                local Attribute3 = character:GetAttribute(ATTRIBUTE);
                v205 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            end;
        end;

        if v205 and (v205 > 0 and (v172 <= v205 and v205 <= p119)) then
            v202 = p119 - v205;
            v201 = RaymanFist.Stage(v205, p119);
        elseif not (v178 or (v179 < 0 or (v179 >= RaymanFist.FLY_TIME or v174 ~= RaymanFist.PUNCH_WHITE and v174 ~= RaymanFist.PUNCH_GOLD))) then
            v203 = true;
        end;

        v189 = 0;
    end;

    local v206 = nil;
    local v207 = 0;
    local v208 = character:GetAttribute("DungeonGuard") == true;
    local v209;

    if v208 then
        v209 = character:GetAttribute("DungeonWeapon");
    else
        v209 = nil;
    end;

    local v210;

    if v208 and (not Zombie.CLOTHING.DungeonWeaponLevel or character:GetAttribute(Zombie.ATTRIBUTE) ~= true) then
        local Attribute3 = character:GetAttribute("DungeonWeaponLevel");
        v210 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    else
        v210 = 0;
    end;

    local v211 = v209 == "demiurge_bow";
    local v212 = v209 == "trailblaze_hat";
    local v213 = v209 == "eclipsebane_scepter";
    local v214 = v209 == "crimson_eclipse_scythe";
    local u215 = v209 == "firefly_sword";
    local v216 = v211 or (v212 or (v213 or v214));
    local v217 = BowLevels.IsBow(v130) or v211;

    if v217 then
        local v218;

        if Players.LocalPlayer == nil then
            v218 = false;
        else
            v218 = Players.LocalPlayer.Character == character;
        end;

        local v219;

        if v218 then
            v219 = LocalActions.Charging(character);
        else
            local ATTRIBUTE = RaymanFist.ATTRIBUTE;

            if Zombie.CLOTHING[ATTRIBUTE] and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v219 = 0;
            else
                local Attribute3 = character:GetAttribute(ATTRIBUTE);
                v219 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            end;
        end;

        if v219 and (v219 > 0 and (v172 <= v219 and v219 <= p119)) then
            v207 = p119 - v219;
            v206 = RaymanFist.Stage(v219, p119, RaymanFist.ChargeScale(character));
        end;

        v189 = 0;
    end;

    local v220 = nil;

    if v174 == HatFx.PUNCH and (not v178 and v179 >= 0) then
        local hatTossAt = u118.hatTossAt;

        if not (hatTossAt and (v172 - hatTossAt <= 0.25 and v172 >= hatTossAt)) then
            u118.hatTossAt = v172;
            hatTossAt = v172;
        end;

        local v221 = p119 - hatTossAt;

        if v221 < HatFx.TOSS_TIME then
            v220 = v221 / HatFx.TOSS_SLOW;
            v189 = 0;
        end;
    end;

    local v222;

    if v206 == nil then
        v222 = nil;
    else
        v222 = BowFx.AimDir(character, p120);
    end;

    local u223 = v222 and math.abs(v222.X) > 0.01 and (v222.X < 0 and -1 or 1) or v142;
    local v224;

    if v180 then
        v224 = Attribute2;
    else
        v224 = Attribute;
    end;

    local Vector2_new_ret = Vector2.new(u223 * 28, 4);
    local v225 = not v178;

    if v225 then
        if v172 > 0 and p119 - v172 >= 0 then
            v225 = p119 - v172 < ItemEffectsConfig.PUNCH_TIME;
        else
            v225 = false;
        end;
    end;

    if (v180 or (v189 > 0 or (v183 or (v225 or (v192 ~= nil or (v197 ~= nil or v220 ~= nil)))))) and typeof(v224) == "Vector3" then
        local v226 = (v224 - p120 - Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0)) / TopianRig.PIXEL_SIZE;
        Vector2_new_ret = Vector2.new(v226.X, -v226.Y);

        if v184 and Vector2_new_ret.X ~= 0 then
            if Vector2_new_ret.X < 0 then
                u223 = -1;
            else
                u223 = 1;
            end;
        end;
    end;

    local v227;

    if Zombie.CLOTHING.TopianRespawnedAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v227 = 0;
    else
        local Attribute3 = character:GetAttribute("TopianRespawnedAt");
        v227 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local v228 = v227 <= 0 and (1 / 0) or p119 - v227;
    local v229 = v228 >= 0 and v228 < 0.25 and 4 or nil;
    local v230 = nil;

    if v180 then
        u223 = v154 ~= "Sit" and math.abs(Vector2_new_ret.X) >= 16 and (Vector2_new_ret.X > 0 and 1 or -1) or u223;
        local math_floor_ret = math.floor(v179 * 60);
        local Random_new_ret = Random.new(math.floor(v173 * 1000) + math_floor_ret * 7919);
        Vector2_new_ret = Vector2_new_ret + Vector2.new(Random_new_ret:NextNumber(-16, 16), Random_new_ret:NextNumber(-16, 16));
        v189 = 64;
        v229 = v175 > 0 and 1 or 2;

        if v154 == "Idle" then
            local Vector2_new = Vector2.new;
            local v231 = -Random_new_ret:NextNumber(-2, 1);
            local math_round_ret = math.round(v231);
            local math_clamp_ret2 = math.clamp(math_round_ret, 0, 2);
            local v232 = -Random_new_ret:NextNumber(-2, 1);
            local math_round_ret2 = math.round(v232);
            v230 = Vector2_new(math_clamp_ret2, (math.clamp(math_round_ret2, 0, 2)));
        end;
    elseif v184 then
        v229 = 8;
    elseif not (v181 or (v172 <= 0 or (v178 or (v179 < 0 or v179 >= u1)))) then
        v229 = 4;
    end;

    local Vector2_new_ret2 = Vector2.new(math.round(Vector2_new_ret.X), (math.round(Vector2_new_ret.Y)));

    if v191 or (v196 or (v201 ~= nil or v206 ~= nil)) then
        v229 = v229 == nil and 4 or v229;
    end;

    local v233;

    if v128 then
        if v154 == "Walk" then
            v233 = not (v180 or v183) and v189 == 0;
        else
            v233 = false;
        end;
    else
        v233 = v128;
    end;

    if v233 then
        local math_clamp_ret2 = math.clamp(p119 - u118.iceUpdatedAt, 0, 0.1);
        u118.iceUpdatedAt = p119;
        local v234;

        if Zombie.CLOTHING.FeetId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v234 = 0;
        else
            local Attribute3 = character:GetAttribute("FeetId");
            v234 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
        end;

        if v234 == 0 then
            v234 = 0;
        else
            local FeetId = Transmute.LOOK.FeetId;
            local v235;

            if FeetId then
                v235 = character:GetAttribute(FeetId);
            else
                v235 = nil;
            end;

            if typeof(v235) == "number" and v235 > 0 then
                v234 = v235;
            end;
        end;

        local v236 = u3[v234];

        if v236 then
            local math_sin_ret = math.sin(p119 * 1000 % v236 / v236 * 2 * 3.141592653589793);
            local iceFront = u118.iceFront;
            local v237 = math_clamp_ret2 * 517.5;
            local v238 = (335 - iceFront) % 360;

            if v238 > 180 then
                v238 = v238 - 360;
            end;

            local v239;

            if math.abs(v238) <= v237 then
                v239 = 335;
            else
                if v238 <= 0 then
                    v237 = -v237;
                end;

                v239 = (iceFront + v237) % 360;
            end;

            u118.iceFront = v239;
            local iceBack = u118.iceBack;
            local v240 = math_sin_ret * 10 + 136.5;
            local v241 = math_clamp_ret2 * 536.25;
            local v242 = (v240 - iceBack) % 360;

            if v242 > 180 then
                v242 = v242 - 360;
            end;

            if math.abs(v242) > v241 then
                if v242 <= 0 then
                    v241 = -v241;
                end;

                v240 = (iceBack + v241) % 360;
            end;

            u118.iceBack = v240;
        else
            local v243;

            if override then
                v243 = override.vx;
            else
                local velocity = u118.velocity;

                if velocity then
                    v243 = velocity.X;
                elseif Zombie.CLOTHING.TopianMoveX and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                    v243 = 0;
                else
                    local Attribute3 = character:GetAttribute("TopianMoveX");
                    v243 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
                end;
            end;

            local v244 = 400 + 528 * (math.abs(v243) / TopianRig.PIXEL_SIZE) / 400;
            u118.iceFront = (u118.iceFront + math_clamp_ret2 * v244) % 360;
            u118.iceBack = (u118.iceBack - math_clamp_ret2 * v244) % 360;
        end;

        v229 = v229 == nil and 2 or v229;
    end;

    local v245 = character:GetAttribute("TopianRespawning") == true;
    local v246;

    if Zombie.CLOTHING.TopianKilledAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v246 = 0;
    else
        local Attribute3 = character:GetAttribute("TopianKilledAt");
        v246 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local v247 = not v245 and 0 or (v246 <= 0 and 0 or math.max(0, p119 - v246)) * 720 % 360 - 180;
    local v248 = character:GetAttribute("TopianBurning") == true and true or character:GetAttribute("TopianFireFlag") == true;
    local v249;

    if Zombie.CLOTHING.TopianBurnAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v249 = 0;
    else
        local Attribute3 = character:GetAttribute("TopianBurnAt");
        v249 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local v250 = v249 <= 0 and (1 / 0) or p119 - v249;
    local v251 = (v250 < 0 or v250 >= 0.4) and 0 or (v250 < 0.2 and 1 or (0.4 - v250) / 0.2);
    local v252;

    if Zombie.CLOTHING.SkinId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v252 = 0;
    else
        local Attribute3 = character:GetAttribute("SkinId");
        v252 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
    end;

    local Attribute3 = character:GetAttribute("RoleSkin");

    if typeof(Attribute3) ~= "number" then
        Attribute3 = nil;
    end;

    local v253;

    if Zombie.CLOTHING.ShirtId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v253 = 0;
    else
        local Attribute4 = character:GetAttribute("ShirtId");
        v253 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    if v253 == 0 then
        v253 = 0;
    else
        local ShirtId = Transmute.LOOK.ShirtId;
        local v254;

        if ShirtId then
            v254 = character:GetAttribute(ShirtId);
        else
            v254 = nil;
        end;

        if typeof(v254) == "number" and v254 > 0 then
            v253 = v254;
        end;
    end;

    local v255;

    if Zombie.CLOTHING.PantsId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v255 = 0;
    else
        local Attribute4 = character:GetAttribute("PantsId");
        v255 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    if v255 == 0 then
        v255 = 0;
    else
        local PantsId = Transmute.LOOK.PantsId;
        local v256;

        if PantsId then
            v256 = character:GetAttribute(PantsId);
        else
            v256 = nil;
        end;

        if typeof(v256) == "number" and v256 > 0 then
            v255 = v256;
        end;
    end;

    local v257;

    if Zombie.CLOTHING.HatId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v257 = 0;
    else
        local Attribute4 = character:GetAttribute("HatId");
        v257 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    if v257 == 0 then
        v257 = 0;
    else
        local HatId = Transmute.LOOK.HatId;
        local v258;

        if HatId then
            v258 = character:GetAttribute(HatId);
        else
            v258 = nil;
        end;

        if typeof(v258) == "number" and v258 > 0 then
            v257 = v258;
        end;
    end;

    local v259;

    if MoveCommand.PreviewingPhainon(character) then
        v259 = PhainonWings.ITEM;
    else
        if Zombie.CLOTHING.BackId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v259 = 0;
        else
            local Attribute4 = character:GetAttribute("BackId");
            v259 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
        end;

        if v259 == 0 then
            v259 = 0;
        else
            local BackId = Transmute.LOOK.BackId;
            local v260;

            if BackId then
                v260 = character:GetAttribute(BackId);
            else
                v260 = nil;
            end;

            if typeof(v260) == "number" and v260 > 0 then
                v259 = v260;
            end;
        end;
    end;

    local v261;

    if Zombie.CLOTHING.HairId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v261 = 0;
    else
        local Attribute4 = character:GetAttribute("HairId");
        v261 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    local v262;

    if v261 == 0 then
        v262 = 0;
    else
        local HairId = Transmute.LOOK.HairId;

        if HairId then
            v262 = character:GetAttribute(HairId);
        else
            v262 = nil;
        end;

        if typeof(v262) ~= "number" or v262 <= 0 then
            v262 = v261;
        end;
    end;

    local v263;

    if Zombie.CLOTHING.FaceItemId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v263 = 0;
    else
        local Attribute4 = character:GetAttribute("FaceItemId");
        v263 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    local v264;

    if v263 == 0 then
        v264 = 0;
    else
        local FaceItemId = Transmute.LOOK.FaceItemId;

        if FaceItemId then
            v264 = character:GetAttribute(FaceItemId);
        else
            v264 = nil;
        end;

        if typeof(v264) ~= "number" or v264 <= 0 then
            v264 = v263;
        end;
    end;

    local v265;

    if v208 then
        if v213 then
            v265 = 10936;
        elseif v214 then
            v265 = 17032;
        elseif v217 or v212 then
            v265 = v130;
        else
            if Zombie.CLOTHING.DungeonBlade and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v265 = 0;
            else
                local Attribute4 = character:GetAttribute("DungeonBlade");
                v265 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
            end;

            if v265 <= 0 then
                v265 = v130;
            end;
        end;
    else
        v265 = v130;
    end;

    local u266 = nil;
    local u267 = u223;
    local u268 = -1;

    if v208 then
        local function checkDungeonAct(p269: any, p270: boolean) -- Line: 1061
            -- upvalues: u268 (ref), u215 (copy), u266 (ref), u267 (ref), u223 (ref)
            if typeof(p269) ~= "string" or p269 == "" then
                return;
            end;

            local string_match_ret, v271, _, v272 = string.match(p269, "^([^,]+),([^,]+),([^,]+),([^,]+)$");
            local v273 = tonumber(v272);

            if string_match_ret and (v273 and (u268 <= v273 or p270 and (u215 and (string_match_ret == u266 and u268 - v273 < 0.35)))) then
                u266 = string_match_ret;
                u267 = tonumber(v271) or u223;
                u268 = v273;
            end;
        end;

        local Attribute4 = character:GetAttribute("DungeonCombat");

        if typeof(Attribute4) == "string" and Attribute4 ~= "" then
            local string_match_ret, v274, _, v275 = string.match(Attribute4, "^([^,]+),([^,]+),([^,]+),([^,]+)$");
            local v276 = tonumber(v275);

            if string_match_ret and (v276 and u268 <= v276) then
                u266 = string_match_ret;
                u267 = tonumber(v274) or u223;
                u268 = v276;
            end;
        end;

        checkDungeonAct(character:GetAttribute("LocalDungeonCombat"), true);

        if v217 and (u266 and u268 > 0) then
            local math_max_ret2 = math.max(0, p119 - u268);

            if u266 == "bow1" and math_max_ret2 <= 0.16 then
                v207 = math_max_ret2;
                v206 = 1;
            elseif u266 == "bow2" and math_max_ret2 <= 0.18 then
                v207 = math_max_ret2;
                v206 = 2;
            elseif u266 == "bow3" and math_max_ret2 <= 0.24 then
                v207 = math_max_ret2;
                v206 = 3;
            elseif u266 == "special" and math_max_ret2 <= 0.44 then
                v207 = math_max_ret2;
                v206 = 3;
            end;
        elseif v212 and (u266 and u268 > 0) then
            local math_max_ret2 = math.max(0, p119 - u268);

            if (u266 == "hat1" or (u266 == "hat2" or u266 == "hat3")) and math_max_ret2 <= 0.34 then
                v220 = math_max_ret2 / 0.34 * 0.56;
                v189 = 0;
            end;
        end;
    end;

    local v277;

    if Zombie.CLOTHING.ChestId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v277 = 0;
    else
        local Attribute4 = character:GetAttribute("ChestId");
        v277 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    if v277 == 0 then
        v277 = 0;
    else
        local ChestId = Transmute.LOOK.ChestId;
        local v278;

        if ChestId then
            v278 = character:GetAttribute(ChestId);
        else
            v278 = nil;
        end;

        if typeof(v278) == "number" and v278 > 0 then
            v277 = v278;
        end;
    end;

    local v279;

    if Zombie.CLOTHING.AncesId and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v279 = 0;
    else
        local Attribute4 = character:GetAttribute("AncesId");
        v279 = typeof(Attribute4) ~= "number" and 0 or Attribute4;
    end;

    local Attribute4 = character:GetAttribute("TopianEmote");

    if typeof(Attribute4) ~= "string" or Attribute4 == "" then
        Attribute4 = nil;
    end;

    local v280;

    if Zombie.CLOTHING.TopianEmoteAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v280 = 0;
    else
        local Attribute5 = character:GetAttribute("TopianEmoteAt");
        v280 = typeof(Attribute5) ~= "number" and 0 or Attribute5;
    end;

    if Attribute4 == nil or (v280 <= 0 or (v280 < math.max(v172, v173) or (v154 ~= "Idle" or (v152 or (v245 or (v248 or v141 ~= nil)))))) then
        Attribute4 = nil;
    end;

    local v281 = not Attribute4 and 0 or math.max(0, p119 - v280);
    local v282 = nil;
    local v283 = nil;
    local v284 = nil;
    local v285 = nil;
    local v286;

    if Attribute4 == "dance" then
        local v287;

        if u118.danceEmoteAt == v280 then
            local math_clamp_ret2 = math.clamp(p119 - u118.danceUpdatedAt, 0, 0.1);
            u118.danceUpdatedAt = p119;
            v286, v287 = stepDance(u118, math_clamp_ret2, v265, v259, v143);
        else
            u118.danceEmoteAt = v280;
            u118.danceStep = Random.new((math.floor(v280 * 1000))):NextInteger(0, 3);
            u118.danceSub = 0;
            u118.danceTimer = 0;
            u118.danceLeg = 0;
            u118.danceLegTarget = 1;
            u118.danceArm1 = 0;
            u118.danceArm2 = 0;
            u118.danceFaceOffsetX = 0;
            u118.danceFaceOffsetY = 0;
            u118.danceUpdatedAt = p119;
            local v288 = v281 <= 0.15 and 0 or math.min(v281, 4);
            local math_floor_ret = math.floor(v288 / 0.016666666666666666);

            for i = 1, math_floor_ret do
                local _, _ = stepDance(u118, 0.016666666666666666, v265, v259, v143);
                local _ = i;
            end;

            v286, v287 = stepDance(u118, v288 - math_floor_ret * 0.016666666666666666, v265, v259, v143);
        end;

        u223 = v287 or u223;

        if v286 then
            if v229 ~= nil then
                v286 = v229;
            end;
        else
            v286 = v229;
        end;

        v282 = u118.danceArm2;
        v283 = u118.danceArm1;
        v284 = u118.danceLeg;

        if u118.danceFaceOffsetX ~= 0 or u118.danceFaceOffsetY ~= 0 then
            v285 = Vector2.new(u118.danceFaceOffsetX, u118.danceFaceOffsetY);
        end;
    else
        u118.danceEmoteAt = 0;
        v286 = v229;
    end;

    local v289 = Attribute4 == "fp" and (TopianRig.FACEPALM_SLAP_TIME <= v281 and 19 or 17) or v286;

    if v141 and (v141.face and (v289 == nil and not v245)) then
        v289 = v141.face;
    end;

    local v290;

    if v289 == nil then
        v290 = not (v245 or v248) and ((v154 == "Idle" or v154 == "Walk") and true or v154 == "Sit");
    else
        v290 = false;
    end;

    local Attribute5 = character:GetAttribute("TopianEmotion");
    local v291;

    if typeof(Attribute5) == "number" then
        v291 = not (v245 or v248);

        if v291 then
            local v292;

            if Zombie.CLOTHING.TopianEmotionUntil and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                v292 = 0;
            else
                local Attribute6 = character:GetAttribute("TopianEmotionUntil");
                v292 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
            end;

            v291 = p119 < v292;
        end;
    else
        v291 = false;
    end;

    if v291 and Attribute5 > 0 then
        v289 = ChatEmotions.FaceCell(Attribute5);
    end;

    local v293 = not (v291 or (v245 or v248));

    if v293 then
        if v289 == nil then
            v293 = not p121;

            if v293 then
                local v294;

                if Zombie.CLOTHING.TopianTalkingUntil and character:GetAttribute(Zombie.ATTRIBUTE) == true then
                    v294 = 0;
                else
                    local Attribute6 = character:GetAttribute("TopianTalkingUntil");
                    v294 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
                end;

                v293 = p119 < v294;
            end;
        else
            v293 = false;
        end;
    end;

    local v295;

    if v293 then
        v295 = ItemEffects.TalkColumn(p119);
    else
        v295 = nil;
    end;

    local v296 = not (v245 or v248);

    if v296 then
        if (v154 == "Idle" or v154 == "Walk") and v289 == nil then
            v296 = not v293 and (p119 - u118.blinkOrigin) % 3.8 >= 3.68;
        else
            v296 = false;
        end;
    end;

    local v297 = v152 and not (v245 or (v248 or (v289 ~= nil or v293))) and true or v296;
    local v298;

    if Zombie.CLOTHING.TopianAirJumpAt and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v298 = 0;
    else
        local Attribute6 = character:GetAttribute("TopianAirJumpAt");
        v298 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
    end;

    local v299 = character:GetAttribute(Zombie.ATTRIBUTE) == true;
    local v300;

    if v299 then
        v300 = zombieLook(character);
    else
        v300 = nil;
    end;

    local v301 = character:GetAttribute("PlaymodIrradiated") == true;
    local v302 = 0;
    local v303 = 0;
    local v304 = TopianRig.WingFor(v259);

    if v304 and v304.anim == "loop" then
        u118.wingBackId = v259;
        u118.wingUpdatedAt = p119;
        u118.wingAirJumpAt = v298;
        local idle = v304.idle;

        if idle then
            local v305 = v304.idlePeriod or 0;
            v303 = v259 * 4;

            if (v154 == "Jump" or v154 == "Fall") and v304.air then
                idle = v304.air;
                v305 = v304.airPeriod or 0;
                v303 = v259 * 4 + 1;
            end;

            if v154 == "Fall" and v304.fall then
                idle = v304.fall;
                v305 = v304.fallPeriod or 0;
                v303 = v259 * 4 + 2;
            end;

            v302 = wingTimelineFrame(u118, p119, v303, idle, v305);
        else
            v302 = math.floor(p119 * v304.fps) % v304.frames;
        end;
    elseif v304 and v304.anim ~= "phainon" then
        v302 = legendaryWingFrame(u118, p119, v154, lastState, v259, v298, v304.frames - 1);

        if v304.idle and (v302 == v304.frames - 1 and (v154 ~= "Jump" and v154 ~= "Fall")) then
            v303 = v259 * 4 + 3;
            v302 = wingTimelineFrame(u118, p119, v303, v304.idle, v304.idlePeriod or 0);
        end;
    else
        u118.wingBackId = v259;
        u118.wingUpdatedAt = p119;
        u118.wingAirJumpAt = v298;
    end;

    if v303 == 0 then
        u118.wingTimeline = 0;
    end;

    local v306 = p119 - v172;
    local v307 = {
        Hat = v257,
        Shirt = v253,
        Pants = v255,
        Feet = v143,
        FaceItem = v264,
        Hand = v265,
        Back = v259,
        Hair = v262,
        Chest = v277,
        Ances = v279
    };

    if v214 then
        if u266 == nil or u268 <= 0 then
            v214 = false;
        elseif (u266 == "scythe1" or (u266 == "scythe2" or u266 == "scythe3")) and p119 - u268 <= 0.3 then
            v214 = true;
        elseif u266 == "special" then
            v214 = p119 - u268 <= 0.5;
        else
            v214 = false;
        end;
    end;

    local v308 = not (v178 or (v172 <= 0 or (v306 < 0 or v306 >= ItemEffectsConfig.PUNCH_TIME))) and true or v214;
    local v309;

    if override then
        v309 = override.vx;
    else
        local velocity = u118.velocity;

        if velocity then
            v309 = velocity.X;
        elseif Zombie.CLOTHING.TopianMoveX and character:GetAttribute(Zombie.ATTRIBUTE) == true then
            v309 = 0;
        else
            local Attribute6 = character:GetAttribute("TopianMoveX");
            v309 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
        end;
    end;

    local v310 = v309 / TopianRig.PIXEL_SIZE;
    local v311 = -v158;
    local v312;

    if override then
        v312 = override.flying == true;
    else
        v312 = character:GetAttribute("TopianFlying") == true;
    end;

    local v313;

    if v154 == "Walk" then
        if math.abs(v310) <= 0.1 then
            v313 = u223 * 100;
        else
            v313 = v310;
        end;

        if not v312 then
            v311 = 0;
        end;
    else
        v313 = v310;
    end;

    if v154 == "Idle" or v154 == "Sit" then
        v311 = 0;
        v313 = 0;
    end;

    if not v312 then
        local v314 = v154 == "Jump" and v311 >= -0.1 and -100 or v311;
        v311 = v154 == "Fall" and v314 <= 0.1 and 100 or v314;
    end;

    local v315;

    if Zombie.CLOTHING.TopianLocalAirJumpSeq and character:GetAttribute(Zombie.ATTRIBUTE) == true then
        v315 = 0;
    else
        local Attribute6 = character:GetAttribute("TopianLocalAirJumpSeq");
        v315 = typeof(Attribute6) ~= "number" and 0 or Attribute6;
    end;

    local v316;

    if u118.xmlLocalAirJumpSeq == nil or v315 == u118.xmlLocalAirJumpSeq then
        v316 = false;
    else
        u118.xmlLocalAirJumpClock = os.clock();
        v316 = true;
    end;

    u118.xmlLocalAirJumpSeq = v315;

    if u118.xmlAirJumpAt ~= nil and u118.xmlAirJumpAt < v298 then
        v316 = os.clock() - (u118.xmlLocalAirJumpClock or -10) > 0.35 and true or v316;
    end;

    u118.xmlAirJumpAt = v298;

    if v316 then
        u118.xmlAirJumpCount = (u118.xmlAirJumpCount or 0) + 1;
    elseif v159 then
        u118.xmlAirJumpCount = 0;
    end;

    local v317;

    if character:GetAttribute("ItemTransformed") == true and v307.Back ~= nil then
        v317 = MoveCommand.MORPH_FLIGHT_BACKS[v307.Back] == true;
    else
        v317 = false;
    end;

    local v318;

    if v154 == "Jump" and (u118.xmlLastState ~= nil and u118.xmlLastState ~= "Jump") then
        v318 = u118.xmlLastState ~= "Fall";
    else
        v318 = false;
    end;

    u118.xmlLastState = v154;
    local Attribute6 = character:GetAttribute("FireflyForm");
    local v319 = nil;

    if Attribute6 == "Firefly" and not v208 then
        v319 = v152 and "Bed" or (v154 == "Sit" and (v151 == 218 or (v151 == 1450 or (v151 == 3426 or (v151 == 4418 or v151 == 4962)))) and "Chair" or v319);
    end;

    if FireflySwordLevels.IsSword(character:GetAttribute("HandId")) and (Attribute6 ~= nil and not (v245 or (v299 or (v129 or (v141 or v319 == nil and (v152 or v154 == "Sit")))))) and (u215 and (u266 ~= "downed" or p119 - u268 >= 20) or not (v208 or (v150 or (v317 or (v253 == 10048 or (v264 == 4260 or v264 == 4288)))))) then
        local v320;

        if lastRenderPosition then
            local math_abs_ret = math.abs(p120.X - lastRenderPosition.X);
            v320 = math.min(1.5, math_abs_ret);
        else
            v320 = 0;
        end;

        if character:GetAttribute("TopianPortalWalk") == true then
            v320 = math_max_ret * u2;
        end;

        local v321;

        if v128 then
            v321 = nil;
        else
            v321 = v320 / TopianRig.PIXEL_SIZE;
        end;

        local v322;

        if u215 then
            v322 = u268;
        else
            v322 = nil;
        end;

        local v323 = FireflySwordAnimator.Update(u118.firefly, rig, character, p119, v154, u223, v310, v158, v312 or v132, v316, v308, v172, v180, v321, v265, v319, (p121 == true or Attribute4 ~= nil) and true or (v248 or v293), v322, u266, u267);
        u118.firefly = v323;

        if v323.active then
            v265 = 0;
            v307.Hand = 0;
            v189 = 0;
            v183 = false;

            if v323.body then
                for i in v307 do
                    v307[i] = 0;
                end;

                v253 = 0;
                v255 = 0;
                v257 = 0;
                v259 = 0;
                v143 = 0;
                v262 = 0;
                v264 = 0;
                v277 = 0;
                v279 = 0;

                if v149 ~= 0 then
                    Vector3_new_ret = Vector3.new(Vector3_new_ret.X, rig.scaleLift, Vector3_new_ret.Z);
                    rig.gui.StudsOffsetWorldSpace = Vector3_new_ret;
                end;
            end;
        end;
    elseif u118.firefly then
        FireflySwordAnimator.Destroy(u118.firefly);
        u118.firefly = nil;
    end;

    if v143 == Glitchboard.ITEM and not (v245 or (v299 or v154 == "Sit")) then
        local v324 = u118.board or GlitchboardFx.new(p119, u223, p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0));
        u118.board = v324;
        Glitchboard.Step(v324.motion, p119, v154, u223, v310, v318, v316, GuiService.ReducedMotionEnabled);
    elseif u118.board then
        GlitchboardFx.Clear(u118.board);
        u118.board = nil;
    end;

    if v259 == PhainonWings.ITEM and not v245 then
        local v325 = u118.phainon or PhainonWingsFx.new(p119);
        u118.phainon = v325;
        v302 = PhainonWings.Step(v325.motion, p119, v154, v318, v316);
    elseif u118.phainon then
        PhainonWingsFx.Clear(u118.phainon);
        u118.phainon = nil;
    end;

    local v326;

    if v245 then
        v326 = "DIE";
    elseif v152 then
        v326 = "SLEEP";
    elseif v316 then
        v326 = (u118.xmlAirJumpCount or 0) >= 2 and "JUMPTRIPLE" or "JUMPDOUBLE";
    else
        v326 = v318 and "JUMPSTART" or (v180 and "BUILD" or (v308 and "PUNCH" or (Attribute4 == "dance" and "DANCE" or (v154 == "Jump" and "JUMP" or (v154 == "Fall" and "FALL" or (v154 == "Walk" and "WALK" or "IDLE"))))));
    end;

    local v327;

    if v299 and not v245 then
        v327 = Zombie.TINT;
    else
        v327 = nil;
    end;

    local v328, v329 = TileBreaks.At(Attribute, u118.breakSeenAt);

    if v328 and v329 then
        u118.breakSeenAt = v329;

        if v172 > 0 and v172 - 0.25 <= v329 then
            u118.brokenSeq = u118.brokenSeq + 1;
            local v330 = (v328 - p120 - Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0)) / TopianRig.PIXEL_SIZE;
            u118.brokenPx = Vector2.new(v330.X, -v330.Y);
        end;
    end;

    local Update = ItemRenderer.Update;
    local xmlAvatar = u118.xmlAvatar;
    local v331 = {
        now = p119,
        dt = 0,
        onGround = v159 or v154 == "Sit",
        vx = v313,
        vy = v311,
        facing = u223,
        action = v326,
        punching = v308,
        building = v180,
        sitting = v154 == "Sit",
        sleeping = v152,
        dancing = Attribute4 == "dance"
    };
    local v332;

    if v299 then
        v332 = not v245;
    else
        v332 = v299;
    end;

    v331.zombie = v332;
    v331.dead = v245;
    v331.invisible = not rig.gui.Enabled;
    v331.underWater = v154 == "Swim";
    local v333;

    if v150 == nil then
        v333 = false;
    else
        v333 = v150.arms == "board";
    end;

    v331.surfing = v333;
    v331.holdingJump = v154 == "Jump";
    v331.flying = v312;
    v331.transformed = v317;
    v331.headOnly = false;
    v331.slots = v307;
    local v334;

    if v214 then
        v334 = Vector2.new(u267 * 72, 0);
    else
        v334 = Vector2_new_ret2;
    end;

    v331.targetPx = v334;
    v331.worldPos = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0);

    if typeof(v224) ~= "Vector3" then
        v224 = nil;
    end;

    v331.targetWorld = v224;
    v331.handPx = rig.handPx;
    v331.backHandPx = rig.backHandPx;
    v331.frontPivotPx = rig.frontPivotPx;
    v331.backPivotPx = rig.backPivotPx;
    v331.armAngle = rig.armAngles.X;
    v331.backArmAngle = rig.armAngles.Y;
    v331.frontArmShown = rig.frontArmShown;
    v331.backArmShown = rig.backArmShown;
    v331.backArmZ = rig.backArmZ;
    v331.torsoY = rig.torsoY;
    v331.footY = 0;
    local v335;

    if v214 then
        v335 = u268;
    else
        v335 = v172;
    end;

    v331.punchAt = v335;
    v331.punchSeq = 0;
    v331.brokenSeq = u118.brokenSeq;
    v331.brokenPx = u118.brokenPx;
    local v336 = Update(xmlAvatar, v331, v327);

    if u118.firefly and u118.firefly.active then
        FireflySwordAnimator.Override(u118.firefly, v336);
    end;

    if v336.options.shouldHover and (v154 ~= "Sit" and (not v150 or v150.hover <= 0)) and character:GetAttribute("TopianRespawning") ~= true then
        local v337 = v149 + (5 - math.sin(p119 % 1 * 2 * 3.141592653589793) * 2);
        Vector3_new_ret = Vector3.new(Vector2_zero.X, Vector2_zero.Y + v337 * TopianRig.PIXEL_SIZE + rig.scaleLift, rig.gui.StudsOffsetWorldSpace.Z);

        if rig.gui.StudsOffsetWorldSpace ~= Vector3_new_ret then
            rig.gui.StudsOffsetWorldSpace = Vector3_new_ret;
        end;
    end;

    u118.userNameOffset = v336.options.userNameOffset + (not (v150 and v150.nameLift) and 0 or v150.nameLift) + (v257 == 11466 and 16 or 0);

    if u118.phainon and not v336.options.hideAvatar then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v338 = not workspace_CurrentCamera and 1 or PhainonWings.Fit(workspace_CurrentCamera.ViewportSize);
        local userNameOffset = u118.userNameOffset;
        local math_round_ret = math.round(49 * v338 * rig.scale);
        u118.userNameOffset = math.max(userNameOffset, math_round_ret);
    end;

    if Attribute4 == "dance" and (not v291 and (v336.active and (v336.transforms.face and v336.transforms.face > 0))) then
        v289 = v336.transforms.face;
    end;

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(character);
    local v339;

    if Players.LocalPlayer then
        v339 = WorldNames.Folder(Players.LocalPlayer);
    else
        v339 = nil;
    end;

    local v340;

    if v339 then
        v340 = v339:GetAttribute("OwnerUserId");
    else
        v340 = nil;
    end;

    local v341;

    if PlayerFromCharacter == nil or (typeof(v340) ~= "number" or v340 == 0) then
        v341 = false;
    else
        v341 = PlayerFromCharacter.UserId == v340;
    end;

    local Update2 = ItemEffects.Update;
    local effects = u118.effects;
    local v342 = {
        now = p119,
        state = v154,
        facing = u223,
        velX = v310,
        velY = v158
    };
    local v343;

    if v154 == "Walk" and not v147 then
        if v150 and v150.halfLegs then
            v343 = u118.rideDistance / 12.8;
        else
            v343 = u118.walkDistance / 6.4;
        end;
    else
        v343 = nil;
    end;

    v342.walkPhase = v343;
    v342.slots = v307;
    v342.punching = v308;
    v342.punchType = v174;
    v342.actionFace = v289;
    v342.neutralFace = v290;
    v342.talking = v293;
    v342.emoting = v291;
    v342.dancing = Attribute4 == "dance";
    v342.airJumpAt = v298;
    v342.dead = v245;
    v342.visible = rig.gui.Enabled;
    v342.customWing = v304 ~= nil;
    v342.center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0);
    v342.handSpot = rig.handPx;
    v342.backHandSpot = rig.backHandPx;
    v342.handDir = rig.handDir;
    v342.armAngle = rig.armAngles.X;
    v342.backArmAngle = rig.armAngles.Y;
    v342.killedAt = v246;
    v342.respawnedAt = v227;
    v342.deathCause = character:GetAttribute("TopianDeathCause");
    v342.irradiated = v301;
    v342.isWorldOwner = v341;
    local v344, v345 = Update2(effects, v342);

    if u118.effects.jumped and (v259 == ItemEffectsConfig.SHADOW_CLONE.back and rig.gui.Enabled) then
        rig:AddShadowClone(p119);
    end;

    rig:UpdateShadowClones(p119);

    if rig.gui.Enabled then
        if u118.effects.jumped and (character ~= (Players.LocalPlayer and Players.LocalPlayer.Character) and (not u118.effects.airJumped or v259 ~= ExscWings.ITEM)) then
            GameAudio.Play(GameAudio.JumpCue(character, false, u118.effects.airJumped), p120);
        end;

        if u118.effects.splashed then
            GameAudio.Play("Splash", p120);
        end;
    end;

    local math_clamp_ret2 = math.clamp(p119 - u118.rideUpdatedAt, 0, 0.1);
    u118.rideUpdatedAt = p119;
    local v346 = 0;
    local v347 = -7;
    local v348 = 900;
    local v349 = v299 and not v245 and ((v154 == "Idle" or (v154 == "Walk" or v154 == "Jump")) and true or v154 == "Fall");

    if v349 then
        v346 = -90 - 10 * ((not v344.legFront or v154 ~= "Walk") and 0 or v344.legFront);
        v347 = -80 - 10 * ((not v344.legBack or v154 ~= "Walk") and 0 or v344.legBack);
        v348 = 300;
    elseif u118.board and u118.board.motion.airborne then
        local tuck = u118.board.motion.tuck;
        v346 = 49 + 42 * tuck;
        v347 = -52 - 35 * tuck;
        v348 = 420;
    elseif v150 and (v150.arms == "horse" and (v154 == "Walk" or v154 == "Idle")) then
        v346 = (((not v344.legFront or v154 ~= "Walk") and 0 or v344.legFront) + 1) * 10 - 45;
        v347 = v346;
    elseif v150 and (v150.arms and v154 == "Walk") then
        local v350 = u23[v150.arms];
        v346 = v350.front;
        v347 = v350.back;
        v348 = v350.rate;
    elseif math.abs(u118.rideFront - 0) <= 20 and math.abs(u118.rideBack - -7) <= 20 then
        v348 = 100;
    end;

    u118.rideFront = turnBy(u118.rideFront, v346, v348 * math_clamp_ret2);
    u118.rideBack = turnBy(u118.rideBack, v347, v348 * math_clamp_ret2);
    local v351;

    if v349 or v150 and v150.arms or (u118.rideFront ~= 0 or u118.rideBack ~= -7) then
        v351 = Vector2.new(u118.rideFront, u118.rideBack);
    else
        v351 = nil;
    end;

    local v352;

    if v150 == nil or v150.wheel ~= "pulse" then
        v352 = false;
    else
        v352 = math.sin(p119 * 1000 % 300 / 300 * 2 * 3.141592653589793) > 0;
    end;

    local v353 = v189 <= 0 and 0 or math.floor(p119 * 24) % 120;
    local v354, v355;

    if v141 and not (v183 or (v189 ~= 0 or (v180 or (v245 or Attribute4 ~= nil)))) then
        v354 = v141.arm;
        v355 = v141.back;

        if v141.legs and (v154 == "Idle" and v230 == nil) then
            v230 = v141.legs;
        end;
    else
        v354 = nil;
        v355 = nil;
    end;

    if v206 ~= nil and (not v245 and Attribute4 == nil) then
        local v356, v357;

        if v222 then
            v356 = math.abs(v222.X);
            v357 = v222.Y;
        else
            v356 = 1;
            v357 = 0;
        end;

        local math_atan2_ret = math.atan2(v356, v357);
        local v358 = -math.deg(math_atan2_ret);
        v354 = math.round(v358);
        v355 = v354 + ({ 2, 16, 30, 44 })[math.clamp(v206, 0, 3) + 1];
    end;

    local v359 = ((((string.format("%s:%d:%d:%d:%d:%d:%d:%d:%d:%d:%d:%d:%d", v154, u223, v155, v189, v252, v253, v255, v257, v259, v143, v262, v264, v265) .. ":rs" .. (Attribute3 == nil and "" or tostring(Attribute3))) .. ":" .. v156 .. ":" .. (v289 or 0) .. ":" .. (v295 or 0) .. ":" .. tostring(v297)) .. ":" .. tostring(v245) .. ":" .. (not v245 and 0 or math.floor(v247 / 15)) .. ":" .. tostring(v248) .. ":" .. math.floor(v251 * 8)) .. ":" .. tostring(v302) .. ":" .. tostring(v183) .. ":" .. tostring(v184)) .. ":" .. tostring(p122) .. ":" .. tostring(p123);

    if v230 then
        v359 = v359 .. ":legs" .. v230.X .. "," .. v230.Y;
    end;

    if v152 then
        v359 = v359 .. ":lie" .. u223;
    end;

    if v354 then
        v359 = v359 .. ":hold" .. math.round(v354) .. "," .. math.round(v355 or 0);
    end;

    if v141 and v141.crown then
        v359 = v359 .. ":crownRod";
    end;

    local Attribute7 = character:GetAttribute("PlaymodTint");

    if typeof(Attribute7) ~= "Color3" then
        Attribute7 = nil;
    end;

    if StaffVisibility.GhostCharacter(character) or Rings.Worn(character, Rings.ONE) then
        Attribute7 = StaffVisibility.GHOST_TINT;
    end;

    if Attribute7 then
        v359 = v359 .. ":" .. Attribute7:ToHex();
    end;

    local Attribute8 = character:GetAttribute("HairColor");

    if typeof(Attribute8) ~= "Color3" then
        Attribute8 = nil;
    end;

    local Attribute9 = character:GetAttribute("EyeColor");

    if typeof(Attribute9) ~= "Color3" then
        Attribute9 = nil;
    end;

    if Attribute8 or Attribute9 then
        v359 = v359 .. ":c" .. (not Attribute8 and "" or Attribute8:ToHex()) .. "," .. (not Attribute9 and "" or Attribute9:ToHex());
    end;

    if v300 then
        v359 = v359 .. ":z" .. v300.Shirt .. "," .. v300.Hat .. "," .. v300.Back .. "," .. v300.Feet .. "," .. v300.Hair .. "," .. v300.FaceItem .. "," .. v300.Hand .. "," .. v300.Chest;
    end;

    local v360 = (v359 .. ":" .. math.round(u118.armAirFront) .. ":" .. math.round(u118.armAirBack) .. ":" .. math.round(v171 * 30)) .. ":" .. v277 .. ":" .. v279 .. ":" .. v344.key .. ":" .. tostring(v133);

    if Attribute4 == "dance" then
        v360 = v360 .. ":dance:" .. math.round(u118.danceArm1) .. "," .. math.round(u118.danceArm2) .. "," .. math.round(u118.danceLeg * 10) .. "," .. math.round(u118.danceFaceOffsetX * 10) .. "," .. math.round(u118.danceFaceOffsetY * 10);
    elseif Attribute4 then
        v360 = v360 .. ":" .. Attribute4 .. ":" .. math.floor(v281 * (Attribute4 == "fp" and 60 or 20));
    end;

    if v154 == "Sit" then
        v360 = v360 .. ":" .. v151 .. ":" .. Vector2_zero.X .. ":" .. Vector2_zero.Y;
    end;

    if v351 then
        v360 = v360 .. ":ride" .. math.round(v351.X) .. "," .. math.round(v351.Y);
    end;

    if v352 then
        v360 = v360 .. ":pulse";
    end;

    if u118.board then
        local motion = u118.board.motion;
        v360 = v360 .. ":gb" .. motion.frame .. "," .. motion.tilt .. "," .. math.round(motion.tuck * 2);
    end;

    if v154 == "Swim" then
        v360 = v360 .. ":" .. math.floor(u118.swimAngle / 3);
    end;

    if v233 then
        v360 = v360 .. ":" .. math.floor(u118.iceFront / 3) .. ":" .. math.floor(u118.iceBack / 3);
    end;

    if v183 then
        v360 = v360 .. ":" .. Vector2_new_ret2.X .. ":" .. Vector2_new_ret2.Y .. ":" .. (v185 or -1) .. ":" .. (v186 or -1) .. ":" .. (v187 or -1) .. ":" .. (v188 or -1);
    end;

    if v189 > 0 then
        if Vector2_new_ret2.Magnitude > 42 and PetCompanion.Of(character) == 17112 then
            Vector2_new_ret2 = Vector2_new_ret2.Unit * 42;
        end;

        v360 = v360 .. ":" .. Vector2_new_ret2.X .. ":" .. Vector2_new_ret2.Y .. ":" .. tostring(v180) .. ":" .. v353;
    end;

    local v361 = (v191 or v196) and (math.floor(p119 * 30) % 2 == 0 and 1 or -1) or 0;

    if v196 then
        v360 = v360 .. ":nc" .. math.floor(v196 * 12) .. ":" .. v361;
    end;

    if v197 then
        v360 = v360 .. ":np" .. math.floor(v197 * 60) .. ":" .. Vector2_new_ret2.X .. ":" .. Vector2_new_ret2.Y .. ":" .. v174 .. ":" .. tostring(v198);
    end;

    if v191 then
        v360 = v360 .. ":cc" .. math.floor(v191 * 12) .. ":" .. v361 .. ":" .. math.floor(u118.cosmicSpin / 8);
    end;

    if v192 then
        v360 = v360 .. ":cp" .. math.floor(v192 * 60) .. ":" .. Vector2_new_ret2.X .. ":" .. Vector2_new_ret2.Y .. ":" .. v174 .. ":" .. tostring(v193);
    end;

    if v220 then
        v360 = v360 .. ":ht" .. math.floor(v220 * 60) .. ":" .. Vector2_new_ret2.X .. ":" .. Vector2_new_ret2.Y;
    end;

    local v362 = v201 == nil and 0 or math.sin(p119 * 55) * 5;

    if v201 ~= nil or v203 then
        v360 = v360 .. ":rf" .. (v201 or -1) .. ":" .. math.round(v362) .. ":" .. tostring(v203);
    end;

    if v336.active then
        local transforms = v336.transforms;
        local options = v336.options;
        v360 = v360 .. ":xml" .. (options.hideAvatar and "H" or "") .. ":" .. (options.clothingOffsetFromShoes or 0) .. ":" .. (transforms.face or 0) .. ":" .. (transforms.arm1Target and "T" or (not transforms.arm1Angle and "" or math.round(transforms.arm1Angle))) .. ":" .. (transforms.arm2Target and "T" or (not transforms.arm2Angle and "" or math.round(transforms.arm2Angle)));

        if transforms.arm1Target or transforms.arm2Target then
            v360 = v360 .. ":" .. Vector2_new_ret2.X .. "," .. Vector2_new_ret2.Y;
        end;
    end;

    if v208 then
        v360 = v360 .. ":dg" .. math.floor(p119 * 60);
    end;

    if v360 ~= u118.lastPose then
        u118.lastPose = v360;
        rig:SetSkinColor(v252);
        rig:SetRoleSkin(Attribute3);
        rig:EquipShirt(0);
        rig:EquipPants(0);
        rig:EquipHat(0);
        rig:EquipBack(0);
        rig:EquipFeet(0);
        rig:EquipHair(0);
        rig:EquipFaceItem(0);
        rig:EquipHand(0);
        rig:EquipChest(0);
        rig:EquipAnces(0);

        if v300 then
            rig:EquipShirt(v300.Shirt);
            rig:EquipHat(v300.Hat);
            rig:EquipBack(v300.Back);
            rig:EquipFeet(v300.Feet);
            rig:EquipHair(v300.Hair);
            rig:EquipFaceItem(v300.FaceItem);
            rig:EquipHand(bigPet(v300.Hand) and 0 or v300.Hand);
            rig:EquipChest(v300.Chest);
        else
            rig:EquipShirt(v253);
            rig:EquipPants(v255);
            rig:EquipHat(v212 and not HatFx.IsHat(v257) and 0 or v257);
            rig:EquipBack(v259);
            rig:EquipFeet(v143);
            rig:EquipHair(v262);
            rig:EquipFaceItem(v264);
            rig:EquipHand(bigPet(v265) and 0 or v265);
            rig:EquipChest(v277);
            rig:EquipAnces(v279);
        end;

        local v363 = nil;

        if v208 and not (v152 or (v154 == "Sit" or u118.firefly and u118.firefly.active)) then
            v189 = 0;
            local math_sin_ret = math.sin(p119 * 3.8);
            local v364 = (v155 - 1) * 2 * 3.141592653589793 / TopianRig.WALK_PHASES;
            local v365 = v154 ~= "Walk" and 0 or math.sin(v364) * 20;
            local v366 = v154 ~= "Walk" and 0 or math.sin(v364) * 7;
            v363 = not (v217 or v216) and {
                bladeOffset = 55,
                leanPx = 0,
                lift = 0,
                lunge = 0,
                footFront = 0,
                footBack = 0,
                blink = false,
                swordAngle = -50 + math_sin_ret * 3 + v366,
                offAngle = 18 - math_sin_ret * 2 + v365
            } or v363;
            local v367 = u266;
            local v368 = u267;
            local v369 = u268;

            if v367 and v369 > 0 then
                local math_max_ret2 = math.max(0, p119 - v369);

                local function lerp(p370: number, p371: number, p372: number) -- Line: 1694
                    return p370 + (p371 - p370) * math.clamp(p372, 0, 1);
                end;

                local function easeOut(p373: number) -- Line: 1697
                    local math_clamp_ret3 = math.clamp(p373, 0, 1);

                    return 1 - (1 - math_clamp_ret3) * (1 - math_clamp_ret3) * (1 - math_clamp_ret3);
                end;

                if v367 == "downed" and math_max_ret2 < 20 then
                    v245 = true;
                    v363 = nil;
                elseif v367 == "bow1" and math_max_ret2 <= 0.24 then
                    local v374 = math_max_ret2 / 0.24;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    local v375 = v374 <= 0.55 and 0 or easeOut((v374 - 0.55) / 0.45);
                    v363 = {
                        lift = 0,
                        lunge = 0,
                        footFront = 1,
                        footBack = 0,
                        hideBlade = true,
                        swordAngle = lerp(-62, -32, v375),
                        offAngle = lerp(-92, -74, v375),
                        leanPx = v374 < 0.55 and 1 or 0
                    };
                    v289 = 1;
                elseif v367 == "bow2" and math_max_ret2 <= 0.26 then
                    local v376 = math_max_ret2 / 0.26;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    local v377 = v376 <= 0.55 and 0 or easeOut((v376 - 0.55) / 0.45);
                    v363 = {
                        leanPx = 1,
                        lunge = 0,
                        footFront = 1,
                        footBack = 1,
                        hideBlade = true,
                        swordAngle = lerp(-52, -26, v377),
                        offAngle = lerp(-102, -80, v377),
                        lift = math.sin(v376 * 3.141592653589793) * 2.5
                    };
                    v289 = 1;
                elseif v367 == "bow3" and math_max_ret2 <= 0.36 then
                    local v378 = math_max_ret2 / 0.36;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v289 = 1;

                    if v378 < 0.45 then
                        local v379 = easeOut(v378 / 0.45);
                        v363 = {
                            leanPx = -1,
                            lunge = 0,
                            footFront = 1,
                            footBack = 2,
                            hideBlade = true,
                            swordAngle = lerp(-68, -42, v379),
                            offAngle = lerp(-86, -98, v379),
                            lift = v379 * 4
                        };
                    else
                        local v380 = easeOut((v378 - 0.45) / 0.55);
                        v363 = {
                            lunge = 0,
                            footFront = 0,
                            footBack = 1,
                            hideBlade = true,
                            swordAngle = lerp(-42, -18, v380),
                            offAngle = lerp(-98, -72, v380)
                        };
                        local v381 = lerp(-2, 0, v380);
                        v363.leanPx = math.round(v381);
                        v363.lift = (1 - v380) * 4;
                    end;
                elseif (v367 == "hat1" or (v367 == "hat2" or v367 == "hat3")) and math_max_ret2 <= 0.32 then
                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    local v382 = math_max_ret2 / 0.32;
                    local v383 = v367 ~= "hat3" and 0 or math.sin(v382 * 3.141592653589793) * 3.5;
                    v363 = {
                        lunge = 0,
                        footFront = 1,
                        footBack = 0,
                        hideBlade = true,
                        swordAngle = lerp(-85, -35, (easeOut(v382))),
                        offAngle = lerp(24, -18, v382),
                        leanPx = v382 < 0.5 and 2 or 0,
                        lift = v383
                    };
                    v289 = 1;
                elseif (v367 == "scepter1" or (v367 == "scepter2" or v367 == "scepter3")) and math_max_ret2 <= 0.32 then
                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v289 = 1;
                    local v384 = math_max_ret2 / 0.32;
                    local v385;

                    if v367 == "scepter3" then
                        v385 = lerp(-148, -82, (easeOut(v384)));
                    elseif v367 == "scepter2" then
                        v385 = lerp(-112, -78, (easeOut(v384)));
                    else
                        v385 = lerp(-98, -72, (easeOut(v384)));
                    end;

                    v363 = {
                        lunge = 0,
                        footFront = 1,
                        footBack = 0,
                        hideBlade = true,
                        swordAngle = lerp(28, 10, v384),
                        offAngle = v385,
                        leanPx = v384 < 0.5 and 2 or 0,
                        lift = v367 ~= "scepter3" and 0 or math.sin(v384 * 3.141592653589793) * 3.5
                    };
                elseif (v367 == "scythe1" or (v367 == "scythe2" or v367 == "scythe3")) and math_max_ret2 <= 0.3 then
                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    local v386 = math_max_ret2 / 0.3;
                    v363 = {
                        lunge = 0,
                        footFront = 1,
                        footBack = 1,
                        hideBlade = true,
                        swordAngle = lerp(-40, 38, (easeOut(v386))),
                        offAngle = lerp(-120, -45, (easeOut(v386))),
                        leanPx = v386 < 0.55 and 2 or 0,
                        lift = v367 ~= "scythe3" and 0 or math.sin(v386 * 3.141592653589793) * 4
                    };
                    v289 = 1;
                elseif v367 == "special" and math_max_ret2 <= 0.58 then
                    local v387 = math_max_ret2 / 0.58;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    local v388 = math.min(1, v387 / 0.75) * 3.141592653589793;
                    local math_sin_ret2 = math.sin(v388);
                    v363 = {
                        leanPx = 0,
                        lunge = 0,
                        footFront = 2,
                        footBack = 2,
                        hideBlade = true,
                        swordAngle = lerp(-150, -110, v387),
                        offAngle = lerp(-132, -96, v387),
                        lift = 6.5 * math_sin_ret2
                    };
                    v289 = 1;
                elseif v367 == "slash1" and math_max_ret2 <= 0.28 then
                    local v389 = math_max_ret2 / 0.28;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v289 = 1;

                    if v389 < 0.22 then
                        local v390 = easeOut(v389 / 0.22);
                        v363 = {
                            lift = 0,
                            footBack = 0,
                            swordAngle = lerp(-50, -165, v390),
                            offAngle = lerp(18, -36, v390),
                            bladeOffset = lerp(55, 90, v390),
                            leanPx = lerp(0, -1, v390),
                            lunge = lerp(0, -1, v390),
                            footFront = math.round(v390 * 2)
                        };
                    elseif v389 < 0.56 then
                        local v391 = easeOut((v389 - 0.22) / 0.34);
                        v363 = {
                            lift = 0,
                            footFront = 0,
                            swordAngle = lerp(-165, -22, v391),
                            offAngle = lerp(-36, 48, v391),
                            bladeOffset = lerp(90, 82, v391),
                            leanPx = lerp(-1, 2, v391),
                            lunge = lerp(-1, 3, v391),
                            footBack = math.round(v391 * 2)
                        };
                    else
                        local v392 = easeOut((v389 - 0.56) / 0.44);
                        v363 = {
                            lift = 0,
                            footFront = 0,
                            footBack = 0,
                            swordAngle = lerp(-22, -50, v392),
                            offAngle = lerp(48, 18, v392),
                            bladeOffset = lerp(82, 55, v392),
                            leanPx = lerp(2, 0, v392),
                            lunge = lerp(3, 0, v392)
                        };
                    end;
                elseif v367 == "slash2" and math_max_ret2 <= 0.28 then
                    local v393 = math_max_ret2 / 0.28;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v289 = 1;

                    if v393 < 0.2 then
                        local v394 = easeOut(v393 / 0.2);
                        v363 = {
                            footFront = 0,
                            footBack = 1,
                            swordAngle = lerp(-50, -10, v394),
                            offAngle = lerp(18, -28, v394),
                            bladeOffset = lerp(55, 86, v394),
                            leanPx = lerp(0, 1, v394),
                            lift = -1 * v394,
                            lunge = v394 * 1
                        };
                    elseif v393 < 0.56 then
                        local v395 = easeOut((v393 - 0.2) / 0.36);
                        v363 = {
                            footBack = 0,
                            swordAngle = lerp(-10, -130, v395),
                            offAngle = lerp(-28, 42, v395),
                            bladeOffset = lerp(86, 110, v395),
                            leanPx = lerp(1, 2, v395),
                            lift = lerp(-1, 3, v395),
                            lunge = lerp(1, 3, v395),
                            footFront = math.round(v395 * 2)
                        };
                    else
                        local v396 = easeOut((v393 - 0.56) / 0.44);
                        v363 = {
                            footFront = 0,
                            footBack = 0,
                            swordAngle = lerp(-130, -50, v396),
                            offAngle = lerp(42, 18, v396),
                            bladeOffset = lerp(110, 55, v396),
                            leanPx = lerp(2, 0, v396),
                            lift = lerp(3, 0, v396),
                            lunge = lerp(3, 0, v396)
                        };
                    end;
                elseif v367 == "slash3" and math_max_ret2 <= 0.4 then
                    local v397 = math_max_ret2 / 0.4;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v289 = 1;

                    if v397 < 0.26 then
                        local v398 = easeOut(v397 / 0.26);
                        v363 = {
                            footFront = 2,
                            footBack = 2,
                            swordAngle = lerp(-50, -175, v398),
                            offAngle = lerp(18, -52, v398),
                            bladeOffset = lerp(55, 85, v398),
                            leanPx = lerp(0, -2, v398),
                            lift = 7 * v398,
                            lunge = -1 * v398
                        };
                    elseif v397 < 0.56 then
                        local v399 = easeOut((v397 - 0.26) / 0.3);
                        v363 = {
                            footFront = 0,
                            footBack = 2,
                            swordAngle = lerp(-175, -18, v399),
                            offAngle = lerp(-52, 58, v399),
                            bladeOffset = lerp(85, 88, v399),
                            leanPx = lerp(-2, 3, v399),
                            lift = 7 * (1 - v399),
                            lunge = lerp(-1, 5, v399)
                        };
                    elseif v397 < 0.72 then
                        v363 = {
                            swordAngle = -18,
                            offAngle = 58,
                            bladeOffset = 88,
                            leanPx = 3,
                            lift = 0,
                            lunge = 4,
                            footFront = 0,
                            footBack = 1
                        };
                    else
                        local v400 = easeOut((v397 - 0.72) / 0.28);
                        v363 = {
                            lift = 0,
                            footFront = 0,
                            footBack = 0,
                            swordAngle = lerp(-18, -50, v400),
                            offAngle = lerp(58, 18, v400),
                            bladeOffset = lerp(88, 55, v400),
                            leanPx = lerp(3, 0, v400),
                            lunge = lerp(4, 0, v400)
                        };
                    end;
                elseif v367 == "dash" and math_max_ret2 <= 0.3 then
                    local v401 = math_max_ret2 / 0.3;
                    local v402 = 1 - v401 * v401;

                    if v368 >= 0 then
                        u223 = 1;
                    else
                        u223 = -1;
                    end;

                    v363 = {
                        lunge = 0,
                        footFront = 1,
                        footBack = 2,
                        swordAngle = lerp(-50, 42, v402),
                        offAngle = lerp(18, 62, v402),
                        bladeOffset = lerp(55, 160, v402),
                        leanPx = math.round(v402 * 3),
                        lift = v402 * 2
                    };
                elseif v367 == "hurt" and math_max_ret2 <= 0.55 then
                    if math_max_ret2 <= 0.24 then
                        local v403 = 1 - math_max_ret2 / 0.24;
                        v251 = math.max(v251 or 0, v403);
                        v363 = {
                            bladeOffset = 95,
                            lift = 0,
                            footFront = 1,
                            footBack = 0,
                            blink = false,
                            swordAngle = lerp(-50, -115, v403),
                            offAngle = lerp(18, -72, v403),
                            leanPx = -math.round(v403 * 2),
                            lunge = -2 * v403
                        };
                        v289 = 3;
                    elseif v363 then
                        v363.blink = math.floor(p119 * 18) % 2 == 0;
                    else
                        v363 = {
                            swordAngle = 0,
                            offAngle = 0,
                            blink = math.floor(p119 * 18) % 2 == 0,
                            hideBlade = v217 or v216
                        };
                    end;
                elseif v367 == "revived" and math_max_ret2 <= 0.5 then
                    local v404 = math_max_ret2 / 0.5;
                    v363 = {
                        leanPx = 0,
                        lunge = 0,
                        swordAngle = lerp(-120, -50, v404),
                        offAngle = lerp(-45, 18, v404),
                        bladeOffset = lerp(95, 55, v404),
                        lift = math.sin(v404 * 3.141592653589793) * 5
                    };
                elseif v367 == "clear" and math_max_ret2 <= 0.85 then
                    v363 = {
                        swordAngle = -165,
                        offAngle = -35,
                        bladeOffset = 120,
                        leanPx = 0,
                        lunge = 0
                    };
                    local math_sin_ret2 = math.sin(math_max_ret2 / 0.85 * 3.141592653589793 * 2);
                    v363.lift = math.abs(math_sin_ret2) * 5;
                end;
            end;

            if v363 and (v217 or v216) then
                v363.hideBlade = true;
            end;
        end;

        local Vector2_new_ret3 = Vector2.new(math.sin(v353 * 2.4) * 1.15, math.sin(v353 * 3.7) * 1.65);
        local v405 = {
            state = v154,
            facing = u223,
            seatId = v151,
            seatOffset = Vector2_zero,
            pantsTint = SeatedPantsColors[v255],
            lie = v152 and (u223 > 0 and -90 or 90) or nil,
            stride = v155,
            fallProgress = v156 / 24,
            actionFace = v289,
            talkingFrame = v295,
            blinking = v297,
            reach = v189 / 64,
            placing = v180,
            dead = v245,
            deadSpin = v247,
            burning = v248,
            hurtFlash = v251,
            muted = p122,
            cursed = p123,
            playmodTint = Attribute7,
            zombie = v299,
            hairColor = Attribute8,
            eyeColor = Attribute9,
            emote = Attribute4,
            emotePhase = v281,
            danceFront = v282,
            danceBack = v283,
            danceLeg = v284,
            danceFaceOffset = v285,
            target = Vector2_new_ret2,
            jitter = Vector2_new_ret3,
            wingFrame = v302,
            firing = v183,
            slash = v185,
            scimitarSpin = v186,
            charmPunch = v187,
            blingSpin = v188,
            spraying = v184,
            parasolOpen = v133,
            holdAngle = v354,
            holdBack = v355
        };
        local v406;

        if v141 == nil or v141.crown ~= true then
            v406 = false;
        else
            v406 = v354 ~= nil;
        end;

        v405.crownRod = v406;
        v405.buildLegs = v230;
        local v407;

        if v154 == "Swim" then
            v407 = u118.swimAngle;
        else
            v407 = nil;
        end;

        v405.swimAngle = v407;
        v405.onIce = v233;
        v405.iceFront = u118.iceFront;
        v405.iceBack = u118.iceBack;
        v405.armAirFront = (v349 or u118.board) and 0 or u118.armAirFront;
        v405.armAirBack = (v349 or u118.board) and 0 or u118.armAirBack;
        v405.armSwing = v171;
        v405.rideArms = v351;
        v405.ridePulse = v352;
        local v408;

        if u118.board then
            v408 = u118.board.motion;
        else
            v408 = nil;
        end;

        v405.board = v408;
        v405.itemFx = v344;
        v405.itemMotion = v345;
        local v409;

        if v336.active then
            v409 = v336.options;
        else
            v409 = nil;
        end;

        v405.xmlOptions = v409;
        local v410;

        if v336.active then
            v410 = v336.transforms;
        else
            v410 = nil;
        end;

        v405.xmlTransforms = v410;
        v405.cosmic = (v191 or v192) and {
            charge = v191,
            punch = v192,
            slam = v174 == CosmicFist.SLAM,
            tremble = v361,
            spin = u118.cosmicSpin,
            fromCharge = v193
        } or nil;
        v405.nebula = (v196 or v197) and {
            charge = v196,
            punch = v197,
            slam = v174 == NebulaPickaxe.SLAM,
            tremble = v361,
            fromCharge = v198
        } or nil;
        v405.hatToss = v220;
        v405.rayman = (v201 ~= nil or v203) and {
            charging = v201 ~= nil,
            jitter = v362,
            flying = v203
        } or nil;
        v405.combat = v363;
        rig:ApplyPose(v405);
    end;

    rig.velY = v158;
    rig.airJumpAt = v298;
    rig.punchingNow = v308;
    rig:ApplyItemMotion(v345);
    rig:ApplyXmlDraws(v336);

    if u118.firefly and u118.firefly.active then
        FireflySwordAnimator.Draw(u118.firefly, rig, v336);
    end;

    rig:FlushShadow();

    if u118.board then
        if rig.gui.Enabled and rig.labels.Feet.Visible then
            GlitchboardFx.Draw(u118.board, rig, p119, p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0), v158, character);
        else
            GlitchboardFx.Clear(u118.board);
        end;
    end;

    if u118.phainon then
        if rig.gui.Enabled and (rig.labels.Back.Visible and not v299) then
            PhainonWingsFx.Draw(u118.phainon, rig, p119, p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0), u223, v154, character);
        else
            PhainonWingsFx.Clear(u118.phainon);
        end;
    end;

    if v141 then
        local rodTipPx = rig.rodTipPx;
        FishingPose.tips[character] = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0) + Vector3.new(rodTipPx.X, -rodTipPx.Y, 0) * (TopianRig.PIXEL_SIZE * rig.scale);
    end;

    local v411;

    if v265 == CosmicFist.ITEM then
        v411 = not v299 and not v245;
    else
        v411 = false;
    end;

    if v411 or CosmicFistFx.Watching(character) then
        CosmicFistFx.Observe(character, {
            now = p119,
            charge = v191 or 0,
            worn = v411,
            visible = rig.gui.Enabled,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale,
            hand = rig.handPx,
            backHand = rig.backHandPx,
            fist = rig.punchFistPx,
            pivot = rig.frontPivotPx,
            facing = u223
        });
    end;

    local v412;

    if v265 == NebulaPickaxe.ITEM then
        v412 = not v299 and not v245;
    else
        v412 = false;
    end;

    if v412 or NebulaPickaxeFx.Watching(character) then
        NebulaPickaxeFx.Observe(character, {
            charge = v196 or 0,
            worn = v412,
            visible = rig.gui.Enabled,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale,
            head = rig.nebulaHeadPx,
            pivot = rig.frontPivotPx,
            facing = u223
        });
    end;

    local v413;

    if v265 == RaymanFist.ITEM then
        v413 = not v299 and not v245;
    else
        v413 = false;
    end;

    if v413 or RaymanFistFx.Watching(character) then
        RaymanFistFx.Observe(character, {
            charging = v201 ~= nil,
            stage = v201 or 0,
            age = v202,
            worn = v413,
            visible = rig.gui.Enabled,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale,
            hand = rig.handPx,
            facing = u223
        });
    end;

    local v414;

    if v259 == ExscWings.ITEM then
        v414 = not v299 and not v245;
    else
        v414 = false;
    end;

    if v414 or ExscWingsFx.Watching(character) then
        local Attribute10 = character:GetAttribute("TopianAirJumpPos");
        local Observe = ExscWingsFx.Observe;
        local v415 = {
            now = p119,
            worn = v414,
            visible = rig.gui.Enabled,
            state = v154,
            facing = u223,
            velX = v310,
            velY = v158,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale,
            airJumpAt = v298
        };

        if typeof(Attribute10) ~= "Vector3" then
            Attribute10 = nil;
        end;

        v415.airJumpPos = Attribute10;
        Observe(character, v415);
    end;

    if v259 == FrostWingsFx.ITEM and not (v299 or v245) then
        FrostWingsFx.Observe(character, {
            worn = true,
            visible = rig.gui.Enabled,
            facing = u223,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale
        });
    end;

    local v416;

    if HatFx.IsHat(v257) or v212 then
        v416 = not v299 and not v245;
    else
        v416 = v212;
    end;

    if v416 or HatFx.Watching(character) then
        local Observe = HatFx.Observe;
        local v417 = {
            worn = v416,
            visible = rig.gui.Enabled,
            facing = u223,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale
        };
        local v418;

        if typeof(Attribute) == "Vector3" then
            v418 = Attribute;
        else
            v418 = nil;
        end;

        v417.punchTarget = v418;
        local v419;

        if v212 then
            v419 = v210;
        else
            v419 = nil;
        end;

        v417.level = v419;
        Observe(character, v417);
    end;

    local v420;

    if BowLevels.IsBow(v265) or v211 then
        v420 = not v299 and not v245;
    else
        v420 = v211;
    end;

    if v420 or BowFx.Watching(character) then
        local Observe = BowFx.Observe;
        local v421 = {
            worn = v420,
            visible = rig.gui.Enabled,
            charging = v206 ~= nil,
            stage = v206 or 0,
            age = v207,
            center = p120 + Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, 0),
            scale = TopianRig.PIXEL_SIZE * rig.scale,
            hand = rig.handPx,
            backHand = rig.backHandPx,
            pivot = rig.frontPivotPx,
            armAngle = rig.armAngles.X,
            facing = u223,
            state = v154
        };

        if not v211 then
            v210 = nil;
        end;

        v421.level = v210;
        Observe(character, v421);
    end;

    local v422, v423 = PetCompanion.Of(character);
    local v424 = PetSprites[v422 or v265] or (PetSprites[v262] or PetSprites[v253] or (PetSprites[v255] or PetSprites[v143]) or (PetSprites[v264] or PetSprites[v259] or (PetSprites[v257] or PetSprites[v277])));
    local pet = u118.pet;

    if pet and pet.spec ~= v424 then
        pet:Destroy();
        pet = nil;
    end;

    if not pet and v424 then
        pet = PetRenderer.new(rig.gui, v424, p119, v172);
    end;

    u118.pet = pet;

    if pet then
        local v425;

        if v422 then
            v425 = PetCompanion.Tag(v422, v423);
        else
            v425 = nil;
        end;

        pet:SetName(v425);
        local gui = rig.gui;
        local handSpot = rig.handSpot;
        local v426 = rig.gui.Enabled and not v245;

        if typeof(Attribute) ~= "Vector3" then
            Attribute = nil;
        end;

        local scale = rig.scale;

        if typeof(Attribute2) ~= "Vector3" then
            Attribute2 = nil;
        end;

        pet:Update(gui, p120 + Vector3_new_ret, handSpot, p119, u223, v154, v426, v172, Attribute, scale, v173, Attribute2);
    end;

    if v301 then
        v301 = not v245;
    end;

    if v301 and not u118.glitch then
        u118.glitch = RadiationGlitch.new(rig, p119);
    end;

    local glitch = u118.glitch;

    if glitch and v301 then
        RadiationGlitch.Update(glitch, p119, Vector3_new_ret, u118.lastPose);
    elseif glitch then
        RadiationGlitch.Destroy(glitch);
        u118.glitch = nil;
    end;
end;

return u37;