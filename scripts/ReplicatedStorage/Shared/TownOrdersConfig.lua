-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTR = "TownOrders",
    ATTRIBUTE = "TownOrders",
    WAITING_ATTR = "OrdersWaiting",
    WAITING_ATTRIBUTE = "OrdersWaiting",
    REMOTE_NAME = "TownOrders",
    REMOTE = "TownOrders",
    MAX_SLOTS = 4,
    DAY_SECONDS = 86400,
    WL_ITEM_ID = 242,
    LUNARIUM_ITEM_ID = 9508,
    BOARD_ICON = 658,
    WL_MIN_LEVEL = 10,
    SURGERY_MIN_LEVEL = 20,
    SURGERY_MIN_SURGEON_LEVEL = 2,
    SLOT_KEYS = table.freeze({ "kitchen", "angler", "gloom", "field" }),
    BONUS = table.freeze({
        wl = 2,
        gems = 15000,
        lunarium = 80,
        xp = 4000
    }),
    DAILY_CAP = table.freeze({
        wl = 6,
        gems = 57000,
        lunarium = 80,
        xp = 14500
    })
};
local u2 = {
    kitchen = 1,
    angler = 2,
    gloom = 3,
    field = 4
};

local function finiteFloor(p3: any, p4: number) -- Line: 94
    if typeof(p3) == "number" and (p3 == p3 and (p3 < (1 / 0) and p3 > (-1 / 0))) then
        return math.floor(p3);
    end;

    return p4;
end;

function u1.UtcDay(p5: number?) -- Line: 101
    -- upvalues: u1 (copy)
    local os_time_ret = os.time();

    if typeof(p5) == "number" and (p5 == p5 and (p5 < (1 / 0) and p5 > (-1 / 0))) then
        os_time_ret = math.floor(p5);
    end;

    return math.floor(os_time_ret / u1.DAY_SECONDS);
end;

function u1.ResetAt(p6: number?) -- Line: 107
    -- upvalues: u1 (copy)
    return (u1.UtcDay(p6) + 1) * u1.DAY_SECONDS;
end;

function u1.ResetIn(p7: number?) -- Line: 112
    -- upvalues: u1 (copy)
    local os_time_ret = os.time();

    if typeof(p7) == "number" and (p7 == p7 and (p7 < (1 / 0) and p7 > (-1 / 0))) then
        os_time_ret = math.floor(p7);
    end;

    local v8 = u1.ResetAt(os_time_ret) - os_time_ret;

    return math.max(0, v8);
end;

function u1.IsValidSlotKey(p9) -- Line: 117
    -- upvalues: u2 (copy)
    local v10;

    if typeof(p9) == "string" then
        v10 = u2[p9] ~= nil;
    else
        v10 = false;
    end;

    return v10;
end;

function u1.SlotIndex(p11) -- Line: 121
    -- upvalues: u2 (copy), u1 (copy)
    if typeof(p11) == "string" then
        return u2[p11];
    end;

    if typeof(p11) == "number" and (p11 == p11 and (p11 >= 1 and (p11 <= u1.MAX_SLOTS and p11 % 1 == 0))) then
        return p11;
    end;

    return nil;
end;

function u1.OrdersForDay(p12: number, p13: table?) -- Line: 136
    -- upvalues: u1 (copy)
    local v14 = u1.UtcDay();

    if typeof(p12) == "number" and (p12 == p12 and (p12 < (1 / 0) and p12 > (-1 / 0))) then
        v14 = math.floor(p12);
    end;

    local v15 = v14 % 2 ~= 0;
    local v16;

    if p13 == nil then
        v16 = false;
    else
        v16 = p13.dinerUnlocked == true;
    end;

    local v17;

    if p13 == nil then
        v17 = false;
    else
        v17 = p13.surgeryEligible == true;
    end;

    local v18;

    if v15 and v16 then
        v18 = table.freeze({
            slot = 1,
            key = "kitchen",
            kind = "diner_serve",
            profession = "Kitchen",
            title = "Diner Rush",
            objective = "Serve 3 Diner Customers",
            tip = "Serve 3 non-training guests at Firefly Diner for tips and Chef XP.",
            goAction = "diner",
            goLabel = "Diner",
            icon = 1474,
            goal = 3,
            gems = 10000,
            wl = 1,
            xp = 2500,
            profKind = "chef",
            profXp = 65,
            roleXp = 65,
            roleLabel = "Chef XP"
        });
    else
        v18 = table.freeze({
            slot = 1,
            key = "kitchen",
            kind = "cook_dish",
            profession = "Kitchen",
            title = "Kitchen Order",
            objective = "Cook 2 Dishes in an Oven",
            tip = "Cook 2 non-burnt dishes. Cooked food fuels Fyrefly Core and buffs farms.",
            goAction = "home",
            goLabel = "Go: Home",
            icon = 4618,
            goal = 2,
            gems = 10000,
            wl = 1,
            xp = 2500,
            profKind = "chef",
            profXp = 65,
            roleXp = 65,
            roleLabel = "Chef XP"
        });
    end;

    local table_freeze_ret = table.freeze({
        slot = 2,
        key = "angler",
        kind = "fish_catch",
        profession = "Angler",
        title = "Angler\'s Catch",
        objective = "Catch 6 Fish",
        tip = "Cast into any water pond with bait. Sell fish for gems or train perfect catches.",
        goAction = "home",
        goLabel = "Go: Home",
        icon = 2912,
        goal = 6,
        gems = 10000,
        wl = 1,
        xp = 2500,
        profKind = "fisher",
        profXp = 65,
        roleXp = 65,
        roleLabel = "Fisher XP"
    });
    local table_freeze_ret2 = table.freeze({
        slot = 3,
        key = "gloom",
        kind = "ghost_catch",
        profession = "Gloom",
        title = "Gloom Patrol",
        objective = "Catch 6 Ghosts",
        tip = "Head to GLOOMMANOR for free ghost jars and haunted spawns.",
        goAction = "gloom",
        goLabel = "Go: Manor",
        icon = 3716,
        goal = 6,
        gems = 10000,
        wl = 1,
        xp = 2500,
        profKind = "ghost",
        profXp = 65,
        roleXp = 65,
        roleLabel = "Ghost XP"
    });
    local v19;

    if v15 and v17 then
        v19 = table.freeze({
            slot = 4,
            key = "field",
            kind = "surgery_ok",
            profession = "Surgery",
            title = "Clinic Shift",
            objective = "Complete 2 Surgeries",
            tip = "Operate on 2 Surg-E or player patients (excludes Train-E).",
            goAction = "home",
            goLabel = "Go: Home",
            icon = 1260,
            goal = 2,
            gems = 12000,
            wl = 1,
            xp = 3000,
            profKind = "surgeon",
            profXp = 65,
            roleXp = 65,
            roleLabel = "Surgeon XP"
        });
    else
        v19 = table.freeze({
            slot = 4,
            key = "field",
            kind = "natural_harvest",
            profession = "Field",
            title = "Natural Harvest",
            objective = "Natural-Harvest 30 Ripe Trees",
            tip = "Harvest 30 unsprayed ripe trees to pair with your 2x Daily Fresh Harvest Surge.",
            goAction = "home",
            goLabel = "Go: Home",
            icon = 1830,
            goal = 30,
            gems = 12000,
            wl = 1,
            xp = 3000,
            profKind = nil,
            profXp = 0,
            roleXp = nil,
            roleLabel = nil
        });
    end;

    return {
        v18,
        table_freeze_ret,
        table_freeze_ret2,
        v19
    };
end;

function u1.FindOrder(p20: table, p21: any) -- Line: 278
    -- upvalues: u1 (copy)
    local v22 = u1.SlotIndex(p21);
    local v23 = v22 and p20[v22];

    if v23 then
        return v23;
    end;

    if typeof(p21) == "string" then
        for _, v in ipairs(p20) do
            if v.key == p21 then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u1.TotalRewards(p24: table) -- Line: 297
    -- upvalues: u1 (copy)
    local wl = u1.BONUS.wl;
    local gems = u1.BONUS.gems;
    local lunarium = u1.BONUS.lunarium;
    local xp = u1.BONUS.xp;

    for _, v in ipairs(p24) do
        wl = wl + v.wl;
        gems = gems + v.gems;
        xp = xp + v.xp;
    end;

    return {
        wl = wl,
        gems = gems,
        lunarium = lunarium,
        xp = xp
    };
end;

function u1.PayoutForLevel(p25: number, p26: number, p27: number) -- Line: 316
    -- upvalues: u1 (copy)
    local v28 = (typeof(p25) ~= "number" or (p25 ~= p25 or (p25 >= (1 / 0) or p25 <= (-1 / 0)))) and 0 or math.floor(p25);
    local math_max_ret = math.max(0, v28);
    local v29 = (typeof(p26) ~= "number" or (p26 ~= p26 or (p26 >= (1 / 0) or p26 <= (-1 / 0)))) and 0 or math.floor(p26);
    local math_max_ret2 = math.max(0, v29);

    if ((typeof(p27) ~= "number" or (p27 ~= p27 or (p27 >= (1 / 0) or p27 <= (-1 / 0)))) and 1 or math.floor(p27)) >= u1.WL_MIN_LEVEL then
        return math_max_ret, math_max_ret2;
    end;

    return 0, math.floor(math_max_ret2 * 0.5);
end;

return table.freeze(u1);