-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local CosmicFist = require(Shared.CosmicFist);
local FarPunch = require(Shared.FarPunch);
local GameAudio = require(Shared.GameAudio);
local TileConfig = require(Shared.TileConfig);
local TileMath = require(Shared.TileMath);
local WorldSprites = require(Shared.WorldSprites);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local FRAMES = CosmicFist.FRAMES;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(196, 242, 255);
local v2 = {};
local u3 = WorldSprites.Layer("CosmicFist");
local u4 = WorldSprites.Layer("CosmicFistBig");
local u5 = WorldSprites.Layer("CosmicFistHalo");
local u6 = nil;

local function image() -- Line: 46
    -- upvalues: u6 (ref), AssetImages (copy), CosmicFist (copy)
    if u6 == nil then
        local v7 = AssetImages.Get(CosmicFist.SHEET);
        u6 = string.sub(v7, 1, 13) ~= "rbxassetid://" and "" or v7;
    end;

    if u6 == "" then
        return nil;
    end;

    return u6;
end;

local u8 = AssetImages.Get(CosmicFist.FIST_SHEET);
local u9 = {};

local function add(p10: any, p11: number, p12: number, p13: number, p14: number, p15: number, p16: number?, p17: string?) -- Line: 75
    -- upvalues: u6 (ref), AssetImages (copy), CosmicFist (copy), u9 (copy), WorldSprites (copy), u4 (copy), u3 (copy), Color3_new_ret (copy), u1 (copy)
    if u6 == nil then
        local v18 = AssetImages.Get(CosmicFist.SHEET);
        u6 = string.sub(v18, 1, 13) ~= "rbxassetid://" and "" or v18;
    end;

    local v19;

    if u6 == "" then
        v19 = nil;
    else
        v19 = u6;
    end;

    local v20 = p17 or v19;

    if not (v19 and (v20 and #u9 < 220)) then
        return nil;
    end;

    local v21;

    if p10.w > 24 or p10.h > 24 then
        v21 = u4;
    else
        v21 = u3;
    end;

    local v22 = WorldSprites.Acquire(v21, p13, 0.8);

    if not v22 then
        return nil;
    end;

    WorldSprites.Look(v22, v20, Vector2.new(p10.x, p10.y), Vector2.new(p10.w, p10.h));
    WorldSprites.Tint(v22, Color3_new_ret);
    local v23 = {
        frame = nil,
        vx = 0,
        vy = 0,
        gravity = 0,
        rotation = 0,
        spin = 0,
        fadeFrom = 0.6,
        alpha = 1,
        toward = nil,
        path = nil,
        arrive = nil,
        stretch = nil,
        sprite = v22,
        url = v20,
        run = p10,
        born = p14,
        life = p15,
        x = p11,
        y = p12,
        size = (p16 or 1) * u1
    };
    table.insert(u9, v23);

    return v23;
end;

local u24 = setmetatable({}, {
    __mode = "k"
});
local Random_new_ret = Random.new();

local function dropHalo(p25: table) -- Line: 119
    -- upvalues: WorldSprites (copy)
    if p25.halo then
        WorldSprites.Release(p25.halo);
        p25.halo = nil;
    end;
end;

function v2.Watching(p26: userdata) -- Line: 127
    -- upvalues: u24 (copy)
    return u24[p26] ~= nil;
end;

function v2.Observe(p27: userdata, p28: table) -- Line: 132
    -- upvalues: u24 (copy), WorldSprites (copy), Random_new_ret (copy), u6 (ref), AssetImages (copy), CosmicFist (copy), u1 (copy), u5 (copy), FRAMES (copy), add (copy), Players (copy), GameAudio (copy)
    local v29 = u24[p27];

    if not p28.worn then
        if v29 then
            if v29.halo then
                WorldSprites.Release(v29.halo);
                v29.halo = nil;
            end;

            u24[p27] = nil;
        end;

        return;
    end;

    if not v29 then
        v29 = {
            full = false,
            halo = nil,
            nextMote = 0,
            nextTrail = 0,
            side = 1,
            nextTwinkle = os.clock() + Random_new_ret:NextNumber(0.3, 1.2)
        };
        u24[p27] = v29;
    end;

    if u6 == nil then
        local v30 = AssetImages.Get(CosmicFist.SHEET);
        u6 = string.sub(v30, 1, 13) ~= "rbxassetid://" and "" or v30;
    end;

    local v31;

    if u6 == "" then
        v31 = nil;
    else
        v31 = u6;
    end;

    if not (p28.visible and v31) then
        if v29.halo then
            WorldSprites.Release(v29.halo);
            v29.halo = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    local charge = p28.charge;
    local pivot = p28.pivot;
    local v32 = p28.center + Vector3.new(pivot.X * p28.scale, -pivot.Y * p28.scale, 0);
    local v33 = p28.scale / u1;

    if charge > 0 then
        if not v29.halo then
            v29.halo = WorldSprites.Acquire(u5, v32.Z + 0.05, 0.8);
        end;

        local halo = v29.halo;

        if halo then
            local halo2 = FRAMES.halo;
            WorldSprites.Fit(u5);
            local v34 = math.floor(os_clock_ret * (charge * 20 + 12)) % halo2.count;

            if p28.facing > 0 then
                v34 = halo2.count - 1 - v34;
            end;

            WorldSprites.Look(halo, v31, Vector2.new(halo2.x + v34 * halo2.step, halo2.y), Vector2.new(halo2.w, halo2.h));
            local v35 = charge < 1 and 1 or math.sin(os_clock_ret * 18) * 0.06 + 1;
            local v36 = halo2.w * u1 * v33 * 1.744186046511628 * (charge * 0.2 + 0.8) * v35;
            WorldSprites.Place(halo, v32.X, v32.Y, v36, v36);
            WorldSprites.Style(halo, 0, 1 - (charge * 0.6 + 0.4));
        end;

        if v29.nextMote <= os_clock_ret then
            v29.nextMote = os_clock_ret + 1 / (charge * 30 + 8);
            local v37 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v38 = Random_new_ret:NextNumber(26, 34) * u1 * v33;
            local v39 = Random_new_ret:NextNumber() < 0.65;
            local v40;

            if v39 then
                v40 = FRAMES.moteGold;
            else
                v40 = FRAMES.moteCyan;
            end;

            local v41 = add(v40, v32.X + math.cos(v37) * v38, v32.Y + math.sin(v37) * v38, v32.Z + 0.16, os_clock_ret, 0.32, v33);

            if v41 then
                v41.toward = Vector3.new(v32.X, v32.Y, v32.Z + 0.16);
                v41.frame = not v39 and 0 or Random_new_ret:NextInteger(0, 2);
                v41.fadeFrom = 0.85;
            end;
        end;

        if v29.nextTrail <= os_clock_ret then
            v29.nextTrail = os_clock_ret + 1 / (charge * 30 + 20);
            local v42 = p28.center.X + p28.hand.X * p28.scale;
            local v43 = p28.center.Y - p28.hand.Y * p28.scale;
            local v44 = Random_new_ret:NextNumber() < 0.6;
            local v45;

            if v44 then
                v45 = FRAMES.moteGold;
            else
                v45 = FRAMES.moteCyan;
            end;

            local v46 = add(v45, v42, v43, p28.center.Z + 0.16, os_clock_ret, charge * 0.12 + 0.18, v33);

            if v46 then
                v46.frame = not v44 and 0 or Random_new_ret:NextInteger(0, 1);
                v46.fadeFrom = 0.3;
            end;
        end;
    elseif v29.halo then
        WorldSprites.Release(v29.halo);
        v29.halo = nil;
    end;

    if charge >= 1 and not v29.full then
        v29.full = true;
        add(FRAMES.pop, v32.X, v32.Y, v32.Z + 0.16, os_clock_ret, 0.24, 1.8 * v33);

        if Players.LocalPlayer and Players.LocalPlayer.Character == p27 then
            GameAudio.Play("Spell1");
        end;
    elseif charge < 1 then
        v29.full = false;
    end;

    if charge == 0 and v29.nextTwinkle <= os_clock_ret then
        v29.nextTwinkle = os_clock_ret + Random_new_ret:NextNumber(0.9, 1.6);
        v29.side = -v29.side;
        local v47;

        if v29.side > 0 then
            v47 = p28.hand;
        else
            v47 = p28.backHand;
        end;

        local v48 = p28.center.X + (v47.X + Random_new_ret:NextNumber(-3, 3)) * p28.scale;
        local v49 = p28.center.Y - (v47.Y + Random_new_ret:NextNumber(-3, 3)) * p28.scale;
        local v50 = add(FRAMES.moteGold, v48, v49, p28.center.Z + 0.16, os_clock_ret, 0.36, v33);

        if v50 then
            v50.fadeFrom = 0.7;
        end;
    end;
end;

local function cells(p51: vector, p52: vector, p53: number) -- Line: 235
    -- upvalues: TileMath (copy), FarPunch (copy), CosmicFist (copy)
    local v54, v55 = TileMath.WorldToGrid(p52);
    local v56 = { p52 };

    for _, v in ipairs(FarPunch.Extra(p51, v54, v55, FarPunch.ITEMS[CosmicFist.ITEM] or 1, p53)) do
        local v57 = TileMath.GridToWorld(v.X, v.Y);
        local Vector3_new_ret = Vector3.new(v57.X, v57.Y, p52.Z);
        table.insert(v56, Vector3_new_ret);
    end;

    return v56;
end;

local function sparks(p58: vector, p59: number, p60: number, p61: number, p62: any, p63: number) -- Line: 245
    -- upvalues: Random_new_ret (copy), add (copy), u1 (copy)
    for i = 1, p60 do
        local v64 = Random_new_ret:NextNumber(-2.9845130209103035, -0.15707963267948966);
        local v65 = add(p62, p58.X, p58.Y, p58.Z, p59 + Random_new_ret:NextNumber(0, 0.03), Random_new_ret:NextNumber(0.42, 0.62));
        local v66;

        if v65 then
            local v67 = Random_new_ret:NextNumber(0.55, 1) * p61 * u1;
            local v68 = math.cos(v64) * v67;
            local v69 = -math.sin(v64) * v67;
            v65.vx = v68;
            v65.vy = v69;
            v65.gravity = -320 * u1;
            v65.frame = Random_new_ret:NextInteger(0, p63 - 1);
            v65.spin = Random_new_ret:NextNumber(-540, 540);
            v65.fadeFrom = 0.55;
            v66 = i;
        else
            v66 = i;
        end;
    end;
end;

local table_freeze_ret = table.freeze({
    count = 3,
    x = FRAMES.nova.x,
    y = FRAMES.nova.y,
    w = FRAMES.nova.w,
    h = FRAMES.nova.h,
    step = FRAMES.nova.step
});

local function phantom(p70: vector, p71: vector, p72: number, p73: number, p74: number, p75: number, p76: number, p77: number) -- Line: 266
    -- upvalues: add (copy), CosmicFist (copy), u8 (copy), WorldSprites (copy), Color3_fromRGB_ret (copy)
    local v78 = add(CosmicFist.FIST, p70.X, p70.Y, p72, p73, p74 + p75, p76, u8);

    if v78 then
        v78.path = p71;
        v78.arrive = p74;
        v78.frame = 0;
        v78.fadeFrom = p74 / (p74 + p75);
        v78.alpha = p77;
    end;

    for i, v in ipairs({ 0.5, 0.3, 0.15 }) do
        local v79 = add(CosmicFist.FIST, p70.X, p70.Y, p72, p73 + i * 0.016, p74, p76, u8);

        if v79 then
            v79.path = p71;
            v79.frame = 0;
            v79.fadeFrom = 1;
            v79.alpha = v * p77;
            WorldSprites.Tint(v79.sprite, Color3_fromRGB_ret);
        end;
    end;
end;

local function release(p80: vector, p81: number, p82: number, p83: number) -- Line: 290
    -- upvalues: u1 (copy)
    return p80 + Vector3.new(p82 * p81 * u1, p83 * u1, 0);
end;

local function streak(p84: vector, p85: vector, p86: number, p87: number, p88: number, p89: number) -- Line: 295
    -- upvalues: add (copy), FRAMES (copy)
    local v90 = add(FRAMES.comet, p84.X, p84.Y, p86, p87, p88, p89);

    if v90 then
        v90.stretch = Vector2.new(p85.X, p85.Y);
        v90.fadeFrom = 0.4;
        v90.alpha = 0.9;
    end;
end;

function v2.Punch(p91: vector, p92: vector, p93: number, p94: number) -- Line: 306
    -- upvalues: u6 (ref), AssetImages (copy), CosmicFist (copy), u1 (copy), add (copy), FRAMES (copy), table_freeze_ret (copy), sparks (copy), cells (copy)
    if u6 == nil then
        local v95 = AssetImages.Get(CosmicFist.SHEET);
        u6 = string.sub(v95, 1, 13) ~= "rbxassetid://" and "" or v95;
    end;

    local v96;

    if u6 == "" then
        v96 = nil;
    else
        v96 = u6;
    end;

    if not v96 then
        return;
    end;

    local v97 = p91.Z + 0.3;
    local v98 = p91 + Vector3.new(p94 * 25 * u1, -4 * u1, 0);
    local v99 = p91 + Vector3.new(p94 * 6 * u1, -4 * u1, 0);
    add(FRAMES.pop, v98.X, v98.Y, v97, p93 + 0.02, 0.12, 0.8);
    local v100 = add(FRAMES.comet, v99.X, v99.Y, v97, p93 + 0.02, 0.16, 1.3);

    if v100 then
        v100.stretch = Vector2.new(p92.X - v99.X, p92.Y - v99.Y);
        v100.fadeFrom = 0.35;
        v100.alpha = 0.95;
    end;

    local v101 = p93 + 0.06;
    add(table_freeze_ret, p92.X, p92.Y, v97, v101, 0.14, 0.9);
    local v102 = add(FRAMES.shock, p92.X, p92.Y, v97, v101 + 0.01, 0.2, 0.45);

    if v102 then
        v102.alpha = 0.8;
    end;

    add(FRAMES.pop, p92.X, p92.Y, v97, v101 + 0.03, 0.22, 1.5);
    sparks(Vector3.new(p92.X, p92.Y, v97), v101, 2, 120, FRAMES.shard, 2);
    local v103 = cells(p91, p92, p94);

    for i = 2, #v103 do
        local v104 = v103[i];
        local v105 = v101 + (i - 1) * 0.04;
        add(table_freeze_ret, v104.X, v104.Y, v97, v105, 0.12, 0.55);
        add(FRAMES.pop, v104.X, v104.Y, v97, v105 + 0.02, 0.18, 1);
        local _ = i;
    end;
end;

function v2.Slam(p106: vector, p107: vector, p108: number, p109: number, p110: userdata?) -- Line: 334
    -- upvalues: u6 (ref), AssetImages (copy), CosmicFist (copy), cells (copy), u1 (copy), add (copy), FRAMES (copy), phantom (copy), sparks (copy), Players (copy)
    if u6 == nil then
        local v111 = AssetImages.Get(CosmicFist.SHEET);
        u6 = string.sub(v111, 1, 13) ~= "rbxassetid://" and "" or v111;
    end;

    local v112;

    if u6 == "" then
        v112 = nil;
    else
        v112 = u6;
    end;

    if not v112 then
        return;
    end;

    local v113 = p106.Z + 0.3;
    local v114 = cells(p106, p107, p109);
    local v115 = p106 + Vector3.new(p109 * 27 * u1, -5 * u1, 0);
    local v116 = p108 + 0.05;
    add(FRAMES.pop, v115.X, v115.Y, v113, v116, 0.16, 1.3);
    phantom(v115, p107, v113, v116, 0.07, 0.16, 4.2, 1);
    local v117 = v114[#v114];
    local Vector3_new_ret = Vector3.new(v117.X - v115.X, v117.Y - v115.Y, 0);

    if Vector3_new_ret.Magnitude > 0.001 then
        Vector3_new_ret = Vector3_new_ret + Vector3_new_ret.Unit * 8 * u1;
    end;

    local v118 = add(FRAMES.comet, v115.X, v115.Y, v113, v116, 0.22, 1.2);

    if v118 then
        v118.stretch = Vector2.new(Vector3_new_ret.X, Vector3_new_ret.Y);
        v118.fadeFrom = 0.4;
        v118.alpha = 0.9;
    end;

    local v119 = v116 + 0.07;
    local v120 = add(FRAMES.shock, p107.X, p107.Y, v113, v119 + 0.02, 0.3);

    if v120 then
        v120.alpha = 0.9;
    end;

    for i, v in ipairs(v114) do
        local v121 = v119 + (i - 1) * 0.05;
        local v122 = add(FRAMES.nova, v.X, v.Y, v113, v121, 0.42, i == 1 and 1.1 or 0.85);

        if v122 then
            v122.fadeFrom = 0.8;
        end;

        sparks(Vector3.new(v.X, v.Y, v113), v121, i == 1 and 8 or 4, 140, FRAMES.shard, 2);
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v123 = p110 and (LocalPlayer and (LocalPlayer.Character == p110 and LocalPlayer:FindFirstChildOfClass("PlayerGui")));

    if v123 then
        v123:SetAttribute("CameraKickPower", 0.2);
        v123:SetAttribute("CameraKickAt", os.clock() + (v119 - p108));
    end;
end;

local u124 = WorldSprites.Clock();

function v2.Step(p125: number) -- Line: 374
    -- upvalues: u9 (copy), WorldSprites (copy), u124 (copy), u3 (copy), u4 (copy), u1 (copy)
    if #u9 == 0 then
        return;
    end;

    if not WorldSprites.Due(u124, p125, WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(u3);
    WorldSprites.Fit(u4);

    for i = #u9, 1, -1 do
        local v126 = u9[i];
        local v127 = p125 - v126.born;
        local v128;

        if v126.life <= v127 then
            WorldSprites.Release(v126.sprite);
            table.remove(u9, i);
            v128 = i;
        elseif v127 < 0 then
            v128 = i;
        else
            local v129 = v127 / v126.life;
            local run = v126.run;
            local frame = v126.frame;

            if not frame then
                local v130 = run.count - 1;
                local math_floor_ret = math.floor(v129 * run.count);
                frame = math.min(v130, math_floor_ret);
            end;

            WorldSprites.Look(v126.sprite, v126.url, Vector2.new(run.x + frame * run.step, run.y), Vector2.new(run.w, run.h));
            local v131 = 1 - v126.alpha * (1 - (v126.fadeFrom >= v129 and 0 or (v129 - v126.fadeFrom) / (1 - v126.fadeFrom)));

            if v126.stretch then
                local math_min_ret = math.min(1, v129 / 0.4);
                local v132 = v126.stretch * math_min_ret;
                local math_max_ret = math.max(v132.Magnitude, run.w * u1 * 0.5);
                local v133 = Vector2.new(v126.x, v126.y) + v132 / 2;
                WorldSprites.Place(v126.sprite, v133.X, v133.Y, math_max_ret, run.h * v126.size);
                local Style = WorldSprites.Style;
                local sprite = v126.sprite;
                local math_atan2_ret = math.atan2(v126.stretch.Y, v126.stretch.X);
                Style(sprite, -math.deg(math_atan2_ret), v131);
                v128 = i;
            else
                local x = v126.x;
                local y = v126.y;
                local v134 = 1;
                local v135, v136;

                if v126.path then
                    if v126.arrive then
                        v129 = math.min(1, v127 / v126.arrive);
                    end;

                    v135 = x + (v126.path.X - v126.x) * v129;
                    v136 = y + (v126.path.Y - v126.y) * v129;

                    if v126.arrive and v126.arrive < v127 then
                        v134 = 1 + 0.3 * (v127 - v126.arrive) / math.max(0.01, v126.life - v126.arrive);
                    end;
                elseif v126.toward then
                    local v137 = 1 - (1 - v129) * (1 - v129);
                    local v138 = math.sin(v129 * 3.141592653589793) * 0.25;
                    local v139 = v126.toward.X - v126.x;
                    local v140 = v126.toward.Y - v126.y;
                    v135 = v126.x + v139 * v137 - v140 * v138;
                    v136 = v126.y + v140 * v137 + v139 * v138;
                else
                    v135 = x + v126.vx * v127;
                    v136 = y + (v126.vy * v127 + v126.gravity * 0.5 * v127 * v127);
                end;

                WorldSprites.Place(v126.sprite, v135, v136, run.w * v126.size * v134, run.h * v126.size * v134);
                WorldSprites.Style(v126.sprite, run.w <= 8 and 0 or v126.rotation + v126.spin * v127, v131);
                v128 = i;
            end;
        end;
    end;
end;

function v2.Clear() -- Line: 431
    -- upvalues: u9 (copy), WorldSprites (copy), u24 (copy)
    for _, v in ipairs(u9) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(u9);

    for _, v in pairs(u24) do
        if v.halo then
            WorldSprites.Release(v.halo);
            v.halo = nil;
        end;
    end;
end;

return v2;