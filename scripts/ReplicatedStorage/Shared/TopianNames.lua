-- Decompiled with Potassium's decompiler.

local u1 = {
    NICK = "TopianNick",
    MAX_NICK_RAW = 64
};
local u2 = {
    ["0"] = "#ffffff",
    ["1"] = "#adf4ff",
    ["2"] = "#49fc00",
    ["3"] = "#bfdaff",
    ["4"] = "#ff271d",
    ["5"] = "#ebb7ff",
    ["6"] = "#ffca6f",
    ["7"] = "#e6e6e6",
    ["8"] = "#ff9445",
    ["9"] = "#ffee7d",
    ["!"] = "#d1fff9",
    ["@"] = "#ffcdc9",
    ["#"] = "#ff8ff3",
    ["$"] = "#fffcc5",
    ["^"] = "#b5ff97",
    ["&"] = "#feebff",
    w = "#ffffff",
    o = "#fce6ba",
    b = "#000000",
    p = "#ffdff1",
    q = "#0c60a4",
    e = "#19b9ff",
    r = "#6fd357",
    t = "#2f830d",
    a = "#515151",
    s = "#9e9e9e",
    c = "#50ffff"
};
u1.Colors = table.freeze(u2);

local function codeColor(p3: string) -- Line: 28
    -- upvalues: u2 (copy)
    return u2[p3] or u2[p3:lower()];
end;

local function escapeRich(p4: string) -- Line: 32
    return p4:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

function u1.Strip(p5: string) -- Line: 38
    -- upvalues: u2 (copy)
    if p5:find("`", 1, true) == nil then
        return p5;
    end;

    local v6 = 1;
    local v7 = {};
    local v8 = 1;

    while true do
        local v9 = p5:find("`", v6, true);

        if not v9 then
            break;
        end;

        local v10 = p5:sub(v9 + 1, v9 + 1);

        if v10 == "" or v10 == "`" or (u2[v10] or u2[v10:lower()]) then
            table.insert(v7, p5:sub(v8, v9 - 1));
            v8 = v9 + 2;
            v6 = v9 + 2;
        else
            v6 = v9 + 1;
        end;
    end;

    table.insert(v7, p5:sub(v8));

    return table.concat(v7);
end;

function u1.HasColor(p11: string?) -- Line: 59
    -- upvalues: u2 (copy)
    if typeof(p11) ~= "string" then
        return false;
    end;

    local v12 = 1;

    while true do
        local v13 = p11:find("`", v12, true);

        if not v13 then
            break;
        end;

        local v14 = p11:sub(v13 + 1, v13 + 1);

        if v14 == "`" or v14 ~= "" and (u2[v14] or u2[v14:lower()]) ~= nil then
            return true;
        end;

        v12 = v13 + 1;
    end;

    return false;
end;

function u1.RenderColored(u15: string, u16: string?) -- Line: 72
    -- upvalues: u2 (copy)
    local u17 = {};
    local u18 = {};
    local u19 = 1;

    local function add(p20: number) -- Line: 76
        -- upvalues: u19 (ref), u15 (copy), u18 (copy), u16 (copy), u17 (copy)
        if p20 < u19 then
            return;
        end;

        local v21 = u15:sub(u19, p20):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");

        if v21 == "" then
            return;
        end;

        local v22 = u18[#u18] or u16;

        if v22 then
            v21 = string.format("<font color=\"%s\">%s</font>", v22, v21);
        end;

        table.insert(u17, v21);
    end;

    local v23 = 1;

    while true do
        local v24 = u15:find("`", v23, true);

        if not v24 then
            break;
        end;

        local v25 = u15:sub(v24 + 1, v24 + 1);
        local v26;

        if v25 == "" or v25 == "`" then
            v26 = nil;
        else
            v26 = u2[v25] or u2[v25:lower()];
        end;

        if v25 == "" or (v25 == "`" or v26) then
            add(v24 - 1);

            if v25 == "`" then
                table.remove(u18);
            elseif v26 then
                table.insert(u18, v26);
            end;

            u19 = v24 + 2;
        end;

        v23 = v24 + ((v25 == "`" or v26) and 2 or 1);
    end;

    add(#u15);

    return table.concat(u17);
end;

function u1.Valid(p27) -- Line: 103
    local v28;

    if typeof(p27) == "string" and (#p27 >= 3 and #p27 <= 20) then
        v28 = p27:match("^[A-Za-z0-9]+$") ~= nil;
    else
        v28 = false;
    end;

    return v28;
end;

function u1.ValidNick(p29) -- Line: 108
    -- upvalues: u1 (copy)
    if typeof(p29) ~= "string" or (#p29 == 0 or #p29 > u1.MAX_NICK_RAW) then
        return false;
    end;

    if p29:find("[%c%s]") ~= nil then
        return false;
    end;

    local v30 = u1.Strip(p29);

    if v30:find("`", 1, true) ~= nil then
        return false;
    end;

    local v31 = v30:gsub("^@", "");

    return u1.Valid(v31);
end;

function u1.Real(p32: userdata) -- Line: 117
    local Attribute = p32:GetAttribute("TopianName");

    if typeof(Attribute) == "string" then
        return Attribute;
    end;

    return p32.DisplayName;
end;

function u1.NickRaw(p33: userdata) -- Line: 123
    -- upvalues: u1 (copy)
    local Attribute = p33:GetAttribute(u1.NICK);

    if typeof(Attribute) == "string" and Attribute ~= "" then
        return Attribute;
    end;

    return nil;
end;

function u1.Nick(p34: userdata) -- Line: 129
    -- upvalues: u1 (copy)
    local v35 = u1.NickRaw(p34);

    if not v35 then
        return nil;
    end;

    local v36 = u1.Strip(v35);

    if v36 == "" then
        return nil;
    end;

    return v36;
end;

function u1.Get(p37: userdata) -- Line: 136
    -- upvalues: u1 (copy)
    return u1.Nick(p37) or u1.Real(p37);
end;

function u1.Display(p38: userdata) -- Line: 141
    -- upvalues: u1 (copy)
    return u1.NickRaw(p38) or u1.Real(p38);
end;

function u1.Labeled(p39: userdata) -- Line: 146
    -- upvalues: u1 (copy)
    local v40 = u1.Nick(p39);
    local v41 = u1.Real(p39);

    if v40 then
        return v41 .. " (nick " .. v40 .. ")";
    end;

    return v41;
end;

function u1.StaffColor(p42: userdata) -- Line: 154
    -- upvalues: u1 (copy)
    if u1.NickRaw(p42) then
        return nil;
    end;

    local Attribute = p42:GetAttribute("StaffRole");

    return Attribute == "Moderator" and "#" or (Attribute == "FireflyTeam" and "s" or nil);
end;

return u1;