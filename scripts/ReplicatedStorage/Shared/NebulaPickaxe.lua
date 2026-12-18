-- Decompiled with Potassium's decompiler.

local TileMath = require(script.Parent.TileMath);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    ITEM = 9502,
    PUNCH = 103,
    SLAM = 104,
    CHARGE_TIME = 0.9,
    SLAM_SOUND = "Slash",
    CHARGE_SOUND = "Spell1",
    SWING = table.freeze({
        raise = 0.06,
        chop = 0.07,
        hold = 0.09,
        back = 0.13
    }),
    PUNCH_TIME = 0.35,
    TOP = 230,
    PAST = 374,
    CHARGE_ANGLE = 120,
    REST_TURN = -25,
    CHOP_TURN = 90,
    HEAD = Vector2.new(48, 16),
    SHEET = "nebula_pickaxe_fx.png",
    FRAMES = table.freeze({
        smear = {
            x = 678,
            y = 113,
            w = 64,
            h = 64,
            count = 4,
            step = 65
        },
        well = {
            x = 0,
            y = 0,
            w = 112,
            h = 112,
            count = 4,
            step = 113
        },
        implode = {
            x = 452,
            y = 0,
            w = 112,
            h = 112,
            count = 3,
            step = 113
        },
        blast = {
            x = 0,
            y = 113,
            w = 112,
            h = 112,
            count = 6,
            step = 113
        },
        burst = {
            x = 0,
            y = 226,
            w = 40,
            h = 40,
            count = 6,
            step = 41
        },
        vortex = {
            x = 246,
            y = 226,
            w = 40,
            h = 40,
            count = 6,
            step = 41
        },
        flare = {
            x = 492,
            y = 226,
            w = 32,
            h = 32,
            count = 4,
            step = 33
        },
        aura = {
            x = 624,
            y = 226,
            w = 24,
            h = 24,
            count = 4,
            step = 25
        },
        wisp = {
            x = 724,
            y = 226,
            w = 7,
            h = 7,
            count = 3,
            step = 8
        },
        twinkle = {
            x = 748,
            y = 226,
            w = 5,
            h = 5,
            count = 3,
            step = 6
        },
        shard = {
            x = 766,
            y = 226,
            w = 5,
            h = 5,
            count = 2,
            step = 6
        }
    })
};

function u1.Worn(p2: userdata?) -- Line: 62
    -- upvalues: Zombie (copy), u1 (copy)
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = Zombie.Worn(p2, "HandId") == u1.ITEM;
    end;

    return v3;
end;

function u1.Level(p4: number, p5: number) -- Line: 66
    -- upvalues: u1 (copy)
    return math.clamp((p5 - p4) / u1.CHARGE_TIME, 0, 1);
end;

function u1.Area(p6: number, p7: number) -- Line: 71
    -- upvalues: TileMath (copy)
    local v8 = {};

    for i = -1, 1 do
        local v9 = i;

        for i2 = -1, 1 do
            local v10;

            if (i2 ~= 0 or v9 ~= 0) and TileMath.IsInsideWorld(p6 + i2, p7 + v9) then
                table.insert(v8, Vector2.new(p6 + i2, p7 + v9));
                v10 = i2;
            else
                v10 = i2;
            end;
        end;
    end;

    return v8;
end;

function u1.Swing(p11: number, p12: number, p13: number, p14: boolean) -- Line: 86
    -- upvalues: u1 (copy)
    local SWING = u1.SWING;
    local REST_TURN = u1.REST_TURN;
    local CHOP_TURN = u1.CHOP_TURN;
    local v15 = p12 + u1.TOP;
    local v16 = p12 + u1.PAST;

    if p14 then
        p11 = p11 + SWING.raise;
    end;

    if p11 < SWING.raise then
        local v17 = p11 / SWING.raise;
        local v18 = 1 - (1 - v17) * (1 - v17);

        return p13 + (v15 - p13) * v18, REST_TURN + (CHOP_TURN - REST_TURN) * v18;
    end;

    if p11 < SWING.raise + SWING.chop then
        local v19 = (p11 - SWING.raise) / SWING.chop;

        return v15 + (v16 - v15) * v19 * v19, CHOP_TURN;
    end;

    if p11 < SWING.raise + SWING.chop + SWING.hold then
        return v16 - math.sin((p11 - SWING.raise - SWING.chop) / SWING.hold * 3.141592653589793) * 6, CHOP_TURN;
    end;

    local math_min_ret = math.min(1, (p11 - SWING.raise - SWING.chop - SWING.hold) / SWING.back);
    local v20;

    if math_min_ret < 0.5 then
        v20 = math_min_ret * 4 * math_min_ret * math_min_ret;
    else
        v20 = 1 - (math_min_ret * -2 + 2) ^ 3 / 2;
    end;

    return v16 + (360 - v16) * v20, CHOP_TURN + (REST_TURN - CHOP_TURN) * v20;
end;

function u1.HitDelay(p21: boolean) -- Line: 108
    -- upvalues: u1 (copy)
    local SWING = u1.SWING;

    if p21 then
        return SWING.chop;
    end;

    return SWING.raise + SWING.chop;
end;

return u1;