-- Decompiled with Potassium's decompiler.

local Vars = require(script.Parent.Vars);
local Conditions = require(script.Parent.Conditions);
local StateMachine = require(script.Parent.StateMachine);
require(script.Parent.Animations);
local Particles = require(script.Parent.Particles);
local v1 = {};
local u2 = {
    NORMAL = 0,
    HAPPY = 1,
    E_HAPPY = 1,
    SAD = 2,
    JUMP_UP = 1,
    JUMP_DOWN = 2,
    MAD = 4,
    ANGRY = 4
};

local function rotateVec(p3: number, p4: number, p5: number) -- Line: 76
    if p5 == 0 then
        return p3, p4;
    end;

    local math_rad_ret = math.rad(p5);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    return p3 * math_cos_ret - p4 * math_sin_ret, p3 * math_sin_ret + p4 * math_cos_ret;
end;

local function alignTopLeft(p6: string, p7: number, p8: number, p9: number, p10: number) -- Line: 83
    if p6 == "DOWN_CENTER" then
        return p7 - p9 * 0.5, p8 - p10;
    end;

    if p6 == "UPPER_CENTER" then
        return p7 - p9 * 0.5, p8;
    end;

    if p6 == "LEFT_CENTER" then
        return p7, p8 - p10 * 0.5;
    end;

    if p6 == "RIGHT_CENTER" then
        return p7 - p9, p8 - p10 * 0.5;
    end;

    if p6 == "DOWN_LEFT" then
        return p7, p8 - p10;
    end;

    if p6 == "DOWN_RIGHT" then
        return p7 - p9, p8 - p10;
    end;

    if p6 == "UPPER_LEFT" then
        return p7, p8;
    end;

    if p6 == "UPPER_RIGHT" then
        return p7 - p9, p8;
    end;

    return p7 - p9 * 0.5, p8 - p10 * 0.5;
end;

local function parseColor(p11) -- Line: 106
    if type(p11) ~= "table" or #p11 < 3 then
        return nil;
    end;

    local v12 = p11[1] or 255;
    local v13 = p11[2] or 255;
    local v14 = p11[3] or 255;

    if v12 <= 1 and (v13 <= 1 and v14 <= 1) then
        return Color3.new(math.clamp(v12, 0, 1), math.clamp(v13, 0, 1), (math.clamp(v14, 0, 1)));
    end;

    return Color3.fromRGB(math.clamp(v12, 0, 255), math.clamp(v13, 0, 255), (math.clamp(v14, 0, 255)));
end;

local function resolveVec3(p15: any, p16: table) -- Line: 117
    -- upvalues: Vars (copy)
    if type(p15) == "table" then
        return p15[1] or 0, p15[2] or 0, p15[3] or 0;
    end;

    if type(p15) == "string" then
        local Any = Vars.GetAny(p15, p16.ctx, p16.custom);

        if type(Any) == "table" then
            return Any[1] or 0, Any[2] or 0, Any[3] or 0;
        end;

        if type(Any) == "number" then
            return Any, 0, 0;
        end;
    elseif type(p15) == "number" then
        return p15, 0, 0;
    end;

    return 0, 0, 0;
end;

local function resolveAngle(p17: any, p18: table) -- Line: 133
    -- upvalues: Vars (copy)
    if type(p17) == "number" then
        return p17;
    end;

    if type(p17) == "table" then
        return p17[1] or 0;
    end;

    if type(p17) == "string" then
        local Any = Vars.GetAny(p17, p18.ctx, p18.custom);

        if type(Any) == "number" then
            return Any;
        end;

        if type(Any) == "table" then
            return Any[1] or 0;
        end;
    end;

    return 0;
end;

local function cloneState(p19: table) -- Line: 144
    return {
        tx = p19.tx,
        ty = p19.ty,
        rot = p19.rot,
        sx = p19.sx,
        sy = p19.sy,
        flipX = p19.flipX,
        flipY = p19.flipY,
        tint = p19.tint
    };
end;

local function runList(p20: table, p21: table, p22: table) -- Line: 153
    -- upvalues: StateMachine (copy), Conditions (copy), runList (copy), resolveVec3 (copy), resolveAngle (copy), parseColor (copy), Vars (copy), u2 (copy), Particles (copy), alignTopLeft (copy)
    local ctx = p21.ctx;
    local sm = p21.sm;
    local anim = p21.anim;
    local doc = p21.doc;

    for _, v in ipairs(p20) do
        if not (v.onState and not StateMachine.Matches(sm, v.onState) or v.onAction and not StateMachine.MatchesAction(ctx, v.onAction)) then
            local t = v.t;

            if t == "StopIf" then
                if Conditions.Eval(v.cond, ctx, p21.custom, anim.finished, sm.current) then
                    return true;
                end;
            elseif t == "Group" and v.acts then
                runList(v.acts, p21, {
                    tx = p22.tx,
                    ty = p22.ty,
                    rot = p22.rot,
                    sx = p22.sx,
                    sy = p22.sy,
                    flipX = p22.flipX,
                    flipY = p22.flipY,
                    tint = p22.tint
                });
            elseif t == "Translate" then
                local v23, v24 = resolveVec3(v.v, p21);

                if p22.flipX then
                    v23 = -v23;
                end;

                local v25;

                if p22.rot == 0 then
                    v25 = v23;
                else
                    local rot = p22.rot;

                    if rot == 0 then
                        v25 = v23;
                    else
                        local math_rad_ret = math.rad(rot);
                        local math_cos_ret = math.cos(math_rad_ret);
                        local math_sin_ret = math.sin(math_rad_ret);
                        v25 = v23 * math_cos_ret - v24 * math_sin_ret;
                        v24 = v23 * math_sin_ret + v24 * math_cos_ret;
                    end;
                end;

                p22.tx = p22.tx + v25;
                p22.ty = p22.ty + v24;
            elseif t == "Rotate" then
                local v26 = resolveAngle(v.v, p21);

                if v.force then
                    p22.rot = v26;
                else
                    if p22.flipX then
                        v26 = -v26;
                    end;

                    p22.rot = p22.rot + v26;
                end;
            elseif t == "Scale" then
                local v27, v28 = resolveVec3(v.v, p21);

                if v27 ~= 0 then
                    p22.sx = p22.sx * v27;
                end;

                if v28 == 0 then
                    if v27 ~= 0 then
                        p22.sy = p22.sy * v27;
                    end;
                else
                    p22.sy = p22.sy * v28;
                end;
            elseif t == "ContextUpdate" then
                local type2 = v.type;
                local sets = v.sets;

                if type2 == "SetFlip" and (sets and type(sets.flip) == "table") then
                    p22.flipX = (sets.flip[1] or 0) ~= 0;
                    p22.flipY = (sets.flip[2] or 0) ~= 0;
                elseif type2 == "PositionSinPulse" and sets then
                    local v29 = (type(sets.period) ~= "number" or sets.period <= 0) and 1000 or sets.period;
                    local v30 = type(sets.scale) ~= "number" and 1 or sets.scale;
                    local math_sin_ret = math.sin(ctx.now * 1000 % v29 / v29 * 3.141592653589793 * 2);
                    p22.tx = p22.tx + (p22.flipX and -1 or 1) * (sets.clamp == true and math_sin_ret < 0 and 0 or math_sin_ret) * v30;
                elseif type2 == "SetTint" and sets then
                    local v31 = parseColor(sets.tint);

                    if v31 then
                        p22.tint = v31;
                    end;
                elseif type2 == "PositionFootY" then
                    p22.ty = p22.ty + ctx.footY;
                end;
            elseif t == "ArithmethicOperation" then
                Vars.ApplyArithmetic(v.op or "Set", v.lhs or "", v.rhs or "", ctx, p21.custom);
            elseif t == "RandomValueOperation" then
                if v.var and v.var ~= "" then
                    local v32 = v.min or 0;
                    local v33 = v.max or 1;
                    p21.custom[v.var] = v32 + math.random() * (v33 - v32);
                end;
            elseif t == "AvatarTransform" then
                local cls = v.cls;
                local sets = v.sets;

                if cls == "Face" and (sets and sets.face) then
                    local v34 = u2[string.upper((tostring(sets.face)))];

                    if v34 then
                        p21.transforms.face = v34;
                    end;
                elseif cls == "ArmAngle" and sets then
                    local v35 = tostring(sets.armName or "arm1Angle");
                    local v36 = v35 == "arm1Angle";
                    local v37 = v35 == "arm2Angle";
                    local v38 = (type(sets.pulseArmRate) ~= "number" or type(sets.pulseArmScale) ~= "number") and 0 or math.sin(ctx.now * sets.pulseArmRate) * sets.pulseArmScale;
                    local v39 = (type(sets.angleOffset) ~= "number" and 0 or sets.angleOffset) + v38;

                    if sets.pointTowardsPunchTarget == true then
                        if v36 then
                            p21.transforms.arm1Target = true;

                            if v39 ~= 0 then
                                p21.transforms.arm1Offset = v39;
                            end;
                        end;

                        if v37 then
                            p21.transforms.arm2Target = true;

                            if v39 ~= 0 then
                                p21.transforms.arm2Offset = v39;
                            end;
                        end;
                    elseif v.curves and (v.curves[1] and v.curves[1].kf) then
                        local v40 = (type(sets.animTime) ~= "number" or sets.animTime <= 0) and 250 or sets.animTime;
                        local math_clamp_ret = math.clamp(p21.spin.punchAge * 1000 / v40, 0, 1);
                        local v41 = Vars.EvalCurveScalar(v.curves[1].kf, math_clamp_ret) + v39;

                        if v36 then
                            p21.transforms.arm1Angle = v41;
                            p21.transforms.arm1Additive = false;
                        elseif v37 then
                            p21.transforms.arm2Angle = v41;
                            p21.transforms.arm2Additive = false;
                        end;
                    else
                        local armAngle = sets.armAngle;

                        if type(armAngle) == "string" then
                            local Any = Vars.GetAny(armAngle, ctx, p21.custom);
                            armAngle = type(Any) ~= "number" and 0 or Any;
                        end;

                        if type(armAngle) == "number" then
                            if sets.isAdditive == true and math.abs(armAngle) >= 180 then
                                if v36 then
                                    local spin = p21.spin;
                                    spin.arm1Spin = spin.arm1Spin + armAngle * ctx.dt;
                                    p21.transforms.arm1Angle = p21.spin.arm1Spin + v39;
                                    p21.transforms.arm1Additive = false;
                                elseif v37 then
                                    local spin = p21.spin;
                                    spin.arm2Spin = spin.arm2Spin + armAngle * ctx.dt;
                                    p21.transforms.arm2Angle = p21.spin.arm2Spin + v39;
                                    p21.transforms.arm2Additive = false;
                                end;
                            elseif v36 then
                                p21.transforms.arm1Angle = armAngle + v39;
                                p21.transforms.arm1Additive = sets.isAdditive == true;
                            elseif v37 then
                                p21.transforms.arm2Angle = armAngle + v39;
                                p21.transforms.arm2Additive = sets.isAdditive == true;
                            end;
                        end;
                    end;
                elseif cls == "Scale" and (sets and type(sets.targetScale) == "table") then
                    p21.transforms.scale = Vector2.new(sets.targetScale[1] or 1, sets.targetScale[2] or (sets.targetScale[1] or 1));
                end;
            elseif t == "ParticleSystemUpdate" and v.name then
                if not (ctx.isMannequin or ctx.headOnly) then
                    Particles.TriggerUpdate(p21.particles, v.name, doc, anim, ctx, p21.custom, p21.originX + p22.tx, p21.originY + p22.ty, p21.burst, p22.rot);
                end;
            elseif t == "ParticleSystemOff" and v.name then
                Particles.SwitchOff(p21.particles, v.name);
            elseif t == "ParticleSystemRender" and v.name then
                p21.renderedSystems[v.name] = true;
                Particles.EmitDrawCmds(p21.particles, v.name, ctx, p21.z, p21.behind, p21.draws);
            elseif t == "SpriteRender" then
                local name = v.name;
                local v42 = doc.sp and doc.sp[name];

                if v42 and (v42.s and v42.s ~= "") then
                    local v43 = anim.spriteMods[name];

                    if not v43 or v43.visible then
                        local v44;

                        if v43 and v43.fx then
                            v44 = v43.fx;
                        else
                            v44 = v42.fx;
                        end;

                        local v45 = v44 or 0;
                        local v46;

                        if v43 and v43.fy then
                            v46 = v43.fy;
                        else
                            v46 = v42.fy;
                        end;

                        local v47 = v46 or 0;
                        local v48 = v42.w or 32;
                        local v49 = v42.h or 32;
                        local v50 = p22.sx * (v.scale and (v.scale[1] or 1) or 1) * (not v43 and 1 or v43.sx);
                        local v51 = p22.sy * (v.scale and (v.scale[2] or (v.scale[1] or 1)) or 1) * (not v43 and 1 or v43.sy);
                        local v52 = not v43 and 1 or v43.alpha;

                        if v52 > 0.01 then
                            local v53 = (v.off and (v.off[1] or 0) or 0) + (not v43 and 0 or v43.ox);

                            if p22.flipX then
                                v53 = -v53;
                            end;

                            local v54 = v53 * p22.sx;
                            local v55 = ((v.off and (v.off[2] or 0) or 0) + (not v43 and 0 or v43.oy)) * p22.sy;
                            local v56 = p22.rot + (not v43 and 0 or v43.rot);
                            local v57;

                            if v.rotOff then
                                local rot = p22.rot;

                                if rot == 0 then
                                    v57 = v54;
                                else
                                    local math_rad_ret = math.rad(rot);
                                    local math_cos_ret = math.cos(math_rad_ret);
                                    local math_sin_ret = math.sin(math_rad_ret);
                                    v57 = v54 * math_cos_ret - v55 * math_sin_ret;
                                    v55 = v54 * math_sin_ret + v55 * math_cos_ret;
                                end;
                            else
                                v57 = v54;
                            end;

                            local v58 = p21.originX + p22.tx + v57;
                            local v59 = p21.originY + p22.ty + v55;

                            if v.rotTgt or v.stretch then
                                local v60 = ctx.targetPx.X - v58;
                                local v61 = ctx.targetPx.Y - v59;
                                local math_atan2_ret = math.atan2(v61, v60);
                                v56 = math.deg(math_atan2_ret);

                                if p22.flipX then
                                    v56 = v56 + 180;
                                end;

                                if v.stretch then
                                    local v62 = (math.sqrt(v60 * v60 + v61 * v61) - 4) / math.max(1, v48);
                                    v50 = v50 * math.max(0.1, v62);
                                end;
                            end;

                            local v63 = v.useFixRot and (v.fixRot or 0) or v56;
                            local v64;

                            if v.flip == nil then
                                v64 = false;
                            else
                                v64 = (v.flip[1] or 0) ~= 0;
                            end;

                            local v65;

                            if v.flip == nil then
                                v65 = false;
                            else
                                v65 = (v.flip[2] or 0) ~= 0;
                            end;

                            local v66 = p22.flipX ~= v64;
                            local v67 = p22.flipY ~= v65;
                            local v68;

                            if ctx.facing < 0 and v.alignL then
                                v68 = v.alignL;
                            elseif ctx.facing >= 0 and v.alignR then
                                v68 = v.alignR;
                            else
                                v68 = v.align or "CENTER";
                            end;

                            local v69 = v48 * math.abs(v50);
                            local v70 = v49 * math.abs(v51);
                            local v71, v72 = alignTopLeft(v68, v58, v59, v69, v70);

                            if v63 ~= 0 then
                                if v.rotPt then
                                    local v73 = (v.rotPt[1] or 0) * p22.sx;

                                    if p22.flipX then
                                        v73 = -v73;
                                    end;

                                    v58 = v58 + v73;
                                    v59 = v59 + (v.rotPt[2] or 0) * p22.sy;
                                end;

                                local v74 = v71 + v69 * 0.5 - v58;
                                local v75 = v72 + v70 * 0.5 - v59;
                                local v76;

                                if v63 == 0 then
                                    v76 = v74;
                                else
                                    local math_rad_ret = math.rad(v63);
                                    local math_cos_ret = math.cos(math_rad_ret);
                                    local math_sin_ret = math.sin(math_rad_ret);
                                    v76 = v74 * math_cos_ret - v75 * math_sin_ret;
                                    v75 = v74 * math_sin_ret + v75 * math_cos_ret;
                                end;

                                v71 = v58 + v76 - v69 * 0.5;
                                v72 = v59 + v75 - v70 * 0.5;
                            end;

                            local tint = p22.tint;

                            if v.tint ~= nil then
                                tint = parseColor(v.tint) or tint;
                            end;

                            table.insert(p21.draws, {
                                z = p21.z,
                                behind = p21.behind,
                                sheet = v42.s,
                                sx = v45 * v48,
                                sy = v47 * v49,
                                sw = v48,
                                sh = v49,
                                x = v71,
                                y = v72,
                                w = v69,
                                h = v70,
                                rot = v63,
                                flipX = v66,
                                flipY = v67,
                                alpha = v52,
                                tint = tint,
                                shadow = v.shadow ~= false,
                                smooth = v42.smooth == true
                            });
                        end;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

function v1.RunHook(p77: any, p78: table) -- Line: 403
    -- upvalues: runList (copy)
    if not (p77 and p77.acts) then
        return;
    end;

    local v79 = {
        tx = 0,
        ty = 0,
        sx = 1,
        sy = 1,
        flipY = false,
        rot = p78.baseRot
    };
    local v80;

    if p78.flipXOverride == nil then
        v80 = p78.ctx.facing < 0;
    else
        v80 = p78.flipXOverride;
    end;

    v79.flipX = v80;
    v79.tint = p78.clothingTint;
    runList(p77.acts, p78, v79);
end;

return v1;