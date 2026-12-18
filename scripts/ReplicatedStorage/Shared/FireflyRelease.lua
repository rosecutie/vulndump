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
        v6 = v4 >= 7;
    else
        v6 = false;
    end;
end;

v5.Enabled = v6;
local v7;

if v3 == 2 then
    v7 = v4 == 7;
else
    v7 = false;
end;

v5.Season = v7;
v5.Milestones = table.freeze({ 10, 50, 150 });

return table_freeze(v5);