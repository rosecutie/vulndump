-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local InventoryConfig = require(script_Parent.InventoryConfig);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local Untradeable = require(script_Parent.Untradeable);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 205, 140);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret6 = Color3.fromRGB(44, 98, 122);
local Color3_fromRGB_ret7 = Color3.fromRGB(96, 158, 186);
local Color3_fromRGB_ret8 = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret9 = Color3.fromRGB(10, 44, 60);
local u2 = { "Backpack", "Count", "Name" };

local function blank(p3: userdata, p4: string) -- Line: 74
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function text(p5: userdata, p6: string, p7, p8: boolean) -- Line: 83
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextColor3 = p7;
    TextLabel.Text = "";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p5;

    if p8 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function cross(p9: userdata) -- Line: 98
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p9;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 4);
        Frame.Rotation = v;
        Frame.ZIndex = 4;
    end;
end;

local function commas(p10: number) -- Line: 111
    local math_floor_ret = math.floor(p10);
    local v11 = tostring(math_floor_ret);
    local v12;

    repeat
        v11, v12 = v11:gsub("^(-?%d+)(%d%d%d)", "%1,%2");
    until v12 == 0;

    return v11;
end;

local function plural(p13: number, p14: string) -- Line: 120
    -- upvalues: commas (copy)
    return commas(p13) .. " " .. p14 .. (p13 == 1 and "" or "s");
end;

local function ago(p15: number) -- Line: 125
    -- upvalues: commas (copy)
    local v16 = os.time() - p15;
    local math_max_ret = math.max(0, v16);

    if math_max_ret < 90 then
        return "just now";
    end;

    if math_max_ret < 5400 then
        return math.round(math_max_ret / 60) .. " min ago";
    end;

    if math_max_ret < 129600 then
        return math.round(math_max_ret / 3600) .. " h ago";
    end;

    local math_round_ret = math.round(math_max_ret / 86400);

    return (commas(math_round_ret) .. " " .. "day" .. (math_round_ret == 1 and "" or "s")) .. " ago";
end;

local function plainText(p17: string) -- Line: 134
    return p17:gsub("``", ""):gsub("`.", "");
end;

local function drawSlot(p18: userdata, p19: number, p20: number) -- Line: 139
    -- upvalues: ItemAtlas (copy), InventoryConfig (copy), ItemIcon (copy), InventoryChrome (copy)
    local v21 = ItemAtlas[p19];
    local _, _, v22 = InventoryConfig.Category(v21);
    ItemIcon.Sprite(p18, "gui_itembox.png", Vector2.new(v22 % 3, (math.floor(v22 / 3))) * 40, 40, UDim2.fromScale(1, 1)).Name = "SlotFrame";
    local Frame = Instance.new("Frame");
    Frame.Name = "Art";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p18;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    local v23 = v21.seed and 0.51 or 0.8;
    Frame.Size = UDim2.fromScale(v23, v23);
    ItemIcon.Draw(Frame, v21, UDim2.fromScale(1, 1));

    if v21.kind > 1 and p19 ~= InventoryConfig.GROWPEDIA then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = InventoryChrome.COUNT_FONT;
        TextLabel.TextColor3 = Color3.new(1, 1, 1);
        local v24;

        if v21.kind == 64 then
            v24 = p20 .. "lb";
        else
            v24 = tostring(p20);
        end;

        TextLabel.Text = v24;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.fromScale(0.87, 0.89);
        TextLabel.Size = UDim2.fromScale(0.78, InventoryChrome.COUNT_HEIGHT);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.TextScaled = true;
        TextLabel.ZIndex = 4;
        TextLabel.Parent = p18;
        InventoryChrome.CountShadow(TextLabel);
    end;
end;

local function describe(p25: table) -- Line: 171
    -- upvalues: ItemAtlas (copy), commas (copy), Untradeable (copy), script_Parent (copy)
    local v26 = ItemAtlas[p25.id];
    local v27;

    if v26.kind == 64 then
        v27 = p25.count .. " lb";
    else
        v27 = "x" .. commas(p25.count);
    end;

    if p25.pet then
        local v28 = (not p25.detail or p25.detail == "") and "" or "  ·  " .. p25.detail;

        if p25.movable <= 0 then
            return v27 .. "  ·  Battle Pet" .. v28 .. "  ·  Last copy stays (starter, bound or untradeable)", true;
        end;

        return v27 .. "  ·  Battle Pet" .. v28 .. "  ·  " .. commas(p25.movable) .. " can move", false;
    end;

    if Untradeable.Is(p25.id, v26.itemCategory) then
        return v27 .. "  ·  Untradeable: never leaves this backpack", true;
    end;

    if require(script_Parent.TradeOnly).Is(p25.id) then
        return v27 .. "  ·  Trade only: leaves this backpack by trade or take-back", false;
    end;

    if p25.bound >= p25.count then
        return v27 .. "  ·  All bound to this account", true;
    end;

    if p25.bound > 0 then
        return v27 .. "  ·  " .. commas(p25.bound) .. " bound, " .. commas(p25.movable) .. " can move", false;
    end;

    return v27 .. "  ·  Item " .. p25.id, false;
end;

function v1.mount(u29: userdata, u30: function) -- Line: 196
    -- upvalues: Color3_fromRGB_ret9 (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), AssetImages (copy), Color3_fromRGB_ret5 (copy), cross (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), ItemAtlas (copy), commas (copy), drawSlot (copy), describe (copy), DialogMotion (copy), GuiService (copy), UserInputService (copy), u2 (copy), InventoryConfig (copy), ItemIcon (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), ago (copy), GameAudio (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StaffInventory";
    ScreenGui.DisplayOrder = 22;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u29;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret9;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ClipsDescendants = false;
    local u31 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret3, 0.04);
    u31.AnchorPoint = Vector2.new(0.5, 0.5);
    u31.Position = UDim2.fromScale(0.5, 0.5);
    u31.Active = true;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.Text = "";
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u31;
    InventoryChrome.Shadow(TextLabel);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Where";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = u31;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Caption";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.Text = "";
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = ImageLabel;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.Position = UDim2.fromOffset(-1, -2);
    TextLabel2.Size = UDim2.fromScale(1, 1);
    TextLabel2.ZIndex = 4;
    local u32 = GameConsole.PixelButton(u31, "Close", Color3_fromRGB_ret5);
    u32.AnchorPoint = Vector2.new(0.5, 0.5);
    cross(u32);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Account";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.TextColor3 = Color3_fromRGB_ret;
    TextLabel3.Text = "";
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = u31;
    InventoryChrome.Shadow(TextLabel3);
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Totals";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.TextColor3 = Color3_fromRGB_ret;
    TextLabel4.Text = "";
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = u31;
    InventoryChrome.Shadow(TextLabel4);
    local u33 = GameConsole.Box("ImageLabel", u31, "Search", Color3_fromRGB_ret4, 0);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Query";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT;
    TextBox.PlaceholderText = "Search items or IDs";
    TextBox.PlaceholderColor3 = Color3.fromRGB(128, 168, 184);
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
    TextBox.ZIndex = 3;
    TextBox.Parent = u33;
    local u34, u35 = GameConsole.PixelButton(u31, "Sort", Color3_fromRGB_ret5);
    u34.Selectable = true;
    local u36, u37 = GameConsole.PixelButton(u31, "Refresh", Color3_fromRGB_ret5);
    u36.Selectable = true;
    u37.Text = "Refresh";
    local u38 = GameConsole.Box("ImageLabel", u31, "Well", Color3_fromRGB_ret4, 0);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Grid";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.Selectable = false;
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = u38;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
    UIGridLayout.Parent = ScrollingFrame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, 4);
    UIPadding.PaddingBottom = UDim.new(0, 4);
    UIPadding.PaddingLeft = UDim.new(0, 4);
    UIPadding.Parent = ScrollingFrame;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Message";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.Text = "";
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = u38;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel5.TextWrapped = true;
    TextLabel5.TextTruncate = Enum.TextTruncate.None;
    TextLabel5.Visible = false;
    TextLabel5.ZIndex = 4;
    local u39 = GameConsole.Box("ImageLabel", u31, "Selected", Color3_fromRGB_ret4, 0);
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Slot";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = "";
    ImageButton.Selectable = false;
    ImageButton.ZIndex = 3;
    ImageButton.Parent = u39;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "ItemName";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT;
    TextLabel6.TextColor3 = Color3_new_ret;
    TextLabel6.Text = "";
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 3;
    TextLabel6.Parent = u39;
    InventoryChrome.Shadow(TextLabel6);
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Info";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.TextColor3 = Color3_fromRGB_ret;
    TextLabel7.Text = "";
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel7.ZIndex = 3;
    TextLabel7.Parent = u39;
    InventoryChrome.Shadow(TextLabel7);
    local u40, u41 = GameConsole.PixelButton(u39, "TakeBack", Color3_fromRGB_ret5);
    u40.Selectable = true;
    u40.ZIndex = 3;
    u40.Visible = false;
    u41.Text = "Take back";
    local u42, u43, u44 = InventoryChrome.Tip(ScreenGui, "ItemTooltip", 30);
    u42.AnchorPoint = Vector2.new(0.5, 1);

    local function field(p45: userdata, p46: string, p47: string) -- Line: 316
        -- upvalues: GameConsole (ref), Color3_fromRGB_ret4 (ref), FONT (ref), Color3_new_ret (ref)
        local v48 = GameConsole.Box("ImageLabel", p45, p46, Color3_fromRGB_ret4, 0);
        v48.ZIndex = 2;
        local TextBox2 = Instance.new("TextBox");
        TextBox2.Name = "Input";
        TextBox2.BackgroundTransparency = 1;
        TextBox2.ClearTextOnFocus = false;
        TextBox2.FontFace = FONT;
        TextBox2.PlaceholderText = p47;
        TextBox2.PlaceholderColor3 = Color3.fromRGB(128, 168, 184);
        TextBox2.Text = "";
        TextBox2.TextColor3 = Color3_new_ret;
        TextBox2.TextXAlignment = Enum.TextXAlignment.Left;
        TextBox2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextBox2.Position = UDim2.fromOffset(16, 9);
        TextBox2.Size = UDim2.new(1, -36, 1, -20);
        TextBox2.ZIndex = 3;
        TextBox2.Parent = v48;

        return v48, TextBox2;
    end;

    local function bar(p49: userdata, p50: number) -- Line: 336
        -- upvalues: Color3_new_ret (ref)
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Bar";
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = p49;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_new_ret;
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame2.Size = UDim2.new(0.4, 0, 0, 4);
        Frame2.Rotation = p50;
        Frame2.ZIndex = 4;
    end;

    local u51 = GameConsole.Box("ImageLabel", u31, "TakeBackSheet", Color3_fromRGB_ret3, 0);
    u51.ZIndex = 10;
    u51.Active = true;
    u51.Visible = false;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Title";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT;
    TextLabel8.TextColor3 = Color3_new_ret;
    TextLabel8.Text = "";
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 3;
    TextLabel8.Parent = u51;
    InventoryChrome.Shadow(TextLabel8);
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Holding";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT;
    TextLabel9.TextColor3 = Color3_fromRGB_ret;
    TextLabel9.Text = "";
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel9.ZIndex = 3;
    TextLabel9.Parent = u51;
    InventoryChrome.Shadow(TextLabel9);
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "AmountLabel";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.FontFace = FONT;
    TextLabel10.TextColor3 = Color3_fromRGB_ret;
    TextLabel10.Text = "";
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel10.ZIndex = 3;
    TextLabel10.Parent = u51;
    InventoryChrome.Shadow(TextLabel10);
    TextLabel10.Text = "Amount";
    local u52 = GameConsole.PixelButton(u51, "Less", Color3_fromRGB_ret5);
    u52.ZIndex = 2;
    bar(u52, 0);
    local u53, u54 = field(u51, "Amount", "1");
    u54.TextXAlignment = Enum.TextXAlignment.Center;
    local u55 = GameConsole.PixelButton(u51, "More", Color3_fromRGB_ret5);
    u55.ZIndex = 2;
    bar(u55, 0);
    bar(u55, 90);
    local u56, u57 = GameConsole.PixelButton(u51, "Max", Color3_fromRGB_ret5);
    u56.ZIndex = 2;
    u57.Text = "Max";
    local u58, u59 = field(u51, "GiveTo", "Give to: name or UserId (empty = you)");
    local u60, u61 = field(u51, "Reason", "Reason, e.g. scammed in a trade");
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "Error";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.FontFace = FONT;
    TextLabel11.TextColor3 = Color3_fromRGB_ret2;
    TextLabel11.Text = "";
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel11.ZIndex = 3;
    TextLabel11.Parent = u51;
    InventoryChrome.Shadow(TextLabel11);
    TextLabel11.TextWrapped = true;
    TextLabel11.TextTruncate = Enum.TextTruncate.None;
    TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "Summary";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.FontFace = FONT;
    TextLabel12.TextColor3 = Color3_new_ret;
    TextLabel12.Text = "";
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel12.ZIndex = 3;
    TextLabel12.Parent = u51;
    InventoryChrome.Shadow(TextLabel12);
    TextLabel12.TextWrapped = true;
    TextLabel12.TextTruncate = Enum.TextTruncate.None;
    TextLabel12.TextYAlignment = Enum.TextYAlignment.Top;
    local u62, u63 = GameConsole.PixelButton(u51, "Back", Color3_fromRGB_ret5);
    u62.ZIndex = 2;
    local u64, u65 = GameConsole.PixelButton(u51, "Go", GameConsole.ACCENT);
    u64.ZIndex = 2;
    local u66 = {};

    for _, v in ipairs({
        u52,
        u55,
        u56,
        u62,
        u64,
        u40
    }) do
        v.Selectable = true;
    end;

    local u67 = false;
    local u68 = false;
    local u69 = false;
    local u70 = nil;
    local u71 = {};
    local u72 = {};
    local u73 = nil;
    local u74 = 1;
    local u75 = nil;
    local u76 = false;
    local u77 = 0;
    local u78 = 15;
    local u79 = nil;
    local u80 = nil;
    local u81 = 0;
    local u82 = nil;
    local u83 = 0;
    local u84 = nil;
    local u85 = nil;
    local u86 = 120;
    local u87 = 0;

    local function hideTip() -- Line: 410
        -- upvalues: u87 (ref), u42 (copy)
        u87 = u87 + 1;
        u42.Visible = false;
    end;

    local function showTip(p88: userdata, p89: table) -- Line: 415
        -- upvalues: u87 (ref), ItemAtlas (ref), u43 (copy), u78 (ref), u44 (copy), commas (ref), ScreenGui (copy), u42 (copy)
        u87 = u87 + 1;
        u43.Text = ItemAtlas[p89.id].name;
        u43.TextSize = u78;
        u44.Text = (p89.pet and "Battle Pet x" or "x") .. commas(p89.count);
        u44.TextSize = u78;
        u44.Visible = true;
        local v90 = p88.AbsolutePosition - ScreenGui.AbsolutePosition;
        u42.Position = UDim2.fromOffset(math.round(v90.X + p88.AbsoluteSize.X / 2), (math.round(v90.Y - 4)));
        u42.Visible = true;
    end;

    u42:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 427
        -- upvalues: u42 (copy), ScreenGui (copy)
        local v91 = u42.AbsoluteSize.X / 2;
        local Offset = u42.Position.X.Offset;
        local math_max_ret = math.max(v91 + 4, ScreenGui.AbsoluteSize.X - v91 - 4);
        local math_clamp_ret = math.clamp(Offset, v91 + 4, math_max_ret);

        if math_clamp_ret ~= u42.Position.X.Offset then
            u42.Position = UDim2.fromOffset(math.round(math_clamp_ret), u42.Position.Y.Offset);
        end;
    end);
    ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(hideTip);
    local u92 = false;
    local u93 = 16;
    local u94 = 10;
    local u95 = 10;
    local u96 = 20;
    local u97 = 18;
    local u98 = 44;

    local function placeStripText() -- Line: 439
        -- upvalues: ImageButton (copy), u40 (copy), u92 (ref), u95 (ref), u98 (ref), TextLabel6 (copy), u96 (ref), TextLabel7 (copy), u93 (ref), u86 (ref), u94 (ref), u97 (ref)
        local Visible = ImageButton.Visible;
        local Visible2 = u40.Visible;

        if u92 then
            local v99 = not Visible and 12 or u95 + 6;
            TextLabel6.Position = UDim2.fromOffset(14, v99);
            TextLabel6.Size = UDim2.new(1, -30, 0, u96);
            TextLabel7.Position = UDim2.fromOffset(14, v99 + u96);
            TextLabel7.Size = UDim2.new(1, -30, 1, -(v99 + u96) - 14 - (not Visible2 and 0 or u98 + 12));
            u40.AnchorPoint = Vector2.new(0, 1);
            u40.Position = UDim2.new(0, 14, 1, -14);
            u40.Size = UDim2.new(1, -30, 0, u98);
        else
            local v100 = not Visible and 16 or u93;
            local v101 = not Visible2 and 16 or u86 + 28;
            TextLabel6.Position = UDim2.fromOffset(v100, u94);
            TextLabel6.Size = UDim2.new(1, -v100 - v101, 0, u96);
            TextLabel7.Position = UDim2.fromOffset(v100, u94 + u96);
            TextLabel7.Size = UDim2.new(1, -v100 - v101, 0, u97);
            u40.AnchorPoint = Vector2.new(1, 0.5);
            u40.Position = UDim2.new(1, -16, 0.5, -1);
            u40.Size = UDim2.fromOffset(u86, u98);
        end;

        TextLabel6.TextWrapped = u92;
        TextLabel7.TextWrapped = u92;
        local v102;

        if u92 then
            v102 = Enum.TextYAlignment.Top;
        else
            v102 = Enum.TextYAlignment.Center;
        end;

        TextLabel7.TextYAlignment = v102;
        local v103;

        if u92 then
            v103 = Enum.TextTruncate.None;
        else
            v103 = Enum.TextTruncate.AtEnd;
        end;

        TextLabel7.TextTruncate = v103;
    end;

    local function paintStrip() -- Line: 469
        -- upvalues: ImageButton (copy), u73 (ref), u71 (copy), u70 (ref), u40 (copy), placeStripText (copy), drawSlot (ref), u84 (ref), TextLabel6 (copy), TextLabel7 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), describe (ref), ItemAtlas (ref), u75 (ref)
        for _, child in ipairs(ImageButton:GetChildren()) do
            child:Destroy();
        end;

        local v104;

        if u73 then
            v104 = u71[u73];
        else
            v104 = nil;
        end;

        ImageButton.Visible = v104 ~= nil;
        local v105 = u70;
        local v106;

        if v104 == nil or (v105 == nil or v105.canTake ~= true) then
            v106 = false;
        else
            v106 = v104.movable > 0;
        end;

        u40.Visible = v106;
        placeStripText();

        if v104 then
            drawSlot(ImageButton, v104.id, v104.count);
        end;

        if u84 then
            TextLabel6.Text = u84.ok and "Moved" or "Nothing moved";
            TextLabel7.Text = u84.text;
            local v107;

            if u84.ok then
                v107 = Color3_fromRGB_ret;
            else
                v107 = Color3_fromRGB_ret2;
            end;

            TextLabel7.TextColor3 = v107;

            return;
        end;

        if not v104 then
            if u75 then
                TextLabel6.Text = "Couldn\'t refresh";
                TextLabel7.Text = u75;
                TextLabel7.TextColor3 = Color3_fromRGB_ret2;

                return;
            end;

            TextLabel6.Text = "No item selected";
            TextLabel7.Text = "Tap an item to see what can move.";
            TextLabel7.TextColor3 = Color3_fromRGB_ret;

            return;
        end;

        local v108, v109 = describe(v104);
        TextLabel6.Text = ItemAtlas[v104.id].name;
        TextLabel7.Text = v108;
        local v110;

        if v109 then
            v110 = Color3_fromRGB_ret2;
        else
            v110 = Color3_fromRGB_ret;
        end;

        TextLabel7.TextColor3 = v110;
    end;

    local function paintSelection() -- Line: 499
        -- upvalues: u72 (copy), u73 (ref)
        for i, v in pairs(u72) do
            local Selected = v:FindFirstChild("Selected");

            if Selected then
                Selected.Visible = i == u73;
            end;
        end;
    end;

    local function select(p111: number?) -- Line: 506
        -- upvalues: u73 (ref), u75 (ref), u84 (ref), paintSelection (copy), paintStrip (copy)
        if p111 == u73 then
            p111 = nil;
        end;

        u73 = p111;
        u75 = nil;
        u84 = nil;
        paintSelection();
        paintStrip();
    end;

    local u112 = {
        x = 0,
        y = 0,
        width = 300,
        bottom = 300,
        touch = 44,
        size = 15
    };

    local function layoutSheet() -- Line: 516
        -- upvalues: DialogMotion (ref), u51 (copy), u112 (ref), TextLabel8 (copy), TextLabel9 (copy), u54 (copy), u59 (copy), u61 (copy), TextLabel10 (copy), u57 (copy), u52 (copy), u53 (copy), u55 (copy), u56 (copy), u58 (copy), u60 (copy), u63 (copy), u65 (copy), u64 (copy), u62 (copy), TextLabel11 (copy), TextLabel12 (copy)
        if DialogMotion.IsAnimating(u51) then
            return;
        end;

        local v113 = u112;
        local size = v113.size;
        local touch = v113.touch;
        u51.Position = UDim2.fromOffset(v113.x, v113.y);
        u51.Size = UDim2.fromOffset(v113.width, v113.bottom - v113.y);
        local v114 = v113.width - 17 - 36;
        local v115 = 20;
        TextLabel8.TextSize = size + 3;
        TextLabel8.Position = UDim2.fromOffset(25, v115);
        TextLabel8.Size = UDim2.fromOffset(v114, size + 8);
        TextLabel9.TextSize = size - 1;
        TextLabel9.Position = UDim2.fromOffset(25, v115 + size + 8);
        TextLabel9.Size = UDim2.fromOffset(v114, size + 4);
        local v116 = v115 + (size * 2 + 22);
        local v117 = 25;

        for _, v in ipairs({ u54, u59, u61 }) do
            v.TextSize = size;
        end;

        TextLabel10.TextSize = size;
        u57.TextSize = size;
        local math_round_ret = math.round(size * 4.6);
        local v118 = math.round(size * 4.4) + 20;
        local v119 = math.round(size * 3.6) + 24;
        local v120 = math_round_ret + touch * 2 + v118 + v119 + 32;
        TextLabel10.Position = UDim2.fromOffset(25, v116);
        TextLabel10.Size = UDim2.fromOffset(math_round_ret, touch);
        u52.Position = UDim2.fromOffset(math_round_ret + 25 + 8, v116);
        u52.Size = UDim2.fromOffset(touch, touch);
        u53.Position = UDim2.fromOffset(math_round_ret + 25 + touch + 12, v116 - 2);
        u53.Size = UDim2.fromOffset(v118 + 8, touch + 4);
        u55.Position = UDim2.fromOffset(math_round_ret + 25 + touch + v118 + 24, v116);
        u55.Size = UDim2.fromOffset(touch, touch);
        u56.Position = UDim2.fromOffset(math_round_ret + 25 + touch * 2 + v118 + 32, v116);
        u56.Size = UDim2.fromOffset(v119, touch);

        if v114 - v120 - 16 >= 240 then
            u58.Position = UDim2.fromOffset(v117 + v120 + 12, v116 - 2);
            u58.Size = UDim2.fromOffset(v114 - v120 - 8, touch + 4);
        else
            v116 = v116 + (touch + 10);
            u58.Position = UDim2.fromOffset(21, v116 - 2);
            u58.Size = UDim2.fromOffset(v114 + 8, touch + 4);
        end;

        local v121 = v116 + (touch + 10);
        u60.Position = UDim2.fromOffset(21, v121 - 2);
        u60.Size = UDim2.fromOffset(v114 + 8, touch + 4);
        local v122 = v121 + touch + 8;
        local v123 = v113.bottom - v113.y - 14 - touch - 10;
        u63.TextSize = size;
        u65.TextSize = size;
        local math_round_ret2 = math.round(size * 6.5);
        local math_clamp_ret = math.clamp(math_round_ret2, 100, 130);
        local math_round_ret3 = math.round(v114 * 0.45);
        local math_max_ret = math.max(220, math_round_ret3);
        local math_min_ret = math.min(v114 - math_clamp_ret - 10, math_max_ret);
        u64.Position = UDim2.fromOffset(v117 + v114 - math_min_ret, v123);
        u64.Size = UDim2.fromOffset(math_min_ret, touch);
        u62.Position = UDim2.fromOffset(v117 + v114 - math_min_ret - 10 - math_clamp_ret, v123);
        u62.Size = UDim2.fromOffset(math_clamp_ret, touch);
        TextLabel11.TextSize = size - 1;

        if v123 - v122 - 6 >= size * 2 + 8 then
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel11.Position = UDim2.fromOffset(25, v122);
            TextLabel11.Size = UDim2.fromOffset(v114, v123 - v122 - 6);
        else
            TextLabel11.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel11.Position = UDim2.fromOffset(25, v123 - 4);
            TextLabel11.Size = UDim2.fromOffset(math.max(0, v114 - math_min_ret - math_clamp_ret - 24), touch + 8);
        end;

        local v124 = TextLabel9.Position.Y.Offset + size + 14;
        TextLabel12.TextSize = size;
        TextLabel12.Position = UDim2.fromOffset(25, v124);
        TextLabel12.Size = UDim2.fromOffset(v114, (math.max(size * 2, v123 - v124 - 8)));
    end;

    local function amountValue() -- Line: 591
        -- upvalues: u54 (copy)
        local v125 = tonumber(u54.Text);

        if v125 and v125 % 1 == 0 then
            return v125;
        end;

        return nil;
    end;

    local function paintSheet() -- Line: 597
        -- upvalues: u79 (ref), u80 (ref), ItemAtlas (ref), u70 (ref), TextLabel10 (copy), u52 (copy), u53 (copy), u55 (copy), u56 (copy), u58 (copy), u60 (copy), TextLabel11 (copy), TextLabel12 (copy), u71 (copy), TextLabel8 (copy), TextLabel9 (copy), commas (ref), u81 (ref), Color3_fromRGB_ret (ref), u63 (copy), u65 (copy), u82 (ref), u85 (ref), Color3_fromRGB_ret2 (ref), u64 (copy), InventoryChrome (ref)
        local v126 = u79;

        if not (v126 and u80) then
            return;
        end;

        local v127 = ItemAtlas[u80];
        local v128 = u70;
        local v129 = v126 == "form" and true or v126 == "checking";

        for _, v in ipairs({
            TextLabel10,
            u52,
            u53,
            u55,
            u56,
            u58,
            u60,
            TextLabel11
        }) do
            v.Visible = v129;
        end;

        TextLabel12.Visible = not v129;
        local v130 = not v128 and "They" or v128.name;
        local v131 = u71[u80];

        if v129 then
            TextLabel8.Text = "Take back " .. v127.name;
            TextLabel9.Text = string.format("%s has %s; %s can move.", v130, commas(not v131 and 0 or v131.count), commas(u81));
            TextLabel9.TextColor3 = Color3_fromRGB_ret;
            u63.Text = "Cancel";
            u65.Text = v126 == "checking" and "Checking" or "Review move";
        else
            local v132 = u82;
            TextLabel8.Text = "Confirm take-back";
            TextLabel9.Text = u85 or "Saved to /takelog; online players are told.";
            local v133;

            if u85 then
                v133 = Color3_fromRGB_ret2;
            else
                v133 = Color3_fromRGB_ret;
            end;

            TextLabel9.TextColor3 = v133;
            TextLabel12.Text = string.format("Take %s %s from %s (%s now, %s after).\nGive them to %s (%s now, %s after).\nReason: %s", commas(v132.amount), v127.name, v132.fromName, commas(v132.fromBefore), commas(v132.fromBefore - v132.amount), v132.toName, commas(v132.toBefore), commas(v132.toBefore + v132.amount), v132.reason);
            u63.Text = "Back";
            u65.Text = v126 == "moving" and "Moving" or "Move " .. commas(v132.amount);
        end;

        local v134;

        if v126 == "checking" and true or v126 == "moving" then
            v134 = InventoryChrome.ButtonColors.Disabled;
        else
            v134 = InventoryChrome.ButtonColors.Primary;
        end;

        u64.ImageColor3 = v134;
    end;

    local function closeSheet() -- Line: 631
        -- upvalues: u79 (ref), u83 (ref), u54 (copy), u59 (copy), u61 (copy), GuiService (ref), u51 (copy), u40 (copy), DialogMotion (ref)
        if not u79 then
            return;
        end;

        u79 = nil;
        u83 = u83 + 1;

        for _, v in ipairs({ u54, u59, u61 }) do
            v:ReleaseFocus();
        end;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u51) then
            GuiService.SelectedObject = u40.Visible and u40 or nil;
        end;

        u51.Interactable = false;
        DialogMotion.Close(u51);
    end;

    local function openSheet() -- Line: 643
        -- upvalues: u68 (ref), u79 (ref), u70 (ref), u73 (ref), u71 (copy), u87 (ref), u42 (copy), TextBox (copy), u80 (ref), u54 (copy), u81 (ref), TextLabel11 (copy), u82 (ref), u51 (copy), layoutSheet (copy), paintSheet (copy), DialogMotion (ref), UserInputService (ref), GuiService (ref), u56 (copy)
        if u68 or u79 then
            return;
        end;

        local v135 = u70;
        local v136;

        if u73 then
            v136 = u71[u73];
        else
            v136 = nil;
        end;

        if not (v135 and (v135.canTake and (v136 and v136.movable > 0))) then
            return;
        end;

        u87 = u87 + 1;
        u42.Visible = false;
        TextBox:ReleaseFocus();

        if u80 ~= v136.id then
            u54.Text = tostring(v136.movable);
        end;

        u80 = v136.id;
        u81 = v136.movable;
        u79 = "form";
        TextLabel11.Text = "";
        u82 = nil;
        u51.Interactable = true;
        layoutSheet();
        paintSheet();
        DialogMotion.Open(u51, {
            onDone = layoutSheet
        });

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u56;
        end;
    end;

    local function review() -- Line: 666
        -- upvalues: u70 (ref), u79 (ref), u80 (ref), u54 (copy), u59 (copy), u61 (copy), u81 (ref), commas (ref), TextLabel11 (copy), u83 (ref), paintSheet (copy), u71 (copy), u30 (copy)
        local v137 = u70;

        if u79 ~= "form" or not (v137 and u80) then
            return;
        end;

        local v138 = tonumber(u54.Text);

        if not v138 or v138 % 1 ~= 0 then
            v138 = nil;
        end;

        local v139 = u59.Text:match("^%s*(.-)%s*$") or "";
        local v140 = u61.Text:match("^%s*(.-)%s*$") or "";
        local v141;

        if v138 and (v138 >= 1 and u81 >= v138) then
            v141 = #v140 < 3 and "Write a short reason (what happened)." or nil;
        else
            v141 = "Choose an amount from 1 to " .. commas(u81) .. ".";
        end;

        if v141 then
            TextLabel11.Text = v141;

            return;
        end;

        TextLabel11.Text = "";
        u79 = "checking";
        u83 = u83 + 1;
        local u142 = u83;
        paintSheet();
        local v143 = u71[u80];
        local v144;

        if v143 == nil then
            v144 = false;
        else
            v144 = v143.pet == true;
        end;

        u30("Check", v137.userId, u80, v138, v139, v140, v144);
        task.delay(15, function() -- Line: 687
            -- upvalues: u83 (ref), u142 (copy), u79 (ref), TextLabel11 (ref), paintSheet (ref)
            if u83 == u142 and u79 == "checking" then
                u79 = "form";
                TextLabel11.Text = "The server didn\'t answer. Try again.";
                paintSheet();
            end;
        end);
    end;

    local function confirmMove() -- Line: 696
        -- upvalues: u82 (ref), u79 (ref), u83 (ref), paintSheet (copy), u30 (copy), closeSheet (copy), u84 (ref), paintStrip (copy)
        local v145 = u82;

        if u79 ~= "confirm" or not v145 then
            return;
        end;

        u79 = "moving";
        u83 = u83 + 1;
        local u146 = u83;
        paintSheet();
        u30("Confirm", v145.token, v145.from);
        task.delay(30, function() -- Line: 704
            -- upvalues: u83 (ref), u146 (copy), u79 (ref), closeSheet (ref), u84 (ref), paintStrip (ref)
            if u83 == u146 and u79 == "moving" then
                closeSheet();
                u84 = {
                    ok = false,
                    text = "No answer from the server. Check /takelog before trying again."
                };
                paintStrip();
            end;
        end);
    end;

    local function arrange() -- Line: 714
        -- upvalues: u70 (ref), TextBox (copy), ItemAtlas (ref), u72 (copy), u2 (ref), u74 (ref), InventoryConfig (ref), TextLabel5 (copy), u35 (copy)
        local v147 = u70;

        if not v147 then
            return;
        end;

        local v148 = TextBox.Text:lower():match("^%s*(.-)%s*$") or "";
        local v149 = {};

        for _, v in ipairs(v147.items) do
            local v150 = (v148 == "" or ItemAtlas[v.id].name:lower():find(v148, 1, true) ~= nil) and true or tostring(v.id) == v148;
            local v151 = u72[v.id];

            if v151 then
                v151.Visible = v150;
            end;

            if v150 then
                table.insert(v149, v);
            end;
        end;

        local u152 = u2[u74];
        table.sort(v149, function(p153, p154) -- Line: 727
            -- upvalues: u152 (copy), ItemAtlas (ref), InventoryConfig (ref)
            if u152 == "Count" and p153.count ~= p154.count then
                return p153.count > p154.count;
            end;

            if u152 ~= "Name" then
                return InventoryConfig.Less(p153.id, p154.id);
            end;

            local v155 = ItemAtlas[p153.id].name:lower();
            local v156 = ItemAtlas[p154.id].name:lower();

            if v155 == v156 then
                return p153.id < p154.id;
            end;

            return v155 < v156;
        end);

        for i, v in ipairs(v149) do
            local v157 = u72[v.id];

            if v157 then
                v157.LayoutOrder = i;
            end;
        end;

        if #v147.items == 0 then
            TextLabel5.Text = "This backpack is empty.";
            TextLabel5.Visible = true;
        elseif #v149 == 0 then
            TextLabel5.Text = "No items match \"" .. v148 .. "\".";
            TextLabel5.Visible = true;
        else
            TextLabel5.Visible = false;
        end;

        u35.Text = "Sort: " .. u152;
    end;

    local function buildCells() -- Line: 752
        -- upvalues: u72 (copy), u70 (ref), ScrollingFrame (copy), drawSlot (ref), ItemIcon (ref), u73 (ref), UserInputService (ref), showTip (copy), hideTip (copy), u87 (ref), u42 (copy), u75 (ref), u84 (ref), paintSelection (copy), paintStrip (copy)
        for _, v in pairs(u72) do
            v:Destroy();
        end;

        table.clear(u72);
        local v158 = u70;

        if not v158 then
            return;
        end;

        for _, v in ipairs(v158.items) do
            local ImageButton2 = Instance.new("ImageButton");
            ImageButton2.Name = "Item_" .. v.id;
            ImageButton2.BackgroundTransparency = 1;
            ImageButton2.Image = "";
            ImageButton2.Selectable = true;
            ImageButton2.ZIndex = 3;
            ImageButton2.Parent = ScrollingFrame;
            drawSlot(ImageButton2, v.id, v.count);
            local v159 = ItemIcon.Sprite(ImageButton2, "inv_select.png", Vector2.zero, 43, UDim2.fromScale(1.08, 1.08));
            v159.Name = "Selected";
            v159.AnchorPoint = Vector2.new(0.5, 0.5);
            v159.Position = UDim2.fromScale(0.5, 0.5);
            v159.ZIndex = 5;
            v159.Visible = v.id == u73;
            ImageButton2.MouseEnter:Connect(function() -- Line: 772
                -- upvalues: UserInputService (ref), showTip (ref), ImageButton2 (copy), v (copy)
                if UserInputService:GetLastInputType() ~= Enum.UserInputType.Touch then
                    showTip(ImageButton2, v);
                end;
            end);
            ImageButton2.MouseLeave:Connect(hideTip);
            ImageButton2.SelectionGained:Connect(function() -- Line: 776
                -- upvalues: showTip (ref), ImageButton2 (copy), v (copy)
                showTip(ImageButton2, v);
            end);
            ImageButton2.SelectionLost:Connect(hideTip);
            ImageButton2.Activated:Connect(function() -- Line: 778
                -- upvalues: UserInputService (ref), showTip (ref), ImageButton2 (copy), v (copy), u87 (ref), u42 (ref), u73 (ref), u75 (ref), u84 (ref), paintSelection (ref), paintStrip (ref)
                if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
                    showTip(ImageButton2, v);
                    local u160 = u87;
                    task.delay(2.5, function() -- Line: 782
                        -- upvalues: u87 (ref), u160 (copy), u42 (ref)
                        if u87 == u160 then
                            u87 = u87 + 1;
                            u42.Visible = false;
                        end;
                    end);
                end;

                local id = v.id;

                if id == u73 then
                    id = nil;
                end;

                u73 = id;
                u75 = nil;
                u84 = nil;
                paintSelection();
                paintStrip();
            end);
            u72[v.id] = ImageButton2;
        end;
    end;

    local function paintHeader() -- Line: 792
        -- upvalues: u70 (ref), TextLabel (copy), ImageLabel (copy), GameConsole (ref), TextLabel2 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref), Color3_new_ret (ref), Color3_fromRGB_ret6 (ref), ago (ref), TextLabel3 (copy), TextLabel4 (copy), commas (ref)
        local v161 = u70;

        if not v161 then
            return;
        end;

        TextLabel.Text = v161.name;
        local where = v161.where;

        if where == "here" then
            ImageLabel.ImageColor3 = GameConsole.ACCENT;
            TextLabel2.TextColor3 = Color3_fromRGB_ret8;
            TextLabel2.Text = "Online";
        elseif where == "elsewhere" then
            ImageLabel.ImageColor3 = Color3_fromRGB_ret7;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.Text = "Other server";
        else
            ImageLabel.ImageColor3 = Color3_fromRGB_ret6;
            TextLabel2.TextColor3 = Color3_new_ret;
            TextLabel2.Text = "Offline";
        end;

        local v162 = {};
        table.insert(v162, not v161.username and "@?" or "@" .. v161.username);
        table.insert(v162, "ID " .. v161.userId);

        if where ~= "here" and v161.savedAt then
            local v163 = "saved " .. ago(v161.savedAt);
            table.insert(v162, v163);
        end;

        TextLabel3.Text = table.concat(v162, "  ·  ");
        local v164 = #v161.items;
        local gems = v161.gems;
        TextLabel4.Text = (commas(gems) .. " " .. "gem" .. (gems == 1 and "" or "s")) .. "  ·  " .. (commas(v164) .. " " .. "item" .. (v164 == 1 and "" or "s")) .. "  ·  " .. v161.used .. "/" .. v161.slots .. " slots";
    end;

    local function measure() -- Line: 820
        -- upvalues: DialogMotion (ref), ScreenGui (copy), u78 (ref), u31 (copy), u32 (copy), ImageLabel (copy), TextLabel2 (copy), TextLabel (copy), TextLabel3 (copy), TextLabel4 (copy), u112 (ref), u98 (ref), u86 (ref), u41 (copy), TextBox (copy), u35 (copy), u37 (copy), u33 (copy), u34 (copy), u36 (copy), u92 (ref), u96 (ref), u97 (ref), TextLabel6 (copy), TextLabel7 (copy), u39 (copy), ImageButton (copy), u95 (ref), u93 (ref), u94 (ref), placeStripText (copy), u38 (copy), ScrollingFrame (copy), UIGridLayout (copy), TextLabel5 (copy), layoutSheet (copy)
        local v165 = DialogMotion.Viewport(ScreenGui);
        local v166 = v165.X < 600 and true or v165.Y < 430;
        local math_min_ret = math.min(v165.X / 36, v165.Y / 26);
        local math_round_ret = math.round(math_min_ret);
        local math_clamp_ret = math.clamp(math_round_ret, 13, 19);
        u78 = math_clamp_ret;
        local v167 = v166 and 10 or 16;
        local math_min_ret2 = math.min(v165.X - 16, 760);
        local math_min_ret3 = math.min(v165.Y - (v166 and 8 or 40), 640);
        local v168 = math_min_ret2 - 17 - v167 * 2;
        local v169 = math_clamp_ret + 3;
        local math_round_ret2 = math.round(math_clamp_ret * 2.4);
        local math_clamp_ret2 = math.clamp(math_round_ret2, 44, 48);

        if not DialogMotion.IsAnimating(u31) then
            u31.Size = UDim2.fromOffset(math_min_ret2, math_min_ret3);
        end;

        local v170 = v167 + 7;
        local v171 = v167 + 8 - 2;
        local math_max_ret = math.max(v169 + 10, math_clamp_ret2);
        local math_round_ret3 = math.round(math_clamp_ret * 7.4);
        local math_round_ret4 = math.round(math_clamp_ret * 1.9);
        local math_max_ret2 = math.max(26, math_round_ret4);
        u32.Size = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret2);
        u32.Position = UDim2.fromOffset(v170 + v168 - math.round(math_clamp_ret2 / 2), v171 + math.round(math_max_ret / 2));
        ImageLabel.Size = UDim2.fromOffset(math_round_ret3, math_max_ret2);
        ImageLabel.Position = UDim2.fromOffset(v170 + v168 - math_clamp_ret2 - 10 - math_round_ret3, v171 + math.round((math_max_ret - math_max_ret2) / 2));
        TextLabel2.TextSize = math_clamp_ret - 1;
        TextLabel.TextSize = v169 + 6;
        TextLabel.Position = UDim2.fromOffset(v170, v171);
        TextLabel.Size = UDim2.fromOffset(v168 - math_clamp_ret2 - 10 - math_round_ret3 - 10, math_max_ret);
        local v172 = v171 + math_max_ret + 2;
        local v173 = math_clamp_ret + 8;
        TextLabel3.TextSize = math_clamp_ret;
        TextLabel4.TextSize = math_clamp_ret;
        local v174;

        if v168 >= 560 then
            local math_floor_ret = math.floor((v168 - 12) / 2);
            TextLabel3.Position = UDim2.fromOffset(v170, v172);
            TextLabel3.Size = UDim2.fromOffset(math_floor_ret, v173);
            TextLabel4.Position = UDim2.fromOffset(v170 + math_floor_ret + 12, v172);
            TextLabel4.Size = UDim2.fromOffset(v168 - math_floor_ret - 12, v173);
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Right;
            v174 = v172 + (v173 + 6);
        else
            TextLabel3.Position = UDim2.fromOffset(v170, v172);
            TextLabel3.Size = UDim2.fromOffset(v168, v173);
            TextLabel4.Position = UDim2.fromOffset(v170, v172 + v173);
            TextLabel4.Size = UDim2.fromOffset(v168, v173);
            TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
            v174 = v172 + (v173 * 2 + 6);
        end;

        u112 = {
            x = v170 - 4,
            y = v174 - 2,
            width = v168 + 10,
            bottom = math_min_ret3 - 14,
            touch = math_clamp_ret2,
            size = math_clamp_ret
        };
        u98 = math_clamp_ret2;
        local math_round_ret5 = math.round(math_clamp_ret * 7.5);
        u86 = math.clamp(math_round_ret5, 112, 140);
        u41.TextSize = math_clamp_ret;
        local math_round_ret6 = math.round(math_clamp_ret * 9);
        local math_clamp_ret3 = math.clamp(math_round_ret6, 128, 176);
        local math_round_ret7 = math.round(math_clamp_ret * 6);
        local math_clamp_ret4 = math.clamp(math_round_ret7, 92, 120);
        TextBox.TextSize = math_clamp_ret;
        TextBox.Position = UDim2.fromOffset(16, 9);
        TextBox.Size = UDim2.new(1, -36, 1, -20);
        u35.TextSize = math_clamp_ret;
        u37.TextSize = math_clamp_ret;
        local v175;

        if math_clamp_ret3 + math_clamp_ret4 + 16 + 180 <= v168 then
            u33.Position = UDim2.fromOffset(v170 - 4, v174 - 2);
            u33.Size = UDim2.fromOffset(v168 - math_clamp_ret3 - math_clamp_ret4 - 16 + 10, math_clamp_ret2 + 4);
            u34.Position = UDim2.fromOffset(v170 + v168 - math_clamp_ret3 - math_clamp_ret4 - 8, v174);
            u34.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret2);
            u36.Position = UDim2.fromOffset(v170 + v168 - math_clamp_ret4, v174);
            u36.Size = UDim2.fromOffset(math_clamp_ret4, math_clamp_ret2);
            v175 = v174 + (math_clamp_ret2 + 10);
        else
            u33.Position = UDim2.fromOffset(v170 - 4, v174 - 2);
            u33.Size = UDim2.fromOffset(v168 + 10, math_clamp_ret2 + 4);
            local v176 = v174 + (math_clamp_ret2 + 8);
            local math_floor_ret = math.floor((v168 - 8) / 2);
            u34.Position = UDim2.fromOffset(v170, v176);
            u34.Size = UDim2.fromOffset(math_floor_ret, math_clamp_ret2);
            u36.Position = UDim2.fromOffset(v170 + math_floor_ret + 8, v176);
            u36.Size = UDim2.fromOffset(v168 - math_floor_ret - 8, math_clamp_ret2);
            v175 = v176 + (math_clamp_ret2 + 10);
        end;

        local v177 = math_min_ret3 - 14;
        local v178 = v175 - 2;
        local v179;

        if v165.Y < 430 then
            v179 = v168 >= 560;
        else
            v179 = false;
        end;

        u92 = v179;
        u96 = math_clamp_ret + 6;
        u97 = math_clamp_ret + 4;
        TextLabel6.TextSize = math_clamp_ret + 1;
        TextLabel7.TextSize = math_clamp_ret - 1;
        local v180, v181;

        if u92 then
            local math_round_ret8 = math.round(v168 * 0.3);
            local math_clamp_ret5 = math.clamp(math_round_ret8, 190, 250);
            v180 = v168 + 10 - math_clamp_ret5 - 8;
            v181 = math.max(80, v177 - v178);
            u39.Position = UDim2.fromOffset(v170 - 4 + v180 + 8, v178);
            u39.Size = UDim2.fromOffset(math_clamp_ret5, v181);
            local v182 = math_clamp_ret2 + 8;
            ImageButton.Position = UDim2.fromOffset(14, 12);
            ImageButton.Size = UDim2.fromOffset(v182, v182);
            u95 = v182 + 12;
        else
            local v183 = math.round(math_clamp_ret * 3.6) + 18;
            local math_max_ret3 = math.max(math_clamp_ret2 + 18, v183);
            v180 = v168 + 10;
            v181 = math.max(80, v177 - math_max_ret3 - 6 - v178);
            u39.Position = UDim2.fromOffset(v170 - 4, v177 - math_max_ret3);
            u39.Size = UDim2.fromOffset(v168 + 10, math_max_ret3);
            local v184 = math_max_ret3 - 24;
            ImageButton.Position = UDim2.fromOffset(12, 10);
            ImageButton.Size = UDim2.fromOffset(v184, v184);
            u93 = v184 + 12 + 10;
            u94 = math.round((math_max_ret3 - u96 - u97) / 2) - 1;
        end;

        placeStripText();
        u38.Position = UDim2.fromOffset(v170 - 4, v178);
        u38.Size = UDim2.fromOffset(v180, v181);
        ScrollingFrame.Position = UDim2.fromOffset(10, 10);
        ScrollingFrame.Size = UDim2.new(1, -22, 1, -22);
        local v185 = v166 and 52 or 60;
        UIGridLayout.CellSize = UDim2.fromOffset(v185, v185);
        TextLabel5.TextSize = math_clamp_ret;
        TextLabel5.Position = UDim2.fromOffset(16, 12);
        TextLabel5.Size = UDim2.new(1, -34, 1, -26);
        layoutSheet();
    end;

    local function otherDialogUp() -- Line: 949
        -- upvalues: u29 (copy)
        if u29:GetAttribute("DialogVisible") == true then
            return true;
        end;

        for _, v in ipairs({ "Rewards", "ModPanel" }) do
            local v186 = u29:FindFirstChild(v);

            if v186 and (v186:IsA("ScreenGui") and v186.Enabled) then
                return true;
            end;
        end;

        local Surgery = u29:FindFirstChild("Surgery");

        if Surgery then
            Surgery = Surgery:FindFirstChild("Shade");
        end;

        local v187;

        if Surgery == nil then
            v187 = false;
        else
            v187 = Surgery:IsA("GuiObject") and Surgery.Visible;
        end;

        return v187;
    end;

    local function setDialog(p188: boolean) -- Line: 962
        -- upvalues: u69 (ref), u29 (copy), otherDialogUp (copy)
        if p188 then
            u69 = true;

            if u29:GetAttribute("DialogOpen") ~= true then
                u29:SetAttribute("DialogOpen", true);
            end;
        elseif u69 then
            u69 = false;

            if not otherDialogUp() then
                u29:SetAttribute("DialogOpen", nil);
            end;
        end;
    end;

    u29:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 971
        -- upvalues: u67 (ref), u68 (ref), u29 (copy), u69 (ref)
        if u67 and (not u68 and u29:GetAttribute("DialogOpen") ~= true) then
            u69 = true;
            u29:SetAttribute("DialogOpen", true);
        end;
    end);

    local function focus() -- Line: 978
        -- upvalues: UserInputService (ref), u72 (copy), GuiService (ref), u36 (copy)
        if not UserInputService.GamepadEnabled or UserInputService.KeyboardEnabled then
            return;
        end;

        local v189 = nil;

        for _, v in pairs(u72) do
            if v.Visible and (not v189 or v.LayoutOrder < v189.LayoutOrder) then
                v189 = v;
            end;
        end;

        GuiService.SelectedObject = v189 or u36;
    end;

    local function endRefresh() -- Line: 987
        -- upvalues: u76 (ref), u77 (ref), u37 (copy), u36 (copy), InventoryChrome (ref)
        u76 = false;
        u77 = u77 + 1;
        u37.Text = "Refresh";
        u36.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
    end;

    local function openPanel() -- Line: 994
        -- upvalues: u68 (ref), u67 (ref), ScreenGui (copy), Frame (copy), u69 (ref), u29 (copy), GameAudio (ref), measure (copy), DialogMotion (ref), u31 (copy), focus (copy)
        local v190 = u68;
        u68 = false;

        if u67 and not v190 then
            return;
        end;

        u67 = true;
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        u69 = true;

        if u29:GetAttribute("DialogOpen") ~= true then
            u29:SetAttribute("DialogOpen", true);
        end;

        if not v190 then
            GameAudio.Play("DialogOpen");
        end;

        measure();
        local Open = DialogMotion.Open;
        local v191 = {
            shadeAlpha = 0.5,
            shade = Frame
        };
        local v192;

        if v190 then
            v192 = measure;
        else
            v192 = nil;
        end;

        v191.onDone = v192;
        Open(u31, v191);
        focus();
    end;

    local function closePanel() -- Line: 1008
        -- upvalues: u67 (ref), u68 (ref), u87 (ref), u42 (copy), TextBox (copy), closeSheet (copy), GameAudio (ref), ScreenGui (copy), GuiService (ref), u69 (ref), otherDialogUp (copy), u29 (copy), DialogMotion (ref), u31 (copy), Frame (copy)
        if not u67 or u68 then
            return;
        end;

        u68 = true;
        u87 = u87 + 1;
        u42.Visible = false;
        TextBox:ReleaseFocus();
        closeSheet();
        GameAudio.Play("DialogClose");
        DialogMotion.Close(u31, {
            shade = Frame
        }, function() -- Line: 1015, Name: done
            -- upvalues: u68 (ref), u67 (ref), ScreenGui (ref), GuiService (ref), u69 (ref), otherDialogUp (ref), u29 (ref)
            if not u68 then
                return;
            end;

            u68 = false;
            u67 = false;
            ScreenGui.Enabled = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
                GuiService.SelectedObject = nil;
            end;

            if u69 then
                u69 = false;

                if not otherDialogUp() then
                    u29:SetAttribute("DialogOpen", nil);
                end;
            end;
        end);
    end;

    function u66.Show(p193: table) -- Line: 1028
        -- upvalues: u70 (ref), u71 (copy), TextBox (copy), u73 (ref), u84 (ref), closeSheet (copy), u80 (ref), u59 (copy), u61 (copy), u79 (ref), u81 (ref), u75 (ref), u76 (ref), u77 (ref), u37 (copy), u36 (copy), InventoryChrome (ref), u87 (ref), u42 (copy), paintHeader (copy), buildCells (copy), arrange (copy), paintStrip (copy), paintSheet (copy), openPanel (copy)
        local v194;

        if u70 == nil then
            v194 = false;
        else
            v194 = u70.userId == p193.userId;
        end;

        u70 = p193;
        table.clear(u71);

        for _, v in ipairs(p193.items) do
            u71[v.id] = v;
        end;

        if v194 then
            if u73 and not u71[u73] then
                u73 = nil;
            end;
        else
            TextBox.Text = "";
            u73 = nil;
            u84 = nil;
            closeSheet();
            u80 = nil;
            u59.Text = "";
            u61.Text = "";
        end;

        if u79 == "form" and u80 then
            local v195 = u71[u80];

            if v195 and (v195.movable > 0 and p193.canTake) then
                u81 = v195.movable;
            else
                closeSheet();
            end;
        end;

        u75 = nil;
        u76 = false;
        u77 = u77 + 1;
        u37.Text = "Refresh";
        u36.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
        u87 = u87 + 1;
        u42.Visible = false;
        paintHeader();
        buildCells();
        arrange();
        paintStrip();
        paintSheet();
        openPanel();
    end;

    function u66.Checked(p196) -- Line: 1064
        -- upvalues: u79 (ref), u80 (ref), u82 (ref), u85 (ref), u83 (ref), paintSheet (copy), UserInputService (ref), GuiService (ref), u64 (copy)
        if u79 ~= "checking" or (typeof(p196) ~= "table" or p196.item ~= u80) then
            return;
        end;

        if typeof(p196.token) ~= "string" or (typeof(p196.amount) ~= "number" or (typeof(p196.fromName) ~= "string" or (typeof(p196.toName) ~= "string" or typeof(p196.reason) ~= "string"))) then
            return;
        end;

        u82 = p196;
        u85 = nil;
        u79 = "confirm";
        u83 = u83 + 1;
        paintSheet();

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = u64;
        end;
    end;

    function u66.CheckProblem(p197: string) -- Line: 1078
        -- upvalues: u79 (ref), u83 (ref), u85 (ref), TextLabel11 (copy), paintSheet (copy)
        if u79 == "checking" or u79 == "moving" then
            u79 = u79 == "moving" and "confirm" or "form";
            u83 = u83 + 1;

            if u79 == "confirm" then
                u85 = p197:gsub("``", ""):gsub("`.", "");
            else
                TextLabel11.Text = p197:gsub("``", ""):gsub("`.", "");
            end;

            paintSheet();
        end;
    end;

    function u66.Moved(p198) -- Line: 1091
        -- upvalues: u79 (ref), closeSheet (copy), u67 (ref), u84 (ref), GameAudio (ref), paintStrip (copy)
        if typeof(p198) ~= "table" or typeof(p198.text) ~= "string" then
            return;
        end;

        closeSheet();

        if not u67 then
            return;
        end;

        u84 = {
            ok = p198.ok == true,
            text = p198.text:gsub("``", ""):gsub("`.", "")
        };

        if u79 == "moving" then
            GameAudio.Play(p198.ok == true and "DialogClose" or "DialogOpen");
        end;

        paintStrip();
    end;

    function u66.Problem(p199: string) -- Line: 1101
        -- upvalues: u67 (ref), u76 (ref), u77 (ref), u37 (copy), u36 (copy), InventoryChrome (ref), u75 (ref), u73 (ref), paintSelection (copy), paintStrip (copy)
        if not u67 then
            return;
        end;

        u76 = false;
        u77 = u77 + 1;
        u37.Text = "Refresh";
        u36.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
        u75 = p199:gsub("``", ""):gsub("`.", "");
        u73 = nil;
        paintSelection();
        paintStrip();
    end;

    u34.Activated:Connect(function() -- Line: 1110
        -- upvalues: u74 (ref), u2 (ref), arrange (copy)
        u74 = u74 % #u2 + 1;
        arrange();
    end);
    u36.Activated:Connect(function() -- Line: 1114
        -- upvalues: u70 (ref), u76 (ref), u77 (ref), u37 (copy), u36 (copy), InventoryChrome (ref), u30 (copy), u66 (copy)
        local v200 = u70;

        if not v200 or u76 then
            return;
        end;

        u76 = true;
        u77 = u77 + 1;
        local u201 = u77;
        u37.Text = "Loading";
        u36.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        u30("Refresh", v200.userId);
        task.delay(10, function() -- Line: 1123
            -- upvalues: u76 (ref), u77 (ref), u201 (copy), u37 (ref), u36 (ref), InventoryChrome (ref), u66 (ref)
            if u76 and u77 == u201 then
                u76 = false;
                u77 = u77 + 1;
                u37.Text = "Refresh";
                u36.ImageColor3 = InventoryChrome.ButtonColors.Secondary;
                u66.Problem("The server didn\'t answer. Try again.");
            end;
        end);
    end);
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1130
        -- upvalues: TextBox (copy), arrange (copy)
        if #TextBox.Text > 40 then
            TextBox.Text = TextBox.Text:sub(1, 40);

            return;
        end;

        arrange();
    end);
    u40.Activated:Connect(openSheet);
    u62.Activated:Connect(function() -- Line: 1135
        -- upvalues: u79 (ref), u83 (ref), paintSheet (copy), closeSheet (copy)
        if u79 ~= "confirm" then
            if u79 == "form" then
                closeSheet();
            end;

            return;
        end;

        u79 = "form";
        u83 = u83 + 1;
        paintSheet();
    end);
    u64.Activated:Connect(function() -- Line: 1144
        -- upvalues: u79 (ref), review (copy), confirmMove (copy)
        if u79 == "form" then
            review();

            return;
        end;

        if u79 == "confirm" then
            confirmMove();
        end;
    end);

    local function step(p202: number) -- Line: 1147
        -- upvalues: u79 (ref), u54 (copy), u81 (ref)
        if u79 ~= "form" then
            return;
        end;

        local v203 = tonumber(u54.Text);

        if not v203 or v203 % 1 ~= 0 then
            v203 = nil;
        end;

        local math_max_ret = math.max(1, u81);
        local math_clamp_ret = math.clamp((v203 or 0) + p202, 1, math_max_ret);
        u54.Text = tostring(math_clamp_ret);
    end;

    u52.Activated:Connect(function() -- Line: 1152
        -- upvalues: u79 (ref), u54 (copy), u81 (ref)
        if u79 ~= "form" then
            return;
        end;

        local v204 = tonumber(u54.Text);

        if not v204 or v204 % 1 ~= 0 then
            v204 = nil;
        end;

        local math_max_ret = math.max(1, u81);
        local math_clamp_ret = math.clamp((v204 or 0) + -1, 1, math_max_ret);
        u54.Text = tostring(math_clamp_ret);
    end);
    u55.Activated:Connect(function() -- Line: 1153
        -- upvalues: u79 (ref), u54 (copy), u81 (ref)
        if u79 ~= "form" then
            return;
        end;

        local v205 = tonumber(u54.Text);

        if not v205 or v205 % 1 ~= 0 then
            v205 = nil;
        end;

        local math_max_ret = math.max(1, u81);
        local math_clamp_ret = math.clamp((v205 or 0) + 1, 1, math_max_ret);
        u54.Text = tostring(math_clamp_ret);
    end);
    u56.Activated:Connect(function() -- Line: 1154
        -- upvalues: u79 (ref), u54 (copy), u81 (ref)
        if u79 == "form" then
            u54.Text = tostring(u81);
        end;
    end);
    u54:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1157
        -- upvalues: u54 (copy)
        local v206 = u54.Text:gsub("%D", ""):sub(1, 4);

        if v206 ~= u54.Text then
            u54.Text = v206;
        end;
    end);
    u54.FocusLost:Connect(function() -- Line: 1161
        -- upvalues: u54 (copy), u81 (ref)
        local v207 = tonumber(u54.Text);

        if not v207 or v207 % 1 ~= 0 then
            v207 = nil;
        end;

        if v207 then
            local math_max_ret = math.max(1, u81);
            local math_clamp_ret = math.clamp(v207, 1, math_max_ret);
            u54.Text = tostring(math_clamp_ret);
        end;
    end);
    u59:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1165
        -- upvalues: u59 (copy)
        if #u59.Text > 40 then
            u59.Text = u59.Text:sub(1, 40);
        end;
    end);
    u61:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1168
        -- upvalues: u61 (copy)
        if #u61.Text > 160 then
            u61.Text = u61.Text:sub(1, 160);
        end;
    end);
    u61.FocusLost:Connect(function(p208) -- Line: 1171
        -- upvalues: u79 (ref), review (copy)
        if p208 and u79 == "form" then
            review();
        end;
    end);
    u32.Activated:Connect(closePanel);
    Frame.InputBegan:Connect(function(p209) -- Line: 1175
        -- upvalues: u31 (copy), closePanel (copy)
        local UserInputType = p209.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p209.Position.X, p209.Position.Y);
        local AbsolutePosition = u31.AbsolutePosition;
        local AbsoluteSize = u31.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
            closePanel();
        end;
    end);
    UserInputService.InputBegan:Connect(function(p210) -- Line: 1182
        -- upvalues: u67 (ref), UserInputService (ref), u79 (ref), closeSheet (copy), closePanel (copy)
        if not u67 then
            return;
        end;

        local v211 = UserInputService:GetFocusedTextBox() ~= nil;

        if p210.KeyCode == Enum.KeyCode.ButtonB or p210.KeyCode == Enum.KeyCode.Escape and not v211 then
            if u79 == "form" or u79 == "confirm" then
                closeSheet();

                return;
            end;

            if not u79 then
                closePanel();
            end;
        end;
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 1194
        -- upvalues: u67 (ref), u68 (ref), DialogMotion (ref), u31 (copy), measure (copy)
        if u67 and not u68 then
            if DialogMotion.DeferLayout(u31, measure) then
                return;
            end;

            measure();
        end;
    end);
    paintStrip();
    u66.Close = closePanel;

    function u66.IsOpen() -- Line: 1203
        -- upvalues: u67 (ref)
        return u67;
    end;

    return u66;
end;

return v1;