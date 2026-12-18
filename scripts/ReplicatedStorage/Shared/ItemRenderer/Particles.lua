-- Decompiled with Potassium's decompiler.

local Vars = require(script.Parent.Vars);
require(script.Parent.Animations);
local u1 = require(script.Parent.Parent.TileConfig).TILE_SIZE_Y / 32;
local u2 = {};
local u3 = 0;

function u2.New() -- Line: 107
    return {
        systems = {}
    };
end;

local function randRange(p4: number, p5: number) -- Line: 111
    if p4 == p5 then
        return p4;
    end;

    return p4 + math.random() * (p5 - p4);
end;

local function evalProp(p6: any, p7: any, p8: table) -- Line: 116
    -- upvalues: Vars (copy)
    local k = p6.k;

    if k == "Set" then
        if p6.src then
            return Vars.GetAny(p6.src, p7, p8);
        end;

        return p6.v;
    end;

    if k == "Random" then
        local min = p6.min;
        local max = p6.max;

        if type(min) == "number" and type(max) == "number" then
            if min == max then
                return min;
            end;

            return min + math.random() * (max - min);
        end;

        if type(min) ~= "table" or type(max) ~= "table" then
            return min;
        end;

        local table_create_ret = table.create(#min);

        for i = 1, #min do
            local v9 = min[i] or 0;
            local v10 = max[i] or (min[i] or 0);

            if v9 ~= v10 then
                v9 = v9 + math.random() * (v10 - v9);
            end;

            table_create_ret[i] = v9;
            local _ = i;
        end;

        return table_create_ret;
    end;

    if k == "Select" and (p6.vals and #p6.vals > 0) then
        return p6.vals[math.random(1, #p6.vals)];
    end;

    if k ~= "RandomRadial" then
        return nil;
    end;

    local v11 = p6.aMin or 0;
    local v12 = p6.aMax or 360;
    local v13 = p6.rMin or 0;
    local v14 = p6.rMax or v13;

    if v11 ~= v12 then
        v11 = v11 + math.random() * (v12 - v11);
    end;

    if p6.useFacing and p7.facing < 0 then
        v11 = 180 - v11;
    end;

    local math_rad_ret = math.rad(v11);

    if v13 ~= v14 then
        v13 = v13 + math.random() * (v14 - v13);
    end;

    return { math.cos(math_rad_ret) * v13, math.sin(math_rad_ret) * v13 };
end;

local function rgbFromAny(p15) -- Line: 151
    if type(p15) ~= "table" or #p15 < 3 then
        return nil;
    end;

    local v16 = p15[1] or 255;
    local v17 = p15[2] or 255;
    local v18 = p15[3] or 255;

    if v16 <= 1 and (v17 <= 1 and v18 <= 1) then
        return Color3.new(math.clamp(v16, 0, 1), math.clamp(v17, 0, 1), (math.clamp(v18, 0, 1)));
    end;

    return Color3.fromRGB(math.clamp(v16, 0, 255), math.clamp(v17, 0, 255), (math.clamp(v18, 0, 255)));
end;

local function collectFramesForSprite(p19: any, p20: any, p21: string, p22: any) -- Line: 162
    local v23 = p20.spriteAnimFrames[p21];

    if v23 and #v23 > 0 then
        return v23;
    end;

    if p19.an then
        for _, v in ipairs(p19.an) do
            if v.t == "SpriteAnimation" and (v.sprite == p21 and (v.frames and #v.frames > 0)) then
                return v.frames;
            end;
        end;
    end;

    return {
        { p22.fx or 0, p22.fy or 0 }
    };
end;

local function rotateVec(p24: number, p25: number, p26: number) -- Line: 175
    if p26 == 0 then
        return p24, p25;
    end;

    local math_rad_ret = math.rad(p26);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    return p24 * math_cos_ret - p25 * math_sin_ret, p24 * math_sin_ret + p25 * math_cos_ret;
end;

local function computeEmitterAnchor(p27: any, p28: any, p29: number, p30: number, p31: table, p32: number?) -- Line: 182
    -- upvalues: evalProp (copy)
    local v33 = p27 and (p27.att or "") or "";
    local v34 = false;
    local v35 = v33 == "targetPos" and true or v33 == "targetPos2";

    if v35 then
        p29 = p28.targetPx.X;
        p30 = p28.targetPx.Y;
    elseif v33 == "handspotRoot" then
        p29 = p28.frontPivotPx.X;
        p30 = p28.frontPivotPx.Y;
        v34 = true;
    end;

    local v36 = 0;
    local v37 = 0;
    local v38 = not v35;

    if p27 and p27.p then
        for _, v in ipairs(p27.p) do
            if v.n == "offset" then
                local v39 = evalProp(v, p28, p31);

                if type(v39) == "table" then
                    v36 = v36 + (v39[1] or 0);
                    v37 = v37 + (v39[2] or 0);
                end;
            elseif v.n == "offsetFacing" then
                local v40 = evalProp(v, p28, p31);

                if type(v40) == "table" then
                    v36 = v36 + (v40[1] or 0) * p28.facing;
                    v37 = v37 + (v40[2] or 0);
                elseif v40 == true then
                    v38 = true;
                elseif v40 == false then
                    v38 = false;
                end;
            elseif v.n == "useCharacterPos" and v.v == true then
                p30 = p28.torsoY + 32;
                p29 = 0;
            end;
        end;
    end;

    if v38 and not v35 then
        v36 = v36 * p28.facing;
    end;

    local v41;

    if v34 then
        local v42 = p28.armAngle * p28.facing;

        if v42 == 0 then
            v41 = v36;
        else
            local math_rad_ret = math.rad(v42);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            v41 = v36 * math_cos_ret - v37 * math_sin_ret;
            v37 = v36 * math_sin_ret + v37 * math_cos_ret;
        end;
    elseif v33 == "contextRotation" and p32 ~= nil then
        if p32 == 0 then
            v41 = v36;
        else
            local math_rad_ret = math.rad(p32);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            v41 = v36 * math_cos_ret - v37 * math_sin_ret;
            v37 = v36 * math_sin_ret + v37 * math_cos_ret;
        end;
    else
        v41 = v36;
    end;

    return p29 + v41, p30 + v37;
end;

local function spawnOne(p43: table, p44: any, p45: any, p46: any, p47: any, p48: table, p49: number, p50: number, p51: number, p52: number?) -- Line: 238
    -- upvalues: evalProp (copy), rgbFromAny (copy), collectFramesForSprite (copy), u3 (ref), u1 (copy)
    if #p43.particles >= 36 then
        table.remove(p43.particles, 1);
    end;

    local pt = p44.pt;

    if not (pt and pt.p) then
        return;
    end;

    local em = p44.em;
    local v53 = 0;
    local v54 = {};
    local v55 = 0;
    local v56 = 0;
    local v57 = 0;
    local v58 = 0.4;
    local v59 = false;
    local v60 = "CENTER";
    local v61 = nil;
    local v62 = false;
    local v63 = 0;
    local v64 = nil;
    local v65 = nil;
    local v66 = nil;
    local v67 = nil;
    local v68 = 0;
    local v69 = false;
    local v70 = nil;
    local v71 = nil;
    local v72 = 0;
    local v73 = false;
    local v74 = 0;
    local v75 = nil;
    local v76 = false;
    local v77 = 1;
    local v78 = false;
    local v79 = 0;
    local v80 = false;
    local v81 = nil;
    local v82 = nil;
    local v83 = 1;
    local v84 = 0;
    local v85 = nil;
    local v86 = false;
    local v87 = false;
    local v88 = nil;
    local v89 = "";
    local v90 = false;
    local v91 = 1;

    for _, v in ipairs(pt.p) do
        local n = v.n;
        local k = v.k;

        if k == "Curve" then
            if n == "initialScale" then
                v67 = v.kf;
            elseif n == "initialAlpha" then
                v71 = v.kf;
            elseif n == "initialAngle" then
                v85 = v.kf;
            end;
        elseif k == "VectorTo" then
            table.insert(v54, v);
        elseif k == "OnFinish" then
            if v.spawn and v.spawn ~= "" then
                v88 = v.spawn;
            end;
        else
            local v92 = evalProp(v, p47, p48);

            if v92 ~= nil then
                if n == "sprite" then
                    v89 = tostring(v92);
                elseif n == "lifeTime" and type(v92) == "number" then
                    v58 = math.max(0.04, v92);
                elseif n == "offset" or n == "posOffset" then
                    if type(v92) == "table" then
                        v55 = v55 + (v92[1] or 0) * p47.facing;
                        v56 = v56 + (v92[2] or 0);
                    end;
                elseif n == "targetPosOffset" and type(v92) == "table" then
                    v57 = v57 + (v92[1] or 0);
                    v53 = v53 + (v92[2] or 0);
                elseif n == "initialVelocity" and type(v92) == "table" then
                    v74 = (v92[1] or 0) * p47.facing;
                    v79 = v92[2] or 0;
                elseif n == "finalVelocity" and type(v92) == "table" then
                    v82 = (v92[1] or 0) * p47.facing;
                    v75 = v92[2] or 0;
                elseif n == "interpolateVelocity" then
                    v69 = v92 == true;
                elseif n == "useGravity" then
                    v73 = v92 == true;
                elseif n == "gravityVector" and type(v92) == "table" then
                    v63 = v92[1] or 0;
                    v72 = v92[2] or 0;
                elseif n == "initialScale" then
                    if type(v92) == "number" then
                        v91 = v92;
                        v77 = v91;
                        local v93 = v91;
                        v91 = v77;
                        v93 = v77;
                    elseif type(v92) == "table" then
                        v91 = v92[1] or 1;
                        v77 = v92[2] or v92[1] or 1;
                    end;
                elseif n == "finalScale" then
                    if type(v92) == "number" then
                        v66 = v92;
                        v65 = v66;
                        local v94 = v66;
                        v66 = v65;
                        v94 = v65;
                    elseif type(v92) == "table" then
                        v65 = v92[1] or 1;
                        v66 = v92[2] or v92[1] or 1;
                    end;
                elseif n == "initialAlpha" and type(v92) == "number" then
                    v83 = math.clamp(v92, 0, 1);
                elseif n == "finalAlpha" and type(v92) == "number" then
                    v64 = math.clamp(v92, 0, 1);
                elseif n == "initialAngle" and type(v92) == "number" then
                    v68 = v92;
                elseif n == "finalAngle" and type(v92) == "number" then
                    v61 = v92;
                elseif n == "initialRotationRate" and type(v92) == "number" then
                    v84 = v92;
                elseif n == "rotateWithVelocity" then
                    v62 = v92 == true;
                elseif n == "flipX" then
                    v86 = v92 == true and true or v92 == 1;
                elseif n == "flipY" then
                    v87 = v92 == true and true or v92 == 1;
                elseif n == "renderAlignment" then
                    v60 = tostring(v92);
                elseif n == "relativeToEmitter" then
                    v59 = v92 == true;
                elseif n == "inSpecificOrder" then
                    v78 = v92 == true;
                elseif n == "isBackgroundParticle" then
                    v80 = v92 == true;
                elseif n == "useAvatarShadow" then
                    v76 = v92 == true;
                elseif n == "rainbowShift" then
                    v90 = v92 == true;
                elseif n == "initalRGB" or n == "initialRGB" then
                    v81 = rgbFromAny(v92);
                elseif n == "finalRGB" then
                    v70 = rgbFromAny(v92);
                end;
            end;
        end;
    end;

    if pt.usePlayerFacing == true and p47.facing < 0 then
        v86 = not v86;
    end;

    local v95 = p45.sp and p45.sp[v89];

    if not (v76 or v95 and (v95.s and v95.s ~= "")) then
        return;
    end;

    local v96 = p49 + v55;
    local v97 = p50 + v56;

    for _, v in ipairs(v54) do
        local v98 = p47.targetPx.X + v57 - v96;
        local v99 = p47.targetPx.Y + v53 - v97;
        local v100;

        if v.duration == "lifeTime" or type(v.duration) ~= "number" then
            v100 = v58;
        else
            v100 = math.max(0.05, v.duration);
        end;

        local v101 = type(v.x) ~= "number" and 1 or v.x;
        local v102 = v98 / v100 * v101;
        local v103 = v99 / v100 * v101;
        local v104;

        if type(v.angle) == "number" and v.angle ~= 0 then
            local math_rad_ret = math.rad(v.angle);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_sin_ret = math.sin(math_rad_ret);
            v104 = v102 * math_cos_ret - v103 * math_sin_ret;
            v103 = v102 * math_sin_ret + v103 * math_cos_ret;
        else
            v104 = v102;
        end;

        if type(v.upSpeed) == "number" then
            v103 = v103 - v.upSpeed;
        end;

        if v.n == "finalVelocity" then
            v82 = v104;
            v75 = v103;
        else
            v79 = v103;
            v74 = v104;
        end;
    end;

    if em and (em.att == "contextRotation" and p52 ~= nil) then
        v68 = v68 + p52;
    end;

    if not v73 then
        v63 = 0;
        v72 = 0;
    end;

    local v105 = not v95 and {} or collectFramesForSprite(p45, p46, v89, v95);
    local v106 = 1;
    local v107 = false;

    if pt.randomSpriteFrame == true and #v105 > 1 then
        v106 = math.random(1, #v105);
        v107 = true;
    elseif pt.alternateSpriteFrameWithPunch == true and #v105 > 1 then
        if p43.lastPunchSeq ~= p47.punchSeq then
            p43.lastPunchSeq = p47.punchSeq;
            p43.punchParity = (p43.punchParity + 1) % #v105;
        end;

        v106 = p43.punchParity + 1;
        v107 = true;
    elseif pt.particleIndexSpriteFrame == true and #v105 > 1 then
        v106 = (p51 - 1) % #v105 + 1;
        v107 = true;
    end;

    local v108;

    if v76 then
        u3 = u3 + 1;
        v108 = u3;
    else
        v108 = 0;
    end;

    local v109 = p47.worldPos.X / u1;
    local v110 = -p47.worldPos.Y / u1;
    local particles = p43.particles;
    local v111 = {
        born = p47.now,
        life = v58,
        sheet = not (v95 and v95.s) and "" or v95.s
    };
    local v112;

    if v95 then
        v112 = v95.smooth == true;
    else
        v112 = false;
    end;

    v111.smooth = v112;
    v111.sw = v95 and (v95.w or 32) or 0;
    v111.sh = v95 and (v95.h or 32) or 0;
    v111.frames = v105;
    v111.inSpecificOrder = v78;
    v111.animateFrames = (v78 or not v107) and #v105 > 1;
    v111.frameIdx = v106;
    v111.useAvatarShadow = v76;
    v111.rainbowShift = v90;
    v111.shadowId = v108;
    v111.relative = v59;

    if not v59 then
        v96 = v109 + v96;
    end;

    v111.wx = v96;

    if not v59 then
        v97 = v110 + v97;
    end;

    v111.wy = v97;
    v111.vx = v74;
    v111.vy = v79;
    v111.finalVx = v82;
    v111.finalVy = v75;
    v111.interpVel = v69;
    v111.gx = v63;
    v111.gy = v72;
    v111.scaleX = v91;
    v111.scaleY = v77;
    v111.finalScaleX = v65;
    v111.finalScaleY = v66;
    v111.scaleCurve = v67;
    v111.alpha = v83;
    v111.finalAlpha = v64;
    v111.alphaCurve = v71;
    v111.angle = v68;
    v111.finalAngle = v61;
    v111.rotRate = v84;
    v111.angleCurve = v85;
    v111.rotWithVel = v62;
    v111.flipX = v86;
    v111.flipY = v87;
    v111.align = v60;
    v111.rgb = v81;
    v111.finalRgb = v70;
    v111.bg = v80;
    local v113;

    if type(p44.secondary) == "string" and p44.secondary ~= "" then
        v113 = p44.secondary;
    else
        v113 = nil;
    end;

    v111.secondary = v113;
    v111.onFinish = v88;
    v111.lastTrailAt = p47.now;
    table.insert(particles, v111);
end;

function u2.TriggerUpdate(p114: table, p115: string, p116: any, p117: any, p118: any, p119: table, p120: number, p121: number, p122: boolean?, p123: number?) -- Line: 487
    -- upvalues: evalProp (copy), computeEmitterAnchor (copy), spawnOne (copy)
    local v124 = p116.ps and p116.ps[p115];

    if not v124 then
        return;
    end;

    local v125 = p114.systems[p115];

    if not v125 then
        v125 = {
            active = false,
            lastEmitAt = (-1 / 0),
            nextInterval = 0,
            emitted = 0,
            lastPunchSeq = -1,
            punchParity = 0,
            startedAt = p118.now,
            particles = {}
        };
        p114.systems[p115] = v125;
    end;

    if not v125.active or p122 then
        v125.active = true;
        v125.startedAt = p118.now;
        v125.lastEmitAt = (-1 / 0);
        v125.emitted = 0;
    end;

    local em = v124.em;
    local v126 = false;
    local v127 = false;
    local v128 = 0;
    local v129 = 0;
    local v130 = 0.15;
    local v131 = 1;
    local v132 = 1;

    if em and em.p then
        for _, v in ipairs(em.p) do
            local n = v.n;
            local v133 = evalProp(v, p118, p119);

            if v133 ~= nil then
                if n == "infParticles" then
                    v126 = v133 == true;
                elseif n == "infLifeTime" then
                    v127 = v133 == true;
                elseif n == "lifeTime" and type(v133) == "number" then
                    v128 = v133;
                elseif (n == "delayTimer" or n == "delay") and type(v133) == "number" then
                    v129 = v133;
                elseif n == "emissionInterval" and type(v133) == "number" then
                    v130 = math.max(0.03, v133);
                elseif n == "particlesPerEmission" and type(v133) == "number" then
                    local math_floor_ret = math.floor(v133);
                    v131 = math.clamp(math_floor_ret, 1, 12);
                elseif n == "particlesToEmit" and type(v133) == "number" then
                    local math_floor_ret = math.floor(v133);
                    v132 = math.max(1, math_floor_ret);
                end;
            end;
        end;
    end;

    if not (p122 or (v127 or (v128 <= 0 or (v128 >= p118.now - v125.startedAt or v125.lastPunchSeq == p118.punchSeq and p118.now - v125.lastEmitAt <= math.max(v128, 0.2))))) then
        v125.startedAt = p118.now;
        v125.emitted = 0;
        v125.lastEmitAt = (-1 / 0);
    end;

    local v134 = p118.now - v125.startedAt;

    if not p122 then
        if not (v127 or (v128 <= 0 or v128 >= v134)) then
            return;
        end;

        if not v126 and v132 <= v125.emitted then
            return;
        end;

        if v125.lastEmitAt == (-1 / 0) then
            if v129 > 0.05 and v134 < v129 * 0.5 then
                return;
            end;
        else
            if v129 > 0 and v130 == 0.15 then
                v130 = v129;
            end;

            if p118.now - v125.lastEmitAt < v130 then
                return;
            end;
        end;
    end;

    v125.lastEmitAt = p118.now;
    local v135, v136 = computeEmitterAnchor(em, p118, p120, p121, p119, p123);

    for i = 1, v131 do
        if not v126 and v132 <= v125.emitted then
            break;
        end;

        v125.emitted = v125.emitted + 1;
        spawnOne(v125, v124, p116, p117, p118, p119, v135, v136, v125.emitted, p123);
        local _ = i;
    end;

    v125.lastPunchSeq = p118.punchSeq;
end;

function u2.SwitchOff(p137: table, p138: string) -- Line: 577
    local v139 = p137.systems[p138];

    if v139 then
        v139.active = false;
        v139.emitted = 0;
        v139.lastEmitAt = (-1 / 0);
    end;
end;

function u2.StepAll(p140: table, p141: any, p142: any, p143: any, p144: table?) -- Line: 586
    -- upvalues: u1 (copy), u2 (copy)
    local now = p141.now;
    local dt = p141.dt;
    local v145 = p141.worldPos.X / u1;
    local v146 = -p141.worldPos.Y / u1;
    local v147 = {};
    local v148 = {};

    for _, v in pairs(p140.systems) do
        local particles = v.particles;

        for i = #particles, 1, -1 do
            local v149 = particles[i];
            local v150 = now - v149.born;
            local v151;

            if v149.life <= v150 then
                if v149.onFinish then
                    local v152;

                    if v149.relative then
                        v152 = v149.wx;
                    else
                        v152 = v149.wx - v145;
                    end;

                    local v153;

                    if v149.relative then
                        v153 = v149.wy;
                    else
                        v153 = v149.wy - v146;
                    end;

                    table.insert(v147, {
                        name = v149.onFinish,
                        lx = v152,
                        ly = v153
                    });
                end;

                table.remove(particles, i);
                v151 = i;
            else
                local math_clamp_ret = math.clamp(v150 / v149.life, 0, 1);
                local _ = v149.vx;
                local _ = v149.vy;
                local v154, v155;

                if v149.interpVel and (v149.finalVx and v149.finalVy) then
                    v154 = v149.vx + (v149.finalVx - v149.vx) * math_clamp_ret;
                    v155 = v149.vy + (v149.finalVy - v149.vy) * math_clamp_ret;
                else
                    v149.vx = v149.vx + v149.gx * dt;
                    v149.vy = v149.vy + v149.gy * dt;
                    v154 = v149.vx;
                    v155 = v149.vy;
                end;

                v149.wx = v149.wx + v154 * dt;
                v149.wy = v149.wy + v155 * dt;

                if v149.secondary and now - v149.lastTrailAt >= 0.04 then
                    v149.lastTrailAt = now;
                    local v156;

                    if v149.relative then
                        v156 = v149.wx;
                    else
                        v156 = v149.wx - v145;
                    end;

                    local v157;

                    if v149.relative then
                        v157 = v149.wy;
                    else
                        v157 = v149.wy - v146;
                    end;

                    table.insert(v148, {
                        name = v149.secondary,
                        lx = v156,
                        ly = v157
                    });
                    v151 = i;
                else
                    v151 = i;
                end;
            end;
        end;
    end;

    if p142 and (p143 and p144) then
        for _, v in ipairs(v148) do
            u2.TriggerUpdate(p140, v.name, p142, p143, p141, p144, v.lx, v.ly, true);
        end;

        for _, v in ipairs(v147) do
            u2.TriggerUpdate(p140, v.name, p142, p143, p141, p144, v.lx, v.ly, true);
        end;
    end;
end;

function u2.EmitDrawCmds(p158: table, p159: string, p160: any, p161: number, p162: boolean, p163: table) -- Line: 645
    -- upvalues: u1 (copy), Vars (copy)
    local v164 = p158.systems[p159];

    if not v164 or #v164.particles == 0 then
        return;
    end;

    local now = p160.now;
    local v165 = p160.worldPos.X / u1;
    local v166 = -p160.worldPos.Y / u1;

    for _, v in ipairs(v164.particles) do
        local v167 = now - v.born;

        if v167 >= 0 and v.life > v167 then
            local math_clamp_ret = math.clamp(v167 / v.life, 0, 1);
            local v168;

            if v.relative then
                v168 = v.wx;
            else
                v168 = v.wx - v165;
            end;

            local v169;

            if v.relative then
                v169 = v.wy;
            else
                v169 = v.wy - v166;
            end;

            if math.abs(v168) <= 220 and math.abs(v169) <= 220 then
                local scaleX = v.scaleX;
                local scaleY = v.scaleY;

                if v.scaleCurve then
                    local v170 = Vars.EvalCurve(v.scaleCurve, math_clamp_ret);
                    scaleX = v170[1] or scaleX;
                    scaleY = v170[2] or (v170[1] or scaleY);
                elseif v.finalScaleX and v.finalScaleY then
                    scaleX = v.scaleX + (v.finalScaleX - v.scaleX) * math_clamp_ret;
                    scaleY = v.scaleY + (v.finalScaleY - v.scaleY) * math_clamp_ret;
                end;

                local alpha = v.alpha;

                if v.alphaCurve then
                    local v171 = Vars.EvalCurveScalar(v.alphaCurve, math_clamp_ret);
                    alpha = math.clamp(v171, 0, 1);
                elseif v.finalAlpha then
                    alpha = math.clamp(v.alpha + (v.finalAlpha - v.alpha) * math_clamp_ret, 0, 1);
                end;

                if alpha > 0.01 then
                    local v172 = v.angle + v.rotRate * v167;

                    if v.angleCurve then
                        v172 = Vars.EvalCurveScalar(v.angleCurve, math_clamp_ret);
                    elseif v.finalAngle then
                        v172 = v.angle + (v.finalAngle - v.angle) * math_clamp_ret;
                    elseif v.rotWithVel and (math.abs(v.vx) > 0.1 or math.abs(v.vy) > 0.1) then
                        local math_atan2_ret = math.atan2(v.vy, v.vx);
                        v172 = math.deg(math_atan2_ret);
                    end;

                    local rgb = v.rgb;

                    if v.rainbowShift then
                        local math_sin_ret = math.sin(now * 1000 % 10000 / 10000 * 3.141592653589793 * 2);
                        rgb = Color3.fromHSV(math.clamp(math_sin_ret * 0.5 + 0.5, 0, 1), 1, 1);
                    elseif rgb and v.finalRgb then
                        rgb = rgb:Lerp(v.finalRgb, math_clamp_ret);
                    end;

                    if v.useAvatarShadow then
                        table.insert(p163, {
                            sheet = "",
                            sx = 0,
                            sy = 0,
                            sw = 0,
                            sh = 0,
                            w = 0,
                            h = 0,
                            rot = 0,
                            flipX = false,
                            flipY = false,
                            shadow = false,
                            avatarShadow = true,
                            z = v.bg and 1 or p161,
                            behind = v.bg or p162,
                            x = v168,
                            y = v169 - (p160.torsoY + 32),
                            alpha = alpha,
                            tint = rgb,
                            shadowId = v.shadowId
                        });
                    else
                        local frameIdx = v.frameIdx;

                        if v.animateFrames and #v.frames > 1 then
                            local v173 = #v.frames;
                            local v174 = math.floor(math_clamp_ret * #v.frames) + 1;
                            frameIdx = math.min(v173, v174);
                        end;

                        local v175 = v.frames[frameIdx] or v.frames[1];

                        if v175 then
                            local sw = v.sw;
                            local math_abs_ret = math.abs(scaleX);
                            local v176 = sw * math.max(0.05, math_abs_ret);
                            local sh = v.sh;
                            local math_abs_ret2 = math.abs(scaleY);
                            local v177 = sh * math.max(0.05, math_abs_ret2);
                            local v178 = v168 - v176 * 0.5;
                            local v179 = v169 - v177 * 0.5;

                            if v.align == "DOWN_CENTER" then
                                v179 = v169 - v177;
                            elseif v.align == "UPPER_CENTER" then
                                v179 = v169;
                            elseif v.align == "LEFT_CENTER" then
                                v178 = v168;
                            elseif v.align == "RIGHT_CENTER" then
                                v178 = v168 - v176;
                            end;

                            if v172 ~= 0 and v.align ~= "CENTER" then
                                local v180 = v178 + v176 * 0.5 - v168;
                                local v181 = v179 + v177 * 0.5 - v169;
                                local v182;

                                if v172 == 0 then
                                    v182 = v180;
                                else
                                    local math_rad_ret = math.rad(v172);
                                    local math_cos_ret = math.cos(math_rad_ret);
                                    local math_sin_ret = math.sin(math_rad_ret);
                                    v182 = v180 * math_cos_ret - v181 * math_sin_ret;
                                    v181 = v180 * math_sin_ret + v181 * math_cos_ret;
                                end;

                                v178 = v168 + v182 - v176 * 0.5;
                                v179 = v169 + v181 - v177 * 0.5;
                            end;

                            table.insert(p163, {
                                shadow = false,
                                z = v.bg and 1 or p161,
                                behind = v.bg or p162,
                                sheet = v.sheet,
                                sx = (v175[1] or 0) * v.sw,
                                sy = (v175[2] or 0) * v.sh,
                                sw = v.sw,
                                sh = v.sh,
                                x = v178,
                                y = v179,
                                w = v176,
                                h = v177,
                                rot = v172,
                                flipX = v.flipX,
                                flipY = v.flipY,
                                alpha = alpha,
                                tint = rgb,
                                smooth = v.smooth
                            });
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u2.EmitAllUnrendered(p183: table, p184: table, p185: any, p186: table) -- Line: 778
    -- upvalues: u2 (copy)
    for i, v in pairs(p183.systems) do
        if not p184[i] and #v.particles > 0 then
            u2.EmitDrawCmds(p183, i, p185, 66, false, p186);
        end;
    end;
end;

return u2;