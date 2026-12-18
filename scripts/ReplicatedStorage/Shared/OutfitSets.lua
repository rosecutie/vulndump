-- Decompiled with Potassium's decompiler.

local u1 = {
    ATTRIBUTE = "OutfitSets",
    MAX = 6,
    SLOTS = table.freeze({ "HatId", "HairId", "FaceItemId", "ChestId", "ShirtId", "BackId", "HandId", "PantsId", "FeetId", "AncesId" }),
    LABELS = table.freeze({
        HatId = "Hat",
        HairId = "Hair",
        FaceItemId = "Face",
        ChestId = "Neck",
        ShirtId = "Shirt",
        BackId = "Back",
        HandId = "Hand",
        PantsId = "Pants",
        FeetId = "Feet",
        AncesId = "Artifact"
    })
};

local function validId(p2: number?) -- Line: 24
    local v3;

    if p2 == nil or (p2 <= 0 or p2 > 65535) then
        v3 = false;
    else
        v3 = p2 % 1 == 0;
    end;

    return v3;
end;

function u1.Parse(p4) -- Line: 28
    -- upvalues: u1 (copy)
    local v5 = {};

    if typeof(p4) ~= "string" or #p4 > 2000 then
        return v5;
    end;

    for i, v in string.gmatch(p4, "(%d+)=([%d%.]+)") do
        local v6 = tonumber(i);

        if v6 and (v6 >= 1 and (v6 <= u1.MAX and v6 % 1 == 0)) then
            local v7 = 0;
            local v8 = {};
            local v9 = false;

            for i2 in string.gmatch(v, "%d+") do
                v7 = v7 + 1;
                local v10 = u1.SLOTS[v7];

                if not v10 then
                    break;
                end;

                local v11 = tonumber(i2);
                local v12;

                if v11 == nil or (v11 <= 0 or v11 > 65535) then
                    v12 = false;
                else
                    v12 = v11 % 1 == 0;
                end;

                if v12 then
                    v8[v10] = v11;
                    v9 = true;
                end;
            end;

            if v9 then
                v5[v6] = v8;
            end;
        end;
    end;

    return v5;
end;

function u1.Format(p13: table) -- Line: 53
    -- upvalues: u1 (copy)
    local v14 = {};

    for i = 1, u1.MAX do
        local v15 = p13[i];
        local v16;

        if v15 then
            local table_create_ret = table.create(#u1.SLOTS);
            v16 = i;
            local v17 = false;

            for i2, v in ipairs(u1.SLOTS) do
                local v18 = v15[v];
                local v19;

                if v18 == nil or (v18 <= 0 or v18 > 65535) then
                    v19 = false;
                else
                    v19 = v18 % 1 == 0;
                end;

                if v19 then
                    table_create_ret[i2] = tostring(v18);
                    v17 = true;
                else
                    table_create_ret[i2] = "0";
                end;
            end;

            if v17 then
                table.insert(v14, string.format("%d=%s", v16, table.concat(table_create_ret, ".")));
            end;
        else
            v16 = i;
        end;
    end;

    if #v14 > 0 then
        return table.concat(v14, ";");
    end;

    return nil;
end;

function u1.Count(p20: table?) -- Line: 75
    -- upvalues: u1 (copy)
    local v21 = 0;

    if p20 then
        for _, v in ipairs(u1.SLOTS) do
            local v22 = p20[v];
            local v23;

            if v22 == nil or (v22 <= 0 or v22 > 65535) then
                v23 = false;
            else
                v23 = v22 % 1 == 0;
            end;

            if v23 then
                v21 = v21 + 1;
            end;
        end;
    end;

    return v21;
end;

function u1.Worn(p24: userdata?) -- Line: 86
    -- upvalues: u1 (copy)
    if not p24 then
        return nil;
    end;

    local v25 = {};
    local v26 = false;

    for _, v in ipairs(u1.SLOTS) do
        local Attribute = p24:GetAttribute(v);

        if typeof(Attribute) == "number" then
            local v27;

            if Attribute == nil or (Attribute <= 0 or Attribute > 65535) then
                v27 = false;
            else
                v27 = Attribute % 1 == 0;
            end;

            if v27 then
                v25[v] = Attribute;
                v26 = true;
            end;
        end;
    end;

    if v26 then
        return v25;
    end;

    return nil;
end;

function u1.Matches(p28: table?, p29: userdata?) -- Line: 101
    -- upvalues: u1 (copy)
    if not (p28 and p29) then
        return false;
    end;

    for _, v in ipairs(u1.SLOTS) do
        local Attribute = p29:GetAttribute(v);
        local v30;

        if typeof(Attribute) == "number" then
            local v31;

            if Attribute == nil or (Attribute <= 0 or Attribute > 65535) then
                v31 = false;
            else
                v31 = Attribute % 1 == 0;
            end;

            v30 = not v31 and 0 or Attribute;
        else
            v30 = 0;
        end;

        if v30 ~= (p28[v] or 0) then
            return false;
        end;
    end;

    return true;
end;

return table.freeze(u1);