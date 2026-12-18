-- Decompiled with Potassium's decompiler.

local v1, v2 = require(script.Parent.GameVersion).NUMBER:match("^(%d+)%.(%d+)");
local v3 = tonumber(v1) or 0;
local v4 = tonumber(v2) or 0;
local table_freeze = table.freeze;
local v5 = {};
local v6 = game:GetService("RunService"):IsStudio();

if not v6 then
    if v3 > 2 then
        v6 = true;
    elseif v3 == 2 then
        v6 = v4 >= 5;
    else
        v6 = false;
    end;
end;

v5.Enabled = v6;

return table_freeze(v5);