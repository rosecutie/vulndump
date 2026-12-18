-- Decompiled with Potassium's decompiler.

local u1 = {
    PET_ID = 17106,
    AUTO_PLACE_MIN_RESONANCE = 0,
    PERPETUAL_RESONANCE = 2,
    OVERDRIVE_RESONANCE = 6,
    MAGPLANT_REMOTE_ID = 5640,
    BATTERY_ATTR = "FyreflyBattery",
    RESONANCE_ATTR = "FyreflyResonance",
    MAX_BATTERY = 100,
    MAX_BATTERY_CAP = 250,
    MAX_MARKS = 6,
    MAX_MARKS_CAP = 14,
    MAX_PLACE_RANGE = 10,
    TICK_INTERVAL = 0.55,
    COST_PER_PLACE = 2,
    REMOTE_NAME = "FyreflyAction"
};
local table_freeze_ret = table.freeze({
    resonance = 0,
    tierName = "Combustion Core",
    maxBattery = 100,
    costPerPlace = 2,
    unlimited = false,
    maxMarks = 6,
    maxRange = 10,
    tickInterval = 0.55,
    placesPerTick = 1,
    strikeRadius = 2,
    strikeRange = 4,
    strikeCooldown = 10,
    sovereign = false
});
local table_freeze_ret2 = table.freeze({
    resonance = 1,
    tierName = "Expanded Tank",
    maxBattery = 250,
    costPerPlace = 1,
    unlimited = false,
    maxMarks = 8,
    maxRange = 10,
    tickInterval = 0.5,
    placesPerTick = 1,
    strikeRadius = 2,
    strikeRange = 4,
    strikeCooldown = 10,
    sovereign = false
});

local function makePerpetualTier(p2: number) -- Line: 85
    return table.freeze({
        tierName = "Perpetual Core",
        maxBattery = 250,
        costPerPlace = 0,
        unlimited = true,
        maxMarks = 10,
        maxRange = 12,
        tickInterval = 0.45,
        placesPerTick = 1,
        strikeRadius = 2,
        strikeRange = 4,
        strikeCooldown = 10,
        sovereign = false,
        resonance = p2
    });
end;

local table_freeze_ret3 = table.freeze({
    resonance = 6,
    tierName = "Sovereign Overdrive",
    maxBattery = 250,
    costPerPlace = 0,
    unlimited = true,
    maxMarks = 14,
    maxRange = 14,
    tickInterval = 0.35,
    placesPerTick = 3,
    strikeRadius = 3,
    strikeRange = 6,
    strikeCooldown = 6,
    sovereign = true
});
local table_freeze_ret4 = table.freeze({
    [0] = table_freeze_ret,
    [1] = table_freeze_ret2,
    [2] = makePerpetualTier(2),
    [3] = makePerpetualTier(3),
    [4] = makePerpetualTier(4),
    [5] = makePerpetualTier(5),
    [6] = table_freeze_ret3
});
u1.ROTTEN_FOODS = table.freeze({
    [8400] = true,
    [8402] = true,
    [8404] = true,
    [8406] = true
});
local u3 = {};
local u4 = {};

for _, v in ipairs({
    {
        id = 1474,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 3240,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4592,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4594,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4596,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4598,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4600,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4604,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4674,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 4768,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 5984,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 6316,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 7056,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 7464,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 7466,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 10270,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 10988,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 12154,
        charge = 15,
        tier = "Standard"
    },
    {
        id = 5452,
        charge = 25,
        tier = "Specialty"
    },
    {
        id = 6046,
        charge = 25,
        tier = "Specialty"
    },
    {
        id = 9456,
        charge = 25,
        tier = "Specialty"
    },
    {
        id = 10744,
        charge = 25,
        tier = "Specialty"
    },
    {
        id = 17256,
        charge = 25,
        tier = "Specialty"
    },
    {
        id = 6048,
        charge = 30,
        tier = "Specialty"
    },
    {
        id = 10218,
        charge = 30,
        tier = "Specialty"
    },
    {
        id = 12156,
        charge = 30,
        tier = "Specialty"
    },
    {
        id = 14246,
        charge = 30,
        tier = "Specialty"
    },
    {
        id = 6050,
        charge = 35,
        tier = "Specialty"
    },
    {
        id = 6906,
        charge = 40,
        tier = "Gourmet"
    },
    {
        id = 6908,
        charge = 40,
        tier = "Gourmet"
    },
    {
        id = 6910,
        charge = 40,
        tier = "Gourmet"
    },
    {
        id = 6912,
        charge = 45,
        tier = "Gourmet"
    },
    {
        id = 6914,
        charge = 45,
        tier = "Gourmet"
    },
    {
        id = 6916,
        charge = 50,
        tier = "Gourmet"
    }
}) do
    local v5 = {
        id = v.id,
        charge = v.charge,
        tier = v.tier
    };
    u3[v5.id] = v5;
    table.insert(u4, v5);
end;

table.sort(u4, function(p6: table, p7: table) -- Line: 194
    if p6.charge == p7.charge then
        return p6.id < p7.id;
    end;

    return p6.charge > p7.charge;
end);

for _, v in ipairs(u4) do
    table.freeze(v);
end;

table.freeze(u3);
table.freeze(u4);

function u1.ClampResonance(p8) -- Line: 207
    if typeof(p8) ~= "number" or not math.isfinite(p8) then
        return 0;
    end;

    local math_floor_ret = math.floor(p8);

    return math.clamp(math_floor_ret, 0, 6);
end;

function u1.TierFor(p9) -- Line: 214
    -- upvalues: table_freeze_ret4 (copy), u1 (copy)
    return table_freeze_ret4[u1.ClampResonance(p9)];
end;

function u1.IsUnlimited(p10) -- Line: 218
    -- upvalues: u1 (copy)
    return u1.TierFor(p10).unlimited;
end;

function u1.IsSovereign(p11) -- Line: 222
    -- upvalues: u1 (copy)
    return u1.TierFor(p11).sovereign;
end;

function u1.MaxBattery(p12) -- Line: 226
    -- upvalues: u1 (copy)
    return u1.TierFor(p12).maxBattery;
end;

function u1.CostPerPlace(p13) -- Line: 230
    -- upvalues: u1 (copy)
    return u1.TierFor(p13).costPerPlace;
end;

function u1.MaxMarks(p14) -- Line: 234
    -- upvalues: u1 (copy)
    return u1.TierFor(p14).maxMarks;
end;

function u1.MaxRange(p15) -- Line: 238
    -- upvalues: u1 (copy)
    return u1.TierFor(p15).maxRange;
end;

function u1.TickInterval(p16) -- Line: 242
    -- upvalues: u1 (copy)
    return u1.TierFor(p16).tickInterval;
end;

function u1.PlacesPerTick(p17) -- Line: 246
    -- upvalues: u1 (copy)
    return u1.TierFor(p17).placesPerTick;
end;

function u1.StrikeStats(p18) -- Line: 250
    -- upvalues: u1 (copy)
    local v19 = u1.TierFor(p18);

    return v19.strikeRadius, v19.strikeRange, v19.strikeCooldown, v19.sovereign;
end;

function u1.FuelValue(p20: number) -- Line: 255
    -- upvalues: u3 (copy)
    if typeof(p20) ~= "number" then
        return 0;
    end;

    local v21 = u3[p20];

    return not v21 and 0 or v21.charge;
end;

function u1.TierLabel(p22: number) -- Line: 263
    -- upvalues: u3 (copy)
    if typeof(p22) ~= "number" then
        return nil;
    end;

    local v23 = u3[p22];

    if v23 then
        return v23.tier;
    end;

    return nil;
end;

function u1.IsRotten(p24: number) -- Line: 271
    -- upvalues: u1 (copy)
    if typeof(p24) == "number" then
        return u1.ROTTEN_FOODS[p24] == true;
    end;

    return false;
end;

function u1.FoodList() -- Line: 278
    -- upvalues: u4 (copy)
    return u4;
end;

function u1.ClampBattery(p25: any, p26: number?) -- Line: 282
    -- upvalues: u1 (copy)
    if typeof(p25) ~= "number" or (not math.isfinite(p25) or p25 <= 0) then
        return 0;
    end;

    if typeof(p26) ~= "number" or (not math.isfinite(p26) or p26 <= 0) then
        p26 = u1.MAX_BATTERY;
    end;

    local v27 = math.min(p25, p26) * 100;

    return math.round(v27) / 100;
end;

function u1.BatteryRatio(p28, p29) -- Line: 293
    -- upvalues: u1 (copy)
    local v30 = u1.TierFor(p29);

    if v30.unlimited then
        return 1;
    end;

    local v31 = u1.ClampBattery(p28, v30.maxBattery) / math.max(1, v30.maxBattery);

    return math.clamp(v31, 0, 1);
end;

return table.freeze(u1);