-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local PetUiKit = require(script_Parent.PetUiKit);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetStats = require(script_Parent.PetStats);
local u1 = {};
local WHITE = PetUiKit.WHITE;
local MUTED = PetUiKit.MUTED;
local DIM = PetUiKit.DIM;
local CARD_FILL = PetUiKit.CARD_FILL;
local WELL = PetUiKit.WELL;
local BAR = PetUiKit.BAR;
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local SHORT = PetUiKit.SHORT;
local UP = PetUiKit.UP;
local STAR = PetUiKit.STAR;
local Color3_fromRGB_ret = Color3.fromRGB(44, 98, 122);
local CAGE = PetBattleConfig.ITEMS.CAGE;
local u2 = {
    enemy_single = "1 enemy",
    enemy_all = "All enemies",
    ally_single = "1 ally",
    ally_all = "All allies",
    self = "Self"
};
local u3 = nil;
local u4 = nil;
local u5 = false;
local u6 = false;
local u7 = 0;
local u8 = false;
local u9 = 0;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = {};
local Label = PetUiKit.Label;
local Wrapped = PetUiKit.Wrapped;
local Box = PetUiKit.Box;
local Button = PetUiKit.Button;
local Solid = PetUiKit.Solid;
local Blank = PetUiKit.Blank;

local function send(p15: string, p16: any) -- Line: 83
    -- upvalues: u9 (ref), u3 (ref), GameAudio (copy)
    if os.clock() - u9 < 2.5 then
        return;
    end;

    local v17 = u3;

    if not v17 then
        return;
    end;

    u9 = os.clock();
    GameAudio.Play("Click");
    v17(p15, p16);
end;

local function commas(p18: number) -- Line: 92
    return string.format("%d", (math.floor(p18))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function textHeight(p19: string, p20: number, p21: number) -- Line: 98
    -- upvalues: TextService (copy)
    local Y = TextService:GetTextSize(p19, p20, Enum.Font.MontserratMedium, Vector2.new(math.max(10, p21), 10000)).Y;

    return math.ceil(Y) + 4;
end;

local function measure() -- Line: 103
    -- upvalues: u10 (ref)
    local AbsoluteSize = u10.AbsoluteSize;

    if AbsoluteSize.X < 2 or AbsoluteSize.Y < 2 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            AbsoluteSize = workspace_CurrentCamera.ViewportSize;
        end;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 42, AbsoluteSize.Y / 30);
    local math_round_ret = math.round(math_min_ret);
    local math_clamp_ret = math.clamp(math_round_ret, 12, 18);
    local v22 = {
        view = AbsoluteSize,
        narrow = AbsoluteSize.X < 760 and true or AbsoluteSize.Y < 460,
        text = math_clamp_ret,
        head = math_clamp_ret + 3
    };
    local math_round_ret2 = math.round(math_clamp_ret * 2.4);
    v22.button = math.clamp(math_round_ret2, 40, 48);
    local math_round_ret3 = math.round(math_clamp_ret * 2.8);
    v22.row = math.clamp(math_round_ret3, 44, 52);

    return v22;
end;

local function corner(p23: userdata, p24) -- Line: 120
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = p24;
    UICorner.Parent = p23;
end;

local u25 = nil;

local function sectionPet(p26: userdata, p27: any, p28: table, p29: number, p30: number, p31: number) -- Line: 132
    -- upvalues: PetBattleConfig (copy), Solid (copy), WELL (copy), BAR (copy), PetUiKit (copy), u14 (copy), Label (copy), MUTED (copy), WHITE (copy), STAR (copy), DIM (copy)
    local Pet = PetBattleConfig.GetPet(p27.id);
    local stats = p27.stats;
    local v32 = PetBattleConfig.ELEMENTS[Pet.element];
    local text = p28.text;
    local narrow = p28.narrow;
    local v33;

    if narrow then
        v33 = 64;
    else
        local v34 = math.min(p31 - 32, 192) / 32;
        local v35 = math.floor(v34) * 32;
        v33 = math.clamp(v35, 64, 192);
    end;

    local v36;

    if narrow then
        v36 = v33 + 32;
    else
        v36 = p31;
    end;

    local v37 = Solid(p26, "Stage", WELL);
    v37.Position = UDim2.fromOffset(p29, p30);
    v37.Size = UDim2.fromOffset(v36, v33 + 28);
    v37.ZIndex = 4;
    local UDim_new_ret = UDim.new(0, 6);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = v37;
    local v38;

    if v32 then
        v38 = v32.color;
    else
        v38 = BAR;
    end;

    local v39 = Solid(v37, "Glow", v38);
    v39.BackgroundTransparency = 0.55;
    v39.AnchorPoint = Vector2.new(0.5, 0.5);
    v39.Size = UDim2.fromOffset(math.round(v33 * 0.8), (math.round(v33 * 0.14)));
    v39.Position = UDim2.fromOffset(math.round(v36 / 2), (math.round(v33 * 0.9 + 12)));
    v39.ZIndex = 4;
    local UDim_new_ret2 = UDim.new(0.5, 0);
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim_new_ret2;
    UICorner2.Parent = v39;
    local v40, v41 = PetUiKit.PetSprite(v37, p27.id, v33);
    v40.Position = UDim2.fromOffset(math.round((v36 - v33) / 2), 12);

    if v41 then
        table.insert(u14, v41);
    end;

    if narrow then
        p29 = p29 + v36 + 14;
    end;

    if narrow then
        p31 = p31 - v36 - 14;
    end;

    local v42;

    if narrow then
        v42 = math.round((v33 + 28 - (text * 2 + 16)) / 2);
    else
        v42 = v33 + 28 + 10;
    end;

    local v43 = PetUiKit.PetIcon(p26, Pet.role, 16);

    if v43 then
        v43.Position = UDim2.fromOffset(p29, p30 + v42 + math.round((text + 6 - 16) / 2));
    end;

    local v44 = Label(p26, "Species", string.format("%s, %s", Pet.name, Pet.role), MUTED, text, true);
    v44.Position = UDim2.fromOffset(p29 + 22, p30 + v42);
    v44.Size = UDim2.fromOffset(p31 - 22, text + 6);
    local v45 = v42 + (text + 10);
    local v46 = PetUiKit.ElementChip(p26, Pet.element, text - 1);
    v46.Position = UDim2.fromOffset(p29, p30 + v45);
    local v47 = Label(p26, "Level", string.format("Lv %d", stats.level), WHITE, text);
    v47.Position = UDim2.fromOffset(p29 + v46.Size.X.Offset + 12, p30 + v45);
    v47.Size = UDim2.fromOffset(70, text + 6);
    local string_format_ret = string.format("R%d", stats.resonance);
    local v48;

    if stats.resonance > 0 then
        v48 = STAR;
    else
        v48 = DIM;
    end;

    local v49 = Label(p26, "Resonance", string_format_ret, v48, text);
    v49.Position = UDim2.fromOffset(p29 + v46.Size.X.Offset + 12 + 70, p30 + v45);
    v49.Size = UDim2.fromOffset(50, text + 6);

    if narrow then
        return v33 + 28 + 4;
    end;

    return v45 + text + 8;
end;

local function sectionGear(p50: userdata, p51: any, p52: table, p53: number, p54: number, p55: number) -- Line: 178
    -- upvalues: Label (copy), WHITE (copy), PetStats (copy), Box (copy), CARD_FILL (copy), PetUiKit (copy), DIM (copy), Wrapped (copy), STAR (copy), TextService (copy)
    local text = p52.text;
    local v56 = Label(p50, "GearTitle", "Gear", WHITE, p52.head);
    v56.Position = UDim2.fromOffset(p53, p54);
    v56.Size = UDim2.fromOffset(p55, p52.head + 6);
    local v57 = p52.head + 10;
    local math_floor_ret = math.floor((p55 - 24) / 4);
    local math_min_ret = math.min(76, math_floor_ret);
    local v58 = false;

    for i, v in ipairs(PetStats.SLOTS) do
        local v59 = p51.gear[v];
        local v60 = Box(p50, "Gear" .. v, CARD_FILL);
        v60.Position = UDim2.fromOffset(p53 + (i - 1) * (math_min_ret + 8), p54 + v57);
        v60.Size = UDim2.fromOffset(math_min_ret, math_min_ret);

        if v59 then
            local v61 = math.floor((math_min_ret - 22) / 16) * 16;
            local math_max_ret = math.max(32, v61);
            PetUiKit.ArtifactSprite(v60, v59, math_max_ret).Position = UDim2.fromOffset(math.round((math_min_ret - 3 - math_max_ret) / 2), 7);
            local v62 = Label(v60, "Level", "+" .. tostring(v59.level), WHITE, (math.max(10, text - 5)));
            v62.TextXAlignment = Enum.TextXAlignment.Right;
            v62.Position = UDim2.new(0, 0, 1, -(text - 5) - 12);
            v62.Size = UDim2.new(1, -11, 0, text - 3);
            v58 = true;
        else
            local v63 = Label(v60, "Empty", PetStats.SLOT_META[v].short, DIM, math.max(10, text - 4), true);
            v63.TextXAlignment = Enum.TextXAlignment.Center;
            v63.Size = UDim2.new(1, -3, 1, -3);
        end;
    end;

    local v64 = v57 + (math_min_ret + 10);
    local v65 = {};

    for _, v in ipairs(PetStats.SET_ORDER) do
        local v66 = p51.stats.setCounts[v] or 0;
        local v67 = PetStats.SETS[v];

        if v67 and v66 >= 2 then
            table.insert(v65, v67.name .. " " .. v67.twoPieceText);

            if v66 >= 4 then
                table.insert(v65, v67.name .. " " .. v67.fourPieceText);
            end;
        end;
    end;

    local v68;

    if #v65 > 0 then
        v68 = table.concat(v65, "\n");
    else
        v68 = v58 and "No set bonus yet: two artifacts from one set turn one on." or "No artifacts on this pet.";
    end;

    local v69 = text - 1;
    local v70;

    if #v65 > 0 then
        v70 = STAR;
    else
        v70 = DIM;
    end;

    local v71 = Wrapped(p50, "Sets", v68, v70, v69);
    local Y = TextService:GetTextSize(v68, v69, Enum.Font.MontserratMedium, Vector2.new(math.max(10, p55), 10000)).Y;
    local v72 = math.ceil(Y) + 4;
    v71.Position = UDim2.fromOffset(p53, p54 + v64);
    v71.Size = UDim2.fromOffset(p55, v72);

    return v64 + v72 + 6;
end;

local function sectionStats(p73: userdata, p74: any, p75: table, p76: number, p77: number, p78: number) -- Line: 229
    -- upvalues: PetBattleConfig (copy), Label (copy), WHITE (copy), PetStats (copy), Box (copy), CARD_FILL (copy), DIM (copy), MUTED (copy), PetUiKit (copy), commas (copy), UP (copy)
    local stats = p74.stats;
    local Pet = PetBattleConfig.GetPet(p74.id);
    local text = p75.text;
    local v79 = Label(p73, "StatsTitle", "Stats", WHITE, p75.head);
    v79.Position = UDim2.fromOffset(p76, p77);
    v79.Size = UDim2.fromOffset(p78, p75.head + 6);
    local v80 = p75.head + 10;
    local v81 = p78 >= 380 and 2 or 1;
    local v82 = text + 14;
    local math_ceil_ret = math.ceil(#PetStats.SHEET_ORDER / v81);
    local v83 = Box(p73, "Sheet", CARD_FILL);
    v83.Position = UDim2.fromOffset(p76, p77 + v80);
    v83.Size = UDim2.fromOffset(p78, math_ceil_ret * v82 + 16);
    local math_floor_ret = math.floor((p78 - 32 - (v81 - 1) * 16) / v81);
    local v84 = {
        hp = stats.baseHp,
        atk = stats.baseAtk,
        def = stats.baseDef,
        spd = stats.baseSpd
    };

    for i, v in ipairs(PetStats.SHEET_ORDER) do
        local v85 = (i - 1) // v81;
        local v86 = 16 + (i - 1) % v81 * (math_floor_ret + 16);
        local v87 = stats[v];
        local v88;

        if v84[v] == nil then
            local v89;

            if v == "critDmg" then
                v89 = v87 - 1;
            else
                v89 = v87;
            end;

            v88 = v89 < 0.0005;
        else
            v88 = false;
        end;

        local v90;

        if v == "elemDmg" then
            v90 = Pet.element .. " DMG";
        else
            v90 = PetStats.STAT_LABELS[v];
        end;

        local v91;

        if v88 then
            v91 = DIM;
        else
            v91 = MUTED;
        end;

        local v92 = Label(v83, "Name" .. i, v90, v91, text, true);
        local v93 = PetUiKit.PetIcon(v83, v, 16);

        if v93 then
            v93.Position = UDim2.fromOffset(v86, 8 + v85 * v82 + math.round((v82 - 16) / 2));
        end;

        v92.Position = UDim2.fromOffset(v86 + 22, 8 + v85 * v82);
        v92.Size = UDim2.fromOffset(math.round(math_floor_ret * 0.55) - 22, v82);
        local v94;

        if v84[v] then
            v94 = commas(v87);
        else
            v94 = PetStats.SheetText(stats, v);
        end;

        local v95 = v86 + math.round(math_floor_ret * 0.55);
        local v96 = math_floor_ret - math.round(math_floor_ret * 0.55);
        local v97;

        if v88 then
            v97 = DIM;
        else
            v97 = WHITE;
        end;

        local v98 = Label(v83, "Value" .. i, v94, v97, text);
        v98.TextXAlignment = Enum.TextXAlignment.Right;
        v98.Position = UDim2.fromOffset(v95, 8 + v85 * v82);
        v98.Size = UDim2.fromOffset(v96, v82);
        local v99 = not v84[v] and 0 or v87 - v84[v];

        if v99 >= 1 then
            local v100 = math.round(#v94 * text * 0.62) + 8;
            local v101 = Label(v83, "Bonus" .. i, "+" .. commas(v99), UP, text - 3, true);
            v101.TextXAlignment = Enum.TextXAlignment.Right;
            v101.Position = UDim2.fromOffset(v95, 8 + v85 * v82);
            v101.Size = UDim2.fromOffset(math.max(0, v96 - v100), v82);
        end;
    end;

    return v80 + math_ceil_ret * v82 + 16 + 6;
end;

local function sectionAbilities(p102: userdata, p103: any, p104: table, p105: number, p106: number, p107: number) -- Line: 277
    -- upvalues: PetBattleConfig (copy), Label (copy), WHITE (copy), u2 (copy), TextService (copy), Box (copy), CARD_FILL (copy), STAR (copy), MUTED (copy), Wrapped (copy)
    local Pet = PetBattleConfig.GetPet(p103.id);
    local text = p104.text;
    local head = p104.head;
    local v108 = Label(p102, "AbilitiesTitle", "Abilities", WHITE, head);
    v108.Position = UDim2.fromOffset(p105, p106);
    v108.Size = UDim2.fromOffset(p107, head + 6);
    local v109 = head + 10;

    local function cost(p110: any, p111: boolean) -- Line: 284
        -- upvalues: Pet (copy), u2 (ref)
        local v112;

        if p111 then
            v112 = string.format("%d Energy", Pet.maxEnergy);
        elseif (p110.spDelta or 0) > 0 then
            v112 = string.format("+%d SP", p110.spDelta);
        else
            v112 = (p110.spDelta or 0) >= 0 and "Free" or string.format("%d SP", -p110.spDelta);
        end;

        return v112 .. ", " .. (u2[p110.target] or p110.target);
    end;

    local v113 = {
        {
            tag = "Basic",
            name = Pet.basic.name,
            meta = cost(Pet.basic, false),
            body = Pet.basic.summary
        },
        {
            tag = "Skill",
            name = Pet.skill.name,
            meta = cost(Pet.skill, false),
            body = Pet.skill.summary
        },
        {
            tag = "Ultimate",
            name = Pet.ultimate.name,
            meta = cost(Pet.ultimate, true),
            body = Pet.ultimate.summary
        },
        {
            tag = "Talent",
            meta = "Always on",
            name = Pet.talentName,
            body = Pet.talentSummary
        }
    };
    local v114 = p107 - 32 - 3;
    local v115 = p107 < 420;

    for i, v in ipairs(v113) do
        local Y = TextService:GetTextSize(v.body, text - 1, Enum.Font.MontserratMedium, Vector2.new(math.max(10, v114), 10000)).Y;
        local v116 = math.ceil(Y) + 4;
        local v117 = head + 12 + 6 + (not v115 and 0 or text + 6) + v116 + 12;
        local v118 = Box(p102, "Ability" .. i, CARD_FILL);
        v118.Position = UDim2.fromOffset(p105, p106 + v109);
        v118.Size = UDim2.fromOffset(p107, v117);
        local math_round_ret = math.round(#v.tag * (text - 2) * 0.62 + 10);
        local v119 = Label(v118, "Tag", v.tag, STAR, text - 2);
        v119.Position = UDim2.fromOffset(16, 12);
        v119.Size = UDim2.fromOffset(math_round_ret, head + 2);
        local v120 = v115 and 0 or math.round(#v.meta * (text - 2) * 0.56 + 10);
        local v121 = Label(v118, "Name", v.name, WHITE, head);
        v121.Position = UDim2.fromOffset(math_round_ret + 16 + 6, 10);
        v121.Size = UDim2.fromOffset(v114 - math_round_ret - 6 - v120, head + 6);
        local v122 = head + 12 + 6;
        local v123 = Label(v118, "Meta", v.meta, MUTED, text - 2, true);

        if v115 then
            v123.Position = UDim2.fromOffset(16, v122);
            v123.Size = UDim2.fromOffset(v114, text + 4);
            v122 = v122 + (text + 6);
        else
            v123.TextXAlignment = Enum.TextXAlignment.Right;
            v123.Position = UDim2.fromOffset(v114 + 16 - v120, 12);
            v123.Size = UDim2.fromOffset(v120, head + 2);
        end;

        local v124 = Wrapped(v118, "Summary", v.body, MUTED, text - 1);
        v124.Position = UDim2.fromOffset(16, v122);
        v124.Size = UDim2.fromOffset(v114, v116);
        v109 = v109 + (v117 + 8);
    end;

    return v109;
end;

local function footerHeight(p125: table, p126: table, p127: number) -- Line: 336
    -- upvalues: u1 (copy), TextService (copy), u8 (ref)
    if p125.mode ~= "pet" then
        return 0;
    end;

    if p125.manages then
        local v128 = u1._leashHint(p125);

        return p126.button + ((not v128 or u8) and 0 or p126.text + 10);
    end;

    local Y = TextService:GetTextSize(u1._ownerLine(p125), p126.text, Enum.Font.MontserratMedium, Vector2.new(math.max(10, p127), 10000)).Y;

    return math.ceil(Y) + 4 + 4;
end;

function u1._ownerLine(p129: table) -- Line: 345
    return string.format("Only %s can take this pet out. Battle Pets change hands only by trading.", p129.ownerName or "the player who caged it");
end;

function u1._leashHint(p130: table) -- Line: 351
    local leash = p130.leash;

    if leash and not leash.already then
        return not leash.equipped and "Hold your Battle Leash in your Hand slot to leash this pet." or (leash.count >= leash.max and "Your Battle Leash is full. Cage a leashed pet to free a slot." or nil);
    end;

    return nil;
end;

local function renderFooter(p131: userdata, p132: table, p133: table, p134: number, p135: number) -- Line: 359
    -- upvalues: u1 (copy), Wrapped (copy), MUTED (copy), TextService (copy), u8 (ref), Solid (copy), WELL (copy), PetUiKit (copy), WHITE (copy), Button (copy), Primary (copy), Secondary (copy), PetBattleConfig (copy), u9 (ref), u3 (ref), GameAudio (copy), u25 (ref), Label (copy), DIM (copy), InventoryChrome (copy)
    local pet = p132.pet;

    if not p132.manages then
        local v136 = u1._ownerLine(p132);
        local v137 = Wrapped(p131, "Owner", v136, MUTED, p133.text);
        v137.Position = UDim2.fromOffset(0, p134);
        local UDim2_fromOffset = UDim2.fromOffset;
        local Y = TextService:GetTextSize(v136, p133.text, Enum.Font.MontserratMedium, Vector2.new(math.max(10, p135), 10000)).Y;
        v137.Size = UDim2_fromOffset(p135, math.ceil(Y) + 4);

        return;
    end;

    if not u8 then
        local leash = p132.leash;
        local v138 = u1._leashHint(p132);

        if v138 then
            local v139 = Label(p131, "Hint", v138, DIM, p133.text - 1, true);
            v139.Position = UDim2.fromOffset(0, p134);
            v139.Size = UDim2.fromOffset(p135, p133.text + 6);
            p134 = p134 + (p133.text + 10);
        end;

        local u140;

        if leash == nil then
            u140 = false;
        else
            u140 = not leash.already and v138 == nil;
        end;

        local v141;

        if leash and leash.already then
            v141 = "On your Battle Leash";
        elseif leash and leash.count >= leash.max then
            v141 = string.format("Battle Leash full (%d/%d)", leash.count, leash.max);
        else
            v141 = not leash and "Put on Battle Leash" or string.format("Put on Battle Leash (%d/%d)", leash.count, leash.max);
        end;

        local v142 = p135 < 520;
        local v143 = not v142 and 150 or math.floor((p135 - 16) / 3);
        local v144;

        if v142 then
            v144 = p135 - (v143 + 8) * 2;
        else
            v144 = math.min(320, p135 - (v143 + 8) * 2);
        end;

        local v145;

        if u140 then
            v145 = Primary;
        else
            v145 = InventoryChrome.ButtonColors.Disabled;
        end;

        local v146 = Button(p131, "Leash", v141, v145, p133.text - (v142 and 2 or 0));
        v146.Position = UDim2.fromOffset(0, p134);
        v146.Size = UDim2.fromOffset(v144, p133.button);
        v146.Activated:Connect(function() -- Line: 435
            -- upvalues: u140 (copy), u9 (ref), u3 (ref), GameAudio (ref)
            if u140 then
                if os.clock() - u9 < 2.5 then
                    return;
                end;

                local v147 = u3;

                if not v147 then
                    return;
                end;

                u9 = os.clock();
                GameAudio.Play("Click");
                v147("CageLeash", nil);
            end;
        end);
        local v148 = Button(p131, "TakeOut", "Take out", Secondary, p133.text - (v142 and 1 or 0));
        v148.Position = UDim2.fromOffset(p135 - v143 * 2 - 8, p134);
        v148.Size = UDim2.fromOffset(v143, p133.button);
        v148.Activated:Connect(function() -- Line: 441
            -- upvalues: u9 (ref), u3 (ref), GameAudio (ref)
            if os.clock() - u9 < 2.5 then
                return;
            end;

            local v149 = u3;

            if not v149 then
                return;
            end;

            u9 = os.clock();
            GameAudio.Play("Click");
            v149("CageTakeOut", nil);
        end);
        local v150 = Button(p131, "Rename", "Rename", Secondary, p133.text - (v142 and 1 or 0));
        v150.Position = UDim2.fromOffset(p135 - v143, p134);
        v150.Size = UDim2.fromOffset(v143, p133.button);
        v150.Activated:Connect(function() -- Line: 445
            -- upvalues: u8 (ref), u25 (ref)
            u8 = true;
            u25();
        end);

        return;
    end;

    local v151 = Solid(p131, "NameWell", WELL);
    v151.Position = UDim2.fromOffset(0, p134);
    v151.Size = UDim2.fromOffset(p135 - 220, p133.button);
    v151.ZIndex = 5;
    local UDim_new_ret = UDim.new(0, 4);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim_new_ret;
    UICorner.Parent = v151;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "NameBox";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = PetUiKit.FONT;
    TextBox.PlaceholderText = "New name";
    TextBox.Text = pet.name;
    TextBox.TextColor3 = WHITE;
    TextBox.TextSize = p133.head;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Position = UDim2.fromOffset(12, 0);
    TextBox.Size = UDim2.new(1, -24, 1, 0);
    TextBox.ZIndex = 6;
    TextBox.Parent = v151;
    local v152 = Button(p131, "Save", "Save", Primary, p133.text);
    v152.Position = UDim2.fromOffset(p135 - 212, p134);
    v152.Size = UDim2.fromOffset(100, p133.button);
    local v153 = Button(p131, "Cancel", "Cancel", Secondary, p133.text);
    v153.Position = UDim2.fromOffset(p135 - 104, p134);
    v153.Size = UDim2.fromOffset(104, p133.button);
    local u154 = false;
    v152.Activated:Connect(function() -- Line: 395, Name: commit
        -- upvalues: u154 (ref), u8 (ref), TextBox (copy), pet (copy), PetBattleConfig (ref), u9 (ref), u3 (ref), GameAudio (ref), u25 (ref)
        if u154 then
            return;
        end;

        u154 = true;
        u8 = false;
        local Text = TextBox.Text;

        if Text:find("%S") and Text ~= pet.name then
            local v155 = Text:sub(1, PetBattleConfig.MAX_CAGE_NAME);
            local v156 = os.clock() - u9 >= 2.5 and u3;

            if v156 then
                u9 = os.clock();
                GameAudio.Play("Click");
                v156("CageRename", v155);
            end;
        end;

        u25();
    end);
    TextBox.FocusLost:Connect(function(p157) -- Line: 406
        -- upvalues: u154 (ref), u8 (ref), TextBox (copy), pet (copy), PetBattleConfig (ref), u9 (ref), u3 (ref), GameAudio (ref), u25 (ref)
        if p157 then
            if u154 then
                return;
            end;

            u154 = true;
            u8 = false;
            local Text = TextBox.Text;

            if Text:find("%S") and Text ~= pet.name then
                local v158 = Text:sub(1, PetBattleConfig.MAX_CAGE_NAME);
                local v159 = os.clock() - u9 >= 2.5 and u3;

                if v159 then
                    u9 = os.clock();
                    GameAudio.Play("Click");
                    v159("CageRename", v158);
                end;
            end;

            u25();
        end;
    end);
    v153.Activated:Connect(function() -- Line: 407
        -- upvalues: u154 (ref), u8 (ref), u25 (ref)
        u154 = true;
        u8 = false;
        u25();
    end);
    task.defer(function() -- Line: 412
        -- upvalues: TextBox (copy)
        if TextBox.Parent then
            TextBox:CaptureFocus();
        end;
    end);
end;

local function renderEmpty(p160: userdata, p161: table, p162: table, p163: number) -- Line: 452
    -- upvalues: TextService (copy), Wrapped (copy), WHITE (copy), PetBattleConfig (copy), Box (copy), Color3_fromRGB_ret (copy), CARD_FILL (copy), PetUiKit (copy), u14 (copy), Label (copy), MUTED (copy), STAR (copy), u9 (ref), u3 (ref), GameAudio (copy)
    local text = p162.text;
    local v164 = p161.canBuild and (p161.picker and #p161.picker > 0 and "Put one of your Battle Pets in here to show it off. Only you can take it back out, and it keeps its level and gear." or "You have no Battle Pets in your backpack. Battle Pets are pet items such as Dragon Hand, Pet Rock and Butterfly Leash.") or "This Battle Pet Cage is empty.";
    local Y = TextService:GetTextSize(v164, text, Enum.Font.MontserratMedium, Vector2.new(math.max(10, p163), 10000)).Y;
    local v165 = math.ceil(Y) + 4;
    Wrapped(p160, "Intro", v164, WHITE, text).Size = UDim2.fromOffset(p163, v165);
    local v166 = v165 + 12;
    local picker = p161.picker;

    if not (p161.canBuild and (picker and #picker ~= 0)) then
        return v166;
    end;

    local math_floor_ret = math.floor((p163 + 10) / 230);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor((p163 - (math_max_ret - 1) * 10) / math_max_ret);
    local v167 = p162.row + 24;

    for i, v in ipairs(picker) do
        local Pet = PetBattleConfig.GetPet(v.id);
        local v168;

        if v.worn then
            v168 = Color3_fromRGB_ret;
        else
            v168 = CARD_FILL;
        end;

        local v169 = Box(p160, "Pick" .. v.id, v168, true);
        v169.Position = UDim2.fromOffset((i - 1) % math_max_ret * (math_floor_ret2 + 10), v166 + (i - 1) // math_max_ret * (v167 + 10));
        v169.Size = UDim2.fromOffset(math_floor_ret2, v167);
        local v170 = v167 - 26;
        local v171, v172 = PetUiKit.PetSprite(v169, v.id, v170);
        v171.Position = UDim2.fromOffset(12, 10);

        if v172 then
            table.insert(u14, v172);
        end;

        local v173 = v170 + 12 + 10;
        local v174;

        if v.worn then
            v174 = MUTED;
        else
            v174 = WHITE;
        end;

        local v175 = Label(v169, "Name", v.name, v174, text);
        v175.Position = UDim2.fromOffset(v173, 10);
        v175.Size = UDim2.new(1, -v173 - 14, 0, text + 6);
        local v176 = PetUiKit.ElementChip(v169, not Pet and "Fire" or Pet.element, text - 3);
        v176.Position = UDim2.fromOffset(v173, text + 14 + 4);
        local v177 = v.worn and "Held" or (v.onLeash and "On Leash" or string.format("Lv %d", v.level));
        local v178;

        if v.onLeash then
            v178 = STAR;
        else
            v178 = MUTED;
        end;

        local v179 = Label(v169, "Tag", v177, v178, text - 2, true);
        v179.Position = UDim2.fromOffset(v173 + v176.Size.X.Offset + 8, text + 14 + 4);
        v179.Size = UDim2.new(1, -(v173 + v176.Size.X.Offset + 8) - 14, 0, text + 2);
        v169.Activated:Connect(function() -- Line: 486
            -- upvalues: v (copy), u9 (ref), u3 (ref), GameAudio (ref)
            local id = v.id;

            if os.clock() - u9 < 2.5 then
                return;
            end;

            local v180 = u3;

            if not v180 then
                return;
            end;

            u9 = os.clock();
            GameAudio.Play("Click");
            v180("CagePut", id);
        end);
    end;

    return v166 + math.ceil(#picker / math_max_ret) * (v167 + 10);
end;

local function scroller(p181: userdata) -- Line: 495
    -- upvalues: BAR (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Body";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = BAR;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ZIndex = 4;
    ScrollingFrame.Parent = p181;

    return ScrollingFrame;
end;

u25 = function() -- Line: 508
    -- upvalues: u13 (ref), u12 (ref), u4 (ref), u10 (ref), u14 (copy), measure (copy), PetUiKit (copy), CAGE (copy), Label (copy), WHITE (copy), Button (copy), Secondary (copy), u1 (copy), UP (copy), SHORT (copy), DIM (copy), TextService (copy), Wrapped (copy), BAR (copy), sectionPet (copy), sectionStats (copy), sectionAbilities (copy), sectionGear (copy), renderEmpty (copy), footerHeight (copy), renderFooter (copy), DialogMotion (copy)
    local v182 = u13;
    local u183 = u12;
    local v184 = u4;

    if not (v182 and (u183 and (u10 and v184))) then
        return;
    end;

    local Body = v182:FindFirstChild("Body");
    local v185;

    if Body then
        v185 = Body.CanvasPosition;
    else
        v185 = Vector2.zero;
    end;

    v182:ClearAllChildren();
    table.clear(u14);
    local v186 = measure();
    local v187 = v186.narrow and 4 or 24;
    local u188;

    if v186.narrow then
        u188 = v186.view.X - v187 * 2;
    else
        u188 = math.min(v186.view.X - v187 * 2, 940);
    end;

    local v189 = v186.view.Y - v187 * 2;
    local v190 = v186.narrow and 8 or 16;
    local v191 = u188 - 17 - v190 * 2;
    local v192 = v191 - 10;
    local row = v186.row;
    PetUiKit.Icon(v182, CAGE, row - 10).Position = UDim2.fromOffset(0, 5);
    local pet = v184.pet;
    local v193 = Label(v182, "Title", not pet and "Battle Pet Cage" or pet.name, WHITE, v186.head + 6);
    v193.Position = UDim2.fromOffset(row + 2, 0);
    v193.Size = UDim2.fromOffset(v191 - row * 2 - 12, row);
    local v194 = Button(v182, "Close", "X", Secondary, v186.head + 4);
    v194.Position = UDim2.fromOffset(v191 - row, 0);
    v194.Size = UDim2.fromOffset(row, row);
    v194.Activated:Connect(function() -- Line: 534
        -- upvalues: u1 (ref)
        u1.Close();
    end);
    local v195 = row + 8;
    local v196 = {};

    if v184.note then
        local v197 = {
            text = v184.note.text
        };
        local v198;

        if v184.note.ok then
            v198 = UP;
        else
            v198 = SHORT;
        end;

        v197.color = v198;
        table.insert(v196, v197);
    end;

    if pet and not v184.ownerHere then
        table.insert(v196, {
            text = not v184.ownerName and "The owner isn\'t in this server, so these are the species\' base stats." or v184.ownerName .. " isn\'t in this server, so these are the species\' base stats.",
            color = DIM
        });
    end;

    for i, v in ipairs(v196) do
        local Y = TextService:GetTextSize(v.text, v186.text, Enum.Font.MontserratMedium, Vector2.new(math.max(10, v191), 10000)).Y;
        local v199 = math.ceil(Y) + 4;
        local v200 = Wrapped(v182, "Note" .. i, v.text, v.color, v186.text);
        v200.Position = UDim2.fromOffset(0, v195);
        v200.Size = UDim2.fromOffset(v191, v199);
        v195 = v195 + (v199 + 6);
    end;

    local v201 = v195 + 4;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Body";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = BAR;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ZIndex = 4;
    ScrollingFrame.Parent = v182;
    local v202;

    if v184.mode == "pet" and pet then
        if v186.narrow or v192 < 640 then
            local v203 = 0;
            local v204 = v203 + (sectionPet(ScrollingFrame, pet, v186, 0, v203, v192) + 12);
            local v205 = v204 + (sectionStats(ScrollingFrame, pet, v186, 0, v204, v192) + 6);
            local v206 = v205 + (sectionAbilities(ScrollingFrame, pet, v186, 0, v205, v192) + 6);
            v202 = v206 + sectionGear(ScrollingFrame, pet, v186, 0, v206, v192);
        else
            local math_round_ret = math.round(v192 * 0.34);
            local math_clamp_ret = math.clamp(math_round_ret, 220, 300);
            local v207 = math_clamp_ret + 18;
            local v208 = v192 - v207;
            local v209 = sectionPet(ScrollingFrame, pet, v186, 0, 0, math_clamp_ret) + 14;
            local v210 = v209 + sectionGear(ScrollingFrame, pet, v186, 0, v209, math_clamp_ret);
            local v211 = sectionStats(ScrollingFrame, pet, v186, v207, 0, v208) + 6;
            local v212 = v211 + sectionAbilities(ScrollingFrame, pet, v186, v207, v211, v208);
            v202 = math.max(v210, v212);
        end;
    else
        v202 = renderEmpty(ScrollingFrame, v184, v186, v192);
    end;

    local v213 = footerHeight(v184, v186, v191);
    local math_min_ret = math.min(v189, v201 + v202 + (v213 <= 0 and 0 or v213 + 14) + 18 + v190 * 2);
    local v214 = math_min_ret - 18 - v190 * 2;
    local v215 = v214 - v201 - (v213 <= 0 and 0 or v213 + 14);
    ScrollingFrame.Position = UDim2.fromOffset(0, v201);
    ScrollingFrame.Size = UDim2.fromOffset(v191, v215);
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v202);
    local Vector2_new = Vector2.new;
    local Y = v185.Y;
    local math_max_ret = math.max(0, v202 - v215);
    ScrollingFrame.CanvasPosition = Vector2_new(0, (math.min(Y, math_max_ret)));

    if v213 > 0 then
        renderFooter(v182, v184, v186, v214 - v213, v191);
    end;

    if not DialogMotion.DeferLayout(u183, function() -- Line: 589, Name: fit
        -- upvalues: u183 (copy), u188 (copy), math_min_ret (copy)
        u183.Size = UDim2.fromOffset(u188, math_min_ret);
    end) then
        u183.Size = UDim2.fromOffset(u188, math_min_ret);
    end;

    v182.Position = UDim2.fromOffset(v190 + 7, v190 + 8);
    v182.Size = UDim2.fromOffset(v191, v214);
end;

local function ensureGui() -- Line: 597
    -- upvalues: u10 (ref), Players (copy), Solid (copy), PetUiKit (copy), u11 (ref), GameConsole (copy), u12 (ref), Blank (copy), u13 (ref), u5 (ref), DialogMotion (copy), u25 (ref), UserInputService (copy), u1 (copy), u6 (ref), RunService (copy), u14 (copy)
    if u10 then
        return;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PetCageGui";
    ScreenGui.DisplayOrder = 41;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = PlayerGui;
    u10 = ScreenGui;
    local v216 = Solid(ScreenGui, "Shade", PetUiKit.SHADE);
    v216.BackgroundTransparency = 0.5;
    v216.Size = UDim2.fromScale(1, 1);
    v216.Active = true;
    v216.ClipsDescendants = false;
    u11 = v216;
    local u217 = GameConsole.Box("ImageLabel", v216, "Panel", PetUiKit.FILL, 0);
    u217.AnchorPoint = Vector2.new(0.5, 0.5);
    u217.Position = UDim2.fromScale(0.5, 0.5);
    u217.Active = true;
    u217.Visible = false;
    u12 = u217;
    local v218 = Blank(u217, "Content");
    v218.ZIndex = 2;
    u13 = v218;
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 626
        -- upvalues: u5 (ref), DialogMotion (ref), u217 (copy), u25 (ref)
        if u5 and not DialogMotion.DeferLayout(u217, u25) then
            u25();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p219, p220) -- Line: 631
        -- upvalues: u5 (ref), UserInputService (ref), u1 (ref)
        if not u5 then
            return;
        end;

        if p219.KeyCode == Enum.KeyCode.Escape or p219.KeyCode == Enum.KeyCode.ButtonB then
            if p220 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            u1.Close();
        end;
    end);
    PlayerGui:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 639
        -- upvalues: u5 (ref), PlayerGui (copy), u6 (ref)
        if u5 and PlayerGui:GetAttribute("DialogOpen") ~= true then
            u6 = true;
            PlayerGui:SetAttribute("DialogOpen", true);
        end;
    end);
    RunService.RenderStepped:Connect(function() -- Line: 645
        -- upvalues: u5 (ref), u14 (ref), PetUiKit (ref)
        if u5 and #u14 > 0 then
            PetUiKit.AnimatePets(u14);
        end;
    end);
end;

function u1.Bind(p221: function) -- Line: 650
    -- upvalues: u3 (ref)
    u3 = p221;
end;

function u1.Show(p222: table) -- Line: 655
    -- upvalues: ensureGui (copy), u4 (ref), u8 (ref), u9 (ref), u10 (ref), u11 (ref), u12 (ref), u5 (ref), u7 (ref), u6 (ref), GameAudio (copy), DialogMotion (copy), u25 (ref)
    ensureGui();
    local v223;

    if u4 == nil or (p222.pet == nil or u4.pet == nil) then
        v223 = false;
    else
        v223 = u4.pet.id == p222.pet.id;
    end;

    if not v223 then
        u8 = false;
    end;

    u4 = p222;
    u9 = 0;
    local v224 = u10;
    local v225 = u11;
    local v226 = u12;
    local v227 = u5;
    u5 = true;
    u7 = u7 + 1;
    v224.Enabled = true;
    v225.Visible = true;
    local Parent = v224.Parent;

    if not v227 then
        if Parent:GetAttribute("DialogOpen") ~= true then
            u6 = true;
            Parent:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
    end;

    local v228 = not v227 and DialogMotion.IsAnimating(v226);
    u25();

    if not v227 then
        local Open = DialogMotion.Open;
        local v229 = {
            shadeAlpha = 0.5,
            shade = v225
        };
        local v230;

        if v228 then
            v230 = u25;
        else
            v230 = nil;
        end;

        v229.onDone = v230;
        Open(v226, v229);
    end;
end;

function u1.Close(p231: boolean?) -- Line: 690
    -- upvalues: u5 (ref), u8 (ref), u4 (ref), u10 (ref), GuiService (copy), u6 (ref), u7 (ref), u12 (ref), u11 (ref), DialogMotion (copy), GameAudio (copy), u3 (ref)
    if not u5 then
        return;
    end;

    u5 = false;
    u8 = false;
    u4 = nil;
    local u232 = u10;

    if u232 then
        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u232) then
            GuiService.SelectedObject = nil;
        end;

        local Parent = u232.Parent;

        if u6 and Parent:GetAttribute("DialogVisible") ~= true then
            Parent:SetAttribute("DialogOpen", nil);
        end;

        u7 = u7 + 1;
        local u233 = u7;

        local function finish() -- Line: 702
            -- upvalues: u7 (ref), u233 (copy), u5 (ref), u232 (copy)
            if u7 ~= u233 or u5 then
                return;
            end;

            u232.Enabled = false;
        end;

        local v234 = u12;
        local v235 = u11;

        if v234 then
            DialogMotion.Close(v234, {
                shade = v235
            }, finish);
        elseif u7 == u233 and not u5 then
            u232.Enabled = false;
        end;
    end;

    u6 = false;
    GameAudio.Play("DialogClose");
    local v236 = u3;

    if v236 and not p231 then
        v236("CageClose");
    end;
end;

function u1.IsOpen() -- Line: 720
    -- upvalues: u5 (ref)
    return u5;
end;

return u1;