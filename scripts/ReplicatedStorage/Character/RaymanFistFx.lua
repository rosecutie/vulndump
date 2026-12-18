-- Decompiled with Potassium's decompiler.

local Shared = script.Parent.Parent.Shared;
local AssetImages = require(Shared.AssetImages);
local WorldSprites = require(Shared.WorldSprites);
local u1 = AssetImages.Get("particles.png");
local u2 = {
    Vector2.new(7, 15),
    Vector2.new(8, 15),
    Vector2.new(11, 15),
    Vector2.new(12, 15)
};
local v3 = {};
local u4 = WorldSprites.Layer("RaymanFistHalo");
local u5 = setmetatable({}, {
    __mode = "k"
});

local function dropHalo(p6: table) -- Line: 42
    -- upvalues: WorldSprites (copy)
    if p6.halo then
        WorldSprites.Release(p6.halo);
        p6.halo = nil;
    end;
end;

function v3.Watching(p7: userdata) -- Line: 49
    -- upvalues: u5 (copy)
    return u5[p7] ~= nil;
end;

function v3.Observe(p8: userdata, p9: table) -- Line: 53
    -- upvalues: u5 (copy), WorldSprites (copy), u4 (copy), u2 (copy), u1 (copy)
    local v10 = u5[p8];

    if not p9.worn then
        if v10 then
            if v10.halo then
                WorldSprites.Release(v10.halo);
                v10.halo = nil;
            end;

            u5[p8] = nil;
        end;

        return;
    end;

    if not v10 then
        v10 = {
            halo = nil
        };
        u5[p8] = v10;
    end;

    if not (p9.visible and p9.charging) then
        if v10.halo then
            WorldSprites.Release(v10.halo);
            v10.halo = nil;
        end;

        return;
    end;

    local v11 = p9.center + Vector3.new(p9.hand.X * p9.scale, -p9.hand.Y * p9.scale, 0);

    if not v10.halo then
        v10.halo = WorldSprites.Acquire(u4, v11.Z + 0.16, 0.8);
    end;

    local halo = v10.halo;

    if not halo then
        return;
    end;

    WorldSprites.Fit(u4);
    local v12 = u2[math.clamp(p9.stage + 1, 1, #u2)];
    local v13 = p9.facing < 0;
    WorldSprites.Look(halo, u1, Vector2.new((v12.X + (v13 and 1 or 0)) * 32, v12.Y * 32), Vector2.new(v13 and -32 or 32, 32));
    local v14 = p9.scale * 32;
    WorldSprites.Place(halo, v11.X, v11.Y, v14, v14);
    WorldSprites.Style(halo, p9.age * -720 * p9.facing, 0);
end;

function v3.Clear() -- Line: 91
    -- upvalues: u5 (copy), WorldSprites (copy), u4 (copy)
    for _, v in pairs(u5) do
        if v.halo then
            WorldSprites.Release(v.halo);
            v.halo = nil;
        end;
    end;

    table.clear(u5);
    WorldSprites.Clear(u4);
end;

return v3;