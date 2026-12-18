-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local InventoryConfig = require(script.Parent.InventoryConfig);
local u1 = {
    DATASTORE_LIVE = "FireflyMail_v1",
    DATASTORE_STUDIO = "FireflyMail_Studio_v1",
    TOPIC_LIVE = "FireflyMail_v1",
    TOPIC_STUDIO = "FireflyMail_Studio_v1",
    CAMPAIGNS_KEY = "campaigns",
    DIRECT_PREFIX = "u:",
    MAX_CAMPAIGNS = 50,
    MAX_DIRECT_PER_PLAYER = 30,
    MAX_INBOX_DISPLAY = 100,
    MAX_KEEPSAKES = 25,
    MAIL_STATE_MAX_BYTES = 16000,
    STATE_PRUNE_GRACE = 604800,
    STATE_READ = 1,
    STATE_CLAIMED = 2,
    STATE_DELETED = 4,
    STATE_STARRED = 8,
    GEMS_ID = 112,
    LUNARIUM_ID = 9508,
    GT_ID = 9510,
    GST_ID = 9512,
    GROWTOKEN_ID = 1486,
    LUNARIUM_PER_TOKEN = 160,
    POLICY_GEMS_PER_LU = 12.5,
    POLICY_GROWTOKEN_CAP = 10,
    SAFE_LIMITS = table.freeze({
        maxLunarium = 3200,
        maxTokens = 20,
        maxGems = 250000,
        maxGlobalGems = 50000,
        maxXp = 100000,
        maxSubject = 80,
        maxSender = 40,
        maxBody = 1800,
        maxItems = 8
    }),
    ICON_SHEET = "mail_icons.png",
    ICON_CELL = table.freeze({
        UNREAD = 0,
        GIFT = 1,
        OPENED = 2,
        KEEPSAKE = 3,
        LOCKED = 4,
        EMPTY = 5
    })
};
local table_freeze_ret = table.freeze({
    [242] = true,
    [1796] = true,
    [7188] = true
});
local table_freeze_ret2 = table.freeze({
    [u1.LUNARIUM_ID] = true,
    [u1.GT_ID] = true,
    [u1.GST_ID] = true
});
local table_freeze_ret3 = table.freeze({ "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" });
local u2 = u1.MAIL_STATE_MAX_BYTES - 1000;

local function isFiniteNumber(p3) -- Line: 226
    local v4;

    if typeof(p3) == "number" and (p3 == p3 and p3 ~= (1 / 0)) then
        v4 = p3 ~= (-1 / 0);
    else
        v4 = false;
    end;

    return v4;
end;

local function numOrZero(p5) -- Line: 230
    return (typeof(p5) ~= "number" or (p5 ~= p5 or (p5 == (1 / 0) or p5 == (-1 / 0)))) and 0 or p5;
end;

local function posInt(p6) -- Line: 237
    return (typeof(p6) ~= "number" or (p6 ~= p6 or (p6 == (1 / 0) or (p6 == (-1 / 0) or p6 <= 0)))) and 0 or math.floor(p6);
end;

local function validateNonNegInt(p7: any, p8: string) -- Line: 244
    if p7 == nil then
        return true, 0, nil;
    end;

    local v9;

    if typeof(p7) == "number" and (p7 == p7 and p7 ~= (1 / 0)) then
        v9 = p7 ~= (-1 / 0);
    else
        v9 = false;
    end;

    if not v9 then
        return false, 0, string.format("%s must be a finite number.", p8);
    end;

    if p7 < 0 or p7 ~= math.floor(p7) then
        return false, 0, string.format("%s must be a non-negative integer.", p8);
    end;

    return true, p7, nil;
end;

local function stripColorCodes(p10: string) -- Line: 258
    return string.gsub(p10, "`.", "");
end;

local function formatShortDuration(p11: number) -- Line: 263
    local math_ceil_ret = math.ceil(p11);
    local math_max_ret = math.max(1, math_ceil_ret);

    if math_max_ret < 3600 then
        local math_ceil_ret2 = math.ceil(math_max_ret / 60);
        local math_max_ret2 = math.max(1, math_ceil_ret2);

        return string.format("%dm", math_max_ret2);
    end;

    local math_floor_ret = math.floor(math_max_ret / 3600);
    local math_ceil_ret2 = math.ceil(math_max_ret % 3600 / 60);

    if math_ceil_ret2 >= 60 then
        math_floor_ret = math_floor_ret + 1;
        math_ceil_ret2 = 0;
    end;

    if math_ceil_ret2 > 0 then
        return string.format("%dh %dm", math_floor_ret, math_ceil_ret2);
    end;

    return string.format("%dh", math_floor_ret);
end;

local function capitalizeFirst(p12: string) -- Line: 281
    if #p12 == 0 then
        return p12;
    end;

    return string.upper((string.sub(p12, 1, 1))) .. string.sub(p12, 2);
end;

local function joinRequirements(p13: table) -- Line: 288
    if #p13 == 0 then
        return "Meet requirements to claim";
    end;

    local table_concat_ret = table.concat(p13, ", ");

    if #table_concat_ret ~= 0 then
        table_concat_ret = string.upper((string.sub(table_concat_ret, 1, 1))) .. string.sub(table_concat_ret, 2);
    end;

    return table_concat_ret .. " to claim";
end;

local function estimateJsonStringBytes(p14: string) -- Line: 296
    local v15 = 0;

    for i = 1, #p14 do
        local string_byte_ret = string.byte(p14, i);
        local v16;

        if string_byte_ret == 34 or (string_byte_ret == 92 or string_byte_ret < 32) then
            v15 = v15 + (string_byte_ret < 32 and 5 or 1);
            v16 = i;
        else
            v16 = i;
        end;
    end;

    return #p14 + 2 + v15;
end;

local function estimateJsonBytesInternal(p17: any, p18: number) -- Line: 307
    -- upvalues: estimateJsonStringBytes (copy), estimateJsonBytesInternal (copy)
    if p18 > 12 then
        return 4;
    end;

    local v19 = typeof(p17);

    if v19 == "nil" then
        return 4;
    end;

    if v19 == "boolean" then
        return p17 and 4 or 5;
    end;

    if v19 == "number" then
        local v20;

        if typeof(p17) == "number" and (p17 == p17 and p17 ~= (1 / 0)) then
            v20 = p17 ~= (-1 / 0);
        else
            v20 = false;
        end;

        return v20 and #tostring(p17) or 4;
    end;

    if v19 == "string" then
        return estimateJsonStringBytes(p17);
    end;

    if v19 ~= "table" then
        return 4;
    end;

    local v21 = 0;
    local v22 = true;

    for i in pairs(p17) do
        v21 = v21 + 1;

        if typeof(i) ~= "number" or (i ~= math.floor(i) or (i < 1 or v21 < i)) then
            v22 = false;
        end;
    end;

    if v21 == 0 then
        return 2;
    end;

    local v23 = math.max(0, v21 - 1) + 2;

    if v22 then
        for i = 1, v21 do
            v23 = v23 + estimateJsonBytesInternal(p17[i], p18 + 1);
            local _ = i;
        end;

        return v23;
    end;

    for i, v in pairs(p17) do
        v23 = v23 + (estimateJsonStringBytes((tostring(i))) + 1 + estimateJsonBytesInternal(v, p18 + 1));
    end;

    return v23;
end;

local function cloneRewardPayload(p24: table?) -- Line: 350
    if typeof(p24) ~= "table" then
        return nil;
    end;

    local v25 = {};
    local gems = p24.gems;
    local v26 = (typeof(gems) ~= "number" or (gems ~= gems or (gems == (1 / 0) or (gems == (-1 / 0) or gems <= 0)))) and 0 or math.floor(gems);
    local lunarium = p24.lunarium;
    local v27 = (typeof(lunarium) ~= "number" or (lunarium ~= lunarium or (lunarium == (1 / 0) or (lunarium == (-1 / 0) or lunarium <= 0)))) and 0 or math.floor(lunarium);
    local gt = p24.gt;
    local v28 = (typeof(gt) ~= "number" or (gt ~= gt or (gt == (1 / 0) or (gt == (-1 / 0) or gt <= 0)))) and 0 or math.floor(gt);
    local gst = p24.gst;
    local v29 = (typeof(gst) ~= "number" or (gst ~= gst or (gst == (1 / 0) or (gst == (-1 / 0) or gst <= 0)))) and 0 or math.floor(gst);
    local xp = p24.xp;
    local v30 = (typeof(xp) ~= "number" or (xp ~= xp or (xp == (1 / 0) or (xp == (-1 / 0) or xp <= 0)))) and 0 or math.floor(xp);

    if v26 > 0 then
        v25.gems = v26;
    end;

    if v27 > 0 then
        v25.lunarium = v27;
    end;

    if v28 > 0 then
        v25.gt = v28;
    end;

    if v29 > 0 then
        v25.gst = v29;
    end;

    if v30 > 0 then
        v25.xp = v30;
    end;

    if typeof(p24.items) == "table" and #p24.items > 0 then
        local v31 = {};

        for _, v in ipairs(p24.items) do
            if typeof(v) == "table" then
                local id = v.id;
                local v32 = (typeof(id) ~= "number" or (id ~= id or (id == (1 / 0) or (id == (-1 / 0) or id <= 0)))) and 0 or math.floor(id);
                local count = v.count;
                local v33 = (typeof(count) ~= "number" or (count ~= count or (count == (1 / 0) or (count == (-1 / 0) or count <= 0)))) and 0 or math.floor(count);

                if v32 > 0 and v33 > 0 then
                    local v34 = {
                        id = v32,
                        count = v33,
                        bound = v.bound == true and true or nil
                    };
                    local v35;

                    if typeof(v.name) == "string" and v.name ~= "" then
                        v35 = v.name;
                    else
                        v35 = nil;
                    end;

                    v34.name = v35;
                    table.insert(v31, v34);
                end;
            end;
        end;

        if #v31 > 0 then
            v25.items = v31;
        end;
    end;

    if typeof(p24.titles) == "table" and #p24.titles > 0 then
        local v36 = {};

        for _, v in ipairs(p24.titles) do
            if typeof(v) == "string" and v ~= "" then
                table.insert(v36, v);
            end;
        end;

        if #v36 > 0 then
            v25.titles = v36;
        end;
    end;

    return v25;
end;

local function cloneKeepsake(p37: table, p38: string) -- Line: 399
    -- upvalues: cloneRewardPayload (copy)
    local v39 = {};

    if typeof(p37.id) == "string" and p37.id ~= "" then
        p38 = p37.id;
    end;

    v39.id = p38;
    v39.sender = typeof(p37.sender) ~= "string" and "Firefly Team" or p37.sender;
    v39.subject = typeof(p37.subject) ~= "string" and "Letter" or p37.subject;
    v39.body = typeof(p37.body) ~= "string" and "" or p37.body;
    local createdAt = p37.createdAt;
    v39.createdAt = (typeof(createdAt) ~= "number" or (createdAt ~= createdAt or (createdAt == (1 / 0) or createdAt == (-1 / 0)))) and 0 or createdAt;
    local starredAt = p37.starredAt;
    local v40;

    if typeof(starredAt) == "number" and (starredAt == starredAt and starredAt ~= (1 / 0)) then
        v40 = starredAt ~= (-1 / 0);
    else
        v40 = false;
    end;

    local v41;

    if v40 then
        v41 = p37.starredAt;
    else
        v41 = nil;
    end;

    v39.starredAt = v41;
    local expiresAt = p37.expiresAt;
    local v42;

    if typeof(expiresAt) == "number" and (expiresAt == expiresAt and expiresAt ~= (1 / 0)) then
        v42 = expiresAt ~= (-1 / 0);
    else
        v42 = false;
    end;

    local v43;

    if v42 then
        v43 = p37.expiresAt;
    else
        v43 = nil;
    end;

    v39.expiresAt = v43;
    v39.rewards = cloneRewardPayload(p37.rewards);
    v39.policySubstituted = p37.policySubstituted == true and true or nil;
    local v44;

    if typeof(p37.claimed) == "boolean" then
        v44 = p37.claimed;
    else
        v44 = nil;
    end;

    v39.claimed = v44;

    return v39;
end;

function u1.BitHas(p45: number?, p46: number) -- Line: 417
    if typeof(p45) ~= "number" or p45 ~= p45 then
        return false;
    end;

    local math_floor_ret = math.floor(p45);

    return bit32.btest(math_floor_ret, p46);
end;

function u1.BitSet(p47: number?, p48: number) -- Line: 424
    local v49 = (typeof(p47) ~= "number" or p47 ~= p47) and 0 or math.floor(p47);

    return bit32.bor(v49, p48);
end;

function u1.BitClear(p50: number?, p51: number) -- Line: 429
    local v52 = (typeof(p50) ~= "number" or p50 ~= p50) and 0 or math.floor(p50);
    local bit32_bnot_ret = bit32.bnot(p51);

    return bit32.band(v52, bit32_bnot_ret);
end;

function u1.HasRewards(p53: table?) -- Line: 437
    if typeof(p53) ~= "table" then
        return false;
    end;

    local gems = p53.gems;

    if ((typeof(gems) ~= "number" or (gems ~= gems or (gems == (1 / 0) or (gems == (-1 / 0) or gems <= 0)))) and 0 or math.floor(gems)) <= 0 then
        local lunarium = p53.lunarium;

        if ((typeof(lunarium) ~= "number" or (lunarium ~= lunarium or (lunarium == (1 / 0) or (lunarium == (-1 / 0) or lunarium <= 0)))) and 0 or math.floor(lunarium)) <= 0 then
            local gt = p53.gt;

            if ((typeof(gt) ~= "number" or (gt ~= gt or (gt == (1 / 0) or (gt == (-1 / 0) or gt <= 0)))) and 0 or math.floor(gt)) <= 0 then
                local gst = p53.gst;

                if ((typeof(gst) ~= "number" or (gst ~= gst or (gst == (1 / 0) or (gst == (-1 / 0) or gst <= 0)))) and 0 or math.floor(gst)) <= 0 then
                    local xp = p53.xp;

                    if ((typeof(xp) ~= "number" or (xp ~= xp or (xp == (1 / 0) or (xp == (-1 / 0) or xp <= 0)))) and 0 or math.floor(xp)) <= 0 then
                        if typeof(p53.items) == "table" then
                            for _, v in ipairs(p53.items) do
                                if typeof(v) == "table" then
                                    local id = v.id;

                                    if ((typeof(id) ~= "number" or (id ~= id or (id == (1 / 0) or (id == (-1 / 0) or id <= 0)))) and 0 or math.floor(id)) > 0 then
                                        local count = v.count;

                                        if ((typeof(count) ~= "number" or (count ~= count or (count == (1 / 0) or (count == (-1 / 0) or count <= 0)))) and 0 or math.floor(count)) > 0 then
                                            return true;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        if typeof(p53.titles) == "table" then
                            for _, v in ipairs(p53.titles) do
                                if typeof(v) == "string" and v ~= "" then
                                    return true;
                                end;
                            end;
                        end;

                        return false;
                    end;
                end;
            end;
        end;
    end;

    return true;
end;

function u1.HasBannerCurrency(p54: table?) -- Line: 465
    -- upvalues: table_freeze_ret2 (copy)
    if typeof(p54) ~= "table" then
        return false;
    end;

    local lunarium = p54.lunarium;

    if ((typeof(lunarium) ~= "number" or (lunarium ~= lunarium or (lunarium == (1 / 0) or (lunarium == (-1 / 0) or lunarium <= 0)))) and 0 or math.floor(lunarium)) <= 0 then
        local gt = p54.gt;

        if ((typeof(gt) ~= "number" or (gt ~= gt or (gt == (1 / 0) or (gt == (-1 / 0) or gt <= 0)))) and 0 or math.floor(gt)) <= 0 then
            local gst = p54.gst;

            if ((typeof(gst) ~= "number" or (gst ~= gst or (gst == (1 / 0) or (gst == (-1 / 0) or gst <= 0)))) and 0 or math.floor(gst)) <= 0 then
                if typeof(p54.items) == "table" then
                    for _, v in ipairs(p54.items) do
                        if typeof(v) == "table" then
                            local id = v.id;

                            if table_freeze_ret2[(typeof(id) ~= "number" or (id ~= id or (id == (1 / 0) or (id == (-1 / 0) or id <= 0)))) and 0 or math.floor(id)] then
                                local count = v.count;

                                if ((typeof(count) ~= "number" or (count ~= count or (count == (1 / 0) or (count == (-1 / 0) or count <= 0)))) and 0 or math.floor(count)) > 0 then
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;

                return false;
            end;
        end;
    end;

    return true;
end;

function u1.ValidateRewards(p55: table?, p56: string?) -- Line: 482
    -- upvalues: u1 (copy), validateNonNegInt (copy), InventoryConfig (copy), table_freeze_ret2 (copy), ItemAtlas (copy), table_freeze_ret (copy)
    if p55 == nil then
        return true, nil, nil;
    end;

    if typeof(p55) ~= "table" then
        return false, "Rewards payload must be a table.", nil;
    end;

    local SAFE_LIMITS = u1.SAFE_LIMITS;
    local v57 = p56 == "global";
    local v58 = {};
    local v59, v60, v61 = validateNonNegInt(p55.gems, "Gems");

    if not v59 then
        return false, v61, nil;
    end;

    local v62, v63, v64 = validateNonNegInt(p55.lunarium, "Lunarium");

    if not v62 then
        return false, v64, nil;
    end;

    local v65, v66, v67 = validateNonNegInt(p55.gt, "Galactic Tokens");

    if not v65 then
        return false, v67, nil;
    end;

    local v68, v69, v70 = validateNonNegInt(p55.gst, "Galactic Special Tokens");

    if not v68 then
        return false, v70, nil;
    end;

    local v71, v72, v73 = validateNonNegInt(p55.xp, "XP");

    if not v71 then
        return false, v73, nil;
    end;

    local v74;

    if v57 then
        v74 = SAFE_LIMITS.maxGlobalGems;
    else
        v74 = SAFE_LIMITS.maxGems;
    end;

    if v74 < v60 then
        return false, string.format("Gems (%d) exceed the %s limit of %d.", v60, v57 and "global" or "safe", v74), nil;
    end;

    if SAFE_LIMITS.maxLunarium < v63 then
        return false, string.format("Lunarium (%d) exceeds the safe limit of %d.", v63, SAFE_LIMITS.maxLunarium), nil;
    end;

    if SAFE_LIMITS.maxTokens < v66 then
        return false, string.format("Galactic Tokens (%d) exceed the safe limit of %d.", v66, SAFE_LIMITS.maxTokens), nil;
    end;

    if SAFE_LIMITS.maxTokens < v69 then
        return false, string.format("Galactic Special Tokens (%d) exceed the safe limit of %d.", v69, SAFE_LIMITS.maxTokens), nil;
    end;

    if v66 + v69 > SAFE_LIMITS.maxTokens then
        return false, string.format("Combined banner tokens (%d) exceed the safe limit of %d.", v66 + v69, SAFE_LIMITS.maxTokens), nil;
    end;

    if SAFE_LIMITS.maxXp < v72 then
        return false, string.format("XP (%d) exceeds the safe limit of %d.", v72, SAFE_LIMITS.maxXp), nil;
    end;

    if not (v63 < 1600 and (v66 + v69 < 10 and (not v57 or v60 < 25000)) and (v57 or v60 < 100000)) then
        table.insert(v58, "High currency reward: double-check target scope and quantities.");
    end;

    if v63 > 0 or (v66 > 0 or v69 > 0) then
        table.insert(v58, "Banner currency will auto-substitute for PaidRandom-restricted regions unless restrictedAlt is provided.");
    end;

    if p55.items ~= nil then
        if typeof(p55.items) ~= "table" then
            return false, "Reward items must be an array.", nil;
        end;

        local v75 = 0;

        for i in pairs(p55.items) do
            v75 = v75 + 1;

            if typeof(i) ~= "number" or (i ~= math.floor(i) or (i < 1 or v75 < i)) then
                return false, "Reward items must be a dense array.", nil;
            end;
        end;

        if SAFE_LIMITS.maxItems < v75 then
            return false, string.format("Too many item attachments (%d, max %d).", v75, SAFE_LIMITS.maxItems), nil;
        end;

        local v76 = {};
        local v77 = false;
        local v78 = false;

        for i = 1, v75 do
            local v79 = p55.items[i];

            if typeof(v79) ~= "table" then
                return false, string.format("Item attachment #%d must be a table.", i), nil;
            end;

            local id = v79.id;
            local v80;

            if typeof(id) == "number" and (id == id and id ~= (1 / 0)) then
                v80 = id ~= (-1 / 0);
            else
                v80 = false;
            end;

            if not (v80 and (v79.id == math.floor(v79.id) and v79.id >= 1)) then
                return false, string.format("Item attachment #%d has an invalid item ID.", i), nil;
            end;

            local id2 = v79.id;

            if id2 == InventoryConfig.FIST or (id2 == InventoryConfig.WRENCH or id2 == InventoryConfig.GROWPEDIA) then
                return false, string.format("Always-owned tool ID %d cannot be attached to mail.", id2), nil;
            end;

            if id2 == u1.GEMS_ID then
                return false, "Use the gems reward field instead of attaching item ID 112.", nil;
            end;

            if table_freeze_ret2[id2] then
                return false, string.format("Use the lunarium, gt, or gst reward fields instead of attaching item ID %d.", id2), nil;
            end;

            local v81 = ItemAtlas[id2];

            if not v81 then
                return false, string.format("Unknown item ID %d.", id2), nil;
            end;

            local string_gsub_ret = string.gsub(v81.name, "`.", "");
            local count = v79.count;
            local v82;

            if typeof(count) == "number" and (count == count and count ~= (1 / 0)) then
                v82 = count ~= (-1 / 0);
            else
                v82 = false;
            end;

            if not (v82 and (v79.count == math.floor(v79.count) and v79.count >= 1)) then
                return false, string.format("Item %s (%d) count must be an integer >= 1.", string_gsub_ret, id2), nil;
            end;

            local count2 = v79.count;

            if v79.bound ~= nil and typeof(v79.bound) ~= "boolean" then
                return false, string.format("Item %s (%d) bound flag must be a boolean.", string_gsub_ret, id2), nil;
            end;

            if v79.bound == true and InventoryConfig.NeverBind(id2) then
                return false, string.format("Item %s (%d) cannot be account-bound.", string_gsub_ret, id2), nil;
            end;

            if table_freeze_ret[id2] then
                if v57 then
                    return false, string.format("Currency lock %s (%d) is not allowed in global mail.", string_gsub_ret, id2), nil;
                end;

                v77 = true;
            end;

            local v83;

            if v79.bound == true then
                v83 = math.max(InventoryConfig.KEEPSAKE_STACK, InventoryConfig.StackLimit(id2));
            else
                v83 = InventoryConfig.StackLimit(id2);
            end;

            if v83 < count2 then
                return false, string.format("Item %s (%d) count %d exceeds stack limit %d.", string_gsub_ret, id2, count2, v83), nil;
            end;

            local v84;

            if v76[id2] then
                v84 = i;
                v78 = true;
            else
                v76[id2] = true;
                v84 = i;
            end;
        end;

        if v77 then
            table.insert(v58, "Currency locks attached in direct mail: double-check recipient and quantity.");
        end;

        if v78 then
            table.insert(v58, "Duplicate item IDs detected in item attachments.");
        end;
    end;

    if p55.titles ~= nil then
        if typeof(p55.titles) ~= "table" then
            return false, "Reward titles must be an array of strings.", nil;
        end;

        local v85 = 0;

        for i in pairs(p55.titles) do
            v85 = v85 + 1;

            if typeof(i) ~= "number" or (i ~= math.floor(i) or (i < 1 or v85 < i)) then
                return false, "Reward titles must be a dense array.", nil;
            end;
        end;

        if v85 > 5 then
            return false, "A letter can attach at most 5 titles or bubbles.", nil;
        end;

        for i = 1, v85 do
            local v86 = p55.titles[i];

            if typeof(v86) ~= "string" or (#v86 < 2 or (#v86 > 40 or not string.match(v86, "^[a-z0-9_%-]+$"))) then
                return false, string.format("Invalid title or bubble ID at #%d.", i), nil;
            end;

            local _ = i;
        end;
    end;

    local v87 = true;
    local v88 = nil;

    if #v58 > 0 then
        return v87, v88, v58;
    end;

    return v87, v88, nil;
end;

function u1.ResolveRewards(p89: table, p90: boolean) -- Line: 642
    -- upvalues: u1 (copy)
    if typeof(p89) ~= "table" or p89.rewards == nil then
        return nil, false;
    end;

    if not (p90 and u1.HasBannerCurrency(p89.rewards)) then
        return p89.rewards, false;
    end;

    if p89.restrictedAlt ~= nil then
        return p89.restrictedAlt, true;
    end;

    local rewards = p89.rewards;
    local lunarium = rewards.lunarium;
    local v91 = (typeof(lunarium) ~= "number" or (lunarium ~= lunarium or (lunarium == (1 / 0) or (lunarium == (-1 / 0) or lunarium <= 0)))) and 0 or math.floor(lunarium);
    local gt = rewards.gt;
    local v92 = (typeof(gt) ~= "number" or (gt ~= gt or (gt == (1 / 0) or (gt == (-1 / 0) or gt <= 0)))) and 0 or math.floor(gt);
    local gst = rewards.gst;
    local v93 = (typeof(gst) ~= "number" or (gst ~= gst or (gst == (1 / 0) or (gst == (-1 / 0) or gst <= 0)))) and 0 or math.floor(gst);
    local v94 = {};
    local v95 = nil;

    if typeof(rewards.items) == "table" then
        for _, v in ipairs(rewards.items) do
            if typeof(v) == "table" then
                local id = v.id;
                local v96 = (typeof(id) ~= "number" or (id ~= id or (id == (1 / 0) or (id == (-1 / 0) or id <= 0)))) and 0 or math.floor(id);
                local count = v.count;
                local v97 = (typeof(count) ~= "number" or (count ~= count or (count == (1 / 0) or (count == (-1 / 0) or count <= 0)))) and 0 or math.floor(count);

                if v96 > 0 and v97 > 0 then
                    if v96 == u1.LUNARIUM_ID then
                        v91 = v91 + v97;
                    elseif v96 == u1.GT_ID then
                        v92 = v92 + v97;
                    elseif v96 == u1.GST_ID then
                        v93 = v93 + v97;
                    else
                        local v98 = {
                            id = v96,
                            count = v97,
                            bound = v.bound == true and true or nil
                        };
                        local v99;

                        if typeof(v.name) == "string" and v.name ~= "" then
                            v99 = v.name;
                        else
                            v99 = nil;
                        end;

                        v98.name = v99;
                        table.insert(v94, v98);

                        if v96 == u1.GROWTOKEN_ID and v95 == nil then
                            v95 = #v94;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v100 = v91 + v92 * u1.LUNARIUM_PER_TOKEN + v93 * u1.LUNARIUM_PER_TOKEN;
    local math_floor_ret = math.floor(v100 * u1.POLICY_GEMS_PER_LU);
    local POLICY_GROWTOKEN_CAP = u1.POLICY_GROWTOKEN_CAP;
    local math_floor_ret2 = math.floor(v100 / u1.LUNARIUM_PER_TOKEN);
    local math_min_ret = math.min(POLICY_GROWTOKEN_CAP, math_floor_ret2);
    local gems = rewards.gems;
    local v101 = ((typeof(gems) ~= "number" or (gems ~= gems or (gems == (1 / 0) or (gems == (-1 / 0) or gems <= 0)))) and 0 or math.floor(gems)) + math_floor_ret;
    local xp = rewards.xp;
    local v102 = (typeof(xp) ~= "number" or (xp ~= xp or (xp == (1 / 0) or (xp == (-1 / 0) or xp <= 0)))) and 0 or math.floor(xp);

    if math_min_ret > 0 then
        if v95 == nil then
            table.insert(v94, {
                id = u1.GROWTOKEN_ID,
                count = math_min_ret
            });
        else
            local v103 = v94[v95];
            v103.count = v103.count + math_min_ret;
        end;
    end;

    local v104 = {};

    if v101 > 0 then
        v104.gems = v101;
    end;

    if v102 > 0 then
        v104.xp = v102;
    end;

    if #v94 > 0 then
        v104.items = v94;
    end;

    if typeof(rewards.titles) == "table" and #rewards.titles > 0 then
        local v105 = {};

        for _, v in ipairs(rewards.titles) do
            if typeof(v) == "string" and v ~= "" then
                table.insert(v105, v);
            end;
        end;

        if #v105 > 0 then
            v104.titles = v105;
        end;
    end;

    return v104, true;
end;

function u1.EvaluateEligibility(p106: table, p107: table, p108: number) -- Line: 732
    -- upvalues: formatShortDuration (copy)
    if typeof(p106) ~= "table" or typeof(p107) ~= "table" then
        return {
            visible = false,
            eligible = false
        };
    end;

    if p106.revoked == true then
        return {
            visible = false,
            eligible = false
        };
    end;

    local expiresAt = p106.expiresAt;
    local v109 = (typeof(expiresAt) ~= "number" or (expiresAt ~= expiresAt or (expiresAt == (1 / 0) or expiresAt == (-1 / 0)))) and 0 or expiresAt;

    if v109 > 0 and v109 <= p108 then
        return {
            visible = false,
            eligible = false
        };
    end;

    if p106.scope == "direct" or (p106.preset == "direct" or p106.eligibility ~= nil and p106.eligibility.preset == "targeted") then
        return {
            visible = true,
            eligible = true
        };
    end;

    if p107.flaggedAlt == true then
        return {
            visible = false,
            eligible = false
        };
    end;

    local v110 = p106.eligibility or {};

    if p107.cursed == true then
        return v110.visibleLocked == false and {
            visible = false,
            eligible = false
        } or {
            visible = true,
            eligible = false,
            lockHint = "Unavailable while Cursed",
            lockProgress = 0
        };
    end;

    local firstJoin = p107.firstJoin;
    local v111 = (typeof(firstJoin) ~= "number" or (firstJoin ~= firstJoin or (firstJoin == (1 / 0) or firstJoin == (-1 / 0)))) and 0 or firstJoin;
    local previousSavedAt = p107.previousSavedAt;
    local v112 = (typeof(previousSavedAt) ~= "number" or (previousSavedAt ~= previousSavedAt or (previousSavedAt == (1 / 0) or previousSavedAt == (-1 / 0)))) and 0 or previousSavedAt;
    local playSeconds = p107.playSeconds;
    local u113 = (typeof(playSeconds) ~= "number" or (playSeconds ~= playSeconds or (playSeconds == (1 / 0) or playSeconds == (-1 / 0)))) and 0 or playSeconds;
    local effectiveLevel = p107.effectiveLevel;
    local u114 = (typeof(effectiveLevel) ~= "number" or (effectiveLevel ~= effectiveLevel or (effectiveLevel == (1 / 0) or effectiveLevel == (-1 / 0)))) and 0 or effectiveLevel;
    local rookieClaimed = p107.rookieClaimed;
    local u115 = (typeof(rookieClaimed) ~= "number" or (rookieClaimed ~= rookieClaimed or (rookieClaimed == (1 / 0) or rookieClaimed == (-1 / 0)))) and 0 or rookieClaimed;
    local v116 = p107.dungeonDelved == true;
    local dungeonLevel = p107.dungeonLevel;
    local u117 = (typeof(dungeonLevel) ~= "number" or (dungeonLevel ~= dungeonLevel or (dungeonLevel == (1 / 0) or dungeonLevel == (-1 / 0)))) and 0 or dungeonLevel;
    local maxProfessionLevel = p107.maxProfessionLevel;
    local u118 = (typeof(maxProfessionLevel) ~= "number" or (maxProfessionLevel ~= maxProfessionLevel or (maxProfessionLevel == (1 / 0) or maxProfessionLevel == (-1 / 0)))) and 0 or maxProfessionLevel;
    local accountAgeDays = p107.accountAgeDays;
    local u119 = (typeof(accountAgeDays) ~= "number" or (accountAgeDays ~= accountAgeDays or (accountAgeDays == (1 / 0) or accountAgeDays == (-1 / 0)))) and 0 or accountAgeDays;
    local activeDays = p107.activeDays;
    local v120 = (typeof(activeDays) ~= "number" or (activeDays ~= activeDays or (activeDays == (1 / 0) or activeDays == (-1 / 0)))) and 0 or activeDays;
    local v121 = p107.playstyleCleared == true;
    local v122 = p107.trustedCleared == true;
    local v123;

    if v110.preset == nil then
        v123 = p106.preset;
    else
        v123 = v110.preset;
    end;

    local v124;

    if p106.createdAt == nil then
        v124 = p106.sentAt;
    else
        v124 = p106.createdAt;
    end;

    local v125 = (typeof(v124) ~= "number" or (v124 ~= v124 or (v124 == (1 / 0) or v124 == (-1 / 0)))) and 0 or v124;
    local v126;

    if v110.registeredBefore == nil then
        v126 = p106.registeredBefore;
    else
        v126 = v110.registeredBefore;
    end;

    local v127;

    if v110.allowNewcomers == nil then
        v127 = p106.allowNewcomers;
    else
        v127 = v110.allowNewcomers;
    end;

    local v128;

    if v110.recentWithinDays == nil then
        v128 = p106.recentWithinDays;
    else
        v128 = v110.recentWithinDays;
    end;

    local v129;

    if v110.requireTrusted == nil then
        v129 = p106.requireTrusted;
    else
        v129 = v110.requireTrusted;
    end;

    if v126 == nil and (v123 == "maintenance" or (v123 == "update" or (v123 == "milestone" or v123 == nil))) then
        v126 = v125;
    end;

    if v126 ~= nil and (v126 > 0 and (v127 ~= true and (v111 <= 0 or v126 <= v111))) then
        return {
            visible = false,
            eligible = false
        };
    end;

    if v128 ~= nil and v128 > 0 then
        if v126 ~= nil and v126 > 0 then
            v125 = v126;
        end;

        local v130;

        if v127 == true then
            if v111 <= 0 then
                v130 = true;
            elseif v125 > 0 then
                v130 = v125 <= v111;
            else
                v130 = false;
            end;
        else
            v130 = false;
        end;

        if v125 > 0 and not v130 then
            local v131 = v125 - v128 * 86400;
            local prevActiveDay = p107.prevActiveDay;
            local v132 = (typeof(prevActiveDay) ~= "number" or (prevActiveDay ~= prevActiveDay or (prevActiveDay == (1 / 0) or prevActiveDay == (-1 / 0)))) and 0 or prevActiveDay;
            local v133;

            if v111 > 0 and v131 <= v111 then
                v133 = v111 < v125;
            else
                v133 = false;
            end;

            if not v133 then
                if v132 > 0 then
                    if (math.floor(v132) + 1) * 86400 - 1 < v131 then
                        return {
                            visible = false,
                            eligible = false
                        };
                    end;
                elseif v112 > 0 then
                    if v112 < v131 then
                        return {
                            visible = false,
                            eligible = false
                        };
                    end;
                elseif p107.prevActiveDay ~= nil then
                    return {
                        visible = false,
                        eligible = false
                    };
                end;
            end;
        end;
    end;

    local u134 = v110.visibleLocked ~= false;

    local function lockedResult(p135: string, p136: number) -- Line: 818
        -- upvalues: u134 (copy)
        return u134 and {
            visible = true,
            eligible = false,
            lockHint = p135,
            lockProgress = math.clamp(p136, 0, 0.99)
        } or {
            visible = false,
            eligible = false
        };
    end;

    local u137 = true;
    local u138 = 1;
    local u139 = {};
    local v140 = nil;

    local function evalNewcomerBar() -- Line: 836
        -- upvalues: u113 (copy), u114 (copy), u115 (copy), u117 (copy), u118 (copy), u119 (copy), u137 (ref), u138 (ref), u139 (copy), formatShortDuration (ref)
        local v141 = u113 >= 3600;
        local v142 = (u114 >= 10 or (u115 >= 2 or u117 >= 2)) and true or u118 >= 3;
        local v143 = u119 >= 3;

        if v141 and (v142 and v143) then
            u137 = true;

            return;
        end;

        u137 = false;
        local math_clamp_ret = math.clamp(u113 / 3600, 0, 1);
        local v144;

        if v142 then
            v144 = 1;
        else
            local math_clamp_ret2 = math.clamp(u114 / 10, 0, 1);
            local math_clamp_ret3 = math.clamp(u115 / 2, 0, 1);
            local math_clamp_ret4 = math.clamp(u117 / 2, 0, 1);
            local math_clamp_ret5 = math.clamp(u118 / 3, 0, 1);
            v144 = math.max(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4, math_clamp_ret5);
        end;

        local math_clamp_ret2 = math.clamp(u119 / 3, 0, 1);
        u138 = math.clamp((math_clamp_ret + v144 + math_clamp_ret2) / 3, 0, 0.99);

        if not v141 then
            table.insert(u139, string.format("play %s more", formatShortDuration(3600 - u113)));
        end;

        if not v142 then
            table.insert(u139, "reach Lv. 10");
        end;

        if not v143 then
            table.insert(u139, "3d Roblox account age");
        end;
    end;

    if v123 == "maintenance" then
        local v145;

        if v127 == true and (v126 ~= nil and v126 > 0) then
            v145 = v111 <= 0 and true or v126 <= v111;
        else
            v145 = false;
        end;

        if v145 then
            evalNewcomerBar();
        else
            local v146 = u113 >= 1800;
            local v147 = u114 >= 10 and true or (u115 >= 2 and true or v116);

            if v146 and v147 then
                u137 = true;
            else
                u137 = false;
                local math_clamp_ret = math.clamp(u113 / 1800, 0, 1);
                local v148;

                if v147 then
                    v148 = 1;
                else
                    local math_clamp_ret2 = math.clamp(u114 / 10, 0, 1);
                    local math_clamp_ret3 = math.clamp(u115 / 2, 0, 1);
                    v148 = math.max(math_clamp_ret2, math_clamp_ret3);
                end;

                u138 = math.clamp((math_clamp_ret + v148) / 2, 0, 0.99);

                if not v146 then
                    local v149 = "play " .. formatShortDuration(1800 - u113) .. " more";
                    table.insert(u139, v149);
                end;

                if v147 then
                    v140 = nil;
                else
                    table.insert(u139, "reach Lv. 10 or delve once");
                    v140 = nil;
                end;
            end;
        end;
    elseif v123 == "update" then
        local v150;

        if v111 > 0 and (v126 ~= nil and v126 > 0) then
            v150 = v111 < v126;
        else
            v150 = false;
        end;

        local v151 = u113 >= 1800;
        local v152 = u114 >= 10 and true or (u115 >= 2 and true or v116);
        local v153;

        if v150 then
            if v151 then
                v153 = v152;
            else
                v153 = v151;
            end;
        else
            v153 = v150;
        end;

        if v153 then
            u137 = true;
        elseif v150 then
            if u113 >= 3600 and (((u114 >= 10 or (u115 >= 2 or u117 >= 2)) and true or u118 >= 3) and u119 >= 3) then
                u137 = true;
            else
                u137 = false;
                local math_clamp_ret = math.clamp(u113 / 1800, 0, 1);
                local v154;

                if v152 then
                    v154 = 1;
                else
                    local math_clamp_ret2 = math.clamp(u114 / 10, 0, 1);
                    local math_clamp_ret3 = math.clamp(u115 / 2, 0, 1);
                    v154 = math.max(math_clamp_ret2, math_clamp_ret3);
                end;

                u138 = math.clamp((math_clamp_ret + v154) / 2, 0, 0.99);

                if not v151 then
                    local v155 = "play " .. formatShortDuration(1800 - u113) .. " more";
                    table.insert(u139, v155);
                end;

                if v152 then
                    v140 = nil;
                else
                    table.insert(u139, "reach Lv. 10 or delve once");
                    v140 = nil;
                end;
            end;
        else
            evalNewcomerBar();
        end;
    elseif v123 == "milestone" then
        local v156 = v111 <= 0 and 0 or math.max(0, p108 - v111);

        if v129 == true then
            if v122 then
                u137 = true;
            else
                u137 = false;
                local math_clamp_ret = math.clamp(v156 / 604800, 0, 1);
                local math_clamp_ret2 = math.clamp(u113 / 21600, 0, 1);
                local v157 = v121 and 1 or math.clamp(u114 / 20, 0, 0.95);
                u138 = math.clamp((math_clamp_ret + math_clamp_ret2 + v157) / 3, 0, 0.99);

                if v156 < 604800 then
                    local math_ceil_ret = math.ceil((604800 - v156) / 86400);
                    local math_max_ret = math.max(1, math_ceil_ret);
                    table.insert(u139, string.format("wait %dd", math_max_ret));
                end;

                if u113 < 21600 then
                    table.insert(u139, string.format("play %s more", formatShortDuration(21600 - u113)));
                end;

                if not v121 then
                    table.insert(u139, "reach Lv. 20 or a playstyle milestone");
                end;

                if #u139 == 0 then
                    v140 = "Finish loading your profile to claim";
                end;
            end;
        else
            local v158;

            if v111 > 0 then
                v158 = v156 >= 259200;
            else
                v158 = false;
            end;

            local v159 = u113 >= 10800;

            if v158 and (v159 and v121) then
                u137 = true;
            else
                u137 = false;
                local math_clamp_ret = math.clamp(v156 / 259200, 0, 1);
                local math_clamp_ret2 = math.clamp(u113 / 10800, 0, 1);
                local v160 = v121 and 1 or math.clamp(u114 / 20, 0, 0.95);
                u138 = math.clamp((math_clamp_ret + math_clamp_ret2 + v160) / 3, 0, 0.99);

                if not v158 then
                    local math_ceil_ret = math.ceil((259200 - v156) / 86400);
                    local math_max_ret = math.max(1, math_ceil_ret);
                    table.insert(u139, string.format("wait %dd", math_max_ret));
                end;

                if not v159 then
                    table.insert(u139, string.format("play %s more", formatShortDuration(10800 - u113)));
                end;

                if not v121 then
                    table.insert(u139, "reach Lv. 20 or a playstyle milestone");
                end;
            end;
        end;
    elseif v123 == "event" then
        local v161 = v111 <= 0 and 0 or math.max(0, p108 - v111);
        local v162 = u113 >= 3600;
        local v163;

        if v120 >= 2 then
            v163 = true;
        elseif v111 > 0 then
            v163 = v161 >= 86400;
        else
            v163 = false;
        end;

        local v164 = (u114 >= 10 or u115 >= 2) and true or (u118 >= 3 and true or v116);

        if v162 and (v163 and v164) then
            u137 = true;
        else
            u137 = false;
            local math_clamp_ret = math.clamp(u113 / 3600, 0, 1);
            local v165;

            if v163 then
                v165 = 1;
            else
                local math_clamp_ret2 = math.clamp(v120 / 2, 0, 1);
                local math_clamp_ret3 = math.clamp(v161 / 86400, 0, 1);
                v165 = math.max(math_clamp_ret2, math_clamp_ret3);
            end;

            local v166;

            if v164 then
                v166 = 1;
            else
                local math_clamp_ret2 = math.clamp(u114 / 10, 0, 1);
                local math_clamp_ret3 = math.clamp(u115 / 2, 0, 1);
                local math_clamp_ret4 = math.clamp(u118 / 3, 0, 1);
                v166 = math.max(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4);
            end;

            u138 = math.clamp((math_clamp_ret + v165 + v166) / 3, 0, 0.99);

            if not v162 then
                table.insert(u139, string.format("play %s more", formatShortDuration(3600 - u113)));
            end;

            if not v163 then
                table.insert(u139, "play on 2 days or wait 24h");
            end;

            if not v164 then
                table.insert(u139, "reach Lv. 10");
            end;
        end;
    end;

    local v167 = true;
    local v168 = 0;
    local v169 = 0;
    local v170 = {};

    if v110.minPlaySeconds ~= nil and v110.minPlaySeconds > 0 then
        v168 = v168 + 1;
        local minPlaySeconds = v110.minPlaySeconds;
        v169 = v169 + math.clamp(u113 / minPlaySeconds, 0, 1);

        if u113 < minPlaySeconds then
            table.insert(v170, string.format("play %s more", formatShortDuration(minPlaySeconds - u113)));
            v167 = false;
        end;
    end;

    if v110.minLevel ~= nil and v110.minLevel > 0 then
        v168 = v168 + 1;
        local math_ceil_ret = math.ceil(v110.minLevel);
        v169 = v169 + math.clamp(u114 / math_ceil_ret, 0, 1);

        if u114 < math_ceil_ret then
            table.insert(v170, string.format("reach Lv. %d", math_ceil_ret));
            v167 = false;
        end;
    end;

    if v110.minActiveDays ~= nil and v110.minActiveDays > 0 then
        v168 = v168 + 1;
        local math_ceil_ret = math.ceil(v110.minActiveDays);
        v169 = v169 + math.clamp(v120 / math_ceil_ret, 0, 1);

        if v120 < math_ceil_ret then
            table.insert(v170, string.format("play %d active days", math_ceil_ret));
            v167 = false;
        end;
    end;

    if v110.minAccountAgeDays ~= nil and v110.minAccountAgeDays > 0 then
        v168 = v168 + 1;
        local math_ceil_ret = math.ceil(v110.minAccountAgeDays);
        v169 = v169 + math.clamp(u119 / math_ceil_ret, 0, 1);

        if u119 < math_ceil_ret then
            table.insert(v170, string.format("%dd Roblox account age", math_ceil_ret));
            v167 = false;
        end;
    end;

    if u137 and v167 then
        return {
            visible = true,
            eligible = true
        };
    end;

    local v171 = v168 <= 0 and 1 or math.clamp(v169 / v168, 0, 0.99);

    if not u137 and v167 then
        if not v140 then
            if #u139 == 0 then
                v140 = "Meet requirements to claim";
            else
                local table_concat_ret = table.concat(u139, ", ");

                if #table_concat_ret ~= 0 then
                    table_concat_ret = string.upper((string.sub(table_concat_ret, 1, 1))) .. string.sub(table_concat_ret, 2);
                end;

                v140 = table_concat_ret .. " to claim";
            end;
        end;

        return lockedResult(v140, u138);
    end;

    if u137 and not v167 then
        local v172;

        if #v170 == 0 then
            v172 = "Meet requirements to claim";
        else
            local table_concat_ret = table.concat(v170, ", ");

            if #table_concat_ret ~= 0 then
                table_concat_ret = string.upper((string.sub(table_concat_ret, 1, 1))) .. string.sub(table_concat_ret, 2);
            end;

            v172 = table_concat_ret .. " to claim";
        end;

        return lockedResult(v172, v171);
    end;

    local v173 = {};
    local v174 = {};

    for _, v in ipairs(u139) do
        if not v173[v] then
            v173[v] = true;
            table.insert(v174, v);
        end;
    end;

    for _, v in ipairs(v170) do
        if not v173[v] then
            v173[v] = true;
            table.insert(v174, v);
        end;
    end;

    local v175;

    if #v174 == 0 then
        v175 = "Meet requirements to claim";
    else
        local table_concat_ret = table.concat(v174, ", ");

        if #table_concat_ret ~= 0 then
            table_concat_ret = string.upper((string.sub(table_concat_ret, 1, 1))) .. string.sub(table_concat_ret, 2);
        end;

        v175 = table_concat_ret .. " to claim";
    end;

    return lockedResult(v175, (math.min(u138, v171)));
end;

function u1.FormatExpiry(p176: number, p177: number) -- Line: 1095
    local v178;

    if typeof(p176) == "number" and (p176 == p176 and p176 ~= (1 / 0)) then
        v178 = p176 ~= (-1 / 0);
    else
        v178 = false;
    end;

    if not v178 or p176 <= 0 then
        return "Never expires", false;
    end;

    local v179;

    if typeof(p177) == "number" and (p177 == p177 and p177 ~= (1 / 0)) then
        v179 = p177 ~= (-1 / 0);
    else
        v179 = false;
    end;

    local v180 = p176 - (not v179 and 0 or p177);

    if v180 <= 0 then
        return "Expired", true;
    end;

    local v181 = v180 < 86400;

    if v180 >= 86400 then
        local math_floor_ret = math.floor(v180 / 86400);
        local math_floor_ret2 = math.floor(v180 % 86400 / 3600);

        if math_floor_ret2 > 0 then
            return string.format("%dd %dh left", math_floor_ret, math_floor_ret2), false;
        end;

        return string.format("%dd left", math_floor_ret), false;
    end;

    if v180 >= 3600 then
        local math_floor_ret = math.floor(v180 / 3600);

        return string.format("%dh left", math_floor_ret), v181;
    end;

    local math_floor_ret = math.floor(v180 / 60);
    local math_max_ret = math.max(1, math_floor_ret);

    return string.format("%dm left", math_max_ret), v181;
end;

function u1.FormatDate(p182: number, p183: boolean?) -- Line: 1121
    -- upvalues: table_freeze_ret3 (copy)
    local v184;

    if typeof(p182) == "number" and (p182 == p182 and p182 ~= (1 / 0)) then
        v184 = p182 ~= (-1 / 0);
    else
        v184 = false;
    end;

    if not v184 or p182 <= 0 then
        return "";
    end;

    local os_date_ret = os.date("!*t", (math.floor(p182)));

    if typeof(os_date_ret) ~= "table" then
        return "";
    end;

    local v185 = table_freeze_ret3[os_date_ret.month] or "Jan";
    local math_floor_ret = math.floor(os_date_ret.day or 1);
    local math_floor_ret2 = math.floor(os_date_ret.year or 1970);

    if p183 == nil then
        local os_date_ret2 = os.date("!*t");
        p183 = typeof(os_date_ret2) ~= "table" and true or os_date_ret2.year ~= math_floor_ret2;
    end;

    if p183 then
        return string.format("%s %d, %d", v185, math_floor_ret, math_floor_ret2);
    end;

    return string.format("%s %d", v185, math_floor_ret);
end;

function u1.BuildAttachments(p186: table?, p187: boolean?) -- Line: 1143
    -- upvalues: u1 (copy), ItemAtlas (copy)
    local v188 = {};

    if typeof(p186) ~= "table" then
        return v188;
    end;

    local v189 = p187 == true;
    local lunarium = p186.lunarium;
    local v190 = (typeof(lunarium) ~= "number" or (lunarium ~= lunarium or (lunarium == (1 / 0) or (lunarium == (-1 / 0) or lunarium <= 0)))) and 0 or math.floor(lunarium);
    local gst = p186.gst;
    local v191 = (typeof(gst) ~= "number" or (gst ~= gst or (gst == (1 / 0) or (gst == (-1 / 0) or gst <= 0)))) and 0 or math.floor(gst);
    local gt = p186.gt;
    local v192 = (typeof(gt) ~= "number" or (gt ~= gt or (gt == (1 / 0) or (gt == (-1 / 0) or gt <= 0)))) and 0 or math.floor(gt);
    local gems = p186.gems;
    local v193 = (typeof(gems) ~= "number" or (gems ~= gems or (gems == (1 / 0) or (gems == (-1 / 0) or gems <= 0)))) and 0 or math.floor(gems);
    local xp = p186.xp;
    local v194 = (typeof(xp) ~= "number" or (xp ~= xp or (xp == (1 / 0) or (xp == (-1 / 0) or xp <= 0)))) and 0 or math.floor(xp);

    if v190 > 0 then
        table.insert(v188, {
            kind = "lunarium",
            name = "Lunarium",
            id = u1.LUNARIUM_ID,
            count = v190
        });
    end;

    if v191 > 0 then
        table.insert(v188, {
            kind = "gst",
            name = "Galactic Special Token",
            id = u1.GST_ID,
            count = v191
        });
    end;

    if v192 > 0 then
        table.insert(v188, {
            kind = "gt",
            name = "Galactic Token",
            id = u1.GT_ID,
            count = v192
        });
    end;

    if v193 > 0 then
        table.insert(v188, {
            kind = "gems",
            name = "Gems",
            id = u1.GEMS_ID,
            count = v193,
            substituted = v189 and true or nil
        });
    end;

    if v194 > 0 then
        table.insert(v188, {
            kind = "xp",
            id = 0,
            name = "XP",
            count = v194
        });
    end;

    if typeof(p186.items) == "table" then
        for _, v in ipairs(p186.items) do
            if typeof(v) == "table" then
                local id = v.id;
                local v195 = (typeof(id) ~= "number" or (id ~= id or (id == (1 / 0) or (id == (-1 / 0) or id <= 0)))) and 0 or math.floor(id);
                local count = v.count;
                local v196 = (typeof(count) ~= "number" or (count ~= count or (count == (1 / 0) or (count == (-1 / 0) or count <= 0)))) and 0 or math.floor(count);

                if v195 > 0 and v196 > 0 then
                    local v197 = ItemAtlas[v195];
                    local v198;

                    if typeof(v.name) == "string" and v.name ~= "" then
                        v198 = string.gsub(v.name, "`.", "");
                    elseif v197 then
                        v198 = string.gsub(v197.name, "`.", "");
                    else
                        v198 = string.format("Item %d", v195);
                    end;

                    table.insert(v188, {
                        kind = "item",
                        id = v195,
                        count = v196,
                        name = v198,
                        bound = v.bound == true and true or nil,
                        substituted = v189 and v195 == u1.GROWTOKEN_ID and true or nil
                    });
                end;
            end;
        end;
    end;

    if typeof(p186.titles) == "table" then
        for _, v in ipairs(p186.titles) do
            if typeof(v) == "string" and v ~= "" then
                table.insert(v188, {
                    kind = "title",
                    id = 0,
                    count = 1,
                    name = v
                });
            end;
        end;
    end;

    return v188;
end;

function u1.NormalizeRecord(p199: any, p200: string?) -- Line: 1214
    if typeof(p199) ~= "table" then
        return nil;
    end;

    local id = p199.id;

    if typeof(id) ~= "string" or id == "" then
        return nil;
    end;

    local preset = p199.preset;

    if typeof(preset) ~= "string" or preset == "" then
        preset = nil;
    end;

    local scope = p199.scope;
    local v201 = (typeof(scope) ~= "string" or scope ~= "global" and scope ~= "direct") and ((preset == "direct" or p199.targetUserId ~= nil) and "direct" or (p200 == "direct" and "direct" or "global")) or scope;
    local v202;

    if p199.createdAt == nil then
        v202 = p199.sentAt;
    else
        v202 = p199.createdAt;
    end;

    local v203 = (typeof(v202) ~= "number" or (v202 ~= v202 or (v202 == (1 / 0) or v202 == (-1 / 0)))) and 0 or v202;
    local expiresAt = p199.expiresAt;
    local v204 = (typeof(expiresAt) ~= "number" or (expiresAt ~= expiresAt or (expiresAt == (1 / 0) or expiresAt == (-1 / 0)))) and 0 or expiresAt;
    local v205 = nil;

    if typeof(p199.eligibility) == "table" then
        v205 = p199.eligibility;
    elseif preset ~= nil or (p199.registeredBefore ~= nil or (p199.allowNewcomers ~= nil or (p199.recentWithinDays ~= nil or p199.requireTrusted ~= nil))) then
        v205 = {
            preset = preset == "direct" and "targeted" or preset
        };
        local registeredBefore = p199.registeredBefore;
        local v206;

        if typeof(registeredBefore) == "number" and (registeredBefore == registeredBefore and registeredBefore ~= (1 / 0)) then
            v206 = registeredBefore ~= (-1 / 0);
        else
            v206 = false;
        end;

        local v207;

        if v206 then
            v207 = p199.registeredBefore;
        else
            v207 = nil;
        end;

        v205.registeredBefore = v207;
        local v208;

        if typeof(p199.allowNewcomers) == "boolean" then
            v208 = p199.allowNewcomers;
        else
            v208 = nil;
        end;

        v205.allowNewcomers = v208;
        local recentWithinDays = p199.recentWithinDays;
        local v209;

        if typeof(recentWithinDays) == "number" and (recentWithinDays == recentWithinDays and recentWithinDays ~= (1 / 0)) then
            v209 = recentWithinDays ~= (-1 / 0);
        else
            v209 = false;
        end;

        local v210;

        if v209 then
            v210 = p199.recentWithinDays;
        else
            v210 = nil;
        end;

        v205.recentWithinDays = v210;
        local v211;

        if typeof(p199.requireTrusted) == "boolean" then
            v211 = p199.requireTrusted;
        else
            v211 = nil;
        end;

        v205.requireTrusted = v211;
    end;

    local sender = p199.sender;
    local subject = p199.subject;
    local body = p199.body;
    local category = p199.category;
    local createdByName = p199.createdByName;
    local by = p199.by;
    local v212 = (typeof(sender) ~= "string" or sender == "") and "Firefly Team" or sender;
    local v213 = typeof(subject) ~= "string" and "Letter" or subject;
    local v214 = typeof(body) ~= "string" and "" or body;
    local v215;

    if typeof(p199.rewards) == "table" then
        v215 = p199.rewards;
    else
        v215 = nil;
    end;

    local v216;

    if typeof(p199.restrictedAlt) == "table" then
        v216 = p199.restrictedAlt;
    else
        v216 = nil;
    end;

    local v217 = p199.revoked == true and true or nil;
    local targetUserId = p199.targetUserId;
    local v218;

    if typeof(targetUserId) == "number" and (targetUserId == targetUserId and targetUserId ~= (1 / 0)) then
        v218 = targetUserId ~= (-1 / 0);
    else
        v218 = false;
    end;

    local v219;

    if v218 then
        v219 = math.floor(p199.targetUserId);
    else
        v219 = nil;
    end;

    if typeof(category) ~= "string" then
        category = nil;
    end;

    local createdBy = p199.createdBy;
    local v220;

    if typeof(createdBy) == "number" and (createdBy == createdBy and createdBy ~= (1 / 0)) then
        v220 = createdBy ~= (-1 / 0);
    else
        v220 = false;
    end;

    local v221;

    if v220 then
        v221 = math.floor(p199.createdBy);
    else
        v221 = nil;
    end;

    if typeof(createdByName) == "string" then
        by = createdByName;
    elseif typeof(by) ~= "string" then
        by = nil;
    end;

    return {
        id = id,
        scope = v201,
        sender = v212,
        subject = v213,
        body = v214,
        createdAt = v203,
        expiresAt = v204,
        rewards = v215,
        restrictedAlt = v216,
        eligibility = v205,
        revoked = v217,
        targetUserId = v219,
        category = category,
        createdBy = v221,
        createdByName = by
    };
end;

function u1.EmptyState() -- Line: 1288
    return {
        v = 1,
        f = {},
        k = {},
        t = {}
    };
end;

function u1.EstimateStateBytes(p222: table) -- Line: 1292
    -- upvalues: estimateJsonBytesInternal (copy)
    return estimateJsonBytesInternal(p222, 0);
end;

function u1.PruneState(p223: table, p224: table, p225: number) -- Line: 1296
    -- upvalues: u1 (copy), cloneKeepsake (copy), estimateJsonBytesInternal (copy), u2 (copy)
    local v226 = (typeof(p223) ~= "table" or typeof(p223.f) ~= "table") and {} or p223.f;
    local v227 = (typeof(p223) ~= "table" or typeof(p223.k) ~= "table") and {} or p223.k;
    local v228 = (typeof(p223) ~= "table" or typeof(p223.t) ~= "table") and {} or p223.t;
    local v229 = typeof(p224) ~= "table" and {} or p224;
    local v230;

    if typeof(p225) == "number" and (p225 == p225 and p225 ~= (1 / 0)) then
        v230 = p225 ~= (-1 / 0);
    else
        v230 = false;
    end;

    local v231 = {};
    local v232 = {};
    local v233 = {};
    local v234 = {};
    local v235 = not v230 and 0 or p225;

    for i, v in pairs(v227) do
        if typeof(i) == "string" and (i ~= "" and typeof(v) == "table") then
            local v236 = v226[i];

            if v236 == nil and true or u1.BitHas(v236, u1.STATE_STARRED) then
                local v237 = cloneKeepsake(v, i);
                local starredAt = v237.starredAt;
                local v238 = (typeof(starredAt) ~= "number" or (starredAt ~= starredAt or (starredAt == (1 / 0) or starredAt == (-1 / 0)))) and 0 or starredAt;

                if v238 <= 0 then
                    local v239 = v228[i];
                    v238 = (typeof(v239) ~= "number" or (v239 ~= v239 or (v239 == (1 / 0) or v239 == (-1 / 0)))) and 0 or v239;
                end;

                if v238 <= 0 then
                    local createdAt = v237.createdAt;
                    v238 = (typeof(createdAt) ~= "number" or (createdAt ~= createdAt or (createdAt == (1 / 0) or createdAt == (-1 / 0)))) and 0 or createdAt;
                end;

                table.insert(v231, {
                    id = i,
                    snap = v237,
                    sortAt = v238
                });
            end;
        end;
    end;

    if #v231 > u1.MAX_KEEPSAKES then
        table.sort(v231, function(p240: table, p241: table) -- Line: 1331
            if p240.sortAt == p241.sortAt then
                return p240.id < p241.id;
            end;

            return p240.sortAt > p241.sortAt;
        end);
    end;

    for i = 1, math.min(#v231, u1.MAX_KEEPSAKES) do
        local v242 = v231[i];
        v232[v242.id] = v242.snap;
        local v243 = v226[v242.id];
        local v244;

        if typeof(v243) == "number" and (v243 == v243 and v243 ~= (1 / 0)) then
            v244 = v243 ~= (-1 / 0);
        else
            v244 = false;
        end;

        local v245;

        if v244 then
            local math_floor_ret = math.floor(v226[v242.id]);
            v245 = bit32.band(math_floor_ret, 15);
        else
            v245 = 0;
        end;

        local v246 = u1.BitClear(u1.BitSet(v245, u1.STATE_STARRED), u1.STATE_DELETED);
        v234[v242.id] = v246;
        local v247;

        if v242.sortAt > 0 then
            v233[v242.id] = math.floor(v242.sortAt);
            v247 = i;
        else
            v247 = i;
        end;
    end;

    local v248 = {};

    for i, v in pairs(v226) do
        if typeof(i) == "string" and i ~= "" then
            local v249;

            if typeof(v) == "number" and (v == v and v ~= (1 / 0)) then
                v249 = v ~= (-1 / 0);
            else
                v249 = false;
            end;

            if v249 and (v > 0 and v234[i] == nil) then
                local math_floor_ret = math.floor(v);
                local bit32_band_ret = bit32.band(math_floor_ret, 15);

                if bit32_band_ret > 0 then
                    local v250 = u1.BitHas(bit32_band_ret, u1.STATE_STARRED);
                    local v251 = v228[i];
                    local v252 = (typeof(v251) ~= "number" or (v251 ~= v251 or (v251 == (1 / 0) or v251 == (-1 / 0)))) and 0 or v251;

                    if v250 then
                        v234[i] = u1.BitClear(bit32_band_ret, u1.STATE_DELETED);

                        if v252 > 0 then
                            v233[i] = math.floor(v252);
                        end;
                    elseif v229[i] == true then
                        v234[i] = bit32_band_ret;

                        if v252 > 0 then
                            v233[i] = math.floor(v252);
                        end;
                    elseif v252 > 0 and (v235 > 0 and v235 - v252 < u1.STATE_PRUNE_GRACE) then
                        v234[i] = bit32_band_ret;
                        v233[i] = math.floor(v252);
                        table.insert(v248, {
                            id = i,
                            ts = v252
                        });
                    end;
                end;
            end;
        end;
    end;

    local v253 = {
        v = 1,
        f = v234,
        k = v232,
        t = v233
    };

    if u2 < estimateJsonBytesInternal(v253, 0) and #v248 > 0 then
        table.sort(v248, function(p254: table, p255: table) -- Line: 1387
            if p254.ts == p255.ts then
                return p254.id < p255.id;
            end;

            return p254.ts < p255.ts;
        end);

        for _, v in ipairs(v248) do
            v234[v.id] = nil;
            v233[v.id] = nil;

            if estimateJsonBytesInternal(v253, 0) <= u2 then
                break;
            end;
        end;
    end;

    if u2 < estimateJsonBytesInternal(v253, 0) then
        for _, v in ipairs({ 420, 240, 140, 72 }) do
            local v256 = v;
            local v257 = false;

            for _, v2 in pairs(v232) do
                if v256 < #v2.body then
                    v2.body = string.sub(v2.body, 1, v256 - 3) .. "...";
                    v257 = true;
                end;
            end;

            if v257 and estimateJsonBytesInternal(v253, 0) <= u2 then
                break;
            end;
        end;
    end;

    if u2 < estimateJsonBytesInternal(v253, 0) then
        local v258 = {};

        for i, v in pairs(v232) do
            local v259 = {
                id = i,
                snap = v
            };
            local v260 = v233[i] or (v.starredAt or v.createdAt);
            v259.sortAt = (typeof(v260) ~= "number" or (v260 ~= v260 or (v260 == (1 / 0) or v260 == (-1 / 0)))) and 0 or v260;
            table.insert(v258, v259);
        end;

        table.sort(v258, function(p261: table, p262: table) -- Line: 1425
            if p261.sortAt == p262.sortAt then
                return p261.id < p262.id;
            end;

            return p261.sortAt < p262.sortAt;
        end);

        for _, v in ipairs(v258) do
            v232[v.id] = nil;

            if v229[v.id] == true then
                if v234[v.id] ~= nil then
                    v234[v.id] = u1.BitClear(v234[v.id], u1.STATE_STARRED);
                end;
            else
                v234[v.id] = nil;
                v233[v.id] = nil;
            end;

            if estimateJsonBytesInternal(v253, 0) <= u2 then
                break;
            end;
        end;
    end;

    return v253;
end;

return table.freeze(u1);