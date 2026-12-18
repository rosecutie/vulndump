-- Decompiled with Potassium's decompiler.

local Vars = require(script.Parent.Vars);
local StateMachine = require(script.Parent.StateMachine);
local v1 = {
    New = function() -- Line: 30, Name: New
        return {
            timers = {},
            finished = {},
            spriteMods = {},
            spriteAnimFrames = {}
        };
    end
};

local function ensureMod(p2: table, p3: string) -- Line: 39
    local v4 = p2[p3];

    if not v4 then
        v4 = {
            ox = 0,
            oy = 0,
            sx = 1,
            sy = 1,
            alpha = 1,
            rot = 0,
            visible = true
        };
        p2[p3] = v4;
    end;

    return v4;
end;

local function isTriggered(p5, p6, p7) -- Line: 48
    -- upvalues: StateMachine (copy)
    if p5.facing then
        if p5.facing == "LEFT" and p7.facing >= 0 then
            return false;
        end;

        if p5.facing == "RIGHT" and p7.facing < 0 then
            return false;
        end;
    end;

    local v8;

    if p5.onState == nil then
        v8 = false;
    else
        v8 = p5.onState ~= "";
    end;

    local v9;

    if p5.onAction == nil then
        v9 = false;
    else
        v9 = p5.onAction ~= "";
    end;

    if v8 and v9 then
        local v10 = StateMachine.Matches(p6, p5.onState) and StateMachine.MatchesAction(p7, p5.onAction);

        return v10;
    end;

    if v8 then
        return StateMachine.Matches(p6, p5.onState);
    end;

    if v9 then
        return StateMachine.MatchesAction(p7, p5.onAction);
    end;

    return p5.auto == true;
end;

local function stepFrames(p11: table?, p12: number, p13: number, p14: boolean) -- Line: 65
    if not p11 or #p11 == 0 then
        return nil, nil, true;
    end;

    local v15 = #p11;

    if v15 == 1 or p13 <= 0 then
        return p11[1][1], p11[1][2], p13 <= p12;
    end;

    local v16 = false;

    if p14 then
        local v17 = math.floor(p12 % p13 / p13 * v15) + 1;

        if v15 >= v17 then
            v15 = v17;
        end;
    elseif p13 <= p12 then
        v16 = true;
    else
        local v18 = math.floor(p12 / p13 * v15) + 1;

        if v15 >= v18 then
            v15 = v18;
        end;
    end;

    local v19 = p11[v15];

    return v19[1], v19[2], v16;
end;

local function lerpVal(p20: any, p21: any, p22: number) -- Line: 90
    if type(p21) == "number" then
        if type(p20) ~= "number" then
            p20 = p21;
        end;

        return p20 + (p21 - p20) * p22;
    end;

    if type(p21) ~= "table" then
        return p21;
    end;

    local table_create_ret = table.create(#p21);

    if type(p20) ~= "table" then
        p20 = p21;
    end;

    for i = 1, #p21 do
        local v23 = p20[i] or 0;
        table_create_ret[i] = v23 + ((p21[i] or 0) - v23) * p22;
        local _ = i;
    end;

    return table_create_ret;
end;

function v1.Update(p24: table, p25: table?, p26: any, p27: any, p28: table) -- Line: 107
    -- upvalues: isTriggered (copy), stepFrames (copy), Vars (copy), lerpVal (copy)
    table.clear(p24.spriteMods);
    table.clear(p24.finished);

    if not p25 then
        return;
    end;

    local now = p27.now;
    local v29 = p27.dt * 1000;

    for i, v in ipairs(p25) do
        local v30 = isTriggered(v, p26, p27);
        local v31 = p24.timers[i];

        if v30 then
            if not v31 then
                p24.timers[i] = now;
                v31 = now;
            end;

            local math_max_ret = math.max(0, (now - v31) * 1000);
            local t = v.t;
            local name = v.name;
            local v32 = v.time or 0;
            local v33 = v.loop == true;
            local v34 = false;

            if t == "SpriteAnimation" then
                local v35, v36;
                v35, v36, v34 = stepFrames(v.frames, math_max_ret, v32, v33);
                local sprite = v.sprite;

                if sprite and (v35 and v36) then
                    local spriteMods = p24.spriteMods;
                    local v37 = spriteMods[sprite];

                    if not v37 then
                        v37 = {
                            ox = 0,
                            oy = 0,
                            sx = 1,
                            sy = 1,
                            alpha = 1,
                            rot = 0,
                            visible = true
                        };
                        spriteMods[sprite] = v37;
                    end;

                    v37.fx = v35;
                    v37.fy = v36;

                    if v.frames then
                        p24.spriteAnimFrames[sprite] = v.frames;
                    end;
                end;
            elseif t == "SequenceAnimation" and v.seq then
                local v38 = v;
                local v39 = 0;

                for _, v2 in ipairs(v.seq) do
                    v39 = v39 + (v2.time or 0);
                end;

                if v33 and v39 > 0 then
                    math_max_ret = math_max_ret % v39;
                end;

                local v40 = 0;
                local v41 = false;

                for i2, v2 in ipairs(v38.seq) do
                    local v42 = v2.time or 0;

                    if math_max_ret < v40 + v42 or i2 == #v38.seq then
                        local math_max_ret2 = math.max(0, math_max_ret - v40);
                        local frames = v2.frames;
                        local v43, v44;

                        if frames and #frames ~= 0 then
                            local v45 = #frames;

                            if v45 == 1 or v42 <= 0 then
                                v43 = frames[1][1];
                                v44 = frames[1][2];
                                v34 = v42 <= math_max_ret2;
                            else
                                v34 = false;

                                if v42 <= math_max_ret2 then
                                    v34 = true;
                                else
                                    local v46 = math.floor(math_max_ret2 / v42 * v45) + 1;

                                    if v45 >= v46 then
                                        v45 = v46;
                                    end;
                                end;

                                local v47 = frames[v45];
                                v43 = v47[1];
                                v44 = v47[2];
                            end;
                        else
                            v43 = nil;
                            v44 = nil;
                            v34 = true;
                        end;

                        local v48 = v2.sprite or v38.sprite;

                        if v48 and (v43 and v44) then
                            local spriteMods = p24.spriteMods;
                            local v49 = spriteMods[v48];

                            if not v49 then
                                v49 = {
                                    ox = 0,
                                    oy = 0,
                                    sx = 1,
                                    sy = 1,
                                    alpha = 1,
                                    rot = 0,
                                    visible = true
                                };
                                spriteMods[v48] = v49;
                            end;

                            v49.fx = v43;
                            v49.fy = v44;
                        end;

                        local v50 = not v33;

                        if v50 then
                            if i2 ~= #v38.seq then
                                v34 = false;
                            end;
                        else
                            v34 = v50;
                        end;

                        v41 = true;
                        break;
                    end;

                    v40 = v40 + v42;
                end;

                if not v41 then
                    v34 = true;
                end;
            elseif t == "SpriteSinPulseAnimation" and v.params then
                local sprite = v.sprite;

                if sprite then
                    local spriteMods = p24.spriteMods;
                    local v51 = spriteMods[sprite];

                    if not v51 then
                        v51 = {
                            ox = 0,
                            oy = 0,
                            sx = 1,
                            sy = 1,
                            alpha = 1,
                            rot = 0,
                            visible = true
                        };
                        spriteMods[sprite] = v51;
                    end;

                    for _, v2 in ipairs(v.params) do
                        local v52 = type(v2.period) ~= "number" and 1000 or v2.period;
                        local v53 = v52 <= 0 and 1000 or v52;
                        local v54 = type(v2.scale) ~= "number" and 1 or v2.scale;
                        local v55 = type(v2.offset) ~= "number" and 0 or v2.offset;
                        local v56 = math.sin(now * 1000 % v53 / v53 * 3.141592653589793 * 2) * v54 + v55;
                        local name2 = v2.name;

                        if name2 == "pos.y" then
                            v51.oy = v51.oy + v56;
                        elseif name2 == "pos.x" then
                            v51.ox = v51.ox + v56;
                        elseif name2 == "pos" then
                            v51.oy = v51.oy + v56;
                        elseif name2 == "scale.x" then
                            if v2.offset == nil then
                                v56 = 1 + v56;
                            end;

                            v51.sx = v51.sx * v56;
                        elseif name2 == "scale.y" then
                            if v2.offset == nil then
                                v56 = 1 + v56;
                            end;

                            v51.sy = v51.sy * v56;
                        elseif name2 == "alpha" then
                            v51.alpha = math.clamp(v51.alpha * (0.5 + 0.5 * v56), 0, 1);
                        elseif name2 == "rotation" then
                            v51.rot = v51.rot + v56;
                        end;
                    end;
                end;
            elseif t == "SpriteCurveAnimation" and v.curves then
                local v57;

                if v32 > 0 then
                    if v33 then
                        v57 = math_max_ret % v32 / v32;
                    else
                        v57 = math.clamp(math_max_ret / v32, 0, 1);
                    end;
                else
                    v57 = 1;
                end;

                v34 = not v33 and v32 <= math_max_ret;
                local sprite = v.sprite;

                if sprite then
                    local spriteMods = p24.spriteMods;
                    local v58 = spriteMods[sprite];

                    if not v58 then
                        v58 = {
                            ox = 0,
                            oy = 0,
                            sx = 1,
                            sy = 1,
                            alpha = 1,
                            rot = 0,
                            visible = true
                        };
                        spriteMods[sprite] = v58;
                    end;

                    for _, v2 in ipairs(v.curves) do
                        local v59 = Vars.EvalCurve(v2.kf, v57);
                        local name2 = v2.name;

                        if name2 == "pos.y" then
                            v58.oy = v58.oy + (v59[1] or 0);
                        elseif name2 == "pos.x" then
                            v58.ox = v58.ox + (v59[1] or 0);
                        elseif name2 == "pos" then
                            v58.ox = v58.ox + (v59[1] or 0);
                            v58.oy = v58.oy + (v59[2] or 0);
                        elseif name2 == "alpha" then
                            v58.alpha = math.clamp(v59[1] or 1, 0, 1);
                        elseif name2 == "rotation" then
                            v58.rot = v58.rot + (v59[1] or 0);
                        elseif name2 == "scale" then
                            v58.sx = v58.sx * (v59[1] or 1);
                            v58.sy = v58.sy * (v59[2] or (v59[1] or 1));
                        end;
                    end;
                end;
            elseif (t == "CurveAnimationFloat" or (t == "CurveAnimationVec2" or (t == "CurveAnimationVec3" or t == "CurveAnimationVec4"))) and v.curves then
                local v60;

                if v32 > 0 then
                    if v33 then
                        v60 = math_max_ret % v32 / v32;
                    else
                        v60 = math.clamp(math_max_ret / v32, 0, 1);
                    end;
                else
                    v60 = 1;
                end;

                v34 = not v33 and v32 <= math_max_ret;

                for _, v2 in ipairs(v.curves) do
                    local v61 = Vars.EvalCurve(v2.kf, v60);

                    if t == "CurveAnimationFloat" then
                        p28[v2.name] = v61[1] or 0;
                    else
                        p28[v2.name] = v61;
                    end;
                end;
            elseif t == "InterpolationFloatAnimation" or (t == "InterpolationVec2Animation" or (t == "InterpolationVec3Animation" or t == "InterpolationVec4Animation")) then
                local var = v.var;

                if var then
                    local v62;

                    if v.tVar then
                        v62 = Vars.GetAny(v.tVar, p27, p28);
                    else
                        v62 = v.tVal;
                    end;

                    if v62 ~= nil then
                        local v63;

                        if v.offVar then
                            local Any = Vars.GetAny(v.offVar, p27, p28);

                            if type(v62) == "table" and type(Any) == "table" then
                                v63 = table.create(#v62);

                                for i2 = 1, #v62 do
                                    v63[i2] = (v62[i2] or 0) + (Any[i2] or 0);
                                    local _ = i2;
                                end;
                            else
                                v63 = v62;
                            end;
                        else
                            v63 = v62;
                        end;

                        local v64 = v32 <= 0 and 1 or math.clamp(v29 / v32, 0, 1);
                        p28[var] = lerpVal(p28[var], v63, v64);
                        v34 = not v33 and v32 <= math_max_ret;
                    end;
                end;
            elseif t == "VisibilityAnimation" then
                local sprite = v.sprite;

                if sprite then
                    local spriteMods = p24.spriteMods;
                    local v65 = spriteMods[sprite];

                    if not v65 then
                        v65 = {
                            ox = 0,
                            oy = 0,
                            sx = 1,
                            sy = 1,
                            alpha = 1,
                            rot = 0,
                            visible = true
                        };
                        spriteMods[sprite] = v65;
                    end;

                    local v66 = math_max_ret / math.max(1, v32);
                    v65.visible = math.floor(v66) % 2 == 0;
                end;
            end;

            if name and v34 then
                p24.finished[name] = true;
            end;
        else
            p24.timers[i] = nil;
        end;
    end;
end;

return v1;