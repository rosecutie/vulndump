-- Decompiled with Potassium's decompiler.

local ItemAtlas = require(script.Parent.ItemAtlas);
local Untradeable = require(script.Parent.Untradeable);
local u1 = {};
local u2 = {};
local u3 = nil;

local function sellsAtNightMarket(p4: number) -- Line: 29
    -- upvalues: u3 (ref)
    if u3 == nil then
        u3 = function(p5: number) -- Line: 31
            return false;
        end;

        if game:GetService("RunService"):IsServer() then
            local success, result = pcall(function() -- Line: 33
                return require(game:GetService("ServerScriptService").WorldEngine.NightMarketPool);
            end);

            if success and (result and typeof(result.Has) == "function") then
                u3 = result.Has;
            end;
        end;
    end;

    return u3(p4);
end;

function u1.Disabled(p6) -- Line: 43
    -- upvalues: u2 (copy), ItemAtlas (copy), Untradeable (copy), sellsAtNightMarket (copy)
    if typeof(p6) ~= "number" then
        return false;
    end;

    local v7 = u2[p6];

    if v7 ~= nil then
        return v7;
    end;

    local v8 = ItemAtlas[p6];
    local v9;

    if v8 and v8.kind == 19 then
        v9 = p6 - 1;
    else
        v9 = p6;
    end;

    local v10 = ItemAtlas[v9];
    local v11;

    if v10 and v10.kind ~= 19 then
        v11 = (v10.kind == 3 or ((v10.rarity or 999) >= 999 or v9 == 9508)) and true or (Untradeable.Is(v9, v10.itemCategory) or Untradeable.Is(v9 + 1));

        if v11 and (v10.kind ~= 3 and (v9 ~= 9508 and not (Untradeable.Is(v9, v10.itemCategory) or (Untradeable.Is(v9 + 1) or not sellsAtNightMarket(v9))))) then
            v11 = false;
        end;
    else
        v11 = false;
    end;

    u2[p6] = v11;

    return v11;
end;

function u1.IsDisabledSeed(p12) -- Line: 66
    -- upvalues: ItemAtlas (copy), u1 (copy)
    local v13;

    if typeof(p12) == "number" then
        v13 = ItemAtlas[p12];
    else
        v13 = nil;
    end;

    local v14;

    if v13 == nil or v13.kind ~= 19 then
        v14 = false;
    else
        v14 = u1.Disabled(p12);
    end;

    return v14;
end;

return u1;