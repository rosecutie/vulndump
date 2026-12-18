-- Decompiled with Potassium's decompiler.

local v1 = {};
local v2;

if ({
    [103231427612425] = true
})[game.PlaceId] == true then
    v2 = game.GameId ~= 10774900720;
else
    v2 = false;
end;

v1.BETA = v2;
v1.NUMBER = v1.BETA and "2.4.0" or "2.4";
v1.LABEL = v1.BETA and "v2.4 - Beta" or "v" .. v1.NUMBER;

return table.freeze(v1);