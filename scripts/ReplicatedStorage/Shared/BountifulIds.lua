-- Decompiled with Potassium's decompiler.

local u1 = {
    FERTILE_SOIL = 8772,
    FERTILE_SOIL_SEED = 8773
};

local function family(p2: number) -- Line: 16
    if p2 < 8622 or p2 > 8717 then
        return nil, 0;
    end;

    local v3 = (p2 - 8622) % 6;

    return p2 - v3, v3;
end;

function u1.IsBlock(p4: number) -- Line: 25
    local v5, v6;

    if p4 < 8622 or p4 > 8717 then
        v5 = nil;
        v6 = 0;
    else
        v6 = (p4 - 8622) % 6;
        v5 = p4 - v6;
    end;

    local v7;

    if v5 == nil then
        v7 = false;
    else
        v7 = v6 == 0;
    end;

    return v7;
end;

function u1.IsSeed(p8: number) -- Line: 30
    local v9, v10;

    if p8 < 8622 or p8 > 8717 then
        v9 = nil;
        v10 = 0;
    else
        v10 = (p8 - 8622) % 6;
        v9 = p8 - v10;
    end;

    local v11;

    if v9 == nil then
        v11 = false;
    else
        v11 = v10 == 1;
    end;

    return v11;
end;

function u1.IsRoots(p12: number) -- Line: 35
    local v13, v14;

    if p12 < 8622 or p12 > 8717 then
        v13 = nil;
        v14 = 0;
    else
        v14 = (p12 - 8622) % 6;
        v13 = p12 - v14;
    end;

    local v15;

    if v13 == nil then
        v15 = false;
    else
        v15 = v14 == 2;
    end;

    return v15;
end;

function u1.IsMatureRoots(p16: number) -- Line: 40
    local v17, v18;

    if p16 < 8622 or p16 > 8717 then
        v17 = nil;
        v18 = 0;
    else
        v18 = (p16 - 8622) % 6;
        v17 = p16 - v18;
    end;

    local v19;

    if v17 == nil then
        v19 = false;
    else
        v19 = v18 == 4;
    end;

    return v19;
end;

function u1.RootsOf(p20: number) -- Line: 46
    -- upvalues: u1 (copy)
    if u1.IsSeed(p20) then
        return p20 + 1;
    end;

    return nil;
end;

function u1.SeedOf(p21: number) -- Line: 51
    local v22, v23;

    if p21 < 8622 or p21 > 8717 then
        v22 = nil;
        v23 = 0;
    else
        v23 = (p21 - 8622) % 6;
        v22 = p21 - v23;
    end;

    if v22 and (v23 == 2 or v23 == 4) then
        return v22 + 1;
    end;

    return nil;
end;

function u1.MatureOf(p24: number) -- Line: 57
    -- upvalues: u1 (copy)
    if u1.IsRoots(p24) then
        return p24 + 2;
    end;

    return nil;
end;

function u1.BlockOf(p25: number) -- Line: 62
    if p25 < 8622 or p25 > 8717 then
        return nil;
    end;

    return p25 - (p25 - 8622) % 6;
end;

function u1.CuttingOf(p26: number) -- Line: 67
    local v27, v28;

    if p26 < 8622 or p26 > 8717 then
        v27 = nil;
        v28 = 0;
    else
        v28 = (p26 - 8622) % 6;
        v27 = p26 - v28;
    end;

    if v27 and v28 == 4 then
        return 8740 + 2 * ((v27 - 8622) // 6);
    end;

    return nil;
end;

function u1.BreakDrop(p29: number) -- Line: 77
    -- upvalues: u1 (copy)
    local v30, v31;

    if p29 < 8622 or p29 > 8717 then
        v30 = nil;
        v31 = 0;
    else
        v31 = (p29 - 8622) % 6;
        v30 = p29 - v31;
    end;

    if v30 and (v31 == 2 or v31 == 4) then
        return u1.FERTILE_SOIL;
    end;

    return nil;
end;

return table.freeze(u1);