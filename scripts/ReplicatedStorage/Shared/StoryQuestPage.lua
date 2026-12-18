-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ClientSettings = require(script_Parent.ClientSettings);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local BubbleSkins = require(script_Parent.BubbleSkins);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local StoryQuests = require(script_Parent.StoryQuests);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(132, 176, 194);
local Color3_fromRGB_ret3 = Color3.fromRGB(232, 244, 250);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 214, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(78, 150, 180);
local Color3_fromRGB_ret7 = Color3.fromRGB(36, 104, 132);
local Color3_fromRGB_ret8 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret9 = Color3.fromRGB(96, 176, 206);
local Color3_fromRGB_ret10 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 168, 156);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret12 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret13 = Color3.fromRGB(150, 210, 240);

local function blank(p2: userdata, p3: string) -- Line: 69
    local Frame = Instance.new("Frame");
    Frame.Name = p3;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p2;

    return Frame;
end;

local function label(p4: userdata, p5: string, p6: string, p7, p8: number, p9: boolean?, p10: userdata?, p11: boolean?) -- Line: 79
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
    TextLabel.ZIndex = 5;
    TextLabel.Parent = p4;

    if not (p9 or p11) then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function heading(p12: userdata, p13: string, p14: string, p15, p16: number, p17: number, p18: number, p19: userdata?, p20: boolean?) -- Line: 98
    -- upvalues: label (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p13;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p12;
    Frame.LayoutOrder = p18;
    Frame.Size = UDim2.new(1, 0, 0, p17);
    local v21 = label(Frame, "Text", p14, p15, p16, false, p19, p20);
    v21.Size = UDim2.fromScale(1, 1);

    return v21;
end;

local function paragraph(p22: userdata, p23: string, p24: string, p25, p26: number, p27: number) -- Line: 109
    -- upvalues: FONT_MEDIUM (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p23;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.Text = p24;
    TextLabel.TextColor3 = p25;
    TextLabel.TextSize = p26;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = p22;
    TextLabel.TextWrapped = true;
    TextLabel.TextTruncate = Enum.TextTruncate.None;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.Size = UDim2.new(1, 0, 0, 0);
    TextLabel.LayoutOrder = p27;

    return TextLabel;
end;

local function itemIcon(p28: userdata, p29: number, p30: number, p31: boolean?) -- Line: 120
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p28;
    Frame.Size = UDim2.fromOffset(p30, p30);
    local v32 = ItemAtlas[p29];

    if v32 then
        ItemIcon.Draw(Frame, v32, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 5;

            if p31 and descendant:IsA("ImageLabel") then
                descendant.ImageTransparency = 0.45;
            end;
        end;
    end;

    return Frame;
end;

local function bubbleName(p33: string) -- Line: 135
    -- upvalues: BubbleSkins (copy)
    for _, v in ipairs(BubbleSkins.LIST) do
        if v.id == p33 then
            return v.name;
        end;
    end;

    return p33;
end;

local function itemName(p34: number) -- Line: 142
    -- upvalues: ItemAtlas (copy), GrowtopiaText (copy)
    local v35 = ItemAtlas[p34];

    return not v35 and "Item" or GrowtopiaText.Strip(v35.name);
end;

local function diamond(p36: userdata, p37: number, p38) -- Line: 148
    local Frame = Instance.new("Frame");
    Frame.Name = "Diamond";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = p36;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p38;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Rotation = 45;
    Frame.Size = UDim2.fromOffset(p37, p37);
    Frame.ZIndex = 6;

    return Frame;
end;

local function list(p39: userdata, p40: number, p41: boolean?) -- Line: 159
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p40);

    if p41 then
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    end;

    UIListLayout.Parent = p39;

    return UIListLayout;
end;

local function pad(p42: userdata, p43: number, p44: number, p45: number, p46: number) -- Line: 168
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, p43);
    UIPadding.PaddingTop = UDim.new(0, p44);
    UIPadding.PaddingRight = UDim.new(0, p45);
    UIPadding.PaddingBottom = UDim.new(0, p46);
    UIPadding.Parent = p42;
end;

local function scroller(p47: userdata, p48: string, p49: boolean?) -- Line: 177
    -- upvalues: Color3_fromRGB_ret9 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p48;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = p49 and 4 or 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret9;
    local v50;

    if p49 then
        v50 = Enum.ScrollingDirection.X;
    else
        v50 = Enum.ScrollingDirection.Y;
    end;

    ScrollingFrame.ScrollingDirection = v50;
    local v51;

    if p49 then
        v51 = Enum.AutomaticSize.X;
    else
        v51 = Enum.AutomaticSize.Y;
    end;

    ScrollingFrame.AutomaticCanvasSize = v51;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = p47;

    return ScrollingFrame;
end;

local function chapterState(p52: table, p53: number) -- Line: 192
    if p52.done == true then
        return "done";
    end;

    local v54 = tonumber(p52.chapter) or 1;

    return p53 < v54 and "done" or (v54 < p53 and "locked" or (p52.stage == "task" and "task" or "talk"));
end;

function v1.mount(p55: userdata, p56: userdata, u57: table) -- Line: 200
    -- upvalues: scroller (copy), StoryQuests (copy), ClientSettings (copy), GameAudio (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), GameConsole (copy), ACCENT (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), itemIcon (copy), AssetImages (copy), InventoryChrome (copy), BubbleSkins (copy), FONT_BODY (copy), Color3_fromRGB_ret10 (copy), pad (copy), heading (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret13 (copy), paragraph (copy), ItemAtlas (copy), GrowtopiaText (copy), Color3_fromRGB_ret11 (copy), ReplicatedStorage (copy)
    local u58 = nil;
    local u59 = (-1 / 0);
    local u60 = false;
    local u61 = {
        width = 520,
        height = 300,
        text = 15,
        head = 18,
        button = 44,
        narrow = false
    };
    local u62 = nil;
    local u63 = nil;
    local u64 = nil;
    local u65 = nil;
    local u66 = scroller(p55, "Questlines");
    local u67 = scroller(p55, "QuestlineChips", true);
    local u68 = scroller(p55, "Chapters", true);
    local u69 = scroller(p55, "Chapter");

    local function lineOf(p70: table) -- Line: 215
        -- upvalues: StoryQuests (ref)
        if typeof(p70.key) == "string" then
            return StoryQuests.Get(p70.key);
        end;

        return nil;
    end;

    local function currentPick() -- Line: 221
        -- upvalues: u58 (ref), StoryQuests (ref), ClientSettings (ref)
        if not u58 then
            return nil;
        end;

        local v71 = StoryQuests.Tracked(u58, ClientSettings.Get("st"));
        local v72;

        if v71 then
            if typeof(v71.key) == "string" then
                v72 = StoryQuests.Get(v71.key);
            else
                v72 = nil;
            end;
        else
            v72 = v71;
        end;

        if v71 and v72 then
            return {
                quest = v72.key,
                chapter = tonumber(v71.chapter) or 1
            };
        end;

        for _, v in ipairs(u58) do
            local v73;

            if typeof(v.key) == "string" then
                v73 = StoryQuests.Get(v.key);
            else
                v73 = nil;
            end;

            if v73 and not v.done then
                return {
                    quest = v73.key,
                    chapter = tonumber(v.chapter) or 1
                };
            end;
        end;

        for _, v in ipairs(u58) do
            local v74;

            if typeof(v.key) == "string" then
                v74 = StoryQuests.Get(v.key);
            else
                v74 = nil;
            end;

            if v74 then
                return {
                    quest = v74.key,
                    chapter = #v74.chapters
                };
            end;
        end;

        return nil;
    end;

    local function questFor(p75: string) -- Line: 237
        -- upvalues: u58 (ref)
        for _, v in ipairs(u58 or {}) do
            if v.key == p75 then
                return v;
            end;
        end;

        return nil;
    end;

    local function request() -- Line: 244
        -- upvalues: u63 (ref), u59 (ref), u58 (ref), u60 (ref), u65 (ref)
        local v76 = u63;

        if not v76 then
            return;
        end;

        u59 = os.clock();

        if not u58 then
            task.delay(8, function() -- Line: 249
                -- upvalues: u58 (ref), u59 (ref), u60 (ref), u65 (ref)
                if not u58 and os.clock() - u59 >= 7.9 then
                    u60 = true;
                    u65();
                end;
            end);
        end;

        v76:FireServer("State");
    end;

    local function pick(p77: string, p78: number) -- Line: 259
        -- upvalues: u62 (ref), GameAudio (ref), u65 (ref)
        u62 = {
            quest = p77,
            chapter = p78
        };
        GameAudio.Play("InventorySelect");
        u65();
    end;

    local function clear() -- Line: 265
        -- upvalues: u66 (copy), u67 (copy), u68 (copy), u69 (copy), u64 (ref)
        for _, v in ipairs({
            u66,
            u67,
            u68,
            u69
        }) do
            for _, child in ipairs(v:GetChildren()) do
                child:Destroy();
            end;
        end;

        u64 = nil;
    end;

    local function chapterRow(p79: userdata, u80: any, p81: table, u82: number, p83: number, p84: number) -- Line: 273
        -- upvalues: u62 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret5 (ref), GameConsole (ref), ACCENT (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret2 (ref), Color3_new_ret (ref), u61 (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), GameAudio (ref), u65 (ref), u64 (ref)
        local v85 = u80.chapters[u82];
        local u86;

        if p81.done == true then
            u86 = "done";
        else
            local v87 = tonumber(p81.chapter) or 1;
            u86 = u82 < v87 and "done" or (v87 < u82 and "locked" or (p81.stage == "task" and "task" or "talk"));
        end;

        local v88;

        if u62 == nil or u62.quest ~= u80.key then
            v88 = false;
        else
            v88 = u62.chapter == u82;
        end;

        local v89;

        if v88 then
            v89 = Color3_fromRGB_ret6;
        elseif u86 == "locked" then
            v89 = Color3_fromRGB_ret7;
        else
            v89 = Color3_fromRGB_ret5;
        end;

        local v90 = GameConsole.Box("ImageButton", p79, "Chapter" .. u82, v89, 0);
        v90.LayoutOrder = p83;
        v90.Size = UDim2.new(1, -6, 0, p84);
        v90.Selectable = u86 ~= "locked";
        v90.ZIndex = 4;
        local ChatFill = v90:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;
        end;

        if u86 ~= "locked" then
            GameConsole.Pressable(v90);
        end;

        if u86 == "talk" or u86 == "task" then
            local Frame = Instance.new("Frame");
            Frame.Name = "Current";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 4;
            Frame.Parent = v90;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = ACCENT;
            Frame.Position = UDim2.fromOffset(7, 8);
            Frame.Size = UDim2.fromOffset(3, p84 - 18);
            Frame.ZIndex = 6;
        end;

        local math_max_ret = math.max(20, p84 - 22);
        local Frame = Instance.new("Frame");
        Frame.Name = "Number";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = v90;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame.Position = UDim2.fromOffset(15, math.floor((p84 - math_max_ret) / 2) - 1);
        Frame.Size = UDim2.fromOffset(math_max_ret, math_max_ret);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame;
        local v91 = tostring(u82);
        local v92;

        if u86 == "done" then
            v92 = Color3_fromRGB_ret9;
        elseif u86 == "locked" then
            v92 = Color3_fromRGB_ret2;
        else
            v92 = Color3_new_ret;
        end;

        local math_max_ret2 = math.max(12, u61.text - 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = v91;
        TextLabel.TextColor3 = v92;
        TextLabel.TextSize = math_max_ret2;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = Frame;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.ZIndex = 6;
        local v93 = math_max_ret + 15 + 8;
        local v94;

        if u86 == "done" then
            v94 = "Completed";
        elseif p81.away then
            v94 = "Back next " .. (u80.seasonName or "season");
        elseif p81.locked then
            v94 = tostring(p81.locked);
        elseif u86 == "talk" then
            v94 = "Talk to " .. u80.npc.name;
        else
            v94 = u86 ~= "task" and "Locked" or string.format("In progress · %d/%d", tonumber(p81.p) or 0, tonumber(p81.need) or 1);
        end;

        local v95;

        if u86 == "locked" then
            v95 = "Chapter " .. u82;
        else
            v95 = v85.title;
        end;

        local v96;

        if u86 == "locked" then
            v96 = Color3_fromRGB_ret2;
        elseif v88 then
            v96 = Color3_new_ret;
        else
            v96 = Color3_fromRGB_ret3;
        end;

        local math_max_ret3 = math.max(12, u61.text - 1);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Title";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = v95;
        TextLabel2.TextColor3 = v96;
        TextLabel2.TextSize = math_max_ret3;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 5;
        TextLabel2.Parent = v90;

        if p84 >= 46 then
            local math_floor_ret = math.floor((p84 - 16) / 2);
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel2.Position = UDim2.fromOffset(v93, 6);
            TextLabel2.Size = UDim2.new(1, -v93 - 12, 0, math_floor_ret);
            local v97;

            if u86 == "talk" or u86 == "task" then
                v97 = Color3_fromRGB_ret4;
            elseif u86 == "locked" then
                v97 = Color3_fromRGB_ret2;
            else
                v97 = Color3_fromRGB_ret;
            end;

            local math_max_ret4 = math.max(10, u61.text - 4);
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Note";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_MEDIUM;
            TextLabel3.Text = v94;
            TextLabel3.TextColor3 = v97;
            TextLabel3.TextSize = math_max_ret4;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 5;
            TextLabel3.Parent = v90;
            TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel3.Position = UDim2.fromOffset(v93, math_floor_ret + 8);
            TextLabel3.Size = UDim2.new(1, -v93 - 12, 0, math_floor_ret);
        else
            TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel2.Position = UDim2.fromOffset(v93, -2);
            TextLabel2.Size = UDim2.new(1, -v93 - 12, 1, 0);
        end;

        v90.Activated:Connect(function() -- Line: 335
            -- upvalues: u86 (copy), u80 (copy), u82 (copy), u62 (ref), GameAudio (ref), u65 (ref)
            if u86 == "locked" then
                return;
            end;

            u62 = {
                quest = u80.key,
                chapter = u82
            };
            GameAudio.Play("InventorySelect");
            u65();
        end);

        if v88 and not u64 then
            u64 = v90;
        end;

        return v90;
    end;

    local function questCard(p98: userdata, p99: any, p100: table, p101: number) -- Line: 344
        -- upvalues: u61 (ref), GameConsole (ref), Color3_fromRGB_ret8 (ref), itemIcon (ref), Color3_new_ret (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref)
        local v102 = #p99.chapters;
        local v103;

        if p100.done then
            v103 = v102;
        else
            local v104 = (tonumber(p100.chapter) or 1) - 1;
            v103 = math.max(0, v104);
        end;

        local math_max_ret = math.max(26, u61.text * 2);
        local v105 = GameConsole.Box("ImageLabel", p98, "Questline_" .. p99.key, Color3_fromRGB_ret8, 0);
        v105.LayoutOrder = p101;
        v105.Size = UDim2.new(1, -6, 0, math_max_ret + 18 + 8 + 6 + 16);
        v105.ZIndex = 4;
        local ChatFill = v105:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;
        end;

        itemIcon(v105, p99.icon, math_max_ret).Position = UDim2.fromOffset(16, 15);
        local v106 = math_max_ret + 16 + 8;
        local title = p99.title;
        local text = u61.text;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Title";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = title;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = v105;
        TextLabel.Position = UDim2.fromOffset(v106, 14);
        TextLabel.Size = UDim2.new(1, -v106 - 14, 0, math.floor(math_max_ret / 2) + 2);
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        local v107;

        if p100.done and typeof(p100.legend) == "table" then
            v107 = tostring(p100.legend.label or "Quest") .. " under way";
        elseif p100.done then
            v107 = "Completed";
        elseif p100.away then
            v107 = p99.npc.name .. " · back next " .. (p99.seasonName or "season");
        elseif p100.locked then
            v107 = p99.npc.name .. " · " .. tostring(p100.locked);
        else
            v107 = p99.npc.name .. " · " .. p99.npc.world;
        end;

        local v108;

        if p100.done then
            v108 = Color3_fromRGB_ret9;
        else
            v108 = Color3_fromRGB_ret;
        end;

        local math_max_ret2 = math.max(10, u61.text - 4);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Where";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM;
        TextLabel2.Text = v107;
        TextLabel2.TextColor3 = v108;
        TextLabel2.TextSize = math_max_ret2;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 5;
        TextLabel2.Parent = v105;
        TextLabel2.Position = UDim2.fromOffset(v106, math.floor(math_max_ret / 2) + 16 + 2);
        TextLabel2.Size = UDim2.new(1, -v106 - 14, 0, (math.floor(math_max_ret / 2)));
        TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
        local v109 = math_max_ret + 15 + 8;
        local string_format_ret = string.format("%d/%d", v103, v102);
        local math_max_ret3 = math.max(10, u61.text - 4);
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Count";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.FontFace = FONT_MEDIUM;
        TextLabel3.Text = string_format_ret;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextSize = math_max_ret3;
        TextLabel3.TextStrokeTransparency = 1;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel3.ZIndex = 5;
        TextLabel3.Parent = v105;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel3.AnchorPoint = Vector2.new(1, 0);
        TextLabel3.Position = UDim2.new(1, -14, 0, v109 - 4);
        TextLabel3.Size = UDim2.fromOffset(40, 14);
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = v105;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3.fromRGB(10, 40, 54);
        Frame.Position = UDim2.fromOffset(16, v109 + 1);
        Frame.Size = UDim2.new(1, -76, 0, 6);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Fill";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 4;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret9;
        local UDim2_fromScale = UDim2.fromScale;
        local v110 = v103 / math.max(1, v102);
        Frame2.Size = UDim2_fromScale(math.clamp(v110, 0, 1), 1);
        Frame2.ZIndex = 5;
    end;

    local function questlineChip(p111: userdata, u112: any, u113: table, p114: number, p115: number) -- Line: 392
        -- upvalues: u62 (ref), GameConsole (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), u61 (ref), itemIcon (ref), FONT_SEMI (ref), ACCENT (ref), GameAudio (ref), u65 (ref)
        local v116;

        if u62 == nil then
            v116 = false;
        else
            v116 = u62.quest == u112.key;
        end;

        local v117;

        if v116 then
            v117 = Color3_fromRGB_ret6;
        else
            v117 = Color3_fromRGB_ret5;
        end;

        local v118, v119 = GameConsole.PixelButton(p111, "Line_" .. u112.key, v117);
        v118.LayoutOrder = p114;
        v118.Selectable = true;
        v118.ZIndex = 4;
        local v120 = p115 - 16;
        local math_max_ret = math.max(12, u61.text - 1);
        local v121 = math.round(#u112.title * math_max_ret * 0.56) + v120 + 34;
        v118.Size = UDim2.fromOffset(v121, p115);
        itemIcon(v118, u112.icon, v120).Position = UDim2.fromOffset(10, 7);
        v119.ZIndex = 6;
        v119.FontFace = FONT_SEMI;
        v119.TextSize = math_max_ret;
        v119.Text = u112.title;
        v119.TextXAlignment = Enum.TextXAlignment.Left;
        v119.Position = UDim2.fromOffset(v120 + 16, v119.Position.Y.Offset);
        v119.Size = UDim2.new(1, -(v120 + 24), v119.Size.Y.Scale, v119.Size.Y.Offset);

        if not (u113.done or (u113.away or u113.locked)) then
            local Frame = Instance.new("Frame");
            Frame.Name = "Current";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 4;
            Frame.Parent = v118;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = ACCENT;
            Frame.Position = UDim2.new(0, 8, 1, -8);
            Frame.Size = UDim2.new(1, -18, 0, 3);
            Frame.ZIndex = 6;
        end;

        v118.Activated:Connect(function() -- Line: 419
            -- upvalues: u112 (copy), u113 (copy), u62 (ref), GameAudio (ref), u65 (ref)
            local key = u112.key;
            local v122;

            if u113.done then
                v122 = #u112.chapters;
            else
                local v123 = tonumber(u113.chapter) or 1;
                v122 = math.clamp(v123, 1, #u112.chapters);
            end;

            u62 = {
                quest = key,
                chapter = v122
            };
            GameAudio.Play("InventorySelect");
            u65();
        end);
    end;

    local function chapterChip(p124: userdata, u125: any, p126: table, u127: number, p128: number) -- Line: 425
        -- upvalues: u62 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret5 (ref), GameConsole (ref), FONT_SEMI (ref), u61 (ref), ACCENT (ref), GameAudio (ref), u65 (ref)
        local u129;

        if p126.done == true then
            u129 = "done";
        else
            local v130 = tonumber(p126.chapter) or 1;
            u129 = u127 < v130 and "done" or (v130 < u127 and "locked" or (p126.stage == "task" and "task" or "talk"));
        end;

        local v131;

        if u62 == nil or u62.quest ~= u125.key then
            v131 = false;
        else
            v131 = u62.chapter == u127;
        end;

        local v132;

        if v131 then
            v132 = Color3_fromRGB_ret6;
        elseif u129 == "locked" then
            v132 = Color3_fromRGB_ret7;
        else
            v132 = Color3_fromRGB_ret5;
        end;

        local v133, v134 = GameConsole.PixelButton(p124, "Chip" .. u127, v132);
        v133.LayoutOrder = p128;
        v133.Size = UDim2.fromOffset(52, 36);
        v133.Selectable = u129 ~= "locked";
        v133.ZIndex = 4;
        v134.ZIndex = 6;
        v134.FontFace = FONT_SEMI;
        v134.TextSize = u61.text;
        v134.Text = tostring(u127);

        if u129 == "talk" or u129 == "task" then
            local Frame = Instance.new("Frame");
            Frame.Name = "Current";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 4;
            Frame.Parent = v133;
            Frame.BackgroundTransparency = 0;
            Frame.BackgroundColor3 = ACCENT;
            Frame.Position = UDim2.new(0, 8, 1, -8);
            Frame.Size = UDim2.new(1, -18, 0, 3);
            Frame.ZIndex = 6;
        end;

        v133.Activated:Connect(function() -- Line: 446
            -- upvalues: u129 (copy), u125 (copy), u127 (copy), u62 (ref), GameAudio (ref), u65 (ref)
            if u129 == "locked" then
                return;
            end;

            u62 = {
                quest = u125.key,
                chapter = u127
            };
            GameAudio.Play("InventorySelect");
            u65();
        end);
    end;

    local function stateChip(p135: userdata, p136: string, p137, p138, p139: number) -- Line: 452
        -- upvalues: u61 (ref), AssetImages (ref), FONT_SEMI (ref), FONT (ref)
        local Frame = Instance.new("Frame");
        Frame.Name = "StateRow";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = p135;
        Frame.LayoutOrder = p139;
        Frame.Size = UDim2.new(1, 0, 0, u61.text + 12);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "State";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageLabel.ImageColor3 = p137;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageLabel.Size = UDim2.fromOffset(math.round(#p136 * (u61.text - 2) * 0.62 + 26), u61.text + 12);
        ImageLabel.ZIndex = 5;
        ImageLabel.Parent = Frame;
        local math_max_ret = math.max(11, u61.text - 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = p136;
        TextLabel.TextColor3 = p138;
        TextLabel.TextSize = math_max_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = ImageLabel;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Position = UDim2.fromOffset(-1, -2);
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.ZIndex = 6;
    end;

    local function rewardTile(p140: userdata, p141: number, p142: string?, p143: boolean, p144: number, p145: number) -- Line: 474
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret5 (ref), itemIcon (ref), InventoryChrome (ref), FONT (ref), Color3_fromRGB_ret (ref), Color3_new_ret (ref)
        local v146 = GameConsole.Box("ImageLabel", p140, "Reward", Color3_fromRGB_ret5, 0);
        v146.LayoutOrder = p144;
        v146.Size = UDim2.fromOffset(p145, p145);
        v146.ZIndex = 4;

        if p143 then
            v146.ImageTransparency = 0.4;
        end;

        local ChatFill = v146:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;

            if p143 then
                ChatFill.BackgroundTransparency = 0.4;
            end;
        end;

        itemIcon(v146, p141, p145 - 24, p143).Position = UDim2.fromOffset(10, 9);

        if p142 then
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Amount";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = InventoryChrome.COUNT_FONT or FONT;
            TextLabel.Text = p142;
            local v147;

            if p143 then
                v147 = Color3_fromRGB_ret;
            else
                v147 = Color3_new_ret;
            end;

            TextLabel.TextColor3 = v147;
            local math_round_ret = math.round(p145 * 0.24);
            TextLabel.TextSize = math.max(11, math_round_ret);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
            TextLabel.AnchorPoint = Vector2.new(1, 1);
            TextLabel.Position = UDim2.new(1, -10, 1, -9);
            TextLabel.Size = UDim2.new(1, -14, 0, TextLabel.TextSize + 2);
            TextLabel.ZIndex = 7;
            TextLabel.Parent = v146;
            InventoryChrome.Shadow(TextLabel);
        end;
    end;

    local function bubbleTile(p148: userdata, p149: string, p150: boolean, p151: number, p152: number) -- Line: 508
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret5 (ref), BubbleSkins (ref), FONT_BODY (ref)
        local v153 = p152 * 2 + 6;
        local v154 = GameConsole.Box("ImageLabel", p148, "RewardBubble", Color3_fromRGB_ret5, 0);
        v154.LayoutOrder = p151;
        v154.Size = UDim2.fromOffset(v153, p152);
        v154.ZIndex = 4;

        if p150 then
            v154.ImageTransparency = 0.4;
        end;

        local ChatFill = v154:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;

            if p150 then
                ChatFill.BackgroundTransparency = 0.4;
            end;
        end;

        local v155 = BubbleSkins.Pad(p149);
        local Frame = Instance.new("Frame");
        Frame.Name = "Bubble";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = v154;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromOffset(100 + v155 * 2, 40 + v155 * 2);
        Frame.ZIndex = 5;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = math.min((v153 - 10) / (100 + v155 * 2), (p152 - 8) / (40 + v155 * 2));
        UIScale.Parent = Frame;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Box";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 4;
        Frame2.Parent = Frame;
        Frame2.Position = UDim2.fromOffset(v155, v155);
        Frame2.Size = UDim2.fromOffset(100, 40);
        Frame2.ZIndex = 5;
        local v156 = BubbleSkins.Build(p149, Frame2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Sample";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.FontFace = FONT_BODY;
        TextLabel.TextSize = 20;
        TextLabel.Text = "Hi!";
        TextLabel.TextColor3 = v156.text.color;
        TextLabel.TextStrokeColor3 = v156.text.stroke;
        TextLabel.TextStrokeTransparency = v156.text.strokeTransparency;
        TextLabel.Parent = v156.textHost;

        for _, descendant in ipairs(Frame2:GetDescendants()) do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = descendant.ZIndex + 5;

                if p150 then
                    if descendant:IsA("ImageLabel") then
                        descendant.ImageTransparency = math.max(descendant.ImageTransparency, 0.4);
                    end;

                    if descendant:IsA("TextLabel") then
                        descendant.TextTransparency = 0.4;
                    end;

                    if descendant.BackgroundTransparency < 1 then
                        descendant.BackgroundTransparency = math.max(descendant.BackgroundTransparency, 0.4);
                    end;
                end;
            end;
        end;
    end;

    local function titleTile(p157: userdata, p158: string, p159, p160: boolean, p161: number, p162: number) -- Line: 560
        -- upvalues: u61 (ref), GameConsole (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), FONT_SEMI (ref), FONT (ref)
        local math_max_ret = math.max(10, u61.text - 3);
        local math_round_ret = math.round(#p158 * math_max_ret * 0.58 + 26);
        local math_max_ret2 = math.max(p162 * 2, 168);
        local math_clamp_ret = math.clamp(math_round_ret, p162 * 2, math_max_ret2);
        local v163 = GameConsole.Box("ImageLabel", p157, "RewardTitle", Color3_fromRGB_ret5, 0);
        v163.LayoutOrder = p161;
        v163.Size = UDim2.fromOffset(math_clamp_ret, p162);
        v163.ZIndex = 4;

        if p160 then
            v163.ImageTransparency = 0.4;
        end;

        local ChatFill = v163:FindFirstChild("ChatFill");

        if ChatFill then
            ChatFill.ZIndex = 4;

            if p160 then
                ChatFill.BackgroundTransparency = 0.4;
            end;
        end;

        local v164;

        if p160 then
            v164 = Color3_fromRGB_ret;
        else
            v164 = Color3_fromRGB_ret4;
        end;

        local math_max_ret3 = math.max(9, u61.text - 5);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Kind";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = "TITLE";
        TextLabel.TextColor3 = v164;
        TextLabel.TextSize = math_max_ret3;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = v163;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.Position = UDim2.fromOffset(8, 7);
        TextLabel.Size = UDim2.new(1, -16, 0, (math.max(11, u61.text - 3)));
        TextLabel.ZIndex = 6;

        if p160 then
            p159 = Color3_fromRGB_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Name";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = p158;
        TextLabel2.TextColor3 = p159;
        TextLabel2.TextSize = math_max_ret;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 5;
        TextLabel2.Parent = v163;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel2.Position = UDim2.fromOffset(8, (math.floor(p162 * 0.44)));
        local UDim2_new = UDim2.new;
        local v165 = p162 - math.floor(p162 * 0.44) - 8;
        TextLabel2.Size = UDim2_new(1, -16, 0, (math.max(14, v165)));
        TextLabel2.ZIndex = 6;
    end;

    local function trackButton(p166: userdata, p167: number, u168: string) -- Line: 585
        -- upvalues: u58 (ref), StoryQuests (ref), ClientSettings (ref), u61 (ref), GameConsole (ref), Color3_fromRGB_ret10 (ref), ACCENT (ref), FONT_SEMI (ref), GameAudio (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), u64 (ref)
        local v169;

        if u58 then
            v169 = StoryQuests.Tracked(u58, ClientSettings.Get("st"));
        else
            v169 = nil;
        end;

        local u170;

        if ClientSettings.Get("sq") == true or v169 == nil then
            u170 = false;
        else
            u170 = v169.key == u168;
        end;

        local v171 = u170 and "Untrack" or "Track";
        local Frame = Instance.new("Frame");
        Frame.Name = "Buttons";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = p166;
        Frame.LayoutOrder = p167;
        Frame.Size = UDim2.new(1, 0, 0, u61.button + 4);
        local v172;

        if u170 then
            v172 = Color3_fromRGB_ret10;
        else
            v172 = ACCENT;
        end;

        local v173, v174 = GameConsole.PixelButton(Frame, "Track", v172);
        v173.Selectable = true;
        v173.ZIndex = 5;
        v174.ZIndex = 7;
        v174.FontFace = FONT_SEMI;
        v174.Text = v171;
        v174.TextSize = u61.text;
        local v175 = not u170 and v173:FindFirstChild("CaptionShadow");

        if v175 then
            v175.Visible = false;
        end;

        local UDim2_fromOffset = UDim2.fromOffset;
        local math_max_ret = math.max(u61.button * 2.6, #v171 * u61.text * 0.62 + 40);
        v173.Size = UDim2_fromOffset(math.round(math_max_ret), u61.button);
        v173.Activated:Connect(function() -- Line: 604
            -- upvalues: GameAudio (ref), u170 (copy), ClientSettings (ref), u168 (copy)
            GameAudio.Play("InventorySelect");

            if u170 then
                ClientSettings.Set("sq", true);

                return;
            end;

            ClientSettings.Set("st", u168);
            ClientSettings.Set("sq", false);
        end);
        local math_max_ret2 = math.max(10, u61.text - 3);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Note";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = u170 and "Shown on your screen" or "Hidden from your screen";
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextSize = math_max_ret2;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = Frame;
        TextLabel.Position = UDim2.fromOffset(v173.Size.X.Offset + 10, 0);
        TextLabel.Size = UDim2.new(1, -v173.Size.X.Offset - 10, 0, u61.button);
        u64 = v173;
    end;

    local function drawDetail(p176: any, p177: table, p178: number) -- Line: 620
        -- upvalues: pad (ref), u69 (copy), Color3_fromRGB_ret (ref), u61 (ref), FONT_MEDIUM (ref), heading (ref), Color3_new_ret (ref), stateChip (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret13 (ref), paragraph (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret8 (ref), ACCENT (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret4 (ref), rewardTile (copy), ItemAtlas (ref), GrowtopiaText (ref), bubbleTile (copy), BubbleSkins (ref), titleTile (copy), trackButton (copy)
        local v179 = p176.chapters[p178];
        local v180;

        if p177.done == true then
            v180 = "done";
        else
            local v181 = tonumber(p177.chapter) or 1;
            v180 = p178 < v181 and "done" or (v181 < p178 and "locked" or (p177.stage == "task" and "task" or "talk"));
        end;

        local v182 = #p176.chapters;
        pad(u69, 4, 2, 10, 10);
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 8);
        UIListLayout.Parent = u69;
        local string_format_ret = string.format("%s · Chapter %d of %d", p176.title, p178, v182);
        local math_max_ret = math.max(11, u61.text - 2);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Eyebrow";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = string_format_ret;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.TextSize = math_max_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = u69;
        TextLabel.LayoutOrder = 1;
        TextLabel.Size = UDim2.new(1, 0, 0, u61.text);
        heading(u69, "Title", v179.title, Color3_new_ret, u61.head + 4, u61.head + 8, 2);

        if v180 == "done" then
            stateChip(u69, "Completed", Color3_fromRGB_ret9, Color3_fromRGB_ret12, 3);
        elseif p176.seasonName then
            stateChip(u69, p176.seasonName .. " only", Color3_fromRGB_ret13, Color3_fromRGB_ret12, 3);
        end;

        paragraph(u69, "Summary", v179.summary, Color3_fromRGB_ret3, math.max(12, u61.text - 1), 5);
        local Frame = Instance.new("Frame");
        Frame.Name = "Step";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = u69;
        Frame.LayoutOrder = 4;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
        Frame.Size = UDim2.new(1, 0, 0, 0);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = Frame;
        pad(Frame, 30, 9, 12, 10);
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 3);
        UIListLayout2.Parent = Frame;
        local text = u61.text;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Line";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 4;
        Frame2.Parent = Frame;
        Frame2.LayoutOrder = 1;
        Frame2.Size = UDim2.new(1, 0, 0, text + 6);
        local v183;

        if v180 == "done" then
            v183 = Color3_fromRGB_ret9;
        else
            v183 = ACCENT;
        end;

        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Diamond";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 4;
        Frame3.Parent = Frame2;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = v183;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Rotation = 45;
        Frame3.Size = UDim2.fromOffset(9, 9);
        Frame3.ZIndex = 6;
        Frame3.Position = UDim2.new(0, -15, 0.5, 0);
        local v184 = nil;
        local v185, v186;

        if v180 == "done" then
            v185 = v179.task.text;
            v184 = "Done";
            v186 = nil;
        elseif p177.away then
            v185 = string.format("%s is away until %s", p176.npc.name, p176.seasonName or "next season");
            v186 = "Your progress is saved. The story picks up where you left off.";
        elseif p177.locked then
            v185 = tostring(p177.locked);
            v186 = string.format("%s in %s only talks to players from level %d.", p176.npc.name, p176.npc.world, p176.minLevel or 1);
        elseif v180 == "talk" then
            v185 = string.format("Talk to %s in %s", p176.npc.name, p176.npc.world);

            if p177.stage == "outro" then
                v186 = p176.npc.name .. " wants to hear how it went.";
            else
                v186 = p176.npc.name .. " has something to tell you. Walk up and press Talk.";
            end;
        else
            v185 = tostring(p177.text or v179.task.text);
            v186 = tostring(p177.hint or v179.task.hint);
            v184 = string.format("%d/%d", tonumber(p177.p) or 0, tonumber(p177.need) or v179.task.need);
        end;

        local v187;

        if v180 == "done" then
            v187 = Color3_fromRGB_ret;
        else
            v187 = Color3_new_ret;
        end;

        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_SEMI or FONT;
        TextLabel2.Text = v185;
        TextLabel2.TextColor3 = v187;
        TextLabel2.TextSize = text;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 5;
        TextLabel2.Parent = Frame2;
        TextLabel2.Size = UDim2.new(1, v184 and -56 or 0, 1, 0);

        if v184 then
            local v188;

            if v180 == "done" then
                v188 = Color3_fromRGB_ret9;
            else
                v188 = Color3_fromRGB_ret4;
            end;

            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Progress";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT_SEMI or FONT;
            TextLabel3.Text = v184;
            TextLabel3.TextColor3 = v188;
            TextLabel3.TextSize = text;
            TextLabel3.TextStrokeTransparency = 1;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel3.ZIndex = 5;
            TextLabel3.Parent = Frame2;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel3.AnchorPoint = Vector2.new(1, 0);
            TextLabel3.Position = UDim2.fromScale(1, 0);
            TextLabel3.Size = UDim2.new(0, 54, 1, 0);
        end;

        if v186 then
            paragraph(Frame, "Hint", v186, Color3_fromRGB_ret, math.max(11, u61.text - 3), 2);
        end;

        local reward = v179.reward;
        local v189 = v180 == "done";
        heading(u69, "RewardsHeading", v189 and "Rewards · Received" or "Rewards", Color3_fromRGB_ret, math.max(11, u61.text - 2), u61.text + 2, 6, FONT_SEMI, true);
        local math_round_ret = math.round(u61.text * 3.4);
        local math_clamp_ret = math.clamp(math_round_ret, 46, 58);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Rewards";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 4;
        Frame4.Parent = u69;
        Frame4.LayoutOrder = 7;
        Frame4.Size = UDim2.new(1, 0, 0, math_clamp_ret);
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Padding = UDim.new(0, 6);
        UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout3.Parent = Frame4;
        local v190 = {};
        local v191 = 0;

        if reward.lunarium > 0 then
            v191 = v191 + 1;
            rewardTile(Frame4, 9508, tostring(reward.lunarium), v189, v191, math_clamp_ret);
            table.insert(v190, reward.lunarium .. " Lunarium");
        end;

        local v192 = reward.gems or 0;

        if v192 > 0 then
            v191 = v191 + 1;
            rewardTile(Frame4, 112, tostring(v192), v189, v191, math_clamp_ret);
            table.insert(v190, string.format("%d %s", v192, v192 == 1 and "Gem" or "Gems"));
        end;

        if reward.chefXp > 0 then
            v191 = v191 + 1;
            rewardTile(Frame4, 1474, tostring(reward.chefXp), v189, v191, math_clamp_ret);
            table.insert(v190, reward.chefXp .. " Chef XP");
        end;

        for _, v in ipairs(reward.items) do
            v191 = v191 + 1;
            local id = v.id;
            local v193;

            if v.count > 1 then
                v193 = tostring(v.count);
            else
                v193 = nil;
            end;

            rewardTile(Frame4, id, v193, v189, v191, math_clamp_ret);
            local v194 = v.count <= 1 and "" or v.count .. " ";
            local v195 = ItemAtlas[v.id];
            local v196 = not v195 and "Item" or GrowtopiaText.Strip(v195.name);
            table.insert(v190, v194 .. v196);
        end;

        if reward.bubble then
            v191 = v191 + 1;
            bubbleTile(Frame4, reward.bubble, v189, v191, math_clamp_ret);
            local bubble = reward.bubble;

            for _, v in ipairs(BubbleSkins.LIST) do
                if v.id == bubble then
                    bubble = v.name;
                    break;
                end;
            end;

            table.insert(v190, bubble .. " chat bubble");
        end;

        if reward.title and reward.title ~= "" then
            titleTile(Frame4, reward.title, p176.npc.color, v189, v191 + 1, math_clamp_ret);
            table.insert(v190, reward.title);
        end;

        paragraph(u69, "RewardNames", table.concat(v190, " · "), Color3_fromRGB_ret, math.max(11, u61.text - 3), 8);

        if p177.done and p178 == v182 then
            local v197;

            if p177.away then
                v197 = string.format("Story complete. %s will be back next %s.", p176.npc.name, p176.seasonName or "season");
            elseif p176.handoff == "legendary" then
                v197 = string.format("Story complete. Talk to the %s in %s to start a Legendary Quest.", p176.npc.name, p176.npc.world);
            elseif p176.handoff == "ring" then
                v197 = string.format("Story complete. Talk to %s in %s while the Carnival is on to start the Quest For The Ring.", p176.npc.name, p176.npc.world);
            else
                v197 = string.format("Story complete. %s is still in %s if you want to say hi.", p176.npc.name, p176.npc.world);
            end;

            paragraph(u69, "Finale", v197, Color3_fromRGB_ret4, math.max(11, u61.text - 2), 9);
            local v198;

            if typeof(p177.legend) == "table" then
                v198 = p177.legend;
            else
                v198 = nil;
            end;

            if v198 then
                paragraph(u69, "Legend", string.format("%s: %s. Step %d of %d: %s (%s/%s).", tostring(v198.label or "Quest"), tostring(v198.title), v198.s or 1, v198.steps or 20, tostring(v198.text), tostring(v198.p or 0), (tostring(v198.need or 1))), Color3_fromRGB_ret3, math.max(11, u61.text - 2), 10);
                trackButton(u69, 11, p176.key);
            end;
        elseif not (v180 ~= "talk" and v180 ~= "task" or (p177.away or p177.locked)) then
            trackButton(u69, 10, p176.key);
        end;
    end;

    local function message(p199: userdata, p200: string, p201) -- Line: 751
        -- upvalues: u61 (ref), FONT_MEDIUM (ref)
        local v202 = u61.text + 1;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "State";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_MEDIUM;
        TextLabel.Text = p200;
        TextLabel.TextColor3 = p201;
        TextLabel.TextSize = v202;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = p199;
        TextLabel.TextWrapped = true;
        TextLabel.Position = UDim2.fromOffset(4, 4);
        TextLabel.Size = UDim2.new(1, -8, 0, u61.text * 3);
    end;

    local u203 = "";

    u65 = function() -- Line: 759
        -- upvalues: u69 (copy), clear (copy), u61 (ref), u58 (ref), u66 (copy), u68 (copy), u67 (copy), message (copy), u60 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret (ref), u62 (ref), currentPick (copy), StoryQuests (ref), questlineChip (copy), chapterChip (copy), pad (ref), questCard (copy), chapterRow (copy), drawDetail (copy), u203 (ref)
        local CanvasPosition = u69.CanvasPosition;
        clear();
        local v204 = u61.narrow or u61.width < 600;
        local width = u61.width;
        local height = u61.height;
        local v205 = u58;

        if not v205 then
            u66.Visible = false;
            u68.Visible = false;
            u67.Visible = false;
            u69.Visible = true;
            u69.Position = UDim2.new();
            u69.Size = UDim2.fromOffset(width, height);
            local v206;

            if u60 then
                v206 = Color3_fromRGB_ret11;
            else
                v206 = Color3_fromRGB_ret;
            end;

            message(u69, u60 and "Couldn\'t load your story. Close the Lantern and try again." or "Loading your story...", v206);

            return;
        end;

        local v207 = u62 ~= nil;

        if u62 then
            local quest = u62.quest;
            local v208 = nil;

            for _, v in ipairs(u58 or {}) do
                if v.key == quest then
                    v208 = v;
                    break;
                end;
            end;

            if v208 == nil then
                v207 = false;
            else
                local chapter = u62.chapter;
                local v209;

                if v208.done == true then
                    v209 = "done";
                else
                    local v210 = tonumber(v208.chapter) or 1;
                    v209 = chapter < v210 and "done" or (v210 < chapter and "locked" or (v208.stage == "task" and "task" or "talk"));
                end;

                v207 = v209 ~= "locked";
            end;
        end;

        if not v207 then
            u62 = currentPick();
        end;

        local v211 = u62;
        local v212;

        if v211 then
            local quest = v211.quest;
            v212 = nil;

            for _, v in ipairs(u58 or {}) do
                if v.key == quest then
                    v212 = v;
                    break;
                end;
            end;
        else
            v212 = v211;
        end;

        local v213;

        if v212 then
            if typeof(v212.key) == "string" then
                v213 = StoryQuests.Get(v212.key);
            else
                v213 = nil;
            end;
        else
            v213 = v212;
        end;

        if v211 and (v212 and v213) then
            if v204 then
                u66.Visible = false;
                u67.Visible = true;
                u67.Position = UDim2.new();
                u67.Size = UDim2.fromOffset(width, 46);
                local UIListLayout = Instance.new("UIListLayout");
                UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout.Padding = UDim.new(0, 6);
                UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
                UIListLayout.Parent = u67;
                local v214 = 0;

                for _, v in ipairs(v205) do
                    local v215;

                    if typeof(v.key) == "string" then
                        v215 = StoryQuests.Get(v.key);
                    else
                        v215 = nil;
                    end;

                    if v215 then
                        v214 = v214 + 1;
                        questlineChip(u67, v215, v, v214, 40);
                    end;
                end;

                u68.Visible = true;
                u68.Position = UDim2.fromOffset(0, 50);
                u68.Size = UDim2.fromOffset(width, 46);
                local UIListLayout2 = Instance.new("UIListLayout");
                UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout2.Padding = UDim.new(0, 6);
                UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
                UIListLayout2.Parent = u68;
                local v216 = 0;

                for i = 1, #v213.chapters do
                    v216 = v216 + 1;
                    chapterChip(u68, v213, v212, i, v216);
                    local _ = i;
                end;

                u69.Visible = true;
                u69.Position = UDim2.fromOffset(0, 100);
                u69.Size = UDim2.fromOffset(width, (math.max(80, height - 50 - 40 - 10)));
            else
                u68.Visible = false;
                u67.Visible = false;
                u66.Visible = true;
                local math_round_ret = math.round(width * 0.36);
                local math_clamp_ret = math.clamp(math_round_ret, 170, 250);
                u66.Position = UDim2.new();
                u66.Size = UDim2.fromOffset(math_clamp_ret, height);
                local UIListLayout = Instance.new("UIListLayout");
                UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout.Padding = UDim.new(0, 5);
                UIListLayout.Parent = u66;
                pad(u66, 0, 0, 0, 6);
                local math_round_ret2 = math.round(u61.text * 3.1);
                local math_clamp_ret2 = math.clamp(math_round_ret2, 40, 54);
                local v217 = 0;

                for _, v in ipairs(v205) do
                    local v218;

                    if typeof(v.key) == "string" then
                        v218 = StoryQuests.Get(v.key);
                    else
                        v218 = nil;
                    end;

                    if v218 then
                        v217 = v217 + 1;
                        questCard(u66, v218, v, v217);
                        local v219 = v;

                        for i = 1, #v218.chapters do
                            v217 = v217 + 1;
                            chapterRow(u66, v218, v219, i, v217, math_clamp_ret2);
                            local _ = i;
                        end;
                    end;
                end;

                u69.Visible = true;
                u69.Position = UDim2.fromOffset(math_clamp_ret + 12, 0);
                u69.Size = UDim2.fromOffset(math.max(160, width - math_clamp_ret - 12), height);
            end;

            drawDetail(v213, v212, v211.chapter);
            local u220 = v211.quest .. ":" .. v211.chapter .. ":" .. tostring(v204);

            if u220 == u203 then
                u69.CanvasPosition = CanvasPosition;
                task.delay(0.05, function() -- Line: 852
                    -- upvalues: u203 (ref), u220 (copy), u69 (ref), CanvasPosition (copy)
                    if u203 == u220 then
                        u69.CanvasPosition = CanvasPosition;
                    end;
                end);
            else
                u69.CanvasPosition = Vector2.zero;
            end;

            u203 = u220;

            return;
        end;

        u66.Visible = false;
        u68.Visible = false;
        u67.Visible = false;
        u69.Visible = true;
        u69.Position = UDim2.new();
        u69.Size = UDim2.fromOffset(width, height);
        message(u69, "No stories yet.", Color3_fromRGB_ret);
    end;

    local function onState(p221) -- Line: 861
        -- upvalues: currentPick (copy), u58 (ref), u60 (ref), u62 (ref), u57 (copy), u65 (ref)
        if typeof(p221) ~= "table" or typeof(p221.quests) ~= "table" then
            return;
        end;

        local v222 = currentPick();
        u58 = p221.quests;
        u60 = false;

        if u62 and (v222 and (u62.quest == v222.quest and u62.chapter == v222.chapter)) then
            u62 = currentPick();
        end;

        u57.changed();

        if u57.shown("story") then
            u65();
        end;
    end;

    local function connect(p223: userdata) -- Line: 874
        -- upvalues: u63 (ref), onState (copy)
        if not p223:IsA("RemoteEvent") or u63 then
            return;
        end;

        u63 = p223;
        p223.OnClientEvent:Connect(function(p224, p225) -- Line: 877
            -- upvalues: onState (ref)
            if p224 == "State" then
                onState(p225);
            end;
        end);
    end;

    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("Story");
    end;

    if Events then
        if Events:IsA("RemoteEvent") and not u63 then
            u63 = Events;
            Events.OnClientEvent:Connect(function(p226, p227) -- Line: 877
                -- upvalues: onState (copy)
                if p226 == "State" then
                    onState(p227);
                end;
            end);
        end;
    else
        task.spawn(function() -- Line: 886
            -- upvalues: ReplicatedStorage (ref), u63 (ref), onState (copy)
            local Story = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Story", 60);

            if Story and Story:IsA("RemoteEvent") then
                if u63 then
                    return;
                end;

                u63 = Story;
                Story.OnClientEvent:Connect(function(p228, p229) -- Line: 877
                    -- upvalues: onState (ref)
                    if p228 == "State" then
                        onState(p229);
                    end;
                end);
            end;
        end);
    end;

    ClientSettings.Changed:Connect(function(p230) -- Line: 892
        -- upvalues: u57 (copy), u65 (ref)
        if (p230 == nil or (p230 == "sq" or p230 == "st")) and u57.shown("story") then
            u65();
        end;
    end);

    return {
        Layout = function(p231: table) -- Line: 897, Name: Layout
            -- upvalues: u61 (ref), u57 (copy), u65 (ref)
            u61 = p231;

            if u57.shown("story") then
                u65();
            end;
        end,

        Render = function() -- Line: 901, Name: Render
            -- upvalues: u65 (ref)
            u65();
        end,

        Show = function() -- Line: 902, Name: Show
            -- upvalues: u65 (ref)
            u65();
        end,

        Refresh = function() -- Line: 903, Name: Refresh
            -- upvalues: request (copy)
            request();
        end,

        Waiting = function() -- Line: 904, Name: Waiting
            -- upvalues: u58 (ref)
            local v232 = 0;

            for _, v in ipairs(u58 or {}) do
                if not (v.done or (v.away or (v.locked or v.stage ~= "intro" and v.stage ~= "outro"))) then
                    v232 = v232 + 1;
                end;
            end;

            return v232;
        end,

        Focus = function() -- Line: 911, Name: Focus
            -- upvalues: u64 (ref)
            return u64;
        end
    };
end;

return v1;