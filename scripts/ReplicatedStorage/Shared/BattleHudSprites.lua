-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local u1 = {
    SHEET = AssetImages.Get("battle_hud.png")
};

local function cakeIcon(p2: number, p3: number, p4: number) -- Line: 15
    -- upvalues: AssetImages (copy)
    return {
        x = p2,
        y = p3,
        w = p4,
        h = p4,
        sheet = AssetImages.Get("zz_ice_cake.png")
    };
end;

local function hareIcon(p5: number, p6: number, p7: number) -- Line: 19
    -- upvalues: AssetImages (copy)
    return {
        x = p5,
        y = p6,
        w = p7,
        h = p7,
        sheet = AssetImages.Get("zzz_lunara.png")
    };
end;

local function batIcon(p8: number, p9: number, p10: number) -- Line: 23
    -- upvalues: AssetImages (copy)
    return {
        x = p8,
        y = p9,
        w = p10,
        h = p10,
        sheet = AssetImages.Get("zzz_vesper.png")
    };
end;

local function icon(p11: number, p12: number) -- Line: 27
    return {
        w = 32,
        h = 32,
        x = p11,
        y = p12
    };
end;

u1.ABILITY = table.freeze({
    ["Ember Snap"] = {
        x = 0,
        y = 0,
        w = 32,
        h = 32
    },
    ["Flame Sweep"] = {
        x = 0,
        y = 32,
        w = 32,
        h = 32
    },
    ["Inferno Breath"] = {
        x = 0,
        y = 64,
        w = 32,
        h = 32
    },
    ["Spark Peck"] = {
        x = 32,
        y = 0,
        w = 32,
        h = 32
    },
    ["Cinder Renewal"] = {
        x = 32,
        y = 32,
        w = 32,
        h = 32
    },
    ["Ashes Reborn"] = {
        x = 32,
        y = 64,
        w = 32,
        h = 32
    },
    ["Frost Nip"] = {
        x = 64,
        y = 0,
        w = 32,
        h = 32
    },
    ["Glacial Lance"] = {
        x = 64,
        y = 32,
        w = 32,
        h = 32
    },
    ["Absolute Zero"] = {
        x = 64,
        y = 64,
        w = 32,
        h = 32
    },
    ["Bubble Splash"] = {
        x = 96,
        y = 0,
        w = 32,
        h = 32
    },
    ["Soothing Tide"] = {
        x = 96,
        y = 32,
        w = 32,
        h = 32
    },
    ["Spring Surge"] = {
        x = 96,
        y = 64,
        w = 32,
        h = 32
    },
    ["Pebble Toss"] = {
        x = 128,
        y = 0,
        w = 32,
        h = 32
    },
    ["Granite Guard"] = {
        x = 128,
        y = 32,
        w = 32,
        h = 32
    },
    ["Tectonic Slam"] = {
        x = 128,
        y = 64,
        w = 32,
        h = 32
    },
    ["Tusk Bash"] = {
        x = 160,
        y = 0,
        w = 32,
        h = 32
    },
    ["Quake Stomp"] = {
        x = 160,
        y = 32,
        w = 32,
        h = 32
    },
    Stampede = {
        x = 160,
        y = 64,
        w = 32,
        h = 32
    },
    ["Wing Gust"] = {
        x = 192,
        y = 0,
        w = 32,
        h = 32
    },
    Tailwind = {
        x = 192,
        y = 32,
        w = 32,
        h = 32
    },
    ["Gale Chorus"] = {
        x = 192,
        y = 64,
        w = 32,
        h = 32
    },
    ["Shadow Scratch"] = {
        x = 224,
        y = 0,
        w = 32,
        h = 32
    },
    ["Hex Pounce"] = {
        x = 224,
        y = 32,
        w = 32,
        h = 32
    },
    ["Nine-Lives Ambush"] = {
        x = 224,
        y = 64,
        w = 32,
        h = 32
    },
    ["Paw Swipe"] = {
        x = 256,
        y = 0,
        w = 32,
        h = 32
    },
    ["Fetch!"] = {
        x = 256,
        y = 32,
        w = 32,
        h = 32
    },
    ["Good Boy!"] = {
        x = 256,
        y = 64,
        w = 32,
        h = 32
    },
    ["Tail Flick"] = {
        x = 288,
        y = 0,
        w = 32,
        h = 32
    },
    Foxfire = {
        x = 288,
        y = 32,
        w = 32,
        h = 32
    },
    ["Nine-Tail Blaze"] = {
        x = 288,
        y = 64,
        w = 32,
        h = 32
    },
    ["Shell Bash"] = {
        x = 320,
        y = 0,
        w = 32,
        h = 32
    },
    ["Tidal Carapace"] = {
        x = 320,
        y = 32,
        w = 32,
        h = 32
    },
    ["Riptide Bastion"] = {
        x = 320,
        y = 64,
        w = 32,
        h = 32
    },
    ["Antler Prod"] = {
        x = 352,
        y = 0,
        w = 32,
        h = 32
    },
    ["Verdant Bloom"] = {
        x = 352,
        y = 32,
        w = 32,
        h = 32
    },
    ["Grove Awakening"] = {
        x = 352,
        y = 64,
        w = 32,
        h = 32
    },
    ["Talon Rake"] = {
        x = 384,
        y = 0,
        w = 32,
        h = 32
    },
    ["Gale Dive"] = {
        x = 384,
        y = 32,
        w = 32,
        h = 32
    },
    ["Thunderhead Strike"] = {
        x = 384,
        y = 64,
        w = 32,
        h = 32
    },
    ["Dust Flutter"] = {
        x = 416,
        y = 0,
        w = 32,
        h = 32
    },
    ["Lantern Glow"] = {
        x = 416,
        y = 32,
        w = 32,
        h = 32
    },
    ["Midnight Beacon"] = {
        x = 416,
        y = 64,
        w = 32,
        h = 32
    },
    ["Order: Flare Propulsion"] = {
        x = 448,
        y = 0,
        w = 32,
        h = 32
    },
    ["Order: Aerial Bombardment"] = {
        x = 448,
        y = 32,
        w = 32,
        h = 32
    },
    ["Complete Combustion"] = {
        x = 448,
        y = 64,
        w = 32,
        h = 32
    },
    ["Pyrogenic Decimation"] = {
        x = 480,
        y = 0,
        w = 32,
        h = 32
    },
    ["Deathstar Overload"] = {
        x = 480,
        y = 32,
        w = 32,
        h = 32
    },
    ["Meteoric Entry"] = {
        x = 480,
        y = 64,
        w = 32,
        h = 32
    },
    ["Tempo Tap"] = {
        x = 512,
        y = 0,
        w = 32,
        h = 32
    },
    ["Halftime Bounce"] = {
        x = 512,
        y = 32,
        w = 32,
        h = 32
    },
    ["Grand Encore"] = {
        x = 512,
        y = 64,
        w = 32,
        h = 32
    },
    ["Snow Puff"] = {
        x = 480,
        y = 128,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zz_ice_cake.png")
    },
    ["Sugar Shell"] = {
        x = 448,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zz_ice_cake.png")
    },
    ["Frosting Flurry"] = {
        x = 480,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zz_ice_cake.png")
    },
    Moonpetal = {
        x = 480,
        y = 128,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_lunara.png")
    },
    ["Gentle Embrace"] = {
        x = 448,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_lunara.png")
    },
    ["A Wish Beneath the Moon"] = {
        x = 480,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_lunara.png")
    },
    ["Ruby Pulse"] = {
        x = 480,
        y = 128,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_vesper.png")
    },
    Heartstring = {
        x = 448,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_vesper.png")
    },
    ["Midnight Choir"] = {
        x = 480,
        y = 160,
        w = 32,
        h = 32,
        sheet = AssetImages.Get("zzz_vesper.png")
    },
    Nightfang = {
        x = 82,
        y = 52,
        w = 40,
        h = 40,
        sheet = AssetImages.Get("pollux_dragon.png")
    },
    ["Violet Undertow"] = {
        x = 16,
        y = 96,
        w = 48,
        h = 48,
        sheet = AssetImages.Get("pollux_dragon.png")
    },
    ["Eclipse of the Last Star"] = {
        x = 0,
        y = 128,
        w = 64,
        h = 64,
        sheet = AssetImages.Get("enemy_vfx.png")
    }
});

local function hud(p13: number, p14: number, p15: number, p16: number) -- Line: 66
    return {
        x = p13,
        y = p14,
        w = p15,
        h = p16
    };
end;

u1.STATUS = table.freeze({
    Burn = {
        x = 0,
        y = 96,
        w = 16,
        h = 16
    },
    Freeze = {
        x = 16,
        y = 96,
        w = 16,
        h = 16
    },
    Regen = {
        x = 32,
        y = 96,
        w = 16,
        h = 16
    },
    Resist = {
        x = 48,
        y = 96,
        w = 16,
        h = 16
    },
    Taunt = {
        x = 64,
        y = 96,
        w = 16,
        h = 16
    },
    AtkUp = {
        x = 80,
        y = 96,
        w = 16,
        h = 16
    },
    DefDown = {
        x = 96,
        y = 96,
        w = 16,
        h = 16
    },
    SpdUp = {
        x = 112,
        y = 96,
        w = 16,
        h = 16
    },
    Broken = {
        x = 128,
        y = 96,
        w = 16,
        h = 16
    },
    Combustion = {
        x = 240,
        y = 96,
        w = 16,
        h = 16
    },
    Encore = {
        x = 256,
        y = 96,
        w = 16,
        h = 16
    },
    Scorched = {
        x = 272,
        y = 96,
        w = 16,
        h = 16
    },
    Frosting = {
        x = 464,
        y = 64,
        w = 16,
        h = 16,
        sheet = AssetImages.Get("zz_ice_cake.png")
    },
    Moonwish = {
        x = 464,
        y = 64,
        w = 16,
        h = 16,
        sheet = AssetImages.Get("zzz_lunara.png")
    },
    Heartstring = {
        x = 464,
        y = 64,
        w = 16,
        h = 16,
        sheet = AssetImages.Get("zzz_vesper.png")
    }
});
u1.HUD = table.freeze({
    SP_LIT = {
        x = 144,
        y = 96,
        w = 16,
        h = 16
    },
    SP_EMPTY = {
        x = 160,
        y = 96,
        w = 16,
        h = 16
    },
    STAR = {
        x = 176,
        y = 96,
        w = 16,
        h = 16
    },
    STAR_EMPTY = {
        x = 192,
        y = 96,
        w = 16,
        h = 16
    },
    CHEVRON = {
        x = 208,
        y = 96,
        w = 16,
        h = 12
    },
    RETICLE = {
        x = 224,
        y = 96,
        w = 8,
        h = 8
    },
    ULT_IDLE = {
        x = 0,
        y = 112,
        w = 40,
        h = 40
    },
    ULT_READY = {
        x = 40,
        y = 112,
        w = 40,
        h = 40
    }
});
u1.REWARD = table.freeze({
    treats = {
        x = 0,
        y = 168,
        w = 32,
        h = 32
    },
    seed_Fire = {
        x = 32,
        y = 168,
        w = 32,
        h = 32
    },
    seed_Water = {
        x = 64,
        y = 168,
        w = 32,
        h = 32
    },
    seed_Earth = {
        x = 96,
        y = 168,
        w = 32,
        h = 32
    },
    seed_Air = {
        x = 128,
        y = 168,
        w = 32,
        h = 32
    },
    dust = {
        x = 160,
        y = 168,
        w = 32,
        h = 32
    },
    crests = {
        x = 192,
        y = 168,
        w = 32,
        h = 32
    },
    glow = {
        x = 224,
        y = 168,
        w = 32,
        h = 32
    },
    xp = {
        x = 256,
        y = 168,
        w = 32,
        h = 32
    }
});

function u1.Apply(p17: userdata, p18: table?, p19: boolean?) -- Line: 103
    -- upvalues: u1 (copy)
    if not p18 then
        p17.Image = "";

        return;
    end;

    p17.Image = p18.sheet or u1.SHEET;
    p17.ResampleMode = Enum.ResamplerMode.Pixelated;
    local v20;

    if p19 then
        v20 = p18.x + p18.w;
    else
        v20 = p18.x;
    end;

    p17.ImageRectOffset = Vector2.new(v20, p18.y);
    local v21;

    if p19 then
        v21 = -p18.w;
    else
        v21 = p18.w;
    end;

    p17.ImageRectSize = Vector2.new(v21, p18.h);
end;

return u1;