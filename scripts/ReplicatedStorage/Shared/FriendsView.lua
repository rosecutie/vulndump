-- Decompiled with Potassium's decompiler.

local FriendsChrome = require(script.Parent.FriendsChrome);
local FriendPortrait = require(script.Parent.FriendPortrait);
local GameConsole = require(script.Parent.GameConsole);
local v1 = {};
local frame = FriendsChrome.frame;
local label = FriendsChrome.label;
local icon = FriendsChrome.icon;
local key = FriendsChrome.key;
local hit = FriendsChrome.hit;
local Color3_fromRGB = Color3.fromRGB;
local u2 = Color3_fromRGB(16, 57, 79);
local u3 = Color3_fromRGB(14, 48, 68);

local function textButton(p4: userdata, p5: string, p6: string, p7: number, p8: number, p9: number, p10: number, p11: function, p12: number?) -- Line: 28
    -- upvalues: hit (copy), label (copy), FriendsChrome (copy)
    local v13 = hit(p4, p5, p7, p8, p9, p10, p11);
    label(v13, p6, 0, 0, p9, p10, p12 or 16, FriendsChrome.ice);

    return v13;
end;

local function scene(p14: userdata, p15: number, p16: number, u17: number, u18: number, p19: table?, p20: table) -- Line: 34
    -- upvalues: icon (copy), frame (copy), FriendPortrait (copy)
    local u21 = icon(p14, "scene", p15, p16, u17);
    u21.Size = UDim2.fromOffset(u17, u18);
    u21.ClipsDescendants = true;

    local function figure(p22: number, p23: number) -- Line: 38
        -- upvalues: frame (ref), u21 (copy), u17 (copy), u18 (copy)
        local v24 = frame(u21, "Topian", u17 * p22 - p23 / 3, u18 * 0.875 - p23, p23 * 2 / 3, p23);
        v24.ZIndex = 2;

        return v24;
    end;

    if p19 then
        local portrait = p20.portrait;
        local v25 = u18 * 0.75;
        local v26 = frame(u21, "Topian", u17 * 0.5 - v25 / 3, u18 * 0.875 - v25, v25 * 2 / 3, v25);
        v26.ZIndex = 2;
        portrait(v26, p19, false);

        return;
    end;

    local Sample = FriendPortrait.Sample;
    local v27 = u18 * 0.6;
    local v28 = frame(u21, "Topian", u17 * 0.4 - v27 / 3, u18 * 0.875 - v27, v27 * 2 / 3, v27);
    v28.ZIndex = 2;
    Sample(v28, 1);
    local Sample2 = FriendPortrait.Sample;
    local v29 = u18 * 0.6;
    local v30 = frame(u21, "Topian", u17 * 0.6 - v29 / 3, u18 * 0.875 - v29, v29 * 2 / 3, v29);
    v30.ZIndex = 2;
    Sample2(v30, 2);
    icon(u21, "heart", u17 * 0.44, u18 * 0.09, u17 * 0.12);
end;

local function header(p31: userdata, p32: number, p33: boolean, p34: boolean, p35: table, u36: table) -- Line: 52
    -- upvalues: frame (copy), Color3_fromRGB (copy), key (copy), FriendsChrome (copy), icon (copy), label (copy), hit (copy)
    local v37 = p32 < 920;
    local v38 = p34 and 54 or (p33 and 70 or (v37 and 72 or 80));
    local v39 = p34 and 46 or (p33 and 50 or (v37 and 52 or 58));
    local v40 = frame(p31, "Header", 0, 0, p32, v38, Color3_fromRGB(30, 101, 131));
    local v41 = p33 and 9 or (p34 and 12 or (v37 and 15 or 22));
    local v42 = p33 and 7 or (p34 and 9 or 12);
    local v43 = (p33 or p34) and 44 or 46;
    local v44 = (v38 - v43) / 2;
    local v45 = p32 - v41 - v43;
    key(v40, "Close", "", v45, v44, v43, v43, function() -- Line: 62
        -- upvalues: u36 (copy)
        u36.act("Close");
    end, nil, nil, "close", 32);
    local v46 = v45 - (v43 + v42);
    key(v40, "Settings", "", v46, v44, v43, v43, function() -- Line: 64
        -- upvalues: u36 (copy)
        u36.act("Page", "Settings");
    end, nil, nil, "gear", 34);
    local v47 = #p35.groups.Friends;

    if p35.page ~= "Add" and (p35.page ~= "Friends" or v47 > 0) then
        local v48;

        if p33 then
            v48 = p32 < 330 and 51 or 80;
        else
            v48 = p34 and 142 or 156;
        end;

        v46 = v46 - (v42 + v48);
        key(v40, "Add", p33 and "Add" or "Add friend", v46, v44, v48, v43, function() -- Line: 69
            -- upvalues: u36 (copy)
            u36.act("Page", "Add");
        end, FriendsChrome.keys.Primary, (v37 or p34) and 16 or 18, p32 >= 330 and "plus" or nil, 18);
    end;

    if p32 >= 350 then
        local v49 = p33 and 36 or 44;
        icon(v40, "smile", v41, (v38 - v49) / 2, v49);
        v41 = v41 + (v49 + v42);
    end;

    local v50 = p32 < 330 and 21 or (p33 and 24 or (p34 and 25 or (v37 and 30 or 34)));
    local v51;

    if v46 - v41 < 260 and v47 > 0 then
        v51 = not p34;
    else
        v51 = false;
    end;

    local math_ceil_ret = math.ceil(v50 * 3.96);
    local math_min_ret = math.min(v46 - v41 - 3, math_ceil_ret);
    FriendsChrome.title(v40, "Friends", v41, v51 and 5 or 0, math_min_ret, v51 and 34 or v38, v50, true);

    if v47 > 0 then
        local v52 = 0;

        for _, v in p35.groups.Friends do
            if v.online then
                v52 = v52 + 1;
            end;
        end;

        if not v51 then
            v41 = v41 + math_min_ret + v42;
        end;

        local v53 = v51 and 47 or v38 / 2 + 1;

        if v46 - v41 >= 78 then
            FriendsChrome.dot(v40, v41, v53 - 5, true);
            local v54 = v46 - v41 - 20;
            local v55;

            if v54 < 97 then
                v55 = string.format("%d/%d online", v52, v47);
            else
                v55 = string.format("%d of %d online", v52, v47);
            end;

            label(v40, v55, v41 + 17, v53 - 12, v54, 24, v54 < 95 and 12 or ((p34 or v51) and 14 or 16), FriendsChrome.mint, true, true);
        end;
    end;

    local v56 = frame(p31, "Tabs", 0, v38, p32, v39, Color3_fromRGB(18, 67, 93));
    local v57 = 0;

    for i, v in { "Friends", "Requests", "Ignored" } do
        local v58 = v == p35.page;
        local v59;

        if i == 3 then
            v59 = p32 - v57;
        else
            v59 = math.round(p32 * (p33 and (i == 2 and 0.38 or 0.31) or 0.3333333333333333));
        end;

        local function v60() -- Line: 100
            -- upvalues: u36 (copy), v (copy)
            u36.act("Page", v);
        end;

        local v61;

        if v58 then
            v61 = Color3_fromRGB(28, 94, 119);
        else
            v61 = Color3_fromRGB(18, 67, 93);
        end;

        local v62 = hit(v56, v, v57, 2, v59, v39 - 2, v60, v61);

        if i > 1 then
            frame(v62, "Divider", 0, 0, 2, v39 - 2, Color3_fromRGB(11, 51, 73));
        end;

        if v58 then
            frame(v62, "Selected", 0, v39 - 6, v59, 4, FriendsChrome.gold);
        end;

        local v63 = #p35.groups.Received;
        local v64 = i == 2 and v63 > 0 and (v63 > 9 and 31 or 24) or 0;
        local v65 = p32 < 330 and 13 or (p33 and 15 or ((p34 or v37) and 16 or 18));
        local v66 = p33 and 0 or ({ 28, 32, 20 })[i];
        local v67 = p33 and 0 or v66 + 9;
        local v68 = v64 <= 0 and 0 or v64 + (p33 and 4 or 10);
        local math_ceil_ret2 = math.ceil(v65 * ({ 5.1, 5, 4.2 })[i]);
        local math_min_ret2 = math.min(v59 - v67 - v68 - 3, math_ceil_ret2);
        local v69 = (v59 - v67 - math_min_ret2 - v68) / 2;

        if not p33 then
            icon(v62, ({ "group", "mail", "ban" })[i], v69, (v39 - 4 - v66) / 2, v66);
        end;

        local v70;

        if v58 then
            v70 = FriendsChrome.white;
        else
            v70 = FriendsChrome.ice;
        end;

        label(v62, i == 1 and "All friends" or v, v69 + v67, -2, math_min_ret2, v39 - 2, v65, v70);

        if v64 > 0 then
            label(frame(v62, "Incoming", v59 - v69 - v64, (v39 - 26) / 2, v64, 22, FriendsChrome.gold), v63 > 99 and "99+" or tostring(v63), 0, 0, v64, 22, (v63 > 99 or p33) and 13 or 16, Color3_fromRGB(65, 43, 18));
        end;

        v57 = v57 + v59;
    end;

    return v38 + v39;
end;

local function checkbox(p71: userdata, p72: number, p73: number, p74: boolean) -- Line: 123
    -- upvalues: frame (copy), FriendsChrome (copy), Color3_fromRGB (copy), icon (copy)
    local v75;

    if p74 then
        v75 = FriendsChrome.keys.Primary;
    else
        v75 = Color3_fromRGB(14, 43, 59);
    end;

    local v76 = frame(p71, "Choice", p72, (p73 - 24) / 2, 24, 24, v75);
    local outline = FriendsChrome.outline;
    local v77;

    if p74 then
        v77 = FriendsChrome.mint;
    else
        v77 = Color3_fromRGB(136, 182, 202);
    end;

    outline(v76, v77);

    if p74 then
        icon(v76, "tick", 3, 3, 18);
    end;
end;

local function footer(p78: userdata, u79: number, p80: number, p81: table, u82: table, p83: boolean) -- Line: 129
    -- upvalues: frame (copy), Color3_fromRGB (copy), FriendsChrome (copy), key (copy), label (copy)
    if not p81.edit then
        return 0;
    end;

    local u84 = 0;

    for _ in p81.checked do
        u84 = u84 + 1;
    end;

    local u85 = p83 and 58 or 72;
    local u86 = frame(p78, "Actions", 0, p80 - u85, u79, u85, Color3_fromRGB(11, 43, 60));
    frame(u86, "Divider", 0, 0, u79, 2, FriendsChrome.line);
    local u87 = u79 - 12;

    local function add(u88: string, p89: string, p90: number, p91) -- Line: 137
        -- upvalues: u87 (ref), key (ref), u86 (copy), u85 (copy), u82 (copy), u84 (ref), FriendsChrome (ref), u79 (copy)
        u87 = u87 - p90;

        local function v92() -- Line: 139
            -- upvalues: u82 (ref), u88 (copy)
            u82.act(u88);
        end;

        if u84 <= 0 then
            p91 = FriendsChrome.keys.Disabled;
        end;

        key(u86, u88, p89, u87, (u85 - 44) / 2, p90, 44, v92, p91, u79 < 360 and 14 or 16);
        u87 = u87 - 8;
    end;

    if p81.edit == "Friends" then
        add("Remove", "Remove", 112, FriendsChrome.keys.Danger);
    elseif p81.edit == "Sent" then
        add("Cancel", "Cancel requests", 159, FriendsChrome.keys.Danger);
    else
        add("Accept", "Accept", u79 < 360 and 80 or 94, FriendsChrome.keys.Primary);
        add("Decline", "Decline", u79 < 360 and 80 or 94, FriendsChrome.keys.Secondary);
    end;

    label(u86, tostring(u84) .. " selected", 12, 0, u87 - 12, u85, u79 < 360 and 13 or 16, nil, true);

    return u85;
end;

local function details(p93: userdata, u94: table, p95: number, p96: number, p97: boolean, p98: boolean, p99: table, u100: table) -- Line: 154
    -- upvalues: FriendsChrome (copy), hit (copy), icon (copy), label (copy), scene (copy), key (copy)
    p93:ClearAllChildren();
    local v101;

    if p99.detail and p99.detail.id == u94.id then
        v101 = p99.detail;
    else
        v101 = nil;
    end;

    local v102 = v101 and v101.world and (not v101.here and v101.online) and not v101.error;
    local v103 = (v102 or v101 and v101.error) and ((p98 or p95 < 360) and 44 or 52) or 0;
    local v104 = p97 and 50 or 0;
    local v105 = p98 and 0 or math.round(p95 * 96 / 224);
    local v106 = v103 + 66 + 44 + 18;

    if not p97 and p96 < v105 + v106 then
        v105 = math.max(0, p96 - v106);
    end;

    local v107 = v105 < 90 and 0 or v105;
    local v108;

    if p97 then
        v108 = math.max(p96, v104 + v107 + v106 + 88);
    else
        v108 = math.max(p96, v106);
    end;

    local v109 = FriendsChrome.scroll(p93, "Profile", 0, 0, p95, p96, v108);

    if p97 then
        local v110 = hit(v109, "Back", 0, 0, 108, 50, function() -- Line: 167
            -- upvalues: u100 (copy)
            u100.act("Back");
        end);
        icon(v110, "back", 16, 15, 20);
        label(v110, "Back", 44, 0, 59, 50, 16, nil, true);
    end;

    if v107 > 0 then
        scene(v109, 0, v104, p95, v107, u94, u100);
    end;

    local v111 = v104 + v107;
    local v112;

    if p97 then
        v112 = 24;
    else
        local math_floor_ret = math.floor((v108 - v111 - 66 - v103 - 44) / (v103 > 0 and 4 or 3));
        v112 = math.max(4, math_floor_ret);
    end;

    local v113 = v111 + (p97 and 34 or v112);
    FriendsChrome.title(v109, u94.title or u94.name, 8, v113, p95 - 16, 34, p98 and 22 or (p95 < 365 and 24 or 27));
    local v114;

    if v101 and v101.error then
        v114 = v101.error;
    elseif v101 and not v101.online then
        v114 = "Offline";
    elseif v101 and v101.here then
        v114 = "In your world";
    elseif v101 and v101.world then
        v114 = v101.world;
    else
        v114 = v101 and "Online · Location unavailable" or (u94.online and "Finding location..." or "Offline");
    end;

    if v102 then
        local v115 = p98 and 16 or 18;
        local v116 = math.ceil(#v114 * v115 * 0.74) + 5;
        local math_min_ret = math.min(p95 - 46, v116);
        icon(v109, "world", (p95 - math_min_ret - 30) / 2, v113 + 38, 24);
        label(v109, v114, (p95 - math_min_ret + 30) / 2, v113 + 34, math_min_ret, 32, v115, FriendsChrome.gold);
    else
        label(v109, v114, 6, v113 + 34, p95 - 12, 32, p98 and 14 or 16, FriendsChrome.ice, false, true);
    end;

    local v117 = v113 + 66 + v112;

    if v103 > 0 then
        local math_min_ret = math.min(292, p95 - 24);

        if v102 then
            key(v109, "Warp", "Warp to friend", (p95 - math_min_ret) / 2, v117, math_min_ret, v103, function() -- Line: 191
                -- upvalues: u100 (copy), u94 (copy)
                u100.act("Warp", u94.id);
            end, FriendsChrome.keys.Primary, (p98 or p95 < 330) and 17 or 20, "portal", p98 and 32 or 36);
        else
            key(v109, "Retry", "Retry", (p95 - math_min_ret) / 2, v117, math_min_ret, v103, function() -- Line: 194
                -- upvalues: u100 (copy), u94 (copy)
                u100.act("RetryDetail", u94.id);
            end);
        end;

        v117 = v117 + (v103 + v112);
    end;

    label(hit(v109, "RemoveFriend", (p95 - 174) / 2, v117, 174, 44, function() -- Line: 198
        -- upvalues: u100 (copy), u94 (copy)
        u100.act("Remove", u94.id);
    end), "Remove friend", 0, 0, 174, 44, 16, FriendsChrome.ice);
end;

local function roster(p118: userdata, u119: number, p120: number, u121: boolean, u122: boolean, u123: table, u124: table) -- Line: 201
    -- upvalues: footer (copy), frame (copy), u2 (copy), FriendsChrome (copy), hit (copy), icon (copy), key (copy), u3 (copy), Color3_fromRGB (copy), details (copy), checkbox (copy), label (copy)
    local u125 = p120 - footer(p118, u119, p120, u123, u124, u122);
    local v126 = (u121 or u122) and 12 or (u119 < 920 and 15 or 22);
    local u127;

    if u121 or u123.edit then
        u127 = u119;
    else
        u127 = math.floor(u119 * 0.54);
    end;

    local u128 = frame(p118, "Roster", 0, 0, u127, u125, u2);
    local v129 = u122 and 8 or (u119 < 920 and 14 or 18);
    local u130 = u122 and 44 or 46;
    local u131 = u127 - v126 * 2;
    local v132 = u131 < 306 and 63 or (u131 < 370 and 79 or 96);
    local u133 = u131 - v132 - 10;
    local u134 = FriendsChrome.input(u128, "Search", "Search friends", u123.query, v126, v129, u133, u130, true);
    local u135 = hit(u128, "Clear", v126 + u133 - 44, v129, 44, u130, function() -- Line: 212
        -- upvalues: u134 (copy)
        u134.Text = "";
    end);
    icon(u135, "close", 9, (u130 - 26) / 2, 26);
    key(u128, "Edit", u123.edit and "Done" or "Edit", u127 - v126 - v132, v129, v132, u130, function() -- Line: 214
        -- upvalues: u124 (copy)
        u124.act("Edit", "Friends");
    end, nil, 16, not u123.edit and v132 > 68 and "pencil" or nil, 20);
    local v136 = v129 + u130 + (u122 and 7 or 12);
    local u137 = u125 - v136 - (u122 and 8 or 12);
    local u138 = frame(u128, "Results", v126, v136, u131, u137);
    local v139;

    if u121 then
        v139 = u119;
    else
        v139 = u119 - u127;
    end;

    local u140 = frame(p118, "FriendDetails", u121 and 0 or u127, 0, v139, u125, u3);

    if not (u121 or u123.edit) then
        frame(p118, "Divider", u127, 0, 2, u125, Color3_fromRGB(52, 102, 122)).ZIndex = 5;
    end;

    local u141 = nil;

    local function refreshDetails() -- Line: 223
        -- upvalues: u140 (copy), u141 (ref), details (ref), u121 (copy), u119 (copy), u127 (copy), u125 (ref), u122 (copy), u123 (copy), u124 (copy)
        if u140.Visible and u141 then
            local v142;

            if u121 then
                v142 = u119;
            else
                v142 = u119 - u127;
            end;

            details(u140, u141, v142, u125, u121, u122, u123, u124);
        end;
    end;

    local function rebuild() -- Line: 228
        -- upvalues: u138 (copy), u135 (copy), u134 (copy), u133 (copy), u130 (copy), u123 (copy), u141 (ref), u140 (copy), u121 (copy), u128 (copy), u122 (copy), u137 (copy), FriendsChrome (ref), u131 (copy), hit (ref), u124 (copy), Color3_fromRGB (ref), frame (ref), checkbox (ref), u119 (copy), label (ref), icon (ref), details (ref), u127 (copy), u125 (ref)
        u138:ClearAllChildren();
        u135.Visible = u134.Text ~= "";
        u134.Size = UDim2.fromOffset(u133 - (u135.Visible and 84 or 46), u130);
        local string_lower_ret = string.lower(u123.query:match("^%s*(.-)%s*$") or "");
        local v143 = {};
        u141 = nil;

        for _, v in u123.groups.Friends do
            if string.find(string.lower(v.name), string_lower_ret, 1, true) then
                table.insert(v143, v);

                if v.id == u123.selected then
                    u141 = v;
                end;
            end;
        end;

        u141 = u141 or v143[1];
        local v144;

        if u141 then
            v144 = u141.id;
        else
            v144 = nil;
        end;

        u123.selected = v144;
        local v145 = not u123.edit;

        if v145 then
            if u141 == nil then
                v145 = false;
            else
                v145 = not u121 or u123.inspect;
            end;
        end;

        u140.Visible = v145;
        u128.Visible = not (u121 and u140.Visible);

        if not u140.Visible then
            u140:ClearAllChildren();
        end;

        if u128.Visible then
            local v146 = u122 and 3 or 4;
            local v147 = (u137 + v146) / math.max(1, #v143);
            local v148 = math.floor(v147) - v146;
            local math_clamp_ret = math.clamp(v148, u122 and 46 or 54, u121 and 72 or 70);

            if u122 and #v143 >= 2 then
                local math_floor_ret = math.floor((u137 - v146) / 2);
                math_clamp_ret = math.clamp(math_floor_ret, 46, 56);
            end;

            local math_max_ret = math.max(0, #v143 * (math_clamp_ret + v146) - v146);
            local v149 = FriendsChrome.scroll(u138, "FriendsList", 0, 0, u131, u137, math_max_ret);
            local v150 = u131 - (u137 < math_max_ret and 7 or 0);

            for i, v in v143 do
                local v151;

                if u123.edit then
                    v151 = u123.checked[v.id];
                else
                    v151 = not u121 and v.id == u123.selected;
                end;

                local v152 = "Friend_" .. v.id;

                local function v153() -- Line: 255
                    -- upvalues: u124 (ref), v (copy)
                    u124.act("Pick", v.id);
                end;

                local v154;

                if v151 then
                    v154 = Color3_fromRGB(25, 93, 115);
                else
                    v154 = nil;
                end;

                local v155 = hit(v149, v152, 0, (i - 1) * (math_clamp_ret + v146), v150, math_clamp_ret, v153, v154);

                if v151 then
                    FriendsChrome.outline(v155, Color3_fromRGB(121, 215, 238));
                else
                    frame(v155, "Divider", 0, math_clamp_ret - 2, v150, 2, FriendsChrome.line);
                end;

                local v156 = v150 < 305;
                local v157 = v156 and 4 or 9;

                if u123.edit then
                    checkbox(v155, v157, math_clamp_ret, v151 == true);
                    v157 = v157 + 32;
                end;

                local v158 = v156 and 36 or (u122 and 40 or 46);
                u124.portrait(frame(v155, "Portrait", v157, (math_clamp_ret - v158) / 2, v158, v158), v, true);
                local v159 = v157 + (v158 + (u119 < 920 and 9 or 14));
                local v160 = not u123.edit and not v156;
                local v161 = v150 - (v160 and 36 or 9) - (v150 < 370 and 70 or 86);
                FriendsChrome.title(v155, v.title or v.name, v159, 0, v161 - v159 - 4, math_clamp_ret, (v156 or u122) and 16 or (u121 and 17 or (u119 < 920 and 18 or 20)), true);
                FriendsChrome.dot(v155, v161, math_clamp_ret / 2 - 6, v.online);
                local v162;

                if v.online then
                    v162 = FriendsChrome.mint;
                else
                    v162 = FriendsChrome.dim;
                end;

                label(v155, v.online and "Online" or "Offline", v161 + 17, 0, v150 - v161 - 19, math_clamp_ret, v150 < 370 and 14 or 16, v162, true, true);

                if v160 then
                    local v163;

                    if v151 then
                        v163 = FriendsChrome.gold;
                    else
                        v163 = Color3_fromRGB(132, 177, 196);
                    end;

                    icon(v155, "arrow", v150 - 26, math_clamp_ret / 2 - 8, 16, v163);
                end;
            end;

            if #v143 == 0 then
                label(v149, "No matches", 0, math.max(0, u137 / 2 - 30), v150, 26, 19, FriendsChrome.gold);
                label(v149, "Try another name.", 0, math.max(26, u137 / 2), v150, 26, 16, FriendsChrome.ice, false, true);
            end;

            u124.scroll(v149);
        end;

        if u140.Visible and u141 then
            local v164;

            if u121 then
                v164 = u119;
            else
                v164 = u119 - u127;
            end;

            details(u140, u141, v164, u125, u121, u122, u123, u124);
        end;

        local v165;

        if u140.Visible then
            v165 = u123.selected;
        else
            v165 = nil;
        end;

        u124.inspect(v165);
    end;

    u134:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 284
        -- upvalues: u134 (copy), u123 (copy), u124 (copy), rebuild (copy)
        if not u134.Parent then
            return;
        end;

        u123.query = u134.Text;
        u124.act("ResetScroll");
        rebuild();
    end);
    rebuild();

    return refreshDetails;
end;

local function addView(p166: userdata, p167: number, p168: number, p169: boolean, p170: boolean, u171: table, u172: table) -- Line: 294
    -- upvalues: FriendsChrome (copy), scene (copy), label (copy), key (copy)
    local v173 = u171.page == "Friends";
    local v174 = p169 and 254 or (p170 and 148 or 202);
    local v175;

    if p170 then
        v175 = 0;
    else
        local math_floor_ret = math.floor((p168 - v174) * 224 / 96);
        local math_max_ret = math.max(0, math_floor_ret);
        v175 = math.min(p167, 540, math_max_ret);
    end;

    local v176 = v175 < 210 and 0 or v175;
    local math_round_ret = math.round(v176 * 96 / 224);
    local v177 = v174 + math_round_ret;
    local v178 = FriendsChrome.scroll(p166, "AddForm", 0, 0, p167, p168, v177);
    local math_max_ret = math.max(0, (p168 - v177) / 2);

    if math_round_ret > 0 then
        scene(v178, (p167 - v176) / 2, math_max_ret, v176, math_round_ret, nil, u172);
    end;

    local v179 = math_max_ret + (math_round_ret + (p170 and 0 or 14));
    FriendsChrome.title(v178, v173 and "Add your first friend" or "Add a friend", 0, v179, p167, 36, p170 and 21 or (p169 and 22 or 27));
    local v180 = v179 + (p170 and 31 or 39);
    label(v178, "Enter the name of an online player.", 4, v180, p167 - 8, 24, p167 < 330 and 14 or 16, FriendsChrome.ice, false, true);
    local v181 = v180 + (p170 and 32 or 40);
    local math_min_ret = math.min(504, p167 - 24);
    local v182 = (p167 - math_min_ret) / 2;
    local v183;

    if p169 then
        v183 = math_min_ret;
    else
        v183 = math_min_ret - 166;
    end;

    local u184 = FriendsChrome.input(v178, "PlayerName", "Player name", u171.add, v182, v181, v183, 46, false);

    if not p169 then
        v182 = v182 + math_min_ret - 154;
    end;

    local v185;

    if p169 then
        v185 = v181 + 58;
    else
        v185 = v181;
    end;

    local Caption = key(v178, "Send", "Send request", v182, v185, not p169 and 154 or math_min_ret, 46, function() -- Line: 313
        -- upvalues: u172 (copy)
        u172.act("Send");
    end, FriendsChrome.keys.Primary, p169 and 16 or 17):FindFirstChild("Caption");

    local function update() -- Line: 315
        -- upvalues: u171 (copy), u184 (copy), Caption (copy)
        u171.add = u184.Text;
        local string_lower_ret = string.lower(string.match(u171.add, "^%s*(.-)%s*$") or "");
        Caption.Text = "Send request";

        for _, v in u171.groups.Received do
            if string.lower(v.name) == string_lower_ret then
                Caption.Text = "Accept request";

                return;
            end;
        end;
    end;

    update();
    u184:GetPropertyChangedSignal("Text"):Connect(update);
    u184.FocusLost:Connect(function(p186) -- Line: 328
        -- upvalues: u184 (copy), u172 (copy)
        if p186 and u184.Parent then
            u172.act("Send");
        end;
    end);
    u184.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 325, Name: send
        -- upvalues: u184 (copy), u172 (copy)
        if u184.Parent then
            u172.act("Send");
        end;
    end);
    local v187 = label(v178, "", 10, v181 + (p169 and 116 or 52), p167 - 20, p169 and 50 or 30, p169 and 14 or 15, FriendsChrome.ice, false, true);
    v187.RichText = true;
    v187.TextWrapped = true;
    v187.Text = "Or use the wrench on a nearby player and choose <font color=\"#ffdf86\"><b>Add as Friend</b></font>.";
end;

local function queue(p188: userdata, p189: number, p190: number, u191: boolean, u192: boolean, u193: table, u194: table) -- Line: 337
    -- upvalues: footer (copy), FriendsChrome (copy), label (copy), hit (copy), checkbox (copy), key (copy), frame (copy)
    local v195 = p190 - footer(p188, p189, p190, u193, u194, u192);
    local u196 = u192 and not u193.edit;

    if u196 then
        if u193.page == "Requests" then
            u196 = p189 >= 690;
        else
            u196 = false;
        end;
    end;

    local v197 = math.min(p189, 780) - ((u191 or u192) and 24 or 44);
    local u198;

    if u196 then
        u198 = math.floor((v197 - 24) / 2);
    else
        u198 = v197;
    end;

    local u199 = FriendsChrome.scroll(p188, u193.page .. "List", (p189 - v197) / 2, 0, v197, v195, 0);
    local u200 = u192 and 0 or 14;
    local u201 = 0;

    local function bucket(u202: string, p203: string, p204: number) -- Line: 345
        -- upvalues: u193 (copy), u198 (copy), label (ref), u199 (copy), u200 (ref), u192 (copy), FriendsChrome (ref), u194 (copy), hit (ref), u191 (copy), u196 (copy), checkbox (ref), key (ref), frame (ref), u201 (ref)
        local v205 = u193.groups[u202];
        local v206 = u202 == "Ignored";
        local v207 = p204 + u198 - 6;
        label(u199, string.format("%s (%d)", p203, #v205), p204, u200, u198 - 75, 44, u192 and 17 or 20, FriendsChrome.gold, true);

        if not v206 and #v205 > 0 then
            local v208 = u193.edit and "Done" or "Select";
            label(hit(u199, u202 .. "Select", v207 - 72, u200, 72, 44, function() -- Line: 351
                -- upvalues: u194 (ref), u202 (copy)
                u194.act("Edit", u202);
            end), v208, 0, 0, 72, 44, 16, FriendsChrome.ice);
        end;

        u200 = u200 + (u192 and 44 or 48);

        if #v205 == 0 then
            label(u199, u202 == "Received" and "No incoming requests." or "No outgoing requests.", p204, u200, u198, 32, 15, FriendsChrome.ice, true, true);
            u200 = u200 + 32;
        end;

        for _, v in v205 do
            local v209 = u193.edit ~= nil;
            local v210;

            if u202 == "Received" then
                v210 = true;
            elseif v206 then
                v210 = v.friend;
            else
                v210 = v206;
            end;

            local v211 = u191;

            if v211 then
                if v210 then
                    v211 = not v209;
                else
                    v211 = v210;
                end;
            end;

            local v212 = v211 and 120 or (u192 and 58 or 74);
            local v213 = u200 + (v211 and 32 or v212 / 2);
            local v214 = u196 and 36 or 44;
            local v215, v216;

            if v209 then
                checkbox(hit(u199, "Pick_" .. v.id, p204, u200, u198 - 6, v212, function() -- Line: 370
                    -- upvalues: u194 (ref), v (copy)
                    u194.act("Pick", v.id);
                end), 1, v212, u193.checked[v.id] == true);
                v215 = p204 + 34;
                v216 = v207;
            else
                local v217;

                if v211 then
                    v217 = u200 + 64;
                else
                    v217 = v213 - 22;
                end;

                local v218;

                if v211 then
                    v218 = math.floor((u198 - 14) / 2);
                else
                    v218 = u196 and 76 or 110;
                end;

                local v219;

                if v211 then
                    v219 = p204;
                else
                    v219 = v207 - v218 * 2 - 10;
                end;

                local function op(u220: string) -- Line: 377
                    -- upvalues: u194 (ref), v (copy)
                    return function() -- Line: 377
                        -- upvalues: u194 (ref), u220 (copy), v (ref)
                        u194.act(u220, v.id);
                    end;
                end;

                if u202 == "Received" then
                    local u221 = "Accept";
                    key(u199, "Accept_" .. v.id, "Accept", v219, v217, v218, 44, function() -- Line: 377
                        -- upvalues: u194 (ref), u221 (copy), v (copy)
                        u194.act(u221, v.id);
                    end, FriendsChrome.keys.Primary, u196 and 14 or 16);
                    local u222 = "Decline";
                    key(u199, "Decline_" .. v.id, "Decline", v207 - v218, v217, v218, 44, function() -- Line: 377
                        -- upvalues: u194 (ref), u222 (copy), v (copy)
                        u194.act(u222, v.id);
                    end, nil, u196 and 14 or 16);
                elseif u202 == "Sent" then
                    v219 = v207 - 144;
                    local u223 = "Cancel";
                    key(u199, "Cancel_" .. v.id, "Cancel request", v219, v217, 144, 44, function() -- Line: 377
                        -- upvalues: u194 (ref), u223 (copy), v (copy)
                        u194.act(u223, v.id);
                    end, nil, 15);
                else
                    if v211 then
                        v219 = p204;
                    else
                        v219 = v207 - (v210 and 286 or 144);
                    end;

                    local u224 = "Unignore";
                    key(u199, "Restore_" .. v.id, "Stop ignoring", v219, v217, not v211 and 144 or v218, 44, function() -- Line: 377
                        -- upvalues: u194 (ref), u224 (copy), v (copy)
                        u194.act(u224, v.id);
                    end, nil, 15);

                    if v210 then
                        local v225 = not v211 and 136 or v218;
                        local u226 = "Remove";

                        local function v227() -- Line: 377
                            -- upvalues: u194 (ref), u226 (copy), v (copy)
                            u194.act(u226, v.id);
                        end;

                        label(hit(u199, "Remove_" .. v.id, v207 - v225, v217, v225, 44, v227), "Remove friend", 0, 0, v225, 44, u191 and 14 or 16 or 16, FriendsChrome.ice);
                    end;
                end;

                if v211 then
                    v215 = p204;
                    v216 = v207;
                else
                    v216 = v219 - 8;
                    v215 = p204;
                end;
            end;

            u194.portrait(frame(u199, "Portrait", v215, v213 - v214 / 2, v214, v214), v, true);
            local v228 = v215 + (v214 + (u196 and 5 or 10));
            local v229;

            if v206 then
                v229 = v.friend;
            else
                v229 = v206;
            end;

            FriendsChrome.title(u199, v.title or v.name, v228, v213 - (v229 and 23 or 15), v216 - v228, 30, u196 and 16 or (u191 and 17 or 20), true);

            if v229 then
                label(u199, "Friend", v228, v213 + 4, v216 - v228, 20, 14, FriendsChrome.ice, true, true);
            end;

            u200 = u200 + v212;
            frame(u199, "Divider", p204, u200 - 2, u198 - 6, 2, FriendsChrome.line);
        end;

        u201 = math.max(u201, u200);
    end;

    if u193.page == "Ignored" then
        bucket("Ignored", "Ignored players", 0);
    elseif u193.edit then
        bucket(u193.edit, u193.edit, 0);
    else
        bucket("Received", "Received", 0);

        if u196 then
            u200 = 0;
        else
            u200 = u200 + 16;
        end;

        bucket("Sent", "Sent", not u196 and 0 or u198 + 24);
    end;

    u199.CanvasSize = UDim2.fromOffset(0, u201 + 10);
    u194.scroll(u199);
end;

local function settings(p230: userdata, p231: number, p232: number, p233: boolean, p234: boolean, p235: table, u236: table) -- Line: 416
    -- upvalues: FriendsChrome (copy), hit (copy), icon (copy), label (copy), frame (copy), key (copy)
    local math_min_ret = math.min(p231 - 24, 590);
    local v237 = (p231 - math_min_ret) / 2;
    local v238 = p234 and 50 or (p233 and 104 or 88);
    local v239 = v238 * 2 + (p234 and 58 or 150);
    local v240 = FriendsChrome.scroll(p230, "SettingsView", 0, 0, p231, p232, v239);
    local math_max_ret = math.max(0, (p232 - v239) / 2);

    if not p234 then
        FriendsChrome.title(v240, "Friend settings", v237, math_max_ret, math_min_ret, 42, p233 and 24 or 27);
        math_max_ret = math_max_ret + 54;
    end;

    local v241 = false;

    for i, v in { "shareLocation", "notifications" } do
        local v242 = p235.draft[v];
        v241 = v242 ~= p235.options[v] and true or v241;
        local v243 = hit(v240, v, v237, math_max_ret, math_min_ret, v238, function() -- Line: 431
            -- upvalues: u236 (copy), v (copy)
            u236.act("Toggle", v);
        end);
        local v244 = p233 and 0 or 42;

        if not p233 then
            icon(v243, i == 1 and "world" or "chat", 0, v238 / 2 - 14, 28);
        end;

        label(v243, i == 1 and "Show location to friends" or "Friend notifications", v244, p234 and 0 or 6, math_min_ret - v244 - 76, not p234 and 34 or v238, p233 and 15 or 17, nil, true).TextWrapped = true;

        if not p234 then
            local v245 = label(v243, i == 1 and "Friends can see your world and warp to you when it\'s available." or "Get alerts for friend requests and new friends.", v244, 40, math_min_ret - v244 - 74, v238 - 43, p233 and 14 or 15, FriendsChrome.ice, true, true);
            v245.TextWrapped = true;
            v245.TextYAlignment = Enum.TextYAlignment.Top;
        end;

        local v246;

        if v242 then
            v246 = FriendsChrome.keys.Primary;
        else
            v246 = FriendsChrome.keys.Disabled;
        end;

        local v247 = frame(v243, "Switch", math_min_ret - 65, v238 / 2 - 16, 65, 32, v246);
        frame(v247, "Thumb", v242 and 39 or 5, 5, 21, 22, FriendsChrome.white);
        label(v247, v242 and "On" or "Off", v242 and 2 or 27, 0, 36, 32, 15);
        frame(v243, "Divider", 0, v238 - 2, math_min_ret, 2, FriendsChrome.line);
        math_max_ret = math_max_ret + v238;
    end;

    local v248 = math_max_ret + (p234 and 8 or 36);
    key(v240, "Cancel", "Cancel", p231 / 2 - 133, v248, 96, 46, function() -- Line: 451
        -- upvalues: u236 (copy)
        u236.act("Page", "Friends");
    end);

    local function v249() -- Line: 452
        -- upvalues: u236 (copy)
        u236.act("Save");
    end;

    local v250;

    if v241 then
        v250 = FriendsChrome.keys.Primary;
    else
        v250 = FriendsChrome.keys.Disabled;
    end;

    key(v240, "Save", "Save changes", p231 / 2 - 25, v248, 158, 46, v249, v250);
end;

function v1.Draw(p251: userdata, p252: number, p253: number, p254: boolean, p255: boolean, p256: table, u257: table) -- Line: 455
    -- upvalues: header (copy), frame (copy), label (copy), FriendsChrome (copy), key (copy), addView (copy), roster (copy), settings (copy), icon (copy), queue (copy), Color3_fromRGB (copy), GameConsole (copy)
    p251:ClearAllChildren();
    local v258 = header(p251, p252, p254, p255, p256, u257);
    local v259 = frame(p251, "Content", 0, v258, p252, p253 - v258);
    v259.ClipsDescendants = true;
    local v260 = p253 - v258;
    local v261 = nil;

    if p256.error or p256.page == "Loading" then
        label(v259, p256.error and "Friends unavailable" or "Loading friends...", 0, v260 / 2 - 65, p252, 38, 22);

        if p256.error then
            label(v259, p256.error, 10, v260 / 2 - 25, p252 - 20, 44, 15, FriendsChrome.ice, false, true).TextWrapped = true;
            key(v259, "Retry", "Retry", p252 / 2 - 70, v260 / 2 + 26, 140, 44, function() -- Line: 467
                -- upvalues: u257 (copy)
                u257.act("Retry");
            end, FriendsChrome.keys.Primary);
        end;
    elseif p256.page == "Add" or p256.page == "Friends" and #p256.groups.Friends == 0 then
        addView(v259, p252, v260, p254, p255, p256, u257);
    elseif p256.page == "Friends" then
        v261 = roster(v259, p252, v260, p254, p255, p256, u257);
    elseif p256.page == "Settings" then
        settings(v259, p252, v260, p254, p255, p256, u257);
    else
        local v262 = p256.page == "Ignored";

        if (not v262 or #p256.groups.Ignored ~= 0) and (v262 or #p256.groups.Received + #p256.groups.Sent ~= 0) then
            queue(v259, p252, v260, p254, p255, p256, u257);
        else
            local v263 = v260 / 2 - (p255 and 32 or 0);

            if not p255 then
                icon(v259, v262 and "ban" or "clear", p252 / 2 - 32, v263 - 80, 64);
            end;

            label(v259, v262 and "No ignored players" or "No pending requests", 0, v263, p252, 36, p254 and 21 or 25);
            label(v259, v262 and "Players you ignore will appear here." or "New friend requests will appear here.", 6, v263 + 38, p252 - 12, 42, 15, FriendsChrome.ice, false, true).TextWrapped = true;
        end;
    end;

    if p256.confirm then
        local v264 = frame(p251, "Confirm", 0, 0, p252, p253, Color3_fromRGB(3, 8, 20));
        v264.BackgroundTransparency = 0.28;
        v264.ZIndex = 10;
        v264.Active = true;
        local math_min_ret = math.min(420, p252 - 10);
        local v265 = GameConsole.Box("ImageLabel", v264, "ConfirmBox", FriendsChrome.deep, 0);
        FriendsChrome.place(v265, (p252 - math_min_ret) / 2, (p253 - 174) / 2, math_min_ret, 174);
        label(v265, p256.confirm.text, 12, 10, math_min_ret - 24, 88, p254 and 17 or 20).TextWrapped = true;
        local v266 = ({
            Remove = "Remove",
            Cancel = "Cancel requests",
            Decline = "Decline"
        })[p256.confirm.op] or "Confirm";
        key(v265, "Keep", "Keep", math_min_ret / 2 - 125, 103, 90, 46, function() -- Line: 499
            -- upvalues: u257 (copy)
            u257.act("Back");
        end);
        key(v265, "ConfirmAction", v266, math_min_ret / 2 - 23, 103, 148, 46, function() -- Line: 500
            -- upvalues: u257 (copy)
            u257.act("Confirm");
        end, FriendsChrome.keys.Danger, 15);
    end;

    return v261;
end;

return v1;