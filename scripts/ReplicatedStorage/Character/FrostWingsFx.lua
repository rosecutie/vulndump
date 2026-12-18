-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local TileConfig = require(Shared.TileConfig);
local WorldSprites = require(Shared.WorldSprites);
local v1 = {
    ITEM = 17208
};
local u2 = AssetImages.Get("frost_wings_fx.png");
local u3 = TileConfig.TILE_SIZE_Y / 32;
local Random_new_ret = Random.new();
local u4 = WorldSprites.Layer("FrostWings");
local u5 = {};
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = nil;

local function step() -- Line: 35
    -- upvalues: u5 (copy), u7 (ref), WorldSprites (copy), u4 (copy), u2 (copy), u3 (copy)
    if #u5 == 0 then
        if u7 then
            u7:Disconnect();
            u7 = nil;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    WorldSprites.Fit(u4);

    for i = #u5, 1, -1 do
        local v8 = u5[i];
        local v9 = os_clock_ret - v8.born;
        local v10;

        if v8.life <= v9 then
            WorldSprites.Release(v8.sprite);
            table.remove(u5, i);
            v10 = i;
        elseif v9 < 0 then
            WorldSprites.Style(v8.sprite, 0, 1);
            v10 = i;
        else
            local v11 = v9 / v8.life;

            if v8.kind == "feather" then
                local v12 = v8.phase or 0;
                local v13 = v8.speed or 24;
                WorldSprites.Look(v8.sprite, u2, Vector2.new(0, 64), Vector2.new(16, 16));
                local v14 = v8.pos.X + math.sin(v9 * 5 + v12) * 4 * u3;
                WorldSprites.Place(v8.sprite, v14, v8.pos.Y - v13 * v9 * u3, 16 * u3, 16 * u3);
                local Style = WorldSprites.Style;
                local sprite = v8.sprite;
                local v15 = math.sin(v9 * 4 + v12) * 0.9 + 1.2;
                Style(sprite, math.deg(v15), v11 * v11);
                v10 = i;
            elseif v8.kind == "ring" then
                local math_floor_ret = math.floor(v11 * 6);
                local math_min_ret = math.min(5, math_floor_ret);
                WorldSprites.Look(v8.sprite, u2, Vector2.new(math_min_ret * 72, 0), Vector2.new(72, 20));
                WorldSprites.Place(v8.sprite, v8.pos.X, v8.pos.Y - v11 * 6 * u3, 72 * u3, 20 * u3);
                WorldSprites.Style(v8.sprite, 0, v11);
                v10 = i;
            else
                local math_floor_ret = math.floor(v11 * 7);
                local math_min_ret = math.min(6, math_floor_ret);
                WorldSprites.Look(v8.sprite, u2, Vector2.new(math_min_ret * 56 + (v8.flip and 56 or 0), 24), Vector2.new(v8.flip and -56 or 56, 40));
                WorldSprites.Place(v8.sprite, v8.pos.X, v8.pos.Y, 56 * u3, 40 * u3);
                WorldSprites.Style(v8.sprite, 0, v11 * v11);
                v10 = i;
            end;
        end;
    end;
end;

local function burst(p16: vector, p17: number, p18: number) -- Line: 81
    -- upvalues: u5 (copy), WorldSprites (copy), u4 (copy), u3 (copy), Random_new_ret (copy), u7 (ref), RunService (copy), step (copy)
    if #u5 > 80 then
        return;
    end;

    local v19 = p16 + Vector3.new(0, p17 * -18, 0.17);
    local os_clock_ret = os.clock();
    local v20 = WorldSprites.Acquire(u4, v19.Z, 0.8);

    if v20 then
        table.insert(u5, {
            kind = "ring",
            life = 0.35,
            flip = false,
            sprite = v20,
            pos = v19,
            born = os_clock_ret
        });
    end;

    local v21 = WorldSprites.Acquire(u4, v19.Z + 0.002, 0.8);

    if v21 then
        local v22 = {
            kind = "puff",
            life = 0.45,
            sprite = v21,
            pos = v19 + Vector3.new((p18 < 0 and 1 or -1) * 10 * u3, 2 * u3, 0),
            born = os_clock_ret,
            flip = p18 >= 0
        };
        table.insert(u5, v22);
    end;

    for i = 1, 8 do
        local v23 = WorldSprites.Acquire(u4, p16.Z + 0.06, 0.5);

        if not v23 then
            break;
        end;

        local v24 = Random_new_ret:NextNumber(-35, 35) * p17;
        local v25 = (2 + Random_new_ret:NextNumber(-10, 10)) * p17;
        local v26 = p16 + Vector3.new(v24, v25, 0.06);
        local v27 = {
            kind = "feather",
            flip = false,
            sprite = v23,
            pos = v26,
            born = os_clock_ret + 0.1,
            life = Random_new_ret:NextNumber(0.7, 1.1),
            phase = Random_new_ret:NextNumber(0, 6),
            speed = Random_new_ret:NextNumber(18, 32)
        };
        table.insert(u5, v27);
        local _ = i;
    end;

    if not u7 and RunService:IsClient() then
        u7 = RunService.RenderStepped:Connect(step);
    end;
end;

function v1.Observe(p28: userdata, p29: table) -- Line: 107
    -- upvalues: u6 (copy), burst (copy)
    local Attribute = p28:GetAttribute("TopianAirJumpAt");

    if typeof(Attribute) ~= "number" then
        return;
    end;

    local v30 = u6[p28];
    u6[p28] = Attribute;

    if v30 ~= nil and (v30 < Attribute and (p29.worn and p29.visible)) then
        burst(p29.center, p29.scale, p29.facing);
    end;
end;

function v1.Clear() -- Line: 117
    -- upvalues: u5 (copy), WorldSprites (copy), u4 (copy)
    for _, v in ipairs(u5) do
        WorldSprites.Release(v.sprite);
    end;

    table.clear(u5);
    WorldSprites.Clear(u4);
end;

return v1;