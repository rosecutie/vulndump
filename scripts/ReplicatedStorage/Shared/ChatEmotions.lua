-- Decompiled with Potassium's decompiler.

local v1 = {
    TROLL = table.freeze({
        id = 15,
        duration = 3
    })
};
local u2 = {};

local function mapEmoji(p3: number, p4: table) -- Line: 45
    -- upvalues: u2 (copy)
    for _, v in p4 do
        u2[v] = p3;
    end;
end;

local u5 = { {
        id = 1,
        duration = 3,
        tokens = { ":)", "=)" }
    }, {
        id = 1,
        duration = 3,
        tokens = { ":-)" }
    }, {
        id = 13,
        duration = 1,
        tokens = { ";)", ";-)" }
    }, {
        id = 5,
        duration = 3,
        tokens = { ">:(" }
    }, {
        id = 8,
        duration = 3,
        tokens = { ":D" }
    }, {
        word = "lol",
        id = 8,
        duration = 3
    }, {
        id = 14,
        duration = 3,
        tokens = { ":*" }
    }, {
        id = 2,
        duration = 3,
        tokens = { ":(" }
    }, {
        id = 3,
        duration = 3,
        tokens = { ":P", ":p" }
    }, {
        id = 4,
        duration = 3,
        tokens = { ":O", ":o" }
    }, {
        id = 9,
        duration = 3,
        tokens = { ":~(", ":\'(", ":,(" }
    }, {
        id = 0,
        duration = 3,
        tokens = { ":|" }
    }, {
        id = 10,
        duration = 3,
        tokens = { ":/", ":," }
    } };

for _, v in { 128578, 128522, 9786, 128519, 128524 } do
    u2[v] = 1;
end;

for _, v in { 128512, 128515, 128516, 128513, 128518, 128514, 129315, 128517 } do
    u2[v] = 8;
end;

for _, v in { 128521 } do
    u2[v] = 13;
end;

for _, v in { 128544, 128545, 129324, 128127, 128548 } do
    u2[v] = 5;
end;

for _, v in { 128536, 128535, 128537, 128538, 128139, 129392 } do
    u2[v] = 14;
end;

for _, v in { 128577, 9785, 128542, 128543, 128532, 128547 } do
    u2[v] = 2;
end;

for _, v in { 128539, 128540, 128541, 129322, 128523 } do
    u2[v] = 3;
end;

for _, v in { 128558, 128559, 128562, 128561, 128550, 128551, 128552, 128563 } do
    u2[v] = 4;
end;

for _, v in { 128546, 128557, 128549 } do
    u2[v] = 9;
end;

for _, v in { 128528, 128529, 128566 } do
    u2[v] = 0;
end;

for _, v in { 128533, 129764, 128530, 128580 } do
    u2[v] = 10;
end;

local u6 = { { 126976, 129791 }, { 9728, 10175 }, { 8986, 8987 }, { 9000, 9000 }, { 9167, 9167 }, { 9193, 9203 }, { 9208, 9210 }, { 11013, 11015 }, { 11035, 11036 }, { 11088, 11088 }, { 11093, 11093 }, { 10548, 10549 }, { 9642, 9643 }, { 9654, 9654 }, { 9664, 9664 }, { 9723, 9726 }, { 8596, 8601 }, { 8617, 8618 }, { 8505, 8505 }, { 12336, 12336 }, { 12349, 12349 }, { 12951, 12951 }, { 12953, 12953 }, { 8205, 8205 }, { 8419, 8419 }, { 65024, 65039 }, { 917536, 917631 } };

local function isEmoji(p7: number) -- Line: 71
    -- upvalues: u6 (copy)
    for _, v in u6 do
        if v[1] <= p7 and p7 <= v[2] then
            return true;
        end;
    end;

    return false;
end;

local u8 = { "&gt;:(", ":&apos;(", ":&#39;(", ":)", ":-)", "=)", ">:(", ":(", ":O", ":P", ":o", ":p", ":,(", ":\'(", ":~(", ":/", ":,", ":D", ":|", ";)", ";-)", ":*" };

local function trim(p9: string) -- Line: 83
    return p9:match("^%s*(.-)%s*$") or "";
end;

function v1.Detect(p10: string) -- Line: 88
    -- upvalues: u5 (copy), u2 (copy)
    local v11 = p10:lower();

    for _, v in u5 do
        local v12 = false;
        local v13;

        if v.word then
            v12 = v11:find("%f[%w]" .. v.word .. "%f[%W]") ~= nil;
            v13 = v;
        elseif v.tokens then
            v13 = v;

            for _, v2 in v.tokens do
                if p10:find(v2, 1, true) then
                    v12 = true;
                    break;
                end;
            end;
        else
            v13 = v;
        end;

        if v12 then
            return {
                id = v13.id,
                duration = v13.duration
            };
        end;
    end;

    if utf8.len(p10) then
        for _, v in utf8.codes(p10) do
            local v14 = u2[v];

            if v14 then
                return {
                    duration = 3,
                    id = v14
                };
            end;
        end;
    end;

    return nil;
end;

function v1.StripEmoji(p15: string) -- Line: 111
    -- upvalues: u6 (copy)
    if not utf8.len(p15) then
        return p15:match("^%s*(.-)%s*$") or "";
    end;

    local v16 = {};
    local v17 = false;

    for _, v in utf8.codes(p15) do
        local v18 = v;
        local v19 = false;

        for _, v2 in u6 do
            if v2[1] <= v18 and v18 <= v2[2] then
                v19 = true;
                break;
            end;
        end;

        if v19 then
            v17 = true;
        else
            table.insert(v16, utf8.char(v18));
        end;
    end;

    return v17 and (table.concat(v16):gsub("%s%s+", " "):match("^%s*(.-)%s*$") or "") or (p15:match("^%s*(.-)%s*$") or "");
end;

function v1.StripEmoticons(p20: string) -- Line: 127
    -- upvalues: u8 (copy)
    for _, v in u8 do
        local v21 = p20:find(v, 1, true);
        local v22 = v;

        while v21 do
            p20 = p20:sub(1, v21 - 1) .. p20:sub(v21 + #v22);
            v21 = p20:find(v22, v21, true);
        end;
    end;

    return p20:match("^%s*(.-)%s*$") or "";
end;

function v1.FaceCell(p23: number) -- Line: 139
    return p23 + 7;
end;

return v1;