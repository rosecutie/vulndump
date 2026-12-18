-- Decompiled with Potassium's decompiler.

local u1 = {
    WEEK = 604800,
    MIN_LEVEL = 10,
    TROPHY = 14374,
    GROWTOKEN = 1486,
    WINNER = table.freeze({
        lunarium = 1600,
        growtokens = 25,
        gems = 50000
    }),
    FINALIST = table.freeze({
        lunarium = 320,
        growtokens = 5,
        gems = 10000
    })
};

function u1.Round(p2: number) -- Line: 13
    -- upvalues: u1 (copy)
    return p2 - (p2 - 345600) % u1.WEEK;
end;

function u1.Votes(p3: number, p4: number) -- Line: 18
    return "votes:" .. p3 .. ":" .. p4 % 16;
end;

function u1.ValidName(p5) -- Line: 22
    local v6;

    if type(p5) == "string" and #p5 <= 24 then
        v6 = p5:match("^[A-Z0-9]+$") ~= nil;
    else
        v6 = false;
    end;

    return v6;
end;

function u1.Entry(p7) -- Line: 26
    -- upvalues: u1 (copy)
    return type(p7) == "table" and (u1.ValidName(p7.name) and (type(p7.author) == "string" and (#p7.author <= 20 and (p7.author:match("^[%w_]+$") and (type(p7.userId) == "number" and (p7.userId > 0 and (p7.userId % 1 == 0 and (type(p7.image) == "string" and (#p7.image <= 32 and p7.image:match("^rbxassetid://[1-9]%d*$")))))))))) and {
        name = p7.name,
        author = p7.author,
        userId = p7.userId,
        image = p7.image
    } or nil;
end;

function u1.Candidates(p8: any, p9: number, p10: number) -- Line: 36
    -- upvalues: u1 (copy)
    local v11;

    if type(p8) == "table" then
        v11 = p8.candidates;
    else
        v11 = nil;
    end;

    if type(v11) ~= "table" or (#v11 < 2 or #v11 > 3) then
        return {};
    end;

    local v12 = {};

    for i = 0, #v11 - 1 do
        local v13 = u1.Entry(v11[1 + (i + p9 + p10 // u1.WEEK) % #v11]);

        if not v13 then
            return {};
        end;

        local _ = i;

        for _, v in ipairs(v12) do
            if v.userId == v13.userId or v.name == v13.name then
                return {};
            end;
        end;

        table.insert(v12, v13);
    end;

    return v12;
end;

function u1.VoteError(p14: table, p15: any, p16: number, p17: number) -- Line: 52
    -- upvalues: u1 (copy)
    if p17 < u1.MIN_LEVEL then
        return "Reach level 10 to vote.";
    end;

    for _, v in ipairs(p14) do
        if v.name == p15 then
            return v.userId == p16 and "Choose another builder\'s world to vote." or nil;
        end;
    end;

    return "This world isn\'t on the current ballot.";
end;

function u1.Receipt(p18: string?, p19: any, p20: number) -- Line: 64
    -- upvalues: u1 (copy)
    if type(p19) ~= "table" or (type(p19.round) ~= "number" or (p19.round <= 0 or (p19.round ~= u1.Round(p19.round) or (p19.round >= u1.Round(p20) or (type(p19.won) ~= "boolean" or not u1.ValidName(p19.name)))))) then
        return nil;
    end;

    local v21 = p18 or ",";
    local v22 = tostring(p19.round) .. ",";

    if v21:find("," .. v22, 1, true) then
        return nil;
    end;

    return v21 .. v22;
end;

return table.freeze(u1);