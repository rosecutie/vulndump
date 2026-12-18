-- Decompiled with Potassium's decompiler.

local u1 = {
    INTERVAL = 7200,
    DURATION = 1200,
    GRACE = 120,
    CLAIM_WINDOW = 86400,
    GEMS = table.freeze({ 1500, 900, 500 }),
    LUNARIUM = table.freeze({ 160, 100, 60 }),
    DAILY_LUNARIUM = 160
};

function u1.Round(p2: number) -- Line: 18
    -- upvalues: u1 (copy)
    return p2 - p2 % u1.INTERVAL;
end;

function u1.FinalAt(p3: number) -- Line: 22
    -- upvalues: u1 (copy)
    return p3 + u1.DURATION + u1.GRACE;
end;

function u1.ExpiresAt(p4: number) -- Line: 26
    -- upvalues: u1 (copy)
    return u1.FinalAt(p4) + u1.CLAIM_WINDOW;
end;

function u1.CanClaim(p5: any, p6: number) -- Line: 30
    -- upvalues: u1 (copy)
    local v7;

    if typeof(p5) == "number" and (p5 % u1.INTERVAL == 0 and u1.FinalAt(p5) <= p6) then
        v7 = p6 < u1.ExpiresAt(p5);
    else
        v7 = false;
    end;

    return v7;
end;

function u1.Score(p8: number, p9: number, p10: boolean, p11: boolean) -- Line: 37
    return (p8 % 1 ~= 0 or (p9 % 1 ~= 0 or (p8 <= 0 or p9 < p8))) and 0 or math.floor(p8 * 50 / p9) + 10 + (p10 and 10 or 0) + (p11 and 10 or 0);
end;

local function ahead(p12: table, p13: table) -- Line: 42
    if p12.score ~= p13.score then
        return p12.score > p13.score;
    end;

    if p12.best ~= p13.best then
        return p12.best > p13.best;
    end;

    if p12.catches == p13.catches then
        return p12.id < p13.id;
    end;

    return p12.catches > p13.catches;
end;

function u1.Merge(p14: table, p15: table) -- Line: 52
    -- upvalues: ahead (copy), u1 (copy)
    local v16 = {};

    for _, v in p14 do
        v16[v.id] = v;
    end;

    for _, v in p15 do
        local v17 = v16[v.id];

        if v17 then
            local v18;

            if v.score == v17.score then
                if v.best == v17.best then
                    if v.catches == v17.catches then
                        v18 = v.id < v17.id;
                    else
                        v18 = v.catches > v17.catches;
                    end;
                else
                    v18 = v.best > v17.best;
                end;
            else
                v18 = v.score > v17.score;
            end;

            if v18 then
                v16[v.id] = v;
            end;
        else
            v16[v.id] = v;
        end;
    end;

    local v19 = {};

    for _, v in v16 do
        table.insert(v19, v);
    end;

    table.sort(v19, ahead);

    while #v19 > #u1.GEMS do
        table.remove(v19);
    end;

    return v19;
end;

function u1.Rank(p20: table, p21: number) -- Line: 66
    for i, v in p20 do
        if v.id == p21 then
            return i;
        end;
    end;

    return nil;
end;

function u1.History(p22: any, p23: number) -- Line: 75
    -- upvalues: u1 (copy)
    local v24 = {};

    if typeof(p22) ~= "table" then
        return v24;
    end;

    local v25 = u1.Round(p23);

    while p23 < u1.ExpiresAt(v25) do
        local v26 = tostring(v25);
        local v27 = p22[v26];

        if typeof(v27) == "table" and (typeof(v27.score) == "number" and (typeof(v27.catches) == "number" and typeof(v27.best) == "number")) then
            v24[v26] = {
                score = v27.score,
                catches = v27.catches,
                best = v27.best,
                rank = v27.rank
            };
        end;

        v25 = v25 - u1.INTERVAL;
    end;

    return v24;
end;

return table.freeze(u1);