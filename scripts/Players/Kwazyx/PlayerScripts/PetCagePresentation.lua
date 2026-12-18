-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local ItemAtlas = require(Shared:WaitForChild("ItemAtlas"));
local ItemTint = require(Shared:WaitForChild("ItemTint"));
local PetSprites = require(Shared:WaitForChild("PetSprites"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local WorldSprites = require(Shared:WaitForChild("WorldSprites"));
local FOREGROUND = TileConfig.Layers.FOREGROUND;
local u1 = AssetImages.Get("flytopian_pets.png");
local u2 = TileConfig.TILE_SIZE_X / 32;
local Color3_new_ret = Color3.new(1, 1, 1);
local u3 = {};
local u4 = WorldSprites.Layer("BattleCages");
local u5 = WorldSprites.Clock();
local u6 = nil;

local function parseAttr(p7) -- Line: 43
    if typeof(p7) ~= "string" or p7 == "" then
        return nil;
    end;

    local v8 = p7:match("^(%d+):");

    if v8 then
        return tonumber(v8);
    end;

    return nil;
end;

local function releaseVisual(p9: table) -- Line: 49
    -- upvalues: WorldSprites (copy)
    if p9.sprite then
        WorldSprites.Release(p9.sprite);
        p9.sprite = nil;
    end;

    if p9.overlaySprite then
        WorldSprites.Release(p9.overlaySprite);
        p9.overlaySprite = nil;
    end;
end;

local function refreshCage(p10: table) -- Line: 60
    -- upvalues: PetSprites (copy), ItemAtlas (copy), ItemTint (copy), WorldSprites (copy)
    local Attribute = p10.tile:GetAttribute("battlecage_pet");
    local v11;

    if typeof(Attribute) == "string" and Attribute ~= "" then
        local v12 = Attribute:match("^(%d+):");

        if v12 then
            v11 = tonumber(v12);
        else
            v11 = nil;
        end;
    else
        v11 = nil;
    end;

    local v13;

    if v11 then
        v13 = PetSprites[v11];
    else
        v13 = nil;
    end;

    local v14;

    if v11 and not v13 then
        v14 = ItemAtlas[v11];
    else
        v14 = nil;
    end;

    local v15;

    if v14 then
        v15 = ItemTint.Resolve(v14, "icon");
    else
        v15 = nil;
    end;

    p10.petId = v11;
    p10.spec = v13;
    p10.atlasEntry = v14;
    p10.tintSpec = v15;

    if v13 or v14 then
        if not (v15 and v15.hasOverlay) and p10.overlaySprite then
            WorldSprites.Release(p10.overlaySprite);
            p10.overlaySprite = nil;
        end;
    else
        if p10.sprite then
            WorldSprites.Release(p10.sprite);
            p10.sprite = nil;
        end;

        if p10.overlaySprite then
            WorldSprites.Release(p10.overlaySprite);
            p10.overlaySprite = nil;
        end;
    end;
end;

local function track(p16) -- Line: 84
    -- upvalues: FOREGROUND (copy), u6 (ref), u3 (copy), refreshCage (copy)
    if p16.id ~= 3548 or (p16.layer ~= FOREGROUND or (p16.world ~= u6 or u3[p16])) then
        return;
    end;

    local v17 = {
        petId = nil,
        spec = nil,
        atlasEntry = nil,
        tintSpec = nil,
        sprite = nil,
        overlaySprite = nil,
        tile = p16,
        phase = (p16.x * 0.37 + p16.y * 0.19) % 6.283185307179586
    };
    u3[p16] = v17;
    refreshCage(v17);
end;

local function clear() -- Line: 100
    -- upvalues: u3 (copy), WorldSprites (copy), u4 (copy)
    for i in pairs(u3) do
        local v18 = u3[i];

        if v18 then
            u3[i] = nil;

            if v18.sprite then
                WorldSprites.Release(v18.sprite);
                v18.sprite = nil;
            end;

            if v18.overlaySprite then
                WorldSprites.Release(v18.overlaySprite);
                v18.overlaySprite = nil;
            end;
        end;
    end;

    WorldSprites.Clear(u4);
end;

local function follow(p19) -- Line: 105
    -- upvalues: u6 (ref), u3 (copy), WorldSprites (copy), u4 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p19 == u6 then
        return;
    end;

    for i in pairs(u3) do
        local v20 = u3[i];

        if v20 then
            u3[i] = nil;

            if v20.sprite then
                WorldSprites.Release(v20.sprite);
                v20.sprite = nil;
            end;

            if v20.overlaySprite then
                WorldSprites.Release(v20.overlaySprite);
                v20.overlaySprite = nil;
            end;
        end;
    end;

    WorldSprites.Clear(u4);
    u6 = p19;

    if p19 then
        TileIndex.ForEach(track, p19, FOREGROUND);
    end;
end;

local u21 = TileIndex.Added(track);
local u24 = TileIndex.Removed(function(p22) -- Line: 77, Name: untrack
    -- upvalues: u3 (copy), WorldSprites (copy)
    local v23 = u3[p22];

    if not v23 then
        return;
    end;

    u3[p22] = nil;

    if v23.sprite then
        WorldSprites.Release(v23.sprite);
        v23.sprite = nil;
    end;

    if v23.overlaySprite then
        WorldSprites.Release(v23.overlaySprite);
        v23.overlaySprite = nil;
    end;
end);
local u28 = TileIndex.Changed(function(p25: any, p26: string) -- Line: 114
    -- upvalues: u3 (copy), refreshCage (copy)
    local v27 = u3[p25];

    if v27 and p26 == "battlecage_pet" then
        refreshCage(v27);
    end;
end);
local u31 = TileIndex.WorldChanged(function(p29) -- Line: 120
    -- upvalues: u6 (ref), u3 (copy), WorldSprites (copy), u4 (copy), TileIndex (copy), track (copy), FOREGROUND (copy)
    if p29 == u6 then
        return;
    end;

    for i in pairs(u3) do
        local v30 = u3[i];

        if v30 then
            u3[i] = nil;

            if v30.sprite then
                WorldSprites.Release(v30.sprite);
                v30.sprite = nil;
            end;

            if v30.overlaySprite then
                WorldSprites.Release(v30.overlaySprite);
                v30.overlaySprite = nil;
            end;
        end;
    end;

    WorldSprites.Clear(u4);
    u6 = p29;

    if p29 then
        TileIndex.ForEach(track, p29, FOREGROUND);
    end;
end);
local v32 = TileIndex.Current();

if v32 ~= u6 then
    for i in pairs(u3) do
        local v33 = u3[i];

        if v33 then
            u3[i] = nil;

            if v33.sprite then
                WorldSprites.Release(v33.sprite);
                v33.sprite = nil;
            end;

            if v33.overlaySprite then
                WorldSprites.Release(v33.overlaySprite);
                v33.overlaySprite = nil;
            end;
        end;
    end;

    WorldSprites.Clear(u4);
    u6 = v32;

    if v32 then
        TileIndex.ForEach(track, v32, FOREGROUND);
    end;
end;

local function cellRect(p34: number, p35: number, p36: boolean) -- Line: 123
    if p36 then
        return Vector2.new(p34 + 32 - 0.1, p35 + 0.1), Vector2.new(-31.8, 31.8);
    end;

    return Vector2.new(p34 + 0.1, p35 + 0.1), Vector2.new(31.8, 31.8);
end;

local u47 = RunService.PreRender:Connect(function() -- Line: 131
    -- upvalues: u3 (copy), WorldSprites (copy), u5 (copy), u4 (copy), TileMath (copy), u2 (copy), u1 (copy), ItemTint (copy), Color3_new_ret (copy), AssetImages (copy)
    if next(u3) == nil then
        return;
    end;

    local os_clock_ret = os.clock();

    if not WorldSprites.Due(u5, os_clock_ret, WorldSprites.Interval()) then
        return;
    end;

    WorldSprites.Fit(u4);
    local v37 = TileMath.PlaneZ() + 0.0375;

    for _, v in pairs(u3) do
        local spec = v.spec;
        local atlasEntry = v.atlasEntry;

        if spec or atlasEntry then
            local sprite = v.sprite;

            if not sprite then
                sprite = WorldSprites.Acquire(u4, v37);

                if sprite then
                    sprite.label.Name = "Sprite";
                    sprite.label.ZIndex = 3;
                end;

                v.sprite = sprite;
            end;

            if sprite then
                local v38 = TileMath.GridToWorld(v.tile.x, v.tile.y, nil, TileMath.PlaneZ());

                if spec then
                    local v39 = 0;
                    local v40;

                    if spec.flying then
                        v40 = math.floor(os_clock_ret * 8) % 3;
                    else
                        v40 = spec.chew and (math.floor(os_clock_ret * 2) % 4 == 0 and 4 or 0) or v39;
                    end;

                    local v41 = not spec.flying and 0 or math.sin(os_clock_ret * 4.5 + v.phase) * 2 * u2;
                    local Vector2_new_ret = Vector2.new(spec.x + v40 * 32 + 0.1, spec.y + 0.1);
                    local Vector2_new_ret2 = Vector2.new(31.8, 31.8);
                    WorldSprites.Look(sprite, u1, Vector2_new_ret, Vector2_new_ret2);
                    WorldSprites.Place(sprite, v38.X, v38.Y + v41, 26 * u2, 26 * u2);
                    WorldSprites.Style(sprite, 0, 0);
                    local v42;

                    if spec.rainbow then
                        v42 = ItemTint.RainbowColor(os_clock_ret, 2);
                    elseif spec.tint then
                        v42 = spec.tint;
                    else
                        v42 = Color3_new_ret;
                    end;

                    WorldSprites.Tint(sprite, v42);
                elseif atlasEntry then
                    local v43 = AssetImages.Get(atlasEntry.iconSheet or atlasEntry.sheet);
                    local v44 = Vector2.new(atlasEntry.x, atlasEntry.y) + (atlasEntry.iconOffset or Vector2.zero);
                    local v45 = math.sin(os_clock_ret * 3 + v.phase) * 1.5 * u2;
                    local Vector2_new_ret = Vector2.new(v44.X + 0.1, v44.Y + 0.1);
                    local Vector2_new_ret2 = Vector2.new(31.8, 31.8);
                    WorldSprites.Look(sprite, v43, Vector2_new_ret, Vector2_new_ret2);
                    WorldSprites.Place(sprite, v38.X, v38.Y + v45, 26 * u2, 26 * u2);
                    WorldSprites.Style(sprite, 0, 0);
                    local tintSpec = v.tintSpec;
                    local v46;

                    if tintSpec and tintSpec.rainbow then
                        v46 = ItemTint.RainbowColor(os_clock_ret, tintSpec.rainbowRate or 2);
                    elseif tintSpec and tintSpec.base then
                        v46 = tintSpec.base;
                    else
                        v46 = Color3_new_ret;
                    end;

                    WorldSprites.Tint(sprite, v46);

                    if tintSpec and tintSpec.hasOverlay then
                        local overlaySprite = v.overlaySprite;

                        if not overlaySprite then
                            overlaySprite = WorldSprites.Acquire(u4, v37);

                            if overlaySprite then
                                overlaySprite.label.Name = "PetOverlay";
                                overlaySprite.label.ZIndex = 4;
                            end;

                            v.overlaySprite = overlaySprite;
                        end;

                        if overlaySprite then
                            local Vector2_new_ret3 = Vector2.new(v44.X + 32 + 0.1, v44.Y + 0.1);
                            local Vector2_new_ret4 = Vector2.new(31.8, 31.8);
                            WorldSprites.Look(overlaySprite, v43, Vector2_new_ret3, Vector2_new_ret4);
                            WorldSprites.Place(overlaySprite, v38.X, v38.Y + v45, 26 * u2, 26 * u2);
                            WorldSprites.Style(overlaySprite, 0, 0);
                            WorldSprites.Tint(overlaySprite, tintSpec.overlay or ItemTint.WHITE);
                        end;
                    end;
                end;
            end;
        end;
    end;
end);
script.Destroying:Once(function() -- Line: 205
    -- upvalues: u47 (copy), u21 (copy), u24 (copy), u28 (copy), u31 (copy), u3 (copy), WorldSprites (copy), u4 (copy)
    u47:Disconnect();
    u21();
    u24();
    u28();
    u31();

    for i in pairs(u3) do
        local v48 = u3[i];

        if v48 then
            u3[i] = nil;

            if v48.sprite then
                WorldSprites.Release(v48.sprite);
                v48.sprite = nil;
            end;

            if v48.overlaySprite then
                WorldSprites.Release(v48.overlaySprite);
                v48.overlaySprite = nil;
            end;
        end;
    end;

    WorldSprites.Clear(u4);
end);