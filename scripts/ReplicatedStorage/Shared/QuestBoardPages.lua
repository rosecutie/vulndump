-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local RoleQuests = require(script_Parent.RoleQuests);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 224, 140);
local Color3_fromRGB_ret2 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret3 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(96, 176, 206);
local Color3_fromRGB_ret6 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 168, 156);
local ACCENT = GameConsole.ACCENT;

local function blank(p2: userdata, p3: string) -- Line: 54
    local Frame = Instance.new("Frame");
    Frame.Name = p3;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p2;

    return Frame;
end;

local function label(p4: userdata, p5: string, p6: string, p7, p8: number, p9: boolean?, p10: userdata?, p11: boolean?) -- Line: 63
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p5;
    TextLabel.BackgroundTransparency = 1;

    if not p10 then
        if p9 then
            p10 = FONT_MEDIUM;
        else
            p10 = FONT;
        end;
    end;

    TextLabel.FontFace = p10;
    TextLabel.Text = p6;
    TextLabel.TextColor3 = p7;
    TextLabel.TextSize = p8;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = p4;

    if not (p9 or p11) then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function itemIcon(p12: userdata, p13: number, p14: number) -- Line: 81
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p12;
    Frame.Size = UDim2.fromOffset(p14, p14);
    Frame.ZIndex = 4;
    local v15 = ItemAtlas[p13];

    if v15 then
        ItemIcon.Draw(Frame, v15, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    return Frame;
end;

local function roleFlagIcon(p16: userdata, p17: string, p18: number) -- Line: 93
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "RoleFlag";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p17);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p18, p18);
    ImageLabel.ZIndex = 4;
    ImageLabel.Parent = p16;

    return ImageLabel;
end;

local function itemName(p19: number) -- Line: 106
    -- upvalues: ItemAtlas (copy)
    local v20 = ItemAtlas[p19];

    return not v20 and "Item" or v20.name;
end;

local function grouped(p21: number) -- Line: 111
    return string.format("%d", (math.floor(p21))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function duration(p22: number) -- Line: 116
    local math_floor_ret = math.floor(p22);
    local math_max_ret = math.max(0, math_floor_ret);
    local v23 = math_max_ret // 3600;
    local v24 = math_max_ret % 3600 // 60;

    if v23 > 0 then
        return string.format("%dh %dm", v23, v24);
    end;

    return string.format("%dm", (math.max(1, v24)));
end;

local function bar(p25: userdata, p26: number, p27: number, p28: number, p29: number, p30: number) -- Line: 123
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Bar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p25;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame.Position = UDim2.fromOffset(p26, p27);
    Frame.Size = UDim2.fromOffset(p28, p29);
    Frame.ZIndex = 4;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame2.Size = UDim2.new(math.clamp(p30, 0, 1), 0, 1, 0);
    Frame2.ZIndex = 5;
end;

function v1.mount(p31: userdata, p32: userdata, u33: userdata, u34: table) -- Line: 138
    -- upvalues: Color3_fromRGB_ret5 (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), ACCENT (copy), Color3_fromRGB_ret6 (copy), FONT_SEMI (copy), InventoryChrome (copy), GameAudio (copy), Color3_new_ret (copy), Color3_fromRGB_ret7 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret2 (copy), label (copy), itemIcon (copy), ItemAtlas (copy), grouped (copy), FONT (copy), bar (copy), RoleQuests (copy), roleFlagIcon (copy), Color3_fromRGB_ret (copy), ReplicatedStorage (copy)
    local u35 = nil;
    local u36 = 0;
    local u37 = (-1 / 0);
    local u38 = false;
    local u39 = false;
    local u40 = nil;
    local u41 = nil;
    local u42 = {};
    local u43 = {};
    local u44 = nil;
    local u45 = 0;
    local u46 = nil;
    local u47 = nil;

    local function send(p48: string, p49: any) -- Line: 153
        -- upvalues: u41 (ref)
        local v50 = u41;

        if v50 then
            v50:FireServer(p48, p49);
        end;
    end;

    local function request() -- Line: 158
        -- upvalues: u41 (ref), u37 (ref), u35 (ref), u38 (ref), u47 (ref)
        if not u41 then
            return;
        end;

        u37 = os.clock();

        if not u35 then
            task.delay(8, function() -- Line: 162
                -- upvalues: u35 (ref), u37 (ref), u38 (ref), u47 (ref)
                if not u35 and os.clock() - u37 >= 7.9 then
                    u38 = true;
                    u47("goals");
                    u47("roles");
                end;
            end);
        end;

        local v51 = u41;

        if v51 then
            v51:FireServer("Get", nil);
        end;
    end;

    local function scroller(p52: userdata) -- Line: 174
        -- upvalues: Color3_fromRGB_ret5 (ref)
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = "List";
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollBarThickness = 6;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret5;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.Size = UDim2.fromScale(1, 1);
        ScrollingFrame.ZIndex = 3;
        ScrollingFrame.Parent = p52;

        return ScrollingFrame;
    end;

    local u53 = {
        goals = scroller(p31),
        roles = scroller(p32)
    };

    local function card(p54: userdata, p55: string, p56: number, p57: number, p58: number) -- Line: 193
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret3 (ref)
        local v59 = GameConsole.Box("ImageLabel", p54, p55, Color3_fromRGB_ret3, 0);
        v59.Position = UDim2.fromOffset(0, p56);
        v59.Size = UDim2.fromOffset(p57, p58);
        v59.ZIndex = 3;
        local ChatFill = v59:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 3;
        end;

        return v59, 21, 18, p57 - 17 - 28;
    end;

    local function action(p60: userdata, p61: string, p62: string, u63: boolean, p64: table, u65: function) -- Line: 204
        -- upvalues: GameConsole (ref), ACCENT (ref), Color3_fromRGB_ret6 (ref), FONT_SEMI (ref), u39 (ref), InventoryChrome (ref), GameAudio (ref)
        local v66;

        if u63 then
            v66 = ACCENT;
        else
            v66 = Color3_fromRGB_ret6;
        end;

        local v67, v68 = GameConsole.PixelButton(p60, p61, v66);
        v67.Selectable = true;
        v67.ZIndex = 4;
        v68.ZIndex = 6;
        v68.FontFace = FONT_SEMI;
        v68.Text = p62;
        v68.TextSize = p64.text;
        local v69 = u63 and v67:FindFirstChild("CaptionShadow");

        if v69 then
            v69.Visible = false;
        end;

        local math_max_ret = math.max(p64.button * 2.4, #p62 * p64.text * 0.62 + 36);
        v67.Size = UDim2.fromOffset(math.round(math_max_ret), p64.button);

        if u39 and u63 then
            v67.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        end;

        v67.Activated:Connect(function() -- Line: 222
            -- upvalues: u39 (ref), u63 (copy), GameAudio (ref), u65 (copy)
            if u39 and u63 then
                return;
            end;

            GameAudio.Play(u63 and "DialogConfirm" or "Click");
            u65();
        end);

        return v67;
    end;

    local function claim(p70: string, p71: any) -- Line: 230
        -- upvalues: u39 (ref), u41 (ref), u47 (ref), u40 (ref)
        if u39 then
            return;
        end;

        u39 = true;
        local v72 = u41;

        if v72 then
            v72:FireServer(p70, p71);
        end;

        u47("goals");
        u47("roles");
        task.delay(8, function() -- Line: 236
            -- upvalues: u39 (ref), u40 (ref), u47 (ref)
            if u39 then
                u39 = false;
                u40 = {
                    ok = false,
                    message = "The server didn\'t answer. Try again.",
                    at = os.clock()
                };
                u47("goals");
                u47("roles");
            end;
        end);
    end;

    local function openWindow(p73: string) -- Line: 246
        -- upvalues: u34 (copy), u41 (ref)
        u34.close();
        local v74 = u41;

        if v74 then
            v74:FireServer(p73, nil);
        end;
    end;

    local function toastRow(p75: userdata, p76: number, p77: number, p78: table) -- Line: 252
        -- upvalues: u40 (ref), Color3_new_ret (ref), Color3_fromRGB_ret7 (ref), FONT_MEDIUM (ref)
        local v79 = u40;

        if not v79 or os.clock() - v79.at > 4 then
            return p76;
        end;

        local message = v79.message;
        local v80;

        if v79.ok then
            v80 = Color3_new_ret;
        else
            v80 = Color3_fromRGB_ret7;
        end;

        local text = p78.text;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Toast";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = message;
        TextLabel.TextColor3 = v80;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = p75;
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.Position = UDim2.fromOffset(4, p76);
        TextLabel.Size = UDim2.fromOffset(p77 - 8, p78.text * 2 + 6);

        return p76 + p78.text * 2 + 12;
    end;

    local function stateLine(p81: userdata, p82: table) -- Line: 264
        -- upvalues: u35 (ref), u38 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref), action (copy), request (copy), u47 (ref)
        if u35 then
            return false;
        end;

        local v83;

        if u38 then
            v83 = Color3_fromRGB_ret7;
        else
            v83 = Color3_fromRGB_ret2;
        end;

        local v84 = p82.text + 1;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "State";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = u38 and "Couldn\'t load your quests. Check your connection and try again." or "Loading your quests...";
        TextLabel.TextColor3 = v83;
        TextLabel.TextSize = v84;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = p81;
        TextLabel.TextWrapped = true;
        TextLabel.Position = UDim2.fromOffset(4, 4);
        TextLabel.Size = UDim2.fromOffset(math.max(120, p81.AbsoluteSize.X - 8), p82.text * 3);

        if u38 then
            action(p81, "Retry", "Retry", false, p82, function() -- Line: 273
                -- upvalues: u38 (ref), request (ref), u47 (ref)
                u38 = false;
                request();
                u47("goals");
                u47("roles");
            end).Position = UDim2.fromOffset(4, p82.text * 3 + 12);
        end;

        return true;
    end;

    local function clear(p85: userdata) -- Line: 284
        for _, child in ipairs(p85:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;
    end;

    local function renderGoals(p86: table) -- Line: 290
        -- upvalues: u53 (copy), clear (copy), u43 (copy), stateLine (copy), u35 (ref), u36 (ref), action (copy), u34 (copy), u41 (ref), card (copy), label (ref), Color3_new_ret (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref), itemIcon (ref), ItemAtlas (ref), grouped (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret7 (ref), claim (copy), bar (ref), toastRow (copy)
        local goals = u53.goals;
        clear(goals);
        u43.goals = nil;

        if stateLine(goals, p86) then
            return;
        end;

        local v87 = u35;
        local math_min_ret = math.min(p86.width - 10, 760);
        local text = p86.text;
        local head = p86.head;
        local math_max_ret = math.max(p86.button + 8, text * 3);
        local v88 = 0;
        local v89 = os.clock() - u36;
        local v90 = (tonumber(v87.resetIn) or 0) - v89;
        local math_floor_ret = math.floor(v90);
        local math_max_ret2 = math.max(0, math_floor_ret);
        local v91 = math_max_ret2 // 3600;
        local v92 = math_max_ret2 % 3600 // 60;
        local v93;

        if v91 > 0 then
            v93 = string.format("%dh %dm", v91, v92);
        else
            v93 = string.format("%dm", (math.max(1, v92)));
        end;

        if v87.challenge then
            local v95 = action(goals, "Challenge", "Daily Challenge  ·  " .. v87.challenge, false, p86, function() -- Line: 305
                -- upvalues: u34 (ref), u41 (ref)
                u34.close();
                local v94 = u41;

                if v94 then
                    v94:FireServer("Challenge", nil);
                end;
            end);
            local math_max_ret3 = math.max(44, p86.button);
            v95.Size = UDim2.fromOffset(math_min_ret, math_max_ret3);
            u43.goals = v95;
            v88 = v88 + (math_max_ret3 + 10);
        end;

        local v96 = v87.daily or {};
        local v97 = typeof(v96.items) ~= "table" and {} or v96.items;
        local v98;

        if v96.done then
            v98 = text + 10;
        else
            v98 = #v97 * (math_max_ret + 4) + math_max_ret;
        end;

        local v99 = head + 18 + 10 + text + 10 + v98 + 18;
        local v100, v101, v102, v103 = card(goals, "Daily", v88, math_min_ret, v99);
        local v104 = label(v100, "Title", "Daily Quest", Color3_new_ret, head + 2);
        v104.Position = UDim2.fromOffset(v101, v102);
        v104.Size = UDim2.fromOffset(v103, head + 6);
        local string_format_ret = string.format("Pays 1 Growtoken, %d Lunarium and %d Glow. One a day.", tonumber(v96.lunarium) or 0, tonumber(v96.glow) or 0);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Pays";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = v100;
        TextLabel.Position = UDim2.fromOffset(v101, v102 + head + 10);
        TextLabel.Size = UDim2.fromOffset(v103, text + 4);
        local v105 = v102 + head + 10 + text + 12;

        if v96.done then
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Done";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = "Done for today. A new Daily Quest in " .. v93 .. ".";
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextSize = text;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v100;
            TextLabel2.Position = UDim2.fromOffset(v101, v105);
            TextLabel2.Size = UDim2.fromOffset(v103, text + 4);
        else
            local v106 = true;

            for i, v in ipairs(v97) do
                local v107 = tonumber(v.id) or 0;
                local v108 = tonumber(v.need) or 0;
                local v109 = tonumber(v.have) or 0;

                if v109 < v108 then
                    v106 = false;
                end;

                local v110 = v105 + (i - 1) * (math_max_ret + 4);
                itemIcon(v100, v107, math_max_ret - 8).Position = UDim2.fromOffset(v101, v110 + 4);
                local v111 = ItemAtlas[v107];
                local string_format_ret2 = string.format("%s x%s", not v111 and "Item" or v111.name, grouped(v108));
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Item" .. i;
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI or FONT;
                TextLabel2.Text = string_format_ret2;
                TextLabel2.TextColor3 = Color3_new_ret;
                TextLabel2.TextSize = text;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 4;
                TextLabel2.Parent = v100;
                local string_format_ret3 = string.format("You have %s", grouped(v109));
                local v112;

                if v108 <= v109 then
                    v112 = Color3_new_ret;
                else
                    v112 = Color3_fromRGB_ret7;
                end;

                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Have" .. i;
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT_MEDIUM;
                TextLabel3.Text = string_format_ret3;
                TextLabel3.TextColor3 = v112;
                TextLabel3.TextSize = text;
                TextLabel3.TextStrokeTransparency = 1;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel3.ZIndex = 4;
                TextLabel3.Parent = v100;

                if p86.narrow then
                    local math_floor_ret2 = math.floor(math_max_ret / 2);
                    TextLabel2.Position = UDim2.fromOffset(v101 + math_max_ret + 4, v110 + 2);
                    TextLabel2.Size = UDim2.fromOffset(v103 - math_max_ret - 4, math_floor_ret2);
                    TextLabel3.Position = UDim2.fromOffset(v101 + math_max_ret + 4, v110 + math_floor_ret2);
                    TextLabel3.Size = UDim2.fromOffset(v103 - math_max_ret - 4, math_floor_ret2 - 2);
                else
                    TextLabel2.Position = UDim2.fromOffset(v101 + math_max_ret + 4, v110);
                    TextLabel2.Size = UDim2.fromOffset(v103 - math_max_ret - 140, math_max_ret);
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel3.Position = UDim2.fromOffset(v101 + v103 - 160, v110);
                    TextLabel3.Size = UDim2.fromOffset(160, math_max_ret);
                end;
            end;

            local v113 = v105 + #v97 * (math_max_ret + 4) + 4;

            if v106 then
                local v114 = action(v100, "TurnInDaily", "Turn in", true, p86, function() -- Line: 359
                    -- upvalues: claim (ref)
                    claim("Daily");
                end);
                v114.Position = UDim2.fromOffset(v101, v113);
                u43.goals = v114;
            else
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Note";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_MEDIUM;
                TextLabel2.Text = "Collect both, then turn them in here. Resets in " .. v93 .. ".";
                TextLabel2.TextColor3 = Color3_fromRGB_ret2;
                TextLabel2.TextSize = text;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 4;
                TextLabel2.Parent = v100;
                TextLabel2.TextWrapped = true;
                TextLabel2.Position = UDim2.fromOffset(v101, v113);
                TextLabel2.Size = UDim2.fromOffset(v103, math_max_ret);
            end;
        end;

        local v115 = v88 + (v99 + 10);
        local v116 = typeof(v87.goals) ~= "table" and {} or v87.goals;
        local v117;

        if p86.narrow then
            v117 = text * 2 + 8 + p86.button + 4;
        else
            v117 = math_max_ret + text + 6;
        end;

        local v118 = head + 18 + 10 + #v116 * (v117 + 6) + text + 10 + p86.button + 18;
        local v119, v120, v121, v122 = card(goals, "LifeGoals", v115, math_min_ret, v118);
        local v123 = label(v119, "Title", "Life Goals", Color3_new_ret, head + 2);
        v123.Position = UDim2.fromOffset(v120, v121);
        v123.Size = UDim2.fromOffset(v122 - 180, head + 6);
        local string_format_ret2 = string.format("Awesomeness %d%%", tonumber(v87.awesome) or 0);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Awesome";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = string_format_ret2;
        TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        TextLabel2.TextSize = text;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 4;
        TextLabel2.Parent = v119;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel2.Position = UDim2.fromOffset(v120 + v122 - 180, v121);
        TextLabel2.Size = UDim2.fromOffset(180, head + 6);
        local v124 = v121 + head + 12;
        local math_max_ret3 = math.max(p86.button * 2.4, text * 7 * 0.62 + 36);
        local math_round_ret = math.round(math_max_ret3);

        for i, v in ipairs(v116) do
            local v125 = v124 + (i - 1) * (v117 + 6);
            itemIcon(v119, tonumber(v.icon) or 1486, math_max_ret - 8).Position = UDim2.fromOffset(v120, v125 + 4);
            local v126 = v120 + math_max_ret + 4;
            local v127 = v122 - math_max_ret - 4 - math_round_ret - 12;
            local v128 = tostring(v.name) .. " Goal: " .. tostring(v.text);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Goal" .. i;
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI or FONT;
            TextLabel3.Text = v128;
            TextLabel3.TextColor3 = Color3_new_ret;
            TextLabel3.TextSize = text;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = v119;
            TextLabel3.Position = UDim2.fromOffset(v126, v125);
            TextLabel3.Size = UDim2.fromOffset(v127, text + 6);
            local v129 = tonumber(v.progress) or 0;
            local v130 = tonumber(v.required) or 1;
            local math_max_ret4 = math.max(1, v130);
            local v131 = v125 + math.round((v117 - p86.button) / 2);

            if p86.narrow then
                TextLabel3.TextWrapped = true;
                TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel3.Size = UDim2.fromOffset(v122 - math_max_ret - 4, text * 2 + 6);
                v131 = v125 + text * 2 + 8;
                local math_round_ret2 = math.round(v127 * 0.5);
                local math_min_ret2 = math.min(90, math_round_ret2);
                local math_round_ret3 = math.round(text * 0.7);
                local math_max_ret5 = math.max(10, math_round_ret3);
                bar(v119, v126, v131 + math.round((p86.button - math_max_ret5) / 2), math.max(30, v127 - math_min_ret2 - 6), math_max_ret5, v129 / math_max_ret4);
                local v132 = grouped(v129) .. " / " .. grouped(math_max_ret4);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Numbers" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v132;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v119;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(v126 + v127 - math_min_ret2, v131);
                TextLabel4.Size = UDim2.fromOffset(math_min_ret2, p86.button);
            else
                local math_max_ret5 = math.max(40, v127 - 130);
                local math_round_ret2 = math.round(text * 0.7);
                bar(v119, v126, v125 + text + 10, math_max_ret5, math.max(10, math_round_ret2), v129 / math_max_ret4);
                local v133 = grouped(v129) .. " / " .. grouped(math_max_ret4);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Numbers" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v133;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v119;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(v126 + v127 - 124, v125 + text + 4);
                TextLabel4.Size = UDim2.fromOffset(124, text + 6);
            end;

            local status = v.status;

            if status == "ready" then
                local v134 = action(v119, "TurnInGoal" .. i, "Turn in", true, p86, function() -- Line: 419
                    -- upvalues: claim (ref), v (copy)
                    claim("Goal", (tonumber(v.slot)));
                end);
                v134.Position = UDim2.fromOffset(v120 + v122 - math_round_ret, v131);
                u43.goals = u43.goals or v134;
            else
                local v135;

                if status == "done" then
                    v135 = Color3_new_ret;
                else
                    v135 = Color3_fromRGB_ret2;
                end;

                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Status" .. i;
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_SEMI or FONT;
                TextLabel4.Text = status == "done" and "Done" or (status == "gaveup" and "Given up" or "");
                TextLabel4.TextColor3 = v135;
                TextLabel4.TextSize = text;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v119;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;

                if not p86.narrow then
                    v131 = v125;
                end;

                TextLabel4.Position = UDim2.fromOffset(v120 + v122 - math_round_ret, v131);
                local v136;

                if p86.narrow then
                    v136 = p86.button;
                else
                    v136 = v117;
                end;

                TextLabel4.Size = UDim2.fromOffset(math_round_ret, v136);
            end;
        end;

        local v137 = v124 + #v116 * (v117 + 6);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Reset";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = "New goals in " .. v93 .. ". Finishing all three pays a bonus Growtoken.";
        TextLabel3.TextColor3 = Color3_fromRGB_ret2;
        TextLabel3.TextSize = text;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 4;
        TextLabel3.Parent = v119;
        TextLabel3.Position = UDim2.fromOffset(v120, v137);
        TextLabel3.Size = UDim2.fromOffset(v122, text + 4);
        local v139 = action(v119, "CrazyJim", "Give up a goal", false, p86, function() -- Line: 436
            -- upvalues: u34 (ref), u41 (ref)
            u34.close();
            local v138 = u41;

            if v138 then
                v138:FireServer("LifeGoals", nil);
            end;
        end);
        v139.Position = UDim2.fromOffset(v120, v137 + text + 10);
        local v140 = v115 + (v118 + 10);

        for _, v in ipairs({ "legend", "ring" }) do
            local v141 = v87[v];

            if typeof(v141) == "string" and v141 ~= "" then
                local v142 = text * 2 + 18 + 8 + 18;
                local v143, v144, v145, v146 = card(goals, v, v140, math_min_ret, v142);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Line";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v141;
                TextLabel4.TextColor3 = Color3_new_ret;
                TextLabel4.TextSize = text;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v143;
                TextLabel4.TextWrapped = true;
                TextLabel4.TextTruncate = Enum.TextTruncate.None;
                TextLabel4.Position = UDim2.fromOffset(v144, v145);
                TextLabel4.Size = UDim2.fromOffset(v146, text * 2 + 8);
                v140 = v140 + (v142 + 10);
            end;
        end;

        local v147 = toastRow(goals, v140, math_min_ret, p86);
        local Frame = Instance.new("Frame");
        Frame.Name = "End";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = goals;
        Frame.Position = UDim2.fromOffset(0, v147);
        Frame.Size = UDim2.fromOffset(1, 6);
        u43.goals = u43.goals or v139;
    end;

    local function renderRewardsView(u148: userdata, p149: table, p150: table, u151: string) -- Line: 461
        -- upvalues: RoleQuests (ref), u44 (ref), u47 (ref), card (copy), action (copy), u46 (ref), u43 (copy), roleFlagIcon (ref), label (ref), Color3_new_ret (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref), FONT_SEMI (ref), FONT (ref), claim (copy), itemIcon (ref), toastRow (copy)
        local v152 = typeof(p149.roles) ~= "table" and {} or p149.roles;
        local v153 = nil;

        for _, v in ipairs(v152) do
            if v.key == u151 then
                v153 = v;
                break;
            end;
        end;

        local u154 = RoleQuests.BY_KEY[u151];

        if not (u154 and v153) then
            u44 = nil;
            u47("roles");

            return;
        end;

        local math_min_ret = math.min(p150.width - 10, 760);
        local text = p150.text;
        local head = p150.head;
        local math_max_ret = math.max(44, p150.button);
        math.max(math_max_ret + 4, text * 2 + 12);
        local v155 = 0;
        local v156 = tonumber(v153.bonusChance) or 0;
        local v157 = tonumber(v153.level) or 0;
        local v158 = math_max_ret + 18 + 10 + text * 2 + 8 + (not p150.narrow and 0 or math_max_ret + 10) + 18;
        local v159, v160, v161, v162 = card(u148, "RewardsHeader", v155, math_min_ret, v158);
        local v163 = action(v159, "Back", "Back to Roles", false, p150, function() -- Line: 487
            -- upvalues: u44 (ref), u46 (ref), u148 (copy), u47 (ref)
            u44 = nil;
            u46 = nil;
            u148.CanvasPosition = Vector2.zero;
            u47("roles");
        end);
        v163.Size = UDim2.fromOffset(math.max(132, math_max_ret * 3), math_max_ret);
        v163.Position = UDim2.fromOffset(v160, v161);
        u43.roles = v163;
        local math_min_ret2 = math.min(36, math_max_ret - 6);
        local v164;

        if p150.narrow then
            v164 = v160;
        else
            v164 = v160 + v163.Size.X.Offset + 12;
        end;

        local v165;

        if p150.narrow then
            v165 = v161 + math_max_ret + 10;
        else
            v165 = v161 + math.round((math_max_ret - math_min_ret2) / 2);
        end;

        roleFlagIcon(v159, u154.flagImage, math_min_ret2).Position = UDim2.fromOffset(v164, v165);
        local v166 = v164 + math_min_ret2 + 8;
        local v167 = label(v159, "Title", string.format("%s Rewards (Level %d / %d)", u154.name, v157, RoleQuests.MAX_LEVEL), Color3_new_ret, head + 2);
        v167.Position = UDim2.fromOffset(v166, v165 - 2);
        v167.Size = UDim2.fromOffset(math.max(80, v162 - (v166 - v160)), head + 8);
        local v168;

        if v156 > 0 then
            v168 = string.format("%s: %.1f%% %s", u154.passiveName, v156, u154.passiveDesc);
        else
            v168 = string.format("%s: Unlocks at Level 2 (%s)", u154.passiveName, u154.passiveDesc);
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Passive";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = v168;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = v159;
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.Position = UDim2.fromOffset(v160, v165 + math.max(math_min_ret2, head + 8) + 8);
        TextLabel.Size = UDim2.fromOffset(v162, text * 2 + 8);
        local v169 = v155 + (v158 + 10);
        local v170 = typeof(v153.claimed) ~= "table" and {} or v153.claimed;
        local roleSkin = p149.roleSkin;
        local roleIcon = p149.roleIcon;

        for i = 1, RoleQuests.MAX_LEVEL do
            local v171 = u154.milestones[i];
            local v172;

            if v171 then
                local v173 = v170[i] == true and true or v170[tostring(i)] == true;
                local v174 = i <= v157;
                local math_max_ret2 = math.max(36, text * 2 + 10);
                local v175;

                if i == RoleQuests.MAX_LEVEL then
                    v175 = RoleQuests.MAX_LEVEL <= v157;
                else
                    v175 = false;
                end;

                local v176;

                if v174 then
                    v176 = not v173;
                else
                    v176 = v174;
                end;

                local v177 = head + 18 + 8 + #v171 * (math_max_ret2 + 4) + (not v175 and 0 or math_max_ret + 10) + (not (p150.narrow and v176) and 0 or math_max_ret + 8) + 16;
                local v178, v179, v180, v181 = card(u148, "Level_" .. i, v169, math_min_ret, v177);
                local v182;

                if v174 then
                    v182 = Color3_new_ret;
                else
                    v182 = Color3_fromRGB_ret2;
                end;

                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "LvlTitle";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI or FONT;
                TextLabel2.Text = "Level " .. i;
                TextLabel2.TextColor3 = v182;
                TextLabel2.TextSize = head + 1;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 4;
                TextLabel2.Parent = v178;
                TextLabel2.Position = UDim2.fromOffset(v179, v180);
                TextLabel2.Size = UDim2.fromOffset(140, head + 6);
                local math_max_ret3 = math.max(108, math_max_ret * 2.4);

                if v176 then
                    local v183 = action(v178, "Claim_" .. i, "Claim", true, p150, function() -- Line: 542
                        -- upvalues: claim (ref), u151 (copy), i (copy)
                        claim("ClaimRoleReward", {
                            role = u151,
                            level = i
                        });
                    end);
                    v183.Size = UDim2.fromOffset(math.round(math_max_ret3), math_max_ret);

                    if p150.narrow then
                        v183.Position = UDim2.fromOffset(v179, v180 + head + 8 + #v171 * (math_max_ret2 + 4) + 4);
                    else
                        v183.Position = UDim2.fromOffset(v179 + v181 - math.round(math_max_ret3), v180);
                    end;
                else
                    local v184;

                    if v173 then
                        v184 = Color3_new_ret;
                    else
                        v184 = Color3_fromRGB_ret2;
                    end;

                    local v185;

                    if v173 then
                        v185 = FONT_SEMI;
                    else
                        v185 = FONT_MEDIUM;
                    end;

                    local v186 = label(v178, "Status", v173 and "Claimed" or "Locked", v184, text, not v173, v185, true);
                    v186.TextXAlignment = Enum.TextXAlignment.Right;
                    v186.Position = UDim2.fromOffset(v179 + v181 - 110, v180);
                    v186.Size = UDim2.fromOffset(110, head + 6);
                end;

                local v187 = (p150.narrow or not v176) and 0 or math.round(math_max_ret3) + 12;
                local v188 = v180 + head + 8;
                v172 = i;

                for i2, v in ipairs(v171) do
                    local v189 = v188 + (i2 - 1) * (math_max_ret2 + 4);

                    if v.kind == "cosmetic" or v.kind == "passive" then
                        roleFlagIcon(v178, u154.flagImage, 32).Position = UDim2.fromOffset(v179, v189 + math.round((math_max_ret2 - 32) / 2));
                    elseif v.itemId then
                        itemIcon(v178, v.itemId, 32).Position = UDim2.fromOffset(v179, v189 + math.round((math_max_ret2 - 32) / 2));
                    end;

                    local label2 = v.label;
                    local v190;

                    if v174 then
                        v190 = Color3_new_ret;
                    else
                        v190 = Color3_fromRGB_ret2;
                    end;

                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Reward_" .. i2;
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_MEDIUM;
                    TextLabel3.Text = label2;
                    TextLabel3.TextColor3 = v190;
                    TextLabel3.TextSize = text;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.ZIndex = 4;
                    TextLabel3.Parent = v178;
                    TextLabel3.TextWrapped = true;
                    TextLabel3.TextTruncate = Enum.TextTruncate.None;
                    TextLabel3.Position = UDim2.fromOffset(v179 + 32 + 10, v189);
                    TextLabel3.Size = UDim2.fromOffset(math.max(60, v181 - 32 - 10 - v187), math_max_ret2);
                end;

                if v175 then
                    local v191 = v188 + #v171 * (math_max_ret2 + 4) + (not (p150.narrow and v176) and 0 or math_max_ret + 8) + 4;
                    local u192 = roleSkin == u154.enumId;
                    local u193 = roleIcon == u154.enumId;
                    local math_floor_ret = math.floor((v181 - 8) / 2);
                    local v194 = action(v178, "EquipSkin", u192 and "Remove Role Skin" or "Equip Role Skin", false, p150, function() -- Line: 585
                        -- upvalues: claim (ref), u192 (copy), u154 (copy)
                        claim("SetRoleSkin", u192 and -1 or u154.enumId);
                    end);
                    v194.Size = UDim2.fromOffset(math.min(200, math_floor_ret), math_max_ret);
                    v194.Position = UDim2.fromOffset(v179, v191);
                    local v195 = action(v178, "EquipFlag", u193 and "Show Country Flag" or "Equip Role Flag", false, p150, function() -- Line: 592
                        -- upvalues: claim (ref), u193 (copy), u154 (copy)
                        claim("SetRoleIcon", u193 and -1 or u154.enumId);
                    end);
                    v195.Size = UDim2.fromOffset(math.min(200, math_floor_ret), math_max_ret);
                    v195.Position = UDim2.fromOffset(v179 + v194.Size.X.Offset + 8, v191);
                end;

                v169 = v169 + (v177 + 8);
            else
                v172 = i;
            end;
        end;

        local v196 = toastRow(u148, v169, math_min_ret, p150);
        local Frame = Instance.new("Frame");
        Frame.Name = "End";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = u148;
        Frame.Position = UDim2.fromOffset(0, v196);
        Frame.Size = UDim2.fromOffset(1, 8);
    end;

    local function renderRoles(p197: table) -- Line: 606
        -- upvalues: u53 (copy), clear (copy), u43 (copy), stateLine (copy), u35 (ref), u44 (ref), renderRewardsView (copy), u36 (ref), RoleQuests (ref), card (copy), label (ref), Color3_new_ret (ref), Color3_fromRGB_ret2 (ref), FONT_MEDIUM (ref), itemIcon (ref), bar (ref), grouped (ref), action (copy), claim (copy), u45 (ref), u47 (ref), Color3_fromRGB_ret7 (ref), u46 (ref), roleFlagIcon (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), FONT (ref), toastRow (copy)
        local roles = u53.roles;
        clear(roles);
        u43.roles = nil;

        if stateLine(roles, p197) then
            return;
        end;

        local v198 = u35;

        if u44 then
            renderRewardsView(roles, v198, p197, u44);

            return;
        end;

        local math_min_ret = math.min(p197.width - 10, 760);
        local text = p197.text;
        local head = p197.head;
        local math_max_ret = math.max(44, p197.button);
        local math_max_ret2 = math.max(math_max_ret + 4, text * 3);
        local v199 = 0;
        local v200 = os.clock() - u36;
        local v201 = (tonumber(v198.resetIn) or 0) - v200;
        local math_floor_ret = math.floor(v201);
        local math_max_ret3 = math.max(0, math_floor_ret);
        local v202 = math_max_ret3 // 3600;
        local v203 = math_max_ret3 % 3600 // 60;
        local v204;

        if v202 > 0 then
            v204 = string.format("%dh %dm", v202, v203);
        else
            v204 = string.format("%dm", (math.max(1, v203)));
        end;

        local v205 = tonumber(v198.roleCount) or 0;
        local v206 = tonumber(v198.maxRoleQuests) or RoleQuests.MAX_QUESTS;
        local u207 = tonumber(v198.nextCost) or 0;
        local quest = v198.quest;
        local v208 = not (quest and p197.narrow) and 0 or text + 4;
        local v209;

        if quest then
            v209 = text * 2 + 8 + text + 14 + math_max_ret + v208;
        else
            v209 = text * 2 + 8;
        end;

        local v210 = head + 18 + 8 + text + 8 + v209 + 18;
        local v211, v212, v213, v214 = card(roles, "Quest", v199, math_min_ret, v210);
        local v215 = label(v211, "Title", not quest and "Role Quests" or tostring(quest.role) .. " Quest", Color3_new_ret, head + 2);
        v215.Position = UDim2.fromOffset(v212, v213);
        v215.Size = UDim2.fromOffset(v214, head + 6);
        local string_format_ret = string.format("%d / %d quests today · Resets in %s", v205, v206, v204);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Meta";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.TextSize = text - 1;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = v211;
        TextLabel.Position = UDim2.fromOffset(v212, v213 + head + 8);
        TextLabel.Size = UDim2.fromOffset(v214, text + 4);
        local v216 = v213 + head + 8 + text + 10;

        if quest then
            itemIcon(v211, tonumber(quest.icon) or 1486, math_max_ret2 - 8).Position = UDim2.fromOffset(v212, v216);
            local v217 = v212 + math_max_ret2 + 4;
            local v218 = v214 - math_max_ret2 - 4;
            local v219 = tostring(quest.text);
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = v219;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextSize = text;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v211;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.Position = UDim2.fromOffset(v217, v216);
            TextLabel2.Size = UDim2.fromOffset(v218, text * 2 + 8);
            local v220 = tonumber(quest.need) or 0;
            local v221 = tonumber(quest.req) or 1;
            local math_max_ret4 = math.max(1, v221);
            local math_max_ret5 = math.max(40, v218 - 130);
            local math_round_ret = math.round(text * 0.7);
            bar(v211, v217, v216 + text * 2 + 12, math_max_ret5, math.max(10, math_round_ret), v220 / math_max_ret4);
            local v222 = grouped(v220) .. " / " .. grouped(math_max_ret4);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Numbers";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = v222;
            TextLabel3.TextColor3 = Color3_fromRGB_ret2;
            TextLabel3.TextSize = text - 1;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = v211;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.Position = UDim2.fromOffset(v217 + v218 - 124, v216 + text * 2 + 6);
            TextLabel3.Size = UDim2.fromOffset(124, text + 6);
            local v223 = v216 + text * 2 + 8 + text + 14;
            local v224 = tonumber(quest.points) or 0;
            local string_format_ret2 = string.format("+%s XP", grouped(v224));

            if quest.today then
                string_format_ret2 = string_format_ret2 .. " (+25% RotD)";
            end;

            if quest.rotdToken then
                string_format_ret2 = string_format_ret2 .. " + 1 Growtoken";
            end;

            if math_max_ret4 <= v220 then
                local v225 = action(v211, "Complete", quest.submit and "Submit & Complete" or "Complete", true, p197, function() -- Line: 664
                    -- upvalues: claim (ref)
                    claim("Role");
                end);
                v225.Position = UDim2.fromOffset(v217, v223);
                u43.roles = v225;
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Pay";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = string_format_ret2;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v211;
                local UDim2_fromOffset = UDim2.fromOffset;

                if not p197.narrow then
                    v217 = v217 + v225.Size.X.Offset + 12;
                end;

                local v226;

                if p197.narrow then
                    v226 = v223 + math_max_ret + 4;
                else
                    v226 = v223 + math.round((math_max_ret - text) / 2);
                end;

                TextLabel4.Position = UDim2_fromOffset(v217, v226);
                TextLabel4.Size = UDim2.fromOffset(math.max(60, v218 - (p197.narrow and 0 or v225.Size.X.Offset + 12)), text + 6);
            else
                local v227 = os.clock() - u45 < 4;
                local v228 = action(v211, "CancelRole", v227 and "Confirm Cancel" or "Cancel", false, p197, function() -- Line: 673
                    -- upvalues: u45 (ref), claim (ref), u47 (ref)
                    if os.clock() - u45 < 4 then
                        u45 = 0;
                        claim("CancelRole");

                        return;
                    end;

                    u45 = os.clock();
                    u47("roles");
                end);
                v228.Position = UDim2.fromOffset(v217, v223);
                local v229 = v227 and "Tap again to cancel (next quest costs more)." or string.format("%s left · %s", grouped(math_max_ret4 - v220), string_format_ret2);
                local v230;

                if v227 then
                    v230 = Color3_fromRGB_ret7;
                else
                    v230 = Color3_fromRGB_ret2;
                end;

                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Left";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v229;
                TextLabel4.TextColor3 = v230;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v211;
                TextLabel4.TextWrapped = true;
                local UDim2_fromOffset = UDim2.fromOffset;

                if not p197.narrow then
                    v217 = v217 + v228.Size.X.Offset + 10;
                end;

                local v231;

                if p197.narrow then
                    v231 = v223 + math_max_ret + 4;
                else
                    v231 = v223 + math.round((math_max_ret - text * 2) / 2);
                end;

                TextLabel4.Position = UDim2_fromOffset(v217, v231);
                TextLabel4.Size = UDim2.fromOffset(math.max(60, v218 - (p197.narrow and 0 or v228.Size.X.Offset + 10)), text * 2 + 4);
            end;
        else
            local v232;

            if v206 <= v205 then
                v232 = "Daily limit reached (" .. v206 .. "). Come back after midnight UTC.";
            else
                v232 = u207 == 0 and "No Role Quest in progress. Pick a profession below to start for free!" or string.format("No Role Quest in progress. Next quest costs %s Gems.", grouped(u207));
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "None";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_MEDIUM;
            TextLabel2.Text = v232;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
            TextLabel2.TextSize = text;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v211;
            TextLabel2.TextWrapped = true;
            TextLabel2.TextTruncate = Enum.TextTruncate.None;
            TextLabel2.Position = UDim2.fromOffset(v212, v216);
            TextLabel2.Size = UDim2.fromOffset(v214, text * 2 + 8);
        end;

        local v233 = v199 + (v210 + 10);
        local v234 = typeof(v198.roles) ~= "table" and {} or v198.roles;

        for _, v in ipairs(v234) do
            local u235 = tostring(v.key);
            local v236 = tonumber(v.unclaimed) or 0;
            local v237 = tonumber(v.level) or 0;
            local v238 = v.mastered == true;
            local v239;

            if quest == nil then
                v239 = not v238 and v205 < v206;
            else
                v239 = false;
            end;

            local v240 = tonumber(v.bonusChance) or 0;
            local v241;

            if v238 then
                if v240 > 0 then
                    v241 = string.format("%s %.1f%% active", tostring(v.passiveName), v240);
                else
                    v241 = string.format("%s (claim rewards to activate)", (tostring(v.passiveName)));
                end;
            elseif v240 > 0 then
                v241 = string.format("%s %.1f%% · +%s pts/quest", tostring(v.passiveName), v240, grouped(tonumber(v.nextPoints) or 0));
            else
                v241 = string.format("%s (Lv 2) · +%s pts/quest", tostring(v.passiveName), grouped(tonumber(v.nextPoints) or 0));
            end;

            local v242 = v236 <= 0 and "Rewards" or string.format("Rewards (%d)", v236);
            local v243 = u46 == u235;
            local v244;

            if v243 then
                v244 = string.format("Pay %s", grouped(u207));
            else
                v244 = u207 == 0 and "Start" or string.format("Start (%s)", grouped(u207));
            end;

            local math_round_ret = math.round(#v242 * text * 0.62 + 28);
            local math_max_ret4 = math.max(108, math_round_ret);
            local v245;

            if v239 then
                local math_round_ret2 = math.round(#v244 * text * 0.62 + 28);
                v245 = math.max(112, math_round_ret2);
            else
                v245 = 0;
            end;

            local v246 = math_max_ret4 + (not v239 and 0 or v245 + 8);
            local v247 = p197.narrow and 2 or 1;
            local v248;

            if p197.narrow then
                v248 = math_max_ret + 10;
            else
                v248 = math.max(text + 16, math_max_ret - text * v247);
            end;

            local v249 = text * v247 + 18 + 8 + text + 12 + v248 + 22;
            local v250, v251, v252, v253 = card(roles, "Role_" .. u235, v233, math_min_ret, v249);
            roleFlagIcon(v250, tostring(v.flagImage or "gui_rol_1.png"), 36).Position = UDim2.fromOffset(v251, v252 + 2);
            local v254 = v251 + 36 + 10;
            local v255;

            if p197.narrow then
                v255 = v253 - 36 - 10;
            else
                v255 = v253 - 36 - 10 - v246 - 12;
            end;

            local string_format_ret2 = string.format("%s, Level %d", tostring(v.name), v237);

            if v238 then
                string_format_ret2 = tostring(v.name) .. ", Mastered";
            end;

            if v.today == true then
                string_format_ret2 = string_format_ret2 .. " (Role of the Day)";
            end;

            local v256;

            if v.today then
                v256 = Color3_fromRGB_ret;
            else
                v256 = Color3_new_ret;
            end;

            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Name";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI or FONT;
            TextLabel2.Text = string_format_ret2;
            TextLabel2.TextColor3 = v256;
            TextLabel2.TextSize = text + 1;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 4;
            TextLabel2.Parent = v250;
            TextLabel2.Position = UDim2.fromOffset(v254, v252);
            TextLabel2.Size = UDim2.fromOffset(math.max(60, v255), text * v247 + 4);

            if v247 > 1 then
                TextLabel2.TextWrapped = true;
                TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
            end;

            local v257 = v252 + text * v247 + 4;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Sub";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = v241;
            TextLabel3.TextColor3 = Color3_fromRGB_ret2;
            TextLabel3.TextSize = text - 1;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 4;
            TextLabel3.Parent = v250;
            TextLabel3.Position = UDim2.fromOffset(v254, v257);
            TextLabel3.Size = UDim2.fromOffset(math.max(60, v255), text + 4);
            local v258 = v257 + text + 6;

            if v238 then
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Mastered";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = "Max Level Reached";
                TextLabel4.TextColor3 = Color3_new_ret;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v250;
                TextLabel4.Position = UDim2.fromOffset(v254, v258);
                TextLabel4.Size = UDim2.fromOffset(math.max(60, v255), text + 4);
            else
                local v259 = tonumber(v.xp) or 0;
                local v260 = tonumber(v.need) or 1;
                local math_max_ret5 = math.max(1, v260);
                local math_round_ret2 = math.round(v255 * 0.48);
                local math_min_ret2 = math.min(130, math_round_ret2);
                local math_max_ret6 = math.max(40, v255 - math_min_ret2 - 8);
                local math_round_ret3 = math.round(text * 0.7);
                bar(v250, v254, v258 + 4, math_max_ret6, math.max(10, math_round_ret3), v259 / math_max_ret5);
                local v261 = grouped(v259) .. " / " .. grouped(math_max_ret5);
                local TextLabel4 = Instance.new("TextLabel");
                TextLabel4.Name = "Xp";
                TextLabel4.BackgroundTransparency = 1;
                TextLabel4.FontFace = FONT_MEDIUM;
                TextLabel4.Text = v261;
                TextLabel4.TextColor3 = Color3_fromRGB_ret2;
                TextLabel4.TextSize = text - 1;
                TextLabel4.TextStrokeTransparency = 1;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel4.ZIndex = 4;
                TextLabel4.Parent = v250;
                TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel4.Position = UDim2.fromOffset(v254 + v255 - math_min_ret2, v258 - 1);
                TextLabel4.Size = UDim2.fromOffset(math_min_ret2, text + 4);
            end;

            local v262;

            if p197.narrow then
                v262 = v258 + text + 10;
            else
                v262 = v252 + math.round((v249 - 34 - math_max_ret) / 2);
            end;

            if not p197.narrow then
                v251 = v251 + v253 - v246;
            end;

            local v263 = action(v250, "Rewards_" .. u235, v242, v236 > 0, p197, function() -- Line: 776
                -- upvalues: u44 (ref), u235 (copy), u46 (ref), roles (copy), u47 (ref)
                u44 = u235;
                u46 = nil;
                roles.CanvasPosition = Vector2.zero;
                u47("roles");
            end);
            v263.Size = UDim2.fromOffset(math.round(math_max_ret4), math_max_ret);
            v263.Position = UDim2.fromOffset(v251, v262);
            u43.roles = u43.roles or v263;

            if v239 then
                local v264 = action(v250, "Start_" .. u235, v244, v243, p197, function() -- Line: 787
                    -- upvalues: u207 (copy), u46 (ref), u235 (copy), u47 (ref), claim (ref)
                    if u207 > 0 and u46 ~= u235 then
                        u46 = u235;
                        u47("roles");

                        return;
                    end;

                    u46 = nil;
                    claim("StartRole", u235);
                end);
                v264.Size = UDim2.fromOffset(math.round(v245), math_max_ret);
                v264.Position = UDim2.fromOffset(v251 + v263.Size.X.Offset + 8, v262);
                u43.roles = v264;
            end;

            v233 = v233 + (v249 + 8);
        end;

        local v265 = toastRow(roles, v233, math_min_ret, p197);
        local Frame = Instance.new("Frame");
        Frame.Name = "End";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = roles;
        Frame.Position = UDim2.fromOffset(0, v265);
        Frame.Size = UDim2.fromOffset(1, 8);
    end;

    u47 = function(p266: string) -- Line: 810
        -- upvalues: u42 (copy), u53 (copy), renderGoals (copy), renderRoles (copy)
        local v267 = u42[p266];

        if not v267 then
            return;
        end;

        local u268 = u53[p266];
        local CanvasPosition = u268.CanvasPosition;

        if p266 == "goals" then
            renderGoals(v267);
        else
            renderRoles(v267);
        end;

        u268.CanvasPosition = CanvasPosition;
        task.defer(function() -- Line: 817
            -- upvalues: u268 (copy), CanvasPosition (copy)
            u268.CanvasPosition = CanvasPosition;
        end);
    end;

    local function waiting(p269: string) -- Line: 820
        -- upvalues: u33 (copy)
        local Attribute = u33:GetAttribute(p269);

        return typeof(Attribute) ~= "number" and 0 or math.max(0, Attribute);
    end;

    local function page(u270: string, u271: string) -- Line: 825
        -- upvalues: u42 (copy), u47 (ref), u37 (ref), request (copy), u33 (copy), u43 (copy)
        return {
            Layout = function(p272: table) -- Line: 827, Name: Layout
                -- upvalues: u42 (ref), u270 (copy), u47 (ref)
                u42[u270] = p272;
                u47(u270);
            end,

            Render = function() -- Line: 831, Name: Render
                -- upvalues: u47 (ref), u270 (copy)
                u47(u270);
            end,

            Show = function() -- Line: 832, Name: Show
                -- upvalues: u37 (ref), request (ref), u47 (ref), u270 (copy)
                if os.clock() - u37 > 2 then
                    request();
                end;

                u47(u270);
            end,

            Refresh = function() -- Line: 836, Name: Refresh
                -- upvalues: request (ref)
                request();
            end,

            Waiting = function() -- Line: 837, Name: Waiting
                -- upvalues: u271 (copy), u33 (ref)
                local Attribute = u33:GetAttribute(u271);

                return typeof(Attribute) ~= "number" and 0 or math.max(0, Attribute);
            end,

            Focus = function() -- Line: 838, Name: Focus
                -- upvalues: u43 (ref), u270 (copy)
                return u43[u270];
            end
        };
    end;

    task.spawn(function() -- Line: 843
        -- upvalues: ReplicatedStorage (ref), u41 (ref), u39 (ref), u46 (ref), u45 (ref), u35 (ref), u36 (ref), u38 (ref), u47 (ref), u34 (copy), u40 (ref)
        local QuestBoard = ReplicatedStorage:WaitForChild("Events"):WaitForChild("QuestBoard", 60);

        if not (QuestBoard and QuestBoard:IsA("RemoteEvent")) then
            return;
        end;

        u41 = QuestBoard;
        QuestBoard.OnClientEvent:Connect(function(p273: string, p274: any) -- Line: 848
            -- upvalues: u39 (ref), u46 (ref), u45 (ref), u35 (ref), u36 (ref), u38 (ref), u47 (ref), u34 (ref), u40 (ref)
            if p273 ~= "State" then
                if p273 == "Open" and (p274 == "goals" or p274 == "roles") then
                    u34.open(p274);

                    return;
                end;

                if p273 == "Toast" and (typeof(p274) == "table" and typeof(p274.message) == "string") then
                    u40 = {
                        ok = p274.ok == true,
                        message = p274.message,
                        at = os.clock()
                    };
                    u47("goals");
                    u47("roles");
                    task.delay(4.1, function() -- Line: 869
                        -- upvalues: u34 (ref), u47 (ref)
                        if u34.shown("goals") then
                            u47("goals");
                        end;

                        if u34.shown("roles") then
                            u47("roles");
                        end;
                    end);
                end;

                return;
            end;

            u39 = false;
            u46 = nil;
            u45 = 0;

            if typeof(p274) == "table" then
                u35 = p274;
                u36 = os.clock();
                u38 = false;
            else
                u38 = u35 == nil;
            end;

            u47("goals");
            u47("roles");
            u34.changed();
        end);
    end);
    local u275 = false;
    u33:GetAttributeChangedSignal("Quests"):Connect(function() -- Line: 879
        -- upvalues: u275 (ref), u34 (copy), request (copy)
        if u275 or not (u34.shown("goals") or u34.shown("roles")) then
            return;
        end;

        u275 = true;
        task.delay(1, function() -- Line: 882
            -- upvalues: u275 (ref), request (ref)
            u275 = false;
            request();
        end);
    end);

    for _, v in ipairs({ "GoalsWaiting", "RoleQuestWaiting" }) do
        u33:GetAttributeChangedSignal(v):Connect(function() -- Line: 888
            -- upvalues: u34 (copy)
            u34.changed();
        end);
    end;

    return page("goals", "GoalsWaiting"), page("roles", "RoleQuestWaiting");
end;

return v1;