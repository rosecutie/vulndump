-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local DungeonConfig = require(script_Parent.DungeonConfig);
local DungeonMenuTheme = require(script_Parent.DungeonMenuTheme);
local DungeonSkillTreeConfig = require(script_Parent.DungeonSkillTreeConfig);
local GameAudio = require(script_Parent.GameAudio);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(14, 24, 42);
local Color3_fromRGB_ret2 = Color3.fromRGB(22, 38, 66);
local Color3_fromRGB_ret3 = Color3.fromRGB(34, 58, 96);
local Color3_fromRGB_ret4 = Color3.fromRGB(54, 42, 18);
local Color3_fromRGB_ret5 = Color3.fromRGB(52, 76, 108);

local function getTreeData(p2: table?) -- Line: 43
    -- upvalues: DungeonSkillTreeConfig (copy)
    local v3;

    if p2 and typeof(p2.skillTree) == "table" then
        v3 = p2.skillTree;
    else
        v3 = nil;
    end;

    local v4;

    if v3 and typeof(v3.ranks) == "table" then
        v4 = v3.ranks;
    else
        v4 = nil;
    end;

    local v5 = DungeonSkillTreeConfig.SanitizeRanks(v4);
    local v6;

    if v3 and typeof(v3.essence) == "number" then
        local math_floor_ret = math.floor(v3.essence);
        v6 = math.max(0, math_floor_ret);
    else
        v6 = 0;
    end;

    return v5, v6, DungeonSkillTreeConfig.SpentEssence(v5), DungeonSkillTreeConfig.ComputeBonuses(v5), DungeonSkillTreeConfig.CountUpgradeable(v5, v6);
end;

local function getCombatSheet(p7: table?, p8: any) -- Line: 54
    -- upvalues: DungeonSkillTreeConfig (copy), DungeonConfig (copy)
    if p7 and typeof(p7.combatSheet) == "table" then
        return p7.combatSheet;
    end;

    local v9;

    if p7 and typeof(p7.gearStats) == "table" then
        v9 = p7.gearStats;
    else
        v9 = nil;
    end;

    return DungeonSkillTreeConfig.ComputeCombatSheet(DungeonConfig.BASE, v9, p8, nil, nil);
end;

local function makeScroll(p10: userdata, p11: string, p12: number) -- Line: 62
    -- upvalues: DungeonMenuTheme (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p11;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = DungeonMenuTheme.MUTED;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ZIndex = p12;
    ScrollingFrame.Parent = p10;

    return ScrollingFrame;
end;

function v1.Render(u13: table) -- Line: 78
    -- upvalues: getTreeData (copy), DungeonSkillTreeConfig (copy), DungeonConfig (copy), DungeonMenuTheme (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), GameAudio (copy), makeScroll (copy)
    local body = u13.body;
    local data = u13.data;
    local state = u13.state;
    local remote = u13.remote;
    local portrait = u13.size.portrait;
    local u14 = u13.size.compact or u13.size.compactH;
    local math_max_ret = math.max(280, u13.bodyW);
    local math_max_ret2 = math.max(200, u13.bodyH);
    local u15, u16, u17, v18, v19 = getTreeData(data);
    local u20;

    if data and typeof(data.combatSheet) == "table" then
        u20 = data.combatSheet;
    else
        local v21;

        if data and typeof(data.gearStats) == "table" then
            v21 = data.gearStats;
        else
            v21 = nil;
        end;

        u20 = DungeonSkillTreeConfig.ComputeCombatSheet(DungeonConfig.BASE, v21, v18, nil, nil);
    end;

    if not DungeonSkillTreeConfig.NodeById(state.selectedId) then
        state.selectedId = "core_awakening";
    end;

    local u22 = DungeonSkillTreeConfig.NodeById(state.selectedId);
    local u23 = DungeonSkillTreeConfig.RankOf(u15, u22.id);
    local v24 = u14 and 4 or 8;
    local v25 = 0;
    local v26 = portrait and 50 or 48;
    local v27 = DungeonMenuTheme.Panel(body, "SkillTopBar", DungeonMenuTheme.SURFACE_DEEP, 6, 0.04);
    v27.Position = UDim2.fromOffset(0, v25);
    v27.Size = UDim2.new(1, 0, 0, v26);
    local v28 = u13.drawUiIcon(v27, "souls", portrait and 20 or 22, 8, DungeonMenuTheme.GOLD);
    v28.AnchorPoint = Vector2.new(0, 0.5);
    v28.Position = UDim2.new(0, 10, 0.5, 0);
    local v29 = DungeonMenuTheme.Label(v27, "EssenceVal", string.format("%s Essence", u13.comma(u16)), portrait and 13 or 15, DungeonMenuTheme.GOLD, 8, "title");
    v29.Position = UDim2.fromOffset(portrait and 34 or 38, 4);
    v29.Size = UDim2.new(0, portrait and 140 or 185, 0, 22);
    v29.TextTruncate = Enum.TextTruncate.AtEnd;
    local string_format_ret = string.format("Mastery %d/%d", v18.totalRanks, DungeonSkillTreeConfig.MAX_TOTAL_RANKS);

    if v19 > 0 then
        string_format_ret = string.format("%s · %d Ready", string_format_ret, v19);
    end;

    local v30;

    if v19 > 0 then
        v30 = DungeonMenuTheme.EMERALD;
    else
        v30 = DungeonMenuTheme.MUTED;
    end;

    local v31 = DungeonMenuTheme.Label(v27, "MasteryLbl", string_format_ret, 10, v30, 8, "num");
    v31.Position = UDim2.fromOffset(portrait and 34 or 38, 25);
    v31.Size = UDim2.new(0, portrait and 160 or 210, 0, 16);
    v31.TextTruncate = Enum.TextTruncate.AtEnd;

    if not portrait and math_max_ret >= 660 then
        local v32 = DungeonMenuTheme.Label(v27, "EarnHint", "Earn Delve Essence from active Dungeon clears · Free Respec anytime", 11, DungeonMenuTheme.MUTED, 8, "body");
        v32.TextXAlignment = Enum.TextXAlignment.Center;
        v32.Position = UDim2.fromOffset(220, 0);
        v32.Size = UDim2.new(1, -365, 1, 0);
        v32.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    local os_clock_ret = os.clock();
    local v33;

    if u17 > 0 then
        v33 = os_clock_ret < (state.respecArmedUntil or 0);
    else
        v33 = false;
    end;

    local v34;

    if u17 <= 0 then
        v34 = DungeonMenuTheme.KEY_DIM;
    elseif v33 then
        v34 = DungeonMenuTheme.KEY_CRIMSON;
    else
        v34 = DungeonMenuTheme.KEY_IDLE;
    end;

    local v35;

    if u17 <= 0 then
        v35 = DungeonMenuTheme.DIM;
    else
        v35 = DungeonMenuTheme.WHITE;
    end;

    local v36, v37 = DungeonMenuTheme.Key(v27, "RespecBtn", v33 and "Confirm Reset?" or (portrait and "Reset" or "Reset (Free)"), v34, v35, 8, function() -- Line: 163
        -- upvalues: u17 (copy), state (copy), remote (copy), u13 (copy)
        if u17 <= 0 then
            return;
        end;

        local os_clock_ret2 = os.clock();

        if os_clock_ret2 < (state.respecArmedUntil or 0) then
            state.respecArmedUntil = 0;
            remote:FireServer("respecSkills");

            return;
        end;

        state.respecArmedUntil = os_clock_ret2 + 5;
        u13.onRerender();
    end);
    v36.Interactable = u17 > 0;
    v36.AnchorPoint = Vector2.new(1, 0.5);
    v36.Position = UDim2.new(1, -6, 0.5, 0);
    v36.Size = UDim2.fromOffset(v33 and 128 or (portrait and 82 or 118), 44);
    v37.TextSize = 11;
    local v38 = v25 + (v26 + 6);

    if u13.inlineNotice then
        local v39 = DungeonMenuTheme.Solid(body, "NoticeBar", DungeonMenuTheme.INSET, 6);
        v39.Position = UDim2.fromOffset(0, v38);
        v39.Size = UDim2.new(1, 0, 0, 24);
        local v40;

        if u13.inlineOk then
            v40 = DungeonMenuTheme.EMERALD;
        else
            v40 = DungeonMenuTheme.ERROR_TEXT;
        end;

        local v41 = DungeonMenuTheme.Label(v39, "Txt", u13.inlineNotice, 11, v40, 7, "card");
        v41.Position = UDim2.fromOffset(10, 0);
        v41.Size = UDim2.new(1, -20, 1, 0);
        v41.TextTruncate = Enum.TextTruncate.AtEnd;
        v38 = v38 + 28;
    end;

    local function buildTreeCanvas(p42: userdata, u43: number, p44: number) -- Line: 195
        -- upvalues: DungeonSkillTreeConfig (ref), DungeonMenuTheme (ref), u14 (copy), u15 (copy), Color3_fromRGB_ret5 (ref), state (copy), u16 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u13 (copy), GameAudio (ref)
        for _, v in ipairs({ "offense", "defense", "arcane" }) do
            local v45 = DungeonSkillTreeConfig.BRANCHES[v];
            local v46 = (v45.col - 0.5) / 3;
            local v47 = DungeonMenuTheme.Label(p42, "BH_" .. v, v45.shortName, u14 and 10 or 11, v45.accent, 8, "heading");
            v47.TextXAlignment = Enum.TextXAlignment.Center;
            v47.AnchorPoint = Vector2.new(0.5, 0);
            v47.Position = UDim2.new(v46, 0, 0, 6);
            v47.Size = UDim2.new(0.32, 0, 0, 16);
        end;

        local math_max_ret3 = math.max(250, p44 - 26 - 10);
        local math_floor_ret = math.floor(math_max_ret3 / 5);
        local v48 = math.floor(u43 / 3) - 20;
        local math_min_ret = math.min(math_floor_ret - 12, v48);
        local math_clamp_ret = math.clamp(math_min_ret, 46, 62);

        local function nodeCenter(p49: number, p50: number) -- Line: 214
            -- upvalues: u43 (copy), math_max_ret3 (copy)
            return math.floor(u43 * ((p50 - 0.5) / 3)), math.floor((p49 + 0.5) * (math_max_ret3 / 5)) + 26;
        end;

        local v51 = DungeonMenuTheme.Blank(p42, "Lines", 7);
        v51.Size = UDim2.fromScale(1, 1);
        local v52 = DungeonMenuTheme.Blank(p42, "Nodes", 8);
        v52.Size = UDim2.fromScale(1, 1);

        for _, v in ipairs(DungeonSkillTreeConfig.NODES) do
            if v.reqId then
                local v53 = DungeonSkillTreeConfig.NodeById(v.reqId);

                if v53 then
                    local row = v53.row;
                    local math_floor_ret2 = math.floor(u43 * ((v53.col - 0.5) / 3));
                    local v54 = math.floor((row + 0.5) * (math_max_ret3 / 5)) + 26;
                    local row2 = v.row;
                    local math_floor_ret3 = math.floor(u43 * ((v.col - 0.5) / 3));
                    local v55 = math.floor((row2 + 0.5) * (math_max_ret3 / 5)) + 26;
                    local v56 = DungeonSkillTreeConfig.IsUnlocked(u15, v.id);
                    local v57;

                    if v56 then
                        v57 = v.accent;
                    else
                        v57 = Color3_fromRGB_ret5;
                    end;

                    local v58 = v56 and 0.12 or 0.55;
                    local v59 = v56 and 3 or 2;

                    if math_floor_ret2 == math_floor_ret3 then
                        local v60 = DungeonMenuTheme.Solid(v51, "VL_" .. v.id, v57, 7, v58);
                        v60.Position = UDim2.fromOffset(math_floor_ret2 - math.floor(v59 / 2), (math.min(v54, v55)));
                        v60.Size = UDim2.fromOffset(v59, (math.abs(v55 - v54)));
                    else
                        local math_floor_ret4 = math.floor((v54 + v55) * 0.5);
                        local v61 = DungeonMenuTheme.Solid(v51, "V1_" .. v.id, v57, 7, v58);
                        v61.Position = UDim2.fromOffset(math_floor_ret2 - math.floor(v59 / 2), v54);
                        v61.Size = UDim2.fromOffset(v59, (math.max(2, math_floor_ret4 - v54)));
                        local v62 = DungeonMenuTheme.Solid(v51, "H_" .. v.id, v57, 7, v58);
                        v62.Position = UDim2.fromOffset(math.min(math_floor_ret2, math_floor_ret3), math_floor_ret4 - math.floor(v59 / 2));
                        v62.Size = UDim2.fromOffset(math.abs(math_floor_ret3 - math_floor_ret2) + v59, v59);
                        local v63 = DungeonMenuTheme.Solid(v51, "V2_" .. v.id, v57, 7, v58);
                        v63.Position = UDim2.fromOffset(math_floor_ret3 - math.floor(v59 / 2), math_floor_ret4);
                        v63.Size = UDim2.fromOffset(v59, (math.max(2, v55 - math_floor_ret4)));
                    end;
                end;
            end;
        end;

        for _, v in ipairs(DungeonSkillTreeConfig.NODES) do
            local row = v.row;
            local math_floor_ret2 = math.floor(u43 * ((v.col - 0.5) / 3));
            local v64 = math.floor((row + 0.5) * (math_max_ret3 / 5)) + 26;
            local v65 = DungeonSkillTreeConfig.RankOf(u15, v.id);
            local v66 = v.id == state.selectedId;
            local v67 = v.maxRank <= v65;
            local v68 = DungeonSkillTreeConfig.IsUnlocked(u15, v.id);
            local v69 = DungeonSkillTreeConfig.CanUpgrade(u15, u16, v.id);
            local v70;

            if v66 then
                v70 = Color3_fromRGB_ret3;
            elseif v67 then
                v70 = Color3_fromRGB_ret4;
            elseif v68 then
                v70 = Color3_fromRGB_ret2;
            else
                v70 = Color3_fromRGB_ret;
            end;

            local v71;

            if v66 or (v.keystone or v67) then
                v71 = DungeonMenuTheme.StarBox(v52, "Node_" .. v.id, (v.keystone or (v66 or v67)) and "gold" or "frost", v70, 9, 0.04);
            else
                v71 = DungeonMenuTheme.Tile(v52, "Node_" .. v.id, v70, 9, 0.04);
            end;

            v71.AnchorPoint = Vector2.new(0.5, 0.5);
            v71.Position = UDim2.fromOffset(math_floor_ret2, v64);
            v71.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            local v72;

            if v68 then
                v72 = v.accent;
            else
                v72 = Color3_fromRGB_ret5;
            end;

            local v73 = DungeonMenuTheme.Solid(v71, "TopAccent", v72, 10, v68 and 0.1 or 0.5);
            v73.Position = UDim2.fromOffset(4, 3);
            v73.Size = UDim2.new(1, -8, 0, 2);
            local v74;

            if v67 then
                v74 = DungeonMenuTheme.GOLD;
            elseif v68 then
                v74 = v.accent;
            else
                v74 = DungeonMenuTheme.DIM;
            end;

            local v75 = u13.drawUiIcon(v71, v.icon, math_clamp_ret >= 54 and 24 or 20, 11, v74);
            v75.AnchorPoint = Vector2.new(0.5, 0);
            v75.Position = UDim2.new(0.5, 0, 0, math_clamp_ret >= 54 and 8 or 6);
            v75.ImageTransparency = v68 and 0 or 0.45;
            local Label = DungeonMenuTheme.Label;
            local string_format_ret2 = string.format("%d/%d", v65, v.maxRank);
            local v76;

            if v67 then
                v76 = DungeonMenuTheme.GOLD;
            elseif v65 > 0 then
                v76 = DungeonMenuTheme.WHITE;
            elseif v68 then
                v76 = DungeonMenuTheme.MUTED;
            else
                v76 = DungeonMenuTheme.DIM;
            end;

            local v77 = Label(v71, "Rank", string_format_ret2, math_clamp_ret >= 54 and 11 or 10, v76, 11, "num");
            v77.TextXAlignment = Enum.TextXAlignment.Center;
            v77.AnchorPoint = Vector2.new(0.5, 1);
            v77.Position = UDim2.new(0.5, 0, 1, -3);
            v77.Size = UDim2.new(1, -4, 0, 14);

            if v69 then
                local v78 = DungeonMenuTheme.Solid(v71, "UpPip", DungeonMenuTheme.GOLD, 12);
                v78.AnchorPoint = Vector2.new(1, 0);
                v78.Position = UDim2.new(1, -3, 0, 4);
                v78.Size = UDim2.fromOffset(12, 12);
                local v79 = DungeonMenuTheme.Label(v78, "P", "+", 10, DungeonMenuTheme.DARK_INK, 13, "heading");
                v79.TextXAlignment = Enum.TextXAlignment.Center;
                v79.Size = UDim2.fromScale(1, 1);
            end;

            if math_clamp_ret + 14 <= math_floor_ret then
                local v80;

                if v66 then
                    v80 = DungeonMenuTheme.GOLD;
                elseif v68 then
                    v80 = DungeonMenuTheme.MUTED;
                else
                    v80 = DungeonMenuTheme.DIM;
                end;

                local v81 = DungeonMenuTheme.Label(v52, "Lbl_" .. v.id, v.shortName, 9, v80, 9, "num");
                v81.TextXAlignment = Enum.TextXAlignment.Center;
                v81.AnchorPoint = Vector2.new(0.5, 0);
                v81.Position = UDim2.fromOffset(math_floor_ret2, v64 + math.floor(math_clamp_ret / 2) + 1);
                v81.Size = UDim2.fromOffset(math.floor(u43 / 3) - 6, 13);
                v81.TextTruncate = Enum.TextTruncate.AtEnd;
            end;

            local TextButton = Instance.new("TextButton");
            TextButton.Name = "Hit";
            TextButton.BackgroundTransparency = 1;
            TextButton.Text = "";
            TextButton.Size = UDim2.fromScale(1, 1);
            TextButton.ZIndex = 14;
            TextButton.Selectable = true;
            TextButton.Parent = v71;
            TextButton.Activated:Connect(function() -- Line: 348
                -- upvalues: GameAudio (ref), state (ref), v (copy), u13 (ref)
                GameAudio.Play("Click");
                state.selectedId = v.id;
                u13.onRerender();
            end);
        end;
    end;

    local function buildInspector(p82: userdata) -- Line: 357
        -- upvalues: DungeonMenuTheme (ref), u22 (copy), Color3_fromRGB_ret2 (ref), u13 (copy), DungeonSkillTreeConfig (ref), u14 (copy), u23 (copy), u15 (copy), u16 (copy), remote (copy), u20 (copy)
        local v83 = 8;
        local v84 = DungeonMenuTheme.Blank(p82, "NodeHeader", 8);
        v84.Position = UDim2.fromOffset(10, v83);
        v84.Size = UDim2.new(1, -20, 0, 46);
        local v85 = DungeonMenuTheme.StarBox(v84, "SelIcon", u22.keystone and "gold" or "frost", Color3_fromRGB_ret2, 9, 0.04);
        v85.Size = UDim2.fromOffset(44, 44);
        local v86 = u13.drawUiIcon(v85, u22.icon, 24, 10, u22.accent);
        v86.AnchorPoint = Vector2.new(0.5, 0.5);
        v86.Position = UDim2.fromScale(0.5, 0.5);
        local v87 = u22.branch == "core" and "CORE ROOT" or DungeonSkillTreeConfig.BRANCHES[u22.branch].shortName;

        if u22.keystone then
            v87 = v87 .. " · KEYSTONE";
        end;

        local v88 = DungeonMenuTheme.Label(v84, "BranchTag", v87, 10, u22.accent, 9, "num");
        v88.Position = UDim2.fromOffset(52, 2);
        v88.Size = UDim2.new(1, -118, 0, 14);
        v88.TextTruncate = Enum.TextTruncate.AtEnd;
        local v89 = DungeonMenuTheme.Label(v84, "NodeName", u22.name, u14 and 14 or 16, DungeonMenuTheme.WHITE, 9, "title");
        v89.Position = UDim2.fromOffset(52, 18);
        v89.Size = UDim2.new(1, -118, 0, 22);
        v89.TextTruncate = Enum.TextTruncate.AtEnd;
        local v90 = DungeonMenuTheme.Tile(v84, "RankBadge", DungeonMenuTheme.INSET, 9, 0.04);
        v90.AnchorPoint = Vector2.new(1, 0.5);
        v90.Position = UDim2.new(1, 0, 0.5, 0);
        v90.Size = UDim2.fromOffset(62, 30);
        local Label = DungeonMenuTheme.Label;
        local string_format_ret2 = string.format("Lv.%d/%d", u23, u22.maxRank);
        local v91;

        if u23 >= u22.maxRank then
            v91 = DungeonMenuTheme.GOLD;
        else
            v91 = DungeonMenuTheme.WHITE;
        end;

        local v92 = Label(v90, "V", string_format_ret2, 12, v91, 10, "num");
        v92.TextXAlignment = Enum.TextXAlignment.Center;
        v92.Size = UDim2.fromScale(1, 1);
        local v93 = v83 + 50;
        local v94 = DungeonMenuTheme.Label(p82, "Blurb", u22.blurb, 11, DungeonMenuTheme.MUTED, 8, "body");
        v94.Position = UDim2.fromOffset(10, v93);
        v94.Size = UDim2.new(1, -20, 0, 30);
        v94.TextWrapped = true;
        v94.TextYAlignment = Enum.TextYAlignment.Top;
        local v95 = v93 + 34;
        local v96 = DungeonMenuTheme.Tile(p82, "EffectBox", DungeonMenuTheme.INSET, 8, 0.04);
        v96.Position = UDim2.fromOffset(10, v95);
        v96.Size = UDim2.new(1, -20, 0, 56);
        local v97 = DungeonSkillTreeConfig.FormatRankEffect(u22.id, u23);
        local v98 = DungeonMenuTheme.Label(v96, "CurH", "CURRENT:", 10, DungeonMenuTheme.MUTED, 9, "num");
        v98.Position = UDim2.fromOffset(8, 6);
        v98.Size = UDim2.fromOffset(64, 18);
        local v99;

        if u23 > 0 then
            v99 = DungeonMenuTheme.WHITE;
        else
            v99 = DungeonMenuTheme.DIM;
        end;

        local v100 = DungeonMenuTheme.Label(v96, "CurV", v97, 11, v99, 9, "card");
        v100.Position = UDim2.fromOffset(72, 6);
        v100.Size = UDim2.new(1, -80, 0, 18);
        v100.TextTruncate = Enum.TextTruncate.AtEnd;
        local v101 = DungeonMenuTheme.Label(v96, "NxtH", "NEXT LV:", 10, DungeonMenuTheme.GOLD, 9, "num");
        v101.Position = UDim2.fromOffset(8, 30);
        v101.Size = UDim2.fromOffset(64, 18);
        local v102 = u23 >= u22.maxRank and "Max Rank Reached" or DungeonSkillTreeConfig.FormatRankEffect(u22.id, u23 + 1);
        local v103;

        if u23 >= u22.maxRank then
            v103 = DungeonMenuTheme.GOLD;
        else
            v103 = DungeonMenuTheme.EMERALD;
        end;

        local v104 = DungeonMenuTheme.Label(v96, "NxtV", v102, 11, v103, 9, "card");
        v104.Position = UDim2.fromOffset(72, 30);
        v104.Size = UDim2.new(1, -80, 0, 18);
        v104.TextTruncate = Enum.TextTruncate.AtEnd;
        local v105 = v95 + 62;
        local u106, v107, v108 = DungeonSkillTreeConfig.CanUpgrade(u15, u16, u22.id);
        local v109, v110, v111;

        if u23 >= u22.maxRank then
            v109 = DungeonMenuTheme.KEY_GOLD;
            v110 = DungeonMenuTheme.WHITE;
            v111 = "MAX RANK REACHED";
        elseif u106 and v108 then
            v111 = string.format("Upgrade Lv.%d · %s Essence", u23 + 1, u13.comma(v108));
            v109 = DungeonMenuTheme.KEY_HERO;
            v110 = DungeonMenuTheme.DARK_INK;
        elseif v108 then
            v111 = string.format("Upgrade · %s Essence", u13.comma(v108));
            v109 = DungeonMenuTheme.KEY_DIM;
            v110 = DungeonMenuTheme.MUTED;
        else
            v109 = DungeonMenuTheme.KEY_DIM;
            v110 = DungeonMenuTheme.MUTED;
            v111 = "Locked";
        end;

        local v112, v113 = DungeonMenuTheme.Key(p82, "UpgradeBtn", v111, v109, v110, 9, function() -- Line: 468
            -- upvalues: u106 (copy), remote (ref), u22 (ref)
            if not u106 then
                return;
            end;

            remote:FireServer("upgradeSkill", u22.id);
        end);
        v112.Interactable = u106;
        v112.Position = UDim2.fromOffset(10, v105);
        v112.Size = UDim2.new(1, -20, 0, 44);
        v113.TextSize = 13;
        local v114 = v105 + 48;
        local v115;

        if v107 and u23 < u22.maxRank then
            local v116;

            if DungeonSkillTreeConfig.IsUnlocked(u15, u22.id) then
                v116 = DungeonMenuTheme.MUTED;
            else
                v116 = DungeonMenuTheme.ERROR_TEXT;
            end;

            local v117 = DungeonMenuTheme.Label(p82, "StatusReason", v107, 10, v116, 9, "card");
            v117.TextXAlignment = Enum.TextXAlignment.Center;
            v117.Position = UDim2.fromOffset(10, v114);
            v117.Size = UDim2.new(1, -20, 0, 16);
            v117.TextTruncate = Enum.TextTruncate.AtEnd;
            v115 = v114 + 20;
        else
            v115 = v114 + 4;
        end;

        local v118 = DungeonMenuTheme.Hairline(p82, "StatsDivider", DungeonMenuTheme.LINE, 0.65, 8);
        v118.Position = UDim2.fromOffset(10, v115);
        v118.Size = UDim2.new(1, -20, 0, 1);
        local v119 = v115 + 7;
        local v120 = DungeonMenuTheme.Label(p82, "StatsHead", "PERSONAL DUNGEON COMBAT STATS", 10, DungeonMenuTheme.GOLD, 8, "heading");
        v120.Position = UDim2.fromOffset(10, v119);
        v120.Size = UDim2.new(1, -20, 0, 15);
        local v121 = v119 + 18;
        local v122 = {
            {
                {
                    k = "HP",
                    v = u13.comma(u20.hp),
                    c = DungeonMenuTheme.EMERALD
                },
                {
                    k = "ATK",
                    v = u13.comma(u20.atk),
                    c = DungeonMenuTheme.WHITE
                },
                {
                    k = "DEF",
                    v = tostring(u20.def),
                    c = DungeonMenuTheme.FROST
                },
                {
                    k = "CRIT",
                    v = u20.crit .. "%",
                    c = DungeonMenuTheme.GOLD
                },
                {
                    k = "CDMG",
                    v = u20.cdmg .. "%",
                    c = DungeonMenuTheme.VIOLET
                }
            },
            {
                {
                    k = "PEN",
                    v = string.format("%d%%", (math.floor((u20.defIgnore or 0) * 100 + 0.5))),
                    c = DungeonMenuTheme.CRIMSON
                },
                {
                    k = "BRK",
                    v = string.format("+%d%%", u20.breakPct or 0),
                    c = DungeonMenuTheme.GOLD
                },
                {
                    k = "REACT",
                    v = string.format("+%d%%", (math.floor((u20.reactionDmgPct or 0) * 100 + 0.5))),
                    c = DungeonMenuTheme.VIOLET
                },
                {
                    k = "BLK",
                    v = string.format("%d%%", u20.blockPct or 0),
                    c = DungeonMenuTheme.FROST
                },
                {
                    k = "PET+",
                    v = string.format("+%d%%", (math.floor((u20.petDmgPct or 0) * 100 + 0.5))),
                    c = DungeonMenuTheme.EMERALD
                }
            }
        };
        local v123 = DungeonMenuTheme.Tile(p82, "StatsGrid", DungeonMenuTheme.INSET, 8, 0.04);
        v123.Position = UDim2.fromOffset(10, v121);
        v123.Size = UDim2.new(1, -20, 0, 74);

        for i, v in ipairs(v122) do
            local v124 = DungeonMenuTheme.Blank(v123, "Row_" .. i, 9);
            v124.Position = UDim2.fromOffset(4, 4 + (i - 1) * 34);
            v124.Size = UDim2.new(1, -8, 0, 32);

            for i2, v2 in ipairs(v) do
                local v125 = DungeonMenuTheme.Blank(v124, "C_" .. v2.k, 10);
                v125.Position = UDim2.new((i2 - 1) / 5, 0, 0, 0);
                v125.Size = UDim2.new(0.2, 0, 1, 0);
                local v126 = DungeonMenuTheme.Label(v125, "K", v2.k, 9, DungeonMenuTheme.MUTED, 10, "num");
                v126.TextXAlignment = Enum.TextXAlignment.Center;
                v126.Position = UDim2.fromOffset(0, 1);
                v126.Size = UDim2.new(1, 0, 0, 12);
                local v127 = DungeonMenuTheme.Label(v125, "V", v2.v, 11, v2.c, 10, "num");
                v127.TextXAlignment = Enum.TextXAlignment.Center;
                v127.Position = UDim2.fromOffset(0, 14);
                v127.Size = UDim2.new(1, 0, 0, 16);
            end;
        end;

        local v128 = { string.format("Dash %.2fs", u20.dashCooldown or DungeonSkillTreeConfig.DEFAULT_DASH_CD) };

        if (u20.bossDmgPct or 0) > 0 then
            local string_format = string.format;
            local math_floor_ret = math.floor(u20.bossDmgPct * 100 + 0.5);
            table.insert(v128, string_format("Boss +%d%%", math_floor_ret));
        end;

        if (u20.startShieldPct or 0) > 0 then
            local string_format = string.format;
            local math_floor_ret = math.floor(u20.startShieldPct * 100 + 0.5);
            table.insert(v128, string_format("Barrier %d%%", math_floor_ret));
        end;

        if (u20.lifestealPct or 0) > 0 then
            table.insert(v128, string.format("Leech %.1f%%", u20.lifestealPct * 100));
        end;

        if (u20.startSouls or 0) > 0 then
            table.insert(v128, string.format("Start +%d Souls", u20.startSouls));
        end;

        if (u20.extraCurioRerolls or 0) > 0 then
            table.insert(v128, string.format("+%d Reroll", u20.extraCurioRerolls));
        end;

        local v129 = DungeonMenuTheme.Label(p82, "ExtraStats", table.concat(v128, " · "), 10, DungeonMenuTheme.MUTED, 8, "body");
        v129.TextXAlignment = Enum.TextXAlignment.Center;
        v129.Position = UDim2.fromOffset(10, v121 + 78);
        v129.Size = UDim2.new(1, -20, 0, 18);
        v129.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    local math_max_ret3 = math.max(180, math_max_ret2 - v38);

    if portrait then
        local v130 = makeScroll(body, "SkillTreeScroll", 6);
        v130.Position = UDim2.fromOffset(0, v38);
        v130.Size = UDim2.new(1, 0, 1, -v38);
        local v131 = DungeonMenuTheme.Panel(v130, "TreeCanvas", DungeonMenuTheme.SURFACE, 7, 0.04);
        v131.Position = UDim2.fromOffset(0, 0);
        v131.Size = UDim2.new(1, -6, 0, 368);
        buildTreeCanvas(v131, math.max(260, math_max_ret - 12), 368);
        local v132 = DungeonMenuTheme.Panel(v130, "InspectorPane", DungeonMenuTheme.SURFACE_DEEP, 7, 0.04);
        v132.Position = UDim2.fromOffset(0, 376);
        v132.Size = UDim2.new(1, -6, 0, 342);
        buildInspector(v132);
        local v133 = DungeonMenuTheme.Blank(v130, "Pad", 6);
        v133.Position = UDim2.fromOffset(0, 722);
        v133.Size = UDim2.fromOffset(1, 8);

        return;
    end;

    local v134 = DungeonMenuTheme.Blank(body, "SkillSplit", 6);
    v134.Position = UDim2.fromOffset(0, v38);
    v134.Size = UDim2.new(1, 0, 1, -v38);
    local math_floor_ret = math.floor((math_max_ret - v24) * 0.54);
    local v135 = DungeonMenuTheme.Panel(v134, "TreeCanvas", DungeonMenuTheme.SURFACE, 7, 0.04);
    v135.Position = UDim2.fromOffset(0, 0);
    v135.Size = UDim2.fromOffset(math_floor_ret, math_max_ret3);

    if math_max_ret3 < 300 then
        local v136 = makeScroll(v135, "TreeScroll", 7);
        v136.Position = UDim2.fromOffset(0, 2);
        v136.Size = UDim2.new(1, -2, 1, -4);
        local v137 = DungeonMenuTheme.Blank(v136, "Inner", 7);
        v137.Size = UDim2.new(1, -6, 0, 300);
        buildTreeCanvas(v137, math_floor_ret - 8, 300);
    else
        buildTreeCanvas(v135, math_floor_ret, math_max_ret3);
    end;

    local v138 = DungeonMenuTheme.Panel(v134, "InspectorPane", DungeonMenuTheme.SURFACE_DEEP, 7, 0.04);
    v138.Position = UDim2.fromOffset(math_floor_ret + v24, 0);
    v138.Size = UDim2.fromOffset(math_max_ret - math_floor_ret - v24, math_max_ret3);

    if math_max_ret3 >= 340 then
        buildInspector(v138);

        return;
    end;

    local v139 = makeScroll(v138, "InspScroll", 8);
    v139.Position = UDim2.fromOffset(0, 2);
    v139.Size = UDim2.new(1, -4, 1, -4);
    local v140 = DungeonMenuTheme.Blank(v139, "Inner", 8);
    v140.Size = UDim2.new(1, -4, 0, 344);
    buildInspector(v140);
end;

return v1;