-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local CosmicFist = require(Shared.CosmicFist);
local NebulaPickaxe = require(Shared.NebulaPickaxe);
local CosmicFistFx = require(script.Parent.CosmicFistFx);
local NebulaPickaxeFx = require(script.Parent.NebulaPickaxeFx);
local ExscWingsFx = require(script.Parent.ExscWingsFx);
local BowFx = require(script.Parent.BowFx);
local HatFx = require(script.Parent.HatFx);
local FarPunch = require(Shared.FarPunch);
local GameAudio = require(Shared.GameAudio);
local ItemTint = require(Shared.ItemTint);
local NativePunchSprites = require(Shared.NativePunchSprites);
local PunchEffects = require(Shared.PunchEffects);
local RaymanFist = require(Shared.RaymanFist);
local TileConfig = require(Shared.TileConfig);
local TileMath = require(Shared.TileMath);
local WorldSprites = require(Shared.WorldSprites);
local Zombie = require(Shared.Zombie);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local u2 = AssetImages.Get("particles.png");
local u3 = AssetImages.Get("lkat_fx.png");
local Color3_new_ret = Color3.new(1, 1, 1);
local u4 = {};
local u5 = AssetImages.Get("fisticuffs.png");
local u6 = {};

local function sheetFor(p7: string?) -- Line: 32
    -- upvalues: u2 (copy), u6 (copy), AssetImages (copy)
    if not p7 then
        return u2;
    end;

    local v8 = u6[p7];

    if not v8 then
        v8 = AssetImages.Get(p7);
        u6[p7] = v8;
    end;

    return v8;
end;

local u9 = nil;
local u10 = {};
u10.__index = u10;
u10.PetMouths = setmetatable({}, {
    __mode = "k"
});

function u10.new() -- Line: 72
    -- upvalues: WorldSprites (copy), u10 (copy)
    local v11 = {
        scimitarFallback = false,
        layer = WorldSprites.Layer("PunchEffects"),
        clock = WorldSprites.Clock(),
        active = {},
        emitters = {},
        streams = {},
        slashes = {},
        raymans = {},
        random = Random.new(),
        scimitarFlip = setmetatable({}, {
            __mode = "k"
        })
    };

    return setmetatable(v11, u10);
end;

function u10.Clear(p12) -- Line: 77
    -- upvalues: WorldSprites (copy), Color3_new_ret (copy)
    for _, v in ipairs(p12.active) do
        WorldSprites.Tint(v.sprite, Color3_new_ret);
        WorldSprites.Release(v.sprite);

        if v.overlaySprite then
            WorldSprites.Tint(v.overlaySprite, Color3_new_ret);
            WorldSprites.Release(v.overlaySprite);
        end;
    end;

    for _, v in ipairs(p12.slashes) do
        WorldSprites.Release(v.sprite);
    end;

    for _, v in ipairs(p12.raymans) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(p12.active);
    table.clear(p12.emitters);
    table.clear(p12.streams);
    table.clear(p12.slashes);
    table.clear(p12.raymans);
end;

function u10.Destroy(p13) -- Line: 94
    -- upvalues: WorldSprites (copy)
    p13:Clear();
    WorldSprites.Clear(p13.layer);
end;

local function katanaSprite(p14: any, p15: vector, p16: boolean, p17: vector, p18: number, p19: number, p20: number, p21: number, p22: boolean, p23: string) -- Line: 100
    -- upvalues: WorldSprites (copy), Color3_new_ret (copy)
    local v24 = WorldSprites.Acquire(p14.layer, p15.Z);

    if not v24 then
        return;
    end;

    WorldSprites.Tint(v24, Color3_new_ret);
    local Look = WorldSprites.Look;
    local v25;

    if p16 or p22 then
        v25 = Vector2.new(112, 0);
    else
        v25 = Vector2.zero;
    end;

    local v26;

    if p16 then
        v26 = Vector2.new(8, 8);
    else
        v26 = Vector2.new(p22 and -112 or 112, 112);
    end;

    Look(v24, p23, v25, v26);
    table.insert(p14.slashes, {
        sprite = v24,
        ember = p16,
        origin = p15,
        velocity = p17,
        born = p18,
        life = p19,
        scale = p20,
        rotation = p21
    });
end;

function u10.SpawnKatana(p27: any, p28: vector, p29: vector, p30: number, p31: number, p32: string?) -- Line: 111
    -- upvalues: u3 (copy), u1 (copy), katanaSprite (copy)
    local v33 = p32 or u3;
    local v34 = p28 + Vector3.new(p31 * -7 * u1, -3 * u1, 0.3);
    local Vector3_new_ret = Vector3.new(p29.X - v34.X, p29.Y - v34.Y, 0);
    local v35;

    if Vector3_new_ret.Magnitude > 0.001 then
        local math_atan2_ret = math.atan2(-Vector3_new_ret.Y, Vector3_new_ret.X);
        v35 = math.deg(math_atan2_ret);
    else
        v35 = p31 < 0 and 180 or 0;
    end;

    local v36 = p31 < 0;
    local v37;

    if v36 then
        v37 = v35 - 180;
    else
        v37 = v35;
    end;

    katanaSprite(p27, v34, false, Vector3.new(0, 0, 0), p30, 0.3, 1, v37, v36, v33);

    for i = 1, 12 do
        local v38 = p27.random:NextNumber(0, 120);
        local math_rad_ret = math.rad(v35 + v38 * (v36 and 1 or -1));
        local math_cos_ret = math.cos(math_rad_ret);
        local v39 = -math.sin(math_rad_ret);
        local Vector3_new_ret2 = Vector3.new(math_cos_ret, v39, 0);
        local v40 = p27.random:NextNumber(30, 54);
        local v41 = Vector3_new_ret2 * p27.random:NextNumber(6, 22);
        local v42 = p27.random:NextNumber(-6, 6);
        local v43 = p27.random:NextNumber(-4, 10);
        local v44 = v41 + Vector3.new(v42, v43, 0);
        katanaSprite(p27, v34 + Vector3_new_ret2 * v40 * u1, true, v44 * u1, p30 + p27.random:NextNumber(0, 0.08), p27.random:NextNumber(0.35, 0.65), p27.random:NextNumber(0.5, 1.1), 0, false, v33);
        local _ = i;
    end;
end;

function u10.StepKatana(p45: any, p46: number) -- Line: 132
    -- upvalues: WorldSprites (copy), u1 (copy)
    for i = #p45.slashes, 1, -1 do
        local v47 = p45.slashes[i];
        local v48 = p46 - v47.born;
        local v49;

        if v47.life <= v48 then
            WorldSprites.Release(v47.sprite);
            table.remove(p45.slashes, i);
            v49 = i;
        elseif v48 < 0 then
            v49 = i;
        else
            local v50 = v48 / v47.life;

            if v47.ember then
                local v51 = v47.origin + v47.velocity * v48;
                local v52 = 8 * v47.scale * (1 - 0.6 * v50) * u1;
                WorldSprites.Place(v47.sprite, v51.X, v51.Y, v52, v52);
                WorldSprites.Style(v47.sprite, 0, (math.clamp((v50 - 0.5) * 2, 0, 1)));
                v49 = i;
            else
                local v53 = (math.min(v50 * 3, 1) * 0.12 + 0.92) * 112 * u1;
                WorldSprites.Place(v47.sprite, v47.origin.X, v47.origin.Y, v53, v53);
                WorldSprites.Style(v47.sprite, v47.rotation, v48 < 0.08 and 0 or math.clamp((v48 - 0.08) / (v47.life - 0.08), 0, 1));
                v49 = i;
            end;
        end;
    end;
end;

local FLY_TIME = RaymanFist.FLY_TIME;

function u10.SpawnRayman(p54: any, p55: vector, p56: vector, p57: number, p58: number, p59: boolean) -- Line: 159
    -- upvalues: TileMath (copy), FarPunch (copy), RaymanFist (copy), u1 (copy), WorldSprites (copy), Color3_new_ret (copy), FLY_TIME (copy)
    local v60 = p55.Z + 0.3;
    local v61, v62 = TileMath.WorldToGrid(p56);
    local v63 = FarPunch.Extra(p55, v61, v62, FarPunch.ITEMS[RaymanFist.ITEM] or 3, p58);
    local v64 = v63[#v63];
    local v65;

    if v64 then
        v65 = TileMath.GridToWorld(v64.X, v64.Y, nil, v60);
    else
        v65 = Vector3.new(p56.X, p56.Y, v60);
    end;

    local Vector3_new_ret = Vector3.new(p55.X + p58 * 4 * u1, p55.Y + 2 * u1, v60);
    local Vector3_new_ret2 = Vector3.new(v65.X - Vector3_new_ret.X, v65.Y - Vector3_new_ret.Y, 0);
    local v66;

    if Vector3_new_ret2.Magnitude > 0.001 then
        local math_atan2_ret = math.atan2(-Vector3_new_ret2.Y, Vector3_new_ret2.X);
        v66 = math.deg(math_atan2_ret);
    else
        v66 = p58 < 0 and 180 or 0;
    end;

    local v67;

    if Vector3_new_ret2.X < -0.001 then
        v67 = true;
    elseif math.abs(Vector3_new_ret2.X) <= 0.001 then
        v67 = p58 < 0;
    else
        v67 = false;
    end;

    local v68 = WorldSprites.Acquire(p54.layer, v60);

    if v68 then
        WorldSprites.Tint(v68, Color3_new_ret);
        local raymans = p54.raymans;
        local v69 = {
            sprite = v68,
            gold = p59,
            origin = Vector3_new_ret,
            target = v65,
            born = p57,
            life = FLY_TIME
        };

        if v67 then
            v66 = v66 - 180;
        end;

        v69.rotation = v66;
        v69.flip = v67;
        table.insert(raymans, v69);
    end;
end;

function u10.StepRayman(p70: any, p71: number) -- Line: 185
    -- upvalues: WorldSprites (copy), u5 (copy), u1 (copy)
    for i = #p70.raymans, 1, -1 do
        local v72 = p70.raymans[i];
        local v73 = p71 - v72.born;
        local v74;

        if v72.life <= v73 then
            WorldSprites.Release(v72.sprite);
            table.remove(p70.raymans, i);
            v74 = i;
        elseif v73 < 0 then
            v74 = i;
        else
            local v75 = v73 / v72.life;
            local v76 = v72.gold and 64 or 0;

            if v72.flip then
                v76 = v76 + 64;
            end;

            WorldSprites.Look(v72.sprite, u5, Vector2.new(v76, 0), Vector2.new(v72.flip and -64 or 64, 32));
            local v77 = v72.origin:Lerp(v72.target, v75);
            local v78 = 1 + 0.5 * v75;
            WorldSprites.Place(v72.sprite, v77.X, v77.Y, 64 * v78 * u1, 32 * v78 * u1);
            WorldSprites.Style(v72.sprite, v72.rotation, (math.clamp(v75 <= 0.8 and 0 or (v75 - 0.8) / 0.2, 0, 1)));
            v74 = i;
        end;
    end;
end;

local function unit(p79: vector, p80: vector) -- Line: 209
    -- upvalues: u1 (copy)
    local Vector3_new_ret = Vector3.new(p80.X - p79.X, p80.Y - p79.Y, 0);

    return Vector3_new_ret.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit, Vector3_new_ret.Magnitude / u1;
end;

local function px(p81, p82: number) -- Line: 214
    -- upvalues: u1 (copy)
    return Vector3.new(p81.X * p82, -p81.Y, 0) * u1;
end;

function u10.Add(p83: any, p84: number, p85: vector, p86: vector, p87: number, p88: number?, p89: number?, p90: number?, p91: boolean?, p92: number?) -- Line: 218
    -- upvalues: NativePunchSprites (copy), u1 (copy), WorldSprites (copy), Color3_new_ret (copy)
    if #p83.active >= 256 then
        return;
    end;

    local v93 = NativePunchSprites.Types[p84];

    if not v93 then
        return;
    end;

    local Vector3_new_ret = Vector3.new(p86.X - p85.X, p86.Y - p85.Y, 0);
    local v94 = Vector3_new_ret.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
    local v95 = Vector3_new_ret.Magnitude / u1;
    local v96;

    if p88 then
        v96 = p88;
    else
        local math_atan2_ret = math.atan2(-v94.Y, v94.X);
        v96 = math.deg(math_atan2_ret);
    end;

    if p88 then
        local math_rad_ret = math.rad(v96);
        local math_cos_ret = math.cos(math_rad_ret);
        local math_rad_ret2 = math.rad(v96);
        local v97 = -math.sin(math_rad_ret2);
        v94 = Vector3.new(math_cos_ret, v97, 0);
    end;

    local v98 = WorldSprites.Acquire(p83.layer, p85.Z);

    if not v98 then
        return;
    end;

    WorldSprites.Tint(v98, Color3_new_ret);
    local life = v93.life;
    local v99 = v93.travel or v93.life;
    local v100;

    if v93.home then
        v99 = math.max(0.15, v95 / v93.home);
        life = v99 + (v93.arrive and 0.4 or 0);
        local v101 = v93.homeUp and Vector3.new(0, 1, 0) or Vector3.new(-v94.Y, v94.X, 0) * (p83.random:NextInteger(0, 1) == 0 and -1 or 1);
        v100 = p85 + (v94 * 0.3 + v101 * 0.6) * v95 * u1;
    else
        v100 = nil;
    end;

    if v93.fromTarget then
        p85 = p85 + v94 * v95 * u1;
    end;

    local randomScale = v93.randomScale;
    local active = p83.active;
    local v102 = {
        nextTrail = 0,
        sprite = v98,
        kind = p84,
        spec = v93,
        origin = p85,
        direction = v94,
        distance = v95,
        angle = v96
    };

    if not p89 then
        if v93.randomRotation then
            p89 = p83.random:NextNumber(0, 360);
        else
            p89 = v93.fixedRotation or v96 + (v93.rotationOffset or 0);
        end;
    end;

    v102.rotation = p89;
    v102.born = p87;
    local v103;

    if randomScale then
        v103 = p83.random:NextNumber(randomScale[1], randomScale[2]);
    else
        v103 = v93.scale or 1;
    end;

    v102.scale = v103;

    if p91 == nil then
        if v93.flipX == true then
            p91 = true;
        elseif v93.randomFlip == true then
            p91 = p83.random:NextInteger(0, 1) == 1;
        else
            p91 = false;
        end;
    end;

    v102.flip = p91;
    v102.flipY = v93.flipY == true;
    v102.column = not v93.columns and 0 or p83.random:NextInteger(0, v93.columns - 1);
    v102.speed = p92 or (v93.fixedSpeed or (p90 or v95) * (v93.speed or 0));
    v102.travel = v99;
    v102.life = life;
    v102.control = v100;
    local v104;

    if v100 then
        v104 = Vector3.new(p86.X, p86.Y, p85.Z);
    else
        v104 = nil;
    end;

    v102.target = v104;
    table.insert(active, v102);
end;

local function effectOrigins(p105: any, p106: any, p107: vector, p108: vector, p109: number, p110: userdata?) -- Line: 255
    -- upvalues: u10 (copy), u1 (copy)
    local v111 = {};
    local origin = p106.origin;

    if origin == "mouth" then
        local v112;

        if p110 then
            v112 = u10.PetMouths[p110];
        else
            v112 = nil;
        end;

        if v112 and os.clock() - v112.at < 0.5 then
            local v113 = p108.X >= v112.center.X and 1 or -1;
            local Vector3_new_ret = Vector3.new(v112.center.X, v112.center.Y, p107.Z);
            local v114 = v112.mouth + (p106.offset or Vector2.zero);
            local v115 = Vector3_new_ret + Vector3.new(v114.X * v113, -v114.Y, 0) * u1;
            table.insert(v111, v115);
        else
            origin = "muzzle";
        end;
    end;

    if origin == "muzzle" then
        local Vector2_new_ret = Vector2.new(-7, 2);
        local v116 = p107 + Vector3.new(Vector2_new_ret.X * p109, -Vector2_new_ret.Y, 0) * u1;
        local Vector3_new_ret = Vector3.new(p108.X - v116.X, p108.Y - v116.Y, 0);
        local v117 = Vector3_new_ret.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
        local _ = Vector3_new_ret.Magnitude / u1;
        local v118 = Vector3.new(-v117.Y, v117.X, 0) * p109;
        table.insert(v111, v116 + (v117 * (p106.forward or 16) + v118 * (p106.side or 4)) * u1);
    elseif origin == "eye" then
        local Vector2_new_ret = Vector2.new(8, -10);
        local v119 = p107 + Vector3.new(Vector2_new_ret.X * p109, -Vector2_new_ret.Y, 0) * u1;
        table.insert(v111, v119);
    elseif origin == "eyeMid" then
        local Vector2_new_ret = Vector2.new(0, -10);
        local v120 = p107 + Vector3.new(Vector2_new_ret.X * p109, -Vector2_new_ret.Y, 0) * u1;
        table.insert(v111, v120);
    elseif origin == "base" then
        local Vector2_new_ret = Vector2.new(-7, 2);
        local v121 = p107 + Vector3.new(Vector2_new_ret.X * p109, -Vector2_new_ret.Y, 0) * u1;
        table.insert(v111, v121);
    elseif origin == "root" then
        for _, v in ipairs(p106.origins or { p106.offset or Vector2.zero }) do
            local v122 = p107 + Vector3.new(v.X * p109, -v.Y, 0) * u1;

            if p106.forward then
                local Vector3_new_ret = Vector3.new(p108.X - v122.X, p108.Y - v122.Y, 0);
                local _ = Vector3_new_ret.Magnitude / u1;
                v122 = v122 + (Vector3_new_ret.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit) * p106.forward * u1;
            end;

            table.insert(v111, v122);
        end;
    end;

    local jitter = p106.jitter;

    if jitter then
        for i, v in ipairs(v111) do
            local Vector2_new_ret = Vector2.new(p105.random:NextNumber(jitter[1], jitter[2]), p105.random:NextNumber(jitter[3], jitter[4]));
            v111[i] = v + Vector3.new(Vector2_new_ret.X * 1, -Vector2_new_ret.Y, 0) * u1;
        end;
    end;

    return v111;
end;

local function variantKind(p123: any, p124: any, p125: userdata?) -- Line: 298
    -- upvalues: PunchEffects (copy)
    if not (p124.variants and p125) then
        return nil;
    end;

    for _, v in ipairs(p124.variants) do
        if PunchEffects.Wears(p125, v.item) then
            local kind = v.kind;

            if typeof(kind) == "table" then
                return kind[p123.random:NextInteger(1, #kind)];
            end;

            return kind;
        end;
    end;

    return nil;
end;

function u10.EmitEffect(p126: any, p127: any, p128: vector, p129: vector, p130: number, p131: number, p132: userdata?, p133: number?) -- Line: 309
    -- upvalues: effectOrigins (copy), PunchEffects (copy), u1 (copy), GameAudio (copy)
    local v134 = effectOrigins(p126, p127, p128, p129, p131, p132);

    for _, v in ipairs(v134) do
        local v135 = v;

        for i, v2 in ipairs(p127.parts) do
            local v136, v137, v138, v139, v140, v141, v142, v143, v144, v145, v146, v147, v148, v149, v150, v151, v152, v153, v154, v155, v156, v157, v158, v159, v160, v161, v162, v163, v164, v165, v166, v167, v168, v169;

            if v2.items then
                if p132 then
                    v136 = i;
                    v137 = v2;
                    local v170 = false;

                    for i2 in v2.items do
                        if PunchEffects.Wears(p132, i2) then
                            v170 = true;
                            break;
                        end;
                    end;

                    if v170 then
                        if not v137.chance or p126.random:NextNumber() < v137.chance then
                            v138 = v136 == 1 and p133 and p133 or v137.kind;

                            for i2 = 1, v137.count or 1 do
                                if v137.at == "target" then
                                    v139 = v137.spreadPx or 4;
                                    v140 = Vector2.new(p126.random:NextNumber(-v139, v139), p126.random:NextNumber(-v139, v139));
                                    v141 = p129 + Vector3.new(v140.X * 1, -v140.Y, 0) * u1;
                                    v142 = p126.random:NextNumber(0, 360);

                                    if v137.size then
                                        v143 = math.rad(v142);
                                        v144 = math.cos(v143);
                                        v145 = -math.sin(v143);
                                        v146 = Vector3.new(v144, v145, 0);
                                        v147 = v137.size * 0.5 * u1;
                                        p126:Add(v138, v141 - v146 * v147, v141 + v146 * v147, p130, v142);
                                        v148 = i2;
                                    else
                                        p126:Add(v138, v141, v141, p130, v142);
                                        v148 = i2;
                                    end;
                                else
                                    v149 = v137.aimJitter;

                                    if v149 then
                                        v150 = Vector2.new(p126.random:NextNumber(-v149, v149), p126.random:NextNumber(-v149, v149));
                                        v151 = p129 + Vector3.new(v150.X * 1, -v150.Y, 0) * u1;
                                    else
                                        v151 = p129;
                                    end;

                                    if v137.forward then
                                        v152 = Vector3.new(v151.X - v135.X, v151.Y - v135.Y, 0);
                                        v153 = v152.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v152.Unit;
                                        v154 = v152.Magnitude / u1;
                                        v155 = v135 + v153 * v137.forward * u1;
                                    else
                                        v155 = v135;
                                    end;

                                    if v137.scatter then
                                        v156 = Vector2.new(p126.random:NextNumber(-v137.scatter, v137.scatter), p126.random:NextNumber(-v137.scatter, v137.scatter));
                                        v155 = v155 + Vector3.new(v156.X * 1, -v156.Y, 0) * u1;
                                    end;

                                    if v137.along then
                                        v157 = p126.random:NextNumber(0, 1);
                                        v158 = v155:Lerp(v151, v157);
                                        v159 = Vector2.new(p126.random:NextNumber(-3, 3), p126.random:NextNumber(-3, 3));
                                        p126:Add(v138, v158 + Vector3.new(v159.X * 1, -v159.Y, 0) * u1, v151, p130, nil, nil, (1 - v157) * v137.along);
                                        v148 = i2;
                                    elseif v137.spread or v137.reach then
                                        v160 = Vector3.new(v151.X - v155.X, v151.Y - v155.Y, 0);
                                        v161 = v160.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v160.Unit;
                                        v162 = v160.Magnitude / u1;
                                        v163 = math.atan2(-v161.Y, v161.X);
                                        v164 = math.deg(v163) + p126.random:NextNumber(-(v137.spread or 0), v137.spread or 0);
                                        v165 = v162 + p126.random:NextNumber(-(v137.reach or 0), v137.reach or 0);
                                        v166 = math.max(0, v165);
                                        v167 = math.rad(v164);
                                        v168 = math.cos(v167);
                                        v169 = -math.sin(v167);
                                        p126:Add(v138, v155, v155 + Vector3.new(v168, v169, 0) * v166 * u1, p130, v164);
                                        v148 = i2;
                                    else
                                        p126:Add(v138, v155, v151, p130);
                                        v148 = i2;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            else
                v136 = i;
                v137 = v2;

                if not v137.chance or p126.random:NextNumber() < v137.chance then
                    v138 = v136 == 1 and p133 and p133 or v137.kind;

                    for i2 = 1, v137.count or 1 do
                        if v137.at == "target" then
                            v139 = v137.spreadPx or 4;
                            v140 = Vector2.new(p126.random:NextNumber(-v139, v139), p126.random:NextNumber(-v139, v139));
                            v141 = p129 + Vector3.new(v140.X * 1, -v140.Y, 0) * u1;
                            v142 = p126.random:NextNumber(0, 360);

                            if v137.size then
                                v143 = math.rad(v142);
                                v144 = math.cos(v143);
                                v145 = -math.sin(v143);
                                v146 = Vector3.new(v144, v145, 0);
                                v147 = v137.size * 0.5 * u1;
                                p126:Add(v138, v141 - v146 * v147, v141 + v146 * v147, p130, v142);
                                v148 = i2;
                            else
                                p126:Add(v138, v141, v141, p130, v142);
                                v148 = i2;
                            end;
                        else
                            v149 = v137.aimJitter;

                            if v149 then
                                v150 = Vector2.new(p126.random:NextNumber(-v149, v149), p126.random:NextNumber(-v149, v149));
                                v151 = p129 + Vector3.new(v150.X * 1, -v150.Y, 0) * u1;
                            else
                                v151 = p129;
                            end;

                            if v137.forward then
                                v152 = Vector3.new(v151.X - v135.X, v151.Y - v135.Y, 0);
                                v153 = v152.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v152.Unit;
                                v154 = v152.Magnitude / u1;
                                v155 = v135 + v153 * v137.forward * u1;
                            else
                                v155 = v135;
                            end;

                            if v137.scatter then
                                v156 = Vector2.new(p126.random:NextNumber(-v137.scatter, v137.scatter), p126.random:NextNumber(-v137.scatter, v137.scatter));
                                v155 = v155 + Vector3.new(v156.X * 1, -v156.Y, 0) * u1;
                            end;

                            if v137.along then
                                v157 = p126.random:NextNumber(0, 1);
                                v158 = v155:Lerp(v151, v157);
                                v159 = Vector2.new(p126.random:NextNumber(-3, 3), p126.random:NextNumber(-3, 3));
                                p126:Add(v138, v158 + Vector3.new(v159.X * 1, -v159.Y, 0) * u1, v151, p130, nil, nil, (1 - v157) * v137.along);
                                v148 = i2;
                            elseif v137.spread or v137.reach then
                                v160 = Vector3.new(v151.X - v155.X, v151.Y - v155.Y, 0);
                                v161 = v160.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v160.Unit;
                                v162 = v160.Magnitude / u1;
                                v163 = math.atan2(-v161.Y, v161.X);
                                v164 = math.deg(v163) + p126.random:NextNumber(-(v137.spread or 0), v137.spread or 0);
                                v165 = v162 + p126.random:NextNumber(-(v137.reach or 0), v137.reach or 0);
                                v166 = math.max(0, v165);
                                v167 = math.rad(v164);
                                v168 = math.cos(v167);
                                v169 = -math.sin(v167);
                                p126:Add(v138, v155, v155 + Vector3.new(v168, v169, 0) * v166 * u1, p130, v164);
                                v148 = i2;
                            else
                                p126:Add(v138, v155, v151, p130);
                                v148 = i2;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if p127.sound and (os.clock() - p130 < 0.05 and v134[1]) then
        GameAudio.Play(p127.sound, v134[1]);
    end;
end;

function u10.Spawn(p171: any, p172: number, p173: vector, p174: vector, p175: number, p176: number?, p177: userdata?) -- Line: 371
    -- upvalues: PunchEffects (copy), NativePunchSprites (copy), u1 (copy), CosmicFist (copy), CosmicFistFx (copy), NebulaPickaxe (copy), NebulaPickaxeFx (copy), RaymanFist (copy), BowFx (copy), HatFx (copy), u10 (copy), variantKind (copy), Zombie (copy), u4 (copy)
    local v178 = p176 or (p174.X < p173.X and -1 or 1);

    if p177 and (p172 ~= 18 and PunchEffects.Wears(p177, NativePunchSprites.WING_RAZORS.item)) then
        local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
        local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);

        for _, v in ipairs(NativePunchSprites.WING_RAZORS.offsets) do
            p171:Add(NativePunchSprites.WING_RAZORS.kind, Vector3_new_ret + Vector3.new(v.X * 1, -v.Y, 0) * u1, Vector3_new_ret2, p175);
        end;
    end;

    if p172 == CosmicFist.PUNCH then
        CosmicFistFx.Punch(p173, p174, p175, v178);

        return;
    end;

    if p172 == CosmicFist.SLAM then
        CosmicFistFx.Slam(p173, p174, p175, v178, p177);

        return;
    end;

    if p172 == NebulaPickaxe.PUNCH or p172 == NebulaPickaxe.SLAM then
        NebulaPickaxeFx.Punch(p173, p174, p175, v178, p177, p172 == NebulaPickaxe.SLAM);

        return;
    end;

    if p172 == RaymanFist.PUNCH_WHITE or p172 == RaymanFist.PUNCH_GOLD then
        p171:SpawnRayman(p173, p174, p175, v178, p172 == RaymanFist.PUNCH_GOLD);

        return;
    end;

    if p172 == RaymanFist.BOW_ARROW or p172 == RaymanFist.BOW_FULL then
        BowFx.Shoot(p173, p174, p175, v178, p172 == RaymanFist.BOW_FULL, p177);

        return;
    end;

    if p172 == HatFx.PUNCH then
        HatFx.Throw(p173, p174, p175, v178, p177);

        return;
    end;

    local v179 = NativePunchSprites.Effects[p172];

    if v179 then
        if p172 == 21 and p177 then
            local v180 = u10.PetMouths[p177];

            if v180 and v180.legendary then
                return;
            end;
        end;

        if #v179.parts == 0 then
            return;
        end;

        local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
        local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);
        local v181 = variantKind(p171, v179, p177);

        if v179.stream then
            table.insert(p171.streams, {
                next = 0,
                effect = v179,
                root = Vector3_new_ret,
                target = Vector3_new_ret2,
                born = p175,
                facing = v178,
                character = p177,
                variant = v181
            });

            return;
        end;

        p171:EmitEffect(v179, Vector3_new_ret, Vector3_new_ret2, p175, v178, p177, v181);

        return;
    end;

    local v182 = NativePunchSprites.Punches[p172];

    if not v182 then
        return;
    end;

    if p172 == 43 then
        local v183 = Zombie.Worn(p177, "HandId");
        local v184;

        if typeof(v183) == "number" then
            v184 = u4[v183];
        else
            v184 = nil;
        end;

        p171:SpawnKatana(p173, p174, p175, v178, v184);

        return;
    end;

    if p172 == 237 then
        local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
        local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);
        local Vector2_new_ret = Vector2.new(-7, 2);
        local v185 = Vector3_new_ret + Vector3.new(Vector2_new_ret.X * v178, -Vector2_new_ret.Y, 0) * u1;
        local v186;

        if p177 then
            v186 = p171.scimitarFlip[p177] == true;
        else
            v186 = p171.scimitarFallback;
        end;

        if p177 then
            p171.scimitarFlip[p177] = not v186;
        else
            p171.scimitarFallback = not v186;
        end;

        p171:Add(v186 and 12891 or 1289, v185, Vector3_new_ret2, p175);

        for i = 1, 8 do
            local Vector2_new_ret2 = Vector2.new(p171.random:NextNumber(-8, 8), p171.random:NextNumber(-8, 8));
            local v187 = Vector3.new(Vector2_new_ret2.X * 1, -Vector2_new_ret2.Y, 0) * u1;
            local v188 = p171.random:NextNumber(30, 330);
            local v189 = p171.random:NextNumber(80, 200);
            p171:Add(1290, v185 + v187, v185 + v187, p175, v188, 0, nil, nil, v189);
            local _ = i;
        end;

        return;
    end;

    if p172 == 238 then
        local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
        local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);
        local Vector2_new_ret = Vector2.new(27, -16);
        local v190 = Vector3_new_ret + Vector3.new(Vector2_new_ret.X * v178, -Vector2_new_ret.Y, 0) * u1;
        local Vector2_new_ret2 = Vector2.new(12, -21);
        local v191 = Vector3_new_ret + Vector3.new(Vector2_new_ret2.X * v178, -Vector2_new_ret2.Y, 0) * u1;
        p171:Add(155021, v190, v190, p175, 0, 0, nil, v178 < 0);
        p171:Add(155020, v191, Vector3_new_ret2, p175);

        return;
    end;

    if p172 == 248 then
        local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
        local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);
        local v192;

        if p177 == nil then
            v192 = false;
        else
            v192 = Zombie.Worn(p177, "ChestId") == 13398;
        end;

        local Vector2_new_ret = Vector2.new(0, 2);
        p171:Add(v192 and 16161 or 16160, Vector3_new_ret + Vector3.new(Vector2_new_ret.X * v178, -Vector2_new_ret.Y, 0) * u1, Vector3_new_ret2, p175);
        local v193 = v192 and 16171 or 16170;

        for i = 1, 8 do
            local Vector2_new_ret2 = Vector2.new(p171.random:NextNumber(-8, 8), p171.random:NextNumber(-8, 8));
            local v194 = Vector3.new(Vector2_new_ret2.X * 1, -Vector2_new_ret2.Y, 0) * u1;
            local v195 = p171.random:NextNumber(30, 330);
            local v196 = p171.random:NextNumber(80, 200);
            p171:Add(v193, Vector3_new_ret2 + v194, Vector3_new_ret2 + v194, p175 + 0.12, v195, nil, nil, nil, v196);
            local _ = i;
        end;

        return;
    end;

    local Vector3_new_ret = Vector3.new(p173.X, p173.Y, p173.Z + 0.3);
    local Vector3_new_ret2 = Vector3.new(p174.X, p174.Y, Vector3_new_ret.Z);

    if p172 == 17 or (p172 == 19 or (p172 == 28 or (p172 == 33 or p172 == 36))) then
        table.insert(p171.emitters, {
            next = 0,
            id = p172,
            root = Vector3_new_ret,
            target = Vector3_new_ret2,
            born = p175,
            facing = v178
        });

        return;
    end;

    local v197 = nil;
    local v198;

    if (p172 == 1 or p172 == 10) and true or p172 == 22 then
        v198 = Vector3_new_ret + Vector3.new((p172 == 22 and 0 or 8 * v178) * u1, 10 * u1, 0);
    else
        v198 = Vector3_new_ret + Vector3.new(-7 * v178 * u1, -2 * u1, 0);

        if p172 == 3 or (p172 == 5 or (p172 == 8 or (p172 == 9 or (p172 == 29 or (p172 == 30 or p172 == 239))))) then
            local Vector3_new_ret3 = Vector3.new(Vector3_new_ret2.X - v198.X, Vector3_new_ret2.Y - v198.Y, 0);
            local v199 = Vector3_new_ret3.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret3.Unit;
            local _ = Vector3_new_ret3.Magnitude / u1;
            local math_atan2_ret = math.atan2(-v199.Y, v199.X);
            v197 = math.deg(math_atan2_ret);
            v198 = v198 + (v199 * ((p172 == 5 or p172 == 9) and 18 or 16) + Vector3.new(-v199.Y, v199.X, 0) * ((p172 == 5 or p172 == 9) and 2 or 4) * v178) * u1;
        end;
    end;

    if p172 == 34 then
        v198 = Vector3_new_ret + Vector3.new(9 * v178 * u1, -8 * u1, 0);
    end;

    if p172 == 10 or p172 == 22 then
        local v200 = p171.random:NextNumber(-6, 6);
        local v201 = p171.random:NextNumber(-6, 6);
        Vector3_new_ret2 = Vector3_new_ret2 + Vector3.new(v200, v201, 0) * u1;
    end;

    for _, v in ipairs(v182) do
        if p172 == 5 and v == 30 then
            local v202 = p171.random:NextNumber(-4, 4);
            local v203 = p171.random:NextNumber(-4, 4);
            local v204 = Vector3.new(v202, v203, 0) * u1;
            local v205 = (v197 or 0) + p171.random:NextNumber(-15, 15);
            local math_rad_ret = math.rad(v205);
            local math_cos_ret = math.cos(math_rad_ret);
            local math_rad_ret2 = math.rad(v205);
            local v206 = -math.sin(math_rad_ret2);
            local Vector3_new_ret3 = Vector3.new(math_cos_ret, v206, 0);
            local Vector3_new_ret4 = Vector3.new(Vector3_new_ret2.X - v198.X, Vector3_new_ret2.Y - v198.Y, 0);

            if Vector3_new_ret4.Magnitude > 0.0001 then
                local _ = Vector3_new_ret4.Unit;
            end;

            local v207 = Vector3_new_ret4.Magnitude / u1 + p171.random:NextNumber(-10, 10);
            p171:Add(v, v198 + v204, v198 + v204 + Vector3_new_ret3 * math.max(0, v207) * u1, p175, v205);
        else
            p171:Add(v, v198, Vector3_new_ret2, p175, p172 == 34 and v == 16 and (v178 < 0 and 180 or 0) or v197);
        end;
    end;

    if p172 == 10 or p172 == 22 then
        for i = 1, 5 do
            local v208 = p171.random:NextNumber(-4, 4);
            local v209 = p171.random:NextNumber(-4, 4);
            local v210 = Vector3_new_ret2 + Vector3.new(v208, v209, 0) * u1;
            p171:Add(53, v210, v210, p175, p171.random:NextNumber(0, 360));
            local _ = i;
        end;
    end;
end;

function u10.Emit(p211: any, p212: table, p213: number) -- Line: 519
    -- upvalues: u1 (copy)
    local root = p212.root;
    local target = p212.target;
    local id = p212.id;
    local facing = p212.facing;
    local v214 = root + Vector3.new(facing * -7, -2, 0) * u1;
    local Vector3_new_ret = Vector3.new(target.X - v214.X, target.Y - v214.Y, 0);
    local v215 = Vector3_new_ret.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
    local _ = Vector3_new_ret.Magnitude / u1;
    local v216 = Vector3.new(-v215.Y, v215.X, 0) * facing;
    local math_atan2_ret = math.atan2(-v215.Y, v215.X);
    local math_deg_ret = math.deg(math_atan2_ret);

    if id == 36 then
        local v217 = -10 + p211.random:NextNumber(-24, 24);
        local v218 = 14 - p211.random:NextNumber(-40, 8);
        p211:Add(122, root + Vector3.new(v217, v218, 0) * u1, target, p213);

        return;
    end;

    if id == 17 then
        local v219 = v214 + (v215 * 16 - v216 * 8) * u1;
        p211:Add(71, v219, target, p213);
        p211:Add(71, v219, v219:Lerp(target, 0.75), p213);

        return;
    end;

    local v220 = v214 + (v215 * (id == 33 and 2 or 16) + v216 * (id == 33 and 10 or 4)) * u1;
    p211:Add(id == 19 and 43 or (id == 28 and 55 or 57), v220, target, p213, math_deg_ret);

    if id == 33 and p211.random:NextInteger(0, 2) == 0 then
        p211:Add(120, v220, v220, p213, p211.random:NextNumber(0, 360));
    end;
end;

function u10.Step(p221: any, p222: number) -- Line: 538
    -- upvalues: CosmicFistFx (copy), NebulaPickaxeFx (copy), ExscWingsFx (copy), WorldSprites (copy), NativePunchSprites (copy), Color3_new_ret (copy), u1 (copy), u9 (ref), Shared (copy), AssetImages (copy), ItemTint (copy), u2 (copy), u6 (copy)
    CosmicFistFx.Step(p222);
    NebulaPickaxeFx.Step(p222);
    ExscWingsFx.Step(p222);

    if #p221.active == 0 and (#p221.slashes == 0 and (#p221.raymans == 0 and (#p221.emitters == 0 and #p221.streams == 0))) then
        return;
    end;

    if not WorldSprites.Due(p221.clock, os.clock(), WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(p221.layer);
    p221:StepKatana(p222);
    p221:StepRayman(p222);

    for i = #p221.emitters, 1, -1 do
        local v223 = p221.emitters[i];
        local v224 = p222 - v223.born;
        local v225;

        if v223.id == 36 then
            if v224 >= 0 and v224 < 0.2 then
                p221:Emit(v223, p222);
                v225 = i;
            else
                v225 = i;
            end;
        else
            v225 = i;

            while v223.next <= math.min(v224, 0.199) do
                p221:Emit(v223, v223.born + v223.next);
                v223.next = v223.next + 0.02;
            end;
        end;

        if v224 >= 0.2 then
            table.remove(p221.emitters, v225);
        end;
    end;

    for i = #p221.streams, 1, -1 do
        local v226 = p221.streams[i];
        local stream = v226.effect.stream;
        local v227 = i;

        while v226.next < stream.window and v226.next <= p222 - v226.born do
            p221:EmitEffect(v226.effect, v226.root, v226.target, v226.born + v226.next, v226.facing, v226.character, v226.variant);
            v226.next = v226.next + stream.interval;
        end;

        if v226.next >= stream.window then
            table.remove(p221.streams, v227);
        end;
    end;

    for i = #p221.active, 1, -1 do
        local v228 = p221.active[i];
        local spec = v228.spec;
        local v229;

        if p222 < v228.born then
            v229 = i;
        else
            local v230 = p222 - v228.born;

            if v228.life <= v230 then
                local v231;

                if v228.kind == 89 then
                    v231 = v230 < spec.life + NativePunchSprites.Types[87].life;
                else
                    v231 = false;
                end;

                WorldSprites.Tint(v228.sprite, Color3_new_ret);
                WorldSprites.Release(v228.sprite);

                if v228.overlaySprite then
                    WorldSprites.Tint(v228.overlaySprite, Color3_new_ret);
                    WorldSprites.Release(v228.overlaySprite);
                end;

                table.remove(p221.active, i);

                if v231 then
                    local v232 = v228.origin + v228.direction * (v228.distance * (spec.speed or 0) * spec.life * u1);
                    local v233 = p221.random:NextNumber(0, 360);
                    local math_rad_ret = math.rad(v233);
                    local math_cos_ret = math.cos(math_rad_ret);
                    local v234 = -math.sin(math_rad_ret);
                    p221:Add(87, v232, v232 + Vector3.new(math_cos_ret, v234, 0) * (30 * u1), v228.born + spec.life, v233);
                    v229 = i;
                else
                    v229 = i;
                end;
            else
                local kind = v228.kind;
                local arrive = spec.arrive;
                local v235;

                if arrive == nil then
                    v235 = false;
                else
                    v235 = v228.travel <= v230;
                end;

                local v236;

                if v235 then
                    v236 = v228.travel;
                else
                    v236 = v230;
                end;

                local v237 = v230 - v236;
                local v238 = (spec.alphaStart or 1) + (spec.alphaRate or 0) * v230;
                local v239 = v228.scale + (spec.scaleRate or 0) * v230;
                local v240 = spec.mirrorSpin and v228.direction.X < 0 and -1 or 1;
                local v241 = v228.rotation + (spec.spin or 0) * v230 * v240;
                local cell = spec.cell;
                local flipY = v228.flipY;
                local origin = v228.origin;
                local v242, v243, v244;

                if spec.beam then
                    v242 = origin + v228.direction * v228.distance * u1 / 2;
                    v243 = math.max(0.01, v228.distance * u1);
                    v244 = 32 * u1 * (not spec.shrinkBeam and 1 or math.clamp(v238, 0, 1));
                    v229 = i;
                elseif spec.whip then
                    local math_min_ret = math.min(v230 / 0.08, (v228.life - v230) / 0.1);
                    local math_clamp_ret = math.clamp(math_min_ret, 0.05, 1);
                    local v245 = v228.distance * math_clamp_ret;
                    v242 = origin + v228.direction * v245 * u1 / 2;
                    v243 = math.max(0.01, v245 * u1);
                    v244 = 32 * u1;
                    v241 = v228.angle;
                    v229 = i;
                else
                    local control = v228.control;
                    local target = v228.target;

                    if control and target then
                        local math_min_ret = math.min(1, v236 / v228.travel);
                        v242 = v228.origin:Lerp(control, math_min_ret):Lerp(control:Lerp(target, math_min_ret), math_min_ret);
                        local v246 = (control - v228.origin):Lerp(target - control, math_min_ret);

                        if v246.Magnitude > 0.0001 and not v235 then
                            local math_atan2_ret = math.atan2(-v246.Y, v246.X);
                            v241 = math.deg(math_atan2_ret) + (spec.rotationOffset or 0);
                        end;

                        local trail = spec.trail;

                        if trail and not v235 then
                            v229 = i;

                            while v228.nextTrail <= v236 do
                                p221:Add(trail.kind, v242, v242, v228.born + v228.nextTrail);
                                v228.nextTrail = v228.nextTrail + trail.interval;
                            end;
                        else
                            v229 = i;
                        end;
                    else
                        local v247;

                        if kind == 30 then
                            v247 = math.min(v230, 0.25);
                        else
                            v247 = v236;
                        end;

                        local v248 = origin + v228.direction * v228.speed * v247 * u1;
                        local v249 = (spec.up or 0) * v236 - 0.5 * (spec.gravity or 0) * v236 * v236;

                        if spec.arc then
                            local math_clamp_ret = math.clamp(v236 / v228.life, 0, 1);
                            v249 = v249 + 4 * spec.arc * math_clamp_ret * (1 - math_clamp_ret);
                        end;

                        v242 = v248 + Vector3.new(0, 1, 0) * v249 * u1;
                        v229 = i;
                    end;

                    if v235 and arrive then
                        v242 = v242 + (v228.direction * (arrive.forward or 0) * v237 * u1 + Vector3.new(0, 1, 0) * ((arrive.up or 0) * v237 - 0.5 * (arrive.gravity or 0) * v237 * v237) * u1);
                        cell = arrive.cell or cell;

                        if arrive.flipY then
                            flipY = not flipY;
                        end;

                        if arrive.scale then
                            v239 = arrive.scale + (arrive.scaleRate or 0) * v237;
                        elseif arrive.scaleRate then
                            v239 = v228.scale + (spec.scaleRate or 0) * v236 + arrive.scaleRate * v237;
                        end;

                        if arrive.alpha or arrive.alphaRate then
                            v238 = (arrive.alpha or (spec.alphaStart or 1) + (spec.alphaRate or 0) * v236) + (arrive.alphaRate or 0) * v237;
                        end;

                        if arrive.rotation then
                            v241 = v228.angle + arrive.rotation + (arrive.spin or 0) * v237;
                        elseif arrive.spin then
                            v241 = v228.rotation + (spec.spin or 0) * v236 * v240 + arrive.spin * v237;
                        end;
                    end;

                    if kind == 30 and v230 >= 0.25 then
                        cell = Vector2.new(1, 1);
                        v239 = math.max(0, 1 - 4 * (v230 - 0.25));
                        v241 = p221.random:NextNumber(0, 360);
                    end;

                    if spec.maxScale then
                        v239 = math.min(v239, spec.maxScale);
                    end;

                    local scaleXY = spec.scaleXY;

                    if scaleXY then
                        local v250 = spec.stretch or Vector2.zero;
                        v243 = 32 * u1 * math.max(0, scaleXY.X + v250.X * v230);
                        v244 = 32 * u1 * math.max(0, scaleXY.Y + v250.Y * v230);
                    else
                        v243 = 32 * u1 * math.max(0, v239);
                        v244 = v243;
                    end;
                end;

                if spec.frames then
                    local Vector2_new = Vector2.new;
                    local v251 = spec.frames - 1;
                    local math_floor_ret = math.floor(v230 * (spec.frameRate or 0));
                    cell = cell + Vector2_new(math.min(v251, math_floor_ret), 0);
                end;

                local v252 = cell + Vector2.new(v228.column, 0);
                local sprite = v228.sprite;
                local v253 = spec.color or Color3_new_ret;
                local v254 = 1 - math.clamp(v238, 0, 1);
                local item = spec.item;

                if item then
                    u9 = u9 or require(Shared.ItemAtlas);
                    local v255 = u9[item];

                    if v255 then
                        local v256 = AssetImages.Get(v255.iconSheet or v255.sheet);
                        local v257 = Vector2.new(v255.x, v255.y) + (v255.iconOffset or Vector2.zero);
                        WorldSprites.Look(sprite, v256, v257, Vector2.new(32, 32));
                        local v258 = ItemTint.Resolve(v255, "icon");

                        if v258 then
                            if v258.rainbow then
                                v253 = ItemTint.RainbowColor(os.clock(), v258.rainbowRate);

                                if spec.color then
                                    v253 = Color3.new(v253.R * spec.color.R, v253.G * spec.color.G, v253.B * spec.color.B);
                                end;
                            elseif v258.base then
                                if spec.color then
                                    v253 = Color3.new(v258.base.R * spec.color.R, v258.base.G * spec.color.G, v258.base.B * spec.color.B);
                                else
                                    v253 = v258.base;
                                end;
                            end;

                            if v258.hasOverlay then
                                local overlaySprite = v228.overlaySprite;

                                if not overlaySprite then
                                    overlaySprite = WorldSprites.Acquire(p221.layer, v242.Z + 0.01);
                                    v228.overlaySprite = overlaySprite;
                                end;

                                if overlaySprite then
                                    WorldSprites.Look(overlaySprite, v256, v257 + Vector2.new(32, 0), Vector2.new(32, 32));
                                    WorldSprites.Place(overlaySprite, v242.X, v242.Y, v243, v244);
                                    WorldSprites.Style(overlaySprite, v241, v254);
                                    local v259 = v258.overlay or Color3_new_ret;

                                    if spec.color then
                                        v259 = Color3.new(v259.R * spec.color.R, v259.G * spec.color.G, v259.B * spec.color.B);
                                    end;

                                    WorldSprites.Tint(overlaySprite, v259);
                                end;
                            end;
                        end;
                    end;
                else
                    local Look = WorldSprites.Look;
                    local sheet = spec.sheet;
                    local v260;

                    if sheet then
                        v260 = u6[sheet];

                        if not v260 then
                            v260 = AssetImages.Get(sheet);
                            u6[sheet] = v260;
                        end;
                    else
                        v260 = u2;
                    end;

                    Look(sprite, v260, (v252 + Vector2.new(v228.flip and 1 or 0, flipY and 1 or 0)) * 32, Vector2.new(v228.flip and -32 or 32, flipY and -32 or 32));
                end;

                WorldSprites.Place(sprite, v242.X, v242.Y, v243, v244);
                WorldSprites.Style(sprite, v241, v254);
                WorldSprites.Tint(sprite, v253);
            end;
        end;
    end;
end;

return u10;