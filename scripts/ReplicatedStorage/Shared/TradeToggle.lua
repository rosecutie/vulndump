-- Decompiled with Potassium's decompiler.

local v1 = {};
local SettingsLimit = require(script.Parent.SettingsLimit);

local function strip(p2: string) -- Line: 17
    local v3 = {};

    for i in string.gmatch(p2, "[^;]+") do
        if string.match(i, "^(%w+)=") ~= "nt" then
            table.insert(v3, i);
        end;
    end;

    return table.concat(v3, ";");
end;

local function hasDisabled(p4) -- Line: 25
    local v5;

    if typeof(p4) == "string" then
        v5 = string.find(";" .. p4 .. ";", ";nt=1;", 1, true) ~= nil;
    else
        v5 = false;
    end;

    return v5;
end;

local function withDisabled(p6: string, p7: boolean) -- Line: 29
    -- upvalues: strip (copy), SettingsLimit (copy)
    local v8 = strip(p6);

    if not p7 then
        return v8;
    end;

    local v9 = "nt" .. "=1" .. (v8 == "" and "" or ";" .. v8);

    while true do
        local v10 = SettingsLimit < #v9 and string.match(v9, "^(.*);[^;]*$");

        if not v10 then
            break;
        end;

        v9 = v10;
    end;

    return v9;
end;

function v1.IsDisabled(p11: userdata) -- Line: 42
    local Attribute = p11:GetAttribute("ClientSettings");
    local v12;

    if typeof(Attribute) == "string" then
        v12 = string.find(";" .. Attribute .. ";", ";nt=1;", 1, true) ~= nil;
    else
        v12 = false;
    end;

    return v12;
end;

function v1.Set(p13: userdata, p14: boolean) -- Line: 47
    -- upvalues: withDisabled (copy)
    local Attribute = p13:GetAttribute("ClientSettings");
    local v15 = withDisabled(typeof(Attribute) ~= "string" and "" or Attribute, p14);

    if v15 ~= Attribute then
        p13:SetAttribute("ClientSettings", v15);
    end;
end;

function v1.Merge(p16: any, p17: string) -- Line: 54
    -- upvalues: withDisabled (copy)
    local v18;

    if typeof(p16) == "string" then
        v18 = string.find(";" .. p16 .. ";", ";nt=1;", 1, true) ~= nil;
    else
        v18 = false;
    end;

    return withDisabled(p17, v18);
end;

return table.freeze(v1);