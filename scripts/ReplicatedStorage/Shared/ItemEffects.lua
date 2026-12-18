-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local AssetImages = require(script.Parent.AssetImages);
local TileConfig = require(script.Parent.TileConfig);
local ItemEffectsConfig = require(script.Parent.ItemEffectsConfig);
local AncesAura = require(script.Parent.AncesAura);
local WorldSprites = require(script.Parent.WorldSprites);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local Color3_new_ret = Color3.new(1, 1, 1);
local u2 = 1 / ItemEffectsConfig.DISPATCH_HZ;
local u3 = {};

local function num(p4: any, p5: number) -- Line: 140
    if p4 == nil then
        return p5;
    end;

    if typeof(p4) == "number" then
        return p4;
    end;

    local v6 = p4[1];
    local v7 = p4[2];

    return v6 + math.random() * (v7 - v6);
end;

local function evalCurve(p8: table, p9: number) -- Line: 148
    local v10 = #p8;

    if v10 == 0 then
        return 1;
    end;

    if p9 <= p8[1][1] then
        return p8[1][2];
    end;

    if p8[v10][1] <= p9 then
        return p8[v10][2];
    end;

    for i = 1, v10 - 1 do
        local v11 = p8[i];
        local v12 = p8[i + 1];

        if p9 <= v12[1] then
            local v13 = v12[1] - v11[1];

            return v11[2] + (v12[2] - v11[2]) * (v13 <= 0 and 0 or (p9 - v11[1]) / v13);
        end;

        local _ = i;
    end;

    return p8[v10][2];
end;

local function sinPulse(p14: number, p15: number) -- Line: 165
    return math.sin(p14 * 1000 % p15 / p15 * 2 * 3.141592653589793);
end;

local function toggle(p16: number, p17: number) -- Line: 169
    return math.floor(p16 / p17) % 2;
end;

local function auraFor(p18: table) -- Line: 174
    -- upvalues: ItemEffectsConfig (copy), AncesAura (copy)
    for _, v in ItemEffectsConfig.AURA_SLOTS do
        local v19 = p18[v];

        if v19 and v19 ~= 0 then
            local v20 = AncesAura.EffectId(v19);

            if v20 ~= 0 then
                return v20;
            end;
        end;
    end;

    return 0;
end;

local u21 = WorldSprites.Layer("TopianItemParticles");
local u22 = {};
local u23 = {};

local function acquire(p24: number) -- Line: 200
    -- upvalues: u22 (copy), ItemEffectsConfig (copy), WorldSprites (copy), u21 (copy), u23 (copy)
    if #u22 >= ItemEffectsConfig.MAX_PARTICLES then
        return nil;
    end;

    local v25 = WorldSprites.Acquire(u21, p24, 0.75);

    if not v25 then
        return nil;
    end;

    local v26 = table.remove(u23) or {
        sprite = nil,
        image = "",
        pos = Vector3.new(0, 0, 0),
        followOffset = nil,
        vx = 0,
        vy = 0,
        life = 0,
        totalLife = 0,
        age = 0,
        scale = 1,
        alpha = 1,
        rotation = 0,
        spin = 0,
        rule = nil,
        owner = nil,
        behind = false,
        animCells = nil,
        animStart = 0,
        animFrame = -1,
        flip = false,
        swirlPhase = 0,
        swirlRate = 0,
        def = ItemEffectsConfig.PARTICLE_TYPES[18],
        cells = {}
    };
    v26.sprite = v25;
    table.insert(u22, v26);

    return v26;
end;

local function release(p27: number) -- Line: 215
    -- upvalues: u22 (copy), WorldSprites (copy), u23 (copy)
    local v28 = u22[p27];
    u22[p27] = u22[#u22];
    u22[#u22] = nil;
    local owner = v28.owner;
    local rule = v28.rule;

    if owner and rule then
        local v29 = (owner.counts[rule] or 1) - 1;

        if v29 <= 0 then
            v29 = nil;
        end;

        owner.counts[rule] = v29;
    end;

    v28.rule = nil;
    v28.owner = nil;
    v28.followOffset = nil;
    local sprite = v28.sprite;
    v28.sprite = nil;

    if sprite then
        WorldSprites.Release(sprite);
    end;

    table.insert(u23, v28);
end;

local function setCell(p30: table, p31: any, p32: boolean) -- Line: 234
    -- upvalues: WorldSprites (copy)
    local sprite = p30.sprite;

    if not sprite then
        return;
    end;

    local v33 = p30.def.cellSize or 32;
    local Look = WorldSprites.Look;
    local image = p30.image;
    local Vector2_new_ret = Vector2.new((p31[1] + (p32 and 1 or 0)) * v33, p31[2] * v33);
    local v34;

    if p32 then
        v34 = -v33;
    else
        v34 = v33;
    end;

    Look(sprite, image, Vector2_new_ret, Vector2.new(v34, v33));
end;

local function spawn(p35: number, p36: vector, p37: number, p38: number, p39: any, p40: table?) -- Line: 242
    -- upvalues: ItemEffectsConfig (copy), acquire (copy), AssetImages (copy), setCell (copy), Color3_new_ret (copy), WorldSprites (copy)
    local v41 = ItemEffectsConfig.PARTICLE_TYPES[p35] or ItemEffectsConfig.EXTRA_TYPES[p35];

    if not v41 then
        return;
    end;

    if p40 and p39 and (p40.counts[p39] or 0) >= (p39.max or ItemEffectsConfig.MAX_PER_RULE) then
        return;
    end;

    local v42 = acquire(p36.Z);

    if not v42 then
        return;
    end;

    v42.def = v41;
    v42.rule = p39;
    v42.owner = p40;

    if p40 and p39 then
        p40.counts[p39] = (p40.counts[p39] or 0) + 1;
    end;

    local v43;

    if v41.lifeFromF4 and p38 > 0 then
        v43 = p38;
    else
        v43 = v41.life;

        if v43 == nil then
            v43 = 1;
        elseif typeof(v43) ~= "number" then
            local v44 = v43[1];
            local v45 = v43[2];
            v43 = v44 + math.random() * (v45 - v44);
        end;
    end;

    v42.life = v43;
    v42.totalLife = v42.life;
    v42.age = 0;
    local v46;

    if v41.scaleFromF4 then
        v46 = p38;
    else
        v46 = v41.scale;

        if v46 == nil then
            v46 = 1;
        elseif typeof(v46) ~= "number" then
            local v47 = v46[1];
            local v48 = v46[2];
            v46 = v47 + math.random() * (v48 - v47);
        end;
    end;

    v42.scale = v46;
    local alpha = v41.alpha;

    if alpha == nil then
        alpha = 1;
    elseif typeof(alpha) ~= "number" then
        local v49 = alpha[1];
        local v50 = alpha[2];
        alpha = v49 + math.random() * (v50 - v49);
    end;

    v42.alpha = alpha;
    local v51;

    if v41.rotation == nil then
        v51 = p37;
    else
        v51 = v41.rotation;

        if v51 == nil then
            v51 = 0;
        elseif typeof(v51) ~= "number" then
            local v52 = v51[1];
            local v53 = v51[2];
            v51 = v52 + math.random() * (v53 - v52);
        end;
    end;

    v42.rotation = v51;
    local spin = v41.spin;

    if spin == nil then
        spin = 0;
    elseif typeof(spin) ~= "number" then
        local v54 = spin[1];
        local v55 = spin[2];
        spin = v54 + math.random() * (v55 - v54);
    end;

    v42.spin = spin;
    local v56 = 0;
    local v57 = 0;
    local vel = v41.vel;

    if vel == "aim" then
        local math_rad_ret = math.rad(p37);
        v56 = math.cos(math_rad_ret) * p38;
        v57 = math.sin(math_rad_ret) * p38;
    elseif vel == "radial" then
        local math_rad_ret = math.rad(v42.rotation);
        local speed = v41.speed;

        if speed == nil then
            speed = 0;
        elseif typeof(speed) ~= "number" then
            local v58 = speed[1];
            local v59 = speed[2];
            speed = v58 + math.random() * (v59 - v58);
        end;

        v56 = math.cos(math_rad_ret) * speed;
        v57 = math.sin(math_rad_ret) * speed;
    elseif vel == "exhaust" then
        local v60 = p37 == 0 and p38 == 0 and -1.5707963267948966 or math.atan2(p38, p37);
        local speed = v41.speed;

        if speed == nil then
            speed = 0;
        elseif typeof(speed) ~= "number" then
            local v61 = speed[1];
            local v62 = speed[2];
            speed = v61 + math.random() * (v62 - v61);
        end;

        v56 = -math.cos(v60) * speed;
        v57 = -math.sin(v60) * speed;
    elseif vel == "flame" then
        if p38 ~= 0 then
            local v63 = { -5, 5 };

            if v63 == nil then
                v63 = 0;
            elseif typeof(v63) ~= "number" then
                local v64 = v63[1];
                local v65 = v63[2];
                v63 = v64 + math.random() * (v65 - v64);
            end;

            local math_rad_ret = math.rad(p37 + v63);
            local v66 = p38 / 0.2;
            local v67 = { -20, 20 };

            if v67 == nil then
                v67 = 0;
            elseif typeof(v67) ~= "number" then
                local v68 = v67[1];
                local v69 = v67[2];
                v67 = v68 + math.random() * (v69 - v68);
            end;

            v56 = v67 + math.cos(math_rad_ret) * v66;
            local v70 = { -20, 20 };

            if v70 == nil then
                v70 = 0;
            elseif typeof(v70) ~= "number" then
                local v71 = v70[1];
                local v72 = v70[2];
                v70 = v71 + math.random() * (v72 - v71);
            end;

            v57 = v70 + math.sin(math_rad_ret) * v66;
        end;
    elseif vel == "rare30" then
        if math.random(6) == 6 then
            v56 = { -30, 30 };

            if v56 == nil then
                v56 = 0;
            elseif typeof(v56) ~= "number" then
                local v73 = v56[1];
                local v74 = v56[2];
                v56 = v73 + math.random() * (v74 - v73);
            end;

            v57 = { -30, 30 };

            if v57 == nil then
                v57 = 0;
            elseif typeof(v57) ~= "number" then
                local v75 = v57[1];
                local v76 = v57[2];
                v57 = v75 + math.random() * (v76 - v75);
            end;
        end;
    elseif vel == "f3" then
        local math_rad_ret = math.rad(p37);
        local speed = v41.speed;

        if speed == nil then
            speed = 0;
        elseif typeof(speed) ~= "number" then
            local v77 = speed[1];
            local v78 = speed[2];
            speed = v77 + math.random() * (v78 - v77);
        end;

        v56 = math.cos(math_rad_ret) * speed;
        v57 = math.sin(math_rad_ret) * speed;
    elseif typeof(vel) == "table" then
        v56 = vel.x;

        if v56 == nil then
            v56 = 0;
        elseif typeof(v56) ~= "number" then
            local v79 = v56[1];
            local v80 = v56[2];
            v56 = v79 + math.random() * (v80 - v79);
        end;

        v57 = vel.y;

        if v57 == nil then
            v57 = 0;
        elseif typeof(v57) ~= "number" then
            local v81 = v57[1];
            local v82 = v57[2];
            v57 = v81 + math.random() * (v82 - v81);
        end;
    end;

    v42.vx = v56;
    v42.vy = v57;
    local v83;

    if p39 and p39.cell then
        v83 = { p39.cell };
    else
        v83 = v41.cells;
    end;

    v42.cells = v83;
    local v84;

    if p39 == nil then
        v84 = false;
    else
        v84 = p39.behind == true;
    end;

    v42.behind = v84;
    v42.pos = p36;
    local v85;

    if v41.follow and p40 then
        v85 = p36 - p40.lastCenter;
    else
        v85 = nil;
    end;

    v42.followOffset = v85;
    v42.image = AssetImages.Get(v41.sheet or ItemEffectsConfig.PARTICLE_SHEET);
    local anim = v41.anim;
    local v86;

    if anim then
        v86 = v41.animF4 and v41.animF4[p38] or anim.cells;
    else
        v86 = nil;
    end;

    v42.animCells = v86;
    v42.animStart = not (anim and anim.randomPhase) and 0 or math.random(#anim.cells) - 1;
    v42.animFrame = -1;
    local v87;

    if v41.flipWithVx == true then
        v87 = v56 < 0;
    else
        v87 = false;
    end;

    v42.flip = v87;

    if v42.animCells then
        v42.animFrame = v42.animStart % #v42.animCells;
        setCell(v42, v42.animCells[v42.animFrame + 1], v42.flip);
    else
        local v88 = v42.cells[math.random(#v42.cells)];
        local flip = v42.flip;

        if not flip then
            if v41.flipFlicker == true then
                flip = math.random(2) == 1;
            else
                flip = false;
            end;
        end;

        setCell(v42, v88, flip);
    end;

    local v89;

    if v41.rainbow then
        v89 = Color3.fromHSV(os.clock() / 4.5 % 1, 1, 1);
    elseif p39 and p39.tint then
        v89 = p39.tint;
    else
        v89 = Color3_new_ret;
    end;

    WorldSprites.Tint(v42.sprite, v89);
    local swirl = v41.swirl;
    v42.swirlPhase = not swirl and 0 or math.random() * 360;
    v42.swirlRate = not swirl and 0 or swirl.rate;
end;

function u3.StepParticles(p90: number) -- Line: 314
    -- upvalues: u22 (copy), WorldSprites (copy), u21 (copy), u1 (copy), evalCurve (copy), release (copy), setCell (copy)
    if #u22 == 0 then
        return;
    end;

    local math_clamp_ret = math.clamp(p90, 0, 0.1);
    WorldSprites.Fit(u21);
    local v91 = 1;

    while v91 <= #u22 do
        local v92 = u22[v91];
        local def = v92.def;
        v92.age = v92.age + math_clamp_ret;
        v92.life = v92.life - math_clamp_ret;

        if def.gravity then
            v92.vy = v92.vy + def.gravity * math_clamp_ret;
        end;

        if def.walk then
            local vx = v92.vx;
            local x = def.walk.x;

            if x == nil then
                x = 0;
            elseif typeof(x) ~= "number" then
                local v93 = x[1];
                local v94 = x[2];
                x = v93 + math.random() * (v94 - v93);
            end;

            v92.vx = vx + x * math_clamp_ret;
            local vy = v92.vy;
            local y = def.walk.y;

            if y == nil then
                y = 0;
            elseif typeof(y) ~= "number" then
                local v95 = y[1];
                local v96 = y[2];
                y = v95 + math.random() * (v96 - v95);
            end;

            v92.vy = vy + y * math_clamp_ret;
        end;

        if def.drag then
            local v97 = def.drag * math_clamp_ret;
            v92.vx = math.abs(v92.vx) <= v97 and 0 or v92.vx - math.sign(v92.vx) * v97;
            v92.vy = math.abs(v92.vy) <= v97 and 0 or v92.vy - math.sign(v92.vy) * v97;
        end;

        if def.dragX then
            local v98 = def.dragX * math_clamp_ret;
            v92.vx = math.abs(v92.vx) <= v98 and 0 or v92.vx - math.sign(v92.vx) * v98;
        end;

        if def.damp then
            local math_max_ret = math.max(0, 1 - def.damp * math_clamp_ret);
            v92.vx = v92.vx * math_max_ret;
            v92.vy = v92.vy * math_max_ret;
        end;

        local Vector3_new_ret = Vector3.new(v92.vx * math_clamp_ret * u1, -v92.vy * math_clamp_ret * u1, 0);

        if v92.followOffset and v92.owner then
            v92.followOffset = v92.followOffset + Vector3_new_ret;
            v92.pos = v92.owner.lastCenter + v92.followOffset;
        else
            v92.pos = v92.pos + Vector3_new_ret;
        end;

        v92.rotation = v92.rotation + v92.spin * math_clamp_ret;

        if def.faceVelocity and (v92.vx ~= 0 or v92.vy ~= 0) then
            local math_atan2_ret = math.atan2(v92.vy, v92.vx);
            v92.rotation = math.deg(math_atan2_ret);
        end;

        if def.scaleCurve or def.alphaCurve then
            local v99 = v92.totalLife <= 0 and 1 or math.clamp(v92.age / v92.totalLife, 0, 1);

            if def.scaleCurve then
                v92.scale = evalCurve(def.scaleCurve, v99);
            end;

            if def.alphaCurve then
                v92.alpha = evalCurve(def.alphaCurve, v99);
            end;
        end;

        local scaleRate = def.scaleRate;
        local alphaRate = def.alphaRate;
        local late = def.late;

        if late and v92.life <= late.at then
            scaleRate = late.scaleRate or scaleRate;
            alphaRate = late.alphaRate or alphaRate;
        end;

        if scaleRate then
            v92.scale = v92.scale + scaleRate * math_clamp_ret;
        end;

        if def.maxScale then
            v92.scale = math.min(v92.scale, def.maxScale);
        end;

        if alphaRate then
            v92.alpha = v92.alpha + alphaRate * math_clamp_ret;
        end;

        local v100;

        if v92.life > 0 and (def.scaleRate == nil or (def.scaleRate >= 0 or v92.scale > 0)) and (def.alphaRate == nil or (def.alphaRate >= 0 or v92.alpha > 0)) then
            if v92.owner == nil then
                v100 = false;
            else
                v100 = not v92.owner.visible;
            end;
        else
            v100 = true;
        end;

        if v100 then
            release(v91);
        else
            local v101 = math.abs(v92.scale) * (def.cellSize or 32) * u1;
            local X = v92.pos.X;

            if def.wobble then
                local periodMs = def.wobble.periodMs;
                X = X + def.wobble.amp * math.sin(v92.age * 1000 % periodMs / periodMs * 2 * 3.141592653589793) * u1;
            end;

            local swirl = def.swirl;

            if swirl then
                v92.swirlPhase = (v92.swirlPhase + v92.swirlRate * math_clamp_ret) % 360;
                v92.swirlRate = v92.swirlRate + swirl.accel * math_clamp_ret;
                local math_rad_ret = math.rad(v92.swirlPhase);
                X = X + math.cos(math_rad_ret) * v92.scale * swirl.radius * u1;
            end;

            local sprite = v92.sprite;
            local v102 = v101 * (def.stretch or 1);
            local v103;

            if def.anchorBottom then
                v103 = v92.pos.Y + v102 * 0.5;
            else
                v103 = v92.pos.Y;
            end;

            WorldSprites.Place(sprite, X, v103, v101, v102);
            local animCells = v92.animCells;
            local anim = def.anim;

            if animCells and anim then
                local v104 = v92.animStart + math.floor(v92.age / anim.frameTime);
                local v105;

                if anim.loop then
                    v105 = v104 % #animCells;
                else
                    v105 = math.min(v104, #animCells - 1);
                end;

                local v106;

                if def.flipWithVx == true then
                    v106 = v92.vx < 0;
                else
                    v106 = false;
                end;

                if v105 ~= v92.animFrame or v106 ~= v92.flip then
                    v92.animFrame = v105;
                    v92.flip = v106;
                    setCell(v92, animCells[v105 + 1], v106);
                end;
            elseif def.flicker or def.flipFlicker then
                local v107;

                if def.flicker then
                    v107 = v92.cells[math.random(#v92.cells)];
                else
                    v107 = v92.cells[1];
                end;

                local v108;

                if def.flipFlicker == true then
                    v108 = math.random(2) == 1;
                else
                    v108 = false;
                end;

                setCell(v92, v107, v108);
            elseif def.flipWithVx and v92.vx < 0 ~= v92.flip then
                v92.flip = v92.vx < 0;
                setCell(v92, v92.cells[1], v92.flip);
            end;

            WorldSprites.Style(sprite, v92.rotation, 1 - math.clamp(v92.alpha, 0, 1));
            v91 = v91 + 1;
        end;
    end;
end;

function u3.Emit(p109: number, p110: vector, p111: number, p112: number) -- Line: 412
    -- upvalues: spawn (copy)
    spawn(p109, p110, p111, p112, nil, nil);
end;

function u3.ClearParticles() -- Line: 417
    -- upvalues: u22 (copy), release (copy), WorldSprites (copy), u21 (copy)
    for i = #u22, 1, -1 do
        release(i);
        local _ = i;
    end;

    WorldSprites.Clear(u21);
end;

local function beat(p113: number, p114: number, p115: number, p116: number) -- Line: 426
    local v117 = math.min(p113, p115) + p116;

    if p114 < v117 then
        return v117 - p114, true;
    end;

    return v117, false;
end;

local function worldAt(p118: table, p119: number, p120: number, p121: boolean?) -- Line: 432
    -- upvalues: u1 (copy), ItemEffectsConfig (copy)
    local v122;

    if p121 then
        v122 = ItemEffectsConfig.PARTICLE_Z_BEHIND;
    else
        v122 = ItemEffectsConfig.PARTICLE_Z;
    end;

    return p118.center + Vector3.new(p119 * u1, -p120 * u1, v122);
end;

local function ruleOrigin(p123: any, p124: table) -- Line: 437
    -- upvalues: ItemEffectsConfig (copy)
    local from = p123.from;

    if from ~= "hand" then
        if from == "minY" then
            return 0, ItemEffectsConfig.BBOX.minY;
        end;

        if from == "mid" then
            return 0, (ItemEffectsConfig.BBOX.minY + ItemEffectsConfig.BBOX.maxY) / 2;
        end;

        return 0, ItemEffectsConfig.BBOX.maxY;
    end;

    local handSpot = p124.handSpot;

    if not handSpot then
        return nil, nil;
    end;

    local v125 = p124.handDir or Vector2.new(0, 1);
    local extra = p123.extra;

    if extra == nil then
        extra = 0;
    elseif typeof(extra) ~= "number" then
        local v126 = extra[1];
        local v127 = extra[2];
        extra = v126 + math.random() * (v127 - v126);
    end;

    return handSpot.X + v125.X * extra, handSpot.Y + v125.Y * extra;
end;

local function emitRule(p128: table, p129: any, p130: table, p131: table, p132: number, p133: number, p134: boolean) -- Line: 454
    -- upvalues: u2 (copy), u3 (copy), ruleOrigin (copy), ItemEffectsConfig (copy), spawn (copy), u1 (copy)
    if p129.worldOwnerOnly and not p130.isWorldOwner then
        return;
    end;

    if p129.aliveOnly and p130.dead then
        return;
    end;

    if p129.notRespawning and p128.respawnTimer > 0 then
        return;
    end;

    local trigger = p129.trigger;

    if trigger == "move" and not p134 then
        return;
    end;

    if trigger == "moveX" and p132 == 0 then
        return;
    end;

    if trigger == "still" and p132 ~= 0 then
        return;
    end;

    if trigger == "air" and (p130.state ~= "Jump" and p130.state ~= "Fall") then
        return;
    end;

    if trigger == "jump" and p128.jumpTimer <= 0 then
        return;
    end;

    if trigger == "respawn" and p128.respawnTimer <= 0 then
        return;
    end;

    if trigger == "dance" and not p130.dancing then
        return;
    end;

    local beat2 = p129.beat;

    if beat2 then
        if beat2 == "notB3" then
            if p131.b3 then
                return;
            end;
        elseif beat2 == "notB2" then
            if p131.b2 then
                return;
            end;
        elseif not p131[beat2] then
            return;
        end;
    end;

    local interval = p129.interval;

    if interval then
        p128.ruleSeen[p129] = p128.ruleEpoch;
        local v135 = p128.ruleTimers[p129];

        if v135 == nil then
            p128.ruleTimers[p129] = 0;
        else
            local v136 = v135 + u2;

            if v136 < interval then
                p128.ruleTimers[p129] = v136;

                return;
            end;

            p128.ruleTimers[p129] = v136 - interval;
        end;
    end;

    if p129.latch == "set" then
        if not p130.dancing or p131.b4 then
            p128.particlesActive = true;
        end;
    elseif p129.latch == "clear" then
        p128.particlesActive = false;
    end;

    if p129.particleType == 0 then
        return;
    end;

    if p129.rate then
        if u3.ParticleRate <= math.random() then
            return;
        end;
    elseif u3.ParticleRate <= 0.1 then
        return;
    end;

    for i = 1, p129.count or 1 do
        local v137;

        if p129.chance and math.random() >= 1 / p129.chance then
            v137 = i;
        else
            local v138, v139 = ruleOrigin(p129, p130);

            if not (v138 and v139) then
                return;
            end;

            local at = p129.at;
            local v140, v141;

            if at == "bbox" or (at == "bboxLower" or at == "bboxBackLower") then
                local BBOX = ItemEffectsConfig.BBOX;
                local v142 = (BBOX.minX + BBOX.maxX) / 2;
                local v143 = (BBOX.minY + BBOX.maxY) / 2;
                v138 = 0;
                v139 = 0;
                v140 = {};

                if at ~= "bboxBackLower" then
                    v142 = BBOX.maxX;
                end;

                v140[1], v140[2] = BBOX.minX, v142;

                if v140 == nil then
                    v140 = 0;
                elseif typeof(v140) ~= "number" then
                    local v144 = v140[1];
                    local v145 = v140[2];
                    v140 = v144 + math.random() * (v145 - v144);
                end;

                v141 = {};

                if at == "bbox" then
                    v143 = BBOX.minY;
                end;

                v141[1], v141[2] = v143, BBOX.maxY;

                if v141 == nil then
                    v141 = 0;
                elseif typeof(v141) ~= "number" then
                    local v146 = v141[1];
                    local v147 = v141[2];
                    v141 = v146 + math.random() * (v147 - v146);
                end;
            else
                local v148 = at or {
                    x = 0,
                    y = 0
                };
                v140 = v148.x;

                if v140 == nil then
                    v140 = 0;
                elseif typeof(v140) ~= "number" then
                    local v149 = v140[1];
                    local v150 = v140[2];
                    v140 = v149 + math.random() * (v150 - v149);
                end;

                v141 = v148.y;

                if v141 == nil then
                    v141 = 0;
                elseif typeof(v141) ~= "number" then
                    local v151 = v141[1];
                    local v152 = v141[2];
                    v141 = v151 + math.random() * (v152 - v151);
                end;
            end;

            if p129.orbit then
                local xMs = p129.orbit.xMs;
                v140 = v140 + math.sin(p130.now * 1000 % xMs / xMs * 2 * 3.141592653589793);
                local yMs = p129.orbit.yMs;
                local math_sin_ret = math.sin(p130.now * 1000 % yMs / yMs * 2 * 3.141592653589793);
                local yAmp = p129.orbit.yAmp;

                if yAmp == nil then
                    yAmp = 0;
                elseif typeof(yAmp) ~= "number" then
                    local v153 = yAmp[1];
                    local v154 = yAmp[2];
                    yAmp = v153 + math.random() * (v154 - v153);
                end;

                v141 = v141 + math_sin_ret * yAmp;
            end;

            local v155, v156;

            if p129.from == "hand" then
                local jitter = p129.jitter;

                if jitter then
                    local v157;

                    if jitter == nil then
                        v157 = 0;
                    elseif typeof(jitter) == "number" then
                        v157 = jitter;
                    else
                        local v158 = jitter[1];
                        local v159 = jitter[2];
                        v157 = v158 + math.random() * (v159 - v158);
                    end;

                    v140 = v140 + v157;

                    if jitter == nil then
                        jitter = 0;
                    elseif typeof(jitter) ~= "number" then
                        local v160 = jitter[1];
                        local v161 = jitter[2];
                        jitter = v160 + math.random() * (v161 - v160);
                    end;

                    v141 = v141 + jitter;
                end;

                v155 = v138 + v140;
                v156 = v139 + v141;
            else
                v155 = v138 + v140 * p130.facing;
                v156 = v139 + v141;
            end;

            local v162 = 0;
            local v163;

            if p129.f4Speed then
                v163 = math.abs(p132) * p129.f4Speed;
            else
                v163 = p129.f4;

                if v163 == nil then
                    v163 = 0;
                elseif typeof(v163) ~= "number" then
                    local v164 = v163[1];
                    local v165 = v163[2];
                    v163 = v164 + math.random() * (v165 - v164);
                end;
            end;

            local aim = p129.aim;

            if aim == "trail" then
                if p132 == 0 and p133 == 0 then
                    aim = 90;
                else
                    local math_atan2_ret = math.atan2(-p133, -p132);
                    aim = math.deg(math_atan2_ret);
                end;
            elseif aim == "velocityXY" then
                aim = p132;
                v163 = p133;
            elseif aim == "behind" then
                if p130.facing > 0 then
                    aim = 180;
                else
                    aim = 0;
                end;
            elseif aim == nil then
                aim = v162;
            elseif aim == nil then
                aim = 0;
            elseif typeof(aim) ~= "number" then
                local v166 = aim[1];
                local v167 = aim[2];
                aim = v166 + math.random() * (v167 - v166);
            end;

            if p129.spread then
                local v168 = { -p129.spread, p129.spread };

                if v168 == nil then
                    v168 = 0;
                elseif typeof(v168) ~= "number" then
                    local v169 = v168[1];
                    local v170 = v168[2];
                    v168 = v169 + math.random() * (v170 - v169);
                end;

                aim = aim + v168;
            end;

            local v171;

            if p129.behind then
                v171 = ItemEffectsConfig.PARTICLE_Z_BEHIND;
            else
                v171 = ItemEffectsConfig.PARTICLE_Z;
            end;

            spawn(p129.particleType, p130.center + Vector3.new(v155 * u1, -v156 * u1, v171), aim, v163, p129, p128);
            v137 = i;
        end;
    end;
end;

local u172 = {};

local function emitHandOrbits(p173: table, p174: table) -- Line: 553
    -- upvalues: ItemEffectsConfig (copy), u3 (copy), u172 (copy), spawn (copy), u1 (copy)
    local v175 = ItemEffectsConfig.HAND_ORBITS[p174.slots.Hand];

    if not v175 or u3.ParticleRate <= 0.1 then
        return;
    end;

    local v176 = u172[p174.slots.Hand];

    if not v176 then
        v176 = {
            slot = "Hand",
            particleType = v175.particleType
        };
        u172[p174.slots.Hand] = v176;
    end;

    for i, v in { p174.handSpot, p174.backHandSpot } do
        if v then
            local v177;

            if i == 1 then
                v177 = p174.armAngle;
            else
                v177 = p174.backArmAngle;
            end;

            local math_rad_ret = math.rad(p174.facing * v177 + 90);
            local v178 = v.X + math.cos(math_rad_ret) * v175.radius * p174.facing;
            local v179 = { -v175.jitter, v175.jitter };

            if v179 == nil then
                v179 = 0;
            elseif typeof(v179) ~= "number" then
                local v180 = v179[1];
                local v181 = v179[2];
                v179 = v180 + math.random() * (v181 - v180);
            end;

            local v182 = v.Y + math.sin(math_rad_ret) * v175.radius;
            local v183 = { -v175.jitter, v175.jitter };

            if v183 == nil then
                v183 = 0;
            elseif typeof(v183) ~= "number" then
                local v184 = v183[1];
                local v185 = v183[2];
                v183 = v184 + math.random() * (v185 - v184);
            end;

            spawn(v175.particleType, p174.center + Vector3.new((v178 + v179) * u1, -(v182 + v183) * u1, ItemEffectsConfig.PARTICLE_Z), 0, 1, v176, p173);
        end;
    end;
end;

local u186 = { "Hat", "Shirt", "Pants", "Feet", "FaceItem", "Hand", "Back", "Hair", "Chest" };

local function dispatch(p187: table, p188: table, p189: table) -- Line: 573
    -- upvalues: u186 (copy), ItemEffectsConfig (copy), emitRule (copy), emitHandOrbits (copy)
    p187.ruleEpoch = p187.ruleEpoch + 1;
    local velX = p188.velX;
    local v190 = -p188.velY;
    local v191 = math.abs(velX) + math.abs(v190) > 0;

    for _, v in u186 do
        local v192 = p188.slots[v];
        local v193;

        if v192 == 0 then
            v193 = nil;
        else
            v193 = ItemEffectsConfig.ITEM_PARTICLES[v192];
        end;

        if v193 then
            local v194 = v;

            for _, v2 in v193 do
                if v2.slot == v194 then
                    emitRule(p187, v2, p188, p189, velX, v190, v191);
                end;
            end;
        end;
    end;

    for i in p187.ruleTimers do
        if p187.ruleSeen[i] ~= p187.ruleEpoch then
            p187.ruleTimers[i] = nil;
            p187.ruleSeen[i] = nil;
        end;
    end;

    emitHandOrbits(p187, p188);
end;

local function emitBurst(p195: any, p196: table, p197: table?) -- Line: 598
    -- upvalues: u3 (copy), ItemEffectsConfig (copy), spawn (copy), u1 (copy)
    if p195.rate and math.random() >= u3.ParticleRate then
        return;
    end;

    local BBOX = ItemEffectsConfig.BBOX;

    for i = 1, p195.count or 1 do
        local at = p195.at;
        local v198, v199;

        if at == "box" then
            v198 = { BBOX.minX, BBOX.maxX };

            if v198 == nil then
                v198 = 0;
            elseif typeof(v198) ~= "number" then
                local v200 = v198[1];
                local v201 = v198[2];
                v198 = v200 + math.random() * (v201 - v200);
            end;

            v199 = { BBOX.minY, BBOX.maxY };

            if v199 == nil then
                v199 = 0;
            elseif typeof(v199) ~= "number" then
                local v202 = v199[1];
                local v203 = v199[2];
                v199 = v202 + math.random() * (v203 - v202);
            end;
        elseif at == "mid" then
            v198 = (BBOX.minX + BBOX.maxX) / 2;
            v199 = (BBOX.minY + BBOX.maxY) / 2;
        else
            local v204 = not at and 0 or at.x;

            if v204 == nil then
                v204 = 0;
            elseif typeof(v204) ~= "number" then
                local v205 = v204[1];
                local v206 = v204[2];
                v204 = v205 + math.random() * (v206 - v205);
            end;

            v198 = v204 * p196.facing;
            local maxY = BBOX.maxY;
            local v207 = not at and 0 or at.y;

            if v207 == nil then
                v207 = 0;
            elseif typeof(v207) ~= "number" then
                local v208 = v207[1];
                local v209 = v207[2];
                v207 = v208 + math.random() * (v209 - v208);
            end;

            v199 = maxY + v207;
        end;

        local particleType = p195.particleType;
        local v210 = p196.center + Vector3.new(v198 * u1, -v199 * u1, ItemEffectsConfig.PARTICLE_Z);
        local f3 = p195.f3;

        if f3 == nil then
            f3 = 0;
        elseif typeof(f3) ~= "number" then
            local v211 = f3[1];
            local v212 = f3[2];
            f3 = v211 + math.random() * (v212 - v211);
        end;

        local f4 = p195.f4;

        if f4 == nil then
            f4 = 0;
        elseif typeof(f4) ~= "number" then
            local v213 = f4[1];
            local v214 = f4[2];
            f4 = v213 + math.random() * (v214 - v213);
        end;

        local v215;

        if p195.follow then
            v215 = p197;
        else
            v215 = nil;
        end;

        spawn(particleType, v210, f3, f4, nil, v215);
        local _ = i;
    end;
end;

local function emitBursts(p216: table, p217: table, p218: table?) -- Line: 618
    -- upvalues: emitBurst (copy)
    for _, v in p216 do
        emitBurst(v, p217, p218);
    end;
end;

local function onJump(p219: table) -- Line: 623
    -- upvalues: ItemEffectsConfig (copy), emitBurst (copy)
    for i, v in ItemEffectsConfig.JUMP_BURSTS do
        local v220 = v[p219.slots[i]];

        if v220 then
            for _, v2 in v220 do
                emitBurst(v2, p219, nil);
            end;
        end;
    end;
end;

local function onRespawn(p221: table, p222: table) -- Line: 631
    -- upvalues: ItemEffectsConfig (copy), emitBurst (copy)
    for i, v in ItemEffectsConfig.RESPAWN_BURSTS do
        local v223 = v[p222.slots[i]];

        if v223 then
            for _, v2 in v223 do
                emitBurst(v2, p222, p221);
            end;
        end;
    end;
end;

local function onKilled(p224: table) -- Line: 639
    -- upvalues: emitBurst (copy), ItemEffectsConfig (copy)
    if p224.deathCause == "Spike" then
        emitBurst(ItemEffectsConfig.HURT_BURST, p224);
    end;

    for i, v in ItemEffectsConfig.DEATH_BURSTS do
        local v225 = v[p224.slots[i]];

        if v225 then
            for _, v2 in v225 do
                emitBurst(v2, p224, nil);
            end;

            return;
        end;
    end;

    local DEATH_ANGEL = ItemEffectsConfig.DEATH_ANGEL;

    if p224.slots.Chest == ItemEffectsConfig.DEATH_GHOST.chest then
        emitBurst({
            particleType = ItemEffectsConfig.DEATH_GHOST.particleType,
            at = DEATH_ANGEL.at
        }, p224);

        return;
    end;

    emitBurst(DEATH_ANGEL, p224);
end;

local function onSplash(p226: table) -- Line: 657
    -- upvalues: ItemEffectsConfig (copy), spawn (copy), u1 (copy)
    local SPLASH = ItemEffectsConfig.SPLASH;
    local BBOX = ItemEffectsConfig.BBOX;

    for i = 1, SPLASH.count do
        local v227 = { -SPLASH.spread, SPLASH.spread };

        if v227 == nil then
            v227 = 0;
        elseif typeof(v227) ~= "number" then
            local v228 = v227[1];
            local v229 = v227[2];
            v227 = v228 + math.random() * (v229 - v228);
        end;

        local maxY = BBOX.maxY;
        local v230 = { -SPLASH.spread, SPLASH.spread };

        if v230 == nil then
            v230 = 0;
        elseif typeof(v230) ~= "number" then
            local v231 = v230[1];
            local v232 = v230[2];
            v230 = v231 + math.random() * (v232 - v231);
        end;

        local f3 = SPLASH.f3;
        local v233 = { -SPLASH.aimSpread, SPLASH.aimSpread };

        if v233 == nil then
            v233 = 0;
        elseif typeof(v233) ~= "number" then
            local v234 = v233[1];
            local v235 = v233[2];
            v233 = v234 + math.random() * (v235 - v234);
        end;

        spawn(SPLASH.particleType, p226.center + Vector3.new(v227 * u1, -(maxY + v230) * u1, ItemEffectsConfig.PARTICLE_Z), (f3 + v233) % 360, 0, nil, nil);
        local _ = i;
    end;
end;

local u236 = {};

local function auraRule(p237: number, p238: number) -- Line: 674
    -- upvalues: u236 (copy), AncesAura (copy), Color3_new_ret (copy), ItemEffectsConfig (copy)
    local v239 = p237 .. ":" .. p238;
    local v240 = u236[v239];

    if not v240 then
        v240 = {
            slot = "Ances",
            particleType = p237,
            tint = AncesAura.COLORS[p238] or Color3_new_ret,
            max = ItemEffectsConfig.ANCES_MAX
        };
        u236[v239] = v240;
    end;

    return v240;
end;

local function updateAura(p241: table, p242: table, p243: number) -- Line: 685
    -- upvalues: auraFor (copy), AncesAura (copy), spawn (copy), ItemEffectsConfig (copy), u1 (copy), u236 (copy), Color3_new_ret (copy)
    local v244 = (not p242.visible or p242.dead) and 0 or auraFor(p242.slots);

    if v244 ~= p241.auraEffect then
        p241.auraEffect = v244;
        p241.auraCarry = 0;
    end;

    if v244 == 0 then
        return;
    end;

    local P = AncesAura.P;
    local v245 = AncesAura.BaseEffect(v244);
    local v246 = P.anchorX * p242.facing;
    local anchorY = P.anchorY;
    p241.auraCarry = math.min(p241.auraCarry + p243, P.interval * 4);

    while p241.auraCarry >= P.interval do
        p241.auraCarry = p241.auraCarry - P.interval;
        local v247, v248 = AncesAura.SpawnOffset((p242.now - p241.auraCarry) * 1000);
        local ANCES_GLOW = ItemEffectsConfig.ANCES_GLOW;
        local v249 = p242.center + Vector3.new((v246 + v247 * p242.facing) * u1, -(anchorY + v248) * u1, ItemEffectsConfig.PARTICLE_Z);
        local ANCES_GLOW2 = ItemEffectsConfig.ANCES_GLOW;
        local v250 = ANCES_GLOW2 .. ":" .. v245;
        local v251 = u236[v250];

        if not v251 then
            v251 = {
                slot = "Ances",
                particleType = ANCES_GLOW2,
                tint = AncesAura.COLORS[v245] or Color3_new_ret,
                max = ItemEffectsConfig.ANCES_MAX
            };
            u236[v250] = v251;
        end;

        spawn(ANCES_GLOW, v249, 0, 0, v251, p241);
    end;
end;

local function slotColumn(p252: table, p253: string, p254: number, p255: table, p256: number) -- Line: 709
    -- upvalues: ItemAtlas (copy), ItemEffectsConfig (copy)
    if p254 == 0 then
        return 0;
    end;

    local v257 = ItemAtlas[p254];

    if v257 then
        v257 = v257.visualEffect;
    end;

    local v258 = ItemEffectsConfig.FRAME_SWAP[p253];
    local v259;

    if v257 and (v258 and v258[v257]) then
        local ANIM_PERIOD_MS = ItemEffectsConfig.ANIM_PERIOD_MS;

        if p253 == "Hand" and v257 == ItemEffectsConfig.HAND_PERIOD_EFFECT then
            ANIM_PERIOD_MS = ItemEffectsConfig.HAND_ANIM_PERIOD_MS[p254] or ANIM_PERIOD_MS;
        end;

        v259 = math.floor(p256 / ANIM_PERIOD_MS) % 2 * (ItemEffectsConfig.FRAME_STRIDE[v257] or 1);
    else
        v259 = 0;
    end;

    local v260 = ItemEffectsConfig.FRAME_SEQUENCES[p254];

    if v260 and v260.slot == p253 then
        v259 = v260.cols[math.floor(p256 / v260.ms) % #v260.cols + 1];
    end;

    local v261 = ItemEffectsConfig.FRAME_EXTRAS[p254];

    if v261 and v261.slot == p253 then
        local v262;

        if v261.when == "always" then
            v262 = true;
        else
            v262 = v261.when == "particlesActive" and p252.particlesActive or v261.when == "neutralFace" and p255.neutralFace;

            if not v262 then
                if v261.when == "irradiated" then
                    v262 = p255.irradiated == true;
                else
                    v262 = false;
                end;
            end;
        end;

        if v262 then
            if v261.set then
                v259 = v261.set;
            else
                v259 = v259 + (v261.add or 0);
            end;
        end;
    end;

    if p253 == "Chest" and (p255.punching and (v257 and (v258 and v258[v257]))) then
        v259 = ItemEffectsConfig.PUNCH_CHEST_FRAME;
    end;

    return p253 == "FaceItem" and (p255.actionFace == ItemEffectsConfig.EXPRESSION.punch and (ItemEffectsConfig.PUNCH_FACE_FLICKER_TYPES[p255.punchType] and math.random(2) == 1)) and 2 or v259;
end;

local function goesInFront(p263: number) -- Line: 744
    -- upvalues: ItemEffectsConfig (copy), ItemAtlas (copy)
    if p263 == 0 or ItemEffectsConfig.FRONT_LAYER_EXCLUDE[p263] then
        return false;
    end;

    if ItemEffectsConfig.FRONT_LAYER_FORCE[p263] then
        return true;
    end;

    local v264 = ItemAtlas[p263];
    local v265;

    if v264 == nil then
        v265 = false;
    else
        v265 = bit32.btest(v264.itemCategory or 0, ItemEffectsConfig.FRONT_FLAG);
    end;

    return v265;
end;

local function legs(p266: number) -- Line: 753
    -- upvalues: ItemEffectsConfig (copy)
    local v267 = ItemEffectsConfig.BODY.LEG_MIN + math.abs((p266 * 6 - 1.5) % 6 - 3);

    return v267, -1 - v267;
end;

local function updateFlap(p268: table, p269: number, p270: boolean) -- Line: 759
    -- upvalues: ItemEffectsConfig (copy)
    local FLAP4 = ItemEffectsConfig.FLAP4;

    if p270 then
        p268.flapDown = false;
        p268.flap = math.min(FLAP4.max, p268.flap + p269 * FLAP4.up);
    elseif p268.flapDown then
        p268.flap = p268.flap - p269 * FLAP4.down;

        if p268.flap <= 0 then
            p268.flap = 0;
            p268.flapDown = false;
        end;
    else
        p268.flap = p268.flap + p269 * FLAP4.up;

        if p268.flap >= FLAP4.max then
            p268.flap = FLAP4.max;
            p268.flapDown = true;
        end;
    end;

    local math_floor_ret = math.floor(p268.flap);

    return math.min(math_floor_ret, FLAP4.max - 1);
end;

function u3.new(p271: userdata) -- Line: 775
    -- upvalues: ItemEffectsConfig (copy)
    return {
        lastNow = 0,
        accum = 0,
        beat1 = 0,
        beat2 = 0,
        beat4 = 0,
        particlesActive = false,
        flapDown = false,
        spinFront = 0,
        spinBack = 0,
        auraEffect = 0,
        auraCarry = 0,
        visible = true,
        ruleEpoch = 0,
        jumpTimer = 0,
        respawnTimer = 0,
        lastState = "",
        lastAirJumpAt = nil,
        lastKilledAt = nil,
        lastRespawnedAt = nil,
        lastSplashAt = (-1 / 0),
        jumped = false,
        airJumped = false,
        splashed = false,
        root = p271,
        jitter = math.random() * 2,
        flap = ItemEffectsConfig.FLAP4.start,
        lastCenter = p271.Position,
        counts = {},
        ruleTimers = {},
        ruleSeen = {}
    };
end;

function u3.TalkColumn(p272: number) -- Line: 805
    -- upvalues: ItemEffectsConfig (copy)
    local TALK = ItemEffectsConfig.TALK;
    local v273;

    if p272 * 1000 % TALK.periodMs < TALK.closedMs then
        v273 = TALK.closedCell;
    else
        v273 = TALK.openCell;
    end;

    return v273 - 8;
end;

u3.ParticleRate = 1;

function u3.Update(p274: table, p275: table) -- Line: 814
    -- upvalues: ItemEffectsConfig (copy), onJump (copy), onKilled (copy), onRespawn (copy), onSplash (copy), u186 (copy), slotColumn (copy), ItemAtlas (copy), updateFlap (copy), u2 (copy), dispatch (copy), updateAura (copy)
    local now = p275.now;
    local v276 = now * 1000;
    local v277 = p274.lastNow <= 0 and 0 or math.clamp(now - p274.lastNow, 0, 0.1);
    p274.lastNow = now;
    p274.visible = p275.visible;
    p274.lastCenter = p275.center;
    local slots = p275.slots;
    local v278;

    if p275.state == "Jump" then
        v278 = false;
    else
        v278 = p275.state ~= "Fall";
    end;

    local lastState = p274.lastState;
    local v279;

    if p274.lastAirJumpAt == nil then
        v279 = false;
    else
        v279 = p275.airJumpAt ~= p274.lastAirJumpAt;
    end;

    local v280 = p275.state == "Jump" and (lastState ~= "" and (lastState ~= "Jump" and lastState ~= "Fall")) and true or v279;
    p274.lastState = p275.state;
    p274.lastAirJumpAt = p275.airJumpAt;

    if v280 then
        for _, v in ItemEffectsConfig.JUMP_TIMER do
            if slots[v.slot] == v.id then
                p274.jumpTimer = v.seconds;
            end;
        end;

        if p275.visible and not p275.dead then
            onJump(p275);
        end;
    end;

    if v280 then
        v280 = not p275.dead;
    end;

    p274.jumped = v280;

    if v279 then
        v279 = not p275.dead;
    end;

    p274.airJumped = v279;
    local v281 = p275.killedAt or 0;

    if p274.lastKilledAt ~= nil and (v281 > 0 and (v281 ~= p274.lastKilledAt and (p275.visible and now - v281 < 1))) then
        onKilled(p275);
    end;

    p274.lastKilledAt = v281;
    local v282 = p275.respawnedAt or 0;

    if p274.lastRespawnedAt ~= nil and (v282 > 0 and (v282 ~= p274.lastRespawnedAt and (p275.visible and (not p275.dead and now - v282 < 1)))) then
        p274.respawnTimer = 1;
        onRespawn(p274, p275);
    end;

    p274.lastRespawnedAt = v282;
    local SPLASH = ItemEffectsConfig.SPLASH;
    local v283;

    if lastState == "" then
        v283 = false;
    else
        v283 = lastState == "Swim" ~= (p275.state == "Swim");
    end;

    p274.splashed = false;

    if v283 and (not p275.dead and math.sqrt(p275.velX * p275.velX + p275.velY * p275.velY) >= SPLASH.minSpeed) then
        if p275.visible then
            onSplash(p275);
        end;

        if now - p274.lastSplashAt >= SPLASH.cooldown then
            p274.lastSplashAt = now;
            p274.splashed = true;
        end;
    end;

    local v284 = {};

    for _, v in u186 do
        v284[v] = slotColumn(p274, v, slots[v], p275, v276);
    end;

    local v285;

    if slots.Feet == 0 then
        v285 = nil;
    else
        v285 = ItemAtlas[slots.Feet];
    end;

    local v286 = ItemEffectsConfig.SHOE_WING_SPECS[slots.Feet];
    local v287;

    if v286 then
        v287 = math.floor(v276 / v286.periodMs) % #v286.frames;
    elseif v285 and v285.visualEffect == ItemEffectsConfig.SHOE_WINGS.effect then
        v287 = math.floor(v276 / ItemEffectsConfig.SHOE_WINGS.periodMs) % 2;
    else
        v287 = nil;
    end;

    local v288 = ItemEffectsConfig.EYE_REPLACE[slots.FaceItem];
    local v289;

    if v288 and not (p275.talking or (p275.emoting or v288.unlessDead and p275.dead)) then
        v289 = v288.cell;
    else
        v289 = nil;
    end;

    local v290 = false;
    local v291 = nil;

    for _, v in u186 do
        if ItemEffectsConfig.SPIN_ITEMS[slots[v]] then
            v290 = true;
        end;
    end;

    if v290 then
        local v292 = ItemEffectsConfig.BODY.SPIN_RATE + math.abs(p275.velX) * ItemEffectsConfig.BODY.SPIN_SPEED_RATE / ItemEffectsConfig.BODY.WALK_DIVISOR;
        p274.spinFront = (p274.spinFront + v277 * v292) % 360;
        p274.spinBack = (p274.spinBack - v277 * v292) % 360;
        v291 = Vector2.new(p274.spinFront, p274.spinBack);

        if not p275.dead then
            v289 = ItemEffectsConfig.EXPRESSION.spin;
        end;
    end;

    local v293, v294;

    if ItemEffectsConfig.USE_GT_WALK_CYCLE and p275.walkPhase then
        v293 = ItemEffectsConfig.BODY.LEG_MIN + math.abs((p275.walkPhase * 6 - 1.5) % 6 - 3);
        v294 = -1 - v293;
    else
        v293 = nil;
        v294 = nil;
    end;

    local v295;

    if p275.customWing or slots.Back == 0 then
        v295 = nil;
    else
        v295 = ItemEffectsConfig.BACK_RECIPES[slots.Back];
    end;

    local v296 = v295 == "razor" and (p275.punching and 0 or (v278 and 1 or (p275.velY > 0 and 0 or 1))) or 0;
    local v297 = v295 ~= "flap4" and 0 or updateFlap(p274, v277, v278);
    local v298 = p275.punching and ItemEffectsConfig.PUNCH_HIDE_HAND_TYPES[p275.punchType] == true;
    local v299;

    if v295 == "orbs" or (v295 == "razor" or v295 == "flap4") then
        v299 = false;
    else
        v299 = not p275.customWing;

        if v299 then
            local Back = slots.Back;

            if Back == 0 or ItemEffectsConfig.FRONT_LAYER_EXCLUDE[Back] then
                v299 = false;
            elseif ItemEffectsConfig.FRONT_LAYER_FORCE[Back] then
                v299 = true;
            else
                local v300 = ItemAtlas[Back];

                if v300 == nil then
                    v299 = false;
                else
                    v299 = bit32.btest(v300.itemCategory or 0, ItemEffectsConfig.FRONT_FLAG);
                end;
            end;
        end;
    end;

    local Chest = slots.Chest;
    local v301;

    if Chest == 0 or ItemEffectsConfig.FRONT_LAYER_EXCLUDE[Chest] then
        v301 = false;
    elseif ItemEffectsConfig.FRONT_LAYER_FORCE[Chest] then
        v301 = true;
    else
        local v302 = ItemAtlas[Chest];

        if v302 == nil then
            v301 = false;
        else
            v301 = bit32.btest(v302.itemCategory or 0, ItemEffectsConfig.FRONT_FLAG);
        end;
    end;

    local v303 = ItemEffectsConfig.HAND_CELLS[slots.Hand];
    local v304;

    if v303 and not p275.punching then
        v304 = v303.cells[math.floor(v276 / v303.ms) % #v303.cells + 1];
    else
        v304 = nil;
    end;

    local table_concat_ret = table.concat({
        not v304 and "-" or v304[1] .. "/" .. v304[2],
        v284.Hat,
        v284.Shirt,
        v284.Pants,
        v284.Feet,
        v284.FaceItem,
        v284.Hand,
        v284.Back,
        v284.Hair,
        v284.Chest,
        tostring(v299),
        tostring(v301),
        v289 or -1,
        tostring(v288 ~= nil),
        tostring(v298),
        v287 or -1,
        not v293 and 9 or math.round(v293),
        not v294 and 9 or math.round(v294),
        v295 or "",
        v296,
        v297,
        not v291 and -1 or math.floor(v291.X / 3)
    }, ",");
    local v305 = {
        cols = v284,
        backFront = v299,
        chestFront = v301,
        eyeCell = v289,
        hideFaceItem = v288 ~= nil,
        hideHand = v298,
        shoeWing = v287,
        legFront = v293,
        legBack = v294,
        armSpin = v291,
        backRecipe = v295,
        razorK = v296,
        flapFrame = v297,
        key = table_concat_ret,
        handCell = v304
    };
    local v306 = {
        backRotation = 0,
        chestRotation = 0,
        ringRotation = 0,
        ringGlowRotation = 0,
        orbs = Vector2.zero
    };

    for i, v in {
        Back = "backRotation",
        Chest = "chestRotation"
    } do
        local v307 = ItemEffectsConfig.SWAY[slots[i]];

        if v307 and v307.slot == i then
            local pulseMs = v307.pulseMs;
            local v308 = p275.velX / v307.velDivisor + math.sin(now * 1000 % pulseMs / pulseMs * 2 * 3.141592653589793) * v307.pulseAmp;
            v306[v] = math.clamp(v308, -v307.clamp, v307.clamp) / v307.divisor;
        end;
    end;

    if v295 == "orbs" then
        local Vector2_new = Vector2.new;
        local xMs = ItemEffectsConfig.ORBS.xMs;
        local math_sin_ret = math.sin(now * 1000 % xMs / xMs * 2 * 3.141592653589793);
        local yMs = ItemEffectsConfig.ORBS.yMs;
        v306.orbs = Vector2_new(math_sin_ret, (math.sin(now * 1000 % yMs / yMs * 2 * 3.141592653589793)));
    elseif v295 == "rings" then
        local RINGS = ItemEffectsConfig.RINGS;
        local periodMs = RINGS.periodMs;
        v306.ringRotation = RINGS.rotBase + RINGS.rotAmp * math.sin(now * 1000 % periodMs / periodMs * 2 * 3.141592653589793);
        local periodMs2 = RINGS.periodMs;
        v306.ringGlowRotation = RINGS.rotBase + RINGS.rotAmp * math.sin((now + RINGS.glowLagMs / 1000) * 1000 % periodMs2 / periodMs2 * 2 * 3.141592653589793);
    end;

    if p275.visible then
        p274.accum = math.min(p274.accum + v277, u2 * 4);

        while u2 <= p274.accum do
            p274.accum = p274.accum - u2;

            if p274.jumpTimer > 0 then
                p274.jumpTimer = p274.jumpTimer - u2;
            end;

            if p274.respawnTimer > 0 then
                p274.respawnTimer = math.max(0, p274.respawnTimer - u2);
            end;

            local period = ItemEffectsConfig.BEATS.b1.period;
            local v309 = math.min(p274.beat1, ItemEffectsConfig.BEATS.b1.clamp) + u2;
            local v310;

            if period < v309 then
                v309 = v309 - period;
                v310 = true;
            else
                v310 = false;
            end;

            p274.beat1 = v309;
            local period2 = ItemEffectsConfig.BEATS.b2.period;
            local v311 = math.min(p274.beat2, ItemEffectsConfig.BEATS.b2.clamp) + u2;
            local v312;

            if period2 < v311 then
                v311 = v311 - period2;
                v312 = true;
            else
                v312 = false;
            end;

            p274.beat2 = v311;
            local period3 = ItemEffectsConfig.BEATS.b4.period;
            local v313 = math.min(p274.beat4, ItemEffectsConfig.BEATS.b4.clamp) + u2;
            local v314;

            if period3 < v313 then
                v313 = v313 - period3;
                v314 = true;
            else
                v314 = false;
            end;

            p274.beat4 = v313;
            local v315 = math.min(p274.jitter, ItemEffectsConfig.BEATS.jitterClamp) * 2;
            local v316 = v315 > 2;

            if v316 then
                v315 = v315 - 2;
            end;

            if v315 <= 0 or v315 >= 2 then
                v315 = math.random() * 2;
            end;

            p274.jitter = v315;
            dispatch(p274, p275, {
                b1 = v310,
                b2 = v312,
                b3 = v316,
                b4 = v314
            });
        end;
    else
        p274.accum = 0;
        table.clear(p274.ruleTimers);
        table.clear(p274.ruleSeen);
    end;

    updateAura(p274, p275, v277);

    return v305, v306;
end;

function u3.SetVisible(p317: table, p318: boolean) -- Line: 977
    p317.visible = p318;
end;

function u3.Destroy(p319: table) -- Line: 981
    p319.visible = false;
    p319.auraEffect = 0;
end;

return u3;