-- Decompiled with Potassium's decompiler.

local u1 = {
    ITEM_ID = 112,
    BASE_MULTIPLIER = 1,
    EVENT_MULTIPLIER = 1,
    CHANCE_SCALE = 1000000,
    EditType = table.freeze({
        NONE = 0,
        MULTIFACING = 1,
        WRENCHABLE = 2,
        PERMANENT = 4,
        DROPLESS = 8,
        NO_SEED = 16,
        SELF_DESTRUCT = 32,
        NO_SELF = 32,
        NO_SHADOW = 64,
        WORLD_LOCK = 128
    }),
    EditCategory = table.freeze({
        AUTOPICKUP = 2,
        MOD = 4
    }),
    Items = table.freeze({
        DONUT = -18,
        AMETHYSTCRYSTAL = -22,
        FRENCHFRIES = -842,
        BURGER = -844,
        REALITYCRYSTAL = -852,
        HEVIUM = -854,
        ABIUM = -856,
        CRYSTALINFUSEDDIRT = -866,
        CHANDELIER = 340
    }),
    CustomGemDrop = table.freeze({
        [-18] = 60,
        [-844] = 180,
        [-842] = 250,
        [-22] = 220,
        [-852] = 450,
        [-866] = 850,
        [-854] = 100,
        [-856] = 80,
        [340] = 18
    })
};
local u2 = {
    [1] = 22,
    [5] = 23,
    [10] = 24,
    [50] = 25,
    [100] = 26
};
local u3 = { 100, 50, 10, 5, 1 };
local Random_new_ret = Random.new();

local function makeGen(u4) -- Line: 122
    -- upvalues: Random_new_ret (copy)
    return typeof(u4) ~= "function" and (u4 == nil and function(p5: number, p6: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p5, p6);
    end or function(p7: number, p8: number) -- Line: 126
        -- upvalues: u4 (copy)
        return u4:NextInteger(p7, p8);
    end) or u4;
end;

local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};

function u1.ResetConfig() -- Line: 141
    -- upvalues: u9 (copy), u10 (copy), u11 (copy), u1 (copy)
    table.clear(u9);
    table.clear(u10);
    table.clear(u11);

    for i, v in pairs(u1.CustomGemDrop) do
        u9[i] = v;
        u10[i] = true;
        u11[i] = true;
    end;
end;

u1.ResetConfig();

function u1.GetGemDrop(p13: number, p14: table?) -- Line: 153
    -- upvalues: u9 (copy)
    local v15 = u9[p13];

    if v15 == nil then
        return not (p14 and (typeof(p14.maxGems) == "number" and p14.maxGems > 0)) and 0 or math.floor(p14.maxGems);
    end;

    return v15;
end;

function u1.SetGemDrop(p16: number, p17: number?) -- Line: 164
    -- upvalues: u9 (copy)
    if p17 == nil then
        u9[p16] = nil;

        return;
    end;

    local math_floor_ret = math.floor(p17);
    u9[p16] = math.max(0, math_floor_ret);
end;

function u1.IsFarmableGems(p18: number) -- Line: 172
    -- upvalues: u10 (copy)
    return u10[p18] == true;
end;

function u1.SetFarmableGems(p19: number, p20: boolean?) -- Line: 176
    -- upvalues: u10 (copy)
    if p20 == nil then
        u10[p19] = nil;

        return;
    end;

    u10[p19] = p20;
end;

function u1.HasFarmSeedOverride(p21: number) -- Line: 184
    -- upvalues: u11 (copy)
    return u11[p21] ~= nil;
end;

function u1.IsFarmableSeed(p22: number, p23: boolean?) -- Line: 188
    -- upvalues: u11 (copy)
    local v24 = u11[p22];

    if v24 == nil then
        return p23 ~= true;
    end;

    return v24;
end;

function u1.SetFarmableSeed(p25: number, p26: boolean?) -- Line: 196
    -- upvalues: u11 (copy)
    if p26 == nil then
        u11[p25] = nil;

        return;
    end;

    u11[p25] = p26;
end;

function u1.SetDropTable(p27: number, p28: table?) -- Line: 205
    -- upvalues: u12 (copy), u1 (copy)
    if p28 == nil then
        u12[p27] = nil;

        return;
    end;

    local v29 = {};

    for i, v in ipairs(p28.Entries or {}) do
        if v.DropItem and (v.DropItem ~= 0 and (v.MinAmount >= 1 and (v.MaxAmount >= v.MinAmount and (v.Chance > 0 and v.Chance <= u1.CHANCE_SCALE)))) then
            local v30 = {};
            local v31;

            if v.EntryID and v.EntryID > 0 then
                v31 = v.EntryID;
            else
                v31 = i;
            end;

            v30.EntryID = v31;
            v30.DropItem = v.DropItem;
            v30.MinAmount = math.floor(v.MinAmount);
            v30.MaxAmount = math.floor(v.MaxAmount);
            v30.Chance = math.floor(v.Chance);
            table.insert(v29, v30);
        end;
    end;

    local v32 = p28.ReplaceVanillaDrops == true;
    local RollMode = p28.RollMode;
    u12[p27] = {
        ReplaceVanillaDrops = v32,
        RollMode = RollMode ~= "weighted" and RollMode ~= "independent" and (v32 and #v29 > 1 and "weighted" or "independent") or RollMode,
        Entries = v29
    };
end;

function u1.GetDropTable(p33: number) -- Line: 236
    -- upvalues: u12 (copy)
    return u12[p33];
end;

function u1.RollDropTable(p34: number, u35: function?, u36: any) -- Line: 240
    -- upvalues: u12 (copy), Random_new_ret (copy), u1 (copy)
    local v37 = {};
    local v38 = u12[p34];

    if not v38 or #v38.Entries == 0 then
        return v37;
    end;

    local v43 = typeof(u36) ~= "function" and (u36 == nil and function(p39: number, p40: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p39, p40);
    end or function(p41: number, p42: number) -- Line: 126
        -- upvalues: u36 (copy)
        return u36:NextInteger(p41, p42);
    end) or u36;

    local function payable(p44: table) -- Line: 251
        -- upvalues: u35 (copy)
        local v45;

        if p44.MinAmount > 0 then
            v45 = u35 == nil and true or u35(p44);
        else
            v45 = false;
        end;

        return v45;
    end;

    if v38.RollMode == "independent" then
        for _, v in ipairs(v38.Entries) do
            local v46;

            if v.MinAmount > 0 then
                v46 = u35 == nil and true or u35(v);
            else
                v46 = false;
            end;

            if v46 and v43(1, u1.CHANCE_SCALE) <= v.Chance then
                local v47;

                if v.MinAmount == v.MaxAmount then
                    v47 = v.MinAmount;
                else
                    v47 = v43(v.MinAmount, v.MaxAmount);
                end;

                table.insert(v37, {
                    itemId = v.DropItem,
                    amount = v47
                });
            end;
        end;

        return v37;
    end;

    local v48 = 0;

    for _, v in ipairs(v38.Entries) do
        local v49;

        if v.MinAmount > 0 then
            v49 = u35 == nil and true or u35(v);
        else
            v49 = false;
        end;

        if v49 then
            v48 = v48 + v.Chance;
        end;
    end;

    if v48 == 0 then
        return v37;
    end;

    local v50 = v43(1, (math.max(v48, u1.CHANCE_SCALE)));

    if v50 <= v48 then
        local v51 = 0;

        for _, v in ipairs(v38.Entries) do
            local v52;

            if v.MinAmount > 0 then
                v52 = u35 == nil and true or u35(v);
            else
                v52 = false;
            end;

            if v52 then
                v51 = v51 + v.Chance;

                if v50 <= v51 then
                    local v53;

                    if v.MinAmount == v.MaxAmount then
                        v53 = v.MinAmount;
                    else
                        v53 = v43(v.MinAmount, v.MaxAmount);
                    end;

                    table.insert(v37, {
                        itemId = v.DropItem,
                        amount = v53
                    });

                    return v37;
                end;
            end;
        end;
    end;

    return v37;
end;

function u1.RarityBonus(p54: number) -- Line: 296
    if p54 <= 7 then
        return 0;
    end;

    if p54 > 30 then
        return p54 // 4;
    end;

    return p54 // 4 * 3 // 4;
end;

local function normalizeSpec(p55: any, p56: boolean?) -- Line: 303
    if typeof(p55) ~= "table" then
        return {
            id = 0,
            rarity = typeof(p55) ~= "number" and 1 or p55,
            canSeed = p56 == nil and true or p56
        };
    end;

    local table_clone_ret = table.clone(p55);

    if p56 ~= nil and table_clone_ret.canSeed == nil then
        table_clone_ret.canSeed = p56;
    end;

    return table_clone_ret;
end;

local function resolveMaxGems(p57: number, p58: table) -- Line: 318
    -- upvalues: u1 (copy)
    local GemDrop = u1.GetGemDrop(p57, p58);

    if GemDrop == 0 and (typeof(p58.maxGems) == "number" and p58.maxGems > 0) then
        GemDrop = math.floor(p58.maxGems);
    end;

    if GemDrop == 0 and u1.CustomGemDrop[p57] ~= nil then
        GemDrop = u1.CustomGemDrop[p57];
    end;

    return GemDrop;
end;

local function canItemDropSeed(p59: number, p60: table) -- Line: 329
    -- upvalues: u1 (copy)
    if bit32.band(p60.editableType or 0, u1.EditType.PERMANENT) ~= 0 then
        return false;
    end;

    local v61 = p60.seedDisabled == true;

    if u1.HasFarmSeedOverride(p59) and not u1.IsFarmableSeed(p59, v61) then
        return false;
    end;

    if v61 then
        return false;
    end;

    if p60.canSeed == nil then
        return p60.seedId == nil and true or p60.seedId > 0;
    end;

    return p60.canSeed;
end;

u1.WIKI_GEM_SCALE = 0.55;
u1.TREE_GEM_SCALE_NATURAL = 0.9;
u1.TREE_GEM_SCALE_SPRAYED = 0.3;
u1.TREE_GEM_SCALE = u1.TREE_GEM_SCALE_NATURAL;
u1.HARVEST_SURGE_DAILY_TREES = 2500;
u1.HARVEST_SURGE_MULT = 2;
u1.GOLDEN_HARVEST_CHANCE = 0.05;
u1.GOLDEN_HARVEST_MULT = 6;

function u1.TreeHarvestScale(p62: boolean?) -- Line: 365
    -- upvalues: u1 (copy)
    if p62 == true then
        return u1.TREE_GEM_SCALE_SPRAYED;
    end;

    return u1.TREE_GEM_SCALE_NATURAL;
end;

function u1.RollWikiGems(p63: number, u64: any) -- Line: 369
    -- upvalues: Random_new_ret (copy), u1 (copy)
    if p63 <= 0 then
        return 0;
    end;

    local v69 = (typeof(u64) ~= "function" and (u64 == nil and function(p65: number, p66: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p65, p66);
    end or function(p67: number, p68: number) -- Line: 126
        -- upvalues: u64 (copy)
        return u64:NextInteger(p67, p68);
    end) or u64)(0, p63) * u1.WIKI_GEM_SCALE;

    return math.floor(v69);
end;

function u1.ScaleTreeGems(p70: number, u71: any, p72: number?) -- Line: 378
    -- upvalues: u1 (copy), Random_new_ret (copy)
    if p70 <= 0 then
        return 0;
    end;

    if typeof(p72) ~= "number" then
        p72 = u1.TREE_GEM_SCALE_NATURAL;
    end;

    if p72 <= 0 then
        return 0;
    end;

    local v73 = p70 * p72;
    local math_floor_ret = math.floor(v73);
    local v74 = v73 - math_floor_ret;

    if v74 > 0 and (typeof(u71) ~= "function" and (u71 == nil and function(p75: number, p76: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p75, p76);
    end or function(p77: number, p78: number) -- Line: 126
        -- upvalues: u71 (copy)
        return u71:NextInteger(p77, p78);
    end) or u71)(1, 1000) <= math.floor(v74 * 1000 + 0.5) then
        math_floor_ret = math_floor_ret + 1;
    end;

    return math_floor_ret;
end;

function u1.RollWikiTreeGems(p79: number, p80: any, p81: number?) -- Line: 396
    -- upvalues: u1 (copy)
    return p79 <= 0 and 0 or u1.ScaleTreeGems(u1.RollWikiGems(p79, p80), p80, p81);
end;

function u1.RollHarvestBonus(p82: number, p83: boolean?, u84: any) -- Line: 404
    -- upvalues: Random_new_ret (copy), u1 (copy)
    if p82 <= 0 then
        return 0, false;
    end;

    local v89 = typeof(u84) ~= "function" and (u84 == nil and function(p85: number, p86: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p85, p86);
    end or function(p87: number, p88: number) -- Line: 126
        -- upvalues: u84 (copy)
        return u84:NextInteger(p87, p88);
    end) or u84;
    local v90 = not p83 and 1 or u1.HARVEST_SURGE_MULT;
    local v91 = math.floor(u1.GOLDEN_HARVEST_CHANCE * 1000 + 0.5) >= v89(1, 1000);

    if v91 then
        v90 = v90 + (u1.GOLDEN_HARVEST_MULT - 1);
    end;

    return math.floor(p82 * v90 + 0.5), v91;
end;

function u1.SplitHarvestScatter(p92: number, p93: number?) -- Line: 419
    -- upvalues: u2 (copy), u3 (copy)
    local math_floor_ret = math.floor(p92);

    if math_floor_ret <= 0 then
        return {};
    end;

    local math_floor_ret2 = math.floor(p93 or 4);
    local math_clamp_ret = math.clamp(math_floor_ret2, 1, 4);

    if math_floor_ret < 4 or math_clamp_ret == 1 then
        return { math_floor_ret };
    end;

    local v94 = {};

    while #v94 < math_clamp_ret - 1 and (#v94 < 2 or u2[math_floor_ret] == nil) do
        local v95 = math_clamp_ret - #v94 - 1;
        local v96 = 0;

        for _, v in ipairs(u3) do
            if v < math_floor_ret and v95 <= math_floor_ret - v then
                v96 = v;
                break;
            end;
        end;

        if v96 <= 0 then
            break;
        end;

        table.insert(v94, v96);
        math_floor_ret = math_floor_ret - v96;
    end;

    if math_floor_ret > 0 then
        table.insert(v94, math_floor_ret);
    end;

    return v94;
end;

function u1.AverageWikiGems(p97: number) -- Line: 456
    -- upvalues: u1 (copy)
    if p97 <= 0 then
        return 0;
    end;

    local v98 = 0;

    for i = 0, p97 do
        v98 = v98 + math.floor(i * u1.WIKI_GEM_SCALE);
        local _ = i;
    end;

    return v98 / (p97 + 1);
end;

function u1.RollBlockSmashDrops(p99: any, p100: boolean?, u101: any) -- Line: 469
    -- upvalues: Random_new_ret (copy), u1 (copy), canItemDropSeed (copy)
    local v102;

    if typeof(p99) == "table" then
        v102 = table.clone(p99);
    else
        v102 = {
            id = 0,
            canSeed = true,
            rarity = typeof(p99) ~= "number" and 1 or p99
        };
    end;

    local v103 = v102.id or 0;
    local v104 = v102.rarity or 1;
    local v105 = v102.editableType or 0;
    local v106 = p100 == true;
    local v111 = typeof(u101) ~= "function" and (u101 == nil and function(p107: number, p108: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p107, p108);
    end or function(p109: number, p110: number) -- Line: 126
        -- upvalues: u101 (copy)
        return u101:NextInteger(p109, p110);
    end) or u101;
    local v112 = 0;
    local v113 = 0;
    local v114 = 0;
    local v115 = bit32.band(v105, u1.EditType.NO_SEED) ~= 0;
    local v116 = bit32.band(v105, u1.EditType.DROPLESS) ~= 0;
    local v117 = canItemDropSeed(v103, v102);
    local GemDrop = u1.GetGemDrop(v103, v102);

    if GemDrop == 0 and (typeof(v102.maxGems) == "number" and v102.maxGems > 0) then
        GemDrop = math.floor(v102.maxGems);
    end;

    if GemDrop == 0 and u1.CustomGemDrop[v103] ~= nil then
        GemDrop = u1.CustomGemDrop[v103];
    end;

    if v104 == 999 and (GemDrop == 0 and not v117) then
        return 0, 0, 0, v106;
    end;

    if v111(0, 2) == 0 or v106 then
        v113 = not v115 and 1 or v113;

        if not v106 then
            if v111(0, 7) == 0 then
                return v113, v112, v114, v106;
            end;

            return 0, v117 and 1 or v112, v114, v106;
        end;

        if v111(0, 2) == 0 then
            v112 = v117 and 1 or v112;

            if v104 == 999 and GemDrop == 0 then
                return v113, v112, v114, v106;
            end;
        end;
    end;

    if v104 ~= 999 and not (v115 or v116) then
        v114 = v111(0, 20) == 0 and 1 or v114;

        if v104 > 7 then
            local v118;

            if v104 <= 7 then
                v118 = 0;
            elseif v104 > 30 then
                v118 = v104 // 4;
            else
                v118 = v104 // 4 * 3 // 4;
            end;

            v114 = v114 + v111(0, v118);
        end;

        if v106 then
            if v111(0, 100) >= 90 then
                v114 = v114 * 5;
            end;

            v106 = false;
        end;
    end;

    if GemDrop > 0 then
        v114 = v111(math.max(1, GemDrop // 2), GemDrop);

        if v106 then
            v114 = v114 * 2;
            v106 = false;
        end;
    end;

    if v103 == u1.Items.CHANDELIER and GemDrop == 0 then
        v114 = v111(9, 18);
    end;

    return v113, v112, v114, v106;
end;

u1.FARMABLE_SEED_CHANCE = 25;

function u1.OnBlockSmashSpawnThings(p119: any, p120: boolean?, u121: any) -- Line: 572
    -- upvalues: Random_new_ret (copy), u1 (copy)
    local v122;

    if typeof(p119) == "table" then
        v122 = table.clone(p119);
    else
        v122 = {
            id = 0,
            canSeed = true,
            rarity = typeof(p119) ~= "number" and 1 or p119
        };
    end;

    local v127 = typeof(u121) ~= "function" and (u121 == nil and function(p123: number, p124: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p123, p124);
    end or function(p125: number, p126: number) -- Line: 126
        -- upvalues: u121 (copy)
        return u121:NextInteger(p125, p126);
    end) or u121;
    local v128, v129, v130, v131 = u1.RollBlockSmashDrops(v122, p120, v127);
    local _ = v122.id or 0;
    local v132 = bit32.band(v122.editableType or 0, u1.EditType.PERMANENT) ~= 0;
    local v133;

    if v122.seedId == nil then
        v133 = v122.canSeed ~= false;
    else
        v133 = v122.seedId > 0;
    end;

    if v122.farmable == true and not (v122.isSeed or (v132 or (not v133 or v122.seedDisabled == true))) then
        if v127(1, 100) <= u1.FARMABLE_SEED_CHANCE then
            return v128, 1, v130, v131;
        end;

        v129 = 0;
    end;

    return v128, v129, v130, v131;
end;

function u1.AutoPickup(p134: table) -- Line: 594
    -- upvalues: u12 (copy), u1 (copy)
    local v135 = u12[p134.id or 0];

    if p134.unobtainable == true or v135 ~= nil and v135.ReplaceVanillaDrops == true then
        return false;
    end;

    return bit32.band(p134.itemCategory or 0, u1.EditCategory.AUTOPICKUP) ~= 0 and true or bit32.band(p134.editableType or 0, u1.EditType.DROPLESS) ~= 0;
end;

function u1.RollBlockBreak(p136: any, p137: table?, u138: any) -- Line: 604
    -- upvalues: Random_new_ret (copy), u12 (copy), u1 (copy), canItemDropSeed (copy)
    local v139;

    if typeof(p136) == "table" then
        v139 = table.clone(p136);
    else
        v139 = {
            id = 0,
            canSeed = true,
            rarity = typeof(p136) ~= "number" and 1 or p136
        };
    end;

    local v140 = v139.id or 0;
    local v141 = v139.editableType or 0;
    local v142 = v139.itemCategory or 0;
    local v147 = typeof(u138) ~= "function" and (u138 == nil and function(p143: number, p144: number) -- Line: 130
        -- upvalues: Random_new_ret (ref)
        return Random_new_ret:NextInteger(p143, p144);
    end or function(p145: number, p146: number) -- Line: 126
        -- upvalues: u138 (copy)
        return u138:NextInteger(p145, p146);
    end) or u138;
    local v148 = u12[v140];
    local v149;

    if v148 == nil then
        v149 = false;
    else
        v149 = #v148.Entries > 0;
    end;

    local v150;

    if v139.unobtainable == true then
        v150 = true;
    elseif v148 == nil then
        v150 = false;
    else
        v150 = v148.ReplaceVanillaDrops == true;
    end;

    local v151 = bit32.band(v142, u1.EditCategory.AUTOPICKUP) ~= 0 and true or bit32.band(v141, u1.EditType.DROPLESS) ~= 0;
    local v152;

    if p137 and p137.isLucky ~= nil then
        v152 = p137.isLucky;
    else
        v152 = false;
    end;

    local v153, v154, v155;

    if v139.isSeed then
        v153 = 0;
        v154 = 0;
        v155 = 0;
    else
        local v156;
        v153, v154, v156, v152 = u1.OnBlockSmashSpawnThings(v139, v152, v147);

        if v139.wikiGems ~= nil then
            v156 = u1.RollWikiGems(v139.wikiGems, v147);
        end;

        local v157;

        if p137 and p137.baseMultiplier then
            v157 = p137.baseMultiplier;
        else
            v157 = u1.BASE_MULTIPLIER;
        end;

        local v158;

        if p137 and p137.eventMultiplier then
            v158 = p137.eventMultiplier;
        else
            v158 = u1.EVENT_MULTIPLIER;
        end;

        v155 = v156 * v157 * v158;

        if v140 == u1.Items.CRYSTALINFUSEDDIRT then
            v153 = 0;
            v154 = 0;
        end;

        if v140 == u1.Items.HEVIUM and (p137 and p137.backgroundId == u1.Items.ABIUM) then
            v155 = v155 + v147(0, 200);
        end;
    end;

    if v150 or (v139.unobtainable == true or v151) then
        v153 = 0;
        v154 = 0;
        v155 = 0;
    end;

    local v159 = (v139.extraGems or 0) + (not (p137 and p137.extraGems) and 0 or p137.extraGems);

    if v159 > 0 and not (v150 or (v139.unobtainable == true or v151)) then
        v155 = v155 + v159;
    end;

    local v160 = 0;
    local v161 = false;
    local v162 = false;

    if p137 and (p137.extraBlockChance or (p137.extraGemChance or (p137.cloverLevel or 0) > 0)) and not (v139.isSeed or (v150 or (v151 or v140 == u1.Items.CRYSTALINFUSEDDIRT))) then
        local v163;

        if (v139.rarity or 1) < 999 or (v139.wikiGems or 0) > 0 then
            v163 = true;
        else
            v163 = true;
            local GemDrop = u1.GetGemDrop(v140, v139);

            if GemDrop == 0 and (typeof(v139.maxGems) == "number" and v139.maxGems > 0) then
                GemDrop = math.floor(v139.maxGems);
            end;

            if GemDrop == 0 and u1.CustomGemDrop[v140] ~= nil then
                GemDrop = u1.CustomGemDrop[v140];
            end;

            if GemDrop <= 0 then
                v163 = canItemDropSeed(v140, v139);
            end;
        end;

        if v163 then
            local extraBlockChance = p137.extraBlockChance;

            if extraBlockChance and (bit32.band(v141, u1.EditType.NO_SEED) == 0 and v147(1, 100) <= extraBlockChance) then
                v153 = v153 + 1;
                v161 = true;
            end;

            local extraGemChance = p137.extraGemChance;

            if extraGemChance and (v139.wikiGems ~= 0 and v147(1, 100) <= extraGemChance) then
                local math_floor_ret = math.floor(v155);
                v160 = v147(1, (math.max(1, math_floor_ret)));
                v155 = v155 + v160;
            end;

            local math_floor_ret = math.floor(p137.cloverLevel or 0);
            local math_clamp_ret = math.clamp(math_floor_ret, 0, 3);

            if math_clamp_ret > 0 then
                local bit32_bor_ret = bit32.bor(u1.EditType.NO_SEED, u1.EditType.PERMANENT, u1.EditType.NO_SELF);

                if bit32.band(v141, bit32_bor_ret) == 0 and v147(1, 100) <= math_clamp_ret then
                    v153 = v153 + 1;
                    v162 = true;
                end;
            end;
        end;
    end;

    local v164 = v139.seedId ~= nil and v139.seedId <= 0 and 0 or ((v139.canSeed == false or v139.seedDisabled == true) and 0 or v154);
    local v165 = not v149 and {} or u1.RollDropTable(v140, nil, v147);

    return {
        block = v153 > 0,
        blocks = v153,
        seeds = v164,
        gems = v155,
        autoPickup = u1.AutoPickup(v139),
        isLucky = v152,
        lensGems = v160,
        tesseractBlock = v161,
        cloverBlock = v162,
        customDrops = v165
    };
end;

function u1.RollBlockSmash(p166: any, p167: boolean?, p168: any) -- Line: 712
    -- upvalues: normalizeSpec (copy), u1 (copy)
    local v169 = normalizeSpec(p166, p167);
    local v170 = u1.RollBlockBreak(v169, nil, p168);

    return v170.block, v170.seeds, v170.gems;
end;

function u1.MaxDrop(p171) -- Line: 723
    -- upvalues: u12 (copy), u1 (copy)
    local v172 = typeof(p171) ~= "table" and {
        id = 0,
        rarity = typeof(p171) ~= "number" and 1 or p171
    } or p171;
    local v173 = v172.id or 0;
    local v174 = v172.rarity or 1;
    local v175 = v172.editableType or 0;

    if v172.unobtainable == true then
        return 0;
    end;

    local v176 = u12[v173];

    if v176 and v176.ReplaceVanillaDrops == true then
        return 0;
    end;

    if bit32.band(v172.itemCategory or 0, u1.EditCategory.AUTOPICKUP) ~= 0 and true or bit32.band(v175, u1.EditType.DROPLESS) ~= 0 then
        return 0;
    end;

    if v172.wikiGems ~= nil then
        return math.floor(v172.wikiGems * u1.WIKI_GEM_SCALE) * u1.BASE_MULTIPLIER * u1.EVENT_MULTIPLIER + (v172.extraGems or 0);
    end;

    local GemDrop = u1.GetGemDrop(v173, v172);

    if GemDrop == 0 and (typeof(v172.maxGems) == "number" and v172.maxGems > 0) then
        GemDrop = math.floor(v172.maxGems);
    end;

    if GemDrop == 0 and u1.CustomGemDrop[v173] ~= nil then
        GemDrop = u1.CustomGemDrop[v173];
    end;

    if GemDrop <= 0 then
        if v173 == u1.Items.CHANDELIER then
            GemDrop = 18;
        else
            if v174 == 999 or (bit32.band(v175, u1.EditType.NO_SEED) ~= 0 or bit32.band(v175, u1.EditType.DROPLESS) ~= 0) then
                return 0;
            end;

            local v177;

            if v174 <= 7 then
                v177 = 0;
            elseif v174 > 30 then
                v177 = v174 // 4;
            else
                v177 = v174 // 4 * 3 // 4;
            end;

            GemDrop = v177 + 1;
        end;
    end;

    return math.max(0, GemDrop * u1.BASE_MULTIPLIER * u1.EVENT_MULTIPLIER + (v172.extraGems or 0));
end;

function u1.IsPiece(p178: number) -- Line: 772
    -- upvalues: u2 (copy)
    return u2[p178] ~= nil;
end;

function u1.Art(p179: number) -- Line: 778
    -- upvalues: u2 (copy), u3 (copy)
    local v180 = u2[p179];

    if not v180 then
        for _, v in ipairs(u3) do
            if v <= p179 then
                v180 = u2[v];
                break;
            end;
        end;
    end;

    return {
        name = "Gems",
        sheet = "tiles_page1.png",
        y = 32,
        kind = -1,
        rarity = 0,
        x = (v180 or u2[1]) * 32
    };
end;

return u1;