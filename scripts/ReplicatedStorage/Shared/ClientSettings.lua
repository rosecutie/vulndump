-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local u2 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
local u3 = {
    d = {
        kind = "percent",
        always = true,
        default = u2 and 0.2 or 1
    },
    b = {
        kind = "flag",
        always = true,
        default = u2
    },
    f = {
        kind = "flag",
        default = false,
        always = true
    },
    sh = {
        kind = "flag",
        default = false
    },
    a = {
        kind = "flag",
        default = true
    },
    m = {
        kind = "percent",
        default = 1
    },
    s = {
        kind = "percent",
        default = 1
    },
    bg = {
        kind = "flag",
        default = false
    },
    vh = {
        kind = "flag",
        default = true
    },
    vv = {
        kind = "percent",
        default = 0.5
    },
    pt = {
        kind = "flag",
        default = false
    },
    tb = {
        kind = "percent",
        default = 0.5
    },
    k = {
        kind = "text",
        default = ""
    },
    du = {
        kind = "percent",
        default = 0.5
    },
    ln = {
        kind = "flag",
        default = false
    },
    ht = {
        kind = "flag",
        default = false
    },
    bh = {
        kind = "flag",
        default = false
    },
    ko = {
        kind = "flag",
        default = true
    },
    cp = {
        kind = "text",
        default = ""
    },
    cw = {
        kind = "percent",
        default = 0
    },
    ch = {
        kind = "percent",
        default = 0
    },
    cs = {
        kind = "percent",
        default = 0.5
    },
    cb = {
        kind = "percent",
        default = 0.5
    },
    tl = {
        kind = "text",
        default = ""
    },
    hc = {
        kind = "text",
        default = ""
    },
    hp = {
        kind = "text",
        default = ""
    },
    hl = {
        kind = "text",
        default = ""
    },
    sc = {
        kind = "flag",
        default = false
    },
    hh = {
        kind = "flag",
        default = false
    },
    ct = {
        kind = "flag",
        default = false
    },
    sq = {
        kind = "flag",
        default = false
    },
    st = {
        kind = "text",
        default = ""
    },
    bs = {
        kind = "text",
        default = "classic"
    },
    sbs = {
        kind = "text",
        default = "classic"
    },
    rfx = {
        kind = "text",
        default = "classic"
    },
    au = {
        kind = "text",
        default = "none"
    },
    dt = {
        kind = "flag",
        default = false
    },
    hsb = {
        kind = "flag",
        default = false
    },
    hdn = {
        kind = "text",
        default = "auto"
    },
    pac = {
        kind = "flag",
        default = false
    },
    crd = {
        kind = "text",
        default = "auto"
    }
};
u1.MAX_LENGTH = require(script.Parent.SettingsLimit) - 10;
local u4 = {};
local u5 = { "d", "b", "f", "bs", "sbs", "rfx", "au", "a", "m", "s", "bg", "vh", "vv", "pt", "tb", "k", "ln", "ht", "cp", "cw", "ch", "cs", "cb", "tl", "sc", "hh", "ct", "sh", "sq", "st", "bh", "ko", "dt", "hsb", "hdn", "pac", "crd", "hc", "hp", "hl" };

for i, v in pairs(u3) do
    u4[i] = v.default;
end;

local u6 = false;
local u7 = false;
local BindableEvent = Instance.new("BindableEvent");
u1.Changed = BindableEvent.Event;

function u1.Get(p8: string) -- Line: 104
    -- upvalues: u4 (copy)
    return u4[p8];
end;

function u1.Default(p9: string) -- Line: 108
    -- upvalues: u3 (copy)
    return u3[p9].default;
end;

function u1.HasChoice() -- Line: 113
    -- upvalues: u6 (ref), u7 (ref)
    return u6 or u7;
end;

local function encodeValue(p10: table, p11: any) -- Line: 117
    if p10.kind ~= "percent" then
        return p10.kind == "flag" and (p11 and "1" or "0") or p11;
    end;

    local math_round_ret = math.round(p11 * 100);

    return tostring(math_round_ret);
end;

local function encode() -- Line: 125
    -- upvalues: u5 (copy), u3 (copy), u4 (copy), u1 (copy)
    local v12 = 0;
    local v13 = {};

    for _, v in ipairs(u5) do
        local v14 = u3[v];
        local v15 = u4[v];
        local v16;

        if v14.kind == "percent" then
            local math_round_ret = math.round(v15 * 100);
            v16 = tostring(math_round_ret);
        else
            v16 = v14.kind == "flag" and (v15 and "1" or "0") or v15;
        end;

        local v17, v18;

        if v14.always then
            v17 = v .. "=" .. v16;
            v18 = #v17 + (v12 > 0 and 1 or 0);

            if v12 + v18 <= u1.MAX_LENGTH then
                table.insert(v13, v17);
                v12 = v12 + v18;
            end;
        else
            local default = v14.default;
            local v19;

            if v14.kind == "percent" then
                local math_round_ret = math.round(default * 100);
                v19 = tostring(math_round_ret);
            else
                v19 = v14.kind == "flag" and (default and "1" or "0") or default;
            end;

            if v16 ~= v19 then
                v17 = v .. "=" .. v16;
                v18 = #v17 + (v12 > 0 and 1 or 0);

                if v12 + v18 <= u1.MAX_LENGTH then
                    table.insert(v13, v17);
                    v12 = v12 + v18;
                end;
            end;
        end;
    end;

    return table.concat(v13, ";");
end;

local function parse(p20: table, p21: string) -- Line: 143
    -- upvalues: u1 (copy)
    if p20.kind == "percent" then
        local v22 = tonumber(p21);

        if v22 then
            return math.clamp(v22 / 100, 0, 1);
        end;

        return nil;
    end;

    if p20.kind ~= "flag" then
        if #p21 <= u1.MAX_LENGTH and p21:match("^[%w_%.,]*$") then
            return p21;
        end;

        return nil;
    end;

    if p21 == "1" then
        return true;
    end;

    if p21 == "0" then
        return false;
    end;

    return nil;
end;

local function decode(p23) -- Line: 154
    -- upvalues: u3 (copy), parse (copy), u4 (copy)
    if typeof(p23) ~= "string" then
        return false;
    end;

    local v24 = {};
    local v25 = false;

    for i in p23:gmatch("[^;]+") do
        local v26, v27 = i:match("^(%w+)=(.*)$");
        local v28;

        if v26 then
            v28 = u3[v26];
        else
            v28 = v26;
        end;

        if v28 then
            v28 = parse(v28, v27);
        end;

        if v26 and v28 ~= nil then
            v24[v26] = v28;
            v25 = true;
        end;
    end;

    if not v25 then
        return false;
    end;

    for i, v in pairs(u3) do
        local v29 = v24[i];

        if v29 == nil then
            v29 = v.default;
        end;

        u4[i] = v29;
    end;

    return true;
end;

local u30 = 0;
local u31 = nil;

local function scheduleSave() -- Line: 177
    -- upvalues: u30 (ref), u31 (ref), ReplicatedStorage (copy), encode (copy)
    u30 = u30 + 1;
    local u32 = u30;
    task.delay(1.5, function() -- Line: 180
        -- upvalues: u32 (copy), u30 (ref), u31 (ref), ReplicatedStorage (ref), encode (ref)
        if u32 ~= u30 then
            return;
        end;

        if not u31 then
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:WaitForChild("SaveClientSettings", 10);
            end;

            if Events and Events:IsA("RemoteEvent") then
                u31 = Events;
            end;
        end;

        if u31 then
            u31:FireServer(encode());
        end;
    end);
end;

function u1.Set(p33: string, p34: any) -- Line: 191
    -- upvalues: u3 (copy), u1 (copy), u4 (copy), u6 (ref), BindableEvent (copy), u30 (ref), u31 (ref), ReplicatedStorage (copy), encode (copy)
    local v35 = u3[p33];

    if not v35 then
        return;
    end;

    if v35.kind == "percent" then
        if typeof(p34) ~= "number" then
            return;
        end;

        p34 = math.clamp(p34, 0, 1);
    elseif v35.kind == "flag" then
        if typeof(p34) ~= "boolean" then
            return;
        end;
    elseif typeof(p34) ~= "string" or (#p34 > u1.MAX_LENGTH or not p34:match("^[%w_%.,]*$")) then
        return;
    end;

    local v36;

    if v35.kind == "percent" then
        local math_round_ret = math.round(p34 * 100);
        v36 = tostring(math_round_ret);
    else
        v36 = v35.kind == "flag" and (p34 and "1" or "0") or p34;
    end;

    local v37 = u4[p33];
    local v38;

    if v35.kind == "percent" then
        local math_round_ret = math.round(v37 * 100);
        v38 = tostring(math_round_ret);
    else
        v38 = v35.kind == "flag" and (v37 and "1" or "0") or v37;
    end;

    if v36 == v38 then
        return;
    end;

    u4[p33] = p34;
    u6 = true;
    BindableEvent:Fire(p33);
    u30 = u30 + 1;
    local u39 = u30;
    task.delay(1.5, function() -- Line: 180
        -- upvalues: u39 (copy), u30 (ref), u31 (ref), ReplicatedStorage (ref), encode (ref)
        if u39 ~= u30 then
            return;
        end;

        if not u31 then
            local Events = ReplicatedStorage:FindFirstChild("Events");

            if Events then
                Events = Events:WaitForChild("SaveClientSettings", 10);
            end;

            if Events and Events:IsA("RemoteEvent") then
                u31 = Events;
            end;
        end;

        if u31 then
            u31:FireServer(encode());
        end;
    end);
end;

local function applyProfile() -- Line: 211
    -- upvalues: u6 (ref), encode (copy), decode (copy), LocalPlayer (copy), u7 (ref), BindableEvent (copy)
    if u6 then
        return;
    end;

    local v40 = encode();

    if decode(LocalPlayer:GetAttribute("ClientSettings")) then
        u7 = true;

        if encode() ~= v40 then
            BindableEvent:Fire(nil);
        end;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("ClientSettings"):Connect(applyProfile);

if not u6 then
    local v41 = encode();

    if decode(LocalPlayer:GetAttribute("ClientSettings")) then
        u7 = true;

        if encode() ~= v41 then
            BindableEvent:Fire(nil);
        end;
    end;
end;

local u42 = false;
local BindableEvent2 = Instance.new("BindableEvent");
u1.LowEndDefaultsApplied = BindableEvent2.Event;

function u1.AppliedLowEndDefaults() -- Line: 232
    -- upvalues: u42 (ref)
    return u42;
end;

local function applyPhoneDefaults() -- Line: 236
    -- upvalues: u2 (copy), u4 (copy), LocalPlayer (copy), u6 (ref), u7 (ref), u3 (copy), u1 (copy), u42 (ref), BindableEvent2 (copy)
    if not (u2 and (u4.ln ~= true and LocalPlayer:GetAttribute("InventoryReady") == true)) then
        return;
    end;

    local v43 = not u6;

    if v43 then
        v43 = not u7;

        if not v43 then
            local d = u3.d;
            local d2 = u4.d;
            local v44;

            if d.kind == "percent" then
                local math_round_ret = math.round(d2 * 100);
                v44 = tostring(math_round_ret);
            else
                v44 = d.kind == "flag" and (d2 and "1" or "0") or d2;
            end;

            local d3 = u3.d;
            local v45;

            if d3.kind == "percent" then
                v45 = tostring(60);
            else
                v45 = d3.kind == "flag" and "1" or 0.6;
            end;

            v43 = v44 == v45;
        end;
    end;

    if v43 then
        u1.Set("d", 0.2);
        u1.Set("b", true);
    end;

    u1.Set("ln", true);

    if v43 then
        u42 = true;
        BindableEvent2:Fire();
    end;
end;

if u2 then
    LocalPlayer:GetAttributeChangedSignal("InventoryReady"):Connect(applyPhoneDefaults);
    task.defer(applyPhoneDefaults);
end;

return u1;