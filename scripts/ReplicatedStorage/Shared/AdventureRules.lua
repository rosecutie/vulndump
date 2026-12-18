-- Decompiled with Potassium's decompiler.

local TileConfig = require(script.Parent.TileConfig);
local ItemAtlas = require(script.Parent.ItemAtlas);
local u1 = {
    SLOTS = 5,
    ROPE = 1694,
    KEY = 1696,
    IDOL = 1698,
    BANANA = 1700,
    TORCH = 1702,
    PINEAPPLE = 4716,
    GOBLET = 4738,
    GATEWAY = 1682,
    LOCKED_DOOR = 4698,
    PITON = 4700,
    BRAZIER = 4704,
    BARRIER = 4706,
    PEDESTAL = 4708,
    IDOL_GATE = 4710,
    GORILLA = 4712,
    BEGINS = 4722,
    ENDS = 4740,
    TOMB_GATE = 4744
};
local u2 = {
    [1694] = true,
    [1696] = true,
    [1698] = true,
    [1700] = true,
    [1702] = true,
    [4716] = true,
    [4738] = true
};
u1.SYMBOLS = {
    I = 1698,
    R = 1694,
    T = 1702,
    B = 1700,
    K = 1696,
    G = 4738,
    P = 4716
};

function u1.IsItem(p3: number?) -- Line: 32
    -- upvalues: u2 (copy)
    local v4;

    if p3 == nil then
        v4 = false;
    else
        v4 = u2[p3] == true;
    end;

    return v4;
end;

local function list(p5: any, p6: string) -- Line: 36
    return (typeof(p5) ~= "string" or p5 == "") and {} or string.split(p5, p6);
end;

function u1.Held(p7: userdata) -- Line: 41
    -- upvalues: u1 (copy)
    local Attribute = p7:GetAttribute("AdventureItems");
    local v8 = (typeof(Attribute) ~= "string" or Attribute == "") and {} or string.split(Attribute, ",");
    local table_create_ret = table.create(u1.SLOTS, 0);

    for i = 1, u1.SLOTS do
        table_create_ret[i] = tonumber(v8[i]) or 0;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.Has(p9: userdata, p10: number) -- Line: 48
    -- upvalues: u1 (copy)
    return table.find(u1.Held(p9), p10) ~= nil;
end;

function u1.HeldTiles(p11: userdata) -- Line: 53
    local l_ipairs = ipairs;
    local Attribute = p11:GetAttribute("AdventureTiles");
    local v12 = {};

    for _, v in l_ipairs((typeof(Attribute) ~= "string" or Attribute == "") and {} or string.split(Attribute, ";")) do
        if v ~= "" then
            v12[v] = true;
        end;
    end;

    return v12;
end;

function u1.GorillaEating(p13: userdata, p14: string) -- Line: 61
    local table_find = table.find;
    local Attribute = p13:GetAttribute("AdventureGorillas");

    return table_find((typeof(Attribute) ~= "string" or Attribute == "") and {} or string.split(Attribute, ";"), p14) ~= nil;
end;

local function open(p15: number?) -- Line: 65
    -- upvalues: TileConfig (copy)
    return bit32.band(p15 or 0, TileConfig.TileFlag.OPEN) ~= 0;
end;

function u1.Passable(p16: number?, p17: number?, p18: userdata, p19: string?) -- Line: 70
    -- upvalues: u1 (copy), TileConfig (copy)
    if p16 == u1.LOCKED_DOOR then
        return u1.Has(p18, u1.KEY);
    end;

    if p16 == u1.BARRIER then
        return bit32.band(p17 or 0, TileConfig.TileFlag.OPEN) ~= 0 ~= (p18:GetAttribute("AdventureBrazier") == true);
    end;

    if p16 == u1.IDOL_GATE then
        return bit32.band(p17 or 0, TileConfig.TileFlag.OPEN) ~= 0 ~= (p18:GetAttribute("AdventureIdol") == true);
    end;

    if p16 == u1.TOMB_GATE then
        return bit32.band(p17 or 0, TileConfig.TileFlag.OPEN) ~= 0;
    end;

    if p16 ~= u1.GORILLA then
        return nil;
    end;

    local v20;

    if p19 == nil then
        v20 = false;
    else
        v20 = u1.GorillaEating(p18, p19);
    end;

    return v20;
end;

function u1.Frame(p21: number?, p22: number?, p23: userdata, p24: string, p25: number) -- Line: 88
    -- upvalues: u1 (copy)
    if u1.IsItem(p21) then
        return u1.HeldTiles(p23)[p24] and 1 or 0;
    end;

    if p21 == u1.BRAZIER then
        return p23:GetAttribute("AdventureBrazier") == true and 1 or 0;
    end;

    if p21 == u1.PEDESTAL then
        return p23:GetAttribute("AdventureIdol") == true and 1 or 0;
    end;

    if p21 == u1.BARRIER or (p21 == u1.IDOL_GATE or p21 == u1.TOMB_GATE) then
        return u1.Passable(p21, p22, p23, p24) and 1 or 0;
    end;

    if p21 ~= u1.GORILLA then
        return nil;
    end;

    local v26 = math.floor(p25 / 0.25) % 2;

    return (u1.GorillaEating(p23, p24) and 2 or 0) + v26;
end;

local u27 = {};

function u1.Animation(p28: number) -- Line: 107
    -- upvalues: u1 (copy), u27 (copy), ItemAtlas (copy)
    if p28 ~= u1.BRAZIER and p28 ~= u1.PEDESTAL then
        return nil;
    end;

    local v29 = u27[p28];

    if v29 then
        return v29;
    end;

    local v30 = ItemAtlas[p28];

    if not v30 then
        return nil;
    end;

    local v31 = {
        mode = "Adventure",
        frames = 2,
        cycle_start = 1,
        interval_ms = 0,
        sheet = v30.sheet,
        x = v30.x,
        y = v30.y
    };
    u27[p28] = v31;

    return v31;
end;

return u1;