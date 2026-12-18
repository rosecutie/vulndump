-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local VoiceChatService = game:GetService("VoiceChatService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ClientSettings = require(script_Parent.ClientSettings);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GraphicsSettings = require(script_Parent.GraphicsSettings);
local Keybinds = require(script_Parent.Keybinds);
local Multiplier = require(script_Parent.DungeonUiScale).Multiplier;
local RoleQuests = require(script_Parent.RoleQuests);
local SkinPalette = require(script_Parent.SkinPalette);
local TradeToggle = require(script_Parent.TradeToggle);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 224, 140);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret4 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret5 = Color3.fromRGB(12, 48, 64);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local Secondary2 = InventoryChrome.ButtonColors.Secondary;
local Color3_fromRGB_ret6 = Color3.fromRGB(62, 150, 76);
local Secondary3 = InventoryChrome.ButtonColors.Secondary;
local Danger = InventoryChrome.ButtonColors.Danger;
local Color3_fromRGB_ret7 = Color3.fromRGB(64, 96, 114);
local Color3_fromRGB_ret8 = Color3.fromRGB(40, 74, 92);
local Color3_fromRGB_ret9 = Color3.fromRGB(250, 252, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(4, 22, 32);
local TweenInfo_new_ret = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local u2 = { {
        key = "interface",
        label = "Interface",
        cell = 0
    }, {
        key = "chat",
        label = "Chat",
        cell = 1
    }, {
        key = "sound",
        label = "Sound",
        cell = 2
    }, {
        key = "controls",
        label = "Controls",
        cell = 3
    }, {
        key = "keys",
        label = "Keys",
        cell = 4
    }, {
        key = "graphics",
        label = "Graphics",
        cell = 5
    }, {
        key = "look",
        label = "Look",
        cell = 6
    }, {
        key = "help",
        label = "Help",
        cell = 7
    } };

local function moving() -- Line: 99
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function uploaded(p3: string) -- Line: 104
    -- upvalues: AssetImages (copy)
    local v4 = AssetImages.Get(p3);

    if v4:find("^rbxassetid://") then
        return v4;
    end;

    return nil;
end;

local u5 = AssetImages.Get("options_button.png");

if not u5:find("^rbxassetid://") then
    u5 = nil;
end;

local u6 = AssetImages.Get("options_track.png");

if not u6:find("^rbxassetid://") then
    u6 = nil;
end;

local u7 = AssetImages.Get("options_icons.png");

if not u7:find("^rbxassetid://") then
    u7 = nil;
end;

local u8 = u5 and -4 or -2;

local function blank(p9: userdata, p10: string) -- Line: 114
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p9;

    return Frame;
end;

local function corner(p11: userdata, p12: number) -- Line: 123
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p12);
    UICorner.Parent = p11;
end;

local function text(p13: userdata, p14: string, p15: string, p16, p17: number, p18: userdata?, p19: boolean?) -- Line: 129
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p18 or FONT;
    TextLabel.Text = p15;
    TextLabel.TextColor3 = p16;
    TextLabel.TextSize = p17;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 6;
    TextLabel.Parent = p13;

    if p19 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function skin(p20: userdata, p21) -- Line: 148
    -- upvalues: u5 (copy), AssetImages (copy)
    p20.BackgroundTransparency = 1;
    p20.ResampleMode = Enum.ResamplerMode.Pixelated;
    p20.ScaleType = Enum.ScaleType.Slice;
    p20.ImageColor3 = p21;

    if u5 then
        p20.Image = u5;
        p20.SliceCenter = Rect.new(2, 2, 14, 11);
        p20.SliceScale = 2;

        return;
    end;

    p20.Image = AssetImages.Get("gui_box_upwhite.png");
    p20.SliceCenter = Rect.new(9, 9, 22, 22);
    p20.SliceScale = 1;
end;

local function track(p22: userdata, p23: string, p24) -- Line: 165
    -- upvalues: u6 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p23;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.ZIndex = 6;

    if u6 then
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u6;
        ImageLabel.ImageColor3 = p24;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.SliceCenter = Rect.new(2, 2, 14, 10);
        ImageLabel.SliceScale = 2;
    else
        ImageLabel.BackgroundColor3 = p24;
        ImageLabel.BackgroundTransparency = 0;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = ImageLabel;
    end;

    ImageLabel.Parent = p22;

    return ImageLabel;
end;

local function paintTrack(p25: userdata, p26, p27: boolean) -- Line: 187
    -- upvalues: u6 (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v28 = u6 and {
        ImageColor3 = p26
    } or {
        BackgroundColor3 = p26
    };

    if p27 and not GuiService.ReducedMotionEnabled then
        TweenService:Create(p25, TweenInfo_new_ret, v28):Play();

        return;
    end;

    if u6 then
        p25.ImageColor3 = p26;

        return;
    end;

    p25.BackgroundColor3 = p26;
end;

local function tintTo(p29: userdata, p30, p31: boolean) -- Line: 198
    -- upvalues: GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy)
    if p31 and not GuiService.ReducedMotionEnabled then
        TweenService:Create(p29, TweenInfo_new_ret, {
            ImageColor3 = p30
        }):Play();

        return;
    end;

    p29.ImageColor3 = p30;
end;

local function icon(p32: userdata, p33: number, p34: number) -- Line: 207
    -- upvalues: u7 (copy)
    if not u7 then
        return nil;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = u7;
    ImageLabel.ImageRectOffset = Vector2.new(p33 % 5 * 16, p33 // 5 * 16);
    ImageLabel.ImageRectSize = Vector2.new(16, 16);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(p34, p34);
    ImageLabel.ZIndex = 8;
    ImageLabel.Parent = p32;

    return ImageLabel;
end;

local function pushButton(p35: userdata, p36: string, p37: string, p38, p39: number) -- Line: 224
    -- upvalues: skin (copy), tintTo (copy), Danger (copy), InventoryChrome (copy), GameConsole (copy), text (copy), Color3_new_ret (copy), FONT_SEMI (copy), u8 (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p36;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.ZIndex = 5;
    skin(ImageButton, p38);
    ImageButton.Parent = p35;
    local u40 = p38;
    local u41 = false;

    local function paint(p42: boolean?) -- Line: 234
        -- upvalues: tintTo (ref), ImageButton (copy), u41 (ref), u40 (ref), Danger (ref), InventoryChrome (ref)
        local v43;

        if u41 and u40 ~= Danger then
            v43 = InventoryChrome.ButtonColors.Hover;
        else
            v43 = u40;
        end;

        tintTo(ImageButton, v43, p42 == true);
    end;

    ImageButton.MouseEnter:Connect(function() -- Line: 237
        -- upvalues: u41 (ref), tintTo (ref), ImageButton (copy), u40 (ref), Danger (ref), InventoryChrome (ref)
        u41 = true;
        local v44;

        if u41 and u40 ~= Danger then
            v44 = InventoryChrome.ButtonColors.Hover;
        else
            v44 = u40;
        end;

        tintTo(ImageButton, v44, true);
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 238
        -- upvalues: u41 (ref), tintTo (ref), ImageButton (copy), u40 (ref), Danger (ref), InventoryChrome (ref)
        u41 = false;
        local v45;

        if u41 and u40 ~= Danger then
            v45 = InventoryChrome.ButtonColors.Hover;
        else
            v45 = u40;
        end;

        tintTo(ImageButton, v45, true);
    end);
    ImageButton.SelectionGained:Connect(function() -- Line: 239
        -- upvalues: u41 (ref), tintTo (ref), ImageButton (copy), u40 (ref), Danger (ref), InventoryChrome (ref)
        u41 = true;
        local v46;

        if u41 and u40 ~= Danger then
            v46 = InventoryChrome.ButtonColors.Hover;
        else
            v46 = u40;
        end;

        tintTo(ImageButton, v46, true);
    end);
    ImageButton.SelectionLost:Connect(function() -- Line: 240
        -- upvalues: u41 (ref), tintTo (ref), ImageButton (copy), u40 (ref), Danger (ref), InventoryChrome (ref)
        u41 = false;
        local v47;

        if u41 and u40 ~= Danger then
            v47 = InventoryChrome.ButtonColors.Hover;
        else
            v47 = u40;
        end;

        tintTo(ImageButton, v47, true);
    end);
    GameConsole.Pressable(ImageButton);
    local v48 = text(ImageButton, "Caption", p37, Color3_new_ret, p39, FONT_SEMI, true);
    v48.TextXAlignment = Enum.TextXAlignment.Center;
    v48.Position = UDim2.fromOffset(6, u8);
    v48.Size = UDim2.new(1, -12, 1, 0);
    v48.ZIndex = 7;

    return ImageButton, v48, function(p49, p50: boolean?) -- Line: 247
        -- upvalues: u40 (ref), tintTo (ref), ImageButton (copy), u41 (ref), Danger (ref), InventoryChrome (ref)
        u40 = p49;
        local v51;

        if u41 and u40 ~= Danger then
            v51 = InventoryChrome.ButtonColors.Hover;
        else
            v51 = u40;
        end;

        tintTo(ImageButton, v51, p50 == true);
    end;
end;

function v1.new(u52: userdata, u53: table) -- Line: 256
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret3 (copy), AssetImages (copy), text (copy), Color3_new_ret (copy), FONT (copy), pushButton (copy), u7 (copy), Secondary3 (copy), icon (copy), u8 (copy), GameAudio (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret5 (copy), FONT_MEDIUM (copy), FONT_BODY (copy), track (copy), Color3_fromRGB_ret7 (copy), skin (copy), Color3_fromRGB_ret9 (copy), paintTrack (copy), Color3_fromRGB_ret6 (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Secondary2 (copy), Primary (copy), Color3_fromRGB_ret8 (copy), ClientSettings (copy), UserInputService (copy), Multiplier (copy), TradeToggle (copy), ReplicatedStorage (copy), Keybinds (copy), VoiceChatService (copy), InventoryChrome (copy), Danger (copy), GraphicsSettings (copy), SkinPalette (copy), Color3_fromRGB_ret10 (copy), TweenInfo_new_ret4 (copy), FONT_SEMI (copy), RoleQuests (copy), tintTo (copy), Color3_fromRGB_ret2 (copy), u2 (copy), Secondary (copy), TweenInfo_new_ret3 (copy), DialogMotion (copy)
    local player = u53.player;
    local u54 = {};
    local u55 = {};
    local u56 = {};
    local Frame = Instance.new("Frame");
    Frame.Name = "Options";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u52;
    local u57 = false;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Visible = false;
    Frame.ZIndex = 4;
    local u58 = GameConsole.Box("ImageLabel", Frame, "Panel", Color3_fromRGB_ret3, 0.3);
    u58.Active = true;
    u58.Visible = false;
    u58.ZIndex = 4;
    local ChatFill = u58:FindFirstChild("ChatFill");

    if ChatFill then
        ChatFill.ZIndex = 4;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Header";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u58;
    Frame2.ZIndex = 5;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Mark";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("phone_menu_icons.png");
    ImageLabel.ImageRectOffset = Vector2.new(32, 0);
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = Frame2;
    local u59 = text(Frame2, "Title", "Options", Color3_new_ret, 22, FONT, true);
    local u60 = pushButton(Frame2, "Close", u7 and "" or "X", Secondary3, 18);
    local v61 = icon(u60, 8, 32);

    if v61 then
        v61.AnchorPoint = Vector2.new(0.5, 0.5);
        v61.Position = UDim2.new(0.5, 0, 0.5, u8);
    end;

    u60.Activated:Connect(function() -- Line: 295
        -- upvalues: GameAudio (ref), u53 (copy)
        GameAudio.Play("Click");
        u53.onClose();
    end);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Tabs";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollBarThickness = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame.Parent = u58;
    local u62 = GameConsole.Box("ImageLabel", u58, "ListWell", Color3_fromRGB_ret4, 0.1);
    u62.ZIndex = 4;
    local ChatFill2 = u62:FindFirstChild("ChatFill");

    if ChatFill2 then
        ChatFill2.ZIndex = 4;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Area";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u62;
    Frame3.Position = UDim2.fromOffset(12, 12);
    Frame3.Size = UDim2.new(1, -27, 1, -27);
    Frame3.ClipsDescendants = true;
    Frame3.ZIndex = 5;
    local u63 = {};

    local function newPage(p64: string) -- Line: 326
        -- upvalues: Color3_fromRGB_ret (ref), Frame3 (copy), u63 (copy)
        local ScrollingFrame2 = Instance.new("ScrollingFrame");
        ScrollingFrame2.Name = "Page_" .. p64;
        ScrollingFrame2.BackgroundTransparency = 1;
        ScrollingFrame2.BorderSizePixel = 0;
        ScrollingFrame2.Size = UDim2.fromScale(1, 1);
        ScrollingFrame2.CanvasSize = UDim2.new();
        ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame2.ScrollBarThickness = 5;
        ScrollingFrame2.ScrollBarImageColor3 = Color3_fromRGB_ret;
        ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
        ScrollingFrame2.Visible = false;
        ScrollingFrame2.ZIndex = 5;
        ScrollingFrame2.Parent = Frame3;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 6);
        UIListLayout.Parent = ScrollingFrame2;
        local v65 = {
            order = 0,
            tab = p64,
            scroll = ScrollingFrame2,
            rows = {}
        };
        u63[p64] = v65;

        return v65;
    end;

    local function newRow(p66: table, p67: string, p68: string, p69: string, p70: number) -- Line: 352
        -- upvalues: Color3_fromRGB_ret5 (ref), Color3_new_ret (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref)
        p66.order = p66.order + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = p67;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
        Frame4.BackgroundTransparency = 0.05;
        Frame4.BorderSizePixel = 0;
        Frame4.LayoutOrder = p66.order;
        Frame4.Size = UDim2.new(1, -6, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        Frame4.ZIndex = 5;
        Frame4.Parent = p66.scroll;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 4);
        UICorner.Parent = Frame4;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 10);
        UIPadding.PaddingBottom = UDim.new(0, 10);
        UIPadding.PaddingLeft = UDim.new(0, 14);
        UIPadding.PaddingRight = UDim.new(0, 12);
        UIPadding.Parent = Frame4;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Words";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = Frame4;
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        Frame5.ZIndex = 6;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 3);
        UIListLayout.Parent = Frame5;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "TitleRow";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Parent = Frame5;
        Frame6.LayoutOrder = 1;
        Frame6.Size = UDim2.new(1, 0, 0, 21);
        Frame6.ZIndex = 6;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Title";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT or FONT;
        TextLabel.Text = p68;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = 16;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = Frame6;
        TextLabel.Size = UDim2.fromScale(1, 1);
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Desc";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT_MEDIUM or FONT;
        TextLabel2.Text = p69;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextSize = 13;
        TextLabel2.TextStrokeTransparency = 1;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel2.ZIndex = 6;
        TextLabel2.Parent = Frame5;
        TextLabel2.LayoutOrder = 2;
        TextLabel2.TextWrapped = true;
        TextLabel2.TextTruncate = Enum.TextTruncate.None;
        TextLabel2.Size = UDim2.fromScale(1, 0);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
        TextLabel2.Visible = p69 ~= "";
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Control";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Parent = Frame4;
        Frame7.AnchorPoint = Vector2.new(1, 0);
        Frame7.Position = UDim2.fromScale(1, 0);
        Frame7.ZIndex = 6;
        local v71 = {
            frame = Frame4,
            title = TextLabel,
            desc = TextLabel2,
            control = Frame7,
            controlW = p70
        };
        table.insert(p66.rows, v71);

        return v71;
    end;

    local function switchRow(p72: table, p73: string, p74: string, p75: string, u76: function, u77: function) -- Line: 401
        -- upvalues: newRow (copy), Color3_new_ret (ref), FONT_BODY (ref), FONT (ref), track (ref), Color3_fromRGB_ret7 (ref), skin (ref), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret (ref), paintTrack (ref), Color3_fromRGB_ret6 (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret2 (ref), GameAudio (ref), u55 (copy)
        local v78 = newRow(p72, p73, p74, p75, 132);
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Switch";
        ImageButton.BackgroundTransparency = 1;
        ImageButton.Image = "";
        ImageButton.AutoButtonColor = false;
        ImageButton.Selectable = true;
        ImageButton.Size = UDim2.fromScale(1, 1);
        ImageButton.ZIndex = 7;
        ImageButton.Parent = v78.control;
        local control = v78.control;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "State";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_BODY or FONT;
        TextLabel.Text = "";
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = 15;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = control;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.AnchorPoint = Vector2.new(0, 0.5);
        TextLabel.Position = UDim2.new(0, 0, 0.5, 0);
        TextLabel.Size = UDim2.new(1, -80, 0, 21);
        local u79 = track(v78.control, "Track", Color3_fromRGB_ret7);
        u79.AnchorPoint = Vector2.new(1, 0.5);
        u79.Position = UDim2.new(1, 0, 0.5, 0);
        u79.Size = UDim2.fromOffset(68, 32);
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Knob";
        ImageLabel2.AnchorPoint = Vector2.new(0, 0.5);
        ImageLabel2.Size = UDim2.fromOffset(30, 34);
        ImageLabel2.ZIndex = 8;
        skin(ImageLabel2, Color3_fromRGB_ret9);
        ImageLabel2.Parent = u79;
        local u80 = nil;

        local function show(p81: boolean) -- Line: 430
            -- upvalues: u80 (ref), TextLabel (copy), Color3_new_ret (ref), Color3_fromRGB_ret (ref), paintTrack (ref), u79 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), GuiService (ref), TweenService (ref), ImageLabel2 (copy), TweenInfo_new_ret2 (ref)
            local v82;

            if u80 == nil then
                v82 = false;
            else
                v82 = u80 ~= p81;
            end;

            u80 = p81;
            TextLabel.Text = p81 and "On" or "Off";
            local v83;

            if p81 then
                v83 = Color3_new_ret;
            else
                v83 = Color3_fromRGB_ret;
            end;

            TextLabel.TextColor3 = v83;
            local v84;

            if p81 then
                v84 = Color3_fromRGB_ret6;
            else
                v84 = Color3_fromRGB_ret7;
            end;

            paintTrack(u79, v84, v82);
            local v85;

            if p81 then
                v85 = UDim2.new(1, -31, 0.5, -1);
            else
                v85 = UDim2.new(0, 1, 0.5, -1);
            end;

            if v82 and not GuiService.ReducedMotionEnabled then
                TweenService:Create(ImageLabel2, TweenInfo_new_ret2, {
                    Position = v85
                }):Play();

                return;
            end;

            ImageLabel2.Position = v85;
        end;

        ImageButton.Activated:Connect(function() -- Line: 443
            -- upvalues: GameAudio (ref), u76 (copy), u77 (copy), show (copy)
            GameAudio.Play("Click");
            local v86 = not u76();
            u77(v86);
            show(v86);
        end);
        table.insert(u55, function() -- Line: 449
            -- upvalues: show (copy), u76 (copy)
            show(u76());
        end);

        return v78;
    end;

    local function choiceRow(p87: table, p88: string, p89: string, p90: string, u91: table, u92: function, u93: function) -- Line: 454
        -- upvalues: newRow (copy), pushButton (ref), Secondary2 (ref), GameAudio (ref), u55 (copy), Primary (ref)
        local v94 = #u91 >= 3 and 86 or 98;
        local v95 = newRow(p87, p88, p89, p90, #u91 * v94 + (#u91 - 1) * 6);
        local v96 = {};
        local u97 = {};

        for i, v in ipairs(u91) do
            local v98, _, v99 = pushButton(v95.control, "Choice_" .. v.label, v.label, Secondary2, 15);
            v98.Position = UDim2.fromOffset((i - 1) * (v94 + 6), 0);
            v98.Size = UDim2.fromOffset(v94, 44);
            v98.Activated:Connect(function() -- Line: 464
                -- upvalues: GameAudio (ref), u93 (copy), v (copy)
                GameAudio.Play("Click");
                u93(v.value);
            end);
            v96[i] = v98;
            u97[i] = v99;
        end;

        local u100 = nil;
        local u101 = true;
        table.insert(u55, function() -- Line: 472
            -- upvalues: u92 (copy), u91 (copy), u97 (copy), Primary (ref), Secondary2 (ref), u101 (ref), u100 (ref)
            local v102 = u92();

            for i, v in ipairs(u91) do
                local v103;

                if v.value == v102 then
                    v103 = Primary;
                else
                    v103 = Secondary2;
                end;

                u97[i](v103, not u101 and u100 ~= v102);
            end;

            u100 = v102;
            u101 = false;
        end);

        return v95, v96;
    end;

    local function sliderRow(p104: table, p105: string, p106: string, p107: string, u108: any, u109: function) -- Line: 485
        -- upvalues: newRow (copy), Color3_new_ret (ref), FONT_BODY (ref), FONT (ref), track (ref), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret6 (ref), skin (ref), Color3_fromRGB_ret9 (ref), ClientSettings (ref), u54 (copy), UserInputService (ref), u57 (ref), u56 (copy), u55 (copy)
        local v110 = newRow(p104, p105, p106, p107, 300);
        local control = v110.control;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Value";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_BODY or FONT;
        TextLabel.Text = "";
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = 15;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = control;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.AnchorPoint = Vector2.new(1, 0.5);
        TextLabel.Position = UDim2.new(1, 0, 0.5, -1);
        TextLabel.Size = UDim2.fromOffset(80, 21);
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Slider";
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = true;
        TextButton.Position = UDim2.fromOffset(0, 0);
        TextButton.Size = UDim2.new(1, -88, 1, 0);
        TextButton.ZIndex = 7;
        TextButton.Parent = v110.control;
        local u111 = track(TextButton, "Bed", Color3_fromRGB_ret8);
        u111.AnchorPoint = Vector2.new(0, 0.5);
        u111.Position = UDim2.new(0, 0, 0.5, 0);
        u111.Size = UDim2.new(1, 0, 0, 16);
        local u112 = track(u111, "Fill", Color3_fromRGB_ret6);
        u112.Size = UDim2.fromScale(0.5, 1);
        u112.ZIndex = 7;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Knob";
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Size = UDim2.fromOffset(26, 30);
        ImageLabel2.ZIndex = 8;
        skin(ImageLabel2, Color3_fromRGB_ret9);
        ImageLabel2.Parent = u111;
        local u113 = ClientSettings.Get(u108);

        local function place(p114: number) -- Line: 518
            -- upvalues: u113 (ref), ImageLabel2 (copy), u112 (copy), TextLabel (copy), u109 (copy)
            u113 = math.clamp(p114, 0, 1);
            ImageLabel2.Position = UDim2.new(u113, 0, 0.5, -1);
            u112.Size = UDim2.new(u113, 0, 1, 0);
            u112.Visible = u113 > 0.01;
            TextLabel.Text = u109(u113);
        end;

        local function apply(p115: number) -- Line: 525
            -- upvalues: place (copy), ClientSettings (ref), u108 (copy), u113 (ref)
            place(p115);
            ClientSettings.Set(u108, u113);
        end;

        local u116 = nil;

        local function move(p117: number) -- Line: 530
            -- upvalues: u111 (copy), place (copy), ClientSettings (ref), u108 (copy), u113 (ref)
            place((p117 - u111.AbsolutePosition.X) / math.max(1, u111.AbsoluteSize.X));
            ClientSettings.Set(u108, u113);
        end;

        TextButton.InputBegan:Connect(function(p118) -- Line: 533
            -- upvalues: u116 (ref), u111 (copy), place (copy), ClientSettings (ref), u108 (copy), u113 (ref)
            local UserInputType = p118.UserInputType;

            if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
                u116 = p118;
                place((p118.Position.X - u111.AbsolutePosition.X) / math.max(1, u111.AbsoluteSize.X));
                ClientSettings.Set(u108, u113);
            end;
        end);
        table.insert(u54, UserInputService.InputChanged:Connect(function(p119) -- Line: 540
            -- upvalues: u116 (ref), u57 (ref), u111 (copy), place (copy), ClientSettings (ref), u108 (copy), u113 (ref)
            if u116 and (p119 == u116 or u116.UserInputType == Enum.UserInputType.MouseButton1 and p119.UserInputType == Enum.UserInputType.MouseMovement) and u57 then
                place((p119.Position.X - u111.AbsolutePosition.X) / math.max(1, u111.AbsoluteSize.X));
                ClientSettings.Set(u108, u113);
            end;
        end));
        table.insert(u54, UserInputService.InputEnded:Connect(function(p120) -- Line: 546
            -- upvalues: u116 (ref)
            if p120 == u116 or p120.UserInputType == Enum.UserInputType.MouseButton1 then
                u116 = nil;
            end;
        end));
        TextButton.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
        TextButton.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;

        u56[TextButton] = function(p121: number) -- Line: 551
            -- upvalues: u113 (ref), place (copy), ClientSettings (ref), u108 (copy)
            place(u113 + p121);
            ClientSettings.Set(u108, u113);
        end;

        table.insert(u55, function() -- Line: 552
            -- upvalues: place (copy), ClientSettings (ref), u108 (copy)
            place((ClientSettings.Get(u108)));
        end);
        place(u113);

        return v110;
    end;

    local function actionRow(p122: table, p123: string, p124: string, p125: string, p126: string, p127, u128: function) -- Line: 558
        -- upvalues: newRow (copy), pushButton (ref), GameAudio (ref)
        local v129 = math.round(#p126 * 15 * 0.62) + 36;
        local math_clamp_ret = math.clamp(v129, 120, 240);
        local v130 = newRow(p122, p123, p124, p125, math_clamp_ret);
        local v131 = pushButton(v130.control, "Action", p126, p127, 15);
        v131.Size = UDim2.fromOffset(math_clamp_ret, 44);
        v131.Activated:Connect(function() -- Line: 564
            -- upvalues: GameAudio (ref), u128 (copy)
            GameAudio.Play("Click");
            u128();
        end);

        return v130, v131;
    end;

    local function noteRow(p132: table, p133: string, p134: string, p135: string) -- Line: 572
        -- upvalues: newRow (copy)
        return newRow(p132, p133, p134, p135, 0);
    end;

    local function percent(p136: number) -- Line: 576
        return math.round(p136 * 100) .. "%";
    end;

    local function flag(u137) -- Line: 579
        -- upvalues: ClientSettings (ref)
        return function() -- Line: 580
            -- upvalues: ClientSettings (ref), u137 (copy)
            return ClientSettings.Get(u137) == true;
        end;
    end;

    local function setFlag(u138) -- Line: 582
        -- upvalues: ClientSettings (ref)
        return function(p139: boolean) -- Line: 583
            -- upvalues: ClientSettings (ref), u138 (copy)
            ClientSettings.Set(u138, p139);
        end;
    end;

    local v140 = newPage("interface");
    actionRow(v140, "ArrangeHud", "Arrange HUD buttons", "Drag Menu, Chat, Friends, Shop and Banners. Pick a button to change its size. Hold the eye to edit again.", "Arrange", Secondary3, u53.onArrangeHud);
    local u141 = "pac";
    local u142 = "pac";
    switchRow(v140, "AutoPetSkills", "Auto pet skills", "In dungeons your active pet casts its Skill and Burst by itself when ready and an enemy is near.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u141 (copy)
        return ClientSettings.Get(u141) == true;
    end, function(p143: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u142 (copy)
        ClientSettings.Set(u142, p143);
    end);
    local u144 = "hh";
    local u145 = "hh";
    switchRow(v140, "HideHud", "Hide the HUD", "Only the backpack, hotbar and touch controls stay. The eye button at the top does the same.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u144 (copy)
        return ClientSettings.Get(u144) == true;
    end, function(p146: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u145 (copy)
        ClientSettings.Set(u145, p146);
    end);
    switchRow(v140, "Shortcuts", "Shortcut buttons", "The Lantern, Events and Pets buttons under your profile.", function() -- Line: 600
        -- upvalues: ClientSettings (ref)
        return ClientSettings.Get("sc") ~= true;
    end, function(p147) -- Line: 600
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("sc", not p147);
    end);
    choiceRow(v140, "BackpackSize", "Backpack size", "How tall the backpack opens when you tap its tab or press its key. You can also drag the tab or tap Half and Full.", { {
            value = "full",
            label = "Full"
        }, {
            value = "half",
            label = "Half"
        } }, function() -- Line: 604
        -- upvalues: ClientSettings (ref)
        return ClientSettings.Get("bh") == true and "half" or "full";
    end, function(p148) -- Line: 605
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("bh", p148 == "half");
    end);
    sliderRow(v140, "DungeonUiSize", "Dungeon UI size", "How big the Dungeon menus and combat HUD are on PC. 100% already grows to fit big screens.", "du", function(p149) -- Line: 608
        -- upvalues: Multiplier (ref)
        local v150 = Multiplier(p149) * 100;

        return math.round(v150) .. "%";
    end);
    local u151 = "ko";
    switchRow(v140, "KeepBackpackOpen", "Keep backpack open", "Leave the backpack open after dropping, trashing, selling or checking an item.", function() -- Line: 611
        -- upvalues: ClientSettings (ref)
        return ClientSettings.Get("ko") ~= false;
    end, function(p152: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u151 (copy)
        ClientSettings.Set(u151, p152);
    end);
    switchRow(v140, "AllowTrades", "Allow trades", "Let other players send you trade requests. You can also type /trade off or /trade on.", function() -- Line: 615
        -- upvalues: TradeToggle (ref), player (copy)
        return not TradeToggle.IsDisabled(player);
    end, function(p153) -- Line: 616
        -- upvalues: ReplicatedStorage (ref)
        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("TradeAction");
        end;

        if Events and Events:IsA("RemoteEvent") then
            Events:FireServer("SetDisabled", not p153);
        end;
    end);
    local v154 = newPage("chat");
    choiceRow(v154, "ChatPosition", "Chat position", "Where the chat box sits on PC (Top, Left, or Right). Its hover move button changes this too.", { {
            value = "",
            label = "Top"
        }, {
            value = "left",
            label = "Left"
        }, {
            value = "right",
            label = "Right"
        } }, function() -- Line: 629
        -- upvalues: ClientSettings (ref)
        return ClientSettings.Get("cp");
    end, function(p155) -- Line: 629
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("cp", p155);
    end);
    sliderRow(v154, "ChatTextSize", "Chat text size", "", "cs", function(p156) -- Line: 630
        return math.round((0.7 + 0.6 * p156) * 100) .. "%";
    end);
    sliderRow(v154, "ChatBackground", "Chat background", "How dark the glass behind the chat is.", "cb", function(p157) -- Line: 631
        return p157 <= 0.05 and "Clear" or (p157 >= 0.95 and "Solid" or math.round(p157 * 100) .. "%");
    end);
    actionRow(v154, "ChatSize", "Chat box size", "Drag the bottom corner grip on the chat box to resize it (or double-click it to reset).", "Reset size", Secondary3, function() -- Line: 635
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("cw", 0);
        ClientSettings.Set("ch", 0);
    end);
    local u158 = "hsb";
    local u159 = "hsb";
    switchRow(v154, "HideSbBanners", "Hide SB banners", "Hides Phoenix and Ember Super-Broadcast pop-up banners on screen. Messages still show in chat.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u158 (copy)
        return ClientSettings.Get(u158) == true;
    end, function(p160: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u159 (copy)
        ClientSettings.Set(u159, p160);
    end);
    local v161 = newPage("sound");
    local u162 = "a";
    local u163 = "a";
    switchRow(v161, "Audio", "Sound", "Every game sound and the music.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u162 (copy)
        return ClientSettings.Get(u162) == true;
    end, function(p164: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u163 (copy)
        ClientSettings.Set(u163, p164);
    end);
    sliderRow(v161, "Music", "Music volume", "", "m", percent);
    sliderRow(v161, "Effects", "Sound effects", "", "s", percent);
    local u165 = "bg";
    local u166 = "bg";
    switchRow(v161, "MuteInBackground", "Mute in background", "Game sounds go quiet while you\'re in another window.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u165 (copy)
        return ClientSettings.Get(u165) == true;
    end, function(p167: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u166 (copy)
        ClientSettings.Set(u166, p167);
    end);
    local u168 = newRow(v161, "VoiceStatus", "Voice chat", "Checking voice chat...", 0);
    local u169 = {};
    local u170 = "vh";
    local u171 = "vh";
    local u172 = "pt";
    local u173 = "pt";
    u169[1], u169[2], u169[3] = switchRow(v161, "HearVoice", "Hear voice chat", "Other players\' voices.", function() -- Line: 580
    -- upvalues: ClientSettings (ref), u170 (copy)
    return ClientSettings.Get(u170) == true;
end, function(p174: boolean) -- Line: 583
    -- upvalues: ClientSettings (ref), u171 (copy)
    ClientSettings.Set(u171, p174);
end), sliderRow(v161, "VoiceVolume", "Voice chat volume", "", "vv", function(p175) -- Line: 655
    return math.round(p175 * 200) .. "%";
end), switchRow(v161, "PushToTalk", "Push to talk", "", function() -- Line: 580
    -- upvalues: ClientSettings (ref), u172 (copy)
    return ClientSettings.Get(u172) == true;
end, function(p176: boolean) -- Line: 583
    -- upvalues: ClientSettings (ref), u173 (copy)
    ClientSettings.Set(u173, p176);
end);
    local u177 = u169[3];
    local u178 = {};
    local u179 = "interface";
    local u180 = {};

    for _, v in ipairs(u169) do
        v.frame.Visible = false;
    end;

    table.insert(u55, function() -- Line: 660
        -- upvalues: Keybinds (ref), u177 (copy), ClientSettings (ref)
        local v181 = Keybinds.Describe("Talk", 1);
        local desc = u177.desc;
        local v182;

        if ClientSettings.Get("pt") == true then
            v182 = "Hold " .. v181 .. " to talk. Your mic stays muted otherwise.";
        else
            v182 = "On: you talk only while holding " .. v181 .. " (change it in Keys).";
        end;

        desc.Text = v182;
        u177.desc.Visible = true;
    end);
    task.spawn(function() -- Line: 667
        -- upvalues: VoiceChatService (ref), player (copy), Frame (copy), u169 (copy), u168 (copy)
        local success, result = pcall(VoiceChatService.IsVoiceEnabledForUserIdAsync, VoiceChatService, player.UserId);

        if not Frame.Parent then
            return;
        end;

        if success then
            success = result == true;
        end;

        for _, v in ipairs(u169) do
            v.frame.Visible = success;
        end;

        u168.frame.Visible = not success;
        u168.desc.Text = "Voice chat isn\'t turned on for your account.";
    end);
    local v183 = newPage("controls");
    local KeyboardEnabled = UserInputService.KeyboardEnabled;
    local TouchEnabled = UserInputService.TouchEnabled;
    local u184 = nil;

    if KeyboardEnabled then
        local u185 = switchRow(v183, "SpacePunch", "Space to punch", "", Keybinds.SpacePunch, Keybinds.SetSpacePunch);
        table.insert(u55, function() -- Line: 685
            -- upvalues: Keybinds (ref), u185 (copy)
            local v186 = Keybinds.SpacePunch();
            local v187 = #Keybinds.Keys("Jump") <= 0 and "Jump has no key." or Keybinds.Describe("Jump", 2) .. " jumps.";
            local desc = u185.desc;
            local v188;

            if v186 then
                v188 = "Growtopia PC style: Space punches the tile in front. " .. v187;
            else
                v188 = #Keybinds.Keys("Punch") == 0 and "Punch has no key yet. Set one in Keys." or "Hold " .. Keybinds.Describe("Punch", 1) .. " to punch the tile in front. " .. v187;
            end;

            desc.Text = v188;
            u185.desc.Visible = true;
        end);
        actionRow(v183, "ChangeKeys", "Keys", "Pick the keys for walking, jumping, punching and more.", "Change keys", Secondary3, function() -- Line: 694
            -- upvalues: u184 (ref)
            u184("keys");
        end);
    end;

    if TouchEnabled then
        sliderRow(v183, "TouchSize", "Touch button size", "One size for every touch button.", "tb", function(p189) -- Line: 698
            return math.round((0.6 + 0.8 * p189) * 100) .. "%";
        end);
        actionRow(v183, "ArrangeTouch", "Arrange touch buttons", "Move the arrows, Jump and Punch where your thumbs like them, and size each one.", "Arrange", Secondary3, function() -- Line: 701
            -- upvalues: u53 (copy)
            u53.onArrangeTouch();
        end);
    end;

    if not (KeyboardEnabled or TouchEnabled) then
        newRow(v183, "Controller", "Controller", "A jumps, X punches, the D-pad walks.", 0);
    end;

    local u190 = nil;
    local u191 = {};
    local u192 = nil;
    local u193 = nil;

    local function refreshKeys() -- Line: 715
        -- upvalues: Keybinds (ref), u191 (copy), u190 (ref), Primary (ref), Secondary2 (ref), InventoryChrome (ref)
        for _, v in ipairs(Keybinds.Actions) do
            local v194 = Keybinds.Keys(v.id);
            local v195 = v;

            for i, v2 in ipairs(u191[v.id] or {}) do
                local v196 = v194[i];
                local v197;

                if u190 == nil or u190.action ~= v195.id then
                    v197 = false;
                else
                    v197 = u190.slot == i;
                end;

                v2.button.Visible = v196 ~= nil and true or i == #v194 + 1;
                v2.caption.Text = v197 and "Press a key" or (not v196 and "+ Add" or Keybinds.KeyName(v196));
                local v198;

                if v197 then
                    v198 = Primary;
                elseif v196 then
                    v198 = Secondary2;
                else
                    v198 = InventoryChrome.ButtonColors.Disabled;
                end;

                v2.setTint(v198, true);
            end;
        end;
    end;

    local function setHint(p199: string) -- Line: 727
        -- upvalues: u192 (ref)
        if u192 then
            u192.desc.Text = p199;
        end;
    end;

    local function finishCapture(p200) -- Line: 730
        -- upvalues: u190 (ref), Keybinds (ref), u192 (ref), refreshKeys (copy)
        local v201 = u190;

        if not v201 then
            return;
        end;

        u190 = nil;
        local v202 = Keybinds.Info(v201.action);
        local v203, v204 = Keybinds.Assign(v201.action, v201.slot, p200);

        if v203 then
            local v205 = v202.name .. ": " .. Keybinds.Describe(v201.action) .. ".";

            if v204 then
                v205 = v204 .. " " .. v205;
            end;

            if u192 then
                u192.desc.Text = v205;
            end;
        else
            local v206 = v204 or "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.";

            if u192 then
                u192.desc.Text = v206;
            end;
        end;

        refreshKeys();
    end;

    if KeyboardEnabled then
        local v207 = newPage("keys");
        u192 = newRow(v207, "Hint", "Change a key", "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.", 0);
        local v208 = false;

        for _, v in ipairs(Keybinds.Actions) do
            if v.group == "Dungeon" and not v208 then
                newRow(v207, "DungeonKeys", "Dungeon", "These keys work only inside a Dungeon run, so they can share keys with the ones above.", 0);
                v208 = true;
            end;

            local v209 = newRow(v207, v.id, v.name, "", Keybinds.MAX_KEYS * 110 - 6);
            v209.desc.Visible = false;
            u191[v.id] = {};
            local u210 = v;

            for i = 1, Keybinds.MAX_KEYS do
                local v211, v212, v213 = pushButton(v209.control, "Key" .. i, "", Secondary2, 14);
                v211.Position = UDim2.fromOffset((i - 1) * 110, 0);
                v211.Size = UDim2.fromOffset(104, 40);
                v211.Activated:Connect(function() -- Line: 762
                    -- upvalues: GameAudio (ref), u190 (ref), u210 (copy), i (copy), u192 (ref), refreshKeys (copy)
                    GameAudio.Play("Click");
                    local v214;

                    if u190 == nil or u190.action ~= u210.id then
                        v214 = false;
                    else
                        v214 = u190.slot == i;
                    end;

                    u190 = not v214 and {
                        action = u210.id,
                        slot = i
                    } or nil;
                    local v215 = v214 and "Tap a key slot, then press the new key. Backspace clears it, Esc cancels." or "Press a key for " .. u210.name .. ". Backspace clears it, Esc cancels.";

                    if u192 then
                        u192.desc.Text = v215;
                    end;

                    refreshKeys();
                end);
                u191[u210.id][i] = {
                    button = v211,
                    caption = v212,
                    setTint = v213
                };
                local v216;

                if u193 then
                    v216 = i;
                else
                    v216 = i;
                    u193 = v211;
                end;
            end;
        end;

        newRow(v207, "Fixed", "Always on", "1-9 pick a hotbar slot, Enter or / opens chat, the mouse punches and builds. Controller: A jumps, X punches, the D-pad walks. In a Dungeon: X attacks, B dashes, Y uses the special, L1 drinks the flask.", 0);
        actionRow(v207, "Reset", "Reset keys", "Puts every key back the way it started.", "Reset to defaults", Danger, function() -- Line: 775
            -- upvalues: u190 (ref), Keybinds (ref), u192 (ref), refreshKeys (copy)
            u190 = nil;
            Keybinds.Reset();

            if u192 then
                u192.desc.Text = "Keys are back to their defaults.";
            end;

            refreshKeys();
        end);
        table.insert(u55, refreshKeys);
    end;

    local v217 = newPage("graphics");
    sliderRow(v217, "Detail", "Graphic detail", "Lower it if the game stutters.", "d", function() -- Line: 788
        -- upvalues: GraphicsSettings (ref)
        return GraphicsSettings.Tier();
    end);
    local u218 = "b";
    local u219 = "b";
    switchRow(v217, "PerformanceBoost", "Performance boost", "Smoother play on slower devices: shorter zoom-out, lighter weather, effects and animation.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u218 (copy)
        return ClientSettings.Get(u218) == true;
    end, function(p220: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u219 (copy)
        ClientSettings.Set(u219, p220);
    end);
    local u221 = "sh";
    local u222 = "sh";
    local u224 = switchRow(v217, "Shaders", "Shaders", "", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u221 (copy)
        return ClientSettings.Get(u221) == true;
    end, function(p223: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u222 (copy)
        ClientSettings.Set(u222, p223);
    end);
    table.insert(u55, function() -- Line: 792
        -- upvalues: u224 (copy), ClientSettings (ref)
        u224.desc.Text = ClientSettings.Get("sh") == true and ClientSettings.Get("b") == true and "Paused while Performance boost is on. Turn that off to see shaders." or "Dynamic lighting, bloom, reflections and soft shadows. Heavy: best on strong PCs.";
        u224.desc.Visible = true;
    end);
    local u225 = "dt";
    local u226 = "dt";
    switchRow(v217, "HidePlayerTitles", "Hide player titles", "Hides everyone\'s overhead titles and animations to reduce lag in crowded worlds.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u225 (copy)
        return ClientSettings.Get(u225) == true;
    end, function(p227: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u226 (copy)
        ClientSettings.Set(u226, p227);
    end);
    choiceRow(v217, "SimplifyCrowds", "Simplify crowds", "In a busy world, players past the nearest few move with simpler animation and no effects, aura or title animation. Auto does it only when many players are on screen.", { {
            value = "auto",
            label = "Auto"
        }, {
            value = "on",
            label = "Always"
        }, {
            value = "off",
            label = "Off"
        } }, function() -- Line: 804
        -- upvalues: GraphicsSettings (ref)
        return GraphicsSettings.CrowdMode();
    end, function(p228) -- Line: 805
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("crd", p228);
    end);
    switchRow(v217, "HideDamageNumbers", "Hide damage numbers", "Hides the floating damage numbers in dungeons. Enemy health bars stay. On by default at Low detail or with Performance boost.", function() -- Line: 808
        -- upvalues: GraphicsSettings (ref)
        return GraphicsSettings.HideDamageNumbers();
    end, function(p229: boolean) -- Line: 809
        -- upvalues: ClientSettings (ref)
        ClientSettings.Set("hdn", p229 and "1" or "0");
    end);
    local u230 = "f";
    local u231 = "f";
    switchRow(v217, "ShowFps", "Show FPS", "Frames per second in the corner of the screen.", function() -- Line: 580
        -- upvalues: ClientSettings (ref), u230 (copy)
        return ClientSettings.Get(u230) == true;
    end, function(p232: boolean) -- Line: 583
        -- upvalues: ClientSettings (ref), u231 (copy)
        ClientSettings.Set(u231, p232);
    end);
    local v233 = newPage("look");
    local u234 = newRow(v233, "Skin", "Skin color", "Tap a color.", 0);
    local frame = u234.frame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Swatches";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = frame;
    Frame4.ZIndex = 6;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.CellSize = UDim2.fromOffset(64, 48);
    UIGridLayout.CellPadding = UDim2.fromOffset(8, 8);
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.Parent = Frame4;
    local u235 = {};
    local u236 = {};

    for i = 1, 64 do
        local v237;

        if SkinPalette[i] then
            table.insert(u235, i);
            v237 = i;
        else
            v237 = i;
        end;
    end;

    for _, v in ipairs(u235) do
        local v238 = SkinPalette[v];
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = "Skin" .. v;
        ImageButton.AutoButtonColor = false;
        ImageButton.Selectable = true;
        ImageButton.LayoutOrder = v;
        ImageButton.ZIndex = 7;
        skin(ImageButton, v238);

        if v == 30 then
            ImageButton.ImageTransparency = 0.2;
        end;

        ImageButton.Parent = Frame4;
        GameConsole.Pressable(ImageButton);
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Picked";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ImageButton;
        Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame5.Position = UDim2.new(0.5, 0, 0.5, u8);
        Frame5.Size = UDim2.fromOffset(14, 14);
        Frame5.Visible = false;
        Frame5.ZIndex = 8;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Shadow";
        Frame6.Position = UDim2.fromOffset(0, 3);
        Frame6.Size = UDim2.fromScale(1, 1);
        Frame6.BackgroundColor3 = Color3_fromRGB_ret10;
        Frame6.BackgroundTransparency = 0.55;
        Frame6.BorderSizePixel = 0;
        Frame6.ZIndex = 8;
        Frame6.Parent = Frame5;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 2);
        UICorner.Parent = Frame6;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Face";
        Frame7.Size = UDim2.fromScale(1, 1);
        Frame7.BackgroundColor3 = Color3_new_ret;
        Frame7.BorderSizePixel = 0;
        Frame7.ZIndex = 9;
        Frame7.Parent = Frame5;
        local UICorner2 = Instance.new("UICorner");
        UICorner2.CornerRadius = UDim.new(0, 2);
        UICorner2.Parent = Frame7;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = Color3_fromRGB_ret10;
        UIStroke.Thickness = 1.5;
        UIStroke.Transparency = 0.2;
        UIStroke.Parent = Frame7;
        u236[v] = Frame5;
        ImageButton.Activated:Connect(function() -- Line: 876
            -- upvalues: GameAudio (ref), u53 (copy), v (copy)
            GameAudio.Play("Click");
            u53.warp:FireServer("Skin", v);
        end);
    end;

    local function activeSkinColor() -- Line: 882
        -- upvalues: player (copy), SkinPalette (ref)
        local Attribute = player:GetAttribute("SkinId");

        return SkinPalette[(typeof(Attribute) ~= "number" or not SkinPalette[Attribute]) and 4 or Attribute] or Color3.fromRGB(238, 198, 162);
    end;

    local function updateSkin() -- Line: 887
        -- upvalues: player (copy), SkinPalette (ref), u236 (copy), Frame (copy), GuiService (ref), GameConsole (ref), TweenInfo_new_ret4 (ref)
        local Attribute = player:GetAttribute("SkinId");
        local v239 = (typeof(Attribute) ~= "number" or not SkinPalette[Attribute]) and 4 or Attribute;

        for i, v in pairs(u236) do
            local Visible = v.Visible;
            v.Visible = i == v239;

            if v.Visible and not (Visible or (not Frame.Visible or GuiService.ReducedMotionEnabled)) then
                GameConsole.ScaleTo(v, 1, TweenInfo_new_ret4, 0.4);
            end;
        end;
    end;

    local AttributeChangedSignal = player:GetAttributeChangedSignal("SkinId");
    table.insert(u54, AttributeChangedSignal:Connect(updateSkin));
    updateSkin();
    local u240 = newRow(v233, "RoleSkin", "Role skin", "Reach Level 10 in a role to unlock its head skin.", 0);
    local frame2 = u240.frame;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "RoleSkins";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = frame2;
    Frame5.ZIndex = 6;
    local UIGridLayout2 = Instance.new("UIGridLayout");
    UIGridLayout2.CellSize = UDim2.fromOffset(96, 62);
    UIGridLayout2.CellPadding = UDim2.fromOffset(8, 8);
    UIGridLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout2.Parent = Frame5;
    local u241 = newRow(v233, "RoleIcon", "Role flag", "Shown beside your name instead of your country flag. Unlocked at Level 10.", 0);
    local frame3 = u241.frame;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "RoleIcons";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = frame3;
    Frame6.ZIndex = 6;
    local UIGridLayout3 = Instance.new("UIGridLayout");
    UIGridLayout3.CellSize = UDim2.fromOffset(96, 62);
    UIGridLayout3.CellPadding = UDim2.fromOffset(8, 8);
    UIGridLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout3.Parent = Frame6;
    local u242 = {};
    local u243 = {};

    local function makeRoleOption(p244: userdata, u245: number, u246: any, u247: string) -- Line: 929
        -- upvalues: skin (ref), Secondary2 (ref), GameConsole (ref), AssetImages (ref), Color3_new_ret (ref), FONT_SEMI (ref), FONT (ref), Color3_fromRGB_ret (ref), RoleQuests (ref), player (copy), GameAudio (ref), u240 (copy), u241 (copy), u53 (copy)
        local ImageButton = Instance.new("ImageButton");
        ImageButton.Name = (u247 == "skin" and "RS_" or "RF_") .. u245;
        ImageButton.AutoButtonColor = false;
        ImageButton.Selectable = true;
        ImageButton.LayoutOrder = u245 + 2;
        ImageButton.ZIndex = 7;
        skin(ImageButton, Secondary2);
        ImageButton.Parent = p244;
        GameConsole.Pressable(ImageButton);
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Preview";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0);
        ImageLabel2.Position = UDim2.new(0.5, 0, 0, 6);
        ImageLabel2.ScaleType = Enum.ScaleType.Fit;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.ZIndex = 8;
        ImageLabel2.Parent = ImageButton;

        if u247 == "skin" then
            ImageLabel2.Image = AssetImages.Get(not u246 and "player_head.png" or u246.skinSheet);
            ImageLabel2.ImageRectOffset = Vector2.zero;
            ImageLabel2.ImageRectSize = Vector2.new(32, 20);
            ImageLabel2.Size = UDim2.fromOffset(38, 24);
        else
            if u246 then
                ImageLabel2.Image = AssetImages.Get(u246.flagImage);
                ImageLabel2.ImageRectSize = Vector2.zero;
            end;

            ImageLabel2.Size = UDim2.fromOffset(26, 26);
        end;

        local v248;

        if u246 then
            v248 = u246.shortName;
        else
            v248 = u247 == "skin" and "Default" or "Country";
        end;

        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Label";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT_SEMI or FONT;
        TextLabel.Text = v248;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextSize = 12;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 6;
        TextLabel.Parent = ImageButton;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel.AnchorPoint = Vector2.new(0, 1);
        TextLabel.Position = UDim2.new(0, 4, 1, -6);
        TextLabel.Size = UDim2.new(1, -8, 0, 18);
        TextLabel.ZIndex = 8;
        local v249;

        if u246 then
            v249 = Instance.new("TextLabel");
            v249.Name = "Lock";
            v249.BackgroundTransparency = 1;
            v249.FontFace = FONT or FONT;
            v249.Text = "Lv 10";
            v249.TextColor3 = Color3_fromRGB_ret;
            v249.TextSize = 10;
            v249.TextStrokeTransparency = 1;
            v249.TextXAlignment = Enum.TextXAlignment.Left;
            v249.TextTruncate = Enum.TextTruncate.AtEnd;
            v249.ZIndex = 6;
            v249.Parent = ImageButton;
            v249.TextXAlignment = Enum.TextXAlignment.Right;
            v249.Position = UDim2.new(1, -40, 0, 4);
            v249.Size = UDim2.fromOffset(36, 12);
            v249.ZIndex = 9;
        else
            v249 = nil;
        end;

        ImageButton.Activated:Connect(function() -- Line: 980
            -- upvalues: RoleQuests (ref), player (ref), u246 (copy), u245 (copy), GameAudio (ref), u247 (copy), u240 (ref), u241 (ref), u53 (ref)
            if not u246 or RoleQuests.ParseMastered(player:GetAttribute("RolesMastered"))[u245] then
                GameAudio.Play("Click");
                u53.warp:FireServer(u247 == "skin" and "RoleSkin" or "RoleIcon", u245);

                return;
            end;

            GameAudio.Play("Click");
            local v250;

            if u247 == "skin" then
                v250 = u240.desc;
            else
                v250 = u241.desc;
            end;

            v250.Text = string.format("Reach Level 10 in %s (/roles) to unlock this %s.", u246.name, u247 == "skin" and "skin" or "flag");
        end);

        return {
            enumId = u245,
            role = u246,
            btn = ImageButton,
            preview = ImageLabel2,
            cap = TextLabel,
            lockLbl = v249
        };
    end;

    local v251 = makeRoleOption(Frame5, -1, nil, "skin");
    table.insert(u242, v251);
    local v252 = makeRoleOption(Frame6, -1, nil, "icon");
    table.insert(u243, v252);

    for _, v in ipairs(RoleQuests.LIST) do
        local v253 = makeRoleOption(Frame5, v.enumId, v, "skin");
        table.insert(u242, v253);
        local v254 = makeRoleOption(Frame6, v.enumId, v, "icon");
        table.insert(u243, v254);
    end;

    local function updateRoleCosmetics() -- Line: 1003
        -- upvalues: RoleQuests (ref), player (copy), SkinPalette (ref), u242 (copy), tintTo (ref), Primary (ref), Secondary3 (ref), InventoryChrome (ref), Frame (copy), u243 (copy), AssetImages (ref)
        local v255 = RoleQuests.ParseMastered(player:GetAttribute("RolesMastered"));
        local Attribute = player:GetAttribute("SkinId");
        local v256 = SkinPalette[(typeof(Attribute) ~= "number" or not SkinPalette[Attribute]) and 4 or Attribute] or Color3.fromRGB(238, 198, 162);
        local Attribute2 = player:GetAttribute("RoleSkin");
        local v257 = (typeof(Attribute2) ~= "number" or not v255[Attribute2]) and -1 or Attribute2;

        for _, v in ipairs(u242) do
            local v258 = v.role == nil and true or v255[v.enumId] == true;
            local v259;

            if v257 == v.enumId then
                v259 = Primary;
            elseif v258 then
                v259 = Secondary3;
            else
                v259 = InventoryChrome.ButtonColors.Disabled;
            end;

            tintTo(v.btn, v259, Frame.Visible);
            v.preview.ImageColor3 = v256;
            v.preview.ImageTransparency = v258 and 0 or 0.45;
            v.cap.TextTransparency = v258 and 0 or 0.35;

            if v.lockLbl then
                v.lockLbl.Visible = not v258;
            end;
        end;

        local Attribute3 = player:GetAttribute("RoleIcon");
        local v260 = (typeof(Attribute3) ~= "number" or not v255[Attribute3]) and -1 or Attribute3;
        local Attribute4 = player:GetAttribute("TopianCountry");

        for _, v in ipairs(u243) do
            local v261 = v.role == nil and true or v255[v.enumId] == true;
            local v262;

            if v260 == v.enumId then
                v262 = Primary;
            elseif v261 then
                v262 = Secondary3;
            else
                v262 = InventoryChrome.ButtonColors.Disabled;
            end;

            tintTo(v.btn, v262, Frame.Visible);

            if not v.role then
                if typeof(Attribute4) == "string" and #Attribute4 == 2 then
                    v.preview.Image = AssetImages.Get(Attribute4:lower() .. ".png");
                    v.preview.ImageRectOffset = Vector2.zero;
                    v.preview.ImageRectSize = Vector2.new(16, 11);
                    v.preview.Visible = true;
                else
                    v.preview.Visible = false;
                end;
            end;

            v.preview.ImageTransparency = v261 and 0 or 0.45;
            v.cap.TextTransparency = v261 and 0 or 0.35;

            if v.lockLbl then
                v.lockLbl.Visible = not v261;
            end;
        end;
    end;

    table.insert(u55, updateRoleCosmetics);
    local AttributeChangedSignal2 = player:GetAttributeChangedSignal("SkinId");
    table.insert(u54, AttributeChangedSignal2:Connect(updateRoleCosmetics));
    local AttributeChangedSignal3 = player:GetAttributeChangedSignal("RoleSkin");
    table.insert(u54, AttributeChangedSignal3:Connect(updateRoleCosmetics));
    local AttributeChangedSignal4 = player:GetAttributeChangedSignal("RoleIcon");
    table.insert(u54, AttributeChangedSignal4:Connect(updateRoleCosmetics));
    local AttributeChangedSignal5 = player:GetAttributeChangedSignal("RolesMastered");
    table.insert(u54, AttributeChangedSignal5:Connect(updateRoleCosmetics));
    local AttributeChangedSignal6 = player:GetAttributeChangedSignal("TopianCountry");
    table.insert(u54, AttributeChangedSignal6:Connect(updateRoleCosmetics));
    updateRoleCosmetics();
    local u263 = newPage("help");

    local function helpRow(u264: any, p265: string) -- Line: 1052
        -- upvalues: newRow (copy), u263 (copy), Color3_fromRGB_ret2 (ref), u55 (copy)
        local u266 = newRow(u263, "Help" .. u263.order + 1, "", p265, 0);
        u266.title.TextColor3 = Color3_fromRGB_ret2;

        if typeof(u264) == "string" then
            u266.title.Text = u264;

            return;
        end;

        table.insert(u55, function() -- Line: 1059
            -- upvalues: u266 (copy), u264 (copy)
            u266.title.Text = u264();
        end);
    end;

    local function firstKey(p267) -- Line: 1062
        -- upvalues: Keybinds (ref)
        return Keybinds.Describe(p267, 1);
    end;

    if KeyboardEnabled then
        helpRow(function() -- Line: 1066
            -- upvalues: Keybinds (ref)
            return Keybinds.Describe("Left", 1) .. " / " .. Keybinds.Describe("Right", 1);
        end, "Walk left and right.");
        helpRow(function() -- Line: 1067
            -- upvalues: Keybinds (ref)
            return Keybinds.Describe("Jump", 2);
        end, "Jump. Hold it to jump higher.");
        helpRow(function() -- Line: 1068
            -- upvalues: firstKey (copy)
            return firstKey("Sit");
        end, "Sit down.");
        local v268 = newRow(u263, "Help" .. u263.order + 1, "", "Punch the tile under the cursor, or place the block you\'re holding.", 0);
        v268.title.TextColor3 = Color3_fromRGB_ret2;
        v268.title.Text = "Click / hold";
        helpRow(function() -- Line: 1070
            -- upvalues: firstKey (copy)
            return firstKey("Punch");
        end, "Punch the tile in front of you. Hold it to keep punching.");
        local v269 = newRow(u263, "Help" .. u263.order + 1, "", "Pick a hotbar slot.", 0);
        v269.title.TextColor3 = Color3_fromRGB_ret2;
        v269.title.Text = "1 - 9";
        helpRow(function() -- Line: 1072
            -- upvalues: firstKey (copy)
            return firstKey("Inventory");
        end, "Open your inventory.");
        helpRow(function() -- Line: 1073
            -- upvalues: firstKey (copy)
            return firstKey("Wrench");
        end, "Swap fist and wrench. Wrench a door, lock or sign to edit it.");
        helpRow(function() -- Line: 1074
            -- upvalues: firstKey (copy)
            return firstKey("Layer");
        end, "With the fist or wrench, switch between the front and back layer.");
        helpRow(function() -- Line: 1075
            -- upvalues: Keybinds (ref)
            return Keybinds.Describe("ZoomIn", 1) .. " / " .. Keybinds.Describe("ZoomOut", 1) .. " / wheel";
        end, "Zoom in and out.");
        helpRow(function() -- Line: 1076
            -- upvalues: firstKey (copy)
            return firstKey("Door");
        end, "Stand in the Main Door to go back to the world selector.");
    else
        local v270 = newRow(u263, "Help" .. u263.order + 1, "", "Walk left and right. Slide your finger between them.", 0);
        v270.title.TextColor3 = Color3_fromRGB_ret2;
        v270.title.Text = "Arrows";
        local v271 = newRow(u263, "Help" .. u263.order + 1, "", "Jump. Hold it to jump higher.", 0);
        v271.title.TextColor3 = Color3_fromRGB_ret2;
        v271.title.Text = "Jump button";
        local v272 = newRow(u263, "Help" .. u263.order + 1, "", "Punch a tile, or place the block you\'re holding.", 0);
        v272.title.TextColor3 = Color3_fromRGB_ret2;
        v272.title.Text = "Tap / hold";
        local v273 = newRow(u263, "Help" .. u263.order + 1, "", "Punch the tile in front of you. Hold it to keep punching.", 0);
        v273.title.TextColor3 = Color3_fromRGB_ret2;
        v273.title.Text = "Punch button";
        local v274 = newRow(u263, "Help" .. u263.order + 1, "", "Zoom in and out.", 0);
        v274.title.TextColor3 = Color3_fromRGB_ret2;
        v274.title.Text = "Pinch";
        local v275 = newRow(u263, "Help" .. u263.order + 1, "", "Walk into the Main Door to go back to the world selector.", 0);
        v275.title.TextColor3 = Color3_fromRGB_ret2;
        v275.title.Text = "Main Door";
    end;

    local v276 = newRow(u263, "Help" .. u263.order + 1, "", "Menu > Spawn takes you back to the Main Door.", 0);
    v276.title.TextColor3 = Color3_fromRGB_ret2;
    v276.title.Text = "Spawn";
    local v277 = newRow(u263, "Help" .. u263.order + 1, "", "Go straight to another world.", 0);
    v277.title.TextColor3 = Color3_fromRGB_ret2;
    v277.title.Text = "/warp name";
    helpRow(KeyboardEnabled and "Enter or /" or "Chat button", "Chat with the world.");
    local v278 = newRow(u263, "Help" .. u263.order + 1, "", "Break blocks to earn Gems, then spend them in the Store.", 0);
    v278.title.TextColor3 = Color3_fromRGB_ret2;
    v278.title.Text = "Gems";
    actionRow(u263, "Commands", "Chat commands", "Every command you can type in chat.", "Show commands", Secondary3, function() -- Line: 1090
        -- upvalues: u53 (copy)
        u53.onCommands();
    end);

    for i, v in ipairs(u2) do
        if u63[v.key] then
            table.insert(u180, v.key);
            local v279, v280, v281 = pushButton(ScrollingFrame, "Tab_" .. v.key, v.label, Secondary, 15);
            v279.LayoutOrder = i;
            v280.TextXAlignment = Enum.TextXAlignment.Left;
            local v282 = icon(v279, v.cell, 32);

            if v282 then
                v282.AnchorPoint = Vector2.new(0, 0.5);
                v282.Position = UDim2.new(0, 8, 0.5, u8);
            end;

            u178[v.key] = {
                button = v279,
                caption = v280,
                icon = v282,
                setTint = v281
            };
            v279.Activated:Connect(function() -- Line: 1107
                -- upvalues: u179 (ref), v (copy), GameAudio (ref), u184 (ref)
                if u179 == v.key then
                    return;
                end;

                GameAudio.Play("Click");
                u184(v.key);
            end);
        end;
    end;

    local function paintTabs(p283: boolean) -- Line: 1114
        -- upvalues: u178 (copy), u179 (ref), Primary (ref), Secondary (ref)
        for i, v in pairs(u178) do
            local v284;

            if i == u179 then
                v284 = Primary;
            else
                v284 = Secondary;
            end;

            v.setTint(v284, p283);
        end;
    end;

    local function fadeIn(u285: userdata) -- Line: 1122
        -- upvalues: Frame3 (copy), TweenService (ref), TweenInfo_new_ret3 (ref)
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "PageFade";
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.BorderSizePixel = 0;
        CanvasGroup.Size = UDim2.fromScale(1, 1);
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.ZIndex = u285.ZIndex;
        CanvasGroup.Parent = Frame3;
        u285.Position = UDim2.fromOffset(10, 0);
        u285.Parent = CanvasGroup;
        TweenService:Create(u285, TweenInfo_new_ret3, {
            Position = UDim2.new()
        }):Play();
        local v286 = TweenService:Create(CanvasGroup, TweenInfo_new_ret3, {
            GroupTransparency = 0
        });
        v286.Completed:Once(function() -- Line: 1135
            -- upvalues: u285 (copy), CanvasGroup (copy), Frame3 (ref)
            if u285.Parent == CanvasGroup then
                u285.Parent = Frame3;
                u285.Position = UDim2.new();
            end;

            CanvasGroup:Destroy();
        end);
        v286:Play();
    end;

    u184 = function(p287: string) -- Line: 1145
        -- upvalues: u63 (copy), u179 (ref), u190 (ref), u192 (ref), refreshKeys (copy), paintTabs (copy), u178 (copy), Frame (copy), GuiService (ref), GameConsole (ref), TweenInfo_new_ret4 (ref), fadeIn (copy), UserInputService (ref)
        local v288 = not u63[p287] and "interface" or p287;
        local v289 = v288 ~= u179;

        if u190 and v288 ~= "keys" then
            u190 = nil;

            if u192 then
                u192.desc.Text = "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.";
            end;

            refreshKeys();
        end;

        u179 = v288;

        for i, v in pairs(u63) do
            v.scroll.Visible = i == v288;
        end;

        paintTabs(v289);
        local v290 = u178[v288];

        if v289 and (Frame.Visible and not GuiService.ReducedMotionEnabled) then
            if v290 and v290.icon then
                GameConsole.ScaleTo(v290.icon, 1, TweenInfo_new_ret4, 0.7);
            end;

            fadeIn(u63[v288].scroll);
        end;

        if UserInputService.GamepadEnabled and (Frame.Visible and v290) then
            GuiService.SelectedObject = v290.button;
        end;
    end;

    local function layout() -- Line: 1165
        -- upvalues: DialogMotion (ref), u58 (copy), u52 (copy), GuiService (ref), Frame2 (copy), ImageLabel (copy), u59 (copy), u60 (copy), u180 (copy), ScrollingFrame (copy), u178 (copy), u8 (ref), u62 (copy), u63 (copy), UIGridLayout (copy), u235 (copy), Frame4 (copy), u234 (copy), UIGridLayout2 (copy), Frame5 (copy), u240 (copy), UIGridLayout3 (copy), Frame6 (copy), u241 (copy)
        if DialogMotion.IsAnimating(u58) then
            return;
        end;

        local AbsoluteSize = u52.AbsoluteSize;

        if AbsoluteSize.X < 80 or AbsoluteSize.Y < 80 then
            return;
        end;

        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v291 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v291);
        local math_max_ret = math.max(0, math_round_ret);
        local v292 = AbsoluteSize.Y - math_max_ret;
        local v293 = AbsoluteSize.X < 920 and true or v292 < 490;
        local v294 = v293 and 6 or 18;
        local math_min_ret = math.min(AbsoluteSize.X - v294 * 2, 1040);
        local math_min_ret2 = math.min(v292 - v294 * 2, 640);
        u58.AnchorPoint = Vector2.new(0.5, 0.5);
        u58.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_round_ret2 = math.round(AbsoluteSize.X / 2);
        local math_max_ret2 = math.max(AbsoluteSize.Y / 2, math_max_ret + v294 + math_min_ret2 / 2);
        u58.Position = UDim2_fromOffset(math_round_ret2, (math.round(math_max_ret2)));
        local v295 = v293 and 4 or 8;
        local v296 = v295 + 8;
        local v297 = v295 + 8;
        local v298 = math_min_ret - 8 - 11 - v295 * 2;
        local v299 = v293 and 46 or 52;
        Frame2.Position = UDim2.fromOffset(v296, v297);
        Frame2.Size = UDim2.fromOffset(v298, v299);
        ImageLabel.Size = UDim2.fromOffset(v299 - 12, v299 - 12);
        ImageLabel.Position = UDim2.fromOffset(0, 4);
        u59.TextSize = v293 and 18 or 24;
        u59.Position = UDim2.fromOffset(v299 - 4, 0);
        u59.Size = UDim2.fromOffset(160, v299 - 4);
        u60.Size = UDim2.fromOffset(v299, v299);
        u60.Position = UDim2.fromOffset(v298 - v299, 0);
        local v300 = v293 and 44 or 50;
        local v301 = v293 and 6 or 10;
        local v302 = v297 + v299 + v301;
        local v303 = math_min_ret2 - 8 - 11 - v295 * 2 - v299 - v301;
        local v304 = #u180;

        if v293 then
            u59.Visible = false;
            local v305 = v299 - 4;
            local v306 = v298 - v299 - v305 - 6;
            local math_floor_ret = math.floor((v306 - (v304 - 1) * 4) / v304);
            local v307 = math_floor_ret < 96;
            local math_max_ret3 = math.max(math_floor_ret, v307 and 48 or 96);
            ScrollingFrame.Position = UDim2.fromOffset(v296 + v305, v297);
            ScrollingFrame.Size = UDim2.fromOffset(v306, v299);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.X;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(v304 * (math_max_ret3 + 4) - 4, 0);

            for i, v in ipairs(u180) do
                local v308 = u178[v];
                v308.button.Position = UDim2.fromOffset((i - 1) * (math_max_ret3 + 4), 1);
                v308.button.Size = UDim2.fromOffset(math_max_ret3, v299 - 2);
                v308.caption.Visible = not (v307 and v308.icon);
                v308.caption.TextSize = 13;
                local v309 = v308.icon and 46 or 6;
                v308.caption.Position = UDim2.fromOffset(v309, u8);
                v308.caption.Size = UDim2.new(1, -(v309 + 6), 1, 0);

                if v308.icon then
                    v308.icon.Size = UDim2.fromOffset(32, 32);
                    local icon2 = v308.icon;
                    local v310;

                    if v307 then
                        v310 = Vector2.new(0.5, 0.5);
                    else
                        v310 = Vector2.new(0, 0.5);
                    end;

                    icon2.AnchorPoint = v310;
                    local icon3 = v308.icon;
                    local v311;

                    if v307 then
                        v311 = UDim2.new(0.5, -1, 0.5, u8);
                    else
                        v311 = UDim2.new(0, 8, 0.5, u8);
                    end;

                    icon3.Position = v311;
                end;
            end;

            u62.Position = UDim2.fromOffset(v296, v302);
            u62.Size = UDim2.fromOffset(v298, v303);
        else
            u59.Visible = true;
            ScrollingFrame.Position = UDim2.fromOffset(v296, v302);
            ScrollingFrame.Size = UDim2.fromOffset(180, v303);
            ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, v304 * (v300 + 6) - 6);

            for i, v in ipairs(u180) do
                local v312 = u178[v];
                v312.button.Position = UDim2.fromOffset(0, (i - 1) * (v300 + 6));
                v312.button.Size = UDim2.fromOffset(180, v300);
                v312.caption.Visible = true;
                v312.caption.TextSize = 15;
                local v313 = v312.icon and 50 or 14;
                v312.caption.Position = UDim2.fromOffset(v313, u8);
                v312.caption.Size = UDim2.new(1, -(v313 + 8), 1, 0);

                if v312.icon then
                    v312.icon.Size = UDim2.fromOffset(32, 32);
                    v312.icon.AnchorPoint = Vector2.new(0, 0.5);
                    v312.icon.Position = UDim2.new(0, 8, 0.5, u8);
                end;
            end;

            u62.Position = UDim2.fromOffset(v296 + 180 + v301, v302);
            u62.Size = UDim2.fromOffset(v298 - 180 - v301, v303);
        end;

        local v314 = u62.Size.X.Offset - 8 - 11 - 8 - 6 - 8;
        local math_floor_ret = math.floor((v314 - 26 - 56) / 8);

        for _, v in pairs(u63) do
            for _, v2 in ipairs(v.rows) do
                local controlW = v2.controlW;
                local math_floor_ret2 = math.floor(v314 * 0.56);
                local math_min_ret3 = math.min(controlW, math_floor_ret2);
                local Words = v2.frame:FindFirstChild("Words");
                Words.Size = UDim2.new(1, -(math_min_ret3 + (math_min_ret3 > 0 and 16 or 0)), 0, 0);
                Words.Position = UDim2.fromOffset(0, math_min_ret3 > 0 and not v2.desc.Visible and 9 or 0);
                v2.control.Size = UDim2.fromOffset(math_min_ret3, 44);
                local Slider = v2.control:FindFirstChild("Slider");

                if Slider then
                    Slider.Size = UDim2.new(1, -88, 1, 0);
                end;
            end;
        end;

        local math_clamp_ret = math.clamp(math_floor_ret, 44, 72);
        UIGridLayout.CellSize = UDim2.fromOffset(math_clamp_ret, math.round(math_clamp_ret * 0.75) + 4);
        local math_floor_ret2 = math.floor((v314 - 26 + 8) / (math_clamp_ret + 8));
        local math_max_ret3 = math.max(1, math_floor_ret2);
        local math_ceil_ret = math.ceil(#u235 / math_max_ret3);
        Frame4.Position = UDim2.fromOffset(0, 49);
        Frame4.Size = UDim2.new(1, 0, 0, math_ceil_ret * (UIGridLayout.CellSize.Y.Offset + 8));
        u234.frame:FindFirstChild("Words").Size = UDim2.new(1, 0, 0, 0);
        local math_floor_ret3 = math.floor((v314 - 26 - 24) / 4);
        local math_clamp_ret2 = math.clamp(math_floor_ret3, 84, 118);
        local math_floor_ret4 = math.floor((v314 - 26 + 8) / (math_clamp_ret2 + 8));
        local v315 = 7 / math.max(1, math_floor_ret4);
        local math_ceil_ret2 = math.ceil(v315);
        UIGridLayout2.CellSize = UDim2.fromOffset(math_clamp_ret2, 62);
        Frame5.Position = UDim2.fromOffset(0, 62);
        Frame5.Size = UDim2.new(1, 0, 0, math_ceil_ret2 * 70);
        u240.frame:FindFirstChild("Words").Size = UDim2.new(1, 0, 0, 0);
        UIGridLayout3.CellSize = UDim2.fromOffset(math_clamp_ret2, 62);
        Frame6.Position = UDim2.fromOffset(0, 62);
        Frame6.Size = UDim2.new(1, 0, 0, math_ceil_ret2 * 70);
        u241.frame:FindFirstChild("Words").Size = UDim2.new(1, 0, 0, 0);
    end;

    local function refreshAll() -- Line: 1299
        -- upvalues: u55 (copy)
        for _, v in ipairs(u55) do
            v();
        end;
    end;

    table.insert(u54, ClientSettings.Changed:Connect(refreshAll));
    table.insert(u54, Keybinds.Changed:Connect(refreshAll));
    local AttributeChangedSignal7 = player:GetAttributeChangedSignal("ClientSettings");
    table.insert(u54, AttributeChangedSignal7:Connect(refreshAll));
    table.insert(u54, UserInputService.InputBegan:Connect(function(p316) -- Line: 1305
        -- upvalues: u57 (ref), GuiService (ref), u56 (copy)
        if not u57 then
            return;
        end;

        local v317 = u56[GuiService.SelectedObject];

        if not v317 then
            return;
        end;

        local KeyCode = p316.KeyCode;

        if KeyCode == Enum.KeyCode.Left or KeyCode == Enum.KeyCode.DPadLeft then
            v317(-0.1);
        end;

        if KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.DPadRight then
            v317(0.1);
        end;
    end));

    for _, v in ipairs(u55) do
        v();
    end;

    u184("interface");
    paintTabs(false);

    return {
        frame = Frame,

        Show = function(p318: string?) -- Line: 1320, Name: Show
            -- upvalues: u57 (ref), Frame (copy), layout (copy), u55 (copy), u184 (ref), u179 (ref), DialogMotion (ref), u58 (copy)
            local v319 = u57;
            u57 = true;
            Frame.Interactable = true;
            Frame.Visible = true;
            layout();

            for _, v in ipairs(u55) do
                v();
            end;

            if p318 then
                u184(p318);
            elseif not v319 then
                u184(u179);
            end;

            if not v319 then
                DialogMotion.Open(u58, {
                    onDone = layout
                });
            end;
        end,

        Hide = function(p320: boolean?) -- Line: 1334, Name: Hide
            -- upvalues: Frame (copy), u57 (ref), u190 (ref), u192 (ref), refreshKeys (copy), DialogMotion (ref), u58 (copy)
            if not (Frame.Visible and (u57 or p320)) then
                return;
            end;

            u57 = false;
            Frame.Interactable = false;

            if u190 then
                u190 = nil;

                if u192 then
                    u192.desc.Text = "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.";
                end;

                refreshKeys();
            end;

            if not p320 then
                DialogMotion.Close(u58, nil, function() -- Line: 1348
                    -- upvalues: u57 (ref), Frame (ref)
                    if not u57 then
                        Frame.Visible = false;
                    end;
                end);

                return;
            end;

            DialogMotion.Stop(u58);
            u58.Visible = false;
            Frame.Visible = false;
        end,

        Layout = function() -- Line: 1353, Name: Layout
            -- upvalues: Frame (copy), layout (copy)
            if Frame.Visible then
                layout();
            end;
        end,

        HandleInput = function(p321: userdata) -- Line: 1356, Name: HandleInput
            -- upvalues: u57 (ref), u190 (ref), u192 (ref), refreshKeys (copy), finishCapture (copy)
            if not (u57 and u190) then
                return false;
            end;

            local KeyCode = p321.KeyCode;

            if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
                u190 = nil;

                if u192 then
                    u192.desc.Text = "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.";
                end;

                refreshKeys();
            elseif p321.UserInputType == Enum.UserInputType.Keyboard then
                if KeyCode == Enum.KeyCode.Backspace or KeyCode == Enum.KeyCode.Delete then
                    KeyCode = nil;
                end;

                finishCapture(KeyCode);
            end;

            return true;
        end,

        CancelCapture = function() -- Line: 1368, Name: CancelCapture
            -- upvalues: u190 (ref), u192 (ref), refreshKeys (copy)
            if u190 then
                u190 = nil;

                if u192 then
                    u192.desc.Text = "Tap a key slot, then press the new key. Backspace clears it, Esc cancels.";
                end;

                refreshKeys();
            end;
        end,

        FirstSelectable = function() -- Line: 1375, Name: FirstSelectable
            -- upvalues: u178 (copy), u179 (ref), u193 (ref)
            local v322 = u178[u179];

            if v322 then
                return v322.button;
            end;

            return u193;
        end,

        Destroy = function() -- Line: 1379, Name: Destroy
            -- upvalues: u54 (copy), Frame (copy)
            for _, v in ipairs(u54) do
                v:Disconnect();
            end;

            Frame:Destroy();
        end
    };
end;

return v1;