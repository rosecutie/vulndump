-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local FisherTree = require(script_Parent.FisherTree);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret5 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret8 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret9 = Color3.fromRGB(38, 86, 110);
local Color3_fromRGB_ret10 = Color3.fromRGB(20, 56, 72);
local Color3_fromRGB_ret11 = Color3.fromRGB(14, 48, 66);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret12 = Color3.fromRGB(19, 38, 12);
local u2 = { "Lv 2", "Lv 10", "Lv 20", "Lv 30", "Top" };

local function blank(p3: userdata, p4: string) -- Line: 56
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function fill(p5: userdata, p6: string, p7) -- Line: 65
    local Frame = Instance.new("Frame");
    Frame.Name = p6;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p5;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = p7;

    return Frame;
end;

local function text(p8: userdata, p9: string, p10: string, p11: number, p12, p13: boolean?, p14: boolean?, p15: userdata?) -- Line: 72
    -- upvalues: FONT_MEDIUM (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p9;
    TextLabel.BackgroundTransparency = 1;

    if not p15 then
        if p14 then
            p15 = FONT_MEDIUM;
        else
            p15 = FONT;
        end;
    end;

    TextLabel.FontFace = p15;
    TextLabel.Text = p10;
    TextLabel.TextSize = p11;
    TextLabel.TextColor3 = p12;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = p8;

    if p13 and not p14 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function richText(p16: userdata, p17: string, p18: number, p19, p20: userdata?) -- Line: 90
    -- upvalues: FONT (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p17;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p20 or FONT;
    TextLabel.Text = "";
    TextLabel.TextSize = p18;
    TextLabel.TextColor3 = p19;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = p16;
    TextLabel.RichText = true;

    return TextLabel;
end;

local function grouped(p21: number) -- Line: 96
    return string.format("%d", (math.floor(p21))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function shrink(p22: userdata, p23: number, p24: userdata?) -- Line: 101
    local v25 = (p24 or p22.Parent) and (p24 or p22.Parent):FindFirstChild(p22.Name .. "Shadow");

    if v25 then
        v25:Destroy();
    end;

    p22.TextScaled = true;
    local v26 = p22:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint");
    v26.MaxTextSize = p23;
    v26.MinTextSize = 9;
    v26.Parent = p22;
end;

local function sprite(p27: userdata, p28: number, p29: number, p30: boolean) -- Line: 111
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(p27:GetChildren()) do
        child:Destroy();
    end;

    local v31 = ItemAtlas[p28];

    if not v31 then
        return;
    end;

    ItemIcon.Draw(p27, v31, UDim2.fromScale(1, 1));

    for _, descendant in ipairs(p27:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p29;
        end;

        if p30 and descendant:IsA("ImageLabel") then
            descendant.ImageTransparency = 0.55;
        end;
    end;
end;

local function cross(p32: userdata) -- Line: 122
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p32;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 7;
    end;
end;

function v1.mount(p33: userdata, u34: function, p35: table?) -- Line: 135
    -- upvalues: FisherTree (copy), Color3_fromRGB_ret11 (copy), GameConsole (copy), Color3_fromRGB_ret8 (copy), FONT_SEMI (copy), text (copy), Color3_new_ret (copy), cross (copy), Color3_fromRGB_ret2 (copy), FONT (copy), shrink (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret9 (copy), ACCENT (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), sprite (copy), InventoryChrome (copy), grouped (copy), AssetImages (copy), Color3_fromRGB_ret12 (copy), u2 (copy), Color3_fromRGB_ret10 (copy), GameAudio (copy)
    local u36 = p35 and p35.tree or FisherTree;
    local u37 = u36.TITLE or "Fishing Skills";
    local u38 = u36.LEVEL_NAME or "Fishing level";
    local Frame = Instance.new("Frame");
    Frame.Name = "TopBar";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p33;
    Frame.BackgroundTransparency = 0.12;
    Frame.BackgroundColor3 = Color3_fromRGB_ret11;
    Frame.ZIndex = 4;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame;
    local u39, u40 = GameConsole.PixelButton(Frame, "Back", Color3_fromRGB_ret8);
    u39.Selectable = true;
    u39.ZIndex = 5;
    u40.FontFace = FONT_SEMI;
    u40.Text = "< Back";
    local v41;

    if p35 == nil then
        v41 = false;
    else
        v41 = p35.onBack ~= nil;
    end;

    u39.Visible = v41;

    if p35 and p35.onBack then
        local onBack = p35.onBack;
        u39.Activated:Connect(function() -- Line: 159
            -- upvalues: onBack (copy)
            onBack();
        end);
    end;

    local u42 = text(Frame, "ScreenTitle", u37, 17, Color3_new_ret, true);
    u42.Visible = p35 ~= nil;
    local u43 = GameConsole.PixelButton(Frame, "Close", Color3_fromRGB_ret8);
    u43.AnchorPoint = Vector2.new(0.5, 0.5);
    u43.Selectable = true;
    u43.ZIndex = 5;
    cross(u43);
    local v44;

    if p35 == nil then
        v44 = false;
    else
        v44 = p35.onClose ~= nil;
    end;

    u43.Visible = v44;

    if p35 and p35.onClose then
        local onClose = p35.onClose;
        u43.Activated:Connect(function() -- Line: 173
            -- upvalues: onClose (copy)
            onClose();
        end);
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Points";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI or FONT;
    TextLabel.Text = "";
    TextLabel.TextSize = 14;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;
    TextLabel.RichText = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
    shrink(TextLabel, 15);
    local u45, u46 = GameConsole.PixelButton(Frame, "Reset", Color3_fromRGB_ret8);
    u45.AnchorPoint = Vector2.new(1, 0.5);
    u45.Selectable = true;
    u45.ZIndex = 5;
    u46.FontFace = FONT_SEMI;
    shrink(u46, 14, u45);
    local u47 = GameConsole.Box("ImageLabel", p33, "BodyBox", Color3_fromRGB_ret4, 0);
    u47.ZIndex = 2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "TreePane";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u47;
    Frame2.ZIndex = 3;
    local u48 = {};

    for _, v in ipairs(u36.BRANCHES) do
        local v49, v50 = GameConsole.PixelButton(Frame2, "Branch_" .. v, Color3_fromRGB_ret9);
        v49.Selectable = true;
        v49.ZIndex = 4;
        v50.FontFace = FONT_SEMI;
        shrink(v50, 14, v49);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "ActiveBar";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = v49;
        Frame3.BackgroundTransparency = 0;
        Frame3.BackgroundColor3 = ACCENT;
        Frame3.Visible = false;
        Frame3.ZIndex = 6;
        u48[v] = {
            button = v49,
            caption = v50,
            bar = Frame3
        };
    end;

    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Tree";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = Frame2;
    local u51 = GameConsole.Box("ImageLabel", u47, "Detail", Color3_fromRGB_ret5, 0);
    u51.ZIndex = 3;
    local u52 = GameConsole.Box("ImageLabel", u51, "Slot", Color3_fromRGB_ret7, 0);
    u52.ZIndex = 4;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Icon";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u52;
    Frame3.ZIndex = 5;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Title";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 16;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = u51;
    TextLabel2.RichText = true;
    TextLabel2.TextWrapped = true;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "RankLine";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_MEDIUM;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 12;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 4;
    TextLabel3.Parent = u51;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "BranchBadge";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_MEDIUM;
    TextLabel4.Text = "";
    TextLabel4.TextSize = 11;
    TextLabel4.TextColor3 = Color3_fromRGB_ret3;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 4;
    TextLabel4.Parent = u51;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Divider";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u51;
    Frame4.BackgroundTransparency = 0.6;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret6;
    Frame4.ZIndex = 4;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "BodyScroll";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ClipsDescendants = true;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.ScrollBarThickness = 4;
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame2.ZIndex = 4;
    ScrollingFrame2.Parent = u51;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Body";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_MEDIUM;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 14;
    TextLabel5.TextColor3 = Color3_new_ret;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 4;
    TextLabel5.Parent = ScrollingFrame2;
    TextLabel5.TextWrapped = true;
    TextLabel5.TextTruncate = Enum.TextTruncate.None;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel5.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel5.Size = UDim2.new(1, -6, 0, 0);
    local u53, u54 = GameConsole.PixelButton(u51, "Learn", ACCENT);
    u53.Selectable = true;
    u53.ZIndex = 5;
    u54.FontFace = FONT_SEMI;
    shrink(u54, 16, u53);
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Reason";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT_MEDIUM;
    TextLabel6.Text = "";
    TextLabel6.TextSize = 13;
    TextLabel6.TextColor3 = Color3_fromRGB_ret3;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 4;
    TextLabel6.Parent = u51;
    TextLabel6.TextWrapped = true;
    TextLabel6.TextTruncate = Enum.TextTruncate.None;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    local u55 = nil;
    local u56 = 0;
    local u57 = nil;
    local u58 = "patience";
    local u59 = false;
    local u60 = false;
    local u61 = nil;
    local u62 = 0;
    local u63 = {
        width = 760,
        height = 340,
        text = 15,
        head = 18,
        button = 44,
        narrow = false
    };
    local u64 = {};
    local u65 = {};
    local u66 = {
        singleBranch = true,
        split = true,
        compact = false,
        gutter = 40,
        colWidth = 220,
        cardWidth = 104,
        cardHeight = 58,
        gap = 10,
        header = 8
    };
    local u67 = "";

    local function tree() -- Line: 294
        -- upvalues: u55 (ref)
        return (not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree;
    end;

    local function level() -- Line: 297
        -- upvalues: u55 (ref)
        return (not u55 or typeof(u55.level) ~= "number") and 1 or u55.level;
    end;

    local function loaded() -- Line: 300
        -- upvalues: u55 (ref)
        local v68;

        if u55 == nil then
            v68 = false;
        else
            v68 = not u55.loading;
        end;

        return v68;
    end;

    local function pointsLeft() -- Line: 303
        -- upvalues: u55 (ref), u36 (copy)
        local v69;

        if u55 == nil then
            v69 = false;
        else
            v69 = not u55.loading;
        end;

        if not v69 then
            return 0;
        end;

        local v70 = u36.Points((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) - u36.Spent((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree);

        return math.max(0, v70);
    end;

    local function branchSpent(p71: string) -- Line: 307
        -- upvalues: u55 (ref), u36 (copy)
        local v72 = 0;

        for i, v in pairs((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree) do
            local v73 = u36.Node(i);

            if v73 and v73.branch == p71 then
                v72 = v72 + v73.cost * v;
            end;
        end;

        return v72;
    end;

    local function tierHasPoints(p74: string, p75: number) -- Line: 315
        -- upvalues: u55 (ref), u36 (copy)
        for i, v in pairs((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree) do
            local v76 = u36.Node(i);

            if v76 and (v76.branch == p74 and (v76.tier == p75 and v > 0)) then
                return true;
            end;
        end;

        return false;
    end;

    local function locked(p77) -- Line: 322
        -- upvalues: u55 (ref), u36 (copy)
        return ((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) < p77.level and true or u36.SpentBelow((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, p77.branch, p77.tier) < u36.Needed(p77);
    end;

    local u78 = nil;
    local u79 = nil;

    local function setStatus(p80: string) -- Line: 328
        -- upvalues: u67 (ref), u79 (ref)
        u67 = p80;
        u79();
    end;

    u79 = function() -- Line: 333
        -- upvalues: TextLabel5 (copy), Color3_new_ret (ref), u57 (ref), u36 (copy), u52 (copy), u55 (ref), Frame4 (copy), u53 (copy), TextLabel6 (copy), TextLabel2 (copy), u37 (copy), TextLabel3 (copy), TextLabel4 (copy), u38 (copy), sprite (ref), Frame3 (copy), u67 (ref), Color3_fromRGB_ret3 (ref), ScrollingFrame2 (copy), u59 (ref), InventoryChrome (ref), u54 (copy)
        TextLabel5.TextColor3 = Color3_new_ret;
        local v81;

        if u57 then
            v81 = u36.Node(u57);
        else
            v81 = nil;
        end;

        local v82;

        if v81 == nil or u55 == nil then
            v82 = false;
        else
            v82 = not u55.loading;
        end;

        u52.Visible = v82;
        local v83;

        if v81 == nil or u55 == nil then
            v83 = false;
        else
            v83 = not u55.loading;
        end;

        Frame4.Visible = v83;
        u53.Visible = false;
        TextLabel6.Visible = false;
        local v84;

        if u55 == nil then
            v84 = false;
        else
            v84 = not u55.loading;
        end;

        if not v84 then
            TextLabel2.Text = u37;
            TextLabel3.Text = "";
            TextLabel4.Text = "";
            TextLabel5.Text = "Loading your records...";

            return;
        end;

        if not v81 then
            TextLabel2.Text = "Select a Skill";
            TextLabel3.Text = "";
            TextLabel4.Text = "";
            TextLabel5.Text = ((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) >= 2 and "Tap any skill on the left to inspect its effects and learn ranks." or "Reach " .. u38 .. " 2 to earn your first skill point. Tap any skill on the left to preview what it does.";

            return;
        end;

        local v85 = ((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree)[v81.key] or 0;
        local icon = v81.icon;
        local v86 = (((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) < v81.level and true or u36.SpentBelow((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, v81.branch, v81.tier) < u36.Needed(v81)) and v85 == 0;
        sprite(Frame3, icon, 5, v86);
        TextLabel2.Text = v81.name;
        TextLabel3.Text = string.format("Rank %d / %d", v85, v81.ranks);
        TextLabel4.Text = string.format("%s  ·  Lv %d+", u36.BRANCH_NAMES[v81.branch] or v81.branch, v81.level);
        local v87 = {};

        if v85 > 0 then
            local v88 = "Current: " .. v81.text(v85);
            table.insert(v87, v88);
        end;

        if v85 < v81.ranks then
            local v89 = (v85 > 0 and "Next rank: " or "Rank 1: ") .. v81.text(v85 + 1);
            table.insert(v87, v89);
        else
            table.insert(v87, "Maximum rank reached.");
        end;

        if u67 ~= "" then
            table.insert(v87, "");
            table.insert(v87, u67);
        end;

        TextLabel5.Text = table.concat(v87, "\n");
        local v90;

        if u67 == "" then
            v90 = Color3_new_ret;
        else
            v90 = Color3_fromRGB_ret3;
        end;

        TextLabel5.TextColor3 = v90;
        ScrollingFrame2.CanvasPosition = Vector2.zero;
        local v91, v92 = u36.CanLearn((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level, (not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, v81.key);
        u53.Visible = v91 or u59;
        TextLabel6.Visible = not u53.Visible and v85 < v81.ranks;
        TextLabel6.Text = v92 or "";
        local v93;

        if u59 then
            v93 = InventoryChrome.ButtonColors.Disabled;
        else
            v93 = InventoryChrome.ButtonColors.Primary;
        end;

        u53.ImageColor3 = v93;
        u54.Text = u59 and "..." or string.format("Learn (%d pt%s)", v81.cost, v81.cost == 1 and "" or "s");
    end;

    local u94 = {
        leftCursor = 90,
        rightEdge = 700,
        topH = 38,
        resetW = 104
    };

    local function placePoints() -- Line: 386
        -- upvalues: u94 (ref), u45 (copy), u66 (copy), TextLabel (copy), u42 (copy)
        local v95 = u66.compact and 124 or 210;
        TextLabel.Position = UDim2.fromOffset(math.max(u94.leftCursor + 80, u94.rightEdge - (not u45.Visible and 0 or u94.resetW + 10) - v95), 2);
        TextLabel.Size = UDim2.fromOffset(v95, u94.topH - 4);
        u42.Position = UDim2.fromOffset(u94.leftCursor, 0);
        u42.Size = UDim2.fromOffset(math.max(90, TextLabel.Position.X.Offset - u94.leftCursor - 8), u94.topH);
    end;

    local function paintHeader() -- Line: 395
        -- upvalues: u55 (ref), TextLabel (copy), u45 (copy), placePoints (copy), u36 (copy), u66 (copy), u56 (ref), u60 (ref), u46 (copy), InventoryChrome (ref), u62 (ref), grouped (ref)
        local v96;

        if u55 == nil then
            v96 = false;
        else
            v96 = not u55.loading;
        end;

        if not v96 then
            TextLabel.Text = "";
            u45.Visible = false;
            placePoints();

            return;
        end;

        local v97 = u36.Points((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level);
        local v98;

        if u55 == nil then
            v98 = false;
        else
            v98 = not u55.loading;
        end;

        local v99;

        if v98 then
            local v100 = u36.Points((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) - u36.Spent((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree);
            v99 = math.max(0, v100);
        else
            v99 = 0;
        end;

        local v101 = v99 == 0 and "0 pts left" or string.format("%d pt%s left", v99, v99 == 1 and "" or "s");

        if v97 == 0 then
            v101 = "Lv 2 for 1st point";
        elseif not u66.compact then
            v101 = string.format("%s  <font color=\"%s\">(%d earned)</font>", v101, "#b0d2e0", v97);
        end;

        TextLabel.Text = v101;
        u45.Visible = u36.Spent((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree) > 0;
        placePoints();
        local v102 = (tonumber(u55.respecIn) or 0) - (os.clock() - u56);
        local math_floor_ret = math.floor(v102);
        local math_max_ret = math.max(0, math_floor_ret);
        local v103 = tonumber(u55.respecCost) or 0;

        if u60 then
            u45.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u46.Text = "...";

            return;
        end;

        if math_max_ret > 0 then
            u45.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u46.Text = string.format("%dh %dm", math_max_ret // 3600, math_max_ret % 3600 // 60);

            return;
        end;

        if os.clock() < u62 then
            u45.ImageColor3 = InventoryChrome.ButtonColors.Danger;
            u46.Text = "Confirm reset";

            return;
        end;

        u45.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
        u46.Text = "Reset: " .. (v103 <= 0 and "free" or grouped(v103) .. "g");
    end;

    local function paintBranches() -- Line: 427
        -- upvalues: u36 (copy), branchSpent (copy), u48 (copy), u58 (ref), InventoryChrome (ref)
        for _, v in ipairs(u36.BRANCHES) do
            local v104 = u36.BRANCH_NAMES[v];
            local v105 = branchSpent(v);
            local v106 = u48[v];
            local v107 = v == u58;
            v106.caption.Text = string.format("%s (%d)", v104, v105);
            local v108;

            if v107 then
                v108 = InventoryChrome.ButtonColors.Primary;
            else
                v108 = InventoryChrome.ButtonColors.Secondary;
            end;

            v106.button.ImageColor3 = v108;
            v106.bar.Visible = v107;
        end;
    end;

    local function select(p109: string) -- Line: 439
        -- upvalues: u57 (ref), u67 (ref), u78 (ref)
        u57 = p109;
        u67 = "";
        u78();
    end;

    local function buildCard(u110: any, p111: number, p112: number) -- Line: 445
        -- upvalues: u55 (ref), u36 (copy), InventoryChrome (ref), u66 (copy), GameConsole (ref), ScrollingFrame (copy), FONT_SEMI (ref), u65 (copy), sprite (ref), ACCENT (ref), Color3_fromRGB_ret6 (ref), AssetImages (ref), Color3_fromRGB_ret12 (ref), FONT (ref), u57 (ref), Color3_new_ret (ref), u67 (ref), u78 (ref), u64 (copy)
        local v113 = ((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree)[u110.key] or 0;
        local v114 = u36.CanLearn((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level, (not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, u110.key);
        local v115 = (((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) < u110.level and true or u36.SpentBelow((not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, u110.branch, u110.tier) < u36.Needed(u110)) and v113 == 0;
        local v116;

        if v115 then
            v116 = InventoryChrome.ButtonColors.Disabled;
        elseif u110.ranks <= v113 then
            v116 = InventoryChrome.ButtonColors.Primary;
        elseif v114 then
            v116 = InventoryChrome.ButtonColors.Hover;
        else
            v116 = InventoryChrome.ButtonColors.Secondary;
        end;

        local cardWidth = u66.cardWidth;
        local cardHeight = u66.cardHeight;
        local v117, v118 = GameConsole.PixelButton(ScrollingFrame, "Skill_" .. u110.key, v116);
        v117.Selectable = true;
        v117.Position = UDim2.fromOffset(p111, p112);
        v117.Size = UDim2.fromOffset(cardWidth, cardHeight);
        v117.ZIndex = 4;
        v118.FontFace = FONT_SEMI;
        v118.Text = u110.name;
        v118.TextWrapped = true;
        v118.ZIndex = 6;
        local v119 = v115 and v117:FindFirstChild("CaptionShadow");

        if v119 then
            v119.Visible = false;
        end;

        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Icon";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = v117;
        Frame5.ZIndex = 5;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Pips";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = v117;
        Frame6.ZIndex = 6;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.Padding = UDim.new(0, 3);
        UIListLayout.Parent = Frame6;
        local math_round_ret = math.round(cardHeight / 10);
        local math_clamp_ret = math.clamp(math_round_ret, 5, 7);

        if cardWidth >= 122 then
            local math_clamp_ret2 = math.clamp(cardHeight - 20, 24, 38);
            Frame5.Position = UDim2.fromOffset(8, math.round((cardHeight - math_clamp_ret2) / 2) - 1);
            Frame5.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);
            v118.Position = UDim2.fromOffset(math_clamp_ret2 + 14, 5);
            v118.Size = UDim2.new(1, -(math_clamp_ret2 + 22), 0, cardHeight - math_clamp_ret - 18);
            v118.TextXAlignment = Enum.TextXAlignment.Left;
            Frame6.Position = UDim2.fromOffset(math_clamp_ret2 + 14, cardHeight - math_clamp_ret - 10);
            Frame6.Size = UDim2.new(1, -(math_clamp_ret2 + 22), 0, math_clamp_ret);
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left;
        else
            local math_round_ret2 = math.round(cardHeight * 0.34);
            local math_clamp_ret2 = math.clamp(math_round_ret2, 20, 30);
            Frame5.Position = UDim2.fromOffset(math.round((cardWidth - math_clamp_ret2) / 2) - 1, 4);
            Frame5.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);
            v118.Position = UDim2.fromOffset(4, math_clamp_ret2 + 4);
            v118.Size = UDim2.new(1, -10, 0, cardHeight - math_clamp_ret2 - math_clamp_ret - 16);
            v118.TextXAlignment = Enum.TextXAlignment.Center;
            Frame6.Position = UDim2.fromOffset(4, cardHeight - math_clamp_ret - 10);
            Frame6.Size = UDim2.new(1, -10, 0, math_clamp_ret);
            UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        end;

        v118.TextTruncate = Enum.TextTruncate.None;
        table.insert(u65, v118);
        sprite(Frame5, u110.icon, 5, v115);

        for i = 1, u110.ranks do
            local v120;

            if i <= v113 then
                v120 = ACCENT;
            else
                v120 = Color3_fromRGB_ret6;
            end;

            local Frame7 = Instance.new("Frame");
            Frame7.Name = "Pip" .. i;
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.Parent = Frame6;
            Frame7.BackgroundTransparency = 0;
            Frame7.BackgroundColor3 = v120;
            Frame7.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
            Frame7.ZIndex = 6;
            local _ = i;
        end;

        if v114 then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "CanLearn";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
            ImageLabel.ImageColor3 = ACCENT;
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.ScaleType = Enum.ScaleType.Slice;
            ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.new(1, -5, 0, 5);
            ImageLabel.Size = UDim2.fromOffset(19, 19);
            ImageLabel.ZIndex = 7;
            ImageLabel.Parent = v117;
            local TextLabel7 = Instance.new("TextLabel");
            TextLabel7.Name = "Plus";
            TextLabel7.BackgroundTransparency = 1;
            TextLabel7.FontFace = FONT;
            TextLabel7.Text = "+";
            TextLabel7.TextSize = 15;
            TextLabel7.TextColor3 = Color3_fromRGB_ret12;
            TextLabel7.TextStrokeTransparency = 1;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel7.ZIndex = 4;
            TextLabel7.Parent = ImageLabel;
            TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel7.Position = UDim2.fromOffset(-1, -2);
            TextLabel7.Size = UDim2.fromScale(1, 1);
            TextLabel7.ZIndex = 8;
        end;

        if u110.key == u57 then
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_new_ret;
            UIStroke.Thickness = 2;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = v117;
        end;

        v117.Activated:Connect(function() -- Line: 529
            -- upvalues: u110 (copy), u57 (ref), u67 (ref), u78 (ref)
            u57 = u110.key;
            u67 = "";
            u78();
        end);
        u64[u110.key] = v117;
    end;

    u78 = function() -- Line: 533
        -- upvalues: paintHeader (copy), paintBranches (copy), ScrollingFrame (copy), u64 (copy), u65 (copy), u66 (copy), u55 (ref), u58 (ref), u36 (copy), u63 (ref), Color3_fromRGB_ret2 (ref), FONT_SEMI (ref), FONT (ref), branchSpent (copy), u2 (ref), Color3_fromRGB_ret (ref), tierHasPoints (copy), ACCENT (ref), Color3_fromRGB_ret10 (ref), buildCard (copy), u61 (ref), GameConsole (ref), u79 (ref)
        paintHeader();
        paintBranches();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            child:Destroy();
        end;

        table.clear(u64);
        table.clear(u65);
        local v121 = u66.cardHeight + u66.gap;
        local header = u66.header;
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, header + 5 * v121 - u66.gap + 10);
        local v122;

        if u55 == nil then
            v122 = false;
        else
            v122 = not u55.loading;
        end;

        if v122 then
            local v123;

            if u66.singleBranch then
                v123 = { u58 };
            else
                v123 = u36.BRANCHES;
            end;

            if not u66.singleBranch then
                for i, v in ipairs(v123) do
                    local math_max_ret = math.max(12, u63.text - 2);
                    local TextLabel7 = Instance.new("TextLabel");
                    TextLabel7.Name = "Header_" .. v;
                    TextLabel7.BackgroundTransparency = 1;
                    TextLabel7.FontFace = FONT_SEMI or FONT;
                    TextLabel7.Text = "";
                    TextLabel7.TextSize = math_max_ret;
                    TextLabel7.TextColor3 = Color3_fromRGB_ret2;
                    TextLabel7.TextStrokeTransparency = 1;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel7.ZIndex = 4;
                    TextLabel7.Parent = ScrollingFrame;
                    TextLabel7.RichText = true;
                    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
                    TextLabel7.Text = string.format("%s  <font color=\"%s\">%d</font>", u36.BRANCH_NAMES[v], "#b0d2e0", (branchSpent(v)));
                    TextLabel7.Position = UDim2.fromOffset(u66.gutter + (i - 1) * (u66.colWidth + 10), 0);
                    TextLabel7.Size = UDim2.fromOffset(u66.colWidth, header - 4);
                end;
            end;

            for i, v in ipairs(u2) do
                local v124 = ((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level) >= (i > 4 and 40 or u36.TierLevel(i));
                local math_max_ret = math.max(11, u63.text - 3);
                local v125;

                if v124 then
                    v125 = Color3_fromRGB_ret2;
                else
                    v125 = Color3_fromRGB_ret;
                end;

                local TextLabel7 = Instance.new("TextLabel");
                TextLabel7.Name = "Tier" .. i;
                TextLabel7.BackgroundTransparency = 1;
                TextLabel7.FontFace = FONT_SEMI or FONT;
                TextLabel7.Text = v;
                TextLabel7.TextSize = math_max_ret;
                TextLabel7.TextColor3 = v125;
                TextLabel7.TextStrokeTransparency = 1;
                TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel7.ZIndex = 4;
                TextLabel7.Parent = ScrollingFrame;
                TextLabel7.Position = UDim2.fromOffset(0, header + (i - 1) * v121);
                TextLabel7.Size = UDim2.fromOffset(u66.gutter - 4, u66.cardHeight);
            end;

            for i, v in ipairs(v123) do
                local v126 = u66.gutter + (i - 1) * (u66.colWidth + 10);
                local v127 = v126 + math.floor(u66.colWidth / 2);
                local v128 = v;

                for i2 = 1, 4 do
                    local v129;

                    if tierHasPoints(v128, i2 + 1) then
                        v129 = ACCENT;
                    else
                        v129 = Color3_fromRGB_ret10;
                    end;

                    local Frame5 = Instance.new("Frame");
                    Frame5.Name = "Rail";
                    Frame5.BackgroundTransparency = 1;
                    Frame5.BorderSizePixel = 0;
                    Frame5.Parent = ScrollingFrame;
                    Frame5.BackgroundTransparency = 0;
                    Frame5.BackgroundColor3 = v129;
                    Frame5.Position = UDim2.fromOffset(v127 - 2, header + (i2 - 1) * v121 + math.floor(u66.cardHeight / 2));
                    Frame5.Size = UDim2.fromOffset(4, v121);
                    Frame5.ZIndex = 3;
                    local _ = i2;
                end;

                for i2 = 1, 5 do
                    local v130 = i2;
                    local v131 = {};

                    for _, v2 in ipairs(u36.NODES) do
                        if v2.branch == v128 and v2.tier == v130 then
                            table.insert(v131, v2);
                        end;
                    end;

                    local v132 = v126 + math.floor((u66.colWidth - (#v131 * u66.cardWidth + (#v131 - 1) * 8)) / 2);

                    for i3, v2 in ipairs(v131) do
                        buildCard(v2, v132 + (i3 - 1) * (u66.cardWidth + 8), header + (v130 - 1) * v121);
                    end;
                end;
            end;
        end;

        local v133;

        if u66.singleBranch then
            v133 = u63.text - 1;
        else
            v133 = u63.text - 3;
        end;

        for i = math.clamp(v133, 11, 14), 9, -1 do
            local v134 = i;
            local v135 = true;

            for _, v in ipairs(u65) do
                v.TextSize = v134;

                if not v.TextFits then
                    v135 = false;
                end;
            end;

            if v135 then
                break;
            end;
        end;

        task.defer(function() -- Line: 591
            -- upvalues: ScrollingFrame (ref), CanvasPosition (copy)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);

        if u61 and u64[u61] then
            GameConsole.Pop(u64[u61], 1.15);
            u61 = nil;
        end;

        u79();
    end;

    local function layout(p136: table) -- Line: 599
        -- upvalues: u63 (ref), u66 (copy), Frame (copy), u39 (copy), u40 (copy), u43 (copy), u45 (copy), u46 (copy), u94 (ref), u42 (copy), placePoints (copy), u47 (copy), Frame2 (copy), u36 (copy), u48 (copy), ScrollingFrame (copy), u51 (copy), u52 (copy), Frame3 (copy), TextLabel2 (copy), TextLabel3 (copy), TextLabel4 (copy), Frame4 (copy), u53 (copy), u54 (copy), TextLabel6 (copy), ScrollingFrame2 (copy), TextLabel5 (copy), u78 (ref)
        u63 = p136;
        local width = p136.width;
        local height = p136.height;
        local v137 = height < 460 and true or width < 760;
        local v138 = width >= 520;
        local v139 = v137 or width < 960;
        u66.compact = v137;
        u66.split = v138;
        u66.singleBranch = v139;
        local v140 = v137 and 38 or 46;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width, v140);
        local v141 = 6;

        if u39.Visible then
            local v142 = v137 and 78 or 96;
            u39.Size = UDim2.fromOffset(v142, v140 - 4);
            u39.Position = UDim2.fromOffset(v141, 2);
            u40.TextSize = math.max(12, p136.text - 1);
            v141 = v141 + (v142 + 10);
        end;

        local v143 = width - 6;

        if u43.Visible then
            local v144 = v140 - 4;
            u43.Size = UDim2.fromOffset(v144, v144);
            u43.Position = UDim2.fromOffset(v143 - math.round(v144 / 2), (math.round(v140 / 2)));
            v143 = v143 - (v144 + 8);
        end;

        local v145 = v137 and 104 or 148;
        u45.Size = UDim2.fromOffset(v145, v140 - 6);
        u45.Position = UDim2.fromOffset(v143, (math.round(v140 / 2)));
        local v146 = p136.text + 4;
        u46.Size = UDim2.new(1, -12, 0, v146);
        u46.Position = UDim2.fromOffset(6, math.floor((v140 - 6 - v146) / 2) - 1);
        u94 = {
            leftCursor = v141,
            rightEdge = v143,
            topH = v140,
            resetW = v145
        };
        local v147;

        if v137 then
            v147 = math.max(15, p136.text + 1);
        else
            v147 = p136.head + 2;
        end;

        u42.TextSize = v147;
        placePoints();
        local v148 = v140 + (v137 and 4 or 8);
        local math_max_ret = math.max(160, height - v148);
        u47.Position = UDim2.fromOffset(0, v148);
        u47.Size = UDim2.fromOffset(width, math_max_ret);
        local v149 = v137 and 8 or 14;
        local v150 = v149 + 7;
        local v151 = v149 + 7;
        local v152 = width - 16 - v149 * 2;
        local v153 = math_max_ret - 16 - v149 * 2;
        local v154, v155, v156, v157;

        if v138 then
            local v158 = v137 and 8 or 12;
            local v159;

            if v137 then
                local math_round_ret = math.round(v152 * 0.4);
                v159 = math.clamp(math_round_ret, 210, 300);
            else
                local math_round_ret = math.round(v152 * 0.34);
                v159 = math.clamp(math_round_ret, 260, 360);
            end;

            v154 = v152 - v159 - v158;
            v155 = v150 + v154 + v158;
            v156 = v151;
            v157 = v153;
            v152 = v159;
        else
            local math_round_ret = math.round(v153 * 0.38);
            v157 = math.clamp(math_round_ret, 140, 200);
            v153 = math.max(120, v153 - v157 - 8);
            v156 = v151 + v153 + 8;
            v154 = v152;
            v155 = v150;
        end;

        Frame2.Position = UDim2.fromOffset(v150, v151);
        Frame2.Size = UDim2.fromOffset(v154, v153);
        local v160 = 0;

        if v139 then
            local math_floor_ret = math.floor((v154 - 12) / 3);
            local v161 = v137 and 34 or 40;

            for i, v in ipairs(u36.BRANCHES) do
                local v162 = u48[v];
                v162.button.Visible = true;
                v162.button.Size = UDim2.fromOffset(math_floor_ret, v161);
                v162.button.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 6), 0);
                v162.caption.Size = UDim2.new(1, -12, 0, v146);
                v162.caption.Position = UDim2.fromOffset(6, math.floor((v161 - v146) / 2) - 1);
                v162.bar.Position = UDim2.new(0, 8, 1, -6);
                v162.bar.Size = UDim2.new(1, -16, 0, 3);
            end;

            v160 = v161 + 6;
        else
            for _, v in ipairs(u36.BRANCHES) do
                u48[v].button.Visible = false;
            end;
        end;

        local math_max_ret2 = math.max(80, v153 - v160);
        ScrollingFrame.Position = UDim2.fromOffset(0, v160);
        ScrollingFrame.Size = UDim2.fromOffset(v154, math_max_ret2);
        local math_round_ret = math.round(p136.text * 2.5);
        u66.gutter = math.max(36, math_round_ret);
        local v163 = v154 - 14;
        local v164;

        if v139 then
            v164 = v163 - u66.gutter;
        else
            v164 = math.floor((v163 - u66.gutter - 20) / 3);
        end;

        u66.colWidth = v164;
        u66.cardWidth = math.floor((u66.colWidth - 8) / 2);
        u66.gap = v137 and 10 or 12;
        u66.header = v139 and 10 or p136.text + 10;
        local math_floor_ret = math.floor((math_max_ret2 - u66.header - 4 * u66.gap - 8) / 5);
        local v165;

        if v137 then
            v165 = math.clamp(math_floor_ret, 54, 66);
        else
            v165 = math.clamp(math_floor_ret, 64, 84);
        end;

        u66.cardHeight = v165;
        u51.Position = UDim2.fromOffset(v155, v156);
        u51.Size = UDim2.fromOffset(v152, v157);
        local v166 = v137 and 10 or 14;
        local v167 = v152 - 16 - v166 * 2;
        local v168 = v166 + 8;
        local v169 = v166 + 8;
        local v170 = v137 and 44 or 56;
        u52.Position = UDim2.fromOffset(v168, v169);
        u52.Size = UDim2.fromOffset(v170, v170);
        local math_round_ret2 = math.round(v170 * 0.16);
        Frame3.Position = UDim2.fromOffset(math_round_ret2 - 1, math_round_ret2 - 2);
        Frame3.Size = UDim2.fromOffset(v170 - math_round_ret2 * 2, v170 - math_round_ret2 * 2);
        local v171 = v168 + v170 + 10;
        local math_max_ret3 = math.max(60, v167 - v170 - 10);
        local v172;

        if v137 then
            v172 = math.max(14, p136.text);
        else
            v172 = p136.head;
        end;

        TextLabel2.TextSize = v172;
        TextLabel2.Position = UDim2.fromOffset(v171, v169);
        TextLabel2.Size = UDim2.fromOffset(math_max_ret3, (math.max(20, v170 - 22)));
        TextLabel3.TextSize = math.max(11, p136.text - 3);
        TextLabel3.Position = UDim2.fromOffset(v171, v169 + v170 - 24);
        TextLabel3.Size = UDim2.fromOffset(math_max_ret3, 14);
        TextLabel4.TextSize = math.max(10, p136.text - 4);
        TextLabel4.Position = UDim2.fromOffset(v171, v169 + v170 - 11);
        TextLabel4.Size = UDim2.fromOffset(math_max_ret3, 13);
        local v173 = v169 + v170 + (v137 and 8 or 12);
        Frame4.Position = UDim2.fromOffset(v168, v173);
        Frame4.Size = UDim2.fromOffset(v167, 2);
        local v174 = v137 and 40 or 46;
        local v175 = v157 - 10 - v166 - v174;
        u53.Position = UDim2.fromOffset(v168, v175);
        u53.Size = UDim2.fromOffset(v167, v174);
        u54.Size = UDim2.new(1, -14, 0, v146);
        u54.Position = UDim2.fromOffset(7, math.floor((v174 - v146) / 2) - 1);
        TextLabel6.Position = UDim2.fromOffset(v168, v175);
        TextLabel6.Size = UDim2.fromOffset(v167, v174);
        TextLabel6.TextSize = math.max(11, p136.text - 3);
        local v176 = v173 + (v137 and 6 or 10);
        local math_max_ret4 = math.max(36, v175 - v176 - 8);
        ScrollingFrame2.Position = UDim2.fromOffset(v168, v176);
        ScrollingFrame2.Size = UDim2.fromOffset(v167, math_max_ret4);
        local v177;

        if v137 then
            v177 = math.max(12, p136.text - 2);
        else
            v177 = math.max(13, p136.text - 1);
        end;

        TextLabel5.TextSize = v177;
        u78();
    end;

    for _, v in ipairs(u36.BRANCHES) do
        u48[v].button.Activated:Connect(function() -- Line: 766
            -- upvalues: u58 (ref), v (copy), u57 (ref), u36 (copy), u55 (ref), ScrollingFrame (copy), u78 (ref)
            u58 = v;
            local v178;

            if u57 then
                v178 = u36.Node(u57);
            else
                v178 = nil;
            end;

            if not v178 or v178.branch ~= v then
                u57 = nil;

                for _, v2 in ipairs(u36.NODES) do
                    if v2.branch == v and u36.CanLearn((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level, (not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, v2.key) then
                        u57 = v2.key;
                        break;
                    end;
                end;

                if not u57 then
                    for _, v2 in ipairs(u36.NODES) do
                        if v2.branch == v then
                            u57 = v2.key;
                            break;
                        end;
                    end;
                end;
            end;

            ScrollingFrame.CanvasPosition = Vector2.zero;
            u78();
        end);
    end;

    u53.Activated:Connect(function() -- Line: 788
        -- upvalues: u59 (ref), u57 (ref), u55 (ref), u67 (ref), u79 (ref), u34 (copy)
        if not u59 and u57 then
            local v179;

            if u55 == nil then
                v179 = false;
            else
                v179 = not u55.loading;
            end;

            if v179 then
                u59 = true;
                u67 = "";
                u79();
                u34("Learn", u57);
                u79();
            end;
        end;
    end);
    u45.Activated:Connect(function() -- Line: 796
        -- upvalues: u60 (ref), u55 (ref), u56 (ref), u62 (ref), paintHeader (copy), u67 (ref), u79 (ref), u34 (copy)
        if not u60 then
            local v180;

            if u55 == nil then
                v180 = false;
            else
                v180 = not u55.loading;
            end;

            if v180 then
                if (tonumber(u55.respecIn) or 0) - (os.clock() - u56) > 0 then
                    return;
                end;

                if u62 <= os.clock() then
                    u62 = os.clock() + 4;
                    paintHeader();
                    task.delay(4, paintHeader);

                    return;
                end;

                u62 = 0;
                u60 = true;
                u67 = "";
                u79();
                u34("Respec");
                paintHeader();
            end;
        end;
    end);

    local function defaultSelection() -- Line: 812
        -- upvalues: u36 (copy), u55 (ref), u66 (copy), u58 (ref)
        for _, v in ipairs(u36.NODES) do
            if u36.CanLearn((not u55 or typeof(u55.level) ~= "number") and 1 or u55.level, (not u55 or typeof(u55.tree) ~= "table") and {} or u55.tree, v.key) and (not u66.singleBranch or v.branch == u58) then
                return v.key;
            end;
        end;

        for _, v in ipairs(u36.NODES) do
            if not u66.singleBranch or v.branch == u58 then
                return v.key;
            end;
        end;

        return nil;
    end;

    return {
        Layout = layout,

        Update = function(p181) -- Line: 826, Name: Update
            -- upvalues: u55 (ref), u56 (ref), u57 (ref), defaultSelection (copy), u78 (ref)
            u55 = p181;
            u56 = os.clock();
            local v182;

            if u55 == nil then
                v182 = false;
            else
                v182 = not u55.loading;
            end;

            if v182 and not u57 then
                u57 = defaultSelection();
            end;

            u78();
        end,

        Learned = function(p183) -- Line: 832, Name: Learned
            -- upvalues: u59 (ref), u67 (ref), u79 (ref), GameAudio (ref), u61 (ref)
            u59 = false;

            if typeof(p183) ~= "table" then
                return;
            end;

            u67 = p183.ok and "" or (typeof(p183.message) ~= "string" and "That didn\'t work. Try again." or p183.message);
            u79();
            GameAudio.Play(p183.ok and "SpliceSuccess" or "PunchLocked");

            if p183.ok and typeof(p183.which) == "string" then
                u61 = p183.which;
            end;

            u79();
        end,

        Respecced = function(p184) -- Line: 840, Name: Respecced
            -- upvalues: u60 (ref), u67 (ref), u79 (ref), GameAudio (ref), paintHeader (copy)
            u60 = false;

            if typeof(p184) ~= "table" then
                return;
            end;

            u67 = typeof(p184.message) ~= "string" and "" or p184.message;
            u79();
            GameAudio.Play(p184.ok and "SpliceSuccess" or "PunchLocked");
            paintHeader();
        end,

        PointsLeft = pointsLeft,

        Focus = function() -- Line: 848, Name: Focus
            -- upvalues: u57 (ref), u64 (copy), u39 (copy)
            if u57 and u64[u57] then
                return u64[u57];
            end;

            return u39;
        end
    };
end;

return v1;