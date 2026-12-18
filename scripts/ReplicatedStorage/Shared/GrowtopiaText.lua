-- Decompiled with Potassium's decompiler.

local TitledName = require(script.Parent.TitledName);
local u1 = {};
local Colors = require(script.Parent.TopianNames).Colors;
u1.Colors = Colors;

local function codeColor(p2: string) -- Line: 18
    -- upvalues: Colors (copy)
    return Colors[p2] or Colors[p2:lower()];
end;

function u1.Escape(p3: string) -- Line: 22
    return p3:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local u4 = {
    amp = "&",
    lt = "<",
    gt = ">",
    quot = "\"",
    apos = "\'"
};

function u1.Unescape(p5: string) -- Line: 30
    -- upvalues: u4 (copy)
    return p5:gsub("&(#?[xX]?)(%w+);", function(p6: string, p7: string) -- Line: 31
        -- upvalues: u4 (ref)
        local v8;

        if p6 == "#" then
            v8 = tonumber(p7);
        elseif p6:lower() == "#x" then
            v8 = tonumber(p7, 16);
        else
            v8 = nil;
        end;

        if v8 then
            return (v8 <= 0 or v8 >= 1114112) and "" or utf8.char(v8);
        end;

        if p6 == "" then
            return u4[p7:lower()];
        end;

        return nil;
    end):gsub(utf8.char(715), "`"):gsub(utf8.char(65344), "`");
end;

function u1.ToRichText(p9: string, u10: string?) -- Line: 42
    -- upvalues: u1 (copy), Colors (copy), TitledName (copy)
    local u11 = {};
    local u12 = {};

    local function codes(u13: string) -- Line: 45
        -- upvalues: u1 (ref), u12 (copy), u10 (copy), u11 (copy), Colors (ref)
        local u14 = 1;

        local function add(p15: number) -- Line: 47
            -- upvalues: u14 (ref), u1 (ref), u13 (copy), u12 (ref), u10 (ref), u11 (ref)
            if p15 < u14 then
                return;
            end;

            local v16 = u1.Escape(u13:sub(u14, p15));

            if v16 == "" then
                return;
            end;

            local v17 = u12[#u12] or u10;

            if v17 then
                v16 = string.format("<font color=\"%s\">%s</font>", v17, v16);
            end;

            table.insert(u11, v16);
        end;

        local v18 = 1;

        while true do
            local v19 = u13:find("`", v18, true);

            if not v19 then
                break;
            end;

            local v20 = u13:sub(v19 + 1, v19 + 1);
            local v21;

            if v20 == "" or v20 == "`" then
                v21 = nil;
            else
                v21 = Colors[v20] or Colors[v20:lower()];
            end;

            if v20 == "" or (v20 == "`" or v21) then
                add(v19 - 1);

                if v20 == "`" then
                    table.remove(u12);
                elseif v21 then
                    table.insert(u12, v21);
                end;

                u14 = v19 + 2;
            end;

            v18 = v19 + ((v20 == "`" or v21) and 2 or 1);
        end;

        add(#u13);
    end;

    local v22 = 1;

    while true do
        local v23, v24, v25, v26 = TitledName.Find(p9, v22);

        if not (v23 and (v24 and (v25 and v26))) then
            break;
        end;

        codes(p9:sub(v22, v23 - 1));
        table.insert(u11, TitledName.Render(v25, v26, u12[#u12] or u10));
        v22 = v24 + 1;
    end;

    codes(p9:sub(v22));

    return table.concat(u11);
end;

local function stripCodes(p27: string) -- Line: 85
    -- upvalues: Colors (copy)
    local v28 = 1;
    local v29 = {};
    local v30 = 1;

    while true do
        local v31 = p27:find("`", v28, true);

        if not v31 then
            break;
        end;

        local v32 = p27:sub(v31 + 1, v31 + 1);

        if v32 == "" or v32 == "`" or (Colors[v32] or Colors[v32:lower()]) then
            table.insert(v29, p27:sub(v30, v31 - 1));
            v30 = v31 + 2;
            v28 = v31 + 2;
        else
            v28 = v31 + 1;
        end;
    end;

    table.insert(v29, p27:sub(v30));

    return table.concat(v29);
end;

function u1.Strip(p33: string) -- Line: 105
    -- upvalues: TitledName (copy), stripCodes (copy)
    local v34 = 1;
    local v35 = {};

    while true do
        local v36, v37, v38, v39 = TitledName.Find(p33, v34);

        if not (v36 and (v37 and (v38 and v39))) then
            break;
        end;

        table.insert(v35, stripCodes(p33:sub(v34, v36 - 1)));
        table.insert(v35, TitledName.Plain(v38, v39));
        v34 = v37 + 1;
    end;

    table.insert(v35, stripCodes(p33:sub(v34)));

    return table.concat(v35);
end;

u1.DefaultColor = Color3.fromHex(Colors.o);

return u1;