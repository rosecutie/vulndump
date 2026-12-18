-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local TileConfig = require(Shared.TileConfig);
local WorldSprites = require(Shared.WorldSprites);
local u1 = TileConfig.TILE_SIZE_Y / 32;
local u2 = AssetImages.Get("particles.png");
local Vector2_new_ret = Vector2.new(128, 448);
local Vector2_new_ret2 = Vector2.new(32, 32);
local u3 = 32 * u1;
local Vector3_new_ret = Vector3.new(0, -120 * u1, 0);
local u4 = {};
u4.__index = u4;

function u4.new() -- Line: 34
    -- upvalues: WorldSprites (copy), u4 (copy)
    local v5 = {
        layer = WorldSprites.Layer("FireHoseSpray"),
        clock = WorldSprites.Clock(),
        active = {},
        random = Random.new()
    };

    return setmetatable(v5, u4);
end;

function u4.Clear(p6) -- Line: 39
    -- upvalues: WorldSprites (copy)
    for _, v in ipairs(p6.active) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(p6.active);
end;

function u4.Emit(p7: any, p8: vector, p9: vector, p10: number) -- Line: 46
    -- upvalues: WorldSprites (copy), u2 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u1 (copy)
    local Vector3_new_ret2 = Vector3.new(p9.X - p8.X, p9.Y - p8.Y, 0);
    local math_atan2_ret = math.atan2(Vector3_new_ret2.Y, Vector3_new_ret2.X);

    for i = 1, 2 do
        if #p7.active >= 256 then
            return;
        end;

        local v11 = WorldSprites.Acquire(p7.layer, p8.Z);

        if not v11 then
            return;
        end;

        WorldSprites.Look(v11, u2, Vector2_new_ret, Vector2_new_ret2);
        local v12 = p7.random:NextNumber(-5, 5);
        local v13 = math_atan2_ret + math.rad(v12);
        local v14 = Vector3_new_ret2.Magnitude / 0.2 * (i == 1 and 1 or 0.75);
        local v15 = p7.random:NextNumber(-20, 20);
        local v16 = p7.random:NextNumber(-20, 20);
        local v17 = Vector3.new(v15, v16, 0) * u1;
        local math_cos_ret = math.cos(v13);
        local math_sin_ret = math.sin(v13);
        local v18 = Vector3.new(math_cos_ret, math_sin_ret, 0) * v14 + v17;
        local v19 = p7.random:NextNumber(0, 6.283185307179586);
        local math_cos_ret2 = math.cos(v19);
        local math_sin_ret2 = math.sin(v19);
        local v20 = Vector3.new(math_cos_ret2, math_sin_ret2, 0) * (60 * u1);
        table.insert(p7.active, {
            sprite = v11,
            origin = p8,
            velocity = v18,
            splashVelocity = v20,
            born = p10
        });
        local _ = i;
    end;
end;

function u4.Step(p21: any, p22: number) -- Line: 67
    -- upvalues: WorldSprites (copy), Vector3_new_ret (copy), u3 (copy)
    if #p21.active == 0 then
        return;
    end;

    if not WorldSprites.Due(p21.clock, os.clock(), WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(p21.layer);

    for i = #p21.active, 1, -1 do
        local v23 = p21.active[i];
        local math_max_ret = math.max(0, p22 - v23.born);
        local v24 = math_max_ret - 0.2;
        local v25;

        if v24 >= 1 then
            WorldSprites.Release(v23.sprite);
            p21.active[i] = p21.active[#p21.active];
            p21.active[#p21.active] = nil;
            v25 = i;
        else
            local velocity = v23.velocity;
            local v26 = v23.origin + velocity * math.min(math_max_ret, 0.2);

            if v24 > 0 then
                velocity = v23.splashVelocity + Vector3_new_ret * v24;
                v26 = v26 + (v23.splashVelocity * v24 + Vector3_new_ret * (v24 * v24 * 0.5));
            end;

            WorldSprites.Place(v23.sprite, v26.X, v26.Y, u3, u3);
            local Style = WorldSprites.Style;
            local sprite = v23.sprite;
            local math_atan2_ret = math.atan2(-velocity.Y, velocity.X);
            Style(sprite, math.deg(math_atan2_ret), (math.max(0, v24 / 1)));
            v25 = i;
        end;
    end;
end;

return u4;