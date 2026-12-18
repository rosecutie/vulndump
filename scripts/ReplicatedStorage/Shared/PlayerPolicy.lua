-- Decompiled with Potassium's decompiler.

local u1 = {};
local table_freeze_ret = table.freeze({
    LOADED = "PolicyLoaded",
    PAID_RANDOM = "PaidRandomRestricted",
    PAID_TRADE = "PaidTradeRestricted",
    DISCORD = "DiscordAllowed",
    CHINA = "ChinaPolicy",
    ADS = "AdsAllowed"
});
u1.ATTR = table_freeze_ret;
u1.REASON_PAID_RANDOM = "Paid random items are not available for your account or region.";
u1.REASON_PAID_TRADE = "Trading paid items is not available for your account or region.";
u1.REASON_POLICY_LOADING = "Checking your account\'s regional policy. Please try again in a moment.";
u1.BONFIRE_BANNER_IDS = table.freeze({
    lunarium_160 = true,
    lunarium_1600 = true,
    special_token = true,
    galactic_token = true
});
u1.FAIL_CLOSED = table.freeze({
    loaded = false,
    paidRandomRestricted = true,
    paidTradeRestricted = true,
    discordAllowed = false,
    chinaPolicy = false,
    adsAllowed = false
});

local function freshFailClosed() -- Line: 53
    return {
        loaded = false,
        paidRandomRestricted = true,
        paidTradeRestricted = true,
        discordAllowed = false,
        chinaPolicy = false,
        adsAllowed = false
    };
end;

local function hasDiscord(p2) -- Line: 64
    if type(p2) ~= "table" then
        return false;
    end;

    for _, v in pairs(p2) do
        if type(v) == "string" and string.lower(v) == "discord" then
            return true;
        end;
    end;

    return false;
end;

function u1.Parse(p3) -- Line: 76
    -- upvalues: hasDiscord (copy)
    return type(p3) == "table" and {
        loaded = true,
        paidRandomRestricted = p3.ArePaidRandomItemsRestricted ~= false,
        paidTradeRestricted = p3.IsPaidItemTradingAllowed ~= true,
        discordAllowed = hasDiscord(p3.AllowedExternalLinkReferences),
        chinaPolicy = p3.IsSubjectToChinaPolicies == true,
        adsAllowed = p3.AreAdsAllowed == true
    } or {
        loaded = false,
        paidRandomRestricted = true,
        paidTradeRestricted = true,
        discordAllowed = false,
        chinaPolicy = false,
        adsAllowed = false
    };
end;

function u1.IsLoaded(p4: userdata?) -- Line: 90
    -- upvalues: table_freeze_ret (copy)
    local v5;

    if p4 == nil then
        v5 = false;
    else
        v5 = p4:GetAttribute(table_freeze_ret.LOADED) == true;
    end;

    return v5;
end;

function u1.IsPaidRandomRestricted(p6: userdata?) -- Line: 94
    -- upvalues: table_freeze_ret (copy)
    return (not p6 or p6:GetAttribute(table_freeze_ret.LOADED) ~= true) and true or p6:GetAttribute(table_freeze_ret.PAID_RANDOM) ~= false;
end;

function u1.IsPaidTradeRestricted(p7: userdata?) -- Line: 101
    -- upvalues: table_freeze_ret (copy)
    return (not p7 or p7:GetAttribute(table_freeze_ret.LOADED) ~= true) and true or p7:GetAttribute(table_freeze_ret.PAID_TRADE) ~= false;
end;

function u1.IsDiscordAllowed(p8: userdata?) -- Line: 108
    -- upvalues: table_freeze_ret (copy)
    if p8 and p8:GetAttribute(table_freeze_ret.LOADED) == true then
        return p8:GetAttribute(table_freeze_ret.DISCORD) == true;
    end;

    return false;
end;

function u1.IsChinaPolicy(p9: userdata?) -- Line: 115
    -- upvalues: table_freeze_ret (copy)
    local v10;

    if p9 == nil then
        v10 = false;
    else
        v10 = p9:GetAttribute(table_freeze_ret.CHINA) == true;
    end;

    return v10;
end;

function u1.AreAdsAllowed(p11: userdata?) -- Line: 119
    -- upvalues: table_freeze_ret (copy)
    local v12;

    if p11 == nil or p11:GetAttribute(table_freeze_ret.LOADED) ~= true then
        v12 = false;
    else
        v12 = p11:GetAttribute(table_freeze_ret.ADS) == true;
    end;

    return v12;
end;

function u1.PaidRandomBlockReason(p13: userdata?) -- Line: 125
    -- upvalues: u1 (copy)
    if not u1.IsPaidRandomRestricted(p13) then
        return nil;
    end;

    if u1.IsLoaded(p13) then
        return u1.REASON_PAID_RANDOM;
    end;

    return u1.REASON_POLICY_LOADING;
end;

function u1.PaidTradeBlockReason(p14: userdata?) -- Line: 134
    -- upvalues: u1 (copy)
    if not u1.IsPaidTradeRestricted(p14) then
        return nil;
    end;

    if u1.IsLoaded(p14) then
        return u1.REASON_PAID_TRADE;
    end;

    return u1.REASON_POLICY_LOADING;
end;

function u1.CanTradePaidItems(p15: userdata?, p16: userdata?) -- Line: 143
    -- upvalues: u1 (copy)
    local v17 = not u1.IsPaidTradeRestricted(p15) and not u1.IsPaidTradeRestricted(p16);

    return v17;
end;

function u1.TradeBlockReason(p18: userdata?, p19: userdata?) -- Line: 148
    -- upvalues: u1 (copy)
    if not u1.IsLoaded(p18) then
        return u1.REASON_POLICY_LOADING;
    end;

    if u1.IsPaidTradeRestricted(p18) then
        return u1.REASON_PAID_TRADE;
    end;

    if p19 ~= nil then
        if not u1.IsLoaded(p19) then
            return "Checking the other player\'s regional policy. Please try again in a moment.";
        end;

        if u1.IsPaidTradeRestricted(p19) then
            return "That player cannot trade paid items in their region.";
        end;
    end;

    return nil;
end;

function u1.IsBonfireBannerReward(p20: string) -- Line: 166
    -- upvalues: u1 (copy)
    local v21;

    if p20 == nil then
        v21 = false;
    else
        v21 = u1.BONFIRE_BANNER_IDS[p20] == true;
    end;

    return v21;
end;

return u1;