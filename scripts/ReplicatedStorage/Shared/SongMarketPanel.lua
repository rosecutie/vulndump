-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local SongPreview = require(script_Parent.SongPreview);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local FONT = InventoryChrome.FONT;
local COUNT_FONT = InventoryChrome.COUNT_FONT;
local SourceSansBold = Enum.Font.SourceSansBold;
local Color3_fromRGB_ret = Color3.fromRGB(10, 44, 60);
local Color3_fromRGB_ret2 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret3 = Color3.fromRGB(46, 130, 162);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(38, 96, 122);
local Color3_fromRGB_ret6 = Color3.fromRGB(71, 121, 146);
local Color3_fromRGB_ret7 = Color3.fromRGB(96, 120, 132);
local Color3_fromRGB_ret8 = Color3.fromRGB(176, 72, 72);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret9 = Color3.fromRGB(190, 222, 234);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret10 = Color3.fromRGB(255, 209, 29);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 107, 107);
local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local u2 = nil;
local u3 = false;

local function events() -- Line: 89
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("SongMarket");
    end;

    if Events and Events:IsA("RemoteEvent") then
        return Events;
    end;

    return nil;
end;

local function fire(...) -- Line: 95
    -- upvalues: ReplicatedStorage (copy)
    local Events = ReplicatedStorage:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("SongMarket");
    end;

    if not (Events and Events:IsA("RemoteEvent")) then
        Events = nil;
    end;

    if not Events then
        return false;
    end;

    Events:FireServer(...);

    return true;
end;

local function commas(p4: number) -- Line: 102
    local math_floor_ret = math.floor(p4);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function lockText(p5: number) -- Line: 109
    local math_floor_ret = math.floor(p5);
    local math_max_ret = math.max(0, math_floor_ret);
    local v6 = math_max_ret // 10000;
    local v7 = math_max_ret % 10000 // 100;
    local v8 = math_max_ret % 100;
    local v9 = {};

    if v6 > 0 then
        local math_floor_ret2 = math.floor(v6);
        local v10 = tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " BGL";
        table.insert(v9, v10);
    end;

    if v7 > 0 then
        table.insert(v9, v7 .. " DL");
    end;

    if v8 > 0 or #v9 == 0 then
        table.insert(v9, v8 .. " WL");
    end;

    return table.concat(v9, " ");
end;

local function nameOf(p11: number) -- Line: 119
    -- upvalues: ItemAtlas (copy)
    local v12 = ItemAtlas[p11];

    if v12 then
        return v12.name;
    end;

    return "Item " .. p11;
end;

local function textWidth(p13: string, p14: number) -- Line: 124
    -- upvalues: TextService (copy), SourceSansBold (copy)
    local v15 = TextService:GetTextSize(p13, p14, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;

    return math.ceil(v15);
end;

local function wrapSize(p16: string, p17: number, p18: number) -- Line: 129
    -- upvalues: TextService (copy), SourceSansBold (copy)
    return TextService:GetTextSize(p16, p17, SourceSansBold, Vector2.new(math.max(20, p18 / 1.22), 1000));
end;

local function blank(p19: userdata, p20: string) -- Line: 133
    local Frame = Instance.new("Frame");
    Frame.Name = p20;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 3;
    Frame.Parent = p19;

    return Frame;
end;

local function label(p21: userdata, p22: string, p23: string, p24, p25: boolean?) -- Line: 143
    -- upvalues: FONT (copy), Color3_new_ret (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p22;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p23;
    TextLabel.TextColor3 = p24 or Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p21;

    if p25 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function box(p26: string, p27: userdata, p28: string, p29, p30: number) -- Line: 158
    -- upvalues: GameConsole (copy)
    return GameConsole.Box(p26, p27, p28, p29, p30);
end;

local function drawItem(p31: userdata, p32: number) -- Line: 162
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(p31:GetChildren()) do
        child:Destroy();
    end;

    local v33 = ItemAtlas[p32];

    if v33 then
        ItemIcon.Draw(p31, v33, UDim2.fromScale(1, 1));
    end;
end;

local function bars(p34: userdata, p35: table, p36) -- Line: 169
    for _, v in ipairs(p35) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = p36;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(v.x, -1, v.y, -2);
        Frame.Size = UDim2.new(v.w, 0, 0, 4);
        Frame.Rotation = v.angle;
        Frame.ZIndex = 4;
        Frame.Parent = p34;
    end;
end;

local function paint(p37: userdata, p38: userdata, p39, p40: string?, p41: boolean?) -- Line: 184
    -- upvalues: InventoryChrome (copy), ACCENT (copy)
    local v42;

    if p41 == false then
        v42 = InventoryChrome.ButtonColors.Disabled;
    else
        v42 = InventoryChrome.ButtonTint(p39);
    end;

    p37.ImageColor3 = v42;
    p37.Active = p41 ~= false;
    p37.AutoButtonColor = false;
    local v43 = p39 == ACCENT;
    local CaptionShadow = p37:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = not v43;
    end;

    if p40 then
        p38.Text = p40;
    end;
end;

local function button(p44: userdata, p45: string, p46: string, p47) -- Line: 194
    -- upvalues: GameConsole (copy), InventoryChrome (copy), ACCENT (copy)
    local v48, v49 = GameConsole.PixelButton(p44, p45, p47);
    v48.Selectable = true;
    v48.ZIndex = 3;
    v49.TextTruncate = Enum.TextTruncate.AtEnd;
    v48.ImageColor3 = InventoryChrome.ButtonTint(p47);
    v48.Active = true;
    v48.AutoButtonColor = false;
    local v50 = p47 == ACCENT;
    local CaptionShadow = v48:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = not v50;
    end;

    if p46 then
        v49.Text = p46;
    end;

    return v48, v49;
end;

local function textField(p51: userdata, p52: string, p53: string) -- Line: 203
    -- upvalues: Color3_fromRGB_ret4 (copy), GameConsole (copy), FONT (copy), Color3_new_ret (copy)
    local v54 = GameConsole.Box("ImageLabel", p51, p52, Color3_fromRGB_ret4, 0);
    v54.ZIndex = 3;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Field";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT;
    TextBox.PlaceholderText = p53;
    TextBox.PlaceholderColor3 = Color3.fromRGB(160, 198, 212);
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
    TextBox.Position = UDim2.fromOffset(14, -1);
    TextBox.Size = UDim2.new(1, -30, 1, -3);
    TextBox.ZIndex = 3;
    TextBox.Parent = v54;

    return v54, TextBox;
end;

local u55 = { {
        key = "player",
        name = "Player Songs",
        icon = 420
    }, {
        key = "team",
        name = "Firefly Team",
        icon = 4632
    }, {
        key = "mine",
        name = "My Songs",
        icon = 412
    } };

local function build(u56: userdata) -- Line: 230
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), GameConsole (copy), InventoryChrome (copy), ACCENT (copy), bars (copy), Color3_new_ret (copy), drawItem (copy), FONT (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), u55 (copy), Color3_fromRGB_ret2 (copy), textField (copy), Color3_fromRGB_ret9 (copy), GameAudio (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), GuiService (copy), TextService (copy), SourceSansBold (copy), TweenService (copy), TweenInfo_new_ret (copy), WorldNames (copy), fire (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret7 (copy), DialogMotion (copy), SongPreview (copy), lockText (copy), COUNT_FONT (copy), ItemAtlas (copy), Color3_fromRGB_ret8 (copy), UserInputService (copy), Players (copy), ReplicatedStorage (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SongMarket";
    ScreenGui.DisplayOrder = 22;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u56;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = 3;
    Frame.Parent = ScreenGui;
    Frame.ZIndex = 1;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Panel";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Active = true;
    local u57 = {};
    local u58 = {
        open = false,
        closing = false,
        ownsDialog = false,
        options = nil,
        wantSell = false,
        tab = "player",
        sort = "new",
        query = "",
        selected = nil,
        detailOpen = false,
        narrow = false,
        compact = false,
        playing = nil,
        waitingPreview = nil,
        pending = nil,
        token = 0,
        here = nil,
        wl = nil,
        rules = nil,
        toastToken = 0,
        asked = {},
        report = {}
    };
    local u59 = {};
    local u60 = {
        unit = 44,
        text = 16,
        small = 13,
        row = 62,
        gap = 8,
        listWidth = 0
    };
    local u61 = 0;
    local u62 = 0;
    local u63 = 0;
    local u64 = 0;
    local u65 = 0;
    local u66 = 0;
    local u67 = 0;
    local u68 = 0;
    local u69 = 0;
    local u70 = 0;
    local u71 = 0;
    local u72 = false;
    local u73 = 0;
    local u74 = false;
    local v75 = Color3_fromRGB_ret5;
    local v76, v77 = GameConsole.PixelButton(Frame2, "Back", v75);
    v76.Selectable = true;
    v76.ZIndex = 3;
    v77.TextTruncate = Enum.TextTruncate.AtEnd;
    v76.ImageColor3 = InventoryChrome.ButtonTint(v75);
    v76.Active = true;
    v76.AutoButtonColor = false;
    local v78 = v75 == ACCENT;
    local CaptionShadow = v76:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = not v78;
    end;

    v77.Text = "Gem Store";
    u57.back = v76;
    u57.backCaption = v77;
    u57.backCaption.TextXAlignment = Enum.TextXAlignment.Left;
    local back = u57.back;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Chevron";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = 3;
    Frame3.Parent = back;
    u57.chevron = Frame3;
    bars(u57.chevron, { {
            angle = -45,
            x = 0.5,
            y = 0.32,
            w = 0.62
        }, {
            angle = 45,
            x = 0.5,
            y = 0.68,
            w = 0.62
        } }, Color3_new_ret);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "TitleIcon";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.ZIndex = 3;
    Frame4.Parent = Frame2;
    u57.titleIcon = Frame4;
    drawItem(u57.titleIcon, 4632);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Song Market";
    TextLabel.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = Frame2;
    InventoryChrome.Shadow(TextLabel);
    u57.title = TextLabel;
    u57.balance = GameConsole.Box("ImageLabel", Frame2, "Balance", Color3_fromRGB_ret4, 0);
    u57.balance.ZIndex = 3;
    local balance = u57.balance;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Lock";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.ZIndex = 3;
    Frame5.Parent = balance;
    u57.balanceIcon = Frame5;
    drawItem(u57.balanceIcon, 242);
    local balance2 = u57.balance;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Amount";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = balance2;
    u57.balanceText = TextLabel2;
    u57.balanceText.TextXAlignment = Enum.TextXAlignment.Right;
    u57.close = GameConsole.PixelButton(Frame2, "Close", Color3_fromRGB_ret6);
    u57.close.Selectable = true;
    u57.close.ZIndex = 3;
    bars(u57.close, { {
            angle = 45,
            x = 0.5,
            y = 0.5,
            w = 0.42
        }, {
            angle = -45,
            x = 0.5,
            y = 0.5,
            w = 0.42
        } }, Color3_new_ret);
    u57.rail = GameConsole.Box("ImageLabel", Frame2, "Rail", Color3_fromRGB_ret4, 0.1);
    u57.rail.ZIndex = 0;
    u57.tabs = {};

    for _, v in ipairs(u55) do
        local name = v.name;
        local v79 = Color3_fromRGB_ret5;
        local v80, v81 = GameConsole.PixelButton(Frame2, "Tab_" .. v.key, v79);
        v80.Selectable = true;
        v80.ZIndex = 3;
        v81.TextTruncate = Enum.TextTruncate.AtEnd;
        v80.ImageColor3 = InventoryChrome.ButtonTint(v79);
        v80.Active = true;
        v80.AutoButtonColor = false;
        local v82 = v79 == ACCENT;
        local CaptionShadow2 = v80:FindFirstChild("CaptionShadow");

        if CaptionShadow2 then
            CaptionShadow2.Visible = not v82;
        end;

        if name then
            v81.Text = name;
        end;

        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Icon";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 3;
        Frame6.Parent = v80;
        drawItem(Frame6, v.icon);
        u57.tabs[v.key] = {
            button = v80,
            caption = v81,
            icon = Frame6
        };
    end;

    u57.content = GameConsole.Box("ImageLabel", Frame2, "Content", Color3_fromRGB_ret2, 0.06);
    u57.content.ZIndex = 0;
    local v83 = Color3_fromRGB_ret5;
    local v84, v85 = GameConsole.PixelButton(Frame2, "SortNew", v83);
    v84.Selectable = true;
    v84.ZIndex = 3;
    v85.TextTruncate = Enum.TextTruncate.AtEnd;
    v84.ImageColor3 = InventoryChrome.ButtonTint(v83);
    v84.Active = true;
    v84.AutoButtonColor = false;
    local v86 = v83 == ACCENT;
    local CaptionShadow2 = v84:FindFirstChild("CaptionShadow");

    if CaptionShadow2 then
        CaptionShadow2.Visible = not v86;
    end;

    v85.Text = "Newest";
    u57.sortNew = v84;
    u57.sortNewCaption = v85;
    local v87 = Color3_fromRGB_ret5;
    local v88, v89 = GameConsole.PixelButton(Frame2, "SortSales", v87);
    v88.Selectable = true;
    v88.ZIndex = 3;
    v89.TextTruncate = Enum.TextTruncate.AtEnd;
    v88.ImageColor3 = InventoryChrome.ButtonTint(v87);
    v88.Active = true;
    v88.AutoButtonColor = false;
    local v90 = v87 == ACCENT;
    local CaptionShadow3 = v88:FindFirstChild("CaptionShadow");

    if CaptionShadow3 then
        CaptionShadow3.Visible = not v90;
    end;

    v89.Text = "Best selling";
    u57.sortSales = v88;
    u57.sortSalesCaption = v89;
    local v91, v92 = textField(Frame2, "Search", "Search songs, sellers or worlds");
    u57.searchBox = v91;
    u57.search = v92;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Songs";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret9;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ZIndex = 3;
    ScrollingFrame.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local UIPadding = Instance.new("UIPadding");
    local UDim_new_ret = UDim.new(0, 2);
    local UDim_new_ret2 = UDim.new(0, 4);
    UIPadding.PaddingLeft = UDim_new_ret;
    UIPadding.PaddingRight = UDim_new_ret2;
    local UDim_new_ret3 = UDim.new(0, 2);
    local UDim_new_ret4 = UDim.new(0, 8);
    UIPadding.PaddingTop = UDim_new_ret3;
    UIPadding.PaddingBottom = UDim_new_ret4;
    UIPadding.Parent = ScrollingFrame;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Notice";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.ZIndex = 3;
    Frame6.Parent = Frame2;
    u57.notice = Frame6;
    local notice = u57.notice;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Text";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = notice;
    u57.noticeText = TextLabel3;
    u57.noticeText.TextXAlignment = Enum.TextXAlignment.Center;
    u57.noticeText.TextYAlignment = Enum.TextYAlignment.Bottom;
    u57.noticeText.TextWrapped = true;
    u57.noticeText.TextTruncate = Enum.TextTruncate.None;
    local v93 = Color3_fromRGB_ret6;
    local v94, v95 = GameConsole.PixelButton(u57.notice, "Action", v93);
    v94.Selectable = true;
    v94.ZIndex = 3;
    v95.TextTruncate = Enum.TextTruncate.AtEnd;
    v94.ImageColor3 = InventoryChrome.ButtonTint(v93);
    v94.Active = true;
    v94.AutoButtonColor = false;
    local v96 = v93 == ACCENT;
    local CaptionShadow4 = v94:FindFirstChild("CaptionShadow");

    if CaptionShadow4 then
        CaptionShadow4.Visible = not v96;
    end;

    v95.Text = "";
    u57.noticeAction = v94;
    u57.noticeCaption = v95;
    local u97 = nil;
    u57.noticeAction.Activated:Connect(function() -- Line: 337
        -- upvalues: GameAudio (ref), u97 (ref)
        GameAudio.Play("Click");

        if u97 then
            u97();
        end;
    end);
    u57.sheetShade = Instance.new("TextButton");
    u57.sheetShade.Name = "SheetShade";
    u57.sheetShade.Text = "";
    u57.sheetShade.AutoButtonColor = false;
    u57.sheetShade.BorderSizePixel = 0;
    u57.sheetShade.BackgroundColor3 = Color3_fromRGB_ret;
    u57.sheetShade.BackgroundTransparency = 0.35;
    u57.sheetShade.Size = UDim2.fromScale(1, 1);
    u57.sheetShade.Visible = false;
    u57.sheetShade.ZIndex = 5;
    u57.sheetShade.Parent = Frame2;
    local u98 = GameConsole.Box("ImageLabel", Frame2, "Detail", Color3_fromRGB_ret4, 0);
    u98.Active = true;
    u98.ZIndex = 6;
    u57.detail = u98;
    local v99 = Color3_fromRGB_ret6;
    local v100, v101 = GameConsole.PixelButton(u98, "BackToList", v99);
    v100.Selectable = true;
    v100.ZIndex = 3;
    v101.TextTruncate = Enum.TextTruncate.AtEnd;
    v100.ImageColor3 = InventoryChrome.ButtonTint(v99);
    v100.Active = true;
    v100.AutoButtonColor = false;
    local v102 = v99 == ACCENT;
    local CaptionShadow5 = v100:FindFirstChild("CaptionShadow");

    if CaptionShadow5 then
        CaptionShadow5.Visible = not v102;
    end;

    v101.Text = "Back to songs";
    u57.detailBack = v100;
    u57.detailBackCaption = v101;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Icon";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.ZIndex = 3;
    Frame7.Parent = u98;
    u57.detailIcon = Frame7;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Title";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "";
    TextLabel4.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = u98;
    InventoryChrome.Shadow(TextLabel4);
    u57.detailTitle = TextLabel4;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "By";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = u98;
    u57.detailBy = TextLabel5;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Price";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT;
    TextLabel6.Text = "";
    TextLabel6.TextColor3 = Color3_fromRGB_ret10 or Color3_new_ret;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 3;
    TextLabel6.Parent = u98;
    u57.detailPrice = TextLabel6;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Stats";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = "";
    TextLabel7.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel7.ZIndex = 3;
    TextLabel7.Parent = u98;
    u57.detailStats = TextLabel7;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "NeedsHeading";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT;
    TextLabel8.Text = "Every paste uses";
    TextLabel8.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 3;
    TextLabel8.Parent = u98;
    u57.needsHeading = TextLabel8;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "Needs";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ScrollBarThickness = 4;
    ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret9;
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.CanvasSize = UDim2.new();
    ScrollingFrame2.ZIndex = 3;
    ScrollingFrame2.Parent = u98;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = ScrollingFrame2;
    u57.needs = ScrollingFrame2;
    local v103 = ACCENT;
    local v104, v105 = GameConsole.PixelButton(u98, "Primary", v103);
    v104.Selectable = true;
    v104.ZIndex = 3;
    v105.TextTruncate = Enum.TextTruncate.AtEnd;
    v104.ImageColor3 = InventoryChrome.ButtonTint(v103);
    v104.Active = true;
    v104.AutoButtonColor = false;
    local v106 = v103 == ACCENT;
    local CaptionShadow6 = v104:FindFirstChild("CaptionShadow");

    if CaptionShadow6 then
        CaptionShadow6.Visible = not v106;
    end;

    v105.Text = "";
    u57.primary = v104;
    u57.primaryCaption = v105;
    local v107 = Color3_fromRGB_ret6;
    local v108, v109 = GameConsole.PixelButton(u98, "Preview", v107);
    v108.Selectable = true;
    v108.ZIndex = 3;
    v109.TextTruncate = Enum.TextTruncate.AtEnd;
    v108.ImageColor3 = InventoryChrome.ButtonTint(v107);
    v108.Active = true;
    v108.AutoButtonColor = false;
    local v110 = v107 == ACCENT;
    local CaptionShadow7 = v108:FindFirstChild("CaptionShadow");

    if CaptionShadow7 then
        CaptionShadow7.Visible = not v110;
    end;

    v109.Text = "Preview";
    u57.preview = v108;
    u57.previewCaption = v109;
    local v111 = Color3_fromRGB_ret6;
    local v112, v113 = GameConsole.PixelButton(u98, "Warp", v111);
    v112.Selectable = true;
    v112.ZIndex = 3;
    v113.TextTruncate = Enum.TextTruncate.AtEnd;
    v112.ImageColor3 = InventoryChrome.ButtonTint(v111);
    v112.Active = true;
    v112.AutoButtonColor = false;
    local v114 = v111 == ACCENT;
    local CaptionShadow8 = v112:FindFirstChild("CaptionShadow");

    if CaptionShadow8 then
        CaptionShadow8.Visible = not v114;
    end;

    v113.Text = "Warp";
    u57.warp = v112;
    u57.warpCaption = v113;
    local v115 = Color3_fromRGB_ret6;
    local v116, v117 = GameConsole.PixelButton(u98, "Secondary", v115);
    v116.Selectable = true;
    v116.ZIndex = 3;
    v117.TextTruncate = Enum.TextTruncate.AtEnd;
    v116.ImageColor3 = InventoryChrome.ButtonTint(v115);
    v116.Active = true;
    v116.AutoButtonColor = false;
    local v118 = v115 == ACCENT;
    local CaptionShadow9 = v116:FindFirstChild("CaptionShadow");

    if CaptionShadow9 then
        CaptionShadow9.Visible = not v118;
    end;

    v117.Text = "";
    u57.secondary = v116;
    u57.secondaryCaption = v117;
    local TextLabel9 = Instance.new("TextLabel");
    TextLabel9.Name = "Footnote";
    TextLabel9.BackgroundTransparency = 1;
    TextLabel9.FontFace = FONT;
    TextLabel9.Text = "";
    TextLabel9.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
    TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel9.ZIndex = 3;
    TextLabel9.Parent = u98;
    u57.footnote = TextLabel9;
    u57.footnote.TextWrapped = true;
    u57.footnote.TextTruncate = Enum.TextTruncate.None;
    u57.footnote.TextYAlignment = Enum.TextYAlignment.Top;
    u57.footnote.RichText = true;
    local TextLabel10 = Instance.new("TextLabel");
    TextLabel10.Name = "Empty";
    TextLabel10.BackgroundTransparency = 1;
    TextLabel10.FontFace = FONT;
    TextLabel10.Text = "Pick a song to hear it and see the blocks it needs.";
    TextLabel10.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
    TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel10.ZIndex = 3;
    TextLabel10.Parent = u98;
    u57.detailEmpty = TextLabel10;
    u57.detailEmpty.TextXAlignment = Enum.TextXAlignment.Center;
    u57.detailEmpty.TextWrapped = true;
    u57.detailEmpty.TextTruncate = Enum.TextTruncate.None;
    u57.modalShade = Instance.new("TextButton");
    u57.modalShade.Name = "ConfirmShade";
    u57.modalShade.Text = "";
    u57.modalShade.AutoButtonColor = false;
    u57.modalShade.BorderSizePixel = 0;
    u57.modalShade.BackgroundColor3 = Color3_fromRGB_ret;
    u57.modalShade.BackgroundTransparency = 0.3;
    u57.modalShade.Size = UDim2.fromScale(1, 1);
    u57.modalShade.Visible = false;
    u57.modalShade.ZIndex = 8;
    u57.modalShade.Parent = Frame2;
    local u119 = GameConsole.Box("ImageLabel", Frame2, "Confirm", Color3_fromRGB_ret2, 0);
    u119.Active = true;
    u119.Visible = false;
    u119.ZIndex = 9;
    u119.AnchorPoint = Vector2.new(0.5, 0.5);
    u119.Position = UDim2.fromScale(0.5, 0.5);
    u57.modal = u119;
    local TextLabel11 = Instance.new("TextLabel");
    TextLabel11.Name = "Title";
    TextLabel11.BackgroundTransparency = 1;
    TextLabel11.FontFace = FONT;
    TextLabel11.Text = "";
    TextLabel11.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel11.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel11.ZIndex = 3;
    TextLabel11.Parent = u119;
    InventoryChrome.Shadow(TextLabel11);
    u57.modalTitle = TextLabel11;
    local ScrollingFrame3 = Instance.new("ScrollingFrame");
    ScrollingFrame3.Name = "Body";
    ScrollingFrame3.BackgroundTransparency = 1;
    ScrollingFrame3.BorderSizePixel = 0;
    ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame3.ScrollBarThickness = 4;
    ScrollingFrame3.ScrollBarImageColor3 = Color3_fromRGB_ret9;
    ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame3.CanvasSize = UDim2.new();
    ScrollingFrame3.ZIndex = 3;
    ScrollingFrame3.Parent = u119;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 6);
    UIListLayout2.Parent = ScrollingFrame3;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.PaddingRight = UDim.new(0, 8);
    UIPadding2.Parent = ScrollingFrame3;
    local TextLabel12 = Instance.new("TextLabel");
    TextLabel12.Name = "Error";
    TextLabel12.BackgroundTransparency = 1;
    TextLabel12.FontFace = FONT;
    TextLabel12.Text = "";
    TextLabel12.TextColor3 = Color3_fromRGB_ret11 or Color3_new_ret;
    TextLabel12.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel12.ZIndex = 3;
    TextLabel12.Parent = u119;
    u57.modalError = TextLabel12;
    u57.modalError.TextWrapped = true;
    u57.modalError.TextTruncate = Enum.TextTruncate.None;
    local v120 = Color3_fromRGB_ret6;
    local v121, v122 = GameConsole.PixelButton(u119, "Cancel", v120);
    v121.Selectable = true;
    v121.ZIndex = 3;
    v122.TextTruncate = Enum.TextTruncate.AtEnd;
    v121.ImageColor3 = InventoryChrome.ButtonTint(v120);
    v121.Active = true;
    v121.AutoButtonColor = false;
    local v123 = v120 == ACCENT;
    local CaptionShadow10 = v121:FindFirstChild("CaptionShadow");

    if CaptionShadow10 then
        CaptionShadow10.Visible = not v123;
    end;

    v122.Text = "Cancel";
    u57.cancel = v121;
    u57.cancelCaption = v122;
    local v124 = Color3_fromRGB_ret6;
    local v125, v126 = GameConsole.PixelButton(u119, "Extra", v124);
    v125.Selectable = true;
    v125.ZIndex = 3;
    v126.TextTruncate = Enum.TextTruncate.AtEnd;
    v125.ImageColor3 = InventoryChrome.ButtonTint(v124);
    v125.Active = true;
    v125.AutoButtonColor = false;
    local v127 = v124 == ACCENT;
    local CaptionShadow11 = v125:FindFirstChild("CaptionShadow");

    if CaptionShadow11 then
        CaptionShadow11.Visible = not v127;
    end;

    v126.Text = "";
    u57.extra = v125;
    u57.extraCaption = v126;
    local v128 = ACCENT;
    local v129, v130 = GameConsole.PixelButton(u119, "Confirm", v128);
    v129.Selectable = true;
    v129.ZIndex = 3;
    v130.TextTruncate = Enum.TextTruncate.AtEnd;
    v129.ImageColor3 = InventoryChrome.ButtonTint(v128);
    v129.Active = true;
    v129.AutoButtonColor = false;
    local v131 = v128 == ACCENT;
    local CaptionShadow12 = v129:FindFirstChild("CaptionShadow");

    if CaptionShadow12 then
        CaptionShadow12.Visible = not v131;
    end;

    v130.Text = "";
    u57.confirm = v129;
    u57.confirmCaption = v130;
    local u132 = GameConsole.Box("ImageLabel", Frame2, "Toast", Color3_fromRGB_ret4, 0);
    u132.Visible = false;
    u132.ZIndex = 10;
    u132.AnchorPoint = Vector2.new(0.5, 0);
    local TextLabel13 = Instance.new("TextLabel");
    TextLabel13.Name = "Text";
    TextLabel13.BackgroundTransparency = 1;
    TextLabel13.FontFace = FONT;
    TextLabel13.Text = "";
    TextLabel13.TextColor3 = Color3_new_ret or Color3_new_ret;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel13.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel13.ZIndex = 3;
    TextLabel13.Parent = u132;
    TextLabel13.TextWrapped = true;
    TextLabel13.TextTruncate = Enum.TextTruncate.None;
    TextLabel13.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel13.Position = UDim2.fromOffset(14, 4);
    TextLabel13.Size = UDim2.new(1, -30, 1, -15);
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = u132;

    local function moving() -- Line: 455
        -- upvalues: GuiService (ref)
        return not GuiService.ReducedMotionEnabled;
    end;

    local function toast(p133: boolean, p134: string) -- Line: 461
        -- upvalues: u58 (copy), Frame2 (copy), u60 (copy), TextService (ref), SourceSansBold (ref), TextLabel13 (copy), ACCENT (ref), Color3_fromRGB_ret11 (ref), u132 (copy), GuiService (ref), UIScale (copy), TweenService (ref), TweenInfo_new_ret (ref), GameAudio (ref)
        local v135 = u58;
        v135.toastToken = v135.toastToken + 1;
        local toastToken = u58.toastToken;
        local math_min_ret = math.min(Frame2.AbsoluteSize.X - 24, 560);
        local text = u60.text;
        local math_max_ret = math.max(100, math_min_ret - 50);
        local TextSize = TextService:GetTextSize(p134, text, SourceSansBold, Vector2.new(math.max(20, math_max_ret / 1.22), 1000));
        local v136 = u60.unit + 8;
        local math_min_ret2 = math.min(u60.text * 4 + 30, TextSize.Y + 34);
        local math_max_ret2 = math.max(v136, math_min_ret2);
        TextLabel13.Text = p134;
        TextLabel13.TextSize = u60.text;
        local v137;

        if p133 then
            v137 = ACCENT;
        else
            v137 = Color3_fromRGB_ret11;
        end;

        TextLabel13.TextColor3 = v137;
        u132.Size = UDim2.fromOffset(math_min_ret, math_max_ret2);
        u132.Position = UDim2.new(0.5, 0, 1, -(math_max_ret2 + 14));
        u132.Visible = true;

        if not GuiService.ReducedMotionEnabled then
            UIScale.Scale = 0.9;
            TweenService:Create(UIScale, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;

        GameAudio.Play(p133 and "TradeComplete" or "DialogCancel");
        task.delay(4.5, function() -- Line: 478
            -- upvalues: u58 (ref), toastToken (copy), u132 (ref)
            if u58.toastToken == toastToken then
                u132.Visible = false;
            end;
        end);
    end;

    local function currentPage() -- Line: 484
        -- upvalues: u59 (copy), u58 (copy)
        return u59[u58.tab];
    end;

    local function findEntry(p138: string?) -- Line: 488
        -- upvalues: u59 (copy), u58 (copy)
        local v139 = u59[u58.tab];

        if not (p138 and v139) then
            return nil;
        end;

        for _, v in ipairs(v139.listings or {}) do
            if v.id == p138 then
                return v;
            end;
        end;

        for _, v in ipairs(v139.entries) do
            if v.id == p138 then
                return v;
            end;
        end;

        return nil;
    end;

    local function matches(p140: table) -- Line: 500
        -- upvalues: u58 (copy)
        if u58.query == "" then
            return true;
        end;

        local string_lower_ret = string.lower(u58.query);
        local v141;

        if string.find(string.lower(p140.title), string_lower_ret, 1, true) == nil and (p140.seller == nil or string.find(string.lower(p140.seller), string_lower_ret, 1, true) == nil) then
            if p140.world == nil then
                v141 = false;
            else
                v141 = string.find(string.lower(p140.world), string_lower_ret, 1, true) ~= nil;
            end;
        else
            v141 = true;
        end;

        return v141;
    end;

    local function sameWorld(p142: table) -- Line: 508
        -- upvalues: u58 (copy), WorldNames (ref)
        local here = u58.here;
        local world = p142.world;
        local v143;

        if here == nil or (world == nil or world == "") then
            v143 = false;
        else
            v143 = WorldNames.Base(here.world) == string.upper(world);
        end;

        return v143;
    end;

    local function request(p144: string) -- Line: 514
        -- upvalues: u58 (copy), fire (ref)
        u58.asked[p144] = os.clock();
        fire("Page", p144, u58.sort);
    end;

    local function busyWith(p145: string, p146: string?) -- Line: 519
        -- upvalues: u58 (copy)
        local pending = u58.pending;
        local v147;

        if pending == nil or pending.action ~= p145 then
            v147 = false;
        else
            v147 = p146 == nil and true or pending.id == p146;
        end;

        return v147;
    end;

    local u148 = nil;
    local u149 = nil;
    local u150 = nil;
    local u151 = nil;

    local function act(p152: string, p153: string?, p154: table?) -- Line: 531
        -- upvalues: u58 (copy), toast (copy), fire (ref), u57 (copy), u151 (ref), u148 (ref), u149 (ref)
        if u58.pending then
            toast(false, "Still working on your last request.");

            return false;
        end;

        local v155;

        if p154 then
            v155 = fire(p152, table.unpack(p154));
        else
            v155 = fire(p152, p153);
        end;

        if not v155 then
            toast(false, "The Song Market isn\'t connected yet. Try again in a moment.");

            return false;
        end;

        local v156 = u58;
        v156.token = v156.token + 1;
        local token = u58.token;
        u58.pending = {
            action = p152,
            id = p153,
            token = token
        };
        task.delay(12, function() -- Line: 544
            -- upvalues: u58 (ref), token (copy), u57 (ref), u151 (ref), toast (ref), u148 (ref), u149 (ref)
            local pending = u58.pending;

            if pending and pending.token == token then
                u58.pending = nil;

                if u57.modal.Visible then
                    u151();
                end;

                toast(false, "No answer from the server. Check your connection and try again.");
                u148();
                u149();
            end;
        end);
        u148();
        u149();

        return true;
    end;

    local u157 = 0;
    local u158 = {};

    local function nextOrder() -- Line: 563
        -- upvalues: u157 (ref)
        u157 = u157 + 1;

        return u157;
    end;

    local function heading(p159: string) -- Line: 568
        -- upvalues: ScrollingFrame (copy), Color3_new_ret (ref), FONT (ref), u157 (ref), u60 (copy)
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Heading";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = p159;
        TextLabel14.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = ScrollingFrame;
        u157 = u157 + 1;
        TextLabel14.LayoutOrder = u157;
        TextLabel14.Size = UDim2.new(1, 0, 0, u60.text + 14);
        TextLabel14.TextSize = u60.text + 1;
        TextLabel14.TextYAlignment = Enum.TextYAlignment.Bottom;
    end;

    local function noteRow(p160: string) -- Line: 576
        -- upvalues: ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), u157 (ref), u60 (copy), TextService (ref), SourceSansBold (ref), Color3_fromRGB_ret9 (ref), FONT (ref), Color3_new_ret (ref)
        local v161 = GameConsole.Box("ImageLabel", ScrollingFrame, "Note", Color3_fromRGB_ret4, 0.2);
        u157 = u157 + 1;
        v161.LayoutOrder = u157;
        local math_max_ret = math.max(120, ScrollingFrame.AbsoluteSize.X - 50);
        local Y = TextService:GetTextSize(p160, u60.small, SourceSansBold, Vector2.new(math.max(20, math_max_ret / 1.22), 1000)).Y;
        v161.Size = UDim2.new(1, 0, 0, Y + 30);
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Text";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = p160;
        TextLabel14.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = v161;
        TextLabel14.TextWrapped = true;
        TextLabel14.TextTruncate = Enum.TextTruncate.None;
        TextLabel14.Position = UDim2.fromOffset(14, 2);
        TextLabel14.Size = UDim2.new(1, -30, 1, -12);
        TextLabel14.TextSize = u60.small;
    end;

    local function actionRow(p162: string, p163: string?, p164: string?, p165, p166: boolean, u167: function?) -- Line: 591
        -- upvalues: ScrollingFrame (copy), Color3_fromRGB_ret3 (ref), GameConsole (ref), u157 (ref), u60 (copy), TextService (ref), SourceSansBold (ref), Color3_new_ret (ref), FONT (ref), Color3_fromRGB_ret9 (ref), InventoryChrome (ref), ACCENT (ref), Color3_fromRGB_ret7 (ref), GameAudio (ref)
        local v168 = GameConsole.Box("ImageLabel", ScrollingFrame, "Action", Color3_fromRGB_ret3, 0);
        u157 = u157 + 1;
        v168.LayoutOrder = u157;
        local v169;

        if p164 then
            local v170 = u60.unit * 3;
            local v171 = TextService:GetTextSize(p164, u60.text, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v172 = math.ceil(v171) + 36;
            v169 = math.max(v170, v172);
        else
            v169 = 0;
        end;

        local v173 = not p164 and 18 or v169 + 28;
        local v174;

        if p163 then
            local small = u60.small;
            local math_max_ret = math.max(80, ScrollingFrame.AbsoluteSize.X - 40 - v173);
            v174 = TextService:GetTextSize(p163, small, SourceSansBold, Vector2.new(math.max(20, math_max_ret / 1.22), 1000)).Y + 4;
        else
            v174 = 0;
        end;

        local math_max_ret = math.max(u60.row, 7 + u60.text + 6 + v174 + 14);
        v168.Size = UDim2.new(1, 0, 0, math_max_ret);
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Text";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = p162;
        TextLabel14.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = v168;
        TextLabel14.TextSize = u60.text;
        TextLabel14.Position = UDim2.fromOffset(14, p163 and 7 or 2);
        local v175;

        if p163 then
            v175 = u60.text + 6;
        else
            v175 = math_max_ret - 12;
        end;

        TextLabel14.Size = UDim2.new(1, -(v173 + 14), 0, v175);

        if p163 then
            local TextLabel15 = Instance.new("TextLabel");
            TextLabel15.Name = "Sub";
            TextLabel15.BackgroundTransparency = 1;
            TextLabel15.FontFace = FONT;
            TextLabel15.Text = p163;
            TextLabel15.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
            TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel15.ZIndex = 3;
            TextLabel15.Parent = v168;
            TextLabel15.TextSize = u60.small;
            TextLabel15.TextWrapped = true;
            TextLabel15.TextTruncate = Enum.TextTruncate.None;
            TextLabel15.TextYAlignment = Enum.TextYAlignment.Top;
            TextLabel15.Position = UDim2.fromOffset(14, 7 + u60.text + 6);
            TextLabel15.Size = UDim2.new(1, -(v173 + 14), 0, v174);
        end;

        if p164 then
            local u176, v177 = GameConsole.PixelButton(v168, "Action", p165);
            u176.Selectable = true;
            u176.ZIndex = 3;
            v177.TextTruncate = Enum.TextTruncate.AtEnd;
            u176.ImageColor3 = InventoryChrome.ButtonTint(p165);
            u176.Active = true;
            u176.AutoButtonColor = false;
            local v178 = p165 == ACCENT;
            local CaptionShadow13 = u176:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v178;
            end;

            if p164 then
                v177.Text = p164;
            end;

            v177.TextSize = u60.text;
            u176.Size = UDim2.fromOffset(v169, (math.min(u60.unit, math_max_ret - 18)));
            u176.AnchorPoint = Vector2.new(1, 0.5);
            u176.Position = UDim2.new(1, -16, 0.5, -3);

            if not p166 then
                p165 = Color3_fromRGB_ret7;
            end;

            local v179;

            if p166 == false then
                v179 = InventoryChrome.ButtonColors.Disabled;
            else
                v179 = InventoryChrome.ButtonTint(p165);
            end;

            u176.ImageColor3 = v179;
            u176.Active = p166 ~= false;
            u176.AutoButtonColor = false;
            local v180 = p165 == ACCENT;
            local CaptionShadow14 = u176:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v180;
            end;

            u176.Activated:Connect(function() -- Line: 622
                -- upvalues: u176 (copy), u167 (copy), GameAudio (ref)
                if not (u176.Active and u167) then
                    return;
                end;

                GameAudio.Play("Click");
                u167();
            end);
        end;
    end;

    local function pickSong(p181: string) -- Line: 630
        -- upvalues: u58 (copy), u73 (ref), u74 (ref), DialogMotion (ref), u98 (copy), GameAudio (ref), u158 (copy), ACCENT (ref), Color3_new_ret (ref), u149 (ref), u57 (copy)
        local v182 = u58.narrow and not u58.detailOpen;
        u58.selected = p181;
        u58.detailOpen = true;

        if v182 then
            u73 = u73 + 1;
            u74 = false;
            DialogMotion.Stop(u98);
        end;

        GameAudio.Play("InventorySelect");

        for i, v in pairs(u158) do
            local v183;

            if i == p181 then
                v183 = ACCENT;
            else
                v183 = Color3_new_ret;
            end;

            v.ImageColor3 = v183;
        end;

        u149();

        if v182 and u98.Visible then
            DialogMotion.Open(u98, {
                shadeAlpha = 0.35,
                shade = u57.sheetShade
            });
        end;
    end;

    local function togglePreview(p184: table) -- Line: 650
        -- upvalues: u58 (copy), SongPreview (ref), fire (ref), toast (copy), u148 (ref), u149 (ref)
        if u58.playing == p184.id and SongPreview.IsPlaying() then
            SongPreview.Stop();

            return;
        end;

        if u58.waitingPreview then
            return;
        end;

        if not fire("Preview", p184.id) then
            toast(false, "The Song Market isn\'t connected yet. Try again in a moment.");

            return;
        end;

        u58.waitingPreview = p184.id;
        local id = p184.id;
        task.delay(12, function() -- Line: 662
            -- upvalues: u58 (ref), id (copy), toast (ref), u148 (ref), u149 (ref)
            if u58.waitingPreview == id then
                u58.waitingPreview = nil;
                toast(false, "The preview didn\'t load. Try again.");
                u148();
                u149();
            end;
        end);
        u148();
        u149();
    end;

    local function previewText(p185: table) -- Line: 674
        -- upvalues: u58 (copy), SongPreview (ref)
        return u58.waitingPreview == p185.id and "Loading..." or (u58.playing == p185.id and SongPreview.IsPlaying() and "Stop" or "Play");
    end;

    local function warpTo(p186: table) -- Line: 680
        -- upvalues: u58 (copy), WorldNames (ref), act (copy)
        if p186.world and p186.world ~= "" then
            local here = u58.here;
            local world = p186.world;
            local v187;

            if here == nil or (world == nil or world == "") then
                v187 = false;
            else
                v187 = WorldNames.Base(here.world) == string.upper(world);
            end;

            if not v187 then
                act("Warp", p186.id);
            end;
        end;
    end;

    local function songRow(u188: table, p189: string) -- Line: 687
        -- upvalues: ScrollingFrame (copy), Color3_fromRGB_ret3 (ref), GameConsole (ref), u157 (ref), u60 (copy), u58 (copy), ACCENT (ref), Color3_new_ret (ref), u158 (copy), pickSong (copy), SongPreview (ref), Color3_fromRGB_ret6 (ref), InventoryChrome (ref), GameAudio (ref), togglePreview (copy), Color3_fromRGB_ret10 (ref), lockText (ref), TextService (ref), SourceSansBold (ref), WorldNames (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret7 (ref), act (copy), FONT (ref), Color3_fromRGB_ret9 (ref)
        local v190 = GameConsole.Box("ImageButton", ScrollingFrame, "Song", Color3_fromRGB_ret3, 0);
        u157 = u157 + 1;
        v190.LayoutOrder = u157;
        v190.Size = UDim2.new(1, 0, 0, u60.row);
        v190.Selectable = true;
        local v191;

        if u58.selected == u188.id then
            v191 = ACCENT;
        else
            v191 = Color3_new_ret;
        end;

        v190.ImageColor3 = v191;
        u158[u188.id] = v190;
        v190.Activated:Connect(function() -- Line: 694
            -- upvalues: pickSong (ref), u188 (copy)
            pickSong(u188.id);
        end);
        local math_max_ret = math.max(u60.unit + 22, 70);
        local v192 = u60.row - 18;
        local v193 = u58.waitingPreview == u188.id and "Loading..." or (u58.playing == u188.id and SongPreview.IsPlaying() and "Stop" or "Play");
        local v194 = Color3_fromRGB_ret6;
        local v195, v196 = GameConsole.PixelButton(v190, "Play", v194);
        v195.Selectable = true;
        v195.ZIndex = 3;
        v196.TextTruncate = Enum.TextTruncate.AtEnd;
        v195.ImageColor3 = InventoryChrome.ButtonTint(v194);
        v195.Active = true;
        v195.AutoButtonColor = false;
        local v197 = v194 == ACCENT;
        local CaptionShadow13 = v195:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v197;
        end;

        if v193 then
            v196.Text = v193;
        end;

        v196.TextSize = u60.small + 1;
        v195.Position = UDim2.fromOffset(10, 6);
        v195.Size = UDim2.fromOffset(math_max_ret, v192);
        v195.Activated:Connect(function() -- Line: 701
            -- upvalues: GameAudio (ref), togglePreview (ref), u188 (copy)
            GameAudio.Play("Click");
            togglePreview(u188);
        end);
        local v198 = "";
        local v199 = Color3_fromRGB_ret10;

        if p189 == "listing" or u188.mine then
            if u188.price then
                v198 = lockText(u188.price);
            else
                v198 = "";
            end;
        elseif u188.owned then
            v199 = ACCENT;
            v198 = "Owned";
        elseif u188.price then
            v198 = lockText(u188.price);
        end;

        local v200;

        if v198 == "" then
            v200 = 0;
        else
            local v201 = TextService:GetTextSize(v198, u60.text + 1, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            v200 = math.ceil(v201) + 12;
        end;

        local v202;

        if u188.world == nil then
            v202 = false;
        else
            v202 = u188.world ~= "";
        end;

        local v203;

        if v202 then
            v203 = u60.listWidth >= 420;
        else
            v203 = v202;
        end;

        local v204;

        if v203 then
            local v205 = TextService:GetTextSize("Warp", u60.small + 1, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v206 = math.ceil(v205) + 26;
            v204 = math.max(66, v206);
        else
            v204 = 0;
        end;

        if v203 then
            local here = u58.here;
            local world = u188.world;
            local v207;

            if here == nil or (world == nil or world == "") then
                v207 = false;
            else
                v207 = WorldNames.Base(here.world) == string.upper(world);
            end;

            local id = u188.id;
            local pending = u58.pending;
            local v208;

            if pending == nil or pending.action ~= "Warp" then
                v208 = false;
            else
                v208 = id == nil and true or pending.id == id;
            end;

            local v209 = not (v207 or v208) and u58.pending == nil;
            local v210 = v208 and "..." or (v207 and "Here" or "Warp");
            local v211;

            if v209 then
                v211 = Color3_fromRGB_ret5;
            else
                v211 = Color3_fromRGB_ret7;
            end;

            local u212, v213 = GameConsole.PixelButton(v190, "Warp", v211);
            u212.Selectable = true;
            u212.ZIndex = 3;
            v213.TextTruncate = Enum.TextTruncate.AtEnd;
            u212.ImageColor3 = InventoryChrome.ButtonTint(v211);
            u212.Active = true;
            u212.AutoButtonColor = false;
            local v214 = v211 == ACCENT;
            local CaptionShadow14 = u212:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v214;
            end;

            if v210 then
                v213.Text = v210;
            end;

            v213.TextSize = u60.small + 1;
            u212.AnchorPoint = Vector2.new(1, 0);
            u212.Position = UDim2.new(1, -((v200 <= 0 and 0 or v200 + 10) + 18), 0, 6);
            u212.Size = UDim2.fromOffset(v204, v192);
            local v215;

            if v209 then
                v215 = Color3_fromRGB_ret5;
            else
                v215 = Color3_fromRGB_ret7;
            end;

            local v216;

            if v209 == false then
                v216 = InventoryChrome.ButtonColors.Disabled;
            else
                v216 = InventoryChrome.ButtonTint(v215);
            end;

            u212.ImageColor3 = v216;
            u212.Active = v209 ~= false;
            u212.AutoButtonColor = false;
            local v217 = v215 == ACCENT;
            local CaptionShadow15 = u212:FindFirstChild("CaptionShadow");

            if CaptionShadow15 then
                CaptionShadow15.Visible = not v217;
            end;

            if v210 then
                v213.Text = v210;
            end;

            u212.Activated:Connect(function() -- Line: 728
                -- upvalues: u212 (copy), GameAudio (ref), u188 (copy), u58 (ref), WorldNames (ref), act (ref)
                if not u212.Active then
                    return;
                end;

                GameAudio.Play("Click");
                local v218 = u188;

                if v218.world and v218.world ~= "" then
                    local here2 = u58.here;
                    local world2 = v218.world;
                    local v219;

                    if here2 == nil or (world2 == nil or world2 == "") then
                        v219 = false;
                    else
                        v219 = WorldNames.Base(here2.world) == string.upper(world2);
                    end;

                    if v219 then
                        return;
                    end;

                    act("Warp", v218.id);
                end;
            end);
        end;

        local v220 = math_max_ret + 10 + 12;
        local v221 = v220 + ((v200 <= 0 and 0 or v200 + 10) + 18 + (not v203 and 0 or v204 + 10));
        local math_floor_ret = math.floor((u60.row - 18) * 0.56);
        local title = u188.title;
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Title";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = title;
        TextLabel14.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = v190;
        TextLabel14.TextSize = u60.text + 1;
        TextLabel14.Position = UDim2.fromOffset(v220, 6);
        TextLabel14.Size = UDim2.new(1, -v221, 0, math_floor_ret);
        local v222 = {};

        if u188.team then
            table.insert(v222, "Firefly Team");
        elseif u188.mine then
            table.insert(v222, "Your song");
        elseif u188.seller and u188.seller ~= "" then
            table.insert(v222, "by " .. u188.seller);
        end;

        if u188.notes and u188.notes > 0 then
            local math_floor_ret2 = math.floor(u188.notes);
            local v223 = tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " notes";
            table.insert(v222, v223);
        end;

        if u188.sales and u188.sales > 0 then
            local math_floor_ret2 = math.floor(u188.sales);
            local v224 = tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " sold";
            table.insert(v222, v224);
        end;

        if v202 and (not u188.team and string.upper(u188.title) ~= string.upper(u188.world)) then
            table.insert(v222, "world " .. u188.world);
        end;

        if u188.removed then
            table.insert(v222, "no longer listed");
        end;

        local table_concat_ret = table.concat(v222, "  ·  ");
        local TextLabel15 = Instance.new("TextLabel");
        TextLabel15.Name = "Sub";
        TextLabel15.BackgroundTransparency = 1;
        TextLabel15.FontFace = FONT;
        TextLabel15.Text = table_concat_ret;
        TextLabel15.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel15.ZIndex = 3;
        TextLabel15.Parent = v190;
        TextLabel15.TextSize = u60.small;
        TextLabel15.Position = UDim2.fromOffset(v220, math_floor_ret + 6);
        TextLabel15.Size = UDim2.new(1, -v221, 0, u60.row - 18 - math_floor_ret);

        if v198 ~= "" then
            local TextLabel16 = Instance.new("TextLabel");
            TextLabel16.Name = "Price";
            TextLabel16.BackgroundTransparency = 1;
            TextLabel16.FontFace = FONT;
            TextLabel16.Text = v198;
            TextLabel16.TextColor3 = v199 or Color3_new_ret;
            TextLabel16.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel16.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel16.ZIndex = 3;
            TextLabel16.Parent = v190;
            TextLabel16.TextSize = u60.text + 1;
            TextLabel16.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel16.AnchorPoint = Vector2.new(1, 0);
            TextLabel16.Position = UDim2.new(1, -18, 0, 4);
            TextLabel16.Size = UDim2.fromOffset(v200, u60.row - 18);
        end;
    end;

    local function setNotice(p225: string?, p226: string?, p227: function?) -- Line: 770
        -- upvalues: u57 (copy), u97 (ref), Color3_fromRGB_ret6 (ref), InventoryChrome (ref), ACCENT (ref)
        u57.notice.Visible = p225 ~= nil;
        u57.noticeText.Text = p225 or "";
        u97 = p227;
        local v228;

        if p226 == nil then
            v228 = false;
        else
            v228 = p227 ~= nil;
        end;

        u57.noticeAction.Visible = v228;

        if p226 then
            local noticeAction = u57.noticeAction;
            local noticeCaption = u57.noticeCaption;
            local v229 = Color3_fromRGB_ret6;
            noticeAction.ImageColor3 = InventoryChrome.ButtonTint(v229);
            noticeAction.Active = true;
            noticeAction.AutoButtonColor = false;
            local v230 = v229 == ACCENT;
            local CaptionShadow13 = noticeAction:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v230;
            end;

            if p226 then
                noticeCaption.Text = p226;
            end;
        end;
    end;

    local function paintChrome() -- Line: 779
        -- upvalues: u55 (ref), u57 (copy), u58 (copy), ACCENT (ref), Color3_fromRGB_ret5 (ref), InventoryChrome (ref), lockText (ref)
        for _, v in ipairs(u55) do
            local v231 = u57.tabs[v.key];
            local button2 = v231.button;
            local _ = v231.caption;
            local v232;

            if u58.tab == v.key then
                v232 = ACCENT;
            else
                v232 = Color3_fromRGB_ret5;
            end;

            button2.ImageColor3 = InventoryChrome.ButtonTint(v232);
            button2.Active = true;
            button2.AutoButtonColor = false;
            local v233 = v232 == ACCENT;
            local CaptionShadow13 = button2:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v233;
            end;
        end;

        local sortNew = u57.sortNew;
        local _ = u57.sortNewCaption;
        local v234;

        if u58.sort == "new" then
            v234 = ACCENT;
        else
            v234 = Color3_fromRGB_ret5;
        end;

        sortNew.ImageColor3 = InventoryChrome.ButtonTint(v234);
        sortNew.Active = true;
        sortNew.AutoButtonColor = false;
        local v235 = v234 == ACCENT;
        local CaptionShadow13 = sortNew:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v235;
        end;

        local sortSales = u57.sortSales;
        local _ = u57.sortSalesCaption;
        local v236;

        if u58.sort == "sales" then
            v236 = ACCENT;
        else
            v236 = Color3_fromRGB_ret5;
        end;

        sortSales.ImageColor3 = InventoryChrome.ButtonTint(v236);
        sortSales.Active = true;
        sortSales.AutoButtonColor = false;
        local v237 = v236 == ACCENT;
        local CaptionShadow14 = sortSales:FindFirstChild("CaptionShadow");

        if CaptionShadow14 then
            CaptionShadow14.Visible = not v237;
        end;

        u57.balanceText.Text = not u58.wl and "..." or lockText(u58.wl);
    end;

    u148 = function() -- Line: 789, Name: render
        -- upvalues: ScrollingFrame (copy), u158 (copy), u157 (ref), paintChrome (copy), u58 (copy), u59 (copy), fire (ref), u148 (ref), u57 (copy), u97 (ref), Color3_fromRGB_ret6 (ref), InventoryChrome (ref), ACCENT (ref), actionRow (copy), lockText (ref), act (copy), noteRow (copy), heading (copy), songRow (copy), matches (copy)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        table.clear(u158);
        u157 = 0;
        paintChrome();
        local tab = u58.tab;
        local v238 = u59[u58.tab];

        if not v238 then
            local v239 = u58.asked[tab];

            if not v239 or os.clock() - v239 < 8 then
                u57.notice.Visible = true;
                u57.noticeText.Text = "Loading songs...";
                u97 = nil;
                u57.noticeAction.Visible = false;

                return;
            end;

            local function v241() -- Line: 801
                -- upvalues: tab (copy), u58 (ref), fire (ref), u148 (ref)
                local v240 = tab;
                u58.asked[v240] = os.clock();
                fire("Page", v240, u58.sort);
                u148();
            end;

            u57.notice.Visible = true;
            u57.noticeText.Text = "The Song Market didn\'t answer.";
            u97 = v241;
            u57.noticeAction.Visible = v241 ~= nil;
            local noticeAction = u57.noticeAction;
            local noticeCaption = u57.noticeCaption;
            local v242 = Color3_fromRGB_ret6;
            noticeAction.ImageColor3 = InventoryChrome.ButtonTint(v242);
            noticeAction.Active = true;
            noticeAction.AutoButtonColor = false;
            local v243 = v242 == ACCENT;
            local CaptionShadow13 = noticeAction:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v243;
            end;

            noticeCaption.Text = "Try again";

            return;
        end;

        u57.notice.Visible = false;
        u57.noticeText.Text = "";
        u97 = nil;
        u57.noticeAction.Visible = false;

        if tab == "mine" then
            local v244 = v238.earn or 0;
            local pending = u58.pending;
            local v245 = pending ~= nil and pending.action == "Claim";

            if v244 > 0 then
                local v246 = "Song sales to claim: " .. lockText(v244);
                actionRow(v246, nil, v245 and "Claiming..." or "Claim", ACCENT, not v245 and u58.pending == nil, function() -- Line: 816
                    -- upvalues: act (ref)
                    act("Claim");
                end);
            else
                actionRow("No song sales to claim", "When someone buys your song, the price minus the market cut lands here.", nil, Color3_fromRGB_ret6, false, nil);
            end;

            local here = v238.here;

            if here and here.owned then
                if here.notes >= here.min then
                    local string_format = string.format;
                    local world = here.world;
                    local math_floor_ret = math.floor(here.notes);
                    actionRow(string_format("%s\'s song: %s music blocks", world, (tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))), "Sell copies of it. Buyers bring their own blocks.", "List this song", ACCENT, u58.pending == nil, function() -- Line: 826
                        -- upvalues: u57 (ref)
                        u57.openSell();
                    end);
                else
                    actionRow(string.format("%s has %d music blocks", here.world, here.notes), string.format("A song needs at least %d to be listed.", here.min), nil, Color3_fromRGB_ret6, false, nil);
                end;
            else
                noteRow("To sell a song, stand in a world you own that has music, then open My Songs.");
            end;

            local v247 = v238.listings or {};
            heading(string.format("Your listings (%d / %d)", #v247, v238.max or 5));

            if #v247 == 0 then
                noteRow("Nothing listed yet.");
            end;

            for _, v in ipairs(v247) do
                songRow(v, "listing");
            end;

            heading("Songs you own");

            if v238.note then
                noteRow(v238.note);
            end;

            if #v238.entries == 0 and not v238.note then
                noteRow("Songs you buy show up here. Paste them into any world you own, as often as you like.");
            end;

            for _, v in ipairs(v238.entries) do
                songRow(v, "licence");
            end;

            return;
        end;

        if v238.note then
            noteRow(v238.note);
        end;

        local v248 = 0;

        for _, v in ipairs(v238.entries) do
            if matches(v) then
                songRow(v, "market");
                v248 = v248 + 1;
            end;
        end;

        if v248 ~= 0 or u58.query == "" then
            if v248 == 0 and v238.empty then
                local function v249() -- Line: 860
                    -- upvalues: u57 (ref)
                    u57.selectTab("mine");
                end;

                u57.notice.Visible = true;
                u57.noticeText.Text = "No player songs yet. Build a song in a world you own and list it from My Songs.";
                u97 = v249;
                u57.noticeAction.Visible = v249 ~= nil;
                local noticeAction = u57.noticeAction;
                local noticeCaption = u57.noticeCaption;
                local v250 = Color3_fromRGB_ret6;
                noticeAction.ImageColor3 = InventoryChrome.ButtonTint(v250);
                noticeAction.Active = true;
                noticeAction.AutoButtonColor = false;
                local v251 = v250 == ACCENT;
                local CaptionShadow13 = noticeAction:FindFirstChild("CaptionShadow");

                if CaptionShadow13 then
                    CaptionShadow13.Visible = not v251;
                end;

                noticeCaption.Text = "Go to My Songs";
            end;

            return;
        end;

        local string_format_ret = string.format("No songs match \"%s\".", u58.query);

        local function v252() -- Line: 855
            -- upvalues: u57 (ref)
            u57.search.Text = "";
        end;

        u57.notice.Visible = string_format_ret ~= nil;
        u57.noticeText.Text = string_format_ret or "";
        u97 = v252;
        u57.noticeAction.Visible = v252 ~= nil;
        local noticeAction = u57.noticeAction;
        local noticeCaption = u57.noticeCaption;
        local v253 = Color3_fromRGB_ret6;
        noticeAction.ImageColor3 = InventoryChrome.ButtonTint(v253);
        noticeAction.Active = true;
        noticeAction.AutoButtonColor = false;
        local v254 = v253 == ACCENT;
        local CaptionShadow13 = noticeAction:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v254;
        end;

        noticeCaption.Text = "Clear search";
    end;

    local function needCell(p255: table, p256: number) -- Line: 865
        -- upvalues: ScrollingFrame2 (copy), drawItem (ref), Color3_new_ret (ref), FONT (ref), COUNT_FONT (ref), u60 (copy), ItemAtlas (ref), Color3_fromRGB_ret9 (ref)
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Need";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 3;
        Frame8.Parent = ScrollingFrame2;
        Frame8.LayoutOrder = p256;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Icon";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.ZIndex = 3;
        Frame9.Parent = Frame8;
        Frame9.AnchorPoint = Vector2.new(0.5, 0);
        Frame9.Position = UDim2.new(0.5, 0, 0, 2);
        Frame9.Size = UDim2.fromOffset(32, 32);
        drawItem(Frame9, p255.id);
        local math_floor_ret = math.floor(p255.count);
        local v257 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Count";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = v257;
        TextLabel14.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = Frame8;
        TextLabel14.FontFace = COUNT_FONT;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel14.TextSize = u60.small;
        TextLabel14.Position = UDim2.fromOffset(0, 36);
        TextLabel14.Size = UDim2.new(1, 0, 0, u60.small + 2);
        local id = p255.id;
        local v258 = ItemAtlas[id];
        local v259;

        if v258 then
            v259 = v258.name;
        else
            v259 = "Item " .. id;
        end;

        local string_gsub_ret = string.gsub(v259, "^Sheet Music:%s*", "");
        local TextLabel15 = Instance.new("TextLabel");
        TextLabel15.Name = "Name";
        TextLabel15.BackgroundTransparency = 1;
        TextLabel15.FontFace = FONT;
        TextLabel15.Text = string_gsub_ret;
        TextLabel15.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel15.ZIndex = 3;
        TextLabel15.Parent = Frame8;
        TextLabel15.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel15.TextSize = math.max(11, u60.small - 2);
        TextLabel15.Position = UDim2.fromOffset(0, 36 + u60.small + 2);
        TextLabel15.Size = UDim2.new(1, 0, 0, u60.small);
    end;

    local u260 = nil;
    local u261 = nil;
    local u262 = nil;
    local u263 = { "detailIcon", "detailTitle", "detailBy", "detailPrice", "detailStats", "needsHeading", "needs", "primary", "preview", "warp", "secondary", "footnote" };

    u149 = function() -- Line: 892, Name: showDetail
        -- upvalues: findEntry (copy), u58 (copy), u74 (ref), u98 (copy), u57 (copy), u263 (copy), u260 (ref), u261 (ref), u262 (ref), u150 (ref), drawItem (ref), ScrollingFrame2 (copy), needCell (copy), lockText (ref), ACCENT (ref), Color3_fromRGB_ret10 (ref), SongPreview (ref), Color3_fromRGB_ret6 (ref), InventoryChrome (ref), WorldNames (ref), Color3_fromRGB_ret7 (ref), act (copy), Color3_fromRGB_ret8 (ref), u149 (ref)
        local u264 = findEntry(u58.selected);
        local narrow = u58.narrow;
        local v265 = narrow and u58.detailOpen and u264 ~= nil;

        if not (narrow and u74) then
            u98.Visible = not narrow or v265;
            u57.sheetShade.Visible = v265;
        end;

        u57.detailBack.Visible = narrow;

        for _, v in ipairs(u263) do
            u57[v].Visible = u264 ~= nil;
        end;

        u57.detailEmpty.Visible = u264 == nil;

        if not u264 then
            u260 = nil;
            u261 = nil;
            u262 = nil;
            u150();

            return;
        end;

        local here = u58.here;

        if u262 ~= u264.id then
            u262 = u264.id;
            drawItem(u57.detailIcon, u264.team and 4632 or 420);

            for _, child in ipairs(ScrollingFrame2:GetChildren()) do
                if child:IsA("GuiObject") then
                    child:Destroy();
                end;
            end;

            for i, v in ipairs(u264.needs or {}) do
                needCell(v, i);
            end;

            ScrollingFrame2.CanvasPosition = Vector2.zero;
        end;

        local v266 = u264.mine == true;
        local v267 = u264.owned == true and true or v266;
        local v268;

        if u264.world and u264.world ~= "" then
            v268 = u264.world;
        else
            v268 = nil;
        end;

        u57.detailTitle.Text = u264.title;
        local v269 = {};

        if u264.team then
            table.insert(v269, "Firefly Team");
        elseif v266 then
            table.insert(v269, "Your song");
        elseif u264.seller and u264.seller ~= "" then
            table.insert(v269, "by " .. u264.seller);
        end;

        if v268 then
            table.insert(v269, "world " .. v268);
        end;

        u57.detailBy.Text = table.concat(v269, "  ·  ");
        u57.detailPrice.Text = v267 and not v266 and "Owned" or (not u264.price and "" or lockText(u264.price));
        local v270;

        if v267 and not v266 then
            v270 = ACCENT;
        else
            v270 = Color3_fromRGB_ret10;
        end;

        u57.detailPrice.TextColor3 = v270;
        local v271 = {};

        if u264.notes and u264.notes > 0 then
            local math_floor_ret = math.floor(u264.notes);
            local v272 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " music blocks";
            table.insert(v271, v272);
        end;

        if u264.sales and u264.sales > 0 then
            local math_floor_ret = math.floor(u264.sales);
            local v273 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " sold";
            table.insert(v271, v273);
        end;

        if u264.removed then
            table.insert(v271, "no longer listed");
        end;

        u57.detailStats.Text = table.concat(v271, "  ·  ");
        u57.needsHeading.Text = #(u264.needs or {}) > 0 and "Every paste uses" or "Blocks needed show when you paste";
        local v274 = u58.waitingPreview == u264.id and "Loading..." or (u58.playing == u264.id and SongPreview.IsPlaying() and "Stop" or "Play");
        local preview = u57.preview;
        local previewCaption = u57.previewCaption;
        local v275 = Color3_fromRGB_ret6;
        local v276 = v274 == "Play" and "Preview" or v274;
        local v277 = u58.waitingPreview == nil and true or u58.waitingPreview == u264.id;
        local v278;

        if v277 == false then
            v278 = InventoryChrome.ButtonColors.Disabled;
        else
            v278 = InventoryChrome.ButtonTint(v275);
        end;

        preview.ImageColor3 = v278;
        preview.Active = v277 ~= false;
        preview.AutoButtonColor = false;
        local v279 = v275 == ACCENT;
        local CaptionShadow13 = preview:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v279;
        end;

        if v276 then
            previewCaption.Text = v276;
        end;

        if v268 then
            local here2 = u58.here;
            local world = u264.world;
            local v280;

            if here2 == nil or (world == nil or world == "") then
                v280 = false;
            else
                v280 = WorldNames.Base(here2.world) == string.upper(world);
            end;

            local id = u264.id;
            local pending = u58.pending;
            local v281;

            if pending == nil or pending.action ~= "Warp" then
                v281 = false;
            else
                v281 = id == nil and true or pending.id == id;
            end;

            local v282 = not (v280 or v281) and u58.pending == nil;
            local v283;

            if v281 then
                v283 = "Warping...";
            elseif v280 then
                v283 = u58.compact and "Here" or "In " .. v268;
            else
                v283 = u58.compact and "Warp" or "Warp to " .. v268;
            end;

            local warp = u57.warp;
            local warpCaption = u57.warpCaption;
            local v284;

            if v282 then
                v284 = Color3_fromRGB_ret6;
            else
                v284 = Color3_fromRGB_ret7;
            end;

            local v285;

            if v282 == false then
                v285 = InventoryChrome.ButtonColors.Disabled;
            else
                v285 = InventoryChrome.ButtonTint(v284);
            end;

            warp.ImageColor3 = v285;
            warp.Active = v282 ~= false;
            warp.AutoButtonColor = false;
            local v286 = v284 == ACCENT;
            local CaptionShadow14 = warp:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v286;
            end;

            if v283 then
                warpCaption.Text = v283;
            end;

            u57.warp.Visible = true;
        else
            u57.warp.Visible = false;
        end;

        local v287 = "";

        if v267 then
            local id = u264.id;
            local pending = u58.pending;
            local v288;

            if pending == nil or pending.action ~= "PastePlan" then
                v288 = false;
            else
                v288 = id == nil and true or pending.id == id;
            end;

            if not v288 then
                local id2 = u264.id;
                local pending2 = u58.pending;

                if pending2 == nil or pending2.action ~= "Paste" then
                    v288 = false;
                else
                    v288 = id2 == nil and true or pending2.id == id2;
                end;
            end;

            if here and here.owned then
                local primary = u57.primary;
                local primaryCaption = u57.primaryCaption;
                local v289;

                if v288 then
                    v289 = Color3_fromRGB_ret7;
                else
                    v289 = ACCENT;
                end;

                local v290 = v288 and "Checking blocks..." or "Paste into " .. here.world;
                local v291 = not v288 and u58.pending == nil;
                local v292;

                if v291 == false then
                    v292 = InventoryChrome.ButtonColors.Disabled;
                else
                    v292 = InventoryChrome.ButtonTint(v289);
                end;

                primary.ImageColor3 = v292;
                primary.Active = v291 ~= false;
                primary.AutoButtonColor = false;
                local v293 = v289 == ACCENT;
                local CaptionShadow14 = primary:FindFirstChild("CaptionShadow");

                if CaptionShadow14 then
                    CaptionShadow14.Visible = not v293;
                end;

                if v290 then
                    primaryCaption.Text = v290;
                end;

                u260 = function() -- Line: 966
                    -- upvalues: act (ref), u264 (copy)
                    act("PastePlan", u264.id);
                end;

                v287 = "Old music in the world is reused first. The rest comes from drops there, MAGPLANTs, then your backpack.";
            else
                local primary = u57.primary;
                local primaryCaption = u57.primaryCaption;
                primary.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                primary.Active = false;
                primary.AutoButtonColor = false;
                local v294 = Color3_fromRGB_ret7 == ACCENT;
                local CaptionShadow14 = primary:FindFirstChild("CaptionShadow");

                if CaptionShadow14 then
                    CaptionShadow14.Visible = not v294;
                end;

                primaryCaption.Text = "Paste: stand in your world";
                u260 = nil;
                v287 = "Go to a world you own (World Lock owner) to paste this song there.";
            end;
        else
            local v295 = u264.price or 0;
            local id = u264.id;
            local pending = u58.pending;
            local v296;

            if pending == nil or pending.action ~= "Buy" then
                v296 = false;
            else
                v296 = id == nil and true or pending.id == id;
            end;

            local wl = u58.wl;
            local v297;

            if wl == nil then
                v297 = false;
            else
                v297 = wl < v295;
            end;

            local primary = u57.primary;
            local primaryCaption = u57.primaryCaption;
            local v298;

            if v296 or v297 then
                v298 = Color3_fromRGB_ret7;
            else
                v298 = ACCENT;
            end;

            local v299 = v296 and "Buying..." or (v297 and "Not enough locks" or "Buy for " .. lockText(v295));
            local v300 = not (v296 or v297) and u58.pending == nil;
            local v301;

            if v300 == false then
                v301 = InventoryChrome.ButtonColors.Disabled;
            else
                v301 = InventoryChrome.ButtonTint(v298);
            end;

            primary.ImageColor3 = v301;
            primary.Active = v300 ~= false;
            primary.AutoButtonColor = false;
            local v302 = v298 == ACCENT;
            local CaptionShadow14 = primary:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v302;
            end;

            if v299 then
                primaryCaption.Text = v299;
            end;

            u260 = not v297 and function() -- Line: 981
                -- upvalues: u57 (ref), u264 (copy)
                u57.openBuy(u264);
            end or nil;

            if wl then
                v287 = string.format("You have %s in free locks.", lockText(wl));

                if v297 then
                    v287 = v287 .. string.format(" <font color=\"#ff6b6b\">You need %s more.</font>", lockText(v295 - wl));
                end;
            end;
        end;

        u57.footnote.Text = v287;

        if v266 and not (u264.team or u264.removed) then
            local id = u264.id;
            local pending = u58.pending;
            local v303;

            if pending == nil or pending.action ~= "Remove" then
                v303 = false;
            else
                v303 = id == nil and true or pending.id == id;
            end;

            local secondary = u57.secondary;
            local secondaryCaption = u57.secondaryCaption;
            local v304;

            if v303 then
                v304 = Color3_fromRGB_ret7;
            else
                v304 = Color3_fromRGB_ret8;
            end;

            local v305 = v303 and "Taking down..." or "Take down";
            local v306 = not v303 and u58.pending == nil;
            local v307;

            if v306 == false then
                v307 = InventoryChrome.ButtonColors.Disabled;
            else
                v307 = InventoryChrome.ButtonTint(v304);
            end;

            secondary.ImageColor3 = v307;
            secondary.Active = v306 ~= false;
            secondary.AutoButtonColor = false;
            local v308 = v304 == ACCENT;
            local CaptionShadow14 = secondary:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v308;
            end;

            if v305 then
                secondaryCaption.Text = v305;
            end;

            u57.secondary.Visible = true;

            u261 = function() -- Line: 995
                -- upvalues: u57 (ref), u264 (copy)
                u57.openRemove(u264);
            end;
        elseif u264.team or u264.removed then
            u57.secondary.Visible = false;
            u261 = nil;
        else
            local v309 = u58.report[u264.id];
            local v310;

            if v309 == nil then
                v310 = false;
            else
                v310 = os.clock() - v309 < 4;
            end;

            local id = u264.id;
            local pending = u58.pending;
            local v311;

            if pending == nil or pending.action ~= "Report" then
                v311 = false;
            else
                v311 = id == nil and true or pending.id == id;
            end;

            local secondary = u57.secondary;
            local secondaryCaption = u57.secondaryCaption;
            local v312;

            if v310 then
                v312 = Color3_fromRGB_ret8;
            else
                v312 = Color3_fromRGB_ret6;
            end;

            local v313 = v311 and "Sending..." or (v310 and "Tap to report" or "Report");
            local v314 = not v311;
            local v315;

            if v314 == false then
                v315 = InventoryChrome.ButtonColors.Disabled;
            else
                v315 = InventoryChrome.ButtonTint(v312);
            end;

            secondary.ImageColor3 = v315;
            secondary.Active = v314 ~= false;
            secondary.AutoButtonColor = false;
            local v316 = v312 == ACCENT;
            local CaptionShadow14 = secondary:FindFirstChild("CaptionShadow");

            if CaptionShadow14 then
                CaptionShadow14.Visible = not v316;
            end;

            if v313 then
                secondaryCaption.Text = v313;
            end;

            u57.secondary.Visible = true;

            u261 = function() -- Line: 1003
                -- upvalues: u58 (ref), u264 (copy), act (ref), u149 (ref)
                local v317 = u58.report[u264.id];

                if v317 and os.clock() - v317 < 4 then
                    u58.report[u264.id] = nil;
                    act("Report", u264.id);

                    return;
                end;

                u58.report[u264.id] = os.clock();
                u149();
                task.delay(4.1, function() -- Line: 1011
                    -- upvalues: u58 (ref), u149 (ref)
                    if u58.open then
                        u149();
                    end;
                end);
            end;
        end;

        u150();
    end;

    u57.primary.Activated:Connect(function() -- Line: 1023
        -- upvalues: u57 (copy), u260 (ref), GameAudio (ref)
        if not (u57.primary.Active and u260) then
            return;
        end;

        GameAudio.Play("Click");
        u260();
    end);
    u57.secondary.Activated:Connect(function() -- Line: 1028
        -- upvalues: u57 (copy), u261 (ref), GameAudio (ref)
        if not (u57.secondary.Active and u261) then
            return;
        end;

        GameAudio.Play("Click");
        u261();
    end);
    u57.preview.Activated:Connect(function() -- Line: 1033
        -- upvalues: findEntry (copy), u58 (copy), u57 (copy), GameAudio (ref), togglePreview (copy)
        local v318 = findEntry(u58.selected);

        if not (v318 and u57.preview.Active) then
            return;
        end;

        GameAudio.Play("Click");
        togglePreview(v318);
    end);
    u57.warp.Activated:Connect(function() -- Line: 1039
        -- upvalues: findEntry (copy), u58 (copy), u57 (copy), GameAudio (ref), WorldNames (ref), act (copy)
        local v319 = findEntry(u58.selected);

        if not (v319 and u57.warp.Active) then
            return;
        end;

        GameAudio.Play("Click");

        if v319.world and v319.world ~= "" then
            local here = u58.here;
            local world = v319.world;
            local v320;

            if here == nil or (world == nil or world == "") then
                v320 = false;
            else
                v320 = WorldNames.Base(here.world) == string.upper(world);
            end;

            if v320 then
                return;
            end;

            act("Warp", v319.id);
        end;
    end);

    local function resetSheetNow() -- Line: 1045
        -- upvalues: u73 (ref), u74 (ref), u58 (copy), DialogMotion (ref), u98 (copy)
        u73 = u73 + 1;
        u74 = false;
        u58.detailOpen = false;
        DialogMotion.Stop(u98);
    end;

    local function closeSheet() -- Line: 1051
        -- upvalues: u58 (copy), u74 (ref), u98 (copy), u73 (ref), DialogMotion (ref), u149 (ref), u57 (copy)
        if not u58.detailOpen or u74 then
            return;
        end;

        u58.detailOpen = false;

        if not (u58.narrow and u98.Visible) then
            u73 = u73 + 1;
            DialogMotion.Stop(u98);
            u149();

            return;
        end;

        u73 = u73 + 1;
        local u321 = u73;
        u74 = true;
        DialogMotion.Close(u98, {
            shade = u57.sheetShade
        }, function() -- Line: 1063
            -- upvalues: u73 (ref), u321 (copy), u74 (ref), u58 (ref), u149 (ref)
            if u73 ~= u321 then
                return;
            end;

            u74 = false;

            if not u58.detailOpen then
                u149();
            end;
        end);
    end;

    u57.detailBack.Activated:Connect(function() -- Line: 1071
        -- upvalues: GameAudio (ref), closeSheet (copy)
        GameAudio.Play("DialogCancel");
        closeSheet();
    end);
    u57.sheetShade.Activated:Connect(closeSheet);
    local u322 = nil;
    local u323 = nil;
    local u324 = nil;
    local u325 = "";
    local u326 = 0;
    local u327 = nil;
    local u328 = nil;
    local u329 = nil;

    local function clearBody() -- Line: 1087
        -- upvalues: u72 (ref), u71 (ref), DialogMotion (ref), u119 (copy), ScrollingFrame3 (copy), u326 (ref), u327 (ref), u328 (ref), u329 (ref)
        if u72 then
            u71 = u71 + 1;
            u72 = false;
            DialogMotion.Stop(u119);
        end;

        for _, child in ipairs(ScrollingFrame3:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u326 = 0;
        u327 = nil;
        u328 = nil;
        u329 = nil;
    end;

    local function bodyText(p330: string, p331) -- Line: 1100
        -- upvalues: ScrollingFrame3 (copy), Color3_new_ret (ref), FONT (ref), u157 (ref), u60 (copy), Frame2 (copy), TextService (ref), SourceSansBold (ref), u326 (ref)
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Line";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = p330;
        TextLabel14.TextColor3 = p331 or Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = ScrollingFrame3;
        u157 = u157 + 1;
        TextLabel14.LayoutOrder = u157;
        TextLabel14.RichText = true;
        TextLabel14.TextWrapped = true;
        TextLabel14.TextTruncate = Enum.TextTruncate.None;
        TextLabel14.TextYAlignment = Enum.TextYAlignment.Top;
        TextLabel14.TextSize = u60.text;
        local v332 = math.min(Frame2.AbsoluteSize.X - 24, 540) - 50;
        local math_max_ret = math.max(160, v332);
        local v333 = TextService:GetTextSize(string.gsub(p330, "<[^>]+>", ""), u60.text, SourceSansBold, Vector2.new(math.max(20, math_max_ret / 1.22), 1000)).Y + 6;
        TextLabel14.Size = UDim2.new(1, 0, 0, v333);
        u326 = u326 + (v333 + 6);

        return TextLabel14;
    end;

    local function bodyItem(p334: number, p335: string, p336: string?) -- Line: 1116
        -- upvalues: ScrollingFrame3 (copy), Color3_fromRGB_ret4 (ref), GameConsole (ref), u157 (ref), u60 (copy), drawItem (ref), Color3_new_ret (ref), FONT (ref), Color3_fromRGB_ret9 (ref), u326 (ref)
        local v337 = GameConsole.Box("ImageLabel", ScrollingFrame3, "Item", Color3_fromRGB_ret4, 0.1);
        u157 = u157 + 1;
        v337.LayoutOrder = u157;
        local v338 = 30 + u60.text + (not p336 and 0 or u60.small + 2);
        v337.Size = UDim2.new(1, 0, 0, v338);
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Icon";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.ZIndex = 3;
        Frame8.Parent = v337;
        Frame8.Position = UDim2.new(0, 14, 0.5, -18);
        Frame8.Size = UDim2.fromOffset(32, 32);
        drawItem(Frame8, p334);
        local TextLabel14 = Instance.new("TextLabel");
        TextLabel14.Name = "Text";
        TextLabel14.BackgroundTransparency = 1;
        TextLabel14.FontFace = FONT;
        TextLabel14.Text = p335;
        TextLabel14.TextColor3 = Color3_new_ret or Color3_new_ret;
        TextLabel14.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel14.ZIndex = 3;
        TextLabel14.Parent = v337;
        TextLabel14.TextSize = u60.text;
        TextLabel14.Position = UDim2.fromOffset(56, 8);
        TextLabel14.Size = UDim2.new(1, -72, 0, u60.text + 4);

        if p336 then
            local TextLabel15 = Instance.new("TextLabel");
            TextLabel15.Name = "Sub";
            TextLabel15.BackgroundTransparency = 1;
            TextLabel15.FontFace = FONT;
            TextLabel15.Text = p336;
            TextLabel15.TextColor3 = Color3_fromRGB_ret9 or Color3_new_ret;
            TextLabel15.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel15.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel15.ZIndex = 3;
            TextLabel15.Parent = v337;
            TextLabel15.RichText = true;
            TextLabel15.TextSize = u60.small;
            TextLabel15.Position = UDim2.fromOffset(56, 8 + u60.text + 3);
            TextLabel15.Size = UDim2.new(1, -72, 0, u60.small + 2);
        end;

        u326 = u326 + (v338 + 6);
    end;

    local function bodyField(p339: string, p340: string, u341: number, u342: boolean) -- Line: 1139
        -- upvalues: bodyText (copy), Color3_fromRGB_ret9 (ref), textField (ref), ScrollingFrame3 (copy), u157 (ref), u60 (copy), u326 (ref)
        bodyText(p339, Color3_fromRGB_ret9);
        local v343, u344 = textField(ScrollingFrame3, "Field", p340);
        u157 = u157 + 1;
        v343.LayoutOrder = u157;
        v343.Size = UDim2.new(1, 0, 0, u60.unit);
        u344.TextSize = u60.text;
        u326 = u326 + (u60.unit + 6);
        u344:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1146
            -- upvalues: u344 (copy), u342 (copy), u341 (copy)
            local Text = u344.Text;

            if u342 then
                Text = string.gsub(Text, "[^%d]", "");
            end;

            local utf8_len_ret = utf8.len(Text);

            if utf8_len_ret and u341 < utf8_len_ret then
                local v345 = utf8.offset(Text, u341 + 1) or #Text + 1;
                Text = string.sub(Text, 1, v345 - 1);
            end;

            if Text ~= u344.Text then
                u344.Text = Text;
            end;
        end);

        return u344;
    end;

    local function openModal(p346: string, p347: string, p348: string?, p349: string?, p350) -- Line: 1158
        -- upvalues: u71 (ref), u72 (ref), DialogMotion (ref), u119 (copy), u322 (ref), u325 (ref), u57 (copy), ACCENT (ref), InventoryChrome (ref), Color3_fromRGB_ret6 (ref), ScrollingFrame3 (copy), u150 (ref), GameAudio (ref), UserInputService (ref), GuiService (ref)
        u71 = u71 + 1;
        u72 = false;
        DialogMotion.Stop(u119);
        u322 = p346;
        u325 = p348 or "";
        u57.modalTitle.Text = p347;
        u57.modalError.Text = "";
        u57.confirm.Visible = p348 ~= nil;

        if p348 then
            local confirm = u57.confirm;
            local confirmCaption = u57.confirmCaption;
            local v351 = p350 or ACCENT;
            confirm.ImageColor3 = InventoryChrome.ButtonTint(v351);
            confirm.Active = true;
            confirm.AutoButtonColor = false;
            local v352 = v351 == ACCENT;
            local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v352;
            end;

            if p348 then
                confirmCaption.Text = p348;
            end;
        end;

        u57.extra.Visible = p349 ~= nil;

        if p349 then
            local extra = u57.extra;
            local extraCaption = u57.extraCaption;
            local v353 = Color3_fromRGB_ret6;
            extra.ImageColor3 = InventoryChrome.ButtonTint(v353);
            extra.Active = true;
            extra.AutoButtonColor = false;
            local v354 = v353 == ACCENT;
            local CaptionShadow13 = extra:FindFirstChild("CaptionShadow");

            if CaptionShadow13 then
                CaptionShadow13.Visible = not v354;
            end;

            if p349 then
                extraCaption.Text = p349;
            end;
        end;

        local cancel = u57.cancel;
        local cancelCaption = u57.cancelCaption;
        local v355 = Color3_fromRGB_ret6;
        local v356 = p348 and "Cancel" or "OK";
        cancel.ImageColor3 = InventoryChrome.ButtonTint(v355);
        cancel.Active = true;
        cancel.AutoButtonColor = false;
        local v357 = v355 == ACCENT;
        local CaptionShadow13 = cancel:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v357;
        end;

        if v356 then
            cancelCaption.Text = v356;
        end;

        u119.Visible = true;
        u57.modalShade.Visible = true;
        ScrollingFrame3.CanvasPosition = Vector2.zero;
        u150();
        GameAudio.Play("DialogOpen");
        DialogMotion.Open(u119, {
            shadeAlpha = 0.3,
            shade = u57.modalShade
        });

        if UserInputService.GamepadEnabled then
            local v358;

            if p348 then
                v358 = u57.confirm;
            else
                v358 = u57.cancel;
            end;

            GuiService.SelectedObject = v358;
        end;
    end;

    local function closeModalNow() -- Line: 1183
        -- upvalues: u71 (ref), u72 (ref), u322 (ref), u323 (ref), u324 (ref), DialogMotion (ref), u119 (copy), u57 (copy), clearBody (copy)
        u71 = u71 + 1;
        u72 = false;
        u322 = nil;
        u323 = nil;
        u324 = nil;
        DialogMotion.Stop(u119);
        u119.Visible = false;
        u57.modalShade.Visible = false;
        clearBody();
    end;

    u151 = function() -- Line: 1193, Name: closeModal
        -- upvalues: u119 (copy), u72 (ref), u71 (ref), u322 (ref), u323 (ref), u324 (ref), UserInputService (ref), u58 (copy), GuiService (ref), u57 (copy), DialogMotion (ref), clearBody (copy)
        if not u119.Visible or u72 then
            return;
        end;

        u71 = u71 + 1;
        local u359 = u71;
        u72 = true;
        u322 = nil;
        u323 = nil;
        u324 = nil;

        if UserInputService.GamepadEnabled and u58.open then
            GuiService.SelectedObject = u57.close;
        end;

        DialogMotion.Close(u119, {
            shade = u57.modalShade
        }, function() -- Line: 1200
            -- upvalues: u71 (ref), u359 (copy), u72 (ref), u119 (ref), u57 (ref), clearBody (ref)
            if u71 ~= u359 then
                return;
            end;

            u72 = false;
            u119.Visible = false;
            u57.modalShade.Visible = false;
            clearBody();
        end);
    end;

    local function modalBusy(p360: string) -- Line: 1209
        -- upvalues: u57 (copy), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref)
        local confirm = u57.confirm;
        local confirmCaption = u57.confirmCaption;
        confirm.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
        confirm.Active = false;
        confirm.AutoButtonColor = false;
        local v361 = Color3_fromRGB_ret7 == ACCENT;
        local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

        if CaptionShadow13 then
            CaptionShadow13.Visible = not v361;
        end;

        if p360 then
            confirmCaption.Text = p360;
        end;

        u57.cancel.Active = false;
    end;

    function u57.openBuy(u362: table) -- Line: 1214
        -- upvalues: clearBody (copy), bodyText (copy), lockText (ref), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref), u58 (copy), u323 (ref), act (copy), u57 (copy), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref), openModal (copy)
        clearBody();
        local v363 = u362.price or 0;
        bodyText(string.format("Buy <b>%s</b> for <b>%s</b>?", u362.title, lockText(v363)), Color3_new_ret);
        bodyText("The song is yours to keep: paste it into any world you own, as often as you like. Each paste uses your own music blocks.", Color3_fromRGB_ret9);

        if u58.wl then
            bodyText(string.format("You have %s in free locks.", lockText(u58.wl)), Color3_fromRGB_ret9);
        end;

        u323 = function() -- Line: 1220
            -- upvalues: act (ref), u362 (copy), u58 (ref), u57 (ref), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref)
            if act("Buy", u362.id, { u362.id, u58.sort }) then
                local confirm = u57.confirm;
                local confirmCaption = u57.confirmCaption;
                confirm.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                confirm.Active = false;
                confirm.AutoButtonColor = false;
                local v364 = Color3_fromRGB_ret7 == ACCENT;
                local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

                if CaptionShadow13 then
                    CaptionShadow13.Visible = not v364;
                end;

                confirmCaption.Text = "Buying...";
                u57.cancel.Active = false;
            end;
        end;

        openModal("Buy", "Buy a song", "Buy for " .. lockText(v363));
    end;

    function u57.openRemove(u365: table) -- Line: 1226
        -- upvalues: clearBody (copy), bodyText (copy), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref), u323 (ref), act (copy), u57 (copy), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref), openModal (copy), Color3_fromRGB_ret8 (ref)
        clearBody();
        bodyText(string.format("Take down <b>%s</b>?", u365.title), Color3_new_ret);
        bodyText("It leaves the market now. Players who bought it keep their copy. The listing fee isn\'t given back.", Color3_fromRGB_ret9);

        u323 = function() -- Line: 1230
            -- upvalues: act (ref), u365 (copy), u57 (ref), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref)
            if act("Remove", u365.id) then
                local confirm = u57.confirm;
                local confirmCaption = u57.confirmCaption;
                confirm.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                confirm.Active = false;
                confirm.AutoButtonColor = false;
                local v366 = Color3_fromRGB_ret7 == ACCENT;
                local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

                if CaptionShadow13 then
                    CaptionShadow13.Visible = not v366;
                end;

                confirmCaption.Text = "Taking down...";
                u57.cancel.Active = false;
            end;
        end;

        openModal("Remove", "Take down a listing", "Take down", nil, Color3_fromRGB_ret8);
    end;

    local function openPaste(u367: table) -- Line: 1236
        -- upvalues: clearBody (copy), bodyText (copy), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref), bodyItem (copy), ItemAtlas (ref), ACCENT (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret11 (ref), u324 (ref), u151 (ref), u57 (copy), openModal (copy), u323 (ref), act (copy), Color3_fromRGB_ret7 (ref), InventoryChrome (ref)
        clearBody();
        bodyText(string.format("Paste <b>%s</b> into <b>%s</b>?", u367.title, u367.world), Color3_new_ret);
        bodyText("The world\'s old music comes out and this song goes in. Everyone inside is sent back in while it rebuilds. There\'s no undo.", Color3_fromRGB_ret9);

        if #u367.need > 0 then
            bodyText("<b>Blocks it takes</b> (after reusing the old music)", Color3_new_ret);

            for _, v in ipairs(u367.need) do
                local v368 = {};

                if v.drops > 0 then
                    local math_floor_ret = math.floor(v.drops);
                    local v369 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " dropped here";
                    table.insert(v368, v369);
                end;

                if v.mags > 0 then
                    local math_floor_ret = math.floor(v.mags);
                    local v370 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " from MAGPLANTs";
                    table.insert(v368, v370);
                end;

                if v.pack > 0 then
                    local math_floor_ret = math.floor(v.pack);
                    local v371 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " from your backpack";
                    table.insert(v368, v371);
                end;

                if v.short > 0 then
                    local string_format = string.format;
                    local math_floor_ret = math.floor(v.short);
                    local v372 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
                    table.insert(v368, string_format("<font color=\"#ff6b6b\">%s missing</font>", v372));
                end;

                local id = v.id;
                local math_floor_ret = math.floor(v.count);
                local v373 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
                local id2 = v.id;
                local v374 = ItemAtlas[id2];
                local v375;

                if v374 then
                    v375 = v374.name;
                else
                    v375 = "Item " .. id2;
                end;

                bodyItem(id, v373 .. " " .. v375, table.concat(v368, ", "));
            end;
        else
            bodyText("The old music covers every block it needs.", ACCENT);
        end;

        if #u367.back > 0 then
            bodyText("<b>Comes back to you</b>", Color3_new_ret);

            for _, v in ipairs(u367.back) do
                local id = v.id;
                local math_floor_ret = math.floor(v.count);
                local v376 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
                local id2 = v.id;
                local v377 = ItemAtlas[id2];
                local v378;

                if v377 then
                    v378 = v377.name;
                else
                    v378 = "Item " .. id2;
                end;

                bodyItem(id, v376 .. " " .. v378);
            end;
        end;

        if u367.blocked > 0 then
            local string_format = string.format;
            local math_floor_ret = math.floor(u367.blocked);
            bodyText(string_format("%s Audio Rack%s can\'t go in: a block is in the way.", tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""), u367.blocked == 1 and "" or "s"), Color3_fromRGB_ret10);
        end;

        if not u367.short then
            u323 = function() -- Line: 1270
                -- upvalues: act (ref), u367 (copy), u57 (ref), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref)
                if act("Paste", u367.id) then
                    local confirm = u57.confirm;
                    local confirmCaption = u57.confirmCaption;
                    confirm.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    confirm.Active = false;
                    confirm.AutoButtonColor = false;
                    local v379 = Color3_fromRGB_ret7 == ACCENT;
                    local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

                    if CaptionShadow13 then
                        CaptionShadow13.Visible = not v379;
                    end;

                    confirmCaption.Text = "Pasting...";
                    u57.cancel.Active = false;
                end;
            end;

            openModal("Paste", "Paste a song", "Paste");

            return;
        end;

        bodyText("You\'re missing some blocks. Drop them in this world, put them in a MAGPLANT here, or carry them in your backpack.", Color3_fromRGB_ret11);

        u324 = function() -- Line: 1263
            -- upvalues: u151 (ref), u57 (ref)
            u151();
            u57.goBack("music_menu");
        end;

        openModal("Paste", "Paste a song", nil, "Get music packs");
    end;

    local function sellLine() -- Line: 1276
        -- upvalues: u329 (ref), u328 (ref), u58 (copy), lockText (ref)
        local v380 = u329;
        local v381 = u328;
        local rules = u58.rules;

        if not (v380 and (v381 and rules)) then
            return;
        end;

        local v382 = tonumber(v381.Text);

        if v382 and v382 >= rules.minPrice then
            local v383 = v382 - math.floor(v382 * rules.cut / 100);
            v380.Text = string.format("That\'s %s. Each sale pays you <b>%s</b> after the %d%% market cut.", lockText(v382), lockText(v383), rules.cut);

            return;
        end;

        local string_format = string.format;
        local math_floor_ret = math.floor(rules.minPrice);
        local v384 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
        local math_floor_ret2 = math.floor(rules.maxPrice);
        v380.Text = string_format("Price: %s to %s World Locks.", v384, (tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
    end;

    function u57.openSell() -- Line: 1289
        -- upvalues: u59 (copy), u58 (copy), toast (copy), clearBody (copy), bodyText (copy), Color3_new_ret (ref), u327 (ref), bodyField (copy), u328 (ref), u329 (ref), Color3_fromRGB_ret9 (ref), sellLine (copy), lockText (ref), u323 (ref), u57 (copy), u150 (ref), act (copy), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref), openModal (copy)
        local mine = u59.mine;
        local v385;

        if mine then
            v385 = mine.here;
        else
            v385 = mine;
        end;

        local rules = u58.rules;

        if not (v385 and (v385.owned and rules)) then
            toast(false, "Stand in a world you own that has music, then try again.");

            return;
        end;

        if v385.notes < v385.min then
            toast(false, string.format("%s has %d music blocks. A song needs at least %d.", v385.world, v385.notes, v385.min));

            return;
        end;

        clearBody();
        local string_format = string.format;
        local world = v385.world;
        local math_floor_ret = math.floor(v385.notes);
        bodyText(string_format("Sell copies of <b>%s</b>\'s song: %s music blocks and its tempo. Buyers bring their own blocks when they paste it.", world, (tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))), Color3_new_ret);
        u327 = bodyField(string.format("Title (3 to %d letters)", rules.titleMax), "Name your song", rules.titleMax, false);
        u328 = bodyField("Price in World Locks (100 WL = 1 DL)", "150", 6, true);
        u329 = bodyText("Price: 100 to 100,000 World Locks.", Color3_fromRGB_ret9);
        u328:GetPropertyChangedSignal("Text"):Connect(sellLine);
        sellLine();
        bodyText(string.format("Listing costs <b>%s</b>. You can have up to %d songs listed.", lockText(rules.fee), mine and (mine.max or 5) or 5), Color3_fromRGB_ret9);

        u323 = function() -- Line: 1311
            -- upvalues: u327 (ref), u328 (ref), u57 (ref), u150 (ref), rules (copy), act (ref), Color3_fromRGB_ret7 (ref), InventoryChrome (ref), ACCENT (ref)
            local v386 = string.match(u327.Text, "^%s*(.-)%s*$") or "";
            local v387 = tonumber(u328.Text);

            if (utf8.len(v386) or 0) < 3 then
                u57.modalError.Text = "Give the song a title of at least 3 letters.";
                u150();

                return;
            end;

            if v387 and (v387 >= rules.minPrice and rules.maxPrice >= v387) then
                u57.modalError.Text = "";

                if act("Sell", nil, { v386, v387 }) then
                    local confirm = u57.confirm;
                    local confirmCaption = u57.confirmCaption;
                    confirm.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    confirm.Active = false;
                    confirm.AutoButtonColor = false;
                    local v388 = Color3_fromRGB_ret7 == ACCENT;
                    local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

                    if CaptionShadow13 then
                        CaptionShadow13.Visible = not v388;
                    end;

                    confirmCaption.Text = "Listing...";
                    u57.cancel.Active = false;
                end;

                return;
            end;

            local modalError = u57.modalError;
            local string_format2 = string.format;
            local math_floor_ret2 = math.floor(rules.minPrice);
            local v389 = tostring(math_floor_ret2):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
            local math_floor_ret3 = math.floor(rules.maxPrice);
            modalError.Text = string_format2("Enter a price from %s to %s World Locks.", v389, (tostring(math_floor_ret3):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")));
            u150();
        end;

        openModal("Sell", "List this world\'s song", "List for " .. lockText(rules.fee));
    end;

    u57.confirm.Activated:Connect(function() -- Line: 1330
        -- upvalues: u57 (copy), u323 (ref), GameAudio (ref)
        if not (u57.confirm.Active and u323) then
            return;
        end;

        GameAudio.Play("Click");
        u323();
    end);
    u57.extra.Activated:Connect(function() -- Line: 1335
        -- upvalues: u324 (ref), GameAudio (ref)
        if not u324 then
            return;
        end;

        GameAudio.Play("Click");
        u324();
    end);

    local function cancelModal() -- Line: 1340
        -- upvalues: u57 (copy), u72 (ref), u119 (copy), GameAudio (ref), u151 (ref)
        if not (u57.cancel.Active and (not u72 and u119.Visible)) then
            return;
        end;

        GameAudio.Play("DialogCancel");
        u151();
    end;

    u57.cancel.Activated:Connect(cancelModal);
    u57.modalShade.Activated:Connect(cancelModal);

    u150 = function() -- Line: 1349, Name: layout
        -- upvalues: DialogMotion (ref), ScreenGui (copy), u58 (copy), Frame2 (copy), u61 (ref), u62 (ref), u63 (ref), u64 (ref), u60 (copy), TextService (ref), SourceSansBold (ref), u57 (copy), u55 (ref), ScrollingFrame (copy), u98 (copy), u67 (ref), u68 (ref), u65 (ref), u66 (ref), u73 (ref), u74 (ref), ScrollingFrame2 (copy), UIGridLayout (copy), u326 (ref), u119 (copy), u69 (ref), u70 (ref), ScrollingFrame3 (copy)
        local v390, v391 = DialogMotion.Viewport(ScreenGui);

        if v390.X < 50 or v390.Y < 50 then
            return;
        end;

        local v392 = v390.Y - v391;
        local v393 = v392 < 520 and true or v390.X < 760;
        local v394 = v390.X < 600;
        u58.narrow = v393;
        local v395 = v393 and 4 or 12;
        local v396 = v390.X - v395 * 2;
        local v397 = v392 - v395 * 2;
        local math_round_ret = math.round(v390.X / 2);
        local math_round_ret2 = math.round(v391 + v395 + v397 / 2);

        if DialogMotion.IsAnimating(Frame2) then
            if v396 ~= u61 or (v397 ~= u62 or (math_round_ret ~= u63 or math_round_ret2 ~= u64)) then
                DialogMotion.Stop(Frame2);
                Frame2.Size = UDim2.fromOffset(v396, v397);
                Frame2.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
                u61 = v396;
                u62 = v397;
                u63 = math_round_ret;
                u64 = math_round_ret2;
            end;
        else
            Frame2.Size = UDim2.fromOffset(v396, v397);
            Frame2.Position = UDim2.fromOffset(math_round_ret, math_round_ret2);
            u61 = v396;
            u62 = v397;
            u63 = math_round_ret;
            u64 = math_round_ret2;
        end;

        local v398;

        if v393 then
            v398 = 44;
        else
            local math_round_ret3 = math.round(v397 * 0.075);
            v398 = math.clamp(math_round_ret3, 44, 54);
        end;

        u60.unit = v398;
        local math_round_ret3 = math.round(v397 * 0.026);
        u60.text = math.clamp(math_round_ret3, 14, 18);
        u60.small = math.max(12, u60.text - 3);
        u60.row = math.max(62, v398 + 18);
        local v399 = v393 and 8 or 10;
        u60.gap = v399;
        local v400 = TextService:GetTextSize("Gem Store", u60.text, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
        local v401 = math.ceil(v400) + v398 + 20;
        u57.back.Position = UDim2.fromOffset(0, 0);
        u57.back.Size = UDim2.fromOffset(v401, v398);
        u57.backCaption.TextSize = u60.text;
        u57.backCaption.Position = UDim2.fromOffset(v398 - 6, -2);
        u57.backCaption.Size = UDim2.new(1, -(v398 + 2), 1, 0);
        u57.chevron.Position = UDim2.fromOffset(math.round(v398 * 0.24), (math.round(v398 * 0.26)));
        u57.chevron.Size = UDim2.fromOffset(math.round(v398 * 0.3), (math.round(v398 * 0.4)));
        u57.close.Position = UDim2.fromOffset(v396 - v398, 0);
        u57.close.Size = UDim2.fromOffset(v398, v398);
        local v402 = TextService:GetTextSize(u57.balanceText.Text, u60.text, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
        local v403 = math.ceil(v402) + v398 + 34;
        local math_max_ret = math.max(v398 * 2.6, v396 - v401 - v398 - v399 * 3);
        local math_clamp_ret = math.clamp(v403, v398 * 2.6, math_max_ret);
        u57.balance.Position = UDim2.fromOffset(v396 - v398 - v399 - math_clamp_ret, 0);
        u57.balance.Size = UDim2.fromOffset(math_clamp_ret, v398);
        local math_round_ret4 = math.round(v398 * 0.5);
        u57.balanceIcon.Position = UDim2.new(0, 12, 0.5, -math_round_ret4 / 2 - 2);
        u57.balanceIcon.Size = UDim2.fromOffset(math_round_ret4, math_round_ret4);
        u57.balanceText.Position = UDim2.fromOffset(math_round_ret4 + 12 + 6, -2);
        u57.balanceText.Size = UDim2.new(1, -(math_round_ret4 + 12 + 6) - 16, 1, 0);
        u57.balanceText.TextSize = u60.text;
        local v404 = v401 + v399;
        local v405 = v396 - v398 - v399 - math_clamp_ret - v399 - v404;
        local math_round_ret5 = math.round(v398 * 0.72);
        local v406 = math_round_ret5 + 110 < v405;
        local title = u57.title;
        u57.titleIcon.Visible = v406;
        title.Visible = v406;
        u57.titleIcon.Position = UDim2.fromOffset(v404 + 4, (math.round((v398 - math_round_ret5) / 2)));
        u57.titleIcon.Size = UDim2.fromOffset(math_round_ret5, math_round_ret5);
        u57.title.Position = UDim2.fromOffset(v404 + 4 + math_round_ret5 + 8, 0);
        u57.title.Size = UDim2.fromOffset(math.max(0, v405 - math_round_ret5 - 16), v398);
        u57.title.TextSize = math.round(u60.text * 1.35);
        local v407 = v398 + v399;
        local v408;

        if v394 then
            v408 = 0;
        elseif v393 then
            v408 = 168;
        else
            local math_round_ret6 = math.round(v396 * 0.17);
            v408 = math.clamp(math_round_ret6, 200, 240);
        end;

        u57.rail.Visible = not v394;
        local v409 = v393 and 44 or math.clamp(v398, 44, 50);

        for i, v in ipairs(u55) do
            local v410 = u57.tabs[v.key];

            if v394 then
                local math_floor_ret = math.floor((v396 - v399 * 2) / 3);
                v410.button.Position = UDim2.fromOffset((i - 1) * (math_floor_ret + v399), v407);
                v410.button.Size = UDim2.fromOffset(math_floor_ret, 44);
                v410.icon.Visible = false;
                v410.caption.Position = UDim2.fromOffset(-1, -2);
                v410.caption.Size = UDim2.fromScale(1, 1);
                v410.caption.TextXAlignment = Enum.TextXAlignment.Center;
                v410.caption.TextSize = u60.small;
            else
                v410.button.Position = UDim2.fromOffset(8, v407 + 9 + (i - 1) * (v409 + 6));
                v410.button.Size = UDim2.fromOffset(v408 - 22, v409);
                v410.icon.Visible = true;
                v410.icon.Position = UDim2.new(0, 12, 0.5, -16);
                v410.icon.Size = UDim2.fromOffset(28, 28);
                v410.caption.TextXAlignment = Enum.TextXAlignment.Left;
                v410.caption.Position = UDim2.fromOffset(48, -2);
                v410.caption.Size = UDim2.new(1, -56, 1, 0);
                v410.caption.TextSize = u60.text;
            end;
        end;

        if v394 then
            v407 = v407 + (v399 + 44);
        else
            u57.rail.Position = UDim2.fromOffset(0, v407);
            u57.rail.Size = UDim2.fromOffset(v408, v397 - v407);
        end;

        local v411 = v394 and 0 or v408 + v399;
        local v412 = v396 - v411;
        local v413 = v397 - v407;
        u57.content.Position = UDim2.fromOffset(v411, v407);
        u57.content.Size = UDim2.fromOffset(v412, v413);
        local v414 = v411 + 12;
        local v415 = v407 + 12;
        local v416 = v411 + v412 - 15;
        local v417 = v407 + v413 - 15;
        local v418;

        if v393 then
            v418 = 0;
        else
            local math_round_ret6 = math.round(v412 * 0.36);
            v418 = math.clamp(math_round_ret6, 280, 380);
        end;

        local v419;

        if v393 then
            v419 = v416;
        else
            v419 = v416 - v418 - v399;
        end;

        local v420 = v419 - v414;
        u60.listWidth = v420;
        local tab = u58.tab;
        local v421 = tab == "player";
        local v422 = tab ~= "mine";
        local sortSales = u57.sortSales;
        u57.sortNew.Visible = v421;
        sortSales.Visible = v421;
        u57.searchBox.Visible = v422;
        local v423;

        if v421 then
            local v424 = TextService:GetTextSize("Newest", u60.small + 1, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v425 = math.ceil(v424) + 34;
            local v426 = TextService:GetTextSize("Best selling", u60.small + 1, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v427 = math.ceil(v426) + 34;
            u57.sortNew.Position = UDim2.fromOffset(v414, v415);
            u57.sortNew.Size = UDim2.fromOffset(v425, 44);
            u57.sortNewCaption.TextSize = u60.small + 1;
            local v428 = v414 + (v425 + 6);
            u57.sortSales.Position = UDim2.fromOffset(v428, v415);
            u57.sortSales.Size = UDim2.fromOffset(v427, 44);
            u57.sortSalesCaption.TextSize = u60.small + 1;
            v423 = v428 + (v427 + v399);
        else
            v423 = v414;
        end;

        u57.searchBox.Position = UDim2.fromOffset(v423, v415);
        u57.searchBox.Size = UDim2.fromOffset(math.max(110, v419 - v423), 44);
        u57.search.TextSize = u60.small + 1;
        local v429;

        if v421 or v422 then
            v429 = v415 + 44 + v399;
        else
            v429 = v415;
        end;

        ScrollingFrame.Position = UDim2.fromOffset(v414 - 2, v429);
        ScrollingFrame.Size = UDim2.fromOffset(v420 + 4, v417 - v429);
        u57.notice.Position = ScrollingFrame.Position;
        u57.notice.Size = ScrollingFrame.Size;
        u57.noticeText.Position = UDim2.new(0, 16, 0.5, -u60.text * 3 - 4);
        u57.noticeText.Size = UDim2.new(1, -32, 0, u60.text * 3);
        u57.noticeText.TextSize = u60.text;
        u57.noticeAction.AnchorPoint = Vector2.new(0.5, 0);
        u57.noticeAction.Position = UDim2.new(0.5, 0, 0.5, v399);
        local noticeAction = u57.noticeAction;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v430 = TextService:GetTextSize(u57.noticeCaption.Text, u60.text, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
        local v431 = math.ceil(v430) + 40;
        noticeAction.Size = UDim2_fromOffset(math.max(v398 * 3.4, v431), v398);
        u57.noticeCaption.TextSize = u60.text;
        local math_min_ret = math.min(v396 - 24, 560);
        local v432;

        if v393 then
            v432 = math_min_ret;
        else
            v432 = v418;
        end;

        local v433;

        if v393 then
            v433 = v397 - 16;
        else
            v433 = v417 - v415 + 6;
        end;

        local v434;

        if v393 then
            v434 = math.round((v396 - math_min_ret) / 2);
        else
            v434 = v416 - v418 + 4;
        end;

        local v435 = v393 and 8 or v415 - 3;

        if DialogMotion.IsAnimating(u98) then
            if not (v393 and (v434 == u67 and (v435 == u68 and (v432 == u65 and v433 == u66)))) then
                u73 = u73 + 1;
                u74 = false;
                DialogMotion.Stop(u98);
                u98.Position = UDim2.fromOffset(v434, v435);
                u98.Size = UDim2.fromOffset(v432, v433);
                u67 = v434;
                u68 = v435;
                u65 = v432;
                u66 = v433;
            end;
        else
            u98.Position = UDim2.fromOffset(v434, v435);
            u98.Size = UDim2.fromOffset(v432, v433);
            u67 = v434;
            u68 = v435;
            u65 = v432;
            u66 = v433;
        end;

        local v436 = v432 - 28 - 3;
        local v437 = 12;
        local v438 = v433 < 330;
        u58.compact = v438;
        local v439 = 0;

        if v393 then
            local v440 = TextService:GetTextSize("Back to songs", u60.text, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v441 = math.ceil(v440) + 40;
            local math_max_ret2 = math.max(v438 and 130 or 160, v441);
            u57.detailBack.Size = UDim2.fromOffset(math_max_ret2, v398);
            u57.detailBackCaption.TextSize = u60.text;

            if v438 then
                u57.detailBack.Position = UDim2.fromOffset(v436 + 12 - math_max_ret2, v437);
                v439 = math_max_ret2 + v399;
            else
                u57.detailBack.Position = UDim2.fromOffset(12, v437);
                v437 = v437 + (v398 + v399);
            end;
        end;

        local v442 = v438 and 0 or math.round(v398 * 1.1);
        u57.detailIcon.Visible = u57.detailIcon.Visible and not v438;
        u57.detailIcon.Position = UDim2.fromOffset(12, v437);
        u57.detailIcon.Size = UDim2.fromOffset(v442, v442);
        local v443 = (v438 and 0 or v442 + 10) + 12;
        local v444 = v436 + 14 - v443 - v439;
        local math_round_ret6 = math.round(u60.text * 1.6);
        u57.detailTitle.Position = UDim2.fromOffset(v443, v437 - 2);
        u57.detailTitle.Size = UDim2.fromOffset(v444, math_round_ret6);
        u57.detailTitle.TextSize = math.round(u60.text * 1.3);
        u57.detailBy.Position = UDim2.fromOffset(v443, v437 - 2 + math_round_ret6);
        u57.detailBy.Size = UDim2.fromOffset(v444, u60.small + 4);
        u57.detailBy.TextSize = u60.small;
        local v445 = v437 + (math.max(v442, math_round_ret6 + u60.small + 4, v439 <= 0 and 0 or v398) + (v438 and 4 or v399));
        local math_round_ret7 = math.round(u60.text * 1.5);
        u57.detailPrice.Position = UDim2.fromOffset(12, v445);
        u57.detailPrice.Size = UDim2.fromOffset(v436, math_round_ret7);
        u57.detailPrice.TextSize = math.round(u60.text * 1.25);
        local v446;

        if v438 then
            local v447 = TextService:GetTextSize(u57.detailPrice.Text, u57.detailPrice.TextSize, SourceSansBold, Vector2.new(1000, 100)).X * 1.22;
            local v448 = math.ceil(v447) + 16;
            u57.detailStats.Position = UDim2.fromOffset(v448 + 12, v445);
            u57.detailStats.Size = UDim2.fromOffset(math.max(0, v436 - v448), math_round_ret7);
            v446 = v445 + (math_round_ret7 + 2);
        else
            local v449 = v445 + math_round_ret7;
            u57.detailStats.Position = UDim2.fromOffset(12, v449);
            u57.detailStats.Size = UDim2.fromOffset(v436, u60.small + 6);
            v446 = v449 + (u60.small + 6 + v399);
        end;

        u57.detailStats.TextSize = u60.small;
        u57.needsHeading.Position = UDim2.fromOffset(12, v446);
        u57.needsHeading.Size = UDim2.fromOffset(v436, u60.text + 4);
        u57.needsHeading.TextSize = u60.text;
        local v450 = v446 + (u60.text + 8);
        local v451 = v433 - 15;
        local v452;

        if u57.footnote.Text == "" then
            v452 = 0;
        elseif v438 then
            v452 = u60.small * 2 + 6;
        else
            v452 = u60.small * 3 + 8;
        end;

        u57.footnote.Position = UDim2.fromOffset(12, v451 - v452);
        u57.footnote.Size = UDim2.fromOffset(v436, v452);
        u57.footnote.TextSize = u60.small;
        local v453 = v451 - (v452 + (v452 > 0 and 4 or 0)) - v398;
        local Visible = u57.warp.Visible;
        local Visible2 = u57.secondary.Visible;
        u57.previewCaption.TextSize = u60.text;
        u57.warpCaption.TextSize = u60.text;
        u57.secondaryCaption.TextSize = u60.text;
        u57.primaryCaption.TextSize = u60.text + 1;

        if v438 then
            if Visible and Visible2 then
                local math_floor_ret = math.floor(v436 * 0.38);
                local v454 = v436 - math_floor_ret - v399;
                local math_floor_ret2 = math.floor((v454 - v399 * 2) / 3);
                u57.primary.Position = UDim2.fromOffset(12, v453);
                u57.primary.Size = UDim2.fromOffset(math_floor_ret, v398);
                u57.preview.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v453);
                u57.preview.Size = UDim2.fromOffset(math_floor_ret2, v398);
                u57.warp.Position = UDim2.fromOffset(math_floor_ret + 12 + v399 + math_floor_ret2 + v399, v453);
                u57.warp.Size = UDim2.fromOffset(math_floor_ret2, v398);
                u57.secondary.Position = UDim2.fromOffset(math_floor_ret + 12 + v399 + (math_floor_ret2 + v399) * 2, v453);
                u57.secondary.Size = UDim2.fromOffset(v454 - math_floor_ret2 * 2 - v399 * 2, v398);
            elseif Visible then
                local math_floor_ret = math.floor(v436 * 0.46);
                local v455 = v436 - math_floor_ret - v399;
                local math_floor_ret2 = math.floor((v455 - v399) / 2);
                u57.primary.Position = UDim2.fromOffset(12, v453);
                u57.primary.Size = UDim2.fromOffset(math_floor_ret, v398);
                u57.preview.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v453);
                u57.preview.Size = UDim2.fromOffset(math_floor_ret2, v398);
                u57.warp.Position = UDim2.fromOffset(math_floor_ret + 12 + v399 + math_floor_ret2 + v399, v453);
                u57.warp.Size = UDim2.fromOffset(v455 - math_floor_ret2 - v399, v398);
            else
                local math_floor_ret = math.floor(v436 * (Visible2 and 0.46 or 0.6));
                local v456 = v436 - math_floor_ret - v399;
                local v457;

                if Visible2 then
                    v457 = math.floor((v456 - v399) / 2);
                else
                    v457 = v456;
                end;

                u57.primary.Position = UDim2.fromOffset(12, v453);
                u57.primary.Size = UDim2.fromOffset(math_floor_ret, v398);
                u57.preview.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v453);
                u57.preview.Size = UDim2.fromOffset(v457, v398);
                u57.secondary.Position = UDim2.fromOffset(math_floor_ret + 12 + v399 + v457 + v399, v453);
                u57.secondary.Size = UDim2.fromOffset(v456 - v457 - v399, v398);
            end;
        else
            local math_floor_ret = math.floor((v436 - v399) / 2);

            if Visible and Visible2 then
                u57.secondary.Position = UDim2.fromOffset(12, v453);
                u57.secondary.Size = UDim2.fromOffset(v436, v398);
                local v458 = v453 - v399 - v398;
                u57.preview.Position = UDim2.fromOffset(12, v458);
                u57.preview.Size = UDim2.fromOffset(math_floor_ret, v398);
                u57.warp.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v458);
                u57.warp.Size = UDim2.fromOffset(v436 - math_floor_ret - v399, v398);
                v453 = v458 - v399 - v398;
            elseif Visible then
                u57.preview.Position = UDim2.fromOffset(12, v453);
                u57.preview.Size = UDim2.fromOffset(math_floor_ret, v398);
                u57.warp.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v453);
                u57.warp.Size = UDim2.fromOffset(v436 - math_floor_ret - v399, v398);
                v453 = v453 - v399 - v398;
            else
                u57.preview.Position = UDim2.fromOffset(12, v453);
                local v459;

                if Visible2 then
                    v459 = math_floor_ret;
                else
                    v459 = v436;
                end;

                u57.preview.Size = UDim2.fromOffset(v459, v398);
                u57.secondary.Position = UDim2.fromOffset(math_floor_ret + 12 + v399, v453);
                u57.secondary.Size = UDim2.fromOffset(v436 - math_floor_ret - v399, v398);
                v453 = v453 - v399 - v398;
            end;

            u57.primary.Position = UDim2.fromOffset(12, v453);
            u57.primary.Size = UDim2.fromOffset(v436, v398);
        end;

        ScrollingFrame2.Position = UDim2.fromOffset(12, v450);
        ScrollingFrame2.Size = UDim2.fromOffset(v436, (math.max(0, v453 - v399 - v450)));
        local math_floor_ret = math.floor((v436 - 4) / 76);
        local math_max_ret2 = math.max(1, math_floor_ret);
        local math_floor_ret2 = math.floor((v436 - 8 - (math_max_ret2 - 1) * 4) / math_max_ret2);
        UIGridLayout.CellSize = UDim2.fromOffset(math_floor_ret2, 36 + u60.small * 2 + 6);
        UIGridLayout.CellPadding = UDim2.fromOffset(4, 6);
        u57.detailEmpty.Position = UDim2.new(0, 14, 0.5, -u60.text * 2);
        u57.detailEmpty.Size = UDim2.new(1, -31, 0, u60.text * 3);
        u57.detailEmpty.TextSize = u60.text;
        local math_min_ret2 = math.min(v396 - 24, 540);
        local v460 = math.round(u60.text * 1.3) + 30;
        local v461 = u57.modalError.Text == "" and 0 or u60.small * 2 + 8;
        local v462 = v398 + 26 + v461;
        local math_min_ret3 = math.min(v397 - 16, v460 + u326 + v462);

        if DialogMotion.IsAnimating(u119) then
            if math_min_ret2 ~= u69 or math_min_ret3 ~= u70 then
                DialogMotion.Stop(u119);
                u119.Size = UDim2.fromOffset(math_min_ret2, math_min_ret3);
                u69 = math_min_ret2;
                u70 = math_min_ret3;
            end;
        else
            u119.Size = UDim2.fromOffset(math_min_ret2, math_min_ret3);
            u69 = math_min_ret2;
            u70 = math_min_ret3;
        end;

        local v463 = math_min_ret2 - 31;
        u57.modalTitle.Position = UDim2.fromOffset(16, 14);
        u57.modalTitle.Size = UDim2.fromOffset(v463, math.round(u60.text * 1.3) + 6);
        u57.modalTitle.TextSize = math.round(u60.text * 1.3);
        ScrollingFrame3.Position = UDim2.fromOffset(16, v460);
        ScrollingFrame3.Size = UDim2.fromOffset(v463, (math.max(0, math_min_ret3 - v460 - v462)));
        u57.modalError.TextSize = u60.small;
        u57.modalError.Position = UDim2.fromOffset(16, math_min_ret3 - v462 + 2);
        u57.modalError.Size = UDim2.fromOffset(v463, v461);
        local v464 = math_min_ret3 - 15 - 6 - v398;
        local v465 = (u57.confirm.Visible and 1 or 0) + 1 + (u57.extra.Visible and 1 or 0);
        local math_floor_ret3 = math.floor((v463 - v399 * (v465 - 1)) / v465);
        local v466 = 16;
        u57.cancel.Position = UDim2.fromOffset(v466, v464);
        u57.cancel.Size = UDim2.fromOffset(math_floor_ret3, v398);
        u57.cancelCaption.TextSize = u60.text;
        local v467 = v466 + (math_floor_ret3 + v399);

        if u57.extra.Visible then
            u57.extra.Position = UDim2.fromOffset(v467, v464);
            u57.extra.Size = UDim2.fromOffset(math_floor_ret3, v398);
            u57.extraCaption.TextSize = u60.text;
            v467 = v467 + (math_floor_ret3 + v399);
        end;

        u57.confirm.Position = UDim2.fromOffset(v467, v464);
        u57.confirm.Size = UDim2.fromOffset(math_floor_ret3, v398);
        u57.confirmCaption.TextSize = u60.text + 1;
    end;

    local function selectTab(p468: string) -- Line: 1709
        -- upvalues: u58 (copy), u73 (ref), u74 (ref), DialogMotion (ref), u98 (copy), u262 (ref), GameAudio (ref), ScrollingFrame (copy), u148 (ref), u149 (ref), u59 (copy), fire (ref)
        if u58.tab == p468 then
            return;
        end;

        u58.tab = p468;
        u73 = u73 + 1;
        u74 = false;
        u58.detailOpen = false;
        DialogMotion.Stop(u98);
        u58.selected = nil;
        u262 = nil;
        GameAudio.Play("InventorySelect");
        ScrollingFrame.CanvasPosition = Vector2.zero;
        u148();
        u149();

        if not u59[p468] then
            u58.asked[p468] = os.clock();
            fire("Page", p468, u58.sort);
        end;
    end;

    u57.selectTab = selectTab;

    for _, v in ipairs(u55) do
        u57.tabs[v.key].button.Activated:Connect(function() -- Line: 1722
            -- upvalues: selectTab (copy), v (copy)
            selectTab(v.key);
        end);
    end;

    local function setSort(p469: string) -- Line: 1724
        -- upvalues: u58 (copy), GameAudio (ref), u59 (copy), ScrollingFrame (copy), u148 (ref), u149 (ref), fire (ref)
        if u58.sort == p469 then
            return;
        end;

        u58.sort = p469;
        GameAudio.Play("InventorySelect");
        u59.player = nil;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        u148();
        u149();
        u58.asked.player = os.clock();
        fire("Page", "player", u58.sort);
    end;

    u57.sortNew.Activated:Connect(function() -- Line: 1734
        -- upvalues: u58 (copy), GameAudio (ref), u59 (copy), ScrollingFrame (copy), u148 (ref), u149 (ref), fire (ref)
        if u58.sort == "new" then
            return;
        end;

        u58.sort = "new";
        GameAudio.Play("InventorySelect");
        u59.player = nil;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        u148();
        u149();
        u58.asked.player = os.clock();
        fire("Page", "player", u58.sort);
    end);
    u57.sortSales.Activated:Connect(function() -- Line: 1735
        -- upvalues: u58 (copy), GameAudio (ref), u59 (copy), ScrollingFrame (copy), u148 (ref), u149 (ref), fire (ref)
        if u58.sort == "sales" then
            return;
        end;

        u58.sort = "sales";
        GameAudio.Play("InventorySelect");
        u59.player = nil;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        u148();
        u149();
        u58.asked.player = os.clock();
        fire("Page", "player", u58.sort);
    end);
    u57.search:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1736
        -- upvalues: u57 (copy), u58 (copy), u148 (ref)
        local string_sub_ret = string.sub(u57.search.Text, 1, 40);

        if string_sub_ret == u58.query then
            return;
        end;

        u58.query = string_sub_ret;

        if u58.open then
            u148();
        end;
    end);

    local function release() -- Line: 1744
        -- upvalues: u58 (copy), u56 (copy)
        if not u58.ownsDialog then
            return;
        end;

        u58.ownsDialog = false;

        if u56:GetAttribute("DialogVisible") ~= true then
            u56:SetAttribute("DialogOpen", nil);
        end;

        u56:SetAttribute("StoreOpen", nil);
    end;

    local function closePanel(p470: boolean) -- Line: 1751
        -- upvalues: u58 (copy), SongPreview (ref), u71 (ref), u72 (ref), u322 (ref), u323 (ref), u324 (ref), DialogMotion (ref), u119 (copy), u57 (copy), clearBody (copy), u73 (ref), u74 (ref), u98 (copy), u56 (copy), GameAudio (ref), ScreenGui (copy), Frame2 (copy), Frame (copy)
        if not u58.open or u58.closing then
            return;
        end;

        u58.closing = true;
        SongPreview.Stop();
        u58.playing = nil;
        u58.waitingPreview = nil;
        u58.pending = nil;
        u71 = u71 + 1;
        u72 = false;
        u322 = nil;
        u323 = nil;
        u324 = nil;
        DialogMotion.Stop(u119);
        u119.Visible = false;
        u57.modalShade.Visible = false;
        clearBody();
        u73 = u73 + 1;
        u74 = false;
        u58.detailOpen = false;
        DialogMotion.Stop(u98);
        u57.search:ReleaseFocus();

        if u58.ownsDialog then
            u58.ownsDialog = false;

            if u56:GetAttribute("DialogVisible") ~= true then
                u56:SetAttribute("DialogOpen", nil);
            end;

            u56:SetAttribute("StoreOpen", nil);
        end;

        local options = u58.options;
        u58.options = nil;
        GameAudio.Play("DialogClose");

        if p470 and (options and options.close) then
            options.close();
        end;

        DialogMotion.Close(Frame2, {
            shade = Frame
        }, function() -- Line: 1764, Name: finish
            -- upvalues: u58 (ref), ScreenGui (ref)
            if not u58.closing then
                return;
            end;

            u58.closing = false;
            u58.open = false;
            ScreenGui.Enabled = false;
        end);
    end;

    local function goBack(p471: string?) -- Line: 1774
        -- upvalues: GameAudio (ref), u58 (copy), closePanel (copy), Players (ref), ReplicatedStorage (ref)
        GameAudio.Play("Click");
        local options = u58.options;
        closePanel(false);

        if options and options.back then
            options.back(p471);

            return;
        end;

        local Character = Players.LocalPlayer.Character;
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("StoreAction");
        end;

        if Character and (Events and Events:IsA("RemoteEvent")) then
            Events:FireServer("Navigate", p471 or "main_menu", Character:GetAttribute("WorldEpoch"));
        end;
    end;

    u57.goBack = goBack;
    u57.back.Activated:Connect(function() -- Line: 1790
        -- upvalues: goBack (copy)
        goBack(nil);
    end);
    u57.close.Activated:Connect(function() -- Line: 1791
        -- upvalues: closePanel (copy)
        closePanel(true);
    end);

    local function openPanel(p472: table?, p473: string?) -- Line: 1793
        -- upvalues: u58 (copy), u73 (ref), u74 (ref), DialogMotion (ref), u98 (copy), u262 (ref), u148 (ref), fire (ref), Frame2 (copy), ScreenGui (copy), Frame (copy), u56 (copy), GameAudio (ref), u59 (copy), u132 (copy), u150 (ref), u149 (ref), UserInputService (ref), GuiService (ref), u57 (copy)
        if p472 then
            u58.options = p472;
        end;

        if p473 == "sell" then
            u58.wantSell = true;

            if u58.tab ~= "mine" then
                u58.tab = "mine";
                u73 = u73 + 1;
                u74 = false;
                u58.detailOpen = false;
                DialogMotion.Stop(u98);
                u58.selected = nil;
                u262 = nil;
            end;
        end;

        if u58.open and not u58.closing then
            u148();
            local tab = u58.tab;
            u58.asked[tab] = os.clock();
            fire("Page", tab, u58.sort);

            return;
        end;

        u58.open = true;
        u58.closing = false;
        u58.pending = nil;
        DialogMotion.Stop(Frame2);
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        Frame2.Visible = true;

        if u56:GetAttribute("DialogOpen") ~= true then
            u58.ownsDialog = true;
            u56:SetAttribute("DialogOpen", true);
            u56:SetAttribute("StoreOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        local v474 = u58.options and u58.options.close and 0.1 or 0.5;
        table.clear(u59);
        table.clear(u58.asked);
        u132.Visible = false;
        u150();
        u148();
        u149();
        local tab = u58.tab;
        u58.asked[tab] = os.clock();
        fire("Page", tab, u58.sort);
        DialogMotion.Open(Frame2, {
            shade = Frame,
            shadeAlpha = v474
        });

        if UserInputService.GamepadEnabled then
            GuiService.SelectedObject = u57.tabs[u58.tab].button;
        end;

        task.delay(8.1, function() -- Line: 1836
            -- upvalues: u58 (ref), u59 (ref), u148 (ref)
            if u58.open and not u59[u58.tab] then
                u148();
            end;
        end);
    end;

    local function receive(p475: table) -- Line: 1842
        -- upvalues: u59 (copy), u58 (copy), u148 (ref), u149 (ref), paintChrome (copy), u57 (copy)
        if typeof(p475) ~= "table" or (typeof(p475.tab) ~= "string" or typeof(p475.entries) ~= "table") then
            return;
        end;

        u59[p475.tab] = p475;
        u58.asked[p475.tab] = nil;

        if p475.wl then
            u58.wl = p475.wl;
        end;

        u58.here = p475.here;

        if p475.rules then
            u58.rules = p475.rules;
        end;

        if p475.tab == "player" and p475.sort then
            u58.sort = p475.sort;
        end;

        if not u58.open then
            return;
        end;

        if p475.tab == u58.tab then
            u148();
            u149();
        else
            paintChrome();
        end;

        if u58.wantSell and p475.tab == "mine" then
            u58.wantSell = false;
            u57.openSell();
        end;
    end;

    local function preview(u476: string, p477: any) -- Line: 1863
        -- upvalues: u58 (copy), SongPreview (ref), u148 (ref), u149 (ref)
        if u58.waitingPreview ~= u476 or not u58.open then
            return;
        end;

        u58.waitingPreview = nil;
        u58.playing = u476;
        SongPreview.Play(p477, function() -- Line: 1867
            -- upvalues: u58 (ref), u476 (copy), u148 (ref), u149 (ref)
            if u58.playing == u476 then
                u58.playing = nil;
            end;

            if u58.open then
                u148();
                u149();
            end;
        end);
        u148();
        u149();
    end;

    local function v485(p478: boolean, p479: string, p480: string?, p481: string?) -- Line: 1878
        -- upvalues: u58 (copy), u119 (copy), u322 (ref), u151 (ref), u57 (copy), ACCENT (ref), u325 (ref), InventoryChrome (ref), u150 (ref), u59 (copy), toast (copy), u148 (ref), u149 (ref)
        if p480 == "Preview" and u58.waitingPreview == p481 then
            u58.waitingPreview = nil;
        end;

        local pending = u58.pending;

        if pending and pending.action == p480 then
            u58.pending = nil;
        end;

        if not u58.open then
            return;
        end;

        if u119.Visible and (u322 and p480 == u322) then
            if p478 or u322 ~= "Sell" then
                u151();
            else
                u57.modalError.Text = p479;
                local confirm = u57.confirm;
                local confirmCaption = u57.confirmCaption;
                local v482 = ACCENT;
                local v483 = u325;
                confirm.ImageColor3 = InventoryChrome.ButtonTint(v482);
                confirm.Active = true;
                confirm.AutoButtonColor = false;
                local v484 = v482 == ACCENT;
                local CaptionShadow13 = confirm:FindFirstChild("CaptionShadow");

                if CaptionShadow13 then
                    CaptionShadow13.Visible = not v484;
                end;

                if v483 then
                    confirmCaption.Text = v483;
                end;

                u57.cancel.Active = true;
                u150();
            end;
        end;

        if p478 and p480 == "Buy" then
            u59.mine = nil;
        end;

        toast(p478, p479);
        u148();
        u149();
    end;

    local function pastePlan(p486: table) -- Line: 1900
        -- upvalues: u58 (copy), u148 (ref), u149 (ref), openPaste (copy)
        local pending = u58.pending;

        if pending and pending.action == "PastePlan" then
            u58.pending = nil;
        end;

        if not (u58.open and (typeof(p486) == "table" and typeof(p486.need) == "table")) then
            return;
        end;

        u148();
        u149();
        openPaste(p486);
    end;

    UserInputService.InputBegan:Connect(function(p487, p488) -- Line: 1910
        -- upvalues: u58 (copy), UserInputService (ref), u119 (copy), u72 (ref), u57 (copy), GameAudio (ref), u151 (ref), closeSheet (copy), closePanel (copy)
        if not u58.open then
            return;
        end;

        if p487.KeyCode ~= Enum.KeyCode.Escape and p487.KeyCode ~= Enum.KeyCode.ButtonB then
            return;
        end;

        if p488 and UserInputService:GetFocusedTextBox() then
            return;
        end;

        if u119.Visible and not u72 then
            if u57.cancel.Active and not u72 then
                if not u119.Visible then
                    return;
                end;

                GameAudio.Play("DialogCancel");
                u151();
            end;
        else
            if u58.narrow and u58.detailOpen then
                GameAudio.Play("DialogCancel");
                closeSheet();

                return;
            end;

            closePanel(false);
        end;
    end);

    local function relayout() -- Line: 1923
        -- upvalues: u58 (copy), u150 (ref), u148 (ref), u149 (ref)
        if not u58.open then
            return;
        end;

        u150();
        u148();
        u149();
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout);
    GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(relayout);

    return {
        Open = openPanel,

        Close = function(p489: boolean?) -- Line: 1934, Name: Close
            -- upvalues: closePanel (copy)
            closePanel(p489 == true);
        end,

        Receive = receive,
        Preview = preview,
        Notice = v485,
        PastePlan = pastePlan
    };
end;

local function handle(p490: userdata) -- Line: 1942
    -- upvalues: u2 (ref), build (copy)
    if not u2 then
        u2 = build(p490);
    end;

    return u2;
end;

function v1.Open(p491: userdata, p492: table?) -- Line: 1949
    -- upvalues: u2 (ref), build (copy)
    if not u2 then
        u2 = build(p491);
    end;

    u2.Open(p492, nil);
end;

function v1.Listen(u493: userdata) -- Line: 1954
    -- upvalues: u3 (ref), ReplicatedStorage (copy), u2 (ref), build (copy)
    if u3 then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 1957
        -- upvalues: ReplicatedStorage (ref), u493 (copy), u2 (ref), build (ref)
        local SongMarket = ReplicatedStorage:WaitForChild("Events"):WaitForChild("SongMarket", 60);

        if not (SongMarket and SongMarket:IsA("RemoteEvent")) then
            return;
        end;

        SongMarket.OnClientEvent:Connect(function(p494, p495, p496, p497, p498) -- Line: 1961
            -- upvalues: u493 (ref), u2 (ref), build (ref)
            if p494 == "Open" then
                local v499 = u493;

                if not u2 then
                    u2 = build(v499);
                end;

                u2.Open(nil, p495 == "sell" and "sell" or nil);

                return;
            end;

            if p494 == "Page" then
                local v500 = u493;

                if not u2 then
                    u2 = build(v500);
                end;

                u2.Receive(p495);

                return;
            end;

            if p494 == "Preview" and (typeof(p495) == "string" and typeof(p496) == "table") then
                local v501 = u493;

                if not u2 then
                    u2 = build(v501);
                end;

                u2.Preview(p495, p496);

                return;
            end;

            if p494 ~= "Notice" or typeof(p496) ~= "string" then
                if p494 ~= "PastePlan" or typeof(p495) ~= "table" then
                    if p494 == "Close" and u2 then
                        u2.Close(p495 == true);
                    end;

                    return;
                end;

                local v502 = u493;

                if not u2 then
                    u2 = build(v502);
                end;

                u2.PastePlan(p495);

                return;
            end;

            local v503 = u493;

            if not u2 then
                u2 = build(v503);
            end;

            local Notice = u2.Notice;

            if typeof(p497) ~= "string" then
                p497 = nil;
            end;

            if typeof(p498) ~= "string" then
                p498 = nil;
            end;

            Notice(p495 == true, p496, p497, p498);
        end);
    end);
end;

return v1;