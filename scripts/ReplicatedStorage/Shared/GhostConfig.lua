-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local u1 = {};
local u2 = TileConfig.TILE_SIZE_X / 32;
u1.PIXEL = u2;
u1.NEUTRON_GUN = TileConfig.NEUTRON_GUN;
u1.NEUTRON_PACK = TileConfig.NEUTRON_PACK;
u1.GHOST_JAR = 3720;
u1.GHOST_IN_A_JAR = 3722;
u1.MIND_GHOST_IN_A_JAR = 6080;
u1.GHOST_CHARM = 3750;
u1.POWER_NODE = 6084;
u1.POWER_GLOVE = 6086;
u1.BOSS_GOO = 6078;
u1.ECTOJUICER = 6096;
u1.SPIRIT_BOARD = 6062;
u1.DARK_SPIRIT_BOARD = 6060;
u1.SEERS = table.freeze({
    [3710] = true,
    [4552] = true
});
u1.GHOST = 1;
u1.MIND = 2;
u1.SHARK = 3;
u1.WINTER = 4;
u1.BOSS = 5;
u1.KING = 6;
u1.GOLDEN = 7;
u1.KINDS = table.freeze({
    table.freeze({
        name = "Ghost",
        row = 0,
        faint = false,
        reward = 3722,
        speed = { 20, 50 },
        effect = {
            type = "SLIMED",
            icon = 3728,
            name = "Slimed!",
            added = "You\'re covered in ectoplasm!",
            removed = "You got cleaned up.",
            seconds = 6
        },
        immune = {
            [3718] = "",
            [8496] = "`2My Ghostking\'s Glory protected me from the ghost!``",
            [9098] = "`2My Ghostking\'s Command protected me from the ghost!``"
        },
        bubbles = { "`2AIYEE! A ghost!``", "`2I\'ve been slimed!``" }
    }),
    table.freeze({
        name = "Mind Ghost",
        row = 3,
        faint = false,
        reward = 6080,
        speed = { 45, 80 },
        effect = {
            type = "MIND_CONTROL",
            icon = 6080,
            name = "Mind Control!",
            added = "This ghost will make you absolutely crazy!",
            removed = "Sanity slowly returns.",
            seconds = 6
        },
        immune = {
            [6092] = "`2My Foil Hat protected me from the mind ghost!``",
            [6374] = "`2My Alien Mind Protector protected me from the mind ghost!``",
            [8496] = "`2My Ghostking\'s Glory protected me from the mind ghost!``",
            [9098] = "`2My Ghostking\'s Command protected me from the mind ghost!``"
        },
        bubbles = { "`4AIYEE! A mind control ghost!``" }
    }),
    table.freeze({
        name = "Ghost Shark",
        row = 1,
        faint = true,
        reward = 3722,
        effect = nil,
        speed = { 25, 55 },
        immune = {
            [8496] = "`2My Ghostking\'s Glory protected me from the ghost shark!``",
            [9098] = "`2My Ghostking\'s Command protected me from the ghost shark!``"
        },
        bubbles = { "`2GHOOOOST SHAAAARRKK!!``", "`2GHOST SHARK ATTACK!``", "`2CHOMP CHOMP``" }
    }),
    table.freeze({
        name = "Ghost of Winterfest Past",
        row = 2,
        faint = true,
        reward = 3722,
        speed = { 20, 50 },
        effect = {
            type = "FROZEN",
            icon = 3722,
            name = "Frozen!",
            added = "I feel a chill in the air!",
            removed = "You thaw out.",
            seconds = 2
        },
        immune = {
            [8496] = "`2My Ghostking\'s Glory protected me from the ghost!``",
            [9098] = "`2My Ghostking\'s Command protected me from the ghost!``"
        },
        bubbles = { "It\'s the ghost of Winterfest past!", "I feel a chill in the air!" }
    }),
    table.freeze({
        name = "Boss Ghost",
        row = 0,
        faint = false,
        everyone = true,
        reward = 6078,
        speed = { 15, 35 },
        effect = {
            type = "SLIMED",
            icon = 3728,
            name = "Slimed!",
            added = "You\'re covered in ectoplasm!",
            removed = "You got cleaned up.",
            seconds = 6
        },
        immune = {
            [8496] = "`2My Ghostking\'s Glory protected me from the Boss Ghost!``",
            [9098] = "`2My Ghostking\'s Command protected me from the Boss Ghost!``"
        },
        bubbles = { "`2The Boss Ghost slimed me!``", "`2BLEARGH! Boss Ghost goo!``" }
    }),
    table.freeze({
        name = "Ghostking",
        row = 0,
        faint = false,
        everyone = true,
        reward = 6078,
        speed = { 18, 40 },
        effect = {
            type = "SLIMED",
            icon = 3728,
            name = "Slimed!",
            added = "The Ghostking slimed you!",
            removed = "You got cleaned up.",
            seconds = 4
        },
        immune = {
            [8496] = "`2My Ghostking\'s Glory protected me from the Ghostking!``",
            [9098] = "`2My Ghostking\'s Command protected me from the Ghostking!``"
        },
        bubbles = { "`2The Ghostking slimed me!``", "`2Royal goo! Ew!``" }
    }),
    table.freeze({
        name = "Golden Ghost",
        row = 0,
        faint = false,
        everyone = true,
        reward = 3722,
        speed = { 45, 85 },
        effect = {
            type = "SLIMED",
            icon = 3728,
            name = "Slimed!",
            added = "Golden goo! Shiny, but still goo.",
            removed = "You got cleaned up.",
            seconds = 4
        },
        immune = {
            [8496] = "",
            [9098] = ""
        },
        bubbles = { "`9GOLD! A Golden Ghost!``", "`9Shiny slime!``" }
    })
});
u1.WANDER = 0;
u1.LASSOED = 1;
u1.SUCKED = 2;
u1.MAX_GHOSTS = 25;
u1.MAX_JARS = 12;
u1.SIZE = 32 * u2;
u1.WANDER_REACH = 128 * u2;
u1.TOUCH_RADIUS = 20 * u2;
u1.BEAM_RADIUS = 18 * u2;
u1.PULL_SPEED = { 50, 70 };
u1.PULL_STOP = { 32, 64 };
u1.LASSO_COOLDOWN = 0.4;
u1.LASSO_HOVER = 0.75;
u1.SUCK_SPEED = 100;
u1.JAR_OPEN_DELAY = 2;
u1.JAR_OPEN_TIME = 5;
u1.JAR_CONE_WIDTH = 64 * u2;
u1.JAR_CONE_HEIGHT = 96 * u2;
u1.JAR_MOUTH_Y = 10 * u2;
u1.JAR_MOUTH_RADIUS = 24 * u2;
u1.BOSS_HP = 60000;
u1.BOSS_FIELD_DAMAGE = 100;
u1.BOSS_SIZE = 128 * u2;
u1.BOSS_TOUCH_RADIUS = 56 * u2;
u1.BOSS_BEAM_RADIUS = 64 * u2;
u1.BOSS_PULL_SPEED = { 40, 60 };
u1.BOSS_PULL_STOP = { 96, 128 };
u1.BOSS_FIELD_SLOW = 0.5;
u1.KING_PULL_SPEED = { 70, 100 };
u1.KING_PULL_STOP = { 64, 96 };
u1.KING_HOVER = 2;
u1.NODE_SECONDS = 60;
u1.NODE_CORNER_REACH = 1.5 * TileConfig.TILE_SIZE_X;
u1.FIELD_MIN_SIZE = 2 * TileConfig.TILE_SIZE_X;
u1.GLOVE_RADIUS = 48 * u2;
u1.SHEET = "ghast.png";
u1.CELL = 32;
u1.BOSS_SHEET = "slobby_page1.png";
u1.BOSS_CELL = 128;

function u1.IsBoss(p3: number) -- Line: 206
    -- upvalues: u1 (copy)
    return p3 == u1.BOSS and true or p3 == u1.KING;
end;

function u1.Speed(p4: number, p5: userdata) -- Line: 211
    -- upvalues: u1 (copy), u2 (copy)
    local v6 = u1.KINDS[p4] or u1.KINDS[1];

    return p5:NextNumber(v6.speed[1], v6.speed[2]) * u2;
end;

function u1.Position(p7: number, p8: number, p9: number, p10: number, p11: number, p12: number, p13: number) -- Line: 217
    if p12 <= 0 then
        return p9, p10, p11 <= p13;
    end;

    local v14 = (p13 - p11) / p12;

    if v14 >= 1 then
        return p9, p10, true;
    end;

    if v14 <= 0 then
        return p7, p8, false;
    end;

    return p7 + (p9 - p7) * v14, p8 + (p10 - p8) * v14, false;
end;

function u1.InCone(p15: number, p16: number, p17: number, p18: number, p19: number?) -- Line: 228
    -- upvalues: u1 (copy)
    local v20 = p19 or 1;
    local v21 = p15 - p17;
    local v22 = p16 - (p18 + u1.JAR_MOUTH_Y);
    local v23 = u1.JAR_MOUTH_RADIUS * v20;

    if v21 * v21 + v22 * v22 <= v23 * v23 then
        return true;
    end;

    local v24 = p16 - p18;

    if v24 <= 0 or u1.JAR_CONE_HEIGHT <= v24 then
        return false;
    end;

    return v24 * u1.JAR_CONE_WIDTH * v20 / u1.JAR_CONE_HEIGHT / 2 > math.abs(p15 - p17);
end;

function u1.Bounds(p25: number?) -- Line: 241
    -- upvalues: TileConfig (copy), u1 (copy)
    local World = TileConfig.World;
    local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
    local v26 = p25 and u1.IsBoss(p25) and 3 or 1;

    return (World.MinX + v26) * TILE_SIZE_X, (World.MinX + World.Width - 1 - v26) * TILE_SIZE_X, (World.MinY + v26) * TILE_SIZE_X, (World.MinY + World.Height - 1 - v26) * TILE_SIZE_X;
end;

local u27 = { "HatId", "HairId", "FaceItemId", "ShirtId", "PantsId", "FeetId", "HandId", "BackId", "ChestId" };

function u1.Protected(p28: number, p29: function) -- Line: 252
    -- upvalues: u1 (copy), u27 (copy)
    local v30 = u1.KINDS[p28];

    if not v30 then
        return false, nil;
    end;

    for _, v in ipairs(u27) do
        local v31 = p29(v);

        if typeof(v31) == "number" then
            local v32 = v30.immune[v31];

            if v32 ~= nil then
                local v33 = true;

                if v32 == "" then
                    return v33, nil;
                end;

                return v33, v32;
            end;
        end;
    end;

    return false, nil;
end;

function u1.Sees(p34: function) -- Line: 266
    -- upvalues: u27 (copy), u1 (copy)
    for _, v in ipairs(u27) do
        local v35 = p34(v);

        if typeof(v35) == "number" and u1.SEERS[v35] then
            return true;
        end;
    end;

    return false;
end;

return u1;