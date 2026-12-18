-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local GlowMeter = require(script_Parent.GlowMeter);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local TrialsConfig = require(script_Parent.TrialsConfig);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret3 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret4 = Color3.fromRGB(96, 158, 186);
local Color3_fromRGB_ret5 = Color3.fromRGB(44, 98, 122);
local Color3_fromRGB_ret6 = Color3.fromRGB(70, 92, 104);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 168, 156);
local ACCENT = GameConsole.ACCENT;
local u2 = { "I", "II", "III" };

local function blank(p3: userdata, p4: string) -- Line: 60
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function label(p5: userdata, p6: string, p7: string, p8, p9: number, p10: boolean?, p11: userdata?, p12: boolean?) -- Line: 69
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;

    if not p11 then
        if p10 then
            p11 = FONT_MEDIUM;
        else
            p11 = FONT;
        end;
    end;

    TextLabel.FontFace = p11;
    TextLabel.Text = p7;
    TextLabel.TextColor3 = p8;
    TextLabel.TextSize = p9;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = p5;

    if not (p10 or p12) then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function itemIcon(p13: userdata, p14: number, p15: number) -- Line: 87
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;
    Frame.Size = UDim2.fromOffset(p15, p15);
    Frame.ZIndex = 4;
    local v16 = ItemAtlas[p14];

    if v16 then
        ItemIcon.Draw(Frame, v16, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    return Frame;
end;

local function duration(p17: number) -- Line: 99
    local math_floor_ret = math.floor(p17);
    local math_max_ret = math.max(0, math_floor_ret);
    local v18 = math_max_ret // 86400;
    local v19 = math_max_ret % 86400 // 3600;

    if v18 > 0 then
        return string.format("%dd %dh", v18, v19);
    end;

    return string.format("%dh %dm", v19, math_max_ret % 3600 // 60);
end;

local function stars(p20: number) -- Line: 106
    return string.rep("★", p20) .. string.rep("☆", 3 - p20);
end;

local function dropsText(p21: any, p22: number) -- Line: 111
    -- upvalues: TrialsConfig (copy)
    local v23 = TrialsConfig.Drops(p21, p22);
    local v24 = {};

    if v23.treats > 0 then
        table.insert(v24, v23.treats .. " Pet Guides");
    end;

    if v23.cores > 0 then
        table.insert(v24, v23.cores .. " Ascension Cores");
    end;

    if v23.seeds > 0 and p21.element then
        table.insert(v24, v23.seeds .. " " .. TrialsConfig.SEED_NAMES[p21.element] .. " Trace Tomes");
    end;

    if v23.crests > 0 then
        table.insert(v24, v23.crests .. " Warden Crest" .. (v23.crests == 1 and "" or "s"));
    end;

    if v23.artifacts > 0 then
        if v23.fiveStarChance >= 1 then
            table.insert(v24, "a 5-star artifact");
        else
            local string_format = string.format;
            local artifacts = v23.artifacts;
            local math_round_ret = math.round(v23.fiveStarChance * 100);
            table.insert(v24, string_format("%d artifacts (each %d%% to be 5-star)", artifacts, math_round_ret));
        end;
    end;

    if v23.dust > 0 then
        table.insert(v24, v23.dust .. " Relic Crystals");
    end;

    return "Each run: " .. table.concat(v24, ", ") .. ".";
end;

function v1.mount(u25: table, u26: userdata, u27: table) -- Line: 131
    -- upvalues: Color3_fromRGB_ret4 (copy), GlowMeter (copy), GameConsole (copy), FONT_SEMI (copy), ACCENT (copy), Color3_fromRGB_ret2 (copy), TrialsConfig (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), ReplicatedStorage (copy), duration (copy), itemIcon (copy), label (copy), FONT (copy), u2 (copy), Color3_fromRGB_ret5 (copy), dropsText (copy), Color3_fromRGB_ret6 (copy)
    local u28 = nil;
    local u29 = false;
    local u30 = (-1 / 0);
    local u31 = nil;
    local u32 = {};
    local u33 = {};
    local u34 = {};
    local u35 = {};
    local u36 = nil;
    local u37 = false;
    local u38 = {};
    local u39 = nil;

    local function renderAll() -- Line: 145
        -- upvalues: u25 (copy), u39 (ref)
        for i in pairs(u25) do
            u39(i);
        end;
    end;

    local function send(p40: string, p41: any, p42: any, p43: any) -- Line: 149
        -- upvalues: u31 (ref)
        local v44 = u31;

        if v44 then
            v44:FireServer(p40, p41, p42, p43);
        end;
    end;

    local function request() -- Line: 154
        -- upvalues: u31 (ref), u30 (ref), u28 (ref), u29 (ref), u25 (copy), u39 (ref)
        if not u31 then
            return;
        end;

        u30 = os.clock();

        if not u28 then
            task.delay(8, function() -- Line: 158
                -- upvalues: u28 (ref), u30 (ref), u29 (ref), u25 (ref), u39 (ref)
                if not u28 and os.clock() - u30 >= 7.9 then
                    u29 = true;

                    for i in pairs(u25) do
                        u39(i);
                    end;
                end;
            end);
        end;

        local v45 = u31;

        if v45 then
            v45:FireServer("Get", nil, nil, nil);
        end;
    end;

    for i, v in pairs(u25) do
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "List";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 6;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret4;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.Size = UDim2.fromScale(1, 1);
        ScrollingFrame.ZIndex = 3;
        ScrollingFrame.Parent = v;
        u38[i] = ScrollingFrame;
    end;

    local function glowNow() -- Line: 184
        -- upvalues: GlowMeter (ref), u26 (copy)
        local os_time_ret = os.time();

        return GlowMeter.Settle(GlowMeter.Decode(u26:GetAttribute(GlowMeter.ATTRIBUTE), os_time_ret), os_time_ret).g;
    end;

    local function pixelButton(p46: userdata, p47: string, p48: string, p49, p50: table, p51: number) -- Line: 189
        -- upvalues: GameConsole (ref), FONT_SEMI (ref), ACCENT (ref)
        local v52, v53 = GameConsole.PixelButton(p46, p47, p49);
        v52.Selectable = true;
        v52.ZIndex = 4;
        v53.ZIndex = 6;
        v53.FontFace = FONT_SEMI;
        v53.Text = p48;
        v53.TextSize = p50.text;
        v52.Size = UDim2.fromOffset(p51, p50.button);
        local v54 = p49 == ACCENT and v52:FindFirstChild("CaptionShadow");

        if v54 then
            v54.Visible = false;
        end;

        return v52, v53;
    end;

    local function card(p55: userdata, p56: string, p57: number, p58: number, p59: number) -- Line: 205
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret2 (ref)
        local v60 = GameConsole.Box("ImageLabel", p55, p56, Color3_fromRGB_ret2, 0);
        v60.Position = UDim2.fromOffset(0, p57);
        v60.Size = UDim2.fromOffset(p58, p59);
        v60.ZIndex = 3;
        local ChatFill = v60:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 3;
        end;

        return v60;
    end;

    local function clear(p61: userdata) -- Line: 215
        for _, child in ipairs(p61:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;
    end;

    local function materialsLine(p62: table) -- Line: 222
        -- upvalues: TrialsConfig (ref)
        local v63 = p62.materials or {};
        local v64 = typeof(v63.seeds) ~= "table" and {} or v63.seeds;
        local string_format_ret = string.format("In Backpack (Tradeable): Guides %d · Cores %d · Crystals %d · Crests %d", tonumber(v63.treats) or 0, tonumber(v63.cores) or 0, tonumber(v63.dust) or 0, tonumber(v63.crests) or 0);
        local v65 = {};

        for _, v in ipairs({ "Fire", "Water", "Earth", "Air", "Ice", "Lightning", "Nature", "Quantum" }) do
            local string_format = string.format;
            local v66 = TrialsConfig.SEED_NAMES[v];
            local v67 = tonumber(v64[v]) or 0;
            table.insert(v65, string_format("%s %d", v66, v67));
        end;

        return string_format_ret .. "\nTomes: " .. table.concat(v65, " · ");
    end;

    local function renderEntry(u68: string, p69: table) -- Line: 239
        -- upvalues: u38 (copy), clear (copy), u25 (copy), u33 (copy), u28 (ref), u29 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), materialsLine (copy), card (copy), Color3_new_ret (ref), pixelButton (copy), Color3_fromRGB_ret3 (ref), u27 (copy), ReplicatedStorage (ref), TrialsConfig (ref), duration (ref), GlowMeter (ref), u26 (copy), u34 (copy), itemIcon (ref), label (ref), FONT_SEMI (ref), FONT (ref), u2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref), u39 (ref), dropsText (ref), u37 (ref), ACCENT (ref), Color3_fromRGB_ret6 (ref), u36 (ref), u31 (ref), u35 (copy)
        local v70 = u38[u68];
        clear(v70);
        local v71 = u25[u68];
        local ToastBanner = v71:FindFirstChild("ToastBanner");

        if ToastBanner then
            ToastBanner:Destroy();
        end;

        u33[u68] = nil;
        local text = p69.text;
        local head = p69.head;
        local math_min_ret = math.min(p69.width - 10, 780);

        if not u28 then
            local v72;

            if u29 then
                v72 = Color3_fromRGB_ret7;
            else
                v72 = Color3_fromRGB_ret;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "State";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = u29 and "Couldn\'t load your Trials. Close the Lantern and try again." or "Loading your Trials...";
            TextLabel.TextColor3 = v72;
            TextLabel.TextSize = text + 1;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 4;
            TextLabel.Parent = v70;
            TextLabel.TextWrapped = true;
            TextLabel.Position = UDim2.fromOffset(4, 4);
            TextLabel.Size = UDim2.fromOffset(math_min_ret, text * 3);

            return;
        end;

        local v73 = u28;
        local v74 = 0;
        local v75 = materialsLine(v73);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Materials";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = v75;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextSize = text - 1;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = v70;
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.Position = UDim2.fromOffset(4, v74);
        local v76 = math.ceil((text - 1) * 1.25 * (p69.narrow and 4 or 3)) + 6;
        TextLabel.Size = UDim2.fromOffset(math_min_ret - 8, v76);
        local v77 = v74 + (v76 + 8);
        local u78 = (tonumber(v73.leashCount) or 0) >= 1;

        if not u78 then
            local v79 = text * 2 + 18 + 8 + p69.button + 18;
            local v80 = card(v70, "Locked", v77, math_min_ret, v79);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Why";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Add at least 1 Battle Pet (up to 3) to your Battle Team in Pets to start Trials.";
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextSize = text;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v80;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.Position = UDim2.fromOffset(21, 18);
            TextLabel2.Size = UDim2.fromOffset(math_min_ret - 17 - 28, text * 2 + 8);
            local v81 = pixelButton(v80, "OpenLeash", "Open Pets", Color3_fromRGB_ret3, p69, 180);
            v81.Position = UDim2.fromOffset(21, text * 2 + 18 + 12);
            v81.Activated:Connect(function() -- Line: 279
                -- upvalues: u27 (ref), ReplicatedStorage (ref)
                u27.close();
                local Events = ReplicatedStorage:FindFirstChild("Events");

                if Events then
                    Events = Events:FindFirstChild("ChatCommand");
                end;

                if Events and Events:IsA("RemoteEvent") then
                    Events:FireServer("/pets");
                end;
            end);
            u33[u68] = v81;
            v77 = v77 + (v79 + 10);
        end;

        if u68 == "warden" then
            local v82 = tonumber(v73.wardenLeft) or 0;
            local string_format_ret = string.format("Clears left this week: %d of %d. Resets in %s.", v82, TrialsConfig.WARDEN_WEEKLY, duration(tonumber(v73.wardenResetIn) or 0));
            local v83;

            if v82 > 0 then
                v83 = Color3_new_ret;
            else
                v83 = Color3_fromRGB_ret7;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Weekly";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = string_format_ret;
            TextLabel2.TextColor3 = v83;
            TextLabel2.TextSize = text;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v70;
            TextLabel2.Position = UDim2.fromOffset(4, v77);
            TextLabel2.Size = UDim2.fromOffset(math_min_ret - 8, text + 6);
            v77 = v77 + (text + 12);
        end;

        local os_time_ret = os.time();
        local g = GlowMeter.Settle(GlowMeter.Decode(u26:GetAttribute(GlowMeter.ATTRIBUTE), os_time_ret), os_time_ret).g;
        local v84 = typeof(v73.stars) ~= "table" and {} or v73.stars;

        for _, v in ipairs(TrialsConfig.LIST) do
            if v.category == u68 then
                local u85 = u34[v.id];
                local u86;

                if u85 then
                    u86 = v;
                else
                    u86 = v;
                    u85 = 1;

                    for i = TrialsConfig.TIERS, 1, -1 do
                        if (tonumber(v84[u86.id .. ":" .. i]) or 0) > 0 then
                            local TIERS = TrialsConfig.TIERS;
                            local v87 = (tonumber(v84[u86.id .. ":" .. i]) or 0) >= 3 and i < TrialsConfig.TIERS and 1 or 0;
                            u85 = math.min(TIERS, i + v87);
                            break;
                        end;

                        local _ = i;
                    end;

                    u34[u86.id] = u85;
                end;

                local v88 = (tonumber(v84[u86.id .. ":" .. u85]) or 0) >= 3;
                local v89 = math_min_ret - 17 - 28;
                local math_max_ret = math.max(40, p69.button);
                local button = p69.button;
                local math_max_ret2 = math.max(140, p69.button * 3);
                local math_round_ret = math.round(text * 11);
                local math_max_ret3 = math.max(170, math_round_ret);
                local v90 = p69.button * 2 + 60;
                local v91;

                if v88 then
                    v91 = v89 < math_max_ret2 + 16 + v90 + math_max_ret3;
                else
                    v91 = v88;
                end;

                if v91 then
                    math_max_ret3 = math.min(math_max_ret3, v89 - v90);
                end;

                local v92 = math_max_ret + 10 + 10 + button + 8 + text * 2 + 8 + p69.button + 18 + (not v91 and 0 or p69.button + 8);
                local v93 = card(v70, u86.id, v77, math_min_ret, v92);
                local v94 = 10;
                itemIcon(v93, u86.icon, math_max_ret).Position = UDim2.fromOffset(21, v94);
                local string_format_ret = string.format("%d Glow", u86.cost);
                local v95 = math.round(#string_format_ret * (text + 1) * 0.62) + 10;
                local math_clamp_ret = math.clamp(v95, 56, 130);
                local v96 = label(v93, "Name", u86.name, Color3_new_ret, head + 2);
                v96.Position = UDim2.fromOffset(math_max_ret + 21 + 10, v94);
                v96.Size = UDim2.fromOffset(v89 - math_max_ret - 10 - math_clamp_ret, math.floor(math_max_ret / 2) + 2);
                local blurb = u86.blurb;
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Blurb";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = blurb;
                TextLabel2.TextColor3 = Color3_fromRGB_ret;
                TextLabel2.TextSize = text;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 4;
                TextLabel2.Parent = v93;
                TextLabel2.Position = UDim2.fromOffset(math_max_ret + 21 + 10, v94 + math.floor(math_max_ret / 2) + 2);
                TextLabel2.Size = UDim2.fromOffset(v89 - math_max_ret - 10 - math_clamp_ret, (math.floor(math_max_ret / 2)));
                local v97 = (v89 - math_max_ret - 10 - math_clamp_ret) / math.max(1, #u86.blurb * 0.52);
                local math_floor_ret = math.floor(v97);
                TextLabel2.TextSize = math.clamp(math_floor_ret, 10, text);
                local v98;

                if u86.cost <= g then
                    v98 = Color3_new_ret;
                else
                    v98 = Color3_fromRGB_ret7;
                end;

                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Cost";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_SEMI or FONT;
                TextLabel3.Text = string_format_ret;
                TextLabel3.TextColor3 = v98;
                TextLabel3.TextSize = text + 1;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = v93;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel3.Position = UDim2.fromOffset(v89 + 21 - math_clamp_ret, v94);
                TextLabel3.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret);
                local v99 = v94 + (math_max_ret + 10);
                local math_floor_ret2 = math.floor((v89 - 16) / 3);

                for i = 1, TrialsConfig.TIERS do
                    local v100 = tonumber(v84[u86.id .. ":" .. i]) or 0;
                    local v101 = TrialsConfig.TIER_INFO[i];
                    local v102;

                    if p69.narrow then
                        v102 = string.format("%s %s", u2[i], string.rep("★", v100) .. string.rep("☆", 3 - v100));
                    else
                        v102 = string.format("%s  Lv %d  %s", u2[i], v101.level, string.rep("★", v100) .. string.rep("☆", 3 - v100));
                    end;

                    local v103;

                    if i == u85 then
                        v103 = Color3_fromRGB_ret4;
                    else
                        v103 = Color3_fromRGB_ret5;
                    end;

                    local v104, v105 = pixelButton(v93, "Tier" .. i, v102, v103, p69, math_floor_ret2);
                    v104.Position = UDim2.fromOffset((i - 1) * (math_floor_ret2 + 8) + 21, v99);
                    local v106;

                    if i == u85 then
                        v106 = Color3_new_ret;
                    else
                        v106 = Color3_fromRGB_ret;
                    end;

                    v105.TextColor3 = v106;
                    v105.TextSize = math.max(12, text - 1);
                    v104.Activated:Connect(function() -- Line: 363
                        -- upvalues: u34 (ref), u86 (copy), i (copy), u39 (ref), u68 (copy)
                        u34[u86.id] = i;
                        u39(u68);
                    end);
                    local _ = i;
                end;

                local v107 = v99 + (button + 8);
                local v108 = dropsText(u86, u85) .. (u86.category == "warden" and "" or string.format(" Three stars: win in %d turns or fewer with both pets standing.", TrialsConfig.TURN_LIMIT));
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Drops";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v108;
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v93;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextTruncate = Enum.TextTruncate.None;
                TextLabel4.Position = UDim2.fromOffset(21, v107);
                TextLabel4.Size = UDim2.fromOffset(v89, text * 2 + 6);
                local v109 = v107 + (text * 2 + 8);
                local v110;

                if u78 then
                    if u86.cost <= g then
                        v110 = not u37 and (u86.category ~= "warden" and true or (tonumber(v73.wardenLeft) or 0) > 0);
                    else
                        v110 = false;
                    end;
                else
                    v110 = u78;
                end;

                local v111;

                if v110 then
                    v111 = ACCENT;
                else
                    v111 = Color3_fromRGB_ret6;
                end;

                local v112 = pixelButton(v93, "Start", u37 and "Starting..." or "Start", v111, p69, math_max_ret2);
                v112.Position = UDim2.fromOffset(21, v109);
                v112.Activated:Connect(function() -- Line: 383
                    -- upvalues: u37 (ref), u78 (copy), u36 (ref), u39 (ref), u68 (copy), GlowMeter (ref), u26 (ref), u86 (copy), u85 (ref), u31 (ref), u25 (ref)
                    if u37 then
                        return;
                    end;

                    if not u78 then
                        u36 = {
                            ok = false,
                            message = "Add at least 1 Battle Pet to your Battle Team first (/pets).",
                            at = os.clock()
                        };
                        u39(u68);

                        return;
                    end;

                    local os_time_ret2 = os.time();

                    if GlowMeter.Settle(GlowMeter.Decode(u26:GetAttribute(GlowMeter.ATTRIBUTE), os_time_ret2), os_time_ret2).g < u86.cost then
                        u36 = {
                            ok = false,
                            message = string.format("Not enough Glow: %s needs %d.", u86.name, u86.cost),
                            at = os.clock()
                        };
                        u39(u68);

                        return;
                    end;

                    u37 = true;
                    local id = u86.id;
                    local v113 = u85;
                    local v114 = u31;

                    if v114 then
                        v114:FireServer("Start", id, v113, nil);
                    end;

                    u39(u68);
                    task.delay(8, function() -- Line: 398
                        -- upvalues: u37 (ref), u25 (ref), u39 (ref)
                        if u37 then
                            u37 = false;

                            for i in pairs(u25) do
                                u39(i);
                            end;
                        end;
                    end);
                end);
                u33[u68] = u33[u68] or v112;

                if v88 then
                    local u115 = u35[u86.id] or 1;
                    local v116 = v91 and 21 or math_max_ret2 + 21 + 16;

                    if v91 then
                        v109 = v109 + p69.button + 8;
                    end;

                    local v117 = pixelButton(v93, "Less", "-", Color3_fromRGB_ret3, p69, p69.button);
                    v117.Position = UDim2.fromOffset(v116, v109);
                    local TextLabel5 = Instance.new("TextLabel");
                    TextLabel5.Name = "Runs";
                    TextLabel5.BackgroundTransparency = 1;
                    TextLabel5.FontFace = FONT_SEMI or FONT;
                    TextLabel5.Text = "x" .. u115;
                    TextLabel5.TextColor3 = Color3_new_ret;
                    TextLabel5.TextSize = text + 1;
                    TextLabel5.TextStrokeTransparency = 1;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel5.ZIndex = 4;
                    TextLabel5.Parent = v93;
                    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel5.Position = UDim2.fromOffset(v116 + p69.button + 4, v109);
                    TextLabel5.Size = UDim2.fromOffset(44, p69.button);
                    local v118 = pixelButton(v93, "More", "+", Color3_fromRGB_ret3, p69, p69.button);
                    v118.Position = UDim2.fromOffset(v116 + p69.button + 52, v109);
                    local u119 = u86.cost * u115;
                    local u120;

                    if u78 then
                        u120 = u119 <= g;
                    else
                        u120 = u78;
                    end;

                    local v121;

                    if math_max_ret3 < text * 11 then
                        v121 = string.format("Quick (%d Glow)", u119);
                    else
                        v121 = string.format("Quick Run (%d Glow)", u119);
                    end;

                    local v122;

                    if u120 then
                        v122 = ACCENT;
                    else
                        v122 = Color3_fromRGB_ret6;
                    end;

                    local v123 = pixelButton(v93, "Quick", v121, v122, p69, math_max_ret3);
                    v123.Position = UDim2.fromOffset(v116 + v90, v109);
                    v117.Activated:Connect(function() -- Line: 425
                        -- upvalues: u35 (ref), u86 (copy), u115 (copy), u39 (ref), u68 (copy)
                        u35[u86.id] = math.max(1, u115 - 1);
                        u39(u68);
                    end);
                    v118.Activated:Connect(function() -- Line: 429
                        -- upvalues: u35 (ref), u86 (copy), TrialsConfig (ref), u115 (copy), u39 (ref), u68 (copy)
                        u35[u86.id] = math.min(TrialsConfig.QUICK_MAX, u115 + 1);
                        u39(u68);
                    end);
                    v123.Activated:Connect(function() -- Line: 433
                        -- upvalues: u120 (copy), u36 (ref), u115 (copy), u119 (copy), u39 (ref), u68 (copy), u86 (copy), u85 (ref), u31 (ref)
                        if not u120 then
                            u36 = {
                                ok = false,
                                message = string.format("Quick Run x%d needs %d Glow.", u115, u119),
                                at = os.clock()
                            };
                            u39(u68);

                            return;
                        end;

                        local id = u86.id;
                        local v124 = u85;
                        local v125 = u115;
                        local v126 = u31;

                        if v126 then
                            v126:FireServer("Quick", id, v124, v125);
                        end;
                    end);
                end;

                v77 = v77 + (v92 + 10);
            end;
        end;

        local v127 = u36;

        if v127 and os.clock() - v127.at <= 8 then
            local Frame = Instance.new("Frame");
            Frame.Name = "ToastBanner";
            local v128;

            if v127.ok then
                v128 = Color3.fromRGB(16, 48, 66);
            else
                v128 = Color3.fromRGB(68, 28, 32);
            end;

            Frame.BackgroundColor3 = v128;
            Frame.BackgroundTransparency = 0.06;
            Frame.BorderSizePixel = 0;
            Frame.Position = UDim2.fromOffset(0, 0);
            Frame.Size = UDim2.fromOffset(math_min_ret, 0);
            Frame.AutomaticSize = Enum.AutomaticSize.Y;
            Frame.ZIndex = 12;
            Frame.Parent = v71;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 6);
            UICorner.Parent = Frame;
            local UIStroke = Instance.new("UIStroke");
            local v129;

            if v127.ok then
                v129 = ACCENT;
            else
                v129 = Color3_fromRGB_ret7;
            end;

            UIStroke.Color = v129;
            UIStroke.Thickness = 1.5;
            UIStroke.Parent = Frame;
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingTop = UDim.new(0, 8);
            UIPadding.PaddingBottom = UDim.new(0, 8);
            UIPadding.PaddingLeft = UDim.new(0, 10);
            UIPadding.PaddingRight = UDim.new(0, 10);
            UIPadding.Parent = Frame;
            local message = v127.message;
            local v130;

            if v127.ok then
                v130 = Color3_new_ret;
            else
                v130 = Color3_fromRGB_ret7;
            end;

            local math_max_ret = math.max(11, text - 1);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Toast";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = message;
            TextLabel2.TextColor3 = v130;
            TextLabel2.TextSize = math_max_ret;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = Frame;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
            TextLabel2.Size = UDim2.fromScale(1, 0);
            TextLabel2.ZIndex = 13;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "End";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = v70;
        Frame.Position = UDim2.fromOffset(0, v77);
        Frame.Size = UDim2.fromOffset(1, 6);
    end;

    u39 = function(p131: string) -- Line: 483
        -- upvalues: u32 (copy), u38 (copy), renderEntry (copy)
        local v132 = u32[p131];

        if not v132 then
            return;
        end;

        local u133 = u38[p131];
        local CanvasPosition = u133.CanvasPosition;
        renderEntry(p131, v132);
        u133.CanvasPosition = CanvasPosition;
        task.defer(function() -- Line: 490
            -- upvalues: u133 (copy), CanvasPosition (copy)
            u133.CanvasPosition = CanvasPosition;
        end);
    end;

    u26:GetAttributeChangedSignal("PetBattleActive"):Connect(function() -- Line: 494
        -- upvalues: u26 (copy), u37 (ref), u27 (copy)
        if u26:GetAttribute("PetBattleActive") == true and u37 then
            u37 = false;
            u27.close();
        end;
    end);
    u26:GetAttributeChangedSignal(GlowMeter.ATTRIBUTE):Connect(function() -- Line: 500
        -- upvalues: u25 (copy), u27 (copy), u39 (ref)
        for i in pairs(u25) do
            if u27.shown(i) then
                u39(i);
            end;
        end;
    end);
    task.spawn(function() -- Line: 506
        -- upvalues: ReplicatedStorage (ref), u31 (ref), u28 (ref), u29 (ref), u25 (copy), u39 (ref), u37 (ref), u36 (ref), renderAll (copy), u27 (copy)
        local Trials = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Trials", 60);

        if not (Trials and Trials:IsA("RemoteEvent")) then
            return;
        end;

        u31 = Trials;
        Trials.OnClientEvent:Connect(function(p134: string, p135: any) -- Line: 511
            -- upvalues: u28 (ref), u29 (ref), u25 (ref), u39 (ref), u37 (ref), u36 (ref), renderAll (ref), u27 (ref)
            if p134 == "State" and typeof(p135) == "table" then
                u28 = p135;
                u29 = false;

                for i in pairs(u25) do
                    u39(i);
                end;

                return;
            end;

            if p134 ~= "Toast" or (typeof(p135) ~= "table" or typeof(p135.message) ~= "string") then
                if p134 == "Open" then
                    u27.open((typeof(p135) ~= "string" or not u25[p135]) and "treats" or p135);
                end;

                return;
            end;

            u37 = false;
            u36 = {
                ok = p135.ok == true,
                message = p135.message,
                at = os.clock()
            };

            for i in pairs(u25) do
                u39(i);
            end;

            task.delay(8.1, renderAll);
        end);
    end);
    local v136 = {};

    for i in pairs(u25) do
        v136[i] = {
            Layout = function(p137: table) -- Line: 530, Name: Layout
                -- upvalues: u32 (copy), i (copy), u39 (ref)
                u32[i] = p137;
                u39(i);
            end,

            Render = function() -- Line: 534, Name: Render
                -- upvalues: u39 (ref), i (copy)
                u39(i);
            end,

            Show = function() -- Line: 535, Name: Show
                -- upvalues: u30 (ref), request (copy), u39 (ref), i (copy)
                if os.clock() - u30 > 2 then
                    request();
                end;

                u39(i);
            end,

            Refresh = function() -- Line: 539, Name: Refresh
                -- upvalues: request (copy)
                request();
            end,

            Waiting = function() -- Line: 540, Name: Waiting
                return 0;
            end,

            Focus = function() -- Line: 541, Name: Focus
                -- upvalues: u33 (copy), i (copy)
                return u33[i];
            end
        };
    end;

    return v136;
end;

return v1;