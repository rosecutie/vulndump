-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local DailySparks = require(script_Parent.DailySparks);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret3 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret4 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 168, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 240, 186);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret8 = Color3.fromRGB(34, 44, 52);
local Color3_fromRGB_ret9 = Color3.fromRGB(222, 240, 248);
local Color3_fromRGB_ret10 = Color3.fromRGB(70, 112, 132);
local u2 = { "...WWW.W.", "..WWWWWW.", "TTTBBBH..", "TLTBBBHH.", "TTTBBB...", "....b.b.." };

local function blank(p3: userdata, p4: string) -- Line: 75
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p3;

    return Frame;
end;

local function label(p5: userdata, p6: string, p7: string, p8, p9: number, p10: boolean?, p11: userdata?, p12: boolean?) -- Line: 85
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

local function itemIcon(p13: userdata, p14: number, p15: number) -- Line: 103
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p13;
    Frame.Size = UDim2.fromOffset(p15, p15);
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

local function grouped(p17: number) -- Line: 114
    return string.format("%d", (math.floor(p17))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function duration(p18: number) -- Line: 119
    local math_floor_ret = math.floor(p18);
    local math_max_ret = math.max(0, math_floor_ret);
    local v19 = math_max_ret // 3600;
    local v20 = math_max_ret % 3600 // 60;

    if v19 > 0 then
        return string.format("%dh %dm", v19, v20);
    end;

    return string.format("%dm", (math.max(1, v20)));
end;

local function bar(p21: userdata, p22: number, p23: number, p24: number, p25: number, p26: number, p27) -- Line: 126
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Bar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p21;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.Position = UDim2.fromOffset(p22, p23);
    Frame.Size = UDim2.fromOffset(p24, p25);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 4;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = p27;
    Frame2.Size = UDim2.new(math.clamp(p26, 0, 1), 0, 1, 0);
    Frame2.ZIndex = 5;
end;

local function firefly(p28: userdata, p29: number, p30: boolean) -- Line: 140
    -- upvalues: u2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret10 (copy)
    local math_floor_ret = math.floor(p29 / 9);
    local math_max_ret = math.max(2, math_floor_ret);
    local Frame = Instance.new("Frame");
    Frame.Name = "Firefly";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p28;
    Frame.Size = UDim2.fromOffset(math_max_ret * 9, math_max_ret * #u2);

    if p30 then
        for i, v in ipairs({ 0.82, 0.9 }) do
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Halo" .. i;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 4;
            Frame2.Parent = Frame;
            Frame2.BackgroundTransparency = v;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
            Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
            Frame2.Position = UDim2.fromOffset(math.round(math_max_ret * 1.5), (math.round(math_max_ret * 3.5)));
            local v31 = math_max_ret * (3 + i * 2);
            Frame2.Size = UDim2.fromOffset(v31, v31);
            Frame2.ZIndex = 4;
        end;
    end;

    for i, v in ipairs(u2) do
        local v32 = i;
        local v33 = v;

        for i2 = 1, #v do
            local v34 = v33:sub(i2, i2);
            local v35;

            if v34 == "." then
                v35 = i2;
            else
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "P";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 4;
                Frame2.Parent = Frame;
                Frame2.BackgroundTransparency = v34 == "W" and 0.35 or 0;
                local v36;

                if v34 == "H" or (v34 == "B" or v34 == "b") then
                    v36 = Color3_fromRGB_ret8;
                elseif v34 == "W" then
                    v36 = Color3_fromRGB_ret9;
                elseif p30 then
                    if v34 == "L" then
                        v36 = Color3_fromRGB_ret7;
                    else
                        v36 = Color3_fromRGB_ret6;
                    end;
                else
                    v36 = Color3_fromRGB_ret10;
                end;

                Frame2.BackgroundColor3 = v36;
                Frame2.Position = UDim2.fromOffset((i2 - 1) * math_max_ret, (v32 - 1) * math_max_ret);
                Frame2.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
                Frame2.ZIndex = 5;
                v35 = i2;
            end;
        end;
    end;

    return Frame;
end;

function v1.mount(u37: userdata, u38: userdata, u39: table) -- Line: 176
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret2 (copy), ACCENT (copy), Color3_fromRGB_ret4 (copy), FONT_SEMI (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), DailySparks (copy), u2 (copy), label (copy), Color3_new_ret (copy), Color3_fromRGB_ret6 (copy), FONT (copy), grouped (copy), bar (copy), firefly (copy), GuiService (copy), Color3_fromRGB_ret3 (copy), itemIcon (copy), ReplicatedStorage (copy)
    local u40 = nil;
    local u41 = 0;
    local u42 = (-1 / 0);
    local u43 = false;
    local u44 = false;
    local u45 = nil;
    local u46 = nil;
    local u47 = nil;
    local u48 = nil;
    local u49 = -1;
    local u50 = nil;
    local u51 = nil;
    local u52 = nil;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "List";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(96, 176, 206);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.Size = UDim2.fromScale(1, 1);
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = u37;

    local function send(p53: string, p54: any) -- Line: 204
        -- upvalues: u46 (ref)
        local v55 = u46;

        if v55 then
            v55:FireServer(p53, p54);
        end;
    end;

    local function request() -- Line: 209
        -- upvalues: u46 (ref), u42 (ref), u40 (ref), u43 (ref), u52 (ref)
        if not u46 then
            return;
        end;

        u42 = os.clock();

        if not u40 then
            task.delay(8, function() -- Line: 213
                -- upvalues: u40 (ref), u42 (ref), u43 (ref), u52 (ref)
                if not u40 and os.clock() - u42 >= 7.9 then
                    u43 = true;
                    u52();
                end;
            end);
        end;

        local v56 = u46;

        if v56 then
            v56:FireServer("Get", nil);
        end;
    end;

    local function act(p57: string, p58: number) -- Line: 223
        -- upvalues: u44 (ref), u50 (ref), u46 (ref), u52 (ref), u45 (ref)
        if u44 then
            return;
        end;

        u44 = true;
        u50 = nil;
        local v59 = u46;

        if v59 then
            v59:FireServer(p57, p58);
        end;

        u52();
        task.delay(8, function() -- Line: 229
            -- upvalues: u44 (ref), u45 (ref), u52 (ref)
            if u44 then
                u44 = false;
                u45 = {
                    ok = false,
                    message = "The server didn\'t answer. Try again.",
                    at = os.clock()
                };
                u52();
            end;
        end);
    end;

    local function card(p60: string, p61: number, p62: number, p63: number) -- Line: 238
        -- upvalues: GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret2 (ref)
        local v64 = GameConsole.Box("ImageLabel", ScrollingFrame, p60, Color3_fromRGB_ret2, 0);
        v64.Position = UDim2.fromOffset(0, p61);
        v64.Size = UDim2.fromOffset(p62, p63);
        v64.ZIndex = 3;
        local ChatFill = v64:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 3;
        end;

        return v64, 21, 18, p62 - 17 - 28;
    end;

    local function button(p65: userdata, p66: string, p67: string, p68: boolean, p69: table, p70: number, u71: function) -- Line: 249
        -- upvalues: u44 (ref), GameConsole (ref), ACCENT (ref), Color3_fromRGB_ret4 (ref), FONT_SEMI (ref), GameAudio (ref)
        local v72 = u44 and p68;
        local v73;

        if p68 and not v72 then
            v73 = ACCENT;
        else
            v73 = Color3_fromRGB_ret4;
        end;

        local v74, v75 = GameConsole.PixelButton(p65, p66, v73);
        v74.Selectable = true;
        v74.ZIndex = 4;
        v75.ZIndex = 6;
        v75.FontFace = FONT_SEMI;
        v75.Text = p67;
        v75.TextSize = p69.text;
        local v76 = p68 and not v72 and v74:FindFirstChild("CaptionShadow");

        if v76 then
            v76.Visible = false;
        end;

        v74.Size = UDim2.fromOffset(math.round(p70), p69.button);
        v74.Activated:Connect(function() -- Line: 264
            -- upvalues: u44 (ref), GameAudio (ref), u71 (copy)
            if u44 then
                return;
            end;

            GameAudio.Play("Click");
            u71();
        end);

        return v74;
    end;

    local function clear() -- Line: 272
        -- upvalues: ScrollingFrame (copy), u51 (ref)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u51 = nil;
    end;

    local function resetText() -- Line: 279
        -- upvalues: u40 (ref), u41 (ref)
        local v77 = u40;
        local v78 = (v77 and (tonumber(v77.resetIn) or 0) or 0) - (os.clock() - u41);
        local math_floor_ret = math.floor(v78);
        local math_max_ret = math.max(0, math_floor_ret);
        local v79 = math_max_ret // 3600;
        local v80 = math_max_ret % 3600 // 60;
        local v81;

        if v79 > 0 then
            v81 = string.format("%dh %dm", v79, v80);
        else
            v81 = string.format("%dm", (math.max(1, v80)));
        end;

        return "New board in " .. v81;
    end;

    local function draw(p82: table) -- Line: 285
        -- upvalues: clear (copy), u48 (ref), u40 (ref), ScrollingFrame (copy), u43 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), DailySparks (ref), u2 (ref), card (copy), label (ref), Color3_new_ret (ref), u41 (ref), Color3_fromRGB_ret6 (ref), u51 (ref), FONT_SEMI (ref), FONT (ref), grouped (ref), bar (ref), firefly (ref), u49 (ref), GuiService (ref), GameConsole (ref), button (copy), u44 (ref), u50 (ref), u46 (ref), u52 (ref), u45 (ref), Color3_fromRGB_ret3 (ref), itemIcon (ref), u39 (copy)
        clear();
        u48 = nil;
        local text = p82.text;
        local head = p82.head;

        if not u40 then
            local v83;

            if u43 then
                v83 = Color3_fromRGB_ret5;
            else
                v83 = Color3_fromRGB_ret;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "State";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_MEDIUM;
            TextLabel.Text = u43 and "Couldn\'t load your training. Close the Lantern and try again." or "Loading today\'s training...";
            TextLabel.TextColor3 = v83;
            TextLabel.TextSize = text + 1;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 4;
            TextLabel.Parent = ScrollingFrame;
            TextLabel.TextWrapped = true;
            TextLabel.Position = UDim2.fromOffset(4, 4);
            TextLabel.Size = UDim2.fromOffset(math.max(100, p82.width - 16), text * 3);

            return;
        end;

        local v84 = u40;
        local math_min_ret = math.min(p82.width - 10, 860);
        local v85 = tonumber(v84.total) or 0;
        local v86 = tonumber(v84.goal) or DailySparks.GOAL;
        local v87 = typeof(v84.milestones) ~= "table" and {} or v84.milestones;
        local v88 = typeof(v84.tasks) ~= "table" and {} or v84.tasks;
        local v89 = #v87 > 0;
        local v90 = 0;

        for _, v in ipairs(v87) do
            if v.claimed ~= true then
                v89 = false;
            end;
        end;

        local v91 = p82.narrow and 36 or 54;
        local math_floor_ret = math.floor(v91 / 9);
        local math_max_ret = math.max(2, math_floor_ret);
        local v92 = math_max_ret * #u2;
        local v93 = not p82.narrow and 0 or text;
        local v94 = head + 18 + 8 + head + 14 + 12 + v92 + 6 + text + 4 + text + 8 + p82.button + 18 + v93;
        local v95, v96, v97, v98 = card("Track", v90, math_min_ret, v94);
        local v99 = label(v95, "Title", "Daily Sparks", Color3_new_ret, head + 4);
        v99.Position = UDim2.fromOffset(v96, v97);
        v99.Size = UDim2.fromOffset(math.round(v98 * 0.5), head + 8);
        local v100 = u40;
        local v101 = (v100 and (tonumber(v100.resetIn) or 0) or 0) - (os.clock() - u41);
        local math_floor_ret2 = math.floor(v101);
        local math_max_ret2 = math.max(0, math_floor_ret2);
        local v102 = math_max_ret2 // 3600;
        local v103 = math_max_ret2 % 3600 // 60;
        local v104;

        if v102 > 0 then
            v104 = string.format("%dh %dm", v102, v103);
        else
            v104 = string.format("%dm", (math.max(1, v103)));
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Reset";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = "New board in " .. v104;
        TextLabel.TextColor3 = Color3_fromRGB_ret6;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = v95;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.Position = UDim2.fromOffset(v96 + math.round(v98 * 0.5), v97);
        TextLabel.Size = UDim2.fromOffset(v98 - math.round(v98 * 0.5), head + 8);
        u51 = TextLabel;
        local v105 = v97 + head + 8;

        if v89 then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Score";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI or FONT;
            TextLabel2.Text = "All five fireflies lit. See you tomorrow!";
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextSize = head + 2;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v95;
            TextLabel2.Position = UDim2.fromOffset(v96, v105);
            TextLabel2.Size = UDim2.fromOffset(v98, head + 14);
        else
            local v106 = label(v95, "Score", grouped((math.min(v85, v86))), Color3_fromRGB_ret6, head + 12);
            v106.TextTruncate = Enum.TextTruncate.None;
            v106.Position = UDim2.fromOffset(v96, v105);
            local v107 = #grouped((math.min(v85, v86)));
            v106.Size = UDim2.fromOffset(math.round((head + 12) * 0.6 * v107) + 6, head + 14);
            local string_format_ret = string.format("/ %s Sparks", grouped(v86));
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Of";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = string_format_ret;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextSize = text + 1;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v95;
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel2.Position = UDim2.fromOffset(v96 + math.round((head + 12) * 0.6 * v107) + 10, v105);
            TextLabel2.Size = UDim2.fromOffset(v98, head + 10);
        end;

        local v108 = v98 / math.max(1, #v87);
        local v109 = v105 + head + 14 + 12;
        local v110;

        if v86 <= v85 then
            v110 = v98;
        else
            v110 = math.clamp((v85 / 100 - 0.5) * v108, 0, v98);
        end;

        local math_max_ret3 = math.max(6, math_max_ret + 2);
        bar(v95, v96, v109 + math.round(math_max_ret * 3.5 - math_max_ret3 / 2), v98, math_max_ret3, v110 / v98, Color3_fromRGB_ret6);
        local v111 = 0;

        for i, v in ipairs(v87) do
            local v112 = v.ready == true;
            local v113 = v.claimed == true;

            if v112 then
                v111 = v111 + 1;
            end;

            local v114 = v96 + (i - 0.5) * v108;
            local v115 = firefly(v95, v91, v112);
            v115.AnchorPoint = Vector2.new(0.5, 0);
            v115.Position = UDim2.fromOffset(math.round(v114), v109);

            if v112 and (u49 >= 0 and (u49 < i and GuiService.ReducedMotionEnabled ~= true)) then
                GameConsole.Pop(v115, 1.4);
            end;

            local v116 = grouped(tonumber(v.at) or 0);
            local v117;

            if v112 then
                v117 = Color3_fromRGB_ret6;
            else
                v117 = Color3_fromRGB_ret;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "At" .. i;
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI or FONT;
            TextLabel2.Text = v116;
            TextLabel2.TextColor3 = v117;
            TextLabel2.TextSize = text - 1;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v95;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel2.Position = UDim2.fromOffset(math.round(v114 - v108 / 2), v109 + v92 + 4);
            TextLabel2.Size = UDim2.fromOffset(math.round(v108), text + 2);
            local v118 = tostring(v.label);
            local v119;

            if v113 then
                v119 = Color3_fromRGB_ret;
            else
                v119 = Color3_new_ret;
            end;

            local v120 = text - (p82.narrow and 1 or 0);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Reward" .. i;
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = v118;
            TextLabel3.TextColor3 = v119;
            TextLabel3.TextSize = v120;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = v95;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel3.Position = UDim2.fromOffset(math.round(v114 - v108 / 2), v109 + v92 + 4 + text + 4);
            TextLabel3.Size = UDim2.fromOffset(math.round(v108), text + 4 + v93);

            if p82.narrow then
                TextLabel3.TextWrapped = true;
                TextLabel3.TextTruncate = Enum.TextTruncate.None;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel3.TextScaled = true;
                local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint.MaxTextSize = text - 1;
                UITextSizeConstraint.MinTextSize = 8;
                UITextSizeConstraint.Parent = TextLabel3;
            end;

            local v121 = v109 + v92 + 4 + (text + 4) * 2 + 6 + v93;
            local v122 = v108 - (p82.narrow and 2 or 8);
            local math_max_ret4 = math.max(p82.button * 2, text * 7 * 0.62 + 36);
            local math_min_ret2 = math.min(v122, math_max_ret4);

            if v113 then
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Claimed" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = "Claimed";
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v95;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
                TextLabel4.Position = UDim2.fromOffset(math.round(v114 - v108 / 2), v121);
                TextLabel4.Size = UDim2.fromOffset(math.round(v108), p82.button);
            elseif v112 then
                local v125 = button(v95, "Claim" .. i, u44 and "..." or "Claim", true, p82, math_min_ret2, function() -- Line: 388
                    -- upvalues: i (copy), u44 (ref), u50 (ref), u46 (ref), u52 (ref), u45 (ref)
                    local v123 = i;

                    if u44 then
                        return;
                    end;

                    u44 = true;
                    u50 = nil;
                    local v124 = u46;

                    if v124 then
                        v124:FireServer("Claim", v123);
                    end;

                    u52();
                    task.delay(8, function() -- Line: 229
                        -- upvalues: u44 (ref), u45 (ref), u52 (ref)
                        if u44 then
                            u44 = false;
                            u45 = {
                                ok = false,
                                message = "The server didn\'t answer. Try again.",
                                at = os.clock()
                            };
                            u52();
                        end;
                    end);
                end);
                v125.AnchorPoint = Vector2.new(0.5, 0);
                v125.Position = UDim2.fromOffset(math.round(v114), v121);
                u48 = u48 or v125;
            end;
        end;

        u49 = v111;
        local v126 = v90 + (v94 + 10);
        local v127 = v84.swapUsed == true;
        local v128;

        if p82.narrow then
            v128 = text + 12 + p82.button + 8;
        else
            v128 = math.max(p82.button + 14, text * 2 + 26);
        end;

        local v129 = head + 18 + 12 + #v88 * (v128 + 6) + text * 2 + 8 + 18;
        local v130, v131, v132, v133 = card("Tasks", v126, math_min_ret, v129);
        local v134 = label(v130, "Title", "Today\'s training", Color3_new_ret, head + 2);
        v134.Position = UDim2.fromOffset(v131, v132);
        v134.Size = UDim2.fromOffset(math.round(v133 * 0.6), head + 6);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Swaps";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = v127 and "Swap used" or "1 free swap";
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextSize = text;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 4;
        TextLabel2.Parent = v130;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.Position = UDim2.fromOffset(v131 + math.round(v133 * 0.6), v132);
        TextLabel2.Size = UDim2.fromOffset(v133 - math.round(v133 * 0.6), head + 6);
        local v135 = v132 + head + 12;
        local math_max_ret4 = math.max(p82.button * 2, text * 6 * 0.62 + 36);
        local math_round_ret = math.round(math_max_ret4);
        local math_round_ret2 = math.round(text * 3.6);
        local v136;

        if p82.narrow then
            v136 = math.min(v128 - 14, p82.button);
        else
            v136 = v128 - 14;
        end;

        for i, v in ipairs(v88) do
            local v137 = v135 + (i - 1) * (v128 + 6);
            local v138 = v.done == true;
            local u139 = tonumber(v.slot) or 0;
            local Frame = Instance.new("Frame");
            Frame.Name = "Row" .. i;
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 4;
            Frame.Parent = v130;
            Frame.BackgroundTransparency = v138 and 0.55 or 0.7;
            Frame.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame.Position = UDim2.fromOffset(v131, v137);
            Frame.Size = UDim2.fromOffset(v133, v128);
            Frame.ZIndex = 3;
            itemIcon(v130, tonumber(v.icon) or 1066, v136).Position = UDim2.fromOffset(v131 + 8, v137 + 7);
            local v140 = v131 + 8 + v136 + 10;
            local v141 = v131 + v133 - 8;
            local v142 = v141 - math_round_ret;
            local v143 = v142 - 10 - math_round_ret2;
            local v144 = v143 - 10 - v140;
            local v145 = tonumber(v.progress) or 0;
            local v146 = tonumber(v.target) or 1;
            local math_max_ret5 = math.max(1, v146);
            local v147 = tostring(v.text);
            local v148;

            if v138 then
                v148 = Color3_fromRGB_ret;
            else
                v148 = Color3_new_ret;
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Name" .. i;
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI or FONT;
            TextLabel3.Text = v147;
            TextLabel3.TextColor3 = v148;
            TextLabel3.TextSize = text;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = v130;
            TextLabel3.Position = UDim2.fromOffset(v140, v137 + 6);
            local v149;

            if p82.narrow then
                v149 = v144;
            else
                local math_round_ret3 = math.round(v144 * 0.34);
                v149 = math.clamp(math_round_ret3, 70, 180);
            end;

            local v150;

            if p82.narrow then
                v150 = v141 - v140;
            else
                v150 = v144 - v149 - 12;
            end;

            TextLabel3.Size = UDim2.fromOffset(v150, text + 6);
            local v151 = v138 and "Done" or grouped(v145) .. " / " .. grouped(math_max_ret5);
            local v152 = v137 + text + 12;

            if p82.narrow then
                local math_round_ret3 = math.round(v144 * 0.5);
                local math_min_ret2 = math.min(84, math_round_ret3);
                local math_round_ret4 = math.round(text * 0.6);
                local math_max_ret6 = math.max(8, math_round_ret4);
                local v153 = v152 + math.round((p82.button - math_max_ret6) / 2);
                local math_max_ret7 = math.max(30, v144 - math_min_ret2 - 6);
                local v154;

                if v138 then
                    v154 = Color3_fromRGB_ret6;
                else
                    v154 = Color3.fromRGB(96, 176, 206);
                end;

                bar(v130, v140, v153, math_max_ret7, math_max_ret6, v145 / math_max_ret5, v154);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Count" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v151;
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v130;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(v140 + v144 - math_min_ret2, v152);
                TextLabel4.Size = UDim2.fromOffset(math_min_ret2, p82.button);
            else
                local v155 = typeof(v.note) == "string" and (v.note or "") or "";

                if v155 ~= "" and not v138 then
                    local math_max_ret6 = math.max(11, text - 3);
                    local TextLabel4 = Instance.new("TextLabel");
                    TextLabel4.Name = "Note" .. i;
                    TextLabel4.BackgroundTransparency = 1;
                    TextLabel4.FontFace = FONT_MEDIUM;
                    TextLabel4.Text = v155;
                    TextLabel4.TextColor3 = Color3_fromRGB_ret;
                    TextLabel4.TextSize = math_max_ret6;
                    TextLabel4.TextStrokeTransparency = 1;
                    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel4.ZIndex = 4;
                    TextLabel4.Parent = v130;
                    TextLabel4.Position = UDim2.fromOffset(v140, v137 + text + 12);
                    TextLabel4.Size = UDim2.fromOffset(v150, text);
                end;

                local v156 = v140 + v150 + 12;
                local v157 = v137 + math.round(v128 / 2) - 2;
                local math_round_ret3 = math.round(text * 0.6);
                local math_max_ret6 = math.max(8, math_round_ret3);
                local v158;

                if v138 then
                    v158 = Color3_fromRGB_ret6;
                else
                    v158 = Color3.fromRGB(96, 176, 206);
                end;

                bar(v130, v156, v157, v149, math_max_ret6, v145 / math_max_ret5, v158);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Count" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v151;
                TextLabel4.TextColor3 = Color3_fromRGB_ret;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v130;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(v156, v157 - text - 6);
                TextLabel4.Size = UDim2.fromOffset(v149, text + 4);
            end;

            local v159 = tonumber(v.sparks) or 0;
            local v160 = "+" .. tostring(v159);
            local v161;

            if v138 then
                v161 = Color3_fromRGB_ret6;
            else
                v161 = Color3_fromRGB_ret;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Sparks" .. i;
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_SEMI or FONT;
            TextLabel4.Text = v160;
            TextLabel4.TextColor3 = v161;
            TextLabel4.TextSize = text + 1;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 4;
            TextLabel4.Parent = v130;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
            local v162;

            if p82.narrow then
                v162 = v152;
            else
                v162 = v137;
            end;

            TextLabel4.Position = UDim2.fromOffset(v143, v162);
            local v163;

            if p82.narrow then
                v163 = p82.button;
            else
                v163 = v128;
            end;

            TextLabel4.Size = UDim2.fromOffset(math_round_ret2, v163);

            if v138 then
                local TextLabel5 = Instance.new("TextLabel");
                TextLabel5.Name = "Done" .. i;
                TextLabel5.BackgroundTransparency = 1;
                TextLabel5.FontFace = FONT_SEMI or FONT;
                TextLabel5.Text = "Done";
                TextLabel5.TextColor3 = Color3_new_ret;
                TextLabel5.TextSize = text;
                TextLabel5.TextStrokeTransparency = 1;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel5.ZIndex = 4;
                TextLabel5.Parent = v130;
                TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;

                if not p82.narrow then
                    v152 = v137;
                end;

                TextLabel5.Position = UDim2.fromOffset(v142, v152);
                local v164;

                if p82.narrow then
                    v164 = p82.button;
                else
                    v164 = v128;
                end;

                TextLabel5.Size = UDim2.fromOffset(math_round_ret, v164);
            elseif not v127 and u139 >= 2 then
                local v165 = u50;

                if v165 then
                    if u50.slot == u139 then
                        v165 = os.clock() - u50.at < 3;
                    else
                        v165 = false;
                    end;
                end;

                local v168 = button(v130, "Swap" .. i, v165 and "Sure?" or "Swap", false, p82, math_round_ret, function() -- Line: 479
                    -- upvalues: u50 (ref), u139 (copy), u44 (ref), u46 (ref), u52 (ref), u45 (ref), u39 (ref)
                    if not (u50 and (u50.slot == u139 and os.clock() - u50.at < 3)) then
                        u50 = {
                            slot = u139,
                            at = os.clock()
                        };
                        u52();
                        task.delay(3.05, function() -- Line: 485
                            -- upvalues: u50 (ref), u139 (ref), u39 (ref), u52 (ref)
                            if u50 and (u50.slot == u139 and u39.shown("daily")) then
                                u50 = nil;
                                u52();
                            end;
                        end);

                        return;
                    end;

                    local v166 = u139;

                    if u44 then
                        return;
                    end;

                    u44 = true;
                    u50 = nil;
                    local v167 = u46;

                    if v167 then
                        v167:FireServer("Swap", v166);
                    end;

                    u52();
                    task.delay(8, function() -- Line: 229
                        -- upvalues: u44 (ref), u45 (ref), u52 (ref)
                        if u44 then
                            u44 = false;
                            u45 = {
                                ok = false,
                                message = "The server didn\'t answer. Try again.",
                                at = os.clock()
                            };
                            u52();
                        end;
                    end);
                end);
                local UDim2_fromOffset = UDim2.fromOffset;

                if not p82.narrow then
                    v152 = v137 + math.round((v128 - p82.button) / 2);
                end;

                v168.Position = UDim2_fromOffset(v142, v152);

                if v165 then
                    u48 = v168;
                end;
            end;
        end;

        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Foot";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = "Finished tasks count right away. One free swap a day; a new board at midnight (UTC).";
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextSize = text - 1;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 4;
        TextLabel3.Parent = v130;
        TextLabel3.TextWrapped = true;
        TextLabel3.TextTruncate = Enum.TextTruncate.None;
        TextLabel3.Position = UDim2.fromOffset(v131, v135 + #v88 * (v128 + 6) + 2);
        TextLabel3.Size = UDim2.fromOffset(v133, text * 2 + 6);
        local v169 = v126 + (v129 + 10);
        local v170 = u45;

        if v170 and os.clock() - v170.at <= 4 then
            local message = v170.message;
            local v171;

            if v170.ok then
                v171 = Color3_new_ret;
            else
                v171 = Color3_fromRGB_ret5;
            end;

            local TextLabel4 = Instance.new("TextLabel");
            TextLabel4.Name = "Toast";
            TextLabel4.BackgroundTransparency = 1;
            TextLabel4.FontFace = FONT_MEDIUM;
            TextLabel4.Text = message;
            TextLabel4.TextColor3 = v171;
            TextLabel4.TextSize = text;
            TextLabel4.TextStrokeTransparency = 1;
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel4.ZIndex = 4;
            TextLabel4.Parent = ScrollingFrame;
            TextLabel4.TextWrapped = true;
            TextLabel4.TextTruncate = Enum.TextTruncate.None;
            TextLabel4.Position = UDim2.fromOffset(4, v169);
            TextLabel4.Size = UDim2.fromOffset(math_min_ret - 8, text * 2 + 6);
            v169 = v169 + (text * 2 + 12);
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "End";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = ScrollingFrame;
        Frame.Position = UDim2.fromOffset(0, v169);
        Frame.Size = UDim2.fromOffset(1, 6);
    end;

    u52 = function() -- Line: 520
        -- upvalues: u47 (ref), ScrollingFrame (copy), draw (copy)
        local v172 = u47;

        if not v172 then
            return;
        end;

        local CanvasPosition = ScrollingFrame.CanvasPosition;
        draw(v172);
        ScrollingFrame.CanvasPosition = CanvasPosition;
        task.defer(function() -- Line: 526
            -- upvalues: ScrollingFrame (ref), CanvasPosition (copy)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    task.spawn(function() -- Line: 530
        -- upvalues: ReplicatedStorage (ref), u46 (ref), u44 (ref), u40 (ref), u41 (ref), u43 (ref), u39 (copy), u52 (ref), u45 (ref), request (copy)
        local DailySparks2 = ReplicatedStorage:WaitForChild("Events"):WaitForChild("DailySparks", 60);

        if not (DailySparks2 and DailySparks2:IsA("RemoteEvent")) then
            return;
        end;

        u46 = DailySparks2;
        DailySparks2.OnClientEvent:Connect(function(p173: string, p174: any) -- Line: 535
            -- upvalues: u44 (ref), u40 (ref), u41 (ref), u43 (ref), u39 (ref), u52 (ref), u45 (ref)
            if p173 ~= "State" then
                if p173 == "Open" then
                    u39.open("daily");

                    return;
                end;

                if p173 == "Toast" and (typeof(p174) == "table" and typeof(p174.message) == "string") then
                    u45 = {
                        ok = p174.ok == true,
                        message = p174.message,
                        at = os.clock()
                    };

                    if u39.shown("daily") then
                        u52();
                    end;

                    task.delay(4.1, function() -- Line: 552
                        -- upvalues: u39 (ref), u52 (ref)
                        if u39.shown("daily") then
                            u52();
                        end;
                    end);
                end;

                return;
            end;

            u44 = false;

            if typeof(p174) == "table" then
                u40 = p174;
                u41 = os.clock();
                u43 = false;
            else
                u43 = u40 == nil;
            end;

            if u39.shown("daily") then
                u52();
            end;

            u39.changed();
        end);

        if u39.shown("daily") then
            request();
        end;
    end);
    local u175 = false;
    u38:GetAttributeChangedSignal("Quests"):Connect(function() -- Line: 562
        -- upvalues: u175 (ref), u39 (copy), request (copy)
        if u175 or not u39.shown("daily") then
            return;
        end;

        u175 = true;
        task.delay(1, function() -- Line: 565
            -- upvalues: u175 (ref), request (ref)
            u175 = false;
            request();
        end);
    end);
    u38:GetAttributeChangedSignal(DailySparks.WAITING_ATTRIBUTE):Connect(function() -- Line: 570
        -- upvalues: u39 (copy)
        u39.changed();
    end);
    task.spawn(function() -- Line: 573
        -- upvalues: u37 (copy), u51 (ref), u39 (copy), u40 (ref), u41 (ref)
        while u37.Parent do
            local v176 = u51;

            if v176 and (v176.Parent and u39.shown("daily")) then
                local v177 = u40;
                local v178 = (v177 and (tonumber(v177.resetIn) or 0) or 0) - (os.clock() - u41);
                local math_floor_ret = math.floor(v178);
                local math_max_ret = math.max(0, math_floor_ret);
                local v179 = math_max_ret // 3600;
                local v180 = math_max_ret % 3600 // 60;
                local v181;

                if v179 > 0 then
                    v181 = string.format("%dh %dm", v179, v180);
                else
                    v181 = string.format("%dm", (math.max(1, v180)));
                end;

                v176.Text = "New board in " .. v181;
            end;

            task.wait(15);
        end;
    end);

    return {
        Layout = function(p182: table) -- Line: 582, Name: Layout
            -- upvalues: u47 (ref), u52 (ref)
            u47 = p182;
            u52();
        end,

        Render = function() -- Line: 586, Name: Render
            -- upvalues: u52 (ref)
            u52();
        end,

        Show = function() -- Line: 587, Name: Show
            -- upvalues: u42 (ref), request (copy), u52 (ref)
            if os.clock() - u42 > 2 then
                request();
            end;

            u52();
        end,

        Refresh = function() -- Line: 591, Name: Refresh
            -- upvalues: request (copy)
            request();
        end,

        Waiting = function() -- Line: 592, Name: Waiting
            -- upvalues: u38 (copy), DailySparks (ref)
            local Attribute = u38:GetAttribute(DailySparks.WAITING_ATTRIBUTE);

            return typeof(Attribute) ~= "number" and 0 or math.max(0, Attribute);
        end,

        Focus = function() -- Line: 596, Name: Focus
            -- upvalues: u48 (ref)
            return u48;
        end
    };
end;

return v1;