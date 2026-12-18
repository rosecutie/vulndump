-- Decompiled with Potassium's decompiler.

local u1 = {
    SEED_BREAK_HITS = 10,
    ActionType = table.freeze({
        FIST = 0,
        WRENCH = 1,
        DOOR = 2,
        LOCK = 3,
        GEMS = 4,
        TREASURE = 5,
        DEADLY_BLOCK = 6,
        TRAMPOLINE = 7,
        CONSUMABLE = 8,
        GATEWAY = 9,
        SIGN = 10,
        BOOMBOX = 12,
        MAIN_DOOR = 13,
        PLATFORM = 14,
        BEDROCK = 15,
        LAVA = 16,
        FOREGROUND = 17,
        BACKGROUND = 18,
        SEED = 19,
        CLOTHES = 20,
        FOREGROUND_ANIM = 21,
        WEATHER = 22,
        BACKGROUND_ANIM = 23,
        BOUNCY = 24,
        PAIN_BLOCK = 25,
        PORTAL = 26,
        CHEST = 27,
        BG_WEATHER = 28,
        ICE = 29,
        SWITCHEROO = 31,
        STORAGE_CHEST = 32,
        CHECKPOINT = 34,
        DICE = 36,
        LAB = 39,
        DEADLY_IF_ON = 45,
        HEART_MONITOR = 46,
        SECURITY_CAMERA = 50,
        WIND = 60,
        DISPLAY_BLOCK = 61,
        VENDING = 62,
        STEAM_LAVA_IF_ON = 70,
        COUNTRY_FLAG = 73,
        DISPLAY_SHELF = 83,
        VIP_ENTRANCE = 84,
        PORTRAIT = 88,
        TEAM_ENTRANCE_PUNCH = 104,
        TEAM_ENTRANCE_GROW = 105,
        TEAM_ENTRANCE_BUILD = 106,
        MAGPLANT = 111,
        ITEM_PLANTER = 112,
        STORM_CLOUD = 122,
        BOOMBOX2 = 122,
        VANISHING = 126,
        SWITCHEROO2 = 138,
        FRIENDS_ENTRANCE = 142,
        CONVEYOR_BELT = 144
    }),
    CollisionType = table.freeze({
        NONE = 0,
        SOLID = 1,
        PLATFORM = 2,
        ENTRANCE = 3,
        SWITCHEROO = 4,
        ONE_WAY_HORIZONTAL = 5,
        VIP_ENTRANCE = 6,
        ONE_WAY_VERTICAL = 7,
        ADVENTURE_DOOR = 8,
        GORILLA = 9,
        TEAM_ENTRANCE = 10,
        GUILD_ENTRANCE = 11,
        STORM_CLOUD = 12,
        FRIENDS_ENTRANCE = 13,
        IF_ON = 64
    }),
    EditType = table.freeze({
        NONE = 0,
        MULTIFACING = 1,
        WRENCHABLE = 2,
        PERMANENT = 4,
        DROPLESS = 8,
        NO_SEED = 16,
        NO_SELF = 32,
        NO_SHADOW = 64,
        WORLD_LOCK = 128
    }),
    EditCategory = table.freeze({
        NONE = 0,
        BETA = 1,
        AUTOPICKUP = 2,
        MOD = 4,
        RANDGROW = 8,
        PUBLIC = 16,
        FOREGROUND = 32,
        HOLIDAY = 64,
        UNTRADABLE = 128
    }),
    TileFlag = table.freeze({
        TILEEXTRA = 1,
        LOCKED = 2,
        SEED = 16,
        FLIPPED = 32,
        OPEN = 64,
        PUBLIC = 128,
        SILENCED = 512,
        WATER = 1024,
        GLUE = 2048,
        FIRE = 4096,
        RED = 8192,
        GREEN = 16384,
        BLUE = 32768
    }),
    TileDataType = table.freeze({
        NONE = 0,
        DOOR = 1,
        SIGN = 2,
        LOCK = 3,
        SEED = 4,
        HEART_MONITOR = 11,
        DISPLAYBLOCK = 23,
        DISPLAYSHELF = 43,
        VIPDOOR = 44,
        PORTRAIT = 48
    }),
    TILE_SIZE_X = 3,
    TILE_SIZE_Y = 3,
    TILE_SIZE_Z = 1
};
u1.TILE_SIZE = Vector3.new(u1.TILE_SIZE_X, u1.TILE_SIZE_Y, u1.TILE_SIZE_Z);
u1.Z_PLANE = 0;
u1.BACKGROUND_Z_OFFSET = -0.025;
u1.FOREGROUND_DEPTH = 0.1;
u1.BACKGROUND_DEPTH = 0.1;
u1.World = table.freeze({
    Width = 100,
    Height = 60,
    MinX = -49,
    MinY = -39,
    SurfaceRow = 24,
    LavaRow = 50,
    BedrockRow = 54
});
u1.PLACE_REACH_TILES = 2;
u1.MAX_INTERACTION_RADIUS = 5;
u1.PUNCH_COOLDOWN = 0.18;
u1.PLACE_COOLDOWN = 0.06;
u1.WATER_BUCKET = 822;
u1.POCKET_LIGHTER = 3062;
u1.FIRE_HOSE = 3066;
u1.NEUTRON_GUN = 3716;
u1.NEUTRON_PACK = 3714;
u1.STEAM_CRANK = 3768;
u1.CONSUMABLE_FLIGHT = 0.15;
u1.DOOR_MARKERS = table.freeze({
    [1684] = true,
    [1912] = true,
    [4482] = true
});

function u1.IsConsumable(p2: number) -- Line: 211
    -- upvalues: u1 (copy)
    local Item = u1.GetItem(p2);
    local v3;

    if Item == nil then
        v3 = false;
    else
        v3 = Item.actionType == u1.ActionType.CONSUMABLE;
    end;

    return v3;
end;

u1.PLACE_REACH_TIME = 0.2;
u1.DAMAGE_RESET_TIME = 8;
u1.DROP_LIFETIME = 60;
u1.MAX_DROP_PILES = 750;
u1.MAX_DROP_JOIN_TILES = 3;
u1.WORLD_DROP_CONSOLIDATE_PILES = 250;
u1.WORLD_DROP_CONSOLIDATE_TILES = 4;
u1.MAX_WORLD_DROP_PILES = 2000;
u1.DROP_MAGNET_RADIUS = 4;
u1.Layers = {
    FOREGROUND = "Foreground",
    BACKGROUND = "Background"
};
u1.Blocks = {
    [0] = {
        id = 0,
        name = "Blank",
        breakHits = 0,
        layer = "Foreground",
        solid = false,
        color = Color3.fromRGB(0, 0, 0),
        material = Enum.Material.Air
    },
    [2] = {
        id = 2,
        name = "Dirt",
        breakHits = 3,
        layer = "Foreground",
        solid = true,
        dropId = 2,
        dropChance = 1,
        seedDropId = 3,
        seedDropChance = 0.35,
        color = Color3.fromRGB(134, 89, 45),
        material = Enum.Material.Mud
    },
    [3] = {
        id = 3,
        name = "Dirt Seed",
        layer = "Foreground",
        solid = false,
        dropId = 3,
        breakHits = u1.SEED_BREAK_HITS,
        color = Color3.fromRGB(166, 124, 82),
        material = Enum.Material.SmoothPlastic
    },
    [4] = {
        id = 4,
        name = "Lava",
        breakHits = 4,
        layer = "Foreground",
        solid = true,
        dropId = 4,
        dropChance = 1,
        seedDropId = 5,
        seedDropChance = 0.25,
        color = Color3.fromRGB(255, 95, 20),
        material = Enum.Material.Neon
    },
    [6] = {
        id = 6,
        name = "Main Door",
        breakHits = -1,
        layer = "Foreground",
        solid = false,
        editableType = 20,
        itemCategory = 4,
        color = Color3.fromRGB(220, 190, 60),
        material = Enum.Material.WoodPlanks
    },
    [8] = {
        id = 8,
        name = "Bedrock",
        breakHits = -1,
        layer = "Foreground",
        solid = true,
        editableType = 20,
        itemCategory = 4,
        color = Color3.fromRGB(35, 35, 38),
        material = Enum.Material.Slate
    },
    [10] = {
        id = 10,
        name = "Rock",
        breakHits = 10,
        layer = "Foreground",
        solid = true,
        dropId = 10,
        dropChance = 1,
        seedDropId = 11,
        seedDropChance = 0.2,
        color = Color3.fromRGB(120, 120, 125),
        material = Enum.Material.Rock
    },
    [12] = {
        id = 12,
        name = "Door",
        breakHits = 5,
        layer = "Foreground",
        solid = false,
        dropId = 12,
        dropChance = 1,
        seedDropId = 13,
        seedDropChance = 0.25,
        editableType = 2,
        color = Color3.fromRGB(165, 115, 65),
        material = Enum.Material.WoodPlanks
    },
    [14] = {
        id = 14,
        name = "Cave Background",
        breakHits = 3,
        layer = "Background",
        solid = false,
        dropId = 14,
        dropChance = 1,
        seedDropId = 15,
        seedDropChance = 0.2,
        color = Color3.fromRGB(58, 42, 30),
        material = Enum.Material.Slate
    },
    [16] = {
        id = 16,
        name = "Grass",
        breakHits = 2,
        layer = "Foreground",
        solid = false,
        dropId = 16,
        dropChance = 1,
        seedDropId = 17,
        seedDropChance = 0.35,
        color = Color3.fromRGB(75, 160, 50),
        material = Enum.Material.Grass
    },
    [18] = {
        id = 18,
        name = "Fist",
        breakHits = 0,
        layer = "Foreground",
        solid = false,
        color = Color3.fromRGB(240, 200, 160),
        material = Enum.Material.SmoothPlastic
    },
    [20] = {
        id = 20,
        name = "Sign",
        breakHits = 5,
        layer = "Foreground",
        solid = false,
        dropId = 20,
        dropChance = 1,
        seedDropId = 21,
        seedDropChance = 0.25,
        editableType = 2,
        color = Color3.fromRGB(200, 175, 120),
        material = Enum.Material.WoodPlanks
    },
    [22] = {
        id = 22,
        name = "Daisy",
        breakHits = 3,
        layer = "Foreground",
        solid = false,
        dropId = 22,
        dropChance = 1,
        seedDropId = 23,
        seedDropChance = 0.25,
        color = Color3.fromRGB(245, 245, 230),
        material = Enum.Material.SmoothPlastic
    },
    [202] = {
        id = 202,
        name = "Small Lock",
        breakHits = 10,
        layer = "Foreground",
        solid = true,
        dropId = 202,
        dropChance = 1,
        editableType = 14,
        itemCategory = 2,
        color = Color3.fromRGB(205, 160, 55),
        material = Enum.Material.Metal
    },
    [204] = {
        id = 204,
        name = "Big Lock",
        breakHits = 10,
        layer = "Foreground",
        solid = true,
        dropId = 204,
        dropChance = 1,
        editableType = 14,
        itemCategory = 2,
        color = Color3.fromRGB(212, 165, 48),
        material = Enum.Material.Metal
    },
    [206] = {
        id = 206,
        name = "Huge Lock",
        breakHits = 10,
        layer = "Foreground",
        solid = true,
        dropId = 206,
        dropChance = 1,
        editableType = 14,
        itemCategory = 2,
        color = Color3.fromRGB(220, 170, 44),
        material = Enum.Material.Metal
    },
    [242] = {
        id = 242,
        name = "World Lock",
        breakHits = 42,
        layer = "Foreground",
        solid = true,
        dropId = 242,
        dropChance = 1,
        editableType = 142,
        itemCategory = 2,
        color = Color3.fromRGB(226, 172, 40),
        material = Enum.Material.Metal
    },
    [340] = {
        id = 340,
        name = "Chandelier",
        breakHits = 7,
        layer = "Foreground",
        solid = false,
        dropId = 340,
        dropChance = 1,
        seedDropId = 341,
        seedDropChance = 0.25,
        color = Color3.fromRGB(245, 215, 90),
        material = Enum.Material.Glass
    }
};
local ItemAtlas = require(script.Parent.ItemAtlas);
local table_freeze_ret = table.freeze({
    [-24] = 1,
    [202] = 10,
    [204] = 48,
    [206] = 200,
    [4994] = 200
});
u1.BUILDER_LOCK = 4994;

function u1.IsLock(p4: number) -- Line: 480
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v5 = ItemAtlas[p4];
    local v6;

    if v5 == nil then
        v6 = false;
    else
        v6 = v5.kind == u1.ActionType.LOCK;
    end;

    return v6;
end;

function u1.IsSeed(p7: number) -- Line: 485
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v8 = ItemAtlas[p7];
    local v9;

    if v8 == nil then
        v9 = false;
    else
        v9 = v8.seed ~= nil and true or v8.kind == u1.ActionType.SEED;
    end;

    return v9;
end;

function u1.IsWorldLock(p10: number) -- Line: 490
    -- upvalues: u1 (copy), ItemAtlas (copy), table_freeze_ret (copy)
    if not u1.IsLock(p10) then
        return false;
    end;

    local v11 = ItemAtlas[p10];

    return v11 and bit32.band(v11.editableType or 0, u1.EditType.WORLD_LOCK) ~= 0 and true or table_freeze_ret[p10] == nil;
end;

function u1.AreaLockSize(p12: number) -- Line: 501
    -- upvalues: table_freeze_ret (copy)
    return table_freeze_ret[p12];
end;

local u13 = {};

for _, v in pairs(u1.Blocks) do
    local seedDropId = v.seedDropId;

    if seedDropId and not u1.Blocks[seedDropId] then
        u13[seedDropId] = {
            layer = "Foreground",
            solid = false,
            id = seedDropId,
            name = v.name .. " Seed",
            breakHits = u1.SEED_BREAK_HITS,
            color = v.color,
            material = Enum.Material.SmoothPlastic,
            dropId = seedDropId
        };
    end;
end;

local u14 = {};
local u15 = {};
local FarmableItems = require(script.Parent.FarmableItems);

local function isFarmable(p16: number, p17: number?) -- Line: 529
    -- upvalues: ItemAtlas (copy), FarmableItems (copy)
    local v18 = ItemAtlas[p16];
    local v19;

    if p17 == nil or (v18 == nil or v18.seed ~= nil) then
        v19 = false;
    else
        v19 = FarmableItems[p16] == true;
    end;

    return v19;
end;

local function enrichWithAtlas(p20: number, p21: table) -- Line: 534
    -- upvalues: u15 (copy), ItemAtlas (copy), FarmableItems (copy), u1 (copy)
    if u15[p20] then
        return p21;
    end;

    u15[p20] = true;
    local v22 = ItemAtlas[p20];

    if v22 then
        if p21.actionType == nil then
            p21.actionType = v22.kind;
        end;

        if p21.collisionType == nil then
            p21.collisionType = v22.collisionType or 0;
        end;

        if p21.spreadType == nil then
            p21.spreadType = v22.spreadType;
        end;

        if p21.editableType == nil then
            p21.editableType = v22.editableType or 0;
        end;

        if p21.itemCategory == nil then
            p21.itemCategory = v22.itemCategory or 0;
        end;

        if p21.farmable == nil then
            local v23 = ItemAtlas[p20];
            local v24;

            if p21.seedDropId == nil or (v23 == nil or v23.seed ~= nil) then
                v24 = false;
            else
                v24 = FarmableItems[p20] == true;
            end;

            p21.farmable = v24;

            return p21;
        end;
    else
        if p21.actionType == nil then
            p21.actionType = 0;
        end;

        if p21.collisionType == nil then
            local v25;

            if p21.solid then
                v25 = u1.CollisionType.SOLID;
            else
                v25 = u1.CollisionType.NONE;
            end;

            p21.collisionType = v25;
        end;

        if p21.editableType == nil then
            p21.editableType = 0;
        end;

        if p21.itemCategory == nil then
            p21.itemCategory = 0;
        end;
    end;

    return p21;
end;

function u1.GetItem(p26: number) -- Line: 577
    -- upvalues: u1 (copy), u13 (copy), enrichWithAtlas (copy), u14 (copy), ItemAtlas (copy), FarmableItems (copy)
    local v27 = u1.Blocks[p26] or u13[p26];

    if v27 then
        return enrichWithAtlas(p26, v27);
    end;

    local v28 = u14[p26];

    if v28 then
        return v28;
    end;

    local v29 = ItemAtlas[p26];

    if not v29 then
        return nil;
    end;

    local kind = v29.kind;
    local v30 = v29.editableType or 0;
    local v31 = v29.itemCategory or 0;

    if p26 == 5086 then
        v31 = bit32.bor(v31, u1.EditCategory.AUTOPICKUP);
    end;

    local v32;

    if kind == u1.ActionType.DEADLY_IF_ON and p26 ~= 4712 then
        v32 = u1.CollisionType.IF_ON;
    else
        v32 = v29.collisionType or 0;
    end;

    local v33 = bit32.band(v31, u1.EditCategory.FOREGROUND) == 0 and ((kind == u1.ActionType.BACKGROUND or (kind == u1.ActionType.WEATHER or (kind == u1.ActionType.BACKGROUND_ANIM or kind == u1.ActionType.BG_WEATHER))) and "Background" or "Foreground") or "Foreground";
    local v34 = v29.seed ~= nil and true or kind == u1.ActionType.SEED;
    local v35;

    if v34 then
        v35 = u1.SEED_BREAK_HITS;
    else
        v35 = v29.breakHits == nil and 3 or v29.breakHits;
    end;

    local v36 = nil;

    if not (v34 or (p26 % 2 ~= 0 or (bit32.band(v30, u1.EditType.NO_SEED) ~= 0 or require(script.Parent.SeedRules).Disabled(p26)))) then
        local v37 = ItemAtlas[p26 + 1];

        if v37 and (v37.seed ~= nil or v37.kind == u1.ActionType.SEED) then
            v36 = p26 + 1;
        end;
    end;

    local v38 = {
        id = p26,
        name = v29.name,
        breakHits = v35,
        layer = v33
    };
    local v39 = not v34;

    if v39 then
        if v33 == "Foreground" then
            v39 = kind == u1.ActionType.LOCK and true or v32 == u1.CollisionType.SOLID;
        else
            v39 = false;
        end;
    end;

    v38.solid = v39;
    local v40;

    if v34 and v29.seed then
        v40 = v29.seed.baseColor;
    else
        v40 = Color3.fromRGB(140, 140, 140);
    end;

    v38.color = v40;
    local v41;

    if v33 == "Background" then
        v41 = Enum.Material.Slate;
    else
        v41 = Enum.Material.SmoothPlastic;
    end;

    v38.material = v41;
    local v42;

    if v35 > 0 then
        v42 = p26;
    else
        v42 = nil;
    end;

    v38.dropId = v42;
    v38.dropChance = v35 > 0 and 1 or nil;
    v38.seedDropId = v36;
    v38.seedDropChance = v36 and 0.25 or nil;
    local v43 = ItemAtlas[p26];
    local v44;

    if v36 == nil or (v43 == nil or v43.seed ~= nil) then
        v44 = false;
    else
        v44 = FarmableItems[p26] == true;
    end;

    v38.farmable = v44;
    v38.actionType = kind;
    v38.collisionType = v32;
    v38.spreadType = v29.spreadType;
    v38.editableType = v30;
    v38.itemCategory = v31;
    local v45 = require(script.Parent.BountifulIds).BreakDrop(p26);

    if v45 then
        v38.dropId = v45;
        v38.seedDropId = v45 + 1;
        v38.seedDropChance = 0.25;
    end;

    u14[p26] = v38;

    return v38;
end;

local u46 = {
    [0] = true,
    [1] = true,
    [4] = true,
    [u1.ActionType.CONSUMABLE] = true,
    [u1.ActionType.CLOTHES] = true,
    [37] = true,
    [64] = true,
    [107] = true,
    [129] = true
};

function u1.GetPlacementLayer(p47: number, p48: boolean?) -- Line: 656
    -- upvalues: u1 (copy), u46 (copy)
    if p47 == 0 then
        return nil;
    end;

    local Item = u1.GetItem(p47);

    if not Item or u46[Item.actionType] then
        return nil;
    end;

    if Item.breakHits <= 0 and not p48 then
        return nil;
    end;

    return Item.layer;
end;

local u49 = {
    [106] = Vector2.zero,
    [218] = Vector2.new(0, 1),
    [652] = Vector2.new(-6, 0),
    [1450] = Vector2.zero,
    [1600] = Vector2.new(-5, 2),
    [1604] = Vector2.zero,
    [2068] = Vector2.new(0, 1),
    [3426] = Vector2.zero,
    [4418] = Vector2.new(0, 2),
    [4448] = Vector2.new(0, 1),
    [4962] = Vector2.zero
};
u1.THEATER_SEAT = 1604;
local u50 = {
    [1256] = Vector2.new(5, 10),
    [6426] = Vector2.new(5, 9)
};

function u1.IsBed(p51: number) -- Line: 694
    -- upvalues: u50 (copy)
    return u50[p51] ~= nil;
end;

function u1.IsSomethingToSitOn(p52: number) -- Line: 698
    -- upvalues: u49 (copy), u50 (copy)
    return u49[p52] ~= nil and true or u50[p52] ~= nil;
end;

function u1.CanFlipSeat(p53: number) -- Line: 702
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v54 = ItemAtlas[p53];
    local v55 = u1.IsSomethingToSitOn(p53);

    if v55 then
        if v54 == nil then
            v55 = false;
        else
            v55 = bit32.band(v54.editableType or 0, u1.EditType.MULTIFACING) ~= 0;
        end;
    end;

    return v55;
end;

function u1.GetSittingOffset(p56: number, p57: number) -- Line: 710
    -- upvalues: u50 (copy), u49 (copy), u1 (copy)
    local v58 = u50[p56];

    if v58 then
        return Vector2.new(v58.X * p57, -v58.Y);
    end;

    local v59 = u49[p56];

    if not v59 then
        return Vector2.zero;
    end;

    if p56 == u1.THEATER_SEAT then
        return Vector2.new(0, -12);
    end;

    return Vector2.new((4 + v59.X) * p57, -7 - v59.Y);
end;

function u1.IsSeedSupport(p60: number?) -- Line: 721
    -- upvalues: u1 (copy)
    if p60 then
        p60 = u1.GetItem(p60);
    end;

    local v61;

    if p60 == nil or p60.layer ~= "Foreground" then
        v61 = false;
    else
        v61 = p60.solid or p60.collisionType == u1.CollisionType.PLATFORM;
    end;

    return v61;
end;

function u1.IsChest(p62: number?) -- Line: 728
    -- upvalues: u1 (copy)
    if p62 then
        p62 = u1.GetItem(p62);
    end;

    local v63;

    if p62 == nil then
        v63 = false;
    else
        v63 = p62.actionType == u1.ActionType.STORAGE_CHEST;
    end;

    return v63;
end;

local table_freeze_ret2 = table.freeze({
    [1694] = true,
    [1696] = true,
    [1698] = true,
    [1700] = true,
    [1702] = true,
    [4706] = true,
    [4710] = true,
    [4716] = true,
    [4738] = true,
    [4744] = true
});

function u1.WrenchPublicKind(p64: number?) -- Line: 741
    -- upvalues: ItemAtlas (copy), u1 (copy), table_freeze_ret2 (copy)
    if p64 == nil then
        return nil;
    end;

    local v65 = ItemAtlas[p64];

    if not v65 or v65.seed ~= nil then
        return nil;
    end;

    if p64 == u1.STEAM_CRANK then
        return "Toggle";
    end;

    local kind = v65.kind;

    if kind == u1.ActionType.SWITCHEROO then
        return not table_freeze_ret2[p64] and v65.collisionType ~= u1.CollisionType.ADVENTURE_DOOR and "Toggle" or nil;
    end;

    return kind == u1.ActionType.SWITCHEROO2 and "Toggle" or ((kind == u1.ActionType.DICE or (kind == u1.ActionType.BOOMBOX or kind == u1.ActionType.BOOMBOX2)) and "Boombox" or ((kind == u1.ActionType.GATEWAY or (kind == u1.ActionType.TEAM_ENTRANCE_PUNCH or (kind == u1.ActionType.TEAM_ENTRANCE_GROW or (kind == u1.ActionType.TEAM_ENTRANCE_BUILD or kind == u1.ActionType.FRIENDS_ENTRANCE)))) and "Entrance" or (v65.collisionType == u1.CollisionType.ENTRANCE and bit32.band(v65.editableType or 0, u1.EditType.WRENCHABLE) ~= 0 and "Entrance" or nil)));
end;

function u1.IsPublicToggleable(p66: number?) -- Line: 784
    -- upvalues: u1 (copy)
    local v67 = u1.WrenchPublicKind(p66);

    return v67 == "Toggle" and true or v67 == "Boombox";
end;

function u1.IsSilenceableToggle(p68: number?) -- Line: 789
    -- upvalues: u1 (copy)
    return u1.WrenchPublicKind(p68) == "Boombox";
end;

function u1.ResolveLockViewerColumn(p69: number?, p70: number, p71: boolean, p72: boolean) -- Line: 795
    return (p69 == nil or p69 ~= p70) and ((p71 or p72) and 1 or 2) or 3;
end;

function u1.LockAtlasOffset(p73: number, p74: number, p75: number?, p76: number, p77: boolean, p78: boolean) -- Line: 810
    -- upvalues: u1 (copy)
    local v79 = u1.ResolveLockViewerColumn(p75, p76, p77, p78);

    return Vector2.new(p73 + v79 * 32, p74);
end;

return u1;