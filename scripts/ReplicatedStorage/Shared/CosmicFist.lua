-- Decompiled with Potassium's decompiler.

local NebulaPickaxe = require(script.Parent.NebulaPickaxe);
local Zombie = require(script.Parent.Zombie);
local u1 = {
    ITEM = 9158,
    PUNCH = 101,
    SLAM = 102,
    CHARGE_TIME = 0.75,
    SERVER_SLACK = 0.15,
    SLAM_SOUND = "Obelisk",
    MAX_HOLD = 10,
    TAP_GRACE = 0.15,
    PUNCH_TIME = 0.38,
    ATTRIBUTE = "CosmicChargeAt",
    REMOTE = "CosmicCharge",
    SHEET = "cosmic_fist_fx.png",
    FRAMES = table.freeze({
        shock = {
            x = 0,
            y = 0,
            w = 64,
            h = 64,
            count = 5,
            step = 65
        },
        glove = {
            x = 325,
            y = 0,
            w = 20,
            h = 48,
            count = 2,
            step = 21
        },
        nova = {
            x = 0,
            y = 65,
            w = 48,
            h = 48,
            count = 7,
            step = 49
        },
        halo = {
            x = 0,
            y = 114,
            w = 24,
            h = 24,
            count = 4,
            step = 25
        },
        pop = {
            x = 100,
            y = 114,
            w = 16,
            h = 16,
            count = 5,
            step = 17
        },
        comet = {
            x = 185,
            y = 114,
            w = 32,
            h = 8,
            count = 2,
            step = 33
        },
        moteGold = {
            x = 251,
            y = 114,
            w = 5,
            h = 5,
            count = 3,
            step = 6
        },
        shard = {
            x = 269,
            y = 114,
            w = 5,
            h = 5,
            count = 2,
            step = 6
        },
        moteCyan = {
            x = 281,
            y = 114,
            w = 3,
            h = 3,
            count = 2,
            step = 4
        }
    }),
    FIST_SHEET = "firefly.png",
    FIST = table.freeze({
        x = 8,
        y = 97,
        w = 16,
        h = 16,
        count = 1,
        step = 16
    })
};

function u1.Worn(p2: userdata?) -- Line: 52
    -- upvalues: Zombie (copy), u1 (copy)
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = Zombie.Worn(p2, "HandId") == u1.ITEM;
    end;

    return v3;
end;

function u1.Charger(p4: userdata?) -- Line: 60
    -- upvalues: Zombie (copy), u1 (copy), NebulaPickaxe (copy)
    if not p4 then
        return nil;
    end;

    local v5 = Zombie.Worn(p4, "HandId");

    if v5 == u1.ITEM then
        return u1;
    end;

    if v5 == NebulaPickaxe.ITEM then
        return NebulaPickaxe;
    end;

    return nil;
end;

function u1.SlamCells(p6: userdata?, p7: table, p8: number, p9: number) -- Line: 70
    -- upvalues: NebulaPickaxe (copy)
    if NebulaPickaxe.Worn(p6) then
        return NebulaPickaxe.Area(p8, p9);
    end;

    return p7;
end;

function u1.Level(p10: number, p11: number) -- Line: 76
    -- upvalues: u1 (copy)
    return math.clamp((p11 - p10) / u1.CHARGE_TIME, 0, 1);
end;

return u1;