-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local FyreflyCoreConfig = require(script_Parent.FyreflyCoreConfig);
local GameAudio = require(script_Parent.GameAudio);
local PetBattleConfig = require(script_Parent.PetBattleConfig);
local PetCompanion = require(script_Parent.PetCompanion);
local PetStats = require(script_Parent.PetStats);
local StarlightCharmsConfig = require(script_Parent.StarlightCharmsConfig);
local PetMenuTheme = require(script_Parent.PetMenuTheme);
local SEED_NAMES = require(script_Parent.TrialsConfig).SEED_NAMES;
local u1 = {};
local MATS = PetMenuTheme.MATS;
local u2 = {
    Fire = "+Ice Melt (1.85x) / +Water Vaporize / +Lightning Overload / +Bloom Burgeon",
    Water = "+Fire Vaporize (1.65x) / +Ice Freeze / +Nature Bloom / +Lightning Electro-Charged",
    Earth = "+Frozen Shatter (Burst) / +Any Aura Crystallize (Team Shield)",
    Air = "+Fire/Water/Ice/Lightning Swirl (AoE Spreads Aura)",
    Ice = "+Fire Melt (1.85x) / +Water Freeze / +Lightning Superconduct (-30% DEF)",
    Lightning = "+Bloom Core Hyperbloom / +Fire Overload / +Water Electro-Charged / +Nature Quicken",
    Nature = "+Water Bloom Core / +Lightning Quicken (+35% DMG) / +Fire Burning DoT",
    Quantum = "+Any Aura Quantum Collapse (Delay + DEF-Ignoring Burst)"
};
local u3 = PetStats.MAX_ASCENSION * 14 - 4;
local u4 = PetMenuTheme.PANEL_EDGE + PetMenuTheme.PANEL_SHADOW + 4;

local function faceMidY(p5: number) -- Line: 47
    -- upvalues: PetMenuTheme (copy)
    return math.round((p5 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP) / 2);
end;

function u1.CanAscendNow(p6: any, p7: number) -- Line: 51
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), PetStats (copy)
    local Pet = PetBattleConfig.GetPet(p7);

    if not Pet then
        return false;
    end;

    local v8 = PetMenuTheme.StatsOf(p6, p7);

    if v8.level >= PetStats.MAX_LEVEL then
        return false;
    end;

    if v8.level < v8.levelCap or v8.ascension >= PetStats.MAX_ASCENSION then
        return false;
    end;

    local v9 = PetStats.AscensionCostOf(v8.ascension);

    if not v9 then
        return false;
    end;

    local v10 = PetMenuTheme.MaterialsOf(p6);
    local v11;

    if v10.cores >= v9.cores and (v10.seeds[Pet.element] or 0) >= v9.tomes then
        v11 = v10.crests >= v9.crests;
    else
        v11 = false;
    end;

    return v11;
end;

local function capitalizeFirst(p12: string) -- Line: 64
    if #p12 == 0 then
        return p12;
    end;

    return string.upper((string.sub(p12, 1, 1))) .. string.sub(p12, 2);
end;

local function isOwnedFyrefly(p13: any, p14: number) -- Line: 69
    -- upvalues: PetCompanion (copy), PetMenuTheme (copy)
    if p14 == PetCompanion.METEORIC_PET_ID then
        return PetMenuTheme.RosterEntryOf(p13, p14) ~= nil and true or table.find(p13.ownedBattleIds, p14) ~= nil;
    end;

    return false;
end;

local function openFyreflyCore(p15) -- Line: 79
    -- upvalues: PetMenuTheme (copy), script_Parent (copy), ReplicatedStorage (copy), FyreflyCoreConfig (copy)
    PetMenuTheme.PlayClick();
    p15.state.showAllStatsModal = false;
    local openFyreflyCore = p15.openFyreflyCore;

    if typeof(openFyreflyCore) == "function" then
        openFyreflyCore();

        return;
    end;

    local PetManagementPanel = script_Parent:FindFirstChild("PetManagementPanel");

    if PetManagementPanel and PetManagementPanel:IsA("ModuleScript") then
        local success, result = pcall(require, PetManagementPanel);

        if success and (typeof(result) == "table" and typeof(result.Close) == "function") then
            result.Close();
        end;
    end;

    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild(FyreflyCoreConfig.REMOTE_NAME);
    end;

    if Events and Events:IsA("RemoteEvent") then
        Events:FireServer("Open");
    end;
end;

local function resolveXpProgress(p16: any, p17: number, p18: any) -- Line: 102
    -- upvalues: PetStats (copy)
    local v19 = PetStats.XpForLevel(p18.level);
    local v20 = p18.level >= p18.levelCap and 1 or p18.xp / math.max(1, v19);
    local lastBar = p16.state.lastBar;
    local v21 = nil;
    local v22 = false;

    if lastBar and (lastBar.petId == p17 and p16.transition == nil) then
        if p18.level > lastBar.level then
            v21 = 0;
            v22 = true;
        elseif p18.level == lastBar.level then
            v21 = lastBar.fraction;
        end;
    end;

    p16.state.lastBar = {
        petId = p17,
        level = p18.level,
        fraction = v20
    };

    return v20, v21, v22;
end;

local function addTierPips(p23: userdata, p24: number, p25: number, p26: number, p27: number, p28: number) -- Line: 122
    -- upvalues: PetStats (copy), PetMenuTheme (copy)
    local v29 = p25 + math.round((p26 - 10) / 2);

    for i = 1, PetStats.MAX_ASCENSION do
        local v30 = p24 + (i - 1) * 14;
        local v31;

        if i <= p27 then
            local v32 = PetMenuTheme.Solid(p23, "Tier_" .. i, PetMenuTheme.GOLD, 0, p28);
            v32.Position = UDim2.fromOffset(v30, v29);
            v32.Size = UDim2.fromOffset(10, 10);
            local v33 = PetMenuTheme.Solid(v32, "Shade", PetMenuTheme.KEY_TINT_GOLD, 0, p28);
            v33.Position = UDim2.new(0, 0, 1, -2);
            v33.Size = UDim2.new(1, 0, 0, 2);
            PetMenuTheme.Solid(v32, "Shine", PetMenuTheme.WHITE, 0.45, p28).Size = UDim2.fromOffset(8, 2);
            v31 = i;
        else
            local v34 = PetMenuTheme.Blank(p23, "Tier_" .. i, p28);
            v34.Position = UDim2.fromOffset(v30, v29);
            v34.Size = UDim2.fromOffset(10, 10);
            PetMenuTheme.Chrome(v34, "tile", {
                tint = PetMenuTheme.SLOT_TINT
            }).skin.SliceScale = 1;
            v31 = i;
        end;
    end;
end;

local function decorateButtonWithUiIcon(p35: userdata, p36: userdata, p37: number, p38: number, p39: number) -- Line: 146
    -- upvalues: PetMenuTheme (copy)
    if p39 < 118 then
        return;
    end;

    local v40 = PetMenuTheme.UiIcon(p35, p37, p38, 18, 9);
    v40.AnchorPoint = Vector2.new(0, 0.5);
    v40.Position = UDim2.fromOffset(10, (math.round((p35.Size.Y.Offset - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP) / 2)));
    p36.TextXAlignment = Enum.TextXAlignment.Left;
    p36.Position = UDim2.fromOffset(34, 0);
    p36.Size = UDim2.new(1, -(42 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
end;

local function renderShowcase(p41: userdata, u42: any, p43: number, p44: number) -- Line: 160
    -- upvalues: PetMenuTheme (copy), PetBattleConfig (copy), decorateButtonWithUiIcon (copy)
    local data = u42.data;
    local petId = u42.petId;
    local size = u42.size;
    local text = size.text;
    local v45 = size.tier == "phonePortrait";
    local u46 = data.companionId == petId;
    local u47 = PetMenuTheme.LeashSlotOf(data, petId);
    local MAX_LEASH_SLOTS = PetBattleConfig.MAX_LEASH_SLOTS;
    local math_max_ret = math.max(12, text - 1);
    local math_min_ret = math.min(p43 - 8, 412);
    local math_round_ret = math.round((p43 - math_min_ret) / 2);
    local v48;

    if u47 == nil then
        v48 = MAX_LEASH_SLOTS <= #data.leash;
    else
        v48 = false;
    end;

    local v49 = MAX_LEASH_SLOTS * 44 + (MAX_LEASH_SLOTS - 1) * 6;
    local v50;

    if v48 then
        v50 = math_min_ret < v49 + 124;
    else
        v50 = v48;
    end;

    local v51 = p44 - (v50 and 94 or 44) - 2;

    if v48 then
        local v52;

        if v50 then
            v52 = v51 + 44 + 6;
        else
            v52 = v51;
        end;

        local v53;

        if v50 or v49 + 178 > math_min_ret then
            if v50 then
                v53 = v49 + 52 <= math_min_ret;
            else
                v53 = v50;
            end;
        else
            v53 = true;
        end;

        local v54 = v53 and 46 or 0;
        local v55 = v54 + v49;
        local v56;

        if v50 then
            v56 = math.round((p43 - v55) / 2);
        else
            v56 = math_round_ret;
        end;

        if v53 then
            local v57 = PetMenuTheme.Label(p41, "SwapWith", "Swap", PetMenuTheme.MUTED, math_max_ret, true, 9);
            v57.Position = UDim2.fromOffset(v56, v51);
            v57.Size = UDim2.fromOffset(v54 - 4, 44);
        end;

        for i = 1, MAX_LEASH_SLOTS do
            local v58 = data.leash[i];
            local v59 = PetMenuTheme.IconButton(p41, "Swap_" .. i, 44, false, false, u42.hoverTick, 9);
            v59.Position = UDim2.fromOffset(v56 + v54 + (i - 1) * 50, v51);

            if v58 then
                local v60 = PetMenuTheme.ItemIcon(v59, v58.id, 30, 10);
                local v61 = PetMenuTheme.FaceCenter(44, 44);
                v60.AnchorPoint = Vector2.new(0.5, 0.5);
                v60.Position = UDim2.fromOffset(v61.X, v61.Y);
            end;

            local v62 = PetMenuTheme.Blank(v59, "Idx", 11);
            v62.AnchorPoint = Vector2.new(1, 0);
            v62.Position = UDim2.new(1, -(PetMenuTheme.BTN_SHADOW + 1), 0, 2);
            v62.Size = UDim2.fromOffset(14, 14);
            PetMenuTheme.Chrome(v62, "tile", {
                tint = PetMenuTheme.SLOT_TINT
            }).skin.SliceScale = 1;
            local v63 = PetMenuTheme.Label(v62, "N", tostring(i), PetMenuTheme.GOLD, 10, true, 12);
            v63.TextXAlignment = Enum.TextXAlignment.Center;
            v63.Size = UDim2.fromScale(1, 1);
            v59.Activated:Connect(function() -- Line: 217
                -- upvalues: PetMenuTheme (ref), u42 (copy), i (copy), petId (copy)
                PetMenuTheme.PlayClick();
                u42.send("MenuLeashSet", i, petId);
            end);
            local _ = i;
        end;

        if not v50 then
            math_round_ret = math_round_ret + v55 + 8;
        end;

        if not v50 then
            math_min_ret = math_min_ret - v55 - 8;
        end;

        local v64;

        if u46 then
            v64 = math_min_ret >= 146 and "Rest Companion" or "Rest";
        else
            v64 = math_min_ret >= 136 and "Walk With Me" or "Walk";
        end;

        local v65, v66 = PetMenuTheme.Button(p41, "CompanionToggle", v64, u46 and "gold" or "dark", math_max_ret, u42.hoverTick, 6);
        v65.Position = UDim2.fromOffset(math_round_ret, v52);
        v65.Size = UDim2.fromOffset(math_min_ret, 44);
        decorateButtonWithUiIcon(v65, v66, u46 and 1 or 0, 1, math_min_ret);
        v65.Activated:Connect(function() -- Line: 232
            -- upvalues: PetMenuTheme (ref), u42 (copy), u46 (copy), petId (copy)
            PetMenuTheme.PlayClick();
            u42.send("MenuCompanionSet", u46 and 0 or petId);
        end);
    else
        local math_floor_ret = math.floor((math_min_ret - 8) / 2);
        local v67 = math_min_ret - math_floor_ret - 8;

        if u47 then
            local v68 = math.round(math_max_ret * 16 * 0.56) + 40 <= math_floor_ret;
            local v69, v70 = PetMenuTheme.Button(p41, "TeamLeave", v68 and "Remove from Team" or "Remove", "dark", math_max_ret, u42.hoverTick, 6);
            v69.Position = UDim2.fromOffset(math_round_ret, v51);
            v69.Size = UDim2.fromOffset(math_floor_ret, 44);
            decorateButtonWithUiIcon(v69, v70, 2, 1, math_floor_ret);
            v69.Activated:Connect(function() -- Line: 246
                -- upvalues: PetMenuTheme (ref), u42 (copy), u47 (copy)
                PetMenuTheme.PlayClick();
                u42.send("MenuLeashSet", u47, nil);
            end);
        else
            local v71, v72 = PetMenuTheme.Button(p41, "TeamJoin", math_floor_ret >= 122 and "Add to Team" or "+ Team", "go", math_max_ret, u42.hoverTick, 6);
            v71.Position = UDim2.fromOffset(math_round_ret, v51);
            v71.Size = UDim2.fromOffset(math_floor_ret, 44);
            decorateButtonWithUiIcon(v71, v72, 2, 1, math_floor_ret);
            v71.Activated:Connect(function() -- Line: 256
                -- upvalues: PetMenuTheme (ref), u42 (copy), data (copy), petId (copy)
                PetMenuTheme.PlayClick();
                u42.send("MenuLeashSet", #data.leash + 1, petId);
            end);
        end;

        local v73;

        if u46 then
            v73 = v67 >= 146 and "Rest Companion" or "Rest";
        else
            v73 = v67 >= 136 and "Walk With Me" or "Walk";
        end;

        local v74, v75 = PetMenuTheme.Button(p41, "CompanionToggle", v73, u46 and "gold" or "dark", math_max_ret, u42.hoverTick, 6);
        v74.Position = UDim2.fromOffset(math_round_ret + math_floor_ret + 8, v51);
        v74.Size = UDim2.fromOffset(v67, 44);
        decorateButtonWithUiIcon(v74, v75, u46 and 1 or 0, 1, v67);
        v74.Activated:Connect(function() -- Line: 269
            -- upvalues: PetMenuTheme (ref), u42 (copy), u46 (copy), petId (copy)
            PetMenuTheme.PlayClick();
            u42.send("MenuCompanionSet", u46 and 0 or petId);
        end);
    end;

    local v76 = data.claimedRaccoon ~= true;
    local math_max_ret2 = math.max(76, v51 - (v76 and 50 or 0) - 6);

    if v76 then
        local math_min_ret2 = math.min(p43 - 8, 292);
        local v77 = not v45 and 4 or math.round((p43 - math_min_ret2) / 2);
        local v78 = u42.state.claimPending == true;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "ClaimRaccoonPill";
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Selectable = true;
        TextButton.Active = not v78;
        TextButton.Position = UDim2.fromOffset(v77, v51 - 50);
        TextButton.Size = UDim2.fromOffset(math_min_ret2, 44);
        TextButton.ZIndex = 10;
        TextButton.Parent = p41;
        local Chrome = PetMenuTheme.Chrome;
        local v79 = {};
        local v80;

        if v78 then
            v80 = PetMenuTheme.BUTTON_TINTS.disabled;
        else
            v80 = PetMenuTheme.KEY_TINT_ON;
        end;

        v79.tint = v80;
        v79.hoverFn = u42.hoverTick;
        v79.press = not v78;
        Chrome(TextButton, "raised", v79);
        local v81 = PetMenuTheme.ItemIcon(TextButton, 17108, 30, 11);
        v81.AnchorPoint = Vector2.new(0, 0.5);
        v81.Position = UDim2.fromOffset(8, (math.round((44 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP) / 2)));
        local v82 = PetMenuTheme.Label(TextButton, "Text", v78 and "Claiming Maestro Raccoon..." or (math_min_ret2 >= 256 and "Claim Free 4-Star: Maestro Raccoon" or "Claim Free: Maestro Raccoon"), PetMenuTheme.WHITE, math.max(11, text - 2), true, 12);
        v82.Position = UDim2.fromOffset(44, 0);
        v82.Size = UDim2.new(1, -(50 + PetMenuTheme.BTN_SHADOW), 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        PetMenuTheme.TextShadow(v82);
        TextButton.Activated:Connect(function() -- Line: 316
            -- upvalues: u42 (copy), PetMenuTheme (ref)
            if u42.state.claimPending then
                return;
            end;

            u42.state.claimPending = true;
            PetMenuTheme.PlayClick();
            u42.render();
            u42.send("MenuClaimRaccoon");
        end);
    end;

    if math_max_ret2 >= 112 and (u47 ~= nil or u46) then
        local v83 = 4;

        if u47 then
            local v84 = PetMenuTheme.Slot(p41, "TeamBadge", PetMenuTheme.SLOT_TINT, 9);
            v84.Position = UDim2.fromOffset(v83, 4);
            v84.Size = UDim2.fromOffset(88, 24);
            local v85 = PetMenuTheme.UiIcon(v84, 2, 1, 14, 10);
            v85.AnchorPoint = Vector2.new(0, 0.5);
            v85.Position = UDim2.new(0, 6, 0.5, 0);
            local v86 = PetMenuTheme.Label(v84, "T", "Team " .. tostring(u47), PetMenuTheme.GOLD, 11, true, 10);
            v86.Position = UDim2.fromOffset(24, 0);
            v86.Size = UDim2.new(1, -28, 1, 0);
            v83 = v83 + 94;
        end;

        if u46 then
            local v87 = PetMenuTheme.Slot(p41, "WalkBadge", PetMenuTheme.SLOT_TINT, 9);
            v87.Position = UDim2.fromOffset(v83, 4);
            v87.Size = UDim2.fromOffset(86, 24);
            local v88 = PetMenuTheme.UiIcon(v87, 0, 1, 14, 10);
            v88.AnchorPoint = Vector2.new(0, 0.5);
            v88.Position = UDim2.new(0, 6, 0.5, 0);
            local v89 = PetMenuTheme.Label(v87, "T", "Walking", PetMenuTheme.LIME, 11, true, 10);
            v89.Position = UDim2.fromOffset(24, 0);
            v89.Size = UDim2.new(1, -28, 1, 0);
        end;
    end;

    local v90;

    if v45 or #data.ownedBattleIds <= 1 then
        v90 = p43 - 24;
    else
        v90 = math.max(64, p43 - 112);
    end;

    local v91 = math.min(v90 * 0.85, math_max_ret2 * 0.78) / 16;
    local v92 = math.floor(v91) * 16;
    local math_clamp_ret = math.clamp(v92, 64, 192);
    local math_round_ret2 = math.round(p43 / 2);
    local math_round_ret3 = math.round((math_max_ret2 - math_clamp_ret) * 0.44);
    local math_max_ret3 = math.max(6, math_round_ret3);
    local math_round_ret4 = math.round(math_clamp_ret * 1.45);
    local math_min_ret2 = math.min(p43 - 16, 248);
    local math_clamp_ret2 = math.clamp(math_round_ret4, 104, math_min_ret2);
    local math_round_ret5 = math.round(math_clamp_ret2 * 0.34);
    local math_max_ret4 = math.max(0, math_max_ret2 - math_round_ret5);
    local v93 = math_max_ret3 + math.round(math_clamp_ret * 0.74);
    local math_min_ret3 = math.min(math_max_ret4, v93);
    local v94 = PetMenuTheme.OrbitRing(p41, math_clamp_ret2, 5);
    v94.ScaleType = Enum.ScaleType.Stretch;
    v94.ImageTransparency = 0.14;
    v94.Position = UDim2.fromOffset(math.round(math_round_ret2 - math_clamp_ret2 / 2), math_min_ret3);
    v94.Size = UDim2.fromOffset(math_clamp_ret2, math_round_ret5);
    local v95 = PetMenuTheme.PetSprite(p41, petId, math_clamp_ret, u42.animated, 8);
    v95.Position = UDim2.fromOffset(math.round(math_round_ret2 - math_clamp_ret / 2), math_max_ret3);

    if u42.transition == "pet" then
        PetMenuTheme.Pop(v95, 0.8);
    end;

    if #data.ownedBattleIds > 1 and not v45 then
        local math_round_ret6 = math.round(math_max_ret3 + math_clamp_ret * 0.5 - 22);
        local math_max_ret5 = math.max(4, math_max_ret2 - 48);
        local math_clamp_ret3 = math.clamp(math_round_ret6, 4, math_max_ret5);

        for _, v in ipairs({ -1, 1 }) do
            local v96 = PetMenuTheme.IconButton(p41, v < 0 and "PrevPet" or "NextPet", 44, false, true, u42.hoverTick, 10);
            v96.Position = UDim2.fromOffset(v < 0 and 4 or p43 - 48, math_clamp_ret3);
            local v97 = PetMenuTheme.Label(v96, "Arrow", v < 0 and "<" or ">", PetMenuTheme.WHITE, 18, true, 11);
            v97.TextXAlignment = Enum.TextXAlignment.Center;
            v97.Position = UDim2.fromOffset(-2, -2);
            v97.Size = UDim2.fromScale(1, 1);
            PetMenuTheme.TextShadow(v97);
            v96.Activated:Connect(function() -- Line: 387
                -- upvalues: u42 (copy), v (copy)
                u42.stepPet(v);
            end);
        end;
    end;
end;

local function renderLevelDrawer(p98: userdata, u99: any, p100: number, p101: number) -- Line: 398
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), u4 (copy), resolveXpProgress (copy), addTierPips (copy), u3 (copy), PetStats (copy), MATS (copy), SEED_NAMES (copy)
    local data = u99.data;
    local petId = u99.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v102 = PetMenuTheme.StatsOf(data, petId);
    local size = u99.size;
    local text = size.text;
    local v103 = size.compact and 10 or 14;
    local math_max_ret = math.max(v103, u4);
    local v104 = p100 - v103 - math_max_ret;
    local math_min_ret = math.min(v104, 168);
    local v105 = PetMenuTheme.Button(p98, "BackToStats", "< Back to Stats", "ghost", math.max(12, text - 1), u99.hoverTick, 6);
    v105.Position = UDim2.fromOffset(v103, v103);
    v105.Size = UDim2.fromOffset(math_min_ret, 44);
    v105.Activated:Connect(function() -- Line: 414
        -- upvalues: PetMenuTheme (ref), u99 (copy)
        PetMenuTheme.PlayClick();
        u99.state.detailsLevelDrawer = false;
        u99.render();
    end);

    if math_min_ret + 96 <= v104 then
        local v106 = PetMenuTheme.Label(p98, "DrawerTag", "Level & Ascend", PetMenuTheme.MUTED, math.max(11, text - 2), true, 8);
        v106.TextXAlignment = Enum.TextXAlignment.Right;
        v106.Position = UDim2.fromOffset(v103 + math_min_ret + 8, v103);
        v106.Size = UDim2.fromOffset(v104 - math_min_ret - 8, 44);
    end;

    local v107 = v103 + 50;
    PetMenuTheme.Hairline(p98, v103, v107, v104, 1);
    local v108 = PetMenuTheme.Scroller(p98, "LevelDrawerScroll", false, 7);
    v108.Position = UDim2.fromOffset(v103, v107 + 8);
    v108.Size = UDim2.fromOffset(v104, (math.max(60, p101 - v107 - math_max_ret - 8)));
    local v109 = v104 - 8;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = v108;
    local u110 = 0;

    local function nextOrder() -- Line: 440
        -- upvalues: u110 (ref)
        u110 = u110 + 1;

        return u110;
    end;

    local v111, v112, v113 = resolveXpProgress(u99, petId, v102);
    local v114 = (v102.level < v102.levelCap and 22 or 2) + 44;
    local v115 = PetMenuTheme.Blank(v108, "LevelBlock", 8);
    v115.Size = UDim2.fromOffset(v109, v114);
    u110 = u110 + 1;
    v115.LayoutOrder = u110;
    local v116 = PetMenuTheme.Label(v115, "LvTitle", string.format("Lv. %d / %d", v102.level, v102.levelCap), PetMenuTheme.TEXT, size.head + 2, true, 8);
    v116.Position = UDim2.fromOffset(0, 0);
    v116.Size = UDim2.fromOffset(math.max(110, v109 - 74), 26);

    if v113 then
        PetMenuTheme.Pop(v116, 1.2);
    end;

    addTierPips(v115, v109 - u3, 0, 26, v102.ascension, 8);
    PetMenuTheme.ProgressBar(v115, 0, 34, v109, 10, v111, v112, PetMenuTheme.LIME);

    if v102.level < v102.levelCap then
        local v117 = PetStats.XpForLevel(v102.level);
        local v118 = PetMenuTheme.Label(v115, "XpSub", string.format("XP: %s / %s", PetMenuTheme.Commas(v102.xp), PetMenuTheme.Commas(v117)), PetMenuTheme.MUTED, math.max(11, text - 2), false, 8);
        v118.Position = UDim2.fromOffset(0, 48);
        v118.Size = UDim2.fromOffset(v109, 18);
    end;

    local v119 = PetMenuTheme.Hairline(v108, 0, 0, v109, 1);
    u110 = u110 + 1;
    v119.LayoutOrder = u110;
    local v120 = PetMenuTheme.MaterialsOf(data);

    if v102.level >= PetStats.MAX_LEVEL then
        local v121 = PetMenuTheme.Label(v108, "MaxHead", string.format("Max Level (Lv. %d, Tier %d)", PetStats.MAX_LEVEL, v102.ascension), PetMenuTheme.GOLD, size.head, true, 8);
        v121.Size = UDim2.fromOffset(v109, size.head + 6);
        u110 = u110 + 1;
        v121.LayoutOrder = u110;
        local v122 = PetMenuTheme.Wrapped(v108, "MaxNote", "This pet has reached maximum level. Raise its Traces, equip a Starlight Charm, and enhance its Artifacts to push its power further.", PetMenuTheme.MUTED, math.max(12, text - 1), false, 8);
        v122.AutomaticSize = Enum.AutomaticSize.Y;
        v122.Size = UDim2.fromOffset(v109, 0);
        u110 = u110 + 1;
        v122.LayoutOrder = u110;

        return;
    end;

    if v102.level < v102.levelCap or v102.ascension >= PetStats.MAX_ASCENSION then
        local v123 = PetStats.BooksToCap(v102.level, v102.xp, v102.levelCap);
        local treats = v120.treats;
        local v124 = PetMenuTheme.Label(v108, "LvHead", string.format("Level Up (Cap Lv. %d)", v102.levelCap), PetMenuTheme.TEXT, size.head, true, 8);
        v124.Size = UDim2.fromOffset(v109, size.head + 6);
        u110 = u110 + 1;
        v124.LayoutOrder = u110;
        local v125 = PetMenuTheme.Wrapped(v108, "BookInfo", string.format("Each Guide gives %s XP. %s %s to reach Lv. %d.", PetMenuTheme.Commas(PetStats.BOOK_XP), PetMenuTheme.Commas(v123), v123 == 1 and "Guide" or "Guides", v102.levelCap), PetMenuTheme.MUTED, math.max(12, text - 1), false, 8);
        v125.AutomaticSize = Enum.AutomaticSize.Y;
        v125.Size = UDim2.fromOffset(v109, 0);
        u110 = u110 + 1;
        v125.LayoutOrder = u110;
        local v126 = PetMenuTheme.MaterialRow(v108, "GuideMat", {
            {
                label = "Traveler\'s Pet Guide",
                id = MATS.GUIDE,
                have = treats,
                need = treats < 1 and 1 or nil
            }
        }, 0, v109, text, 8);
        u110 = u110 + 1;
        v126.LayoutOrder = u110;

        if treats >= 1 then
            local math_min_ret2 = math.min(treats, v123);
            local v127 = PetStats.SimulateBooks(v102.level, v102.xp, v102.levelCap, math_min_ret2);
            local math_max_ret2 = math.max(12, text - 1);

            if math_min_ret2 == 1 then
                local v128 = PetMenuTheme.Button(v108, "Use1Btn", "Use 1", "go", text, u99.hoverTick, 6);
                v128.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v128.LayoutOrder = u110;
                v128.Activated:Connect(function() -- Line: 585
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 1);
                end);
            elseif math_min_ret2 < 5 then
                local v129 = PetMenuTheme.Blank(v108, "GuideBtnRow", 8);
                v129.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v129.LayoutOrder = u110;
                local math_floor_ret = math.floor((v109 - 8) * 0.42);
                local v130 = PetMenuTheme.Button(v129, "Use1Btn", "Use 1", "go", math_max_ret2, u99.hoverTick, 6);
                v130.Position = UDim2.fromOffset(0, 0);
                v130.Size = UDim2.fromOffset(math_floor_ret, 44);
                v130.Activated:Connect(function() -- Line: 600
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 1);
                end);
                local v131 = PetMenuTheme.Button(v129, "UseMaxBtn", string.format("Use Max (Lv.%d)", v127), "primary", math_max_ret2, u99.hoverTick, 6);
                v131.Position = UDim2.fromOffset(math_floor_ret + 8, 0);
                v131.Size = UDim2.fromOffset(v109 - 8 - math_floor_ret, 44);
                v131.Activated:Connect(function() -- Line: 608
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy), math_min_ret2 (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, math_min_ret2);
                end);
            elseif math_min_ret2 == 5 then
                local v132 = PetMenuTheme.Blank(v108, "GuideBtnRow", 8);
                v132.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v132.LayoutOrder = u110;
                local math_floor_ret = math.floor((v109 - 8) * 0.42);
                local v133 = PetMenuTheme.Button(v132, "Use1Btn", "Use 1", "go", math_max_ret2, u99.hoverTick, 6);
                v133.Position = UDim2.fromOffset(0, 0);
                v133.Size = UDim2.fromOffset(math_floor_ret, 44);
                v133.Activated:Connect(function() -- Line: 623
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 1);
                end);
                local v134 = PetMenuTheme.Button(v132, "Use5Btn", string.format("Use 5 (Lv.%d)", v127), "primary", math_max_ret2, u99.hoverTick, 6);
                v134.Position = UDim2.fromOffset(math_floor_ret + 8, 0);
                v134.Size = UDim2.fromOffset(v109 - 8 - math_floor_ret, 44);
                v134.Activated:Connect(function() -- Line: 631
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 5);
                end);
            elseif v109 >= 332 then
                local v135 = PetMenuTheme.Blank(v108, "GuideBtnRow", 8);
                v135.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v135.LayoutOrder = u110;
                local v136 = PetMenuTheme.Button(v135, "Use1Btn", "Use 1", "go", math_max_ret2, u99.hoverTick, 6);
                v136.Position = UDim2.fromOffset(0, 0);
                v136.Size = UDim2.fromOffset(84, 44);
                v136.Activated:Connect(function() -- Line: 649
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 1);
                end);
                local v137 = PetMenuTheme.Button(v135, "Use5Btn", "Use 5", "go", math_max_ret2, u99.hoverTick, 6);
                v137.Position = UDim2.fromOffset(90, 0);
                v137.Size = UDim2.fromOffset(84, 44);
                v137.Activated:Connect(function() -- Line: 657
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 5);
                end);
                local v138 = PetMenuTheme.Button(v135, "UseMaxBtn", string.format("Use Max (Lv.%d)", v127), "primary", math_max_ret2, u99.hoverTick, 6);
                v138.Position = UDim2.fromOffset(180, 0);
                v138.Size = UDim2.fromOffset(v109 - 84 - 84 - 12, 44);
                v138.Activated:Connect(function() -- Line: 665
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy), math_min_ret2 (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, math_min_ret2);
                end);
            else
                local v139 = PetMenuTheme.Blank(v108, "GuideBtnRow1", 8);
                v139.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v139.LayoutOrder = u110;
                local math_floor_ret = math.floor((v109 - 6) / 2);
                local v140 = PetMenuTheme.Button(v139, "Use1Btn", "Use 1", "go", math_max_ret2, u99.hoverTick, 6);
                v140.Position = UDim2.fromOffset(0, 0);
                v140.Size = UDim2.fromOffset(math_floor_ret, 44);
                v140.Activated:Connect(function() -- Line: 678
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 1);
                end);
                local v141 = PetMenuTheme.Button(v139, "Use5Btn", "Use 5", "go", math_max_ret2, u99.hoverTick, 6);
                v141.Position = UDim2.fromOffset(math_floor_ret + 6, 0);
                v141.Size = UDim2.fromOffset(v109 - math_floor_ret - 6, 44);
                v141.Activated:Connect(function() -- Line: 686
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, 5);
                end);
                local v142 = PetMenuTheme.Button(v108, "UseMaxBtn", string.format("Use Max (Lv.%d)", v127), "primary", math_max_ret2, u99.hoverTick, 6);
                v142.Size = UDim2.fromOffset(v109, 44);
                u110 = u110 + 1;
                v142.LayoutOrder = u110;
                v142.Activated:Connect(function() -- Line: 694
                    -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy), math_min_ret2 (copy)
                    PetMenuTheme.PlayClick();
                    u99.send("MenuLevelUp", petId, math_min_ret2);
                end);
            end;

            return;
        end;

        local v143 = PetMenuTheme.Button(v108, "GetGuidesBtn", "Get Pet Guides in Trials", "dark", math.max(12, text - 1), u99.hoverTick, 6);
        v143.Size = UDim2.fromOffset(v109, 44);
        u110 = u110 + 1;
        v143.LayoutOrder = u110;
        v143.Activated:Connect(function() -- Line: 570
            -- upvalues: PetMenuTheme (ref), u99 (copy)
            PetMenuTheme.PlayClick();
            u99.openTrials();
        end);

        return;
    end;

    local v144 = PetStats.AscensionCostOf(v102.ascension);

    if not v144 then
        return;
    end;

    local v145 = PetBattleConfig.TOME_BY_ELEMENT[Pet.element] or MATS.TOME_FIRE;
    local v146 = (SEED_NAMES[Pet.element] or Pet.element) .. " Tome";
    local cores = v120.cores;
    local v147 = v120.seeds[Pet.element] or 0;
    local crests = v120.crests;
    local v148;

    if v144.cores <= cores and v144.tomes <= v147 then
        v148 = v144.crests <= crests;
    else
        v148 = false;
    end;

    local v149 = PetMenuTheme.Label(v108, "AscHead", string.format("Ascend to Tier %d", v102.ascension + 1), PetMenuTheme.GOLD, size.head, true, 8);
    v149.Size = UDim2.fromOffset(v109, size.head + 6);
    u110 = u110 + 1;
    v149.LayoutOrder = u110;
    local v150 = PetMenuTheme.Wrapped(v108, "AscInfo", string.format("Raises level cap to Lv. %d and Trace cap to Lv. %d, and increases base HP, ATK, and DEF.", v144.nextCap, v144.nextTraceCap), PetMenuTheme.TEXT, math.max(12, text - 1), false, 8);
    v150.AutomaticSize = Enum.AutomaticSize.Y;
    v150.Size = UDim2.fromOffset(v109, 0);
    u110 = u110 + 1;
    v150.LayoutOrder = u110;
    local v151 = {
        {
            label = "Ascension Core",
            id = MATS.CORE,
            have = cores,
            need = v144.cores
        },
        {
            id = v145,
            label = v146,
            have = v147,
            need = v144.tomes
        }
    };

    if v144.crests > 0 and v109 >= 340 then
        table.insert(v151, {
            label = "Warden Crest",
            id = MATS.CREST,
            have = crests,
            need = v144.crests
        });
    end;

    local v152 = PetMenuTheme.MaterialRow(v108, "AscMats1", v151, 0, v109, text, 8);
    u110 = u110 + 1;
    v152.LayoutOrder = u110;

    if v144.crests > 0 and v109 < 340 then
        local v153 = PetMenuTheme.MaterialRow(v108, "AscMats2", {
            {
                label = "Warden Crest",
                id = MATS.CREST,
                have = crests,
                need = v144.crests
            }
        }, 0, v109, text, 8);
        u110 = u110 + 1;
        v153.LayoutOrder = u110;
    end;

    if v148 then
        local v154 = PetMenuTheme.Button(v108, "AscendBtn", string.format("Ascend to Tier %d", v102.ascension + 1), "go", text, u99.hoverTick, 6);
        v154.Size = UDim2.fromOffset(v109, 44);
        u110 = u110 + 1;
        v154.LayoutOrder = u110;
        v154.Activated:Connect(function() -- Line: 529
            -- upvalues: PetMenuTheme (ref), u99 (copy), petId (copy)
            PetMenuTheme.PlayClick();
            u99.send("MenuAscend", petId);
        end);
    else
        local v155 = PetMenuTheme.Button(v108, "GetAscBtn", "Get Materials in Trials", "dark", math.max(12, text - 1), u99.hoverTick, 6);
        v155.Size = UDim2.fromOffset(v109, 44);
        u110 = u110 + 1;
        v155.LayoutOrder = u110;
        v155.Activated:Connect(function() -- Line: 537
            -- upvalues: PetMenuTheme (ref), u99 (copy)
            PetMenuTheme.PlayClick();
            u99.openTrials();
        end);
    end;
end;

local function buildIdentityAndLevel(p156: userdata, u157: any, p158: number, p159: number, p160: number) -- Line: 706
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), u2 (copy), resolveXpProgress (copy), addTierPips (copy), u3 (copy), GameAudio (copy)
    local data = u157.data;
    local petId = u157.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v161 = PetMenuTheme.RosterEntryOf(data, petId);
    local v162 = PetMenuTheme.StatsOf(data, petId);
    local size = u157.size;
    local text = size.text;
    local head = size.head;
    local u163 = PetMenuTheme.PetName(data, petId);
    local v164 = PetBattleConfig.Rarity(petId);
    local v165;

    if v161 == nil then
        v165 = false;
    else
        v165 = v161.starter == true;
    end;

    if u157.state.renaming then
        local math_max_ret = math.max(80, p160 - 62 - 68 - 10);
        local v166 = PetMenuTheme.Slot(p156, "RenameWell", PetMenuTheme.SLOT_TINT_ON, 8);
        v166.Position = UDim2.fromOffset(p158, p159);
        v166.Size = UDim2.fromOffset(math_max_ret, 44);
        local TextBox = Instance.new("TextBox");
        TextBox.Name = "NameBox";
        TextBox.BackgroundTransparency = 1;
        TextBox.ClearTextOnFocus = false;
        TextBox.FontFace = PetMenuTheme.FONT_BOLD;
        TextBox.PlaceholderText = "New name";
        TextBox.PlaceholderColor3 = PetMenuTheme.MUTED;
        TextBox.Text = u163;
        TextBox.TextColor3 = PetMenuTheme.TEXT;
        TextBox.TextSize = text + 1;
        TextBox.TextXAlignment = Enum.TextXAlignment.Left;
        TextBox.Position = UDim2.fromOffset(10, 0);
        TextBox.Size = UDim2.new(1, -20, 1, 0);
        TextBox.ZIndex = 9;
        TextBox.Parent = v166;
        local v167 = PetMenuTheme.Button(p156, "SaveNameBtn", "Save", "go", math.max(12, text - 1), u157.hoverTick, 6);
        v167.Position = UDim2.fromOffset(p158 + math_max_ret + 5, p159);
        v167.Size = UDim2.fromOffset(62, 44);
        local v168 = PetMenuTheme.Button(p156, "CancelNameBtn", "Cancel", "dark", math.max(12, text - 1), u157.hoverTick, 6);
        v168.Position = UDim2.fromOffset(p158 + math_max_ret + 62 + 10, p159);
        v168.Size = UDim2.fromOffset(68, 44);
        local u169 = false;

        local function commit() -- Line: 756
            -- upvalues: u169 (ref), TextBox (copy), u157 (copy), u163 (copy), petId (copy), PetBattleConfig (ref)
            if u169 then
                return;
            end;

            u169 = true;
            local Text = TextBox.Text;
            u157.state.renaming = false;

            if Text:find("%S") and Text ~= u163 then
                u157.send("MenuRename", petId, Text:sub(1, PetBattleConfig.MAX_CAGE_NAME));
            end;

            u157.render();
        end;

        v167.Activated:Connect(function() -- Line: 766
            -- upvalues: PetMenuTheme (ref), commit (copy)
            PetMenuTheme.PlayClick();
            commit();
        end);
        TextBox.FocusLost:Connect(function(p170) -- Line: 770
            -- upvalues: commit (copy)
            if p170 then
                commit();
            end;
        end);
        v168.Activated:Connect(function() -- Line: 773
            -- upvalues: u169 (ref), PetMenuTheme (ref), u157 (copy)
            u169 = true;
            PetMenuTheme.PlayClick();
            u157.state.renaming = false;
            u157.render();
        end);
        task.defer(function() -- Line: 779
            -- upvalues: TextBox (copy)
            if TextBox.Parent then
                TextBox:CaptureFocus();
            end;
        end);
    else
        local v171 = PetMenuTheme.Label(p156, "PetName", u163, PetMenuTheme.TEXT, head + 4, true, 8);
        v171.Position = UDim2.fromOffset(p158, p159);
        v171.Size = UDim2.fromOffset(math.max(80, p160 - 50), 44);
        local v172 = PetMenuTheme.IconButton(p156, "RenameBtn", 44, false, false, u157.hoverTick, 9);
        v172.Position = UDim2.fromOffset(p158 + p160 - 44, p159);
        local v173 = PetMenuTheme.V3Icon(v172, "rename", 22, 10);
        local v174 = PetMenuTheme.FaceCenter(44, 44);
        v173.AnchorPoint = Vector2.new(0.5, 0.5);
        v173.Position = UDim2.fromOffset(v174.X, v174.Y);
        v172.Activated:Connect(function() -- Line: 793
            -- upvalues: PetMenuTheme (ref), u157 (copy)
            PetMenuTheme.PlayClick();
            u157.state.renaming = true;
            u157.render();
        end);
    end;

    local v175 = p159 + 46;
    local v176 = PetMenuTheme.ElementChip(p156, Pet.element, math.max(11, text - 2), 8);
    v176.Position = UDim2.fromOffset(p158, v175);
    local Offset = v176.Size.X.Offset;
    local v177;

    if v165 then
        local v178 = v161 and v161.starter and "Starter" or "Bound";
        v177 = math.round(#v178 * 6.5) + 14;
        local v179 = PetMenuTheme.Slot(p156, "BoundTag", PetMenuTheme.SLOT_TINT, 8);
        v179.Position = UDim2.fromOffset(p158 + p160 - v177, v175 + 1);
        v179.Size = UDim2.fromOffset(v177, 20);
        local v180 = PetMenuTheme.Label(v179, "T", v178, PetMenuTheme.GOLD, 10, true, 9);
        v180.TextXAlignment = Enum.TextXAlignment.Center;
        v180.Size = UDim2.fromScale(1, 1);
    else
        v177 = 0;
    end;

    local string_rep_ret = string.rep("★", v164);
    local v181 = v164 * 12 + 4;
    local v182 = p158 + p160 - v177 - (v177 > 0 and 6 or 0) - v181;
    local v183 = PetMenuTheme.Label(p156, "Stars", string_rep_ret, PetMenuTheme.RarityColor(v164), math.max(12, text - 1), true, 8);
    v183.TextXAlignment = Enum.TextXAlignment.Right;
    v183.Position = UDim2.fromOffset(v182, v175);
    v183.Size = UDim2.fromOffset(v181, 22);
    local v184;

    if u163 == Pet.name then
        v184 = Pet.role;
    else
        v184 = Pet.name .. " · " .. Pet.role;
    end;

    local v185 = p158 + Offset + 8;
    local math_max_ret = math.max(40, v182 - v185 - 6);
    local v186 = PetMenuTheme.Label(p156, "Role", v184, PetMenuTheme.MUTED, math.max(11, text - 2), false, 8);
    v186.Position = UDim2.fromOffset(v185, v175);
    v186.Size = UDim2.fromOffset(math_max_ret, 22);
    local v187 = v175 + 28;
    local v188 = PetMenuTheme.Slot(p156, "ElementSynergyStrip", PetMenuTheme.SLOT_TINT, 7);
    v188.Position = UDim2.fromOffset(p158, v187);
    v188.Size = UDim2.fromOffset(p160, 40);
    local v189 = PetMenuTheme.Label(v188, "Combos", "Combos: " .. (u2[Pet.element] or "Reacts with partner elements for bonus damage"), PetMenuTheme.GOLD, 10, true, 8);
    v189.Position = UDim2.fromOffset(8, 4);
    v189.Size = UDim2.new(1, -16, 0, 15);
    local v190 = PetMenuTheme.Label(v188, "DungeonAssist", "Dungeon Assist: Auto-fires " .. Pet.element .. " bolts every 4.2s & on [R] (Leash Slot 1)", Color3.fromRGB(116, 255, 186), 10, false, 8);
    v190.Position = UDim2.fromOffset(8, 20);
    v190.Size = UDim2.new(1, -16, 0, 15);
    local v191 = v187 + 46;
    local v192, v193, v194 = resolveXpProgress(u157, petId, v162);
    local string_format_ret = string.format("Lv. %d / %d", v162.level, v162.levelCap);
    local v195 = math.round(#string_format_ret * (text * 0.56)) + 8;
    local math_max_ret2 = math.max(82, v195);
    local v196 = PetMenuTheme.Label(p156, "Level", string_format_ret, PetMenuTheme.TEXT, text, true, 8);
    v196.Position = UDim2.fromOffset(p158, v191);
    v196.Size = UDim2.fromOffset(math_max_ret2, 22);

    if v194 then
        PetMenuTheme.Pop(v196, 1.2);
    end;

    addTierPips(p156, p158 + p160 - u3, v191, 22, v162.ascension, 8);
    local math_max_ret3 = math.max(36, p160 - math_max_ret2 - u3 - 16);
    PetMenuTheme.ProgressBar(p156, p158 + math_max_ret2 + 6, v191 + 7, math_max_ret3, 8, v192, v193, PetMenuTheme.LIME);
    local v197 = v191 + 32;
    local v198 = PetMenuTheme.Blank(p156, "DetailsToggle", 7);
    v198.Position = UDim2.fromOffset(p158, v197);
    v198.Size = UDim2.fromOffset(p160, 44);
    local math_floor_ret = math.floor((p160 - 6) / 2);

    for _, v in ipairs({
        {
            key = "stats",
            label = "Stats",
            px = 0,
            pw = math_floor_ret
        },
        {
            key = "abilities",
            label = "Abilities",
            px = math_floor_ret + 6,
            pw = p160 - math_floor_ret - 6
        }
    }) do
        local v199 = u157.state.detailsTab == v.key;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Tab_" .. v.key;
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.Selectable = true;
        TextButton.Position = UDim2.fromOffset(v.px, 0);
        TextButton.Size = UDim2.fromOffset(v.pw, 44);
        TextButton.ZIndex = 8;
        TextButton.Parent = v198;
        local Chrome = PetMenuTheme.Chrome;
        local v200 = {
            active = v199
        };
        local v201;

        if v199 then
            v201 = PetMenuTheme.KEY_TINT_ON;
        else
            v201 = PetMenuTheme.KEY_TINT;
        end;

        v200.tint = v201;
        v200.hoverFn = u157.hoverTick;
        Chrome(TextButton, "raised", v200);
        local v202 = PetMenuTheme.Label(TextButton, "Label", v.label, PetMenuTheme.WHITE, math.max(12, text - 1), true, 9);
        v202.TextXAlignment = Enum.TextXAlignment.Center;
        v202.Size = UDim2.new(1, -PetMenuTheme.BTN_SHADOW, 1, -(PetMenuTheme.BTN_SHADOW + PetMenuTheme.BTN_LIP));
        PetMenuTheme.TextShadow(v202);
        TextButton.Activated:Connect(function() -- Line: 904
            -- upvalues: u157 (copy), v (copy), GameAudio (ref)
            if u157.state.detailsTab == v.key then
                return;
            end;

            GameAudio.Play("TabSwitch");
            u157.state.detailsTab = v.key;
            u157.render();
        end);
    end;

    return v197 + 52;
end;

local function buildStatsOrAbilities(p203: userdata, u204: any, p205: number, p206: number, p207: number) -- Line: 916
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), PetStats (copy), PetCompanion (copy), openFyreflyCore (copy)
    local data = u204.data;
    local petId = u204.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v208 = PetMenuTheme.StatsOf(data, petId);
    local text = u204.size.text;

    if u204.state.detailsTab ~= "stats" then
        local v209 = {
            {
                key = "basic",
                tag = "Basic",
                isAbility = true,
                name = Pet.basic.name,
                lv = v208.traces.basic,
                summary = Pet.basic.summary
            },
            {
                key = "skill",
                tag = "Skill",
                isAbility = true,
                name = Pet.skill.name,
                lv = v208.traces.skill,
                summary = Pet.skill.summary
            },
            {
                key = "ultimate",
                tag = "Ultimate",
                isAbility = true,
                name = Pet.ultimate.name,
                lv = v208.traces.ultimate,
                summary = Pet.ultimate.summary
            },
            {
                key = "passive",
                tag = "Talent",
                isAbility = false,
                name = Pet.talentName,
                lv = v208.traces.passive,
                summary = Pet.talentSummary
            }
        };
        local v210 = 54 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP;

        for _, v in ipairs(v209) do
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "Ability_" .. v.key;
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundTransparency = 1;
            TextButton.BorderSizePixel = 0;
            TextButton.Text = "";
            TextButton.Selectable = true;
            TextButton.Position = UDim2.fromOffset(p205, p206);
            TextButton.Size = UDim2.fromOffset(p207, 54);
            TextButton.ZIndex = 8;
            TextButton.Parent = p203;
            PetMenuTheme.Chrome(TextButton, "raised", {
                tint = PetMenuTheme.KEY_TINT,
                hoverFn = u204.hoverTick
            });
            local v211 = PetMenuTheme.Slot(TextButton, "IconWrap", PetMenuTheme.SLOT_TINT, 9);
            v211.Position = UDim2.fromOffset(6, (math.round((v210 - 34) / 2)));
            v211.Size = UDim2.fromOffset(34, 34);

            if v.isAbility then
                local v212 = PetMenuTheme.AbilityIcon(v211, v.name, 24, 10);
                v212.AnchorPoint = Vector2.new(0.5, 0.5);
                v212.Position = UDim2.fromScale(0.5, 0.5);
            else
                local v213 = PetMenuTheme.PetIcon(v211, Pet.element, 20, 10);

                if v213 then
                    v213.AnchorPoint = Vector2.new(0.5, 0.5);
                    v213.Position = UDim2.fromScale(0.5, 0.5);
                end;
            end;

            local string_format_ret = string.format("%s · Lv.%d", v.tag, v.lv);
            local v214 = utf8.len(string_format_ret) or #string_format_ret;
            local v215 = math.round(v214 * 6.4) + 16;
            local v216 = PetMenuTheme.BTN_SHADOW + 6;
            local v217 = PetMenuTheme.Label(TextButton, "Name", v.name, PetMenuTheme.WHITE, math.max(12, text - 1), true, 9);
            v217.Position = UDim2.fromOffset(48, 5);
            v217.Size = UDim2.new(1, -(v215 + 48 + v216 + 6), 0, 18);
            PetMenuTheme.TextShadow(v217);
            local v218 = PetMenuTheme.Slot(TextButton, "LvBadge", PetMenuTheme.SLOT_TINT, 9);
            v218.Position = UDim2.new(1, -(v215 + v216), 0, 4);
            v218.Size = UDim2.fromOffset(v215, 20);
            local v219 = PetMenuTheme.Label(v218, "Lv", string_format_ret, PetMenuTheme.GOLD, math.max(10, text - 3), true, 10);
            v219.TextXAlignment = Enum.TextXAlignment.Center;
            v219.Size = UDim2.fromScale(1, 1);
            local v220 = PetMenuTheme.Label(TextButton, "Summary", v.summary, PetMenuTheme.TEXT, math.max(11, text - 3), false, 9);
            v220.Position = UDim2.fromOffset(48, 26);
            v220.Size = UDim2.new(1, -(48 + v216), 0, 16);
            TextButton.Activated:Connect(function() -- Line: 1093
                -- upvalues: PetMenuTheme (ref), u204 (copy), v (copy)
                PetMenuTheme.PlayClick();
                u204.state.selectedTrace = v.key;
                u204.state.traceDrawerOpen = true;
                u204.goSection("traces");
            end);
            p206 = p206 + 60;
        end;

        return p206;
    end;

    local v221 = {};
    local v222 = {
        key = "hp",
        label = "HP",
        val = PetMenuTheme.Commas(v208.hp)
    };
    local v223;

    if v208.hp - v208.baseHp > 0.5 then
        v223 = "+" .. PetMenuTheme.Commas(v208.hp - v208.baseHp);
    else
        v223 = nil;
    end;

    v222.extra = v223;
    local v224 = {
        key = "atk",
        label = "ATK",
        val = PetMenuTheme.Commas(v208.atk)
    };
    local v225;

    if v208.atk - v208.baseAtk > 0.5 then
        v225 = "+" .. PetMenuTheme.Commas(v208.atk - v208.baseAtk);
    else
        v225 = nil;
    end;

    v224.extra = v225;
    local v226 = {
        key = "def",
        label = "DEF",
        val = PetMenuTheme.Commas(v208.def)
    };
    local v227;

    if v208.def - v208.baseDef > 0.5 then
        v227 = "+" .. PetMenuTheme.Commas(v208.def - v208.baseDef);
    else
        v227 = nil;
    end;

    v226.extra = v227;
    local v228 = {
        key = "spd",
        label = "SPD",
        val = PetMenuTheme.Commas(v208.spd)
    };
    local v229;

    if v208.spd - v208.baseSpd > 0.5 then
        v229 = "+" .. PetMenuTheme.Commas(v208.spd - v208.baseSpd);
    else
        v229 = nil;
    end;

    v228.extra = v229;
    v221[1], v221[2], v221[3], v221[4], v221[5], v221[6] = v222, v224, v226, v228, {
    key = "critRate",
    label = "CRIT Rate",
    extra = nil,
    val = PetStats.SheetText(v208, "critRate")
}, {
    key = "critDmg",
    label = "CRIT DMG",
    extra = nil,
    val = PetStats.SheetText(v208, "critDmg")
};

    for i, v in ipairs(v221) do
        PetMenuTheme.StatRow(p203, "Stat_" .. v.key, v.key, v.label, v.val, v.extra, p206, p207, 24, math.max(12, text - 1), false, false, 8).Position = UDim2.fromOffset(p205, p206);
        p206 = p206 + 24;

        if i < #v221 then
            PetMenuTheme.Hairline(p203, p205, p206, p207, 1, PetMenuTheme.LINE, 0.86, 7);
            p206 = p206 + 1;
        end;
    end;

    local v230 = p206 + 8;
    local math_max_ret = math.max(12, text - 1);
    local v231;

    if petId == PetCompanion.METEORIC_PET_ID then
        v231 = PetMenuTheme.RosterEntryOf(data, petId) ~= nil and true or table.find(data.ownedBattleIds, petId) ~= nil;
    else
        v231 = false;
    end;

    if not v231 then
        local v232 = PetMenuTheme.Button(p203, "AllStatsBtn", "All Stats & Perk", "ghost", math_max_ret, u204.hoverTick, 6);
        v232.Position = UDim2.fromOffset(p205, v230);
        v232.Size = UDim2.fromOffset(p207, 44);
        v232.Activated:Connect(function() -- Line: 1022
            -- upvalues: PetMenuTheme (ref), u204 (copy)
            PetMenuTheme.PlayClick();
            u204.state.showAllStatsModal = true;
            u204.render();
        end);

        return v230 + 48;
    end;

    if p207 < 260 then
        local v233 = PetMenuTheme.Button(p203, "AllStatsBtn", "All Stats & Perk", "ghost", math_max_ret, u204.hoverTick, 6);
        v233.Position = UDim2.fromOffset(p205, v230);
        v233.Size = UDim2.fromOffset(p207, 44);
        v233.Activated:Connect(function() -- Line: 1003
            -- upvalues: PetMenuTheme (ref), u204 (copy)
            PetMenuTheme.PlayClick();
            u204.state.showAllStatsModal = true;
            u204.render();
        end);
        local v234 = v230 + 50;
        local v235 = PetMenuTheme.Button(p203, "OpenFyreflyCoreBtn", "Open Fyrefly Core", "go", math_max_ret, u204.hoverTick, 6);
        v235.Position = UDim2.fromOffset(p205, v234);
        v235.Size = UDim2.fromOffset(p207, 44);
        v235.Activated:Connect(function() -- Line: 1013
            -- upvalues: openFyreflyCore (ref), u204 (copy)
            openFyreflyCore(u204);
        end);

        return v234 + 48;
    end;

    local math_floor_ret = math.floor((p207 - 6) * 0.5);
    local v236 = p207 - 6 - math_floor_ret;
    local v237 = PetMenuTheme.Button(p203, "AllStatsBtn", "All Stats & Perk", "ghost", math_max_ret, u204.hoverTick, 6);
    v237.Position = UDim2.fromOffset(p205, v230);
    v237.Size = UDim2.fromOffset(math_floor_ret, 44);
    v237.Activated:Connect(function() -- Line: 985
        -- upvalues: PetMenuTheme (ref), u204 (copy)
        PetMenuTheme.PlayClick();
        u204.state.showAllStatsModal = true;
        u204.render();
    end);
    local v238 = PetMenuTheme.Button(p203, "OpenFyreflyCoreBtn", v236 >= 152 and "Open Fyrefly Core" or "Open Core", "go", math_max_ret, u204.hoverTick, 6);
    v238.Position = UDim2.fromOffset(p205 + math_floor_ret + 6, v230);
    v238.Size = UDim2.fromOffset(v236, 44);
    v238.Activated:Connect(function() -- Line: 995
        -- upvalues: openFyreflyCore (ref), u204 (copy)
        openFyreflyCore(u204);
    end);

    return v230 + 48;
end;

local function buildCharmPreviewCard(p239: userdata, u240: any, p241: number, p242: number, p243: number) -- Line: 1107
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), StarlightCharmsConfig (copy)
    local data = u240.data;
    local petId = u240.petId;
    local Pet = PetBattleConfig.GetPet(petId);
    local v244 = PetMenuTheme.RosterEntryOf(data, petId);
    local v245;

    if v244 and typeof(v244.charmUid) == "string" then
        v245 = v244.charmUid;
    else
        v245 = nil;
    end;

    local v246;

    if v245 and data.charms then
        v246 = data.charms[v245];
    else
        v246 = nil;
    end;

    local v247;

    if v246 then
        v247 = StarlightCharmsConfig.Get(v246.charmId);
    else
        v247 = nil;
    end;

    local text = u240.size.text;
    local v248 = 54 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP;
    local v249 = PetMenuTheme.BTN_SHADOW + 6;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "CharmPreviewCard";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.Position = UDim2.fromOffset(p241, p242);
    TextButton.Size = UDim2.fromOffset(p243, 54);
    TextButton.ZIndex = 8;
    TextButton.Parent = p239;
    PetMenuTheme.Chrome(TextButton, "raised", {
        tint = PetMenuTheme.KEY_TINT,
        hoverFn = u240.hoverTick
    });

    if v246 and v247 then
        local v250;

        if Pet == nil then
            v250 = false;
        else
            v250 = v247.role == Pet.role;
        end;

        local v251 = PetMenuTheme.Solid(TextButton, "RarityBar", PetMenuTheme.RarityColor(v247.rarity), 0, 9);
        v251.Position = UDim2.fromOffset(6, 6);
        v251.Size = UDim2.fromOffset(3, v248 - 12);
        PetMenuTheme.CharmSprite(TextButton, v247.id, 28, 38, 9).Position = UDim2.fromOffset(13, (math.round((v248 - 38) / 2)));
        local v252 = PetMenuTheme.Label(TextButton, "Name", v247.name, PetMenuTheme.WHITE, math.max(12, text - 1), true, 9);
        v252.Position = UDim2.fromOffset(49, 5);
        v252.Size = UDim2.new(1, -(115 + v249 + 6), 0, 18);
        PetMenuTheme.TextShadow(v252);
        local v253 = PetMenuTheme.Label(TextButton, "Meta", string.format("Lv.%d · S%d · %s", v246.level, v246.superimpose, v247.role), PetMenuTheme.TEXT, math.max(10, text - 3), false, 9);
        v253.Position = UDim2.fromOffset(49, 25);
        v253.Size = UDim2.new(1, -(115 + v249 + 6), 0, 16);
        local v254 = PetMenuTheme.Slot(TextButton, "MatchBadge", PetMenuTheme.SLOT_TINT, 9);
        v254.Position = UDim2.new(1, -(66 + v249), 0, (math.round((v248 - 24) / 2)));
        v254.Size = UDim2.fromOffset(66, 24);
        local v255;

        if v250 then
            v255 = PetMenuTheme.LIME;
        else
            v255 = PetMenuTheme.GOLD;
        end;

        local v256 = PetMenuTheme.Label(v254, "Match", v250 and "Active" or "Inactive", v255, math.max(10, text - 3), true, 10);
        v256.TextXAlignment = Enum.TextXAlignment.Center;
        v256.Size = UDim2.fromScale(1, 1);
    else
        local v257 = PetMenuTheme.V3Icon(TextButton, "charm", 24, 9);
        v257.AnchorPoint = Vector2.new(0, 0.5);
        v257.Position = UDim2.fromOffset(10, (math.round((54 - PetMenuTheme.BTN_SHADOW - PetMenuTheme.BTN_LIP) / 2)));
        local v258 = PetMenuTheme.Label(TextButton, "EmptyCharm", "No Starlight Charm equipped · Tap to equip", PetMenuTheme.WHITE, math.max(11, text - 2), false, 9);
        v258.Position = UDim2.fromOffset(42, 0);
        v258.Size = UDim2.new(1, -(42 + v249), 0, v248);
    end;

    TextButton.Activated:Connect(function() -- Line: 1173
        -- upvalues: PetMenuTheme (ref), u240 (copy)
        PetMenuTheme.PlayClick();
        u240.goSection("charm");
    end);

    return p242 + 54;
end;

local function buildPrimaryCta(p259: userdata, u260: any, p261: number, p262: number, p263: number) -- Line: 1181
    -- upvalues: PetMenuTheme (copy), PetStats (copy), u1 (copy)
    local data = u260.data;
    local petId = u260.petId;
    local v264 = PetMenuTheme.StatsOf(data, petId);
    local text = u260.size.text;
    local v265, v266;

    if v264.level >= PetStats.MAX_LEVEL then
        v265 = "Max Level";
        v266 = "dark";
    elseif v264.level >= v264.levelCap and v264.ascension < PetStats.MAX_ASCENSION then
        local v267 = u1.CanAscendNow(data, petId);
        v265 = string.format("Ascend to Tier %d", v264.ascension + 1);

        if v267 then
            v266 = "go";
        else
            v266 = "gold";
        end;
    else
        v265 = "Level Up";
        v266 = "primary";
    end;

    local v268 = PetMenuTheme.Button(p259, "LevelUpCta", v265, v266, text, u260.hoverTick, 6);
    v268.Position = UDim2.fromOffset(p261, p262);
    v268.Size = UDim2.fromOffset(p263, 44);
    v268.Activated:Connect(function() -- Line: 1204
        -- upvalues: PetMenuTheme (ref), u260 (copy)
        PetMenuTheme.PlayClick();
        u260.state.detailsLevelDrawer = true;
        u260.render();
    end);
end;

local function renderDefaultColumn(p269: userdata, p270: any, p271: number, p272: number) -- Line: 1211
    -- upvalues: u4 (copy), PetMenuTheme (copy), buildIdentityAndLevel (copy), buildStatsOrAbilities (copy), buildCharmPreviewCard (copy), buildPrimaryCta (copy)
    local v273 = p270.size.compact and 10 or 14;
    local math_max_ret = math.max(v273, u4);
    local v274 = p271 - v273 - math_max_ret;

    if p272 >= 380 then
        local v275 = buildIdentityAndLevel(p269, p270, v273, v273, v274);
        local v276 = p272 - math_max_ret - 114;
        local math_max_ret2 = math.max(60, v276 - v275 - 4);
        local v277 = PetMenuTheme.Scroller(p269, "DetailsBodyScroll", false, 7);
        v277.Position = UDim2.fromOffset(v273, v275);
        v277.Size = UDim2.fromOffset(v274, math_max_ret2);
        buildStatsOrAbilities(v277, p270, 0, 0, v274 - 8);
        PetMenuTheme.Hairline(p269, v273, v276, v274, 1);
        buildPrimaryCta(p269, p270, v273, buildCharmPreviewCard(p269, p270, v273, v276 + 8, v274) + 8, v274);

        return;
    end;

    local math_max_ret2 = math.max(80, p272 - v273 - math_max_ret - 54);
    local v278 = PetMenuTheme.Scroller(p269, "DetailsCompactScroll", false, 7);
    v278.Position = UDim2.fromOffset(v273, v273);
    v278.Size = UDim2.fromOffset(v274, math_max_ret2);
    local v279 = v274 - 8;
    local v280 = buildStatsOrAbilities(v278, p270, 0, buildIdentityAndLevel(v278, p270, 0, 0, v279), v279);
    PetMenuTheme.Hairline(v278, 0, v280 + 2, v279, 1);
    buildCharmPreviewCard(v278, p270, 0, v280 + 8, v279);
    local v281 = p272 - math_max_ret - 44;
    PetMenuTheme.Hairline(p269, v273, v281 - 6, v274, 1);
    buildPrimaryCta(p269, p270, v273, v281, v274);
end;

function u1.Render(p282: userdata, p283: any, p284: number, p285: number) -- Line: 1258
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), renderShowcase (copy), renderLevelDrawer (copy), renderDefaultColumn (copy)
    if not PetBattleConfig.GetPet(p283.petId) then
        return;
    end;

    local tier = p283.size.tier;
    local v286, v287, v288, v289, v290, v291;

    if tier == "phonePortrait" then
        local v292 = p283.data.claimedRaccoon == true and 0 or 46;
        local v293 = math.round(p285 * 0.36) + v292;
        local math_round_ret = math.round(p285 * 0.48);
        v286 = math.clamp(v293, 148, math_round_ret);
        v287 = v286 + 8;
        p285 = math.max(160, p285 - v286 - 8);
        v288 = p284;
        v289 = 0;
        v290 = 0;
        v291 = 0;
    elseif tier == "phoneLandscape" then
        local math_round_ret = math.round((p284 - 8) * 0.56);
        v288 = math.clamp(math_round_ret, 270, 420);
        p284 = math.max(160, p284 - v288 - 8);
        v289 = p284 + 8;
        v286 = p285;
        v287 = 0;
        v290 = 0;
        v291 = 0;
    elseif tier == "tablet" then
        local math_round_ret = math.round((p284 - 12) * 0.45);
        v288 = math.clamp(math_round_ret, 300, 360);
        p284 = math.max(180, p284 - v288 - 12);
        v289 = p284 + 12;
        v286 = p285;
        v287 = 0;
        v290 = 0;
        v291 = 0;
    else
        local math_round_ret = math.round((p284 - 16) * 0.4);
        v288 = math.clamp(math_round_ret, 340, 440);
        p284 = math.max(220, p284 - v288 - 16);
        v289 = p284 + 16;
        v286 = p285;
        v287 = 0;
        v290 = 0;
        v291 = 0;
    end;

    local v294 = PetMenuTheme.Blank(p282, "ShowcaseStage", 5);
    v294.Position = UDim2.fromOffset(v290, v291);
    v294.Size = UDim2.fromOffset(p284, v286);
    renderShowcase(v294, p283, p284, v286);
    local v295 = PetMenuTheme.Scrim(p282, "DetailsColumn", 8, 0.16, 6);
    v295.Position = UDim2.fromOffset(v289, v287);
    v295.Size = UDim2.fromOffset(v288, p285);

    if p283.state.detailsLevelDrawer then
        renderLevelDrawer(v295, p283, v288, p285);

        return;
    end;

    renderDefaultColumn(v295, p283, v288, p285);
end;

function u1.RenderAllStatsModal(p296: userdata, u297: any, p298: number, p299: number) -- Line: 1305
    -- upvalues: PetBattleConfig (copy), PetMenuTheme (copy), u4 (copy), PetStats (copy), PetCompanion (copy), openFyreflyCore (copy)
    local data = u297.data;
    local petId = u297.petId;
    local Pet = PetBattleConfig.GetPet(petId);

    if not Pet then
        return;
    end;

    local v300 = PetMenuTheme.RosterEntryOf(data, petId);
    local v301 = PetMenuTheme.StatsOf(data, petId);
    local size = u297.size;
    local text = size.text;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "AllStatsBackdrop";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton.BackgroundTransparency = 0.42;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.Selectable = false;
    TextButton.Position = UDim2.fromOffset(-size.sx, -(size.sy + size.band));
    TextButton.Size = UDim2.fromOffset(math.max(size.view.X, p298), (math.max(size.view.Y, p299 + size.band)));
    TextButton.ZIndex = 50;
    TextButton.Parent = p296;
    TextButton.Activated:Connect(function() -- Line: 1328
        -- upvalues: PetMenuTheme (ref), u297 (copy)
        PetMenuTheme.PlayClick();
        u297.state.showAllStatsModal = false;
        u297.render();
    end);
    local math_clamp_ret = math.clamp(p298 - 24, 280, 480);
    local math_clamp_ret2 = math.clamp(p299 - 28, 250, 560);
    local v302 = PetMenuTheme.Scrim(p296, "AllStatsModal", 8, 0.06, 52);
    v302.Active = true;
    v302.AnchorPoint = Vector2.new(0.5, 0.5);
    v302.Position = UDim2.fromScale(0.5, 0.5);
    v302.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
    local v303 = size.compact and 12 or 16;
    local math_max_ret = math.max(v303, u4);
    local v304 = math_clamp_ret - v303 - math_max_ret;
    local v305 = PetMenuTheme.Label(v302, "Title", "All Combat Stats", PetMenuTheme.TEXT, size.head + 2, true, 54);
    v305.Position = UDim2.fromOffset(v303, v303);
    v305.Size = UDim2.fromOffset(v304 - 52, 24);
    local v306 = PetMenuTheme.Label(v302, "PetSub", string.format("%s · Lv. %d / %d", PetMenuTheme.PetName(data, petId), v301.level, v301.levelCap), PetMenuTheme.MUTED, math.max(11, text - 2), false, 54);
    v306.Position = UDim2.fromOffset(v303, v303 + 24);
    v306.Size = UDim2.fromOffset(v304 - 52, 18);
    local v307 = PetMenuTheme.IconButton(v302, "CloseAllStats", 44, false, false, u297.hoverTick, 55);
    v307.Position = UDim2.fromOffset(math_clamp_ret - math_max_ret - 44, v303);
    local v308 = PetMenuTheme.SheetCell(v307, PetMenuTheme.CLOSE_SHEET, 0, 0, 20, 32, 56);
    local v309 = PetMenuTheme.FaceCenter(44, 44);
    v308.AnchorPoint = Vector2.new(0.5, 0.5);
    v308.Position = UDim2.fromOffset(v309.X, v309.Y);
    v307.Activated:Connect(function() -- Line: 1360
        -- upvalues: PetMenuTheme (ref), u297 (copy)
        PetMenuTheme.PlayClick();
        u297.state.showAllStatsModal = false;
        u297.render();
    end);
    local v310 = v303 + 50;
    PetMenuTheme.Hairline(v302, v303, v310, v304, 1, PetMenuTheme.LINE, 0.72, 54);
    local v311 = PetMenuTheme.Scroller(v302, "AllStatsScroll", false, 54);
    v311.Position = UDim2.fromOffset(v303, v310 + 8);
    v311.Size = UDim2.fromOffset(v304, (math.max(80, math_clamp_ret2 - v310 - math_max_ret - 8)));
    local v312 = v304 - 8;
    local v313 = 2;

    for i, v in ipairs(PetStats.SHEET_ORDER) do
        local v314 = v301[v];
        local v315;

        if v == "critDmg" then
            v315 = v314 - 1;
        else
            v315 = v314;
        end;

        local v316;

        if v == "elemDmg" then
            v316 = Pet.element .. " DMG";
        else
            v316 = PetStats.STAT_LABELS[v] or v;
        end;

        local v317 = nil;

        if v == "hp" and v301.hp - v301.baseHp > 0.5 then
            v317 = "+" .. PetMenuTheme.Commas(v301.hp - v301.baseHp);
        elseif v == "atk" and v301.atk - v301.baseAtk > 0.5 then
            v317 = "+" .. PetMenuTheme.Commas(v301.atk - v301.baseAtk);
        elseif v == "def" and v301.def - v301.baseDef > 0.5 then
            v317 = "+" .. PetMenuTheme.Commas(v301.def - v301.baseDef);
        elseif v == "spd" and v301.spd - v301.baseSpd > 0.5 then
            v317 = "+" .. PetMenuTheme.Commas(v301.spd - v301.baseSpd);
        end;

        local v318;

        if v == "hp" or (v == "atk" or (v == "def" or v == "spd")) then
            v318 = PetMenuTheme.Commas(v314);
        else
            v318 = PetStats.SheetText(v301, v);
        end;

        PetMenuTheme.StatRow(v311, "FullStat_" .. v, v, v316, v318, v317, v313, v312, 28, math.max(12, text - 1), false, v315 < 0.0005, 55);
        v313 = v313 + 28;

        if i < #PetStats.SHEET_ORDER then
            PetMenuTheme.Hairline(v311, 0, v313, v312, 1, PetMenuTheme.LINE, 0.86, 54);
            v313 = v313 + 2;
        end;
    end;

    local v319 = v313 + 10;
    PetMenuTheme.Hairline(v311, 0, v319, v312, 1, PetMenuTheme.LINE, 0.65, 54);
    local v320 = PetMenuTheme.Blank(v311, "ModalFooter", 55);
    v320.Position = UDim2.fromOffset(0, v319 + 10);
    v320.Size = UDim2.fromOffset(v312, 0);
    v320.AutomaticSize = Enum.AutomaticSize.Y;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = v320;
    local v321 = PetBattleConfig.Rarity(petId);
    local v322 = PetMenuTheme.Label(v320, "PerkHead", string.format("Companion Perk (%d-Star)", v321), PetMenuTheme.GOLD, math.max(12, text - 1), true, 55);
    v322.Size = UDim2.fromOffset(v312, 20);
    v322.LayoutOrder = 1;
    local Wrapped = PetMenuTheme.Wrapped;
    local v323 = PetCompanion.Perks(petId);

    if #v323 ~= 0 then
        v323 = string.upper((string.sub(v323, 1, 1))) .. string.sub(v323, 2);
    end;

    local v324 = Wrapped(v320, "PerkDesc", v323 .. ".", PetMenuTheme.TEXT, math.max(12, text - 1), false, 55);
    v324.AutomaticSize = Enum.AutomaticSize.Y;
    v324.Size = UDim2.fromOffset(v312, 0);
    v324.LayoutOrder = 2;
    local v325;

    if petId == PetCompanion.METEORIC_PET_ID then
        v325 = PetMenuTheme.RosterEntryOf(data, petId) ~= nil and true or table.find(data.ownedBattleIds, petId) ~= nil;
    else
        v325 = false;
    end;

    if v325 then
        local v326 = PetMenuTheme.Button(v320, "OpenFyreflyCoreBtn", "Open Fyrefly Core", "go", math.max(12, text - 1), u297.hoverTick, 6);
        v326.Size = UDim2.fromOffset(v312, 44);
        v326.ZIndex = 56;
        v326.LayoutOrder = 3;
        v326.Activated:Connect(function() -- Line: 1431
            -- upvalues: openFyreflyCore (ref), u297 (copy)
            openFyreflyCore(u297);
        end);
    end;

    local v327;

    if v300 == nil then
        v327 = false;
    else
        v327 = v300.starter == true;
    end;

    local v328 = PetMenuTheme.Wrapped(v320, "BoundNote", v327 and "Account-Bound Starter Pet: permanently tied to your account to keep Resonance fair. Battle Pets live in your Pet Roster, separate from regular inventory." or "Account Pet Roster: Battle Pets live in your account Pet Roster, separate from regular backpack items.", PetMenuTheme.MUTED, math.max(11, text - 2), false, 55);
    v328.AutomaticSize = Enum.AutomaticSize.Y;
    v328.Size = UDim2.fromOffset(v312, 0);
    v328.LayoutOrder = 4;
    local v329 = PetMenuTheme.Blank(v320, "PadBottom", 55);
    v329.Size = UDim2.fromOffset(v312, 8);
    v329.LayoutOrder = 5;
end;

return u1;