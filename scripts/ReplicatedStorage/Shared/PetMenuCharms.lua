-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local PetUiKit = require(script_Parent.PetUiKit);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local StarlightCharmsConfig = require(script_Parent.StarlightCharmsConfig);
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local v1 = {};
local u2 = { "All", "Flare", "Mender", "Bulwark", "Beacon" };
local MATS = PetMenuTheme.MATS;
local u3 = PetMenuTheme.PANEL_EDGE + PetMenuTheme.PANEL_SHADOW;
local u4 = u3 + 4;

local function bagOf(p5) -- Line: 21
    return p5.charms or {};
end;

local function equippedCharmFor(p6: any, p7: number) -- Line: 25
    -- upvalues: PetMenuTheme (copy), StarlightCharmsConfig (copy)
    local v8 = p6.charms or {};
    local v9 = PetMenuTheme.RosterEntryOf(p6, p7);
    local v10;

    if v9 and (typeof(v9.charmUid) == "string" and v9.charmUid ~= "") then
        v10 = v9.charmUid;
    else
        v10 = nil;
    end;

    if v10 and (v8[v10] and StarlightCharmsConfig.Get(v8[v10].charmId)) then
        return v8[v10];
    end;

    return nil;
end;

local function countOwnedCharms(p11) -- Line: 35
    -- upvalues: StarlightCharmsConfig (copy)
    local v12 = 0;

    for _, v in pairs(p11.charms or {}) do
        if StarlightCharmsConfig.Get(v.charmId) then
            v12 = v12 + 1;
        end;
    end;

    return v12;
end;

local function charmSalvageRefund(p13: number) -- Line: 45
    return p13 >= 5 and 80 or (p13 == 4 and 35 or 15);
end;

local function sortedBag(p14: any, u15: number, p16: string?, p17: string) -- Line: 54
    -- upvalues: StarlightCharmsConfig (copy)
    local v18 = {};

    for _, v in pairs(p14.charms or {}) do
        local v19 = StarlightCharmsConfig.Get(v.charmId);

        if v19 and not (p16 and (p16 ~= "" and (p16 ~= "All" and v19.role ~= p16))) then
            table.insert(v18, v);
        end;
    end;

    local u20 = p17 == "level";
    table.sort(v18, function(p21, p22) -- Line: 65
        -- upvalues: u15 (copy), StarlightCharmsConfig (ref), u20 (copy)
        local v23 = p21.equippedPetId == u15 and 1 or 0;
        local v24 = p22.equippedPetId == u15 and 1 or 0;

        if v23 ~= v24 then
            return v24 < v23;
        end;

        local v25 = StarlightCharmsConfig.Get(p21.charmId);
        local v26 = StarlightCharmsConfig.Get(p22.charmId);

        if u20 then
            if p21.level ~= p22.level then
                return p21.level > p22.level;
            end;

            if v25.rarity ~= v26.rarity then
                return v25.rarity > v26.rarity;
            end;
        else
            if v25.rarity ~= v26.rarity then
                return v25.rarity > v26.rarity;
            end;

            if p21.level ~= p22.level then
                return p21.level > p22.level;
            end;
        end;

        if p21.superimpose == p22.superimpose then
            return p21.uid < p22.uid;
        end;

        return p21.superimpose > p22.superimpose;
    end);

    return v18;
end;

local function findSuperimposeDupes(p27, p28) -- Line: 84
    local v29 = 0;
    local v30 = {};

    for i, v in pairs(p27.charms or {}) do
        if i ~= p28.uid and v.charmId == p28.charmId then
            if v.locked or v.equippedPetId ~= nil then
                v29 = v29 + 1;
            else
                table.insert(v30, v);
            end;
        end;
    end;

    table.sort(v30, function(p31, p32) -- Line: 99
        if p31.level ~= p32.level then
            return p31.level < p32.level;
        end;

        if p31.superimpose == p32.superimpose then
            return p31.uid < p32.uid;
        end;

        return p31.superimpose < p32.superimpose;
    end);

    return v30, v29;
end;

local function makeBodyScroller(p33: userdata, p34: string, p35: number, p36: number, p37: number, p38: number) -- Line: 110
    -- upvalues: PetMenuTheme (copy), u3 (copy)
    local math_max_ret = math.max(p35, PetMenuTheme.PANEL_EDGE);
    local math_max_ret2 = math.max(p36, u3);
    local v39 = PetMenuTheme.Scroller(p33, p34, false, 7);
    v39.Position = UDim2.fromOffset(0, math_max_ret);
    v39.Size = UDim2.new(1, -u3, 1, -(math_max_ret + math_max_ret2));
    v39.ClipsDescendants = true;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, p37);
    UIPadding.PaddingRight = UDim.new(0, (math.max(0, p37 + 6 - u3)));
    UIPadding.PaddingTop = UDim.new(0, (math.max(4, 10 - (math_max_ret - p35))));
    UIPadding.PaddingBottom = UDim.new(0, 12);
    UIPadding.Parent = v39;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p38);
    UIListLayout.Parent = v39;

    return v39;
end;

local function addAutoWrap(p40: userdata, p41: number, p42: string, p43: string, p44, p45: number, p46: boolean?) -- Line: 134
    -- upvalues: PetMenuTheme (copy)
    local v47 = PetMenuTheme.Wrapped(p40, p42, p43, p44, p45, p46, 9);
    v47.LayoutOrder = p41;
    v47.Size = UDim2.new(1, 0, 0, 0);
    v47.AutomaticSize = Enum.AutomaticSize.Y;

    return v47;
end;

local function addDivider(p48: userdata, p49: number) -- Line: 142
    -- upvalues: PetMenuTheme (copy)
    local v50 = PetMenuTheme.Solid(p48, "Div_" .. p49, PetMenuTheme.LINE, 0.78, 7);
    v50.LayoutOrder = p49;
    v50.Size = UDim2.new(1, 0, 0, 1);
end;

local function smallSlot(p51: userdata, p52: string, p53, p54: number?) -- Line: 149
    -- upvalues: PetMenuTheme (copy)
    local v55 = PetMenuTheme.Slot(p51, p52, p53, p54);
    local Skin = v55:FindFirstChild("Skin");

    if Skin and Skin:IsA("ImageLabel") then
        Skin.SliceScale = 1;
    end;

    return v55;
end;

local function makeKey(p56: userdata, p57: string, p58: string, p59: number, p60: boolean, p61: function) -- Line: 159
    -- upvalues: PetMenuTheme (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p57;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.ZIndex = 7;
    TextButton.Parent = p56;
    local v62 = PetMenuTheme.Label(TextButton, "Label", p58, PetMenuTheme.WHITE, p59, true, 9);
    v62.TextXAlignment = Enum.TextXAlignment.Center;
    v62.Position = UDim2.fromOffset(8, 0);
    v62.Size = UDim2.new(1, -(16 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    PetMenuTheme.TextShadow(v62);
    local Chrome = PetMenuTheme.Chrome;
    local v63 = {
        active = p60
    };
    local v64;

    if p60 then
        v64 = PetMenuTheme.KEY_TINT_ON;
    else
        v64 = PetMenuTheme.KEY_TINT;
    end;

    v63.tint = v64;
    v63.hoverFn = p61;
    Chrome(TextButton, "raised", v63);

    return TextButton, v62;
end;

local function addStatBlock(p65: userdata, p66: number, p67: number, p68: number, p69: number, p70: number, p71: number, p72: number?, p73: number?, p74: number?) -- Line: 184
    -- upvalues: PetMenuTheme (copy)
    local math_max_ret = math.max(24, p68 + 10);
    local v75 = PetMenuTheme.Slot(p65, "Stats_" .. p66, PetMenuTheme.SLOT_TINT, 8);
    v75.LayoutOrder = p66;
    v75.Size = UDim2.new(1, 0, 0, math_max_ret * 3 + 4 + 16);
    local math_max_ret2 = math.max(80, p67 - 20);
    local v76 = PetMenuTheme.Blank(v75, "Rows", 9);
    v76.Position = UDim2.fromOffset(10, 8);
    v76.Size = UDim2.fromOffset(math_max_ret2, math_max_ret * 3 + 4);

    local function deltaStr(p77: number, p78: number?) -- Line: 207
        -- upvalues: PetMenuTheme (ref)
        if not p78 then
            return nil;
        end;

        local v79 = p78 - p77;

        if v79 <= 0 then
            return nil;
        end;

        return "+" .. PetMenuTheme.Commas(v79);
    end;

    local StatRow = PetMenuTheme.StatRow;
    local v80 = "+" .. PetMenuTheme.Commas(p69);
    local v81;

    if p72 then
        local v82 = p72 - p69;

        if v82 <= 0 then
            v81 = nil;
        else
            v81 = "+" .. PetMenuTheme.Commas(v82);
        end;
    else
        v81 = nil;
    end;

    StatRow(v76, "HP", "hp", "HP", v80, v81, 0, math_max_ret2, math_max_ret, p68, false, false, 9);
    local StatRow2 = PetMenuTheme.StatRow;
    local v83 = "+" .. PetMenuTheme.Commas(p70);
    local v84;

    if p73 then
        local v85 = p73 - p70;

        if v85 <= 0 then
            v84 = nil;
        else
            v84 = "+" .. PetMenuTheme.Commas(v85);
        end;
    else
        v84 = nil;
    end;

    StatRow2(v76, "ATK", "atk", "ATK", v83, v84, math_max_ret + 2, math_max_ret2, math_max_ret, p68, false, false, 9);
    local StatRow3 = PetMenuTheme.StatRow;
    local v86 = "+" .. PetMenuTheme.Commas(p71);
    local v87;

    if p74 then
        local v88 = p74 - p71;

        if v88 <= 0 then
            v87 = nil;
        else
            v87 = "+" .. PetMenuTheme.Commas(v88);
        end;
    else
        v87 = nil;
    end;

    StatRow3(v76, "DEF", "def", "DEF", v86, v87, (math_max_ret + 2) * 2, math_max_ret2, math_max_ret, p68, false, false, 9);
end;

local function renderFloatingCharm(p89: userdata, p90: number, p91: number, p92: any, p93: any, p94: string?, p95) -- Line: 220
    -- upvalues: PetMenuTheme (copy), StarlightCharmsConfig (copy)
    local math_max_ret = math.max(96, p91 - (p94 and 28 or 8));
    local math_round_ret = math.round(p90 / 2);
    local math_round_ret2 = math.round(math_max_ret / 2);
    local math_min_ret = math.min(p90 - 16, math_max_ret - 12);
    local math_floor_ret = math.floor(math_min_ret);
    local math_min_ret2 = math.min(p90 - 12, math_max_ret - 12);
    local math_floor_ret2 = math.floor(math_min_ret2);
    local math_max_ret2 = math.max(72, math_floor_ret2);
    local math_min_ret3 = math.min(110, math_max_ret2);
    local math_clamp_ret = math.clamp(math_floor_ret, math_min_ret3, 320);
    local v96 = PetMenuTheme.OrbitRing(p89, math_clamp_ret, 5);
    v96.AnchorPoint = Vector2.new(0.5, 0.5);
    v96.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
    local math_max_ret3 = math.max(66, p90 - 30);
    local math_max_ret4 = math.max(88, math_max_ret - 22);
    local math_min_ret4 = math.min(math_max_ret3 / StarlightCharmsConfig.CELL_W, math_max_ret4 / StarlightCharmsConfig.CELL_H);
    local math_floor_ret3 = math.floor(math_min_ret4);
    local v97, v98;

    if math_floor_ret3 >= 2 and math_floor_ret3 * StarlightCharmsConfig.CELL_H >= math_max_ret4 * 0.68 then
        v97 = StarlightCharmsConfig.CELL_W * math_floor_ret3;
        v98 = StarlightCharmsConfig.CELL_H * math_floor_ret3;
    else
        local math_floor_ret4 = math.floor(math_max_ret3 * 4 / 3);
        v98 = math.min(math_max_ret4, math_floor_ret4);
        v97 = math.floor(v98 * 3 / 4);
    end;

    local v99 = PetMenuTheme.CharmSprite(p89, p92.id, v97, v98, 8);
    v99.AnchorPoint = Vector2.new(0.5, 0.5);
    v99.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
    v99.Rotation = PetMenuTheme.Moving() and -3 or 0;

    if p93.transition == "pick" or p93.transition == "pet" then
        PetMenuTheme.Pop(v99, 0.88);
    end;

    if p94 then
        local v100 = PetMenuTheme.Label(p89, "StageNote", p94, p95 or PetMenuTheme.MUTED, math.max(11, p93.size.text - 2), true, 9);
        v100.TextXAlignment = Enum.TextXAlignment.Center;
        v100.Position = UDim2.fromOffset(8, p91 - 24);
        v100.Size = UDim2.fromOffset(math.max(40, p90 - 16), 20);
    end;
end;

local function populateCharmDetails(p101: userdata, p102: number, u103: any, p104: any, p105: any, u106: any, p107: boolean) -- Line: 269
    -- upvalues: PetMenuTheme (copy), StarlightCharmsConfig (copy), addStatBlock (copy)
    local size = u106.size;
    local text = size.text;
    local head = size.head;
    local v108 = PetMenuTheme.RarityColor(p104.rarity);
    local v109;

    if p105 == nil then
        v109 = false;
    else
        v109 = p104.role == p105.role;
    end;

    local v110 = 1;
    local v111 = PetMenuTheme.Blank(p101, "HeadRow", 8);
    v111.LayoutOrder = v110;
    local v112 = v110 + 1;
    v111.Size = UDim2.new(1, 0, 0, 46);
    local v113 = PetMenuTheme.Wrapped(v111, "CharmName", p104.name, v108, head, true, 9);
    v113.Position = UDim2.fromOffset(0, 2);
    v113.Size = UDim2.new(1, -52, 1, -2);
    v113.TextYAlignment = Enum.TextYAlignment.Center;
    local v114 = PetMenuTheme.IconButton(v111, "LockBtn", 44, u103.locked == true, false, u106.hoverTick, 10);
    v114.AnchorPoint = Vector2.new(1, 0.5);
    v114.Position = UDim2.new(1, 0, 0.5, 0);
    local v115 = PetMenuTheme.V3Icon(v114, u103.locked and "lock" or "unlock", 24, 11);
    local v116 = PetMenuTheme.FaceCenter(44, 44);
    v115.AnchorPoint = Vector2.new(0.5, 0.5);
    v115.Position = UDim2.fromOffset(v116.X, v116.Y);
    v114.Activated:Connect(function() -- Line: 302
        -- upvalues: PetMenuTheme (ref), u106 (copy), u103 (copy)
        PetMenuTheme.PlayClick();
        u106.send("MenuCharmLock", u103.uid);
    end);
    local v117 = PetMenuTheme.Blank(p101, "MatchRow", 8);
    v117.LayoutOrder = v112;
    local v118 = v112 + 1;
    v117.Size = UDim2.new(1, 0, 0, 30);
    local v119;

    if v109 then
        v119 = PetMenuTheme.SLOT_TINT;
    else
        v119 = PetMenuTheme.KEY_TINT_GOLD;
    end;

    local v120;

    if v109 then
        v120 = PetMenuTheme.LIME;
    else
        v120 = PetMenuTheme.GOLD;
    end;

    local v121;

    if v109 then
        v121 = "Active: " .. p104.role .. " Match";
    else
        v121 = "Stats Only: Needs " .. p104.role;
    end;

    local v122 = PetMenuTheme.Slot(v117, "PathBadge", v119, 8);
    local UDim2_new = UDim2.new;
    local math_max_ret = math.max(150, #v121 * 7 + 40);
    v122.Size = UDim2_new(0, math.min(p102, math_max_ret), 0, 28);
    v122.Position = UDim2.fromOffset(0, 1);
    local v123 = PetMenuTheme.PetIcon(v122, p104.role, 16, 9);

    if v123 then
        v123.Position = UDim2.fromOffset(8, 6);
    end;

    local v124 = PetMenuTheme.Label(v122, "Text", v121, v120, math.max(11, text - 2), true, 9);
    v124.Position = UDim2.fromOffset(v123 and 28 or 10, 0);
    v124.Size = UDim2.new(1, -(v123 and 36 or 20), 1, 0);
    local v125 = PetMenuTheme.Blank(p101, "MetaRow", 8);
    v125.LayoutOrder = v118;
    local v126 = v118 + 1;
    v125.Size = UDim2.new(1, 0, 0, 22);
    PetMenuTheme.Label(v125, "Stars", string.rep("★", p104.rarity), v108, math.max(13, text), true, 9).Size = UDim2.new(0.5, 0, 1, 0);
    local v127 = PetMenuTheme.Label(v125, "Level", string.format("Lv. %d / %d", u103.level, StarlightCharmsConfig.MAX_LEVEL), PetMenuTheme.TEXT, text, true, 9);
    v127.TextXAlignment = Enum.TextXAlignment.Right;
    v127.Position = UDim2.new(0.48, 0, 0, 0);
    v127.Size = UDim2.new(0.52, 0, 1, 0);

    if p107 then
        local v128;

        if u103.equippedPetId == u106.petId then
            v128 = "Equipped on " .. PetMenuTheme.PetName(u106.data, u106.petId);
        else
            v128 = not u103.equippedPetId and "Unequipped in Bag" or "Currently worn by " .. PetMenuTheme.PetName(u106.data, u103.equippedPetId);
        end;

        local v129;

        if u103.equippedPetId == u106.petId then
            v129 = PetMenuTheme.LIME;
        elseif u103.equippedPetId then
            v129 = PetMenuTheme.GOLD;
        else
            v129 = PetMenuTheme.MUTED;
        end;

        local math_max_ret2 = math.max(11, text - 2);
        local v130 = PetMenuTheme.Wrapped(p101, "Wearer", v128, v129, math_max_ret2, true, 9);
        v130.LayoutOrder = v126;
        v130.Size = UDim2.new(1, 0, 0, 0);
        v130.AutomaticSize = Enum.AutomaticSize.Y;
        v126 = v126 + 1;
    end;

    local v131 = PetMenuTheme.Solid(p101, "Div_" .. v126, PetMenuTheme.LINE, 0.78, 7);
    v131.LayoutOrder = v126;
    v131.Size = UDim2.new(1, 0, 0, 1);
    local v132 = v126 + 1;
    local v133, v134, v135 = StarlightCharmsConfig.StatsAt(p104.id, u103.level);
    addStatBlock(p101, v132, p102, text, v133, v134, v135);
    local v136 = v132 + 1;
    local v137 = PetMenuTheme.Solid(p101, "Div_" .. v136, PetMenuTheme.LINE, 0.78, 7);
    v137.LayoutOrder = v136;
    v137.Size = UDim2.new(1, 0, 0, 1);
    local v138 = v136 + 1;
    local v139 = PetMenuTheme.Blank(p101, "PassiveHead", 8);
    v139.LayoutOrder = v138;
    local v140 = v138 + 1;
    v139.Size = UDim2.new(1, 0, 0, 30);
    local v141 = "Superimposition S" .. tostring(u103.superimpose);
    local math_floor_ret = math.floor(p102 * 0.56);
    local math_max_ret2 = math.max(120, #v141 * 7 + 22);
    local math_min_ret = math.min(math_floor_ret, math_max_ret2);
    local v142 = PetMenuTheme.Slot(v139, "SupPill", PetMenuTheme.KEY_TINT_GOLD, 8);
    v142.Size = UDim2.fromOffset(math_min_ret, 28);
    v142.Position = UDim2.fromOffset(0, 1);
    local v143 = PetMenuTheme.Label(v142, "Text", v141, PetMenuTheme.GOLD, math.max(11, text - 2), true, 9);
    v143.TextXAlignment = Enum.TextXAlignment.Center;
    v143.Size = UDim2.fromScale(1, 1);
    local v144 = PetMenuTheme.Label(v139, "PassiveName", p104.passiveName, PetMenuTheme.TEXT, text, true, 9);
    v144.Position = UDim2.fromOffset(math_min_ret + 8, 0);
    v144.Size = UDim2.new(1, -(math_min_ret + 8), 1, 0);
    local v145 = p104.describe(u103.superimpose);
    local v146;

    if v109 then
        v146 = PetMenuTheme.TEXT;
    else
        v146 = PetMenuTheme.MUTED;
    end;

    local math_max_ret3 = math.max(12, text - 1);
    local v147 = PetMenuTheme.Wrapped(p101, "PassiveDesc", v145, v146, math_max_ret3, false, 9);
    v147.LayoutOrder = v140;
    v147.Size = UDim2.new(1, 0, 0, 0);
    v147.AutomaticSize = Enum.AutomaticSize.Y;

    return v140 + 1;
end;

local function makeStickyFooter(p148: userdata, p149: number, p150: number, p151: table, p152: number, p153: function) -- Line: 395
    -- upvalues: u4 (copy), PetMenuTheme (copy), u3 (copy)
    local v154 = p150 + 8 + u4;
    local math_max_ret = math.max(p149, u4);
    local v155 = PetMenuTheme.Blank(p148, "Footer", 9);
    v155.Position = UDim2.new(0, 0, 1, -v154);
    v155.Size = UDim2.new(1, 0, 0, v154);
    local v156 = PetMenuTheme.Solid(v155, "Div", PetMenuTheme.LINE, 0.76, 9);
    v156.Position = UDim2.fromOffset(PetMenuTheme.PANEL_EDGE, 0);
    v156.Size = UDim2.new(1, -(PetMenuTheme.PANEL_EDGE + u3), 0, 1);
    local v157 = #p151;

    if v157 == 0 then
        return v154;
    end;

    for i, v in ipairs(p151) do
        local v158 = PetMenuTheme.Button(v155, v.name, v.text, v.kind, p152, p153, 6);
        v158.ZIndex = 10;

        if v157 == 1 then
            v158.Position = UDim2.fromOffset(p149, 8);
            v158.Size = UDim2.new(1, -(p149 + math_max_ret), 0, p150);
        else
            local v159 = 1 / v157;
            local v160 = i ~= 1 and 4 or p149;
            v158.Position = UDim2.new(v159 * (i - 1), v160, 0, 8);
            v158.Size = UDim2.new(v159, -(v160 + (i ~= v157 and 4 or math_max_ret)), 0, p150);
        end;

        v158.Activated:Connect(v.onClick);
    end;

    return v154;
end;

local function renderOverview(p161: userdata, u162: any, p163: number, p164: number) -- Line: 439
    -- upvalues: PetBattleConfig (copy), equippedCharmFor (copy), StarlightCharmsConfig (copy), countOwnedCharms (copy), PetMenuTheme (copy), u4 (copy), renderFloatingCharm (copy), makeStickyFooter (copy), makeBodyScroller (copy), populateCharmDetails (copy)
    local size = u162.size;
    local tier = size.tier;
    local text = size.text;
    local head = size.head;
    local petId = u162.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v165 = equippedCharmFor(u162.data, petId);
    local v166;

    if v165 then
        v166 = StarlightCharmsConfig.Get(v165.charmId);
    else
        v166 = nil;
    end;

    local v167 = countOwnedCharms(u162.data);

    if v165 and v166 then
        local uid = v165.uid;
        local v168 = 0;
        local v169 = 0;
        local v170, v171;

        if tier == "phonePortrait" then
            local math_round_ret = math.round(p164 * 0.36);
            local math_clamp_ret = math.clamp(math_round_ret, 144, 232);
            v169 = math_clamp_ret + 8;
            v170 = math.max(160, p164 - v169);
            v171 = p163;
            p164 = math_clamp_ret;
        else
            local v172 = tier == "phoneLandscape" and 10 or 14;

            if tier == "desktop" then
                local math_round_ret = math.round(p163 * 0.41);
                v171 = math.clamp(math_round_ret, 340, 424);
            elseif tier == "tablet" then
                local math_round_ret = math.round(p163 * 0.45);
                v171 = math.clamp(math_round_ret, 296, 344);
            else
                local math_round_ret = math.round(p163 * 0.56);
                local math_max_ret = math.max(270, p163 - 168);
                v171 = math.clamp(math_round_ret, 270, math_max_ret);
            end;

            p163 = math.max(130, p163 - v171 - v172);
            v168 = p163 + v172;
            v170 = p164;
        end;

        local v173 = PetMenuTheme.Blank(p161, "CharmStage", 5);
        v173.Position = UDim2.fromOffset(0, 0);
        v173.Size = UDim2.fromOffset(p163, p164);
        renderFloatingCharm(v173, p163, p164, v166, u162, nil, nil);
        local v174 = PetMenuTheme.Scrim(p161, "CharmDetails", 6, 0.16, 6);
        v174.Position = UDim2.fromOffset(v168, v169);
        v174.Size = UDim2.fromOffset(v171, v170);
        local v175 = size.compact and 12 or 16;
        local v176 = makeStickyFooter(v174, v175, size.button, {
            {
                name = "SwitchBtn",
                text = "Switch",
                kind = "dark",

                onClick = function() -- Line: 571, Name: onClick
                    -- upvalues: PetMenuTheme (ref), u162 (copy), uid (copy)
                    PetMenuTheme.PlayClick();
                    u162.state.pickedCharm = uid;
                    u162.state.charmInspectOpen = false;
                    u162.openSubView("charm_switch");
                end
            },
            {
                name = "EnhanceBtn",
                text = "Enhance",
                kind = "primary",

                onClick = function() -- Line: 582, Name: onClick
                    -- upvalues: PetMenuTheme (ref), u162 (copy), uid (copy)
                    PetMenuTheme.PlayClick();
                    u162.state.pickedCharm = uid;
                    u162.openSubView("charm_enhance");
                end
            }
        }, text, u162.hoverTick);
        local math_max_ret = math.max(120, v171 - v175 * 2 - 6);
        populateCharmDetails(makeBodyScroller(v174, "OverviewScroll", 0, v176 + 1, v175, 8), math_max_ret, v165, v166, Pet, u162, false);

        return;
    end;

    local v177 = PetMenuTheme.Blank(p161, "EmptyPedestal", 5);
    v177.Size = UDim2.fromOffset(p163, p164);
    local v178 = p164 < 310;
    local v179 = p164 < 270 and 84 or (v178 and 104 or (tier == "desktop" and 188 or 148));
    local v180;

    if v178 then
        v180 = 6;
    else
        local math_round_ret = math.round(p164 * 0.11);
        v180 = math.max(14, math_round_ret);
    end;

    local math_round_ret = math.round(p163 / 2);
    local v181 = PetMenuTheme.OrbitRing(v177, v179, 5);
    v181.AnchorPoint = Vector2.new(0.5, 0);
    v181.Position = UDim2.fromOffset(math_round_ret, v180);
    local math_round_ret2 = math.round(v179 * 0.68);
    local math_round_ret3 = math.round(math_round_ret2 * 3 / 4);
    local v182 = PetMenuTheme.Slot(v177, "EmptyCard", PetMenuTheme.SLOT_TINT, 6);
    v182.AnchorPoint = Vector2.new(0.5, 0.5);
    v182.Position = UDim2.fromOffset(math_round_ret, v180 + math.round(v179 / 2));
    v182.Size = UDim2.fromOffset(math_round_ret3, math_round_ret2);
    local V3Icon = PetMenuTheme.V3Icon;
    local math_round_ret4 = math.round(math_round_ret3 * 0.55);
    local v183 = V3Icon(v182, "charm", math.min(36, math_round_ret4), 7);
    v183.AnchorPoint = Vector2.new(0.5, 0.5);
    v183.Position = UDim2.fromScale(0.5, 0.5);
    v183.ImageTransparency = 0.25;
    local math_min_ret = math.min(p163 - 20, 420);
    local v184 = v180 + v179 + (v178 and 6 or 14);
    local math_clamp_ret = math.clamp(p164 - v184 - 6, 108, 182);
    local v185 = PetMenuTheme.Scrim(v177, "EmptyInfo", 8, 0.18, 6);
    v185.AnchorPoint = Vector2.new(0.5, 0);
    v185.Position = UDim2.fromOffset(math_round_ret, v184);
    v185.Size = UDim2.fromOffset(math_min_ret, math_clamp_ret);
    local v186 = PetMenuTheme.Label(v185, "Title", "No Starlight Charm Equipped", PetMenuTheme.TEXT, head, true, 8);
    v186.TextXAlignment = Enum.TextXAlignment.Center;
    v186.Position = UDim2.fromOffset(14, 10);
    v186.Size = UDim2.fromOffset(math_min_ret - 28, head + 6);
    local v187 = not Pet and "Earn Starlight Charms from Weekly Bosses and Relic Dens." or string.format("Earn Starlight Charms from Weekly Bosses and Relic Dens. Match %s to unlock passives.", Pet.role);
    local v188 = PetMenuTheme.Wrapped(v185, "Desc", v187, PetMenuTheme.MUTED, math.max(11, text - 1), false, 8);
    v188.TextXAlignment = Enum.TextXAlignment.Center;
    v188.Position = UDim2.fromOffset(14, 12 + head + 6);
    v188.Size = UDim2.fromOffset(math_min_ret - 28, (math.max(36, v185.Size.Y.Offset - (head + 28) - size.button - u4 - 2)));
    local math_min_ret2 = math.min(math_min_ret - 28, 240);

    if v167 >= 1 then
        local v189 = PetMenuTheme.Button(v185, "EquipCharmBtn", string.format("Equip Charm (%d)", v167), "go", text, u162.hoverTick, 6);
        v189.AnchorPoint = Vector2.new(0.5, 1);
        v189.Position = UDim2.new(0.5, -2, 1, -u4);
        v189.Size = UDim2.fromOffset(math_min_ret2, size.button);
        v189.ZIndex = 9;
        v189.Activated:Connect(function() -- Line: 504
            -- upvalues: PetMenuTheme (ref), u162 (copy)
            PetMenuTheme.PlayClick();
            u162.state.pickedCharm = nil;
            u162.state.charmInspectOpen = false;
            u162.openSubView("charm_switch");
        end);

        return;
    end;

    local v190 = PetMenuTheme.Button(v185, "TrialsBtn", "Go to Trials", "primary", text, u162.hoverTick, 6);
    v190.AnchorPoint = Vector2.new(0.5, 1);
    v190.Position = UDim2.new(0.5, -2, 1, -u4);
    v190.Size = UDim2.fromOffset(math_min_ret2, size.button);
    v190.ZIndex = 9;
    v190.Activated:Connect(function() -- Line: 516
        -- upvalues: PetMenuTheme (ref), u162 (copy)
        PetMenuTheme.PlayClick();
        u162.openTrials();
    end);
end;

local function renderSwitchInspect(p191: userdata, p192: number, p193: number, p194: any, p195: any, u196: any, p197: boolean) -- Line: 599
    -- upvalues: u4 (copy), PetMenuTheme (copy), u3 (copy), StarlightCharmsConfig (copy), makeStickyFooter (copy), makeBodyScroller (copy), populateCharmDetails (copy)
    local size = u196.size;
    local text = size.text;
    local v198 = size.compact and 12 or 14;
    local math_max_ret = math.max(v198, u4);
    local v199;

    if p197 then
        local v200 = PetMenuTheme.PANEL_EDGE + 4;
        v199 = v200 + size.button + 4;
        local v201 = PetMenuTheme.Blank(p191, "InspectTop", 9);
        v201.Size = UDim2.new(1, 0, 0, v199);
        local v202 = PetMenuTheme.Button(v201, "BackBagBtn", "< Back to Bag", "ghost", math.max(12, text - 1), u196.hoverTick, 6);
        v202.Position = UDim2.fromOffset(v198, v200);
        v202.Size = UDim2.fromOffset(136, size.button);
        v202.Activated:Connect(function() -- Line: 622
            -- upvalues: PetMenuTheme (ref), u196 (copy)
            PetMenuTheme.PlayClick();
            u196.state.charmInspectOpen = false;
            u196.render();
        end);
        local v203 = PetMenuTheme.Label(v201, "Hdr", "Inspect Charm", PetMenuTheme.MUTED, text, true, 9);
        v203.TextXAlignment = Enum.TextXAlignment.Right;
        v203.Position = UDim2.fromOffset(v198 + 142, v200);
        v203.Size = UDim2.new(1, -(v198 + 142 + math_max_ret), 0, size.button - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP);
        PetMenuTheme.Hairline(v201, PetMenuTheme.PANEL_EDGE, v199 - 1, p192 - PetMenuTheme.PANEL_EDGE - u3, 1, PetMenuTheme.LINE, 0.78, 9);
    else
        v199 = 0;
    end;

    local v204;

    if p194 then
        v204 = StarlightCharmsConfig.Get(p194.charmId);
    else
        v204 = nil;
    end;

    if not (p194 and v204) then
        local v205 = PetMenuTheme.Wrapped(p191, "NoSelection", "Select a Starlight Charm from your bag to inspect its stats and passive.", PetMenuTheme.MUTED, text, false, 8);
        v205.TextXAlignment = Enum.TextXAlignment.Center;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round((p193 - v199) * 0.35);
        v205.Position = UDim2_fromOffset(v198, v199 + math.max(24, math_round_ret));
        v205.Size = UDim2.new(1, -(v198 + math_max_ret), 0, 80);

        return;
    end;

    local uid = p194.uid;
    local u206 = p194.equippedPetId == u196.petId;
    local v207 = makeStickyFooter(p191, v198, size.button, {
        {
            name = "EquipBtn",
            text = u206 and "Unequip" or (p194.equippedPetId and "Swap Here" or "Equip"),
            kind = u206 and "dark" or "go",

            onClick = function() -- Line: 657, Name: onClick
                -- upvalues: PetMenuTheme (ref), u196 (copy), u206 (copy), uid (copy)
                PetMenuTheme.PlayClick();
                u196.send("MenuCharmEquip", u196.petId, u206 and "" or uid);
            end
        },
        {
            name = "EnhanceBtn",
            text = "Enhance",
            kind = "primary",

            onClick = function() -- Line: 666, Name: onClick
                -- upvalues: PetMenuTheme (ref), u196 (copy), uid (copy)
                PetMenuTheme.PlayClick();
                u196.state.pickedCharm = uid;
                u196.openSubView("charm_enhance");
            end
        }
    }, text, u196.hoverTick);
    local math_max_ret2 = math.max(120, p192 - v198 * 2 - 6);
    local v208 = makeBodyScroller(p191, "InspectScroll", v199, v207 + 1, v198, 8);
    local v209 = populateCharmDetails(v208, math_max_ret2, p194, v204, p195, u196, true);
    local v210 = PetMenuTheme.Solid(v208, "Div_" .. v209, PetMenuTheme.LINE, 0.78, 7);
    v210.LayoutOrder = v209;
    v210.Size = UDim2.new(1, 0, 0, 1);
    local v211 = v209 + 1;
    local u212 = not p194.locked and p194.equippedPetId == nil;
    local rarity = v204.rarity;
    local v213 = rarity >= 5 and 80 or (rarity == 4 and 35 or 15);
    local u214 = "charm_salvage_" .. uid;
    local v215;

    if u212 then
        v215 = u196.isArmed(u214);
    else
        v215 = u212;
    end;

    local v216 = PetMenuTheme.Blank(v208, "SalvageRow", 8);
    v216.LayoutOrder = v211;
    local v217 = v211 + 1;
    v216.Size = UDim2.new(1, 0, 0, size.button);
    local v218;

    if u212 then
        if v215 then
            v218 = string.format("Confirm Salvage (+%d Crystals)", v213);
        else
            v218 = string.format("Salvage (+%d Crystals)", v213);
        end;
    else
        v218 = p194.equippedPetId and "Salvage (Unequip First)" or "Salvage (Unlock First)";
    end;

    local v219, v220 = PetMenuTheme.Button(v216, "SalvageBtn", v218, v215 and "danger" or (u212 and "dark" or "ghost"), math.max(12, text - 1), u196.hoverTick, 6);
    v219.Size = UDim2.fromScale(1, 1);

    if u212 and not v215 then
        local v221 = PetMenuTheme.V3Icon(v219, "trash", 20, 10);
        v221.AnchorPoint = Vector2.new(0, 0.5);
        v221.Position = UDim2.fromOffset(10, (math.round((size.button - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP) / 2)));
        v220.Position = UDim2.fromOffset(34, 0);
        v220.Size = UDim2.new(1, -(42 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    end;

    v219.Activated:Connect(function() -- Line: 706
        -- upvalues: PetMenuTheme (ref), u212 (copy), u196 (copy), u214 (copy), uid (copy)
        PetMenuTheme.PlayClick();

        if not u212 then
            u196.toast("Unequip and unlock this Charm before salvaging.", false);

            return;
        end;

        if not u196.confirmTap(u214) then
            u196.render();

            return;
        end;

        u196.send("MenuCharmSalvage", uid);
        u196.state.pickedCharm = nil;
        u196.state.charmInspectOpen = false;
    end);

    if v215 then
        local SHORT = PetMenuTheme.SHORT;
        local math_max_ret3 = math.max(11, text - 2);
        local v222 = PetMenuTheme.Wrapped(v208, "SalvageWarn", "Tap again to permanently salvage this Charm for Relic Essence Crystals.", SHORT, math_max_ret3, true, 9);
        v222.LayoutOrder = v217;
        v222.Size = UDim2.new(1, 0, 0, 0);
        v222.AutomaticSize = Enum.AutomaticSize.Y;
    end;
end;

local function renderSwitch(p223: userdata, u224: any, p225: number, p226: number) -- Line: 726
    -- upvalues: PetBattleConfig (copy), countOwnedCharms (copy), sortedBag (copy), StarlightCharmsConfig (copy), equippedCharmFor (copy), PetMenuTheme (copy), renderSwitchInspect (copy), u2 (copy), makeKey (copy), u3 (copy), PetUiKit (copy), renderFloatingCharm (copy)
    local size = u224.size;
    local tier = size.tier;
    local text = size.text;
    local petId = u224.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v227 = u224.data.charms or {};
    local v228 = countOwnedCharms(u224.data);
    local charmRoleFilter = u224.state.charmRoleFilter;
    local u229 = u224.state.charmSortKey == "level" and "level" or "rarity";
    local v230 = sortedBag(u224.data, petId, charmRoleFilter, u229);
    local v231 = nil;
    local v232;

    if u224.state.pickedCharm and v227[u224.state.pickedCharm] then
        v232 = v227[u224.state.pickedCharm];
        local v233 = StarlightCharmsConfig.Get(v232.charmId);

        if not v233 or charmRoleFilter and (charmRoleFilter ~= "" and (charmRoleFilter ~= "All" and v233.role ~= charmRoleFilter)) then
            v232 = v231;
        end;
    else
        v232 = v231;
    end;

    if not v232 and #v230 > 0 then
        v232 = v230[1];
        u224.state.pickedCharm = v232.uid;
    end;

    local v234 = v232 or equippedCharmFor(u224.data, petId);

    if tier == "phonePortrait" and (u224.state.charmInspectOpen and v234 ~= nil) then
        local v235 = PetMenuTheme.Scrim(p223, "CharmInspectSheet", 6, 0.14, 6);
        v235.Size = UDim2.fromOffset(p225, p226);
        renderSwitchInspect(v235, p225, p226, v234, Pet, u224, true);

        return;
    end;

    local v236 = 0;
    local v237 = 0;
    local v238 = false;
    local v239 = true;
    local v240, v241, v242;

    if tier == "phonePortrait" then
        v240 = p225;
        v241 = 0;
        v242 = 0;
        v239 = false;
    elseif tier == "phoneLandscape" then
        v240 = math.floor((p225 - 10) * 0.48);
        v241 = v240 + 10;
        v242 = p225 - v241;
    else
        if tier == "desktop" then
            local math_round_ret = math.round(p225 * 0.34);
            v240 = math.clamp(math_round_ret, 320, 384);
            local math_round_ret2 = math.round(p225 * 0.34);
            v242 = math.clamp(math_round_ret2, 324, 396);
        else
            local math_round_ret = math.round(p225 * 0.35);
            v240 = math.clamp(math_round_ret, 258, 300);
            local math_round_ret2 = math.round(p225 * 0.37);
            v242 = math.clamp(math_round_ret2, 278, 318);
        end;

        v236 = v240 + 12;
        v237 = p225 - v240 - v242 - 24;
        v241 = p225 - v242;

        if v237 >= 120 then
            v238 = true;
        else
            v238 = false;
        end;
    end;

    local v243 = PetMenuTheme.Scrim(p223, "CharmBag", 6, 0.16, 6);
    v243.Size = UDim2.fromOffset(v240, p226);
    local v244 = size.compact and 10 or 12;
    local v245 = v244 + 4;
    local v246 = StarlightCharmsConfig.MAX_BAG <= v228;
    local v247 = PetMenuTheme.Blank(v243, "BagHeader", 8);
    v247.Position = UDim2.fromOffset(v244, 8);
    v247.Size = UDim2.fromOffset(v240 - v244 - v245, 48);
    local math_floor_ret = math.floor((v240 - v244 - v245) * 0.38);
    local math_max_ret = math.max(92, math_floor_ret);
    local math_min_ret = math.min(116, math_max_ret);
    local Label = PetMenuTheme.Label;
    local string_format_ret = string.format("Starlight Charms (%d / %d)", v228, StarlightCharmsConfig.MAX_BAG);
    local v248;

    if v246 then
        v248 = PetMenuTheme.SHORT;
    else
        v248 = PetMenuTheme.TEXT;
    end;

    local v249 = Label(v247, "BagTitle", string_format_ret, v248, math.max(12, text - 1), true, 9);
    v249.Position = UDim2.fromOffset(0, 0);
    v249.Size = UDim2.new(1, -(math_min_ret + 6), 1, 0);
    local v250 = PetMenuTheme.Button(v247, "SortBtn", u229 == "level" and "Sort: Level" or "Sort: Rarity", "dark", math.max(11, text - 2), u224.hoverTick, 6);
    v250.AnchorPoint = Vector2.new(1, 0.5);
    v250.Position = UDim2.new(1, 0, 0.5, 0);
    v250.Size = UDim2.fromOffset(math_min_ret, size.button);
    v250.Activated:Connect(function() -- Line: 832
        -- upvalues: PetMenuTheme (ref), u224 (copy), u229 (copy)
        PetMenuTheme.PlayClick();
        u224.state.charmSortKey = u229 == "rarity" and "level" or "rarity";
        u224.render();
    end);
    local v251 = PetMenuTheme.Scroller(v243, "RoleFilters", true, 8);
    v251.Position = UDim2.fromOffset(v244, 62);
    v251.Size = UDim2.fromOffset(v240 - v244 - v245, 44);
    v251.ClipsDescendants = true;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = v251;

    for i, v in ipairs(u2) do
        local v252;

        if v == "All" then
            v252 = not charmRoleFilter;

            if not v252 then
                if charmRoleFilter == "" or charmRoleFilter == "All" then
                    v252 = true;
                else
                    v252 = charmRoleFilter == v;
                end;
            end;
        else
            v252 = charmRoleFilter == v;
        end;

        local v253 = v == "All" and 52 or math.max(72, #v * 8 + 38);
        local v254, v255 = makeKey(v251, "Role_" .. v, v, math.max(11, text - 2), v252, u224.hoverTick);
        v254.LayoutOrder = i;
        v254.Size = UDim2.fromOffset(v253, 44);
        local v256 = v ~= "All" and PetMenuTheme.PetIcon(v254, v, 16, 10);

        if v256 then
            local v257 = PetMenuTheme.FaceCenter(v253, 44);
            v256.AnchorPoint = Vector2.new(0, 0.5);
            v256.Position = UDim2.fromOffset(8, v257.Y);
            v255.Position = UDim2.fromOffset(26, 0);
            v255.Size = UDim2.new(1, -(30 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
            v255.TextXAlignment = Enum.TextXAlignment.Left;
        end;

        v254.Activated:Connect(function() -- Line: 870
            -- upvalues: PetMenuTheme (ref), u224 (copy), v (copy)
            PetMenuTheme.PlayClick();
            local v258;

            if v == "All" then
                v258 = nil;
            else
                v258 = v;
            end;

            u224.state.charmRoleFilter = v258;
            u224.render();
        end);
    end;

    PetMenuTheme.Hairline(v243, PetMenuTheme.PANEL_EDGE, 110, v240 - PetMenuTheme.PANEL_EDGE - u3, 1, PetMenuTheme.LINE, 0.78, 8);
    local v259 = PetMenuTheme.Scroller(v243, "CharmGrid", false, 7);
    v259.Position = UDim2.fromOffset(0, 114);
    v259.Size = UDim2.new(1, -u3, 1, -(114 + u3));
    v259.ClipsDescendants = true;
    local math_max_ret2 = math.max(140, v240 - v244 * 2 - 6);

    if v228 == 0 then
        local v260 = PetMenuTheme.Wrapped(v259, "EmptyBag", "No Starlight Charms yet. Clear Weekly Bosses and Relic Dens to collect Charms.", PetMenuTheme.MUTED, math.max(12, text - 1), false, 8);
        v260.TextXAlignment = Enum.TextXAlignment.Center;
        v260.Position = UDim2.fromOffset(v244, 24);
        v260.Size = UDim2.fromOffset(math_max_ret2, 64);
        local v261 = PetMenuTheme.Button(v259, "GoTrialsBtn", "Go to Trials", "primary", text, u224.hoverTick, 6);
        v261.AnchorPoint = Vector2.new(0.5, 0);
        v261.Position = UDim2.fromOffset(math.round(v240 / 2), 98);
        v261.Size = UDim2.fromOffset(math.min(math_max_ret2, 190), size.button);
        v261.Activated:Connect(function() -- Line: 906
            -- upvalues: PetMenuTheme (ref), u224 (copy)
            PetMenuTheme.PlayClick();
            u224.openTrials();
        end);
    elseif #v230 == 0 then
        local v262 = PetMenuTheme.Wrapped(v259, "EmptyFilter", string.format("No %s Starlight Charms in your bag.", charmRoleFilter or ""), PetMenuTheme.MUTED, math.max(12, text - 1), false, 8);
        v262.TextXAlignment = Enum.TextXAlignment.Center;
        v262.Position = UDim2.fromOffset(v244, 24);
        v262.Size = UDim2.fromOffset(math_max_ret2, 48);
        local v263 = PetMenuTheme.Button(v259, "ResetRoleBtn", "Show All Roles", "primary", text, u224.hoverTick, 6);
        v263.AnchorPoint = Vector2.new(0.5, 0);
        v263.Position = UDim2.fromOffset(math.round(v240 / 2), 82);
        v263.Size = UDim2.fromOffset(math.min(math_max_ret2, 190), size.button);
        v263.Activated:Connect(function() -- Line: 928
            -- upvalues: PetMenuTheme (ref), u224 (copy)
            PetMenuTheme.PlayClick();
            u224.state.charmRoleFilter = nil;
            u224.render();
        end);
    else
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingLeft = UDim.new(0, v244);
        UIPadding.PaddingRight = UDim.new(0, (math.max(0, v244 + 6 - u3)));
        UIPadding.PaddingTop = UDim.new(0, 6);
        UIPadding.PaddingBottom = UDim.new(0, 12);
        UIPadding.Parent = v259;
        local v264 = math_max_ret2 >= 312 and 4 or 3;
        local math_floor_ret2 = math.floor((math_max_ret2 - (v264 - 1) * 6) / v264);
        local v265 = math_floor_ret2 - PetMenuTheme.BTN_SHADOW;
        local v266 = math.round(v265 * 1.36) + PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP;
        local math_max_ret3 = math.max(104, v266);
        local v267 = math_max_ret3 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP;
        local UIGridLayout = Instance.new("UIGridLayout");
        UIGridLayout.CellSize = UDim2.fromOffset(math_floor_ret2, math_max_ret3);
        UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
        UIGridLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIGridLayout.Parent = v259;
        local v268 = v267 - 22 - 5;
        local math_max_ret4 = math.max(40, v268 - 6 - 6);
        local v269 = math.max(30, v265 - 14) * 4 / 3;
        local math_floor_ret3 = math.floor(v269);
        local math_min_ret2 = math.min(math_max_ret4, math_floor_ret3);
        local math_floor_ret4 = math.floor(math_min_ret2 * 3 / 4);
        local math_round_ret = math.round((6 + v268 - 6) / 2);

        for i, v in ipairs(v230) do
            local v270 = StarlightCharmsConfig.Get(v.charmId);
            local v271 = PetMenuTheme.RarityColor(v270.rarity);
            local v272;

            if v234 == nil then
                v272 = false;
            else
                v272 = v234.uid == v.uid;
            end;

            local TextButton = Instance.new("TextButton");
            TextButton.Name = "CharmTile_" .. i;
            TextButton.LayoutOrder = i;
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.Text = "";
            TextButton.Selectable = true;
            TextButton.ZIndex = 8;
            TextButton.Parent = v259;
            local Chrome = PetMenuTheme.Chrome;
            local v273 = {
                active = v272
            };
            local v274;

            if v272 then
                v274 = PetMenuTheme.KEY_TINT_ON;
            else
                v274 = PetMenuTheme.KEY_TINT;
            end;

            v273.tint = v274;
            v273.hoverFn = u224.hoverTick;
            Chrome(TextButton, "raised", v273);
            local v275 = PetMenuTheme.CharmSprite(TextButton, v270.id, math_floor_ret4, math_min_ret2, 9);
            v275.AnchorPoint = Vector2.new(0.5, 0.5);
            v275.Position = UDim2.fromOffset(math.round(v265 / 2), math_round_ret);
            local v276 = PetMenuTheme.Solid(TextButton, "Rarity", v271, 0, 10);
            v276.Position = UDim2.fromOffset(8, v268 - 4);
            v276.Size = UDim2.fromOffset(math.max(8, v265 - 16), 2);
            local v277 = PetMenuTheme.Slot(TextButton, "Strip", PetMenuTheme.SLOT_TINT, 10);
            local Skin = v277:FindFirstChild("Skin");

            if Skin and Skin:IsA("ImageLabel") then
                Skin.SliceScale = 1;
            end;

            v277.Position = UDim2.fromOffset(5, v268);
            v277.Size = UDim2.fromOffset(v265 - 10, 22);
            local v278 = PetMenuTheme.Label(v277, "Lv", "Lv." .. tostring(v.level), PetMenuTheme.TEXT, 11, true, 11);
            v278.Position = UDim2.fromOffset(5, 0);
            v278.Size = UDim2.new(0.62, -5, 1, 0);
            local v279 = PetMenuTheme.Label(v277, "Sup", "S" .. tostring(v.superimpose), PetMenuTheme.GOLD, 11, true, 11);
            v279.TextXAlignment = Enum.TextXAlignment.Right;
            v279.Position = UDim2.new(0.58, 0, 0, 0);
            v279.Size = UDim2.new(0.42, -5, 1, 0);

            if v.locked then
                local v280 = PetMenuTheme.Slot(TextButton, "LockBadge", PetMenuTheme.SLOT_TINT, 11);
                local Skin2 = v280:FindFirstChild("Skin");

                if Skin2 and Skin2:IsA("ImageLabel") then
                    Skin2.SliceScale = 1;
                end;

                v280.Position = UDim2.fromOffset(5, 5);
                v280.Size = UDim2.fromOffset(20, 20);
                local v281 = PetMenuTheme.V3Icon(v280, "lock", 14, 12);
                v281.AnchorPoint = Vector2.new(0.5, 0.5);
                v281.Position = UDim2.fromScale(0.5, 0.5);
            end;

            local u282;

            if v.equippedPetId then
                local v283;

                if v.equippedPetId == petId then
                    v283 = PetMenuTheme.KEY_TINT_GOLD;
                else
                    v283 = PetMenuTheme.SLOT_TINT;
                end;

                local v284 = PetMenuTheme.Slot(TextButton, "WearerBadge", v283, 11);
                local Skin2 = v284:FindFirstChild("Skin");

                if Skin2 and Skin2:IsA("ImageLabel") then
                    Skin2.SliceScale = 1;
                end;

                v284.Position = UDim2.fromOffset(v265 - 5 - 24, 5);
                v284.Size = UDim2.fromOffset(24, 24);
                local v285 = PetUiKit.PetSprite(v284, v.equippedPetId, 20);
                v285.AnchorPoint = Vector2.new(0.5, 0.5);
                v285.Position = UDim2.fromScale(0.5, 0.5);
                v285.ZIndex = 12;
                u282 = v;

                for _, descendant in ipairs(v285:GetDescendants()) do
                    if descendant:IsA("GuiObject") then
                        descendant.ZIndex = 12;
                    end;
                end;
            else
                u282 = v;
            end;

            TextButton.Activated:Connect(function() -- Line: 1035
                -- upvalues: PetMenuTheme (ref), u224 (copy), u282 (copy), tier (copy)
                PetMenuTheme.PlayClick();
                u224.state.pickedCharm = u282.uid;

                if tier == "phonePortrait" then
                    u224.state.charmInspectOpen = true;
                end;

                u224.setTransition("pick");
                u224.render();
            end);
        end;
    end;

    local v286 = v238 and v234 and StarlightCharmsConfig.Get(v234.charmId);

    if v286 then
        local v287 = PetMenuTheme.Blank(p223, "SwitchPreview", 5);
        v287.Position = UDim2.fromOffset(v236, 0);
        v287.Size = UDim2.fromOffset(v237, p226);
        local v288;

        if v234.equippedPetId == petId then
            v288 = "Equipped on " .. PetMenuTheme.PetName(u224.data, petId);
        else
            v288 = not v234.equippedPetId and "Unequipped" or "Worn by " .. PetMenuTheme.PetName(u224.data, v234.equippedPetId);
        end;

        local v289;

        if v234.equippedPetId == petId then
            v289 = PetMenuTheme.LIME;
        elseif v234.equippedPetId then
            v289 = PetMenuTheme.GOLD;
        else
            v289 = PetMenuTheme.MUTED;
        end;

        renderFloatingCharm(v287, v237, p226, v286, u224, v288, v289);
    end;

    if v239 then
        local v290 = PetMenuTheme.Scrim(p223, "CharmInspect", 6, 0.16, 6);
        v290.Position = UDim2.fromOffset(v241, 0);
        v290.Size = UDim2.fromOffset(v242, p226);
        renderSwitchInspect(v290, v242, p226, v234, Pet, u224, false);
    end;
end;

local function renderEnhance(p291: userdata, u292: any, p293: number, p294: number) -- Line: 1078
    -- upvalues: PetBattleConfig (copy), equippedCharmFor (copy), StarlightCharmsConfig (copy), PetMenuTheme (copy), makeKey (copy), renderFloatingCharm (copy), makeStickyFooter (copy), makeBodyScroller (copy), addStatBlock (copy), MATS (copy), findSuperimposeDupes (copy)
    local size = u292.size;
    local tier = size.tier;
    local text = size.text;
    local head = size.head;
    local petId = u292.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v295 = u292.data.charms or {};
    local v296;

    if u292.state.pickedCharm and v295[u292.state.pickedCharm] then
        v296 = v295[u292.state.pickedCharm];
    else
        v296 = equippedCharmFor(u292.data, petId);
    end;

    local v297;

    if v296 then
        v297 = StarlightCharmsConfig.Get(v296.charmId);
    else
        v297 = nil;
    end;

    if not (v296 and v297) then
        local v298 = PetMenuTheme.Scrim(p291, "NoEnhanceTarget", 8, 0.16, 6);
        local math_min_ret = math.min(p293 - 24, 380);
        v298.AnchorPoint = Vector2.new(0.5, 0.5);
        v298.Position = UDim2.fromOffset(math.round(p293 / 2), (math.round(p294 / 2)));
        v298.Size = UDim2.fromOffset(math_min_ret, 140);
        local v299 = PetMenuTheme.Wrapped(v298, "Msg", "No Starlight Charm selected to enhance.", PetMenuTheme.MUTED, text, false, 8);
        v299.TextXAlignment = Enum.TextXAlignment.Center;
        v299.Position = UDim2.fromOffset(16, 20);
        v299.Size = UDim2.fromOffset(math_min_ret - 32, 48);
        local v300 = PetMenuTheme.Button(v298, "PickBtn", "Open Charm Bag", "primary", text, u292.hoverTick, 6);
        v300.AnchorPoint = Vector2.new(0.5, 1);
        v300.Position = UDim2.new(0.5, 0, 1, -16);
        v300.Size = UDim2.fromOffset(180, size.button);
        v300.Activated:Connect(function() -- Line: 1105
            -- upvalues: PetMenuTheme (ref), u292 (copy)
            PetMenuTheme.PlayClick();
            u292.openSubView("charm_switch");
        end);

        return;
    end;

    local uid = v296.uid;
    local u301 = u292.state.charmEnhanceTab == "superimpose" and "superimpose" or "level";
    local button = size.button;
    local math_min_ret = math.min(p293, 320);
    local v302 = PetMenuTheme.Blank(p291, "EnhanceTabs", 9);
    v302.Position = UDim2.fromOffset(0, 0);
    v302.Size = UDim2.fromOffset(math_min_ret, button);
    local math_floor_ret = math.floor((math_min_ret - 8) / 2);
    local v303 = makeKey(v302, "TabLevel", "Level Up", text, u301 == "level", u292.hoverTick);
    v303.Position = UDim2.fromOffset(0, 0);
    v303.Size = UDim2.fromOffset(math_floor_ret, button);
    v303.Activated:Connect(function() -- Line: 1130
        -- upvalues: u301 (copy), PetMenuTheme (ref), u292 (copy)
        if u301 == "level" then
            return;
        end;

        PetMenuTheme.PlayClick();
        u292.state.charmEnhanceTab = "level";
        u292.setTransition("pick");
        u292.render();
    end);
    local v304 = makeKey(v302, "TabSuper", "Superimpose", text, u301 == "superimpose", u292.hoverTick);
    v304.Position = UDim2.fromOffset(math_floor_ret + 8, 0);
    v304.Size = UDim2.fromOffset(math_min_ret - math_floor_ret - 8, button);
    v304.Activated:Connect(function() -- Line: 1141
        -- upvalues: u301 (copy), PetMenuTheme (ref), u292 (copy)
        if u301 == "superimpose" then
            return;
        end;

        PetMenuTheme.PlayClick();
        u292.state.charmEnhanceTab = "superimpose";
        u292.setTransition("pick");
        u292.render();
    end);
    local v305 = button + 10;
    local math_max_ret = math.max(160, p294 - v305);
    local v306 = 0;
    local v307, v308, v309;

    if tier == "phonePortrait" then
        local math_round_ret = math.round(math_max_ret * 0.34);
        v307 = math.clamp(math_round_ret, 128, 210);
        v308 = v305 + v307 + 8;
        math_max_ret = math.max(160, p294 - v308);
        v309 = p293;
    else
        local v310 = tier == "phoneLandscape" and 10 or 14;

        if tier == "desktop" then
            local math_round_ret = math.round(p293 * 0.44);
            v309 = math.clamp(math_round_ret, 356, 444);
        elseif tier == "tablet" then
            local math_round_ret = math.round(p293 * 0.48);
            v309 = math.clamp(math_round_ret, 310, 360);
        else
            local math_round_ret = math.round(p293 * 0.58);
            local math_max_ret2 = math.max(280, p293 - 160);
            v309 = math.clamp(math_round_ret, 280, math_max_ret2);
        end;

        p293 = math.max(120, p293 - v309 - v310);
        v306 = p293 + v310;
        v307 = math_max_ret;
        v308 = v305;
    end;

    local v311 = PetMenuTheme.Blank(p291, "EnhanceStage", 5);
    v311.Position = UDim2.fromOffset(0, v305);
    v311.Size = UDim2.fromOffset(p293, v307);
    renderFloatingCharm(v311, p293, v307, v297, u292, string.format("Lv. %d / %d   ·   S%d / S%d", v296.level, StarlightCharmsConfig.MAX_LEVEL, v296.superimpose, StarlightCharmsConfig.MAX_SUPERIMPOSE), PetMenuTheme.GOLD);
    local v312 = PetMenuTheme.Scrim(p291, "EnhancePanel", 6, 0.16, 6);
    v312.Position = UDim2.fromOffset(v306, v308);
    v312.Size = UDim2.fromOffset(v309, math_max_ret);
    local v313 = size.compact and 12 or 16;
    local math_max_ret2 = math.max(120, v309 - v313 * 2 - 6);
    local v314 = PetMenuTheme.RarityColor(v297.rarity);
    local u315 = PetMenuTheme.MaterialsOf(u292.data);

    if u301 == "level" then
        local v316 = v296.level >= StarlightCharmsConfig.MAX_LEVEL;
        local u317, u318, u319;

        if v316 then
            u317 = 0;
            u318 = 0;
            u319 = 0;
        else
            local v320;
            u319, v320 = StarlightCharmsConfig.BulkCrystalCost(v296.level, v297.rarity, 1);
            u318, u317 = StarlightCharmsConfig.BulkCrystalCost(v296.level, v297.rarity, 5);
        end;

        local v321 = {};

        if not v316 then
            local v322 = {
                name = "LvPlus1",
                text = string.format("+1 Lv (%s)", PetMenuTheme.Commas(u319)),
                kind = u319 <= u315.dust and "go" or "dark",

                onClick = function() -- Line: 1212, Name: onClick
                    -- upvalues: PetMenuTheme (ref), u315 (copy), u319 (ref), u292 (copy), uid (copy)
                    PetMenuTheme.PlayClick();

                    if u315.dust < u319 then
                        u292.toast(string.format("Need %s Relic Essence Crystals.", PetMenuTheme.Commas(u319)), false);

                        return;
                    end;

                    u292.send("MenuCharmLevelUp", uid, 1);
                end
            };
            table.insert(v321, v322);

            if u317 > 1 then
                local v323 = {
                    name = "LvPlus5",
                    text = string.format("+%d Lv (%s)", u317, PetMenuTheme.Commas(u318)),
                    kind = u318 <= u315.dust and "primary" or "dark",

                    onClick = function() -- Line: 1226, Name: onClick
                        -- upvalues: PetMenuTheme (ref), u315 (copy), u318 (ref), u292 (copy), uid (copy), u317 (ref)
                        PetMenuTheme.PlayClick();

                        if u315.dust < u318 then
                            u292.toast(string.format("Need %s Relic Essence Crystals.", PetMenuTheme.Commas(u318)), false);

                            return;
                        end;

                        u292.send("MenuCharmLevelUp", uid, u317);
                    end
                };
                table.insert(v321, v323);
            end;
        end;

        local v324 = makeBodyScroller(v312, "LevelScroll", 0, (#v321 <= 0 and 0 or makeStickyFooter(v312, v313, size.button, v321, math.max(12, text - 1), u292.hoverTick)) + 1, v313, 8);
        local v325 = 1;
        local v326 = PetMenuTheme.Wrapped(v324, "CharmName", v297.name, v314, head, true, 9);
        v326.LayoutOrder = v325;
        v326.Size = UDim2.new(1, 0, 0, 0);
        v326.AutomaticSize = Enum.AutomaticSize.Y;
        local v327 = v325 + 1;
        local v328 = PetMenuTheme.Blank(v324, "LvBarRow", 8);
        v328.LayoutOrder = v327;
        local v329 = v327 + 1;
        v328.Size = UDim2.new(1, 0, 0, 36);
        PetMenuTheme.Label(v328, "LvLabel", string.format("Lv. %d / %d", v296.level, StarlightCharmsConfig.MAX_LEVEL), PetMenuTheme.TEXT, text, true, 9).Size = UDim2.new(0.6, 0, 0, 20);
        local v330 = PetMenuTheme.Label(v328, "Stars", string.rep("★", v297.rarity), v314, math.max(12, text - 1), true, 9);
        v330.TextXAlignment = Enum.TextXAlignment.Right;
        v330.Position = UDim2.new(0.55, 0, 0, 0);
        v330.Size = UDim2.new(0.45, 0, 0, 20);
        local v331;

        if v316 then
            v331 = PetMenuTheme.GOLD;
        else
            v331 = PetMenuTheme.LIME;
        end;

        PetMenuTheme.ProgressBar(v328, 0, 24, math_max_ret2, 6, v296.level / StarlightCharmsConfig.MAX_LEVEL, nil, v331);
        local v332 = PetMenuTheme.Solid(v324, "Div_" .. v329, PetMenuTheme.LINE, 0.78, 7);
        v332.LayoutOrder = v329;
        v332.Size = UDim2.new(1, 0, 0, 1);
        local v333 = v329 + 1;
        local v334, v335, v336 = StarlightCharmsConfig.StatsAt(v297.id, v296.level);

        if v316 then
            addStatBlock(v324, v333, math_max_ret2, text, v334, v335, v336);
            local v337 = v333 + 1;
            local v338 = PetMenuTheme.Solid(v324, "Div_" .. v337, PetMenuTheme.LINE, 0.78, 7);
            v338.LayoutOrder = v337;
            v338.Size = UDim2.new(1, 0, 0, 1);
            local v339 = v337 + 1;
            local v340 = PetMenuTheme.Slot(v324, "MaxLevelBox", PetMenuTheme.KEY_TINT_GOLD, 8);
            v340.LayoutOrder = v339;
            local _ = v339 + 1;
            v340.Size = UDim2.new(1, 0, 0, 44);
            local v341 = PetMenuTheme.Label(v340, "Text", "Max Level Reached (Lv. 60)", PetMenuTheme.GOLD, text, true, 9);
            v341.TextXAlignment = Enum.TextXAlignment.Center;
            v341.Size = UDim2.fromScale(1, 1);
        else
            local v342, v343, v344 = StarlightCharmsConfig.StatsAt(v297.id, v296.level + 1);
            local string_format_ret = string.format("Base Stats (Preview at Lv. %d)", v296.level + 1);
            local MUTED = PetMenuTheme.MUTED;
            local math_max_ret3 = math.max(11, text - 2);
            local v345 = PetMenuTheme.Wrapped(v324, "NextPreviewLabel", string_format_ret, MUTED, math_max_ret3, true, 9);
            v345.LayoutOrder = v333;
            v345.Size = UDim2.new(1, 0, 0, 0);
            v345.AutomaticSize = Enum.AutomaticSize.Y;
            local v346 = v333 + 1;
            addStatBlock(v324, v346, math_max_ret2, text, v334, v335, v336, v342, v343, v344);
            local v347 = v346 + 1;

            if u317 > 1 then
                local v348, v349, v350 = StarlightCharmsConfig.StatsAt(v297.id, v296.level + u317);
                local string_format_ret2 = string.format("At Lv. %d: +%d HP, +%d ATK, +%d DEF.", v296.level + u317, v348, v349, v350);
                local LIME = PetMenuTheme.LIME;
                local math_max_ret4 = math.max(11, text - 2);
                local v351 = PetMenuTheme.Wrapped(v324, "BulkNote", string_format_ret2, LIME, math_max_ret4, false, 9);
                v351.LayoutOrder = v347;
                v351.Size = UDim2.new(1, 0, 0, 0);
                v351.AutomaticSize = Enum.AutomaticSize.Y;
                v347 = v347 + 1;
            end;

            local v352 = PetMenuTheme.Solid(v324, "Div_" .. v347, PetMenuTheme.LINE, 0.78, 7);
            v352.LayoutOrder = v347;
            v352.Size = UDim2.new(1, 0, 0, 1);
            local v353 = v347 + 1;
            local v354 = PetMenuTheme.Blank(v324, "MatWrap", 8);
            v354.LayoutOrder = v353;
            local v355 = v353 + 1;
            local _, v356 = PetMenuTheme.MaterialRow(v354, "CrystalMat", {
                {
                    label = "Relic Essence Crystal",
                    id = MATS.CRYSTAL,
                    have = u315.dust,
                    need = u319
                }
            }, 0, math_max_ret2, text, 9);
            v354.Size = UDim2.new(1, 0, 0, v356);

            if u315.dust < u319 then
                local v357 = PetMenuTheme.Blank(v324, "TrialsWrap", 8);
                v357.LayoutOrder = v355;
                local _ = v355 + 1;
                v357.Size = UDim2.new(1, 0, 0, size.button);
                local v358 = PetMenuTheme.Button(v357, "GetCrystalsBtn", "Get Crystals in Trials", "ghost", math.max(12, text - 1), u292.hoverTick, 6);
                v358.Size = UDim2.fromScale(1, 1);
                v358.Activated:Connect(function() -- Line: 1319
                    -- upvalues: PetMenuTheme (ref), u292 (copy)
                    PetMenuTheme.PlayClick();
                    u292.openTrials();
                end);
            end;
        end;

        return;
    end;

    local v359 = v296.superimpose >= StarlightCharmsConfig.MAX_SUPERIMPOSE;
    local v360, v361 = findSuperimposeDupes(u292.data, v296);
    local v362 = v360[1];
    local MAX_SUPERIMPOSE = StarlightCharmsConfig.MAX_SUPERIMPOSE;
    local superimpose = v296.superimpose;
    local v363 = not v362 and 1 or math.max(1, v362.superimpose);
    local math_min_ret2 = math.min(MAX_SUPERIMPOSE, superimpose + v363);
    local u364 = "charm_super_" .. uid;
    local v365;

    if v362 == nil then
        v365 = false;
    else
        v365 = not v359 and u292.isArmed(u364);
    end;

    local v366;

    if Pet == nil then
        v366 = false;
    else
        v366 = v297.role == Pet.role;
    end;

    local v367 = {};

    if not v359 then
        if v362 then
            local uid2 = v362.uid;
            local v368 = {
                name = "SuperimposeBtn"
            };
            local v369;

            if v365 then
                v369 = string.format("Confirm: Use 1 Copy for S%d", math_min_ret2);
            else
                v369 = string.format("Superimpose to S%d", math_min_ret2);
            end;

            v368.text = v369;
            v368.kind = v365 and "danger" or "go";

            function v368.onClick() -- Line: 1348
                -- upvalues: PetMenuTheme (ref), u292 (copy), u364 (copy), uid (copy), uid2 (copy)
                PetMenuTheme.PlayClick();

                if u292.confirmTap(u364) then
                    u292.send("MenuCharmSuperimpose", uid, uid2);

                    return;
                end;

                u292.render();
            end;

            table.insert(v367, v368);
        elseif not v297.limited then
            table.insert(v367, {
                name = "FarmCharmBtn",
                text = "Get Charms in Trials",
                kind = "dark",

                onClick = function() -- Line: 1362, Name: onClick
                    -- upvalues: PetMenuTheme (ref), u292 (copy)
                    PetMenuTheme.PlayClick();
                    u292.openTrials();
                end
            });
        end;
    end;

    local v370 = makeBodyScroller(v312, "SuperScroll", 0, (#v367 <= 0 and 0 or makeStickyFooter(v312, v313, size.button, v367, text, u292.hoverTick)) + 1, v313, 8);
    local v371 = 1;
    local v372 = PetMenuTheme.Blank(v370, "SupHead", 8);
    v372.LayoutOrder = v371;
    local v373 = v371 + 1;
    v372.Size = UDim2.new(1, 0, 0, (math.max(30, head + 8)));
    PetMenuTheme.Label(v372, "Name", v297.name, v314, head, true, 9).Size = UDim2.new(1, -78, 1, 0);
    local v374 = PetMenuTheme.Slot(v372, "RankBadge", PetMenuTheme.KEY_TINT_GOLD, 8);
    v374.AnchorPoint = Vector2.new(1, 0.5);
    v374.Position = UDim2.new(1, 0, 0.5, 0);
    v374.Size = UDim2.fromOffset(70, 28);
    local v375 = PetMenuTheme.Label(v374, "Text", string.format("S%d / S%d", v296.superimpose, StarlightCharmsConfig.MAX_SUPERIMPOSE), PetMenuTheme.GOLD, 12, true, 9);
    v375.TextXAlignment = Enum.TextXAlignment.Center;
    v375.Size = UDim2.fromScale(1, 1);
    local v376;

    if v366 then
        v376 = string.format("%s · Active: %s Match", v297.passiveName, v297.role);
    else
        v376 = string.format("%s · Stats Only: Needs %s", v297.passiveName, v297.role);
    end;

    local v377;

    if v366 then
        v377 = PetMenuTheme.LIME;
    else
        v377 = PetMenuTheme.GOLD;
    end;

    local math_max_ret3 = math.max(11, text - 2);
    local v378 = PetMenuTheme.Wrapped(v370, "PassiveSub", v376, v377, math_max_ret3, true, 9);
    v378.LayoutOrder = v373;
    v378.Size = UDim2.new(1, 0, 0, 0);
    v378.AutomaticSize = Enum.AutomaticSize.Y;
    local v379 = v373 + 1;
    local v380 = PetMenuTheme.Solid(v370, "Div_" .. v379, PetMenuTheme.LINE, 0.78, 7);
    v380.LayoutOrder = v379;
    v380.Size = UDim2.new(1, 0, 0, 1);
    local v381 = v379 + 1;

    if v359 then
        local GOLD = PetMenuTheme.GOLD;
        local math_max_ret4 = math.max(11, text - 2);
        local v382 = PetMenuTheme.Wrapped(v370, "CurHead", "Current Passive (S5)", GOLD, math_max_ret4, true, 9);
        v382.LayoutOrder = v381;
        v382.Size = UDim2.new(1, 0, 0, 0);
        v382.AutomaticSize = Enum.AutomaticSize.Y;
        local v383 = v381 + 1;
        local v384 = v297.describe(StarlightCharmsConfig.MAX_SUPERIMPOSE);
        local TEXT = PetMenuTheme.TEXT;
        local math_max_ret5 = math.max(12, text - 1);
        local v385 = PetMenuTheme.Wrapped(v370, "CurDesc", v384, TEXT, math_max_ret5, false, 9);
        v385.LayoutOrder = v383;
        v385.Size = UDim2.new(1, 0, 0, 0);
        v385.AutomaticSize = Enum.AutomaticSize.Y;
        local v386 = v383 + 1;
        local v387 = PetMenuTheme.Solid(v370, "Div_" .. v386, PetMenuTheme.LINE, 0.78, 7);
        v387.LayoutOrder = v386;
        v387.Size = UDim2.new(1, 0, 0, 1);
        local v388 = v386 + 1;
        local v389 = PetMenuTheme.Slot(v370, "MaxSupBox", PetMenuTheme.KEY_TINT_GOLD, 8);
        v389.LayoutOrder = v388;
        local _ = v388 + 1;
        v389.Size = UDim2.new(1, 0, 0, 44);
        local v390 = PetMenuTheme.Label(v389, "Text", "Max Superimposition (S5)", PetMenuTheme.GOLD, text, true, 9);
        v390.TextXAlignment = Enum.TextXAlignment.Center;
        v390.Size = UDim2.fromScale(1, 1);

        return;
    end;

    local string_format_ret = string.format("Current (S%d)", v296.superimpose);
    local MUTED = PetMenuTheme.MUTED;
    local math_max_ret4 = math.max(11, text - 2);
    local v391 = PetMenuTheme.Wrapped(v370, "CurHead", string_format_ret, MUTED, math_max_ret4, true, 9);
    v391.LayoutOrder = v381;
    v391.Size = UDim2.new(1, 0, 0, 0);
    v391.AutomaticSize = Enum.AutomaticSize.Y;
    local v392 = v381 + 1;
    local v393 = v297.describe(v296.superimpose);
    local TEXT = PetMenuTheme.TEXT;
    local math_max_ret5 = math.max(12, text - 1);
    local v394 = PetMenuTheme.Wrapped(v370, "CurDesc", v393, TEXT, math_max_ret5, false, 9);
    v394.LayoutOrder = v392;
    v394.Size = UDim2.new(1, 0, 0, 0);
    v394.AutomaticSize = Enum.AutomaticSize.Y;
    local v395 = v392 + 1;
    local v396 = PetMenuTheme.Solid(v370, "Div_" .. v395, PetMenuTheme.LINE, 0.78, 7);
    v396.LayoutOrder = v395;
    v396.Size = UDim2.new(1, 0, 0, 1);
    local v397 = v395 + 1;
    local string_format_ret2 = string.format("Next (S%d)", math_min_ret2);
    local LIME = PetMenuTheme.LIME;
    local math_max_ret6 = math.max(11, text - 2);
    local v398 = PetMenuTheme.Wrapped(v370, "NextHead", string_format_ret2, LIME, math_max_ret6, true, 9);
    v398.LayoutOrder = v397;
    v398.Size = UDim2.new(1, 0, 0, 0);
    v398.AutomaticSize = Enum.AutomaticSize.Y;
    local v399 = v397 + 1;
    local v400 = v297.describe(math_min_ret2);
    local LIME2 = PetMenuTheme.LIME;
    local math_max_ret7 = math.max(12, text - 1);
    local v401 = PetMenuTheme.Wrapped(v370, "NextDesc", v400, LIME2, math_max_ret7, false, 9);
    v401.LayoutOrder = v399;
    v401.Size = UDim2.new(1, 0, 0, 0);
    v401.AutomaticSize = Enum.AutomaticSize.Y;
    local v402 = v399 + 1;
    local v403 = PetMenuTheme.Solid(v370, "Div_" .. v402, PetMenuTheme.LINE, 0.78, 7);
    v403.LayoutOrder = v402;
    v403.Size = UDim2.new(1, 0, 0, 1);
    local v404 = v402 + 1;

    if v362 then
        local string_format_ret3 = string.format("Available duplicates in bag: %d (will consume Lv.%d S%d copy).", #v360, v362.level, v362.superimpose);
        local TEXT2 = PetMenuTheme.TEXT;
        local math_max_ret8 = math.max(11, text - 2);
        local v405 = PetMenuTheme.Wrapped(v370, "DupeCount", string_format_ret3, TEXT2, math_max_ret8, true, 9);
        v405.LayoutOrder = v404;
        v405.Size = UDim2.new(1, 0, 0, 0);
        v405.AutomaticSize = Enum.AutomaticSize.Y;
        local v406 = v404 + 1;

        if v365 then
            local SHORT = PetMenuTheme.SHORT;
            local math_max_ret9 = math.max(11, text - 2);
            local v407 = PetMenuTheme.Wrapped(v370, "ArmWarn", "Tap Confirm below to permanently consume 1 duplicate copy.", SHORT, math_max_ret9, true, 9);
            v407.LayoutOrder = v406;
            v407.Size = UDim2.new(1, 0, 0, 0);
            v407.AutomaticSize = Enum.AutomaticSize.Y;
            local _ = v406 + 1;
        end;
    else
        local v408;

        if v361 > 0 then
            v408 = string.format("No unlocked, unequipped duplicate of %s available (%d copy locked or equipped). Unequip and unlock one first.", v297.name, v361);
        elseif v297.limited then
            v408 = string.format("You need another copy of %s. Look for it when it\'s featured on the Charm Banner.", v297.name);
        else
            v408 = string.format("No duplicate of %s in your bag yet. Earn copies from Weekly Bosses, Relic Dens, or Charm Banners.", v297.name);
        end;

        local MUTED2 = PetMenuTheme.MUTED;
        local math_max_ret8 = math.max(11, text - 2);
        local v409 = PetMenuTheme.Wrapped(v370, "NoDupe", v408, MUTED2, math_max_ret8, false, 9);
        v409.LayoutOrder = v404;
        v409.Size = UDim2.new(1, 0, 0, 0);
        v409.AutomaticSize = Enum.AutomaticSize.Y;
        local _ = v404 + 1;
    end;
end;

function v1.Render(p410: userdata, p411: any, p412: number, p413: number) -- Line: 1461
    -- upvalues: renderSwitch (copy), renderEnhance (copy), renderOverview (copy)
    if p411.subView == "charm_switch" then
        renderSwitch(p410, p411, p412, p413);

        return;
    end;

    if p411.subView == "charm_enhance" then
        renderEnhance(p410, p411, p412, p413);

        return;
    end;

    renderOverview(p410, p411, p412, p413);
end;

return v1;