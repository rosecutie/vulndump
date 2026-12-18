-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local GameAudio = require(Shared.GameAudio);
local NebulaPickaxe = require(Shared.NebulaPickaxe);
local TileConfig = require(Shared.TileConfig);
local WorldSprites = require(Shared.WorldSprites);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local FRAMES = NebulaPickaxe.FRAMES;
local Color3_new_ret = Color3.new(1, 1, 1);
local SWING = NebulaPickaxe.SWING;
local v2 = {};
local u3 = WorldSprites.Layer("NebulaPickaxe");
local u4 = WorldSprites.Layer("NebulaPickaxeBig");
local u5 = WorldSprites.Layer("NebulaPickaxeVortex");
local u6 = (-1 / 0);

local function fitVortexLayer() -- Line: 46
    -- upvalues: u6 (ref), WorldSprites (copy), u5 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u6 > 0.004 then
        u6 = os_clock_ret;
        WorldSprites.Fit(u5);
    end;
end;

local u7 = nil;

local function image() -- Line: 54
    -- upvalues: u7 (ref), AssetImages (copy), NebulaPickaxe (copy)
    if u7 == nil then
        local v8 = AssetImages.Get(NebulaPickaxe.SHEET);
        u7 = string.sub(v8, 1, 13) ~= "rbxassetid://" and "" or v8;
    end;

    if u7 == "" then
        return nil;
    end;

    return u7;
end;

local u9 = {};

local function add(p10: any, p11: number, p12: number, p13: number, p14: number, p15: number, p16: number?) -- Line: 82
    -- upvalues: u7 (ref), AssetImages (copy), NebulaPickaxe (copy), u9 (copy), WorldSprites (copy), u4 (copy), u3 (copy), Color3_new_ret (copy), u1 (copy)
    if u7 == nil then
        local v17 = AssetImages.Get(NebulaPickaxe.SHEET);
        u7 = string.sub(v17, 1, 13) ~= "rbxassetid://" and "" or v17;
    end;

    local v18;

    if u7 == "" then
        v18 = nil;
    else
        v18 = u7;
    end;

    if not v18 or #u9 >= 240 then
        return nil;
    end;

    local v19;

    if p10.w > 24 or p10.h > 24 then
        v19 = u4;
    else
        v19 = u3;
    end;

    local v20 = WorldSprites.Acquire(v19, p13, 0.8);

    if not v20 then
        return nil;
    end;

    WorldSprites.Look(v20, v18, Vector2.new(p10.x, p10.y), Vector2.new(p10.w, p10.h));
    WorldSprites.Tint(v20, Color3_new_ret);
    local v21 = {
        frame = nil,
        fps = nil,
        vx = 0,
        vy = 0,
        gravity = 0,
        grow = 1,
        growTime = 0,
        rotation = 0,
        spin = 0,
        mirror = false,
        fadeFrom = 0.6,
        alpha = 1,
        toward = nil,
        swirl = 0,
        sprite = v20,
        run = p10,
        born = p14,
        life = p15,
        x = p11,
        y = p12,
        size = (p16 or 1) * u1
    };
    table.insert(u9, v21);

    return v21;
end;

local u22 = setmetatable({}, {
    __mode = "k"
});
local Random_new_ret = Random.new();

local function dropVortex(p23: table) -- Line: 128
    -- upvalues: WorldSprites (copy)
    if p23.vortex then
        WorldSprites.Release(p23.vortex);
        p23.vortex = nil;
    end;
end;

local function dropAura(p24: table) -- Line: 134
    -- upvalues: WorldSprites (copy)
    if p24.aura then
        WorldSprites.Release(p24.aura);
        p24.aura = nil;
    end;
end;

function v2.Watching(p25: userdata) -- Line: 142
    -- upvalues: u22 (copy)
    return u22[p25] ~= nil;
end;

function v2.Observe(p26: userdata, p27: table) -- Line: 147
    -- upvalues: u22 (copy), WorldSprites (copy), Random_new_ret (copy), u1 (copy), u7 (ref), AssetImages (copy), NebulaPickaxe (copy), u5 (copy), FRAMES (copy), u6 (ref), add (copy), Players (copy), GameAudio (copy)
    local v28 = u22[p26];

    if not p27.worn then
        if v28 then
            if v28.vortex then
                WorldSprites.Release(v28.vortex);
                v28.vortex = nil;
            end;

            if v28.aura then
                WorldSprites.Release(v28.aura);
                v28.aura = nil;
            end;

            u22[p26] = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();

    if not v28 then
        v28 = {
            full = false,
            vortex = nil,
            aura = nil,
            lastDust = nil,
            nextMote = 0,
            size = 1,
            nextWisp = os_clock_ret + 0.2,
            nextTwinkle = os_clock_ret + Random_new_ret:NextNumber(0.4, 1.2),
            shoulder = p27.center,
            seenAt = os_clock_ret
        };
        u22[p26] = v28;
    end;

    local v29 = p27.scale / u1;
    v28.size = v29;
    v28.seenAt = os_clock_ret;
    v28.shoulder = p27.center + Vector3.new(p27.pivot.X * p27.scale, -p27.pivot.Y * p27.scale, 0);

    if u7 == nil then
        local v30 = AssetImages.Get(NebulaPickaxe.SHEET);
        u7 = string.sub(v30, 1, 13) ~= "rbxassetid://" and "" or v30;
    end;

    local v31;

    if u7 == "" then
        v31 = nil;
    else
        v31 = u7;
    end;

    local head = p27.head;

    if not (p27.visible and (v31 and head)) then
        if v28.vortex then
            WorldSprites.Release(v28.vortex);
            v28.vortex = nil;
        end;

        if v28.aura then
            WorldSprites.Release(v28.aura);
            v28.aura = nil;
        end;

        v28.lastDust = nil;

        return;
    end;

    local v32 = p27.center + Vector3.new(head.X * p27.scale, -head.Y * p27.scale, 0);
    local charge = p27.charge;

    if charge > 0 then
        if not v28.vortex then
            v28.vortex = WorldSprites.Acquire(u5, v32.Z + 0.05, 0.8);
        end;

        local vortex = v28.vortex;

        if vortex then
            local vortex2 = FRAMES.vortex;
            local os_clock_ret2 = os.clock();

            if os_clock_ret2 - u6 > 0.004 then
                u6 = os_clock_ret2;
                WorldSprites.Fit(u5);
            end;

            local v33 = math.floor(os_clock_ret * (charge * 16 + 14)) % vortex2.count;
            local v34 = p27.facing < 0;
            local Look = WorldSprites.Look;
            local Vector2_new_ret = Vector2.new(vortex2.x + v33 * vortex2.step + (not v34 and 0 or vortex2.w), vortex2.y);
            local v35;

            if v34 then
                v35 = -vortex2.w;
            else
                v35 = vortex2.w;
            end;

            Look(vortex, v31, Vector2_new_ret, Vector2.new(v35, vortex2.h));
            local v36 = charge < 1 and 1 or math.sin(os_clock_ret * 20) * 0.07 + 1;
            local v37 = vortex2.w * u1 * v29 * (charge * 0.75 + 0.55) * v36;
            WorldSprites.Place(vortex, v32.X, v32.Y, v37, v37);
            WorldSprites.Style(vortex, os_clock_ret * (charge * 200 + 90) * p27.facing % 360, 1 - (charge * 0.65 + 0.35));
        end;

        if v28.nextMote <= os_clock_ret then
            v28.nextMote = os_clock_ret + 1 / (charge * 28 + 8);
            local v38 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v39 = Random_new_ret:NextNumber(24, 34) * u1 * v29;
            local v40;

            if Random_new_ret:NextNumber() < 0.35 then
                v40 = FRAMES.shard;
            else
                v40 = FRAMES.twinkle;
            end;

            local v41 = add(v40, v32.X + math.cos(v38) * v39, v32.Y + math.sin(v38) * v39, v32.Z + 0.16, os_clock_ret, 0.34, v29);

            if v41 then
                v41.toward = Vector3.new(v32.X, v32.Y, v32.Z + 0.16);
                v41.swirl = p27.facing * 0.45;
                v41.frame = Random_new_ret:NextInteger(0, 1);
                v41.spin = Random_new_ret:NextNumber(-360, 360);
                v41.fadeFrom = 0.8;
            end;
        end;

        if v28.aura then
            WorldSprites.Release(v28.aura);
            v28.aura = nil;
        end;
    elseif v28.vortex then
        WorldSprites.Release(v28.vortex);
        v28.vortex = nil;
    end;

    if charge >= 1 and not v28.full then
        v28.full = true;
        add(FRAMES.flare, v32.X, v32.Y, v32.Z + 0.16, os_clock_ret, 0.22, 1.4 * v29);

        if Players.LocalPlayer and Players.LocalPlayer.Character == p26 then
            GameAudio.Play(NebulaPickaxe.CHARGE_SOUND);
        end;
    elseif charge < 1 then
        v28.full = false;
    end;

    if charge == 0 then
        if not v28.aura then
            v28.aura = WorldSprites.Acquire(u5, v32.Z + 0.05, 0.8);
        end;

        local aura = v28.aura;

        if aura then
            local aura2 = FRAMES.aura;
            local os_clock_ret2 = os.clock();

            if os_clock_ret2 - u6 > 0.004 then
                u6 = os_clock_ret2;
                WorldSprites.Fit(u5);
            end;

            local v42 = math.floor(os_clock_ret * 9) % aura2.count;
            local v43 = p27.facing < 0;
            local Look = WorldSprites.Look;
            local Vector2_new_ret = Vector2.new(aura2.x + v42 * aura2.step + (not v43 and 0 or aura2.w), aura2.y);
            local v44;

            if v43 then
                v44 = -aura2.w;
            else
                v44 = aura2.w;
            end;

            Look(aura, v31, Vector2_new_ret, Vector2.new(v44, aura2.h));
            local v45 = aura2.w * u1 * v29 * (math.sin(os_clock_ret * 5) * 0.06 + 1);
            WorldSprites.Place(aura, v32.X, v32.Y, v45, v45);
            WorldSprites.Style(aura, 0, 0.12);
        end;

        local lastDust = v28.lastDust;

        if not lastDust or (v32 - lastDust).Magnitude > 3 * u1 * v29 then
            v28.lastDust = v32;
            local v46 = lastDust and add(FRAMES.twinkle, v32.X + Random_new_ret:NextNumber(-2, 2) * u1 * v29, v32.Y + Random_new_ret:NextNumber(-3, 3) * u1 * v29, v32.Z + 0.16, os_clock_ret, Random_new_ret:NextNumber(0.3, 0.5), v29);

            if v46 then
                v46.frame = Random_new_ret:NextInteger(0, 2);
                v46.vy = -4 * u1;
                v46.fadeFrom = 0.3;
            end;
        end;

        if v28.nextWisp <= os_clock_ret then
            v28.nextWisp = os_clock_ret + Random_new_ret:NextNumber(0.35, 0.6);
            local v47 = add(FRAMES.wisp, v32.X + Random_new_ret:NextNumber(-5, 5) * u1 * v29, v32.Y + Random_new_ret:NextNumber(-6, 6) * u1 * v29, v32.Z + 0.05, os_clock_ret, Random_new_ret:NextNumber(0.6, 0.9), v29);

            if v47 then
                v47.vx = Random_new_ret:NextNumber(-3, 3) * u1;
                v47.vy = Random_new_ret:NextNumber(8, 14) * u1;
                v47.fadeFrom = 0.25;
                v47.alpha = 0.9;
            end;
        end;

        if v28.nextTwinkle <= os_clock_ret then
            v28.nextTwinkle = os_clock_ret + Random_new_ret:NextNumber(0.7, 1.4);
            local v48 = add(FRAMES.twinkle, v32.X + Random_new_ret:NextNumber(-6, 6) * u1 * v29, v32.Y + Random_new_ret:NextNumber(-10, 10) * u1 * v29, v32.Z + 0.16, os_clock_ret, 0.3, v29);

            if v48 then
                v48.fadeFrom = 0.4;
            end;
        end;
    end;
end;

local function chips(p49: vector, p50: number, p51: number, p52: number, p53: number) -- Line: 281
    -- upvalues: Random_new_ret (copy), add (copy), FRAMES (copy), u1 (copy)
    for i = 1, p51 do
        local v54 = Random_new_ret:NextNumber(-2.9845130209103035, -0.15707963267948966);
        local v55 = add(FRAMES.shard, p49.X, p49.Y, p49.Z, p50 + Random_new_ret:NextNumber(0, 0.03), Random_new_ret:NextNumber(0.38, 0.58), p53);
        local v56;

        if v55 then
            local v57 = Random_new_ret:NextNumber(0.55, 1) * p52 * u1;
            local v58 = math.cos(v54) * v57;
            local v59 = -math.sin(v54) * v57;
            v55.vx = v58;
            v55.vy = v59;
            v55.gravity = -320 * u1;
            v55.frame = Random_new_ret:NextInteger(0, 1);
            v55.spin = Random_new_ret:NextNumber(-540, 540);
            v55.fadeFrom = 0.55;
            v56 = i;
        else
            v56 = i;
        end;
    end;
end;

local function smear(p60: vector, p61: vector, p62: number, p63: number, p64: number, p65: number, p66: number) -- Line: 297
    -- upvalues: NebulaPickaxe (copy), add (copy), FRAMES (copy)
    local math_atan2_ret = math.atan2(-(p61.Y - p60.Y), (p61.X - p60.X) * p62);
    local v67 = math.deg(math_atan2_ret) + NebulaPickaxe.PAST;
    local v68 = add(FRAMES.smear, p60.X, p60.Y, p64, p63, 0.2, p65 * p66);

    if v68 then
        v68.mirror = p62 < 0;

        if p62 < 0 then
            v67 = -v67;
        end;

        v68.rotation = v67;
        v68.fadeFrom = 0.5;
        v68.alpha = 0.92;
    end;
end;

function v2.Punch(p69: vector, u70: vector, p71: number, p72: number, p73: userdata?, p74: boolean) -- Line: 311
    -- upvalues: u7 (ref), AssetImages (copy), NebulaPickaxe (copy), u22 (copy), u1 (copy), smear (copy), SWING (copy), add (copy), FRAMES (copy), chips (copy), Random_new_ret (copy), GameAudio (copy), Players (copy)
    if u7 == nil then
        local v75 = AssetImages.Get(NebulaPickaxe.SHEET);
        u7 = string.sub(v75, 1, 13) ~= "rbxassetid://" and "" or v75;
    end;

    local v76;

    if u7 == "" then
        v76 = nil;
    else
        v76 = u7;
    end;

    if not v76 then
        return;
    end;

    local v77 = p69.Z + 0.3;
    local v78;

    if p73 then
        v78 = u22[p73];
    else
        v78 = p73;
    end;

    local v79;

    if v78 == nil then
        v79 = false;
    else
        v79 = os.clock() - v78.seenAt < 0.5;
    end;

    local v80;

    if v79 and v78 then
        v80 = Vector3.new(v78.shoulder.X, v78.shoulder.Y, p69.Z);
    else
        v80 = p69 + Vector3.new(p72 * -7 * u1, -4 * u1, 0);
    end;

    local v81 = not (v79 and v78) and 1 or v78.size;
    local v82 = p71 + NebulaPickaxe.HitDelay(p74);

    if not p74 then
        p71 = p71 + SWING.raise;
    end;

    smear(v80, u70, p72, p71, v77, p74 and 1.3 or 1, v81);

    if not p74 then
        add(FRAMES.burst, u70.X - p72 * 6 * u1, u70.Y, v77, v82, 0.24, 1);
        chips(Vector3.new(u70.X, u70.Y, v77), v82, 3, 110, 1);

        return;
    end;

    local v83 = p72 * -380;
    local v84 = add(FRAMES.well, u70.X, u70.Y, v77, v82, 0.42, 1);

    if v84 then
        v84.fps = 24;
        v84.grow = 0.5;
        v84.growTime = 0.08;
        v84.spin = v83;
        v84.mirror = p72 < 0;
        v84.fadeFrom = 1;
    end;

    for i = 0, 26 do
        local v85 = math.floor(i / 3) % 3 - 1;
        local v86 = u70.X + ((i % 3 - 1) * 32 + Random_new_ret:NextNumber(-11, 11)) * u1;
        local v87 = u70.Y + (v85 * 32 + Random_new_ret:NextNumber(-11, 11)) * u1;
        local Vector3_new_ret = Vector3.new(v86, v87, v77 + 0.01);
        local v88 = Random_new_ret:NextNumber(0, 0.1);
        local v89 = i % 3 ~= 0;
        local v90;

        if v89 then
            v90 = FRAMES.shard;
        else
            v90 = FRAMES.twinkle;
        end;

        local v91 = add(v90, Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z, v82 + v88, 0.33999999999999997 - v88, v89 and 1.3 or 1);
        local v92;

        if v91 then
            v91.toward = Vector3.new(u70.X, u70.Y, Vector3_new_ret.Z);
            v91.swirl = p72 * 0.9;
            v91.frame = Random_new_ret:NextInteger(0, 1);
            v91.spin = Random_new_ret:NextNumber(-720, 720);
            v91.fadeFrom = 0.85;
            v92 = i;
        else
            v92 = i;
        end;
    end;

    local v93 = v82 + 0.42;
    local v94 = add(FRAMES.implode, u70.X, u70.Y, v77, v93, 0.1, 1);

    if v94 then
        v94.rotation = v83 * 0.42;
        v94.spin = v83 * 1.5;
        v94.mirror = p72 < 0;
        v94.fadeFrom = 1;
    end;

    local v95 = v93 + 0.1;
    local v96 = add(FRAMES.blast, u70.X, u70.Y, v77, v95, 0.42, 1.05);

    if v96 then
        v96.fadeFrom = 0.85;
    end;

    for i = 1, 12 do
        local v97 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v98 = add(FRAMES.twinkle, u70.X, u70.Y, v77 + 0.01, v95 + Random_new_ret:NextNumber(0, 0.05), Random_new_ret:NextNumber(0.45, 0.7), 1);
        local v99;

        if v98 then
            local v100 = Random_new_ret:NextNumber(90, 170) * u1;
            local v101 = math.cos(v97) * v100;
            local v102 = math.sin(v97) * v100;
            v98.vx = v101;
            v98.vy = v102;
            v98.gravity = -140 * u1;
            v98.frame = Random_new_ret:NextInteger(0, 1);
            v98.fadeFrom = 0.5;
            v99 = i;
        else
            v99 = i;
        end;
    end;

    local task_delay = task.delay;
    local v103 = v95 - os.clock();
    task_delay(math.max(0, v103), function() -- Line: 382
        -- upvalues: GameAudio (ref), u70 (copy)
        GameAudio.Play("BigBoom", u70, 0.7);
    end);
    local LocalPlayer = Players.LocalPlayer;
    local v104 = p73 and (LocalPlayer and (LocalPlayer.Character == p73 and LocalPlayer:FindFirstChildOfClass("PlayerGui")));

    if v104 then
        v104:SetAttribute("CameraKickPower", 0.25);
        v104:SetAttribute("CameraKickAt", v95);
    end;
end;

local u105 = WorldSprites.Clock();

function v2.Step(p106: number) -- Line: 402
    -- upvalues: u22 (copy), WorldSprites (copy), u9 (copy), u105 (copy), u7 (ref), AssetImages (copy), NebulaPickaxe (copy), u3 (copy), u4 (copy)
    local os_clock_ret = os.clock();

    for i, v in pairs(u22) do
        if not i.Parent or os_clock_ret - v.seenAt > 0.35 then
            if v.vortex then
                WorldSprites.Release(v.vortex);
                v.vortex = nil;
            end;

            if v.aura then
                WorldSprites.Release(v.aura);
                v.aura = nil;
            end;

            u22[i] = nil;
        end;
    end;

    if #u9 == 0 then
        return;
    end;

    if not WorldSprites.Due(u105, p106, WorldSprites.Interval()) then
        return;
    end;

    if u7 == nil then
        local v107 = AssetImages.Get(NebulaPickaxe.SHEET);
        u7 = string.sub(v107, 1, 13) ~= "rbxassetid://" and "" or v107;
    end;

    local v108;

    if u7 == "" then
        v108 = nil;
    else
        v108 = u7;
    end;

    if not v108 then
        return;
    end;

    WorldSprites.Fit(u3);
    WorldSprites.Fit(u4);

    for i = #u9, 1, -1 do
        local v109 = u9[i];
        local v110 = p106 - v109.born;
        local v111;

        if v109.life <= v110 then
            WorldSprites.Release(v109.sprite);
            table.remove(u9, i);
            v111 = i;
        elseif v110 < 0 then
            v111 = i;
        else
            local v112 = v110 / v109.life;
            local run = v109.run;
            local frame = v109.frame;

            if not frame then
                if v109.fps then
                    frame = math.floor(v110 * v109.fps) % run.count;
                else
                    local v113 = run.count - 1;
                    local math_floor_ret = math.floor(v112 * run.count);
                    frame = math.min(v113, math_floor_ret);
                end;
            end;

            local v114 = run.x + frame * run.step;
            local Look = WorldSprites.Look;
            local sprite = v109.sprite;

            if v109.mirror then
                v114 = v114 + run.w;
            end;

            local Vector2_new_ret = Vector2.new(v114, run.y);
            local v115;

            if v109.mirror then
                v115 = -run.w;
            else
                v115 = run.w;
            end;

            Look(sprite, v108, Vector2_new_ret, Vector2.new(v115, run.h));
            local v116 = 1 - v109.alpha * (1 - (v109.fadeFrom >= v112 and 0 or (v112 - v109.fadeFrom) / (1 - v109.fadeFrom)));
            local x = v109.x;
            local y = v109.y;
            local v117, v118;

            if v109.toward then
                local v119 = v112 * v112;
                local v120 = v109.x - v109.toward.X;
                local v121 = v109.y - v109.toward.Y;
                local v122 = v109.swirl * 3.2 * v119;
                local math_cos_ret = math.cos(v122);
                local math_sin_ret = math.sin(v122);
                v117 = v109.toward.X + (v120 * math_cos_ret - v121 * math_sin_ret) * (1 - v119);
                v118 = v109.toward.Y + (v120 * math_sin_ret + v121 * math_cos_ret) * (1 - v119);
            else
                v117 = x + v109.vx * v110;
                v118 = y + (v109.vy * v110 + v109.gravity * 0.5 * v110 * v110);
            end;

            local v123 = (v109.growTime <= 0 or v110 >= v109.growTime) and 1 or v109.grow + (1 - v109.grow) * (1 - (1 - v110 / v109.growTime) ^ 2);
            WorldSprites.Place(v109.sprite, v117, v118, run.w * v109.size * v123, run.h * v109.size * v123);
            WorldSprites.Style(v109.sprite, run.w <= 8 and 0 or v109.rotation + v109.spin * v110, v116);
            v111 = i;
        end;
    end;
end;

function v2.Clear() -- Line: 459
    -- upvalues: u9 (copy), WorldSprites (copy), u22 (copy)
    for _, v in ipairs(u9) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(u9);

    for _, v in pairs(u22) do
        if v.vortex then
            WorldSprites.Release(v.vortex);
            v.vortex = nil;
        end;

        if v.aura then
            WorldSprites.Release(v.aura);
            v.aura = nil;
        end;
    end;

    table.clear(u22);
end;

return v2;