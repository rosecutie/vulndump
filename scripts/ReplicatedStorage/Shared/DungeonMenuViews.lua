-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local DungeonConfig = require(script_Parent.DungeonConfig);
local GameAudio = require(script_Parent.GameAudio);
local DungeonMenuTheme = require(script_Parent.DungeonMenuTheme);
local v1 = {};

local function makeClickCatcher(p2: userdata, p3: string, p4: number, u5: function) -- Line: 61
    -- upvalues: GameAudio (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p3;
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = p4;
    TextButton.Selectable = true;
    TextButton.Parent = p2;
    TextButton.Activated:Connect(function() -- Line: 70
        -- upvalues: GameAudio (ref), u5 (copy)
        GameAudio.Play("Click");
        u5();
    end);

    return TextButton;
end;

local function makeScroll(p6: userdata, p7: string, p8: boolean, p9: number) -- Line: 77
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p7;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ClipsDescendants = true;
    local v10;

    if p8 then
        v10 = Enum.ScrollingDirection.X;
    else
        v10 = Enum.ScrollingDirection.Y;
    end;

    ScrollingFrame.ScrollingDirection = v10;
    local v11;

    if p8 then
        v11 = Enum.AutomaticSize.X;
    else
        v11 = Enum.AutomaticSize.Y;
    end;

    ScrollingFrame.AutomaticCanvasSize = v11;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ZIndex = p9;
    ScrollingFrame.Parent = p6;

    return ScrollingFrame;
end;

function v1.RenderHub(u12: table) -- Line: 95
    -- upvalues: DungeonConfig (copy), DungeonMenuTheme (copy), makeClickCatcher (copy), AssetImages (copy), RunService (copy), makeScroll (copy)
    local data = u12.data;
    local body = u12.body;
    local math_max_ret = math.max(300, u12.bodyW);
    local math_max_ret2 = math.max(200, u12.bodyH);
    local portrait = u12.size.portrait;
    local compactH = u12.size.compactH;
    local compact = u12.size.compact;
    local u13, u14, u15, u16, u17, _, _, u18, u19, u20 = u12.computeStats(data);
    local v21;

    if data then
        v21 = data.party;
    else
        v21 = data;
    end;

    local v22 = v21 and typeof(v21.members) == "table" and #v21.members or 1;
    local v23 = v21 and typeof(v21.invites) == "table" and #v21.invites or 0;
    local v24;

    if v21 == nil or v21.inParty ~= true then
        v24 = false;
    else
        v24 = v21.isLeader == false;
    end;

    local v25 = false;

    if v24 and (v21 and typeof(v21.members) == "table") then
        for _, v in ipairs(v21.members) do
            if v.userId == u12.player.UserId then
                v25 = v.ready == true;
                break;
            end;
        end;
    end;

    local v26;

    if data and typeof(data.cw) == "table" then
        v26 = data.cw;
    else
        v26 = nil;
    end;

    local u27;

    if v26 then
        local v28 = tonumber(v26.div) or 0;
        u27 = math.clamp(v28, 0, DungeonConfig.CW_MAX_DIV);
    else
        u27 = 0;
    end;

    local u29 = DungeonConfig.AscensionDiv(u27);
    local u30;

    if v26 then
        local v31 = tonumber(v26.step) or 1;
        u30 = math.clamp(v31, 1, u29.steps);
    else
        u30 = 1;
    end;

    local u32;

    if v26 and typeof(v26.code) == "string" then
        u32 = v26.code;
    else
        u32 = DungeonConfig.AscensionCode(u27, u30);
    end;

    local u33;

    if v26 and typeof(v26.name) == "string" then
        u33 = v26.name;
    else
        u33 = u29.name;
    end;

    local u34;

    if v26 == nil or v26.ascPending ~= true then
        u34 = false;
    else
        u34 = u27 < DungeonConfig.CW_MAX_DIV;
    end;

    local u35 = not data and "Glimmer" or tostring(data.rankTier or "Glimmer");
    local u36 = not data and "spark" or tostring(data.rankEmblem or "spark");
    local u37 = not data and "Loading..." or tostring(data.rankName or "Glimmer III");
    local u38 = data and (tonumber(data.rp) or 0) or 0;
    local u39 = data and (tonumber(data.rankProgress) or 0) or 0;
    local u40;

    if data then
        u40 = data.nextRankName;
    else
        u40 = nil;
    end;

    local u41 = data and (tonumber(data.toNextRp) or 0) or 0;
    local u42 = (not data or typeof(data.seasonPos) ~= "number") and "" or string.format(" · #%s", DungeonMenuTheme.Comma(data.seasonPos));
    local v43 = (not data or typeof(data.activeWeapon) ~= "string") and "blade" or data.activeWeapon;
    local v44 = DungeonConfig.WeaponByKey(v43);
    local u45;

    if v44 then
        u45 = v44.name;
    else
        u45 = DungeonConfig.BLADE_PROFILE.name;
    end;

    local u46 = u12.weaponElementOf(v43);
    local u47;

    if data and typeof(data.activePet) == "table" then
        u47 = data.activePet;
    else
        u47 = nil;
    end;

    local u48;

    if data and (typeof(data.petTeam) == "table" and #data.petTeam > 0) then
        u48 = data.petTeam;
    else
        u48 = nil;
    end;

    local u49;

    if u47 and (typeof(u47.element) == "string" and u47.element ~= "") then
        u49 = u47.element;
    elseif u48 and (typeof(u48[1]) == "table" and (typeof(u48[1].element) == "string" and u48[1].element ~= "")) then
        u49 = u48[1].element;
    else
        u49 = nil;
    end;

    local u50;

    if u49 then
        u50 = u12.elementalResonanceOf(u46, u49);
    else
        u50 = nil;
    end;

    local v51 = data and (tonumber(data.winStreak) or 0) or 0;
    local u52;

    if data then
        u52 = tonumber(data.weeklyResetAt);

        if not u52 then
            local v53;

            if typeof(data.bounties) == "table" then
                v53 = tonumber(data.bounties.resetWeeklyAt);
            else
                v53 = nil;
            end;

            u52 = v53 or 0;
        end;
    else
        u52 = 0;
    end;

    local v54 = portrait and 104 or (compactH and 54 or 62);
    local v55 = DungeonMenuTheme.Blank(body, "HubBottom", 10);
    v55.Position = UDim2.new(0, 0, 1, -v54);
    v55.Size = UDim2.new(1, 0, 0, v54);

    local function buildWeeklyCard(p56: userdata, p57, p58) -- Line: 158
        -- upvalues: DungeonMenuTheme (ref), u15 (copy), u12 (copy), compactH (copy), u52 (copy), compact (copy), u13 (copy), u14 (copy), makeClickCatcher (ref)
        local v59 = DungeonMenuTheme.Panel(p56, "WeeklyCard", DungeonMenuTheme.SURFACE_DEEP, 10, 0.06);
        v59.Position = p57;
        v59.Size = p58;
        local v60;

        if u15 > 0 then
            v60 = DungeonMenuTheme.GOLD;
        else
            v60 = DungeonMenuTheme.EMERALD;
        end;

        local v61 = DungeonMenuTheme.Solid(v59, "Accent", v60, 11);
        v61.Size = UDim2.new(0, 3, 1, -12);
        v61.Position = UDim2.fromOffset(6, 6);
        local v62 = u12.drawUiIcon(v59, "trophy", compactH and 20 or 24, 11, DungeonMenuTheme.GOLD);
        v62.AnchorPoint = Vector2.new(0, 0.5);
        v62.Position = UDim2.new(0, 14, 0.5, -2);
        local v63 = u52 <= 0 and "Weekly Divergent Points" or "Period Ends: " .. DungeonMenuTheme.DurationText(u52 - os.time());
        local v64 = DungeonMenuTheme.Label(v59, "Period", v63, compact and 10 or 11, DungeonMenuTheme.MUTED, 11, "body");
        v64.Position = UDim2.fromOffset(42, 6);
        v64.Size = UDim2.new(1, -104, 0, 14);
        v64.TextTruncate = Enum.TextTruncate.AtEnd;

        if u52 > 0 then
            u12.registerWeeklyReset(v64);
        end;

        local string_format_ret = string.format("%s / %s", DungeonMenuTheme.Comma(u13), DungeonMenuTheme.Comma(u14));
        local v65 = DungeonMenuTheme.Label(v59, "Pts", string_format_ret, compact and 13 or 15, DungeonMenuTheme.WHITE, 11, "num");
        v65.Position = UDim2.fromOffset(42, compactH and 20 or 22);
        v65.Size = UDim2.new(1, -104, 0, 18);
        v65.TextTruncate = Enum.TextTruncate.AtEnd;
        local v66 = DungeonMenuTheme.Solid(v59, "Track", DungeonMenuTheme.TRACK, 11);
        v66.Position = UDim2.new(0, 42, 1, -12);
        v66.Size = UDim2.new(1, -54, 0, 5);
        local v67;

        if u15 > 0 then
            v67 = DungeonMenuTheme.GOLD;
        else
            v67 = DungeonMenuTheme.EMERALD;
        end;

        local v68 = DungeonMenuTheme.Solid(v66, "Fill", v67, 12);
        local UDim2_fromScale = UDim2.fromScale;
        local v69 = u13 / math.max(1, u14);
        v68.Size = UDim2_fromScale(math.clamp(v69, 0, 1), 1);
        local v70;

        if u15 > 0 then
            v70 = DungeonMenuTheme.GOLD;
        else
            v70 = DungeonMenuTheme.FREE_PILL;
        end;

        local v71 = u15 <= 0 and "FREE" or string.format("CLAIM %d", u15);
        local v72 = DungeonMenuTheme.Solid(v59, "Badge", v70, 11);
        v72.AnchorPoint = Vector2.new(1, 0);
        v72.Position = UDim2.new(1, -10, 0, 8);
        v72.Size = UDim2.fromOffset(56, 20);
        local v73 = DungeonMenuTheme.Label(v72, "L", v71, 10, DungeonMenuTheme.AaInkForFill(v70), 12, "heading");
        v73.TextXAlignment = Enum.TextXAlignment.Center;
        v73.Size = UDim2.fromScale(1, 1);
        makeClickCatcher(v59, "WeeklyHit", 13, function() -- Line: 204
            -- upvalues: u12 (ref)
            u12.goView("Rewards", "Weekly");
        end);
    end;

    local v74;

    if u34 then
        v74 = DungeonMenuTheme.KEY_CRIMSON;
    else
        v74 = DungeonMenuTheme.KEY_HERO;
    end;

    local v75;

    if u34 then
        v75 = DungeonMenuTheme.WHITE;
    else
        v75 = DungeonMenuTheme.DARK_INK;
    end;

    local v76 = not u34 and "Start Abyssal Delve >" or string.format("Ascension Trial Ready (A%d -> A%d) >", u27, u27 + 1);

    if portrait then
        buildWeeklyCard(v55, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 48));

        if v24 then
            local v77;

            if v25 then
                v77 = DungeonMenuTheme.KEY_EMERALD;
            else
                v77 = DungeonMenuTheme.KEY_VIOLET;
            end;

            local v78;

            if v25 then
                v78 = DungeonMenuTheme.EMERALD_INK;
            else
                v78 = DungeonMenuTheme.VIOLET_INK;
            end;

            local v79, v80 = DungeonMenuTheme.Key(v55, "GuestReady", v25 and "Ready ✓" or "Ready Up", v77, v78, 11, u12.togglePartyReady);
            v79.Position = UDim2.fromOffset(0, 54);
            v79.Size = UDim2.new(0.46, -3, 0, 48);
            v80.TextSize = 13;
            local v81, v82 = DungeonMenuTheme.Key(v55, "HubStartCTA", "Protocol >", v74, v75, 11, function() -- Line: 225
                -- upvalues: u12 (copy)
                u12.goView("PlayMode");
            end);
            v81.Position = UDim2.new(0.46, 3, 0, 54);
            v81.Size = UDim2.new(0.54, -3, 0, 48);
            v82.TextSize = 13;
        else
            local v83, v84 = DungeonMenuTheme.Key(v55, "HubStartCTA", v76, v74, v75, 11, function() -- Line: 232
                -- upvalues: u12 (copy)
                u12.goView("PlayMode");
            end);
            v83.Position = UDim2.fromOffset(0, 54);
            v83.Size = UDim2.new(1, 0, 0, 48);
            v84.TextSize = 14;
        end;
    else
        local math_floor_ret = math.floor(math_max_ret * 0.34);
        local math_clamp_ret = math.clamp(math_floor_ret, 220, 320);
        buildWeeklyCard(v55, UDim2.fromOffset(0, 2), UDim2.fromOffset(math_clamp_ret, v54 - 4));
        local math_floor_ret2 = math.floor(math_max_ret * 0.34);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 220, 340);

        if v24 then
            local v85;

            if v25 then
                v85 = DungeonMenuTheme.KEY_EMERALD;
            else
                v85 = DungeonMenuTheme.KEY_VIOLET;
            end;

            local v86;

            if v25 then
                v86 = DungeonMenuTheme.EMERALD_INK;
            else
                v86 = DungeonMenuTheme.VIOLET_INK;
            end;

            local v87, v88 = DungeonMenuTheme.Key(v55, "GuestReady", v25 and "Ready ✓" or "Ready Up", v85, v86, 11, u12.togglePartyReady);
            v87.AnchorPoint = Vector2.new(1, 0.5);
            v87.Position = UDim2.new(1, -(math_clamp_ret2 + 8), 0.5, 0);
            v87.Size = UDim2.fromOffset(122, (math.max(46, v54 - 8)));
            v88.TextSize = 13;
        end;

        local v89, v90 = DungeonMenuTheme.Key(v55, "HubStartCTA", v76, v74, v75, 11, function() -- Line: 254
            -- upvalues: u12 (copy)
            u12.goView("PlayMode");
        end);
        v89.AnchorPoint = Vector2.new(1, 0.5);
        v89.Position = UDim2.new(1, 0, 0.5, 0);
        v89.Size = UDim2.fromOffset(math_clamp_ret2, (math.max(46, v54 - 8)));
        v90.TextSize = compact and 13 or 15;
    end;

    local math_max_ret3 = math.max(120, math_max_ret2 - v54 - 8);
    local v91;

    if data and typeof(data.skillTree) == "table" then
        v91 = data.skillTree;
    else
        v91 = nil;
    end;

    local v92 = v91 and (tonumber(v91.upgradeable) or 0) or 0;
    local v93 = {
        {
            key = "SkillTree",
            icon = "crit",
            label = v92 <= 0 and "Skill Tree" or string.format("Skill Tree (+%d)", v92),
            short = v92 <= 0 and "Skills" or string.format("Skills +%d", v92),
            alert = v92 > 0
        },
        {
            key = "Profile",
            label = "Loadout & Gear",
            short = "Loadout",
            icon = "dmg",
            alert = false
        },
        {
            key = "Party",
            icon = "party",
            label = string.format("Party (%d/%d)", v22, DungeonConfig.PARTY_MAX),
            short = string.format("Party %d", v22),
            alert = v23 > 0
        },
        {
            key = "Ranks",
            label = "Ranks & Board",
            short = "Ranks",
            icon = "crown",
            alert = false
        },
        {
            key = "History",
            short = "Records",
            icon = "scroll",
            alert = false,
            label = v51 <= 0 and "Match Record" or string.format("Records (%dW)", v51)
        },
        {
            key = "Delve",
            label = "Go to Delve",
            short = "Delve",
            icon = "gate",
            alert = false
        }
    };

    local function triggerRail(p94: string) -- Line: 281
        -- upvalues: u12 (copy)
        if p94 ~= "Delve" then
            u12.goView(p94);

            return;
        end;

        u12.closePanel();
        u12.remote:FireServer("goDelve");
    end;

    local function buildCommandColumn(p95: userdata, p96: number, p97: number, p98: boolean) -- Line: 291
        -- upvalues: compactH (copy), portrait (copy), DungeonMenuTheme (ref), u34 (copy), u29 (copy), u32 (copy), u33 (copy), u18 (copy), u16 (copy), u17 (copy), u30 (copy), compact (copy), u12 (copy), u27 (copy), makeClickCatcher (ref), u36 (copy), u35 (copy), u37 (copy), u42 (copy), u38 (copy), u20 (copy), u40 (copy), u41 (copy), DungeonConfig (ref), u39 (copy), u19 (copy), u46 (copy), u45 (copy), u50 (copy)
        local v99 = 0;
        local v100 = compactH and 6 or 10;
        local v101 = compactH and 76 or (portrait and 86 or 104);
        local v102, v103 = DungeonMenuTheme.StarBox(p95, "AscensionHero", u34 and "starlight" or "frost", DungeonMenuTheme.SURFACE_DEEP, 7, 0.04);
        v102.Position = UDim2.fromOffset(0, v99);
        v102.Size = UDim2.new(1, 0, 0, v101);
        local v104;

        if u34 then
            v104 = DungeonMenuTheme.CRIMSON;
        else
            v104 = u29.accent;
        end;

        local v105 = DungeonMenuTheme.Label(v103, "Code", u32, compactH and 26 or 32, v104, 9, "title");
        v105.Position = UDim2.fromOffset(10, compactH and 4 or 6);
        v105.Size = UDim2.fromOffset(112, compactH and 32 or 38);
        local v106 = DungeonMenuTheme.Label(v103, "DivName", u33, compactH and 12 or 14, DungeonMenuTheme.WHITE, 9, "heading");
        v106.Position = UDim2.fromOffset(10, compactH and 36 or 44);
        v106.Size = UDim2.new(1, -124, 0, 18);
        v106.TextTruncate = Enum.TextTruncate.AtEnd;
        local v107;

        if u18 > 0 then
            v107 = string.format("Delve Lv.%d/%d · %d Claimable!", u16, u17, u18);
        else
            v107 = string.format("Delve Lv.%d/%d · Step %d/%d", u16, u17, u30, u29.steps);
        end;

        local v108;

        if u18 > 0 then
            v108 = DungeonMenuTheme.GOLD;
        else
            v108 = DungeonMenuTheme.MUTED;
        end;

        local v109 = DungeonMenuTheme.Label(v103, "LvLine", v107, compact and 10 or 11, v108, 9, "num");
        v109.Position = UDim2.fromOffset(10, v101 - 36);
        v109.Size = UDim2.new(1, -20, 0, 16);
        v109.TextTruncate = Enum.TextTruncate.AtEnd;
        local v110;

        if u34 then
            v110 = DungeonMenuTheme.KEY_CRIMSON;
        else
            v110 = DungeonMenuTheme.KEY_GOLD;
        end;

        local v111, v112 = DungeonMenuTheme.Key(v103, "OpenLadderBtn", "Ladder >", v110, DungeonMenuTheme.WHITE, 10, function() -- Line: 320
            -- upvalues: u12 (ref), u27 (ref), u30 (ref)
            u12.setLadderTarget(u27, u30);
            u12.goView("ProtocolLadder");
        end);
        v111.AnchorPoint = Vector2.new(1, 0);
        v111.Position = UDim2.new(1, -6, 0, 6);
        v111.Size = UDim2.fromOffset(92, 44);
        v112.TextSize = 12;
        makeClickCatcher(v103, "OpenLevelsHit", 8, function() -- Line: 329
            -- upvalues: u12 (ref)
            u12.goView("Rewards", "Levels");
        end);
        local v113 = v99 + (v101 + v100);
        local v114 = compactH and 68 or (portrait and 76 or 86);
        local v115 = DungeonMenuTheme.Panel(p95, "SeasonRankBanner", Color3.fromRGB(58, 28, 86), 7, 0.04);
        v115.Position = UDim2.fromOffset(0, v113);
        v115.Size = UDim2.new(1, 0, 0, v114);
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 12;
        UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(168, 48, 108)), ColorSequenceKeypoint.new(1, Color3.fromRGB(92, 54, 158)) });
        local Chrome = v115:FindFirstChild("Chrome");

        if Chrome then
            UIGradient.Parent = Chrome;
        end;

        local v116 = compactH and 34 or 42;
        u12.drawEmblem(v115, u36, u12.tierColor(u35), v116, 9).Position = UDim2.fromOffset(12, math.floor((v114 - v116) * 0.5) - 2);
        local v117 = DungeonMenuTheme.Label(v115, "RankName", string.format("%s%s", u37, u42), compact and 13 or 16, DungeonMenuTheme.WHITE, 9, "title");
        v117.Position = UDim2.fromOffset(v116 + 18, 10);
        v117.Size = UDim2.new(1, -(v116 + 28 + 84), 0, 20);
        v117.TextTruncate = Enum.TextTruncate.AtEnd;
        local v118 = DungeonMenuTheme.Label(v115, "RpVal", DungeonMenuTheme.Comma(u38) .. " RP", compact and 12 or 14, DungeonMenuTheme.GOLD, 9, "num");
        v118.TextXAlignment = Enum.TextXAlignment.Right;
        v118.AnchorPoint = Vector2.new(1, 0);
        v118.Position = UDim2.new(1, -14, 0, 10);
        v118.Size = UDim2.fromOffset(82, 20);
        local v119;

        if u20 > 0 then
            v119 = string.format("%d Season Milestone%s Ready!", u20, u20 == 1 and "" or "s");
        elseif u40 then
            v119 = string.format("%s RP to %s", DungeonMenuTheme.Comma(u41), (tostring(u40)));
        elseif u35 == "Eclipse" then
            v119 = string.format("Top %d · Eclipse", DungeonConfig.ECLIPSE_TOP_N);
        else
            v119 = string.format("Top %d for Eclipse rank", DungeonConfig.ECLIPSE_TOP_N);
        end;

        local v120;

        if u20 > 0 then
            v120 = DungeonMenuTheme.GOLD;
        else
            v120 = DungeonMenuTheme.WHITE;
        end;

        local v121 = DungeonMenuTheme.Label(v115, "NextRank", v119, 11, v120, 9, "body");
        v121.Position = UDim2.fromOffset(v116 + 18, compactH and 30 or 34);
        v121.Size = UDim2.new(1, -(v116 + 32), 0, 16);
        v121.TextTruncate = Enum.TextTruncate.AtEnd;
        local v122 = DungeonMenuTheme.Solid(v115, "Bar", DungeonMenuTheme.TRACK, 9);
        v122.Position = UDim2.new(0, v116 + 18, 1, -18);
        v122.Size = UDim2.new(1, -(v116 + 32), 0, 6);
        DungeonMenuTheme.Solid(v122, "Fill", DungeonMenuTheme.GOLD, 10).Size = UDim2.fromScale(math.clamp(u39, 0.04, 1), 1);
        makeClickCatcher(v115, "OpenRankRewardsHit", 11, function() -- Line: 379
            -- upvalues: u12 (ref)
            u12.goView("Rewards", "Ranks");
        end);
        local v123 = v113 + (v114 + v100);
        local v124 = compactH and 54 or 64;
        local math_floor_ret = math.floor((p96 - 8) / 2);
        local v125;

        if u19 > 0 then
            v125 = DungeonMenuTheme.KEY_GOLD;
        else
            v125 = DungeonMenuTheme.SURFACE;
        end;

        local v126 = DungeonMenuTheme.Panel(p95, "TileBounties", v125, 7, 0.04);
        v126.Position = UDim2.fromOffset(0, v123);
        v126.Size = UDim2.fromOffset(math_floor_ret, v124);
        local v127 = u12.drawUiIcon(v126, "scroll", 24, 9, DungeonMenuTheme.GOLD);
        v127.AnchorPoint = Vector2.new(0, 0.5);
        v127.Position = UDim2.new(0, 10, 0.5, -2);
        local v128 = DungeonMenuTheme.Label(v126, "T", "Bounties", 12, DungeonMenuTheme.WHITE, 9, "heading");
        v128.Position = UDim2.fromOffset(40, 10);
        v128.Size = UDim2.new(1, -48, 0, 16);
        local v129 = u19 <= 0 and "Daily & Weekly" or string.format("%d Claimable", u19);
        local v130;

        if u19 > 0 then
            v130 = DungeonMenuTheme.GOLD;
        else
            v130 = DungeonMenuTheme.MUTED;
        end;

        local v131 = DungeonMenuTheme.Label(v126, "S", v129, 11, v130, 9, "num");
        v131.Position = UDim2.fromOffset(40, 28);
        v131.Size = UDim2.new(1, -48, 0, 16);
        v131.TextTruncate = Enum.TextTruncate.AtEnd;
        makeClickCatcher(v126, "HitBounties", 10, function() -- Line: 403
            -- upvalues: u12 (ref)
            u12.goView("Rewards", "Bounties");
        end);
        local v132 = DungeonMenuTheme.Panel(p95, "TileLoadout", DungeonMenuTheme.SURFACE, 7, 0.04);
        v132.Position = UDim2.fromOffset(math_floor_ret + 8, v123);
        v132.Size = UDim2.fromOffset(p96 - math_floor_ret - 8, v124);
        local v133 = DungeonMenuTheme.DrawElemIcon(v132, u46, 22, 9);
        v133.AnchorPoint = Vector2.new(0, 0.5);
        v133.Position = UDim2.new(0, 10, 0.5, -2);
        local v134 = DungeonMenuTheme.Label(v132, "T", u45, 12, DungeonMenuTheme.WHITE, 9, "heading");
        v134.Position = UDim2.fromOffset(38, 10);
        v134.Size = UDim2.new(1, -46, 0, 16);
        v134.TextTruncate = Enum.TextTruncate.AtEnd;
        local v135 = (not u50 or typeof(u50.name) ~= "string") and "Edit Gear" or u50.name;
        local v136;

        if u50 and typeof(u50.color) == "Color3" then
            v136 = u50.color;
        else
            v136 = DungeonMenuTheme.FROST;
        end;

        local v137 = DungeonMenuTheme.Label(v132, "S", v135, 11, v136, 9, "card");
        v137.Position = UDim2.fromOffset(38, 28);
        v137.Size = UDim2.new(1, -46, 0, 16);
        v137.TextTruncate = Enum.TextTruncate.AtEnd;
        makeClickCatcher(v132, "HitLoadout", 10, function() -- Line: 423
            -- upvalues: u12 (ref)
            u12.goView("Profile");
        end);
        local v138 = v123 + (v124 + 4);

        if p98 then
            return v138;
        end;

        return v138;
    end;

    local function buildCenterStage(p139: userdata, p140: number, p141: number) -- Line: 434
        -- upvalues: DungeonMenuTheme (ref), AssetImages (ref), u34 (copy), DungeonConfig (ref), u27 (copy), u46 (copy), u48 (copy), u47 (copy), u49 (copy), u50 (copy), u45 (copy), makeClickCatcher (ref), u12 (copy), RunService (ref)
        local u142 = DungeonMenuTheme.Blank(p139, "HeroStage", 6);
        u142.Size = UDim2.fromOffset(p140, p141);
        local math_min_ret = math.min(p140 * 0.42, p141 * 0.64);
        local math_floor_ret = math.floor(math_min_ret);
        local math_clamp_ret = math.clamp(math_floor_ret, 92, 168);
        local math_floor_ret2 = math.floor(math_clamp_ret * 1.45);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "StageOrbit";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("pet_orbit_ring.png");
        local v143;

        if u34 then
            v143 = DungeonMenuTheme.CRIMSON;
        else
            v143 = DungeonMenuTheme.VIOLET;
        end;

        ImageLabel.ImageColor3 = v143;
        ImageLabel.ImageTransparency = 0.25;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.new(0.5, 0, 0.46, 0);
        ImageLabel.Size = UDim2.fromOffset(math.floor(math_clamp_ret * 1.65), (math.floor(math_clamp_ret * 1.65)));
        ImageLabel.ZIndex = 6;
        ImageLabel.Parent = u142;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "AbyssalGate";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = AssetImages.Get("dungeon_gate.png");
        ImageLabel2.ImageRectSize = Vector2.new(64, 96);
        ImageLabel2.ImageRectOffset = Vector2.new(0, 0);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ScaleType = Enum.ScaleType.Fit;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Position = UDim2.new(0.5, 0, 0.45, 0);
        ImageLabel2.Size = UDim2.fromOffset(math_clamp_ret, math_floor_ret2);
        ImageLabel2.ZIndex = 7;
        ImageLabel2.Parent = u142;
        local v144 = DungeonConfig.BOSSES[(u27 + 1) % #DungeonConfig.BOSSES + 1];
        local math_floor_ret3 = math.floor(math_clamp_ret * 0.72);
        local math_clamp_ret2 = math.clamp(math_floor_ret3, 68, 124);
        local v145, u146 = DungeonMenuTheme.DrawBossSprite(u142, v144, math_clamp_ret2, 8);
        v145.AnchorPoint = Vector2.new(0.5, 0.5);
        v145.Position = UDim2.new(0.5, 0, 0.52, 0);
        local math_min_ret2 = math.min(p140 - 16, 286);
        local v147 = DungeonMenuTheme.Tile(u142, "StageSynergy", DungeonMenuTheme.SURFACE_DEEP, 9, 0.08);
        v147.AnchorPoint = Vector2.new(0.5, 1);
        v147.Position = UDim2.new(0.5, 0, 1, -4);
        v147.Size = UDim2.fromOffset(math_min_ret2, 44);
        local v148 = DungeonMenuTheme.DrawElemIcon(v147, u46, 18, 10);
        v148.AnchorPoint = Vector2.new(0, 0.5);
        v148.Position = UDim2.new(0, 10, 0.5, 0);
        local v149 = 34;
        local v150 = 0;

        if u48 then
            local v151 = 0;

            for i = 1, math.min(3, #u48) do
                local v152 = u48[i];
                local v153;

                if typeof(v152) == "table" and (typeof(v152.element) == "string" and v152.element ~= "") then
                    v153 = v152.element;
                else
                    v153 = nil;
                end;

                local v154;

                if v153 then
                    local v155 = DungeonMenuTheme.DrawElemIcon(v147, v153, 16, 10);
                    v155.AnchorPoint = Vector2.new(0, 0.5);
                    v155.Position = UDim2.new(0, v151 * 18 + 32, 0.5, 0);
                    v151 = v151 + 1;
                    v154 = i;
                else
                    v154 = i;
                end;
            end;

            v150 = math.min(3, #u48);

            if v151 > 0 then
                v149 = v151 * 18 + 32 + 4;
            end;
        elseif u47 and u49 then
            local v156 = DungeonMenuTheme.DrawElemIcon(v147, u49, 18, 10);
            v156.AnchorPoint = Vector2.new(0, 0.5);
            v156.Position = UDim2.new(0, 32, 0.5, 0);
            v149 = 56;
        end;

        local v157;

        if v150 > 1 and (u50 and (typeof(u50.shortBonus) == "string" and u50.shortBonus ~= "")) then
            v157 = string.format("%d-Pet Squad · %s", v150, u50.shortBonus);
        elseif v150 > 1 then
            v157 = string.format("%s + %d-Pet Squad", u45, v150);
        elseif u50 and (typeof(u50.shortBonus) == "string" and u50.shortBonus ~= "") then
            v157 = string.format("%s · %s", u45, u50.shortBonus);
        elseif u47 then
            v157 = string.format("%s + %s", u45, (tostring(u47.name or "Pet")));
        else
            v157 = u45 .. " · Tap to Equip Pet";
        end;

        local v158 = DungeonMenuTheme.Label(v147, "Syn", v157, 11, DungeonMenuTheme.WHITE, 10, "card");
        v158.Position = UDim2.fromOffset(v149, 0);
        v158.Size = UDim2.new(1, -(v149 + 10), 1, 0);
        v158.TextTruncate = Enum.TextTruncate.AtEnd;
        makeClickCatcher(v147, "StageLoadoutHit", 11, function() -- Line: 519
            -- upvalues: u12 (ref)
            u12.goView("Profile");
        end);
        local u159 = 0;
        local u160 = nil;
        u160 = RunService.Heartbeat:Connect(function(p161) -- Line: 526
            -- upvalues: u142 (copy), u160 (ref), DungeonMenuTheme (ref), u159 (ref), ImageLabel2 (copy), u146 (copy), ImageLabel (copy)
            if not u142.Parent then
                if u160 then
                    u160:Disconnect();
                    u160 = nil;
                end;

                return;
            end;

            if not DungeonMenuTheme.Moving() then
                return;
            end;

            u159 = u159 + p161;
            local v162 = math.floor(u159 * 6) % 6;
            ImageLabel2.ImageRectOffset = Vector2.new(v162 * 64, 0);
            u146(u159);
            ImageLabel.Rotation = -(u159 * 12) % 360;
        end);
        u142.Destroying:Connect(function() -- Line: 538
            -- upvalues: u160 (ref)
            if u160 then
                u160:Disconnect();
                u160 = nil;
            end;
        end);

        return u142;
    end;

    if portrait then
        local v163 = makeScroll(body, "PortraitRail", true, 8);
        v163.Position = UDim2.fromOffset(0, 0);
        v163.Size = UDim2.new(1, 0, 0, 48);
        v163.ScrollBarThickness = 0;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = v163;

        for i, v in ipairs(v93) do
            local v164;

            if v.alert then
                v164 = DungeonMenuTheme.KEY_GOLD;
            else
                v164 = DungeonMenuTheme.KEY_IDLE;
            end;

            local v165, v166 = DungeonMenuTheme.Key(v163, "Nav_" .. v.key, v.short, v164, DungeonMenuTheme.WHITE, 9, function() -- Line: 557
                -- upvalues: v (copy), u12 (copy)
                local key = v.key;

                if key ~= "Delve" then
                    u12.goView(key);

                    return;
                end;

                u12.closePanel();
                u12.remote:FireServer("goDelve");
            end);
            v165.LayoutOrder = i;
            v165.Size = UDim2.fromOffset(88, 44);
            v166.TextSize = 11;
        end;

        local v167 = makeScroll(body, "PortraitHubScroll", false, 7);
        v167.Position = UDim2.fromOffset(0, 52);
        v167.Size = UDim2.new(1, 0, 0, (math.max(100, math_max_ret3 - 52)));
        local v168 = DungeonMenuTheme.Blank(v167, "Stack", 7);
        v168.Size = UDim2.new(1, -6, 0, 0);
        local v169 = buildCommandColumn(v168, math_max_ret - 6, math_max_ret3, true);
        buildCenterStage(v168, math_max_ret - 6, 178).Position = UDim2.fromOffset(0, v169 + 8);
        v168.Size = UDim2.new(1, -6, 0, v169 + 194);
        v167.CanvasSize = UDim2.fromOffset(0, v169 + 200);

        return;
    end;

    local v170 = compactH and 148 or 184;
    local math_floor_ret = math.floor(math_max_ret * 0.36);
    local math_clamp_ret = math.clamp(math_floor_ret, 270, 380);
    local v171 = math_max_ret - v170 - math_clamp_ret - 24;
    local v172;

    if v171 >= 180 then
        v172 = not compactH;
    else
        v172 = false;
    end;

    local v173 = makeScroll(body, "LeftRail", false, 8);
    v173.Position = UDim2.fromOffset(0, 4);
    v173.Size = UDim2.fromOffset(v170, math_max_ret3 - 4);
    v173.ScrollBarThickness = 2;
    local v174 = 0;

    for _, v in ipairs(v93) do
        local v175;

        if v.alert then
            v175 = DungeonMenuTheme.KEY_GOLD;
        else
            v175 = DungeonMenuTheme.KEY_IDLE;
        end;

        local v176, v177 = DungeonMenuTheme.Key(v173, "Rail_" .. v.key, "", v175, DungeonMenuTheme.WHITE, 9, function() -- Line: 591
            -- upvalues: v (copy), u12 (copy)
            local key = v.key;

            if key ~= "Delve" then
                u12.goView(key);

                return;
            end;

            u12.closePanel();
            u12.remote:FireServer("goDelve");
        end);
        v176.Position = UDim2.fromOffset(0, v174);
        v176.Size = UDim2.fromOffset(v170 - 4, 44);
        v177.Visible = false;
        local v178;

        if v.alert then
            v178 = DungeonMenuTheme.GOLD;
        else
            v178 = DungeonMenuTheme.FROST;
        end;

        local v179 = u12.drawUiIcon(v176, v.icon, 20, 10, v178);
        v179.AnchorPoint = Vector2.new(0, 0.5);
        v179.Position = UDim2.new(0, 10, 0.5, -2);
        local v180 = DungeonMenuTheme.Label(v176, "Cap", v.label, compactH and 11 or 12, DungeonMenuTheme.WHITE, 10, "card");
        v180.Position = UDim2.fromOffset(36, 0);
        v180.Size = UDim2.new(1, -44, 1, -6);
        v180.TextTruncate = Enum.TextTruncate.AtEnd;
        v174 = v174 + 50;
    end;

    v173.CanvasSize = UDim2.fromOffset(0, v174 + 4);

    if v172 then
        buildCenterStage(body, v171, math_max_ret3).Position = UDim2.fromOffset(v170 + 12, 0);
    else
        math_clamp_ret = math.max(280, math_max_ret - v170 - 14);
    end;

    local v181 = makeScroll(body, "RightCommand", false, 7);
    v181.AnchorPoint = Vector2.new(1, 0);
    v181.Position = UDim2.new(1, 0, 0, 2);
    v181.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret3 - 2);
    v181.ScrollBarThickness = 3;
    local v182 = DungeonMenuTheme.Blank(v181, "Inner", 7);
    v182.Size = UDim2.new(1, -6, 0, 0);
    local v183 = buildCommandColumn(v182, math_clamp_ret - 6, math_max_ret3, true);
    v182.Size = UDim2.new(1, -6, 0, v183 + 4);
    v181.CanvasSize = UDim2.fromOffset(0, v183 + 8);
end;

function v1.RenderProtocolLadder(u184: table) -- Line: 632
    -- upvalues: DungeonConfig (copy), makeScroll (copy), DungeonMenuTheme (copy), makeClickCatcher (copy)
    local data = u184.data;
    local body = u184.body;
    local math_max_ret = math.max(300, u184.bodyW);
    local math_max_ret2 = math.max(200, u184.bodyH);
    local portrait = u184.size.portrait;
    local compactH = u184.size.compactH;
    local v185;

    if data and typeof(data.cw) == "table" then
        v185 = data.cw;
    else
        v185 = nil;
    end;

    local u186;

    if v185 then
        local v187 = tonumber(v185.div) or 0;
        u186 = math.clamp(v187, 0, DungeonConfig.CW_MAX_DIV);
    else
        u186 = 0;
    end;

    local v188 = DungeonConfig.AscensionDiv(u186);
    local u189;

    if v185 then
        local v190 = tonumber(v185.step) or 1;
        u189 = math.clamp(v190, 1, v188.steps);
    else
        u189 = 1;
    end;

    local v191;

    if v185 == nil or v185.ascPending ~= true then
        v191 = false;
    else
        v191 = u186 < DungeonConfig.CW_MAX_DIV;
    end;

    local math_clamp_ret = math.clamp(u184.ladderDiv, 0, DungeonConfig.CW_MAX_DIV);
    local u192 = DungeonConfig.AscensionDiv(math_clamp_ret);
    local math_clamp_ret2 = math.clamp(u184.ladderStep, 1, u192.steps);
    local v193;

    if math_clamp_ret == u186 then
        v193 = math_clamp_ret2 == u189;
    else
        v193 = false;
    end;

    local v194;

    if u186 < math_clamp_ret then
        v194 = true;
    elseif math_clamp_ret == u186 then
        v194 = u189 < math_clamp_ret2;
    else
        v194 = false;
    end;

    if math_clamp_ret >= u186 and math_clamp_ret == u186 then
        local _ = math_clamp_ret2 < u189;
    end;

    local ascensionGate = u192.ascensionGate;

    if ascensionGate then
        if math_clamp_ret2 == u192.steps then
            ascensionGate = math_clamp_ret < DungeonConfig.CW_MAX_DIV;
        else
            ascensionGate = false;
        end;
    end;

    local v195 = makeScroll(body, "DivStrip", true, 8);
    v195.Position = UDim2.fromOffset(0, 0);
    v195.Size = UDim2.new(1, 0, 0, 46);
    v195.ScrollBarThickness = 2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = v195;

    for i = 0, DungeonConfig.CW_MAX_DIV do
        local v196 = DungeonConfig.AscensionDiv(i);
        local v197 = i == math_clamp_ret;
        local v198 = u186 < i;
        local v199;

        if v197 then
            v199 = v196.accent;
        elseif v198 then
            v199 = DungeonMenuTheme.KEY_DIM;
        else
            v199 = DungeonMenuTheme.KEY_IDLE;
        end;

        local v200;

        if v197 then
            v200 = DungeonMenuTheme.AaInkForFill(v196.accent);
        elseif v198 then
            v200 = DungeonMenuTheme.DIM;
        else
            v200 = DungeonMenuTheme.WHITE;
        end;

        local v201;

        if i == u186 then
            v201 = string.format("A%d ★", i);
        else
            v201 = string.format("A%d", i);
        end;

        local v202, v203 = DungeonMenuTheme.Key(v195, "Div_" .. i, v201, v199, v200, 9, function() -- Line: 672
            -- upvalues: i (copy), u186 (copy), u189 (copy), u184 (copy)
            u184.setLadderTarget(i, i ~= u186 and 1 or u189);
        end);
        v202.LayoutOrder = i + 1;
        v202.Size = UDim2.fromOffset(portrait and 58 or 72, 44);
        v203.TextSize = 12;
        local _ = i;
    end;

    local v204 = portrait and 108 or (compactH and 54 or 62);
    local v205 = DungeonMenuTheme.Blank(body, "LadderFooter", 10);
    v205.Position = UDim2.new(0, 0, 1, -v204);
    v205.Size = UDim2.new(1, 0, 0, v204);
    local v206;

    if ascensionGate and (v191 and v193) then
        v206 = math_clamp_ret + 1;
    else
        v206 = math_clamp_ret;
    end;

    local v207 = DungeonConfig.TierForDiv(v206);
    local v208 = DungeonConfig.WeeklyPointsForRun(4, true, v207.key, "standard", 0);
    local v209 = DungeonConfig.DelveXpForRun(4, true, v207.key, "standard", 0);
    local v210;

    if ascensionGate then
        if v191 then
            v210 = v193;
        else
            v210 = v191;
        end;
    else
        v210 = ascensionGate;
    end;

    local v211 = DungeonConfig.CurrencyWarsScale(math_clamp_ret, math_clamp_ret2, 2, false, v210, false);
    local v212 = (DungeonConfig.TIER_DEF_BONUS[v207.key] or 0) + v211.defBonus;
    local v213;

    if ascensionGate and (v191 and v193) then
        v213 = math.clamp(u192.affixCount + 1, 3, 4);
    else
        v213 = u192.affixCount;
    end;

    local v214 = {};
    local v215 = {
        label = "Weekly Pts",
        val = DungeonMenuTheme.FormatShortPts(v208),
        col = DungeonMenuTheme.GOLD
    };
    local v216 = {
        label = "Delve XP",
        val = DungeonMenuTheme.FormatShortPts(v209),
        col = DungeonMenuTheme.EMERALD
    };
    local v217 = {
        label = "Enemy DEF",
        val = "+" .. tostring(v212),
        col = DungeonMenuTheme.FROST
    };
    local v218 = {
        label = "Affixes",
        val = tostring(v213)
    };
    local v219;

    if v213 >= 3 then
        v219 = DungeonMenuTheme.CRIMSON;
    else
        v219 = DungeonMenuTheme.VIOLET;
    end;

    v218.col = v219;
    v214[1], v214[2], v214[3], v214[4] = v215, v216, v217, v218;
    local v220;

    if portrait then
        v220 = math_max_ret;
    else
        local math_floor_ret = math.floor(math_max_ret * 0.46);
        v220 = math.min(390, math_floor_ret);
    end;

    local math_floor_ret = math.floor((v220 - 18) / 4);

    for i, v in ipairs(v214) do
        local v221 = DungeonMenuTheme.Tile(v205, "Med_" .. i, DungeonMenuTheme.SURFACE_DEEP, 10, 0.04);
        v221.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 6), 2);
        v221.Size = UDim2.fromOffset(math_floor_ret, portrait and 48 or v204 - 4);
        local v222 = DungeonMenuTheme.Label(v221, "V", v.val, (portrait or compactH) and 13 or 15, v.col, 11, "title");
        v222.TextXAlignment = Enum.TextXAlignment.Center;
        v222.Position = UDim2.fromOffset(2, 4);
        v222.Size = UDim2.new(1, -4, 0, 20);
        local v223 = DungeonMenuTheme.Label(v221, "L", v.label, portrait and 9 or 10, DungeonMenuTheme.MUTED, 11, "body");
        v223.TextXAlignment = Enum.TextXAlignment.Center;
        v223.Position = UDim2.new(0, 2, 1, -18);
        v223.Size = UDim2.new(1, -4, 0, 14);
        v223.TextTruncate = Enum.TextTruncate.AtEnd;
    end;

    local v224, v225 = u184.canLaunchRun();
    local u226;

    if v224 then
        u226 = not v194;
    else
        u226 = v224;
    end;

    local u227 = v193 and v191;
    local v228;

    if v194 then
        v228 = string.format("Locked (Clear %s first)", DungeonConfig.AscensionCode(u186, u189));
    elseif v224 then
        if u227 then
            v228 = string.format("Start Ascension Match (A%d -> A%d) - FREE", u186, u186 + 1);
        else
            v228 = string.format("Start Match (%s) - FREE", DungeonConfig.AscensionCode(math_clamp_ret, math_clamp_ret2));
        end;
    else
        v228 = v225 or "Locked";
    end;

    local v229;

    if u226 then
        if u227 then
            v229 = DungeonMenuTheme.KEY_CRIMSON;
        else
            v229 = DungeonMenuTheme.KEY_HERO;
        end;
    else
        v229 = DungeonMenuTheme.KEY_DIM;
    end;

    local v230;

    if u226 then
        if u227 then
            v230 = DungeonMenuTheme.WHITE;
        else
            v230 = DungeonMenuTheme.DARK_INK;
        end;
    else
        v230 = DungeonMenuTheme.MUTED;
    end;

    local v231 = portrait and 56 or 4;
    local v232 = portrait and 48 or math.max(46, v204 - 8);
    local v233 = v193 and 0 or (portrait and 120 or 156);

    if not v193 then
        local v234, v235 = DungeonMenuTheme.Key(v205, "ReturnHighest", portrait and "Current ★" or "Return to Highest Rank", DungeonMenuTheme.KEY_GOLD, DungeonMenuTheme.WHITE, 11, function() -- Line: 733
            -- upvalues: u184 (copy), u186 (copy), u189 (copy)
            u184.setLadderTarget(u186, u189);
        end);

        if portrait then
            v234.Position = UDim2.fromOffset(0, v231);
            v234.Size = UDim2.fromOffset(v233, v232);
        else
            v234.AnchorPoint = Vector2.new(1, 0.5);
            local UDim2_new = UDim2.new;
            local math_floor_ret2 = math.floor(math_max_ret * 0.28);
            v234.Position = UDim2_new(1, -(math.clamp(math_floor_ret2, 186, 260) + 8), 0.5, 0);
            v234.Size = UDim2.fromOffset(v233, v232);
        end;

        v235.TextSize = 11;
    end;

    local v236, v237 = DungeonMenuTheme.Key(v205, "LadderStartBtn", v228, v229, v230, 11, function() -- Line: 747
        -- upvalues: u226 (copy), u184 (copy), u227 (copy), DungeonConfig (ref), math_clamp_ret (copy), math_clamp_ret2 (copy)
        if not u226 then
            return;
        end;

        u184.startRun(u227, DungeonConfig.ProtocolIndex(math_clamp_ret, math_clamp_ret2));
    end);
    v236.Interactable = u226;

    if portrait then
        v236.Position = UDim2.fromOffset(v233 <= 0 and 0 or v233 + 6, v231);
        v236.Size = UDim2.new(1, -(v233 <= 0 and 0 or v233 + 6), 0, v232);
    else
        local math_floor_ret2 = math.floor(math_max_ret * 0.28);
        local math_clamp_ret3 = math.clamp(math_floor_ret2, 186, 260);
        v236.AnchorPoint = Vector2.new(1, 0.5);
        v236.Position = UDim2.new(1, 0, 0.5, 0);
        v236.Size = UDim2.fromOffset(math_clamp_ret3, v232);
    end;

    v237.TextSize = portrait and 12 or 13;
    local math_max_ret3 = math.max(120, math_max_ret2 - 52 - v204 - 6);
    local v238 = DungeonMenuTheme.Blank(body, "LadderArea", 7);
    v238.Position = UDim2.fromOffset(0, 52);
    v238.Size = UDim2.new(1, 0, 0, math_max_ret3);
    local v239 = DungeonMenuTheme.Blank(v238, "DivHead", 8);
    v239.Size = UDim2.new(1, 0, 0, 44);
    local v240 = DungeonMenuTheme.Solid(v239, "DivPill", u192.accent, 9);
    v240.Position = UDim2.fromOffset(0, 9);
    v240.Size = UDim2.fromOffset(44, 26);
    local v241 = DungeonMenuTheme.Label(v240, "L", "A" .. tostring(math_clamp_ret), 13, DungeonMenuTheme.AaInkForFill(u192.accent), 10, "heading");
    v241.TextXAlignment = Enum.TextXAlignment.Center;
    v241.Size = UDim2.fromScale(1, 1);
    local v242 = DungeonMenuTheme.Label(v239, "Title", string.format("%s · %d Steps", u192.name, u192.steps), portrait and 14 or 17, DungeonMenuTheme.WHITE, 9, "title");
    v242.Position = UDim2.fromOffset(52, 0);
    v242.Size = UDim2.new(1, -160, 1, 0);
    v242.TextTruncate = Enum.TextTruncate.AtEnd;
    local v243;

    if math_clamp_ret2 < u192.steps then
        v243 = DungeonMenuTheme.KEY_IDLE;
    else
        v243 = DungeonMenuTheme.KEY_DIM;
    end;

    local v244, v245 = DungeonMenuTheme.Key(v239, "StepUp", "▲", v243, DungeonMenuTheme.WHITE, 9, function() -- Line: 785
        -- upvalues: math_clamp_ret2 (copy), u192 (copy), u184 (copy), math_clamp_ret (copy), DungeonConfig (ref)
        if math_clamp_ret2 < u192.steps then
            u184.setLadderTarget(math_clamp_ret, math_clamp_ret2 + 1);

            return;
        end;

        if math_clamp_ret < DungeonConfig.CW_MAX_DIV then
            u184.setLadderTarget(math_clamp_ret + 1, 1);
        end;
    end);
    v244.AnchorPoint = Vector2.new(1, 0);
    v244.Position = UDim2.new(1, -50, 0, 0);
    v244.Size = UDim2.fromOffset(44, 44);
    v245.TextSize = 15;
    local v246;

    if math_clamp_ret2 > 1 or math_clamp_ret > 0 then
        v246 = DungeonMenuTheme.KEY_IDLE;
    else
        v246 = DungeonMenuTheme.KEY_DIM;
    end;

    local v248, v249 = DungeonMenuTheme.Key(v239, "StepDown", "▼", v246, DungeonMenuTheme.WHITE, 9, function() -- Line: 797
        -- upvalues: math_clamp_ret2 (copy), u184 (copy), math_clamp_ret (copy), DungeonConfig (ref)
        if math_clamp_ret2 > 1 then
            u184.setLadderTarget(math_clamp_ret, math_clamp_ret2 - 1);

            return;
        end;

        if math_clamp_ret > 0 then
            local v247 = DungeonConfig.AscensionDiv(math_clamp_ret - 1);
            u184.setLadderTarget(math_clamp_ret - 1, v247.steps);
        end;
    end);
    v248.AnchorPoint = Vector2.new(1, 0);
    v248.Position = UDim2.new(1, 0, 0, 0);
    v248.Size = UDim2.fromOffset(44, 44);
    v249.TextSize = 15;
    local v250 = makeScroll(v238, "StepScroll", false, 8);
    v250.Position = UDim2.fromOffset(0, 48);
    v250.Size = UDim2.new(1, 0, 1, -48);
    local math_max_ret4 = math.max(1, math_clamp_ret2 - 3);
    local v251 = 2;

    for i = math.min(u192.steps, math_clamp_ret2 + 2), math_max_ret4, -1 do
        local v252 = i == math_clamp_ret2;
        local v253;

        if u186 < math_clamp_ret then
            v253 = true;
        elseif math_clamp_ret == u186 then
            v253 = u189 < i;
        else
            v253 = false;
        end;

        local v254;

        if math_clamp_ret < u186 then
            v254 = true;
        elseif math_clamp_ret == u186 then
            v254 = i < u189;
        else
            v254 = false;
        end;

        local v255;

        if math_clamp_ret == u186 then
            v255 = i == u189;
        else
            v255 = false;
        end;

        local ascensionGate2 = u192.ascensionGate;

        if ascensionGate2 then
            if i == u192.steps then
                ascensionGate2 = math_clamp_ret < DungeonConfig.CW_MAX_DIV;
            else
                ascensionGate2 = false;
            end;
        end;

        local v256;

        if ascensionGate2 then
            if v191 then
                v256 = v255;
            else
                v256 = v191;
            end;
        else
            v256 = ascensionGate2;
        end;

        local v257 = DungeonConfig.CurrencyWarsScale(math_clamp_ret, i, 2, false, v256, false);
        local v258 = v252 and (portrait and 92 or 82) or 50;
        local v259;

        if v252 then
            v259 = Color3.fromRGB(116, 86, 26):Lerp(u192.accent, 0.25);
        elseif v253 then
            v259 = DungeonMenuTheme.SURFACE_DEEP;
        else
            v259 = DungeonMenuTheme.SURFACE;
        end;

        local v260 = DungeonMenuTheme.Panel(v250, "StepRow_" .. i, v259, 8, v252 and 0.02 or 0.14);
        v260.Position = UDim2.fromOffset(0, v251);
        v260.Size = UDim2.new(1, -6, 0, v258);

        if v252 then
            local v261 = DungeonMenuTheme.Solid(v260, "GoldTop", u192.accent, 10);
            v261.Size = UDim2.new(1, -12, 0, 2);
            v261.Position = UDim2.fromOffset(6, 4);
            local v262 = DungeonMenuTheme.Solid(v260, "GoldBot", u192.accent, 10);
            v262.Size = UDim2.new(1, -12, 0, 2);
            v262.Position = UDim2.new(0, 6, 1, -8);
        end;

        local v263 = portrait and 58 or 78;
        local v264;

        if v252 then
            v264 = u192.accent;
        else
            v264 = DungeonMenuTheme.INSET;
        end;

        local v265 = DungeonMenuTheme.Tile(v260, "StepNum", v264, 9, v252 and 0.05 or 0.12);
        v265.Position = UDim2.fromOffset(10, 8);
        v265.Size = UDim2.fromOffset(v263, v258 - 18);
        local v266;

        if v252 then
            v266 = DungeonMenuTheme.AaInkForFill(u192.accent);
        elseif v253 then
            v266 = DungeonMenuTheme.DIM;
        else
            v266 = DungeonMenuTheme.GOLD;
        end;

        local v267 = DungeonMenuTheme.Label(v265, "N", tostring(i), v252 and 24 or 16, v266, 10, "title");
        v267.TextXAlignment = Enum.TextXAlignment.Center;
        v267.Size = UDim2.fromScale(1, 1);
        local v268;

        if v255 and (v191 and ascensionGate2) then
            v268 = DungeonMenuTheme.CRIMSON;
        elseif v255 then
            v268 = DungeonMenuTheme.GOLD;
        elseif v254 then
            v268 = DungeonMenuTheme.EMERALD;
        else
            v268 = DungeonMenuTheme.DIM;
        end;

        local v269 = v263 + 20;
        local string_format_ret = string.format("%s · %s", DungeonConfig.AscensionCode(math_clamp_ret, i), v255 and (v191 and ascensionGate2) and "ASCENSION MATCH READY" or (v255 and "CURRENT PROTOCOL" or (v254 and "CLEARED · PLAYABLE" or "LOCKED")));
        local v270 = DungeonMenuTheme.Label(v260, "Top", string_format_ret, v252 and 14 or 12, v268, 10, "heading");
        v270.Position = UDim2.fromOffset(v269, v252 and 10 or 6);
        v270.Size = UDim2.new(1, -(v269 + 16), 0, 18);
        v270.TextTruncate = Enum.TextTruncate.AtEnd;
        local string_format_ret2 = string.format("HP x%.2f · ATK x%.2f · DEF +%d · %d Affix%s", v257.hpMult, v257.dmgMult, v257.defBonus, u192.affixCount, u192.affixCount == 1 and "" or "es");
        local v271;

        if v253 then
            v271 = DungeonMenuTheme.MUTED;
        else
            v271 = DungeonMenuTheme.WHITE;
        end;

        local v272 = DungeonMenuTheme.Label(v260, "Mid", string_format_ret2, v252 and 12 or 11, v271, 10, "num");
        v272.Position = UDim2.fromOffset(v269, v252 and 30 or 24);
        v272.Size = UDim2.new(1, -(v269 + 16), 0, 18);
        v272.TextTruncate = Enum.TextTruncate.AtEnd;

        if v252 then
            local v273 = {};

            if math_clamp_ret >= 2 then
                table.insert(v273, "Adaptive RES");
            end;

            if math_clamp_ret >= 4 then
                table.insert(v273, "Boss RES 75%");
            end;

            if math_clamp_ret >= 5 then
                local string_format = string.format;
                local math_floor_ret2 = math.floor(u192.startHpFrac * 100 + 0.5);
                table.insert(v273, string_format("Start %d%% HP", math_floor_ret2));
            end;

            local v274 = DungeonConfig.TierForDiv(math_clamp_ret).name .. " tier";
            table.insert(v273, v274);

            if u192.frenziedRooms > 0 then
                table.insert(v273, string.format("%d Frenzied Room%s", u192.frenziedRooms, u192.frenziedRooms == 1 and "" or "s"));
            end;

            if ascensionGate2 then
                table.insert(v273, "Ascension Match Gate (+2 Prisms, +50% RP)");
            end;

            local math_floor_ret2 = math.floor((u192.rpBonusPct or 0) * 100 + 0.5);

            if math_floor_ret2 > 0 then
                table.insert(v273, string.format("+%d%% RP Bonus", math_floor_ret2));
            end;

            if #v273 == 0 then
                table.insert(v273, "No Demotion on Defeat · Clear with 70%+ Vitality for 3 Stars (+3 Steps)");
            end;

            local v275 = DungeonMenuTheme.Label(v260, "Extras", table.concat(v273, " · "), 11, DungeonMenuTheme.GOLD_SOFT, 10, "body");
            v275.Position = UDim2.fromOffset(v269, 50);
            v275.Size = UDim2.new(1, -(v269 + 16), 0, v258 - 56);
            v275.TextWrapped = true;
            v275.TextTruncate = Enum.TextTruncate.AtEnd;
        end;

        makeClickCatcher(v260, "PickStep_" .. i, 11, function() -- Line: 895
            -- upvalues: u184 (copy), math_clamp_ret (copy), i (copy)
            u184.setLadderTarget(math_clamp_ret, i);
        end);
        v251 = v251 + (v258 + 6);
        local _ = i;
    end;

    v250.CanvasSize = UDim2.fromOffset(0, v251 + 6);
end;

function v1.RenderMatchRecord(u276: table) -- Line: 906
    -- upvalues: DungeonMenuTheme (copy), makeScroll (copy), DungeonConfig (copy)
    local data = u276.data;
    local body = u276.body;
    local math_max_ret = math.max(300, u276.bodyW);
    local portrait = u276.size.portrait;
    local compact = u276.size.compact;
    local v277 = data and (tonumber(data.winStreak) or 0) or 0;
    local v278 = (not data or typeof(data.matchHistory) ~= "table") and {} or data.matchHistory;
    local v279 = DungeonMenuTheme.Blank(body, "HistTop", 8);
    v279.Size = UDim2.new(1, 0, 0, 46);
    local v280 = 0;
    local v281 = portrait and 78 or 112;

    for _, v in ipairs({ {
            key = "all",
            label = "All Records"
        }, {
            key = "standard",
            label = "Standard"
        }, {
            key = "chill",
            label = "Chill"
        } }) do
        local v282 = u276.historyFilter == v.key;
        local v283;

        if v282 then
            v283 = DungeonMenuTheme.KEY_ACTIVE;
        else
            v283 = DungeonMenuTheme.KEY_IDLE;
        end;

        local v284;

        if v282 then
            v284 = DungeonMenuTheme.DARK_INK;
        else
            v284 = DungeonMenuTheme.WHITE;
        end;

        local v285, v286 = DungeonMenuTheme.Key(v279, "Filt_" .. v.key, v.label, v283, v284, 9, function() -- Line: 929
            -- upvalues: u276 (copy), v (copy)
            u276.setHistoryFilter(v.key);
        end);
        v285.Position = UDim2.fromOffset(v280, 0);
        v285.Size = UDim2.fromOffset(v281, 44);
        v286.TextSize = portrait and 11 or 12;
        v280 = v280 + (v281 + 6);
    end;

    local v287 = DungeonMenuTheme.Tile(v279, "WinStreakPill", DungeonMenuTheme.SURFACE_DEEP, 9, 0.04);
    v287.AnchorPoint = Vector2.new(1, 0.5);
    v287.Position = UDim2.new(1, 0, 0.5, 0);
    v287.Size = UDim2.fromOffset(portrait and 112 or 164, 38);
    local Label = DungeonMenuTheme.Label;
    local string_format_ret = string.format("Win Streak: %d", v277);
    local v288;

    if v277 > 0 then
        v288 = DungeonMenuTheme.GOLD;
    else
        v288 = DungeonMenuTheme.MUTED;
    end;

    local v289 = Label(v287, "S", string_format_ret, portrait and 11 or 13, v288, 10, "heading");
    v289.TextXAlignment = Enum.TextXAlignment.Center;
    v289.Size = UDim2.fromScale(1, 1);
    local v290 = makeScroll(body, "HistoryScroll", false, 7);
    v290.Position = UDim2.fromOffset(0, 52);
    v290.Size = UDim2.new(1, 0, 1, -52);
    local v291 = {};

    for _, v in ipairs(v278) do
        if typeof(v) == "table" and (u276.historyFilter == "all" or (v.mode == "chill" and "chill" or "standard") == u276.historyFilter) then
            table.insert(v291, v);
        end;
    end;

    if #v291 == 0 then
        local v292 = DungeonMenuTheme.Panel(v290, "EmptyCard", DungeonMenuTheme.SURFACE_DEEP, 8, 0.06);
        v292.Position = UDim2.fromOffset(0, 6);
        v292.Size = UDim2.new(1, -6, 0, 110);
        local v293 = DungeonMenuTheme.Label(v292, "Txt", "No Dungeon runs recorded yet for this filter.\nComplete a Standard or Chill run to log your Grade, Vitality, Loadout, and Curios here.", 13, DungeonMenuTheme.MUTED, 9, "body");
        v293.TextWrapped = true;
        v293.TextXAlignment = Enum.TextXAlignment.Center;
        v293.Position = UDim2.fromOffset(18, 12);
        v293.Size = UDim2.new(1, -36, 1, -24);
        v290.CanvasSize = UDim2.fromOffset(0, 124);

        return;
    end;

    local v294 = 4;

    for i, v in ipairs(v291) do
        local v295 = v.mode == "chill";
        local v296 = v.won == true;
        local v297 = tonumber(v.stars) or 0;
        local v298 = tonumber(v.vit) or 0;
        local v299, v300 = DungeonMenuTheme.GradeOf(v296, v297, v298, v295 and "chill" or "standard");
        local v301 = DungeonConfig.Difficulty((tostring(v.diff or "glimmer")));
        local v302 = tostring(v.cwCode or "A0-1");
        local v303 = v.asc == true;
        local v304 = tonumber(v.rp) or 0;
        local v305 = tonumber(v.sec) or 0;
        local v306 = tostring(v.wep or "blade");
        local v307 = u276.weaponElementOf(v306);
        local v308;

        if typeof(v.petEl) == "string" and v.petEl ~= "" then
            v308 = v.petEl;
        else
            v308 = nil;
        end;

        local v309 = typeof(v.cur) ~= "table" and {} or v.cur;
        local v310 = portrait and 104 or 88;
        local v311 = DungeonMenuTheme.Panel(v290, "Rec_" .. i, DungeonMenuTheme.SURFACE, 8, 0.05);
        v311.Position = UDim2.fromOffset(0, v294);
        v311.Size = UDim2.new(1, -6, 0, v310);
        local v312;

        if v295 then
            v312 = DungeonMenuTheme.EMERALD;
        elseif v303 then
            v312 = DungeonMenuTheme.CRIMSON;
        else
            v312 = DungeonMenuTheme.VIOLET;
        end;

        local v313 = DungeonMenuTheme.Solid(v311, "ModeBar", v312, 9);
        v313.Position = UDim2.fromOffset(6, 6);
        v313.Size = UDim2.new(0, 3, 1, -14);
        local v314 = portrait and 54 or 62;
        DungeonMenuTheme.DrawGradeBadge(v311, v299, v300, v314, 9).Position = UDim2.fromOffset(14, math.floor((v310 - v314) * 0.5) - 2);
        local v315 = v314 + 22;
        local v316 = v295 and "CHILL" or (v303 and "ASCENSION" or "STANDARD");
        local v317;

        if v295 then
            v317 = string.format("%s · %s · Vitality %d%%", v316, v301.name, v298);
        else
            v317 = string.format("%s · %s · %s · Vitality %d%%", v316, v302, v301.shortName, v298);
        end;

        local v318 = DungeonMenuTheme.Label(v311, "Head", v317, portrait and 12 or 14, DungeonMenuTheme.WHITE, 9, "heading");
        v318.Position = UDim2.fromOffset(v315, 10);
        v318.Size = UDim2.new(1, -(v315 + 94), 0, 18);
        v318.TextTruncate = Enum.TextTruncate.AtEnd;
        local string_format_ret2 = string.format("%s%s", DungeonMenuTheme.ClockText(v305), v304 <= 0 and "" or string.format(" · +%d RP", v304));
        local v319 = DungeonMenuTheme.Label(v311, "Time", string_format_ret2, portrait and 11 or 12, DungeonMenuTheme.GOLD, 9, "num");
        v319.TextXAlignment = Enum.TextXAlignment.Right;
        v319.AnchorPoint = Vector2.new(1, 0);
        v319.Position = UDim2.new(1, -12, 0, 10);
        v319.Size = UDim2.fromOffset(92, 18);
        local v320 = 36;
        local v321 = DungeonMenuTheme.Tile(v311, "WepSlot", DungeonMenuTheme.INSET, 9, 0.06);
        v321.Position = UDim2.fromOffset(v315, v320);
        v321.Size = UDim2.fromOffset(32, 32);
        local v322 = DungeonMenuTheme.DrawElemIcon(v321, v307, 20, 10);
        v322.AnchorPoint = Vector2.new(0.5, 0.5);
        v322.Position = UDim2.fromScale(0.5, 0.5);
        local v323 = v315 + 38;

        if v308 then
            local v324 = DungeonMenuTheme.Tile(v311, "PetSlot", DungeonMenuTheme.INSET, 9, 0.06);
            v324.Position = UDim2.fromOffset(v323, v320);
            v324.Size = UDim2.fromOffset(32, 32);
            local v325 = DungeonMenuTheme.DrawElemIcon(v324, v308, 20, 10);
            v325.AnchorPoint = Vector2.new(0.5, 0.5);
            v325.Position = UDim2.fromScale(0.5, 0.5);
            v323 = v323 + 38;
        end;

        local v326 = DungeonMenuTheme.Hairline(v311, "Sep", DungeonMenuTheme.LINE, 0.6, 9);
        v326.Position = UDim2.fromOffset(v323, v320 + 4);
        v326.Size = UDim2.fromOffset(1, 24);
        local v327 = v323 + 8;

        for i2 = 1, math.min(compact and 4 or 5, #v309) do
            if v327 + 34 > math_max_ret - 24 then
                break;
            end;

            local v328 = DungeonMenuTheme.Tile(v311, "Cur_" .. i2, DungeonMenuTheme.INSET, 9, 0.06);
            v328.Position = UDim2.fromOffset(v327, v320);
            v328.Size = UDim2.fromOffset(32, 32);
            local v329 = DungeonMenuTheme.DrawCurioIcon(v328, v309[i2], 22, 10);
            v329.AnchorPoint = Vector2.new(0.5, 0.5);
            v329.Position = UDim2.fromScale(0.5, 0.5);
            v327 = v327 + 36;
            local _ = i2;
        end;

        if #v309 == 0 then
            local v330;

            if v296 then
                v330 = DungeonMenuTheme.EMERALD;
            else
                v330 = DungeonMenuTheme.ERROR_TEXT;
            end;

            local v331 = DungeonMenuTheme.Label(v311, "NoCur", v296 and "Cleared" or "Defeated", 11, v330, 9, "body");
            v331.Position = UDim2.fromOffset(v327, v320);
            v331.Size = UDim2.fromOffset(110, 32);
        end;

        v294 = v294 + (v310 + 8);
    end;

    v290.CanvasSize = UDim2.fromOffset(0, v294 + 8);
end;

function v1.RenderWeeklyRibbon(u332: table, p333: userdata, p334: number, p335: number) -- Line: 1072
    -- upvalues: DungeonMenuTheme (copy), makeScroll (copy), DungeonConfig (copy), makeClickCatcher (copy)
    local data = u332.data;

    if not data then
        local v336 = DungeonMenuTheme.Label(p333, "Load", "Loading Weekly Divergent Track...", 13, DungeonMenuTheme.MUTED, 8, "body");
        v336.TextXAlignment = Enum.TextXAlignment.Center;
        v336.Size = UDim2.fromScale(1, 1);

        return;
    end;

    local v337, v338, v339 = u332.computeStats(data);
    local v340 = typeof(data.claimedWeekly) ~= "table" and {} or data.claimedWeekly;
    local v341 = tonumber(data.level) or 1;
    local v342 = tonumber(data.weeklyResetAt);

    if not v342 then
        local v343;

        if typeof(data.bounties) == "table" then
            v343 = tonumber(data.bounties.resetWeeklyAt);
        else
            v343 = nil;
        end;

        v342 = v343 or 0;
    end;

    local portrait = u332.size.portrait;
    local compactH = u332.size.compactH;
    local v344 = portrait and 96 or 64;
    local math_max_ret = math.max(150, p335 - v344 - 8);
    local v345 = DungeonMenuTheme.Panel(p333, "WeeklyRibbonPanel", DungeonMenuTheme.SURFACE_DEEP, 6, 0.04);
    v345.Position = UDim2.fromOffset(0, 0);
    v345.Size = UDim2.new(1, 0, 0, math_max_ret);
    local v346 = makeScroll(v345, "WeeklyTrackRibbon", true, 7);
    v346.Position = UDim2.fromOffset(10, 10);
    v346.Size = UDim2.new(1, -20, 1, -24);
    v346.ScrollBarThickness = 5;
    local v347 = portrait and 118 or 142;
    local math_clamp_ret = math.clamp(math_max_ret - 64, 118, 176);
    local v348 = #DungeonConfig.WEEKLY_TRACK * (v347 + 10) - 10 + 16;
    local v349 = DungeonMenuTheme.Blank(v346, "Canvas", 7);
    v349.Size = UDim2.fromOffset(math.max(v348, p334 - 24), (math.max(math_max_ret - 28, math_clamp_ret + 34)));
    local v350 = math_clamp_ret + 18;
    local v351 = math.floor(v347 * 0.5) + 8;
    local math_max_ret2 = math.max(20, (#DungeonConfig.WEEKLY_TRACK - 1) * (v347 + 10) + v351 - v351);
    local v352 = DungeonMenuTheme.Solid(v349, "TimelineBack", DungeonMenuTheme.TRACK, 8);
    v352.Position = UDim2.fromOffset(v351, v350);
    v352.Size = UDim2.fromOffset(math_max_ret2, 4);
    local v353 = v337 / math.max(1, v338);
    local math_clamp_ret2 = math.clamp(v353, 0, 1);
    local v354 = DungeonMenuTheme.Solid(v349, "TimelineFill", DungeonMenuTheme.GOLD, 9);
    v354.Position = UDim2.fromOffset(v351, v350);
    v354.Size = UDim2.fromOffset(math.floor(math_max_ret2 * math_clamp_ret2), 4);
    local u355 = nil;

    for i, v in ipairs(DungeonConfig.WEEKLY_TRACK) do
        local v356 = 8 + (i - 1) * (v347 + 10);
        local v357 = v340[v.key] == true;
        local v358 = v.points <= v337;
        local u359;

        if v358 then
            u359 = not v357;
        else
            u359 = v358;
        end;

        local v360 = v338 <= v.points;
        local v361;

        if u359 then
            v361 = DungeonMenuTheme.KEY_GOLD;
        elseif v357 then
            v361 = Color3.fromRGB(22, 52, 46);
        elseif v360 then
            v361 = Color3.fromRGB(48, 28, 76);
        else
            v361 = DungeonMenuTheme.SURFACE;
        end;

        local v362 = DungeonMenuTheme.Panel(v349, "WkNode_" .. v.key, v361, 8, u359 and 0.02 or 0.08);
        v362.Position = UDim2.fromOffset(v356, 2);
        v362.Size = UDim2.fromOffset(v347, math_clamp_ret);

        if u359 then
            local v363 = DungeonMenuTheme.Solid(v362, "Glow", DungeonMenuTheme.GOLD, 9);
            v363.Position = UDim2.fromOffset(6, 5);
            v363.Size = UDim2.new(1, -14, 0, 3);
        end;

        local v364 = {};
        local v365, v366;

        if v.lunarium > 0 then
            v365 = DungeonMenuTheme.Comma(v.lunarium);
            local v367 = DungeonMenuTheme.Comma(v.lunarium) .. " Lunarium";
            table.insert(v364, v367);
            v366 = 9508;
        else
            v365 = "";
            v366 = 9508;
        end;

        if v.gems > 0 then
            if v365 == "" then
                v365 = DungeonMenuTheme.Comma(v.gems);
                v366 = 112;
            end;

            local v368 = DungeonMenuTheme.Comma(v.gems) .. " Gems";
            table.insert(v364, v368);
        end;

        local u369 = v;

        for _, v2 in ipairs(v.items) do
            local v370;

            if v2.minLevel == nil or v341 >= v2.minLevel then
                v370 = false;
            else
                v370 = v2.fallbackId ~= nil;
            end;

            local v371;

            if v370 then
                v371 = v2.fallbackId;
            else
                v371 = v2.id;
            end;

            local v372;

            if v370 then
                v372 = v2.fallbackCount or v2.count;
            else
                v372 = v2.count;
            end;

            local v373;

            if v370 then
                v373 = v2.fallbackName or v2.name;
            else
                v373 = v2.name;
            end;

            if #u369.items > 0 and v360 then
                v365 = tostring(v372) .. "x";
            else
                v371 = v366;
            end;

            table.insert(v364, string.format("%dx %s", v372, string.gsub(v373, "^Dungeons %- ", "")));
            v366 = v371;
        end;

        local v374 = DungeonMenuTheme.Tile(v362, "IconSlot", DungeonMenuTheme.INSET, 9, 0.04);
        v374.AnchorPoint = Vector2.new(0.5, 0);
        v374.Position = UDim2.new(0.5, -2, 0, 14);
        v374.Size = UDim2.fromOffset(48, 48);
        local v375 = DungeonMenuTheme.Blank(v374, "Hold", 10);
        v375.AnchorPoint = Vector2.new(0.5, 0.5);
        v375.Position = UDim2.fromScale(0.5, 0.5);
        v375.Size = UDim2.fromOffset(32, 32);
        u332.drawAtlasIcon(v375, v366, 32, 10);
        local v376 = DungeonMenuTheme.Label(v362, "Qty", v365, 12, DungeonMenuTheme.GOLD, 10, "num");
        v376.TextXAlignment = Enum.TextXAlignment.Center;
        v376.Position = UDim2.fromOffset(6, 64);
        v376.Size = UDim2.new(1, -14, 0, 16);
        local v377 = DungeonMenuTheme.Label(v362, "Name", u369.title, 11, DungeonMenuTheme.WHITE, 10, "card");
        v377.TextXAlignment = Enum.TextXAlignment.Center;
        v377.Position = UDim2.fromOffset(6, 80);
        v377.Size = UDim2.new(1, -14, 0, 16);
        v377.TextTruncate = Enum.TextTruncate.AtEnd;
        local v378 = v357 and "Claimed ✓" or (u359 and "Tap to Claim!" or DungeonMenuTheme.Comma(u369.points) .. " pts");
        local v379;

        if v357 then
            v379 = DungeonMenuTheme.EMERALD;
        elseif u359 then
            v379 = DungeonMenuTheme.GOLD;
        else
            v379 = DungeonMenuTheme.MUTED;
        end;

        local v380 = DungeonMenuTheme.Label(v362, "Foot", v378, 11, v379, 10, "num");
        v380.TextXAlignment = Enum.TextXAlignment.Center;
        v380.Position = UDim2.new(0, 6, 1, -24);
        v380.Size = UDim2.new(1, -14, 0, 16);
        local string_format_ret = string.format("%s (%s pts): %s", u369.title, DungeonMenuTheme.Comma(u369.points), table.concat(v364, " · "));
        makeClickCatcher(v362, "WkHit_" .. u369.key, 11, function() -- Line: 1204
            -- upvalues: u355 (ref), string_format_ret (copy), DungeonMenuTheme (ref), u359 (copy), u332 (copy), u369 (copy)
            if u355 then
                u355.Text = string_format_ret;
                u355.TextColor3 = DungeonMenuTheme.WHITE;
            end;

            if u359 then
                u332.remote:FireServer("claimWeekly", u369.key);
            end;
        end);
        local v381;

        if v357 then
            v381 = DungeonMenuTheme.EMERALD;
        elseif v358 then
            v381 = DungeonMenuTheme.GOLD;
        else
            v381 = DungeonMenuTheme.DIM;
        end;

        local v382 = DungeonMenuTheme.Solid(v349, "Node_" .. i, v381, 10);
        v382.AnchorPoint = Vector2.new(0.5, 0.5);
        v382.Position = UDim2.fromOffset(v356 + math.floor(v347 * 0.5), v350 + 2);
        v382.Size = UDim2.fromOffset(v358 and 12 or 8, v358 and 12 or 8);
    end;

    v346.CanvasSize = UDim2.fromOffset(v348 + 12, 0);
    local v383 = DungeonMenuTheme.Panel(p333, "WeeklyFoot", DungeonMenuTheme.SURFACE, 8, 0.04);
    v383.Position = UDim2.new(0, 0, 1, -v344);
    v383.Size = UDim2.new(1, 0, 0, v344);
    local v384 = DungeonMenuTheme.Label(v383, "CurPts", string.format("Current Points: %s / %s", DungeonMenuTheme.Comma(v337), DungeonMenuTheme.Comma(v338)), portrait and 13 or 15, DungeonMenuTheme.GOLD, 9, "title");
    v384.Position = UDim2.fromOffset(14, 8);
    v384.Size = UDim2.new(1, -(portrait and 28 or 196), 0, 20);
    v384.TextTruncate = Enum.TextTruncate.AtEnd;
    local v385 = DungeonMenuTheme.Label(v383, "Inspect", v342 <= 0 and "Tap any milestone card to inspect or claim rewards." or "Resets in " .. DungeonMenuTheme.DurationText(v342 - os.time()) .. " · Tap any milestone card to inspect or claim rewards.", 11, DungeonMenuTheme.MUTED, 9, "body");
    v385.Position = UDim2.fromOffset(14, 28);
    v385.Size = UDim2.new(1, -(portrait and 28 or 196), 0, 18);
    v385.TextTruncate = Enum.TextTruncate.AtEnd;
    local u386 = v339 > 0;
    local v387;

    if u386 then
        v387 = string.format("Claim All (%d)", v339);
    else
        v387 = v338 <= v337 and "All Claimed ✓" or "Nothing to Claim";
    end;

    local v388;

    if u386 then
        v388 = DungeonMenuTheme.KEY_EMERALD;
    else
        v388 = DungeonMenuTheme.KEY_DIM;
    end;

    local v389;

    if u386 then
        v389 = DungeonMenuTheme.EMERALD_INK;
    else
        v389 = DungeonMenuTheme.MUTED;
    end;

    local v390, v391 = DungeonMenuTheme.Key(v383, "ClaimAllWeekly", v387, v388, v389, 10, function() -- Line: 1240
        -- upvalues: u386 (copy), u332 (copy)
        if not u386 then
            return;
        end;

        u332.remote:FireServer("claimWeekly", "all");
    end);
    v390.Interactable = u386;

    if portrait then
        v390.Position = UDim2.fromOffset(12, 48);
        v390.Size = UDim2.new(1, -24, 0, 44);
    else
        v390.AnchorPoint = Vector2.new(1, 0.5);
        v390.Position = UDim2.new(1, -12, 0.5, 0);
        v390.Size = UDim2.fromOffset(168, 44);
    end;

    v391.TextSize = compactH and 12 or 13;
end;

return v1;