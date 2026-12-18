-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
require(script.Parent.ItemAtlas);
local ItemTint = require(script.Parent.ItemTint);
local GuildLockArt = require(script.Parent.GuildLockArt);
local u7 = {
    Sprite = function(p1: userdata, p2: string, p3, p4: number, p5) -- Line: 11, Name: Sprite
        -- upvalues: AssetImages (copy)
        local v6;

        if typeof(p1) == "table" then
            v6 = p1:Create("ImageLabel");
        else
            v6 = Instance.new("ImageLabel");
        end;

        v6.BackgroundTransparency = 1;
        v6.Image = AssetImages.Get(p2);
        v6.ImageRectOffset = p3 + Vector2.new(0.1, 0.1);
        v6.ImageRectSize = Vector2.new(p4 - 0.2, p4 - 0.2);
        v6.ResampleMode = Enum.ResamplerMode.Pixelated;
        v6.Size = p5;
        v6.Parent = p1;

        return v6;
    end,

    SEED_SCALE = 0.75,
    SEED_OVERLAY_SHADE = 0.78
};

local function shade(p8, p9: number) -- Line: 35
    return Color3.new(p8.R * p9, p8.G * p9, p8.B * p9);
end;

function u7.Draw(u10: userdata, p11: any, u12, u13: boolean?, p14: number?, p15: boolean?, p16: any) -- Line: 41
    -- upvalues: u7 (copy), ItemTint (copy), GuildLockArt (copy)
    local function layer(p17: string, p18, p19: number, p20: number?) -- Line: 43
        -- upvalues: u7 (ref), u10 (copy), u12 (copy), u13 (copy)
        local v21 = p20 or 1;
        local Sprite = u7.Sprite;
        local v22;

        if v21 == 1 then
            v22 = u12;
        else
            v22 = UDim2.new(u12.X.Scale * v21, u12.X.Offset * v21, u12.Y.Scale * v21, u12.Y.Offset * v21);
        end;

        local v23 = Sprite(u10, p17, p18, p19, v22);

        if not u13 then
            if v21 ~= 1 then
                v23.AnchorPoint = Vector2.new(0.5, 0.5);
                v23.Position = UDim2.new(u12.X.Scale / 2, u12.X.Offset / 2, u12.Y.Scale / 2, u12.Y.Offset / 2);
            end;

            return v23;
        end;

        v23.AnchorPoint = Vector2.new(0.5, 0.5);
        v23.Position = UDim2.fromScale(0.5, 0.5);

        return v23;
    end;

    local seed = p11.seed;

    if seed then
        local v24 = p14 or u7.SEED_SCALE;
        local v25 = layer("seed.png", Vector2.new(seed.base * 16, 0), 16, v24);
        v25.Name = "SeedBase";
        v25.ImageColor3 = seed.baseColor;
        local v26 = layer("seed.png", Vector2.new(seed.overlay * 16, 16), 16, v24);
        v26.Name = "SeedOverlay";
        local overlayColor = seed.overlayColor;
        local SEED_OVERLAY_SHADE = u7.SEED_OVERLAY_SHADE;
        v26.ImageColor3 = Color3.new(overlayColor.R * SEED_OVERLAY_SHADE, overlayColor.G * SEED_OVERLAY_SHADE, overlayColor.B * SEED_OVERLAY_SHADE);
        v26.ZIndex = 2;

        return;
    end;

    local v27 = p11.iconSheet or p11.sheet;

    if typeof(v27) ~= "string" or v27 == "" then
        return;
    end;

    local v28 = Vector2.new(p11.x, p11.y) + (p11.iconOffset or Vector2.zero);

    if v27 == "tiles_page5.png" and (v28.X == 0 and v28.Y == 320) then
        layer(v27, v28 + Vector2.new(0, 32), 32).Name = "RevolverCones";
        local v29 = layer(v27, v28, 32);
        v29.Name = "ItemIcon";
        v29.ZIndex = 2;

        return;
    end;

    local v30 = layer(v27, v28, 32);
    v30.Name = "ItemIcon";
    v30.ZIndex = 1;
    local v31 = not p15 and ItemTint.Resolve(p11, p16 or "icon");

    if v31 then
        if v31.rainbow then
            ItemTint.TrackRainbow(v30, v31.rainbowRate);
        elseif v31.base then
            v30.ImageColor3 = v31.base;
        end;

        if v31.hasOverlay then
            local v32 = layer(v27, v28 + Vector2.new(32, 0), 32);
            v32.Name = "ItemOverlay";
            v32.ZIndex = 2;

            if v31.overlay then
                v32.ImageColor3 = v31.overlay;
            end;
        end;
    end;

    if v27 == GuildLockArt.SHEET and v28 == GuildLockArt.Frame(1) then
        local v33 = layer(v27, GuildLockArt.Pips(1), 32);
        v33.Name = "GuildLockPips";
        v33.ZIndex = 2;
        local v34 = layer(v27, GuildLockArt.Cap(0), 32);
        v34.Name = "GuildLockCap";
        v34.ZIndex = 2;
    end;

    if p11.kind == 69 or p11.kind == 71 then
        local v35 = layer("tiles_page5.png", Vector2.new(384, 32), 32);
        v35.Name = "SteampunkFrame";
        v35.ZIndex = 2;
    end;
end;

return u7;