-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTRIBUTE = "Favorites",
    MAX = 100
};

function u1.Parse(p2) -- Line: 13
    -- upvalues: u1 (copy)
    local v3 = {};

    if typeof(p2) ~= "string" then
        return v3;
    end;

    local v4 = 0;

    for i in string.gmatch(p2, "%d+") do
        local v5 = tonumber(i);

        if v5 and (v5 > 0 and not v3[v5]) then
            v3[v5] = true;
            v4 = v4 + 1;

            if u1.MAX <= v4 then
                break;
            end;
        end;
    end;

    return v3;
end;

function u1.Format(p6: table) -- Line: 28
    local v7 = {};

    for i in pairs(p6) do
        table.insert(v7, i);
    end;

    if #v7 == 0 then
        return nil;
    end;

    table.sort(v7);
    local v8 = {};

    for _, v in ipairs(v7) do
        local v9 = tostring(v);
        table.insert(v8, v9);
    end;

    return table.concat(v8, ",");
end;

function u1.Of(p10: userdata) -- Line: 38
    -- upvalues: u1 (copy)
    return u1.Parse(p10:GetAttribute(u1.ATTRIBUTE));
end;

function u1.Has(p11: userdata, p12: number) -- Line: 42
    -- upvalues: u1 (copy)
    return u1.Of(p11)[p12] == true;
end;

function u1.Toggle(p13: userdata, p14: number) -- Line: 47
    -- upvalues: u1 (copy)
    local v15 = u1.Of(p13);

    if v15[p14] then
        v15[p14] = nil;
    else
        local v16 = 0;

        for _ in pairs(v15) do
            v16 = v16 + 1;
        end;

        if u1.MAX <= v16 then
            return nil, string.format("You can star up to %d favorites. Unstar one first.", u1.MAX);
        end;

        v15[p14] = true;
    end;

    p13:SetAttribute(u1.ATTRIBUTE, u1.Format(v15));

    return v15[p14] == true, nil;
end;

return u1;