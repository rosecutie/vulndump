-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local Color3_fromRGB_ret = Color3.fromRGB(190, 140, 255);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 214, 90);
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local GhostConfig = require(Shared:WaitForChild("GhostConfig"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldSprites = require(Shared:WaitForChild("WorldSprites"));
local Zombie = require(Shared:WaitForChild("Zombie"));
local LocalPlayer = Players.LocalPlayer;
local Ghosts = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Ghosts");
local PIXEL = GhostConfig.PIXEL;
local CELL = GhostConfig.CELL;
local BOSS_CELL = GhostConfig.BOSS_CELL;
local u1 = AssetImages.Get(GhostConfig.SHEET);
local u2 = AssetImages.Get(GhostConfig.BOSS_SHEET);
local u3 = AssetImages.Get("tiles_page6.png");
local u4 = AssetImages.Get("tiles_page10.png");
local u5 = AssetImages.Get("gui_event_npchealth_bar.png");
local u6 = AssetImages.Get("particles.png");
local Vector2_new_ret = Vector2.new(CELL, CELL);
local Vector2_new_ret2 = Vector2.new(0, 0);
local Vector2_new_ret3 = Vector2.new(17, 9);
local Vector2_new_ret4 = Vector2.new(2, 1);
local Vector2_new_ret5 = Vector2.new(4, 4);
local Vector2_new_ret6 = Vector2.new(14 * CELL, 7 * CELL);
local Vector2_new_ret7 = Vector2.new(14 * CELL, 8 * CELL);
local Vector2_new_ret8 = Vector2.new(13 * CELL, 7 * CELL);
local Vector2_new_ret9 = Vector2.new(14 * CELL, 7 * CELL);
local Vector2_new_ret10 = Vector2.new(CELL, 7);
local u7 = 12.5 * PIXEL;
local Vector2_new_ret11 = Vector2.new(2 * CELL, 6 * CELL);
local Vector2_new_ret12 = Vector2.new(7 * CELL, 9 * CELL);
local u8 = { Vector2.new(6 * CELL, 10 * CELL), Vector2.new(7 * CELL, 10 * CELL) };
local Color3_fromRGB_ret3 = Color3.fromRGB(120, 255, 230);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 20, 40);
local u9 = { 1.5, 4 };
local u10 = WorldSprites.Layer("Ghosts");
local u11 = WorldSprites.Layer("GhostJars");
local u12 = WorldSprites.Layer("GhostJarFx");
local u13 = WorldSprites.Layer("GhostField");
local u14 = WorldSprites.Clock();
local Random_new_ret = Random.new();
local u15 = nil;
local u16 = false;
local u17 = {};
local u18 = {};
local u19 = 0;
local u20 = 0;
local u21 = {
    id = 0,
    hp = 0,
    maxHp = 1,
    inField = false,
    back = nil,
    fill = nil
};
local u22 = {};
local u23 = {};
local u24 = {};
local u25 = nil;
local u26 = {};
local u27 = nil;

local function release(p28) -- Line: 162
    -- upvalues: WorldSprites (copy)
    if p28 then
        WorldSprites.Release(p28);
    end;
end;

local function releaseGhost(p29: table) -- Line: 166
    -- upvalues: WorldSprites (copy)
    local sprite = p29.sprite;

    if sprite then
        WorldSprites.Release(sprite);
    end;

    p29.sprite = nil;
    local crown = p29.crown;

    if crown then
        WorldSprites.Release(crown);
    end;

    p29.crown = nil;
end;

local function releaseJar(p30: table) -- Line: 173
    -- upvalues: WorldSprites (copy)
    local body = p30.body;

    if body then
        WorldSprites.Release(body);
    end;

    local lid = p30.lid;

    if lid then
        WorldSprites.Release(lid);
    end;

    p30.body = nil;
    p30.lid = nil;
end;

local function releaseBar() -- Line: 179
    -- upvalues: u21 (copy), WorldSprites (copy)
    local back = u21.back;

    if back then
        WorldSprites.Release(back);
    end;

    local fill = u21.fill;

    if fill then
        WorldSprites.Release(fill);
    end;

    u21.back = nil;
    u21.fill = nil;
end;

local function clearField() -- Line: 185
    -- upvalues: u24 (copy), WorldSprites (copy), u26 (copy), u25 (ref)
    for _, v in ipairs(u24) do
        local sprite = v.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;
    end;

    table.clear(u24);

    for _, v in ipairs(u26) do
        if v then
            WorldSprites.Release(v);
        end;
    end;

    table.clear(u26);
    u25 = nil;
end;

local function planeZ() -- Line: 193
    -- upvalues: TileMath (copy)
    return TileMath.PlaneZ();
end;

local function play(p31: string, p32: number, p33: number) -- Line: 197
    -- upvalues: GameAudio (copy), planeZ (copy)
    GameAudio.Play(p31, (Vector3.new(p32, p33, planeZ())));
end;

local function emit(p34: table) -- Line: 205
    -- upvalues: u23 (copy)
    if #u23 >= 160 then
        return;
    end;

    table.insert(u23, p34);
end;

local function particle(p35, p36: number, p37: number, p38: number, p39: number) -- Line: 210
    -- upvalues: u6 (copy), Vector2_new_ret (copy)
    return {
        sprite = nil,
        vx = 0,
        vy = 0,
        gravity = 0,
        tx = nil,
        ty = nil,
        s0 = 1,
        s1 = 1,
        o0 = 1,
        o1 = 0,
        rotation = 0,
        spin = 0,
        image = u6,
        rect = p35,
        size = Vector2_new_ret,
        x = p36,
        y = p37,
        born = os.clock(),
        life = p38,
        base = p39
    };
end;

local function suctionMote(p40: table) -- Line: 219
    -- upvalues: GhostConfig (copy), Random_new_ret (copy), PIXEL (copy), particle (copy), Vector2_new_ret11 (copy), u23 (copy)
    local v41 = p40.y + GhostConfig.JAR_MOUTH_Y;
    local v42 = 90 + Random_new_ret:NextNumber(-21.333, 21.333);
    local math_rad_ret = math.rad(v42);
    local v43 = Random_new_ret:NextNumber(32, 96) * PIXEL;
    local v44 = particle(Vector2_new_ret11, p40.x + math.cos(math_rad_ret) * v43, v41 + math.sin(math_rad_ret) * v43, 0.5, 32 * PIXEL);
    v44.tx = p40.x;
    v44.ty = v41;
    v44.s0 = 1;
    v44.s1 = 0;
    v44.o0 = 0.1;
    v44.o1 = 1;

    if #u23 >= 160 then
        return;
    end;

    table.insert(u23, v44);
end;

local function suctionRing(p45: table) -- Line: 230
    -- upvalues: particle (copy), Vector2_new_ret12 (copy), GhostConfig (copy), PIXEL (copy), u23 (copy)
    local v46 = particle(Vector2_new_ret12, p45.x, p45.y + GhostConfig.JAR_MOUTH_Y + 32 * PIXEL, 0.25, 32 * PIXEL);
    v46.vy = -384 * PIXEL;
    v46.s0 = 2;
    v46.s1 = 1;
    v46.o0 = 0.1;
    v46.o1 = 1;
    v46.rotation = 90;

    if #u23 >= 160 then
        return;
    end;

    table.insert(u23, v46);
end;

local function burst(p47: number, p48: number, p49: number, p50: number, p51: number) -- Line: 239
    -- upvalues: Random_new_ret (copy), particle (copy), Vector2_new_ret11 (copy), PIXEL (copy), u23 (copy)
    for i = 1, p49 do
        local v52 = i / p49 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
        local v53 = particle(Vector2_new_ret11, p47, p48, p51 * Random_new_ret:NextNumber(0.8, 1.2), 32 * PIXEL);
        local v54 = Random_new_ret:NextNumber(p50 * 0.6, p50) * PIXEL;
        local v55 = math.cos(v52) * v54;
        local v56 = math.sin(v52) * v54;
        v53.vx = v55;
        v53.vy = v56;
        v53.s0 = 1.2;
        v53.s1 = 0.2;
        v53.o0 = 1;
        v53.o1 = 0;
        local v57;

        if #u23 >= 160 then
            v57 = i;
        else
            table.insert(u23, v53);
            v57 = i;
        end;
    end;
end;

local function catchRings(p58: table) -- Line: 251
    -- upvalues: particle (copy), Vector2_new_ret12 (copy), GhostConfig (copy), PIXEL (copy), u23 (copy)
    for i = 1, 2 do
        local v59 = particle(Vector2_new_ret12, p58.x, p58.y + GhostConfig.JAR_MOUTH_Y, i * 0.1 + 0.35, 32 * PIXEL);
        v59.s0 = 0.8;
        v59.s1 = i * 0.6 + 2.6;
        v59.o0 = 1;
        v59.o1 = 0;
        v59.rotation = 90;
        local v60;

        if #u23 >= 160 then
            v60 = i;
        else
            table.insert(u23, v59);
            v60 = i;
        end;
    end;
end;

local function shatter(p61: table) -- Line: 261
    -- upvalues: particle (copy), Vector2_new_ret7 (copy), PIXEL (copy), u3 (copy), Random_new_ret (copy), u23 (copy)
    for i = 0, 3 do
        local v62 = i % 2;
        local v63 = i // 2;
        local v64 = particle(Vector2_new_ret7 + Vector2.new(v62 * 16, v63 * 16), p61.x + (v62 - 0.5) * 16 * PIXEL, p61.y - (v63 - 0.5) * 16 * PIXEL, 0.7, 16 * PIXEL);
        local Vector2_new_ret13 = Vector2.new(16, 16);
        v64.image = u3;
        v64.size = Vector2_new_ret13;
        v64.vx = (v62 - 0.5) * Random_new_ret:NextNumber(60, 110) * PIXEL;
        v64.vy = Random_new_ret:NextNumber(60, 120) * PIXEL * (v63 == 0 and 1 or 0.6);
        v64.gravity = -420 * PIXEL;
        v64.spin = (v62 - 0.5) * Random_new_ret:NextNumber(300, 600);
        v64.o0 = 1;
        v64.o1 = 0.2;
        local v65;

        if #u23 >= 160 then
            v65 = i;
        else
            table.insert(u23, v64);
            v65 = i;
        end;
    end;
end;

local function stepFx(p66: number, p67: number) -- Line: 276
    -- upvalues: u23 (copy), WorldSprites (copy), u12 (copy)
    for i = #u23, 1, -1 do
        local v68 = u23[i];
        local v69 = p66 - v68.born;
        local v70 = v69 / v68.life;
        local v71;

        if v70 >= 1 then
            local sprite = v68.sprite;

            if sprite then
                WorldSprites.Release(sprite);
            end;

            u23[i] = u23[#u23];
            u23[#u23] = nil;
            v71 = i;
        else
            if not v68.sprite then
                v68.sprite = WorldSprites.Acquire(u12, p67, 1.5);
            end;

            local sprite = v68.sprite;

            if sprite then
                local v72, v73;

                if v68.tx and v68.ty then
                    local v74 = v70 * v70;
                    v72 = v68.x + (v68.tx - v68.x) * v74;
                    v73 = v68.y + (v68.ty - v68.y) * v74;
                else
                    v72 = v68.x + v68.vx * v69;
                    v73 = v68.y + v68.vy * v69 + v68.gravity * 0.5 * v69 * v69;
                end;

                local v75 = v68.base * (v68.s0 + (v68.s1 - v68.s0) * v70);
                WorldSprites.Look(sprite, v68.image, v68.rect, v68.size);
                WorldSprites.Place(sprite, v72, v73, v75, v75);
                WorldSprites.Style(sprite, v68.rotation + v68.spin * v69, 1 - (v68.o0 + (v68.o1 - v68.o0) * v70));
                v71 = i;
            else
                v71 = i;
            end;
        end;
    end;
end;

local u76 = nil;

local function updateStepping() -- Line: 312
    -- upvalues: u19 (ref), u20 (ref), u22 (copy), u24 (copy), u23 (copy), u27 (ref), RunService (copy), u76 (ref)
    local v77 = (u19 > 0 or (u20 > 0 or (#u22 > 0 or #u24 > 0))) and true or #u23 > 0;

    if v77 and not u27 then
        u27 = RunService.RenderStepped:Connect(function() -- Line: 315
            -- upvalues: u76 (ref)
            u76();
        end);

        return;
    end;

    if not v77 and u27 then
        u27:Disconnect();
        u27 = nil;
    end;
end;

local function clearAll() -- Line: 322
    -- upvalues: u17 (copy), WorldSprites (copy), u18 (copy), u22 (copy), u23 (copy), u19 (ref), u20 (ref), u21 (copy), clearField (copy), updateStepping (copy)
    for _, v in pairs(u17) do
        local sprite = v.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        v.sprite = nil;
        local crown = v.crown;

        if crown then
            WorldSprites.Release(crown);
        end;

        v.crown = nil;
    end;

    for _, v in pairs(u18) do
        local body = v.body;

        if body then
            WorldSprites.Release(body);
        end;

        local lid = v.lid;

        if lid then
            WorldSprites.Release(lid);
        end;

        v.body = nil;
        v.lid = nil;
    end;

    for _, v in ipairs(u22) do
        local sprite = v.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;
    end;

    for _, v in ipairs(u23) do
        local sprite = v.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;
    end;

    table.clear(u17);
    table.clear(u18);
    table.clear(u22);
    table.clear(u23);
    u19 = 0;
    u20 = 0;
    local back = u21.back;

    if back then
        WorldSprites.Release(back);
    end;

    local fill = u21.fill;

    if fill then
        WorldSprites.Release(fill);
    end;

    u21.back = nil;
    u21.fill = nil;
    u21.id = 0;
    clearField();
    updateStepping();
end;

local function removeGhost(p78: number, p79: number) -- Line: 338
    -- upvalues: u17 (copy), GhostConfig (copy), u22 (copy), WorldSprites (copy), u21 (copy), u19 (ref)
    local v80 = u17[p78];

    if not v80 then
        return;
    end;

    if p79 == -1 and GhostConfig.IsBoss(v80.kind) then
        local v81, v82 = GhostConfig.Position(v80.x0, v80.y0, v80.x1, v80.y1, v80.t0, v80.dur, workspace:GetServerTimeNow());
        local v83 = {
            x = v81,
            y = v82,
            facing = v80.facing,
            started = os.clock(),
            sprite = v80.sprite,
            king = v80.kind == GhostConfig.KING
        };
        table.insert(u22, v83);
        v80.sprite = nil;
    end;

    local sprite = v80.sprite;

    if sprite then
        WorldSprites.Release(sprite);
    end;

    v80.sprite = nil;
    local crown = v80.crown;

    if crown then
        WorldSprites.Release(crown);
    end;

    v80.crown = nil;

    if v80.id == u21.id then
        local back = u21.back;

        if back then
            WorldSprites.Release(back);
        end;

        local fill = u21.fill;

        if fill then
            WorldSprites.Release(fill);
        end;

        u21.back = nil;
        u21.fill = nil;
        u21.id = 0;
    end;

    u17[p78] = nil;
    u19 = u19 - 1;
end;

local function removeJar(p84: number) -- Line: 357
    -- upvalues: u18 (copy), WorldSprites (copy), u20 (ref)
    local v85 = u18[p84];

    if not v85 then
        return;
    end;

    local body = v85.body;

    if body then
        WorldSprites.Release(body);
    end;

    local lid = v85.lid;

    if lid then
        WorldSprites.Release(lid);
    end;

    v85.body = nil;
    v85.lid = nil;
    u18[p84] = nil;
    u20 = u20 - 1;
end;

local function applyMoves(p86: table, p87: boolean) -- Line: 367
    -- upvalues: GhostConfig (copy), u17 (copy), Random_new_ret (copy), u19 (ref), burst (copy), GameAudio (copy), planeZ (copy)
    for i = 1, #p86 - 8, 9 do
        local v88 = p86[i];
        local v89 = p86[i + 1];
        local v90;

        if GhostConfig.KINDS[v89] then
            local v91 = u17[v88];
            local v92 = v91 == nil;

            if not v91 then
                v91 = {
                    state = 0,
                    x0 = 0,
                    y0 = 0,
                    x1 = 0,
                    y1 = 0,
                    t0 = 0,
                    dur = 0,
                    sprite = nil,
                    facing = 1,
                    appearAt = nil,
                    trailAt = 0,
                    id = v88,
                    kind = v89,
                    phase = Random_new_ret:NextNumber(0, 10)
                };
                u17[v88] = v91;
                u19 = u19 + 1;
            end;

            local state = v91.state;
            local v93 = p86[i + 2];
            v91.kind = v89;
            v91.state = v93;
            local v94 = p86[i + 4];
            local v95 = p86[i + 5];
            local v96 = p86[i + 6];
            v91.x0 = p86[i + 3];
            v91.y0 = v94;
            v91.x1 = v95;
            v91.y1 = v96;
            local v97 = p86[i + 8];
            v91.t0 = p86[i + 7];
            v91.dur = v97;
            local v98 = v91.x1 - v91.x0;

            if math.abs(v98) > 0.05 then
                v91.facing = v98 < 0 and -1 or 1;
            end;

            if p87 and (v92 and not GhostConfig.IsBoss(v89)) then
                v91.appearAt = os.clock();
                burst(v91.x0, v91.y0, 8, 90, 0.6);
            end;

            if p87 and not (v92 or (v91.state ~= GhostConfig.SUCKED or state == GhostConfig.SUCKED)) then
                GameAudio.Play("GhostSwoosh", (Vector3.new(v91.x0, v91.y0, planeZ())));
                v90 = i;
            else
                v90 = i;
            end;
        else
            v90 = i;
        end;
    end;
end;

local function ownerTarget(p99: table) -- Line: 399
    -- upvalues: Players (copy), u15 (ref)
    local PlayerByUserId = Players:GetPlayerByUserId(p99.ownerId);

    if PlayerByUserId then
        PlayerByUserId = PlayerByUserId.Character;
    end;

    local v100;

    if PlayerByUserId then
        v100 = PlayerByUserId.PrimaryPart;
    else
        v100 = PlayerByUserId;
    end;

    if v100 and PlayerByUserId:GetAttribute("WorldName") == u15 then
        return v100.Position.X, v100.Position.Y;
    end;

    return nil, nil;
end;

local function applyJars(p101: table, p102: boolean) -- Line: 408
    -- upvalues: u18 (copy), WorldSprites (copy), u20 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for i = 1, #p101 - 5, 6 do
        local v103 = p101[i];
        local v104 = u18[v103];

        if v104 then
            local body = v104.body;

            if body then
                WorldSprites.Release(body);
            end;

            local lid = v104.lid;

            if lid then
                WorldSprites.Release(lid);
            end;

            v104.body = nil;
            v104.lid = nil;
        else
            u20 = u20 + 1;
        end;

        local v105 = p101[i + 3];
        local v106 = {
            body = nil,
            lid = nil,
            emitAt = 0,
            tilt = 0,
            tiltAt = 0,
            filledUntil = nil,
            caughtAt = nil,
            flies = false,
            endX = nil,
            endY = nil,
            trailAt = 0,
            id = v103,
            x = p101[i + 1],
            y = p101[i + 2],
            openAt = v105,
            closeAt = p101[i + 4]
        };
        local v107;

        if p102 then
            v107 = os.clock();
        else
            v107 = nil;
        end;

        v106.placedAt = v107;
        v106.opened = v105 <= ServerTimeNow;
        v106.ownerId = p101[i + 5];
        u18[v103] = v106;
        local _ = i;
    end;
end;

local function jarGone(p108: number, p109: number) -- Line: 425
    -- upvalues: u18 (copy), ownerTarget (ref), GameAudio (copy), planeZ (copy), catchRings (copy), burst (copy), GhostConfig (copy), shatter (copy), WorldSprites (copy), u20 (ref)
    local v110 = u18[p108];

    if not v110 then
        return;
    end;

    if p109 ~= 0 then
        v110.filledUntil = os.clock() + 0.75;
        v110.caughtAt = os.clock();
        v110.flies = ownerTarget(v110) ~= nil;
        GameAudio.Play("JarPop", (Vector3.new(v110.x, v110.y, planeZ())));
        catchRings(v110);
        burst(v110.x, v110.y + GhostConfig.JAR_MOUTH_Y, 10, 140, 0.6);

        return;
    end;

    if workspace:GetServerTimeNow() >= v110.closeAt - 0.5 then
        GameAudio.Play("PunchGlass", (Vector3.new(v110.x, v110.y, planeZ())));
        shatter(v110);
    end;

    local v111 = u18[p108];

    if not v111 then
        return;
    end;

    local body = v111.body;

    if body then
        WorldSprites.Release(body);
    end;

    local lid = v111.lid;

    if lid then
        WorldSprites.Release(lid);
    end;

    v111.body = nil;
    v111.lid = nil;
    u18[p108] = nil;
    u20 = u20 - 1;
end;

local function applyField(p112: table, p113: table) -- Line: 445
    -- upvalues: clearField (copy), u24 (copy), u25 (ref)
    clearField();

    for i = 1, #p112 - 2, 3 do
        table.insert(u24, {
            sprite = nil,
            x = p112[i],
            y = p112[i + 1],
            untilT = p112[i + 2]
        });
        local _ = i;
    end;

    if #p113 == 4 then
        u25 = p113;
    end;
end;

local function currentWorld() -- Line: 453
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) == "string" then
        return Character;
    end;

    return nil;
end;

Ghosts.OnClientEvent:Connect(function(p114: string, p115: string, p116: any, p117: any, p118: any, p119: any, p120: any) -- Line: 459
    -- upvalues: u15 (ref), LocalPlayer (copy), u16 (ref), clearAll (copy), applyMoves (copy), applyJars (copy), u19 (ref), GameAudio (copy), removeGhost (copy), jarGone (copy), u21 (copy), u17 (copy), GhostConfig (copy), planeZ (copy), applyField (copy), updateStepping (copy)
    if p115 == u15 then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:GetAttribute("WorldName");
        end;

        if typeof(Character) ~= "string" then
            Character = nil;
        end;

        if p115 == Character then
            if p114 == "all" then
                local v121 = not u16;
                clearAll();
                u16 = true;

                if typeof(p116) == "table" then
                    applyMoves(p116, false);
                end;

                if typeof(p117) == "table" then
                    applyJars(p117, false);
                end;

                if v121 and u19 > 0 then
                    GameAudio.Play("SpookyLow");
                end;
            elseif p114 == "tick" then
                if typeof(p116) == "table" then
                    applyMoves(p116, true);
                end;

                if typeof(p117) == "table" then
                    for i = 1, #p117 - 1, 2 do
                        removeGhost(p117[i], p117[i + 1]);
                        local _ = i;
                    end;
                end;

                if typeof(p118) == "table" then
                    applyJars(p118, true);
                end;

                if typeof(p119) == "table" then
                    for i = 1, #p119 - 1, 2 do
                        jarGone(p119[i], p119[i + 1]);
                        local _ = i;
                    end;
                end;
            elseif p114 == "boss" then
                if typeof(p116) == "number" and (typeof(p117) == "number" and typeof(p118) == "number") then
                    local v122 = p119 == 1;
                    local v123 = v122 and (not u21.inField and u21.id == p116) and u17[p116];

                    if v123 then
                        local v124, v125 = GhostConfig.Position(v123.x0, v123.y0, v123.x1, v123.y1, v123.t0, v123.dur, workspace:GetServerTimeNow());
                        GameAudio.Play("WeirdHit", (Vector3.new(v124, v125, planeZ())));
                    end;

                    local math_max_ret = math.max(1, p118);
                    u21.id = p116;
                    u21.hp = p117;
                    u21.maxHp = math_max_ret;
                    u21.inField = v122;
                end;
            elseif p114 == "field" and (typeof(p116) == "table" and typeof(p117) == "table") then
                applyField(p116, p117);
            end;

            updateStepping();
        end;
    end;
end);

local function sees(u126: userdata?) -- Line: 501
    -- upvalues: GhostConfig (copy), Zombie (copy)
    if u126 then
        return GhostConfig.Sees(function(p127) -- Line: 503
            -- upvalues: Zombie (ref), u126 (copy)
            return Zombie.Worn(u126, p127);
        end);
    end;

    return false;
end;

local function far(p128: number, p129: number, p130: number, p131: number) -- Line: 506
    return math.abs(p128 - p130) > 80 and true or math.abs(p129 - p131) > 50;
end;

local function drawBar(p132: number, p133: number, p134: number) -- Line: 512
    -- upvalues: u21 (copy), WorldSprites (copy), u10 (copy), GhostConfig (copy), PIXEL (copy), u5 (copy), Vector2_new_ret2 (copy), Vector2_new_ret3 (copy), Color3_fromRGB_ret4 (copy)
    if not u21.back then
        u21.back = WorldSprites.Acquire(u10, p134, 2);
    end;

    if not u21.fill then
        u21.fill = WorldSprites.Acquire(u10, p134 + 0.01, 2);
    end;

    local back = u21.back;
    local fill = u21.fill;

    if not (back and fill) then
        return;
    end;

    local BOSS_SIZE = GhostConfig.BOSS_SIZE;
    local v135 = 9 * PIXEL * 1.5;
    local math_clamp_ret = math.clamp(u21.hp / u21.maxHp, 0, 1);
    WorldSprites.Look(back, u5, Vector2_new_ret2, Vector2_new_ret3);
    WorldSprites.Tint(back, Color3_fromRGB_ret4);
    WorldSprites.Place(back, p132, p133 + v135, BOSS_SIZE + 2 * PIXEL, v135 + 2 * PIXEL);
    WorldSprites.Style(back, 0, 0.15);
    WorldSprites.Look(fill, u5, Vector2_new_ret2, Vector2_new_ret3);
    local Tint = WorldSprites.Tint;
    local v136;

    if math_clamp_ret > 0.5 then
        v136 = Color3.fromRGB(math.floor((1 - math_clamp_ret) * 255 * 2), 220, 60);
    else
        v136 = Color3.fromRGB(240, math.floor(math_clamp_ret * 220 * 2), 50);
    end;

    Tint(fill, v136);
    local math_max_ret = math.max(PIXEL, BOSS_SIZE * math_clamp_ret);
    WorldSprites.Place(fill, p132 - BOSS_SIZE / 2 + math_max_ret / 2, p133 + v135, math_max_ret, v135);
    WorldSprites.Style(fill, 0, 0);
end;

local function drawBoss(p137: table, p138: any, p139: number, p140: number, p141: number, p142: number) -- Line: 532
    -- upvalues: GhostConfig (copy), u21 (copy), WorldSprites (copy), u2 (copy), BOSS_CELL (copy), PIXEL (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), ItemAtlas (copy), u10 (copy), AssetImages (copy), drawBar (copy)
    local v143 = p137.state ~= GhostConfig.WANDER;
    local v144 = p137.facing < 0;
    local v145;

    if u21.id == p137.id then
        v145 = u21.inField;
    else
        v145 = false;
    end;

    local v146 = (v145 and 0 or (v143 and 2 or 0)) + math.floor((p141 + p137.phase) * ((v145 or v143) and 6 or 2.5)) % 2;
    local Look = WorldSprites.Look;
    local Vector2_new_ret13 = Vector2.new((v146 + (v144 and 1 or 0)) * BOSS_CELL, (v145 and 1 or 0) * BOSS_CELL);
    local v147;

    if v144 then
        v147 = -BOSS_CELL;
    else
        v147 = BOSS_CELL;
    end;

    Look(p138, u2, Vector2_new_ret13, Vector2.new(v147, BOSS_CELL));
    local v148 = math.sin((p141 + p137.phase) * 1.6) * 3 * PIXEL;
    local BOSS_SIZE = GhostConfig.BOSS_SIZE;
    local v149 = p137.kind == GhostConfig.KING;
    local v150;

    if v149 then
        v150 = Color3_fromRGB_ret;
    else
        v150 = Color3_new_ret;
    end;

    WorldSprites.Tint(p138, v150);
    WorldSprites.Place(p138, p139, p140 + v148, BOSS_SIZE, BOSS_SIZE);
    WorldSprites.Style(p138, 0, 0);

    if v149 then
        local v151 = ItemAtlas[13964];

        if v151 and not p137.crown then
            p137.crown = WorldSprites.Acquire(u10, p142 + 0.01, 2);
        end;

        local crown = p137.crown;

        if crown and v151 then
            WorldSprites.Look(crown, AssetImages.Get(v151.sheet), Vector2.new(v151.x, v151.y), Vector2.new(32, 32));
            WorldSprites.Tint(crown, Color3_new_ret);
            local v152 = math.sin((p141 + p137.phase) * 2.2) * 8;
            WorldSprites.Place(crown, p139 + (v144 and 4 or -4) * PIXEL, p140 + v148 + BOSS_SIZE * 0.42, BOSS_SIZE * 0.5, BOSS_SIZE * 0.5);
            WorldSprites.Style(crown, v152, 0);
        end;
    end;

    if u21.id == p137.id then
        drawBar(p139, p140 + v148 + BOSS_SIZE / 2, p142 + 0.91 - 0.9);
    end;
end;

local function drawGhost(p153: table, p154: number, p155: number, p156: number, p157: boolean, p158: number, p159: number) -- Line: 563
    -- upvalues: GhostConfig (copy), WorldSprites (copy), u21 (copy), u10 (copy), drawBoss (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), burst (copy), PIXEL (copy), particle (copy), Vector2_new_ret11 (copy), u23 (copy), u1 (copy), CELL (copy)
    local v160 = GhostConfig.KINDS[p153.kind];
    local v161 = GhostConfig.IsBoss(p153.kind);

    if not (v160 and (p157 or (v160.faint or v160.everyone))) then
        local sprite = p153.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        p153.sprite = nil;
        local crown = p153.crown;

        if crown then
            WorldSprites.Release(crown);
        end;

        p153.crown = nil;

        return;
    end;

    local v162, v163 = GhostConfig.Position(p153.x0, p153.y0, p153.x1, p153.y1, p153.t0, p153.dur, p154);

    if math.abs(v162 - p158) > 80 and true or math.abs(v163 - p159) > 50 then
        local sprite = p153.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        p153.sprite = nil;
        local crown = p153.crown;

        if crown then
            WorldSprites.Release(crown);
        end;

        p153.crown = nil;

        if v161 then
            local back = u21.back;

            if back then
                WorldSprites.Release(back);
            end;

            local fill = u21.fill;

            if fill then
                WorldSprites.Release(fill);
            end;

            u21.back = nil;
            u21.fill = nil;
        end;

        return;
    end;

    local sprite = p153.sprite;

    if not sprite then
        sprite = WorldSprites.Acquire(u10, p156, 2);

        if not sprite then
            return;
        end;

        p153.sprite = sprite;
    end;

    if v161 then
        drawBoss(p153, sprite, v162, v163, p154, p156);

        return;
    end;

    local v164 = p153.facing < 0;
    local SIZE = GhostConfig.SIZE;
    local v165 = p153.kind == GhostConfig.GOLDEN;
    local v166;

    if v165 then
        v166 = Color3_fromRGB_ret2;
    else
        v166 = Color3_new_ret;
    end;

    WorldSprites.Tint(sprite, v166);

    if v165 and (p153.sparkAt or 0) <= p155 then
        p153.sparkAt = p155 + 0.18;
        burst(v162, v163, 2, 30, 0.7);
    end;

    local v167 = 0;
    local v168 = 0;
    local v169, v170;

    if p153.state == GhostConfig.SUCKED then
        local v171 = p153.dur <= 0 and 1 or math.clamp((p154 - p153.t0) / p153.dur, 0, 1);
        local v172 = p153.x1 - p153.x0;
        local v173 = p153.y1 - p153.y0;
        local math_sqrt_ret = math.sqrt(v172 * v172 + v173 * v173);
        local math_max_ret = math.max(0.001, math_sqrt_ret);
        local v174 = math.sin(v171 * 3.141592653589793 * 3) * (1 - v171) * 10 * PIXEL;
        v162 = v162 + -v173 / math_max_ret * v174;
        v163 = v163 + v172 / math_max_ret * v174;
        local v175 = 1 - v171 ^ 1.5 * 0.85;
        v169 = SIZE * v175 * (1 - v171 * 0.35);
        SIZE = SIZE * v175 * (v171 * 0.5 + 1);
        v167 = math.sin(v171 * 3.141592653589793 * 4) * 25 * (1 - v171);
        v170 = 3;

        if p153.trailAt <= p155 then
            p153.trailAt = p155 + 0.06;
            local v176 = particle(Vector2_new_ret11, v162, v163, 0.4, 24 * PIXEL);
            local y1 = p153.y1;
            v176.tx = p153.x1;
            v176.ty = y1;
            v176.s0 = 1;
            v176.s1 = 0.2;
            v176.o0 = 0.9;
            v176.o1 = 0.3;

            if #u23 < 160 then
                table.insert(u23, v176);
            end;
        end;
    elseif p153.state == GhostConfig.LASSOED then
        v169 = SIZE;
        v170 = 2;
    else
        v170 = math.floor((p154 + p153.phase) * 3) % 2;
        v168 = math.sin((p154 + p153.phase) * 2.5) * 2 * PIXEL;
        v169 = SIZE;
    end;

    local appearAt = p153.appearAt;

    if appearAt then
        local v177 = (p155 - appearAt) / 0.35;

        if v177 >= 1 then
            p153.appearAt = nil;
        else
            local v178 = math.sin(v177 * 3.141592653589793 * 0.5) * (math.sin(v177 * 3.141592653589793) * 0.25 + 1);
            v169 = v169 * v178;
            SIZE = SIZE * v178;
        end;
    end;

    local Look = WorldSprites.Look;
    local Vector2_new_ret13 = Vector2.new((v170 + (v164 and 1 or 0)) * CELL, v160.row * CELL);
    local v179;

    if v164 then
        v179 = -CELL;
    else
        v179 = CELL;
    end;

    Look(sprite, u1, Vector2_new_ret13, Vector2.new(v179, CELL));
    WorldSprites.Place(sprite, v162, v163 + v168, v169, SIZE);
    WorldSprites.Style(sprite, v167, (p157 or v160.everyone) and 0 or 0.75);
end;

local function drawBusted(p180: table, p181: number, p182: number) -- Line: 641
    -- upvalues: WorldSprites (copy), u10 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), u2 (copy), BOSS_CELL (copy), GhostConfig (copy)
    local v183 = p181 - p180.started;

    if v183 >= 1.6 then
        local sprite = p180.sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        return false;
    end;

    if not p180.sprite then
        p180.sprite = WorldSprites.Acquire(u10, p182, 2);
    end;

    local sprite = p180.sprite;

    if not sprite then
        return true;
    end;

    local v184 = p180.facing < 0;
    local v185 = math.floor(v183 * 8) % 2 + 2;
    local v186;

    if p180.king then
        v186 = Color3_fromRGB_ret;
    else
        v186 = Color3_new_ret;
    end;

    WorldSprites.Tint(sprite, v186);
    local Look = WorldSprites.Look;
    local Vector2_new_ret13 = Vector2.new((v185 + (v184 and 1 or 0)) * BOSS_CELL, BOSS_CELL);
    local v187;

    if v184 then
        v187 = -BOSS_CELL;
    else
        v187 = BOSS_CELL;
    end;

    Look(sprite, u2, Vector2_new_ret13, Vector2.new(v187, BOSS_CELL));
    local v188 = GhostConfig.BOSS_SIZE * (v183 * 0.2 + 1);
    WorldSprites.Place(sprite, p180.x, p180.y + v183 * 6, v188, v188);
    WorldSprites.Style(sprite, 0, v183 / 1.6);

    return true;
end;

local function placeBody(p189: any, p190: table, p191, p192: number, p193: number, p194: number, p195: number, p196: number) -- Line: 662
    -- upvalues: GhostConfig (copy), WorldSprites (copy), u3 (copy), Vector2_new_ret (copy)
    local SIZE = GhostConfig.SIZE;
    WorldSprites.Look(p189, u3, p191, Vector2_new_ret);
    WorldSprites.Place(p189, p190.x + p192, p190.y + p193 - SIZE * (1 - p195) / 2, SIZE * p194, SIZE * p195);
    WorldSprites.Style(p189, p196, 0);
end;

local function drawJar(p197: table, p198: number, p199: number, p200: number, p201: number, p202: number) -- Line: 669
    -- upvalues: GameAudio (copy), planeZ (copy), suctionMote (copy), particle (copy), Vector2_new_ret12 (copy), GhostConfig (copy), PIXEL (copy), u23 (copy), WorldSprites (copy), u11 (copy), placeBody (copy), Vector2_new_ret8 (copy), ownerTarget (ref), TileConfig (copy), u3 (copy), Vector2_new_ret (copy), Vector2_new_ret11 (copy), Random_new_ret (copy), Vector2_new_ret6 (copy), Vector2_new_ret7 (copy), Vector2_new_ret9 (copy), Vector2_new_ret10 (copy), u7 (copy)
    local y = p197.y;
    local v203 = math.abs(p197.x - p201) <= 80 and math.abs(y - p202) <= 50;

    if not p197.opened and p197.openAt <= p198 then
        p197.opened = true;

        if p198 - p197.openAt < 0.5 and not p197.filledUntil then
            GameAudio.Play("JarPop", (Vector3.new(p197.x, p197.y, planeZ())));
            GameAudio.Play("GhostTrap", (Vector3.new(p197.x, p197.y, planeZ())));
        end;
    end;

    if v203 and (p197.opened and not (p197.filledUntil or (p198 >= p197.closeAt or p197.emitAt > p199))) then
        p197.emitAt = p199 + 0.1;
        suctionMote(p197);
        local v204 = particle(Vector2_new_ret12, p197.x, p197.y + GhostConfig.JAR_MOUTH_Y + 32 * PIXEL, 0.25, 32 * PIXEL);
        v204.vy = -384 * PIXEL;
        v204.s0 = 2;
        v204.s1 = 1;
        v204.o0 = 0.1;
        v204.o1 = 1;
        v204.rotation = 90;

        if #u23 < 160 then
            table.insert(u23, v204);
        end;
    end;

    if not v203 then
        local body = p197.body;

        if body then
            WorldSprites.Release(body);
        end;

        local lid = p197.lid;

        if lid then
            WorldSprites.Release(lid);
        end;

        p197.body = nil;
        p197.lid = nil;

        return;
    end;

    if not p197.body then
        p197.body = WorldSprites.Acquire(u11, p200, 2);
    end;

    if not p197.lid then
        p197.lid = WorldSprites.Acquire(u11, p200 + 0.001, 2);
    end;

    local body = p197.body;
    local lid = p197.lid;

    if not (body and lid) then
        return;
    end;

    local SIZE = GhostConfig.SIZE;

    if not p197.filledUntil then
        local v205 = 0;
        local v206 = 1;
        local v207 = 1;
        local placedAt = p197.placedAt;

        if placedAt then
            local v208 = p199 - placedAt;

            if v208 < 0.15 then
                v205 = (1 - (v208 / 0.15) ^ 2) * 12 * PIXEL;
            elseif v208 < 0.35 then
                local v209 = (v208 - 0.15) / 0.19999999999999998;
                local v210 = math.sin(v209 * 3.141592653589793) * (1 - v209);
                v206 = 1 + 0.22 * v210;
                v207 = 1 - 0.18 * v210;
            else
                p197.placedAt = nil;
            end;
        end;

        if not p197.opened then
            local math_clamp_ret = math.clamp(1 - (p197.openAt - p198) / GhostConfig.JAR_OPEN_DELAY, 0, 1);

            if p197.tiltAt <= p199 then
                p197.tiltAt = p199 + 0.05;
                p197.tilt = Random_new_ret:NextNumber(-1, 1) * (math_clamp_ret * 8 + 2);
            end;

            placeBody(body, p197, Vector2_new_ret6, Random_new_ret:NextNumber(-1, 1) * math_clamp_ret * PIXEL, v205, v206, v207, p197.tilt);
            WorldSprites.Style(lid, 0, 1);

            return;
        end;

        local v211 = p198 - p197.openAt;
        local v212 = v211 >= 0.2 and 0 or math.sin(v211 / 0.2 * 3.141592653589793);
        placeBody(body, p197, Vector2_new_ret7, 0, v205, v206 * (v212 * 0.15 + 1), v207 * (1 - v212 * 0.12), math.sin(p198 * 30) * 3);

        if v211 >= 0.6 then
            WorldSprites.Style(lid, 0, 1);

            return;
        end;

        WorldSprites.Look(lid, u3, Vector2_new_ret9, Vector2_new_ret10);
        WorldSprites.Place(lid, p197.x + v211 * 24 * PIXEL, p197.y + u7 + v211 * 90 * PIXEL - 130 * PIXEL * v211 * v211, SIZE, Vector2_new_ret10.Y * PIXEL);
        WorldSprites.Style(lid, v211 * 720, v211 / 0.6);

        return;
    end;

    local v213 = p199 - (p197.caughtAt or p199);
    WorldSprites.Style(lid, 0, 1);

    if v213 < 0.3 or not p197.flies then
        local v214 = v213 >= 0.3 and 0 or math.sin(v213 / 0.3 * 3.141592653589793) * (1 - v213 / 0.3);
        local v215 = p197.flies and 1 or math.clamp((p197.filledUntil - p199) / 0.2, 0, 1);
        placeBody(body, p197, Vector2_new_ret8, 0, 0, (1 + 0.3 * v214) * v215, (1 - 0.25 * v214) * v215, 0);

        return;
    end;

    local math_clamp_ret = math.clamp((v213 - 0.3) / 0.45, 0, 1);
    local v216, v217 = ownerTarget(p197);

    if not (v216 and v217) then
        v216 = p197.endX or p197.x;
        v217 = p197.endY or p197.y;
    end;

    local v218 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v219 = p197.x + (v216 - p197.x) * v218;
    local v220 = p197.y + (v217 - p197.y) * v218 + math.sin(math_clamp_ret * 3.141592653589793) * 1.5 * TileConfig.TILE_SIZE_Y;
    local v221 = 1 - math_clamp_ret * 0.55;
    WorldSprites.Look(body, u3, Vector2_new_ret8, Vector2_new_ret);
    WorldSprites.Place(body, v219, v220, SIZE * v221, SIZE * v221);
    WorldSprites.Style(body, math.sin(math_clamp_ret * 3.141592653589793 * 2) * 20, 0);
    p197.endX = v219;
    p197.endY = v220;

    if p197.trailAt <= p199 then
        p197.trailAt = p199 + 0.05;
        local v222 = particle(Vector2_new_ret11, v219, v220, 0.35, 20 * PIXEL);
        v222.s0 = 1;
        v222.s1 = 0.2;
        v222.o0 = 0.9;
        v222.o1 = 0;

        if #u23 >= 160 then
            return;
        end;

        table.insert(u23, v222);
    end;
end;

local function drawNodes(p223: number, p224: number, p225: number, p226: number) -- Line: 767
    -- upvalues: TileConfig (copy), u24 (copy), WorldSprites (copy), u13 (copy), u4 (copy), u8 (copy), Vector2_new_ret (copy), u25 (ref), u26 (copy), PIXEL (copy), u5 (copy), Vector2_new_ret4 (copy), Vector2_new_ret5 (copy), Color3_fromRGB_ret3 (copy)
    local TILE_SIZE_X = TileConfig.TILE_SIZE_X;

    for _, v in ipairs(u24) do
        local v227 = v.untilT - p223;
        local v228;

        if v227 <= 0 then
            v228 = v.sprite;

            if v228 then
                WorldSprites.Release(v228);
            end;

            v.sprite = nil;
        else
            local y = v.y;

            if math.abs(v.x - p225) > 80 and true or math.abs(y - p226) > 50 then
                v228 = v.sprite;

                if v228 then
                    WorldSprites.Release(v228);
                end;

                v.sprite = nil;
            else
                if not v.sprite then
                    v.sprite = WorldSprites.Acquire(u13, p224 + 0.06, 2);
                end;

                local sprite = v.sprite;

                if sprite then
                    WorldSprites.Look(sprite, u4, u8[math.floor(p223 * 4) % 2 + 1], Vector2_new_ret);
                    WorldSprites.Place(sprite, v.x, v.y, TILE_SIZE_X, TILE_SIZE_X);
                    WorldSprites.Style(sprite, 0, v227 < 5 and math.floor(p223 * 6) % 2 == 0 and 0.7 or 0);
                end;
            end;
        end;
    end;

    local v229 = u25;

    if not v229 then
        for _, v in ipairs(u26) do
            if v then
                WorldSprites.Release(v);
            end;
        end;

        table.clear(u26);

        return;
    end;

    while #u26 < 5 do
        local v230 = WorldSprites.Acquire(u13, p224 + 0.07, 2);

        if not v230 then
            return;
        end;

        table.insert(u26, v230);
    end;

    local v231 = v229[1];
    local v232 = v229[2];
    local v233 = v229[3];
    local v234 = v229[4];
    local v235 = (v231 + v233) / 2;
    local v236 = (v232 + v234) / 2;
    local v237 = v233 - v231;
    local v238 = v234 - v232;
    local v239 = 4 * PIXEL;
    local v240 = math.sin(p223 * 4) * 0.1 + 0.25;

    for i, v in ipairs({
        {
            v235,
            v236,
            v237,
            v238,
            0.85
        },
        {
            v235,
            v234,
            v237,
            v239,
            v240
        },
        {
            v235,
            v232,
            v237,
            v239,
            v240
        },
        {
            v231,
            v236,
            v239,
            v238,
            v240
        },
        {
            v233,
            v236,
            v239,
            v238,
            v240
        }
    }) do
        local v241 = u26[i];
        WorldSprites.Look(v241, u5, Vector2_new_ret4, Vector2_new_ret5);
        WorldSprites.Tint(v241, Color3_fromRGB_ret3);
        WorldSprites.Place(v241, v[1], v[2], v[3], v[4]);
        WorldSprites.Style(v241, 0, v[5]);
    end;
end;

u76 = function() -- Line: 813, Name: step
    -- upvalues: u18 (copy), burst (copy), GameAudio (copy), planeZ (copy), WorldSprites (copy), u20 (ref), u19 (ref), u22 (copy), u24 (copy), u23 (copy), updateStepping (copy), u14 (copy), TileMath (copy), LocalPlayer (copy), GhostConfig (copy), Zombie (copy), WorldNames (copy), u15 (ref), u13 (copy), u11 (copy), u12 (copy), u10 (copy), drawNodes (copy), drawJar (copy), u17 (copy), drawGhost (copy), drawBusted (copy), stepFx (copy)
    local os_clock_ret = os.clock();

    for i, v in pairs(u18) do
        if v.filledUntil and v.filledUntil <= os_clock_ret then
            local v242 = v.endX or v.x;
            local v243 = v.endY or v.y;
            burst(v242, v243, 6, 60, 0.5);

            if v.flies then
                GameAudio.Play("JarPop", (Vector3.new(v242, v243, planeZ())));
            end;

            local v244 = u18[i];

            if v244 then
                local body = v244.body;

                if body then
                    WorldSprites.Release(body);
                end;

                local lid = v244.lid;

                if lid then
                    WorldSprites.Release(lid);
                end;

                v244.body = nil;
                v244.lid = nil;
                u18[i] = nil;
                u20 = u20 - 1;
            end;
        end;
    end;

    if u19 == 0 and (u20 == 0 and (#u22 == 0 and (#u24 == 0 and #u23 == 0))) then
        updateStepping();

        return;
    end;

    if not WorldSprites.Due(u14, os_clock_ret, WorldSprites.Interval()) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local X = workspace_CurrentCamera.CFrame.Position.X;
    local Y = workspace_CurrentCamera.CFrame.Position.Y;
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v245 = TileMath.PlaneZ();
    local Character = LocalPlayer.Character;
    local v246;

    if Character then
        v246 = GhostConfig.Sees(function(p247) -- Line: 503
            -- upvalues: Zombie (ref), Character (copy)
            return Zombie.Worn(Character, p247);
        end);
    else
        v246 = false;
    end;

    local v248 = v246 or WorldNames.IsGloomAttic(u15);
    WorldSprites.Fit(u13);
    WorldSprites.Fit(u11);
    WorldSprites.Fit(u12);
    WorldSprites.Fit(u10);
    drawNodes(ServerTimeNow, v245, X, Y);

    for _, v in pairs(u18) do
        drawJar(v, ServerTimeNow, os_clock_ret, v245 + 0.81, X, Y);
    end;

    for _, v in pairs(u17) do
        drawGhost(v, ServerTimeNow, os_clock_ret, v245 + 0.9, v248, X, Y);
    end;

    for i = #u22, 1, -1 do
        local v249;

        if drawBusted(u22[i], os_clock_ret, v245 + 0.9) then
            v249 = i;
        else
            table.remove(u22, i);
            v249 = i;
        end;
    end;

    stepFx(os_clock_ret, v245 + 0.86);

    for i = #u24, 1, -1 do
        local v250 = u24[i];
        local v251;

        if v250.untilT <= ServerTimeNow then
            GameAudio.Play("NodeOff", (Vector3.new(v250.x, v250.y, planeZ())));
            local sprite = v250.sprite;

            if sprite then
                WorldSprites.Release(sprite);
            end;

            table.remove(u24, i);
            v251 = i;
        else
            v251 = i;
        end;
    end;
end;

local u252 = nil;

local function worldChanged() -- Line: 860
    -- upvalues: LocalPlayer (copy), u15 (ref), u16 (ref), clearAll (copy), Ghosts (copy), u9 (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) ~= "string" then
        Character = nil;
    end;

    if Character == u15 then
        return;
    end;

    u15 = Character;
    u16 = false;
    clearAll();

    if not Character then
        return;
    end;

    Ghosts:FireServer("sync");

    for _, v in ipairs(u9) do
        task.delay(v, function() -- Line: 869
            -- upvalues: u15 (ref), Character (copy), u16 (ref), LocalPlayer (ref), Ghosts (ref)
            if u15 == Character and not u16 then
                local Character2 = LocalPlayer.Character;

                if Character2 then
                    Character2 = Character2:GetAttribute("WorldName");
                end;

                if typeof(Character2) ~= "string" then
                    Character2 = nil;
                end;

                if Character2 == Character then
                    Ghosts:FireServer("sync");
                end;
            end;
        end);
    end;
end;

LocalPlayer.CharacterAdded:Connect(function(p253: userdata) -- Line: 875, Name: watchCharacter
    -- upvalues: u252 (ref), worldChanged (copy)
    if u252 then
        u252:Disconnect();
    end;

    u252 = p253:GetAttributeChangedSignal("WorldName"):Connect(worldChanged);
    worldChanged();
end);

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;

    if u252 then
        u252:Disconnect();
    end;

    u252 = Character:GetAttributeChangedSignal("WorldName"):Connect(worldChanged);
    worldChanged();
end;