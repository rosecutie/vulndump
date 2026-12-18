-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local u1 = {
    GAME = table.freeze({
        runSpeed = 250,
        runAccel = 1200,
        runDecel = 1200,
        jumpSpeed = 450,
        gravity = 1000,
        jumpCut = 5000,
        maxFall = 400,
        hitW = 20,
        hitH = 30,
        waterGravityMod = 0.3,
        waterJumpMod = 0.6,
        iceControlMod = 0.15,
        parasolGravityMod = 0.3,
        antiGravityMod = 0.35,
        antiGravityMaxFall = 160,
        highJumpGravity = 700,
        pushPower = 320,
        pushAccel = 2600,
        pushDrag = 130,
        windAgainst = 100,
        conveyorSpeed = 100,
        flightRise = 200,
        flightSink = 220,
        flightAccel = 2400,
        flightSteps = 625,
        rescueFallPx = 256,
        rescueSpeed = 560
    })
};
local GAME = u1.GAME;
local u2 = TileConfig.TILE_SIZE_Y / 32;
u1.PIXEL = u2;
u1.STEP = 0.016;
u1.ROOT_OFFSET = 16 * u2;
u1.SIZE = Vector3.new(GAME.hitW * u2, GAME.hitH * u2, 1);
local u3 = {
    [TileConfig.CollisionType.ENTRANCE] = true,
    [TileConfig.CollisionType.VIP_ENTRANCE] = true,
    [TileConfig.CollisionType.ADVENTURE_DOOR] = true,
    [TileConfig.CollisionType.GORILLA] = true,
    [TileConfig.CollisionType.TEAM_ENTRANCE] = true,
    [TileConfig.CollisionType.GUILD_ENTRANCE] = true,
    [TileConfig.CollisionType.FRIENDS_ENTRANCE] = true
};

function u1.IsEntrance(p4: number?) -- Line: 157
    -- upvalues: u3 (copy)
    local v5;

    if p4 == nil then
        v5 = false;
    else
        v5 = u3[p4] == true;
    end;

    return v5;
end;

local function trunc(p6: number) -- Line: 161
    if p6 >= 0 then
        return math.floor(p6);
    end;

    return math.ceil(p6);
end;

function u1.ClassifyHazard(p7: number?, p8: number?) -- Line: 165
    -- upvalues: TileConfig (copy)
    local v9 = p8 or 0;

    return p7 == TileConfig.ActionType.DEADLY_BLOCK and "Spike" or (p7 == TileConfig.ActionType.DEADLY_IF_ON and bit32.band(v9, TileConfig.TileFlag.OPEN) ~= 0 and "Spike" or ((p7 == TileConfig.ActionType.LAVA or (bit32.band(v9, TileConfig.TileFlag.FIRE) ~= 0 or p7 == TileConfig.ActionType.STEAM_LAVA_IF_ON and bit32.band(v9, TileConfig.TileFlag.OPEN) ~= 0)) and "Lava" or nil));
end;

function u1.ResolveTileCollision(p10: number?, p11: number?, p12: boolean?, p13: number?, p14: number?, p15: number?, p16: number?, p17: number?, p18: number?, p19: number?, p20: number?) -- Line: 178
    -- upvalues: TileConfig (copy), u3 (copy)
    local v21 = p10 or TileConfig.CollisionType.NONE;
    local v22 = p11 or 0;
    local v23 = p13 or 0;
    local v24 = p14 or 0;

    if v21 == TileConfig.CollisionType.NONE then
        return false;
    end;

    if v21 == TileConfig.CollisionType.SOLID then
        return true;
    end;

    if v21 == TileConfig.CollisionType.PLATFORM then
        if v23 == 0 and v24 < 0 then
            return (p16 == nil or p20 == nil) and true or p20 * 32 + 16 <= p16;
        end;

        return false;
    end;

    if v21 == TileConfig.CollisionType.ONE_WAY_VERTICAL then
        return v23 == 0 and v24 > 0;
    end;

    if u3[v21] then
        if bit32.band(v22, TileConfig.TileFlag.PUBLIC) == 0 and p12 ~= true then
            return not (p15 ~= nil and (p16 ~= nil and (p17 ~= nil and (p18 ~= nil and (p19 ~= nil and p20 ~= nil)))) and (p15 < p19 * 32 + 16 and (p19 * 32 - 16 < p15 + p17 and (p16 < p20 * 32 + 16 and p20 * 32 - 16 < p16 + p18))));
        end;

        return false;
    end;

    if v21 == TileConfig.CollisionType.SWITCHEROO then
        if bit32.band(v22, TileConfig.TileFlag.OPEN) == 0 then
            return not (p15 ~= nil and (p16 ~= nil and (p17 ~= nil and (p18 ~= nil and (p19 ~= nil and p20 ~= nil)))) and (p15 < p19 * 32 + 16 and (p19 * 32 - 16 < p15 + p17 and (p16 < p20 * 32 + 16 and p20 * 32 - 16 < p16 + p18))));
        end;

        return false;
    end;

    if v21 == TileConfig.CollisionType.IF_ON then
        return bit32.band(v22, TileConfig.TileFlag.OPEN) ~= 0;
    end;

    if v21 ~= TileConfig.CollisionType.ONE_WAY_HORIZONTAL then
        return false;
    end;

    if v23 == 0 then
        return false;
    end;

    local v25 = bit32.band(v22, TileConfig.TileFlag.FLIPPED) ~= 0;

    if v23 > 0 then
        return v25;
    end;

    return not v25;
end;

local function touches(p26: function, p27: number, p28: number, p29: number, p30: number, p31: number?, p32: number?, p33: number?, p34: number?, p35: number?, p36: number?) -- Line: 262
    local math_floor_ret = math.floor((p27 + 16) / 32);
    local v37 = math.ceil((p29 + 16) / 32) - 1;
    local v38 = nil;
    local v39 = false;
    local v40 = nil;
    local v41 = nil;

    for i = math.floor((p28 + 16) / 32), math.ceil((p30 + 16) / 32) - 1 do
        local v42 = i;

        for i2 = math_floor_ret, v37 do
            local v43, v44 = p26(i2, v42, p31, p32, p33, p34, p35, p36);
            v39 = v43 and true or v39;
            local v45;

            if v44 == "Spike" and v38 ~= "Spike" then
                v41 = v42;
                v40 = i2;
                v45 = v40;
                local v46 = v40;
                v40 = v45;
                v46 = v45;
                v38 = "Spike";
            elseif v44 == "Lava" and (v38 ~= "Spike" and v38 ~= "Lava") or (v44 == "Bumper" or v44 == "Trampoline") and (v43 and v38 == nil) then
                v41 = v42;
                v40 = i2;
                v38 = v44;
                v45 = v40;
                local v47 = v40;
                v40 = v45;
                v47 = v45;
            else
                v45 = i2;
            end;
        end;
    end;

    return v39, v38, v40, v41;
end;

function u1.Sync(p48: table) -- Line: 304
    -- upvalues: u2 (copy)
    p48.x = p48.px * u2;
    p48.y = (p48.py + 16) * u2;
    p48.vx = p48.pvx * u2;
    p48.vy = p48.pvy * u2;
end;

function u1.New(p49: vector) -- Line: 314
    -- upvalues: u2 (copy)
    local v50 = {
        x = 0,
        y = 0,
        vx = 0,
        vy = 0,
        grounded = false,
        pvx = 0,
        pvy = 0,
        remX = 0,
        remY = 0,
        lavaBounce = false,
        airJumpsRemaining = 0,
        inWater = false,
        px = math.round(p49.X / u2),
        py = math.round(p49.Y / u2 - 16)
    };
    v50.x = v50.px * u2;
    v50.y = (v50.py + 16) * u2;
    v50.vx = v50.pvx * u2;
    v50.vy = v50.pvy * u2;

    return v50;
end;

function u1.Bounds(p51: vector) -- Line: 326
    -- upvalues: u1 (copy), GAME (copy), u2 (copy)
    local v52 = p51 - Vector3.new(0, u1.ROOT_OFFSET, 0);
    local Vector3_new_ret = Vector3.new(GAME.hitW * u2 / 2, 0, 0.5);

    return v52 - Vector3_new_ret, v52 + Vector3_new_ret + Vector3.new(0, GAME.hitH * u2, 0);
end;

function u1.HasGround(p53: vector, p54: function) -- Line: 332
    -- upvalues: u2 (copy), GAME (copy), touches (copy)
    local v55 = math.round(p53.X / u2) - GAME.hitW / 2;
    local math_round_ret = math.round(p53.Y / u2 - 16);
    local v56, v57 = touches(p54, v55, math_round_ret - 1, v55 + GAME.hitW, math_round_ret, 0, -1, v55, math_round_ret, GAME.hitW, GAME.hitH);

    if v56 then
        if v57 == "Spike" then
            v56 = false;
        else
            v56 = v57 ~= "Lava";
        end;
    end;

    return v56;
end;

function u1.SafeLanding(p58: vector, p59: function) -- Line: 341
    -- upvalues: u2 (copy), GAME (copy), touches (copy)
    local v60 = math.round(p58.X / u2) - GAME.hitW / 2;
    local math_round_ret = math.round(p58.Y / u2 - 16);
    local v61, v62 = touches(p59, v60, math_round_ret, v60 + GAME.hitW, math_round_ret + GAME.hitH, nil, nil, nil, nil, nil, nil);

    if v61 or v62 then
        return false;
    end;

    local v63, v64 = touches(p59, v60, math_round_ret - 1, v60 + GAME.hitW, math_round_ret, 0, -1, v60, math_round_ret, GAME.hitW, GAME.hitH);

    if v63 then
        v63 = not v64;
    end;

    return v63;
end;

function u1.Knockback(p65: table, p66: number, p67: number?) -- Line: 353
    local v68 = p67 or 1;
    p65.pvx = p66 * math.max(135 * v68, p65.pvx * p66);
    local v69 = math.sqrt(v68) * 105;
    p65.pvy = math.max(v69, p65.pvy);
    p65.knocked = true;
end;

local function wallRebound(p70: table, p71: number, p72: number, p73: boolean?, p74: number, p75: boolean) -- Line: 366
    if p75 then
        return 0;
    end;

    local math_abs_ret = math.abs(p70.pvx);

    if p73 then
        return -p71 * math_abs_ret * 0.7;
    end;

    return (not (p70.knocked or (p70.lavaBounce or p70.isBouncing)) or p74 * 0.8 > math_abs_ret) and p74 * 1.05 >= math_abs_ret and 0 or -p71 * math_abs_ret * 0.55;
end;

local function bounce(p76: table, p77: string, p78: number, p79: number, p80: number, p81: number) -- Line: 385
    -- upvalues: GAME (copy)
    if p77 == "Bumper" then
        local math_atan2_ret = math.atan2(p81 + GAME.hitH / 2 - p79 * 32, p80 + GAME.hitW / 2 - p78 * 32);
        p76.pvx = math.cos(math_atan2_ret) * 500;
        p76.pvy = math.sin(math_atan2_ret) * 500;
        p76.isBouncing = false;
        p76.onIce = true;
        p76.jumpSuppressed = true;
    else
        p76.pvy = 550;
        p76.isBouncing = true;
        p76.jumpSuppressed = false;
    end;

    p76.grounded = false;
    p76.lavaBounce = false;
    p76.knocked = true;
    p76.remX = 0;
    p76.remY = 0;
end;

local function moveAfterBounce(p82: table, p83: function, p84: number, p85: number, p86: number, p87: number) -- Line: 407
    -- upvalues: u1 (copy), touches (copy), u2 (copy)
    local STEP = u1.STEP;
    local v88 = p82.remX + STEP * p82.pvx;
    local v89 = p82.remY - STEP * p82.pvy;
    local v90 = v88 + 0.5;
    local v91;

    if v90 >= 0 then
        v91 = math.floor(v90);
    else
        v91 = math.ceil(v90);
    end;

    local v92 = v89 + 0.5;
    local v93;

    if v92 >= 0 then
        v93 = math.floor(v92);
    else
        v93 = math.ceil(v92);
    end;

    p82.remX = v88 - v91;
    p82.remY = v89 - v93;

    if v91 ~= 0 then
        local v94 = v91 < 0 and -1 or 1;

        for i = 1, math.abs(v91) do
            local v95 = p84 + v94;
            local v96;

            if v94 > 0 then
                v96 = touches(p83, p84 + p86, p85, v95 + p86, p85 + p87, v94, 0, p84, p85, p86, p87);
            else
                v96 = touches(p83, v95, p85, p84, p85 + p87, v94, 0, p84, p85, p86, p87);
            end;

            if v96 then
                p82.remX = 0;
                break;
            end;

            p84 = v95;
            local _ = i;
        end;
    end;

    local v97 = -v93;

    if v97 ~= 0 then
        local v98 = v97 < 0 and -1 or 1;

        for i = 1, math.abs(v97) do
            local v99 = p85 + v98;
            local v100;

            if v98 > 0 then
                v100 = touches(p83, p84, p85 + p87, p84 + p86, v99 + p87, 0, v98, p84, p85, p86, p87);
            else
                v100 = touches(p83, p84, v99, p84 + p86, p85, 0, v98, p84, p85, p86, p87);
            end;

            if v100 then
                if v98 < 0 then
                    p82.pvy = 0;
                end;

                p82.remY = 0;
                break;
            end;

            p85 = v99;
            local _ = i;
        end;
    end;

    p82.px = p84 + p86 / 2;
    p82.py = p85;
    p82.x = p82.px * u2;
    p82.y = (p82.py + 16) * u2;
    p82.vx = p82.pvx * u2;
    p82.vy = p82.pvy * u2;
end;

function u1.Step(p101: table, p102: number, p103: boolean, p104: boolean, u105: function, p106: number?, p107: number?, p108: boolean?, p109: boolean?, p110: boolean?, p111: number?, p112: boolean?, p113: number?, p114: boolean?, p115: boolean?, p116: number?, p117: boolean?, p118: boolean?) -- Line: 455
    -- upvalues: u1 (copy), GAME (copy), touches (copy), bounce (copy), moveAfterBounce (copy), u2 (copy)
    local STEP = u1.STEP;
    local hitW = GAME.hitW;
    local hitH = GAME.hitH;
    p101.winterPlatform = nil;
    p101.winterHover = nil;
    p101.winterLaunch = nil;
    p101.winterRescue = nil;

    if not p117 or p101.inWater then
        p101.winterFall = nil;
    end;

    local v129 = p112 and function(p119, p120, p121, p122, p123, p124, p125, p126) -- Line: 481
        -- upvalues: u105 (copy)
        local v127, v128 = u105(p119, p120, p121, p122, p123, p124, p125, p126);

        if v128 == "Spike" then
            return v127, nil;
        end;

        return v127, v128;
    end or u105;

    if p103 or (not p104 or p101.grounded) then
        p101.jumpSuppressed = false;
    end;

    if p104 then
        p104 = not p101.jumpSuppressed;
    end;

    local v130 = p108 == true and true or p101.onIce == true;
    p101.gliding = false;
    p101.flying = false;

    if not p114 then
        p101.flightUsed = nil;
        p101.flightActive = nil;
    end;

    if p101.grounded or (p101.inWater or (p101.flightUsed or 0) >= GAME.flightSteps) then
        p101.flightActive = nil;
    end;

    if p114 and not (p101.flightActive or (p101.grounded or (p101.inWater or (not p104 or (p103 or ((p101.airJumpsRemaining or 0) ~= 0 or (p101.flightUsed or 0) >= GAME.flightSteps)))))) then
        p101.flightActive = true;
    end;

    if p101.grounded then
        p101.lavaBounce = false;

        if p101.pvy < 0 then
            p101.pvy = 0;
        end;
    elseif p101.flightActive then
        local v131;

        if p115 and not p104 then
            v131 = -GAME.flightSink;
        else
            v131 = not p104 and 0 or GAME.flightRise;
        end;

        if v131 < p101.pvy and p101.pvy > GAME.flightRise then
            p101.pvy = math.max(v131, p101.pvy - STEP * (p111 or GAME.gravity));
        elseif v131 < p101.pvy then
            p101.pvy = math.max(v131, p101.pvy - STEP * GAME.flightAccel);
        else
            p101.pvy = math.min(v131, p101.pvy + STEP * GAME.flightAccel);
        end;

        p101.lavaBounce = false;
        p101.flightUsed = (p101.flightUsed or 0) + 1;
        p101.flying = true;
    else
        local v132 = p111 or GAME.gravity;

        if p101.pvy > 0 and (not (p104 or p101.isBouncing) or p101.lavaBounce) then
            v132 = v132 + GAME.jumpCut;
        end;

        if p101.pvy <= 0 then
            p101.lavaBounce = false;
        end;

        if p109 and (p104 and (p101.pvy < 0 and not p101.inWater)) then
            v132 = v132 * GAME.parasolGravityMod;
            p101.gliding = true;
        end;

        local maxFall = GAME.maxFall;

        if p101.inWater then
            v132 = v132 * GAME.waterGravityMod;
            maxFall = maxFall * GAME.waterGravityMod;
        elseif p110 then
            v132 = v132 * GAME.antiGravityMod;
            maxFall = GAME.antiGravityMaxFall;
        end;

        p101.pvy = math.max(p101.pvy - STEP * v132, -maxFall);
    end;

    if p113 then
        if p102 == 0 then
            p102 = p113;
        end;
    end;

    local v133 = p106 or GAME.runSpeed;
    local v134 = p102 * GAME.runAccel;

    if v130 then
        if p102 == 0 then
            v134 = 0;
        elseif p101.pvy >= 0 then
            v134 = v134 * GAME.iceControlMod;
        end;
    end;

    if v134 > 0 and p101.pvx < v133 then
        p101.pvx = math.min(v133, p101.pvx + STEP * v134);
    elseif v134 < 0 and p101.pvx > -v133 then
        p101.pvx = math.max(-v133, p101.pvx + STEP * v134);
    elseif p102 == 0 and not (v130 or (p101.pvx == 0 or p101.knocked and not p101.grounded)) then
        local v135 = STEP * GAME.runDecel;
        local v136;

        if v135 < p101.pvx then
            v136 = p101.pvx - v135;
        else
            v136 = p101.pvx >= -v135 and 0 or p101.pvx + v135;
        end;

        p101.pvx = v136;
    elseif p102 ~= 0 and (p101.grounded and v133 < p101.pvx * p102) then
        p101.pvx = p102 * math.max(v133, p101.pvx * p102 - STEP * GAME.runDecel);
    end;

    local v137;

    if p113 == nil or p102 == 0 then
        v137 = false;
    else
        v137 = p102 ~= p113;
    end;

    if p113 then
        if v137 then
            if p101.pvx * p113 < -GAME.windAgainst then
                p101.pvx = -p113 * GAME.windAgainst;
            end;
        else
            if p101.pvx * p113 < -GAME.windAgainst then
                p101.pvx = -p113 * GAME.windAgainst;
            end;

            local math_max_ret = math.max(v133, GAME.pushPower);

            if p101.pvx * p113 >= 0 then
                if p101.pvx * p113 < math_max_ret then
                    p101.pvx = p113 * math_max_ret;
                end;
            else
                p101.pvx = p113 * math.min(math_max_ret, p101.pvx * p113 + STEP * 3600);
            end;
        end;
    end;

    local v138 = p101.px - hitW / 2;
    local py = p101.py;
    local grounded = p101.grounded;
    local v139 = p107 or 0;
    p101.airJumpsRemaining = math.min(p101.airJumpsRemaining or 0, v139);
    local v140 = false;
    local v141 = nil;
    local v142 = nil;
    local v143 = nil;

    if p101.pvy <= 0 then
        local v144, v145, v146, v147 = touches(v129, v138, py - 1, v138 + hitW, py, 0, -1, v138, py, hitW, hitH);

        if v145 == "Spike" then
            p101.grounded = false;
            p101.pvx = 0;
            p101.pvy = 0;
            p101.remX = 0;
            p101.remY = 0;
            v142 = v146;
            v143 = v147;
            v141 = "Spike";
        elseif v145 == "Lava" then
            v141 = "Lava";
            p101.grounded = false;
            p101.lavaBounce = true;
            p101.knocked = true;
            p101.pvy = 800;
            p101.remY = 0;

            if p101.pvx == 0 then
                p101.pvx = p102 < 0 and -1 or 1;
                v142 = v146;
                v143 = v147;
            else
                v142 = v146;
                v143 = v147;
            end;
        else
            if v144 and (v145 == "Bumper" or v145 == "Trampoline" and p101.pvy < 0) then
                bounce(p101, v145, v146, v147, v138, py);

                if v145 == "Bumper" then
                    moveAfterBounce(p101, v129, v138, py, hitW, hitH);
                else
                    p101.x = p101.px * u2;
                    p101.y = (p101.py + 16) * u2;
                    p101.vx = p101.pvx * u2;
                    p101.vy = p101.pvy * u2;
                end;

                return false, v145, v146, v147, false;
            end;

            if v144 then
                p101.grounded = true;
                p101.winterFall = nil;
                p101.isBouncing = false;
                p101.knocked = false;
                p101.jumpSuppressed = false;
                p101.airJumpsRemaining = v139;

                if p114 then
                    p101.flightUsed = 0;
                    p101.flightActive = nil;
                end;
            elseif p117 and not (p115 or (p101.inWater or (p101.flightActive or not (p118 or p104 and not p103)))) then
                p101.grounded = false;
                p101.pvy = 0;
                p101.remY = 0;
                p101.gliding = false;
                p101.isBouncing = false;
                p101.knocked = false;
                p101.winterPlatform = p118 and true or nil;
                p101.winterHover = not p118 and true or nil;
            else
                if grounded then
                    v140 = p101.pvy <= 0;
                else
                    v140 = grounded;
                end;

                p101.grounded = false;
            end;
        end;
    else
        p101.grounded = false;
    end;

    local v148 = false;
    local v149 = false;
    local v150;

    if p101.inWater then
        v150 = GAME.jumpSpeed * GAME.waterJumpMod;
    else
        v150 = GAME.jumpSpeed;
    end;

    if p103 then
        if p101.grounded or (v140 or p101.winterPlatform) then
            p101.winterLaunch = p101.winterPlatform;
            p101.winterPlatform = nil;
            p101.pvy = v150;
            p101.grounded = false;
            p101.lavaBounce = false;
            v148 = true;
        elseif p101.inWater and p101.pvy < 0 then
            p101.pvy = v150;
            p101.lavaBounce = false;
            v148 = true;
        elseif p101.isBouncing then
            p101.pvy = p101.pvy + 270;
            p101.isBouncing = false;
            v149 = true;
            v148 = true;
        elseif p110 then
            p101.pvy = v150;
            p101.lavaBounce = false;
            v149 = true;
            v148 = true;
        elseif (p101.airJumpsRemaining or 0) > 0 then
            p101.airJumpsRemaining = (p101.airJumpsRemaining or 1) - 1;
            p101.pvy = v150;
            p101.grounded = false;
            p101.lavaBounce = false;
            v149 = true;
            v148 = true;
        end;
    end;

    local v151 = p101.remX + STEP * (p101.pvx + (not (p101.grounded and p116) and 0 or p116 * GAME.conveyorSpeed));
    local v152 = p101.remY - STEP * p101.pvy;
    local v153 = v151 + 0.5;
    local v154;

    if v153 >= 0 then
        v154 = math.floor(v153);
    else
        v154 = math.ceil(v153);
    end;

    local v155 = v152 + 0.5;
    local v156;

    if v155 >= 0 then
        v156 = math.floor(v155);
    else
        v156 = math.ceil(v155);
    end;

    p101.remX = v151 - v154;
    p101.remY = v152 - v156;
    local v157 = v154 < 0 and -1 or 1;

    if v141 ~= "Spike" then
        for i = 1, math.abs(v154) do
            local v158 = v138 + v157;
            local v159, v160, v161, v162;

            if v157 > 0 then
                v159, v160, v161, v162 = touches(v129, v138 + hitW, py, v158 + hitW, py + hitH, v157, 0, v138, py, hitW, hitH);
            else
                v159, v160, v161, v162 = touches(v129, v158, py, v138, py + hitH, v157, 0, v138, py, hitW, hitH);
            end;

            if v160 == "Spike" then
                p101.pvx = 0;
                p101.remX = 0;
                v142 = v161;
                v143 = v162;
                v141 = "Spike";
                break;
            end;

            if v160 == "Lava" then
                if v141 == nil then
                    v142 = v161;
                    v143 = v162;
                    v141 = "Lava";
                end;

                if v159 then
                    local math_abs_ret = math.abs(p101.pvx);
                    p101.pvx = -v157 * math.max(300, math_abs_ret);
                    p101.knocked = true;
                    p101.remX = 0;
                    break;
                end;
            end;

            if v160 == "Bumper" then
                bounce(p101, v160, v161, v162, v138, py);
                moveAfterBounce(p101, v129, v138, py, hitW, hitH);

                return v148, v160, v161, v162, v149;
            end;

            if v159 then
                local v163;

                if p113 == nil then
                    v163 = p101.grounded and p116 ~= nil;
                else
                    v163 = true;
                end;

                local v164;

                if v163 then
                    v164 = 0;
                else
                    local math_abs_ret = math.abs(p101.pvx);

                    if v130 then
                        v164 = -v157 * math_abs_ret * 0.7;
                    else
                        v164 = (not (p101.knocked or (p101.lavaBounce or p101.isBouncing)) or v133 * 0.8 > math_abs_ret) and v133 * 1.05 >= math_abs_ret and 0 or -v157 * math_abs_ret * 0.55;
                    end;
                end;

                p101.pvx = v164;
                p101.remX = 0;
                break;
            end;

            v138 = v158;
            local _ = i;
        end;
    end;

    local v165 = -v156;
    local v166 = v165 < 0 and -1 or 1;
    local v167;

    if v141 == "Spike" then
        v167 = py;
    else
        v167 = py;

        for i = 1, math.abs(v165) do
            local v168 = py + v166;
            local v169, v170, v171, v172;

            if v166 > 0 then
                v169, v170, v171, v172 = touches(v129, v138, py + hitH, v138 + hitW, v168 + hitH, 0, v166, v138, py, hitW, hitH);
            else
                v169, v170, v171, v172 = touches(v129, v138, v168, v138 + hitW, py, 0, v166, v138, py, hitW, hitH);
            end;

            if v170 == "Spike" then
                p101.pvy = 0;
                p101.remY = 0;
                v142 = v171;
                v143 = v172;
                v141 = "Spike";
                break;
            end;

            if v170 == "Lava" then
                if v141 == nil then
                    v142 = v171;
                    v143 = v172;
                    v141 = "Lava";
                end;

                if v169 then
                    p101.grounded = false;
                    p101.lavaBounce = true;
                    p101.knocked = true;
                    p101.remY = 0;

                    if v166 < 0 then
                        p101.pvy = 800;
                    else
                        p101.pvy = -math.abs(p101.pvy);
                    end;

                    if p101.pvx == 0 then
                        p101.pvx = p102 < 0 and -1 or 1;
                    end;

                    break;
                end;
            end;

            if v170 == "Bumper" or v170 == "Trampoline" and v166 < 0 then
                bounce(p101, v170, v171, v172, v138, py);

                if v170 == "Bumper" then
                    moveAfterBounce(p101, v129, v138, py, hitW, hitH);
                else
                    p101.px = v138 + hitW / 2;
                    p101.py = py;
                    p101.x = p101.px * u2;
                    p101.y = (p101.py + 16) * u2;
                    p101.vx = p101.pvx * u2;
                    p101.vy = p101.pvy * u2;
                end;

                return v148, v170, v171, v172, v149;
            end;

            if v169 then
                if v166 < 0 or (not p104 or p101.lavaBounce) then
                    p101.pvy = 0;
                end;

                break;
            end;

            py = v168;
            local _ = i;
        end;
    end;

    local v173, v174, v175;

    if v141 == nil then
        local v176;
        v176, v173, v174, v175 = touches(v129, v138, py, v138 + hitW, py + hitH, 0, 0, v138, py, hitW, hitH);

        if v173 ~= "Spike" and v173 ~= "Lava" then
            v173 = v141;
            v175 = v143;
            v174 = v142;
        end;
    else
        v173 = v141;
        v175 = v143;
        v174 = v142;
    end;

    p101.px = v138 + hitW / 2;
    p101.py = py;

    if p117 and (not p101.inWater and (p101.winterFall or 0) < GAME.rescueFallPx) then
        if p115 or (p101.pvy >= 0 or v173) then
            p101.winterFall = nil;
        else
            local v177 = (p101.winterFall or 0) + math.max(0, v167 - py);

            if GAME.rescueFallPx <= v177 then
                v177 = GAME.rescueFallPx;
                p101.pvy = GAME.rescueSpeed;
                p101.remY = 0;
                p101.isBouncing = true;
                p101.winterRescue = true;
                p101.jumpSuppressed = false;
            end;

            p101.winterFall = v177;
        end;
    end;

    p101.x = p101.px * u2;
    p101.y = (p101.py + 16) * u2;
    p101.vx = p101.pvx * u2;
    p101.vy = p101.pvy * u2;

    return v148, v173, v174, v175, v149;
end;

return u1;