-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local PetBattleConfig = require(script.Parent.PetBattleConfig);
local TradeConfig = require(script.Parent.TradeConfig);
local TradeOnly = require(script.Parent.TradeOnly);
local Untradeable = require(script.Parent.Untradeable);
local u1 = {
    Starter = table.freeze({}),
    FIST = 18,
    WRENCH = 32,
    WOTW_TROPHY = 14374,
    GROWPEDIA = 6336
};
u1.TOOLS = table.freeze({ u1.FIST, u1.WRENCH, u1.GROWPEDIA });
local u2 = {
    [18] = 1,
    [32] = 2,
    [6336] = 3
};
u1.BASE_SLOTS = 16;
u1.SLOT_STEP = 10;
u1.MAX_UPGRADES = 38;
u1.MAX_SLOTS = u1.BASE_SLOTS + u1.SLOT_STEP * u1.MAX_UPGRADES;

function u1.Slots(p3: userdata) -- Line: 25
    -- upvalues: u1 (copy)
    local Attribute = p3:GetAttribute("BackpackSlots");

    if typeof(Attribute) ~= "number" then
        return u1.BASE_SLOTS;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.clamp(math_floor_ret, u1.BASE_SLOTS, u1.MAX_SLOTS);
end;

function u1.UpgradeLevel(p4: userdata) -- Line: 32
    -- upvalues: u1 (copy)
    return (u1.Slots(p4) - u1.BASE_SLOTS) // u1.SLOT_STEP;
end;

function u1.UpgradePrice(p5: number) -- Line: 37
    return (p5 * p5 - p5 * 2 + 2) * 100;
end;

u1.KEEPSAKE_BASE = 30;
u1.KEEPSAKE_STEP = 10;
u1.KEEPSAKE_MAX_UPGRADES = 17;
u1.KEEPSAKE_MAX = u1.KEEPSAKE_BASE + u1.KEEPSAKE_STEP * u1.KEEPSAKE_MAX_UPGRADES;
u1.KEEPSAKE_STACK = 9999;

function u1.KeepsakeSlots(p6: userdata) -- Line: 51
    -- upvalues: u1 (copy)
    local Attribute = p6:GetAttribute("KeepsakeSlots");

    if typeof(Attribute) ~= "number" then
        return u1.KEEPSAKE_BASE;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.clamp(math_floor_ret, u1.KEEPSAKE_BASE, u1.KEEPSAKE_MAX);
end;

function u1.KeepsakeUpgradeLevel(p7: userdata) -- Line: 57
    -- upvalues: u1 (copy)
    return (u1.KeepsakeSlots(p7) - u1.KEEPSAKE_BASE) // u1.KEEPSAKE_STEP;
end;

function u1.KeepsakePrice(p8: number) -- Line: 62
    return p8 * 250;
end;

local table_freeze_ret = table.freeze({
    [3] = true,
    [20] = true,
    [54] = true,
    [107] = true,
    [111] = true,
    [116] = true,
    [123] = true,
    [124] = true,
    [125] = true
});
local table_freeze_ret2 = table.freeze({
    [12600] = true,
    [13574] = true
});
local table_freeze_ret3 = table.freeze({
    [242] = true,
    [1796] = true,
    [7188] = true
});

function u1.NeverBind(p9: number) -- Line: 91
    -- upvalues: u2 (copy), table_freeze_ret3 (copy), Untradeable (copy), table_freeze_ret2 (copy), ItemAtlas (copy), table_freeze_ret (copy)
    if u2[p9] or table_freeze_ret3[p9] then
        return true;
    end;

    if Untradeable.Is(p9) then
        return false;
    end;

    if table_freeze_ret2[p9] then
        return false;
    end;

    local v10 = ItemAtlas[p9];

    return not v10 and true or (v10.seed ~= nil and true or table_freeze_ret[v10.kind] ~= true);
end;

local function keepsake(p11: userdata, p12: number, p13: number) -- Line: 101
    -- upvalues: u2 (copy), Untradeable (copy), u1 (copy)
    if u2[p12] or p13 <= 0 then
        return false;
    end;

    if Untradeable.Is(p12) then
        return true;
    end;

    if u1.NeverBind(p12) then
        return false;
    end;

    local Attribute = p11:GetAttribute("Bound_" .. p12);
    local v14;

    if typeof(Attribute) == "number" then
        v14 = p13 <= Attribute;
    else
        v14 = false;
    end;

    return v14;
end;

function u1.IsKeepsake(p15: userdata, p16: number) -- Line: 110
    -- upvalues: u1 (copy), u2 (copy), Untradeable (copy)
    local v17 = u1.Count(p15, p16);

    if u2[p16] or v17 <= 0 then
        return false;
    end;

    if Untradeable.Is(p16) then
        return true;
    end;

    if u1.NeverBind(p16) then
        return false;
    end;

    local Attribute = p15:GetAttribute("Bound_" .. p16);
    local v18;

    if typeof(Attribute) == "number" then
        v18 = v17 <= Attribute;
    else
        v18 = false;
    end;

    return v18;
end;

local function tally(p19: userdata) -- Line: 115
    -- upvalues: u2 (copy), Untradeable (copy), u1 (copy)
    local v20 = 0;
    local v21 = 2;

    for i, v in pairs(p19:GetAttributes()) do
        local v22 = tonumber(string.match(i, "^Inventory_(%d+)$"));

        if v22 and not (u2[v22] or (typeof(v) ~= "number" or v <= 0)) then
            local v23;

            if u2[v22] or v <= 0 then
                v23 = false;
            elseif Untradeable.Is(v22) then
                v23 = true;
            elseif u1.NeverBind(v22) then
                v23 = false;
            else
                local Attribute = p19:GetAttribute("Bound_" .. v22);

                if typeof(Attribute) == "number" then
                    v23 = v <= Attribute;
                else
                    v23 = false;
                end;
            end;

            if v23 then
                v20 = v20 + 1;
            else
                v21 = v21 + 1;
            end;
        end;
    end;

    return v21, v20;
end;

function u1.KeepsakeUsed(p24: userdata) -- Line: 127
    -- upvalues: tally (copy)
    local _, v25 = tally(p24);

    return v25;
end;

function u1.Used(p26: userdata) -- Line: 134
    -- upvalues: tally (copy), u1 (copy)
    local v27, v28 = tally(p26);
    local v29 = v28 - u1.KeepsakeSlots(p26);

    return v27 + math.max(0, v29);
end;

local function newStackFits(p30: userdata, p31: boolean) -- Line: 140
    -- upvalues: tally (copy), u1 (copy)
    local v32, v33 = tally(p30);
    local v34 = u1.KeepsakeSlots(p30);

    return p31 and v33 < v34 and true or v32 + math.max(0, v33 - v34) < u1.Slots(p30);
end;

function u1.HasRoom(p35: userdata, p36: number) -- Line: 148
    -- upvalues: u2 (copy), u1 (copy), Untradeable (copy), tally (copy)
    if u2[p36] or u1.Count(p35, p36) > 0 then
        return true;
    end;

    local v37 = Untradeable.Is(p36);
    local v38, v39 = tally(p35);
    local v40 = u1.KeepsakeSlots(p35);

    return v37 and v39 < v40 and true or v38 + math.max(0, v39 - v40) < u1.Slots(p35);
end;

u1.MAX_STACK = TradeConfig.STACK_LIMIT;
u1.MATERIAL_STACK = 99999;

function u1.StackLimit(p41: number) -- Line: 158
    -- upvalues: PetBattleConfig (copy), u1 (copy), u2 (copy), Untradeable (copy)
    if PetBattleConfig.IsPetMaterial(p41) then
        return u1.MATERIAL_STACK;
    end;

    if u2[p41] or not Untradeable.Is(p41) then
        return u1.MAX_STACK;
    end;

    return u1.KEEPSAKE_STACK;
end;

function u1.Room(p42: userdata, p43: number) -- Line: 166
    -- upvalues: u1 (copy)
    if not u1.HasRoom(p42, p43) then
        return 0;
    end;

    local v44 = u1.StackLimit(p43) - u1.Count(p42, p43);

    return math.max(0, v44);
end;

function u1.Key(p45: number) -- Line: 171
    return "Inventory_" .. p45;
end;

function u1.Count(p46: userdata, p47: number) -- Line: 175
    -- upvalues: u1 (copy)
    local Attribute = p46:GetAttribute(u1.Key(p47));

    return typeof(Attribute) ~= "number" and 0 or Attribute;
end;

function u1.FitsAfter(p48: userdata, p49: table) -- Line: 182
    -- upvalues: tally (copy), u1 (copy), ItemAtlas (copy), u2 (copy), Untradeable (copy)
    local v50, v51 = tally(p48);
    local v52 = u1.KeepsakeSlots(p48);
    local v53 = u1.Slots(p48);
    local v54 = v50 + math.max(0, v51 - v52);
    local math_max_ret = math.max(v53, v54);

    for i, v in p49 do
        local v55 = u1.Count(p48, i);

        if not ItemAtlas[i] or (u2[i] or (v < 0 or (v % 1 ~= 0 or math.max(v55, u1.StackLimit(i)) < v))) then
            return false;
        end;

        local v56;

        if u2[i] or v55 <= 0 then
            v56 = false;
        elseif Untradeable.Is(i) then
            v56 = true;
        elseif u1.NeverBind(i) then
            v56 = false;
        else
            local Attribute = p48:GetAttribute("Bound_" .. i);

            if typeof(Attribute) == "number" then
                v56 = v55 <= Attribute;
            else
                v56 = false;
            end;
        end;

        if v56 then
            v51 = v51 - 1;
        elseif v55 > 0 then
            v50 = v50 - 1;
        end;

        local v57;

        if u2[i] or v <= 0 then
            v57 = false;
        elseif Untradeable.Is(i) then
            v57 = true;
        elseif u1.NeverBind(i) then
            v57 = false;
        else
            local Attribute = p48:GetAttribute("Bound_" .. i);

            if typeof(Attribute) == "number" then
                v57 = v <= Attribute;
            else
                v57 = false;
            end;
        end;

        if v57 then
            v51 = v51 + 1;
        elseif v > 0 then
            v50 = v50 + 1;
        end;
    end;

    return v50 + math.max(0, v51 - v52) <= math_max_ret;
end;

function u1.BoundRoom(p58: userdata, p59: number) -- Line: 200
    -- upvalues: u2 (copy), u1 (copy)
    if u2[p59] then
        return 0;
    end;

    local v60 = math.max(u1.KEEPSAKE_STACK, u1.StackLimit(p59)) - u1.Count(p58, p59);

    return math.max(0, v60);
end;

function u1.BoundKey(p61: number) -- Line: 208
    return "Bound_" .. p61;
end;

function u1.Bound(p62: userdata, p63: number) -- Line: 212
    -- upvalues: u1 (copy)
    if u1.NeverBind(p63) then
        return 0;
    end;

    local Attribute = p62:GetAttribute(u1.BoundKey(p63));

    if typeof(Attribute) ~= "number" or Attribute < 1 then
        return 0;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.min(math_floor_ret, u1.Count(p62, p63));
end;

function u1.AltBoundKey(p64: number) -- Line: 222
    return "AltBound_" .. p64;
end;

function u1.AltBound(p65: userdata, p66: number) -- Line: 226
    -- upvalues: u1 (copy)
    if u1.NeverBind(p66) then
        return 0;
    end;

    local Attribute = p65:GetAttribute(u1.AltBoundKey(p66));

    if typeof(Attribute) ~= "number" or Attribute < 1 then
        return 0;
    end;

    local math_floor_ret = math.floor(Attribute);

    return math.min(math_floor_ret, u1.Bound(p65, p66));
end;

function u1.IsAllAltBound(p67: userdata, p68: number) -- Line: 233
    -- upvalues: u1 (copy)
    local v69 = u1.Count(p67, p68);
    local v70;

    if v69 > 0 then
        v70 = v69 <= u1.AltBound(p67, p68);
    else
        v70 = false;
    end;

    return v70;
end;

function u1.IsAccountLocked(p71: userdata) -- Line: 238
    local Attribute = p71:GetAttribute("AltLocked");
    local v72;

    if typeof(Attribute) == "string" then
        v72 = Attribute ~= "";
    else
        v72 = false;
    end;

    return v72;
end;

local table_freeze_ret4 = table.freeze({
    [54] = true,
    [111] = true,
    [116] = true,
    [123] = true,
    [124] = true,
    [125] = true
});

function u1.IsBoundMachine(p73: number) -- Line: 252
    -- upvalues: ItemAtlas (copy), table_freeze_ret4 (copy)
    local v74 = ItemAtlas[p73];

    if v74 then
        return table_freeze_ret4[v74.kind] == true;
    end;

    return false;
end;

function u1.IsBoundPlace(p75: userdata, p76: number) -- Line: 258
    -- upvalues: u1 (copy), Untradeable (copy)
    local v77 = u1.Count(p75, p76);

    if v77 <= 0 or u1.NeverBind(p76) then
        return false;
    end;

    return Untradeable.Is(p76) or v77 <= u1.Bound(p75, p76);
end;

function u1.CanPlaceBoundHere(p78: number, p79: number?, p80: number?, p81: number) -- Line: 264
    -- upvalues: u1 (copy)
    if p78 == u1.WOTW_TROPHY and p79 ~= p81 then
        return false, "Display your WOTW Trophy in a world you own.";
    end;

    if p80 == nil or p80 == 0 then
        if p79 == nil or p79 == 0 then
            p79 = nil;
        end;
    else
        p79 = p80;
    end;

    if u1.IsBoundMachine(p78) then
        if p79 == p81 then
            return true, nil;
        end;

        return false, "Account-bound machines can only be placed in a world or lock you own.";
    end;

    if p79 == nil or p79 == p81 then
        return true, nil;
    end;

    return false, "Account-bound items can\'t be placed in someone else\'s locked area.";
end;

function u1.IsTileBoundActive(p82: number?, p83: table?, p84: boolean?) -- Line: 286
    -- upvalues: u1 (copy)
    if typeof(p82) == "number" and (p83 ~= nil and p83.Bound == true) then
        return p84 ~= true and not u1.NeverBind(p82) and true or false;
    end;

    return false;
end;

function u1.BoundWorldTiles(p85: table?, p86: table?, p87: table?, p88: function?) -- Line: 299
    -- upvalues: u1 (copy)
    local v89 = 0;
    local v90 = {};

    if not p85 then
        return 0, {};
    end;

    for i, v in pairs(p85) do
        if typeof(v) == "table" and v.Bound == true then
            local v91 = string.sub(i, 1, 3) == "bg:";
            local v92;

            if v91 then
                v92 = string.sub(i, 4);
            else
                v92 = i;
            end;

            local v93;

            if v91 then
                v93 = p87;
            else
                v93 = p86;
            end;

            local v94;

            if v93 then
                v94 = v93[v92];
            else
                v94 = nil;
            end;

            if typeof(v94) ~= "number" then
                if typeof(v94) == "table" and typeof(v94.id) == "number" then
                    v94 = v94.id;
                else
                    v94 = nil;
                end;
            end;

            if v94 ~= nil then
                local v95;

                if p88 then
                    v95 = p88(v94);
                else
                    v95 = false;
                end;

                if u1.IsTileBoundActive(v94, v, v95) then
                    v89 = v89 + 1;
                    v90[v94] = (v90[v94] or 0) + 1;
                end;
            end;
        end;
    end;

    local v96 = {};

    for i, v in pairs(v90) do
        table.insert(v96, {
            id = i,
            count = v
        });
    end;

    table.sort(v96, function(p97, p98) -- Line: 333
        if p97.count == p98.count then
            return p97.id < p98.id;
        end;

        return p97.count > p98.count;
    end);

    return v89, v96;
end;

function u1.FormatBoundBlockList(p99: table, p100: number?) -- Line: 342
    -- upvalues: ItemAtlas (copy)
    local v101 = (typeof(p100) ~= "number" or p100 < 1) and 3 or math.floor(p100);
    local v102 = {};

    for i = 1, math.min(#p99, v101) do
        local v103 = p99[i];
        local v104 = ItemAtlas[v103.id];
        local v105;

        if v104 and v104.name then
            v105 = v104.name;
        else
            v105 = "Item #" .. tostring(v103.id);
        end;

        if v103.count > 1 then
            v105 = string.format("%dx %s", v103.count, v105);
        end;

        table.insert(v102, v105);
        local _ = i;
    end;

    if v101 < #p99 then
        table.insert(v102, string.format("+%d more", #p99 - v101));
    end;

    return table.concat(v102, ", ");
end;

function u1.SerialKey(p106: number) -- Line: 363
    return "Serial_" .. p106;
end;

function u1.Serials(p107: userdata, p108: number) -- Line: 367
    -- upvalues: u1 (copy)
    local Attribute = p107:GetAttribute(u1.SerialKey(p108));
    local v109 = {};

    if typeof(Attribute) ~= "string" then
        return v109;
    end;

    for i in string.gmatch(Attribute, "%d+") do
        local v110 = tonumber(i);
        table.insert(v109, v110);
    end;

    table.sort(v109);

    while u1.Count(p107, p108) < #v109 do
        table.remove(v109);
    end;

    return v109;
end;

function u1.Movable(p111: userdata, p112: number) -- Line: 381
    -- upvalues: u1 (copy), TradeOnly (copy)
    if u1.IsAccountLocked(p111) then
        return 0;
    end;

    if TradeOnly.Stays(p112) then
        return 0;
    end;

    local v113 = u1.Count(p111, p112) - u1.Bound(p111, p112) - #u1.Serials(p111, p112);

    return math.max(0, v113);
end;

function u1.Tradable(p114: userdata, p115: number) -- Line: 388
    -- upvalues: u1 (copy), Untradeable (copy)
    if u1.IsAccountLocked(p114) then
        return 0;
    end;

    if Untradeable.Is(p115) then
        return 0;
    end;

    local v116 = u1.Count(p114, p115) - u1.Bound(p114, p115);

    return math.max(0, v116);
end;

function u1.RewardRoom(p117: userdata, p118: number) -- Line: 396
    -- upvalues: TradeOnly (copy), u1 (copy)
    if not TradeOnly.Stays(p118) then
        return u1.Room(p117, p118);
    end;

    local v119 = u1.StackLimit(p118) - u1.Count(p117, p118);

    return math.max(0, v119);
end;

local u120 = {
    [8] = 5,
    [18] = 1,
    [22] = 1,
    [23] = 1,
    [28] = 1,
    [19] = 3,
    [20] = 8
};

function u1.Category(p121) -- Line: 411
    -- upvalues: u120 (copy)
    local kind = p121.kind;
    local v122 = u120[kind] or 0;

    if kind == 0 or kind == 1 then
        return "Tool", 0, v122;
    end;

    if kind == 3 then
        return "Lock", 1, v122;
    end;

    if kind == 19 then
        return "Seed", 5, v122;
    end;

    if kind == 20 then
        return "Clothing", 6, v122;
    end;

    if kind == 8 then
        return "Consumable", 3, v122;
    end;

    if kind == 18 then
        return "Background", 4, v122;
    end;

    return kind == 9 and "Provider" or "Block", 4, v122;
end;

function u1.Less(p123: number, p124: number) -- Line: 423
    -- upvalues: u2 (copy), ItemAtlas (copy), u1 (copy)
    local v125 = u2[p123];
    local v126 = u2[p124];

    if v125 or v126 then
        if v125 and v126 then
            return v125 < v126;
        end;

        return v125 ~= nil;
    end;

    local v127 = ItemAtlas[p123];
    local v128 = ItemAtlas[p124];
    local _, v129 = u1.Category(v127);
    local _, v130 = u1.Category(v128);

    if (v129 == 0 or (v130 == 0 or (v129 == 1 or (v130 == 1 or (v129 >= 5 or v130 >= 5))))) and v129 ~= v130 then
        return v129 < v130;
    end;

    if v127.rarity ~= v128.rarity then
        return v127.rarity > v128.rarity;
    end;

    if v129 == v130 then
        return p123 < p124;
    end;

    return v129 < v130;
end;

return u1;