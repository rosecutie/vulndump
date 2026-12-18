-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local ExscWings = require(Shared.ExscWings);
local TileConfig = require(Shared.TileConfig);
local WorldSprites = require(Shared.WorldSprites);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local FRAMES = ExscWings.FRAMES;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(205, 130, 255);
local v2 = {};
local u3 = WorldSprites.Layer("ExscWings");
local u4 = WorldSprites.Layer("ExscWingsBig");
local u5 = WorldSprites.Layer("ExscWingsCrest");
local u6 = nil;

local function image() -- Line: 38
    -- upvalues: u6 (ref), AssetImages (copy), ExscWings (copy)
    if u6 == nil then
        local v7 = AssetImages.Get(ExscWings.SHEET);
        u6 = string.sub(v7, 1, 13) ~= "rbxassetid://" and "" or v7;
    end;

    if u6 == "" then
        return nil;
    end;

    return u6;
end;

local u8 = {};
local Random_new_ret = Random.new();

local function add(p9: any, p10: number, p11: number, p12: number, p13: number, p14: number, p15: number?) -- Line: 72
    -- upvalues: u6 (ref), AssetImages (copy), ExscWings (copy), u8 (copy), WorldSprites (copy), u4 (copy), u3 (copy), Color3_new_ret (copy), u1 (copy)
    if u6 == nil then
        local v16 = AssetImages.Get(ExscWings.SHEET);
        u6 = string.sub(v16, 1, 13) ~= "rbxassetid://" and "" or v16;
    end;

    local v17;

    if u6 == "" then
        v17 = nil;
    else
        v17 = u6;
    end;

    if not v17 or #u8 >= 260 then
        return nil;
    end;

    local v18;

    if p9.w >= 24 or p9.h >= 24 then
        v18 = u4;
    else
        v18 = u3;
    end;

    local v19 = WorldSprites.Acquire(v18, p12, 0.8);

    if not v19 then
        return nil;
    end;

    WorldSprites.Look(v19, v17, Vector2.new(p9.x, p9.y), Vector2.new(p9.w, p9.h));
    WorldSprites.Tint(v19, Color3_new_ret);
    local v20 = {
        frame = nil,
        loopFps = nil,
        vx = 0,
        vy = 0,
        drag = 0,
        gravity = 0,
        grow = 0,
        flipX = false,
        rotation = 0,
        spin = 0,
        fadeFrom = 0.62,
        alpha = 1,
        orbit = nil,
        sprite = v19,
        url = v17,
        run = p9,
        born = p13,
        life = p14,
        x = p10,
        y = p11,
        size = (p15 or 1) * u1,
        tint = Color3_new_ret
    };
    table.insert(u8, v20);

    return v20;
end;

local u21 = setmetatable({}, {
    __mode = "k"
});

local function dropCrest(p22: table) -- Line: 120
    -- upvalues: WorldSprites (copy)
    if p22.crest then
        WorldSprites.Release(p22.crest);
        p22.crest = nil;
    end;
end;

function v2.Watching(p23: userdata) -- Line: 127
    -- upvalues: u21 (copy)
    return u21[p23] ~= nil;
end;

local function spawnDoubleJumpBurst(p24: userdata, p25: vector, p26: number, p27: number) -- Line: 132
    -- upvalues: add (copy), FRAMES (copy), Color3_fromRGB_ret (copy), Random_new_ret (copy), Players (copy)
    local v28 = p25.Y - p26 * 15;
    local Z = p25.Z;
    local v29 = add(FRAMES.rift, p25.X, v28, Z + 0.04, p27, 0.44, 1.38);

    if v29 then
        v29.grow = 0.52;
        v29.fadeFrom = 0.55;
        v29.vy = p26 * -1.2;
    end;

    local v30 = add(FRAMES.rift, p25.X, v28 + p26 * 1.5, Z + 0.10200000000000001, p27 + 0.07, 0.42, 1.15);

    if v30 then
        v30.grow = 0.72;
        v30.alpha = 0.82;
        v30.tint = Color3_fromRGB_ret;
        v30.fadeFrom = 0.45;
    end;

    for i = 1, 4 do
        local v31 = (i - 2.5) * 11.5 * p26 + Random_new_ret:NextNumber(-2.5, 2.5) * p26;
        local v32 = add(FRAMES.wisp, p25.X + v31, v28 + p26 * 3, Z + ((i == 2 or i == 3) and 0.17 or 0.04), p27 + (i - 1) * 0.02, 0.36 + Random_new_ret:NextNumber(0, 0.08), 1.05 + Random_new_ret:NextNumber(-0.1, 0.2));
        local v33;

        if v32 then
            v32.vy = (34 + Random_new_ret:NextNumber(8, 22)) * p26;
            v32.vx = v31 * 0.45;
            v32.drag = 2.6;
            v32.fadeFrom = 0.5;
            v33 = i;
        else
            v33 = i;
        end;
    end;

    local v34 = add(FRAMES.diamond, p25.X, p25.Y + p26 * 2, Z + 0.04, p27, 0.38, 1.35);

    if v34 then
        v34.grow = 0.38;
        v34.fadeFrom = 0.55;
    end;

    for _, v in ipairs({ -1, 1 }) do
        local v35 = add(FRAMES.crescent, p25.X + v * 26 * p26, p25.Y + p26 * 4, Z + 0.17, p27 + 0.015, 0.28, 1.25);

        if v35 then
            v35.flipX = v > 0;
            v35.vx = v * 56 * p26;
            v35.vy = p26 * -12;
            v35.drag = 3.2;
            v35.grow = 0.35;
            v35.fadeFrom = 0.45;
        end;
    end;

    for i = 1, 5 do
        local v36 = (i - 1) * 32.5 + -155 + Random_new_ret:NextNumber(-8, 8);
        local math_rad_ret = math.rad(v36);
        local v37 = Random_new_ret:NextNumber(38, 66) * p26;
        local v38 = add(FRAMES.feather, p25.X + math.cos(math_rad_ret) * 14 * p26, p25.Y + p26 * 2, Z + (i % 2 == 0 and 0.17 or 0.04), p27 + 0.02, Random_new_ret:NextNumber(0.7, 1.05), Random_new_ret:NextNumber(0.95, 1.25));
        local v39;

        if v38 then
            v38.vx = math.cos(math_rad_ret) * v37;
            v38.vy = math.sin(math_rad_ret) * v37 * 0.55 + p26 * 16;
            v38.drag = 2.4;
            v38.gravity = p26 * -24;
            v38.loopFps = 7;
            v38.spin = Random_new_ret:NextNumber(-90, 90);
            v38.fadeFrom = 0.65;
            v39 = i;
        else
            v39 = i;
        end;
    end;

    for i = 1, 8 do
        local v40 = i / 8 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
        local v41 = i % 2 == 0;
        local v42;

        if v41 then
            v42 = FRAMES.shard;
        else
            v42 = FRAMES.sparkle;
        end;

        local v43 = Random_new_ret:NextNumber(42, 74) * p26;
        local v44 = add(v42, p25.X + math.cos(v40) * 10 * p26, v28 + p26 * 4, Z + 0.17, p27, Random_new_ret:NextNumber(0.38, 0.6), Random_new_ret:NextNumber(0.85, 1.15));
        local v45;

        if v44 then
            v44.vx = math.cos(v40) * v43;
            v44.vy = math.sin(v40) * v43 * 0.45 + p26 * 24;
            v44.drag = 3;
            v44.loopFps = v41 and 12 or nil;
            v44.fadeFrom = 0.5;
            v45 = i;
        else
            v45 = i;
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v46 = LocalPlayer and (LocalPlayer.Character == p24 and LocalPlayer:FindFirstChildOfClass("PlayerGui"));

    if v46 then
        v46:SetAttribute("CameraKickPower", 0.09);
        v46:SetAttribute("CameraKickAt", p27);
    end;
end;

function v2.LocalAirJump(p47: userdata, p48: vector) -- Line: 236
    -- upvalues: ExscWings (copy), u21 (copy), spawnDoubleJumpBurst (copy), u1 (copy)
    if not ExscWings.Worn(p47) then
        return;
    end;

    local v49 = u21[p47];
    local os_clock_ret = os.clock();

    if not v49 then
        v49 = {
            crest = nil,
            lastAirJumpAt = 0,
            localAirJumpClock = 0,
            afterJumpUntil = 0,
            orbitPhase = 0,
            nextAmbient = os_clock_ret,
            nextFeather = os_clock_ret,
            nextWake = os_clock_ret
        };
        u21[p47] = v49;
    end;

    if os_clock_ret - v49.localAirJumpClock < 0.14 then
        return;
    end;

    v49.localAirJumpClock = os_clock_ret;
    v49.afterJumpUntil = os_clock_ret + 0.65;
    spawnDoubleJumpBurst(p47, p48, u1, os_clock_ret);
end;

function v2.Observe(p50: userdata, p51: table) -- Line: 254
    -- upvalues: u21 (copy), WorldSprites (copy), Random_new_ret (copy), spawnDoubleJumpBurst (copy), u6 (ref), AssetImages (copy), ExscWings (copy), u5 (copy), FRAMES (copy), Color3_new_ret (copy), add (copy)
    local v52 = u21[p50];

    if not p51.worn then
        if v52 then
            if v52.crest then
                WorldSprites.Release(v52.crest);
                v52.crest = nil;
            end;

            u21[p50] = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();

    if not v52 then
        v52 = {
            crest = nil,
            localAirJumpClock = -10,
            afterJumpUntil = 0,
            lastAirJumpAt = p51.airJumpAt,
            nextAmbient = os_clock_ret + 0.15,
            nextFeather = os_clock_ret + 0.4,
            nextWake = os_clock_ret,
            orbitPhase = Random_new_ret:NextNumber(0, 6.283185307179586)
        };
        u21[p50] = v52;
    end;

    if not p51.visible then
        if v52.crest then
            WorldSprites.Release(v52.crest);
            v52.crest = nil;
        end;

        v52.lastAirJumpAt = p51.airJumpAt;

        return;
    end;

    local scale = p51.scale;
    local center = p51.center;
    local v53 = p51.state == "Jump" and true or p51.state == "Fall";
    local v54 = math.abs(p51.velX) > 20 and true or v53;

    if p51.airJumpAt > v52.lastAirJumpAt then
        v52.lastAirJumpAt = p51.airJumpAt;

        if os_clock_ret - v52.localAirJumpClock > 0.35 then
            local v55 = p51.airJumpPos or center;
            v52.afterJumpUntil = os_clock_ret + 0.65;
            spawnDoubleJumpBurst(p50, v55, scale, os_clock_ret);
        end;
    end;

    if u6 == nil then
        local v56 = AssetImages.Get(ExscWings.SHEET);
        u6 = string.sub(v56, 1, 13) ~= "rbxassetid://" and "" or v56;
    end;

    local v57;

    if u6 == "" then
        v57 = nil;
    else
        v57 = u6;
    end;

    if v57 then
        if not v52.crest then
            v52.crest = WorldSprites.Acquire(u5, center.Z + 0.04, 0.8);
        end;

        local crest = v52.crest;

        if crest then
            local v58 = math.sin(os_clock_ret * 4.4) * 0.5 + 0.5;
            local v59 = os_clock_ret < v52.afterJumpUntil;
            local v60 = (v59 and 0.92 or (v53 and 0.72 or 0.54)) + v58 * 0.1;
            local diamond = FRAMES.diamond;
            WorldSprites.Look(crest, v57, Vector2.new(diamond.x, diamond.y), Vector2.new(diamond.w, diamond.h));
            WorldSprites.Tint(crest, Color3_new_ret);
            WorldSprites.Place(crest, center.X, center.Y + (v53 and 3 or 1) * scale, diamond.w * scale * v60, diamond.h * scale * v60);
            local v61;

            if v59 then
                v61 = 0.12;
            elseif v53 then
                v61 = 0.32 - v58 * 0.12;
            else
                v61 = 0.55 - v58 * 0.14;
            end;

            WorldSprites.Style(crest, 0, v61);
        end;
    end;

    if os_clock_ret < v52.afterJumpUntil and v52.nextWake <= os_clock_ret then
        v52.nextWake = os_clock_ret + 0.042;
        local v62 = Random_new_ret:NextInteger(0, 1) == 0 and -1 or 1;
        local v63 = center.X + v62 * Random_new_ret:NextNumber(8, 26) * scale;
        local v64 = center.Y + Random_new_ret:NextNumber(-10, 8) * scale;
        local v65;

        if Random_new_ret:NextNumber() < 0.55 then
            v65 = FRAMES.sparkle;
        else
            v65 = FRAMES.shard;
        end;

        local v66 = add(v65, v63, v64, center.Z + 0.17, os_clock_ret, Random_new_ret:NextNumber(0.32, 0.52), Random_new_ret:NextNumber(0.75, 1.05));

        if v66 then
            v66.vx = -p51.velX * 0.12 * scale + v62 * Random_new_ret:NextNumber(4, 16) * scale;
            v66.vy = Random_new_ret:NextNumber(-16, 12) * scale;
            v66.drag = 2.2;
            v66.loopFps = v65 == FRAMES.shard and 12 or nil;
            v66.fadeFrom = 0.45;
        end;
    end;

    if v52.nextAmbient <= os_clock_ret then
        v52.nextAmbient = os_clock_ret + (v53 and 0.11 or (v54 and 0.16 or 0.28));
        v52.orbitPhase = v52.orbitPhase + (1.35 + Random_new_ret:NextNumber(-0.3, 0.3));
        local v67 = math.cos(v52.orbitPhase) >= 0 and 1 or -1;
        local v68;

        if v53 then
            v68 = Random_new_ret:NextNumber(16, 36);
        else
            v68 = Random_new_ret:NextNumber(10, 22);
        end;

        local v69;

        if v53 then
            v69 = Random_new_ret:NextNumber(-6, 14);
        else
            v69 = Random_new_ret:NextNumber(-6, 10);
        end;

        local v70 = Random_new_ret:NextNumber() < 0.42;
        local v71;

        if v70 then
            v71 = FRAMES.orb;
        else
            v71 = FRAMES.sparkle;
        end;

        local v72 = add(v71, center.X + v67 * v68 * scale, center.Y + v69 * scale, center.Z + (v70 and 0.04 or 0.17), os_clock_ret, Random_new_ret:NextNumber(0.55, 0.9), Random_new_ret:NextNumber(0.65, 0.92));

        if v72 then
            if v54 or not v70 then
                v72.vx = -p51.velX * 0.18 * scale + Random_new_ret:NextNumber(-8, 8) * scale;
                v72.vy = Random_new_ret:NextNumber(8, 22) * scale;
                v72.drag = 1.6;
            else
                v72.orbit = {
                    cx = center.X + v67 * 14 * scale,
                    cy = center.Y + scale * 2,
                    rx = Random_new_ret:NextNumber(9, 15) * scale,
                    ry = Random_new_ret:NextNumber(5, 9) * scale,
                    a0 = v52.orbitPhase,
                    speed = v67 * Random_new_ret:NextNumber(2, 3)
                };
            end;

            v72.alpha = v53 and 0.95 or 0.78;
            v72.fadeFrom = 0.5;
        end;
    end;

    if v53 and v52.nextFeather <= os_clock_ret then
        v52.nextFeather = os_clock_ret + Random_new_ret:NextNumber(0.28, 0.48);
        local v73 = Random_new_ret:NextInteger(0, 1) == 0 and -1 or 1;
        local v74 = add(FRAMES.feather, center.X + v73 * Random_new_ret:NextNumber(16, 32) * scale, center.Y + Random_new_ret:NextNumber(-2, 10) * scale, center.Z + 0.04, os_clock_ret, Random_new_ret:NextNumber(0.75, 1.15), Random_new_ret:NextNumber(0.85, 1.1));

        if v74 then
            v74.vx = v73 * Random_new_ret:NextNumber(8, 20) * scale - p51.velX * 0.1 * scale;
            v74.vy = Random_new_ret:NextNumber(-8, 6) * scale;
            v74.drag = 1.8;
            v74.gravity = scale * -18;
            v74.loopFps = 6;
            v74.spin = Random_new_ret:NextNumber(-65, 65);
            v74.fadeFrom = 0.65;
        end;
    end;
end;

local u75 = WorldSprites.Clock();

function v2.Step(p76: number) -- Line: 397
    -- upvalues: WorldSprites (copy), u5 (copy), u8 (copy), u75 (copy), u3 (copy), u4 (copy)
    WorldSprites.Fit(u5);

    if #u8 == 0 then
        return;
    end;

    if not WorldSprites.Due(u75, p76, WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(u3);
    WorldSprites.Fit(u4);

    for i = #u8, 1, -1 do
        local v77 = u8[i];
        local v78 = p76 - v77.born;
        local v79;

        if v77.life <= v78 then
            WorldSprites.Release(v77.sprite);
            table.remove(u8, i);
            v79 = i;
        elseif v78 < 0 then
            v79 = i;
        else
            local v80 = v78 / v77.life;
            local run = v77.run;
            local v81;

            if v77.frame then
                v81 = v77.frame;
            elseif v77.loopFps then
                v81 = math.floor(v78 * v77.loopFps) % run.count;
            else
                local v82 = run.count - 1;
                local math_floor_ret = math.floor(v80 * run.count);
                v81 = math.min(v82, math_floor_ret);
            end;

            local v83 = run.x + v81 * run.step;

            if v77.flipX then
                WorldSprites.Look(v77.sprite, v77.url, Vector2.new(v83 + run.w, run.y), Vector2.new(-run.w, run.h));
            else
                WorldSprites.Look(v77.sprite, v77.url, Vector2.new(v83, run.y), Vector2.new(run.w, run.h));
            end;

            WorldSprites.Tint(v77.sprite, v77.tint);
            local v84, v85;

            if v77.orbit then
                local orbit = v77.orbit;
                local v86 = orbit.a0 + orbit.speed * v78;
                v84 = orbit.cx + math.cos(v86) * orbit.rx;
                v85 = orbit.cy + math.sin(v86) * orbit.ry;
            elseif v77.drag > 0 then
                local drag = v77.drag;
                local v87 = (1 - math.exp(-drag * v78)) / drag;
                v84 = v77.x + v77.vx * v87;
                v85 = v77.y + v77.vy * v87 + v77.gravity * 0.5 * v78 * v78;
            else
                v84 = v77.x + v77.vx * v78;
                v85 = v77.y + v77.vy * v78 + v77.gravity * 0.5 * v78 * v78;
            end;

            local v88 = v77.grow * v80 + 1;
            local v89 = 1 - v77.alpha * (1 - (v77.fadeFrom >= v80 and 0 or (v80 - v77.fadeFrom) / (1 - v77.fadeFrom)));
            WorldSprites.Place(v77.sprite, v84, v85, run.w * v77.size * v88, run.h * v77.size * v88);
            WorldSprites.Style(v77.sprite, v77.rotation + v77.spin * v78, v89);
            v79 = i;
        end;
    end;
end;

function v2.Clear() -- Line: 459
    -- upvalues: u8 (copy), WorldSprites (copy), u21 (copy)
    for _, v in ipairs(u8) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(u8);

    for _, v in pairs(u21) do
        if v.crest then
            WorldSprites.Release(v.crest);
            v.crest = nil;
        end;
    end;

    table.clear(u21);
end;

return v2;