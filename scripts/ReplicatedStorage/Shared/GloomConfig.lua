-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local TileMath = require(script.Parent.TileMath);
local u4 = {
    WORLD = "GLOOMMANOR",
    ATTIC_PREFIX = "GLOOMATTIC_",
    STAMP = "gloom-3",
    WEATHER = 69,
    ICON = 3722,
    GHOST_JAR = 3720,
    GHOST_IN_A_JAR = 3722,
    MIND_GHOST_IN_A_JAR = 6080,
    ECTOPLASM = 3728,
    CRYSTAL_GHOST = 3730,
    BOSS_GOO = 6078,
    SPECTRAL_GOGGLES = 3710,
    NEUTRON_GUN = 3716,
    NEUTRON_PACK = 3714,
    SPIRIT_STORAGE = 3724,
    POWER_NODE = 6084,
    SPIRIT_BOARD = 6062,
    GHOST_BE_GONE = 6066,
    FOCUS_CORE = 6090,
    ATTIC_LEVEL = 15,
    FREE_JARS = 10,
    CATCH = {
        gems = 40,
        xp = 15,
        ecto = 0.2,
        mind = {
            gems = 120,
            xp = 40,
            ecto = 0.5
        }
    },
    STORE = {
        gems = 25,
        ecto = 1,
        mind = {
            gems = 60,
            ecto = 2
        }
    },
    BOUNTIES = { {
            key = "catch5",
            text = "Catch 5 ghosts",
            event = "ghostcatch",
            need = 5,
            gems = 600,
            ecto = 2
        }, {
            key = "catch15",
            text = "Catch 15 ghosts",
            event = "ghostcatch",
            need = 15,
            gems = 1200,
            ecto = 4
        }, {
            key = "mind2",
            text = "Catch 2 Mind Ghosts",
            event = "ghostcatch",
            id = 6080,
            need = 2,
            gems = 900,
            ecto = 3
        }, {
            key = "beam5",
            text = "Catch 5 ghosts you dragged with the beam",
            event = "ghostbeamcatch",
            need = 5,
            gems = 800,
            ecto = 2
        }, {
            key = "store8",
            text = "Store 8 ghosts in the lab",
            event = "ssustore",
            need = 8,
            gems = 900,
            ecto = 3
        }, {
            key = "field",
            text = "Power a containment field",
            event = "ghostfield",
            need = 1,
            gems = 1000,
            ecto = 3
        }, {
            key = "seance",
            text = "Finish a seance on a Spirit Board",
            event = "seance",
            need = 1,
            gems = 800,
            ecto = 2
        }, {
            key = "boss",
            text = "Help bust a Boss Ghost or the Ghostking",
            event = "bossghost",
            need = 1,
            gems = 1200,
            ecto = 4
        } },
    BOUNTIES_PER_DAY = 3,
    WEEKLY = {
        lunarium = 100,
        goo = 2,
        gems = 3000
    },
    NIGHTMARE = {
        gems = 600,
        ecto = 2
    },
    RECIPES = { {
            key = "jars",
            out = 3720,
            count = 3,
            inputs = { { 3728, 2 } }
        }, {
            key = "charm",
            out = 3750,
            count = 1,
            inputs = { { 3728, 6 } }
        }, {
            key = "juicer",
            out = 6096,
            count = 1,
            inputs = { { 3728, 8 } }
        }, {
            key = "begone",
            out = 6066,
            count = 1,
            inputs = { { 3728, 12 } }
        }, {
            key = "core",
            out = 6090,
            count = 1,
            inputs = { { 3728, 6 }, { 6078, 1 } }
        }, {
            key = "mantle",
            out = 9088,
            count = 1,
            bound = true,
            inputs = { { 3728, 100 }, { 6078, 6 } }
        }, {
            key = "wings",
            out = 12406,
            count = 1,
            bound = true,
            inputs = { { 3728, 150 }, { 6078, 10 } }
        }, {
            key = "uws",
            out = 12600,
            count = 1,
            bound = true,
            inputs = { { 3728, 80 }, { 6078, 4 }, { 3730, 1 } }
        }, {
            key = "command",
            out = 9098,
            count = 1,
            bound = true,
            inputs = { { 3728, 300 }, { 6078, 20 }, { 3730, 3 } }
        } },
    FOCUS_SECONDS = 60,
    FOCUS_MULTIPLIER = 2,

    Day = function(p1: number?) -- Line: 102, Name: Day
        return (p1 or os.time()) // 86400;
    end,

    Week = function(p2: number?) -- Line: 107, Name: Week
        return (p2 or os.time()) // 604800;
    end,

    WeekEndsAt = function(p3: number) -- Line: 111, Name: WeekEndsAt
        return (p3 + 1) * 604800;
    end
};

function u4.DailyBounties(p5: number, p6: number) -- Line: 116
    -- upvalues: u4 (copy)
    local Random_new_ret = Random.new(p5 % 1000003 * 7919 + p6 * 104729);
    local table_clone_ret = table.clone(u4.BOUNTIES);
    local v7 = {};

    for i = 1, math.min(u4.BOUNTIES_PER_DAY, #table_clone_ret) do
        local v8 = Random_new_ret:NextInteger(1, #table_clone_ret);
        table.insert(v7, table.remove(table_clone_ret, v8));
        local _ = i;
    end;

    return v7;
end;

u4.IVY = {
    x = -26,
    y = -9
};
u4.GUS = {
    x = -22,
    y = -8
};
u4.SPAWN = {
    x = -44,
    y = -9
};
u4.PADS = { {
        x = -10,
        y = -9
    }, {
        x = 0,
        y = -9
    }, {
        x = 10,
        y = -9
    }, {
        x = -8,
        y = 0
    }, {
        x = 8,
        y = 0
    }, {
        x = 25,
        y = -9
    }, {
        x = -10,
        y = -16
    } };
u4.PAD_REARM = 1;
u4.LAB = {
    x = -4,
    y = -16
};
u4.BOARD = {
    x = -21,
    y = 0
};
u4.NODES = { {
        x = 19,
        y = -9
    }, {
        x = 31,
        y = -9
    }, {
        x = 19,
        y = -3
    }, {
        x = 31,
        y = -3
    } };
u4.ZONES = { {
        name = "hallway",
        x1 = -14,
        y1 = -8,
        x2 = 13,
        y2 = -3,
        mind = 0.1
    }, {
        name = "library",
        x1 = -14,
        y1 = 1,
        x2 = 13,
        y2 = 6,
        mind = 0.5
    }, {
        name = "courtyard",
        x1 = 16,
        y1 = -8,
        x2 = 34,
        y2 = -2,
        mind = 0.1
    }, {
        name = "cellar",
        x1 = -14,
        y1 = -15,
        x2 = 1,
        y2 = -12,
        mind = 0.1
    } };
u4.GHOST_AREA = {
    x1 = -29,
    y1 = -16,
    x2 = 35,
    y2 = 7
};
u4.TOPUP_EVERY = 12;
u4.TOPUP_MIN = 6;
u4.TOPUP_PER_HUNTER = 1.5;
local u9 = {
    dirt = 2,
    rock = 10,
    bedrock = 8,
    caveBg = 14,
    darkCave = 3556,
    earth = 2028,
    bones = 1236,
    stone = 6180,
    stoneBg = 6182,
    purple = 2026,
    brick = 654,
    marble = 668,
    wood = 100,
    carpet = 7290,
    plat = 102,
    bookcase = 550,
    candle = 1372,
    torch = 696,
    cobweb = 1238,
    fireplace = 286,
    fence = 860,
    creepyBg = 1982,
    purpleBg = 570,
    redBg = 2962,
    brownBg = 1744,
    curtains = 1480,
    hauntedWindow = 4188,
    portrait = 10192,
    turret = 6184,
    tombstone = 784,
    slate = 2012,
    redWood = 888,
    damask = 2988,
    rickety = 4160,
    ricketyWindow = 4162,
    planks = 52,
    pipe = 3592,
    couch = 1450,
    bunting = 9030,
    sign = 20,
    door = 6,
    worldLock = 242
};
u4.BLOCKS = u9;

function u4.Manor() -- Line: 179
    -- upvalues: TileConfig (copy), TileMath (copy), u9 (copy), u4 (copy)
    local World = TileConfig.World;
    local v10 = {};

    local function put(p11: table, p12: number, p13: number, p14: number?) -- Line: 182
        -- upvalues: World (copy), TileMath (ref)
        if p12 < World.MinX or (World.MinX + World.Width - 1 < p12 or (p13 < World.MinY or World.MinY + World.Height - 1 < p13)) then
            return;
        end;

        p11[TileMath.TileKey(p12, p13)] = p14;
    end;

    local function fill(p15: table, p16: number, p17: number, p18: number, p19: number, p20: number?) -- Line: 186
        -- upvalues: World (copy), TileMath (ref)
        for i = math.min(p16, p18), math.max(p16, p18) do
            local v21 = i;

            for i2 = math.min(p17, p19), math.max(p17, p19) do
                local v22;

                if v21 < World.MinX or (World.MinX + World.Width - 1 < v21 or i2 < World.MinY) then
                    v22 = i2;
                elseif World.MinY + World.Height - 1 < i2 then
                    v22 = i2;
                else
                    p15[TileMath.TileKey(v21, i2)] = p20;
                    v22 = i2;
                end;
            end;
        end;
    end;

    local MinX = World.MinX;
    local v23 = World.MinX + World.Width - 1;
    local MinY = World.MinY;
    fill(v10, MinX, MinY + 4, v23, -10, u9.earth);
    local v24 = {};

    for i = MinX, v23 do
        local v25;

        if (i * 7 + 3) % 11 == 0 or i * 5 % 13 == 1 then
            local bones = u9.bones;

            if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -10) then
                v25 = i;
            elseif World.MinY + World.Height - 1 < -10 then
                v25 = i;
            else
                v10[TileMath.TileKey(i, -10)] = bones;
                v25 = i;
            end;
        else
            v25 = i;
        end;
    end;

    fill(v10, MinX, MinY, v23, MinY + 3, u9.bedrock);
    fill(v24, MinX, MinY, v23, -10, u9.caveBg);
    fill(v10, -30, -10, 36, -10, u9.earth);
    fill(v10, -29, -10, -16, -10, u9.carpet);
    fill(v10, 16, -10, 35, -10, u9.stone);
    fill(v10, -30, -9, -30, 9, u9.stone);

    if World.MinX <= -30 and (World.MinX + World.Width - 1 >= -30 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-30, -9)] = nil;
    end;

    if World.MinX <= -30 and (World.MinX + World.Width - 1 >= -30 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(-30, -8)] = nil;
    end;

    if World.MinX <= -30 and (World.MinX + World.Width - 1 >= -30 and (World.MinY <= -7 and World.MinY + World.Height - 1 >= -7)) then
        v10[TileMath.TileKey(-30, -7)] = nil;
    end;

    fill(v10, 36, -9, 36, 3, u9.stone);

    for i = 17, 35, 2 do
        local fence = u9.fence;
        local v26;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > 4) then
            v26 = i;
        elseif World.MinY + World.Height - 1 < 4 then
            v26 = i;
        else
            v10[TileMath.TileKey(i, 4)] = fence;
            v26 = i;
        end;
    end;

    fill(v10, -30, -1, 15, -1, u9.earth);
    fill(v10, 15, -1, 15, 9, u9.stone);
    fill(v10, -30, 8, 15, 8, u9.stone);
    fill(v10, -31, 9, 16, 9, u9.slate);
    fill(v10, -28, 10, 13, 10, u9.slate);
    fill(v10, -25, 11, 10, 11, u9.slate);
    fill(v10, -22, 12, 7, 12, u9.slate);
    fill(v10, -19, 13, 4, 13, u9.slate);
    fill(v10, -16, 14, 1, 14, u9.slate);
    fill(v10, -13, 15, -2, 15, u9.slate);
    local turret = u9.turret;

    if World.MinX <= -30 and (World.MinX + World.Width - 1 >= -30 and (World.MinY <= 10 and World.MinY + World.Height - 1 >= 10)) then
        v10[TileMath.TileKey(-30, 10)] = turret;
    end;

    local turret2 = u9.turret;

    if World.MinX <= 15 and (World.MinX + World.Width - 1 >= 15 and (World.MinY <= 10 and World.MinY + World.Height - 1 >= 10)) then
        v10[TileMath.TileKey(15, 10)] = turret2;
    end;

    for i = -27, 12, 6 do
        local hauntedWindow = u9.hauntedWindow;
        local v27;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > 11) then
            v27 = i;
        elseif World.MinY + World.Height - 1 < 11 then
            v27 = i;
        else
            v24[TileMath.TileKey(i, 11)] = hauntedWindow;
            v27 = i;
        end;
    end;

    for i = -29, 14, 4 do
        local bunting = u9.bunting;
        local v28;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > 7) then
            v28 = i;
        elseif World.MinY + World.Height - 1 < 7 then
            v28 = i;
        else
            v10[TileMath.TileKey(i, 7)] = bunting;
            v28 = i;
        end;
    end;

    fill(v24, -30, -9, -15, -2, u9.redWood);
    fill(v24, -30, 0, -15, 7, u9.damask);
    fill(v24, -14, -9, 14, -2, u9.rickety);
    fill(v24, -14, 0, 14, 7, u9.planks);
    fill(v24, -30, -1, 15, -1, u9.stoneBg);
    fill(v24, 15, -9, 15, 7, u9.stoneBg);
    fill(v24, 16, -9, 35, 3, u9.stoneBg);
    local stone = u9.stone;

    for i = -15, -15 do
        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -5 and World.MinY + World.Height - 1 >= -5)) then
            v10[TileMath.TileKey(i, -5)] = stone;
        end;

        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
            v10[TileMath.TileKey(i, -4)] = stone;
        end;

        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -3 and World.MinY + World.Height - 1 >= -3)) then
            v10[TileMath.TileKey(i, -3)] = stone;
        end;

        local v29;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -2) then
            v29 = i;
        elseif World.MinY + World.Height - 1 < -2 then
            v29 = i;
        else
            v10[TileMath.TileKey(i, -2)] = stone;
            v29 = i;
        end;
    end;

    local stone2 = u9.stone;

    for i = 15, 15 do
        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -5 and World.MinY + World.Height - 1 >= -5)) then
            v10[TileMath.TileKey(i, -5)] = stone2;
        end;

        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
            v10[TileMath.TileKey(i, -4)] = stone2;
        end;

        if i >= World.MinX and (World.MinX + World.Width - 1 >= i and (World.MinY <= -3 and World.MinY + World.Height - 1 >= -3)) then
            v10[TileMath.TileKey(i, -3)] = stone2;
        end;

        local v30;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -2) then
            v30 = i;
        elseif World.MinY + World.Height - 1 < -2 then
            v30 = i;
        else
            v10[TileMath.TileKey(i, -2)] = stone2;
            v30 = i;
        end;
    end;

    local stone3 = u9.stone;

    for i = -15, -15 do
        local v31 = i;

        for i2 = 3, 7 do
            local v32;

            if v31 < World.MinX or (World.MinX + World.Width - 1 < v31 or i2 < World.MinY) then
                v32 = i2;
            elseif World.MinY + World.Height - 1 < i2 then
                v32 = i2;
            else
                v10[TileMath.TileKey(v31, i2)] = stone3;
                v32 = i2;
            end;
        end;
    end;

    local plat = u9.plat;

    if World.MinX <= -18 and (World.MinX + World.Width - 1 >= -18 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(-18, -8)] = plat;
    end;

    if World.MinX <= -17 and (World.MinX + World.Width - 1 >= -17 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(-17, -8)] = plat;
    end;

    local plat2 = u9.plat;

    if World.MinX <= -20 and (World.MinX + World.Width - 1 >= -20 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(-20, -6)] = plat2;
    end;

    if World.MinX <= -19 and (World.MinX + World.Width - 1 >= -19 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(-19, -6)] = plat2;
    end;

    local plat3 = u9.plat;

    if World.MinX <= -18 and (World.MinX + World.Width - 1 >= -18 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(-18, -4)] = plat3;
    end;

    if World.MinX <= -17 and (World.MinX + World.Width - 1 >= -17 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(-17, -4)] = plat3;
    end;

    local plat4 = u9.plat;

    if World.MinX <= -20 and (World.MinX + World.Width - 1 >= -20 and (World.MinY <= -2 and World.MinY + World.Height - 1 >= -2)) then
        v10[TileMath.TileKey(-20, -2)] = plat4;
    end;

    if World.MinX <= -19 and (World.MinX + World.Width - 1 >= -19 and (World.MinY <= -2 and World.MinY + World.Height - 1 >= -2)) then
        v10[TileMath.TileKey(-19, -2)] = plat4;
    end;

    local plat5 = u9.plat;

    for i = -20, -16 do
        local v33;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -1) then
            v33 = i;
        elseif World.MinY + World.Height - 1 < -1 then
            v33 = i;
        else
            v10[TileMath.TileKey(i, -1)] = plat5;
            v33 = i;
        end;
    end;

    local candle = u9.candle;

    if World.MinX <= -29 and (World.MinX + World.Width - 1 >= -29 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-29, -9)] = candle;
    end;

    local candle2 = u9.candle;

    if World.MinX <= -24 and (World.MinX + World.Width - 1 >= -24 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-24, -9)] = candle2;
    end;

    for _, v in ipairs({ -28, -22 }) do
        local torch = u9.torch;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -6) then
            if World.MinY + World.Height - 1 >= -6 then
                v10[TileMath.TileKey(v, -6)] = torch;
            end;
        end;
    end;

    for _, v in ipairs({ -27, -25, -23 }) do
        local portrait = u9.portrait;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -4) then
            if World.MinY + World.Height - 1 >= -4 then
                v24[TileMath.TileKey(v, -4)] = portrait;
            end;
        end;
    end;

    local hauntedWindow = u9.hauntedWindow;

    if World.MinX <= -20 and (World.MinX + World.Width - 1 >= -20 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v24[TileMath.TileKey(-20, -4)] = hauntedWindow;
    end;

    local cobweb = u9.cobweb;

    if World.MinX <= -29 and (World.MinX + World.Width - 1 >= -29 and (World.MinY <= -2 and World.MinY + World.Height - 1 >= -2)) then
        v10[TileMath.TileKey(-29, -2)] = cobweb;
    end;

    local cobweb2 = u9.cobweb;

    if World.MinX <= -16 and (World.MinX + World.Width - 1 >= -16 and (World.MinY <= -2 and World.MinY + World.Height - 1 >= -2)) then
        v10[TileMath.TileKey(-16, -2)] = cobweb2;
    end;

    for _, v in ipairs({ -12, -4, 4, 12 }) do
        local ricketyWindow = u9.ricketyWindow;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -5) then
            if World.MinY + World.Height - 1 >= -5 then
                v24[TileMath.TileKey(v, -5)] = ricketyWindow;
            end;
        end;
    end;

    for _, v in ipairs({ -8, 0, 8 }) do
        local portrait = u9.portrait;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -4) then
            if World.MinY + World.Height - 1 >= -4 then
                v24[TileMath.TileKey(v, -4)] = portrait;
            end;
        end;
    end;

    for _, v in ipairs({ -14, -6, 2, 14 }) do
        local cobweb3 = u9.cobweb;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -2) then
            if World.MinY + World.Height - 1 >= -2 then
                v10[TileMath.TileKey(v, -2)] = cobweb3;
            end;
        end;
    end;

    for _, v in ipairs({ -6, 6 }) do
        local torch = u9.torch;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -6) then
            if World.MinY + World.Height - 1 >= -6 then
                v10[TileMath.TileKey(v, -6)] = torch;
            end;
        end;
    end;

    for _, v in ipairs({ -13, 13 }) do
        local candle3 = u9.candle;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = candle3;
            end;
        end;
    end;

    fill(v10, -15, -16, 2, -11, nil);
    fill(v24, -15, -16, 2, -11, u9.darkCave);
    fill(v10, -15, -17, 2, -17, u9.slate);

    for i = -14, -11 do
        local v34;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -10) then
            v34 = i;
        elseif World.MinY + World.Height - 1 < -10 then
            v34 = i;
        else
            v10[TileMath.TileKey(i, -10)] = nil;
            v34 = i;
        end;
    end;

    local plat6 = u9.plat;

    if World.MinX <= -14 and (World.MinX + World.Width - 1 >= -14 and (World.MinY <= -11 and World.MinY + World.Height - 1 >= -11)) then
        v10[TileMath.TileKey(-14, -11)] = plat6;
    end;

    if World.MinX <= -13 and (World.MinX + World.Width - 1 >= -13 and (World.MinY <= -11 and World.MinY + World.Height - 1 >= -11)) then
        v10[TileMath.TileKey(-13, -11)] = plat6;
    end;

    local plat7 = u9.plat;

    if World.MinX <= -12 and (World.MinX + World.Width - 1 >= -12 and (World.MinY <= -13 and World.MinY + World.Height - 1 >= -13)) then
        v10[TileMath.TileKey(-12, -13)] = plat7;
    end;

    if World.MinX <= -11 and (World.MinX + World.Width - 1 >= -11 and (World.MinY <= -13 and World.MinY + World.Height - 1 >= -13)) then
        v10[TileMath.TileKey(-11, -13)] = plat7;
    end;

    local plat8 = u9.plat;

    if World.MinX <= -14 and (World.MinX + World.Width - 1 >= -14 and (World.MinY <= -15 and World.MinY + World.Height - 1 >= -15)) then
        v10[TileMath.TileKey(-14, -15)] = plat8;
    end;

    if World.MinX <= -13 and (World.MinX + World.Width - 1 >= -13 and (World.MinY <= -15 and World.MinY + World.Height - 1 >= -15)) then
        v10[TileMath.TileKey(-13, -15)] = plat8;
    end;

    local pipe = u9.pipe;

    for i = -2, 1 do
        local v35;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -12) then
            v35 = i;
        elseif World.MinY + World.Height - 1 < -12 then
            v35 = i;
        else
            v10[TileMath.TileKey(i, -12)] = pipe;
            v35 = i;
        end;
    end;

    local pipe2 = u9.pipe;

    for i = -8, -5 do
        local v36;

        if i < World.MinX or (World.MinX + World.Width - 1 < i or World.MinY > -11) then
            v36 = i;
        elseif World.MinY + World.Height - 1 < -11 then
            v36 = i;
        else
            v10[TileMath.TileKey(i, -11)] = pipe2;
            v36 = i;
        end;
    end;

    local torch = u9.torch;

    if World.MinX <= 1 and (World.MinX + World.Width - 1 >= 1 and (World.MinY <= -16 and World.MinY + World.Height - 1 >= -16)) then
        v10[TileMath.TileKey(1, -16)] = torch;
    end;

    local cobweb3 = u9.cobweb;

    if World.MinX <= -15 and (World.MinX + World.Width - 1 >= -15 and (World.MinY <= -11 and World.MinY + World.Height - 1 >= -11)) then
        v10[TileMath.TileKey(-15, -11)] = cobweb3;
    end;

    local cobweb4 = u9.cobweb;

    if World.MinX <= 2 and (World.MinX + World.Width - 1 >= 2 and (World.MinY <= -11 and World.MinY + World.Height - 1 >= -11)) then
        v10[TileMath.TileKey(2, -11)] = cobweb4;
    end;

    local plat9 = u9.plat;

    if World.MinX <= 22 and (World.MinX + World.Width - 1 >= 22 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(22, -8)] = plat9;
    end;

    if World.MinX <= 23 and (World.MinX + World.Width - 1 >= 23 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(23, -8)] = plat9;
    end;

    local plat10 = u9.plat;

    if World.MinX <= 20 and (World.MinX + World.Width - 1 >= 20 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(20, -6)] = plat10;
    end;

    if World.MinX <= 21 and (World.MinX + World.Width - 1 >= 21 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(21, -6)] = plat10;
    end;

    local plat11 = u9.plat;

    if World.MinX <= 18 and (World.MinX + World.Width - 1 >= 18 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(18, -4)] = plat11;
    end;

    if World.MinX <= 19 and (World.MinX + World.Width - 1 >= 19 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(19, -4)] = plat11;
    end;

    if World.MinX <= 20 and (World.MinX + World.Width - 1 >= 20 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(20, -4)] = plat11;
    end;

    local plat12 = u9.plat;

    if World.MinX <= 27 and (World.MinX + World.Width - 1 >= 27 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(27, -8)] = plat12;
    end;

    if World.MinX <= 28 and (World.MinX + World.Width - 1 >= 28 and (World.MinY <= -8 and World.MinY + World.Height - 1 >= -8)) then
        v10[TileMath.TileKey(28, -8)] = plat12;
    end;

    local plat13 = u9.plat;

    if World.MinX <= 29 and (World.MinX + World.Width - 1 >= 29 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(29, -6)] = plat13;
    end;

    if World.MinX <= 30 and (World.MinX + World.Width - 1 >= 30 and (World.MinY <= -6 and World.MinY + World.Height - 1 >= -6)) then
        v10[TileMath.TileKey(30, -6)] = plat13;
    end;

    local plat14 = u9.plat;

    if World.MinX <= 30 and (World.MinX + World.Width - 1 >= 30 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(30, -4)] = plat14;
    end;

    if World.MinX <= 31 and (World.MinX + World.Width - 1 >= 31 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(31, -4)] = plat14;
    end;

    if World.MinX <= 32 and (World.MinX + World.Width - 1 >= 32 and (World.MinY <= -4 and World.MinY + World.Height - 1 >= -4)) then
        v10[TileMath.TileKey(32, -4)] = plat14;
    end;

    for _, v in ipairs({ 22, 28 }) do
        local candle3 = u9.candle;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = candle3;
            end;
        end;
    end;

    local candle3 = u9.candle;

    if World.MinX <= 35 and (World.MinX + World.Width - 1 >= 35 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(35, -9)] = candle3;
    end;

    local tombstone = u9.tombstone;

    if World.MinX <= 34 and (World.MinX + World.Width - 1 >= 34 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(34, -9)] = tombstone;
    end;

    local fireplace = u9.fireplace;

    if World.MinX <= -28 and (World.MinX + World.Width - 1 >= -28 and (World.MinY <= 0 and World.MinY + World.Height - 1 >= 0)) then
        v10[TileMath.TileKey(-28, 0)] = fireplace;
    end;

    local couch = u9.couch;

    if World.MinX <= -25 and (World.MinX + World.Width - 1 >= -25 and (World.MinY <= 0 and World.MinY + World.Height - 1 >= 0)) then
        v10[TileMath.TileKey(-25, 0)] = couch;
    end;

    for _, v in ipairs({ -28, -25, -18 }) do
        local portrait = u9.portrait;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= 4) then
            if World.MinY + World.Height - 1 >= 4 then
                v24[TileMath.TileKey(v, 4)] = portrait;
            end;
        end;
    end;

    local candle4 = u9.candle;

    if World.MinX <= -17 and (World.MinX + World.Width - 1 >= -17 and (World.MinY <= 0 and World.MinY + World.Height - 1 >= 0)) then
        v10[TileMath.TileKey(-17, 0)] = candle4;
    end;

    local cobweb5 = u9.cobweb;

    if World.MinX <= -29 and (World.MinX + World.Width - 1 >= -29 and (World.MinY <= 7 and World.MinY + World.Height - 1 >= 7)) then
        v10[TileMath.TileKey(-29, 7)] = cobweb5;
    end;

    local cobweb6 = u9.cobweb;

    if World.MinX <= -16 and (World.MinX + World.Width - 1 >= -16 and (World.MinY <= 7 and World.MinY + World.Height - 1 >= 7)) then
        v10[TileMath.TileKey(-16, 7)] = cobweb6;
    end;

    for _, v in ipairs({ -12, -11, -3, -2, 2, 3, 11, 12 }) do
        local bookcase = u9.bookcase;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= 2) then
            if World.MinY + World.Height - 1 >= 2 then
                v10[TileMath.TileKey(v, 2)] = bookcase;
            end;
        end;
    end;

    for _, v in ipairs({ -10, 0, 10 }) do
        local hauntedWindow2 = u9.hauntedWindow;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= 4) then
            if World.MinY + World.Height - 1 >= 4 then
                v24[TileMath.TileKey(v, 4)] = hauntedWindow2;
            end;
        end;
    end;

    for _, v in ipairs({ -11, -9, -1, 1, 9, 11 }) do
        local curtains = u9.curtains;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= 4) then
            if World.MinY + World.Height - 1 >= 4 then
                v24[TileMath.TileKey(v, 4)] = curtains;
            end;
        end;
    end;

    local candle5 = u9.candle;

    if World.MinX <= -5 and (World.MinX + World.Width - 1 >= -5 and (World.MinY <= 0 and World.MinY + World.Height - 1 >= 0)) then
        v10[TileMath.TileKey(-5, 0)] = candle5;
    end;

    local candle6 = u9.candle;

    if World.MinX <= 5 and (World.MinX + World.Width - 1 >= 5 and (World.MinY <= 0 and World.MinY + World.Height - 1 >= 0)) then
        v10[TileMath.TileKey(5, 0)] = candle6;
    end;

    local cobweb7 = u9.cobweb;

    if World.MinX <= -14 and (World.MinX + World.Width - 1 >= -14 and (World.MinY <= 7 and World.MinY + World.Height - 1 >= 7)) then
        v10[TileMath.TileKey(-14, 7)] = cobweb7;
    end;

    local cobweb8 = u9.cobweb;

    if World.MinX <= 14 and (World.MinX + World.Width - 1 >= 14 and (World.MinY <= 7 and World.MinY + World.Height - 1 >= 7)) then
        v10[TileMath.TileKey(14, 7)] = cobweb8;
    end;

    for _, v in ipairs(u4.PADS) do
        local x = v.x;
        local v37 = v.y - 1;
        local marble = u9.marble;

        if x >= World.MinX and (World.MinX + World.Width - 1 >= x and v37 >= World.MinY) then
            if World.MinY + World.Height - 1 >= v37 then
                v10[TileMath.TileKey(x, v37)] = marble;
            end;
        end;
    end;

    local x = u4.LAB.x;
    local y = u4.LAB.y;
    local SPIRIT_STORAGE = u4.SPIRIT_STORAGE;

    if x >= World.MinX and (World.MinX + World.Width - 1 >= x and (y >= World.MinY and World.MinY + World.Height - 1 >= y)) then
        v10[TileMath.TileKey(x, y)] = SPIRIT_STORAGE;
    end;

    local x2 = u4.BOARD.x;
    local y2 = u4.BOARD.y;
    local SPIRIT_BOARD = u4.SPIRIT_BOARD;

    if x2 >= World.MinX and (World.MinX + World.Width - 1 >= x2 and (y2 >= World.MinY and World.MinY + World.Height - 1 >= y2)) then
        v10[TileMath.TileKey(x2, y2)] = SPIRIT_BOARD;
    end;

    for _, v in ipairs(u4.NODES) do
        local x3 = v.x;
        local y3 = v.y;
        local POWER_NODE = u4.POWER_NODE;

        if x3 >= World.MinX and (World.MinX + World.Width - 1 >= x3 and y3 >= World.MinY) then
            if World.MinY + World.Height - 1 >= y3 then
                v10[TileMath.TileKey(x3, y3)] = POWER_NODE;
            end;
        end;
    end;

    local fence = u9.fence;

    if World.MinX <= -47 and (World.MinX + World.Width - 1 >= -47 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-47, -9)] = fence;
    end;

    if World.MinX <= -46 and (World.MinX + World.Width - 1 >= -46 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-46, -9)] = fence;
    end;

    local fence2 = u9.fence;

    if World.MinX <= -42 and (World.MinX + World.Width - 1 >= -42 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-42, -9)] = fence2;
    end;

    if World.MinX <= -41 and (World.MinX + World.Width - 1 >= -41 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-41, -9)] = fence2;
    end;

    for _, v in ipairs({ -39, -36, -33 }) do
        local tombstone2 = u9.tombstone;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = tombstone2;
            end;
        end;
    end;

    for _, v in ipairs({ -38, -34 }) do
        local candle7 = u9.candle;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = candle7;
            end;
        end;
    end;

    local x3 = u4.SPAWN.x;
    local y3 = u4.SPAWN.y;
    local door = u9.door;

    if x3 >= World.MinX and (World.MinX + World.Width - 1 >= x3 and (y3 >= World.MinY and World.MinY + World.Height - 1 >= y3)) then
        v10[TileMath.TileKey(x3, y3)] = door;
    end;

    local worldLock = u9.worldLock;

    if World.MinX <= -48 and (World.MinX + World.Width - 1 >= -48 and (World.MinY <= -9 and World.MinY + World.Height - 1 >= -9)) then
        v10[TileMath.TileKey(-48, -9)] = worldLock;
    end;

    for _, v in ipairs({ 39, 43, 47 }) do
        local tombstone2 = u9.tombstone;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = tombstone2;
            end;
        end;
    end;

    for _, v in ipairs({ 41, 45 }) do
        local candle7 = u9.candle;

        if v >= World.MinX and (World.MinX + World.Width - 1 >= v and World.MinY <= -9) then
            if World.MinY + World.Height - 1 >= -9 then
                v10[TileMath.TileKey(v, -9)] = candle7;
            end;
        end;
    end;

    local v38 = { { -40, -9, "GLOOM MANOR. Ghosts inside, hunters welcome. Professor Gloom is in the front hall." }, { -16, -9, "JAR PADS: step on one, step off, then drag a ghost over it with the Neutron Gun." }, { -6, -16, "THE LAB: use a Ghost-In-A-Jar on the Spirit Storage Unit. Gus pays in goo and gems." }, { 17, -9, "COURTYARD: power all four nodes with jarred ghosts to make a containment field." }, { -19, 0, "PARLOUR: the Spirit Board. Gus counts as a guest when you come alone." } };

    for _, v in ipairs(v38) do
        local v39 = v[1];
        local v40 = v[2];
        local sign = u9.sign;

        if v39 >= World.MinX and (World.MinX + World.Width - 1 >= v39 and v40 >= World.MinY) then
            if World.MinY + World.Height - 1 >= v40 then
                v10[TileMath.TileKey(v39, v40)] = sign;
            end;
        end;
    end;

    return {
        fg = v10,
        bg = v24,
        signs = v38,
        spawn = { u4.SPAWN.x, u4.SPAWN.y },
        lock = { -48, -9 }
    };
end;

local u41 = { "##################################", "#..............cc................#", "#................................#", "#................................#", "#................................#", "#.....N....................N.....#", "#....---..................---....#", "#................................#", "#........--............--........#", "#..P..N.........P..........N..P..#", "==================================", "##################################" };
u4.ATTIC_WIDTH = #u41[1];
u4.ATTIC_HEIGHT = #u41;
local u42 = {
    ["#"] = 6180,
    ["="] = 654,
    ["-"] = 102,
    c = 654
};
u4.ATTIC_FILL = 18;

function u4.AtticToWorld(p43: number, p44: number) -- Line: 361
    -- upvalues: TileConfig (copy), u4 (copy)
    local World = TileConfig.World;

    return World.MinX + p43, World.MinY + (u4.ATTIC_HEIGHT - 1 - p44);
end;

function u4.Attic() -- Line: 372
    -- upvalues: u4 (copy), u41 (copy), TileMath (copy), u42 (copy), TileConfig (copy)
    local v45 = {};
    local v46 = {};
    local v47 = {};
    local v48 = {};

    for i = 0, u4.ATTIC_HEIGHT - 1 do
        local v49 = u41[i + 1];
        local v50 = i;

        for i2 = 0, u4.ATTIC_WIDTH - 1 do
            local v51, v52 = u4.AtticToWorld(i2, v50);
            local v53 = TileMath.TileKey(v51, v52);
            v47[v53] = 1982;
            local string_sub_ret = string.sub(v49, i2 + 1, i2 + 1);
            local v54 = u42[string_sub_ret];

            if v54 then
                v45[v53] = v54;
            end;

            local v55;

            if string_sub_ret == "N" then
                v45[v53] = u4.POWER_NODE;
                table.insert(v48, {
                    x = v51,
                    y = v52
                });
                v55 = i2;
            elseif string_sub_ret == "P" then
                table.insert(v46, {
                    x = v51,
                    y = v52
                });
                v45[TileMath.TileKey(v51, v52 - 1)] = 668;
                v55 = i2;
            else
                v55 = i2;
            end;
        end;
    end;

    local World = TileConfig.World;
    local math_min_ret = math.min(World.Width - 1, u4.ATTIC_WIDTH - 1 + u4.ATTIC_FILL);
    local math_min_ret2 = math.min(World.Height - 1, u4.ATTIC_HEIGHT - 1 + u4.ATTIC_FILL);

    for i = 0, math_min_ret do
        local v56 = i;

        for i2 = 0, math_min_ret2 do
            local v57;

            if v56 < u4.ATTIC_WIDTH and i2 < u4.ATTIC_HEIGHT then
                v57 = i2;
            else
                v45[TileMath.TileKey(World.MinX + v56, World.MinY + i2)] = 6180;
                v57 = i2;
            end;
        end;
    end;

    local v58, v59 = u4.AtticToWorld(2, 9);
    local v60, v61 = u4.AtticToWorld(16, 2);
    local v62, v63 = u4.AtticToWorld(1, 9);
    local v64, v65 = u4.AtticToWorld(u4.ATTIC_WIDTH - 2, 1);

    return {
        fg = v45,
        bg = v47,
        pads = v46,
        nodes = v48,
        spawn = { v58, v59 },
        chimney = { v60, v61 },
        bounds = {
            v62,
            v63,
            v64,
            v65
        }
    };
end;

u4.PHASES = { {
        name = "doorbell",
        title = "THE DOORBELL",
        down = 0.6666666666666666,
        ghosts = 4,
        minds = 0,
        node = 45,
        dark = false
    }, {
        name = "mind",
        title = "MIND GAMES",
        down = 0.3333333333333333,
        ghosts = 2,
        minds = 2,
        node = 45,
        dark = false
    }, {
        name = "dark",
        title = "LIGHTS OUT",
        down = 0,
        ghosts = 3,
        minds = 1,
        node = 30,
        dark = true,
        globs = 3.5
    } };
u4.KING_HP = 6000;
u4.NIGHTMARE_HP = 9000;
u4.NIGHTMARE_NODE = 0.75;
u4.DAWN = 600;
u4.MAX_CHARGES = 4;
u4.NODE_REACH = 1.6;
u4.GLOB_WARN = 1;
u4.GLOB_RADIUS = 1.2;

function u4.IsAttic(p66) -- Line: 430
    -- upvalues: u4 (copy)
    local v67;

    if typeof(p66) == "string" then
        v67 = string.sub(p66, 1, #u4.ATTIC_PREFIX) == u4.ATTIC_PREFIX;
    else
        v67 = false;
    end;

    return v67;
end;

return u4;