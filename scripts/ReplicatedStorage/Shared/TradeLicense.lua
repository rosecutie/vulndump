-- Decompiled with Potassium's decompiler.

local BannerBind = require(script.Parent.BannerBind);
local BannerConfig = require(script.Parent.BannerConfig);
local FishTrainingConfig = require(script.Parent.FishTrainingConfig);
local ItemAtlas = require(script.Parent.ItemAtlas);
local TileConfig = require(script.Parent.TileConfig);
local UpgradeItems = require(script.Parent.UpgradeItems);
local u1 = {
    DAYS = 3,
    PLAY_HOURS = 4
};
u1.PLAY_SECONDS = u1.PLAY_HOURS * 3600;
u1.SUSPECT_ATTRIBUTE = "AltSuspect";
u1.VEND_LOCKS = 20;
u1.VEND_UNIT_LOCKS = 10;
local u2 = {
    [242] = 1,
    [1796] = 100,
    [7188] = 10000
};
local u3 = {
    [242] = true,
    [1796] = true,
    [7188] = true,
    [12600] = true,
    [5638] = true,
    [9850] = true,
    [10266] = true,
    [6946] = true,
    [6948] = true,
    [6950] = true,
    [6952] = true,
    [6954] = true,
    [6016] = true,
    [6142] = true,
    [2072] = true
};

local function numAttr(p4: userdata, p5: string) -- Line: 60
    local Attribute = p4:GetAttribute(p5);

    return (typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute;
end;

function u1.LockValue(p6: number) -- Line: 65
    -- upvalues: u2 (copy)
    return u2[p6] or 0;
end;

function u1.IsValuable(p7: number) -- Line: 69
    -- upvalues: u3 (copy), BannerConfig (copy), FishTrainingConfig (copy), UpgradeItems (copy), ItemAtlas (copy), TileConfig (copy)
    if u3[p7] then
        return true;
    end;

    if BannerConfig.IsFiveStarItem(p7) or FishTrainingConfig.IsLimitedSerial(p7) then
        return true;
    end;

    if UpgradeItems.Find(p7) ~= nil then
        return true;
    end;

    local v8 = ItemAtlas[p7];
    local v9;

    if v8 == nil then
        v9 = false;
    else
        v9 = v8.kind == TileConfig.ActionType.MAGPLANT;
    end;

    return v9;
end;

local function paidOrPremium(p10: userdata) -- Line: 77
    local Attribute = p10:GetAttribute("RobuxSpent");

    return ((typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute) > 0 and true or p10.MembershipType == Enum.MembershipType.Premium;
end;

function u1.Suspected(p11: userdata) -- Line: 82
    -- upvalues: u1 (copy)
    return p11:GetAttribute(u1.SUSPECT_ATTRIBUTE) == true;
end;

local function lightBar(p12: userdata, p13: number) -- Line: 86
    -- upvalues: u1 (copy), BannerBind (copy)
    local Attribute = p12:GetAttribute("FirstJoin");
    local v14 = (typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute;
    local v15;

    if v14 > 0 then
        v15 = math.max(0, v14 + u1.DAYS * 86400 - p13);
    else
        v15 = u1.DAYS * 86400;
    end;

    local v16 = u1.PLAY_SECONDS - BannerBind.PlaySeconds(p12, p13);
    local math_max_ret = math.max(0, v16);
    local v17;

    if v14 > 0 and v15 == 0 then
        v17 = math_max_ret == 0;
    else
        v17 = false;
    end;

    return v17, v15, math_max_ret;
end;

function u1.Licensed(p18: userdata) -- Line: 95
    -- upvalues: u1 (copy), BannerBind (copy), lightBar (copy)
    if p18:GetAttribute("ProgressLoaded") ~= true then
        return false;
    end;

    if u1.Suspected(p18) then
        return BannerBind.Cleared(p18);
    end;

    local Attribute = p18:GetAttribute("RobuxSpent");

    return (((typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute) > 0 and true or p18.MembershipType == Enum.MembershipType.Premium) and true or (lightBar(p18, os.time()) and true or BannerBind.Cleared(p18));
end;

function u1.Blocks(p19: userdata, p20: number) -- Line: 104
    -- upvalues: u1 (copy)
    local v21 = u1.IsValuable(p20) and not u1.Licensed(p19);

    return v21;
end;

function u1.BlocksVendBuy(p22: userdata, p23: number, p24: number, p25: number, p26: number?) -- Line: 109
    -- upvalues: u1 (copy), u2 (copy)
    if p26 == nil or (p26 == p22.UserId or p25 <= 0) then
        return false;
    end;

    if p24 < u1.VEND_LOCKS or p24 / p25 < u1.VEND_UNIT_LOCKS then
        return false;
    end;

    if u1.IsValuable(p23) or u2[p23] then
        return false;
    end;

    return not u1.Licensed(p22);
end;

local function span(p27: number) -- Line: 116
    local math_ceil_ret = math.ceil(p27);
    local math_max_ret = math.max(0, math_ceil_ret);
    local v28 = math_max_ret // 86400;
    local v29 = math_max_ret % 86400 // 3600;
    local v30 = math_max_ret % 3600 // 60;

    if v28 > 0 then
        return string.format("%dd %dh", v28, v29);
    end;

    if v29 > 0 then
        return string.format("%dh %dm", v29, v30);
    end;

    return string.format("%dm", (math.max(1, v30)));
end;

function u1.Missing(p31: userdata) -- Line: 127
    -- upvalues: u1 (copy), BannerBind (copy), lightBar (copy), span (copy)
    if u1.Licensed(p31) then
        return nil;
    end;

    if p31:GetAttribute("ProgressLoaded") ~= true then
        return "your profile to load";
    end;

    if u1.Suspected(p31) then
        return BannerBind.Missing(p31);
    end;

    local _, v32, v33 = lightBar(p31, os.time());
    local v34 = {};

    if v32 > 0 then
        table.insert(v34, span(v32));
    end;

    if v33 > 0 then
        local v35 = span(v33) .. " more play";
        table.insert(v34, v35);
    end;

    if #v34 == 0 then
        return nil;
    end;

    if #v34 == 1 then
        return v34[1];
    end;

    return table.concat(v34, ", ", 1, #v34 - 1) .. " and " .. v34[#v34];
end;

function u1.Refusal(p36: userdata) -- Line: 141
    -- upvalues: u1 (copy)
    local v37 = u1.Missing(p36) or "a moment";

    if u1.Suspected(p36) then
        return "Your account was flagged as a possible alt, so it can\'t give away World Locks, 5★ items or machines yet. " .. "Your Trade License unlocks after " .. v37 .. ".";
    end;

    return "New accounts can\'t give away World Locks, 5★ items or machines yet. Your Trade License unlocks after " .. v37 .. " (or any Robux purchase / Premium).";
end;

return u1;