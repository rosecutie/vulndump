-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local HatLevels = require(Shared.HatLevels);
local TileBreaks = require(Shared.TileBreaks);
local TileConfig = require(Shared.TileConfig);
local WorldSprites = require(Shared.WorldSprites);
local u1 = {
    ITEM = 17210,
    IsHat = HatLevels.IsHat,
    PUNCH = 107,
    TOSS_SLOW = 1.05
};
u1.TOSS_TIME = 0.56 * u1.TOSS_SLOW;
u1.STARFALL_ATTRIBUTE = "HatStarfallUntil";
local u2 = AssetImages.Get("maestro_hat.png");
local u3 = AssetImages.Get("maestro_throw.png");
local u4 = AssetImages.Get("maestro_burst.png");
local u5 = AssetImages.Get("maestro_bits.png");
local u6 = TileConfig.TILE_SIZE_Y / 32;
local Vector2_new_ret = Vector2.new(-1, -23);
local u7 = WorldSprites.Layer("HatFxAvatar");
local u8 = WorldSprites.Layer("HatFxWorld");
local Random_new_ret = Random.new();
local u9 = setmetatable({}, {
    __mode = "k"
});
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = {};
local u15 = {};
local u16 = nil;

local function release(p17) -- Line: 129
    -- upvalues: WorldSprites (copy)
    if p17 then
        WorldSprites.Release(p17);
    end;
end;

function u1.StarfallOn(p18: userdata?) -- Line: 133
    -- upvalues: u1 (copy)
    if not p18 then
        return false;
    end;

    local Attribute = p18:GetAttribute(u1.STARFALL_ATTRIBUTE);
    local v19;

    if typeof(Attribute) == "number" then
        v19 = workspace:GetServerTimeNow() < Attribute;
    else
        v19 = false;
    end;

    return v19;
end;

local function lookBit(p20: any, p21: number, p22: number) -- Line: 140
    -- upvalues: WorldSprites (copy), u5 (copy)
    WorldSprites.Look(p20, u5, Vector2.new(p21 * 24, p22 * 24), Vector2.new(24, 24));
end;

local function lookThrow(p23: any, p24: number, p25: boolean) -- Line: 144
    -- upvalues: WorldSprites (copy), u3 (copy)
    WorldSprites.Look(p23, u3, Vector2.new(p24 % 4 * 92 + (p25 and 92 or 0), p24 // 4 * 92), Vector2.new(p25 and -92 or 92, 92));
end;

local function lookBurst(p26: any, p27: number) -- Line: 150
    -- upvalues: WorldSprites (copy), u4 (copy)
    WorldSprites.Look(p26, u4, Vector2.new(p27 % 6 * 112, p27 // 6 * 112), Vector2.new(112, 112));
end;

local function flightAt(p28: table, p29: number) -- Line: 156
    -- upvalues: u6 (copy)
    local v30 = p28.origin:Lerp(p28.target, p29);
    local v31 = math.sin(p29 * 3.141592653589793) * 10 * u6;

    return v30 + Vector3.new(0, v31, 0);
end;

local function starAt(p32: table, p33: number) -- Line: 162
    -- upvalues: u6 (copy)
    local v34 = p33 ^ 1.7;
    local v35 = p32.target + Vector3.new(p32.facing * -2, 12, 0) * u6;
    local v36 = p32.target + Vector3.new(p32.facing * -30, 70, 0) * u6;

    return v35 * (1 - v34) ^ 2 + v36 * ((1 - v34) * 2 * v34) + p32.target * (v34 * v34);
end;

local function stepShot(p37: table, p38: number) -- Line: 170
    -- upvalues: u6 (copy), u9 (copy), WorldSprites (copy), u3 (copy), u4 (copy), u5 (copy)
    local v39 = p38 - p37.born;

    if math.max(0.18, 0.41000000000000003, p37.starfall and 0.602 or 0) <= v39 then
        return false;
    end;

    if v39 < 0 then
        return true;
    end;

    local v40 = p37.facing < 0;
    local v41 = 46 * u6;

    local function hatU(p42: number) -- Line: 178
        if p42 < 0 or p42 > 0.18 then
            return nil;
        end;

        if p42 <= 0.09 then
            local v43 = p42 / 0.09;

            return 1 - (1 - v43) * (1 - v43);
        end;

        local v44 = (p42 - 0.09) / 0.09;

        return 1 - v44 * v44;
    end;

    local v45;

    if v39 < 0 or v39 > 0.18 then
        v45 = nil;
    elseif v39 <= 0.09 then
        local v46 = v39 / 0.09;
        v45 = 1 - (1 - v46) * (1 - v46);
    else
        local v47 = (v39 - 0.09) / 0.09;
        v45 = 1 - v47 * v47;
    end;

    if p37.hat then
        if v45 then
            if v39 > 0.09 and p37.character then
                local v48 = u9[p37.character];

                if v48 and v48.hatPos then
                    p37.origin = Vector3.new(v48.hatPos.X, v48.hatPos.Y, p37.origin.Z);
                end;
            end;

            local v49 = p37.origin:Lerp(p37.target, v45);
            local v50 = math.sin(v45 * 3.141592653589793) * 10 * u6;
            local v51 = v49 + Vector3.new(0, v50, 0);
            local hat = p37.hat;
            local v52 = math.floor(v39 * 16) % 8;
            WorldSprites.Look(hat, u3, Vector2.new(v52 % 4 * 92 + (v40 and 92 or 0), v52 // 4 * 92), Vector2.new(v40 and -92 or 92, 92));
            WorldSprites.Place(p37.hat, v51.X, v51.Y, v41, v41);
            WorldSprites.Style(p37.hat, 0, v39 > 0.13 and 0.5 or 0);
        else
            WorldSprites.Style(p37.hat, 0, 1);
        end;
    end;

    for i, v in ipairs(p37.ghosts) do
        local v53 = v39 - i * 0.05;
        local v54;

        if v53 < 0 or v53 > 0.18 then
            v54 = nil;
        elseif v53 <= 0.09 then
            local v55 = v53 / 0.09;
            v54 = 1 - (1 - v55) * (1 - v55);
        else
            local v56 = (v53 - 0.09) / 0.09;
            v54 = 1 - v56 * v56;
        end;

        if v54 then
            local v57 = p37.origin:Lerp(p37.target, v54);
            local v58 = math.sin(v54 * 3.141592653589793) * 10 * u6;
            local v59 = v57 + Vector3.new(0, v58, 0);
            local v60 = math.floor((v39 - i * 0.05) * 16) % 8;
            WorldSprites.Look(v, u3, Vector2.new(v60 % 4 * 92 + (v40 and 92 or 0), v60 // 4 * 92), Vector2.new(v40 and -92 or 92, 92));
            WorldSprites.Place(v, v59.X, v59.Y, v41, v41);
            WorldSprites.Style(v, 0, i * 0.15 + 0.55);
        else
            WorldSprites.Style(v, 0, 1);
        end;
    end;

    if p37.burst then
        local v61 = v39 - 0.09;

        if v61 >= 0 and v61 < 0.32 then
            local burst = p37.burst;
            local math_floor_ret = math.floor(v61 / 0.32 * 12);
            local math_min_ret = math.min(11, math_floor_ret);
            WorldSprites.Look(burst, u4, Vector2.new(math_min_ret % 6 * 112, math_min_ret // 6 * 112), Vector2.new(112, 112));
            local v62 = 56 * u6 * p37.burstScale;
            WorldSprites.Place(p37.burst, p37.target.X, p37.target.Y, v62, v62);
            WorldSprites.Style(p37.burst, 0, 0);
        else
            WorldSprites.Style(p37.burst, 0, 1);
        end;
    end;

    if p37.starfall then
        local v63 = v39 - 0.09;

        if p37.star then
            if v63 >= 0 and v63 < 0.22 then
                local v64 = v63 / 0.22;
                local v65 = v64 ^ 1.7;
                local v66 = p37.target + Vector3.new(p37.facing * -2, 12, 0) * u6;
                local v67 = p37.target + Vector3.new(p37.facing * -30, 70, 0) * u6;
                local v68 = v66 * (1 - v65) ^ 2 + v67 * ((1 - v65) * 2 * v65) + p37.target * (v65 * v65);
                local v69 = v64 < 0.08 and 0.5 or (v64 < 0.16 and 1.25 or 1);
                local star = p37.star;
                local v70 = math.floor(v63 * 16) % 4;
                WorldSprites.Look(star, u5, Vector2.new(v70 * 24, 0), Vector2.new(24, 24));
                WorldSprites.Place(p37.star, v68.X, v68.Y, 12 * u6 * v69 * 1.4, 12 * u6 * v69 * 1.4);
                WorldSprites.Style(p37.star, 0, 0);
            else
                WorldSprites.Style(p37.star, 0, 1);
            end;
        end;

        for i, v in ipairs(p37.trail) do
            local v71 = (v63 - i * 0.03) / 0.22;

            if v63 >= 0 and (v71 >= 0 and v63 < 0.22) then
                local v72 = v71 ^ 1.7;
                local v73 = p37.target + Vector3.new(p37.facing * -2, 12, 0) * u6;
                local v74 = p37.target + Vector3.new(p37.facing * -30, 70, 0) * u6;
                local v75 = v73 * (1 - v72) ^ 2 + v74 * ((1 - v72) * 2 * v72) + p37.target * (v72 * v72);
                local v76 = (math.floor(v63 * 16) + i) % 4;
                WorldSprites.Look(v, u5, Vector2.new(v76 * 24, 48), Vector2.new(24, 24));
                WorldSprites.Place(v, v75.X, v75.Y, 12 * u6, 12 * u6);
                WorldSprites.Style(v, 0, i * 0.18 + 0.15);
            else
                WorldSprites.Style(v, 0, 1);
            end;
        end;

        if p37.starBurst then
            local v77 = v63 - 0.22;

            if v77 >= 0 and v77 < 0.28800000000000003 then
                local starBurst = p37.starBurst;
                local math_floor_ret = math.floor(v77 / 0.28800000000000003 * 12);
                local math_min_ret = math.min(11, math_floor_ret);
                WorldSprites.Look(starBurst, u4, Vector2.new(math_min_ret % 6 * 112, math_min_ret // 6 * 112), Vector2.new(112, 112));
                local v78 = 56 * u6 * 0.6;
                WorldSprites.Place(p37.starBurst, p37.target.X, p37.target.Y, v78, v78);
                WorldSprites.Style(p37.starBurst, 0, 0);
            else
                WorldSprites.Style(p37.starBurst, 0, 1);
            end;
        end;
    end;

    return true;
end;

local function dropShot(p79: table) -- Line: 270
    -- upvalues: WorldSprites (copy)
    local hat = p79.hat;

    if hat then
        WorldSprites.Release(hat);
    end;

    local burst = p79.burst;

    if burst then
        WorldSprites.Release(burst);
    end;

    local star = p79.star;

    if star then
        WorldSprites.Release(star);
    end;

    local starBurst = p79.starBurst;

    if starBurst then
        WorldSprites.Release(starBurst);
    end;

    for _, v in ipairs(p79.ghosts) do
        WorldSprites.Release(v);
    end;

    for _, v in ipairs(p79.trail) do
        WorldSprites.Release(v);
    end;
end;

local function dropToss(p80: table) -- Line: 276
    -- upvalues: WorldSprites (copy)
    local hat = p80.hat;

    if hat then
        WorldSprites.Release(hat);
    end;

    for _, v in ipairs(p80.ghosts) do
        WorldSprites.Release(v);
    end;
end;

local function dropStar(p81: table) -- Line: 281
    -- upvalues: WorldSprites (copy)
    local star = p81.star;

    if star then
        WorldSprites.Release(star);
    end;

    for _, v in ipairs(p81.trail) do
        WorldSprites.Release(v);
    end;
end;

local function dropEncore(p82: table) -- Line: 286
    -- upvalues: WorldSprites (copy)
    local hat = p82.hat;

    if hat then
        WorldSprites.Release(hat);
    end;

    for _, v in ipairs(p82.twinkles) do
        WorldSprites.Release(v);
    end;
end;

local function spawnBurstAnim(p83: vector, p84: number, p85: number?, p86: number?) -- Line: 291
    -- upvalues: u12 (copy), WorldSprites (copy), u8 (copy)
    if #u12 > 48 then
        return;
    end;

    local v87 = WorldSprites.Acquire(u8, p83.Z + 0.04, 1.3);

    if not v87 then
        return;
    end;

    WorldSprites.Style(v87, 0, 1);
    local v88 = {
        sprite = v87,
        pos = p83,
        born = os.clock() + (p86 or 0),
        life = p85 or 0.44,
        scale = p84
    };
    table.insert(u12, v88);
end;

local function spawnMiniStars(p89: vector, p90: number, p91: number) -- Line: 305
    -- upvalues: u10 (copy), WorldSprites (copy), u8 (copy), Random_new_ret (copy)
    if #u10 > 150 then
        return;
    end;

    local v92 = p89.Z + 0.05;

    for i = 1, p90 do
        local v93 = WorldSprites.Acquire(u8, v92, 0.55);

        if not v93 then
            break;
        end;

        local v94 = i / p90 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
        local v95 = {
            kind = "pop",
            sprite = v93,
            pos = Vector3.new(p89.X, p89.Y, v92),
            vel = Vector2.new(math.cos(v94) * p91, math.sin(v94) * p91 + 65),
            born = os.clock(),
            life = Random_new_ret:NextNumber(0.5, 0.78),
            frame = Random_new_ret:NextInteger(0, 3)
        };
        table.insert(u10, v95);
        local _ = i;
    end;
end;

local function spawnFallingStar(p96: vector, p97: vector, p98: number, p99: number, p100: number) -- Line: 324
    -- upvalues: u14 (copy), WorldSprites (copy), u8 (copy)
    if #u14 > 56 then
        return;
    end;

    local v101 = p97.Z + 0.04;
    local v102 = WorldSprites.Acquire(u8, v101 + 0.01, 0.8);

    if v102 then
        WorldSprites.Style(v102, 0, 1);
    end;

    local v103 = {};

    for i = 1, 3 do
        local v104 = WorldSprites.Acquire(u8, v101, 0.45);
        local v105;

        if v104 then
            WorldSprites.Style(v104, 0, 1);
            table.insert(v103, v104);
            v105 = i;
        else
            v105 = i;
        end;
    end;

    local v106 = {
        burstFired = false,
        star = v102,
        trail = v103,
        origin = Vector3.new(p96.X, p96.Y, v101),
        target = Vector3.new(p97.X, p97.Y, v101),
        born = os.clock() + p98,
        flyTime = p99,
        burstScale = p100
    };
    table.insert(u14, v106);
end;

local function tossPointAt(p107: table, p108: number) -- Line: 349
    -- upvalues: u6 (copy)
    if p108 < 0 or p107.totalTime < p108 then
        return nil, 0;
    end;

    local v109 = 0;

    for i = 1, #p107.segTimes do
        local v110 = p107.segTimes[i];

        if p108 <= v109 + v110 or i == #p107.segTimes then
            local v111 = (p108 - v109) / math.max(0.01, v110);
            local math_clamp_ret = math.clamp(v111, 0, 1);
            local v112;

            if p107.bounce and i < #p107.segTimes then
                v112 = 16 * u6;
            else
                v112 = 9 * u6;
            end;

            local v113 = p107.points[i]:Lerp(p107.points[i + 1], math_clamp_ret);
            local v114 = math.sin(math_clamp_ret * 3.141592653589793) * v112;

            return v113 + Vector3.new(0, v114, 0), i;
        end;

        v109 = v109 + v110;
        local _ = i;
    end;

    return nil, 0;
end;

local function step() -- Line: 367
    -- upvalues: u10 (copy), u11 (copy), u12 (copy), u13 (copy), u14 (copy), u15 (copy), u16 (ref), WorldSprites (copy), u8 (copy), stepShot (copy), dropShot (copy), u9 (copy), u6 (copy), tossPointAt (copy), u3 (copy), Random_new_ret (copy), spawnBurstAnim (copy), spawnMiniStars (copy), u5 (copy), TileConfig (copy), spawnFallingStar (copy), u4 (copy)
    if #u10 == 0 and (#u11 == 0 and (#u12 == 0 and (#u13 == 0 and (#u14 == 0 and #u15 == 0)))) then
        if u16 then
            u16:Disconnect();
            u16 = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    WorldSprites.Fit(u8);

    for i = #u11, 1, -1 do
        local v115;

        if stepShot(u11[i], os_clock_ret) then
            v115 = i;
        else
            dropShot(u11[i]);
            table.remove(u11, i);
            v115 = i;
        end;
    end;

    for i = #u13, 1, -1 do
        local v116 = u13[i];
        local v117 = os_clock_ret - v116.born;
        local v118;

        if v116.totalTime <= v117 then
            local hat = v116.hat;

            if hat then
                WorldSprites.Release(hat);
            end;

            v118 = i;

            for _, v in ipairs(v116.ghosts) do
                WorldSprites.Release(v);
            end;

            table.remove(u13, v118);
        elseif v117 < 0 then
            v118 = i;
        else
            if v116.character then
                local v119 = u9[v116.character];

                if v119 and v119.hatPos then
                    v116.points[#v116.points] = Vector3.new(v119.hatPos.X, v119.hatPos.Y, v116.points[1].Z);
                end;
            end;

            local v120 = v116.facing < 0;
            local v121 = 46 * u6 * (v116.bounce and 1.18 or 1.04);
            local v122, _ = tossPointAt(v116, v117);

            if v116.hat and v122 then
                local hat = v116.hat;
                local v123 = math.floor(v117 * 20) % 8;
                WorldSprites.Look(hat, u3, Vector2.new(v123 % 4 * 92 + (v120 and 92 or 0), v123 // 4 * 92), Vector2.new(v120 and -92 or 92, 92));
                WorldSprites.Place(v116.hat, v122.X, v122.Y, v121, v121);
                WorldSprites.Style(v116.hat, 0, v116.totalTime - 0.05 < v117 and 0.45 or 0);

                if v116.lastSparkAt <= os_clock_ret and #u10 < 130 then
                    v116.lastSparkAt = os_clock_ret + 0.045;
                    local v124 = WorldSprites.Acquire(u8, v122.Z, 0.4);

                    if v124 then
                        local v125 = {
                            kind = "glitter",
                            life = 0.42,
                            sprite = v124
                        };
                        local v126 = Random_new_ret:NextNumber(-6, 6) * u6;
                        local v127 = Random_new_ret:NextNumber(-6, 6) * u6;
                        v125.pos = v122 + Vector3.new(v126, v127, 0);
                        v125.vel = Vector2.new(Random_new_ret:NextNumber(-16, 16), -Random_new_ret:NextNumber(10, 22));
                        v125.born = os_clock_ret;
                        v125.frame = Random_new_ret:NextInteger(0, 3);
                        table.insert(u10, v125);
                    end;
                end;
            end;

            v118 = i;

            for i2, v in ipairs(v116.ghosts) do
                local v128 = tossPointAt(v116, v117 - i2 * 0.036);

                if v128 then
                    local v129 = math.floor((v117 - i2 * 0.036) * 20) % 8;
                    WorldSprites.Look(v, u3, Vector2.new(v129 % 4 * 92 + (v120 and 92 or 0), v129 // 4 * 92), Vector2.new(v120 and -92 or 92, 92));
                    WorldSprites.Place(v, v128.X, v128.Y, v121 * 0.96, v121 * 0.96);
                    WorldSprites.Style(v, 0, i2 * 0.14 + 0.5);
                else
                    WorldSprites.Style(v, 0, 1);
                end;
            end;

            local v130 = 0;

            for i2 = 1, #v116.segTimes - 1 do
                v130 = v130 + v116.segTimes[i2];
                local v131;

                if v130 <= v117 and not v116.hitTriggered[i2] then
                    v116.hitTriggered[i2] = true;
                    local v132 = v116.points[i2 + 1];
                    spawnBurstAnim(v132, v116.bounce and 1.12 or 0.88, 0.42, 0);
                    spawnMiniStars(v132, v116.bounce and 5 or 3, 52);
                    v131 = i2;
                else
                    v131 = i2;
                end;
            end;
        end;
    end;

    for i = #u15, 1, -1 do
        local v133 = u15[i];
        local v134 = os_clock_ret - v133.born;
        local v135;

        if v133.duration <= v134 then
            local hat = v133.hat;

            if hat then
                WorldSprites.Release(hat);
            end;

            v135 = i;

            for _, v in ipairs(v133.twinkles) do
                WorldSprites.Release(v);
            end;

            table.remove(u15, v135);
        else
            local math_clamp_ret = math.clamp(v134 / 0.28, 0, 1);
            local v136 = math.sin(os_clock_ret * 4.5) * 6 * u6;
            local v137 = v133.fromPos:Lerp(v133.hoverPos, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret) * (1 - math_clamp_ret)) + Vector3.new(0, v136, 0);
            local v138 = v133.duration - 0.45 >= v134 and 0 or math.clamp((v134 - (v133.duration - 0.45)) / 0.45, 0, 1);
            local v139 = 46 * u6 * (math.sin(os_clock_ret * 6) * 0.05 + 1.28);

            if v133.hat then
                local hat = v133.hat;
                local v140 = math.floor(os_clock_ret * 18) % 8;
                WorldSprites.Look(hat, u3, Vector2.new(v140 % 4 * 92 + 0, v140 // 4 * 92), Vector2.new(92, 92));
                WorldSprites.Place(v133.hat, v137.X, v137.Y, v139, v139);
                WorldSprites.Style(v133.hat, 0, v138);
            end;

            v135 = i;

            for i2, v in ipairs(v133.twinkles) do
                local v141 = os_clock_ret * 3.4 + (i2 - 1) * (6.283185307179586 / math.max(1, #v133.twinkles));
                local v142 = 44 * u6 * (math.sin(os_clock_ret * 5 + i2) * 0.08 + 0.92);
                local v143 = (math.floor(os_clock_ret * 12) + i2) % 4;
                WorldSprites.Look(v, u5, Vector2.new(v143 * 24, 48), Vector2.new(24, 24));
                WorldSprites.Place(v, v137.X + math.cos(v141) * v142, v137.Y + math.sin(v141) * (16 * u6), 14 * u6, 14 * u6);
                WorldSprites.Style(v, 0, (math.min(1, v138 + 0.06)));
            end;

            if v134 > 0.45 and (v134 < v133.duration - 0.55 and v133.nextAmbientAt <= os_clock_ret) then
                v133.nextAmbientAt = os_clock_ret + 0.52;
                local centerPos = v133.centerPos;
                local v144 = Random_new_ret:NextNumber(-4.2, 4.2) * TileConfig.TILE_SIZE_X;
                local v145 = Random_new_ret:NextNumber(-0.4, 0.8) * TileConfig.TILE_SIZE_Y;
                local v146 = centerPos + Vector3.new(v144, v145, 0);
                local v147 = Random_new_ret:NextNumber(-1.2, 1.2) * TileConfig.TILE_SIZE_X;
                spawnFallingStar(v137 + Vector3.new(v147, 0.6 * TileConfig.TILE_SIZE_Y, 0), v146, 0, 0.34, 0.72);
            end;
        end;
    end;

    for i = #u14, 1, -1 do
        local v148 = u14[i];
        local v149 = os_clock_ret - v148.born;
        local v150;

        if v148.flyTime + 0.14 <= v149 then
            local star = v148.star;

            if star then
                WorldSprites.Release(star);
            end;

            v150 = i;

            for _, v in ipairs(v148.trail) do
                WorldSprites.Release(v);
            end;

            table.remove(u14, v150);
        elseif v149 < 0 then
            v150 = i;
        else
            local v151 = v149 / math.max(0.05, v148.flyTime);
            local math_clamp_ret = math.clamp(v151, 0, 1);
            local v152 = v148.origin:Lerp(v148.target, math_clamp_ret * math_clamp_ret);

            if v148.star then
                if math_clamp_ret < 1 then
                    local star = v148.star;
                    local v153 = math.floor(v149 * 18) % 4;
                    WorldSprites.Look(star, u5, Vector2.new(v153 * 24, 0), Vector2.new(24, 24));
                    local v154 = 12 * u6 * (math.sin(math_clamp_ret * 3.141592653589793) * 0.25 + 1.45);
                    WorldSprites.Place(v148.star, v152.X, v152.Y, v154, v154);
                    WorldSprites.Style(v148.star, 0, 0);
                else
                    WorldSprites.Style(v148.star, 0, 1);
                end;
            end;

            v150 = i;

            for i2, v in ipairs(v148.trail) do
                local v155 = (v149 - i2 * 0.032) / math.max(0.05, v148.flyTime);
                local math_clamp_ret2 = math.clamp(v155, 0, 1);

                if math_clamp_ret2 > 0 and math_clamp_ret2 < 1 then
                    local v156 = v148.origin:Lerp(v148.target, math_clamp_ret2 * math_clamp_ret2);
                    local v157 = (math.floor(v149 * 16) + i2) % 4;
                    WorldSprites.Look(v, u5, Vector2.new(v157 * 24, 48), Vector2.new(24, 24));
                    WorldSprites.Place(v, v156.X, v156.Y, 12 * u6, 12 * u6);
                    WorldSprites.Style(v, 0, i2 * 0.2 + 0.15);
                else
                    WorldSprites.Style(v, 0, 1);
                end;
            end;

            if math_clamp_ret >= 1 and not v148.burstFired then
                v148.burstFired = true;
                spawnBurstAnim(v148.target, v148.burstScale, 0.42, 0);
                spawnMiniStars(v148.target, 3, 46);
            end;
        end;
    end;

    for i = #u12, 1, -1 do
        local v158 = u12[i];
        local v159 = os_clock_ret - v158.born;
        local v160;

        if v158.life <= v159 then
            WorldSprites.Release(v158.sprite);
            table.remove(u12, i);
            v160 = i;
        elseif v159 < 0 then
            v160 = i;
        else
            local sprite = v158.sprite;
            local math_floor_ret = math.floor(v159 / v158.life * 12);
            local math_min_ret = math.min(11, math_floor_ret);
            WorldSprites.Look(sprite, u4, Vector2.new(math_min_ret % 6 * 112, math_min_ret // 6 * 112), Vector2.new(112, 112));
            local v161 = 56 * u6 * v158.scale;
            WorldSprites.Place(v158.sprite, v158.pos.X, v158.pos.Y, v161, v161);
            WorldSprites.Style(v158.sprite, 0, 0);
            v160 = i;
        end;
    end;

    for i = #u10, 1, -1 do
        local v162 = u10[i];
        local v163 = os_clock_ret - v162.born;
        local v164;

        if v162.life <= v163 then
            WorldSprites.Release(v162.sprite);
            table.remove(u10, i);
            v164 = i;
        elseif v163 < 0 then
            WorldSprites.Style(v162.sprite, 0, 1);
            v164 = i;
        else
            local v165 = v163 / v162.life;
            local v166 = v162.pos.X + v162.vel.X * v163 * u6;
            local v167 = v162.pos.Y + (v162.vel.Y * v163 - (v162.kind ~= "pop" and 0 or 130 * v163 * v163)) * u6;
            local v168 = v162.kind == "pop" and 1 or 2;
            local sprite = v162.sprite;
            local v169 = (v162.frame + math.floor(v163 * 10)) % 4;
            WorldSprites.Look(sprite, u5, Vector2.new(v169 * 24, v168 * 24), Vector2.new(24, 24));
            local v170 = 12 * u6 * (v162.kind == "pop" and 1.1 or 1);
            WorldSprites.Place(v162.sprite, v166, v167, v170, v170);
            WorldSprites.Style(v162.sprite, 0, v165 <= 0.6 and 0 or (v165 - 0.6) / 0.4);
            v164 = i;
        end;
    end;
end;

local function ensureStepping() -- Line: 558
    -- upvalues: u16 (ref), RunService (copy), step (copy)
    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.Break(p171: vector) -- Line: 565
    -- upvalues: u10 (copy), WorldSprites (copy), u8 (copy), Random_new_ret (copy), u6 (copy), u16 (ref), RunService (copy), step (copy)
    if #u10 > 140 then
        return;
    end;

    local v172 = p171.Z + 0.3;

    for _, v in ipairs({ 2.7, 2.1, 1.6, 1.15, 0.45 }) do
        local v173 = WorldSprites.Acquire(u8, v172 + 0.01, 0.6);

        if not v173 then
            break;
        end;

        local v174 = {
            kind = "pop",
            life = 0.9,
            sprite = v173,
            pos = Vector3.new(p171.X, p171.Y, v172),
            vel = Vector2.new(math.cos(v) * 60, math.sin(v) * 120 + Random_new_ret:NextNumber(0, 25)),
            born = os.clock(),
            frame = Random_new_ret:NextInteger(0, 3)
        };
        table.insert(u10, v174);
    end;

    for i = 1, 8 do
        local v175 = WorldSprites.Acquire(u8, v172, 0.4);

        if not v175 then
            break;
        end;

        local v176 = p171.X + Random_new_ret:NextNumber(-13, 13) * u6;
        local v177 = p171.Y + Random_new_ret:NextNumber(-4, 14) * u6;
        local Vector3_new_ret = Vector3.new(v176, v177, v172);
        local v178 = {
            kind = "glitter",
            sprite = v175,
            pos = Vector3_new_ret,
            vel = Vector2.new(0, -Random_new_ret:NextNumber(12, 26)),
            born = os.clock() + Random_new_ret:NextNumber(0, 0.15),
            life = Random_new_ret:NextNumber(0.9, 1.4),
            frame = Random_new_ret:NextInteger(0, 3)
        };
        table.insert(u10, v178);
        local _ = i;
    end;

    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

local function dropWatch(p179: table) -- Line: 585
    -- upvalues: WorldSprites (copy)
    local hat = p179.hat;

    if hat then
        WorldSprites.Release(hat);
    end;

    p179.hat = nil;

    for _, v in ipairs(p179.twinkles) do
        WorldSprites.Release(v);
    end;

    table.clear(p179.twinkles);
end;

function u1.Watching(p180: userdata) -- Line: 592
    -- upvalues: u9 (copy)
    return u9[p180] ~= nil;
end;

function u1.Observe(p181: userdata, p182: table) -- Line: 596
    -- upvalues: u9 (copy), dropWatch (copy), TileBreaks (copy), HatLevels (copy), u1 (copy), WorldSprites (copy), u7 (copy), Vector2_new_ret (copy), u2 (copy), u5 (copy)
    local v183 = u9[p181];

    if not p182.worn then
        if v183 then
            dropWatch(v183);
            u9[p181] = nil;
        end;

        return;
    end;

    if not v183 then
        v183 = {
            hat = nil,
            flyUntil = 0,
            hatPos = nil,
            twinkles = {},
            breaksSince = workspace:GetServerTimeNow()
        };
        u9[p181] = v183;
    end;

    local os_clock_ret = os.clock();
    local v184, v185 = TileBreaks.At(p182.punchTarget, v183.breaksSince);

    if v184 and v185 then
        v183.breaksSince = v185;

        if p182.visible and HatLevels.Has(p181, "pop") then
            u1.Break(v184);
        end;
    end;

    if not p182.visible then
        dropWatch(v183);

        return;
    end;

    WorldSprites.Fit(u7);
    local scale = p182.scale;
    local center = p182.center;
    local v186 = p182.facing < 0;
    local v187 = center + Vector3.new(Vector2_new_ret.X * p182.facing * scale, -Vector2_new_ret.Y * scale, 0.17);
    v183.hatPos = v187;

    if not v183.hat then
        v183.hat = WorldSprites.Acquire(u7, center.Z + 0.17, 1);
    end;

    if v183.hat then
        local v188 = HatLevels.LevelOf(p181);
        local v189;

        if math.max(v188, p182.level or 0) >= 5 then
            v189 = math.floor(os_clock_ret * 8) % 8;
        else
            v189 = math.floor(os_clock_ret * 2.5) % 2 + 6;
        end;

        WorldSprites.Look(v183.hat, u2, Vector2.new(v189 % 4 * 66 + (v186 and 66 or 0), v189 // 4 * 58), Vector2.new(v186 and -66 or 66, 58));
        WorldSprites.Place(v183.hat, v187.X, v187.Y, scale * 33, scale * 29);
        WorldSprites.Style(v183.hat, 0, os_clock_ret < v183.flyUntil and 1 or 0);
    end;

    local v190;

    if p181 then
        local Attribute = p181:GetAttribute(u1.STARFALL_ATTRIBUTE);

        if typeof(Attribute) == "number" then
            v190 = workspace:GetServerTimeNow() < Attribute;
        else
            v190 = false;
        end;
    else
        v190 = false;
    end;

    if not v190 then
        if #v183.twinkles > 0 then
            for _, v in ipairs(v183.twinkles) do
                WorldSprites.Release(v);
            end;

            table.clear(v183.twinkles);
        end;

        return;
    end;

    if #v183.twinkles == 0 then
        for i = 1, 4 do
            local v191 = WorldSprites.Acquire(u7, center.Z + 0.17 + 0.01, 0.4);
            local v192;

            if v191 then
                table.insert(v183.twinkles, v191);
                v192 = i;
            else
                v192 = i;
            end;
        end;
    end;

    for i, v in ipairs(v183.twinkles) do
        local v193 = os_clock_ret * 4 + (i - 1) * 3.141592653589793 / 2;
        local v194 = (math.floor(os_clock_ret * 10) + i) % 4;
        WorldSprites.Look(v, u5, Vector2.new(v194 * 24, 48), Vector2.new(24, 24));
        local v195 = math.cos(v193) * 20;
        local v196 = math.sin(v193) * 7 - 2;
        WorldSprites.Place(v, v187.X + v195 * scale, v187.Y - v196 * scale, scale * 12, scale * 12);
        WorldSprites.Style(v, 0, 0);
    end;
end;

function u1.Throw(p197: vector, p198: vector, p199: number, p200: number, p201: userdata?) -- Line: 657
    -- upvalues: u9 (copy), u6 (copy), u1 (copy), WorldSprites (copy), u8 (copy), HatLevels (copy), u11 (copy), u16 (ref), RunService (copy), step (copy)
    local v202 = p197.Z + 0.3;
    local v203;

    if p201 then
        v203 = u9[p201];
    else
        v203 = nil;
    end;

    local v204;

    if v203 and v203.hatPos then
        v204 = v203.hatPos;
    else
        v204 = p197 + Vector3.new(0, 23 * u6, 0);
    end;

    if v203 then
        v203.flyUntil = p199 + 0.09 + 0.09;
    end;

    local v205;

    if p201 then
        local Attribute = p201:GetAttribute(u1.STARFALL_ATTRIBUTE);

        if typeof(Attribute) == "number" then
            v205 = workspace:GetServerTimeNow() < Attribute;
        else
            v205 = false;
        end;
    else
        v205 = false;
    end;

    local v206 = {
        hat = WorldSprites.Acquire(u8, v202 + 0.02, 1),
        ghosts = {},
        burst = WorldSprites.Acquire(u8, v202 + 0.03, 1.2)
    };
    local v207;

    if v205 then
        v207 = WorldSprites.Acquire(u8, v202 + 0.04, 0.6);
    else
        v207 = nil;
    end;

    v206.star = v207;
    v206.trail = {};
    local v208;

    if v205 then
        v208 = WorldSprites.Acquire(u8, v202 + 0.035, 1);
    else
        v208 = nil;
    end;

    v206.starBurst = v208;
    v206.character = p201;
    v206.origin = Vector3.new(v204.X, v204.Y, v202);
    v206.target = Vector3.new(p198.X, p198.Y, v202);
    v206.born = p199;
    v206.facing = p200;
    v206.starfall = v205;
    v206.burstScale = HatLevels.Has(p201, "bigBurst") and 1 or 0.6;

    for i = 1, HatLevels.Has(p201, "afterimages") and 3 or 0 do
        local v209 = WorldSprites.Acquire(u8, v202 + 0.01, 0.8);
        local v210;

        if v209 then
            table.insert(v206.ghosts, v209);
            v210 = i;
        else
            v210 = i;
        end;
    end;

    if v205 then
        for i = 1, 4 do
            local v211 = WorldSprites.Acquire(u8, v202 + 0.03, 0.4);
            local v212;

            if v211 then
                table.insert(v206.trail, v211);
                v212 = i;
            else
                v212 = i;
            end;
        end;
    end;

    table.insert(u11, v206);

    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.DungeonToss(p213: vector, p214: table, p215: number, p216: number?, p217: number?, p218: userdata?) -- Line: 686
    -- upvalues: u13 (copy), u9 (copy), WorldSprites (copy), u8 (copy), u16 (ref), RunService (copy), step (copy)
    if #u13 > 28 or #p214 == 0 then
        return;
    end;

    local Z = p213.Z;
    local v219;

    if p218 then
        v219 = u9[p218];
    else
        v219 = nil;
    end;

    local v220;

    if v219 and v219.hatPos then
        v220 = Vector3.new(v219.hatPos.X, v219.hatPos.Y, Z);
    else
        v220 = Vector3.new(p213.X, p213.Y, Z);
    end;

    local v221 = p215 == 3;
    local v222 = { v220 };

    for _, v in ipairs(p214) do
        local Vector3_new_ret = Vector3.new(v.X, v.Y, Z);
        table.insert(v222, Vector3_new_ret);
    end;

    table.insert(v222, v220);
    local v223 = {};
    local v224 = 0;

    for i = 1, #v222 - 1 do
        local v225 = i == 1 and 0.14 or (i == #v222 - 1 and 0.18 or (v221 and 0.1 or 0.08));
        table.insert(v223, v225);
        v224 = v224 + v225;
        local _ = i;
    end;

    local os_clock_ret = os.clock();

    if v219 then
        v219.flyUntil = math.max(v219.flyUntil, os_clock_ret + v224);
    end;

    local v226 = WorldSprites.Acquire(u8, Z + 0.03, 1.1);
    local v227 = {};

    for i = 1, (p216 or 6) >= 3 and 3 or 2 do
        local v228 = WorldSprites.Acquire(u8, Z + 0.02, 0.85);
        local v229;

        if v228 then
            WorldSprites.Style(v228, 0, 1);
            table.insert(v227, v228);
            v229 = i;
        else
            v229 = i;
        end;
    end;

    table.insert(u13, {
        lastSparkAt = 0,
        hat = v226,
        ghosts = v227,
        points = v222,
        segTimes = v223,
        totalTime = v224,
        hitTriggered = {},
        born = os_clock_ret,
        facing = p217 or 1,
        bounce = v221,
        character = p218
    });

    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.DungeonEncore(p230: vector, p231: vector, p232: table, p233: number?, p234: number?) -- Line: 735
    -- upvalues: TileConfig (copy), WorldSprites (copy), u8 (copy), u15 (copy), spawnBurstAnim (copy), Random_new_ret (copy), spawnFallingStar (copy), u16 (ref), RunService (copy), step (copy)
    local Z = p230.Z;
    local Vector3_new_ret = Vector3.new(p231.X, p231.Y + 3.6 * TileConfig.TILE_SIZE_Y, Z + 0.03);
    local v235 = WorldSprites.Acquire(u8, Z + 0.035, 1.35);
    local v236 = {};

    for i = 1, 6 do
        local v237 = WorldSprites.Acquire(u8, Z + 0.04, 0.55);
        local v238;

        if v237 then
            table.insert(v236, v237);
            v238 = i;
        else
            v238 = i;
        end;
    end;

    local v239 = {
        hat = v235,
        twinkles = v236,
        fromPos = Vector3.new(p230.X, p230.Y + 0.6 * TileConfig.TILE_SIZE_Y, Z + 0.03),
        hoverPos = Vector3_new_ret,
        centerPos = Vector3.new(p231.X, p231.Y, Z),
        born = os.clock(),
        duration = p234 or 10,
        nextAmbientAt = os.clock() + 0.9
    };
    table.insert(u15, v239);
    spawnBurstAnim(Vector3_new_ret, 1.2, 0.45, 0.22);
    local v240 = p231.Y + 6.4 * TileConfig.TILE_SIZE_Y;

    for i, v in ipairs(p232) do
        local v241 = (i % 3 - 1) * 0.9 * TileConfig.TILE_SIZE_X + Random_new_ret:NextNumber(-0.4, 0.4) * TileConfig.TILE_SIZE_X;
        local v242 = v.X + v241;
        local math_max_ret = math.max(v240, v.Y + 4.8 * TileConfig.TILE_SIZE_Y);
        spawnFallingStar(Vector3.new(v242, math_max_ret, Z + 0.04), Vector3.new(v.X, v.Y, Z), (i - 1) * 0.055 + 0.06, 0.24, 0.95);
    end;

    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.SuperBreakBurst(p243: vector, p244: boolean?) -- Line: 766
    -- upvalues: spawnBurstAnim (copy), spawnMiniStars (copy), u10 (copy), WorldSprites (copy), u8 (copy), Random_new_ret (copy), u6 (copy), u16 (ref), RunService (copy), step (copy)
    local v245 = p243.Z + 0.04;
    local Vector3_new_ret = Vector3.new(p243.X, p243.Y, v245);
    spawnBurstAnim(Vector3_new_ret, p244 and 1.38 or 1.02, p244 and 0.52 or 0.4, 0);
    spawnMiniStars(Vector3_new_ret, p244 and 8 or 5, p244 and 74 or 56);

    if p244 and #u10 < 140 then
        for i = 1, 6 do
            local v246 = WorldSprites.Acquire(u8, v245, 0.45);

            if not v246 then
                break;
            end;

            local v247 = {
                kind = "glitter",
                sprite = v246
            };
            local v248 = Random_new_ret:NextNumber(-20, 20) * u6;
            local v249 = Random_new_ret:NextNumber(-10, 18) * u6;
            v247.pos = Vector3_new_ret + Vector3.new(v248, v249, 0);
            v247.vel = Vector2.new(Random_new_ret:NextNumber(-18, 18), -Random_new_ret:NextNumber(14, 28));
            v247.born = os.clock() + Random_new_ret:NextNumber(0, 0.1);
            v247.life = Random_new_ret:NextNumber(0.65, 1);
            v247.frame = Random_new_ret:NextInteger(0, 3);
            table.insert(u10, v247);
            local _ = i;
        end;
    end;

    if not u16 and RunService:IsClient() then
        u16 = RunService.RenderStepped:Connect(step);
    end;
end;

function u1.Clear() -- Line: 789
    -- upvalues: u9 (copy), dropWatch (copy), u10 (copy), WorldSprites (copy), u11 (copy), dropShot (copy), u12 (copy), u13 (copy), u14 (copy), u15 (copy), u7 (copy), u8 (copy)
    for _, v in pairs(u9) do
        dropWatch(v);
    end;

    table.clear(u9);

    for _, v in ipairs(u10) do
        WorldSprites.Release(v.sprite);
    end;

    for _, v in ipairs(u11) do
        dropShot(v);
    end;

    for _, v in ipairs(u12) do
        WorldSprites.Release(v.sprite);
    end;

    for _, v in ipairs(u13) do
        local hat = v.hat;

        if hat then
            WorldSprites.Release(hat);
        end;

        for _, v2 in ipairs(v.ghosts) do
            WorldSprites.Release(v2);
        end;
    end;

    for _, v in ipairs(u14) do
        local star = v.star;

        if star then
            WorldSprites.Release(star);
        end;

        for _, v2 in ipairs(v.trail) do
            WorldSprites.Release(v2);
        end;
    end;

    for _, v in ipairs(u15) do
        local hat = v.hat;

        if hat then
            WorldSprites.Release(hat);
        end;

        for _, v2 in ipairs(v.twinkles) do
            WorldSprites.Release(v2);
        end;
    end;

    table.clear(u10);
    table.clear(u11);
    table.clear(u12);
    table.clear(u13);
    table.clear(u14);
    table.clear(u15);
    WorldSprites.Clear(u7);
    WorldSprites.Clear(u8);
end;

return u1;