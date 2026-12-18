-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local FarPunch = require(Shared.FarPunch);
local RaymanFist = require(Shared.RaymanFist);
local TileConfig = require(Shared.TileConfig);
local TileMath = require(Shared.TileMath);
local WorldSprites = require(Shared.WorldSprites);
local BowLevels = require(Shared.BowLevels);
local u1 = AssetImages.Get("heartbow_fx.png");
local u2 = AssetImages.Get("heartbow_arrow.png");
local u3 = AssetImages.Get("heartbow_wings.png");
local u4 = AssetImages.Get("heartbow.png");
local u5 = AssetImages.Get("heartbow_plain.png");
local u6 = AssetImages.Get("heartbow_bits.png");
local Vector2_new_ret = Vector2.new(-11, -70);
local Vector2_new_ret2 = Vector2.new(-11, 53);
local u7 = TileConfig.TILE_SIZE_Y / 32;
local u8 = AssetImages.Get("heartbow_resonance.png");
local u9 = AssetImages.Get("heartbow_extra_fx.png");
Vector2.new(1.23, 7.3);

local function rotateVec(p10: number, p11: number, p12: number) -- Line: 59
    local math_rad_ret = math.rad(p12);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_sin_ret = math.sin(math_rad_ret);

    return p10 * math_cos_ret - p11 * math_sin_ret, p10 * math_sin_ret + p11 * math_cos_ret;
end;

local u13 = { 9, 16, 24, 32 };
local Vector2_new_ret3 = Vector2.new(-12, -8);
local u14 = { 0.55, 0.75, 0.95, 1.2 };
local u15 = { 3, 2, 1, 0, 1, 2, 1, 0 };
local Vector2_new_ret4 = Vector2.new(17, 4.5);
local u16 = {};
local u17 = WorldSprites.Layer("BowFxAvatar");
local u18 = WorldSprites.Layer("BowFxWorld");
local Random_new_ret = Random.new();
local u19 = setmetatable({}, {
    __mode = "k"
});
local u20 = {};
local u21 = {};
local u22 = nil;

local function release(p23) -- Line: 154
    -- upvalues: WorldSprites (copy)
    if p23 then
        WorldSprites.Release(p23);
    end;
end;

local function lookFx(p24: any, p25: number, p26: number, p27: boolean?) -- Line: 159
    -- upvalues: WorldSprites (copy), u1 (copy)
    WorldSprites.Look(p24, u1, Vector2.new((p25 + (p27 and 1 or 0)) * 64, p26 * 64), Vector2.new(p27 and -64 or 64, 64));
end;

local function lookArrow(p28: any, p29: number, p30: number, p31: boolean) -- Line: 164
    -- upvalues: WorldSprites (copy), u2 (copy)
    WorldSprites.Look(p28, u2, Vector2.new((p29 + (p31 and 1 or 0)) * 96, p30 * 24), Vector2.new(p31 and -96 or 96, 24));
end;

local function step() -- Line: 169
    -- upvalues: u20 (copy), u21 (copy), u22 (ref), WorldSprites (copy), u18 (copy), u9 (copy), u7 (copy), u6 (copy), u1 (copy), u2 (copy)
    if #u20 == 0 and #u21 == 0 then
        if u22 then
            u22:Disconnect();
            u22 = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    WorldSprites.Fit(u18);

    for i = #u20, 1, -1 do
        local v32 = u20[i];
        local v33 = os_clock_ret - v32.born;
        local v34;

        if v32.life <= v33 then
            WorldSprites.Release(v32.sprite);
            table.remove(u20, i);
            v34 = i;
        elseif v33 < 0 then
            WorldSprites.Style(v32.sprite, 0, 1);
            v34 = i;
        else
            local v35 = v33 / v32.life;
            local v36 = v35 * v35;
            local v37 = v33 * 20;

            if v32.kind == "pulse" then
                local math_floor_ret = math.floor(v35 * 8);
                local math_min_ret = math.min(7, math_floor_ret);
                WorldSprites.Look(v32.sprite, u9, Vector2.new(math_min_ret * 96, 0), Vector2.new(96, 64));
                WorldSprites.Place(v32.sprite, v32.pos.X, v32.pos.Y + 12 * u7, 96 * u7, 64 * u7);
                WorldSprites.Style(v32.sprite, 0, 0);
                v34 = i;
            elseif v32.kind == "ring" then
                local math_floor_ret = math.floor(v35 * 6);
                local math_min_ret = math.min(5, math_floor_ret);
                WorldSprites.Look(v32.sprite, u6, Vector2.new(math_min_ret * 72, 8), Vector2.new(72, 20));
                WorldSprites.Place(v32.sprite, v32.pos.X, v32.pos.Y - v35 * 6 * u7, 72 * u7, 20 * u7);
                WorldSprites.Style(v32.sprite, 0, v35);
                v34 = i;
            elseif v32.kind == "feather" then
                WorldSprites.Look(v32.sprite, u6, Vector2.new(0, 32), Vector2.new(16, 16));
                local v38 = v32.pos.X + math.sin(v33 * 5 + v32.phase) * 4 * u7;
                WorldSprites.Place(v32.sprite, v38, v32.pos.Y - v32.size * v33 * u7, 16 * u7, 16 * u7);
                local Style = WorldSprites.Style;
                local sprite = v32.sprite;
                local v39 = math.sin(v33 * 4 + v32.phase) * 0.9 + 1.2;
                Style(sprite, math.deg(v39), v36);
                v34 = i;
            elseif v32.kind == "dust" then
                WorldSprites.Look(v32.sprite, u1, Vector2.new(0, 128), Vector2.new(64, 64));
                local v40 = 28.8 * u7;
                WorldSprites.Place(v32.sprite, v32.pos.X, v32.pos.Y + v37 * 0.3 * u7, v40, v40);
                WorldSprites.Style(v32.sprite, 0, v36);
                v34 = i;
            elseif v32.kind == "star" then
                local v41;

                if v37 < 2 then
                    v41 = v32.size + 1;
                elseif math.floor(v37) % 4 < 2 then
                    v41 = v32.size;
                else
                    v41 = math.max(0, v32.size - 1);
                end;

                local sprite = v32.sprite;
                local math_clamp_ret = math.clamp(v41, 0, 2);
                WorldSprites.Look(sprite, u1, Vector2.new((math_clamp_ret + 0) * 64, 128), Vector2.new(64, 64));
                local v42 = 64 * u7;
                WorldSprites.Place(v32.sprite, v32.pos.X, v32.pos.Y + v37 * 0.6 * u7, v42, v42);
                WorldSprites.Style(v32.sprite, 0, v36);
                v34 = i;
            else
                WorldSprites.Look(v32.sprite, u1, Vector2.new(192, 128), Vector2.new(64, 64));
                local v43 = 64 * u7;
                local v44 = v32.pos.X + math.sin(v37 * 0.5 + v32.phase) * 2 * u7;
                WorldSprites.Place(v32.sprite, v44, v32.pos.Y + (4 + v37 * 1.1) * u7, v43, v43);
                WorldSprites.Style(v32.sprite, 0, v36);
                v34 = i;
            end;
        end;
    end;

    for i = #u21, 1, -1 do
        local v45 = u21[i];
        local v46 = os_clock_ret - v45.born;
        local v47;

        if v46 >= 0.8 then
            local arrow = v45.arrow;

            if arrow then
                WorldSprites.Release(arrow);
            end;

            local trail = v45.trail;

            if trail then
                WorldSprites.Release(trail);
            end;

            local flare = v45.flare;

            if flare then
                WorldSprites.Release(flare);
            end;

            local impact = v45.impact;

            if impact then
                WorldSprites.Release(impact);
            end;

            local crit = v45.crit;

            if crit then
                WorldSprites.Release(crit);
            end;

            table.remove(u21, i);
            v47 = i;
        elseif v46 < 0 then
            v47 = i;
        else
            local v48 = v45.full and 1.2 or 1;
            local math_min_ret = math.min(v46 / 0.3, 1);
            local v49 = v45.origin:Lerp(v45.target, math_min_ret);
            local v50 = math.floor(v46 * 10) % 8;
            local v51 = 38.400000000000006 * u7 * v48;
            local v52 = 9.600000000000001 * u7 * v48;
            local v53 = v49 - v45.dir * 34 * 0.4 * u7 * v48;

            if v45.arrow then
                local flip = v45.flip;
                WorldSprites.Look(v45.arrow, u2, Vector2.new((v50 + (flip and 1 or 0)) * 96, 0), Vector2.new(flip and -96 or 96, 24));
                WorldSprites.Place(v45.arrow, v53.X, v53.Y, v51, v52);
                WorldSprites.Style(v45.arrow, v45.rotation, math_min_ret >= 1 and 1 or 0);
            end;

            if v45.trail then
                local v54 = v53 - v45.dir * 29 * 0.4 * u7 * v48 - v45.dir * 44 * 0.4 * u7 * v48;
                local flip = v45.flip;
                WorldSprites.Look(v45.trail, u2, Vector2.new((v50 + (flip and 1 or 0)) * 96, 24), Vector2.new(flip and -96 or 96, 24));
                WorldSprites.Place(v45.trail, v54.X, v54.Y, v51, v52);
                WorldSprites.Style(v45.trail, v45.rotation, (math.clamp((v46 - 0.3) / 0.15, 0, 1)));
            end;

            if v45.flare then
                local math_floor_ret = math.floor(v46 / 0.3 * 6);

                if math_floor_ret < 6 then
                    WorldSprites.Look(v45.flare, u1, Vector2.new((math_floor_ret + 0) * 64, 256), Vector2.new(64, 64));
                    local v55 = 25.6 * u7 * v48;
                    WorldSprites.Place(v45.flare, v45.origin.X, v45.origin.Y, v55, v55);
                    WorldSprites.Style(v45.flare, 0, 0);
                else
                    WorldSprites.Style(v45.flare, 0, 1);
                end;
            end;

            if v45.impact and v46 >= 0.3 then
                local math_floor_ret = math.floor((v46 - 0.3) / 0.5 * 10);
                local math_min_ret2 = math.min(9, math_floor_ret);
                WorldSprites.Look(v45.impact, u1, Vector2.new((math_min_ret2 + 0) * 64, 320), Vector2.new(64, 64));
                local v56 = 64 * u7 * (v45.full and 1.1 or 0.8);
                WorldSprites.Place(v45.impact, v45.target.X, v45.target.Y, v56, v56);
                WorldSprites.Style(v45.impact, 0, 0);
            end;

            if v45.crit then
                local v57 = v46 - 0.3;

                if v57 >= 0 and v57 < 0.3 then
                    local math_floor_ret = math.floor(v57 / 0.3 * 6);
                    local math_min_ret2 = math.min(5, math_floor_ret);
                    WorldSprites.Look(v45.crit, u9, Vector2.new(math_min_ret2 * 64, 192), Vector2.new(64, 64));
                    local v58 = 64 * u7 * (v45.full and 1.1 or 0.9);
                    WorldSprites.Place(v45.crit, v45.target.X, v45.target.Y, v58, v58);
                    WorldSprites.Style(v45.crit, 0, 0);
                    v47 = i;
                else
                    WorldSprites.Style(v45.crit, 0, 1);
                    v47 = i;
                end;
            else
                v47 = i;
            end;
        end;
    end;
end;

local function ensureStepping() -- Line: 305
    -- upvalues: u22 (ref), RunService (copy), step (copy)
    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

local function jumpBits(p59: vector, p60: number) -- Line: 312
    -- upvalues: u20 (copy), WorldSprites (copy), u18 (copy), Random_new_ret (copy), u22 (ref), RunService (copy), step (copy)
    if #u20 > 120 then
        return;
    end;

    local v61 = p59 + Vector3.new(0, p60 * -18, 0.17);
    local v62 = WorldSprites.Acquire(u18, v61.Z, 0.8);

    if v62 then
        local v63 = {
            kind = "pulse",
            life = 0.48,
            phase = 0,
            size = 0,
            sprite = v62,
            pos = v61,
            born = os.clock()
        };
        table.insert(u20, v63);
    end;

    for i = 1, 10 do
        local v64 = WorldSprites.Acquire(u18, p59.Z + 0.06, 0.5);

        if not v64 then
            break;
        end;

        local v65 = Random_new_ret:NextNumber(-35, 35) * p60;
        local v66 = (2 + Random_new_ret:NextNumber(-10, 10)) * p60;
        local v67 = p59 + Vector3.new(v65, v66, 0.06);
        local v68 = {
            kind = "feather",
            sprite = v64,
            pos = v67,
            born = os.clock() + 0.1,
            life = Random_new_ret:NextNumber(0.7, 1.1),
            phase = Random_new_ret:NextNumber(0, 6),
            size = Random_new_ret:NextNumber(18, 32)
        };
        table.insert(u20, v68);
        local _ = i;
    end;

    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

local function puff(u69: vector, p70: number) -- Line: 330
    -- upvalues: u20 (copy), WorldSprites (copy), u18 (copy), u7 (copy), Random_new_ret (copy), u22 (ref), RunService (copy), step (copy)
    if #u20 > 120 then
        return;
    end;

    local Z = u69.Z;

    local function add(p71: string, p72, p73: number, p74: number) -- Line: 333
        -- upvalues: WorldSprites (ref), u18 (ref), Z (copy), u20 (ref), u69 (copy), u7 (ref), Random_new_ret (ref)
        local v75 = WorldSprites.Acquire(u18, Z, 0.5);

        if not v75 then
            return;
        end;

        local v76 = {
            sprite = v75,
            kind = p71,
            pos = u69 + Vector3.new(p72.X, p72.Y, 0) * u7,
            born = os.clock(),
            life = p73,
            phase = Random_new_ret:NextNumber(0, 6),
            size = p74
        };
        table.insert(u20, v76);
    end;

    if Random_new_ret:NextNumber() < 0.3 then
        add("heart", Vector2.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(0, 4)), 0.9, 0);
    else
        add("star", Vector2.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(0, 4)), 0.6, Random_new_ret:NextNumber() < 0.5 and 1 or 0);
    end;

    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

local function dropCharge(p77: table) -- Line: 348
    -- upvalues: WorldSprites (copy)
    local arrow = p77.arrow;

    if arrow then
        WorldSprites.Release(arrow);
    end;

    local charge = p77.charge;

    if charge then
        WorldSprites.Release(charge);
    end;

    local seal = p77.seal;

    if seal then
        WorldSprites.Release(seal);
    end;

    p77.arrow = nil;
    p77.charge = nil;
    p77.seal = nil;

    for _, v in ipairs(p77.palms) do
        WorldSprites.Release(v);
    end;

    table.clear(p77.palms);
end;

local function dropStrings(p78: table) -- Line: 355
    -- upvalues: WorldSprites (copy)
    for _, v in ipairs(p78.strings) do
        WorldSprites.Release(v);
    end;

    table.clear(p78.strings);
end;

local function dropMax(p79: table) -- Line: 360
    -- upvalues: WorldSprites (copy)
    local glow = p79.glow;

    if glow then
        WorldSprites.Release(glow);
    end;

    p79.glow = nil;
    local ring = p79.ring;

    if ring then
        WorldSprites.Release(ring);
    end;

    p79.ring = nil;

    for _, v in pairs(p79.hearts) do
        WorldSprites.Release(v);
    end;

    for _, v in pairs(p79.sparks) do
        WorldSprites.Release(v);
    end;

    table.clear(p79.hearts);
    table.clear(p79.heartFront);
    table.clear(p79.sparks);
end;

local function dropBow(p80: table) -- Line: 372
    -- upvalues: WorldSprites (copy), dropMax (copy)
    local bow = p80.bow;

    if bow then
        WorldSprites.Release(bow);
    end;

    p80.bow = nil;

    for _, v in ipairs(p80.strings) do
        WorldSprites.Release(v);
    end;

    table.clear(p80.strings);
    dropMax(p80);
end;

local u81 = setmetatable({}, {
    __mode = "k"
});

function u16.SetAim(p82: userdata?, p83: number?, p84: number?) -- Line: 383
    -- upvalues: u81 (copy)
    if not p82 then
        return;
    end;

    local v85;

    if p83 and p84 then
        v85 = Vector2.new(p83, p84);
    else
        v85 = nil;
    end;

    u81[p82] = v85;
end;

function u16.AimDir(p86: userdata, p87: vector) -- Line: 390
    -- upvalues: u81 (copy), RaymanFist (copy), TileMath (copy)
    local v88 = u81[p86];
    local v89;

    if v88 then
        v89 = v88;
    else
        v89 = p86:GetAttribute(RaymanFist.AIM_ATTRIBUTE);

        if typeof(v89) ~= "Vector2" then
            v89 = v88;
        end;
    end;

    if not v89 then
        return nil;
    end;

    local v90, v91 = TileMath.WorldToGrid(p87);
    local v92 = v89.X - v90;
    local v93 = v89.Y - v91;

    if v92 == 0 and v93 == 0 then
        return nil;
    end;

    local v94 = TileMath.GridToWorld(v90 + (v92 > 0 and 1 or (v92 < 0 and -1 or 0)), v91 + (v93 > 0 and 1 or (v93 < 0 and -1 or 0)), nil, 0);
    local v95 = TileMath.GridToWorld(v90, v91, nil, 0);
    local Vector2_new_ret5 = Vector2.new(v94.X - v95.X, -(v94.Y - v95.Y));

    if Vector2_new_ret5.Magnitude > 0.0001 then
        return Vector2_new_ret5.Unit;
    end;

    return nil;
end;

local function dropRibbon(p96: table) -- Line: 408
    -- upvalues: WorldSprites (copy)
    local ribbon = p96.ribbon;

    if ribbon then
        WorldSprites.Release(ribbon);
    end;

    p96.ribbon = nil;
    p96.ribbonAlpha = 0;
end;

local function dropWings(p97: table) -- Line: 414
    -- upvalues: WorldSprites (copy)
    for _, v in ipairs(p97.wings) do
        WorldSprites.Release(v);
    end;

    for _, v in ipairs(p97.stars) do
        WorldSprites.Release(v);
    end;

    table.clear(p97.wings);
    table.clear(p97.stars);
end;

function u16.Watching(p98: userdata) -- Line: 421
    -- upvalues: u19 (copy)
    return u19[p98] ~= nil;
end;

function u16.Observe(p99: userdata, u100: table) -- Line: 425
    -- upvalues: u19 (copy), dropCharge (copy), dropWings (copy), WorldSprites (copy), dropMax (copy), BowLevels (copy), jumpBits (copy), u17 (copy), Vector2_new_ret3 (copy), u16 (copy), u5 (copy), u4 (copy), RaymanFist (copy), u8 (copy), u1 (copy), Vector2_new_ret4 (copy), u13 (copy), rotateVec (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u6 (copy), u2 (copy), u14 (copy), u15 (copy), u3 (copy), u9 (copy), puff (copy)
    local v101, v102, v103, v104, v105, v106, v107, v108, v109, v110, v111, v112;
    local v113 = 0;

    while true do
        if v113 == 0 then
            v113 = -1;
            v101 = u19[p99];

            if not u100.worn then
                if v101 then
                    dropCharge(v101);
                    dropWings(v101);
                    local bow = v101.bow;

                    if bow then
                        WorldSprites.Release(bow);
                    end;

                    v101.bow = nil;

                    for _, v in ipairs(v101.strings) do
                        WorldSprites.Release(v);
                    end;

                    table.clear(v101.strings);
                    dropMax(v101);
                    local ribbon = v101.ribbon;

                    if ribbon then
                        WorldSprites.Release(ribbon);
                    end;

                    v101.ribbon = nil;
                    v101.ribbonAlpha = 0;
                    u19[p99] = nil;
                end;

                return;
            end;

            local Attribute = p99:GetAttribute("TopianAirJumpAt");

            if not v101 then
                v101 = {
                    arrow = nil,
                    charge = nil,
                    bow = nil,
                    bowInFront = false,
                    heldRot = 0,
                    wasCharging = false,
                    releasedAt = nil,
                    front = 0,
                    frontUntil = 0,
                    glow = nil,
                    ribbonAlpha = 0,
                    wingAt = nil,
                    lastX = nil,
                    walked = 0,
                    palms = {},
                    strings = {},
                    lastAt = os.clock(),
                    wings = {},
                    stars = {},
                    hearts = {},
                    heartFront = {},
                    sparks = {}
                };
                local v114;

                if typeof(Attribute) == "number" then
                    v114 = Attribute;
                else
                    v114 = nil;
                end;

                v101.lastAirJump = v114;
                u19[p99] = v101;
            end;

            v102 = os.clock();
            v112 = u100.scale;
            v108 = u100.center;
            local v115 = BowLevels.LevelOf(p99);
            v110 = math.max(v115, u100.level or 0);
            v104 = BowLevels.FEATURES;

            if typeof(Attribute) == "number" and Attribute ~= v101.lastAirJump then
                if v101.lastAirJump ~= nil and v101.lastAirJump < Attribute then
                    if v104.wings <= v110 then
                        v101.wingAt = v102;
                    end;

                    if u100.visible and v104.jumpBits <= v110 then
                        jumpBits(v108, v112);
                    end;
                end;

                v101.lastAirJump = Attribute;
            end;

            if v101.wasCharging and not u100.charging then
                v101.releasedAt = v102;
            end;

            v101.wasCharging = u100.charging;

            if not u100.visible then
                dropCharge(v101);
                dropWings(v101);
                local bow = v101.bow;

                if bow then
                    WorldSprites.Release(bow);
                end;

                v101.bow = nil;

                for _, v in ipairs(v101.strings) do
                    WorldSprites.Release(v);
                end;

                table.clear(v101.strings);
                dropMax(v101);
                local ribbon = v101.ribbon;

                if ribbon then
                    WorldSprites.Release(ribbon);
                end;

                v101.ribbon = nil;
                v101.ribbonAlpha = 0;
                v101.lastX = nil;

                return;
            end;

            WorldSprites.Fit(u17);
            v111 = math.clamp(v102 - v101.lastAt, 0, 0.1);
            v101.lastAt = v102;

            if u100.charging then
                v101.frontUntil = v102 + 0.35;
            end;

            v101.front = v101.front + math.clamp((v102 < v101.frontUntil and 1 or 0) - v101.front, v111 * -9, v111 * 9);
            v103 = v101.front * v101.front * (3 - v101.front * 2);
            local Vector2_new_ret5 = Vector2.new(Vector2_new_ret3.X * u100.facing, Vector2_new_ret3.Y + math.sin(v102 * 2.2) * 2);
            local v116;

            if u100.charging then
                v116 = u16.AimDir(p99, v108);
            else
                v116 = nil;
            end;

            if v116 then
                v109 = math.abs(v116.X);
                v105 = v116.Y;
            else
                v105 = 0;
                v109 = 1;
            end;

            local math_atan2_ret = math.atan2(v105, v109);
            v106 = math.deg(math_atan2_ret);
            local v117;

            if u100.charging or not v101.heldPx then
                v117 = Vector2.new(u100.hand.X + v109 * 7 * u100.facing, u100.hand.Y + v105 * 7);

                if u100.charging then
                    v101.heldPx = Vector2.new(v117.X * u100.facing, v117.Y);
                    v101.heldRot = v106;
                end;
            else
                local heldPx = v101.heldPx;
                v117 = Vector2.new(heldPx.X * u100.facing, heldPx.Y);
                v106 = v101.heldRot;
                local math_rad_ret = math.rad(v106);
                v109 = math.cos(math_rad_ret);
                v105 = math.sin(math_rad_ret);
            end;

            local v118 = Vector2_new_ret5:Lerp(v117, v103);
            v107 = v108 + Vector3.new(v118.X * v112, -v118.Y * v112, 0);
            local v119 = v103 > 0.5;

            if v101.bow and v101.bowInFront ~= v119 then
                local bow = v101.bow;

                if bow then
                    WorldSprites.Release(bow);
                end;

                v101.bow = nil;

                for _, v in ipairs(v101.strings) do
                    WorldSprites.Release(v);
                end;

                table.clear(v101.strings);
                dropMax(v101);
            end;

            if not v101.bow then
                v101.bow = WorldSprites.Acquire(u17, v108.Z + (v119 and 0.165 or 0.06), 1);
                v101.bowInFront = v119;
            end;

            if v101.bow then
                local v120 = math.floor(v102 * 10) % 8;
                local v121 = u100.facing < 0;
                local v122 = v120 % 4 * 72;
                local v123 = v120 // 4 * 172;

                if v110 < v104.aurora then
                    v123 = 0;
                    v122 = 0;
                end;

                local v124;

                if v110 < v104.aurora then
                    v124 = u5;
                else
                    v124 = u4;
                end;

                WorldSprites.Look(v101.bow, v124, Vector2.new(v122 + (v121 and 72 or 0), v123), Vector2.new(v121 and -72 or 72, 172));
                WorldSprites.Place(v101.bow, v107.X, v107.Y, v112 * 36, v112 * 86);
                WorldSprites.Style(v101.bow, math.sin(v102 * 1.3) * 4 * (1 - v103) + v106 * u100.facing * v103, 0);
            end;

            local v125 = RaymanFist.Resonant(p99);
            local v126 = v104.maxAura <= v110;

            if not (v101.bow and (v126 or v125)) then
                if #v101.hearts > 0 or (#v101.sparks > 0 or v101.glow) then
                    dropMax(v101);
                end;

                v113 = 1;
                continue;
            end;

            local v127 = u100.facing < 0;
            local v128 = math.sin(v102 * 1.3) * 4 * (1 - v103) + v106 * u100.facing * v103;
            local v129 = math.floor(v102 * 10) % 8;
            local v130 = v129 % 4 * 72;
            local v131 = v129 // 4 * 172;

            if v126 then
                if not v101.glow then
                    v101.glow = WorldSprites.Acquire(u17, v108.Z + (v101.bowInFront and 0.166 or 0.061), 0.8);
                end;

                if v101.glow then
                    local v132 = math.sin(v102 * 3) * 0.45 + 0.55;
                    WorldSprites.Look(v101.glow, u4, Vector2.new(v130 + (v127 and 72 or 0), v131), Vector2.new(v127 and -72 or 72, 172));
                    WorldSprites.Place(v101.glow, v107.X, v107.Y, v112 * 36, v112 * 86);
                    WorldSprites.Style(v101.glow, v128, 1 - v132 * 0.85);
                end;
            elseif v101.glow then
                local glow = v101.glow;

                if glow then
                    WorldSprites.Release(glow);
                end;

                v101.glow = nil;
            end;

            if v125 then
                if not v101.ring then
                    v101.ring = WorldSprites.Acquire(u17, v108.Z + (v101.bowInFront and 0.167 or 0.062), 0.8);
                end;

                if v101.ring then
                    local v133 = math.floor(v102 * 16) % 22;
                    WorldSprites.Look(v101.ring, u8, Vector2.new(v133 % 11 * 72 + (v127 and 72 or 0), v133 // 11 * 172), Vector2.new(v127 and -72 or 72, 172));
                    WorldSprites.Place(v101.ring, v107.X, v107.Y, v112 * 36, v112 * 86);
                    WorldSprites.Style(v101.ring, v128, 0);
                end;
            elseif v101.ring then
                local ring = v101.ring;

                if ring then
                    WorldSprites.Release(ring);
                end;

                v101.ring = nil;
            end;

            for i = 1, v126 and 3 or 0 do
                local v134, v135;
                local v136 = 0;

                while true do
                    if v136 == 0 then
                        v136 = -1;
                        v134 = v102 * 3.141592653589793 + (i - 1) * 2.0943951023931953;
                        local v137 = math.sin(v134) > 0;

                        if v101.hearts[i] and v101.heartFront[i] ~= v137 then
                            WorldSprites.Release(v101.hearts[i]);
                            v101.hearts[i] = nil;
                        end;

                        if v101.hearts[i] then
                            v136 = 1;
                            continue;
                        end;

                        local v138;

                        if v137 then
                            v138 = v108.Z + 0.17 + 0.004;
                        else
                            v138 = v108.Z + (v101.bowInFront and 0.162 or 0.055999999999999994);
                        end;

                        local v139 = WorldSprites.Acquire(u17, v138, 0.6);

                        if v139 then
                            v101.hearts[i] = v139;
                            v101.heartFront[i] = v137;
                            v136 = 1;
                            continue;
                        end;

                        v135 = i;
                        v136 = 2;
                        continue;
                    elseif v136 == 1 then
                        v136 = -1;
                        local v140 = v101.hearts[i];
                        WorldSprites.Look(v140, u1, Vector2.new(((i == 2 and 4 or 3) + 0) * 64, 128), Vector2.new(64, 64));
                        local v141 = math.cos(v134) * Vector2_new_ret4.X;
                        local v142 = math.sin(v134) * Vector2_new_ret4.Y - 3;
                        WorldSprites.Place(v140, v107.X + v141 * v112, v107.Y - v142 * v112, v112 * 64, v112 * 64);
                        WorldSprites.Style(v140, 0, 0);
                        v135 = i;
                        v136 = 2;
                        continue;
                    elseif v136 == 2 then
                        v136 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;

            local _ = #v101.sparks == 0;

            for i, v in ipairs(v101.sparks) do
                local v143 = i * 0.618 % 1;
                local v144 = (v102 * 0.5 + v143) % 1;
                local v145 = i * 37 % 25 - 12 + math.sin(v144 * 6 + v143 * 6) * 1;
                local v146 = math.floor(v102 * 8 + v143 * 8) % 2 == 0 and 1 or 0;
                WorldSprites.Look(v, u1, Vector2.new((v146 + 0) * 64, 128), Vector2.new(64, 64));
                WorldSprites.Place(v, v107.X + v145 * v112, v107.Y - (32 - v144 * 64) * v112, v112 * 64, v112 * 64);
                WorldSprites.Style(v, 0, 1 - math.sin(v144 * 3.141592653589793));
            end;

            v113 = 1;
            continue;
        elseif v113 == 1 then
            v113 = -1;

            if v101.bow and v110 < v104.string then
                for _, v in ipairs(v101.strings) do
                    WorldSprites.Release(v);
                end;

                table.clear(v101.strings);
            elseif v101.bow then
                local u147 = math.sin(v102 * 1.3) * 4 * (1 - v103) + v106 * u100.facing * v103;
                local v148 = -9;

                if u100.charging then
                    v148 = -u13[math.clamp(u100.stage, 0, 3) + 1];
                elseif v101.releasedAt and v102 - v101.releasedAt < 0.5 then
                    local v149 = v102 - v101.releasedAt;
                    v148 = math.exp(-v149 * 10) * 3.5 * math.cos(v149 * 60) + -9;
                end;

                local function at(p150) -- Line: 616
                    -- upvalues: rotateVec (ref), u100 (copy), u147 (copy)
                    return rotateVec(p150.X * u100.facing * 0.5, p150.Y * 0.5, u147);
                end;

                if #v101.strings == 0 then
                    for i = 1, 2 do
                        local v151 = WorldSprites.Acquire(u17, v108.Z + (v101.bowInFront and 0.168 or 0.063), 1);
                        local v152;

                        if v151 then
                            table.insert(v101.strings, v151);
                            v152 = i;
                        else
                            v152 = i;
                        end;
                    end;
                end;

                local Vector2_new_ret5 = Vector2.new(v148, 0);
                local v153 = Vector2_new_ret5.X * u100.facing * 0.5;
                local v154 = Vector2_new_ret5.Y * 0.5;
                local math_rad_ret = math.rad(u147);
                local math_cos_ret = math.cos(math_rad_ret);
                local math_sin_ret = math.sin(math_rad_ret);
                local v155 = v153 * math_cos_ret - v154 * math_sin_ret;
                local v156 = v153 * math_sin_ret + v154 * math_cos_ret;

                for i, v in ipairs(v101.strings) do
                    local v157;

                    if i == 1 then
                        v157 = Vector2_new_ret;
                    else
                        v157 = Vector2_new_ret2;
                    end;

                    local v158 = v157.X * u100.facing * 0.5;
                    local v159 = v157.Y * 0.5;
                    local math_rad_ret2 = math.rad(u147);
                    local math_cos_ret2 = math.cos(math_rad_ret2);
                    local math_sin_ret2 = math.sin(math_rad_ret2);
                    local v160 = v158 * math_cos_ret2 - v159 * math_sin_ret2;
                    local v161 = v158 * math_sin_ret2 + v159 * math_cos_ret2;
                    local v162 = v155 - v160;
                    local v163 = v156 - v161;
                    local math_sqrt_ret = math.sqrt(v162 * v162 + v163 * v163);
                    WorldSprites.Look(v, u6, Vector2.zero, Vector2.new(64, 3));
                    WorldSprites.Place(v, v107.X + (v160 + v162 / 2) * v112, v107.Y - (v161 + v163 / 2) * v112, math_sqrt_ret * v112, v112 * 1.5);
                    local Style = WorldSprites.Style;
                    local math_atan2_ret = math.atan2(v163, v162);
                    Style(v, math.deg(math_atan2_ret), 0);
                end;
            end;

            if u100.charging then
                local math_clamp_ret = math.clamp(u100.stage, 0, 3);
                local v164 = u100.facing < 0;
                local v165 = v106 * u100.facing;
                local v166 = #v101.palms == 0 and WorldSprites.Acquire(u17, v108.Z + 0.17 + 0.02, 0.8);

                if v166 then
                    table.insert(v101.palms, v166);
                end;

                for i, v in ipairs(v101.palms) do
                    local v167;

                    if i == 1 then
                        v167 = u100.hand;
                    else
                        v167 = u100.backHand or u100.hand;
                    end;

                    local v168 = v108 + Vector3.new(v167.X * v112, -v167.Y * v112, 0);
                    local v169 = (math.floor(u100.age * 12) + i * 3) % 8;
                    WorldSprites.Look(v, u1, Vector2.new((v169 + (v164 and 1 or 0)) * 64, 192), Vector2.new(v164 and -64 or 64, 64));
                    local v170 = v112 * 22.4 * (math.sin(v102 * 16 + i) * 0.12 + 1);
                    WorldSprites.Place(v, v168.X, v168.Y, v170, v170);
                    WorldSprites.Style(v, 0, 0.15);
                end;

                if not v101.arrow then
                    v101.arrow = WorldSprites.Acquire(u17, v108.Z + 0.17, 1);
                end;

                if not v101.charge then
                    v101.charge = WorldSprites.Acquire(u17, v108.Z + 0.17 + 0.01, 1);
                end;

                local arrow = v101.arrow;
                local charge = v101.charge;

                if arrow then
                    local v171 = (29 - u13[math_clamp_ret + 1]) * 0.5;
                    local v172 = v109 * u100.facing * v171;
                    local v173 = math.floor(u100.age * 10) % 8;
                    WorldSprites.Look(arrow, u2, Vector2.new((v173 + (v164 and 1 or 0)) * 96, 0), Vector2.new(v164 and -96 or 96, 24));
                    WorldSprites.Place(arrow, v107.X + v172 * v112, v107.Y - v105 * v171 * v112, v112 * 48, v112 * 12);
                    WorldSprites.Style(arrow, v165 + (math_clamp_ret < 3 and 0 or math.sin(v102 * 55) * 2), 0);
                end;

                if charge then
                    local v174 = math.floor(u100.age * 12) % 8;
                    WorldSprites.Look(charge, u1, Vector2.new((v174 + (v164 and 1 or 0)) * 64, 192), Vector2.new(v164 and -64 or 64, 64));
                    local v175 = v112 * 32 * u14[math_clamp_ret + 1] * (math.sin(v102 * 14) * 0.06 + 1);
                    WorldSprites.Place(charge, v107.X, v107.Y, v175, v175);
                    WorldSprites.Style(charge, 0, 0);
                end;

                if v101.seal then
                    local seal = v101.seal;

                    if seal then
                        WorldSprites.Release(seal);
                    end;

                    v101.seal = nil;
                end;
            else
                dropCharge(v101);
            end;

            local v176 = not v101.wingAt and (1 / 0) or v102 - v101.wingAt;

            if v176 < 0.75 then
                if #v101.wings == 0 then
                    local v177 = WorldSprites.Acquire(u17, v108.Z + 0.06, 1);

                    if v177 then
                        table.insert(v101.wings, v177);
                    end;

                    local v178 = WorldSprites.Acquire(u17, v108.Z + 0.06, 1);

                    if v178 then
                        table.insert(v101.wings, v178);
                    end;

                    for i = 1, 5 do
                        local v179 = WorldSprites.Acquire(u17, v108.Z + 0.17, 0.6);
                        local v180;

                        if v179 then
                            table.insert(v101.stars, v179);
                            v180 = i;
                        else
                            v180 = i;
                        end;
                    end;
                end;

                local v181 = math.floor(v176 / 0.4 * #u15) + 1;
                local v182 = u15[math.min(#u15, v181)];
                local v183;

                if v176 < 0.05 then
                    v183 = 1 - v176 / 0.05;
                else
                    v183 = v176 <= 0.5 and 0 or (v176 - 0.5) / 0.25;
                end;

                local v184 = v182 % 2 * 64;
                local v185 = v182 // 2 * 64;

                for i, v in ipairs(v101.wings) do
                    local v186 = i == 2;
                    WorldSprites.Look(v, u3, Vector2.new(v184 + (v186 and 64 or 0), v185), Vector2.new(v186 and -64 or 64, 64));
                    WorldSprites.Place(v, v108.X + (v186 and 26 or -26) * v112, v108.Y + v112 * 6, v112 * 64, v112 * 64);
                    WorldSprites.Style(v, 0, (math.clamp(v183, 0, 1)));
                end;

                for i, v in ipairs(v101.stars) do
                    if v176 < 0.45 then
                        local v187 = i * 1.3 + v176 * 3;
                        local v188 = i * 6 + 30;
                        local v189 = ({ 2, 1, 0, 1, 0 })[(math.floor(v176 * 20) + i) % 5 + 1];
                        WorldSprites.Look(v, u1, Vector2.new((v189 + 0) * 64, 128), Vector2.new(64, 64));
                        WorldSprites.Place(v, v108.X + math.cos(v187) * v188 * v112, v108.Y - (math.sin(v187) * v188 * 0.5 + -4) * v112, v112 * 64, v112 * 64);
                        WorldSprites.Style(v, 0, 0);
                    else
                        WorldSprites.Style(v, 0, 1);
                    end;
                end;
            elseif #v101.wings > 0 then
                dropWings(v101);
                v101.wingAt = nil;
            end;

            local v190;

            if u100.state == "Walk" then
                v190 = not u100.charging and v104.walkTrail <= v110;
            else
                v190 = false;
            end;

            v101.ribbonAlpha = v101.ribbonAlpha + math.clamp((v190 and 1 or 0) - v101.ribbonAlpha, -v111 * 5, v111 * 5);

            if v101.ribbonAlpha > 0.01 then
                if not v101.ribbon then
                    v101.ribbon = WorldSprites.Acquire(u17, v108.Z + 0.06 - 0.003, 0.7);
                end;

                if v101.ribbon then
                    local v191 = u100.facing < 0;
                    local v192 = math.floor(v102 * 12) % 8;
                    WorldSprites.Look(v101.ribbon, u9, Vector2.new((v192 + (v191 and 1 or 0)) * 64, 64), Vector2.new(v191 and -64 or 64, 64));
                    local v193 = v112 * 51.2;
                    WorldSprites.Place(v101.ribbon, v108.X - u100.facing * 18 * v112, v108.Y - v112 * 10, v193, v193);
                    WorldSprites.Style(v101.ribbon, 0, 1 - v101.ribbonAlpha);
                end;
            elseif v101.ribbon then
                local ribbon = v101.ribbon;

                if ribbon then
                    WorldSprites.Release(ribbon);
                end;

                v101.ribbon = nil;
                v101.ribbonAlpha = 0;
            end;

            if u100.state == "Walk" and (not u100.charging and v104.walkTrail <= v110) then
                if v101.lastX then
                    v101.walked = v101.walked + math.abs(v108.X - v101.lastX) / v112;

                    while v101.walked >= 9 do
                        v101.walked = v101.walked - 9;
                        puff(Vector3.new(v108.X - u100.facing * 8 * v112, v108.Y - v112 * 14, v108.Z + 0.06), u100.facing);
                    end;
                end;

                v101.lastX = v108.X;

                return;
            end;

            v101.lastX = nil;
            v101.walked = 0;
            break;
        else
            break;
        end;
    end;
end;

function u16.Shoot(p194: vector, p195: vector, p196: number, p197: number, p198: boolean, p199: userdata?) -- Line: 770
    -- upvalues: BowLevels (copy), TileMath (copy), FarPunch (copy), u7 (copy), u21 (copy), WorldSprites (copy), u18 (copy), RaymanFist (copy), u22 (ref), RunService (copy), step (copy)
    local v200 = BowLevels.LevelOf(p199);
    local FEATURES = BowLevels.FEATURES;

    if p198 then
        p198 = FEATURES.fullShot <= v200;
    end;

    local v201 = p194.Z + 0.3;
    local v202, v203 = TileMath.WorldToGrid(p195);
    local v204 = FarPunch.Extra(p194, v202, v203, not p199 and 3 or FarPunch.Range(p199), p197);
    local v205 = v204[#v204];
    local v206;

    if v205 then
        v206 = TileMath.GridToWorld(v205.X, v205.Y, nil, v201);
    else
        v206 = Vector3.new(p195.X, p195.Y, v201);
    end;

    local Vector3_new_ret = Vector3.new(v206.X - p194.X, v206.Y - p194.Y, 0);
    local v207;

    if Vector3_new_ret.Magnitude > 0.001 then
        v207 = Vector3_new_ret.Unit;
    else
        v207 = Vector3.new(p197, 0, 0);
    end;

    local v208 = Vector3.new(p194.X, p194.Y, v201) + v207 * 16 * u7;
    local Vector3_new_ret2 = Vector3.new(v206.X - v208.X, v206.Y - v208.Y, 0);
    local v209;

    if Vector3_new_ret2.Magnitude > 0.001 then
        v209 = Vector3_new_ret2.Unit;
    else
        v209 = Vector3.new(p197, 0, 0);
    end;

    local math_atan2_ret = math.atan2(-v209.Y, v209.X);
    local math_deg_ret = math.deg(math_atan2_ret);
    local v210;

    if v209.X < -0.001 then
        v210 = true;
    elseif math.abs(v209.X) <= 0.001 then
        v210 = p197 < 0;
    else
        v210 = false;
    end;

    local v211 = {
        arrow = WorldSprites.Acquire(u18, v201 + 0.01, 1.2)
    };
    local v212;

    if FEATURES.arrowTrail <= v200 then
        v212 = WorldSprites.Acquire(u18, v201, 1);
    else
        v212 = nil;
    end;

    v211.trail = v212;
    v211.flare = WorldSprites.Acquire(u18, v201 + 0.02, 1);
    local v213;

    if FEATURES.impact <= v200 then
        v213 = WorldSprites.Acquire(u18, v201 + 0.02, 1.2);
    else
        v213 = nil;
    end;

    v211.impact = v213;
    local v214;

    if p199 and RaymanFist.Resonant(p199) then
        v214 = WorldSprites.Acquire(u18, v201 + 0.03, 1.2);
    else
        v214 = nil;
    end;

    v211.crit = v214;
    v211.origin = v208;
    v211.target = v206;
    v211.dir = v209;
    v211.born = p196;
    v211.full = p198;

    if v210 then
        math_deg_ret = math_deg_ret - 180;
    end;

    v211.rotation = math_deg_ret;
    v211.flip = v210;
    table.insert(u21, v211);

    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

local function hideSprite(p215) -- Line: 801
    -- upvalues: WorldSprites (copy)
    if p215 then
        WorldSprites.Style(p215, 0, 1);
    end;
end;

function u16.DungeonArrow(p216: vector, p217: vector, p218: boolean, p219: boolean, p220: number?, p221: number?) -- Line: 807
    -- upvalues: u21 (copy), WorldSprites (copy), u18 (copy), u22 (ref), RunService (copy), step (copy)
    if #u21 > 64 then
        return;
    end;

    local Z = p216.Z;
    local Vector3_new_ret = Vector3.new(p217.X - p216.X, p217.Y - p216.Y, 0);
    local v222 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
    local math_atan2_ret = math.atan2(-v222.Y, v222.X);
    local math_deg_ret = math.deg(math_atan2_ret);
    local v223 = v222.X < -0.001;
    local v224 = p220 or 0;
    local v225 = WorldSprites.Acquire(u18, Z + 0.01, 1.2);
    local v226 = WorldSprites.Acquire(u18, Z, 1);
    local v227 = WorldSprites.Acquire(u18, Z + 0.02, 1);
    local v228 = WorldSprites.Acquire(u18, Z + 0.02, 1.2);
    local v229;

    if p219 or (p221 or 5) >= 4 then
        v229 = WorldSprites.Acquire(u18, Z + 0.03, 1.2);
    else
        v229 = nil;
    end;

    if v228 then
        WorldSprites.Style(v228, 0, 1);
    end;

    if v229 then
        WorldSprites.Style(v229, 0, 1);
    end;

    if v224 > 0 then
        if v225 then
            WorldSprites.Style(v225, 0, 1);
        end;

        if v226 then
            WorldSprites.Style(v226, 0, 1);
        end;

        if v227 then
            WorldSprites.Style(v227, 0, 1);
        end;
    end;

    local v230 = {
        arrow = v225,
        trail = v226,
        flare = v227,
        impact = v228,
        crit = v229,
        origin = p216,
        target = Vector3.new(p217.X, p217.Y, Z),
        dir = v222,
        born = os.clock() + v224,
        full = p218
    };

    if v223 then
        math_deg_ret = math_deg_ret - 180;
    end;

    v230.rotation = math_deg_ret;
    v230.flip = v223;
    table.insert(u21, v230);

    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

function u16.DungeonStarfall(p231: vector, p232: table, p233: number?) -- Line: 848
    -- upvalues: u7 (copy), jumpBits (copy), TileConfig (copy), Random_new_ret (copy), u16 (copy), u22 (ref), RunService (copy), step (copy)
    jumpBits(p231, u7);
    local v234 = 7.5 * TileConfig.TILE_SIZE_Y;

    for i, v in ipairs(p232) do
        local v235 = (i % 3 - 1) * 1.15 * TileConfig.TILE_SIZE_X + Random_new_ret:NextNumber(-0.45, 0.45) * TileConfig.TILE_SIZE_X;
        local Vector3_new_ret = Vector3.new(v.X + v235, v.Y + v234, p231.Z);
        u16.DungeonArrow(Vector3_new_ret, v, true, true, (i - 1) * 0.055, p233 or 5);
    end;

    if not u22 and RunService:IsClient() then
        u22 = RunService.RenderStepped:Connect(step);
    end;
end;

function u16.Clear() -- Line: 861
    -- upvalues: u19 (copy), dropCharge (copy), dropWings (copy), WorldSprites (copy), dropMax (copy), u20 (copy), u21 (copy), u17 (copy), u18 (copy)
    for _, v in pairs(u19) do
        dropCharge(v);
        dropWings(v);
        local bow = v.bow;

        if bow then
            WorldSprites.Release(bow);
        end;

        v.bow = nil;
        local v236 = v;

        for _, v2 in ipairs(v.strings) do
            WorldSprites.Release(v2);
        end;

        table.clear(v236.strings);
        dropMax(v236);
        local ribbon = v236.ribbon;

        if ribbon then
            WorldSprites.Release(ribbon);
        end;

        v236.ribbon = nil;
        v236.ribbonAlpha = 0;
    end;

    table.clear(u19);

    for _, v in ipairs(u20) do
        WorldSprites.Release(v.sprite);
    end;

    for _, v in ipairs(u21) do
        local arrow = v.arrow;

        if arrow then
            WorldSprites.Release(arrow);
        end;

        local trail = v.trail;

        if trail then
            WorldSprites.Release(trail);
        end;

        local flare = v.flare;

        if flare then
            WorldSprites.Release(flare);
        end;

        local impact = v.impact;

        if impact then
            WorldSprites.Release(impact);
        end;

        local crit = v.crit;

        if crit then
            WorldSprites.Release(crit);
        end;
    end;

    table.clear(u20);
    table.clear(u21);
    WorldSprites.Clear(u17);
    WorldSprites.Clear(u18);
end;

return u16;