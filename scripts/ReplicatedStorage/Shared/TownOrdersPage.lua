-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local TownOrdersConfig = require(script_Parent.TownOrdersConfig);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(228, 245, 252);
local Color3_fromRGB_ret2 = Color3.fromRGB(210, 238, 248);
local Color3_fromRGB_ret3 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret4 = Color3.fromRGB(36, 110, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(30, 91, 116);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret7 = Color3.fromRGB(12, 48, 64);
local Color3_fromRGB_ret8 = Color3.fromRGB(126, 186, 212);
local Color3_fromRGB_ret9 = Color3.fromRGB(96, 176, 206);
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 208, 110);
local Color3_fromRGB_ret11 = Color3.fromRGB(84, 204, 140);
local Color3_fromRGB_ret12 = Color3.fromRGB(126, 240, 180);
local Color3_fromRGB_ret13 = Color3.fromRGB(156, 228, 255);
local Color3_fromRGB_ret14 = Color3.fromRGB(226, 214, 255);
local Color3_fromRGB_ret15 = Color3.fromRGB(255, 168, 156);
local Color3_fromRGB_ret16 = Color3.fromRGB(18, 110, 68);
local Color3_fromRGB_ret17 = Color3.fromRGB(255, 242, 166);
local WL_ITEM_ID = TownOrdersConfig.WL_ITEM_ID;
local LUNARIUM_ITEM_ID = TownOrdersConfig.LUNARIUM_ITEM_ID;
local WAITING_ATTR = TownOrdersConfig.WAITING_ATTR;
local ATTR = TownOrdersConfig.ATTR;
local REMOTE_NAME = TownOrdersConfig.REMOTE_NAME;
local Rect_new_ret = Rect.new(9, 9, 22, 22);

local function blank(p2: userdata, p3: string, p4: number?) -- Line: 83
    local Frame = Instance.new("Frame");
    Frame.Name = p3;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p4 or 4;
    Frame.Parent = p2;

    return Frame;
end;

local function makePadding(p5: userdata, p6: number, p7: number, p8: number, p9: number) -- Line: 93
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, p6);
    UIPadding.PaddingTop = UDim.new(0, p7);
    UIPadding.PaddingRight = UDim.new(0, p8);
    UIPadding.PaddingBottom = UDim.new(0, p9);
    UIPadding.Parent = p5;

    return UIPadding;
end;

local function makeList(p10: userdata, p11: number, p12: boolean?, p13: boolean?) -- Line: 103
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p11);

    if p12 then
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    end;

    if p13 then
        UIListLayout.Wraps = true;
    end;

    UIListLayout.Parent = p10;

    return UIListLayout;
end;

local function makeLabel(p14: userdata, p15: string, p16: string, p17, p18: number, p19: boolean?, p20: number?, p21: boolean?) -- Line: 118
    -- upvalues: FONT (copy), FONT_SEMI (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p15;
    TextLabel.BackgroundTransparency = 1;
    local v22;

    if p19 then
        v22 = FONT;
    else
        v22 = FONT_SEMI;
    end;

    TextLabel.FontFace = v22;
    TextLabel.Text = p16;
    TextLabel.TextColor3 = p17;
    TextLabel.TextSize = p18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = p20 or 5;
    TextLabel.Parent = p14;

    if p21 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function shadowedHeading(p23: userdata, p24: string, p25: string, p26, p27: number, p28: number, p29: boolean?, p30: number?) -- Line: 148
    -- upvalues: makeLabel (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p24;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = p23;
    Frame.LayoutOrder = p28;

    if p30 then
        Frame.Size = UDim2.new(1, 0, 0, p30);
    else
        Frame.Size = UDim2.new(1, 0, 0, 0);
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
    end;

    local v31 = makeLabel(Frame, "Text", p25, p26, p27, true, 6, true);

    if not p29 then
        v31.Size = UDim2.fromScale(1, 1);

        return Frame, v31;
    end;

    v31.TextWrapped = true;
    v31.TextTruncate = Enum.TextTruncate.None;
    v31.TextYAlignment = Enum.TextYAlignment.Top;
    v31.AutomaticSize = Enum.AutomaticSize.Y;
    v31.Size = UDim2.new(1, 0, 0, 0);

    return Frame, v31;
end;

local function grouped(p32: number) -- Line: 179
    local string_format = string.format;
    local math_floor_ret = math.floor(p32);

    return string_format("%d", (math.max(0, math_floor_ret))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function compactNum(p33: number) -- Line: 184
    local math_floor_ret = math.floor(p33);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret < 1000 then
        return tostring(math_max_ret);
    end;

    local v34 = math_max_ret / 1000;

    if math_max_ret % 1000 == 0 then
        return string.format("%dk", (math.floor(v34)));
    end;

    return string.format("%.1fk", v34);
end;

local function formatCountdown(p35: number) -- Line: 196
    local math_floor_ret = math.floor(p35);
    local math_max_ret = math.max(0, math_floor_ret);

    if math_max_ret <= 0 then
        return "Resetting soon";
    end;

    local v36 = math_max_ret // 3600;
    local v37 = math_max_ret % 3600 // 60;

    if v36 > 0 then
        return string.format("Resets in %dh %dm", v36, v37);
    end;

    return string.format("Resets in %dm %02ds", v37, math_max_ret % 60);
end;

local function formatShortDuration(p38: number) -- Line: 210
    local math_floor_ret = math.floor(p38);
    local math_max_ret = math.max(0, math_floor_ret);
    local v39 = math_max_ret // 3600;
    local v40 = math_max_ret % 3600 // 60;

    if v39 > 0 then
        return string.format("%dh %dm", v39, v40);
    end;

    return string.format("%dm", (math.max(1, v40)));
end;

local function drawItemSprite(p41: userdata, p42: number, p43: number, p44: number) -- Line: 220
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Sprite";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p44 or 4;
    Frame.Parent = p41;
    Frame.Size = UDim2.fromOffset(p43, p43);
    local v45 = ItemAtlas[p42];

    if v45 then
        ItemIcon.Draw(Frame, v45, UDim2.fromScale(1, 1));
    end;

    for _, descendant in ipairs(Frame:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p44;
        end;
    end;

    return Frame;
end;

local function drawAssetSprite(p46: userdata, p47: string, p48: number, p49: number) -- Line: 235
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Sprite";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(p47);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Size = UDim2.fromOffset(p48, p48);
    ImageLabel.ZIndex = p49;
    ImageLabel.Parent = p46;

    return ImageLabel;
end;

local function iconTile(p50: userdata, p51: number, p52: number, p53: number) -- Line: 249
    -- upvalues: Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), drawItemSprite (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "IconTile";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p53 or 4;
    Frame.Parent = p50;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = UDim2.fromOffset(p52, p52);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "TopRim";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = p53 + 1 or 4;
    Frame2.Parent = Frame;
    Frame2.BackgroundTransparency = 0.55;
    Frame2.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Size = UDim2.new(1, 0, 0, 1);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "LeftRim";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = p53 + 1 or 4;
    Frame3.Parent = Frame;
    Frame3.BackgroundTransparency = 0.55;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame3.Position = UDim2.fromOffset(0, 1);
    Frame3.Size = UDim2.new(0, 1, 1, -1);
    local v54 = drawItemSprite(Frame, p51, math.max(22, p52 - 10), p53 + 2);
    v54.AnchorPoint = Vector2.new(0.5, 0.5);
    v54.Position = UDim2.fromScale(0.5, 0.5);

    return Frame;
end;

local function rewardChip(p55: userdata, p56: string, p57: string, p58, p59: number, p60: number, p61: any) -- Line: 275
    -- upvalues: Color3_fromRGB_ret7 (copy), makePadding (copy), drawItemSprite (copy), drawAssetSprite (copy), FONT_SEMI (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p56;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = p55;
    Frame.LayoutOrder = p60;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = UDim2.fromOffset(0, 24);
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    makePadding(Frame, 6, 0, 7, 0);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Parent = Frame;

    if typeof(p61) == "number" then
        drawItemSprite(Frame, p61, 16, 6).LayoutOrder = 1;
    elseif typeof(p61) == "string" then
        drawAssetSprite(Frame, p61, 15, 6).LayoutOrder = 1;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Value";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = p57;
    TextLabel.TextColor3 = p58;
    TextLabel.TextSize = p59;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = Frame;
    TextLabel.LayoutOrder = 2;
    TextLabel.TextTruncate = Enum.TextTruncate.None;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromOffset(0, 24);

    return Frame;
end;

local function attachFocusAndHover(u62: userdata, u63, u64) -- Line: 310
    -- upvalues: Color3_fromRGB_ret17 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FocusRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 8;
    Frame.Parent = u62;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    local v65 = {
        {
            name = "Top",
            pos = UDim2.new(0, 0, 0, 0),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Bottom",
            pos = UDim2.new(0, 0, 1, -2),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Left",
            pos = UDim2.new(0, 0, 0, 2),
            size = UDim2.new(0, 2, 1, -4)
        },
        {
            name = "Right",
            pos = UDim2.new(1, -2, 0, 2),
            size = UDim2.new(0, 2, 1, -4)
        }
    };

    for _, v in ipairs(v65) do
        local name = v.name;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = name;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 8;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret17;
        Frame2.Position = v.pos;
        Frame2.Size = v.size;
    end;

    u62.SelectionGained:Connect(function() -- Line: 329
        -- upvalues: Frame (copy)
        Frame.Visible = true;
    end);
    u62.SelectionLost:Connect(function() -- Line: 332
        -- upvalues: Frame (copy)
        Frame.Visible = false;
    end);
    u62.MouseEnter:Connect(function() -- Line: 335
        -- upvalues: u62 (copy), u64 (copy)
        if u62.Interactable then
            u62.ImageColor3 = u64;
        end;
    end);
    u62.MouseLeave:Connect(function() -- Line: 340
        -- upvalues: u62 (copy), u63 (copy)
        if u62.Interactable then
            u62.ImageColor3 = u63;
        end;
    end);
end;

local function doneStamp(p66: userdata, p67: string, p68: string, p69: number, p70) -- Line: 348
    -- upvalues: AssetImages (copy), Color3_fromRGB_ret16 (copy), Rect_new_ret (copy), makeLabel (copy), Color3_new_ret (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p67;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = Color3_fromRGB_ret16;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.Size = p70;
    ImageLabel.Selectable = false;
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = p66;
    local v71 = makeLabel(ImageLabel, "Caption", p68, Color3_new_ret, p69, true, 7, true);
    v71.TextXAlignment = Enum.TextXAlignment.Center;
    v71.Position = UDim2.fromOffset(-1, -2);
    v71.Size = UDim2.fromScale(1, 1);

    return ImageLabel;
end;

local function statusPill(p72: userdata, p73: string, p74: string, p75: number, p76) -- Line: 370
    -- upvalues: Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret3 (copy), FONT_SEMI (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p73;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 5;
    Frame.Parent = p72;
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.Size = p76;
    Frame.Selectable = false;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI;
    TextLabel.Text = p74;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextSize = p75;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = Frame;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.fromScale(1, 1);

    return Frame;
end;

local function createCard(p77: userdata, p78: string, p79, p80: number, p81: number, p82: number, p83: number, p84: number, p85: number) -- Line: 384
    -- upvalues: GameConsole (copy), makePadding (copy)
    local v86 = GameConsole.Box("ImageLabel", p77, p78, p79, 0);
    v86.LayoutOrder = p80;
    v86.Size = UDim2.new(1, 0, 0, 0);
    v86.AutomaticSize = Enum.AutomaticSize.Y;
    v86.ZIndex = 3;
    local ChatFill = v86:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 3;
    end;

    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(1240, (1 / 0));
    UISizeConstraint.Parent = v86;
    local Frame = Instance.new("Frame");
    Frame.Name = "Body";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 4;
    Frame.Parent = v86;
    Frame.Size = UDim2.new(1, 0, 0, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    makePadding(Frame, p81, p82, p83, p84);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p85);
    UIListLayout.Parent = Frame;

    return v86, Frame;
end;

function v1.mount(u87: userdata, u88: userdata, u89: table) -- Line: 416
    -- upvalues: Color3_fromRGB_ret9 (copy), makePadding (copy), InventoryChrome (copy), GameConsole (copy), FONT (copy), attachFocusAndHover (copy), GameAudio (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret10 (copy), GuiService (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret3 (copy), FONT_SEMI (copy), Color3_fromRGB_ret12 (copy), TownOrdersConfig (copy), doneStamp (copy), statusPill (copy), createCard (copy), Color3_fromRGB_ret4 (copy), formatCountdown (copy), makeLabel (copy), Color3_new_ret (copy), compactNum (copy), shadowedHeading (copy), formatShortDuration (copy), Color3_fromRGB_ret (copy), drawItemSprite (copy), drawAssetSprite (copy), WL_ITEM_ID (copy), grouped (copy), Color3_fromRGB_ret13 (copy), LUNARIUM_ITEM_ID (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), rewardChip (copy), iconTile (copy), ReplicatedStorage (copy), REMOTE_NAME (copy), ATTR (copy), WAITING_ATTR (copy), RunService (copy)
    local u90 = nil;
    local u91 = 0;
    local u92 = (-1 / 0);
    local u93 = false;
    local u94 = false;
    local u95 = nil;
    local u96 = "";
    local u97 = 0;
    local u98 = nil;
    local u99 = nil;
    local u100 = nil;
    local u101 = nil;
    local u102 = nil;
    local u103 = false;
    local u104 = {};
    local u105 = false;
    local u106 = {};
    local u107 = nil;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "List";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret9;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.Size = UDim2.fromScale(1, 1);
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = u87;
    local u108 = makePadding(ScrollingFrame, 0, 0, 10, 12);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = ScrollingFrame;

    local function track(p109: userdata) -- Line: 452
        -- upvalues: u106 (copy)
        table.insert(u106, p109);
    end;

    local function send(p110: string, p111: any) -- Line: 456
        -- upvalues: u98 (ref)
        local v112 = u98;

        if v112 then
            v112:FireServer(p110, p111);
        end;
    end;

    local function request() -- Line: 463
        -- upvalues: u98 (ref), u92 (ref), u103 (ref), u90 (ref), u93 (ref), u89 (copy), u107 (ref)
        if not u98 then
            return;
        end;

        u92 = os.clock();
        u103 = false;

        if not u90 or u90.loading == true then
            task.delay(8, function() -- Line: 468
                -- upvalues: u90 (ref), u92 (ref), u93 (ref), u89 (ref), u107 (ref)
                if (not u90 or u90.loading == true) and os.clock() - u92 >= 7.9 then
                    u93 = true;

                    if u89.shown("orders") then
                        u107();
                    end;
                end;
            end);
        end;

        local v113 = u98;

        if v113 then
            v113:FireServer("Get", nil);
        end;
    end;

    local function showNotice(p114: string, p115: boolean) -- Line: 480
        -- upvalues: u96 (ref), u97 (ref), u95 (ref), u89 (copy), u107 (ref)
        if p114 == "" then
            return;
        end;

        local os_clock_ret = os.clock();
        local v116 = (p115 and "1:" or "0:") .. p114;

        if v116 == u96 and os_clock_ret - u97 < 0.15 then
            return;
        end;

        u96 = v116;
        u97 = os_clock_ret;
        u95 = {
            ok = p115,
            text = p114,
            at = os_clock_ret
        };

        if u89.shown("orders") then
            u107();
        end;

        task.delay(4.6, function() -- Line: 493
            -- upvalues: u95 (ref), os_clock_ret (copy), u89 (ref), u107 (ref)
            if u95 and u95.at == os_clock_ret then
                u95 = nil;

                if u89.shown("orders") then
                    u107();
                end;
            end;
        end);
    end;

    local function runClaim(p117: string, p118: any) -- Line: 503
        -- upvalues: u94 (ref), u98 (ref), u107 (ref), showNotice (copy)
        if u94 then
            return;
        end;

        u94 = true;
        local v119 = u98;

        if v119 then
            v119:FireServer(p117, p118);
        end;

        u107();
        local os_clock_ret = os.clock();
        task.delay(8, function() -- Line: 509
            -- upvalues: u94 (ref), os_clock_ret (copy), showNotice (ref)
            if u94 and os.clock() - os_clock_ret >= 7.9 then
                u94 = false;
                showNotice("The server did not answer in time. Please try again.", false);
            end;
        end);
    end;

    local function remainingSeconds() -- Line: 517
        -- upvalues: u90 (ref), u91 (ref)
        local v120 = u90;

        if not v120 then
            return 0;
        end;

        local v121 = (tonumber(v120.resetIn) or 0) - (os.clock() - u91);

        return math.max(0, v121);
    end;

    local function makeActionButton(p122: userdata, p123: string, p124: string, u125: boolean, p126: number, p127, p128: number, u129: function) -- Line: 524
        -- upvalues: u94 (ref), InventoryChrome (ref), GameConsole (ref), FONT (ref), attachFocusAndHover (ref), GameAudio (ref)
        local u130 = u94 and u125;
        local v131;

        if u130 then
            v131 = InventoryChrome.ButtonColors.Disabled;
        elseif u125 then
            v131 = InventoryChrome.ButtonColors.Primary;
        else
            v131 = InventoryChrome.ButtonColors.Secondary;
        end;

        local v132;

        if u130 then
            v132 = InventoryChrome.ButtonColors.Disabled;
        else
            v132 = InventoryChrome.ButtonColors.Hover;
        end;

        local v133, v134 = GameConsole.PixelButton(p122, p123, v131);
        v133.Size = p127;
        v133.Selectable = not u130;
        v133.Interactable = not u130;
        v133.SelectionOrder = p128;
        v133.ZIndex = 6;
        v134.ZIndex = 7;
        v134.FontFace = FONT;
        v134.Text = u130 and "Claiming..." or p124;
        v134.TextSize = p126;
        attachFocusAndHover(v133, v131, v132);
        v133.Activated:Connect(function() -- Line: 550
            -- upvalues: u130 (copy), u94 (ref), u125 (copy), GameAudio (ref), u129 (copy)
            if u130 or u94 and u125 then
                return;
            end;

            GameAudio.Play(u125 and "DialogConfirm" or "Click");
            u129();
        end);

        return v133;
    end;

    local function buildFourSegmentBar(p135: userdata, p136: table, p137: number, p138: number, p139: boolean) -- Line: 558
        -- upvalues: Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret9 (ref), u104 (copy), u105 (ref), GuiService (ref), GameConsole (ref)
        local Frame = Instance.new("Frame");
        Frame.Name = "SealBar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 5;
        Frame.Parent = p135;
        Frame.LayoutOrder = p138;
        Frame.Size = UDim2.new(1, 0, 0, p137);

        for i = 1, 4 do
            local v140 = p136[i];
            local v141 = v140 and (tonumber(v140.progress) or 0) or 0;
            local v142;

            if v140 then
                local v143 = tonumber(v140.goal) or 1;
                v142 = math.max(1, v143);
            else
                v142 = 1;
            end;

            local v144;

            if v140 then
                v144 = v140.done == true and true or v142 <= v141;
            else
                v144 = false;
            end;

            local v145;

            if v140 then
                v145 = v140.claimed == true;
            else
                v145 = false;
            end;

            local v146 = v145 and "claimed" or (v144 and "ready" or "active");
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Seg" .. i;
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 5;
            Frame2.Parent = Frame;
            Frame2.BackgroundTransparency = 0;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
            local v147 = i == 1 and 0 or 2;
            Frame2.Position = UDim2.new((i - 1) / 4, v147, 0, 0);
            Frame2.Size = UDim2.new(0.25, -(v147 + (i == 4 and 0 or 2)), 1, 0);
            local v148 = (v145 or v144) and 1 or math.clamp(v141 / v142, 0, 1);
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Fill";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 6;
            Frame3.Parent = Frame2;
            Frame3.BackgroundTransparency = 0;
            local v149;

            if v145 then
                v149 = Color3_fromRGB_ret11;
            elseif v144 then
                v149 = Color3_fromRGB_ret10;
            else
                v149 = Color3_fromRGB_ret9;
            end;

            Frame3.BackgroundColor3 = v149;
            Frame3.Size = UDim2.fromScale(v148, 1);
            local v150 = u104[i];

            if p139 and (u105 and (v150 ~= nil and (v150 ~= v146 and (v146 == "ready" or v146 == "claimed")))) and GuiService.ReducedMotionEnabled ~= true then
                GameConsole.Pop(Frame2, 1.2);
            end;

            u104[i] = v146;
            local _ = i;
        end;

        return Frame;
    end;

    local function clearCards() -- Line: 606
        -- upvalues: ScrollingFrame (copy), u101 (ref), u102 (ref)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u101 = nil;
        u102 = nil;
    end;

    local function renderStateCard(p151: string, p152: boolean, p153: table) -- Line: 616
        -- upvalues: ScrollingFrame (copy), Color3_fromRGB_ret7 (ref), makePadding (ref), Color3_fromRGB_ret15 (ref), Color3_fromRGB_ret3 (ref), FONT_SEMI (ref), makeActionButton (copy), u93 (ref), request (copy), u107 (ref), u100 (ref)
        local Frame = Instance.new("Frame");
        Frame.Name = "StateCard";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = ScrollingFrame;
        Frame.LayoutOrder = 1;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame.Size = UDim2.new(1, 0, 0, 0);
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
        local UISizeConstraint = Instance.new("UISizeConstraint");
        UISizeConstraint.MaxSize = Vector2.new(1240, (1 / 0));
        UISizeConstraint.Parent = Frame;
        makePadding(Frame, 14, 12, 14, 14);
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Padding = UDim.new(0, 10);
        UIListLayout2.Parent = Frame;
        local v154;

        if p152 then
            v154 = Color3_fromRGB_ret15;
        else
            v154 = Color3_fromRGB_ret3;
        end;

        local text = p153.text;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Message";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = p151;
        TextLabel.TextColor3 = v154;
        TextLabel.TextSize = text;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 5;
        TextLabel.Parent = Frame;
        TextLabel.LayoutOrder = 1;
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel.Size = UDim2.new(1, 0, 0, 0);

        if p152 then
            local math_max_ret = math.max(44, p153.button);
            local v155 = makeActionButton(Frame, "Retry", "Retry", false, p153.text, UDim2.fromOffset(132, math_max_ret), 1, function() -- Line: 639
                -- upvalues: u93 (ref), request (ref), u107 (ref)
                u93 = false;
                request();
                u107();
            end);
            v155.LayoutOrder = 2;
            u100 = v155;
        end;
    end;

    local function renderNoticeStrip(p156: table) -- Line: 649
        -- upvalues: u95 (ref), ScrollingFrame (copy), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret15 (ref), makePadding (ref), FONT_SEMI (ref)
        local v157 = u95;

        if not v157 or os.clock() - v157.at > 4.5 then
            return;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "NoticeStrip";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 4;
        Frame.Parent = ScrollingFrame;
        Frame.LayoutOrder = 0;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret7;
        Frame.Size = UDim2.new(1, 0, 0, 0);
        Frame.AutomaticSize = Enum.AutomaticSize.Y;
        local UISizeConstraint = Instance.new("UISizeConstraint");
        UISizeConstraint.MaxSize = Vector2.new(1240, (1 / 0));
        UISizeConstraint.Parent = Frame;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Accent";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.ZIndex = 5;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        local v158;

        if v157.ok then
            v158 = Color3_fromRGB_ret12;
        else
            v158 = Color3_fromRGB_ret15;
        end;

        Frame2.BackgroundColor3 = v158;
        Frame2.Position = UDim2.fromOffset(0, 0);
        Frame2.Size = UDim2.new(0, 3, 1, 0);
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Inner";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 5;
        Frame3.Parent = Frame;
        Frame3.Size = UDim2.new(1, 0, 0, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        makePadding(Frame3, 11, 8, 10, 8);
        local text = v157.text;
        local v159;

        if v157.ok then
            v159 = Color3_fromRGB_ret12;
        else
            v159 = Color3_fromRGB_ret15;
        end;

        local math_max_ret = math.max(12, p156.text - 1);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Text";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI;
        TextLabel.Text = text;
        TextLabel.TextColor3 = v159;
        TextLabel.TextSize = math_max_ret;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = Frame3;
        TextLabel.TextWrapped = true;
        TextLabel.TextTruncate = Enum.TextTruncate.None;
        TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel.Size = UDim2.new(1, 0, 0, 0);
    end;

    local function draw(p160: table) -- Line: 691
        -- upvalues: clearCards (copy), u100 (ref), UIListLayout (copy), u108 (copy), renderNoticeStrip (copy), u90 (ref), u93 (ref), renderStateCard (copy), TownOrdersConfig (ref), makeActionButton (copy), runClaim (copy), doneStamp (ref), statusPill (ref), createCard (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret7 (ref), makePadding (ref), formatCountdown (ref), u91 (ref), Color3_fromRGB_ret10 (ref), FONT_SEMI (ref), u101 (ref), makeLabel (ref), Color3_new_ret (ref), buildFourSegmentBar (copy), compactNum (ref), shadowedHeading (ref), formatShortDuration (ref), Color3_fromRGB_ret (ref), u102 (ref), FONT (ref), drawItemSprite (ref), drawAssetSprite (ref), WL_ITEM_ID (ref), grouped (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret13 (ref), LUNARIUM_ITEM_ID (ref), Color3_fromRGB_ret14 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret9 (ref), rewardChip (ref), u89 (copy), u98 (ref), iconTile (ref), u105 (ref)
        clearCards();
        u100 = nil;
        local width = p160.width;
        local v161 = p160.height < 240;
        local v162 = not v161 and width < 420;
        local v163 = width < 480;
        local math_max_ret = math.max(44, p160.button);
        local text = p160.text;
        local head = p160.head;
        UIListLayout.Padding = UDim.new(0, v161 and 6 or (v162 and 8 or 10));
        u108.PaddingRight = UDim.new(0, 10);
        u108.PaddingBottom = UDim.new(0, v161 and 8 or 12);
        renderNoticeStrip(p160);
        local v164 = u90;

        if not v164 or v164.loading == true then
            renderStateCard(u93 and "Could not load Town Orders. Check your connection and try again." or "Loading today\'s Town Orders...", u93, p160);

            return;
        end;

        local v165 = typeof(v164.orders) ~= "table" and {} or v164.orders;

        if #v165 == 0 then
            renderStateCard("No Town Orders found for today. Tap Retry to refresh.", true, p160);

            return;
        end;

        local u166 = 0;
        local u167 = 0;

        for _, v in ipairs(v165) do
            local v168 = tonumber(v.progress) or 0;
            local v169 = tonumber(v.goal) or 1;
            local math_max_ret2 = math.max(1, v169);
            local v170 = v.claimed == true;

            if v.done == true and true or math_max_ret2 <= v168 then
                u166 = u166 + 1;

                if not v170 then
                    u167 = u167 + 1;
                end;
            end;
        end;

        local u171 = v164.bonusClaimed == true;
        local u172;

        if v164.bonusReady == true then
            u172 = true;
        elseif u166 >= 4 then
            u172 = not u171;
        else
            u172 = false;
        end;

        local u173 = u167 + (u172 and 1 or 0);
        local v174;

        if u166 >= 4 then
            if u171 then
                v174 = u167 == 0;
            else
                v174 = u171;
            end;
        else
            v174 = false;
        end;

        local v175;

        if typeof(v164.bonus) == "table" then
            v175 = v164.bonus;
        else
            v175 = TownOrdersConfig.BONUS;
        end;

        local v176;

        if typeof(v164.cap) == "table" then
            v176 = v164.cap;
        else
            v176 = TownOrdersConfig.DAILY_CAP;
        end;

        local u177 = tonumber(v175.wl) or TownOrdersConfig.BONUS.wl;
        local u178 = tonumber(v175.gems) or TownOrdersConfig.BONUS.gems;
        local u179 = tonumber(v175.lunarium) or TownOrdersConfig.BONUS.lunarium;
        local u180 = tonumber(v175.xp) or TownOrdersConfig.BONUS.xp;
        local v181 = tonumber(v176.wl) or TownOrdersConfig.DAILY_CAP.wl;
        local v182 = tonumber(v176.gems) or TownOrdersConfig.DAILY_CAP.gems;
        local u183 = nil;
        local u184 = nil;

        local function placeSummaryCta(p185: userdata, p186, p187, p188, p189: number?) -- Line: 757
            -- upvalues: u173 (copy), u167 (ref), u172 (copy), makeActionButton (ref), text (copy), runClaim (ref), u183 (ref), u171 (copy), doneStamp (ref), statusPill (ref), u166 (ref)
            local v190;

            if u173 >= 1 then
                local v191;

                if u173 >= 2 then
                    v191 = string.format("Claim All (%d)", u173);
                else
                    v191 = u167 == 0 and u172 and "Claim Bonus" or "Claim 1 Ready";
                end;

                v190 = makeActionButton(p185, "SummaryCTA", v191, true, text, p186, 1, function() -- Line: 764
                    -- upvalues: runClaim (ref)
                    runClaim("ClaimAll", nil);
                end);
                u183 = v190;
            elseif u171 then
                v190 = doneStamp(p185, "BonusClaimed", "Bonus Claimed", math.max(12, text - 1), p186);
            else
                v190 = statusPill(p185, "BonusPending", string.format("%d / 4 for Bonus", u166), math.max(12, text - 1), p186);
            end;

            if p188 then
                v190.AnchorPoint = p188;
            end;

            if p187 then
                v190.Position = p187;
            end;

            if p189 then
                v190.LayoutOrder = p189;
            end;

            return v190;
        end;

        if v161 then
            local _, v192 = createCard(ScrollingFrame, "Summary", Color3_fromRGB_ret4, 1, 14, 8, 17, 10, 2);
            local Frame = Instance.new("Frame");
            Frame.Name = "HeaderRow";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 5;
            Frame.Parent = v192;
            Frame.LayoutOrder = 1;
            Frame.Size = UDim2.new(1, 0, 0, 20);
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Countdown";
            Frame2.BackgroundTransparency = 1;
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = 5;
            Frame2.Parent = Frame;
            Frame2.BackgroundTransparency = 0;
            Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame2.AnchorPoint = Vector2.new(1, 0.5);
            Frame2.Position = UDim2.new(1, 0, 0.5, 0);
            Frame2.Size = UDim2.fromOffset(0, 18);
            Frame2.AutomaticSize = Enum.AutomaticSize.X;
            makePadding(Frame2, 6, 0, 6, 0);
            local v193 = u90;
            local v194;

            if v193 then
                local v195 = (tonumber(v193.resetIn) or 0) - (os.clock() - u91);
                v194 = math.max(0, v195);
            else
                v194 = 0;
            end;

            local v196 = formatCountdown(v194);
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Text";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v196;
            TextLabel.TextColor3 = Color3_fromRGB_ret10;
            TextLabel.TextSize = 11;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.Parent = Frame2;
            TextLabel.TextTruncate = Enum.TextTruncate.None;
            TextLabel.AutomaticSize = Enum.AutomaticSize.X;
            TextLabel.Size = UDim2.fromOffset(0, 18);
            u101 = TextLabel;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "TitleHolder";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = 5;
            Frame3.Parent = Frame;
            Frame3.Position = UDim2.fromOffset(0, 0);
            Frame3.Size = UDim2.new(1, -142, 1, 0);
            makeLabel(Frame3, "Title", string.format("Daily Town Orders  %d/4", u166), Color3_new_ret, 14, true, 6, true).Size = UDim2.fromScale(1, 1);
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "MainRow";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.ZIndex = 5;
            Frame4.Parent = v192;
            Frame4.LayoutOrder = 2;
            Frame4.Size = UDim2.new(1, 0, 0, 44);
            placeSummaryCta(Frame4, UDim2.fromOffset(136, 44), UDim2.new(1, 0, 0.5, 0), Vector2.new(1, 0.5), nil);
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "LeftCol";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.ZIndex = 5;
            Frame5.Parent = Frame4;
            Frame5.Position = UDim2.fromOffset(0, 0);
            Frame5.Size = UDim2.new(1, -146, 1, 0);
            buildFourSegmentBar(Frame5, v165, 8, 1, true).Position = UDim2.fromOffset(0, 3);
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "CompactBonus";
            Frame6.BackgroundTransparency = 1;
            Frame6.BorderSizePixel = 0;
            Frame6.ZIndex = 5;
            Frame6.Parent = Frame5;
            Frame6.BackgroundTransparency = 0;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame6.Position = UDim2.fromOffset(0, 15);
            Frame6.Size = UDim2.new(1, 0, 0, 26);
            makePadding(Frame6, 8, 0, 8, 0);
            local string_format = string.format;
            local math_floor_ret = math.floor(u178);
            local math_max_ret2 = math.max(0, math_floor_ret);
            local v197;

            if math_max_ret2 >= 1000 then
                local v198 = math_max_ret2 / 1000;

                if math_max_ret2 % 1000 == 0 then
                    v197 = string.format("%dk", (math.floor(v198)));
                else
                    v197 = string.format("%.1fk", v198);
                end;
            else
                v197 = tostring(math_max_ret2);
            end;

            local v199 = string_format("<font color=\"#FFD06E\"><b>4/4:</b> +%d WL</font> <font color=\"#BEDEEA\">·</font> <font color=\"#7EF0B4\">%s G</font> <font color=\"#BEDEEA\">·</font> <font color=\"#9CE4FF\">%d Lu</font> <font color=\"#BEDEEA\">·</font> <font color=\"#E2D6FF\">%s XP</font>", u177, v197, u179, compactNum(u180));
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT_SEMI;
            TextLabel2.Text = v199;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.TextSize = 12;
            TextLabel2.TextStrokeTransparency = 1;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel2.ZIndex = 6;
            TextLabel2.Parent = Frame6;
            TextLabel2.RichText = true;
            TextLabel2.Size = UDim2.fromScale(1, 1);
        else
            local _, v200 = createCard(ScrollingFrame, "Summary", Color3_fromRGB_ret4, 1, 17, 15, 20, 17, 8);

            if v162 then
                shadowedHeading(v200, "TitleRow", "Daily Town Orders", Color3_new_ret, head + 2, 1, false, head + 6);
                local Frame = Instance.new("Frame");
                Frame.Name = "CountdownRow";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = v200;
                Frame.LayoutOrder = 2;
                Frame.Size = UDim2.new(1, 0, 0, 24);
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Countdown";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = Frame;
                Frame2.BackgroundTransparency = 0;
                Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
                Frame2.Size = UDim2.fromOffset(0, 24);
                Frame2.AutomaticSize = Enum.AutomaticSize.X;
                makePadding(Frame2, 8, 0, 8, 0);
                local v201 = u90;
                local v202;

                if v201 then
                    local v203 = (tonumber(v201.resetIn) or 0) - (os.clock() - u91);
                    v202 = math.max(0, v203);
                else
                    v202 = 0;
                end;

                local v204 = formatCountdown(v202);
                local math_max_ret2 = math.max(12, text - 1);
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Text";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = FONT_SEMI;
                TextLabel.Text = v204;
                TextLabel.TextColor3 = Color3_fromRGB_ret10;
                TextLabel.TextSize = math_max_ret2;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.ZIndex = 6;
                TextLabel.Parent = Frame2;
                TextLabel.TextTruncate = Enum.TextTruncate.None;
                TextLabel.AutomaticSize = Enum.AutomaticSize.X;
                TextLabel.Size = UDim2.fromOffset(0, 24);
                u101 = TextLabel;
            else
                local Frame = Instance.new("Frame");
                Frame.Name = "TopRow";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = v200;
                Frame.LayoutOrder = 1;
                Frame.Size = UDim2.new(1, 0, 0, (math.max(head + 6, 26)));
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Countdown";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = Frame;
                Frame2.BackgroundTransparency = 0;
                Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
                Frame2.AnchorPoint = Vector2.new(1, 0.5);
                Frame2.Position = UDim2.new(1, 0, 0.5, 0);
                Frame2.Size = UDim2.fromOffset(0, 24);
                Frame2.AutomaticSize = Enum.AutomaticSize.X;
                makePadding(Frame2, 8, 0, 8, 0);
                local v205 = u90;
                local v206;

                if v205 then
                    local v207 = (tonumber(v205.resetIn) or 0) - (os.clock() - u91);
                    v206 = math.max(0, v207);
                else
                    v206 = 0;
                end;

                local v208 = formatCountdown(v206);
                local math_max_ret2 = math.max(12, text - 1);
                local TextLabel = Instance.new("TextLabel");
                TextLabel.Name = "Text";
                TextLabel.BackgroundTransparency = 1;
                TextLabel.FontFace = FONT_SEMI;
                TextLabel.Text = v208;
                TextLabel.TextColor3 = Color3_fromRGB_ret10;
                TextLabel.TextSize = math_max_ret2;
                TextLabel.TextStrokeTransparency = 1;
                TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel.ZIndex = 6;
                TextLabel.Parent = Frame2;
                TextLabel.TextTruncate = Enum.TextTruncate.None;
                TextLabel.AutomaticSize = Enum.AutomaticSize.X;
                TextLabel.Size = UDim2.fromOffset(0, 24);
                u101 = TextLabel;
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "TitleHolder";
                Frame3.BackgroundTransparency = 1;
                Frame3.BorderSizePixel = 0;
                Frame3.ZIndex = 5;
                Frame3.Parent = Frame;
                Frame3.Size = UDim2.new(1, -160, 1, 0);
                makeLabel(Frame3, "Title", "Daily Town Orders", Color3_new_ret, head + 2, true, 6, true).Size = UDim2.fromScale(1, 1);
            end;

            local Frame = Instance.new("Frame");
            Frame.Name = "MetaRow";
            Frame.BackgroundTransparency = 1;
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = 5;
            Frame.Parent = v200;
            Frame.LayoutOrder = 3;
            Frame.Size = UDim2.new(1, 0, 0, text + 4);
            local v209;

            if v174 then
                local string_format = string.format;
                local v210 = u90;
                local v211;

                if v210 then
                    local v212 = (tonumber(v210.resetIn) or 0) - (os.clock() - u91);
                    v211 = math.max(0, v212);
                else
                    v211 = 0;
                end;

                v209 = string_format("All 4 Town Orders complete. New contracts in %s.", formatShortDuration(v211));
            else
                v209 = string.format("%d / 4 Orders Complete", u166);
            end;

            local v213 = not v162 and not v174;
            local v214;

            if v174 then
                v214 = Color3_fromRGB_ret;
            else
                v214 = Color3_new_ret;
            end;

            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Progress";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = FONT_SEMI;
            TextLabel.Text = v209;
            TextLabel.TextColor3 = v214;
            TextLabel.TextSize = text;
            TextLabel.TextStrokeTransparency = 1;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 6;
            TextLabel.Parent = Frame;
            TextLabel.Size = UDim2.new(1, v213 and -200 or 0, 1, 0);

            if v174 then
                u102 = TextLabel;
            end;

            if v213 then
                local string_format_ret = string.format("Daily Cap: %d WL · %s Gems", v181, compactNum(v182));
                local math_max_ret2 = math.max(12, text - 1);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "DailyCap";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT_SEMI;
                TextLabel2.Text = string_format_ret;
                TextLabel2.TextColor3 = Color3_fromRGB_ret;
                TextLabel2.TextSize = math_max_ret2;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 6;
                TextLabel2.Parent = Frame;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel2.AnchorPoint = Vector2.new(1, 0);
                TextLabel2.Position = UDim2.fromScale(1, 0);
                TextLabel2.Size = UDim2.new(0, 200, 1, 0);
            end;

            buildFourSegmentBar(v200, v165, 12, 4, true);

            local function buildBonusStrip(p215: userdata, p216, p217: number?) -- Line: 939
                -- upvalues: Color3_fromRGB_ret7 (ref), makePadding (ref), Color3_fromRGB_ret10 (ref), text (copy), FONT (ref), drawItemSprite (ref), drawAssetSprite (ref), FONT_SEMI (ref), u177 (copy), WL_ITEM_ID (ref), grouped (ref), u178 (copy), Color3_fromRGB_ret12 (ref), u179 (copy), Color3_fromRGB_ret13 (ref), LUNARIUM_ITEM_ID (ref), u180 (copy), Color3_fromRGB_ret14 (ref)
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "BonusStrip";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = p215;
                Frame2.BackgroundTransparency = 0;
                Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
                Frame2.Size = p216;
                Frame2.AutomaticSize = Enum.AutomaticSize.Y;

                if p217 then
                    Frame2.LayoutOrder = p217;
                end;

                makePadding(Frame2, 8, 6, 8, 6);
                local UIListLayout2 = Instance.new("UIListLayout");
                UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout2.Padding = UDim.new(0, 6);
                UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
                UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
                UIListLayout2.Wraps = true;
                UIListLayout2.Parent = Frame2;
                local math_max_ret2 = math.max(12, text - 1);
                local TextLabel2 = Instance.new("TextLabel");
                TextLabel2.Name = "Prefix";
                TextLabel2.BackgroundTransparency = 1;
                TextLabel2.FontFace = FONT;
                TextLabel2.Text = "4/4 Bonus:";
                TextLabel2.TextColor3 = Color3_fromRGB_ret10;
                TextLabel2.TextSize = math_max_ret2;
                TextLabel2.TextStrokeTransparency = 1;
                TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel2.ZIndex = 6;
                TextLabel2.Parent = Frame2;
                TextLabel2.LayoutOrder = 1;
                TextLabel2.TextTruncate = Enum.TextTruncate.None;
                TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
                TextLabel2.Size = UDim2.fromOffset(0, 22);
                local math_max_ret3 = math.max(12, text - 1);

                local function inlineReward(p218: string, p219: string, p220, p221: number, p222: any) -- Line: 956
                    -- upvalues: Frame2 (copy), drawItemSprite (ref), drawAssetSprite (ref), math_max_ret3 (copy), FONT_SEMI (ref)
                    local Frame3 = Instance.new("Frame");
                    Frame3.Name = p218;
                    Frame3.BackgroundTransparency = 1;
                    Frame3.BorderSizePixel = 0;
                    Frame3.ZIndex = 6;
                    Frame3.Parent = Frame2;
                    Frame3.LayoutOrder = p221;
                    Frame3.Size = UDim2.fromOffset(0, 22);
                    Frame3.AutomaticSize = Enum.AutomaticSize.X;
                    local UIListLayout3 = Instance.new("UIListLayout");
                    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
                    UIListLayout3.Padding = UDim.new(0, 4);
                    UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
                    UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
                    UIListLayout3.Parent = Frame3;

                    if typeof(p222) == "number" then
                        drawItemSprite(Frame3, p222, 15, 6).LayoutOrder = 1;
                    elseif typeof(p222) == "string" then
                        drawAssetSprite(Frame3, p222, 14, 6).LayoutOrder = 1;
                    end;

                    local TextLabel3 = Instance.new("TextLabel");
                    TextLabel3.Name = "Text";
                    TextLabel3.BackgroundTransparency = 1;
                    TextLabel3.FontFace = FONT_SEMI;
                    TextLabel3.Text = p219;
                    TextLabel3.TextColor3 = p220;
                    TextLabel3.TextSize = math_max_ret3;
                    TextLabel3.TextStrokeTransparency = 1;
                    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel3.ZIndex = 6;
                    TextLabel3.Parent = Frame3;
                    TextLabel3.LayoutOrder = 2;
                    TextLabel3.TextTruncate = Enum.TextTruncate.None;
                    TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
                    TextLabel3.Size = UDim2.fromOffset(0, 22);
                end;

                inlineReward("BonusWL", string.format("+%d WL", u177), Color3_fromRGB_ret10, 2, WL_ITEM_ID);
                inlineReward("BonusGems", string.format("+%s Gems", grouped(u178)), Color3_fromRGB_ret12, 3, "cash_icon_overlay.png");
                inlineReward("BonusLu", string.format("+%d Lunarium", u179), Color3_fromRGB_ret13, 4, LUNARIUM_ITEM_ID);
                inlineReward("BonusXP", string.format("+%s XP", grouped(u180)), Color3_fromRGB_ret14, 5, nil);

                return Frame2;
            end;

            if v162 then
                buildBonusStrip(v200, UDim2.new(1, 0, 0, 0), 5);
                placeSummaryCta(v200, UDim2.new(1, 0, 0, math_max_ret), nil, nil, 6);
            else
                local v223 = width >= 620 and 148 or 136;
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "BottomRow";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = v200;
                Frame2.LayoutOrder = 5;
                Frame2.Size = UDim2.new(1, 0, 0, 0);
                Frame2.AutomaticSize = Enum.AutomaticSize.Y;
                local UISizeConstraint = Instance.new("UISizeConstraint");
                UISizeConstraint.MinSize = Vector2.new(0, math_max_ret);
                UISizeConstraint.Parent = Frame2;
                local v224 = buildBonusStrip(Frame2, UDim2.new(1, -(v223 + 10), 0, 0), nil);
                local UISizeConstraint2 = Instance.new("UISizeConstraint");
                UISizeConstraint2.MinSize = Vector2.new(0, math_max_ret);
                UISizeConstraint2.Parent = v224;
                placeSummaryCta(Frame2, UDim2.fromOffset(v223, math_max_ret), UDim2.new(1, 0, 0.5, 0), Vector2.new(1, 0.5), nil);
            end;
        end;

        local math_max_ret2 = math.max(11, text - 2);

        for i, v in ipairs(v165) do
            local u225 = tonumber(v.slot) or i;
            local v226 = tostring(v.profession or "Order");
            local v227;

            if typeof(v.objective) == "string" and v.objective ~= "" then
                v227 = v.objective;
            else
                v227 = tostring(v.title or "Daily Contract");
            end;

            local string_format_ret = string.format("%s: %s", v226, v227);
            local v228 = tostring(v.tip or "");
            local v229 = tonumber(v.icon) or TownOrdersConfig.BOARD_ICON;
            local v230 = tonumber(v.progress) or 0;
            local math_max_ret3 = math.max(0, v230);
            local v231 = tonumber(v.goal) or 1;
            local math_max_ret4 = math.max(1, v231);
            local u232 = v.done == true and true or math_max_ret4 <= math_max_ret3;
            local u233 = v.claimed == true;

            if u232 then
                u232 = not u233;
            end;

            local u234 = tostring(v.goAction or "home");
            local u235 = (typeof(v.goLabel) ~= "string" or v.goLabel == "") and "Go" or v.goLabel;
            local u236 = tonumber(v.wl) or 0;
            local u237 = tonumber(v.gems) or 0;
            local u238 = tonumber(v.xp) or 0;
            local u239 = tonumber(v.roleXp) or (tonumber(v.profXp) or 0);
            local u240 = typeof(v.roleLabel) ~= "string" and "" or v.roleLabel;
            local v241;

            if u233 then
                v241 = Color3_fromRGB_ret5;
            else
                v241 = Color3_fromRGB_ret4;
            end;

            local v242;

            if u233 then
                v242 = Color3_fromRGB_ret2;
            else
                v242 = Color3_fromRGB_ret;
            end;

            local _, v243 = createCard(ScrollingFrame, "Order_" .. u225, v241, i + 1, v161 and 14 or 17, v161 and 11 or 14, v161 and 17 or 20, v161 and 12 or 16, v161 and 5 or 6);

            local function buildProgressRow(p244: userdata, p245: number) -- Line: 1045
                -- upvalues: grouped (ref), math_max_ret3 (copy), math_max_ret4 (copy), u232 (copy), u233 (copy), Color3_fromRGB_ret7 (ref), makePadding (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret10 (ref), text (copy), FONT (ref), Color3_new_ret (ref), FONT_SEMI (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret9 (ref)
                local Frame = Instance.new("Frame");
                Frame.Name = "ProgressRow";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = p244;
                Frame.LayoutOrder = p245;
                Frame.Size = UDim2.new(1, 0, 0, 20);
                local string_format_ret2 = string.format("%s / %s", grouped((math.min(math_max_ret3, math_max_ret4))), grouped(math_max_ret4));
                local v246;

                if u232 or u233 then
                    local Frame2 = Instance.new("Frame");
                    Frame2.Name = "CountPill";
                    Frame2.BackgroundTransparency = 1;
                    Frame2.BorderSizePixel = 0;
                    Frame2.ZIndex = 5;
                    Frame2.Parent = Frame;
                    Frame2.BackgroundTransparency = 0;
                    Frame2.BackgroundColor3 = Color3_fromRGB_ret7;
                    Frame2.AnchorPoint = Vector2.new(1, 0.5);
                    Frame2.Position = UDim2.new(1, 0, 0.5, 0);
                    Frame2.Size = UDim2.fromOffset(0, 20);
                    Frame2.AutomaticSize = Enum.AutomaticSize.X;
                    makePadding(Frame2, 6, 0, 6, 0);
                    local v247;

                    if u233 then
                        v247 = Color3_fromRGB_ret12;
                    else
                        v247 = Color3_fromRGB_ret10;
                    end;

                    local math_max_ret5 = math.max(11, text - 2);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Count";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT;
                    TextLabel.Text = string_format_ret2;
                    TextLabel.TextColor3 = v247;
                    TextLabel.TextSize = math_max_ret5;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 6;
                    TextLabel.Parent = Frame2;
                    TextLabel.TextTruncate = Enum.TextTruncate.None;
                    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
                    TextLabel.Size = UDim2.fromOffset(0, 20);
                    local v248 = #string_format_ret2 * (math.max(11, text - 2) * 0.62) + 20;
                    v246 = math.max(58, v248);
                else
                    local math_max_ret5 = math.max(12, text - 1);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Count";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_SEMI;
                    TextLabel.Text = string_format_ret2;
                    TextLabel.TextColor3 = Color3_new_ret;
                    TextLabel.TextSize = math_max_ret5;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 6;
                    TextLabel.Parent = Frame;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
                    TextLabel.AnchorPoint = Vector2.new(1, 0.5);
                    TextLabel.Position = UDim2.new(1, 0, 0.5, 0);
                    TextLabel.Size = UDim2.fromOffset(64, 20);
                    v246 = 70;
                end;

                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Bar";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = Frame;
                Frame2.BackgroundTransparency = 0;
                Frame2.BackgroundColor3 = Color3_fromRGB_ret6;
                Frame2.AnchorPoint = Vector2.new(0, 0.5);
                Frame2.Position = UDim2.new(0, 0, 0.5, 0);
                Frame2.Size = UDim2.new(1, -math.round(v246), 0, 10);
                local Frame3 = Instance.new("Frame");
                Frame3.Name = "Fill";
                Frame3.BackgroundTransparency = 1;
                Frame3.BorderSizePixel = 0;
                Frame3.ZIndex = 6;
                Frame3.Parent = Frame2;
                Frame3.BackgroundTransparency = 0;
                local v249;

                if u233 then
                    v249 = Color3_fromRGB_ret11;
                elseif u232 then
                    v249 = Color3_fromRGB_ret10;
                else
                    v249 = Color3_fromRGB_ret9;
                end;

                Frame3.BackgroundColor3 = v249;
                Frame3.Size = UDim2.fromScale(math.clamp(math_max_ret3 / math_max_ret4, 0, 1), 1);
            end;

            local function buildRewardChips(p250: userdata, p251: number) -- Line: 1099
                -- upvalues: u236 (copy), rewardChip (ref), Color3_fromRGB_ret10 (ref), math_max_ret2 (copy), WL_ITEM_ID (ref), u237 (copy), grouped (ref), Color3_fromRGB_ret12 (ref), u238 (copy), Color3_fromRGB_ret14 (ref), u239 (copy), u240 (copy), Color3_fromRGB_ret13 (ref)
                local Frame = Instance.new("Frame");
                Frame.Name = "Rewards";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = p250;
                Frame.LayoutOrder = p251;
                Frame.Size = UDim2.new(1, 0, 0, 0);
                Frame.AutomaticSize = Enum.AutomaticSize.Y;
                local UIListLayout2 = Instance.new("UIListLayout");
                UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout2.Padding = UDim.new(0, 6);
                UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
                UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
                UIListLayout2.Wraps = true;
                UIListLayout2.Parent = Frame;
                local v252 = 0;

                if u236 > 0 then
                    v252 = v252 + 1;
                    rewardChip(Frame, "WL", string.format("%d WL", u236), Color3_fromRGB_ret10, math_max_ret2, v252, WL_ITEM_ID);
                end;

                if u237 > 0 then
                    v252 = v252 + 1;
                    rewardChip(Frame, "Gems", string.format("%s Gems", grouped(u237)), Color3_fromRGB_ret12, math_max_ret2, v252, "cash_icon_overlay.png");
                end;

                if u238 > 0 then
                    v252 = v252 + 1;
                    rewardChip(Frame, "XP", string.format("+%s XP", grouped(u238)), Color3_fromRGB_ret14, math_max_ret2, v252, nil);
                end;

                if u239 > 0 and u240 ~= "" then
                    rewardChip(Frame, "RoleXP", string.format("+%d %s", u239, u240), Color3_fromRGB_ret13, math_max_ret2, v252 + 1, nil);
                end;
            end;

            local function placeSlotCta(p253: userdata, p254, p255, p256, p257: number?) -- Line: 1125
                -- upvalues: u232 (copy), u225 (copy), makeActionButton (ref), text (copy), i (copy), runClaim (ref), u183 (ref), u233 (copy), doneStamp (ref), u234 (copy), u235 (copy), u89 (ref), u98 (ref), u184 (ref)
                local v258;

                if u232 then
                    local u259 = u225;
                    v258 = makeActionButton(p253, "Claim_" .. u225, "Claim", true, text, p254, i + 1, function() -- Line: 1129
                        -- upvalues: runClaim (ref), u259 (copy)
                        runClaim("Claim", u259);
                    end);
                    u183 = u183 or v258;
                elseif u233 then
                    v258 = doneStamp(p253, "Claimed_" .. u225, "Claimed", math.max(12, text - 1), p254);
                else
                    local u260 = u225;
                    local u261 = u234;
                    v258 = makeActionButton(p253, "Go_" .. u225, u235, false, text, p254, i + 1, function() -- Line: 1139
                        -- upvalues: u261 (copy), u89 (ref), u260 (copy), u98 (ref)
                        if u261 == "diner" then
                            u89.close();
                        end;

                        local v262 = u260;
                        local v263 = u98;

                        if v263 then
                            v263:FireServer("Go", v262);
                        end;
                    end);
                    u184 = u184 or v258;
                end;

                if p256 then
                    v258.AnchorPoint = p256;
                end;

                if p255 then
                    v258.Position = p255;
                end;

                if p257 then
                    v258.LayoutOrder = p257;
                end;
            end;

            if v163 then
                local Frame = Instance.new("Frame");
                Frame.Name = "Header";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = v243;
                Frame.LayoutOrder = 1;
                Frame.Size = UDim2.new(1, 0, 0, 0);
                Frame.AutomaticSize = Enum.AutomaticSize.Y;
                local UISizeConstraint = Instance.new("UISizeConstraint");
                UISizeConstraint.MinSize = Vector2.new(0, 40);
                UISizeConstraint.Parent = Frame;
                iconTile(Frame, v229, 40, 5).Position = UDim2.fromOffset(0, 0);
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "TextCol";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = Frame;
                Frame2.Position = UDim2.fromOffset(48, 0);
                Frame2.Size = UDim2.new(1, -48, 0, 0);
                Frame2.AutomaticSize = Enum.AutomaticSize.Y;
                local UIListLayout2 = Instance.new("UIListLayout");
                UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout2.Padding = UDim.new(0, 2);
                UIListLayout2.Parent = Frame2;
                shadowedHeading(Frame2, "TitleHolder", string_format_ret, Color3_new_ret, text, 1, true, nil);

                if v228 ~= "" then
                    local math_max_ret5 = math.max(12, text - 2);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Tip";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_SEMI;
                    TextLabel.Text = v228;
                    TextLabel.TextColor3 = v242;
                    TextLabel.TextSize = math_max_ret5;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 6;
                    TextLabel.Parent = Frame2;
                    TextLabel.LayoutOrder = 2;
                    TextLabel.TextWrapped = true;
                    TextLabel.TextTruncate = Enum.TextTruncate.None;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
                    TextLabel.Size = UDim2.new(1, 0, 0, 0);
                end;

                buildProgressRow(v243, 2);
                buildRewardChips(v243, 3);
                placeSlotCta(v243, UDim2.new(1, 0, 0, math_max_ret), nil, nil, 4);
            else
                local v264 = width >= 620 and 132 or 124;
                local Frame = Instance.new("Frame");
                Frame.Name = "Row";
                Frame.BackgroundTransparency = 1;
                Frame.BorderSizePixel = 0;
                Frame.ZIndex = 5;
                Frame.Parent = v243;
                Frame.LayoutOrder = 1;
                Frame.Size = UDim2.new(1, 0, 0, 0);
                Frame.AutomaticSize = Enum.AutomaticSize.Y;
                local UISizeConstraint = Instance.new("UISizeConstraint");
                UISizeConstraint.MinSize = Vector2.new(0, (math.max(44, math_max_ret)));
                UISizeConstraint.Parent = Frame;
                iconTile(Frame, v229, 44, 5).Position = UDim2.fromOffset(0, 2);
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Center";
                Frame2.BackgroundTransparency = 1;
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 5;
                Frame2.Parent = Frame;
                Frame2.Position = UDim2.fromOffset(54, 0);
                Frame2.Size = UDim2.new(1, -(v264 + 54 + 12), 0, 0);
                Frame2.AutomaticSize = Enum.AutomaticSize.Y;
                local UIListLayout2 = Instance.new("UIListLayout");
                UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
                UIListLayout2.Padding = UDim.new(0, v161 and 4 or 5);
                UIListLayout2.Parent = Frame2;
                local v265;

                if v161 then
                    v265 = math.max(13, text);
                else
                    v265 = text + 1;
                end;

                shadowedHeading(Frame2, "TitleHolder", string_format_ret, Color3_new_ret, v265, 1, true, nil);

                if v228 ~= "" then
                    local math_max_ret5 = math.max(11, text - 2);
                    local TextLabel = Instance.new("TextLabel");
                    TextLabel.Name = "Tip";
                    TextLabel.BackgroundTransparency = 1;
                    TextLabel.FontFace = FONT_SEMI;
                    TextLabel.Text = v228;
                    TextLabel.TextColor3 = v242;
                    TextLabel.TextSize = math_max_ret5;
                    TextLabel.TextStrokeTransparency = 1;
                    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
                    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
                    TextLabel.ZIndex = 6;
                    TextLabel.Parent = Frame2;
                    TextLabel.LayoutOrder = 2;
                    TextLabel.TextWrapped = true;
                    TextLabel.TextTruncate = Enum.TextTruncate.None;
                    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
                    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
                    TextLabel.Size = UDim2.new(1, 0, 0, 0);
                end;

                buildProgressRow(Frame2, 3);
                buildRewardChips(Frame2, 4);
                placeSlotCta(Frame, UDim2.fromOffset(v264, math_max_ret), UDim2.new(1, 0, 0.5, 0), Vector2.new(1, 0.5), nil);
            end;
        end;

        u100 = u183 or u184;
        u105 = true;
    end;

    u107 = function() -- Line: 1235
        -- upvalues: u99 (ref), ScrollingFrame (copy), draw (copy)
        local v266 = u99;

        if not v266 then
            return;
        end;

        local CanvasPosition = ScrollingFrame.CanvasPosition;
        draw(v266);
        ScrollingFrame.CanvasPosition = CanvasPosition;
        task.defer(function() -- Line: 1241
            -- upvalues: ScrollingFrame (ref), CanvasPosition (copy)
            if ScrollingFrame.Parent then
                ScrollingFrame.CanvasPosition = CanvasPosition;
            end;
        end);
    end;

    local function applySnapshot(p267) -- Line: 1248
        -- upvalues: u94 (ref), u90 (ref), u91 (ref), u103 (ref), u93 (ref), u89 (copy), u107 (ref)
        u94 = false;

        if typeof(p267) == "table" then
            u90 = p267;
            u91 = os.clock();
            u103 = false;
            u93 = false;
        else
            u93 = u90 == nil;
        end;

        if u89.shown("orders") then
            u107();
        end;

        u89.changed();
    end;

    local function handleToastEvent(p268, p269) -- Line: 1264
        -- upvalues: u89 (copy), showNotice (copy)
        local v270 = nil;
        local v271 = true;

        if typeof(p268) == "string" then
            v271 = p269 ~= false;
        elseif typeof(p268) == "table" then
            if typeof(p268.message) == "string" then
                v270 = p268.message;
            elseif typeof(p268.text) == "string" then
                v270 = p268.text;
            end;

            if p268.ok == true then
                p268 = v270;
                v271 = true;
            else
                p268 = v270;
                v271 = false;
            end;
        else
            p268 = v270;
        end;

        if typeof(p268) ~= "string" or p268 == "" then
            return;
        end;

        if v271 and string.sub(p268, 1, 11) == "Warping to " then
            u89.close();

            return;
        end;

        showNotice(p268, v271);
    end;

    task.spawn(function() -- Line: 1288
        -- upvalues: ReplicatedStorage (ref), REMOTE_NAME (ref), u87 (copy), u98 (ref), applySnapshot (copy), u89 (copy), handleToastEvent (copy), u106 (copy), request (copy)
        local v272 = ReplicatedStorage:WaitForChild("Events"):WaitForChild(REMOTE_NAME, 60);

        if not (v272 and (v272:IsA("RemoteEvent") and u87.Parent)) then
            return;
        end;

        u98 = v272;
        local v276 = v272.OnClientEvent:Connect(function(p273: string, p274: any, p275: any) -- Line: 1295
            -- upvalues: applySnapshot (ref), u89 (ref), handleToastEvent (ref)
            if p273 == "State" then
                applySnapshot(p274);

                return;
            end;

            if p273 ~= "Open" then
                if p273 == "Toast" or p273 == "Notice" then
                    handleToastEvent(p274, p275);
                end;

                return;
            end;

            if typeof(p274) == "table" then
                applySnapshot(p274);
            end;

            u89.open("orders");
        end);
        table.insert(u106, v276);

        if u89.shown("orders") then
            request();
        end;
    end);
    local u277 = false;
    local v278 = u88:GetAttributeChangedSignal(ATTR):Connect(function() -- Line: 1314
        -- upvalues: u277 (ref), u89 (copy), request (copy)
        if u277 or not u89.shown("orders") then
            return;
        end;

        u277 = true;
        task.delay(0.5, function() -- Line: 1317
            -- upvalues: u277 (ref), u89 (ref), request (ref)
            u277 = false;

            if u89.shown("orders") then
                request();
            end;
        end);
    end);
    table.insert(u106, v278);
    local v279 = u88:GetAttributeChangedSignal("InventoryReady"):Connect(function() -- Line: 1325
        -- upvalues: u88 (copy), u89 (copy), u90 (ref), request (copy)
        if u88:GetAttribute("InventoryReady") == true and (u89.shown("orders") and (not u90 or u90.loading == true)) then
            request();
        end;
    end);
    table.insert(u106, v279);
    local v280 = u88:GetAttributeChangedSignal(WAITING_ATTR):Connect(function() -- Line: 1333
        -- upvalues: u89 (copy)
        u89.changed();
    end);
    table.insert(u106, v280);
    local u281 = 0;
    local v289 = RunService.Heartbeat:Connect(function(p282: number) -- Line: 1339
        -- upvalues: u87 (copy), u281 (ref), u89 (copy), u90 (ref), u91 (ref), u101 (ref), formatCountdown (ref), u102 (ref), formatShortDuration (ref), u103 (ref), request (copy)
        if not u87.Parent then
            return;
        end;

        u281 = u281 + p282;

        if u281 < 1 then
            return;
        end;

        u281 = u281 % 1;

        if not u89.shown("orders") then
            return;
        end;

        local v283 = u90;

        if not v283 or v283.loading == true then
            return;
        end;

        local v284 = u90;
        local v285;

        if v284 then
            local v286 = (tonumber(v284.resetIn) or 0) - (os.clock() - u91);
            v285 = math.max(0, v286);
        else
            v285 = 0;
        end;

        local v287 = u101;

        if v287 and v287.Parent then
            v287.Text = formatCountdown(v285);
        end;

        local v288 = u102;

        if v288 and v288.Parent then
            v288.Text = string.format("All 4 Town Orders complete. New contracts in %s.", formatShortDuration(v285));
        end;

        if v285 <= 0 and not u103 then
            u103 = true;
            request();
        end;
    end);
    table.insert(u106, v289);
    u87.Destroying:Connect(function() -- Line: 1362
        -- upvalues: u106 (copy)
        for _, v in ipairs(u106) do
            v:Disconnect();
        end;

        table.clear(u106);
    end);

    return {
        Layout = function(p290: table) -- Line: 1370, Name: Layout
            -- upvalues: u99 (ref), u107 (ref)
            u99 = p290;
            u107();
        end,

        Render = function() -- Line: 1374, Name: Render
            -- upvalues: u107 (ref)
            u107();
        end,

        Show = function() -- Line: 1377, Name: Show
            -- upvalues: u92 (ref), u90 (ref), request (copy), u107 (ref)
            if os.clock() - u92 > 2 or (not u90 or u90.loading == true) then
                request();
            end;

            u107();
        end,

        Hide = function() -- Line: 1383, Name: Hide
            -- upvalues: u98 (ref)
            local v291 = u98;

            if v291 then
                v291:FireServer("Close", nil);
            end;
        end,

        Refresh = function() -- Line: 1386, Name: Refresh
            -- upvalues: request (copy)
            request();
        end,

        Waiting = function() -- Line: 1389, Name: Waiting
            -- upvalues: u88 (copy), WAITING_ATTR (ref)
            local Attribute = u88:GetAttribute(WAITING_ATTR);

            if typeof(Attribute) ~= "number" then
                return 0;
            end;

            local math_floor_ret = math.floor(Attribute);

            return math.max(0, math_floor_ret);
        end,

        Focus = function() -- Line: 1393, Name: Focus
            -- upvalues: u100 (ref)
            return u100;
        end
    };
end;

v1.Mount = v1.mount;

return v1;