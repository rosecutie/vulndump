-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};
local u4 = nil;

function v1.SetBoxer(p5: function) -- Line: 26
    -- upvalues: u4 (ref)
    u4 = p5;
end;

function v1.Get(p6) -- Line: 31
    -- upvalues: u2 (copy), u4 (ref)
    local v7 = u2[p6];

    if v7 and (u4 and not v7:IsA("Frame")) then
        return u4(p6);
    end;

    return v7;
end;

function v1.Set(p8: any, p9: userdata?) -- Line: 37
    -- upvalues: u2 (copy)
    u2[p8] = p9;
end;

function v1.Reset() -- Line: 42
    -- upvalues: u2 (copy)
    table.clear(u2);
end;

function v1.OnBuilt(u10: function) -- Line: 48
    -- upvalues: u3 (copy)
    table.insert(u3, u10);

    return function() -- Line: 50
        -- upvalues: u3 (ref), u10 (copy)
        local table_find_ret = table.find(u3, u10);

        if table_find_ret then
            table.remove(u3, table_find_ret);
        end;
    end;
end;

local u11 = {};
local u12 = {};

function v1.OnHiddenChanged(u13: function) -- Line: 63
    -- upvalues: u12 (copy)
    table.insert(u12, u13);

    return function() -- Line: 65
        -- upvalues: u12 (ref), u13 (copy)
        local table_find_ret = table.find(u12, u13);

        if table_find_ret then
            table.remove(u12, table_find_ret);
        end;
    end;
end;

function v1.SetHidden(p14: any, p15: boolean) -- Line: 71
    -- upvalues: u11 (copy), u12 (copy)
    if u11[p14] == true == p15 then
        return;
    end;

    u11[p14] = p15 and true or nil;

    for _, v in ipairs(table.clone(u12)) do
        local success, result = pcall(v, p14, p15);

        if not success then
            warn("TileSprites.OnHiddenChanged:", result);
        end;
    end;
end;

function v1.IsHidden(p16) -- Line: 80
    -- upvalues: u11 (copy)
    return u11[p16] == true;
end;

function v1.NotifyBuilt(p17) -- Line: 84
    -- upvalues: u3 (copy)
    for _, v in ipairs(u3) do
        local success, result = pcall(v, p17);

        if not success then
            warn("TileSprites.OnBuilt:", result);
        end;
    end;
end;

return v1;