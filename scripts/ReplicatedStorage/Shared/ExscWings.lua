-- Decompiled with Potassium's decompiler.

local Zombie = require(script.Parent.Zombie);
local u1 = {
    ITEM = 17206,
    AIR_JUMP_SOUND = "ExscAirJump",
    SHEET = "exsc_wings_fx.png",
    FRAMES = table.freeze({
        rift = {
            x = 0,
            y = 0,
            w = 48,
            h = 24,
            count = 5,
            step = 48
        },
        diamond = {
            x = 0,
            y = 24,
            w = 32,
            h = 32,
            count = 5,
            step = 32
        },
        crescent = {
            x = 0,
            y = 56,
            w = 32,
            h = 32,
            count = 4,
            step = 32
        },
        wisp = {
            x = 0,
            y = 88,
            w = 24,
            h = 24,
            count = 4,
            step = 24
        },
        feather = {
            x = 0,
            y = 112,
            w = 16,
            h = 16,
            count = 4,
            step = 16
        },
        sparkle = {
            x = 0,
            y = 128,
            w = 16,
            h = 16,
            count = 4,
            step = 16
        },
        orb = {
            x = 64,
            y = 128,
            w = 16,
            h = 16,
            count = 4,
            step = 16
        },
        shard = {
            x = 128,
            y = 128,
            w = 16,
            h = 16,
            count = 4,
            step = 16
        }
    })
};

function u1.Worn(p2: userdata?) -- Line: 29
    -- upvalues: Zombie (copy), u1 (copy)
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = Zombie.Worn(p2, "BackId") == u1.ITEM;
    end;

    return v3;
end;

return u1;