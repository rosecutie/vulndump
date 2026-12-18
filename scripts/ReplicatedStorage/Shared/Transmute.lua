-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local ItemAtlas = require(script_Parent.ItemAtlas);
local u1 = {
    BOOTH = 9170,
    COST = 10000,
    MAX = 12,
    ATTRIBUTE = "Transmutes",
    LOOK = table.freeze({
        HatId = "HatLook",
        ShirtId = "ShirtLook",
        PantsId = "PantsLook",
        FeetId = "FeetLook",
        FaceItemId = "FaceItemLook",
        HandId = "HandLook",
        BackId = "BackLook",
        HairId = "HairLook",
        ChestId = "ChestLook"
    }),
    SLOTS = table.freeze({ "HatId", "ShirtId", "PantsId", "FeetId", "FaceItemId", "HandId", "BackId", "HairId", "ChestId" }),
    SLOT_NAMES = table.freeze({
        HatId = "Hat",
        ShirtId = "Shirt",
        PantsId = "Pants",
        FeetId = "Feet",
        FaceItemId = "Face",
        HandId = "Hand",
        BackId = "Back",
        HairId = "Hair",
        ChestId = "Chest"
    }),
    BLOCK = table.freeze({
        [1020] = true,
        [1876] = true,
        [5418] = true,
        [10492] = true,
        [3074] = true,
        [8496] = true
    }),
    ALLOW = table.freeze({})
};
local u2 = {
    shirt = "ShirtId",
    pants = "PantsId",
    feet = "FeetId",
    hater = "HatId",
    faceitem = "FaceItemId",
    back = "BackId",
    handitem = "HandId",
    longhanditem = "HandId",
    chestitem = "ChestId"
};
local u3 = {
    [0] = "HatId",
    [1] = "ShirtId",
    [2] = "PantsId",
    [3] = "FeetId",
    [4] = "FaceItemId",
    [5] = "HandId",
    [6] = "BackId",
    [7] = "HairId",
    [8] = "ChestId",
    [9] = "AncesId"
};
local u4 = {
    faceitem = true,
    shirt = true,
    feet = true,
    hairhair = true,
    hair = true,
    pants = true,
    handitem = true,
    longhanditem = true,
    back = true,
    chestitem = true,
    cosmetics = true
};

local function isVanillaSheet(p5: string) -- Line: 72
    -- upvalues: u4 (copy)
    local v6 = p5:match("^player_(%l+)%d*%.png$") or p5:match("^player_(%l+)_monthly%d+%.png$");
    local v7;

    if v6 == nil then
        v7 = false;
    else
        v7 = u4[v6] == true;
    end;

    return v7;
end;

function u1.SlotOf(p8) -- Line: 78
    -- upvalues: ItemAtlas (copy), u2 (copy), u3 (copy)
    if typeof(p8) ~= "number" then
        return nil;
    end;

    local v9 = ItemAtlas[p8];

    if not v9 or v9.kind ~= 20 then
        return nil;
    end;

    local v10 = v9.sheet:match("^player_([a-z]+)");

    if v10 then
        v10 = u2[v10];
    end;

    if v10 then
        return v10;
    end;

    if v9.clothingType == nil then
        return nil;
    end;

    return u3[v9.clothingType];
end;

local u11 = nil;

local function collect(p12: any, p13: table, p14: number) -- Line: 91
    -- upvalues: collect (copy)
    if typeof(p12) ~= "table" or p14 > 4 then
        return;
    end;

    local v15 = rawget(p12, "id");

    if typeof(v15) == "number" then
        p13[v15] = true;
    end;

    for _, v in p12 do
        if typeof(v) == "table" then
            collect(v, p13, p14 + 1);
        end;
    end;
end;

local function banners() -- Line: 99
    -- upvalues: u11 (ref), script_Parent (copy), collect (copy)
    local v16 = u11;

    if v16 then
        return v16;
    end;

    local v17 = {};

    for _, v in require(script_Parent.BannerConfig) do
        if typeof(v) == "table" then
            collect(v, v17, 1);
        end;
    end;

    u11 = v17;

    return v17;
end;

local u18 = nil;

local function special() -- Line: 112
    -- upvalues: u18 (ref), script_Parent (copy)
    local v19 = u18;

    if v19 then
        return v19;
    end;

    local v20 = {};

    for i in require(script_Parent.PetItems) do
        if typeof(i) == "number" then
            v20[i] = true;
        end;
    end;

    for i in require(script_Parent.RideStyles) do
        if typeof(i) == "number" then
            v20[i] = true;
        end;
    end;

    for _, v in require(script_Parent.HatLevels).IDS do
        v20[v] = true;
    end;

    for _, v in require(script_Parent.BowLevels).IDS do
        v20[v] = true;
    end;

    local DungeonGearConfig = require(script_Parent.DungeonGearConfig);

    for _, v in DungeonGearConfig.SLOT_ORDER do
        for _, v2 in DungeonGearConfig.CatalogForSlot(v) do
            v20[v2.id] = true;
        end;
    end;

    u18 = v20;

    return v20;
end;

function u1.Why(p21) -- Line: 133
    -- upvalues: u1 (copy), ItemAtlas (copy), script_Parent (copy), banners (copy), special (copy), u4 (copy)
    if typeof(p21) ~= "number" then
        return "That isn\'t an item.";
    end;

    local v22 = u1.SlotOf(p21);

    if not (v22 and u1.LOOK[v22]) then
        return "Only clothing fits in the Transmutabooth.";
    end;

    local v23 = ItemAtlas[p21];
    local Untradeable = require(script_Parent.Untradeable);

    if banners()[p21] then
        return "Banner items can\'t be transmuted.";
    end;

    if Untradeable.Is(p21, v23.itemCategory) then
        return "Untradeable items can\'t be transmuted.";
    end;

    if u1.BLOCK[p21] or special()[p21] then
        return "This item\'s look is part of what it does, so it can\'t be transmuted.";
    end;

    if u1.ALLOW[p21] then
        return nil;
    end;

    local sheet = v23.sheet;
    local v24 = sheet:match("^player_(%l+)%d*%.png$") or sheet:match("^player_(%l+)_monthly%d+%.png$");
    local v25;

    if v24 == nil then
        v25 = false;
    else
        v25 = u4[v24] == true;
    end;

    return not v25 and "Special and event items can\'t be transmuted." or nil;
end;

function u1.Allowed(p26) -- Line: 147
    -- upvalues: u1 (copy)
    return u1.Why(p26) == nil;
end;

function u1.PairWhy(p27, p28) -- Line: 152
    -- upvalues: u1 (copy)
    return p27 == p28 and "You can\'t transmute the same item... that would be silly!" or (u1.Why(p27) or u1.Why(p28) or (u1.SlotOf(p27) ~= u1.SlotOf(p28) and "The new look has to be from the same slot." or nil));
end;

function u1.Parse(p29) -- Line: 164
    -- upvalues: u1 (copy)
    local v30 = {};

    if typeof(p29) ~= "string" then
        return v30;
    end;

    local v31 = 0;

    for i, v in p29:gmatch("(%d+):(%d+)") do
        local v32 = tonumber(i);
        local v33 = tonumber(v);

        if v32 and (v33 and (v32 ~= v33 and (v30[v32] == nil and v31 < u1.MAX))) then
            v30[v32] = v33;
            v31 = v31 + 1;
        end;
    end;

    return v30;
end;

function u1.Format(p34: table) -- Line: 178
    local v35 = {};

    for i in p34 do
        table.insert(v35, i);
    end;

    if #v35 == 0 then
        return nil;
    end;

    table.sort(v35);
    local table_create_ret = table.create(#v35);

    for i, v in v35 do
        table_create_ret[i] = `{v}:{p34[v]}`;
    end;

    return table.concat(table_create_ret, ",");
end;

function u1.Count(p36: table) -- Line: 188
    local v37 = 0;

    for _ in p36 do
        v37 = v37 + 1;
    end;

    return v37;
end;

function u1.ActiveLook(p38: table, p39: number, p40: function) -- Line: 195
    -- upvalues: u1 (copy)
    local v41 = p38[p39];

    if not v41 or u1.PairWhy(p39, v41) then
        return nil;
    end;

    if p40(v41) < 1 then
        return nil;
    end;

    return v41;
end;

return table.freeze(u1);