-- Decompiled with Potassium's decompiler.

local TopianNames = require(script.Parent.TopianNames);
local u1 = {
    WOLF = table.freeze({ {
            name = "Maze Scout",
            flag = "m",
            color = "#89efd4",
            icon = 2994,
            hint = "Finish the daily Wolf Maze."
        }, {
            name = "Leader of the Pack",
            flag = "w",
            color = "#ffcd76",
            icon = 4364,
            hint = "Complete all eight Wolfworld courses."
        }, {
            name = "Swiftpaw",
            flag = "p",
            color = "#96dbff",
            icon = 2992,
            hint = "Beat the target time in Wolfworld or the daily maze."
        } })
};

function u1.Wolf(p2: userdata) -- Line: 33
    -- upvalues: u1 (copy)
    local Attribute = p2:GetAttribute("WolfTitle");

    if typeof(Attribute) == "number" then
        return u1.WOLF[Attribute];
    end;

    return nil;
end;

local utf8_char_ret = utf8.char(57344);
local utf8_char_ret2 = utf8.char(57345);
local utf8_char_ret3 = utf8.char(57346);
u1.OPEN = utf8_char_ret;
local u3 = {
    Color3.fromRGB(92, 240, 200),
    Color3.fromRGB(172, 255, 232),
    Color3.fromRGB(252, 255, 245),
    Color3.fromRGB(255, 224, 114),
    Color3.fromRGB(255, 148, 48),
    Color3.fromRGB(92, 240, 200)
};
local u4 = {
    Color3.fromRGB(200, 150, 255),
    Color3.fromRGB(255, 160, 230),
    Color3.fromRGB(150, 120, 255),
    Color3.fromRGB(240, 220, 255),
    Color3.fromRGB(200, 150, 255)
};
local u5 = {
    Color3.fromRGB(84, 160, 255),
    Color3.fromRGB(140, 205, 255),
    Color3.fromRGB(230, 246, 255),
    Color3.fromRGB(140, 205, 255),
    Color3.fromRGB(84, 160, 255)
};
local u6 = {
    Color3.fromRGB(120, 200, 170),
    Color3.fromRGB(174, 225, 205),
    Color3.fromRGB(240, 241, 199),
    Color3.fromRGB(174, 225, 205),
    Color3.fromRGB(120, 200, 170)
};
local u7 = {
    ["#"] = "#ff8ff3",
    s = "#9e9e9e"
};
local u8 = {
    Color3.fromRGB(255, 214, 92),
    Color3.fromRGB(255, 246, 196),
    Color3.fromRGB(150, 240, 236),
    Color3.fromRGB(52, 190, 206)
};
local u9 = {
    Color3.fromRGB(255, 190, 64),
    Color3.fromRGB(255, 232, 150),
    Color3.fromRGB(255, 246, 200),
    Color3.fromRGB(255, 214, 92),
    Color3.fromRGB(240, 160, 44)
};
local u10 = {
    Color3.fromRGB(218, 68, 28),
    Color3.fromRGB(255, 154, 62),
    Color3.fromRGB(255, 214, 112),
    Color3.fromRGB(255, 128, 48)
};
local u11 = {
    Color3.fromRGB(134, 88, 232),
    Color3.fromRGB(204, 156, 255),
    Color3.fromRGB(238, 224, 255),
    Color3.fromRGB(128, 226, 255)
};
local u12 = {
    Color3.fromRGB(186, 92, 255),
    Color3.fromRGB(255, 212, 98),
    Color3.fromRGB(255, 248, 210),
    Color3.fromRGB(255, 148, 62),
    Color3.fromRGB(196, 108, 255)
};
local u13 = {
    Color3.fromRGB(232, 52, 84),
    Color3.fromRGB(255, 212, 90),
    Color3.fromRGB(255, 246, 200),
    Color3.fromRGB(255, 206, 72),
    Color3.fromRGB(222, 34, 66)
};
local u14 = {
    Color3.fromRGB(255, 214, 102),
    Color3.fromRGB(255, 148, 52),
    Color3.fromRGB(238, 78, 42),
    Color3.fromRGB(255, 174, 68)
};
local u15 = {
    Color3.fromRGB(255, 248, 206),
    Color3.fromRGB(255, 206, 86),
    Color3.fromRGB(255, 118, 46),
    Color3.fromRGB(232, 62, 54),
    Color3.fromRGB(255, 224, 128)
};
local u16 = {
    Color3.fromRGB(128, 245, 223),
    Color3.fromRGB(124, 206, 255),
    Color3.fromRGB(204, 244, 255),
    Color3.fromRGB(111, 234, 210)
};
local u17 = {
    Color3.fromRGB(255, 214, 132),
    Color3.fromRGB(255, 154, 139),
    Color3.fromRGB(210, 174, 255),
    Color3.fromRGB(148, 218, 255)
};
local u18 = {
    Color3.fromRGB(255, 250, 224),
    Color3.fromRGB(255, 216, 112),
    Color3.fromRGB(148, 232, 255),
    Color3.fromRGB(204, 158, 255),
    Color3.fromRGB(255, 224, 128)
};
u1.DOCTOR_PREFIX = "Dr. ";

local function escape(p19: string) -- Line: 87
    return p19:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

function u1.Flags(p20: userdata, p21: boolean?) -- Line: 95
    -- upvalues: TopianNames (copy), u1 (copy)
    if not p21 and TopianNames.Nick(p20) then
        return "";
    end;

    local v22 = {};
    local Attribute = p20:GetAttribute("StaffRole");

    if Attribute == "Moderator" then
        table.insert(v22, "#");
    elseif Attribute == "FireflyTeam" then
        table.insert(v22, "s");
    end;

    if p20:GetAttribute("FireflyTitle") == true then
        table.insert(v22, "f");
    end;

    if p20:GetAttribute("VoidTitle") == true then
        table.insert(v22, "V");
    end;

    if p20:GetAttribute("Emanator") == true then
        table.insert(v22, "E");
    end;

    if p20:GetAttribute("ZenithTitle") == true then
        table.insert(v22, "Z");
    end;

    local Attribute2 = p20:GetAttribute("SupporterTitle");

    if Attribute2 == 3 then
        table.insert(v22, "F");
    elseif Attribute2 == 2 then
        table.insert(v22, "U");
    elseif Attribute2 == 1 then
        table.insert(v22, "S");
    end;

    if p20:GetAttribute("LegendTitle") == true then
        table.insert(v22, "L");
    end;

    if p20:GetAttribute("CreatorTitle") == true then
        table.insert(v22, "C");
    end;

    if p20:GetAttribute("TopianTitle") == "Old Timer" then
        table.insert(v22, "O");
    end;

    if p20:GetAttribute("DoctorTitle") == true then
        table.insert(v22, "D");
    end;

    if p20:GetAttribute("ChefTitle") == true then
        table.insert(v22, "H");
    end;

    if p20:GetAttribute("GhostTitle") == true then
        table.insert(v22, "G");
    end;

    if p20:GetAttribute("ReefTitle") == true then
        table.insert(v22, "R");
    end;

    if p20:GetAttribute("BadTimeTitle") == true then
        table.insert(v22, "K");
    end;

    local v23 = u1.Wolf(p20);

    if v23 then
        table.insert(v22, v23.flag);
    end;

    local Attribute3 = p20:GetAttribute("DungeonTitle");

    if Attribute3 == 4 then
        table.insert(v22, "7");
    elseif Attribute3 == 3 then
        table.insert(v22, "3");
    elseif Attribute3 == 2 then
        table.insert(v22, "2");
    elseif Attribute3 == 1 then
        table.insert(v22, "1");
    end;

    local Attribute4 = p20:GetAttribute("BonfireTitle");

    if Attribute4 == 3 then
        table.insert(v22, "P");
    elseif Attribute4 == 2 then
        table.insert(v22, "B");
    elseif Attribute4 == 1 then
        table.insert(v22, "b");
    end;

    local Attribute5 = p20:GetAttribute("RiftTitle");

    if Attribute5 == 3 then
        table.insert(v22, "6");
    elseif Attribute5 == 2 then
        table.insert(v22, "5");
    elseif Attribute5 == 1 then
        table.insert(v22, "4");
    end;

    return table.concat(v22);
end;

function u1.Make(p24: string?, p25: string) -- Line: 126
    -- upvalues: utf8_char_ret (copy), utf8_char_ret2 (copy), utf8_char_ret3 (copy)
    if p24 and p24 ~= "" then
        return utf8_char_ret .. p24 .. utf8_char_ret2 .. p25 .. utf8_char_ret3;
    end;

    return p25;
end;

function u1.Token(p26: userdata) -- Line: 133
    -- upvalues: TopianNames (copy), u1 (copy)
    local v27 = TopianNames.NickRaw(p26);

    if not v27 then
        return u1.Make(u1.Flags(p26), TopianNames.Real(p26));
    end;

    if TopianNames.HasColor(v27) then
        return u1.Make("n", v27);
    end;

    return TopianNames.Strip(v27);
end;

function u1.Card(p28: userdata) -- Line: 142
    -- upvalues: u1 (copy), TopianNames (copy)
    return u1.Make(u1.Flags(p28, true), TopianNames.Real(p28));
end;

function u1.Clean(p29: string) -- Line: 147
    -- upvalues: utf8_char_ret (copy), utf8_char_ret2 (copy), utf8_char_ret3 (copy)
    return p29:gsub(utf8_char_ret, ""):gsub(utf8_char_ret2, ""):gsub(utf8_char_ret3, "");
end;

function u1.Has(p30: string?) -- Line: 151
    -- upvalues: utf8_char_ret (copy)
    local v31;

    if typeof(p30) == "string" then
        v31 = p30:find(utf8_char_ret, 1, true) ~= nil;
    else
        v31 = false;
    end;

    return v31;
end;

function u1.Find(p32: string, p33: number) -- Line: 156
    -- upvalues: utf8_char_ret (copy), utf8_char_ret2 (copy), utf8_char_ret3 (copy)
    local v34 = p32:find(utf8_char_ret, p33, true);

    if not v34 then
        return nil, nil, nil, nil;
    end;

    local v35 = p32:find(utf8_char_ret2, v34 + #utf8_char_ret, true);
    local v36;

    if v35 then
        v36 = p32:find(utf8_char_ret3, v35 + #utf8_char_ret2, true);
    else
        v36 = v35;
    end;

    if v35 and v36 then
        return v34, v36 + #utf8_char_ret3 - 1, p32:sub(v34 + #utf8_char_ret, v35 - 1), p32:sub(v35 + #utf8_char_ret2, v36 - 1);
    end;

    return nil, nil, nil, nil;
end;

local function has(p37: string, p38: string) -- Line: 165
    return p37:find(p38, 1, true) ~= nil;
end;

local function suffixes(p39: string) -- Line: 169
    -- upvalues: u8 (copy), u1 (copy), u13 (copy), u12 (copy), u11 (copy), u10 (copy), u15 (copy), u14 (copy), u18 (copy), u17 (copy), u16 (copy)
    local v40 = {};

    if p39:find("E", 1, true) ~= nil then
        table.insert(v40, { " [Emanator]", "#d8aeff" });
    end;

    if p39:find("O", 1, true) ~= nil then
        table.insert(v40, { " · Old Timer", "#e6e6e6" });
    end;

    if p39:find("L", 1, true) ~= nil then
        table.insert(v40, { " of Legend", "#ffd65e" });
    end;

    if p39:find("U", 1, true) ~= nil then
        table.insert(v40, { " [Super Supporter]", "#aecdc7" });
    elseif p39:find("S", 1, true) ~= nil then
        table.insert(v40, { " [Supporter]", "#aecdc7" });
    end;

    if p39:find("C", 1, true) ~= nil then
        table.insert(v40, { " [Creator]", "#64dcff" });
    end;

    if p39:find("H", 1, true) ~= nil then
        table.insert(v40, { " [Head Chef]", "#ff8a6e" });
    end;

    if p39:find("G", 1, true) ~= nil then
        table.insert(v40, { " [Ghostbreaker]", "#8ceeb4" });
    end;

    if p39:find("R", 1, true) ~= nil then
        table.insert(v40, { " [Reef Champion]", "#ffd65c", u8 });
    end;

    if p39:find("K", 1, true) ~= nil then
        table.insert(v40, { " [Bad Time Survivor]", "#6ce8ff" });
    end;

    for _, v in ipairs(u1.WOLF) do
        if p39:find(v.flag, 1, true) ~= nil then
            table.insert(v40, { " [" .. v.name .. "]", v.color });
            break;
        end;
    end;

    if p39:find("7", 1, true) ~= nil then
        table.insert(v40, { " [Eclipse Sovereign]", "#ffd45a", u13 });
    elseif p39:find("3", 1, true) ~= nil then
        table.insert(v40, { " [Eclipse Champion]", "#ffd660", u12 });
    elseif p39:find("2", 1, true) ~= nil then
        table.insert(v40, { " [Starfire Vanguard]", "#ba84ff", u11 });
    elseif p39:find("1", 1, true) ~= nil then
        table.insert(v40, { " [Ember Delver]", "#ff8a3e", u10 });
    end;

    if p39:find("P", 1, true) ~= nil then
        table.insert(v40, { " [Pyre Sovereign]", "#ffe694", u15 });
    elseif p39:find("B", 1, true) ~= nil then
        table.insert(v40, { " [Hearthlord]", "#ffaa48", u14 });
    elseif p39:find("b", 1, true) ~= nil then
        table.insert(v40, { " [Ashkeeper]", "#ffb25c" });
    end;

    if p39:find("6", 1, true) ~= nil then
        table.insert(v40, { " [Celestial Sovereign]", "#ffd870", u18 });

        return v40;
    end;

    if p39:find("5", 1, true) ~= nil then
        table.insert(v40, { " [Astral Tactician]", "#d8aeff", u17 });

        return v40;
    end;

    if p39:find("4", 1, true) ~= nil then
        table.insert(v40, { " [Rift Walker]", "#6fead2", u16 });
    end;

    return v40;
end;

local function staffCode(p41: string) -- Line: 200
    return p41:find("#", 1, true) ~= nil and "#" or (p41:find("s", 1, true) ~= nil and "s" or nil);
end;

function u1.Plain(p42: string, p43: string) -- Line: 207
    -- upvalues: TopianNames (copy), u1 (copy), suffixes (copy)
    if p42:find("n", 1, true) ~= nil then
        return TopianNames.Strip(p43);
    end;

    if p42:find("V", 1, true) ~= nil then
        return ">" .. p43;
    end;

    local v44 = ((p42:find("#", 1, true) ~= nil and "#" or (p42:find("s", 1, true) ~= nil and "s" or nil)) and "@" or "") .. (p42:find("D", 1, true) == nil and "" or u1.DOCTOR_PREFIX) .. p43;

    for _, v in ipairs((suffixes(p42))) do
        v44 = v44 .. v[1];
    end;

    return v44;
end;

local function colorAt(p45: table, p46: number) -- Line: 215
    local v47 = math.clamp(p46, 0, 1) * (#p45 - 1);
    local math_floor_ret = math.floor(v47);
    local math_min_ret = math.min(#p45 - 2, math_floor_ret);

    return p45[math_min_ret + 1]:Lerp(p45[math_min_ret + 2], v47 - math_min_ret);
end;

function u1.Render(p48: string, p49: string, p50: string?) -- Line: 223
    -- upvalues: TopianNames (copy), u4 (copy), u1 (copy), u3 (copy), u6 (copy), u5 (copy), u9 (copy), u7 (copy), suffixes (copy)
    if p48:find("n", 1, true) ~= nil then
        return TopianNames.RenderColored(p49, p50);
    end;

    if p48:find("V", 1, true) ~= nil then
        local v51 = {};
        local v52 = {};

        for _, v in utf8.codes(">" .. p49) do
            table.insert(v51, utf8.char(v));
        end;

        for i, v in ipairs(v51) do
            local v53 = u4;
            local v54 = math.clamp(#v51 <= 1 and 0 or (i - 1) / (#v51 - 1), 0, 1) * (#v53 - 1);
            local math_floor_ret = math.floor(v54);
            local math_min_ret = math.min(#v53 - 2, math_floor_ret);
            local v55 = v53[math_min_ret + 1]:Lerp(v53[math_min_ret + 2], v54 - math_min_ret);
            local string_format = string.format;
            local v56 = v55:ToHex();
            local v57 = v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            table.insert(v52, string_format("<font color=\"#%s\">%s</font>", v56, v57));
        end;

        return table.concat(v52);
    end;

    local v58 = p48:find("#", 1, true) ~= nil and "#" or (p48:find("s", 1, true) ~= nil and "s" or nil);
    local v59 = p48:find("D", 1, true) ~= nil;
    local v60 = (v58 and "@" or "") .. (not v59 and "" or u1.DOCTOR_PREFIX) .. p49;
    local v61;

    if p48:find("f", 1, true) ~= nil then
        v61 = u3;
    elseif p48:find("F", 1, true) ~= nil then
        v61 = u6;
    elseif p48:find("Z", 1, true) ~= nil then
        v61 = u5;
    elseif v59 and not v58 then
        v61 = u9;
    else
        v61 = nil;
    end;

    local v62 = {};

    if v61 then
        local v63 = {};

        for _, v in utf8.codes(v60) do
            table.insert(v63, utf8.char(v));
        end;

        for i, v in ipairs(v63) do
            local v64 = math.clamp(#v63 <= 1 and 0 or (i - 1) / (#v63 - 1), 0, 1) * (#v61 - 1);
            local math_floor_ret = math.floor(v64);
            local math_min_ret = math.min(#v61 - 2, math_floor_ret);
            local v65 = v61[math_min_ret + 1]:Lerp(v61[math_min_ret + 2], v64 - math_min_ret);
            local string_format = string.format;
            local v66 = v65:ToHex();
            local v67 = v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            table.insert(v62, string_format("<font color=\"#%s\">%s</font>", v66, v67));
        end;
    else
        if v58 then
            p50 = u7[v58];
        end;

        local v68;

        if p50 then
            v68 = string.format("<font color=\"%s\">%s</font>", p50, (v60:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
        else
            v68 = v60:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
        end;

        table.insert(v62, v68);
    end;

    for _, v in ipairs((suffixes(p48))) do
        local v69 = v[3];

        if v69 then
            local v70 = {};

            for _, v2 in utf8.codes(v[1]) do
                table.insert(v70, utf8.char(v2));
            end;

            for i, v2 in ipairs(v70) do
                local v71 = math.clamp(#v70 <= 1 and 0 or (i - 1) / (#v70 - 1), 0, 1) * (#v69 - 1);
                local math_floor_ret = math.floor(v71);
                local math_min_ret = math.min(#v69 - 2, math_floor_ret);
                local v72 = v69[math_min_ret + 1]:Lerp(v69[math_min_ret + 2], v71 - math_min_ret);
                local string_format = string.format;
                local v73 = v72:ToHex();
                local v74 = v2:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
                table.insert(v62, string_format("<font color=\"#%s\">%s</font>", v73, v74));
            end;
        else
            local string_format = string.format;
            local v75 = v[2];
            local v76 = v[1]:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            table.insert(v62, string_format("<font color=\"%s\">%s</font>", v75, v76));
        end;
    end;

    return table.concat(v62);
end;

return u1;