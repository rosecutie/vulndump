-- Decompiled with Potassium's decompiler.

local BannerConfig = require(script.Parent.BannerConfig);
local u1 = {
    EXCHANGE_METHODS = table.freeze({ "lunarium_gt", "lunarium_gst", "aurora_gt", "aurora_gst", "credit_gt", "credit_gst" }),
    MAX_EXCHANGE_AMOUNT = 10000,

    DefaultRules = function() -- Line: 98, Name: DefaultRules
        -- upvalues: BannerConfig (copy)
        return {
            fiveStarRate = BannerConfig.FIVE_STAR_RATE,
            fourStarRate = BannerConfig.FOUR_STAR_RATE,
            softPity = BannerConfig.SOFT_PITY,
            softPityStep = BannerConfig.SOFT_PITY_STEP,
            maxPity = BannerConfig.MAX_PITY,
            maxPity4 = BannerConfig.MAX_PITY_4,
            auroraPer4 = BannerConfig.AURORA_PER_4STAR,
            creditsPer3 = BannerConfig.CREDITS_PER_3STAR,
            cost1x = BannerConfig.COST_1X,
            cost10x = BannerConfig.COST_10X,
            storeLunariumPrice = BannerConfig.STORE_LUNARIUM_PRICE,
            storeAuroraPrice = BannerConfig.STORE_AURORA_PRICE,
            storeCreditPrice = BannerConfig.STORE_CREDIT_PRICE,
            storeCreditLimit = BannerConfig.STORE_CREDIT_LIMIT,
            maxHistory = BannerConfig.MAX_HISTORY,
            standard5 = BannerConfig.STANDARD_5STAR,
            fourPool = BannerConfig.FOUR_STAR_POOL,
            threePool = BannerConfig.THREE_STAR_POOL,
            petFive = BannerConfig.PET_5STAR,
            petFour = BannerConfig.PET_4STAR_POOL,
            petThree = BannerConfig.PET_3STAR_POOL,
            stdPetFive = BannerConfig.STANDARD_PET_5STAR,
            stdPetFour = BannerConfig.STANDARD_PET_4STAR,
            stdPetThree = BannerConfig.STANDARD_PET_3STAR,
            petLoss = BannerConfig.PET_LOSS_POOL,
            charmLoss = BannerConfig.CHARM_LOSS_POOL,
            charmFour = BannerConfig.CHARM_4STAR,
            charmThree = BannerConfig.CHARM_3STAR,
            charmPity = BannerConfig.PITY.charm
        };
    end
};
u1.DEFAULT_RULES = table.freeze(u1.DefaultRules());

function u1.CloneState(p2) -- Line: 134
    local table_clone_ret = table.clone(p2);
    table_clone_ret.p5 = table.clone(p2.p5);
    table_clone_ret.p4 = table.clone(p2.p4);
    table_clone_ret.ro = table.clone(p2.ro);
    table_clone_ret.bb = table.clone(p2.bb);
    local table_create_ret = table.create(#p2.h);

    for i, v in ipairs(p2.h) do
        table_create_ret[i] = table.clone(v);
    end;

    table_clone_ret.h = table_create_ret;

    return table_clone_ret;
end;

function u1.RollCreditCycle(p3: any, p4: number) -- Line: 147
    -- upvalues: BannerConfig (copy)
    local v5 = BannerConfig.CreditCycle(p4);

    if p3.cm == v5 then
        return false;
    end;

    p3.cm = v5;
    p3.cbGt = 0;
    p3.cbGst = 0;

    return true;
end;

local function unit(p6: userdata) -- Line: 156
    return p6:NextInteger(0, 1000000) / 1000000;
end;

local function pick(p7: table, p8: userdata) -- Line: 160
    return p7[p8:NextInteger(1, #p7)];
end;

function u1.LossPool(p9: table, p10: number) -- Line: 164
    local v11 = {};

    for _, v in ipairs(p9.standard5) do
        if v.id ~= p10 then
            table.insert(v11, v);
        end;
    end;

    return v11;
end;

function u1.FiveStarChance(p12: table, p13: number) -- Line: 173
    if p12.maxPity <= p13 then
        return 1;
    end;

    local fiveStarRate = p12.fiveStarRate;

    if p12.softPity < p13 then
        fiveStarRate = fiveStarRate + p12.softPityStep * (p13 - p12.softPity);
    end;

    return math.clamp(fiveStarRate, 0, 1);
end;

function u1.RollOnce(p14: any, p15: number, p16: any, p17: table, p18: userdata) -- Line: 184
    -- upvalues: BannerConfig (copy), u1 (copy)
    local v19 = (p14.p5[p15] or 0) + 1;
    local v20 = (p14.p4[p15] or 0) + 1;
    p14.p5[p15] = v19;
    p14.p4[p15] = v20;
    local v21 = p15 == BannerConfig.INDEX_CHARM;
    local v22 = p17.charmPity or BannerConfig.PITY.charm;
    local v23;

    if v21 then
        v23 = v22;
    else
        v23 = p17;
    end;

    local RARITY_3 = BannerConfig.RARITY_3;

    if v23.maxPity <= v19 then
        RARITY_3 = BannerConfig.RARITY_5;
    elseif v23.maxPity4 <= v20 then
        RARITY_3 = BannerConfig.RARITY_4;
    else
        local v24 = u1.FiveStarChance(v23, v19);
        local math_clamp_ret = math.clamp(v23.fourStarRate, 0, 1 - v24);
        local v25 = p18:NextInteger(0, 1000000) / 1000000;

        if v25 < v24 then
            RARITY_3 = BannerConfig.RARITY_5;
        elseif v25 < v24 + math_clamp_ret then
            RARITY_3 = BannerConfig.RARITY_4;
        end;
    end;

    if v21 then
        local v26 = p16.charmId or BannerConfig.FindCharmDef(p16.petId).id;

        if RARITY_3 ~= BannerConfig.RARITY_5 then
            if RARITY_3 ~= BannerConfig.RARITY_4 then
                local v27 = p17.charmThree or BannerConfig.CHARM_3STAR;

                return v27[p18:NextInteger(1, #v27)], v19, v20, BannerConfig.HIST_NORMAL;
            end;

            p14.p4[p15] = 0;
            local v28 = p17.charmFour or BannerConfig.CHARM_4STAR;
            local v29 = BannerConfig.CharmFeatured4(v26);

            if #v29 > 0 then
                v28 = BannerConfig.WithoutRewards(v28, v29);

                if #v28 == 0 or p18:NextInteger(0, 1000000) / 1000000 < BannerConfig.CHARM_FEATURED4_WIN then
                    return v29[p18:NextInteger(1, #v29)], v19, v20, BannerConfig.HIST_NORMAL;
                end;
            end;

            return v28[p18:NextInteger(1, #v28)], v19, v20, BannerConfig.HIST_NORMAL;
        end;

        p14.p5[p15] = 0;
        local v30 = p17.charmLoss or BannerConfig.CHARM_LOSS_POOL;
        local v31 = p14.ro[4] == false;
        local v32 = v31 or (#v30 == 0 and true or p18:NextInteger(0, 1000000) / 1000000 < v22.featuredWin);
        p14.ro[4] = v32;
        local v33;

        if v31 then
            v33 = BannerConfig.HIST_GUARANTEED;
        elseif v32 then
            v33 = BannerConfig.HIST_WON;
        else
            v33 = BannerConfig.HIST_LOST;
        end;

        if v32 then
            return {
                count = 1,
                id = v26,
                rarity = BannerConfig.RARITY_5
            }, v19, v20, v33;
        end;

        return v30[p18:NextInteger(1, #v30)], v19, v20, v33;
    end;

    if p15 == BannerConfig.INDEX_STANDARD_PET then
        local v34;

        if RARITY_3 == BannerConfig.RARITY_5 then
            v34 = p17.stdPetFive or BannerConfig.STANDARD_PET_5STAR;
        elseif RARITY_3 == BannerConfig.RARITY_4 then
            v34 = p17.stdPetFour or BannerConfig.STANDARD_PET_4STAR;
        else
            v34 = p17.stdPetThree or BannerConfig.STANDARD_PET_3STAR;
        end;

        if RARITY_3 == BannerConfig.RARITY_5 then
            p14.p5[p15] = 0;
        elseif RARITY_3 == BannerConfig.RARITY_4 then
            p14.p4[p15] = 0;
        end;

        return v34[p18:NextInteger(1, #v34)], v19, v20, BannerConfig.HIST_NORMAL;
    end;

    if p15 ~= BannerConfig.INDEX_PET then
        if RARITY_3 ~= BannerConfig.RARITY_5 then
            if RARITY_3 ~= BannerConfig.RARITY_4 then
                local threePool = p17.threePool;

                return threePool[p18:NextInteger(1, #threePool)], v19, v20, BannerConfig.HIST_NORMAL;
            end;

            p14.p4[p15] = 0;
            local fourPool = p17.fourPool;

            return fourPool[p18:NextInteger(1, #fourPool)], v19, v20, BannerConfig.HIST_NORMAL;
        end;

        p14.p5[p15] = 0;

        if p15 ~= BannerConfig.INDEX_LIMITED and p15 ~= BannerConfig.INDEX_CHARACTER then
            if p14.slId > 0 and not u1.IsStandard5Star(p14.slId, p17) then
                p14.slId = 0;
                p14.slPt = 0;
            end;

            if p14.slPt >= 1 and p14.slId > 0 then
                for _, v in ipairs(p17.standard5) do
                    if v.id == p14.slId then
                        p14.slPt = 0;
                        p14.slId = 0;

                        return v, v19, v20, BannerConfig.HIST_GUARANTEED;
                    end;
                end;
            end;

            local standard5 = p17.standard5;
            local v35 = standard5[p18:NextInteger(1, #standard5)];

            if p14.slId > 0 and v35.id ~= p14.slId then
                p14.slPt = math.min(1, p14.slPt + 1);
            end;

            return v35, v19, v20, BannerConfig.HIST_NORMAL;
        end;

        local v36 = p15 == BannerConfig.INDEX_CHARACTER and 2 or 1;
        local v37;

        if p15 == BannerConfig.INDEX_CHARACTER then
            v37 = p16.characterId;
        else
            v37 = p16.limitedId;
        end;

        local v38 = u1.LossPool(p17, v37);
        local v39 = not p14.ro[v36];
        local v40 = v39 or (#v38 == 0 and true or p18:NextInteger(0, 1000000) / 1000000 < 0.5);
        p14.ro[v36] = v40;
        local v41;

        if v39 then
            v41 = BannerConfig.HIST_GUARANTEED;
        elseif v40 then
            v41 = BannerConfig.HIST_WON;
        else
            v41 = BannerConfig.HIST_LOST;
        end;

        local v42;

        if v40 then
            v42 = {
                count = 1,
                id = v37,
                rarity = BannerConfig.RARITY_5
            };
        else
            v42 = v38[p18:NextInteger(1, #v38)];
        end;

        return v42, v19, v20, v41;
    end;

    local v43 = p17.petFive or BannerConfig.PET_5STAR;
    local v44 = p17.petFour or BannerConfig.PET_4STAR_POOL;
    local v45 = p17.petThree or BannerConfig.PET_3STAR_POOL;

    if RARITY_3 ~= BannerConfig.RARITY_5 then
        if RARITY_3 ~= BannerConfig.RARITY_4 then
            return v45[p18:NextInteger(1, #v45)], v19, v20, BannerConfig.HIST_NORMAL;
        end;

        p14.p4[p15] = 0;

        return v44[p18:NextInteger(1, #v44)], v19, v20, BannerConfig.HIST_NORMAL;
    end;

    p14.p5[p15] = 0;
    local petId = p16.petId;
    local v46 = p17.petLoss or BannerConfig.PET_LOSS_POOL;

    if p16.standardPetEnabled ~= true or (#v46 <= 0 or not petId) then
        for _, v in ipairs(v43) do
            if v.id == petId then
                return v, v19, v20, BannerConfig.HIST_GUARANTEED;
            end;
        end;

        if petId and BannerConfig.FindPetDef(petId) then
            return {
                count = 1,
                id = petId,
                rarity = BannerConfig.RARITY_5
            }, v19, v20, BannerConfig.HIST_GUARANTEED;
        end;

        return v43[p18:NextInteger(1, #v43)], v19, v20, BannerConfig.HIST_GUARANTEED;
    end;

    local v47 = p14.ro[3] == false;
    local v48 = v47 or p18:NextInteger(0, 1000000) / 1000000 < 0.5;
    p14.ro[3] = v48;
    local v49;

    if v47 then
        v49 = BannerConfig.HIST_GUARANTEED;
    elseif v48 then
        v49 = BannerConfig.HIST_WON;
    else
        v49 = BannerConfig.HIST_LOST;
    end;

    if v48 then
        return {
            count = 1,
            id = petId,
            rarity = BannerConfig.RARITY_5
        }, v19, v20, v49;
    end;

    return v46[p18:NextInteger(1, #v46)], v19, v20, v49;
end;

function u1.Pull(p50: any, p51: any, p52: number, p53: boolean, p54: any, p55: table, p56: userdata, p57: number, p58: function?) -- Line: 338
    -- upvalues: BannerConfig (copy), u1 (copy)
    if p52 ~= 1 and p52 ~= 10 then
        return nil, "Invalid pull count.";
    end;

    local v59 = BannerConfig.INDEX_BY_KEY[p51];

    if not v59 then
        return nil, "Unknown banner.";
    end;

    local v60;

    if p52 == 1 then
        v60 = p55.cost1x;
    else
        v60 = p55.cost10x;
    end;

    local v61 = BannerConfig.UsesGalacticToken(p51);
    local v62;

    if v61 then
        v62 = p50.gt;
    else
        v62 = p50.gst;
    end;

    if p53 then
        if p50.lu < v60 then
            return nil, string.format("Insufficient Lunarium. Need %d.", v60);
        end;
    elseif v62 < p52 then
        return nil, "Not enough tokens for this exploration.";
    end;

    local v63 = u1.CloneState(p50);
    local v64 = v60 // p52;
    local v65;

    if p53 then
        v65 = math.min(p52, v64 <= 0 and 0 or v63.lb // v64);
    elseif v61 then
        v65 = math.min(p52, v63.tb);
    else
        v65 = math.min(p52, v63.sb);
    end;

    local v66 = {};
    local v67 = {};
    local v68 = {};
    local v69 = 0;
    local v70 = 0;
    local v71 = {};
    local v72 = {};
    local v73 = 0;

    for i = 1, p52 do
        local v74, v75, v76, v77 = u1.RollOnce(v63, v59, p54, p55, p56);
        local v78 = v74.id == BannerConfig.ITEM_GEMS;
        local v79 = BannerConfig.PetMaterial(v74.id) ~= nil;
        local v80 = BannerConfig.CharmOf(v74.id);
        local v81 = not (v78 or (v79 or v66[v74.id]));

        if v81 then
            local v82;

            if p58 == nil then
                v82 = false;
            else
                v82 = p58(v74.id);
            end;

            v81 = not v82;
        end;

        if not v78 then
            v66[v74.id] = true;
        end;

        table.insert(v68, {
            id = v74.id,
            count = v74.count,
            rarity = v74.rarity,
            p5 = v75,
            p4 = v76,
            status = v77,
            isNew = v81,
            paid = i <= v65
        });

        if v78 then
            v73 = v73 + v74.count;
        elseif v79 then
            v67[v74.id] = (v67[v74.id] or 0) + v74.count;
        elseif v80 then
            v72[v80] = (v72[v80] or 0) + v74.count;
        else
            v71[v74.id] = (v71[v74.id] or 0) + v74.count;
        end;

        if v74.rarity == BannerConfig.RARITY_4 then
            v69 = v69 + p55.auroraPer4;
        elseif v74.rarity == BannerConfig.RARITY_3 then
            v70 = v70 + p55.creditsPer3;
        end;

        table.insert(v63.h, 1, {
            v74.id,
            p57,
            v74.rarity,
            v59,
            v75,
            v76,
            v77,
            v74.count
        });
        local _ = i;
    end;

    while #v63.h > p55.maxHistory do
        table.remove(v63.h);
    end;

    if p53 then
        v63.lu = v63.lu - v60;
        local lu = v63.lu;
        local math_max_ret = math.max(0, v63.lb - v65 * v64);
        v63.lb = math.min(lu, math_max_ret);
        v63.spent = v63.spent + v60;
    elseif v61 then
        v63.tb = math.max(0, v63.tb - v65);
        v63.gt = v63.gt - p52;
    else
        v63.sb = math.max(0, v63.sb - v65);
        v63.gst = v63.gst - p52;
    end;

    v63.pulls = v63.pulls + p52;
    v63.au = v63.au + v69;
    v63.cr = v63.cr + v70;

    return {
        state = v63,
        pulled = v68,
        totals = v71,
        materials = v67,
        charms = v72,
        gems = v73,
        bonusAurora = v69,
        bonusCredits = v70,
        cost = not p53 and 0 or v60,
        paid = p52 <= v65,
        paidCount = v65
    }, nil;
end;

local function tokenLabel(p83: string) -- Line: 444
    return string.sub(p83, -3) == "gst" and "Galactic Special Token(s)" or "Galactic Token(s)";
end;

local function withCommas(p84: number) -- Line: 448
    local string_format = string.format;
    local math_floor_ret = math.floor(p84);

    return string_format("%.0f", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

function u1.Exchange(p85: any, p86: string, p87: number, p88: number, p89: table) -- Line: 456
    -- upvalues: u1 (copy), withCommas (copy)
    if p87 ~= p87 then
        return nil, "Invalid amount specified.";
    end;

    local math_floor_ret = math.floor(p87);

    if math_floor_ret < 1 or u1.MAX_EXCHANGE_AMOUNT < math_floor_ret then
        return nil, "Invalid amount specified.";
    end;

    local v90 = u1.CloneState(p85);

    if p86 ~= "lunarium_gt" and p86 ~= "lunarium_gst" then
        if p86 == "aurora_gt" or p86 == "aurora_gst" then
            local v91 = math_floor_ret * p89.storeAuroraPrice;

            if v90.au < v91 then
                return nil, "Not enough Aurora Shards.";
            end;

            v90.au = v90.au - v91;

            if p86 == "aurora_gt" then
                v90.gt = v90.gt + math_floor_ret;
            else
                v90.gst = v90.gst + math_floor_ret;
            end;

            return {
                gemDelta = 0,
                state = v90,
                message = string.format("Exchanged %s Aurora Shards for %s %s!", withCommas(v91), withCommas(math_floor_ret), string.sub(p86, -3) == "gst" and "Galactic Special Token(s)" or "Galactic Token(s)")
            }, nil;
        end;

        if p86 ~= "credit_gt" and p86 ~= "credit_gst" then
            return nil, "Unknown Galactic Store exchange.";
        end;

        local v92;

        if p86 == "credit_gt" then
            v92 = v90.cbGt;
        else
            v92 = v90.cbGst;
        end;

        if math.max(0, p89.storeCreditLimit - v92) < math_floor_ret then
            return nil, "Monthly Credit Exchange limit reached for this token!";
        end;

        local v93 = math_floor_ret * p89.storeCreditPrice;

        if v90.cr < v93 then
            return nil, "Not enough Explore Credits.";
        end;

        v90.cr = v90.cr - v93;

        if p86 == "credit_gt" then
            v90.cbGt = v90.cbGt + math_floor_ret;
            v90.gt = v90.gt + math_floor_ret;
        else
            v90.cbGst = v90.cbGst + math_floor_ret;
            v90.gst = v90.gst + math_floor_ret;
        end;

        return {
            gemDelta = 0,
            state = v90,
            message = string.format("Exchanged %s Explore Credits for %s %s!", withCommas(v93), withCommas(math_floor_ret), string.sub(p86, -3) == "gst" and "Galactic Special Token(s)" or "Galactic Token(s)")
        }, nil;
    end;

    local v94 = math_floor_ret * p89.storeLunariumPrice;

    if v90.lu < v94 then
        return nil, "Not enough Lunarium.";
    end;

    local v95 = math.max(0, v90.lu - v90.lb) // p89.storeLunariumPrice;
    local v96 = math_floor_ret - math.min(math_floor_ret, v95);
    local math_min_ret = math.min(v96, v90.lb // p89.storeLunariumPrice);
    v90.lu = v90.lu - v94;
    local lu = v90.lu;
    local math_max_ret = math.max(0, v90.lb - math_min_ret * p89.storeLunariumPrice);
    v90.lb = math.min(lu, math_max_ret);
    v90.spent = v90.spent + v94;

    if p86 == "lunarium_gt" then
        v90.gt = v90.gt + math_floor_ret;
        v90.tb = v90.tb + math_min_ret;
    else
        v90.gst = v90.gst + math_floor_ret;
        v90.sb = v90.sb + math_min_ret;
    end;

    return {
        gemDelta = 0,
        state = v90,
        message = string.format("Exchanged %s Lunarium for %s %s!", withCommas(v94), withCommas(math_floor_ret), string.sub(p86, -3) == "gst" and "Galactic Special Token(s)" or "Galactic Token(s)")
    }, nil;
end;

function u1.IsStandard5Star(p97: number, p98: table) -- Line: 509
    for _, v in ipairs(p98.standard5) do
        if v.id == p97 then
            return true;
        end;
    end;

    return false;
end;

function u1.SetStarlight(p99: any, p100: number, p101: table) -- Line: 518
    -- upvalues: u1 (copy)
    if p100 == 0 then
        local v102 = u1.CloneState(p99);
        v102.slId = 0;
        v102.slPt = 0;

        return v102, "Starlight Trails path cancelled.", true;
    end;

    if not u1.IsStandard5Star(p100, p101) then
        return nil, "Invalid Starlight Trails target.", false;
    end;

    if p99.slId == p100 then
        return nil, nil, true;
    end;

    local v103 = u1.CloneState(p99);
    v103.slId = p100;
    v103.slPt = 0;

    return v103, nil, true;
end;

return table.freeze(u1);