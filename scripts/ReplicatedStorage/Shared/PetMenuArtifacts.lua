-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local GameAudio = require(script_Parent.GameAudio);
local PetStats = require(script_Parent.PetStats);
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local v1 = {};
local u2 = { "all", "collar", "paws", "charm", "core" };
local u3 = { "rarity", "level", "set" };
local u4 = {
    rarity = "Rarity",
    level = "Level",
    set = "Set"
};
local u5 = { "spd", "critRate", "critDmg", "elemDmg", "breakDmg", "energyRegen", "healBoost", "effectHit", "atkPct", "defPct", "hpPct", "hp", "atk", "def", "effectRes" };
local u6 = {
    hpPct = "hp",
    atkPct = "atk",
    defPct = "def"
};

local function statIconKey(p7: string) -- Line: 62
    -- upvalues: u6 (copy)
    return u6[p7] or p7;
end;

local function statLabel(p8: string) -- Line: 66
    -- upvalues: PetStats (copy)
    return PetStats.STAT_LABELS[p8] or p8;
end;

local function statShort(p9: string) -- Line: 71
    -- upvalues: PetStats (copy)
    return PetStats.STAT_SHORT[p9] or p9;
end;

local function slotMetaOf(p10: string) -- Line: 76
    -- upvalues: PetStats (copy)
    return PetStats.SLOT_META[p10] or {
        desc = "",
        label = p10,
        short = string.upper(p10)
    };
end;

local function artifactTitle(p11) -- Line: 81
    -- upvalues: PetStats (copy)
    local v12 = PetStats.SETS[p11.setId];
    local v13;

    if v12 then
        v13 = v12.name;
    else
        v13 = p11.setId;
    end;

    local slot = p11.slot;

    return string.format("%s %s", v13, (PetStats.SLOT_META[slot] or {
        desc = "",
        label = slot,
        short = string.upper(slot)
    }).label);
end;

local function starsText(p14: number) -- Line: 86
    local string_rep = string.rep;
    local math_floor_ret = math.floor(p14);

    return string_rep("★", (math.clamp(math_floor_ret, 1, 5)));
end;

local function raiseZ(p15: userdata, p16: number) -- Line: 92
    local v17 = p16 - p15.ZIndex;
    p15.ZIndex = p16;

    for _, descendant in ipairs(p15:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = descendant.ZIndex + v17;
        end;
    end;
end;

local function addListLayout(p18: userdata, p19: number) -- Line: 102
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p19);
    UIListLayout.Parent = p18;

    return UIListLayout;
end;

local function addPad(p20: userdata, p21: number, p22: number, p23: number, p24: number) -- Line: 111
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, p21);
    UIPadding.PaddingBottom = UDim.new(0, p22);
    UIPadding.PaddingLeft = UDim.new(0, p23);
    UIPadding.PaddingRight = UDim.new(0, p24);
    UIPadding.Parent = p20;

    return UIPadding;
end;

local function equippedRelicsOf(p25) -- Line: 121
    -- upvalues: PetMenuTheme (copy), PetStats (copy)
    local v26 = PetMenuTheme.RosterEntryOf(p25.data, p25.petId);
    local v27;

    if v26 and typeof(v26.relics) == "table" then
        v27 = v26.relics;
    else
        v27 = nil;
    end;

    local v28 = {};
    local v29 = 0;

    if v27 then
        for _, v in ipairs(PetStats.SLOTS) do
            local v30 = v27[v];

            if typeof(v30) == "string" and v30 ~= "" then
                local v31 = p25.data.artifacts[v30];

                if v31 and v31.slot == v then
                    v28[v] = v31;
                    v29 = v29 + 1;
                end;
            end;
        end;
    end;

    return v28, v29;
end;

local function sortArtifacts(p32: table, u33: string) -- Line: 141
    table.sort(p32, function(p34, p35) -- Line: 142
        -- upvalues: u33 (copy)
        if u33 == "level" and p34.level ~= p35.level then
            return p34.level > p35.level;
        end;

        if u33 == "set" and p34.setId ~= p35.setId then
            return p34.setId < p35.setId;
        end;

        if p34.rarity ~= p35.rarity then
            return p34.rarity > p35.rarity;
        end;

        if p34.level == p35.level then
            return p34.uid < p35.uid;
        end;

        return p34.level > p35.level;
    end);
end;

local function scanBag(p36) -- Line: 159
    -- upvalues: u4 (copy), PetStats (copy), u5 (copy)
    local state = p36.state;
    local slotFilter = state.slotFilter;
    local setFilter = state.setFilter;
    local statFilter = state.statFilter;
    local u37 = not u4[state.sortKey] and "rarity" or state.sortKey;
    local v38 = 0;
    local v39 = {};
    local v40 = {};
    local v41 = 0;
    local v42 = {};
    local v43 = {};
    local v44 = 0;

    for _, v in pairs(p36.data.artifacts) do
        v38 = v38 + 1;

        if (not slotFilter or v.slot == slotFilter) and (not setFilter or v.setId == setFilter) then
            v39[v.mainStat.stat] = true;

            if not statFilter or v.mainStat.stat == statFilter then
                table.insert(v43, v);
            end;
        end;

        if not (v.locked or v.equippedPetId) then
            if v.discarded then
                table.insert(v40, v.uid);
                v44 = v44 + PetStats.SalvageDust(v.rarity, v.level);
            end;

            if v.rarity < 5 then
                table.insert(v42, v.uid);
                v41 = v41 + PetStats.SalvageDust(v.rarity, v.level);
            end;
        end;
    end;

    local v45 = {};

    for _, v in ipairs(u5) do
        if v39[v] then
            table.insert(v45, v);
        end;
    end;

    table.sort(v43, function(p46, p47) -- Line: 142
        -- upvalues: u37 (copy)
        if u37 == "level" and p46.level ~= p47.level then
            return p46.level > p47.level;
        end;

        if u37 == "set" and p46.setId ~= p47.setId then
            return p46.setId < p47.setId;
        end;

        if p46.rarity ~= p47.rarity then
            return p46.rarity > p47.rarity;
        end;

        if p46.level == p47.level then
            return p46.uid < p47.uid;
        end;

        return p46.level > p47.level;
    end);

    return {
        bag = v43,
        totalBag = v38,
        presentStats = v45,
        trashed = v40,
        trashedDust = v44,
        spare = v42,
        spareDust = v41
    };
end;

local function pickForSlot(p48: any, p49: string) -- Line: 215
    -- upvalues: equippedRelicsOf (copy), u4 (copy)
    local v50 = equippedRelicsOf(p48);

    if v50[p49] then
        return v50[p49].uid;
    end;

    local v51 = {};

    for _, v in pairs(p48.data.artifacts) do
        if v.slot == p49 then
            table.insert(v51, v);
        end;
    end;

    if #v51 == 0 then
        return nil;
    end;

    local u52 = not u4[p48.state.sortKey] and "rarity" or p48.state.sortKey;
    table.sort(v51, function(p53, p54) -- Line: 142
        -- upvalues: u52 (copy)
        if u52 == "level" and p53.level ~= p54.level then
            return p53.level > p54.level;
        end;

        if u52 == "set" and p53.setId ~= p54.setId then
            return p53.setId < p54.setId;
        end;

        if p53.rarity ~= p54.rarity then
            return p53.rarity > p54.rarity;
        end;

        if p53.level == p54.level then
            return p53.uid < p54.uid;
        end;

        return p53.level > p54.level;
    end);

    return v51[1].uid;
end;

local function pickFirstEquippedOrBag(p55) -- Line: 234
    -- upvalues: equippedRelicsOf (copy), PetStats (copy), u4 (copy)
    local v56 = equippedRelicsOf(p55);

    for _, v in ipairs(PetStats.SLOTS) do
        if v56[v] then
            return v56[v].uid;
        end;
    end;

    local v57 = {};

    for _, v in pairs(p55.data.artifacts) do
        table.insert(v57, v);
    end;

    if #v57 == 0 then
        return nil;
    end;

    local u58 = not u4[p55.state.sortKey] and "rarity" or p55.state.sortKey;
    table.sort(v57, function(p59, p60) -- Line: 142
        -- upvalues: u58 (copy)
        if u58 == "level" and p59.level ~= p60.level then
            return p59.level > p60.level;
        end;

        if u58 == "set" and p59.setId ~= p60.setId then
            return p59.setId < p60.setId;
        end;

        if p59.rarity ~= p60.rarity then
            return p59.rarity > p60.rarity;
        end;

        if p59.level == p60.level then
            return p59.uid < p60.uid;
        end;

        return p59.level > p60.level;
    end);

    return v57[1].uid;
end;

local function compareText(p61, p62, p63) -- Line: 253
    -- upvalues: PetStats (copy)
    local data = p61.data;
    local petId = p61.petId;
    local v64 = data.roster[tostring(petId)];
    local v65;

    if typeof(v64) == "table" and typeof(v64.relics) == "table" then
        v65 = v64.relics[p62.slot];
    else
        v65 = nil;
    end;

    local v66;

    if typeof(v65) == "string" and v65 ~= "" then
        v66 = data.artifacts[v65];
    else
        v66 = nil;
    end;

    local v67 = typeof(v64) ~= "table" and {} or table.clone(v64);
    v67.relics = typeof(v67.relics) ~= "table" and {} or table.clone(v67.relics);
    v67.relics[p62.slot] = p62.uid;
    local v68 = PetStats.Compute(petId, v67, data.artifacts, data.charms);
    local u69 = {};

    local function add(p70: string, p71: number, p72: number, p73: string) -- Line: 264
        -- upvalues: u69 (copy)
        if math.abs(p71) > 0.0004 then
            local v74 = {
                name = p70,
                weight = math.abs(p71 * p72),
                text = p73,
                up = p71 > 0
            };
            table.insert(u69, v74);
        end;
    end;

    local v75 = v68.hp - p63.hp;
    local string_format_ret = string.format("%+d", v68.hp - p63.hp);

    if math.abs(v75) > 0.0004 then
        local v76 = {
            name = "HP",
            weight = math.abs(v75 * 0.1),
            text = string_format_ret,
            up = v75 > 0
        };
        table.insert(u69, v76);
    end;

    local v77 = v68.atk - p63.atk;
    local string_format_ret2 = string.format("%+d", v68.atk - p63.atk);

    if math.abs(v77) > 0.0004 then
        local v78 = {
            name = "ATK",
            weight = math.abs(v77 * 1),
            text = string_format_ret2,
            up = v77 > 0
        };
        table.insert(u69, v78);
    end;

    local v79 = v68.def - p63.def;
    local string_format_ret3 = string.format("%+d", v68.def - p63.def);

    if math.abs(v79) > 0.0004 then
        local v80 = {
            name = "DEF",
            weight = math.abs(v79 * 1),
            text = string_format_ret3,
            up = v79 > 0
        };
        table.insert(u69, v80);
    end;

    local v81 = v68.spd - p63.spd;
    local string_format_ret4 = string.format("%+d", v68.spd - p63.spd);

    if math.abs(v81) > 0.0004 then
        local v82 = {
            name = "SPD",
            weight = math.abs(v81 * 8),
            text = string_format_ret4,
            up = v81 > 0
        };
        table.insert(u69, v82);
    end;

    local v83 = v68.critRate - p63.critRate;
    local string_format_ret5 = string.format("%+.1f%%", (v68.critRate - p63.critRate) * 100);

    if math.abs(v83) > 0.0004 then
        local v84 = {
            name = "CRIT Rate",
            weight = math.abs(v83 * 600),
            text = string_format_ret5,
            up = v83 > 0
        };
        table.insert(u69, v84);
    end;

    local v85 = v68.critDmg - p63.critDmg;
    local string_format_ret6 = string.format("%+.1f%%", (v68.critDmg - p63.critDmg) * 100);

    if math.abs(v85) > 0.0004 then
        local v86 = {
            name = "CRIT DMG",
            weight = math.abs(v85 * 300),
            text = string_format_ret6,
            up = v85 > 0
        };
        table.insert(u69, v86);
    end;

    local v87 = v68.elemDmg - p63.elemDmg;
    local string_format_ret7 = string.format("%+.1f%%", (v68.elemDmg - p63.elemDmg) * 100);

    if math.abs(v87) > 0.0004 then
        local v88 = {
            name = "Elem DMG",
            weight = math.abs(v87 * 400),
            text = string_format_ret7,
            up = v87 > 0
        };
        table.insert(u69, v88);
    end;

    for _, v in ipairs({ "breakDmg", "effectHit", "effectRes", "energyRegen", "healBoost" }) do
        local v89 = v68[v] - p63[v];
        local v90 = PetStats.STAT_LABELS[v] or v;
        local v91 = v == "energyRegen" and 900 or 350;
        local string_format_ret8 = string.format("%+.1f%%", v89 * 100);

        if math.abs(v89) > 0.0004 then
            local v92 = {
                name = v90,
                weight = math.abs(v89 * v91),
                text = string_format_ret8,
                up = v89 > 0
            };
            table.insert(u69, v92);
        end;
    end;

    local v93 = {};

    if v66 and v66.setId ~= p62.setId then
        local v94 = p63.setCounts[v66.setId] or 0;
        local v95 = v68.setCounts[v66.setId] or 0;
        local v96 = PetStats.SETS[v66.setId];
        local v97;

        if v96 then
            v97 = v96.name;
        else
            v97 = v66.setId;
        end;

        if v94 >= 4 and v95 < 4 then
            table.insert(v93, string.format("<font color=\"#ff9e94\">loses 4-Pc %s</font>", v97));
        elseif v94 >= 2 and v95 < 2 then
            table.insert(v93, string.format("<font color=\"#ff9e94\">loses 2-Pc %s</font>", v97));
        end;
    end;

    local v98 = p63.setCounts[p62.setId] or 0;
    local v99 = v68.setCounts[p62.setId] or 0;
    local v100 = PetStats.SETS[p62.setId];
    local v101;

    if v100 then
        v101 = v100.name;
    else
        v101 = p62.setId;
    end;

    if v98 < 4 and v99 >= 4 then
        table.insert(v93, string.format("<font color=\"#6ce894\">activates 4-Pc %s</font>", v101));
    elseif v98 < 2 and v99 >= 2 then
        table.insert(v93, string.format("<font color=\"#6ce894\">activates 2-Pc %s</font>", v101));
    end;

    local v102;

    if v66 then
        local v103 = PetStats.SETS[v66.setId];
        local v104;

        if v103 then
            v104 = v103.name;
        else
            v104 = v66.setId;
        end;

        local slot = v66.slot;
        v102 = string.format("Replacing %s (+%d): ", string.format("%s %s", v104, (PetStats.SLOT_META[slot] or {
            desc = "",
            label = slot,
            short = string.upper(slot)
        }).label), v66.level);
    else
        v102 = "Empty slot bonus: ";
    end;

    if #u69 == 0 and #v93 == 0 then
        return v102 .. "no stat change.";
    end;

    table.sort(u69, function(p105, p106) -- Line: 317
        return p105.weight > p106.weight;
    end);
    local v107 = {};

    for i = 1, math.min(4, #u69) do
        local v108 = u69[i];
        table.insert(v107, string.format("%s <font color=\"%s\">%s</font>", v108.name, v108.up and "#6ce894" or "#ff9e94", v108.text));
        local _ = i;
    end;

    for _, v in ipairs(v93) do
        table.insert(v107, v);
    end;

    return v102 .. table.concat(v107, ", ");
end;

local function makeHairlineRow(p109: userdata, p110: number, p111: number) -- Line: 339
    -- upvalues: PetMenuTheme (copy)
    local v112 = PetMenuTheme.Blank(p109, "Divider_" .. p110, 7);
    v112.LayoutOrder = p110;
    v112.Size = UDim2.fromOffset(p111, 5);
    local v113 = PetMenuTheme.Solid(v112, "Line", PetMenuTheme.LINE, 0.76, 7);
    v113.Position = UDim2.fromOffset(0, 2);
    v113.Size = UDim2.new(1, 0, 0, 1);

    return v112;
end;

local function makeAutoWrapped(p114: userdata, p115: string, p116: string, p117, p118: number, p119: number, p120: number, p121: boolean?, p122: boolean?) -- Line: 349
    -- upvalues: PetMenuTheme (copy)
    local v123 = PetMenuTheme.Wrapped(p114, p115, p116, p117, p118, p121, 8);
    v123.LayoutOrder = p120;
    v123.Size = UDim2.fromOffset(p119, 0);
    v123.AutomaticSize = Enum.AutomaticSize.Y;

    if p122 then
        v123.RichText = true;
    end;

    return v123;
end;

local Color3_fromRGB_ret = Color3.fromRGB(120, 52, 58);

local function slotBox(p124: userdata, p125: string, p126, p127: number, p128: boolean?) -- Line: 377
    -- upvalues: PetMenuTheme (copy)
    local v129 = PetMenuTheme.Blank(p124, p125, p127);
    local v130 = PetMenuTheme.Chrome(v129, "tile", {
        tint = p126
    });

    if p128 then
        v130.skin.SliceScale = 1;
    end;

    return v129;
end;

local function slotContent(p131: userdata, p132: number, p133: number, p134: number, p135: number, p136: number) -- Line: 387
    -- upvalues: PetMenuTheme (copy)
    local v137 = PetMenuTheme.Blank(p131, "Content", p136);
    v137.Size = UDim2.fromScale(1, 0);
    v137.AutomaticSize = Enum.AutomaticSize.Y;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, p132);
    UIPadding.PaddingBottom = UDim.new(0, p133);
    UIPadding.PaddingLeft = UDim.new(0, p134);
    UIPadding.PaddingRight = UDim.new(0, p135);
    UIPadding.Parent = v137;

    return v137;
end;

local function rarityBadgeTint(p138: number) -- Line: 402
    -- upvalues: PetMenuTheme (copy)
    if p138 >= 5 then
        return PetMenuTheme.KEY_TINT_GOLD;
    end;

    if p138 == 4 then
        return PetMenuTheme.SLOT_TINT:Lerp(PetMenuTheme.PURP, 0.3);
    end;

    return PetMenuTheme.SLOT_TINT;
end;

local function keyButton(p139: userdata, p140: string, p141: number, p142: number, p143: boolean, p144: function?, p145: number?) -- Line: 412
    -- upvalues: PetMenuTheme (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p140;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.Size = UDim2.fromOffset(p141, p142);
    TextButton.ZIndex = p145 or 8;
    TextButton.Parent = p139;
    local Chrome = PetMenuTheme.Chrome;
    local v146 = {};
    local v147;

    if p143 then
        v147 = PetMenuTheme.KEY_TINT_ON;
    else
        v147 = PetMenuTheme.KEY_TINT;
    end;

    v146.tint = v147;
    v146.active = p143;
    v146.hoverFn = p144;

    return TextButton, Chrome(TextButton, "raised", v146);
end;

local function keyCaption(p148: userdata, p149: string, p150: number, p151: number, p152: number, p153: number) -- Line: 440
    -- upvalues: PetMenuTheme (copy)
    local v154 = PetMenuTheme.Label(p148, "Label", p149, PetMenuTheme.WHITE, p152, true, p153);
    v154.TextXAlignment = Enum.TextXAlignment.Center;
    v154.Position = UDim2.fromOffset(4, 0);
    v154.Size = UDim2.fromOffset(math.max(1, p150 - 8 - PetMenuTheme.BTN_SHADOW), (math.max(1, p151 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP)));
    PetMenuTheme.TextShadow(v154);

    return v154;
end;

local function fitCaption(p155: userdata, p156: number) -- Line: 450
    -- upvalues: PetMenuTheme (copy)
    if p156 < 120 then
        p155.Position = UDim2.fromOffset(3, 0);
        p155.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    end;
end;

local function drawLevelPill(p157: userdata, p158: string, p159: boolean, p160: number, p161: number) -- Line: 458
    -- upvalues: PetMenuTheme (copy)
    local v162 = math.round(#p158 * (p160 * 0.62)) + 20;
    local math_max_ret = math.max(44, v162);
    local math_max_ret2 = math.max(22, p160 + 10);
    local v163;

    if p159 then
        v163 = PetMenuTheme.KEY_TINT_GOLD;
    else
        v163 = PetMenuTheme.SLOT_TINT;
    end;

    local v164 = PetMenuTheme.Blank(p157, "LevelPill", p161);
    local v165 = PetMenuTheme.Chrome(v164, "tile", {
        tint = v163
    });

    if math_max_ret2 < 26 then
        v165.skin.SliceScale = 1;
    end;

    v164.Size = UDim2.fromOffset(math_max_ret, math_max_ret2);
    local v166;

    if p159 then
        v166 = PetMenuTheme.GOLD;
    else
        v166 = PetMenuTheme.TEXT;
    end;

    local v167 = PetMenuTheme.Label(v164, "Text", p158, v166, p160, true, p161 + 1);
    v167.TextXAlignment = Enum.TextXAlignment.Center;
    v167.Size = UDim2.fromScale(1, 1);

    return v164;
end;

local u168 = { {
        slot = "collar",
        dx = -1,
        dy = -1
    }, {
        slot = "paws",
        dx = 1,
        dy = -1
    }, {
        slot = "charm",
        dx = -1,
        dy = 1
    }, {
        slot = "core",
        dx = 1,
        dy = 1
    } };

local function renderOrbitStage(p169: userdata, u170: any, p171: number, p172: number, p173: table, p174: number) -- Line: 480
    -- upvalues: PetMenuTheme (copy), u168 (copy), PetStats (copy), drawLevelPill (copy), pickForSlot (copy)
    local tier = u170.size.tier;
    local text = u170.size.text;
    local v175;

    if tier == "phonePortrait" then
        local math_min_ret = math.min(p171 * 0.2, p172 * 0.29);
        local math_floor_ret = math.floor(math_min_ret);
        v175 = math.clamp(math_floor_ret, 56, 68);
    elseif tier == "phoneLandscape" then
        local math_min_ret = math.min(p171 * 0.22, p172 * 0.26);
        local math_floor_ret = math.floor(math_min_ret);
        v175 = math.clamp(math_floor_ret, 56, 68);
    else
        local v176 = math.min(p171, p172) * 0.21;
        local math_floor_ret = math.floor(v176);
        v175 = math.clamp(math_floor_ret, 68, 86);
    end;

    local math_round_ret = math.round(p171 / 2);
    local v177 = math.round(p172 / 2) - 8;
    local math_max_ret = math.max(v175 * 0.66, p171 / 2 - v175 / 2 - 16);
    local math_max_ret2 = math.max(v175 * 0.62, p172 / 2 - v175 / 2 - 24);
    local math_min_ret = math.min(math_max_ret, math_max_ret2, tier == "desktop" and 118 or 96);
    local math_round_ret2 = math.round(math_min_ret * 3.05);
    local math_round_ret3 = math.round(v175 * 2.1);
    local math_min_ret2 = math.min(p171 - 6, p172 - 6);
    local math_clamp_ret = math.clamp(math_round_ret2, math_round_ret3, math_min_ret2);
    local v178 = PetMenuTheme.OrbitRing(p169, math_clamp_ret, 4);
    v178.AnchorPoint = Vector2.new(0.5, 0.5);
    v178.Position = UDim2.fromOffset(math_round_ret, v177);
    local v179 = PetMenuTheme.Blank(p169, "OrbitCenter", 6);
    v179.AnchorPoint = Vector2.new(0.5, 0.5);
    v179.Position = UDim2.fromOffset(math_round_ret, v177);
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret4 = math.round(math_min_ret * 1.15);
    v179.Size = UDim2_fromOffset(math.max(66, math_round_ret4), 46);
    local Label = PetMenuTheme.Label;
    local string_format_ret = string.format("%d / 4", p174);
    local v180;

    if p174 == 4 then
        v180 = PetMenuTheme.GOLD;
    else
        v180 = PetMenuTheme.TEXT;
    end;

    local v181;

    if tier == "phonePortrait" then
        v181 = math.max(14, text + 1);
    else
        v181 = text + 3;
    end;

    local v182 = Label(v179, "EquippedCount", string_format_ret, v180, v181, true, 7);
    v182.TextXAlignment = Enum.TextXAlignment.Center;
    v182.Size = UDim2.new(1, 0, 0, 24);
    v182.Position = UDim2.fromOffset(0, 2);
    PetMenuTheme.TextShadow(v182);
    local v183 = PetMenuTheme.Label(v179, "Sub", "Equipped", PetMenuTheme.DIM, math.max(10, text - 3), false, 7);
    v183.TextXAlignment = Enum.TextXAlignment.Center;
    v183.Size = UDim2.new(1, 0, 0, 16);
    v183.Position = UDim2.fromOffset(0, 25);

    for _, v in ipairs(u168) do
        local slot = v.slot;
        local v184 = PetStats.SLOT_META[slot] or {
            desc = "",
            label = slot,
            short = string.upper(slot)
        };
        local v185 = p173[slot];
        local math_round_ret5 = math.round(math_round_ret + v.dx * math_min_ret);
        local math_round_ret6 = math.round(v177 + v.dy * math_min_ret);
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "OrbitNode_" .. slot;
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        TextButton.BorderSizePixel = 0;
        TextButton.Selectable = true;
        TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
        TextButton.Position = UDim2.fromOffset(math_round_ret5, math_round_ret6);
        TextButton.Size = UDim2.fromOffset(v175, v175);
        TextButton.BackgroundTransparency = 1;
        TextButton.ZIndex = 8;
        TextButton.Parent = p169;
        local v186;

        if v185 == nil then
            v186 = false;
        else
            v186 = v185.level >= PetStats.MAX_ARTIFACT_LEVEL;
        end;

        local Chrome = PetMenuTheme.Chrome;
        local v187 = {};
        local v188;

        if v186 then
            v188 = PetMenuTheme.KEY_TINT_GOLD;
        elseif v185 then
            v188 = PetMenuTheme.KEY_TINT;
        else
            v188 = PetMenuTheme.SLOT_TINT;
        end;

        v187.tint = v188;
        v187.hoverFn = u170.hoverTick;
        Chrome(TextButton, "ring", v187);

        if v185 then
            local math_round_ret7 = math.round(v175 * 0.6);
            local v189 = PetMenuTheme.ArtifactSprite(TextButton, {
                setId = v185.setId,
                slot = v185.slot
            }, math_round_ret7, 9);
            v189.AnchorPoint = Vector2.new(0.5, 0.5);
            v189.Position = UDim2.new(0.5, -1, 0.46, -1);
            local v190 = v175 >= 64 and 14 or 12;
            local v191 = PetMenuTheme.RarityColor(v185.rarity);
            local v192 = PetMenuTheme.Blank(TextButton, "RarityGem", 10);
            PetMenuTheme.Chrome(v192, "tile", {
                tint = v191
            }).skin.SliceScale = 1;
            v192.AnchorPoint = Vector2.new(0.5, 0.5);
            v192.Position = UDim2.new(0.78, -1, 0.22, -1);
            v192.Size = UDim2.fromOffset(v190, v190);
            local v193 = drawLevelPill(p169, "+" .. tostring(v185.level), v186, math.max(11, text - 3), 11);
            v193.Name = "Pill_" .. slot;
            v193.AnchorPoint = Vector2.new(0.5, 0.5);
            v193.Position = UDim2.fromOffset(math_round_ret5, math_round_ret6 + math.round(v175 / 2) + 2);

            if p172 >= 240 then
                local v194 = math_round_ret6 + math.round(v175 / 2) + 2 + math.ceil(v193.Size.Y.Offset / 2) + 1;
                local v195 = PetMenuTheme.Label(p169, "Cap_" .. slot, v184.label, PetMenuTheme.MUTED, math.max(10, text - 4), false, 10);
                v195.TextXAlignment = Enum.TextXAlignment.Center;
                v195.AnchorPoint = Vector2.new(0.5, 0);
                v195.Position = UDim2.fromOffset(math_round_ret5, v194);
                v195.Size = UDim2.fromOffset(v175 + 18, 14);
            end;
        else
            local v196 = PetMenuTheme.SLOT_V3_KEY[slot] or "collar";
            local math_round_ret7 = math.round(v175 * 0.44);
            local v197 = PetMenuTheme.V3Icon(TextButton, v196, math_round_ret7, 9);
            v197.AnchorPoint = Vector2.new(0.5, 0.5);
            v197.Position = UDim2.new(0.5, -1, 0.5, -1);
            v197.ImageColor3 = PetMenuTheme.MUTED;
            v197.ImageTransparency = 0.28;
            local v198 = PetMenuTheme.Label(p169, "EmptyCap_" .. slot, v184.label, PetMenuTheme.MUTED, math.max(11, text - 3), true, 10);
            v198.TextXAlignment = Enum.TextXAlignment.Center;
            v198.AnchorPoint = Vector2.new(0.5, 0);
            v198.Position = UDim2.fromOffset(math_round_ret5, math_round_ret6 + math.round(v175 / 2) + 4);
            v198.Size = UDim2.fromOffset(v175 + 24, 16);
        end;

        TextButton.Activated:Connect(function() -- Line: 594
            -- upvalues: PetMenuTheme (ref), u170 (copy), slot (copy), pickForSlot (ref)
            PetMenuTheme.PlayClick();
            u170.state.slotFilter = slot;
            u170.state.bagPage = 1;
            u170.state.filterPopoverOpen = false;
            u170.state.artifactInspectOpen = false;
            u170.state.pickedArtifact = pickForSlot(u170, slot);
            u170.openSubView("artifact_switch");
        end);
    end;
end;

local function renderOverview(p199: userdata, u200: any, p201: number, p202: number) -- Line: 606
    -- upvalues: PetMenuTheme (copy), equippedRelicsOf (copy), renderOrbitStage (copy), addPad (copy), makeHairlineRow (copy), PetStats (copy), pickFirstEquippedOrBag (copy)
    local tier = u200.size.tier;
    local text = u200.size.text;
    local button = u200.size.button;
    local v203 = PetMenuTheme.StatsOf(u200.data, u200.petId);
    local v204, v205 = equippedRelicsOf(u200);
    local v206 = PetMenuTheme.Blank(p199, "OrbitStage", 4);
    local v207;

    if tier == "phonePortrait" then
        local math_round_ret = math.round(p202 * 0.4);
        local math_clamp_ret = math.clamp(math_round_ret, 178, 250);
        v206.Position = UDim2.fromOffset(0, 0);
        v206.Size = UDim2.fromOffset(p201, math_clamp_ret);
        renderOrbitStage(v206, u200, p201, math_clamp_ret, v204, v205);
        p202 = math.max(160, p202 - math_clamp_ret - 8);
        v207 = PetMenuTheme.Scrim(p199, "OverviewPanel", 8, 0.16, 5);
        v207.Position = UDim2.fromOffset(0, math_clamp_ret + 8);
        v207.Size = UDim2.fromOffset(p201, p202);
    else
        local v208;

        if tier == "desktop" then
            local math_round_ret = math.round(p201 * 0.36);
            v208 = math.clamp(math_round_ret, 340, 428);
        elseif tier == "tablet" then
            local math_round_ret = math.round(p201 * 0.38);
            v208 = math.clamp(math_round_ret, 300, 352);
        else
            local math_round_ret = math.round(p201 * 0.54);
            v208 = math.clamp(math_round_ret, 300, 430);
        end;

        local math_max_ret = math.max(180, p201 - v208 - (tier == "phoneLandscape" and 10 or 14));
        v206.Position = UDim2.fromOffset(0, 0);
        v206.Size = UDim2.fromOffset(math_max_ret, p202);
        renderOrbitStage(v206, u200, math_max_ret, p202, v204, v205);
        v207 = PetMenuTheme.Scrim(p199, "OverviewPanel", 8, 0.16, 5);
        v207.Position = UDim2.fromOffset(p201 - v208, 0);
        v207.Size = UDim2.fromOffset(v208, p202);
        p201 = v208;
    end;

    local v209 = u200.size.compact and 10 or 14;
    local v210 = v209 + PetMenuTheme.PANEL_SHADOW;
    local v211 = p201 - v209 - v210;
    local v212 = button + v210 + 10;
    local math_max_ret = math.max(60, p202 - v209 - v212);
    local v213 = PetMenuTheme.Scroller(v207, "SummaryScroll", false, 6);
    v213.Position = UDim2.fromOffset(v209, v209);
    v213.Size = UDim2.fromOffset(v211, math_max_ret);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = v213;
    addPad(v213, 0, 8, 0, 8);
    local math_max_ret2 = math.max(160, v211 - 8);
    local u214 = 0;

    local function nextOrder() -- Line: 661
        -- upvalues: u214 (ref)
        u214 = u214 + 1;

        return u214;
    end;

    local v215 = PetMenuTheme.Blank(v213, "HeaderRow", 7);
    u214 = u214 + 1;
    v215.LayoutOrder = u214;
    v215.Size = UDim2.fromOffset(math_max_ret2, button);
    local v216 = PetMenuTheme.Label(v215, "Title", "Combat Summary", PetMenuTheme.TEXT, u200.size.head - 1, true, 8);
    v216.Position = UDim2.fromOffset(0, 0);
    v216.Size = UDim2.new(1, -106, 1, -PetMenuTheme.BTN_LIP);
    PetMenuTheme.TextShadow(v216);
    local v217, v218 = PetMenuTheme.Button(v215, "AllStats", "All Stats", "ghost", math.max(12, text - 2), u200.hoverTick, 6);
    v217.Position = UDim2.new(1, -98, 0, 0);
    v217.Size = UDim2.fromOffset(98, button);
    v218.Position = UDim2.fromOffset(3, 0);
    v218.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
    v217.Activated:Connect(function() -- Line: 681
        -- upvalues: PetMenuTheme (ref), u200 (copy)
        PetMenuTheme.PlayClick();
        u200.state.showAllStatsModal = true;
        u200.render();
    end);
    local v219 = u200.size.compact and 26 or 30;

    for _, v in ipairs({
        {
            key = "hp",
            label = "HP",
            val = v203.hp,
            base = v203.baseHp
        },
        {
            key = "atk",
            label = "ATK",
            val = v203.atk,
            base = v203.baseAtk
        },
        {
            key = "def",
            label = "DEF",
            val = v203.def,
            base = v203.baseDef
        },
        {
            key = "spd",
            label = "SPD",
            val = v203.spd,
            base = v203.baseSpd
        }
    }) do
        local v220 = v.val - v.base;
        local v221;

        if v220 > 0 then
            v221 = "+" .. PetMenuTheme.Commas(v220);
        else
            v221 = nil;
        end;

        local v222 = PetMenuTheme.StatRow(v213, "Stat_" .. v.key, v.key, v.label, PetMenuTheme.Commas(v.val), v221, 0, math_max_ret2, v219, text, false, false, 8);
        u214 = u214 + 1;
        v222.LayoutOrder = u214;
    end;

    u214 = u214 + 1;
    makeHairlineRow(v213, u214, math_max_ret2);
    local v223 = PetMenuTheme.Label(v213, "SetEffectsHead", "Active Set Effects", PetMenuTheme.TEXT, text, true, 8);
    u214 = u214 + 1;
    v223.LayoutOrder = u214;
    v223.Size = UDim2.fromOffset(math_max_ret2, text + 6);
    local v224 = 0;

    for _, v in ipairs(PetStats.SET_ORDER) do
        local v225 = v203.setCounts[v] or 0;
        local v226 = PetStats.SETS[v];

        if v226 and v225 >= 2 then
            v224 = v224 + 1;
            local string_format_ret = string.format("%s (%d/4)", v226.name, v225);
            local v227;

            if v225 >= 4 then
                v227 = PetMenuTheme.GOLD;
            else
                v227 = PetMenuTheme.LIME;
            end;

            u214 = u214 + 1;
            local v228 = PetMenuTheme.Wrapped(v213, "SetName_" .. v, string_format_ret, v227, text, true, 8);
            v228.LayoutOrder = u214;
            v228.Size = UDim2.fromOffset(math_max_ret2, 0);
            v228.AutomaticSize = Enum.AutomaticSize.Y;
            v228.Name = "SetName_" .. v;
            local twoPieceText = v226.twoPieceText;
            local LIME = PetMenuTheme.LIME;
            local math_max_ret3 = math.max(12, text - 1);
            u214 = u214 + 1;
            local v229 = PetMenuTheme.Wrapped(v213, "Set2_" .. v, twoPieceText, LIME, math_max_ret3, false, 8);
            v229.LayoutOrder = u214;
            v229.Size = UDim2.fromOffset(math_max_ret2, 0);
            v229.AutomaticSize = Enum.AutomaticSize.Y;
            local fourPieceText = v226.fourPieceText;
            local v230;

            if v225 >= 4 then
                v230 = PetMenuTheme.GOLD;
            else
                v230 = PetMenuTheme.DIM;
            end;

            local math_max_ret4 = math.max(12, text - 1);
            u214 = u214 + 1;
            local v231 = PetMenuTheme.Wrapped(v213, "Set4_" .. v, fourPieceText, v230, math_max_ret4, v225 >= 4, 8);
            v231.LayoutOrder = u214;
            v231.Size = UDim2.fromOffset(math_max_ret2, 0);
            v231.AutomaticSize = Enum.AutomaticSize.Y;
        end;
    end;

    if v224 == 0 then
        local MUTED = PetMenuTheme.MUTED;
        local math_max_ret3 = math.max(12, text - 1);
        u214 = u214 + 1;
        local v232 = PetMenuTheme.Wrapped(v213, "NoSetHint", "Equip 2 or 4 artifacts from the same set to activate set bonuses. Any pet can wear any set - match stats, not element color.", MUTED, math_max_ret3, false, 8);
        v232.LayoutOrder = u214;
        v232.Size = UDim2.fromOffset(math_max_ret2, 0);
        v232.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    PetMenuTheme.Hairline(v207, v209, p202 - v212 + 2, v211, 1, PetMenuTheme.LINE, 0.78, 7);
    local v233 = p202 - v210 - button;

    if v205 >= 1 then
        local math_floor_ret = math.floor((v211 - 12) * 0.34);
        local math_floor_ret2 = math.floor((v211 - 12) * 0.36);
        local math_max_ret3 = math.max(12, text - 2);
        local v234, v235 = PetMenuTheme.Button(v207, "UnequipAll", "Unequip All", "dark", math_max_ret3, u200.hoverTick, 6);
        v234.Position = UDim2.fromOffset(v209, v233);
        v234.Size = UDim2.fromOffset(math_floor_ret, button);

        if math_floor_ret < 120 then
            v235.Position = UDim2.fromOffset(3, 0);
            v235.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v234.Activated:Connect(function() -- Line: 793
            -- upvalues: PetMenuTheme (ref), u200 (copy)
            PetMenuTheme.PlayClick();
            u200.send("MenuArtifactUnequipAll", u200.petId);
        end);
        local v236, v237 = PetMenuTheme.Button(v207, "SmartEquip", "Smart Equip", "go", math_max_ret3, u200.hoverTick, 6);
        v236.Position = UDim2.fromOffset(v209 + math_floor_ret + 6, v233);
        v236.Size = UDim2.fromOffset(math_floor_ret2, button);

        if math_floor_ret2 < 120 then
            v237.Position = UDim2.fromOffset(3, 0);
            v237.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v236.Activated:Connect(function() -- Line: 802
            -- upvalues: PetMenuTheme (ref), u200 (copy)
            PetMenuTheme.PlayClick();
            u200.send("MenuArtifactAutoEquip", u200.petId);
        end);
        local v238 = PetMenuTheme.Button(v207, "Switch", "Switch", "primary", math_max_ret3, u200.hoverTick, 6);
        v238.Position = UDim2.fromOffset(v209 + math_floor_ret + math_floor_ret2 + 12, v233);
        v238.Size = UDim2.fromOffset(v211 - 12 - math_floor_ret - math_floor_ret2, button);
        v238.Activated:Connect(function() -- Line: 810
            -- upvalues: PetMenuTheme (ref), u200 (copy), pickFirstEquippedOrBag (ref)
            PetMenuTheme.PlayClick();
            u200.state.slotFilter = nil;
            u200.state.bagPage = 1;
            u200.state.filterPopoverOpen = false;
            u200.state.artifactInspectOpen = false;
            u200.state.pickedArtifact = pickFirstEquippedOrBag(u200);
            u200.openSubView("artifact_switch");
        end);
    else
        local math_floor_ret = math.floor((v211 - 6) * 0.52);
        local v239 = PetMenuTheme.Button(v207, "SmartEquip", "Smart Equip", "go", math.max(12, text - 1), u200.hoverTick, 6);
        v239.Position = UDim2.fromOffset(v209, v233);
        v239.Size = UDim2.fromOffset(math_floor_ret, button);
        v239.Activated:Connect(function() -- Line: 826
            -- upvalues: PetMenuTheme (ref), u200 (copy)
            PetMenuTheme.PlayClick();
            u200.send("MenuArtifactAutoEquip", u200.petId);
        end);
        local v240 = PetMenuTheme.Button(v207, "Switch", "Switch", "primary", math.max(12, text - 1), u200.hoverTick, 6);
        v240.Position = UDim2.fromOffset(v209 + math_floor_ret + 6, v233);
        v240.Size = UDim2.fromOffset(v211 - 6 - math_floor_ret, button);
        v240.Activated:Connect(function() -- Line: 834
            -- upvalues: PetMenuTheme (ref), u200 (copy), pickFirstEquippedOrBag (ref)
            PetMenuTheme.PlayClick();
            u200.state.slotFilter = nil;
            u200.state.bagPage = 1;
            u200.state.filterPopoverOpen = false;
            u200.state.artifactInspectOpen = false;
            u200.state.pickedArtifact = pickFirstEquippedOrBag(u200);
            u200.openSubView("artifact_switch");
        end);
    end;
end;

local function renderFilterPopover(p241: userdata, u242: any, p243: number, p244: number, p245: table) -- Line: 850
    -- upvalues: PetMenuTheme (copy), addPad (copy), keyButton (copy), keyCaption (copy), raiseZ (copy), PetStats (copy), makeHairlineRow (copy)
    local text = u242.size.text;
    local button = u242.size.button;
    local state = u242.state;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "FilterBackdrop";
    TextButton.AutoButtonColor = false;
    TextButton.Text = "";
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundColor3 = PetMenuTheme.SCRIM_DEEP;
    TextButton.BackgroundTransparency = 0.42;
    TextButton.Size = UDim2.fromOffset(p243, p244);
    TextButton.Position = UDim2.fromOffset(0, 0);
    TextButton.ZIndex = 40;
    TextButton.Selectable = false;
    TextButton.Active = true;
    TextButton.Parent = p241;
    TextButton.Activated:Connect(function() -- Line: 869
        -- upvalues: PetMenuTheme (ref), state (copy), u242 (copy)
        PetMenuTheme.PlayClick();
        state.filterPopoverOpen = false;
        u242.render();
    end);
    local math_min_ret = math.min(p243 - 24, 460);
    local math_clamp_ret = math.clamp(math_min_ret, 288, 460);
    local math_min_ret2 = math.min(p244 - 24, 430);
    local math_clamp_ret2 = math.clamp(math_min_ret2, 220, 430);
    local v246 = PetMenuTheme.Scrim(p241, "FilterPopover", 8, 0.04, 42);
    v246.AnchorPoint = Vector2.new(0.5, 0.5);
    v246.Position = UDim2.fromOffset(math.round(p243 / 2), (math.round(p244 / 2)));
    v246.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
    v246.Active = true;
    local v247 = 12 + PetMenuTheme.PANEL_SHADOW;
    local v248 = math_clamp_ret - 12 - v247;
    local v249 = (state.setFilter and 1 or 0) + (state.statFilter and 1 or 0);
    local v250 = v249 <= 0 and "Filter Artifacts" or string.format("Filter Artifacts (%d active)", v249);
    local v251 = PetMenuTheme.Label(v246, "Title", v250, PetMenuTheme.TEXT, u242.size.head - 1, true, 44);
    v251.Position = UDim2.fromOffset(12, 12);
    v251.Size = UDim2.fromOffset(v248, 26);
    PetMenuTheme.TextShadow(v251);
    local u252 = PetMenuTheme.Scroller(v246, "FilterScroll", false, 44);
    u252.Position = UDim2.fromOffset(12, 46);
    u252.Size = UDim2.fromOffset(v248, (math.max(60, math_clamp_ret2 - 12 - v247 - 26 - (button + 10) - 12)));
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = u252;
    addPad(u252, 0, 8, 0, 8);
    local u253 = v248 - 8;
    local u254 = 0;

    local function _() -- Line: 904
        -- upvalues: u254 (ref)
        u254 = u254 + 1;

        return u254;
    end;

    local function addChipGrid(p255: string, p256: table, p257: number) -- Line: 910
        -- upvalues: u253 (copy), PetMenuTheme (ref), u252 (copy), u254 (ref), button (copy), keyButton (ref), u242 (copy), keyCaption (ref), text (copy), raiseZ (ref)
        local math_floor_ret = math.floor((u253 - (p257 - 1) * 6) / p257);
        local math_ceil_ret = math.ceil(#p256 / p257);
        local math_max_ret = math.max(1, math_ceil_ret);
        local v258 = PetMenuTheme.Blank(u252, p255, 44);
        u254 = u254 + 1;
        v258.LayoutOrder = u254;
        v258.Size = UDim2.fromOffset(u253, math_max_ret * button + (math_max_ret - 1) * 6);

        for i, v in ipairs(p256) do
            local v259 = keyButton(v258, p255 .. "_" .. i, math_floor_ret, button, v.selected, u242.hoverTick, 7);
            v259.Position = UDim2.fromOffset((i - 1) % p257 * (math_floor_ret + 6), (i - 1) // p257 * (button + 6));
            keyCaption(v259, v.label, math_floor_ret, button, math.max(12, text - 2), 10);
            raiseZ(v259, 45);
            v259.Activated:Connect(function() -- Line: 929
                -- upvalues: PetMenuTheme (ref), v (copy)
                PetMenuTheme.PlayClick();
                v.run();
            end);
        end;
    end;

    local v260 = PetMenuTheme.Label(u252, "SetHead", "Artifact Set", PetMenuTheme.MUTED, math.max(12, text - 1), true, 44);
    u254 = u254 + 1;
    v260.LayoutOrder = u254;
    v260.Size = UDim2.fromOffset(u253, 20);
    local v261 = {
        {
            label = "All Sets",
            selected = state.setFilter == nil,

            run = function() -- Line: 945, Name: run
                -- upvalues: state (copy), u242 (copy)
                state.setFilter = nil;
                state.bagPage = 1;
                u242.render();
            end
        }
    };

    for _, v in ipairs(PetStats.SET_ORDER) do
        local v262 = PetStats.SETS[v];

        if v262 then
            table.insert(v261, {
                label = v262.name,
                selected = state.setFilter == v,

                run = function() -- Line: 958, Name: run
                    -- upvalues: state (copy), v (copy), u242 (copy)
                    local v263;

                    if state.setFilter == v then
                        v263 = nil;
                    else
                        v263 = v;
                    end;

                    state.setFilter = v263;
                    state.bagPage = 1;
                    u242.render();
                end
            });
        end;
    end;

    addChipGrid("SetChips", v261, u253 >= 340 and 3 or 2);
    u254 = u254 + 1;
    raiseZ(makeHairlineRow(u252, u254, u253), 44);
    local v264 = PetMenuTheme.Label(u252, "StatHead", "Main Stat", PetMenuTheme.MUTED, math.max(12, text - 1), true, 44);
    u254 = u254 + 1;
    v264.LayoutOrder = u254;
    v264.Size = UDim2.fromOffset(u253, 20);
    local table_clone_ret = table.clone(p245.presentStats);

    if state.statFilter and not table.find(table_clone_ret, state.statFilter) then
        table.insert(table_clone_ret, 1, state.statFilter);
    end;

    local v265 = {
        {
            label = "All",
            selected = state.statFilter == nil,

            run = function() -- Line: 984, Name: run
                -- upvalues: state (copy), u242 (copy)
                state.statFilter = nil;
                state.bagPage = 1;
                u242.render();
            end
        }
    };

    for _, v in ipairs(table_clone_ret) do
        table.insert(v265, {
            label = PetStats.STAT_SHORT[v] or v,
            selected = state.statFilter == v,

            run = function() -- Line: 995, Name: run
                -- upvalues: state (copy), v (copy), u242 (copy)
                local v266;

                if state.statFilter == v then
                    v266 = nil;
                else
                    v266 = v;
                end;

                state.statFilter = v266;
                state.bagPage = 1;
                u242.render();
            end
        });
    end;

    addChipGrid("StatChips", v265, u253 >= 340 and 4 or 3);
    PetMenuTheme.Hairline(v246, 12, math_clamp_ret2 - v247 - button - 6, v248, 1, PetMenuTheme.LINE, 0.72, 44);
    local v267 = math_clamp_ret2 - v247 - button;
    local math_floor_ret = math.floor((v248 - 8) * 0.44);
    local v268 = PetMenuTheme.Button(v246, "ResetFilters", "Reset", "dark", text, u242.hoverTick, 6);
    v268.Position = UDim2.fromOffset(12, v267);
    v268.Size = UDim2.fromOffset(math_floor_ret, button);
    raiseZ(v268, 45);
    v268.Activated:Connect(function() -- Line: 1014
        -- upvalues: PetMenuTheme (ref), state (copy), u242 (copy)
        PetMenuTheme.PlayClick();
        state.setFilter = nil;
        state.statFilter = nil;
        state.bagPage = 1;
        u242.render();
    end);
    local v269 = PetMenuTheme.Button(v246, "DoneFilters", "Done", "primary", text, u242.hoverTick, 6);
    v269.Position = UDim2.fromOffset(math_floor_ret + 12 + 8, v267);
    v269.Size = UDim2.fromOffset(v248 - 8 - math_floor_ret, button);
    raiseZ(v269, 45);
    v269.Activated:Connect(function() -- Line: 1026
        -- upvalues: PetMenuTheme (ref), state (copy), u242 (copy)
        PetMenuTheme.PlayClick();
        state.filterPopoverOpen = false;
        u242.render();
    end);
end;

local function renderSwitchLeftBag(p270: userdata, u271: any, p272: number, p273: number, p274: table) -- Line: 1033
    -- upvalues: PetMenuTheme (copy), UserInputService (copy), u2 (copy), keyButton (copy), keyCaption (copy), GameAudio (copy), pickForSlot (copy), PetStats (copy), Color3_fromRGB_ret (copy), u4 (copy), u3 (copy)
    local tier = u271.size.tier;
    local text = u271.size.text;
    local button = u271.size.button;
    local state = u271.state;
    local v275 = u271.size.compact and 10 or 12;
    local v276 = v275 + PetMenuTheme.PANEL_SHADOW;
    local v277 = p272 - v275 - v276;
    local v278 = PetMenuTheme.Blank(p270, "SlotTabStrip", 7);
    v278.Position = UDim2.fromOffset(v275, v275);
    v278.Size = UDim2.fromOffset(v277, button);
    local v279;

    if u271.size.tier == "desktop" then
        v279 = UserInputService.KeyboardEnabled and v277 >= 292;
    else
        v279 = false;
    end;

    local v280 = v279 and 22 or 0;
    local v281 = v277 < 280 and 3 or 4;
    local v282 = not v279 and 0 or v280 + v281;
    local math_floor_ret = math.floor((v277 - (not v279 and 0 or (v280 + v281) * 2) - v281 * (#u2 - 1)) / #u2);

    if v279 then
        local math_round_ret = math.round((button - PetMenuTheme.BTN_SHADOW - 26) / 2);
        local SLOT_TINT = PetMenuTheme.SLOT_TINT;
        local v283 = PetMenuTheme.Blank(v278, "KeyHintQ", 8);
        PetMenuTheme.Chrome(v283, "tile", {
            tint = SLOT_TINT
        }).skin.SliceScale = 1;
        v283.Size = UDim2.fromOffset(v280, 26);
        v283.Position = UDim2.fromOffset(0, math_round_ret);
        local v284 = PetMenuTheme.Label(v283, "Key", "Q", PetMenuTheme.MUTED, 11, true, 9);
        v284.TextXAlignment = Enum.TextXAlignment.Center;
        v284.Size = UDim2.fromScale(1, 1);
        local SLOT_TINT2 = PetMenuTheme.SLOT_TINT;
        local v285 = PetMenuTheme.Blank(v278, "KeyHintE", 8);
        PetMenuTheme.Chrome(v285, "tile", {
            tint = SLOT_TINT2
        }).skin.SliceScale = 1;
        v285.Size = UDim2.fromOffset(v280, 26);
        v285.Position = UDim2.fromOffset(v277 - v280, math_round_ret);
        local v286 = PetMenuTheme.Label(v285, "Key", "E", PetMenuTheme.MUTED, 11, true, 9);
        v286.TextXAlignment = Enum.TextXAlignment.Center;
        v286.Size = UDim2.fromScale(1, 1);
    end;

    for i, v in ipairs(u2) do
        local v287 = v == "all";
        local u288;

        if v287 then
            u288 = nil;
        else
            u288 = v;
        end;

        local v289 = state.slotFilter == u288;
        local v290 = keyButton(v278, "SlotTab_" .. v, math_floor_ret, button, v289, u271.hoverTick, 8);
        v290.Position = UDim2.fromOffset(v282 + (i - 1) * (math_floor_ret + v281), 0);

        if v287 then
            keyCaption(v290, "All", math_floor_ret, button, math.max(12, text - 2), 9);
        else
            local v291 = PetMenuTheme.SLOT_V3_KEY[v] or "collar";
            local v292 = PetMenuTheme.FaceCenter(math_floor_ret, button);
            local v293 = PetMenuTheme.V3Icon(v290, v291, 22, 9);
            v293.AnchorPoint = Vector2.new(0.5, 0.5);
            v293.Position = UDim2.fromOffset(v292.X, v292.Y);
            local v294;

            if v289 then
                v294 = PetMenuTheme.WHITE;
            else
                v294 = PetMenuTheme.MUTED;
            end;

            v293.ImageColor3 = v294;
        end;

        v290.Activated:Connect(function() -- Line: 1100
            -- upvalues: GameAudio (ref), state (copy), u288 (copy), u271 (copy), pickForSlot (ref)
            GameAudio.Play("TabSwitch");
            state.slotFilter = u288;
            state.bagPage = 1;
            state.filterPopoverOpen = false;
            local v295;

            if state.pickedArtifact then
                v295 = u271.data.artifacts[state.pickedArtifact];
            else
                v295 = nil;
            end;

            if u288 and (not v295 or v295.slot ~= u288) then
                state.pickedArtifact = pickForSlot(u271, u288);
            end;

            u271.setTransition("pick");
            u271.render();
        end);
    end;

    local v296 = p274.totalBag >= PetStats.MAX_ARTIFACTS;
    local v297 = (state.slotFilter ~= nil or state.setFilter ~= nil) and true or state.statFilter ~= nil;
    local v298 = v275 + button + 6;
    local v299 = not v296 and 22 or button;

    if v296 then
        local v300 = PetMenuTheme.Blank(p270, "BagFullBar", 7);
        PetMenuTheme.Chrome(v300, "tile", {
            tint = Color3_fromRGB_ret
        });
        v300.Position = UDim2.fromOffset(v275, v298);
        v300.Size = UDim2.fromOffset(v277, v299);
        local v301 = PetMenuTheme.Label(v300, "WarnText", string.format("Artifact Bag: %d / %d (Full)", p274.totalBag, PetStats.MAX_ARTIFACTS), PetMenuTheme.TEXT, math.max(11, text - 2), true, 8);
        v301.Position = UDim2.fromOffset(10, 0);
        v301.Size = UDim2.new(1, -100, 1, 0);
        local v302, v303 = PetMenuTheme.Button(v300, "FullSalvage", "Salvage", "danger", math.max(11, text - 2), u271.hoverTick, 5);
        v302.Position = UDim2.new(1, -84, 0, 0);
        v302.Size = UDim2.fromOffset(84, v299);
        v303.Position = UDim2.fromOffset(3, 0);
        v303.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        v302.Activated:Connect(function() -- Line: 1143
            -- upvalues: PetMenuTheme (ref), u271 (copy)
            PetMenuTheme.PlayClick();
            u271.openSubView("artifact_salvage");
        end);
    else
        local v304;

        if v297 then
            v304 = string.format("Artifact Bag: %d / %d (%d shown)", p274.totalBag, PetStats.MAX_ARTIFACTS, #p274.bag);
        else
            v304 = string.format("Artifact Bag: %d / %d", p274.totalBag, PetStats.MAX_ARTIFACTS);
        end;

        local v305 = PetMenuTheme.Label(p270, "BagCount", v304, PetMenuTheme.MUTED, math.max(11, text - 2), true, 8);
        v305.Position = UDim2.fromOffset(v275 + 2, v298);
        v305.Size = UDim2.fromOffset(v277 - 4, v299);
    end;

    local math_ceil_ret = math.ceil(#p274.bag / 48);
    local math_max_ret = math.max(1, math_ceil_ret);
    state.bagPage = math.clamp(state.bagPage or 1, 1, math_max_ret);
    local v306;

    if math_max_ret > 1 then
        v306 = v277 >= 376;
    else
        v306 = false;
    end;

    local v307;

    if math_max_ret > 1 then
        v307 = not v306;
    else
        v307 = false;
    end;

    local v308 = button + (not v307 and 0 or button + 6) + v276 + 6;
    local v309 = p273 - v276 - button;
    PetMenuTheme.Hairline(p270, v275, p273 - v308 + 2, v277, 1, PetMenuTheme.LINE, 0.78, 7);

    if v307 then
        local v310 = v309 - button - 6;
        local v311 = PetMenuTheme.Button(p270, "PagePrev", "< Prev", "dark", math.max(11, text - 2), u271.hoverTick, 6);
        v311.Position = UDim2.fromOffset(v275, v310);
        v311.Size = UDim2.fromOffset(84, button);
        v311.Activated:Connect(function() -- Line: 1172
            -- upvalues: state (copy), PetMenuTheme (ref), u271 (copy)
            if state.bagPage > 1 then
                PetMenuTheme.PlayClick();
                local v312 = state;
                v312.bagPage = v312.bagPage - 1;
                u271.render();
            end;
        end);
        local v313 = PetMenuTheme.Label(p270, "PageIndicator", string.format("%d / %d", state.bagPage, math_max_ret), PetMenuTheme.TEXT, math.max(12, text - 1), true, 8);
        v313.TextXAlignment = Enum.TextXAlignment.Center;
        v313.Position = UDim2.fromOffset(v275 + 84 + 6, v310);
        v313.Size = UDim2.fromOffset(v277 - 168 - 12, button);
        local v314 = PetMenuTheme.Button(p270, "PageNext", "Next >", "dark", math.max(11, text - 2), u271.hoverTick, 6);
        v314.Position = UDim2.fromOffset(v275 + v277 - 84, v310);
        v314.Size = UDim2.fromOffset(84, button);
        v314.Activated:Connect(function() -- Line: 1196
            -- upvalues: state (copy), math_max_ret (copy), PetMenuTheme (ref), u271 (copy)
            if state.bagPage < math_max_ret then
                PetMenuTheme.PlayClick();
                local v315 = state;
                v315.bagPage = v315.bagPage + 1;
                u271.render();
            end;
        end);
    end;

    local v316 = (state.setFilter and 1 or 0) + (state.statFilter and 1 or 0);
    local v317 = v316 <= 0 and "Filter" or string.format("Filter (%d)", v316);
    local u318 = not u4[state.sortKey] and "rarity" or state.sortKey;
    local v319;

    if v277 >= 320 and not v306 then
        v319 = "Sort: " .. u4[u318];
    else
        v319 = u4[u318];
    end;

    local math_max_ret2 = math.max(11, text - 2);

    if v306 then
        local v320 = v277 - 130 - 18;
        local math_floor_ret2 = math.floor(v320 * 0.35);
        local math_floor_ret3 = math.floor(v320 * 0.33);
        local v321 = v320 - math_floor_ret2 - math_floor_ret3;
        local v322, v323 = PetMenuTheme.Button(p270, "FilterBtn", v317, v316 > 0 and "gold" or "dark", math_max_ret2, u271.hoverTick, 6);
        v322.Position = UDim2.fromOffset(v275, v309);
        v322.Size = UDim2.fromOffset(math_floor_ret2, button);

        if math_floor_ret2 < 120 then
            v323.Position = UDim2.fromOffset(3, 0);
            v323.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        if math_floor_ret2 >= 96 then
            local v324 = PetMenuTheme.FaceCenter(math_floor_ret2, button);
            local v325 = PetMenuTheme.V3Icon(v322, "filter", 16, 9);
            v325.AnchorPoint = Vector2.new(0, 0.5);
            v325.Position = UDim2.fromOffset(8, v324.Y);
            local v326;

            if v316 > 0 then
                v326 = PetMenuTheme.GOLD;
            else
                v326 = PetMenuTheme.TEXT;
            end;

            v325.ImageColor3 = v326;
            v323.Position = UDim2.fromOffset(26, 0);
            v323.Size = UDim2.new(1, -(30 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v322.Activated:Connect(function() -- Line: 1235
            -- upvalues: PetMenuTheme (ref), state (copy), u271 (copy)
            PetMenuTheme.PlayClick();
            state.filterPopoverOpen = not state.filterPopoverOpen;
            u271.render();
        end);
        local v327 = v275 + (math_floor_ret2 + 6);
        local v328, v329 = PetMenuTheme.Button(p270, "SortBtn", v319, "dark", math_max_ret2, u271.hoverTick, 6);
        v328.Position = UDim2.fromOffset(v327, v309);
        v328.Size = UDim2.fromOffset(math_floor_ret3, button);

        if math_floor_ret3 < 120 then
            v329.Position = UDim2.fromOffset(3, 0);
            v329.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v328.Activated:Connect(function() -- Line: 1246
            -- upvalues: PetMenuTheme (ref), u3 (ref), u318 (copy), state (copy), u271 (copy)
            PetMenuTheme.PlayClick();
            state.sortKey = u3[(table.find(u3, u318) or 1) % #u3 + 1];
            state.bagPage = 1;
            u271.render();
        end);
        local v330 = v327 + (math_floor_ret3 + 6);
        local v331 = PetMenuTheme.Button(p270, "PagePrev", "<", "dark", math_max_ret2, u271.hoverTick, 6);
        v331.Position = UDim2.fromOffset(v330, v309);
        v331.Size = UDim2.fromOffset(44, button);
        v331.Activated:Connect(function() -- Line: 1258
            -- upvalues: state (copy), PetMenuTheme (ref), u271 (copy)
            if state.bagPage > 1 then
                PetMenuTheme.PlayClick();
                local v332 = state;
                v332.bagPage = v332.bagPage - 1;
                u271.render();
            end;
        end);
        local v333 = PetMenuTheme.Label(p270, "PageNum", string.format("%d/%d", state.bagPage, math_max_ret), PetMenuTheme.TEXT, math_max_ret2, true, 8);
        v333.TextXAlignment = Enum.TextXAlignment.Center;
        v333.Position = UDim2.fromOffset(v330 + 44 + 2, v309);
        v333.Size = UDim2.fromOffset(38, button);
        local v334 = PetMenuTheme.Button(p270, "PageNext", ">", "dark", math_max_ret2, u271.hoverTick, 6);
        v334.Position = UDim2.fromOffset(v330 + 44 + 38 + 4, v309);
        v334.Size = UDim2.fromOffset(44, button);
        v334.Activated:Connect(function() -- Line: 1274
            -- upvalues: state (copy), math_max_ret (copy), PetMenuTheme (ref), u271 (copy)
            if state.bagPage < math_max_ret then
                PetMenuTheme.PlayClick();
                local v335 = state;
                v335.bagPage = v335.bagPage + 1;
                u271.render();
            end;
        end);
        local v336, v337 = PetMenuTheme.Button(p270, "SalvageShortcut", "Salvage", v296 and "danger" or "dark", math_max_ret2, u271.hoverTick, 6);
        v336.Position = UDim2.fromOffset(v330 + 136, v309);
        v336.Size = UDim2.fromOffset(v321, button);

        if v321 < 120 then
            v337.Position = UDim2.fromOffset(3, 0);
            v337.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v336.Activated:Connect(function() -- Line: 1287
            -- upvalues: PetMenuTheme (ref), u271 (copy)
            PetMenuTheme.PlayClick();
            u271.openSubView("artifact_salvage");
        end);
    else
        local math_floor_ret2 = math.floor((v277 - 12) * 0.34);
        local math_floor_ret3 = math.floor((v277 - 12) * 0.35);
        local v338 = v277 - 12 - math_floor_ret2 - math_floor_ret3;
        local v339, v340 = PetMenuTheme.Button(p270, "FilterBtn", v317, v316 > 0 and "gold" or "dark", math_max_ret2, u271.hoverTick, 6);
        v339.Position = UDim2.fromOffset(v275, v309);
        v339.Size = UDim2.fromOffset(math_floor_ret2, button);

        if math_floor_ret2 < 120 then
            v340.Position = UDim2.fromOffset(3, 0);
            v340.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        if math_floor_ret2 >= 96 then
            local v341 = PetMenuTheme.FaceCenter(math_floor_ret2, button);
            local v342 = PetMenuTheme.V3Icon(v339, "filter", 16, 9);
            v342.AnchorPoint = Vector2.new(0, 0.5);
            v342.Position = UDim2.fromOffset(8, v341.Y);
            local v343;

            if v316 > 0 then
                v343 = PetMenuTheme.GOLD;
            else
                v343 = PetMenuTheme.TEXT;
            end;

            v342.ImageColor3 = v343;
            v340.Position = UDim2.fromOffset(26, 0);
            v340.Size = UDim2.new(1, -(30 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v339.Activated:Connect(function() -- Line: 1309
            -- upvalues: PetMenuTheme (ref), state (copy), u271 (copy)
            PetMenuTheme.PlayClick();
            state.filterPopoverOpen = not state.filterPopoverOpen;
            u271.render();
        end);
        local v344, v345 = PetMenuTheme.Button(p270, "SortBtn", v319, "dark", math_max_ret2, u271.hoverTick, 6);
        v344.Position = UDim2.fromOffset(v275 + math_floor_ret2 + 6, v309);
        v344.Size = UDim2.fromOffset(math_floor_ret3, button);

        if math_floor_ret3 < 120 then
            v345.Position = UDim2.fromOffset(3, 0);
            v345.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v344.Activated:Connect(function() -- Line: 1319
            -- upvalues: PetMenuTheme (ref), u3 (ref), u318 (copy), state (copy), u271 (copy)
            PetMenuTheme.PlayClick();
            state.sortKey = u3[(table.find(u3, u318) or 1) % #u3 + 1];
            state.bagPage = 1;
            u271.render();
        end);
        local v346, v347 = PetMenuTheme.Button(p270, "SalvageShortcut", "Salvage", v296 and "danger" or "dark", math_max_ret2, u271.hoverTick, 6);
        v346.Position = UDim2.fromOffset(v275 + math_floor_ret2 + math_floor_ret3 + 12, v309);
        v346.Size = UDim2.fromOffset(v338, button);

        if v338 < 120 then
            v347.Position = UDim2.fromOffset(3, 0);
            v347.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        end;

        v346.Activated:Connect(function() -- Line: 1331
            -- upvalues: PetMenuTheme (ref), u271 (copy)
            PetMenuTheme.PlayClick();
            u271.openSubView("artifact_salvage");
        end);
    end;

    local v348 = v298 + v299 + 6;
    local math_max_ret3 = math.max(60, p273 - v348 - v308 - 2);

    if #p274.bag ~= 0 then
        local v349 = PetMenuTheme.Scroller(p270, "BagScroll", false, 6);
        v349.Position = UDim2.fromOffset(v275, v348);
        v349.Size = UDim2.fromOffset(v277, math_max_ret3);
        local v350 = (tier == "desktop" or tier == "phonePortrait") and 4 or 3;
        local math_max_ret4 = math.max(140, v277 - 12);
        local math_floor_ret2 = math.floor((math_max_ret4 - (v350 - 1) * 6) / v350);
        local math_clamp_ret = math.clamp(math_floor_ret2, 60, 84);
        local v351 = (state.bagPage - 1) * 48 + 1;
        local v352 = math.min(#p274.bag, v351 + 48 - 1) - v351 + 1;
        local math_ceil_ret2 = math.ceil(v352 / v350);
        local v353 = PetMenuTheme.Blank(v349, "GridHolder", 7);
        v353.Position = UDim2.fromOffset(2, 2);
        v353.Size = UDim2.fromOffset(math_max_ret4, math_ceil_ret2 * (math_clamp_ret + 6) + 4);

        for i = 1, v352 do
            local u354 = p274.bag[v351 + i - 1];
            local v355 = u354.uid == state.pickedArtifact;
            local v356 = keyButton(v353, "ArtTile_" .. i, math_floor_ret2, math_clamp_ret, v355, u271.hoverTick, 8);
            v356.Position = UDim2.fromOffset((i - 1) % v350 * (math_floor_ret2 + 6), (i - 1) // v350 * (math_clamp_ret + 6));
            local v357 = math_floor_ret2 - PetMenuTheme.BTN_SHADOW;
            local v358 = math_clamp_ret - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP;
            local v359 = PetMenuTheme.FaceCenter(math_floor_ret2, math_clamp_ret);
            local v360 = v358 - 16 - 2;
            local stat = u354.mainStat.stat;
            local v361 = PetMenuTheme.Label(v356, "Stat", PetStats.STAT_SHORT[stat] or stat, PetMenuTheme.WHITE, 10, true, 10);
            v361.Position = UDim2.fromOffset(5, 4);
            v361.Size = UDim2.fromOffset(math.max(10, v357 - 32), 13);
            PetMenuTheme.TextShadow(v361);

            if u354.equippedPetId or (u354.locked or u354.discarded) then
                local v362;

                if u354.equippedPetId then
                    v362 = PetMenuTheme.KEY_TINT_GOLD;
                else
                    v362 = PetMenuTheme.SLOT_TINT;
                end;

                local v363 = PetMenuTheme.Blank(v356, "StateBadge", 10);
                PetMenuTheme.Chrome(v363, "tile", {
                    tint = v362
                }).skin.SliceScale = 1;
                v363.Position = UDim2.fromOffset(v357 - 22, 3);
                v363.Size = UDim2.fromOffset(20, 20);

                if u354.equippedPetId then
                    v363.Name = "WearerBadge";
                    v363.ClipsDescendants = true;
                    local v364 = PetMenuTheme.ItemIcon(v363, u354.equippedPetId, 16, 11);
                    v364.AnchorPoint = Vector2.new(0.5, 0.5);
                    v364.Position = UDim2.fromScale(0.5, 0.5);
                elseif u354.locked then
                    local v365 = PetMenuTheme.V3Icon(v363, "lock", 14, 11);
                    v365.AnchorPoint = Vector2.new(0.5, 0.5);
                    v365.Position = UDim2.fromScale(0.5, 0.5);
                    v365.ImageColor3 = PetMenuTheme.GOLD;
                else
                    local v366 = PetMenuTheme.V3Icon(v363, "trash", 14, 11);
                    v366.AnchorPoint = Vector2.new(0.5, 0.5);
                    v366.Position = UDim2.fromScale(0.5, 0.5);
                    v366.ImageColor3 = PetMenuTheme.SHORT;
                end;
            end;

            local math_clamp_ret2 = math.clamp(v358 - 30, 24, 36);
            local v367 = PetMenuTheme.ArtifactSprite(v356, {
                setId = u354.setId,
                slot = u354.slot
            }, math_clamp_ret2, 9);
            v367.AnchorPoint = Vector2.new(0.5, 0.5);
            v367.Position = UDim2.fromOffset(v359.X, v359.Y);
            local rarity = u354.rarity;
            local v368;

            if rarity >= 5 then
                v368 = PetMenuTheme.KEY_TINT_GOLD;
            elseif rarity == 4 then
                v368 = PetMenuTheme.SLOT_TINT:Lerp(PetMenuTheme.PURP, 0.3);
            else
                v368 = PetMenuTheme.SLOT_TINT;
            end;

            local v369 = PetMenuTheme.Blank(v356, "StarsBadge", 10);
            PetMenuTheme.Chrome(v369, "tile", {
                tint = v368
            }).skin.SliceScale = 1;
            v369.Position = UDim2.fromOffset(3, v360);
            v369.Size = UDim2.fromOffset(24, 16);
            local Label = PetMenuTheme.Label;
            local v370 = tostring(u354.rarity) .. "★";
            local v371;

            if u354.rarity >= 5 then
                v371 = PetMenuTheme.GOLD;
            else
                v371 = PetMenuTheme.TEXT;
            end;

            local v372 = Label(v369, "Stars", v370, v371, 10, true, 11);
            v372.TextXAlignment = Enum.TextXAlignment.Center;
            v372.Size = UDim2.fromScale(1, 1);
            local v373 = u354.level >= PetStats.MAX_ARTIFACT_LEVEL;
            local v374 = u354.level >= 10 and 28 or 24;
            local v375;

            if v373 then
                v375 = PetMenuTheme.KEY_TINT_GOLD;
            else
                v375 = PetMenuTheme.SLOT_TINT;
            end;

            local v376 = PetMenuTheme.Blank(v356, "LvBadge", 10);
            PetMenuTheme.Chrome(v376, "tile", {
                tint = v375
            }).skin.SliceScale = 1;
            v376.Position = UDim2.fromOffset(v357 - v374 - 3, v360);
            v376.Size = UDim2.fromOffset(v374, 16);
            local Label2 = PetMenuTheme.Label;
            local v377 = "+" .. tostring(u354.level);
            local v378;

            if v373 then
                v378 = PetMenuTheme.GOLD;
            else
                v378 = PetMenuTheme.TEXT;
            end;

            local v379 = Label2(v376, "Lv", v377, v378, 10, true, 11);
            v379.TextXAlignment = Enum.TextXAlignment.Center;
            v379.Size = UDim2.fromScale(1, 1);

            if v355 and u271.transition == "pick" then
                PetMenuTheme.Pop(v356, 0.9);
            end;

            v356.Activated:Connect(function() -- Line: 1474
                -- upvalues: PetMenuTheme (ref), state (copy), u354 (copy), tier (copy), u271 (copy)
                PetMenuTheme.PlayClick();
                state.pickedArtifact = u354.uid;

                if tier == "phonePortrait" then
                    state.artifactInspectOpen = true;
                end;

                u271.setTransition("pick");
                u271.render();
            end);
            local _ = i;
        end;

        return;
    end;

    local v380 = PetMenuTheme.Blank(p270, "EmptyBag", 7);
    v380.Position = UDim2.fromOffset(v275, v348);
    v380.Size = UDim2.fromOffset(v277, math_max_ret3);
    local v381 = PetMenuTheme.Wrapped(v380, "EmptyMsg", v297 and "No artifacts match your active filters." or "No artifacts yet. Clear Relic Dens in the Lantern\'s Trials to earn them.", PetMenuTheme.MUTED, math.max(12, text - 1), false, 8);
    v381.TextXAlignment = Enum.TextXAlignment.Center;
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_round_ret = math.round(math_max_ret3 * 0.24);
    v381.Position = UDim2_fromOffset(8, (math.max(10, math_round_ret)));
    v381.Size = UDim2.fromOffset(v277 - 16, 48);
    local math_min_ret = math.min(v277 - 24, 180);

    if v297 then
        local v382 = PetMenuTheme.Button(v380, "ResetAllFilters", "Reset Filters", "primary", text, u271.hoverTick, 6);
        local UDim2_fromOffset2 = UDim2.fromOffset;
        local math_round_ret2 = math.round((v277 - math_min_ret) / 2);
        local v383 = math.round(math_max_ret3 * 0.24) + 56;
        v382.Position = UDim2_fromOffset2(math_round_ret2, (math.max(64, v383)));
        v382.Size = UDim2.fromOffset(math_min_ret, button);
        v382.Activated:Connect(function() -- Line: 1359
            -- upvalues: PetMenuTheme (ref), state (copy), u271 (copy)
            PetMenuTheme.PlayClick();
            state.slotFilter = nil;
            state.setFilter = nil;
            state.statFilter = nil;
            state.bagPage = 1;
            state.filterPopoverOpen = false;
            u271.render();
        end);

        return;
    end;

    local v384 = PetMenuTheme.Button(v380, "GoTrials", "Go to Trials", "go", text, u271.hoverTick, 6);
    local UDim2_fromOffset2 = UDim2.fromOffset;
    local math_round_ret2 = math.round((v277 - math_min_ret) / 2);
    local v385 = math.round(math_max_ret3 * 0.24) + 56;
    v384.Position = UDim2_fromOffset2(math_round_ret2, (math.max(64, v385)));
    v384.Size = UDim2.fromOffset(math_min_ret, button);
    v384.Activated:Connect(function() -- Line: 1372
        -- upvalues: PetMenuTheme (ref), u271 (copy)
        PetMenuTheme.PlayClick();
        u271.openTrials();
    end);
end;

local function renderSwitchCenterShowcase(p386: userdata, p387: any, p388: number, p389: number, p390: any) -- Line: 1486
    -- upvalues: PetMenuTheme (copy), drawLevelPill (copy), PetStats (copy)
    local text = p387.size.text;
    local math_round_ret = math.round(p388 / 2);
    local v391 = math.round(p389 / 2) - 14;
    local v392;

    if p387.size.tier == "desktop" then
        local math_min_ret = math.min(p388 - 20, p389 - 96);
        local math_floor_ret = math.floor(math_min_ret);
        v392 = math.clamp(math_floor_ret, 156, 184);
    else
        local math_min_ret = math.min(p388 - 14, p389 - 90);
        local math_floor_ret = math.floor(math_min_ret);
        v392 = math.clamp(math_floor_ret, 148, 168);
    end;

    local v393 = PetMenuTheme.OrbitRing(p386, v392, 5);
    v393.AnchorPoint = Vector2.new(0.5, 0.5);
    v393.Position = UDim2.fromOffset(math_round_ret, v391);

    if not p390 then
        v393.ImageTransparency = 0.5;
        local v394 = PetMenuTheme.Label(p386, "EmptyHint", "Select an artifact", PetMenuTheme.DIM, text, false, 7);
        v394.TextXAlignment = Enum.TextXAlignment.Center;
        v394.AnchorPoint = Vector2.new(0.5, 0);
        v394.Position = UDim2.fromOffset(math_round_ret, v391 + math.round(v392 / 2) + 8);
        v394.Size = UDim2.fromOffset(p388 - 16, 22);

        return;
    end;

    local math_round_ret2 = math.round(v392 * 0.52);
    local v395 = PetMenuTheme.ArtifactSprite(p386, {
        setId = p390.setId,
        slot = p390.slot
    }, math_round_ret2, 8);
    v395.AnchorPoint = Vector2.new(0.5, 0.5);
    v395.Position = UDim2.fromOffset(math_round_ret, v391);

    if p387.transition == "pick" then
        PetMenuTheme.Pop(v395, 0.86);
    end;

    local Label = PetMenuTheme.Label;
    local string_rep = string.rep;
    local math_floor_ret = math.floor(p390.rarity);
    local v396 = Label(p386, "CenterStars", string_rep("★", (math.clamp(math_floor_ret, 1, 5))), PetMenuTheme.RarityColor(p390.rarity), text + 1, true, 8);
    v396.TextXAlignment = Enum.TextXAlignment.Center;
    v396.AnchorPoint = Vector2.new(0.5, 0);
    v396.Position = UDim2.fromOffset(math_round_ret, v391 + math.round(v392 / 2) + 4);
    v396.Size = UDim2.fromOffset(p388 - 12, 20);
    local v397 = drawLevelPill(p386, string.format("+%d / %d", p390.level, PetStats.MAX_ARTIFACT_LEVEL), p390.level >= PetStats.MAX_ARTIFACT_LEVEL, math.max(12, text - 1), 9);
    v397.AnchorPoint = Vector2.new(0.5, 0);
    v397.Position = UDim2.fromOffset(math_round_ret, v391 + math.round(v392 / 2) + 28);
end;

local function renderSwitchInspect(p398: userdata, u399: any, p400: number, p401: number, u402: any, p403: number, p404: boolean) -- Line: 1539
    -- upvalues: PetMenuTheme (copy), PetStats (copy), starsText (copy), addPad (copy), u6 (copy), makeHairlineRow (copy), compareText (copy)
    local text = u399.size.text;
    local button = u399.size.button;
    local v405 = u399.size.compact and 10 or 14;
    local v406 = v405 + PetMenuTheme.PANEL_SHADOW;
    local v407 = p400 - v405 - v406;
    local v408;

    if p404 then
        local v409 = PetMenuTheme.Button(p398, "BackToBag", "< Back to Bag", "dark", text, u399.hoverTick, 6);
        v409.Position = UDim2.fromOffset(v405, v405);
        v409.Size = UDim2.fromOffset(146, button);
        v409.Activated:Connect(function() -- Line: 1559
            -- upvalues: PetMenuTheme (ref), u399 (copy)
            PetMenuTheme.PlayClick();
            u399.state.artifactInspectOpen = false;
            u399.render();
        end);
        v408 = v405 + (button + 8);
    else
        v408 = v405;
    end;

    if not u402 then
        local v410 = PetMenuTheme.Wrapped(p398, "NoPick", p403 > 0 and "Select an artifact from the bag to inspect stats, compare changes, lock, or equip." or "No artifacts owned yet. Clear Relic Dens in the Lantern\'s Trials to earn your first set.", PetMenuTheme.MUTED, text, false, 8);
        v410.Position = UDim2.fromOffset(v405, v408 + 16);
        v410.Size = UDim2.fromOffset(v407, 72);

        if p403 == 0 then
            local v411 = PetMenuTheme.Button(p398, "InspectTrials", "Go to Trials", "go", text, u399.hoverTick, 6);
            v411.Position = UDim2.fromOffset(v405, v408 + 96);
            v411.Size = UDim2.fromOffset(math.min(v407, 180), button);
            v411.Activated:Connect(function() -- Line: 1586
                -- upvalues: PetMenuTheme (ref), u399 (copy)
                PetMenuTheme.PlayClick();
                u399.openTrials();
            end);
        end;

        return;
    end;

    local v412 = PetMenuTheme.StatsOf(u399.data, u399.petId);
    local slot = u402.slot;
    local v413 = PetStats.SLOT_META[slot] or {
        desc = "",
        label = slot,
        short = string.upper(slot)
    };
    local v414 = PetStats.SETS[u402.setId];
    local v415 = u402.equippedPetId == nil;
    local v416;

    if v415 then
        v416 = button * 2 + 6;
    else
        v416 = button;
    end;

    local math_max_ret = math.max(button, text * 2 + 12);
    local v417 = PetMenuTheme.Blank(p398, "InspectHeader", 7);
    v417.Position = UDim2.fromOffset(v405, v408);
    v417.Size = UDim2.fromOffset(v407, math_max_ret);
    local v418;

    if u402.discarded then
        v418 = PetMenuTheme.SHORT;
    else
        v418 = PetMenuTheme.TEXT;
    end;

    local v419 = PetStats.SETS[u402.setId];
    local v420;

    if v419 then
        v420 = v419.name;
    else
        v420 = u402.setId;
    end;

    local slot2 = u402.slot;
    local v421 = PetMenuTheme.Label(v417, "ArtTitle", string.format("%s %s", v420, (PetStats.SLOT_META[slot2] or {
        desc = "",
        label = slot2,
        short = string.upper(slot2)
    }).label), v418, u399.size.head - 1, true, 8);
    v421.Position = UDim2.fromOffset(0, 1);
    v421.Size = UDim2.new(1, -(v416 + 8), 0, u399.size.head + 3);
    PetMenuTheme.TextShadow(v421);
    local string_format_ret = string.format("%s  |  +%d  |  %s", v413.label, u402.level, starsText(u402.rarity));
    local v422 = PetMenuTheme.Label(v417, "ArtSub", string_format_ret, PetMenuTheme.RarityColor(u402.rarity), math.max(11, text - 2), true, 8);
    v422.Position = UDim2.fromOffset(0, u399.size.head + 5);
    v422.Size = UDim2.new(1, -(v416 + 8), 0, text + 2);
    local v423 = v407 - button;

    if v415 then
        v423 = v407 - (button * 2 + 6);
    end;

    local v424 = PetMenuTheme.FaceCenter(button, button);
    local v425 = PetMenuTheme.IconButton(v417, "LockBtn", button, u402.locked == true, false, u399.hoverTick, 8);
    v425.Position = UDim2.fromOffset(v423, 0);
    local v426 = PetMenuTheme.V3Icon(v425, u402.locked and "lock" or "unlock", 22, 9);
    v426.AnchorPoint = Vector2.new(0.5, 0.5);
    v426.Position = UDim2.fromOffset(v424.X, v424.Y);
    local v427;

    if u402.locked then
        v427 = PetMenuTheme.GOLD;
    else
        v427 = PetMenuTheme.MUTED;
    end;

    v426.ImageColor3 = v427;
    v425.Activated:Connect(function() -- Line: 1632
        -- upvalues: PetMenuTheme (ref), u399 (copy), u402 (copy)
        PetMenuTheme.PlayClick();
        u399.send("MenuArtifactLock", u402.uid);
    end);

    if v415 then
        local v428 = u402.discarded == true;
        local v429 = PetMenuTheme.IconButton(v417, "TrashBtn", button, v428, false, u399.hoverTick, 8);
        v429.Position = UDim2.fromOffset(v407 - button, 0);
        local v430 = PetMenuTheme.V3Icon(v429, "trash", 22, 9);
        v430.AnchorPoint = Vector2.new(0.5, 0.5);
        v430.Position = UDim2.fromOffset(v424.X, v424.Y);
        local v431;

        if v428 then
            v431 = PetMenuTheme.SHORT;
        else
            v431 = PetMenuTheme.MUTED;
        end;

        v430.ImageColor3 = v431;
        v429.Activated:Connect(function() -- Line: 1645
            -- upvalues: PetMenuTheme (ref), u399 (copy), u402 (copy)
            PetMenuTheme.PlayClick();
            u399.send("MenuArtifactDiscard", u402.uid);
        end);
    end;

    local v432 = button + v406 + 10;
    local v433 = v408 + math_max_ret + 8;
    local math_max_ret2 = math.max(54, p401 - v433 - v432);
    local v434 = PetMenuTheme.Scroller(p398, "InspectScroll", false, 6);
    v434.Position = UDim2.fromOffset(v405, v433);
    v434.Size = UDim2.fromOffset(v407, math_max_ret2);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = v434;
    addPad(v434, 0, 8, 0, 8);
    local math_max_ret3 = math.max(150, v407 - 8);
    local u435 = 0;

    local function _() -- Line: 1664
        -- upvalues: u435 (ref)
        u435 = u435 + 1;

        return u435;
    end;

    local v436 = PetStats.ArtifactMainValue(u402.mainStat.stat, u402.rarity, u402.level);
    local stat = u402.mainStat.stat;
    local stat2 = u402.mainStat.stat;
    local v437 = PetMenuTheme.StatRow(v434, "MainStat", u6[stat] or stat, PetStats.STAT_LABELS[stat2] or stat2, PetStats.FormatStat(u402.mainStat.stat, v436), nil, 0, math_max_ret3, 34, text, true, false, 8);
    u435 = u435 + 1;
    v437.LayoutOrder = u435;
    local v438 = u399.size.compact and 24 or 26;
    local v439 = u402.substats or {};

    if #v439 > 0 then
        for i, v in ipairs(v439) do
            local stat3 = v.stat;
            local stat4 = v.stat;
            local v440 = PetMenuTheme.StatRow(v434, "SubStat_" .. i, u6[stat3] or stat3, PetStats.STAT_LABELS[stat4] or stat4, PetStats.FormatStat(v.stat, v.value), nil, 0, math_max_ret3, v438, math.max(12, text - 1), false, false, 8);
            u435 = u435 + 1;
            v440.LayoutOrder = u435;
        end;
    else
        local DIM = PetMenuTheme.DIM;
        local math_max_ret4 = math.max(11, text - 2);
        u435 = u435 + 1;
        local v441 = PetMenuTheme.Wrapped(v434, "NoSubstats", "Substats unlock at +3 / +6 / +9 / +12 / +15.", DIM, math_max_ret4, false, 8);
        v441.LayoutOrder = u435;
        v441.Size = UDim2.fromOffset(math_max_ret3, 0);
        v441.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    u435 = u435 + 1;
    makeHairlineRow(v434, u435, math_max_ret3);

    if u402.equippedPetId == u399.petId then
        local LIME = PetMenuTheme.LIME;
        local math_max_ret4 = math.max(12, text - 1);
        u435 = u435 + 1;
        local v442 = PetMenuTheme.Wrapped(v434, "CompareState", "Equipped on this pet.", LIME, math_max_ret4, true, 8);
        v442.LayoutOrder = u435;
        v442.Size = UDim2.fromOffset(math_max_ret3, 0);
        v442.AutomaticSize = Enum.AutomaticSize.Y;
    else
        if u402.equippedPetId then
            local v443 = "Worn by " .. PetMenuTheme.PetName(u399.data, u402.equippedPetId);
            local GOLD = PetMenuTheme.GOLD;
            local math_max_ret4 = math.max(12, text - 1);
            u435 = u435 + 1;
            local v444 = PetMenuTheme.Wrapped(v434, "WearerLine", v443, GOLD, math_max_ret4, true, 8);
            v444.LayoutOrder = u435;
            v444.Size = UDim2.fromOffset(math_max_ret3, 0);
            v444.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        local v445 = compareText(u399, u402, v412);
        local MUTED = PetMenuTheme.MUTED;
        local math_max_ret4 = math.max(12, text - 1);
        u435 = u435 + 1;
        local v446 = PetMenuTheme.Wrapped(v434, "CompareDiff", v445, MUTED, math_max_ret4, false, 8);
        v446.LayoutOrder = u435;
        v446.Size = UDim2.fromOffset(math_max_ret3, 0);
        v446.AutomaticSize = Enum.AutomaticSize.Y;
        v446.RichText = true;
    end;

    u435 = u435 + 1;
    makeHairlineRow(v434, u435, math_max_ret3);

    if v414 then
        local v447 = v412.setCounts[u402.setId] or 0;
        local string_format_ret2 = string.format("%s (%d/4 on pet)", v414.name, v447);
        local v448;

        if v447 >= 2 then
            v448 = PetMenuTheme.GOLD;
        else
            v448 = PetMenuTheme.TEXT;
        end;

        local math_max_ret4 = math.max(12, text - 1);
        u435 = u435 + 1;
        local v449 = PetMenuTheme.Wrapped(v434, "SetHead", string_format_ret2, v448, math_max_ret4, true, 8);
        v449.LayoutOrder = u435;
        v449.Size = UDim2.fromOffset(math_max_ret3, 0);
        v449.AutomaticSize = Enum.AutomaticSize.Y;
        local twoPieceText = v414.twoPieceText;
        local v450;

        if v447 >= 2 then
            v450 = PetMenuTheme.LIME;
        else
            v450 = PetMenuTheme.MUTED;
        end;

        local math_max_ret5 = math.max(11, text - 2);
        u435 = u435 + 1;
        local v451 = PetMenuTheme.Wrapped(v434, "Set2Pc", twoPieceText, v450, math_max_ret5, v447 >= 2, 8);
        v451.LayoutOrder = u435;
        v451.Size = UDim2.fromOffset(math_max_ret3, 0);
        v451.AutomaticSize = Enum.AutomaticSize.Y;
        local fourPieceText = v414.fourPieceText;
        local v452;

        if v447 >= 4 then
            v452 = PetMenuTheme.GOLD;
        else
            v452 = PetMenuTheme.DIM;
        end;

        local math_max_ret6 = math.max(11, text - 2);
        u435 = u435 + 1;
        local v453 = PetMenuTheme.Wrapped(v434, "Set4Pc", fourPieceText, v452, math_max_ret6, v447 >= 4, 8);
        v453.LayoutOrder = u435;
        v453.Size = UDim2.fromOffset(math_max_ret3, 0);
        v453.AutomaticSize = Enum.AutomaticSize.Y;
        local DIM = PetMenuTheme.DIM;
        local math_max_ret7 = math.max(10, text - 3);
        u435 = u435 + 1;
        local v454 = PetMenuTheme.Wrapped(v434, "SetElemTip", "Any pet element can wear any set - match stats and set effects.", DIM, math_max_ret7, false, 8);
        v454.LayoutOrder = u435;
        v454.Size = UDim2.fromOffset(math_max_ret3, 0);
        v454.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    PetMenuTheme.Hairline(p398, v405, p401 - v432 + 2, v407, 1, PetMenuTheme.LINE, 0.78, 7);
    local v455 = p401 - v406 - button;
    local math_floor_ret = math.floor((v407 - 8) * 0.52);
    local u456 = u402.equippedPetId == u399.petId;
    local v457 = PetMenuTheme.Button(p398, "EquipAction", u456 and "Unequip" or (u402.equippedPetId and "Move Here" or "Equip"), u456 and "dark" or "primary", text, u399.hoverTick, 6);
    v457.Position = UDim2.fromOffset(v405, v455);
    v457.Size = UDim2.fromOffset(math_floor_ret, button);
    v457.Activated:Connect(function() -- Line: 1824
        -- upvalues: PetMenuTheme (ref), u456 (copy), u399 (copy), u402 (copy)
        PetMenuTheme.PlayClick();

        if u456 then
            u399.send("MenuArtifactUnequip", u399.petId, u402.slot);

            return;
        end;

        u399.send("MenuArtifactEquip", u399.petId, u402.uid);
    end);
    local v458 = u402.level >= PetStats.MAX_ARTIFACT_LEVEL;
    local v459 = PetMenuTheme.Button(p398, "EnhanceAction", v458 and "Max +15" or "Enhance", v458 and "dark" or "go", text, u399.hoverTick, 6);
    v459.Position = UDim2.fromOffset(v405 + math_floor_ret + 8, v455);
    v459.Size = UDim2.fromOffset(v407 - 8 - math_floor_ret, button);
    v459.Activated:Connect(function() -- Line: 1845
        -- upvalues: PetMenuTheme (ref), u399 (copy)
        PetMenuTheme.PlayClick();
        u399.openSubView("artifact_enhance");
    end);
end;

local function renderSwitch(p460: userdata, p461: any, p462: number, p463: number) -- Line: 1851
    -- upvalues: scanBag (copy), PetMenuTheme (copy), renderSwitchInspect (copy), renderSwitchLeftBag (copy), renderSwitchCenterShowcase (copy), renderFilterPopover (copy)
    local tier = p461.size.tier;
    local state = p461.state;
    local v464 = scanBag(p461);
    local v465;

    if state.pickedArtifact then
        v465 = p461.data.artifacts[state.pickedArtifact];
    else
        v465 = nil;
    end;

    local v466;

    if v465 == nil or state.slotFilter and v465.slot ~= state.slotFilter or state.setFilter and v465.setId ~= state.setFilter then
        v466 = false;
    else
        v466 = not state.statFilter or v465.mainStat.stat == state.statFilter;
    end;

    if v465 and v466 or #v464.bag <= 0 then
        if #v464.bag == 0 then
            state.pickedArtifact = nil;
            state.artifactInspectOpen = false;
            v465 = nil;
        elseif not v465 then
            state.pickedArtifact = nil;
            state.artifactInspectOpen = false;
        end;
    else
        state.pickedArtifact = v464.bag[1].uid;
        v465 = v464.bag[1];
    end;

    if tier == "phonePortrait" then
        if state.artifactInspectOpen and v465 then
            local v467 = PetMenuTheme.Scrim(p460, "PortraitInspectSheet", 8, 0.14, 5);
            v467.Position = UDim2.fromOffset(0, 0);
            v467.Size = UDim2.fromOffset(p462, p463);
            renderSwitchInspect(v467, p461, p462, p463, v465, v464.totalBag, true);
        else
            local v468 = PetMenuTheme.Scrim(p460, "PortraitBagPanel", 8, 0.16, 5);
            v468.Position = UDim2.fromOffset(0, 0);
            v468.Size = UDim2.fromOffset(p462, p463);
            renderSwitchLeftBag(v468, p461, p462, p463, v464);
        end;
    elseif tier == "phoneLandscape" then
        local math_round_ret = math.round((p462 - 10) * 0.48);
        local v469 = p462 - 10 - math_round_ret;
        local v470 = PetMenuTheme.Scrim(p460, "BagPanel", 8, 0.16, 5);
        v470.Position = UDim2.fromOffset(0, 0);
        v470.Size = UDim2.fromOffset(math_round_ret, p463);
        renderSwitchLeftBag(v470, p461, math_round_ret, p463, v464);
        local v471 = PetMenuTheme.Scrim(p460, "InspectPanel", 8, 0.16, 5);
        v471.Position = UDim2.fromOffset(math_round_ret + 10, 0);
        v471.Size = UDim2.fromOffset(v469, p463);
        renderSwitchInspect(v471, p461, v469, p463, v465, v464.totalBag, false);
    else
        local v472 = tier == "desktop" and 12 or 10;
        local v473;

        if tier == "desktop" then
            local math_round_ret = math.round(p462 * 0.35);
            v473 = math.clamp(math_round_ret, 336, 396);
        else
            local math_round_ret = math.round(p462 * 0.32);
            v473 = math.clamp(math_round_ret, 286, 318);
        end;

        local v474;

        if tier == "desktop" then
            local math_round_ret = math.round(p462 * 0.34);
            v474 = math.clamp(math_round_ret, 330, 404);
        else
            local math_round_ret = math.round(p462 * 0.35);
            v474 = math.clamp(math_round_ret, 296, 336);
        end;

        local math_max_ret = math.max(150, p462 - v473 - v474 - v472 * 2);
        local v475 = PetMenuTheme.Scrim(p460, "BagPanel", 8, 0.16, 5);
        v475.Position = UDim2.fromOffset(0, 0);
        v475.Size = UDim2.fromOffset(v473, p463);
        renderSwitchLeftBag(v475, p461, v473, p463, v464);
        local v476 = PetMenuTheme.Blank(p460, "CenterShowcase", 4);
        v476.Position = UDim2.fromOffset(v473 + v472, 0);
        v476.Size = UDim2.fromOffset(math_max_ret, p463);
        renderSwitchCenterShowcase(v476, p461, math_max_ret, p463, v465);
        local v477 = PetMenuTheme.Scrim(p460, "InspectPanel", 8, 0.16, 5);
        v477.Position = UDim2.fromOffset(p462 - v474, 0);
        v477.Size = UDim2.fromOffset(v474, p463);
        renderSwitchInspect(v477, p461, v474, p463, v465, v464.totalBag, false);
    end;

    if state.filterPopoverOpen then
        renderFilterPopover(p460, p461, p462, p463, v464);
    end;
end;

local function renderSubTabBar(p478: userdata, u479: any, p480: number, p481: boolean) -- Line: 1934
    -- upvalues: PetMenuTheme (copy), keyButton (copy), keyCaption (copy), GameAudio (copy)
    local button = u479.size.button;
    local text = u479.size.text;

    if u479.size.tier ~= "phonePortrait" then
        p480 = math.min(p480, 280);
    end;

    local math_floor_ret = math.floor((p480 - 6) / 2);
    local v482 = PetMenuTheme.Blank(p478, "EnhanceSalvageTabs", 7);
    v482.Position = UDim2.fromOffset(0, 0);
    v482.Size = UDim2.fromOffset(p480, button);

    for i, v in ipairs({
        {
            key = "artifact_enhance",
            label = "Enhance",
            active = not p481
        },
        {
            key = "artifact_salvage",
            label = "Salvage",
            active = p481
        }
    }) do
        local v483 = keyButton(v482, "SubTab_" .. v.label, math_floor_ret, button, v.active, u479.hoverTick, 7);
        v483.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 6), 0);
        keyCaption(v483, v.label, math_floor_ret, button, text, 9);
        v483.Activated:Connect(function() -- Line: 1954
            -- upvalues: v (copy), GameAudio (ref), u479 (copy)
            if not v.active then
                GameAudio.Play("TabSwitch");
                u479.openSubView(v.key);
            end;
        end);
    end;

    return button + 8;
end;

local function renderEnhanceBody(p484: userdata, u485: any, p486: number, p487: number, p488: number) -- Line: 1965
    -- upvalues: pickFirstEquippedOrBag (copy), PetMenuTheme (copy), PetStats (copy), drawLevelPill (copy), addPad (copy), u6 (copy), slotContent (copy), makeHairlineRow (copy)
    local tier = u485.size.tier;
    local text = u485.size.text;
    local button = u485.size.button;
    local state = u485.state;
    local u489;

    if state.pickedArtifact then
        u489 = u485.data.artifacts[state.pickedArtifact];
    else
        u489 = nil;
    end;

    if not u489 then
        local v490 = pickFirstEquippedOrBag(u485);
        state.pickedArtifact = v490;

        if v490 then
            u489 = u485.data.artifacts[v490];
        else
            u489 = nil;
        end;
    end;

    if not u489 then
        local math_min_ret = math.min(p486, 460);
        local math_min_ret2 = math.min(p488, 210);
        local v491 = PetMenuTheme.Scrim(p484, "EmptyEnhance", 8, 0.14, 5);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret = math.round((p486 - math_min_ret) / 2);
        local math_round_ret2 = math.round((p488 - math_min_ret2) / 2);
        v491.Position = UDim2_fromOffset(math_round_ret, p487 + math.max(0, math_round_ret2));
        v491.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        local v492 = PetMenuTheme.Label(v491, "Title", "No Artifacts to Enhance", PetMenuTheme.TEXT, u485.size.head, true, 8);
        v492.TextXAlignment = Enum.TextXAlignment.Center;
        v492.Position = UDim2.fromOffset(16, 22);
        v492.Size = UDim2.fromOffset(math_min_ret - 32 - PetMenuTheme.PANEL_SHADOW, 26);
        PetMenuTheme.TextShadow(v492);
        local v493 = PetMenuTheme.Wrapped(v491, "Desc", "Clear Relic Dens in the Lantern\'s Trials to earn artifacts and Relic Essence Crystals.", PetMenuTheme.MUTED, text, false, 8);
        v493.TextXAlignment = Enum.TextXAlignment.Center;
        v493.Position = UDim2.fromOffset(18, 56);
        v493.Size = UDim2.fromOffset(math_min_ret - 36 - PetMenuTheme.PANEL_SHADOW, 56);
        local math_min_ret3 = math.min(math_min_ret - 40, 200);
        local v494 = PetMenuTheme.Button(v491, "GoTrials", "Go to Trials", "go", text, u485.hoverTick, 6);
        v494.Position = UDim2.fromOffset(math.round((math_min_ret - PetMenuTheme.PANEL_SHADOW - math_min_ret3) / 2), math_min_ret2 - button - 22);
        v494.Size = UDim2.fromOffset(math_min_ret3, button);
        v494.Activated:Connect(function() -- Line: 2008
            -- upvalues: PetMenuTheme (ref), u485 (copy)
            PetMenuTheme.PlayClick();
            u485.openTrials();
        end);

        return;
    end;

    local v495 = PetMenuTheme.Blank(p484, "EnhanceStage", 4);
    local v496, v497, v498, v499;

    if tier == "phonePortrait" then
        local math_round_ret = math.round(p488 * 0.34);
        local math_clamp_ret = math.clamp(math_round_ret, 146, 208);
        v495.Position = UDim2.fromOffset(0, p487);
        v495.Size = UDim2.fromOffset(p486, math_clamp_ret);
        v496 = math.max(150, p488 - math_clamp_ret - 8);
        v497 = PetMenuTheme.Scrim(p484, "EnhancePanel", 8, 0.16, 5);
        v497.Position = UDim2.fromOffset(0, p487 + math_clamp_ret + 8);
        v497.Size = UDim2.fromOffset(p486, v496);
        v498 = p486;
        v499 = v498;
        p488 = math_clamp_ret;
        local v500 = v498;
        v498 = v499;
        v500 = v499;
        v499 = v498;
    else
        if tier == "desktop" then
            local math_round_ret = math.round(p486 * 0.44);
            v499 = math.clamp(math_round_ret, 350, 444);
        elseif tier == "tablet" then
            local math_round_ret = math.round(p486 * 0.48);
            v499 = math.clamp(math_round_ret, 320, 380);
        else
            local math_round_ret = math.round(p486 * 0.58);
            v499 = math.clamp(math_round_ret, 320, 440);
        end;

        v498 = math.max(160, p486 - v499 - (tier == "phoneLandscape" and 10 or 16));
        v495.Position = UDim2.fromOffset(0, p487);
        v495.Size = UDim2.fromOffset(v498, p488);
        v497 = PetMenuTheme.Scrim(p484, "EnhancePanel", 8, 0.16, 5);
        v497.Position = UDim2.fromOffset(p486 - v499, p487);
        v497.Size = UDim2.fromOffset(v499, p488);
        v496 = p488;
    end;

    local v501 = u489.level >= PetStats.MAX_ARTIFACT_LEVEL;
    local v502 = PetMenuTheme.RarityColor(u489.rarity);
    local math_min_ret = math.min(v498 - 20, p488 - 68);
    local math_floor_ret = math.floor(math_min_ret);
    local math_clamp_ret = math.clamp(math_floor_ret, 96, 196);
    local math_round_ret = math.round(v498 / 2);
    local v503 = math.round((p488 - 48) / 2) + 4;
    local v504 = PetMenuTheme.OrbitRing(v495, math_clamp_ret, 5);
    v504.AnchorPoint = Vector2.new(0.5, 0.5);
    v504.Position = UDim2.fromOffset(math_round_ret, v503);
    local math_round_ret2 = math.round(math_clamp_ret * 0.52);
    local v505 = PetMenuTheme.ArtifactSprite(v495, {
        setId = u489.setId,
        slot = u489.slot
    }, math_round_ret2, 8);
    v505.AnchorPoint = Vector2.new(0.5, 0.5);
    v505.Position = UDim2.fromOffset(math_round_ret, v503);
    local v506 = v503 + math.round(math_clamp_ret / 2) + 4;
    local Label = PetMenuTheme.Label;
    local string_rep = string.rep;
    local math_floor_ret2 = math.floor(u489.rarity);
    local v507 = Label(v495, "Stars", string_rep("★", (math.clamp(math_floor_ret2, 1, 5))), v502, text, true, 8);
    v507.TextXAlignment = Enum.TextXAlignment.Center;
    v507.AnchorPoint = Vector2.new(0.5, 0);
    v507.Position = UDim2.fromOffset(math_round_ret, v506);
    v507.Size = UDim2.fromOffset(v498 - 12, 18);
    local v508 = drawLevelPill(v495, string.format("+%d / %d", u489.level, PetStats.MAX_ARTIFACT_LEVEL), v501, math.max(12, text - 1), 9);
    v508.AnchorPoint = Vector2.new(0.5, 0);
    v508.Position = UDim2.fromOffset(math_round_ret, v506 + 21);

    if p488 >= 234 then
        local math_round_ret3 = math.round(v498 * 0.58);
        local math_clamp_ret2 = math.clamp(math_round_ret3, 110, 210);
        local ProgressBar = PetMenuTheme.ProgressBar;
        local math_round_ret4 = math.round(math_round_ret - math_clamp_ret2 / 2);
        local v509;

        if v501 then
            v509 = PetMenuTheme.GOLD;
        else
            v509 = PetMenuTheme.LIME;
        end;

        ProgressBar(v495, math_round_ret4, v506 + 21 + v508.Size.Y.Offset + 7, math_clamp_ret2, 6, u489.level / PetStats.MAX_ARTIFACT_LEVEL, nil, v509);
    end;

    local v510 = u485.size.compact and 10 or 14;
    local v511 = v510 + PetMenuTheme.PANEL_SHADOW;
    local v512 = v499 - v510 - v511;
    local v513 = button + v511 + 10;
    local math_max_ret = math.max(54, v496 - v510 - v513);
    local v514 = PetMenuTheme.Scroller(v497, "EnhanceScroll", false, 6);
    v514.Position = UDim2.fromOffset(v510, v510);
    v514.Size = UDim2.fromOffset(v512, math_max_ret);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = v514;
    addPad(v514, 0, 8, 0, 8);
    local math_max_ret2 = math.max(160, v512 - 8);
    local u515 = 0;

    local function _() -- Line: 2112
        -- upvalues: u515 (ref)
        u515 = u515 + 1;

        return u515;
    end;

    local v516 = PetMenuTheme.Blank(v514, "EnhanceHead", 7);
    u515 = u515 + 1;
    v516.LayoutOrder = u515;
    v516.Size = UDim2.fromOffset(math_max_ret2, button);
    local v517 = u489;
    local v518 = PetStats.SETS[v517.setId];
    local v519;

    if v518 then
        v519 = v518.name;
    else
        v519 = v517.setId;
    end;

    local slot = v517.slot;
    local v520 = PetMenuTheme.Label(v516, "ArtName", string.format("%s %s", v519, (PetStats.SLOT_META[slot] or {
        desc = "",
        label = slot,
        short = string.upper(slot)
    }).label), PetMenuTheme.TEXT, u485.size.head - 1, true, 8);
    v520.Position = UDim2.fromOffset(0, 1);
    v520.Size = UDim2.new(1, -(button + 8), 0, u485.size.head + 2);
    PetMenuTheme.TextShadow(v520);
    local slot2 = u489.slot;
    local v521 = PetMenuTheme.Label(v516, "SlotMeta", string.format("%s  |  +%d / %d", (PetStats.SLOT_META[slot2] or {
        desc = "",
        label = slot2,
        short = string.upper(slot2)
    }).label, u489.level, PetStats.MAX_ARTIFACT_LEVEL), v502, math.max(11, text - 2), true, 8);
    v521.Position = UDim2.fromOffset(0, u485.size.head + 4);
    v521.Size = UDim2.new(1, -(button + 8), 0, text + 2);
    local v522 = PetMenuTheme.IconButton(v516, "EnhanceLock", button, u489.locked == true, false, u485.hoverTick, 8);
    v522.Position = UDim2.new(1, -button, 0, 0);
    local v523 = PetMenuTheme.FaceCenter(button, button);
    local v524 = PetMenuTheme.V3Icon(v522, u489.locked and "lock" or "unlock", 22, 9);
    v524.AnchorPoint = Vector2.new(0.5, 0.5);
    v524.Position = UDim2.fromOffset(v523.X, v523.Y);
    local v525;

    if u489.locked then
        v525 = PetMenuTheme.GOLD;
    else
        v525 = PetMenuTheme.MUTED;
    end;

    v524.ImageColor3 = v525;
    v522.Activated:Connect(function() -- Line: 2146
        -- upvalues: PetMenuTheme (ref), u485 (copy), u489 (ref)
        PetMenuTheme.PlayClick();
        u485.send("MenuArtifactLock", u489.uid);
    end);
    local v526 = PetStats.ArtifactMainValue(u489.mainStat.stat, u489.rarity, u489.level);
    local v527;

    if v501 then
        v527 = "MAX";
    else
        local v528 = PetStats.ArtifactMainValue(u489.mainStat.stat, u489.rarity, u489.level + 1);
        v527 = "-> " .. PetStats.FormatStat(u489.mainStat.stat, v528);
    end;

    local stat = u489.mainStat.stat;
    local stat2 = u489.mainStat.stat;
    local v529 = PetMenuTheme.StatRow(v514, "MainStatPreview", u6[stat] or stat, PetStats.STAT_LABELS[stat2] or stat2, PetStats.FormatStat(u489.mainStat.stat, v526), v527, 0, math_max_ret2, 36, text, true, false, 8);
    u515 = u515 + 1;
    v529.LayoutOrder = u515;
    local v530 = u485.size.compact and 24 or 26;

    for i, v in ipairs(u489.substats or {}) do
        local stat3 = v.stat;
        local stat4 = v.stat;
        local v531 = PetMenuTheme.StatRow(v514, "Sub_" .. i, u6[stat3] or stat3, PetStats.STAT_LABELS[stat4] or stat4, PetStats.FormatStat(v.stat, v.value), nil, 0, math_max_ret2, v530, math.max(12, text - 1), false, false, 8);
        u515 = u515 + 1;
        v531.LayoutOrder = u515;
    end;

    local v532 = PetStats.NextSubstatSteps(u489.level);

    if not v501 and v532 > 0 then
        local v533 = u489.level + v532;
        local SLOT_TINT = PetMenuTheme.SLOT_TINT;
        local v534 = PetMenuTheme.Blank(v514, "MilestoneCallout", 7);
        PetMenuTheme.Chrome(v534, "tile", {
            tint = SLOT_TINT
        });
        u515 = u515 + 1;
        v534.LayoutOrder = u515;
        v534.Size = UDim2.fromOffset(math_max_ret2, 0);
        v534.AutomaticSize = Enum.AutomaticSize.Y;
        local v535 = slotContent(v534, 9, 9, 11, 11, 8);
        local v536 = PetMenuTheme.Wrapped(v535, "Note", string.format("Next substat roll at +%d (in %d level%s). Milestones: +3 / +6 / +9 / +12 / +15.", v533, v532, v532 == 1 and "" or "s"), PetMenuTheme.GOLD, math.max(11, text - 2), false, 8);
        v536.Size = UDim2.new(1, 0, 0, 0);
        v536.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    u515 = u515 + 1;
    makeHairlineRow(v514, u515, math_max_ret2);
    local dust = PetMenuTheme.MaterialsOf(u485.data).dust;

    if v501 then
        local KEY_TINT_GOLD = PetMenuTheme.KEY_TINT_GOLD;
        local v537 = PetMenuTheme.Blank(v514, "MaxedCard", 7);
        PetMenuTheme.Chrome(v537, "tile", {
            tint = KEY_TINT_GOLD
        });
        u515 = u515 + 1;
        v537.LayoutOrder = u515;
        v537.Size = UDim2.fromOffset(math_max_ret2, 0);
        v537.AutomaticSize = Enum.AutomaticSize.Y;
        local v538 = slotContent(v537, 11, 11, 12, 12, 8);
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Vertical;
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 4);
        UIListLayout2.Parent = v538;
        local v539 = PetMenuTheme.Label(v538, "MaxTitle", "Fully Enhanced (+15)", PetMenuTheme.GOLD, text, true, 8);
        v539.LayoutOrder = 1;
        v539.Size = UDim2.new(1, 0, 0, text + 4);
        local v540 = PetMenuTheme.Wrapped(v538, "MaxBody", "This artifact has reached max level and rolled all substat milestones.", PetMenuTheme.TEXT, math.max(12, text - 1), false, 8);
        v540.LayoutOrder = 2;
        v540.Size = UDim2.new(1, 0, 0, 0);
        v540.AutomaticSize = Enum.AutomaticSize.Y;
    else
        local v541 = PetStats.ArtifactDustCost(u489.level);
        local v542 = PetMenuTheme.MaterialRow(v514, "CrystalMat", {
            {
                label = "Relic Essence Crystal",
                id = PetMenuTheme.MATS.CRYSTAL,
                have = dust,
                need = v541
            }
        }, 0, math_max_ret2, text, 8);
        u515 = u515 + 1;
        v542.LayoutOrder = u515;

        if dust < v541 then
            local SHORT = PetMenuTheme.SHORT;
            local math_max_ret3 = math.max(11, text - 2);
            u515 = u515 + 1;
            local v543 = PetMenuTheme.Wrapped(v514, "ShortNote", "Need more Relic Essence Crystals. Clear Relic Dens in Trials or use the Salvage tab.", SHORT, math_max_ret3, false, 8);
            v543.LayoutOrder = u515;
            v543.Size = UDim2.fromOffset(math_max_ret2, 0);
            v543.AutomaticSize = Enum.AutomaticSize.Y;
        end;
    end;

    PetMenuTheme.Hairline(v497, v510, v496 - v513 + 2, v512, 1, PetMenuTheme.LINE, 0.78, 7);
    local v544 = v496 - v511 - button;

    if v501 then
        local v545 = PetMenuTheme.Button(v497, "SwitchPiece", "Switch Artifact", "primary", text, u485.hoverTick, 6);
        v545.Position = UDim2.fromOffset(v510, v544);
        v545.Size = UDim2.fromOffset(v512, button);
        v545.Activated:Connect(function() -- Line: 2339
            -- upvalues: PetMenuTheme (ref), u485 (copy)
            PetMenuTheme.PlayClick();
            u485.openSubView("artifact_switch");
        end);
    else
        local v546 = PetStats.ArtifactDustCost(u489.level);
        local v547 = {
            {
                steps = 1,
                text = string.format("+1 (%d)", v546),
                affordable = v546 <= dust
            }
        };

        if v532 > 1 and u489.level + v532 < PetStats.MAX_ARTIFACT_LEVEL then
            local v548 = PetStats.ArtifactBulkDustCost(u489.level, v532);
            local v549 = {
                text = string.format("-> +%d (%d)", u489.level + v532, v548),
                steps = v532,
                affordable = v548 <= dust
            };
            table.insert(v547, v549);
        end;

        local v550 = PetStats.MAX_ARTIFACT_LEVEL - u489.level;

        if v550 > 1 then
            local v551 = PetStats.ArtifactBulkDustCost(u489.level, v550);
            local v552 = {
                text = string.format("Max +15 (%d)", v551),
                steps = v550,
                affordable = v551 <= dust
            };
            table.insert(v547, v552);
        end;

        local math_floor_ret3 = math.floor((v512 - (#v547 - 1) * 6) / #v547);
        local math_max_ret3 = math.max(11, text - 2);

        for i, v in ipairs(v547) do
            local v553;

            if i == #v547 then
                v553 = v512 - (math_floor_ret3 + 6) * (#v547 - 1);
            else
                v553 = math_floor_ret3;
            end;

            local v554, v555 = PetMenuTheme.Button(v497, "FastEnhance_" .. i, v.text, v.affordable and "go" or "dark", math_max_ret3, u485.hoverTick, 6);
            v554.Position = UDim2.fromOffset(v510 + (i - 1) * (math_floor_ret3 + 6), v544);
            v554.Size = UDim2.fromOffset(v553, button);

            if v553 < 120 then
                v555.Position = UDim2.fromOffset(3, 0);
                v555.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
            end;

            v554.Activated:Connect(function() -- Line: 2330
                -- upvalues: PetMenuTheme (ref), u485 (copy), u489 (ref), v (copy)
                PetMenuTheme.PlayClick();
                u485.send("MenuArtifactUpgrade", u489.uid, v.steps);
            end);
        end;
    end;
end;

local function renderSalvageBody(p556: userdata, u557: any, p558: number, p559: number, p560: number) -- Line: 2346
    -- upvalues: scanBag (copy), PetMenuTheme (copy), PetStats (copy), addPad (copy), Color3_fromRGB_ret (copy), slotContent (copy)
    local text = u557.size.text;
    local button = u557.size.button;
    local state = u557.state;
    local u561 = scanBag(u557);
    local dust = PetMenuTheme.MaterialsOf(u557.data).dust;
    local v562 = u561.totalBag >= PetStats.MAX_ARTIFACTS;
    local math_min_ret = math.min(p558, 760);
    local v563 = PetMenuTheme.Scrim(p556, "SalvagePanel", 8, 0.16, 5);
    v563.Position = UDim2.fromOffset(math.round((p558 - math_min_ret) / 2), p559);
    v563.Size = UDim2.fromOffset(math_min_ret, p560);
    local v564 = u557.size.compact and 10 or 16;
    local v565 = v564 + PetMenuTheme.PANEL_SHADOW;
    local v566 = math_min_ret - v564 - v565;
    local v567 = button + v565 + 10;
    local math_max_ret = math.max(60, p560 - v564 - v567);
    local u568 = PetMenuTheme.Scroller(v563, "SalvageScroll", false, 6);
    u568.Position = UDim2.fromOffset(v564, v564);
    u568.Size = UDim2.fromOffset(v566, math_max_ret);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = u568;
    addPad(u568, 0, 8, 0, 8);
    local math_max_ret2 = math.max(160, v566 - 8);
    local u569 = 0;

    local function _() -- Line: 2373
        -- upvalues: u569 (ref)
        u569 = u569 + 1;

        return u569;
    end;

    local Label = PetMenuTheme.Label;
    local string_format_ret = string.format("Artifact Inventory: %d / %d", u561.totalBag, PetStats.MAX_ARTIFACTS);
    local v570;

    if v562 then
        v570 = PetMenuTheme.SHORT;
    else
        v570 = PetMenuTheme.TEXT;
    end;

    local v571 = Label(u568, "InvSummary", string_format_ret, v570, u557.size.head - 1, true, 8);
    u569 = u569 + 1;
    v571.LayoutOrder = u569;
    v571.Size = UDim2.fromOffset(math_max_ret2, u557.size.head + 4);
    local v572 = PetMenuTheme.MaterialRow(u568, "CrystalBalance", {
        {
            label = "Relic Essence Crystal",
            id = PetMenuTheme.MATS.CRYSTAL,
            have = dust
        }
    }, 0, math.min(math_max_ret2, 340), text, 8);
    u569 = u569 + 1;
    v572.LayoutOrder = u569;

    if v562 then
        local v573 = PetMenuTheme.Blank(u568, "BagFullBanner", 7);
        PetMenuTheme.Chrome(v573, "tile", {
            tint = Color3_fromRGB_ret
        });
        u569 = u569 + 1;
        v573.LayoutOrder = u569;
        v573.Size = UDim2.fromOffset(math_max_ret2, 0);
        v573.AutomaticSize = Enum.AutomaticSize.Y;
        local v574 = slotContent(v573, 10, 10, 12, 12, 8);
        local v575 = PetMenuTheme.Wrapped(v574, "WarnText", "Bag Full (500 / 500): new Relic Den drops automatically convert to Crystals until you salvage spare pieces.", PetMenuTheme.SHORT, math.max(14, text), true, 8);
        v575.Size = UDim2.new(1, 0, 0, 0);
        v575.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    local u576 = math_max_ret2 >= 460;

    local function addSalvageCard(p577: string, p578: string, p579: string, p580, p581: string, p582: any, u583: function, p584: any) -- Line: 2423
        -- upvalues: u568 (copy), Color3_fromRGB_ret (ref), PetMenuTheme (ref), u569 (ref), math_max_ret2 (copy), slotContent (ref), u576 (copy), text (copy), u557 (copy), button (copy)
        local v585;

        if p582 == "danger" then
            v585 = Color3_fromRGB_ret;
        else
            v585 = PetMenuTheme.SLOT_TINT;
        end;

        local v586 = PetMenuTheme.Blank(u568, p577, 7);
        PetMenuTheme.Chrome(v586, "tile", {
            tint = v585
        });
        u569 = u569 + 1;
        v586.LayoutOrder = u569;
        v586.Size = UDim2.fromOffset(math_max_ret2, 0);
        v586.AutomaticSize = Enum.AutomaticSize.Y;
        local v587 = slotContent(v586, 11, 11, 12, 12, 8);
        local v588 = math_max_ret2 - 24;
        local v589 = p584 and 48 or 0;

        if u576 then
            if p584 then
                PetMenuTheme.ArtifactSprite(v587, {
                    setId = p584.setId,
                    slot = p584.slot
                }, 40, 9).Position = UDim2.fromOffset(0, 2);
            end;

            local math_max_ret3 = math.max(120, v588 - 196 - 12 - v589);
            local v590 = PetMenuTheme.Blank(v587, "TextCol", 8);
            v590.Position = UDim2.fromOffset(v589, 0);
            v590.Size = UDim2.fromOffset(math_max_ret3, 0);
            v590.AutomaticSize = Enum.AutomaticSize.Y;
            local UIListLayout2 = Instance.new("UIListLayout");
            UIListLayout2.FillDirection = Enum.FillDirection.Vertical;
            UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout2.Padding = UDim.new(0, 3);
            UIListLayout2.Parent = v590;
            local v591 = PetMenuTheme.Wrapped(v590, "Title", p578, PetMenuTheme.TEXT, text, true, 8);
            v591.LayoutOrder = 1;
            v591.Size = UDim2.fromOffset(math_max_ret3, 0);
            v591.AutomaticSize = Enum.AutomaticSize.Y;
            v591.Name = "Title";
            local math_max_ret4 = math.max(11, text - 2);
            local v592 = PetMenuTheme.Wrapped(v590, "Sub", p579, p580, math_max_ret4, false, 8);
            v592.LayoutOrder = 2;
            v592.Size = UDim2.fromOffset(math_max_ret3, 0);
            v592.AutomaticSize = Enum.AutomaticSize.Y;
            local v593, _ = PetMenuTheme.Button(v587, "Action", p581, p582, math.max(12, text - 2), u557.hoverTick, 6);
            v593.Position = UDim2.new(1, -196, 0, 2);
            v593.Size = UDim2.fromOffset(196, button);
            v593.Activated:Connect(function() -- Line: 2466
                -- upvalues: PetMenuTheme (ref), u583 (copy)
                PetMenuTheme.PlayClick();
                u583();
            end);

            return;
        end;

        local v594 = PetMenuTheme.Blank(v587, "BodyCol", 8);
        v594.Size = UDim2.fromOffset(v588, 0);
        v594.AutomaticSize = Enum.AutomaticSize.Y;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.FillDirection = Enum.FillDirection.Vertical;
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 8);
        UIListLayout2.Parent = v594;
        local v595 = PetMenuTheme.Blank(v594, "TopRow", 8);
        v595.LayoutOrder = 1;
        v595.Size = UDim2.fromOffset(v588, 0);
        v595.AutomaticSize = Enum.AutomaticSize.Y;

        if p584 then
            PetMenuTheme.ArtifactSprite(v595, {
                setId = p584.setId,
                slot = p584.slot
            }, 40, 9).Position = UDim2.fromOffset(0, 2);
        end;

        local v596 = v588 - v589;
        local v597 = PetMenuTheme.Blank(v595, "TextCol", 8);
        v597.Position = UDim2.fromOffset(v589, 0);
        v597.Size = UDim2.fromOffset(v596, 0);
        v597.AutomaticSize = Enum.AutomaticSize.Y;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.FillDirection = Enum.FillDirection.Vertical;
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Padding = UDim.new(0, 3);
        UIListLayout3.Parent = v597;
        local v598 = PetMenuTheme.Wrapped(v597, "Title", p578, PetMenuTheme.TEXT, text, true, 8);
        v598.LayoutOrder = 1;
        v598.Size = UDim2.fromOffset(v596, 0);
        v598.AutomaticSize = Enum.AutomaticSize.Y;
        local math_max_ret3 = math.max(11, text - 2);
        local v599 = PetMenuTheme.Wrapped(v597, "Sub", p579, p580, math_max_ret3, false, 8);
        v599.LayoutOrder = 2;
        v599.Size = UDim2.fromOffset(v596, 0);
        v599.AutomaticSize = Enum.AutomaticSize.Y;
        local v600 = PetMenuTheme.Button(v594, "Action", p581, p582, math.max(12, text - 1), u557.hoverTick, 6);
        v600.LayoutOrder = 2;
        v600.Size = UDim2.fromOffset(v588, button);
        v600.Activated:Connect(function() -- Line: 2499
            -- upvalues: PetMenuTheme (ref), u583 (copy)
            PetMenuTheme.PlayClick();
            u583();
        end);
    end;

    local v601 = u557.isArmed("trash");

    if #u561.trashed > 0 then
        local string_format_ret2 = string.format("%d piece%s -> +%s Crystals", #u561.trashed, #u561.trashed == 1 and "" or "s", PetMenuTheme.Commas(u561.trashedDust));
        local GOLD = PetMenuTheme.GOLD;
        local v602;

        if v601 then
            v602 = string.format("Confirm (+%s)", PetMenuTheme.Commas(u561.trashedDust));
        else
            v602 = string.format("Salvage Trash (%d)", #u561.trashed);
        end;

        addSalvageCard("CardTrash", "Salvage Marked Trash", string_format_ret2, GOLD, v602, v601 and "danger" or "gold", function() -- Line: 2521
            -- upvalues: u557 (copy), state (copy), u561 (copy)
            if not u557.confirmTap("trash") then
                u557.render();

                return;
            end;

            if state.pickedArtifact and table.find(u561.trashed, state.pickedArtifact) then
                state.pickedArtifact = nil;
            end;

            u557.send("MenuArtifactSalvage", u561.trashed);
        end, nil);
    else
        addSalvageCard("CardTrash", "Salvage Marked Trash", "0 pieces marked as Trash. Use the Trash icon in Switch to mark spare artifacts.", PetMenuTheme.MUTED, "Mark in Switch", "dark", function() -- Line: 2541
            -- upvalues: u557 (copy)
            u557.openSubView("artifact_switch");
        end, nil);
    end;

    local v603 = u557.isArmed("bulk");

    if #u561.spare > 0 then
        local string_format_ret2 = string.format("%d piece%s -> +%s Crystals (equipped and locked pieces are kept)", #u561.spare, #u561.spare == 1 and "" or "s", PetMenuTheme.Commas(u561.spareDust));
        local LIME = PetMenuTheme.LIME;
        local v604;

        if v603 then
            v604 = string.format("Confirm (+%s)", PetMenuTheme.Commas(u561.spareDust));
        else
            v604 = string.format("Salvage 4★ & Below (%d)", #u561.spare);
        end;

        addSalvageCard("CardBulk4", "Salvage All Unlocked 4-Star & Below", string_format_ret2, LIME, v604, v603 and "danger" or "dark", function() -- Line: 2563
            -- upvalues: u557 (copy), state (copy), u561 (copy)
            if not u557.confirmTap("bulk") then
                u557.render();

                return;
            end;

            if state.pickedArtifact and table.find(u561.spare, state.pickedArtifact) then
                state.pickedArtifact = nil;
            end;

            u557.send("MenuArtifactSalvage", u561.spare);
        end, nil);
    else
        addSalvageCard("CardBulk4", "Salvage All Unlocked 4-Star & Below", "0 unlocked, unequipped 4-Star or lower artifacts in your bag.", PetMenuTheme.MUTED, "No 4★ Spares", "dark", function() -- Line: 2583
            -- upvalues: u557 (copy)
            u557.toast("No unlocked 4-Star or lower spares to salvage.", false);
        end, nil);
    end;

    local u605;

    if state.pickedArtifact then
        u605 = u557.data.artifacts[state.pickedArtifact];
    else
        u605 = nil;
    end;

    if u605 and (not u605.locked and u605.equippedPetId == nil) then
        local v606 = PetStats.SalvageDust(u605.rarity, u605.level);
        local u607 = "one:" .. u605.uid;
        local v608 = u557.isArmed(u607);
        local v609 = PetStats.ArtifactMainValue(u605.mainStat.stat, u605.rarity, u605.level);
        local v610 = PetStats.SETS[u605.setId];
        local v611;

        if v610 then
            v611 = v610.name;
        else
            v611 = u605.setId;
        end;

        local slot = u605.slot;
        local string_format_ret2 = string.format("Selected: %s +%d (%d★)", string.format("%s %s", v611, (PetStats.SLOT_META[slot] or {
            desc = "",
            label = slot,
            short = string.upper(slot)
        }).label), u605.level, u605.rarity);
        local stat = u605.mainStat.stat;
        addSalvageCard("CardSelected", string_format_ret2, string.format("%s %s  |  Refund: +%s Crystals", PetStats.STAT_LABELS[stat] or stat, PetStats.FormatStat(u605.mainStat.stat, v609), PetMenuTheme.Commas(v606)), PetMenuTheme.MUTED, v608 and "Confirm Salvage" or string.format("Salvage (+%s)", PetMenuTheme.Commas(v606)), v608 and "danger" or "dark", function() -- Line: 2609
            -- upvalues: u557 (copy), u607 (copy), u605 (copy), state (copy)
            if not u557.confirmTap(u607) then
                u557.render();

                return;
            end;

            local uid = u605.uid;
            state.pickedArtifact = nil;
            u557.send("MenuArtifactSalvage", uid);
        end, u605);
    elseif u605 then
        local v612 = PetStats.SETS[u605.setId];
        local v613;

        if v612 then
            v613 = v612.name;
        else
            v613 = u605.setId;
        end;

        local slot = u605.slot;
        local string_format_ret2 = string.format("Selected piece (%s +%d) is %s and protected from salvage.", string.format("%s %s", v613, (PetStats.SLOT_META[slot] or {
            desc = "",
            label = slot,
            short = string.upper(slot)
        }).label), u605.level, u605.locked and "locked" or "equipped");
        local DIM = PetMenuTheme.DIM;
        local math_max_ret3 = math.max(11, text - 2);
        u569 = u569 + 1;
        local v614 = PetMenuTheme.Wrapped(u568, "SelectedProtected", string_format_ret2, DIM, math_max_ret3, false, 8);
        v614.LayoutOrder = u569;
        v614.Size = UDim2.fromOffset(math_max_ret2, 0);
        v614.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    PetMenuTheme.Hairline(v563, v564, p560 - v567 + 2, v566, 1, PetMenuTheme.LINE, 0.78, 7);
    local v615 = PetMenuTheme.Button(v563, "BackToSwitch", "Switch Bag (Mark Trash / Lock)", "primary", text, u557.hoverTick, 6);
    v615.Position = UDim2.fromOffset(v564, p560 - v565 - button);
    v615.Size = UDim2.fromOffset(v566, button);
    v615.Activated:Connect(function() -- Line: 2643
        -- upvalues: PetMenuTheme (ref), u557 (copy)
        PetMenuTheme.PlayClick();
        u557.openSubView("artifact_switch");
    end);
end;

local function renderEnhanceOrSalvage(p616: userdata, p617: any, p618: number, p619: number, p620: boolean) -- Line: 2649
    -- upvalues: renderSubTabBar (copy), renderSalvageBody (copy), renderEnhanceBody (copy)
    local v621 = renderSubTabBar(p616, p617, p618, p620);
    local math_max_ret = math.max(120, p619 - v621);

    if p620 then
        renderSalvageBody(p616, p617, p618, v621, math_max_ret);

        return;
    end;

    renderEnhanceBody(p616, p617, p618, v621, math_max_ret);
end;

function v1.StepSlotTab(p622: any, p623: number) -- Line: 2663
    -- upvalues: u2 (copy), pickForSlot (copy), GameAudio (copy)
    local v624 = u2[((table.find(u2, p622.state.slotFilter or "all") or 1) - 1 + p623) % #u2 + 1];

    if v624 == "all" then
        v624 = nil;
    end;

    p622.state.slotFilter = v624;
    p622.state.bagPage = 1;
    p622.state.filterPopoverOpen = false;
    local v625;

    if p622.state.pickedArtifact then
        v625 = p622.data.artifacts[p622.state.pickedArtifact];
    else
        v625 = nil;
    end;

    if v624 and (not v625 or v625.slot ~= v624) then
        p622.state.pickedArtifact = pickForSlot(p622, v624);
    end;

    p622.setTransition("pick");
    GameAudio.Play("TabSwitch");
    p622.render();
end;

function v1.Render(p626: userdata, p627: any, p628: number, p629: number) -- Line: 2681
    -- upvalues: renderSwitch (copy), renderSubTabBar (copy), renderEnhanceBody (copy), renderSalvageBody (copy), renderOverview (copy)
    if p627.subView == "artifact_switch" then
        renderSwitch(p626, p627, p628, p629);

        return;
    end;

    if p627.subView == "artifact_enhance" then
        local v630 = renderSubTabBar(p626, p627, p628, false);
        renderEnhanceBody(p626, p627, p628, v630, (math.max(120, p629 - v630)));

        return;
    end;

    if p627.subView ~= "artifact_salvage" then
        renderOverview(p626, p627, p628, p629);

        return;
    end;

    local v631 = renderSubTabBar(p626, p627, p628, true);
    renderSalvageBody(p626, p627, p628, v631, (math.max(120, p629 - v631)));
end;

return v1;