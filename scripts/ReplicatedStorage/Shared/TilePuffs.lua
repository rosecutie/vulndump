-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local AssetImages = require(script.Parent.AssetImages);
local GraphicsSettings = require(script.Parent.GraphicsSettings);
local TileConfig = require(script.Parent.TileConfig);
local WorldSprites = require(script.Parent.WorldSprites);
local v1 = {
    PLACE = {
        first = 0,
        frames = 10,
        startScale = 0.66,
        core = 3.6,
        coreTime = 0.28,
        count = 6,
        rise = 0.3,
        radius = NumberRange.new(0.7, 1.1),
        size = NumberRange.new(2.2, 3),
        drift = NumberRange.new(0.5, 0.85),
        time = NumberRange.new(0.24, 0.3)
    }
};
v1.CONSUME = {
    first = 5,
    frames = 5,
    startScale = 0.9,
    core = v1.PLACE.core,
    coreTime = v1.PLACE.coreTime,
    count = v1.PLACE.count,
    rise = v1.PLACE.rise,
    radius = v1.PLACE.radius,
    size = v1.PLACE.size,
    drift = v1.PLACE.drift,
    time = v1.PLACE.time
};
v1.BUILD_TIME = 0.5;
local math_round_ret = math.round(v1.BUILD_TIME / 0.05);
local u2 = 16 * TileConfig.TILE_SIZE_X / 32;
local u3 = TileConfig.TILE_SIZE_X * 2;
local u4 = AssetImages.Get("particles.png");
local Vector2_new_ret = Vector2.new(32, 32);
local u5 = {};

for i = 0, 9 do
    u5[i] = Vector2.new(i * 32, 0);
    local _ = i;
end;

local u6 = TileConfig.TILE_SIZE_X * 2;
local u7 = WorldSprites.Layer("TilePuffs");
local u8 = WorldSprites.Clock();
local u9 = {};
local Random_new_ret = Random.new();

local function inView(p10: vector) -- Line: 89
    -- upvalues: u6 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local v11 = Position.Z - p10.Z;

    if v11 <= 0 then
        return false;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v12 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    local v13 = v11 * math.tan(v12);
    local v14 = v13 * ViewportSize.X / math.max(ViewportSize.Y, 1);
    local v15;

    if math.abs(p10.X - Position.X) <= v14 + u6 then
        v15 = math.abs(p10.Y - Position.Y) <= v13 + u6;
    else
        v15 = false;
    end;

    return v15;
end;

local function skipped(p16: number) -- Line: 103
    -- upvalues: Random_new_ret (copy)
    local v17;

    if p16 < 1 then
        v17 = p16 <= 0 and true or p16 < Random_new_ret:NextNumber();
    else
        v17 = false;
    end;

    return v17;
end;

local function add(p18: vector, p19: number, p20: number, p21, p22, p23: number, p24: number, p25: number, p26: number, p27: number, p28: boolean, p29: number) -- Line: 107
    -- upvalues: u9 (copy)
    table.insert(u9, {
        sprite = nil,
        x = p18.X + p21.X,
        y = p18.Y + p21.Y,
        z = p18.Z + 1.2,
        dx = p22.X,
        dy = p22.Y,
        from = p23 * p24,
        to = p23,
        angle = p25,
        born = p27,
        life = p26,
        first = p19,
        frames = p20,
        build = p28,
        share = p29
    });
end;

function v1.Burst(p30: vector, p31: table, p32: boolean?) -- Line: 121
    -- upvalues: inView (copy), GraphicsSettings (copy), Random_new_ret (copy), add (copy)
    if not inView(p30) then
        return;
    end;

    local v33 = GraphicsSettings.Detail();
    local v34 = p32 and 2 or 1;
    local os_clock_ret = os.clock();
    local v35;

    if v33 < 1 then
        v35 = v33 <= 0 and true or v33 < Random_new_ret:NextNumber();
    else
        v35 = false;
    end;

    if not v35 then
        add(p30, p31.first, p31.frames, Vector2.zero, Vector2.new(0, p31.rise), p31.core, p31.startScale, Random_new_ret:NextNumber(-30, 30), p31.coreTime, os_clock_ret, false, v34);
    end;

    local v36 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v37;

    if p32 then
        v37 = p31.count;
    else
        v37 = math.ceil(p31.count * 0.3333333333333333);
    end;

    for i = 1, v37 do
        local v38 = v36 + (i + Random_new_ret:NextNumber(-0.3, 0.3)) * 3.141592653589793 * 2 / v37;
        local v39;

        if v33 < 1 then
            v39 = v33 <= 0 and true or v33 < Random_new_ret:NextNumber();
        else
            v39 = false;
        end;

        local v40;

        if v39 then
            v40 = i;
        else
            local Vector2_new_ret2 = Vector2.new(math.cos(v38), (math.sin(v38)));
            add(p30, p31.first, p31.frames, Vector2_new_ret2 * Random_new_ret:NextNumber(p31.radius.Min, p31.radius.Max), Vector2_new_ret2 * Random_new_ret:NextNumber(p31.drift.Min, p31.drift.Max) + Vector2.new(0, p31.rise), Random_new_ret:NextNumber(p31.size.Min, p31.size.Max), p31.startScale, Random_new_ret:NextNumber(0, 360), Random_new_ret:NextNumber(p31.time.Min, p31.time.Max), os_clock_ret, false, v34);
            v40 = i;
        end;
    end;
end;

function v1.Build(p41: vector, p42: boolean?) -- Line: 145
    -- upvalues: inView (copy), GraphicsSettings (copy), math_round_ret (copy), Random_new_ret (copy), u2 (copy), add (copy), TileConfig (copy)
    if not inView(p41) then
        return;
    end;

    local v43 = GraphicsSettings.Detail();
    local os_clock_ret = os.clock();
    local v44 = p42 and 2 or 1;

    for i = 1, math_round_ret do
        local v45;

        if p42 or i % 3 == 1 then
            local v46;

            if v43 < 1 then
                v46 = v43 <= 0 and true or v43 < Random_new_ret:NextNumber();
            else
                v46 = false;
            end;

            if v46 then
                v45 = i;
            else
                add(p41, 1, 8, Vector2.new(Random_new_ret:NextNumber(-u2, u2), Random_new_ret:NextNumber(-u2, u2)), Vector2.zero, TileConfig.TILE_SIZE_X, 1, Random_new_ret:NextNumber(0, 360), 0.5, os_clock_ret + i * 0.05, true, v44);
                v45 = i;
            end;
        else
            v45 = i;
        end;
    end;
end;

function v1.Break(p47: vector, p48: boolean?) -- Line: 160
    -- upvalues: inView (copy), GraphicsSettings (copy), Random_new_ret (copy), add (copy), u3 (copy)
    if inView(p47) then
        local v49 = GraphicsSettings.Detail();
        local v50;

        if v49 < 1 then
            v50 = v49 <= 0 and true or v49 < Random_new_ret:NextNumber();
        else
            v50 = false;
        end;

        if not v50 then
            add(p47, 1, 8, Vector2.zero, Vector2.zero, u3, 1, Random_new_ret:NextNumber(0, 360), 0.5, os.clock(), true, p48 and 2 or 1);
        end;
    end;
end;

local function remove(p51: number) -- Line: 166
    -- upvalues: u9 (copy), WorldSprites (copy)
    local sprite = u9[p51].sprite;

    if sprite then
        WorldSprites.Release(sprite);
    end;

    u9[p51] = u9[#u9];
    u9[#u9] = nil;
end;

RunService:BindToRenderStep("TilePuffs", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 173, Name: step
    -- upvalues: u9 (copy), WorldSprites (copy), u8 (copy), GraphicsSettings (copy), u7 (copy), u4 (copy), u5 (copy), Vector2_new_ret (copy)
    if #u9 == 0 then
        return;
    end;

    local os_clock_ret = os.clock();

    if not WorldSprites.Due(u8, os_clock_ret, GraphicsSettings.ParticleInterval()) then
        return;
    end;

    WorldSprites.Fit(u7);
    local v52 = 1;

    while true do
        while true do
            if v52 > #u9 then
                return;
            end;

            local v53 = u9[v52];
            local v54 = os_clock_ret - v53.born;

            if v53.life <= v54 then
                break;
            end;

            if v54 < 0 then
                v52 = v52 + 1;
            else
                local v55;
                local v55, v52;
                local v56 = 0;

                while true do
                    if v56 == 0 then
                        v56 = -1;
                        v55 = v53.sprite;

                        if v55 then
                            v56 = 1;
                            continue;
                        end;

                        v55 = WorldSprites.Acquire(u7, v53.z, v53.share);

                        if v55 then
                            v53.sprite = v55;
                            v56 = 1;
                            continue;
                        end;

                        local sprite = u9[v52].sprite;

                        if sprite then
                            WorldSprites.Release(sprite);
                        end;

                        u9[v52] = u9[#u9];
                        u9[#u9] = nil;
                        v56 = 2;
                        continue;
                    elseif v56 == 1 then
                        v56 = -1;

                        if v53.build then
                            local v57 = math.floor(v54 * 16) + 1;
                            local math_min_ret = math.min(v57, 8);
                            WorldSprites.Look(v55, u4, u5[math_min_ret], Vector2_new_ret);
                            WorldSprites.Place(v55, v53.x, v53.y, v53.to, v53.to);
                            WorldSprites.Style(v55, (v53.angle + 360 * v54) % 360, 0);
                        else
                            local v58 = v54 / v53.life;
                            local v59 = 1 - (1 - v58) * (1 - v58);
                            local math_clamp_ret = math.clamp((v58 - 0.38) / 0.62, 0, 1);
                            local v60 = v53.from + (v53.to - v53.from) * v59;
                            local math_floor_ret = math.floor(v58 * v53.frames);
                            local math_min_ret = math.min(math_floor_ret, v53.frames - 1);
                            WorldSprites.Look(v55, u4, u5[v53.first + math_min_ret], Vector2_new_ret);
                            WorldSprites.Place(v55, v53.x + v53.dx * v59, v53.y + v53.dy * v59, v60, v60);
                            WorldSprites.Style(v55, v53.angle + 18 * v59, math_clamp_ret * math_clamp_ret);
                        end;

                        v52 = v52 + 1;
                        v56 = 2;
                        continue;
                    elseif v56 == 2 then
                        v56 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        local sprite = u9[v52].sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        u9[v52] = u9[#u9];
        u9[#u9] = nil;
    end;
end);

function v1.Clear() -- Line: 224
    -- upvalues: u9 (copy), WorldSprites (copy), u7 (copy)
    for i = #u9, 1, -1 do
        local sprite = u9[i].sprite;

        if sprite then
            WorldSprites.Release(sprite);
        end;

        u9[i] = u9[#u9];
        u9[#u9] = nil;
        local _ = i;
    end;

    WorldSprites.Clear(u7);
end;

return v1;