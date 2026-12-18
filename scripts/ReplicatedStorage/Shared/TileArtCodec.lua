-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local AssetImages = require(ReplicatedStorage.Shared.AssetImages);
local ItemTint = require(ReplicatedStorage.Shared.ItemTint);
local WinterSeason = require(ReplicatedStorage.Shared.WinterSeason);
local u1 = { {
        key = "s",
        property = "Size",
        kind = "udim2"
    }, {
        key = "p",
        property = "Position",
        kind = "udim2"
    }, {
        key = "a",
        property = "AnchorPoint",
        kind = "vector2"
    }, {
        key = "z",
        property = "ZIndex",
        kind = "number"
    }, {
        key = "v",
        property = "Visible",
        kind = "boolean"
    }, {
        key = "R",
        property = "Rotation",
        kind = "number"
    }, {
        key = "bt",
        property = "BackgroundTransparency",
        kind = "number"
    }, {
        key = "bc",
        property = "BackgroundColor3",
        kind = "color"
    }, {
        key = "bs",
        property = "BorderSizePixel",
        kind = "number"
    }, {
        key = "cl",
        property = "ClipsDescendants",
        kind = "boolean"
    } };
local u2 = { {
        key = "i",
        property = "Image",
        kind = "image"
    }, {
        key = "o",
        property = "ImageRectOffset",
        kind = "vector2"
    }, {
        key = "r",
        property = "ImageRectSize",
        kind = "vector2"
    }, {
        key = "k",
        property = "ImageColor3",
        kind = "color"
    }, {
        key = "t",
        property = "ImageTransparency",
        kind = "number"
    }, {
        key = "m",
        property = "ResampleMode",
        kind = "enum"
    }, {
        key = "sc",
        property = "ScaleType",
        kind = "enum"
    } };

local function fieldsFor(p3: string) -- Line: 59
    -- upvalues: u1 (copy), u2 (copy)
    if p3 ~= "ImageLabel" then
        return u1;
    end;

    local table_clone_ret = table.clone(u1);

    for _, v in ipairs(u2) do
        table.insert(table_clone_ret, v);
    end;

    return table_clone_ret;
end;

local table_clone_ret = table.clone(u1);
local u4 = {};
local u5 = {
    I = "ImageLabel",
    F = "Frame"
};
local u6 = {
    ImageLabel = "I",
    Frame = "F"
};
local v7 = {};

for _, v in ipairs(u2) do
    table.insert(table_clone_ret, v);
end;

u4.ImageLabel = table_clone_ret;
u4.Frame = u1;
local u8 = {
    ImageLabel = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        ResampleMode = Enum.ResamplerMode.Pixelated,
        Size = UDim2.fromScale(1, 1)
    },
    Frame = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }
};
local u9 = AssetImages.List();
local u10 = {};

for i, v in ipairs(u9) do
    if not u10[v] then
        u10[v] = i;
    end;
end;

local function round(p11: number) -- Line: 87
    return math.round(p11 * 1000) / 1000;
end;

local function encodeValue(p12: string, p13: any) -- Line: 91
    if p12 == "udim2" then
        return {
            math.round(p13.X.Scale * 1000) / 1000,
            math.round(p13.X.Offset * 1000) / 1000,
            math.round(p13.Y.Scale * 1000) / 1000,
            math.round(p13.Y.Offset * 1000) / 1000
        };
    end;

    if p12 == "vector2" then
        return { math.round(p13.X * 1000) / 1000, math.round(p13.Y * 1000) / 1000 };
    end;

    if p12 == "color" then
        return p13:ToHex();
    end;

    if p12 == "boolean" then
        return p13 and 1 or 0;
    end;

    if p12 == "enum" then
        return p13.Name;
    end;

    if p12 ~= "image" then
        return math.round(p13 * 1000) / 1000;
    end;

    if string.sub(p13, 1, 13) == "rbxassetid://" then
        return string.sub(p13, 14);
    end;

    return p13;
end;

local u14 = {
    ResampleMode = Enum.ResamplerMode,
    ScaleType = Enum.ScaleType
};

local function decodeValue(p15: string, p16: string, p17: any) -- Line: 112
    -- upvalues: u14 (copy)
    if p15 == "udim2" then
        return UDim2.new(p17[1], p17[2], p17[3], p17[4]);
    end;

    if p15 == "vector2" then
        return Vector2.new(p17[1], p17[2]);
    end;

    if p15 == "color" then
        return Color3.fromHex(p17);
    end;

    if p15 == "boolean" then
        return p17 == 1;
    end;

    if p15 == "enum" then
        return u14[p16][p17];
    end;

    if p15 ~= "image" then
        return p17;
    end;

    local v18 = tostring(p17);

    if string.match(v18, "^%d+$") then
        return "rbxassetid://" .. v18;
    end;

    return v18;
end;

local u19 = {};

local function baselineOf(p20: string) -- Line: 132
    -- upvalues: u19 (copy), u8 (copy)
    local v21 = u19[p20];

    if not v21 then
        v21 = Instance.new(p20);

        for i, v in pairs(u8[p20] or {}) do
            v21[i] = v;
        end;

        u19[p20] = v21;
    end;

    return v21;
end;

local function encodeAttribute(p22) -- Line: 143
    local v23 = typeof(p22);

    if v23 == "Vector2" then
        return {
            v2 = { math.round(p22.X * 1000) / 1000, math.round(p22.Y * 1000) / 1000 }
        };
    end;

    if v23 == "Color3" then
        return {
            c3 = p22:ToHex()
        };
    end;

    if v23 == "number" or (v23 == "string" or v23 == "boolean") then
        return p22;
    end;

    return nil;
end;

local function decodeAttribute(p24) -- Line: 151
    if typeof(p24) ~= "table" then
        return p24;
    end;

    if p24.v2 then
        return Vector2.new(p24.v2[1], p24.v2[2]);
    end;

    if p24.c3 then
        return Color3.fromHex(p24.c3);
    end;

    return nil;
end;

local function encodeNode(p25: userdata) -- Line: 160
    -- upvalues: u6 (copy), baselineOf (copy), u4 (copy), u10 (copy), encodeValue (copy), encodeAttribute (copy), encodeNode (copy)
    local ClassName = p25.ClassName;
    local v26 = u6[ClassName];

    if not v26 then
        return nil;
    end;

    local v27 = {};

    if v26 ~= "I" then
        v27.c = v26;
    end;

    if p25.Name ~= ClassName then
        v27.n = p25.Name;
    end;

    local v28 = baselineOf(ClassName);

    for _, v in ipairs(u4[ClassName]) do
        local v29 = p25[v.property];

        if v29 ~= v28[v.property] then
            local v30;

            if v.kind == "image" then
                v30 = u10[v29];
            else
                v30 = nil;
            end;

            if v30 then
                v27.j = v30;
            else
                v27[v.key] = encodeValue(v.kind, v29);
            end;
        end;
    end;

    local Attributes = p25:GetAttributes();

    if next(Attributes) ~= nil then
        local v31 = {};

        for i, v in pairs(Attributes) do
            local v32 = encodeAttribute(v);

            if v32 ~= nil then
                v31[i] = v32;
            end;
        end;

        if next(v31) ~= nil then
            v27.at = v31;
        end;
    end;

    local v33 = {};

    for _, child in ipairs(p25:GetChildren()) do
        local v34 = encodeNode(child);

        if v34 then
            table.insert(v33, v34);
        end;
    end;

    if #v33 > 0 then
        v27.ch = v33;
    end;

    return v27;
end;

function v7.Encode(p35: userdata) -- Line: 198
    -- upvalues: encodeNode (copy), HttpService (copy)
    local v36 = {};

    for _, child in ipairs(p35:GetChildren()) do
        local v37 = encodeNode(child);

        if v37 then
            table.insert(v36, v37);
        end;
    end;

    return #v36 == 0 and "" or HttpService:JSONEncode(v36);
end;

local function newCache(p38: function?) -- Line: 215
    return {
        count = 0,
        young = {},
        old = {},
        onDrop = p38
    };
end;

local function cachePut(p39: table, p40: string, p41: any) -- Line: 219
    if p39.count >= 3000 then
        local old = p39.old;
        p39.old = p39.young;
        p39.young = {};
        p39.count = 0;

        if p39.onDrop then
            p39.onDrop(old);
        end;
    end;

    p39.young[p40] = p41;
    p39.count = p39.count + 1;
end;

local function cacheGet(p42: table, p43: string) -- Line: 229
    -- upvalues: cachePut (copy)
    local v44 = p42.young[p43];

    if v44 ~= nil then
        return v44;
    end;

    local v45 = p42.old[p43];

    if v45 ~= nil then
        p42.old[p43] = nil;
        cachePut(p42, p43, v45);
    end;

    return v45;
end;

local u46 = newCache();
local u47 = RunService:IsClient();
local u48 = u10[AssetImages.Get(WinterSeason.DIRT_SHEET)];
local u49 = u10[AssetImages.Get(WinterSeason.DIRT_WINTER)];

local function winterize(p50: table) -- Line: 247
    -- upvalues: u48 (copy), AssetImages (copy), WinterSeason (copy), u49 (copy), winterize (copy)
    for _, v in ipairs(p50) do
        local o = v.o;
        local v51;

        if v.j == u48 then
            v51 = true;
        elseif v.i == nil then
            v51 = false;
        else
            local v52 = tostring(v.i);

            if string.match(v52, "^%d+$") then
                v52 = "rbxassetid://" .. v52;
            end;

            v51 = v52 == AssetImages.Get(WinterSeason.DIRT_SHEET);
        end;

        local v53 = v51 and typeof(o) == "table" and WinterSeason.DirtOffset(Vector2.new(o[1], o[2]));

        if v53 then
            v.j = u49;
            v.i = nil;
            v.o = { v53.X, v53.Y };
        end;

        if typeof(v.ch) == "table" then
            winterize(v.ch);
        end;
    end;
end;

local function nodesOf(p54: string) -- Line: 264
    -- upvalues: u46 (copy), cachePut (copy), HttpService (copy), u47 (copy), u48 (copy), u49 (copy), WinterSeason (copy), winterize (copy)
    local v55 = u46;
    local v56 = v55.young[p54];

    if v56 == nil then
        v56 = v55.old[p54];

        if v56 ~= nil then
            v55.old[p54] = nil;
            cachePut(v55, p54, v56);
        end;
    end;

    if v56 then
        return v56;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p54);
    local v57 = (not success or typeof(result) ~= "table") and {} or result;

    if u47 and (u48 and (u49 and WinterSeason.IsOn())) then
        winterize(v57);
    end;

    cachePut(u46, p54, v57);

    return v57;
end;

local function imageOf(p58: table) -- Line: 274
    -- upvalues: u9 (copy), decodeValue (copy)
    local j = p58.j;

    if typeof(j) == "number" then
        return u9[j];
    end;

    if p58.i == nil then
        return nil;
    end;

    return decodeValue("image", "Image", p58.i);
end;

local function makeNode(p59: table) -- Line: 281
    -- upvalues: u5 (copy), baselineOf (copy), u4 (copy), u9 (copy), decodeValue (copy), makeNode (copy)
    local v60 = u5[p59.c or "I"];

    if not v60 then
        return nil;
    end;

    local u61 = baselineOf(v60):Clone();
    u61.Name = p59.n or v60;

    for _, v in ipairs(u4[v60]) do
        local u62;

        if v.kind == "image" then
            local j = p59.j;

            if typeof(j) == "number" then
                u62 = u9[j];
            elseif p59.i == nil then
                u62 = nil;
            else
                u62 = tostring(p59.i);

                if string.match(u62, "^%d+$") then
                    u62 = "rbxassetid://" .. u62;
                end;
            end;
        else
            u62 = p59[v.key];
        end;

        if u62 ~= nil then
            pcall(function() -- Line: 289
                -- upvalues: u61 (copy), v (copy), u62 (copy), decodeValue (ref)
                local property = v.property;
                local v63;

                if v.kind == "image" then
                    v63 = u62;
                else
                    v63 = decodeValue(v.kind, v.property, u62);
                end;

                u61[property] = v63;
            end);
        end;
    end;

    if p59.at then
        for i, v in pairs(p59.at) do
            local v64;

            if typeof(v) == "table" then
                if v.v2 then
                    v64 = Vector2.new(v.v2[1], v.v2[2]);
                elseif v.c3 then
                    v64 = Color3.fromHex(v.c3);
                else
                    v64 = nil;
                end;
            else
                v64 = v;
            end;

            if v64 ~= nil then
                u61:SetAttribute(i, v64);
            end;
        end;
    end;

    if p59.ch then
        for _, v in ipairs(p59.ch) do
            local v65 = makeNode(v);

            if v65 then
                v65.Parent = u61;
            end;
        end;
    end;

    return u61;
end;

local u66 = {};
local u68 = newCache(function(p67) -- Line: 315
    -- upvalues: u66 (copy)
    for _, v in pairs(p67) do
        table.insert(u66, v);
    end;
end);

local function templatesOf(p69: string) -- Line: 318
    -- upvalues: u68 (copy), cachePut (copy), u66 (copy), nodesOf (copy), makeNode (copy)
    local v70 = u68;
    local v71 = v70.young[p69];

    if v71 == nil then
        v71 = v70.old[p69];

        if v71 ~= nil then
            v70.old[p69] = nil;
            cachePut(v70, p69, v71);
        end;
    end;

    if v71 then
        return v71;
    end;

    for i = 1, math.min(#u66, 8) do
        local _ = i;

        for _, v in ipairs((table.remove(u66))) do
            v:Destroy();
        end;
    end;

    local v72 = {};

    for _, v in ipairs((nodesOf(p69))) do
        local v73 = makeNode(v);

        if v73 then
            table.insert(v72, v73);
        end;
    end;

    cachePut(u68, p69, v72);

    return v72;
end;

function v7.Build(p74: string, p75: userdata?) -- Line: 334
    -- upvalues: templatesOf (copy), u47 (copy), ItemTint (copy)
    local v76 = {};

    if p74 == "" then
        return v76;
    end;

    for _, v in ipairs((templatesOf(p74))) do
        local v77 = v:Clone();
        v77.Parent = p75;

        if u47 then
            ItemTint.RegisterSubtree(v77);
        end;

        table.insert(v76, v77);
    end;

    return v76;
end;

local u78 = newCache();

function v7.Plain(p79: string) -- Line: 349
    -- upvalues: u78 (copy), cachePut (copy), nodesOf (copy)
    local v80 = u78;
    local v81 = v80.young[p79];

    if v81 == nil then
        v81 = v80.old[p79];

        if v81 ~= nil then
            v80.old[p79] = nil;
            cachePut(v80, p79, v81);
        end;
    end;

    if v81 ~= nil then
        return v81;
    end;

    local v82 = nodesOf(p79);
    local v83 = v82[1];
    local v84;

    if #v82 == 1 and (v83.c == nil and (v83.ch == nil and (v83.s == nil and (v83.p == nil and (v83.a == nil and (v83.R == nil and v83.v == nil)))))) then
        v84 = v83.z == nil;
    else
        v84 = false;
    end;

    cachePut(u78, p79, v84);

    return v84;
end;

function v7.Apply(p85: string, u86: userdata) -- Line: 363
    -- upvalues: nodesOf (copy), baselineOf (copy), u4 (copy), u9 (copy), decodeValue (copy), u47 (copy), ItemTint (copy)
    local v87 = nodesOf(p85)[1] or {};
    local v88 = baselineOf("ImageLabel");

    for _, v in ipairs(u4.ImageLabel) do
        local property = v.property;

        if property ~= "Size" and (property ~= "Position" and (property ~= "ZIndex" and property ~= "Visible")) then
            local u89;

            if v.kind == "image" then
                local j = v87.j;

                if typeof(j) == "number" then
                    u89 = u9[j];
                elseif v87.i == nil then
                    u89 = nil;
                else
                    u89 = tostring(v87.i);

                    if string.match(u89, "^%d+$") then
                        u89 = "rbxassetid://" .. u89;
                    end;
                end;
            else
                u89 = v87[v.key];
            end;

            if u89 == nil then
                u89 = v88[property];
            elseif v.kind ~= "image" then
                u89 = decodeValue(v.kind, property, u89);
            end;

            pcall(function() -- Line: 372
                -- upvalues: u86 (copy), property (copy), u89 (copy)
                if u86[property] ~= u89 then
                    u86[property] = u89;
                end;
            end);
        end;
    end;

    for i in pairs(u86:GetAttributes()) do
        u86:SetAttribute(i, nil);
    end;

    if v87.at then
        for i, v in pairs(v87.at) do
            local v90;

            if typeof(v) == "table" then
                if v.v2 then
                    v90 = Vector2.new(v.v2[1], v.v2[2]);
                elseif v.c3 then
                    v90 = Color3.fromHex(v.c3);
                else
                    v90 = nil;
                end;
            else
                v90 = v;
            end;

            if v90 ~= nil then
                u86:SetAttribute(i, v90);
            end;
        end;
    end;

    if u47 then
        if u86:GetAttribute(ItemTint.ANIM_ATTR) ~= nil then
            ItemTint.RegisterSubtree(u86);

            return;
        end;

        ItemTint.ClearAnim(u86);
    end;
end;

function v7.Images(p91: string, u92: table) -- Line: 393
    -- upvalues: u9 (copy), nodesOf (copy)
    if p91 == "" then
        return;
    end;

    local function walk(p93: table) -- Line: 395
        -- upvalues: u9 (ref), u92 (copy), walk (copy)
        for _, v in ipairs(p93) do
            local j = v.j;
            local v94;

            if typeof(j) == "number" then
                v94 = u9[j];
            elseif v.i == nil then
                v94 = nil;
            else
                v94 = tostring(v.i);

                if string.match(v94, "^%d+$") then
                    v94 = "rbxassetid://" .. v94;
                end;
            end;

            if v94 then
                u92[v94] = true;
            end;

            if v.ch then
                walk(v.ch);
            end;
        end;
    end;

    walk((nodesOf(p91)));
end;

return v7;