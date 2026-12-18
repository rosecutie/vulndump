-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local PetUiKit = require(script_Parent.PetUiKit);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetMenuArtifacts = require(script_Parent.PetMenuArtifacts);
local PetMenuCharms = require(script_Parent.PetMenuCharms);
local PetMenuDetails = require(script_Parent.PetMenuDetails);
local PetMenuProgression = require(script_Parent.PetMenuProgression);
local PetStats = require(script_Parent.PetStats);
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local MATS = PetMenuTheme.MATS;
local u1 = { {
        key = "details",
        label = "Details",
        headerTitle = "Pet Details",
        shortLabel = "Details",
        ix = 0,
        iy = 0
    }, {
        key = "charm",
        label = "Charm",
        headerTitle = "Starlight Charm",
        shortLabel = "Charm",
        ix = 0,
        iy = 0,
        v3Key = "charm"
    }, {
        key = "traces",
        label = "Traces",
        headerTitle = "Traces",
        shortLabel = "Traces",
        ix = 1,
        iy = 0
    }, {
        key = "artifacts",
        label = "Artifacts",
        headerTitle = "Artifacts",
        shortLabel = "Artifacts",
        ix = 2,
        iy = 0
    }, {
        key = "resonance",
        label = "Resonance",
        headerTitle = "Resonance",
        shortLabel = "Reson.",
        ix = 3,
        iy = 0
    } };
local u2 = {};
local u3 = {};

for _, v in ipairs(u1) do
    u2[v.key] = v;
end;

local u4 = {
    none = "",
    artifact_switch = "Artifact Switch",
    artifact_enhance = "Artifact Enhance",
    artifact_salvage = "Artifact Salvage",
    charm_switch = "Switch Charm",
    charm_enhance = "Enhance Charm"
};
local u5 = {
    Enum.KeyCode.Q,
    Enum.KeyCode.E,
    Enum.KeyCode.Tab,
    Enum.KeyCode.A,
    Enum.KeyCode.D,
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
    Enum.KeyCode.Five,
    Enum.KeyCode.ButtonL1,
    Enum.KeyCode.ButtonR1,
    Enum.KeyCode.ButtonL2,
    Enum.KeyCode.ButtonR2
};
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = "details";
local u10 = "none";
local u11 = {};
local u12 = {};
local u13 = nil;
local u14 = nil;
local u15 = {
    detailsTab = "stats",
    detailsLevelDrawer = false,
    showAllStatsModal = false,
    renaming = false,
    claimPending = false,
    selectedTrace = "skill",
    traceDrawerOpen = false,
    showTraceTerms = false,
    selectedRank = nil,
    resDrawerOpen = false,
    slotFilter = nil,
    setFilter = nil,
    statFilter = nil,
    filterPopoverOpen = false,
    sortKey = "rarity",
    bagPage = 1,
    pickedArtifact = nil,
    artifactInspectOpen = false,
    pickedCharm = nil,
    charmRoleFilter = nil,
    charmSortKey = "rarity",
    charmEnhanceTab = "level",
    charmInspectOpen = false,
    lastBar = nil
};
local u16 = false;
local u17 = false;
local u18 = 0;
local u19 = false;
local u20 = 0;
local u21 = nil;
local u22 = false;
local u23 = {};
local u24 = {};
local u25 = nil;
local u26 = nil;
local u27 = nil;
local u28 = nil;
local u29 = nil;
local u30 = nil;
local u31 = nil;
local u32 = nil;
local u33 = false;
local u34 = {};
local u35 = {};
local u36 = nil;

local function send(p37: string, p38: any, p39: any) -- Line: 142
    -- upvalues: u6 (ref)
    local v40 = u6;

    if v40 then
        v40(p37, p38, p39);
    end;
end;

local function hoverTick() -- Line: 147
    -- upvalues: u19 (ref), u20 (ref), GameAudio (copy)
    if u19 or os.clock() - u20 < 0.06 then
        return;
    end;

    u20 = os.clock();
    GameAudio.Play("Hover");
end;

local function confirmTap(u41: string) -- Line: 153
    -- upvalues: u23 (copy), u16 (ref), u36 (ref)
    local v42 = u23[u41];

    if v42 and os.clock() - v42 <= 4 then
        u23[u41] = nil;

        return true;
    end;

    local os_clock_ret = os.clock();
    u23[u41] = os_clock_ret;
    task.delay(4.05, function() -- Line: 161
        -- upvalues: u23 (ref), u41 (copy), os_clock_ret (copy), u16 (ref), u36 (ref)
        if u23[u41] == os_clock_ret and u16 then
            u36();
        end;
    end);

    return false;
end;

local function isArmed(p43: string) -- Line: 167
    -- upvalues: u23 (copy)
    local v44 = u23[p43];
    local v45;

    if v44 == nil then
        v45 = false;
    else
        v45 = os.clock() - v44 <= 4;
    end;

    return v45;
end;

local function openTrials() -- Line: 172
    -- upvalues: ReplicatedStorage (copy), u3 (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("ChatCommand");
    end;

    if Events and Events:IsA("RemoteEvent") then
        Events:FireServer("/trials");
    end;

    u3.Close();
end;

local function clearTransientOverlays(p46) -- Line: 181
    -- upvalues: u15 (copy)
    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.renaming = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;

    if p46 ~= "details" then
        u15.detailsLevelDrawer = false;
    end;

    if p46 ~= "traces" then
        u15.traceDrawerOpen = false;
    end;

    if p46 ~= "resonance" then
        u15.resDrawerOpen = false;
    end;
end;

local function goSectionInternal(p47: any, p48: any, p49: boolean?) -- Line: 198
    -- upvalues: u15 (copy), u9 (ref), u10 (ref), u36 (ref), u11 (copy), u13 (ref), u12 (copy), GameAudio (copy), u14 (ref)
    local v50 = p48 or "none";
    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.renaming = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;

    if p47 ~= "details" then
        u15.detailsLevelDrawer = false;
    end;

    if p47 ~= "traces" then
        u15.traceDrawerOpen = false;
    end;

    if p47 ~= "resonance" then
        u15.resDrawerOpen = false;
    end;

    if p47 == u9 and v50 == u10 then
        u36();

        return;
    end;

    if p47 ~= u9 then
        if not p49 then
            table.insert(u11, u9);

            if #u11 > 12 then
                table.remove(u11, 1);
            end;
        end;

        u13 = u9;
        u9 = p47;
    end;

    table.clear(u12);

    if v50 ~= "none" then
        table.insert(u12, "none");
    end;

    u10 = v50;
    GameAudio.Play("TabSwitch");
    u14 = v50 == "none" and "section" or "subview";
    u36();
end;

local function goSection(p51, p52) -- Line: 223
    -- upvalues: goSectionInternal (copy)
    goSectionInternal(p51, p52, false);
end;

local function isArtifactManageSibling(p53) -- Line: 227
    return p53 == "artifact_enhance" and true or p53 == "artifact_salvage";
end;

local function openSubView(p54) -- Line: 231
    -- upvalues: u15 (copy), u10 (ref), u12 (copy), GameAudio (copy), u14 (ref), u36 (ref)
    u15.filterPopoverOpen = false;

    if p54 == u10 then
        return;
    end;

    if p54 == "none" then
        table.clear(u12);
    elseif p54 == "artifact_switch" or p54 == "charm_switch" then
        table.clear(u12);
        table.insert(u12, "none");
    else
        local v55 = u10;

        if not ((v55 == "artifact_enhance" or v55 == "artifact_salvage") and (p54 == "artifact_enhance" or p54 == "artifact_salvage")) then
            table.insert(u12, u10);

            if #u12 > 6 then
                table.remove(u12, 1);
            end;
        end;
    end;

    u10 = p54;
    GameAudio.Play("TabSwitch");
    u14 = "subview";
    u36();
end;

local function goBack() -- Line: 249
    -- upvalues: u10 (ref), u15 (copy), u12 (copy), GameAudio (copy), u14 (ref), u36 (ref), u11 (copy), u9 (ref), u13 (ref), u3 (copy)
    if u10 ~= "none" then
        u15.filterPopoverOpen = false;
        u15.artifactInspectOpen = false;
        u15.charmInspectOpen = false;
        u10 = table.remove(u12) or "none";
        GameAudio.Play("TabSwitch");
        u14 = "subview";
        u36();

        return;
    end;

    local table_remove_ret = table.remove(u11);

    if not table_remove_ret then
        u3.Close();

        return;
    end;

    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.renaming = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;

    if table_remove_ret ~= "details" then
        u15.detailsLevelDrawer = false;
    end;

    if table_remove_ret ~= "traces" then
        u15.traceDrawerOpen = false;
    end;

    if table_remove_ret ~= "resonance" then
        u15.resDrawerOpen = false;
    end;

    if table_remove_ret == u9 and u10 == "none" then
        u36();

        return;
    end;

    if table_remove_ret ~= u9 then
        u13 = u9;
        u9 = table_remove_ret;
    end;

    table.clear(u12);
    u10 = "none";
    GameAudio.Play("TabSwitch");
    u14 = "section";
    u36();
end;

local function stepSection(p56: number) -- Line: 269
    -- upvalues: u1 (copy), u9 (ref), goSectionInternal (copy)
    local v57 = 1;

    for i, v in ipairs(u1) do
        if v.key == u9 then
            v57 = i;
            break;
        end;
    end;

    goSectionInternal(u1[(v57 - 1 + p56) % #u1 + 1].key, "none", false);
end;

local function selectPet(p58: number) -- Line: 281
    -- upvalues: u8 (ref), GameAudio (copy), u15 (copy), u14 (ref), u36 (ref)
    if u8 == p58 then
        return;
    end;

    GameAudio.Play("TabSwitch");
    u8 = p58;
    u15.pickedArtifact = nil;
    u15.pickedCharm = nil;
    u15.selectedRank = nil;
    u15.renaming = false;
    u15.detailsLevelDrawer = false;
    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;
    u15.traceDrawerOpen = false;
    u15.resDrawerOpen = false;
    u14 = "pet";
    u36();
end;

local function stepPet(p59: number) -- Line: 300
    -- upvalues: u7 (ref), u8 (ref), GameAudio (copy), u15 (copy), u14 (ref), u36 (ref)
    local v60 = u7;

    if not v60 or #v60.ownedBattleIds < 2 then
        return;
    end;

    local v61 = table.find(v60.ownedBattleIds, u8) or 1;
    local v62 = v60.ownedBattleIds[(v61 - 1 + p59) % #v60.ownedBattleIds + 1];

    if u8 == v62 then
        return;
    end;

    GameAudio.Play("TabSwitch");
    u8 = v62;
    u15.pickedArtifact = nil;
    u15.pickedCharm = nil;
    u15.selectedRank = nil;
    u15.renaming = false;
    u15.detailsLevelDrawer = false;
    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;
    u15.traceDrawerOpen = false;
    u15.resDrawerOpen = false;
    u14 = "pet";
    u36();
end;

local function onEscapeOrB() -- Line: 307
    -- upvalues: u15 (copy), PetMenuTheme (copy), u36 (ref), u26 (ref), u9 (ref), goBack (copy)
    if u15.renaming then
        PetMenuTheme.PlayClick();
        u15.renaming = false;
        u36();

        return;
    end;

    if u15.showAllStatsModal then
        PetMenuTheme.PlayClick();
        u15.showAllStatsModal = false;
        u36();

        return;
    end;

    if u15.filterPopoverOpen then
        PetMenuTheme.PlayClick();
        u15.filterPopoverOpen = false;
        u36();

        return;
    end;

    if u15.detailsLevelDrawer then
        PetMenuTheme.PlayClick();
        u15.detailsLevelDrawer = false;
        u36();

        return;
    end;

    if u15.artifactInspectOpen then
        PetMenuTheme.PlayClick();
        u15.artifactInspectOpen = false;
        u36();

        return;
    end;

    if u15.charmInspectOpen then
        PetMenuTheme.PlayClick();
        u15.charmInspectOpen = false;
        u36();

        return;
    end;

    local v63;

    if u26 == nil then
        v63 = false;
    else
        v63 = PetMenuTheme.Measure(u26).compact;
    end;

    if v63 and (u9 == "traces" and u15.traceDrawerOpen) then
        PetMenuTheme.PlayClick();
        u15.traceDrawerOpen = false;
        u36();

        return;
    end;

    if not (v63 and (u9 == "resonance" and u15.resDrawerOpen)) then
        goBack();

        return;
    end;

    PetMenuTheme.PlayClick();
    u15.resDrawerOpen = false;
    u36();
end;

local u64 = PetMenuTheme.PANEL_EDGE + 4;
local u65 = PetMenuTheme.PANEL_EDGE + PetMenuTheme.PANEL_SHADOW + 4;

local function makeSectionIcon(p66: userdata, p67: table, p68: number, p69: number) -- Line: 370
    -- upvalues: PetMenuTheme (copy)
    if p67.v3Key then
        return PetMenuTheme.V3Icon(p66, p67.v3Key, p68, p69);
    end;

    return PetMenuTheme.UiIcon(p66, p67.ix, p67.iy, p68, p69);
end;

local function pixelSquare(p70: userdata, p71: string, p72, p73: number, p74: number, p75: number) -- Line: 379
    -- upvalues: PetMenuTheme (copy)
    local v76 = PetMenuTheme.Solid(p70, p71, p72, 0, p75);
    v76.Size = UDim2.fromOffset(p73, p73);
    v76.BorderMode = Enum.BorderMode.Inset;
    v76.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
    v76.BorderSizePixel = p74;

    return v76;
end;

local function tinySlot(p77: userdata, p78: string, p79: number, p80: number) -- Line: 389
    -- upvalues: PetMenuTheme (copy)
    local v81 = PetMenuTheme.Slot(p77, p78, PetMenuTheme.SLOT_TINT, p80);
    v81.Size = UDim2.fromOffset(p79, p79);
    local Skin = v81:FindFirstChild("Skin");

    if Skin and Skin:IsA("ImageLabel") then
        Skin.SliceScale = 1;
    end;

    return v81;
end;

local function navKey(p82: userdata, u83: table, p84: boolean, p85: boolean) -- Line: 400
    -- upvalues: PetMenuTheme (copy), hoverTick (copy), goSectionInternal (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Section_" .. u83.key;
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.ZIndex = 8;
    TextButton.Parent = p82;
    local Chrome = PetMenuTheme.Chrome;
    local v86 = {};
    local v87;

    if p84 then
        v87 = PetMenuTheme.KEY_TINT_ON;
    else
        v87 = PetMenuTheme.KEY_TINT;
    end;

    v86.tint = v87;
    v86.active = p84;
    local v88;

    if p85 then
        v88 = hoverTick;
    else
        v88 = nil;
    end;

    v86.hoverFn = v88;
    Chrome(TextButton, "raised", v86);
    TextButton.Activated:Connect(function() -- Line: 415
        -- upvalues: u83 (copy), goSectionInternal (ref)
        goSectionInternal(u83.key, "none", false);
    end);

    return TextButton;
end;

local function navLabel(p89: userdata, p90: string, p91: boolean, p92: number) -- Line: 422
    -- upvalues: PetMenuTheme (copy)
    local v93 = PetMenuTheme.Label(p89, "Label", p90, PetMenuTheme.WHITE, p92, true, 10);
    PetMenuTheme.TextShadow(v93);

    return v93;
end;

local function renderHeader(p94: userdata, p95: any, p96: number, p97: number) -- Line: 428
    -- upvalues: u7 (ref), u10 (ref), PetMenuTheme (copy), hoverTick (copy), u3 (copy), u8 (ref), PetBattleConfig (copy), u9 (ref), PetStats (copy), MATS (copy), goBack (copy), u4 (copy), AssetImages (copy), u2 (copy), GameAudio (copy), u15 (copy), u14 (ref), u36 (ref)
    local v98 = u7;
    local text = p95.text;
    local math_round_ret = math.round((p97 - 44) / 2);
    local v99 = PetMenuTheme.IconButton(p94, "CloseBtn", 44, false, false, hoverTick, 12);
    v99.Position = UDim2.fromOffset(p96 - 44, math_round_ret);
    local v100 = PetMenuTheme.SheetCell(v99, PetMenuTheme.CLOSE_SHEET, 0, 0, 20, 32, 13);
    local v101 = PetMenuTheme.FaceCenter(44, 44);
    v100.AnchorPoint = Vector2.new(0.5, 0.5);
    v100.Position = UDim2.fromOffset(v101.X, v101.Y);
    v99.Activated:Connect(function() -- Line: 441
        -- upvalues: PetMenuTheme (ref), u3 (ref)
        PetMenuTheme.PlayClick();
        u3.Close();
    end);
    local v102 = p96 - 44 - 8;

    if v98 and u8 then
        local v103 = PetMenuTheme.MaterialsOf(v98);
        local Pet = PetBattleConfig.GetPet(u8);
        local v104 = {};

        if u9 == "details" then
            if p95.tier == "phonePortrait" then
                local v105 = PetMenuTheme.StatsOf(v98, u8);

                if v105.level >= v105.levelCap and v105.ascension < PetStats.MAX_ASCENSION then
                    local v106 = {
                        iconId = MATS.CORE,
                        text = PetMenuTheme.Commas(v103.cores)
                    };
                    table.insert(v104, v106);
                else
                    local v107 = {
                        iconId = MATS.GUIDE,
                        text = PetMenuTheme.Commas(v103.treats)
                    };
                    table.insert(v104, v107);
                end;
            else
                local v108 = {
                    iconId = MATS.GUIDE,
                    text = PetMenuTheme.Commas(v103.treats)
                };
                table.insert(v104, v108);
                local v109 = {
                    iconId = MATS.CORE,
                    text = PetMenuTheme.Commas(v103.cores)
                };
                table.insert(v104, v109);
            end;
        elseif u9 == "traces" and Pet then
            local v110 = {
                iconId = PetBattleConfig.TOME_BY_ELEMENT[Pet.element],
                text = PetMenuTheme.Commas(v103.seeds[Pet.element] or 0)
            };
            table.insert(v104, v110);

            if p95.tier ~= "phonePortrait" then
                local v111 = {
                    iconId = MATS.CREST,
                    text = PetMenuTheme.Commas(v103.crests)
                };
                table.insert(v104, v111);
            end;
        elseif u9 == "charm" or u9 == "artifacts" then
            local v112 = {
                iconId = MATS.CRYSTAL,
                text = PetMenuTheme.Commas(v103.dust)
            };
            table.insert(v104, v112);
        elseif u9 == "resonance" then
            local v113 = PetMenuTheme.RosterEntryOf(v98, u8);
            local v114;

            if v113 then
                local v115 = tonumber(v113.copies) or 0;
                local math_floor_ret = math.floor(v115);
                v114 = math.max(0, math_floor_ret);
            else
                v114 = 0;
            end;

            local v116;

            if p95.tier == "phonePortrait" then
                v116 = "x" .. tostring(v114);
            else
                v116 = "Copies " .. tostring(v114);
            end;

            table.insert(v104, {
                iconId = nil,
                text = v116
            });
        end;

        local math_round_ret2 = math.round((p97 - 40) / 2);

        for i = #v104, 1, -1 do
            local v117 = v104[i];
            local v118 = v117.iconId and 22 or 0;
            local v119 = math.round(#v117.text * (text * 0.56)) + v118 + 26;
            local math_clamp_ret = math.clamp(v119, 60, 132);
            local v120 = PetMenuTheme.Slot(p94, "MatChip_" .. i, PetMenuTheme.SLOT_TINT, 9);
            v120.Position = UDim2.fromOffset(v102 - math_clamp_ret, math_round_ret2);
            v120.Size = UDim2.fromOffset(math_clamp_ret, 40);

            if v117.iconId then
                local v121 = PetMenuTheme.MatIcon(v120, v117.iconId, v118, 10);
                v121.AnchorPoint = Vector2.new(0, 0.5);
                v121.Position = UDim2.new(0, 8, 0.5, 0);
            end;

            local v122 = PetMenuTheme.Label(v120, "Count", v117.text, PetMenuTheme.TEXT, math.max(12, text - 1), true, 11);
            local v123;

            if v117.iconId then
                v123 = Enum.TextXAlignment.Right;
            else
                v123 = Enum.TextXAlignment.Center;
            end;

            v122.TextXAlignment = v123;
            v122.Position = UDim2.fromOffset(not v117.iconId and 8 or v118 + 12, 0);
            v122.Size = UDim2.new(1, -(not v117.iconId and 16 or v118 + 21), 1, 0);
            PetMenuTheme.TextShadow(v122);
            v102 = v102 - (math_clamp_ret + 6);
            local _ = i;
        end;
    end;

    if u10 ~= "none" then
        local v124 = p95.compact and 78 or 92;
        local v125 = PetMenuTheme.Button(p94, "BackBtn", "< Back", "ghost", math.max(12, text - 1), hoverTick, 6);
        v125.Position = UDim2.fromOffset(0, math_round_ret);
        v125.Size = UDim2.fromOffset(v124, 44);
        v125.Activated:Connect(goBack);
        local v126 = v124 + 10;
        local math_max_ret = math.max(90, v102 - v126 - 4);
        local v127 = u4[u10] or "Details";

        if p95.compact or not (v98 and u8) then
            local v128 = PetMenuTheme.Label(p94, "SubTitle", v127, PetMenuTheme.TEXT, p95.head, true, 10);
            v128.Position = UDim2.fromOffset(v126, 0);
            v128.Size = UDim2.fromOffset(math_max_ret, p97);
            PetMenuTheme.TextShadow(v128);

            return;
        end;

        local v129 = PetMenuTheme.Label(p94, "SubTitle", v127, PetMenuTheme.TEXT, p95.head + 2, true, 10);
        v129.Position = UDim2.fromOffset(v126, 0);
        v129.Size = UDim2.fromOffset(math_max_ret, 24);
        PetMenuTheme.TextShadow(v129);
        local v130 = PetMenuTheme.Label(p94, "SubPet", PetMenuTheme.PetName(v98, u8), PetMenuTheme.MUTED, math.max(11, text - 2), false, 9);
        v130.Position = UDim2.fromOffset(v126, 25);
        v130.Size = UDim2.fromOffset(math_max_ret, 18);

        return;
    end;

    local v131 = p95.compact and 32 or 38;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Emblem";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(PetMenuTheme.PET_BTN_IMG);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Position = UDim2.fromOffset(0, (math.round((p97 - v131) / 2)));
    ImageLabel.Size = UDim2.fromOffset(v131, v131);
    ImageLabel.ZIndex = 9;
    ImageLabel.Parent = p94;
    local v132 = v131 + 8;
    local v133 = u2[u9];

    if p95.tier == "desktop" or p95.tier == "tablet" then
        local v134 = p95.tier == "desktop" and 186 or 142;
        local v135 = PetMenuTheme.Label(p94, "HeaderTitle", v133.headerTitle, PetMenuTheme.TEXT, p95.head + 1, true, 10);
        v135.Position = UDim2.fromOffset(v132, 0);
        v135.Size = UDim2.fromOffset(v134, 24);
        PetMenuTheme.TextShadow(v135);
        local v136 = "";

        if v98 and u8 then
            local Pet = PetBattleConfig.GetPet(u8);

            if Pet then
                if p95.tier == "desktop" then
                    v136 = string.format("%s · %s · %s", Pet.element, Pet.role, PetMenuTheme.PetName(v98, u8));
                else
                    v136 = string.format("%s · %s", Pet.element, Pet.role);
                end;
            end;
        end;

        local v137 = PetMenuTheme.Label(p94, "HeaderSub", v136, PetMenuTheme.MUTED, math.max(11, text - 3), false, 9);
        v137.Position = UDim2.fromOffset(v132, 25);
        v137.Size = UDim2.fromOffset(v134, 18);
        v132 = v132 + (v134 + 10);
    elseif p95.tier == "phoneLandscape" then
        local v138 = PetMenuTheme.Label(p94, "HeaderTitle", v133.label, PetMenuTheme.TEXT, p95.head - 1, true, 10);
        v138.Position = UDim2.fromOffset(v132, 0);
        v138.Size = UDim2.fromOffset(84, p97);
        PetMenuTheme.TextShadow(v138);
        v132 = v132 + 90;
    end;

    local math_max_ret = math.max(52, v102 - v132 - 6);
    local v139 = PetMenuTheme.Scroller(p94, "Switcher", true, 8);
    v139.Position = UDim2.fromOffset(v132, 0);
    v139.Size = UDim2.fromOffset(math_max_ret, p97);

    if v98 then
        local math_round_ret2 = math.round((p97 - 44) / 2);
        local v140 = 3;

        for _, v in ipairs(v98.ownedBattleIds) do
            local v141 = v == u8;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "PetSwitch_" .. tostring(v);
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.Text = "";
            TextButton.Selectable = true;
            TextButton.Position = UDim2.fromOffset(v140, math_round_ret2);
            TextButton.Size = UDim2.fromOffset(44, 44);
            TextButton.ZIndex = 9;
            TextButton.Parent = v139;
            local v142 = PetMenuTheme.ItemIcon(TextButton, v, 30, 10);
            v142.AnchorPoint = Vector2.new(0.5, 0.5);
            v142.Position = UDim2.new(0.5, -1, 0.5, -1);
            local v143 = PetMenuTheme.LeashSlotOf(v98, v);

            if v143 then
                local v144 = PetMenuTheme.Solid(TextButton, "SlotTag", PetMenuTheme.GOLD, 0, 12);
                v144.Size = UDim2.fromOffset(16, 16);
                v144.BorderMode = Enum.BorderMode.Inset;
                v144.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
                v144.BorderSizePixel = 1;
                v144.Position = UDim2.new(1, -16, 0, 0);
                local v145 = PetMenuTheme.Label(v144, "N", tostring(v143), PetMenuTheme.SLOT_TAG_INK, 10, true, 13);
                v145.TextXAlignment = Enum.TextXAlignment.Center;
                v145.TextTruncate = Enum.TextTruncate.None;
                v145.Size = UDim2.fromScale(1, 1);
            end;

            if v98.companionId == v then
                local v146 = PetMenuTheme.Solid(TextButton, "WalkDot", PetMenuTheme.LIME, 0, 12);
                v146.Size = UDim2.fromOffset(10, 10);
                v146.BorderMode = Enum.BorderMode.Inset;
                v146.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
                v146.BorderSizePixel = 2;
                v146.Position = UDim2.new(1, -11, 1, -11);
            end;

            local Chrome = PetMenuTheme.Chrome;
            local v147 = {};
            local v148;

            if v141 then
                v148 = PetMenuTheme.KEY_TINT_ON;
            else
                v148 = PetMenuTheme.KEY_TINT;
            end;

            v147.tint = v148;
            v147.active = v141;
            v147.hoverFn = hoverTick;
            Chrome(TextButton, "ring", v147);
            TextButton.Activated:Connect(function() -- Line: 630
                -- upvalues: v (copy), u8 (ref), GameAudio (ref), u15 (ref), u14 (ref), u36 (ref)
                local v149 = v;

                if u8 == v149 then
                    return;
                end;

                GameAudio.Play("TabSwitch");
                u8 = v149;
                u15.pickedArtifact = nil;
                u15.pickedCharm = nil;
                u15.selectedRank = nil;
                u15.renaming = false;
                u15.detailsLevelDrawer = false;
                u15.showAllStatsModal = false;
                u15.filterPopoverOpen = false;
                u15.artifactInspectOpen = false;
                u15.charmInspectOpen = false;
                u15.traceDrawerOpen = false;
                u15.resDrawerOpen = false;
                u14 = "pet";
                u36();
            end);

            if v141 and u14 == "pet" then
                PetMenuTheme.Pop(TextButton, 0.88);
            end;

            v140 = v140 + 52;
        end;

        for _, v in ipairs(v98.unsupportedPets) do
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "PetLater_" .. tostring(v.id);
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.Text = "";
            TextButton.Selectable = true;
            TextButton.Position = UDim2.fromOffset(v140, math_round_ret2);
            TextButton.Size = UDim2.fromOffset(44, 44);
            TextButton.ZIndex = 9;
            TextButton.Parent = v139;
            local v150 = PetMenuTheme.ItemIcon(TextButton, v.id, 28, 10);
            v150.AnchorPoint = Vector2.new(0.5, 0.5);
            v150.Position = UDim2.new(0.5, -1, 0.5, -1);
            local u151 = v;

            for _, descendant in ipairs(v150:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    descendant.ImageTransparency = 0.58;
                end;
            end;

            PetMenuTheme.Chrome(TextButton, "ring", {
                tint = PetMenuTheme.SLOT_TINT,
                hoverFn = hoverTick
            });
            TextButton.Activated:Connect(function() -- Line: 664
                -- upvalues: u3 (ref), u151 (copy)
                u3.Toast(string.format("%s can\'t battle yet. It joins in a future update.", u151.name), true, "Click");
            end);
            v140 = v140 + 52;
        end;

        local v152 = PetMenuTheme.Blank(v139, "PadEnd", 8);
        v152.Position = UDim2.fromOffset(v140, 0);
        v152.Size = UDim2.fromOffset(4, 44);
    end;
end;

local function renderFloatingToast(p153: userdata, p154: any, p155: number) -- Line: 677
    -- upvalues: u21 (ref), u64 (copy), u65 (copy), PetMenuTheme (copy), u22 (ref), TweenService (copy)
    local v156 = u21;

    if not v156 then
        return;
    end;

    local math_clamp_ret = math.clamp(p155 - 24, 240, 520);
    local v157 = PetMenuTheme.Panel(p153, "FloatingToast", nil, nil, 40);
    v157.AnchorPoint = Vector2.new(0.5, 0);
    v157.Position = UDim2.fromOffset(math.round(p155 / 2), 2);
    v157.Size = UDim2.fromOffset(math_clamp_ret, u64 + 34 + u65);
    local v158;

    if v156.ok then
        v158 = PetMenuTheme.TOAST_OK;
    else
        v158 = PetMenuTheme.TOAST_BAD;
    end;

    local v159 = PetMenuTheme.Slot(v157, "Strip", v158, 41);
    v159.Position = UDim2.fromOffset(u64, u64);
    v159.Size = UDim2.new(1, -(u64 + u65), 0, 34);
    local v160 = PetMenuTheme.Wrapped(v159, "Text", v156.text, PetMenuTheme.WHITE, math.max(12, p154.text - 1), true, 43);
    v160.TextXAlignment = Enum.TextXAlignment.Center;
    v160.TextYAlignment = Enum.TextYAlignment.Center;
    v160.Position = UDim2.fromOffset(10, 2);
    v160.Size = UDim2.new(1, -20, 1, -4);
    v160.TextTruncate = Enum.TextTruncate.AtEnd;
    PetMenuTheme.TextShadow(v160);

    if u22 and PetMenuTheme.Moving() then
        local Position = v157.Position;
        v157.Position = Position - UDim2.fromOffset(0, 8);
        TweenService:Create(v157, PetMenuTheme.T_SWAP, {
            Position = Position
        }):Play();

        for _, descendant in ipairs(v157:GetDescendants()) do
            if descendant:IsA("ImageLabel") then
                local ImageTransparency = descendant.ImageTransparency;
                descendant.ImageTransparency = 1;
                TweenService:Create(descendant, PetMenuTheme.T_SWAP, {
                    ImageTransparency = ImageTransparency
                }):Play();
            elseif descendant:IsA("TextLabel") then
                local TextTransparency = descendant.TextTransparency;
                descendant.TextTransparency = 1;
                TweenService:Create(descendant, PetMenuTheme.T_SWAP, {
                    TextTransparency = TextTransparency
                }):Play();
            end;
        end;
    end;
end;

local function renderDesktopOrTabletRail(p161: userdata, p162: any, p163: number, p164: number, p165: table) -- Line: 723
    -- upvalues: u1 (copy), UserInputService (copy), u14 (ref), PetMenuTheme (copy), u13 (ref), u9 (ref), navKey (copy), tinySlot (copy)
    local math_floor_ret = math.floor((p164 - (#u1 - 1) * 6) / #u1);
    local math_clamp_ret = math.clamp(math_floor_ret, 46, 54);
    local v166 = p162.tier == "tablet" and 13 or 14;
    local v167 = UserInputService.KeyboardEnabled and p162.tier == "desktop";
    local v168;

    if u14 == "section" then
        v168 = PetMenuTheme.Moving();

        if v168 then
            if u13 == nil then
                v168 = false;
            else
                v168 = u13 ~= u9;
            end;
        end;
    else
        v168 = false;
    end;

    local v169 = PetMenuTheme.FaceCenter(p163, math_clamp_ret);
    local v170 = math_clamp_ret - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP;
    local v171 = PetMenuTheme.BTN_SHADOW + 6 + (v167 and 22 or 0);

    for i, v in ipairs(u1) do
        local v172 = v.key == u9;
        local v173 = navKey(p161, v, v172, true);
        v173.Position = UDim2.fromOffset(0, (i - 1) * (math_clamp_ret + 6));
        v173.Size = UDim2.fromOffset(p163, math_clamp_ret);
        local v174;

        if v.v3Key then
            v174 = PetMenuTheme.V3Icon(v173, v.v3Key, 22, 10);
        else
            v174 = PetMenuTheme.UiIcon(v173, v.ix, v.iy, 22, 10);
        end;

        v174.AnchorPoint = Vector2.new(0, 0.5);
        v174.Position = UDim2.fromOffset(9, v169.Y);

        if v168 and v172 then
            PetMenuTheme.Pop(v174, 0.78);
        end;

        if p165[v.key] then
            local v175 = PetMenuTheme.Solid(v173, "Ready", PetMenuTheme.LIME, 0, 11);
            v175.Size = UDim2.fromOffset(8, 8);
            v175.BorderMode = Enum.BorderMode.Inset;
            v175.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
            v175.BorderSizePixel = 1;
            v175.Position = UDim2.fromOffset(26, v169.Y - 11 - 3);
        end;

        local v176 = PetMenuTheme.Label(v173, "Label", v.label, PetMenuTheme.WHITE, v166, true, 10);
        PetMenuTheme.TextShadow(v176);
        v176.Position = UDim2.fromOffset(38, 0);
        v176.Size = UDim2.new(1, -(38 + v171), 0, v170);

        if v167 then
            local v177 = tinySlot(v173, "KeyHint", 18, 10);
            v177.Position = UDim2.fromOffset(p163 - PetMenuTheme.BTN_SHADOW - 6 - 18, v169.Y - 9);
            local v178 = PetMenuTheme.Label(v177, "N", tostring(i), PetMenuTheme.TEXT, 11, true, 11);
            v178.TextXAlignment = Enum.TextXAlignment.Center;
            v178.TextTruncate = Enum.TextTruncate.None;
            v178.Size = UDim2.fromScale(1, 1);
        end;
    end;
end;

local function renderLandscapeIconRail(p179: userdata, p180: number, p181: number, p182: table) -- Line: 770
    -- upvalues: u1 (copy), PetMenuTheme (copy), u9 (ref), navKey (copy)
    local math_floor_ret = math.floor((p181 - (#u1 - 1) * 4) / #u1);
    local math_clamp_ret = math.clamp(math_floor_ret, 44, 52);

    if p181 < #u1 * math_clamp_ret + (#u1 - 1) * 4 then
        p179 = PetMenuTheme.Scroller(p179, "RailScroll", false, 7);
        p179.ScrollBarThickness = 0;
        p179.Size = UDim2.fromScale(1, 1);
    end;

    local v183 = p180 - 4;
    local v184 = PetMenuTheme.FaceCenter(v183, math_clamp_ret);

    for i, v in ipairs(u1) do
        local v185 = navKey(p179, v, v.key == u9, true);
        v185.Position = UDim2.fromOffset(2, (i - 1) * (math_clamp_ret + 4));
        v185.Size = UDim2.fromOffset(v183, math_clamp_ret);
        local v186;

        if v.v3Key then
            v186 = PetMenuTheme.V3Icon(v185, v.v3Key, 22, 10);
        else
            v186 = PetMenuTheme.UiIcon(v185, v.ix, v.iy, 22, 10);
        end;

        v186.AnchorPoint = Vector2.new(0.5, 0.5);
        v186.Position = UDim2.fromOffset(v184.X, v184.Y);

        if p182[v.key] then
            local v187 = PetMenuTheme.Solid(v185, "Ready", PetMenuTheme.LIME, 0, 11);
            v187.Size = UDim2.fromOffset(8, 8);
            v187.BorderMode = Enum.BorderMode.Inset;
            v187.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
            v187.BorderSizePixel = 1;
            v187.Position = UDim2.fromOffset(v183 - PetMenuTheme.BTN_SHADOW - 5 - 8, 5);
        end;
    end;
end;

local function renderPortraitBottomBar(p188: userdata, p189: number, p190: number, p191: table) -- Line: 800
    -- upvalues: PetMenuTheme (copy), u64 (copy), u65 (copy), u1 (copy), u9 (ref), navKey (copy), u19 (ref), u20 (ref), GameAudio (copy)
    PetMenuTheme.Panel(p188, "Bg", nil, nil, 7).Size = UDim2.fromScale(1, 1);
    local v192 = p189 - u64 - u65;
    local math_max_ret = math.max(44, p190 - u64 - u65);
    local math_floor_ret = math.floor((v192 - (#u1 - 1) * 4) / #u1);

    for i, v in ipairs(u1) do
        local v193;

        if i == #u1 then
            v193 = v192 - (math_floor_ret + 4) * (#u1 - 1);
        else
            v193 = math_floor_ret;
        end;

        local v194 = navKey(p188, v, v.key == u9, false);
        v194.Position = UDim2.fromOffset(u64 + (i - 1) * (math_floor_ret + 4), u64);
        v194.Size = UDim2.fromOffset(v193, math_max_ret);
        v194.SelectionGained:Connect(function() -- Line: 815
            -- upvalues: u19 (ref), u20 (ref), GameAudio (ref)
            if not u19 then
                if os.clock() - u20 < 0.06 then
                    return;
                end;

                u20 = os.clock();
                GameAudio.Play("Hover");
            end;
        end);
        local v195 = PetMenuTheme.FaceCenter(v193, math_max_ret);
        local v196;

        if v.v3Key then
            v196 = PetMenuTheme.V3Icon(v194, v.v3Key, 20, 10);
        else
            v196 = PetMenuTheme.UiIcon(v194, v.ix, v.iy, 20, 10);
        end;

        v196.AnchorPoint = Vector2.new(0.5, 0);
        v196.Position = UDim2.fromOffset(v195.X, 5);

        if p191[v.key] then
            local v197 = PetMenuTheme.Solid(v194, "Ready", PetMenuTheme.LIME, 0, 11);
            v197.Size = UDim2.fromOffset(8, 8);
            v197.BorderMode = Enum.BorderMode.Inset;
            v197.BorderColor3 = PetMenuTheme.SCRIM_DEEP;
            v197.BorderSizePixel = 1;
            v197.Position = UDim2.fromOffset(v195.X + 12, 3);
        end;

        local v198;

        if v193 < 72 then
            v198 = v.shortLabel;
        else
            v198 = v.label;
        end;

        local v199 = PetMenuTheme.Label(v194, "Label", v198, PetMenuTheme.WHITE, 10, true, 10);
        PetMenuTheme.TextShadow(v199);
        v199.TextXAlignment = Enum.TextXAlignment.Center;
        v199.Position = UDim2.fromOffset(3, 27);
        v199.Size = UDim2.new(1, -(6 + PetMenuTheme.BTN_SHADOW), 0, 15);
    end;
end;

local function scrollKey(p200: string) -- Line: 841
    -- upvalues: u9 (ref), u10 (ref)
    return p200 == "Switcher" and "Switcher" or u9 .. ":" .. u10 .. ":" .. p200;
end;

local function fadeBodyIn(u201: userdata, u202: userdata) -- Line: 846
    -- upvalues: TweenService (copy), PetMenuTheme (copy)
    local CanvasGroup = Instance.new("CanvasGroup");
    CanvasGroup.Name = "BodyFade";
    CanvasGroup.BackgroundTransparency = 1;
    CanvasGroup.BorderSizePixel = 0;
    CanvasGroup.Position = u202.Position;
    CanvasGroup.Size = u202.Size;
    CanvasGroup.ZIndex = u202.ZIndex;
    CanvasGroup.GroupTransparency = 1;
    CanvasGroup.Parent = u201;
    local Position = u202.Position;
    u202.Position = UDim2.fromOffset(8, 0);
    u202.Parent = CanvasGroup;
    local v203 = TweenService:Create(CanvasGroup, PetMenuTheme.T_SWAP, {
        GroupTransparency = 0
    });
    TweenService:Create(u202, PetMenuTheme.T_SWAP, {
        Position = UDim2.new()
    }):Play();
    v203.Completed:Once(function() -- Line: 863
        -- upvalues: CanvasGroup (copy), u201 (copy), u202 (copy), Position (copy)
        if CanvasGroup.Parent ~= u201 or u202.Parent ~= CanvasGroup then
            return;
        end;

        u202.Position = Position;
        u202.Parent = u201;
        CanvasGroup:Destroy();
    end);
    v203:Play();
end;

local function makeCtx(p204: any, p205: number, p206: any) -- Line: 872
    -- upvalues: u9 (ref), u10 (ref), u15 (copy), u34 (copy), u14 (ref), send (copy), u36 (ref), u3 (copy), goSection (copy), openSubView (copy), goBack (copy), selectPet (copy), stepPet (copy), openTrials (copy), confirmTap (copy), isArmed (copy), hoverTick (copy), PetMenuTheme (copy)
    return {
        data = p204,
        petId = p205,
        size = p206,
        section = u9,
        subView = u10,
        state = u15,
        animated = u34,
        transition = u14,
        send = send,
        render = u36,
        toast = u3.Toast,
        goSection = goSection,
        openSubView = openSubView,
        goBack = goBack,
        selectPet = selectPet,
        stepPet = stepPet,
        openTrials = openTrials,
        confirmTap = confirmTap,
        isArmed = isArmed,
        hoverTick = hoverTick,
        moving = PetMenuTheme.Moving,

        setTransition = function(p207) -- Line: 895, Name: setTransition
            -- upvalues: u14 (ref)
            u14 = p207;
        end
    };
end;

u36 = function() -- Line: 901
    -- upvalues: u31 (ref), u30 (ref), u26 (ref), u32 (ref), u24 (copy), u9 (ref), u10 (ref), GuiService (copy), u19 (ref), u34 (copy), u25 (ref), PetMenuTheme (copy), DialogMotion (copy), u64 (copy), u65 (copy), renderHeader (copy), renderFloatingToast (copy), u14 (ref), u22 (ref), u13 (ref), UserInputService (copy), u15 (copy), u7 (ref), hoverTick (copy), u36 (ref), u6 (ref), u8 (ref), makeCtx (copy), PetMenuDetails (copy), PetMenuProgression (copy), renderPortraitBottomBar (copy), renderLandscapeIconRail (copy), renderDesktopOrTabletRail (copy), PetMenuCharms (copy), PetMenuArtifacts (copy), u33 (ref), u16 (ref), fadeBodyIn (copy)
    local v208 = u31;
    local v209 = u30;
    local u210 = u26;
    local v211 = u32;

    if not (v208 and (v209 and (u210 and v211))) then
        return;
    end;

    for _, descendant in ipairs(v208:GetDescendants()) do
        if descendant:IsA("ScrollingFrame") then
            local Name = descendant.Name;
            u24[Name == "Switcher" and "Switcher" or u9 .. ":" .. u10 .. ":" .. Name] = descendant.CanvasPosition;
        end;
    end;

    local SelectedObject = GuiService.SelectedObject;
    local u212;

    if SelectedObject and SelectedObject:IsDescendantOf(u210) then
        u212 = SelectedObject.Name;
    else
        u212 = nil;
    end;

    u19 = true;
    v208:ClearAllChildren();
    table.clear(u34);
    u25 = nil;
    local u213 = PetMenuTheme.Measure(u210);
    local math_max_ret = math.max(200, u213.sh - u213.band);
    local v214 = u213.compact and 6 or 14;
    local math_max_ret2 = math.max(240, u213.sw - v214 * 2);
    local math_max_ret3 = math.max(180, math_max_ret - v214 * 2);

    if not DialogMotion.IsAnimating(v209) then
        v209.Size = UDim2.fromOffset(math_max_ret2, math_max_ret3);
        v209.Position = UDim2.fromOffset(u213.sx + math.round(u213.sw / 2), u213.sy + u213.band + v214 + math.round(math_max_ret3 / 2));
    end;

    v211.Position = UDim2.fromOffset(u213.sx, u213.sy + u213.band);
    v211.Size = UDim2.fromOffset(u213.sw, math_max_ret);
    local v215 = u64 + 44 + u65;
    local v216 = PetMenuTheme.Panel(v208, "Header", nil, nil, 10);
    v216.Size = UDim2.fromOffset(math_max_ret2, v215);
    local v217 = math_max_ret2 - u64 - u65;
    local v218 = PetMenuTheme.Blank(v216, "Row", 10);
    v218.Position = UDim2.fromOffset(u64, u64);
    v218.Size = UDim2.fromOffset(v217, 44);
    renderHeader(v218, u213, v217, 44);
    renderFloatingToast(v208, u213, math_max_ret2);
    local v219 = v215 + (u213.compact and 6 or 10);
    local math_max_ret4 = math.max(120, math_max_ret3 - v219);

    local function settle() -- Line: 956
        -- upvalues: u14 (ref), u22 (ref), u13 (ref), u9 (ref), u19 (ref)
        u14 = nil;
        u22 = false;
        u13 = u9;
        u19 = false;
    end;

    local function findButton(p220: string) -- Line: 963
        -- upvalues: u210 (copy)
        for _, descendant in ipairs(u210:GetDescendants()) do
            if descendant.Name == p220 and (descendant:IsA("GuiButton") and (descendant.Visible and descendant.Selectable)) then
                return descendant;
            end;
        end;

        return nil;
    end;

    local function restoreGamepadFocus(p221: string?) -- Line: 972
        -- upvalues: UserInputService (ref), u15 (ref), findButton (copy), u9 (ref), u213 (copy), u212 (ref), u10 (ref), GuiService (ref)
        local v222 = UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil;
        local v223 = nil;

        if u15.showAllStatsModal then
            v223 = findButton("CloseAllStats");
        elseif u15.filterPopoverOpen then
            v223 = findButton("DoneFilters") or findButton("ResetFilters");
        elseif u15.detailsLevelDrawer and u9 == "details" then
            v223 = findButton("BackToStats");
        elseif u213.compact and (u9 == "traces" and u15.traceDrawerOpen or u9 == "resonance" and u15.resDrawerOpen) then
            v223 = findButton("CloseDrawerBtn");
        elseif u213.tier == "phonePortrait" and u15.artifactInspectOpen then
            v223 = findButton("BackToBag");
        elseif u213.tier == "phonePortrait" and u15.charmInspectOpen then
            v223 = findButton("BackBagBtn");
        end;

        local v224 = v223 or u212 and findButton(u212);

        if not v224 then
            if v222 and p221 then
                v224 = findButton(p221);
            else
                v224 = nil;
            end;

            if not v224 then
                if v222 and u10 ~= "none" then
                    v224 = findButton("BackBtn");
                else
                    v224 = nil;
                end;

                if not v224 then
                    if v222 then
                        v224 = findButton("Section_" .. u9);
                    else
                        v224 = nil;
                    end;

                    if not v224 then
                        if v222 then
                            v224 = findButton("CloseBtn");
                        else
                            v224 = nil;
                        end;
                    end;
                end;
            end;
        end;

        if v224 then
            GuiService.SelectedObject = v224;
        end;
    end;

    local v225 = u7;

    if not v225 then
        local v226 = PetMenuTheme.Label(v208, "Loading", "Loading your pets...", PetMenuTheme.MUTED, u213.head + 2, true, 8);
        v226.TextXAlignment = Enum.TextXAlignment.Center;
        v226.Position = UDim2.fromOffset(0, v219 + math.round(math_max_ret4 * 0.36));
        v226.Size = UDim2.fromOffset(math_max_ret2, 36);
        restoreGamepadFocus("CloseBtn");
        u14 = nil;
        u22 = false;
        u13 = u9;
        u19 = false;

        return;
    end;

    if #v225.ownedBattleIds == 0 then
        local math_min_ret = math.min(math_max_ret2 - 16, 520);
        local v227 = v225.claimedRaccoon ~= true;
        local v228 = v227 and 196 or 140;
        local v229 = PetMenuTheme.Scrim(v208, "EmptyRosterCard", 8, 0.14, 7);
        v229.AnchorPoint = Vector2.new(0.5, 0.5);
        v229.Position = UDim2.fromOffset(math.round(math_max_ret2 / 2), v219 + math.round(math_max_ret4 / 2));
        v229.Size = UDim2.fromOffset(math_min_ret, v228);
        local v230 = PetMenuTheme.Label(v229, "Title", "No Battle Pets Yet", PetMenuTheme.GOLD, u213.head + 2, true, 8);
        v230.Position = UDim2.fromOffset(18, 16);
        v230.Size = UDim2.fromOffset(math_min_ret - 36, 26);
        PetMenuTheme.TextShadow(v230);
        local v231 = PetMenuTheme.Wrapped(v229, "Desc", "Battle Pets fight in Trials and walk beside you in the world. Your starter pet joins automatically as soon as your profile finishes loading.", PetMenuTheme.TEXT, u213.text, false, 8);
        v231.Position = UDim2.fromOffset(18, 48);
        v231.Size = UDim2.fromOffset(math_min_ret - 36, 72);

        if v227 then
            local v232 = u15.claimPending == true;
            local v233 = PetMenuTheme.Button(v229, "ClaimRaccoonEmpty", v232 and "Claiming..." or "Claim Free 4-Star Maestro Raccoon", v232 and "disabled" or "go", u213.text, hoverTick, 6);
            v233.Position = UDim2.fromOffset(18, v228 - 60);
            v233.Size = UDim2.fromOffset(math_min_ret - 36, 44);
            v233.Active = not v232;
            v233.Activated:Connect(function() -- Line: 1039
                -- upvalues: u15 (ref), PetMenuTheme (ref), u36 (ref), u6 (ref)
                if u15.claimPending then
                    return;
                end;

                u15.claimPending = true;
                PetMenuTheme.PlayClick();
                u36();
                local v234 = u6;

                if v234 then
                    v234("MenuClaimRaccoon", nil, nil);
                end;
            end);
        end;

        restoreGamepadFocus(v227 and "ClaimRaccoonEmpty" or "CloseBtn");
        u14 = nil;
        u22 = false;
        u13 = u9;
        u19 = false;

        return;
    end;

    if not (u8 and table.find(v225.ownedBattleIds, u8)) then
        u8 = v225.ownedBattleIds[1];
        u15.pickedArtifact = nil;
        u15.pickedCharm = nil;
        u15.selectedRank = nil;
    end;

    local v235 = u8;
    local v236 = makeCtx(v225, v235, u213);
    u25 = v236;
    local v237 = 0;

    if u10 == "none" then
        local v238 = {
            details = PetMenuDetails.CanAscendNow(v225, v235),
            traces = PetMenuProgression.CanRaiseAnyTrace(v225, v235)
        };

        if u213.tier == "phonePortrait" then
            local v239 = u64 + 56 + u65;
            math_max_ret4 = math.max(120, math_max_ret4 - v239 - 6);
            local v240 = PetMenuTheme.Blank(v208, "BottomNav", 9);
            v240.Position = UDim2.fromOffset(0, math_max_ret3 - v239);
            v240.Size = UDim2.fromOffset(math_max_ret2, v239);
            renderPortraitBottomBar(v240, math_max_ret2, v239, v238);
        elseif u213.tier == "phoneLandscape" then
            local v241 = PetMenuTheme.Blank(v208, "NavRail", 8);
            v241.Position = UDim2.fromOffset(0, v219);
            v241.Size = UDim2.fromOffset(56, math_max_ret4);
            renderLandscapeIconRail(v241, 56, math_max_ret4, v238);
            PetMenuTheme.Hairline(v208, 59, v219, 1, math_max_ret4, PetMenuTheme.LINE, 0.84, 6);
            v237 = 64;
            math_max_ret2 = math.max(180, math_max_ret2 - v237);
        else
            local v242 = u213.tier == "tablet" and 124 or 148;
            local v243 = u213.tier == "tablet" and 10 or 14;
            local v244 = PetMenuTheme.Blank(v208, "NavRail", 8);
            v244.Position = UDim2.fromOffset(0, v219);
            v244.Size = UDim2.fromOffset(v242, math_max_ret4);
            renderDesktopOrTabletRail(v244, u213, v242, math_max_ret4, v238);
            PetMenuTheme.Hairline(v208, v242 + math.floor(v243 / 2), v219, 1, math_max_ret4, PetMenuTheme.LINE, 0.84, 6);
            v237 = v242 + v243;
            math_max_ret2 = math.max(240, math_max_ret2 - v237);
        end;
    end;

    local v245 = PetMenuTheme.Blank(v208, "Body", 5);
    v245.Position = UDim2.fromOffset(v237, v219);
    v245.Size = UDim2.fromOffset(math_max_ret2, math_max_ret4);

    if u9 == "details" then
        PetMenuDetails.Render(v245, v236, math_max_ret2, math_max_ret4);
    elseif u9 == "charm" then
        PetMenuCharms.Render(v245, v236, math_max_ret2, math_max_ret4);
    elseif u9 == "traces" then
        PetMenuProgression.RenderTraces(v245, v236, math_max_ret2, math_max_ret4);
    elseif u9 == "artifacts" then
        PetMenuArtifacts.Render(v245, v236, math_max_ret2, math_max_ret4);
    else
        PetMenuProgression.RenderResonance(v245, v236, math_max_ret2, math_max_ret4);
    end;

    local AllStatsModal = v211:FindFirstChild("AllStatsModal", true);
    local AllStatsBackdrop = v211:FindFirstChild("AllStatsBackdrop");

    if u15.showAllStatsModal or not (u33 and (AllStatsModal and AllStatsModal:IsA("GuiObject"))) then
        if u15.showAllStatsModal and not (u33 and (AllStatsModal and (AllStatsModal:IsA("GuiObject") and DialogMotion.DeferLayout(AllStatsModal, function() -- Line: 1132
            -- upvalues: u16 (ref), u15 (ref), u36 (ref)
            if u16 and u15.showAllStatsModal then
                u36();
            end;
        end)))) then
            v211:ClearAllChildren();
            PetMenuDetails.RenderAllStatsModal(v211, v236, u213.sw, math_max_ret);

            if not u33 then
                local AllStatsModal2 = v211:FindFirstChild("AllStatsModal");
                local AllStatsBackdrop2 = v211:FindFirstChild("AllStatsBackdrop");

                if AllStatsModal2 and AllStatsModal2:IsA("GuiObject") then
                    local Skin = AllStatsModal2:FindFirstChild("Skin");
                    local Open = DialogMotion.Open;
                    local v246 = {
                        shadeAlpha = 0.42
                    };

                    if not (AllStatsBackdrop2 and AllStatsBackdrop2:IsA("GuiObject")) then
                        AllStatsBackdrop2 = nil;
                    end;

                    v246.shade = AllStatsBackdrop2;

                    if not (Skin and Skin:IsA("ImageLabel")) then
                        Skin = nil;
                    end;

                    v246.rim = Skin;
                    Open(AllStatsModal2, v246);
                end;
            end;
        end;
    else
        local Skin = AllStatsModal:FindFirstChild("Skin");
        local Close = DialogMotion.Close;
        local v247 = {};
        local v248;

        if AllStatsBackdrop and AllStatsBackdrop:IsA("GuiObject") then
            v248 = AllStatsBackdrop;
        else
            v248 = nil;
        end;

        v247.shade = v248;

        if not (Skin and Skin:IsA("ImageLabel")) then
            Skin = nil;
        end;

        v247.rim = Skin;
        Close(AllStatsModal, v247, function() -- Line: 1127
            -- upvalues: AllStatsModal (copy), AllStatsBackdrop (copy)
            if AllStatsModal.Parent then
                AllStatsModal:Destroy();
            end;

            if AllStatsBackdrop then
                AllStatsBackdrop:Destroy();
            end;
        end);
    end;

    u33 = u15.showAllStatsModal == true;

    for _, descendant in ipairs(v208:GetDescendants()) do
        if descendant:IsA("ScrollingFrame") then
            local Name = descendant.Name;
            local u249 = u24[Name == "Switcher" and "Switcher" or u9 .. ":" .. u10 .. ":" .. Name];

            if u249 then
                descendant.CanvasPosition = u249;
                task.defer(function() -- Line: 1158
                    -- upvalues: descendant (copy), u249 (copy)
                    if descendant.Parent then
                        descendant.CanvasPosition = u249;
                    end;
                end);
            end;
        end;
    end;

    if (u14 == "section" or (u14 == "pet" or u14 == "subview")) and PetMenuTheme.Moving() then
        fadeBodyIn(v208, v245);
    end;

    restoreGamepadFocus(nil);
    u14 = nil;
    u22 = false;
    u13 = u9;
    u19 = false;
end;

local function tweenBackdropImage(p250: userdata, p251: number, p252: userdata, p253: boolean) -- Line: 1179
    -- upvalues: u29 (ref), GuiService (copy), TweenService (copy)
    if u29 then
        u29:Cancel();
        u29 = nil;
    end;

    if GuiService.ReducedMotionEnabled then
        p250.ImageTransparency = p251;

        return;
    end;

    if p253 and p250.ImageTransparency < 0.99 then
        p250.ImageTransparency = 1;
    end;

    local u254 = TweenService:Create(p250, p252, {
        ImageTransparency = p251
    });
    u29 = u254;
    u254.Completed:Once(function() -- Line: 1193
        -- upvalues: u29 (ref), u254 (copy)
        if u29 == u254 then
            u29 = nil;
        end;
    end);
    u254:Play();
end;

local function onNav(p255: string, p256: any, p257: userdata) -- Line: 1201
    -- upvalues: u16 (ref), UserInputService (copy), u10 (ref), u25 (ref), PetMenuArtifacts (copy), stepSection (copy), u7 (ref), u8 (ref), GameAudio (copy), u15 (copy), u14 (ref), u36 (ref), u1 (copy), goSectionInternal (copy)
    if not u16 or UserInputService:GetFocusedTextBox() then
        return Enum.ContextActionResult.Pass;
    end;

    if p256 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Sink;
    end;

    local KeyCode = p257.KeyCode;

    if KeyCode == Enum.KeyCode.Q or KeyCode == Enum.KeyCode.ButtonL1 then
        if u10 == "artifact_switch" and u25 then
            PetMenuArtifacts.StepSlotTab(u25, -1);
        else
            stepSection(-1);
        end;
    elseif KeyCode == Enum.KeyCode.E or KeyCode == Enum.KeyCode.ButtonR1 then
        if u10 == "artifact_switch" and u25 then
            PetMenuArtifacts.StepSlotTab(u25, 1);
        else
            stepSection(1);
        end;
    elseif KeyCode == Enum.KeyCode.Tab then
        stepSection((UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)) and -1 or 1);
    elseif KeyCode == Enum.KeyCode.A or (KeyCode == Enum.KeyCode.Left or KeyCode == Enum.KeyCode.ButtonL2) then
        local v258 = u7;

        if v258 and #v258.ownedBattleIds >= 2 then
            local v259 = table.find(v258.ownedBattleIds, u8) or 1;
            local v260 = v258.ownedBattleIds[(v259 - 1 + -1) % #v258.ownedBattleIds + 1];

            if u8 ~= v260 then
                GameAudio.Play("TabSwitch");
                u8 = v260;
                u15.pickedArtifact = nil;
                u15.pickedCharm = nil;
                u15.selectedRank = nil;
                u15.renaming = false;
                u15.detailsLevelDrawer = false;
                u15.showAllStatsModal = false;
                u15.filterPopoverOpen = false;
                u15.artifactInspectOpen = false;
                u15.charmInspectOpen = false;
                u15.traceDrawerOpen = false;
                u15.resDrawerOpen = false;
                u14 = "pet";
                u36();
            end;
        end;
    elseif KeyCode == Enum.KeyCode.D or (KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.ButtonR2) then
        local v261 = u7;

        if v261 and #v261.ownedBattleIds >= 2 then
            local v262 = table.find(v261.ownedBattleIds, u8) or 1;
            local v263 = v261.ownedBattleIds[(v262 - 1 + 1) % #v261.ownedBattleIds + 1];

            if u8 ~= v263 then
                GameAudio.Play("TabSwitch");
                u8 = v263;
                u15.pickedArtifact = nil;
                u15.pickedCharm = nil;
                u15.selectedRank = nil;
                u15.renaming = false;
                u15.detailsLevelDrawer = false;
                u15.showAllStatsModal = false;
                u15.filterPopoverOpen = false;
                u15.artifactInspectOpen = false;
                u15.charmInspectOpen = false;
                u15.traceDrawerOpen = false;
                u15.resDrawerOpen = false;
                u14 = "pet";
                u36();
            end;
        end;
    else
        local v264 = u1[KeyCode.Value - Enum.KeyCode.One.Value + 1];

        if v264 then
            goSectionInternal(v264.key, "none", false);
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local function ensureGui() -- Line: 1238
    -- upvalues: u26 (ref), Players (copy), PetMenuTheme (copy), u27 (ref), u28 (ref), u35 (copy), u30 (ref), u31 (ref), u32 (ref), u16 (ref), DialogMotion (copy), u36 (ref), UserInputService (copy), onEscapeOrB (copy), u17 (ref), RunService (copy), u34 (copy), PetUiKit (copy)
    if u26 then
        return;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "PetManagementGui";
    ScreenGui.DisplayOrder = 43;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = PlayerGui;
    u26 = ScreenGui;
    local v265 = PetMenuTheme.Blank(ScreenGui, "Shade", 1);
    v265.Size = UDim2.fromScale(1, 1);
    v265.Active = true;
    v265.ClipsDescendants = false;
    u27 = v265;
    local v266 = PetMenuTheme.Backdrop(v265, 0);
    v266.Active = true;
    u28 = v266;
    local Random_new_ret = Random.new();

    for i = 1, 18 do
        local v267 = i % 5 == 0 and 6 or 4;
        local v268 = PetMenuTheme.Solid(v265, "Firefly", PetMenuTheme.FIREFLY, 0.35, 1);
        v268.AnchorPoint = Vector2.new(0.5, 0.5);
        v268.Size = UDim2.fromOffset(v267, v267);
        local v269 = Random_new_ret:NextNumber(0.02, 0.98);
        local v270 = Random_new_ret:NextNumber(0.06, 0.98);
        v268.Position = UDim2.fromScale(v269, v270);
        local v271 = {
            f = v268,
            x = v269,
            y = v270,
            speed = Random_new_ret:NextNumber(0.01, 0.026),
            phase = Random_new_ret:NextNumber(0, 6.28)
        };
        table.insert(u35, v271);
        local _ = i;
    end;

    local v272 = PetMenuTheme.Blank(v265, "Shell", 2);
    v272.AnchorPoint = Vector2.new(0.5, 0.5);
    v272.Position = UDim2.fromScale(0.5, 0.5);
    v272.ClipsDescendants = false;
    v272.Active = true;
    u30 = v272;
    local v273 = PetMenuTheme.Blank(v272, "Content", 3);
    v273.Size = UDim2.fromScale(1, 1);
    u31 = v273;
    local v274 = PetMenuTheme.Blank(v265, "ModalOverlay", 50);
    v274.ClipsDescendants = false;
    v274.Size = UDim2.fromScale(1, 1);
    u32 = v274;
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1298
        -- upvalues: u16 (ref), u30 (ref), DialogMotion (ref), u36 (ref)
        if u16 then
            if u30 and DialogMotion.DeferLayout(u30, function() -- Line: 1300
                -- upvalues: u16 (ref), u36 (ref)
                if u16 then
                    u36();
                end;
            end) then
                return;
            end;

            u36();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p275, p276) -- Line: 1307
        -- upvalues: u16 (ref), UserInputService (ref), onEscapeOrB (ref)
        if not u16 then
            return;
        end;

        if p275.KeyCode == Enum.KeyCode.Escape or p275.KeyCode == Enum.KeyCode.ButtonB then
            if p276 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            onEscapeOrB();
        end;
    end);
    PlayerGui:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 1315
        -- upvalues: u16 (ref), PlayerGui (copy), u17 (ref)
        if u16 and PlayerGui:GetAttribute("DialogOpen") ~= true then
            u17 = true;
            PlayerGui:SetAttribute("DialogOpen", true);
        end;
    end);
    local u277 = 0;
    RunService.RenderStepped:Connect(function(p278) -- Line: 1323
        -- upvalues: u16 (ref), u34 (ref), PetUiKit (ref), u277 (ref), PetMenuTheme (ref), u35 (ref)
        if not u16 then
            return;
        end;

        if #u34 > 0 then
            PetUiKit.AnimatePets(u34);
        end;

        u277 = u277 + p278;

        if not PetMenuTheme.Moving() then
            return;
        end;

        for _, v in ipairs(u35) do
            v.y = v.y - v.speed * p278;

            if v.y < -0.02 then
                v.y = 1.04;
                v.x = math.random();
            end;

            v.f.Position = UDim2.fromScale(v.x + math.sin(u277 * 0.65 + v.phase) * 0.012, v.y);
            local f = v.f;
            local math_sin_ret = math.sin(u277 * 1.2 + v.phase);
            f.BackgroundTransparency = math.abs(math_sin_ret) * 0.6 + 0.25;
        end;
    end);
end;

function u3.Bind(p279: function) -- Line: 1346
    -- upvalues: u6 (ref)
    u6 = p279;
end;

function u3.Open(p280) -- Line: 1350
    -- upvalues: ensureGui (copy), u7 (ref), u15 (copy), PetBattleConfig (copy), u8 (ref), u26 (ref), u27 (ref), u28 (ref), u30 (ref), u16 (ref), u18 (ref), u17 (ref), GameAudio (copy), u14 (ref), u33 (ref), u10 (ref), u11 (copy), u12 (copy), ContextActionService (copy), onNav (copy), u5 (copy), u36 (ref), DialogMotion (copy), tweenBackdropImage (copy)
    ensureGui();
    u7 = p280;
    u15.claimPending = false;

    if p280 and (p280.focusPetId and PetBattleConfig.IsBattlePet(p280.focusPetId)) then
        u8 = p280.focusPetId;
    end;

    local v281 = u26;
    local v282 = u28;
    local v283 = u30;
    local v284 = u16;
    u16 = true;
    u18 = u18 + 1;
    v281.Enabled = true;
    u27.Visible = true;
    v282.Visible = true;
    local Parent = v281.Parent;

    if not v284 then
        if Parent:GetAttribute("DialogOpen") ~= true then
            u17 = true;
            Parent:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        u14 = nil;
        u33 = false;
        u15.lastBar = nil;
        u15.showAllStatsModal = false;
        u15.filterPopoverOpen = false;
        u15.detailsLevelDrawer = false;
        u15.renaming = false;
        u15.artifactInspectOpen = false;
        u15.charmInspectOpen = false;
        u15.traceDrawerOpen = false;
        u15.resDrawerOpen = false;
        u10 = "none";
        table.clear(u11);
        table.clear(u12);
        ContextActionService:BindActionAtPriority("PetScreenNav", onNav, false, Enum.ContextActionPriority.High.Value + 50, table.unpack(u5));
    end;

    u36();

    if v284 then
        return;
    end;

    local v285 = not DialogMotion.IsAnimating(v283);
    tweenBackdropImage(v282, 0, DialogMotion.SHADE_OPEN_INFO, v285);
    DialogMotion.Open(v283, {
        shadeAlpha = 0,
        shade = v282
    });
end;

function u3.Update(p286) -- Line: 1407
    -- upvalues: u7 (ref), u15 (copy), PetBattleConfig (copy), u8 (ref), u16 (ref), u36 (ref)
    u7 = p286;
    u15.claimPending = false;

    if p286.focusPetId and PetBattleConfig.IsBattlePet(p286.focusPetId) then
        u8 = p286.focusPetId;
    end;

    if u15.pickedArtifact and not p286.artifacts[u15.pickedArtifact] then
        u15.pickedArtifact = nil;
    end;

    if u15.pickedCharm and not (p286.charms and p286.charms[u15.pickedCharm]) then
        u15.pickedCharm = nil;
    end;

    if u16 then
        u36();
    end;
end;

function u3.Toast(p287: string, p288: boolean, p289: string?) -- Line: 1424
    -- upvalues: u15 (copy), u16 (ref), GameAudio (copy), u21 (ref), u22 (ref), u36 (ref)
    u15.claimPending = false;

    if not u16 then
        return;
    end;

    GameAudio.Play(p289 or (p288 and "SpliceSuccess" or "TradeError"));
    local u290 = {
        text = p287,
        ok = p288,
        at = os.clock()
    };
    u21 = u290;
    u22 = true;
    u36();
    task.delay(3.5, function() -- Line: 1432
        -- upvalues: u21 (ref), u290 (copy), u16 (ref), u36 (ref)
        if u21 == u290 then
            u21 = nil;

            if u16 then
                u36();
            end;
        end;
    end);
end;

function u3.Close() -- Line: 1440
    -- upvalues: u16 (ref), u15 (copy), u33 (ref), u32 (ref), u10 (ref), u12 (copy), ContextActionService (copy), u26 (ref), GuiService (copy), u17 (ref), u18 (ref), u28 (ref), u30 (ref), tweenBackdropImage (copy), DialogMotion (copy), GameAudio (copy)
    if not u16 then
        return;
    end;

    u16 = false;
    u15.renaming = false;
    u15.claimPending = false;
    u33 = false;

    if u32 then
        u32:ClearAllChildren();
    end;

    u15.showAllStatsModal = false;
    u15.filterPopoverOpen = false;
    u15.detailsLevelDrawer = false;
    u15.artifactInspectOpen = false;
    u15.charmInspectOpen = false;
    u15.traceDrawerOpen = false;
    u15.resDrawerOpen = false;
    u15.setFilter = nil;
    u15.statFilter = nil;
    u15.bagPage = 1;
    u10 = "none";
    table.clear(u12);
    ContextActionService:UnbindAction("PetScreenNav");
    local u291 = u26;

    if u291 then
        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u291) then
            GuiService.SelectedObject = nil;
        end;

        local Parent = u291.Parent;

        if u17 and Parent:GetAttribute("DialogVisible") ~= true then
            Parent:SetAttribute("DialogOpen", nil);
        end;

        u18 = u18 + 1;
        local u292 = u18;

        local function finish() -- Line: 1472
            -- upvalues: u18 (ref), u292 (copy), u16 (ref), u291 (copy)
            if u18 ~= u292 or u16 then
                return;
            end;

            u291.Enabled = false;
        end;

        local v293 = u28;
        local v294 = u30;

        if v293 then
            tweenBackdropImage(v293, 1, DialogMotion.SHADE_CLOSE_INFO, false);
        end;

        if v294 then
            DialogMotion.Close(v294, {
                shade = v293
            }, finish);
        elseif u18 == u292 and not u16 then
            u291.Enabled = false;
        end;
    end;

    u17 = false;
    GameAudio.Play("DialogClose");
end;

function u3.IsOpen() -- Line: 1492
    -- upvalues: u16 (ref)
    return u16;
end;

return u3;