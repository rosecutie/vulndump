-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local PlayerPolicy = require(script_Parent.PlayerPolicy);
local WorldNames = require(script_Parent.WorldNames);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(216, 242, 250);
local Color3_fromRGB_ret2 = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret3 = Color3.fromRGB(168, 212, 228);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 106, 138);
local Color3_fromRGB_ret5 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret6 = Color3.fromRGB(8, 30, 40);
local Color3_fromRGB_ret7 = Color3.fromRGB(21, 68, 90);
local Color3_fromRGB_ret8 = Color3.fromRGB(43, 108, 137);
local Color3_fromRGB_ret9 = Color3.fromRGB(232, 246, 252);
local Color3_fromRGB_ret10 = Color3.fromRGB(43, 108, 137);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 180, 168);
local Color3_fromRGB_ret12 = Color3.fromRGB(184, 24, 56);
local Color3_fromRGB_ret13 = Color3.fromRGB(255, 216, 102);
local Color3_fromRGB_ret14 = Color3.fromRGB(6, 22, 32);
local u2 = nil;
local u3 = nil;

local function blank(p4: userdata, p5: string) -- Line: 55
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p4;

    return Frame;
end;

local function label(p6: userdata, p7: string, p8: string, p9, p10: number, p11: boolean?) -- Line: 64
    -- upvalues: FONT_SEMI (copy), FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p7;
    TextLabel.BackgroundTransparency = 1;
    local v12;

    if p11 then
        v12 = FONT_SEMI;
    else
        v12 = FONT;
    end;

    TextLabel.FontFace = v12;
    TextLabel.Text = p8;
    TextLabel.TextColor3 = p9;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = p10;
    TextLabel.Parent = p6;

    if not p11 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function attachFocusRing(p13: userdata, p14: number) -- Line: 80
    -- upvalues: Color3_fromRGB_ret13 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "FocusRing";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p13;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p14;
    Frame.Visible = false;
    local v15 = {
        {
            name = "Top",
            pos = UDim2.fromOffset(0, 0),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Bottom",
            pos = UDim2.new(0, 0, 1, -2),
            size = UDim2.new(1, 0, 0, 2)
        },
        {
            name = "Left",
            pos = UDim2.fromOffset(0, 2),
            size = UDim2.new(0, 2, 1, -4)
        },
        {
            name = "Right",
            pos = UDim2.new(1, -2, 0, 2),
            size = UDim2.new(0, 2, 1, -4)
        }
    };

    for _, v in ipairs(v15) do
        local name = v.name;
        local Frame2 = Instance.new("Frame");
        Frame2.Name = name;
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.BackgroundTransparency = 0;
        Frame2.BackgroundColor3 = Color3_fromRGB_ret13;
        Frame2.Position = v.pos;
        Frame2.Size = v.size;
        Frame2.ZIndex = p14;
    end;

    p13.SelectionGained:Connect(function() -- Line: 101
        -- upvalues: Frame (copy)
        Frame.Visible = true;
    end);
    p13.SelectionLost:Connect(function() -- Line: 104
        -- upvalues: Frame (copy)
        Frame.Visible = false;
    end);
end;

local function cross(p16: userdata) -- Line: 109
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p16;
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.42, 0, 0, 3);
        Frame.Rotation = v;
        Frame.ZIndex = 6;
    end;
end;

local function mailUnreadCount() -- Line: 122
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        return 0;
    end;

    local Attribute = LocalPlayer:GetAttribute("MailUnread");

    return (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or Attribute <= 0)) and 0 or math.floor(Attribute);
end;

local function formatBadgeCount(p17: number) -- Line: 130
    return p17 >= 10 and "9+" or tostring(p17);
end;

local function isInPocketWorld(p18: userdata) -- Line: 134
    -- upvalues: Players (copy), WorldNames (copy)
    if p18:GetAttribute("RiftMode") == true or (p18:GetAttribute("DinerMode") == true or p18:GetAttribute("DungeonMode") == true) then
        return true;
    end;

    local LocalPlayer = Players.LocalPlayer;

    return LocalPlayer and (WorldNames.IsPocket(LocalPlayer:GetAttribute("World")) or WorldNames.IsPocket(WorldNames.Current(LocalPlayer))) and true or false;
end;

local function build(u19: userdata) -- Line: 150
    -- upvalues: Color3_fromRGB_ret14 (copy), GameConsole (copy), Color3_fromRGB_ret4 (copy), ItemAtlas (copy), ItemIcon (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Color3_fromRGB_ret10 (copy), cross (copy), attachFocusRing (copy), Color3_fromRGB_ret (copy), FONT_SEMI (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), ACCENT (copy), Color3_fromRGB_ret2 (copy), AssetImages (copy), Color3_fromRGB_ret12 (copy), Players (copy), DialogMotion (copy), UserInputService (copy), TextService (copy), PlayerPolicy (copy), Color3_fromRGB_ret11 (copy), ReplicatedStorage (copy), GameAudio (copy), GuiService (copy), isInPocketWorld (copy), script_Parent (copy), u3 (ref), u2 (ref)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "RedeemCodeModal";
    ScreenGui.DisplayOrder = 24;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.Enabled = false;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u19;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.BackgroundTransparency = 0.5;
    Frame.BackgroundColor3 = Color3_fromRGB_ret14;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.ClipsDescendants = false;
    local u20 = GameConsole.Box("ImageLabel", Frame, "Card", Color3_fromRGB_ret4, 0);
    u20.AnchorPoint = Vector2.new(0.5, 0.5);
    u20.Position = UDim2.fromScale(0.5, 0.5);
    u20.Active = true;
    u20.SelectionGroup = true;
    u20.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u20.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    u20.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u20.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u20.ZIndex = 2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Icon";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u20;
    Frame2.ZIndex = 4;
    local v21 = ItemAtlas[1898];

    if v21 then
        ItemIcon.Draw(Frame2, v21, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame2:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Redeem a Code";
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = 4;
    TextLabel.Parent = u20;
    InventoryChrome.Shadow(TextLabel);
    local u22 = GameConsole.PixelButton(u20, "Close", Color3_fromRGB_ret10);
    u22.AnchorPoint = Vector2.new(0.5, 0.5);
    u22.Selectable = true;
    u22.SelectionOrder = 40;
    u22.ZIndex = 5;
    cross(u22);
    attachFocusRing(u22, 8);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Subtitle";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI;
    TextLabel2.Text = "Enter an official FireflyTopia promo code to claim Lunarium.";
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = u20;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "PolicyNotice";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u20;
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame3.BorderColor3 = Color3_fromRGB_ret8;
    Frame3.BorderSizePixel = 2;
    Frame3.BorderMode = Enum.BorderMode.Inset;
    Frame3.Visible = false;
    Frame3.ZIndex = 4;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "PolicyText";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT_SEMI;
    TextLabel3.Text = "";
    TextLabel3.TextColor3 = Color3_fromRGB_ret9;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.ZIndex = 5;
    TextLabel3.Parent = Frame3;
    TextLabel3.TextWrapped = true;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Top;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "CodeWell";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u20;
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame4.BorderColor3 = Color3_fromRGB_ret6;
    Frame4.BorderSizePixel = 2;
    Frame4.BorderMode = Enum.BorderMode.Inset;
    Frame4.ZIndex = 4;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "Code";
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT_SEMI;
    TextBox.PlaceholderText = "Type a code...";
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret3;
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_new_ret;
    TextBox.TextStrokeTransparency = 1;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.Selectable = true;
    TextBox.SelectionOrder = 10;
    TextBox.ZIndex = 5;
    TextBox.Parent = Frame4;
    attachFocusRing(TextBox, 8);
    local u23, u24 = GameConsole.PixelButton(u20, "Redeem", ACCENT);
    u23.Selectable = true;
    u23.SelectionOrder = 20;
    u23.ZIndex = 5;
    u24.FontFace = FONT;
    u24.Text = "Redeem";
    local CaptionShadow = u23:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    attachFocusRing(u23, 8);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "StatusWell";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = u20;
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame5.BorderColor3 = Color3_fromRGB_ret6;
    Frame5.BorderSizePixel = 2;
    Frame5.BorderMode = Enum.BorderMode.Inset;
    Frame5.Visible = false;
    Frame5.ZIndex = 4;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "StatusScroll";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret2;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.None;
    ScrollingFrame.ZIndex = 5;
    ScrollingFrame.Parent = Frame5;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Status";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT_SEMI;
    TextLabel4.Text = "";
    TextLabel4.TextColor3 = Color3_fromRGB_ret2;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextStrokeTransparency = 1;
    TextLabel4.ZIndex = 5;
    TextLabel4.Parent = ScrollingFrame;
    TextLabel4.TextWrapped = true;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Top;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "FooterDivider";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = u20;
    Frame6.BackgroundTransparency = 0.35;
    Frame6.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame6.ZIndex = 4;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "FooterHint";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT_SEMI;
    TextLabel5.Text = "Patch gifts and event rewards arrive in Mail.";
    TextLabel5.TextColor3 = Color3_fromRGB_ret;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.ZIndex = 4;
    TextLabel5.Parent = u20;
    TextLabel5.TextWrapped = true;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    local u25, v26 = GameConsole.PixelButton(u20, "OpenMail", Color3_fromRGB_ret10);
    u25.Selectable = true;
    u25.SelectionOrder = 30;
    u25.ZIndex = 5;
    v26.Visible = false;
    local CaptionShadow2 = u25:FindFirstChild("CaptionShadow");

    if CaptionShadow2 then
        CaptionShadow2.Visible = false;
    end;

    attachFocusRing(u25, 8);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Content";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = u25;
    Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame7.Position = UDim2.new(0.5, -1, 0.5, -2);
    Frame7.Size = UDim2.fromScale(0, 1);
    Frame7.AutomaticSize = Enum.AutomaticSize.X;
    Frame7.ZIndex = 6;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = Frame7;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "MailIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("mail_icons.png");
    ImageLabel.ImageRectSize = Vector2.new(32, 32);
    ImageLabel.ImageRectOffset = Vector2.new(0, 0);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromOffset(20, 20);
    ImageLabel.LayoutOrder = 1;
    ImageLabel.ZIndex = 6;
    ImageLabel.Parent = Frame7;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Label";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT;
    TextLabel6.Text = "Open Mail";
    TextLabel6.TextColor3 = Color3_new_ret;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.ZIndex = 6;
    TextLabel6.Parent = Frame7;
    InventoryChrome.Shadow(TextLabel6);
    TextLabel6.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel6.Size = UDim2.fromOffset(0, 22);
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel6.LayoutOrder = 2;
    local LabelShadow = Frame7:FindFirstChild("LabelShadow");

    if LabelShadow then
        LabelShadow:Destroy();
    end;

    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "UnreadBadge";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel2.ImageColor3 = Color3_fromRGB_ret12;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ScaleType = Enum.ScaleType.Slice;
    ImageLabel2.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel2.AnchorPoint = Vector2.new(1, 0);
    ImageLabel2.Position = UDim2.new(1, 4, 0, -6);
    ImageLabel2.Size = UDim2.fromOffset(0, 20);
    ImageLabel2.AutomaticSize = Enum.AutomaticSize.X;
    ImageLabel2.Visible = false;
    ImageLabel2.ZIndex = 7;
    ImageLabel2.Parent = u25;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 5);
    UIPadding.PaddingRight = UDim.new(0, 6);
    UIPadding.Parent = ImageLabel2;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MinSize = Vector2.new(20, 20);
    UISizeConstraint.Parent = ImageLabel2;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Count";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.TextSize = 12;
    TextLabel7.TextColor3 = Color3_new_ret;
    TextLabel7.TextStrokeTransparency = 1;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel7.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel7.Size = UDim2.fromScale(0, 1);
    TextLabel7.Position = UDim2.fromOffset(-1, -1);
    TextLabel7.Text = "";
    TextLabel7.ZIndex = 8;
    TextLabel7.Parent = ImageLabel2;
    local u27 = false;
    local u28 = false;
    local u29 = false;
    local u30 = false;
    local u31 = false;
    local u32 = nil;
    local u33 = 22;
    local u34 = 0;
    local u35 = 0;
    local u36 = 0;

    local function syncRedeemButtonVisual() -- Line: 390
        -- upvalues: u30 (ref), u24 (copy), u23 (copy), InventoryChrome (ref), CaptionShadow (copy), u31 (ref)
        if u30 then
            u24.Text = "...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        elseif u31 then
            u24.Text = "Wait...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        else
            u24.Text = "Redeem";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            u23.Active = true;

            if CaptionShadow then
                CaptionShadow.Visible = false;
            end;
        end;
    end;

    local function refreshMailButton() -- Line: 409
        -- upvalues: Players (ref), TextLabel6 (copy), ImageLabel (copy), ImageLabel2 (copy), TextLabel7 (copy)
        local LocalPlayer = Players.LocalPlayer;
        local v37;

        if LocalPlayer then
            local Attribute = LocalPlayer:GetAttribute("MailUnread");
            v37 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or Attribute <= 0)) and 0 or math.floor(Attribute);
        else
            v37 = 0;
        end;

        TextLabel6.Text = "Open Mail";

        if v37 <= 0 then
            ImageLabel.ImageRectOffset = Vector2.new(0, 0);
            ImageLabel2.Visible = false;
            TextLabel7.Text = "";

            return;
        end;

        local v38 = v37 >= 10 and "9+" or tostring(v37);
        ImageLabel.ImageRectOffset = Vector2.new(32, 0);
        ImageLabel2.Visible = true;
        TextLabel7.Text = v38;
    end;

    local function estimateLines(p39: string, p40: number, p41: number) -- Line: 424
        if p39 == "" or p41 <= 1 then
            return 0;
        end;

        local v42 = p41 / math.max(5, p40 * 0.56);
        local math_floor_ret = math.floor(v42);
        local math_max_ret = math.max(10, math_floor_ret);
        local math_ceil_ret = math.ceil(#p39 / math_max_ret);

        return math.max(1, math_ceil_ret) * math.ceil(p40 * 1.32);
    end;

    local function measure() -- Line: 431
        -- upvalues: DialogMotion (ref), u20 (copy), measure (copy), ScreenGui (copy), Frame3 (copy), u22 (copy), Frame2 (copy), TextLabel (copy), TextLabel2 (copy), u33 (ref), TextLabel3 (copy), u34 (ref), Frame4 (copy), TextBox (copy), u23 (copy), u24 (copy), TextLabel4 (copy), Frame5 (copy), u35 (ref), ScrollingFrame (copy), Frame6 (copy), TextLabel6 (copy), TextLabel5 (copy), u25 (copy), UserInputService (ref), refreshMailButton (copy)
        if DialogMotion.DeferLayout(u20, measure) then
            return;
        end;

        local v43, v44 = DialogMotion.Viewport(ScreenGui);
        local math_max_ret = math.max(220, v43.Y - v44);
        local v45 = math_max_ret < 420 and true or v43.X < 620;
        local v46 = math_max_ret < 380;
        local math_clamp_ret = math.clamp(v43.X - 24, 300, 480);
        local v47;

        if v46 then
            v47 = Frame3.Visible;
        else
            v47 = v46;
        end;

        local v48 = v46 and 10 or (v45 and 14 or 20);
        local v49 = v47 and 6 or (v46 and 10 or (v45 and 14 or 20));
        local v50 = v47 and 5 or (v46 and 6 or 8);
        local v51 = math_clamp_ret - 19 - v48 * 2;
        local v52 = v48 + 8;
        local v53 = v49 + 8;
        local v54 = v45 and 36 or 42;
        local math_max_ret2 = math.max(44, v54);
        u22.Size = UDim2.fromOffset(44, 44);
        u22.Position = UDim2.fromOffset(v52 + v51 - 22, v53 + math.round(math_max_ret2 / 2));
        Frame2.Size = UDim2.fromOffset(v54, v54);
        Frame2.Position = UDim2.fromOffset(v52, v53 + math.round((math_max_ret2 - v54) / 2));
        TextLabel.TextSize = v45 and 18 or 22;
        TextLabel.Position = UDim2.fromOffset(v52 + v54 + 10, v53);
        TextLabel.Size = UDim2.fromOffset(math.max(60, v51 - v54 - 44 - 18), math_max_ret2);
        local v55 = v53 + math_max_ret2 + v50;
        TextLabel2.TextSize = v45 and 13 or 14;
        local math_max_ret3 = math.max(v45 and 20 or 22, u33);
        TextLabel2.Position = UDim2.fromOffset(v52, v55);
        TextLabel2.Size = UDim2.fromOffset(v51, math_max_ret3);
        local v56 = v55 + (math_max_ret3 + v50);

        if Frame3.Visible and TextLabel3.Text ~= "" then
            TextLabel3.TextSize = v45 and 12 or 13;
            local v57 = v47 and 4 or (v46 and 5 or 6);
            local math_max_ret4 = math.max(16, u34);
            local v58 = math_max_ret4 + v57 * 2;
            Frame3.Position = UDim2.fromOffset(v52, v56);
            Frame3.Size = UDim2.fromOffset(v51, v58);
            TextLabel3.Position = UDim2.fromOffset(10, v57);
            TextLabel3.Size = UDim2.fromOffset(math.max(40, v51 - 20), math_max_ret4);
            v56 = v56 + (v58 + v50);
        end;

        local v59 = v45 and 110 or 128;
        local math_max_ret4 = math.max(120, v51 - v59 - 8);
        Frame4.Position = UDim2.fromOffset(v52, v56);
        Frame4.Size = UDim2.fromOffset(math_max_ret4, 44);
        TextBox.Position = UDim2.fromOffset(10, 0);
        TextBox.Size = UDim2.new(1, -20, 1, 0);
        TextBox.TextSize = v45 and 15 or 16;
        u23.Position = UDim2.fromOffset(v52 + v51 - v59, v56);
        u23.Size = UDim2.fromOffset(v59, 44);
        u24.TextSize = v45 and 15 or 16;
        local v60 = v56 + (v50 + 44);
        local v61 = v50 + 2 + 44 + v49 + 11;
        local math_max_ret5 = math.max(240, math_max_ret - 12);

        if TextLabel4.Text == "" then
            Frame5.Visible = false;
            ScrollingFrame.CanvasPosition = Vector2.zero;
        else
            Frame5.Visible = true;
            TextLabel4.TextSize = v45 and 12 or 13;
            local v62 = v47 and 3 or (v46 and 5 or 6);
            local math_max_ret6 = math.max(18, u35);
            local math_min_ret = math.min(math_max_ret6 + v62 * 2, math_max_ret5 - v60 - v50 - v61);
            local math_max_ret7 = math.max(v47 and 24 or 32, math_min_ret);
            local math_max_ret8 = math.max(40, v51 - 20);
            local math_max_ret9 = math.max(16, math_max_ret7 - v62 * 2);
            Frame5.Position = UDim2.fromOffset(v52, v60);
            Frame5.Size = UDim2.fromOffset(v51, math_max_ret7);
            ScrollingFrame.Position = UDim2.fromOffset(10, v62);
            ScrollingFrame.Size = UDim2.fromOffset(math_max_ret8, math_max_ret9);
            local v63 = math_max_ret9 + 2 < math_max_ret6;
            ScrollingFrame.ScrollBarThickness = v63 and 4 or 0;
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, math_max_ret6);
            TextLabel4.Position = UDim2.fromOffset(0, 0);
            local UDim2_fromOffset = UDim2.fromOffset;

            if v63 then
                math_max_ret8 = math.max(40, math_max_ret8 - 8);
            end;

            TextLabel4.Size = UDim2_fromOffset(math_max_ret8, math_max_ret6);
            v60 = v60 + (math_max_ret7 + v50);
        end;

        Frame6.Position = UDim2.fromOffset(v52, v60);
        Frame6.Size = UDim2.fromOffset(v51, 2);
        local v64 = v60 + (v50 + 2);
        TextLabel6.TextSize = v45 and 14 or 15;

        if v45 then
            TextLabel5.Visible = false;
            u25.Position = UDim2.fromOffset(v52, v64);
            u25.Size = UDim2.fromOffset(v51, 44);
        else
            TextLabel5.Visible = true;
            TextLabel5.TextSize = 12;
            TextLabel5.Position = UDim2.fromOffset(v52, v64);
            TextLabel5.Size = UDim2.fromOffset(math.max(80, v51 - 140 - 12), 44);
            u25.Position = UDim2.fromOffset(v52 + v51 - 140, v64);
            u25.Size = UDim2.fromOffset(140, 44);
        end;

        local math_min_ret = math.min(math_max_ret5, v64 + 44 + v49 + 11);
        u20.Size = UDim2.fromOffset(math_clamp_ret, math_min_ret);
        local math_max_ret6 = math.max(v43.Y / 2, v44 + 6 + math_min_ret / 2);

        if UserInputService.OnScreenKeyboardVisible then
            local Y = UserInputService.OnScreenKeyboardSize.Y;

            if Y > 0 then
                local math_min_ret2 = math.min(math_max_ret6, v43.Y - Y - 8 - math_min_ret / 2);
                math_max_ret6 = math.max(v44 + 6 + math_min_ret / 2, math_min_ret2);
            else
                math_max_ret6 = v44 + 10 + math_min_ret / 2;
            end;
        end;

        u20.Position = UDim2.fromOffset(math.round(v43.X / 2), (math.round(math_max_ret6)));
        refreshMailButton();
    end;

    local function measureTextAsync() -- Line: 575
        -- upvalues: u36 (ref), DialogMotion (ref), ScreenGui (copy), TextLabel2 (copy), u33 (ref), Frame3 (copy), TextLabel3 (copy), u34 (ref), TextLabel4 (copy), u35 (ref), measure (copy), TextService (ref), FONT_SEMI (ref), u27 (ref), u28 (ref)
        u36 = u36 + 1;
        local u65 = u36;
        local v66 = DialogMotion.Viewport(ScreenGui);
        local v67 = v66.Y < 420 and true or v66.X < 620;
        local v68 = v66.Y < 380;
        local math_clamp_ret = math.clamp(v66.X - 24, 300, 480);
        local math_max_ret = math.max(120, math_clamp_ret - 19 - (v68 and 10 or (v67 and 14 or 20)) * 2);
        local Text = TextLabel2.Text;
        local u69 = v67 and 13 or 14;
        local v70;

        if Text == "" or math_max_ret <= 1 then
            v70 = 0;
        else
            local v71 = math_max_ret / math.max(5, u69 * 0.56);
            local math_floor_ret = math.floor(v71);
            local math_max_ret2 = math.max(10, math_floor_ret);
            local math_ceil_ret = math.ceil(#Text / math_max_ret2);
            v70 = math.max(1, math_ceil_ret) * math.ceil(u69 * 1.32);
        end;

        u33 = v70;
        local u72 = not Frame3.Visible and "" or TextLabel3.Text;
        local u73 = v67 and 12 or 13;
        local v74;

        if u72 == "" then
            v74 = 0;
        else
            local v75 = math_max_ret - 20;

            if u72 == "" or v75 <= 1 then
                v74 = 0;
            else
                local v76 = v75 / math.max(5, u73 * 0.56);
                local math_floor_ret = math.floor(v76);
                local math_max_ret2 = math.max(10, math_floor_ret);
                local math_ceil_ret = math.ceil(#u72 / math_max_ret2);
                v74 = math.max(1, math_ceil_ret) * math.ceil(u73 * 1.32);
            end;
        end;

        u34 = v74;
        local Text2 = TextLabel4.Text;
        local u77 = v67 and 12 or 13;
        local v78;

        if Text2 == "" then
            v78 = 0;
        else
            local v79 = math_max_ret - 20;

            if Text2 == "" or v79 <= 1 then
                v78 = 0;
            else
                local v80 = v79 / math.max(5, u77 * 0.56);
                local math_floor_ret = math.floor(v80);
                local math_max_ret2 = math.max(10, math_floor_ret);
                local math_ceil_ret = math.ceil(#Text2 / math_max_ret2);
                v78 = math.max(1, math_ceil_ret) * math.ceil(u77 * 1.32);
            end;
        end;

        u35 = v78;
        measure();
        task.spawn(function() -- Line: 599
            -- upvalues: TextService (ref), Text (copy), FONT_SEMI (ref), u69 (copy), math_max_ret (copy), u72 (copy), u73 (copy), Text2 (copy), u77 (copy), u65 (copy), u36 (ref), u27 (ref), u28 (ref), u33 (ref), u34 (ref), u35 (ref), measure (ref)
            local v81 = false;

            local function exactHeight(p82: string, p83: userdata, p84: number, p85: number) -- Line: 601
                -- upvalues: TextService (ref)
                if p82 == "" then
                    return 0;
                end;

                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = p82;
                GetTextBoundsParams.Font = p83;
                GetTextBoundsParams.Size = p84;
                GetTextBoundsParams.Width = math.max(1, p85);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                if success then
                    return math.ceil(result.Y) + 2;
                end;

                return nil;
            end;

            local v86 = Text;
            local v87 = FONT_SEMI;
            local v88 = u69;
            local v89 = math_max_ret;
            local v90;

            if v86 == "" then
                v90 = 0;
            else
                local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                GetTextBoundsParams.Text = v86;
                GetTextBoundsParams.Font = v87;
                GetTextBoundsParams.Size = v88;
                GetTextBoundsParams.Width = math.max(1, v89);
                local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                if success then
                    v90 = math.ceil(result.Y) + 2;
                else
                    v90 = nil;
                end;
            end;

            local v91;

            if u72 == "" then
                v91 = 0;
            else
                local v92 = u72;
                local v93 = FONT_SEMI;
                local v94 = u73;
                local v95 = math_max_ret - 20;

                if v92 == "" then
                    v91 = 0;
                else
                    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                    GetTextBoundsParams.Text = v92;
                    GetTextBoundsParams.Font = v93;
                    GetTextBoundsParams.Size = v94;
                    GetTextBoundsParams.Width = math.max(1, v95);
                    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success then
                        v91 = math.ceil(result.Y) + 2;
                    else
                        v91 = nil;
                    end;
                end;
            end;

            local v96;

            if Text2 == "" then
                v96 = 0;
            else
                local v97 = Text2;
                local v98 = FONT_SEMI;
                local v99 = u77;
                local v100 = math_max_ret - 20;

                if v97 == "" then
                    v96 = 0;
                else
                    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                    GetTextBoundsParams.Text = v97;
                    GetTextBoundsParams.Font = v98;
                    GetTextBoundsParams.Size = v99;
                    GetTextBoundsParams.Width = math.max(1, v100);
                    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success then
                        v96 = math.ceil(result.Y) + 2;
                    else
                        v96 = nil;
                    end;
                end;
            end;

            if u65 ~= u36 or (not u27 or u28) then
                return;
            end;

            if v90 and v90 ~= u33 then
                u33 = v90;
                v81 = true;
            end;

            if v91 and v91 ~= u34 then
                u34 = v91;
                v81 = true;
            end;

            if v96 and v96 ~= u35 then
                u35 = v96;
                v81 = true;
            end;

            if v81 then
                measure();
            end;
        end);
    end;

    local function setStatus(p101: string) -- Line: 633
        -- upvalues: TextLabel4 (copy), ScrollingFrame (copy), measureTextAsync (copy)
        TextLabel4.Text = p101;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        measureTextAsync();
    end;

    local function refreshPolicy() -- Line: 639
        -- upvalues: Players (ref), PlayerPolicy (ref), u31 (ref), Frame3 (copy), TextLabel3 (copy), u30 (ref), u24 (copy), u23 (copy), InventoryChrome (ref), CaptionShadow (copy), u27 (ref), u28 (ref), measureTextAsync (copy)
        local LocalPlayer = Players.LocalPlayer;
        local v102 = PlayerPolicy.IsLoaded(LocalPlayer);
        local v103 = PlayerPolicy.IsPaidRandomRestricted(LocalPlayer);
        u31 = not v102;

        if v102 then
            if v103 then
                Frame3.Visible = true;
                TextLabel3.Text = "Regional policy active: Lunarium codes convert to Gems and Growtokens.";
            else
                Frame3.Visible = false;
                TextLabel3.Text = "";
            end;
        else
            Frame3.Visible = true;
            TextLabel3.Text = PlayerPolicy.REASON_POLICY_LOADING;
        end;

        if u30 then
            u24.Text = "...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        elseif u31 then
            u24.Text = "Wait...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        else
            u24.Text = "Redeem";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            u23.Active = true;

            if CaptionShadow then
                CaptionShadow.Visible = false;
            end;
        end;

        if u27 and not u28 then
            measureTextAsync();
        end;
    end;

    local function submit() -- Line: 662
        -- upvalues: u30 (ref), Players (ref), PlayerPolicy (ref), refreshPolicy (copy), TextLabel4 (copy), Color3_fromRGB_ret11 (ref), ScrollingFrame (copy), measureTextAsync (copy), TextBox (copy), ReplicatedStorage (ref), u24 (copy), u23 (copy), InventoryChrome (ref), CaptionShadow (copy), u31 (ref), Color3_fromRGB_ret2 (ref), Color3_new_ret (ref), GameAudio (ref)
        if u30 then
            return;
        end;

        if not PlayerPolicy.IsLoaded(Players.LocalPlayer) then
            refreshPolicy();
            TextLabel4.TextColor3 = Color3_fromRGB_ret11;
            TextLabel4.Text = PlayerPolicy.REASON_POLICY_LOADING;
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();

            return;
        end;

        local Text = TextBox.Text;

        if not Text:find("%S") then
            TextLabel4.TextColor3 = Color3_fromRGB_ret11;
            TextLabel4.Text = "Type a code first.";
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();

            return;
        end;

        local Events = ReplicatedStorage:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("RedeemCode");
        end;

        if not (Events and Events:IsA("RemoteFunction")) then
            TextLabel4.TextColor3 = Color3_fromRGB_ret11;
            TextLabel4.Text = "Codes aren\'t available right now. Try again in a minute.";
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();

            return;
        end;

        u30 = true;

        if u30 then
            u24.Text = "...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        elseif u31 then
            u24.Text = "Wait...";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
            u23.Active = false;

            if CaptionShadow then
                CaptionShadow.Visible = true;
            end;
        else
            u24.Text = "Redeem";
            u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
            u23.Active = true;

            if CaptionShadow then
                CaptionShadow.Visible = false;
            end;
        end;

        TextLabel4.TextColor3 = Color3_fromRGB_ret2;
        TextLabel4.Text = "Checking your code...";
        ScrollingFrame.CanvasPosition = Vector2.zero;
        measureTextAsync();
        local u104 = false;

        local function finish(p105: boolean, p106: string) -- Line: 689
            -- upvalues: u104 (ref), u30 (ref), u24 (ref), u23 (ref), InventoryChrome (ref), CaptionShadow (ref), u31 (ref), TextLabel4 (ref), Color3_new_ret (ref), Color3_fromRGB_ret11 (ref), ScrollingFrame (ref), measureTextAsync (ref), TextBox (ref), GameAudio (ref)
            if u104 then
                return;
            end;

            u104 = true;
            u30 = false;

            if u30 then
                u24.Text = "...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            elseif u31 then
                u24.Text = "Wait...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            else
                u24.Text = "Redeem";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                u23.Active = true;

                if CaptionShadow then
                    CaptionShadow.Visible = false;
                end;
            end;

            local v107;

            if p105 then
                v107 = Color3_new_ret;
            else
                v107 = Color3_fromRGB_ret11;
            end;

            TextLabel4.TextColor3 = v107;
            TextLabel4.Text = p106;
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();

            if not p105 then
                GameAudio.Play("TradeError");

                return;
            end;

            TextBox.Text = "";
            GameAudio.Play("TradeComplete");
        end;

        task.delay(12, function() -- Line: 703
            -- upvalues: u104 (ref), u30 (ref), u24 (ref), u23 (ref), InventoryChrome (ref), CaptionShadow (ref), u31 (ref), TextLabel4 (ref), Color3_fromRGB_ret11 (ref), ScrollingFrame (ref), measureTextAsync (ref), GameAudio (ref)
            if u104 then
                return;
            end;

            u104 = true;
            u30 = false;

            if u30 then
                u24.Text = "...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            elseif u31 then
                u24.Text = "Wait...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            else
                u24.Text = "Redeem";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                u23.Active = true;

                if CaptionShadow then
                    CaptionShadow.Visible = false;
                end;
            end;

            TextLabel4.TextColor3 = Color3_fromRGB_ret11;
            TextLabel4.Text = "The server didn\'t answer. Check the chat, then try again.";
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();
            GameAudio.Play("TradeError");
        end);
        task.spawn(function() -- Line: 706
            -- upvalues: Events (copy), Text (copy), u104 (ref), u30 (ref), u24 (ref), u23 (ref), InventoryChrome (ref), CaptionShadow (ref), u31 (ref), TextLabel4 (ref), Color3_fromRGB_ret11 (ref), ScrollingFrame (ref), measureTextAsync (ref), GameAudio (ref), Color3_new_ret (ref), TextBox (ref)
            local v108, v109, v110 = pcall(function() -- Line: 707
                -- upvalues: Events (ref), Text (ref)
                return Events:InvokeServer(Text);
            end);

            if not v108 then
                if u104 then
                    return;
                end;

                u104 = true;
                u30 = false;

                if u30 then
                    u24.Text = "...";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    u23.Active = false;

                    if CaptionShadow then
                        CaptionShadow.Visible = true;
                    end;
                elseif u31 then
                    u24.Text = "Wait...";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    u23.Active = false;

                    if CaptionShadow then
                        CaptionShadow.Visible = true;
                    end;
                else
                    u24.Text = "Redeem";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                    u23.Active = true;

                    if CaptionShadow then
                        CaptionShadow.Visible = false;
                    end;
                end;

                TextLabel4.TextColor3 = Color3_fromRGB_ret11;
                TextLabel4.Text = "Something went wrong. Try again in a minute.";
                ScrollingFrame.CanvasPosition = Vector2.zero;
                measureTextAsync();
                GameAudio.Play("TradeError");

                return;
            end;

            if v109 ~= true then
                local v111 = typeof(v110) ~= "string" and "That code can\'t be redeemed right now." or v110;

                if u104 then
                    return;
                end;

                u104 = true;
                u30 = false;

                if u30 then
                    u24.Text = "...";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    u23.Active = false;

                    if CaptionShadow then
                        CaptionShadow.Visible = true;
                    end;
                elseif u31 then
                    u24.Text = "Wait...";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                    u23.Active = false;

                    if CaptionShadow then
                        CaptionShadow.Visible = true;
                    end;
                else
                    u24.Text = "Redeem";
                    u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                    u23.Active = true;

                    if CaptionShadow then
                        CaptionShadow.Visible = false;
                    end;
                end;

                TextLabel4.TextColor3 = Color3_fromRGB_ret11;
                TextLabel4.Text = v111;
                ScrollingFrame.CanvasPosition = Vector2.zero;
                measureTextAsync();
                GameAudio.Play("TradeError");

                return;
            end;

            local v112 = (typeof(v110) ~= "string" or v110 == "") and "Code redeemed! Lunarium added to your Banner wallet." or v110;

            if u104 then
                return;
            end;

            u104 = true;
            u30 = false;

            if u30 then
                u24.Text = "...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            elseif u31 then
                u24.Text = "Wait...";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Disabled;
                u23.Active = false;

                if CaptionShadow then
                    CaptionShadow.Visible = true;
                end;
            else
                u24.Text = "Redeem";
                u23.ImageColor3 = InventoryChrome.ButtonColors.Primary;
                u23.Active = true;

                if CaptionShadow then
                    CaptionShadow.Visible = false;
                end;
            end;

            TextLabel4.TextColor3 = Color3_new_ret;
            TextLabel4.Text = v112;
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();
            TextBox.Text = "";
            GameAudio.Play("TradeComplete");
        end);
    end;

    local function restoreSelection() -- Line: 721
        -- upvalues: u32 (ref), GuiService (ref), ScreenGui (copy)
        local u113 = u32;
        u32 = nil;

        if u113 and (u113.Parent and u113:IsDescendantOf(game)) then
            pcall(function() -- Line: 725
                -- upvalues: GuiService (ref), u113 (copy)
                GuiService.SelectedObject = u113;
            end);

            return;
        end;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            pcall(function() -- Line: 729
                -- upvalues: GuiService (ref)
                GuiService.SelectedObject = nil;
            end);
        end;
    end;

    local function closeModal(p114: boolean?) -- Line: 735
        -- upvalues: u27 (ref), u28 (ref), TextBox (copy), DialogMotion (ref), u20 (copy), ScreenGui (copy), u29 (ref), u19 (copy), restoreSelection (copy), GameAudio (ref), Frame (copy)
        if not (u27 and (not u28 or p114 == true)) then
            return;
        end;

        TextBox:ReleaseFocus();

        if p114 ~= true then
            u28 = true;
            GameAudio.Play("DialogClose");
            DialogMotion.Close(u20, {
                shade = Frame
            }, function() -- Line: 752, Name: done
                -- upvalues: u28 (ref), u27 (ref), ScreenGui (ref), u29 (ref), u19 (ref), restoreSelection (ref)
                if not u28 then
                    return;
                end;

                u28 = false;
                u27 = false;
                ScreenGui.Enabled = false;

                if u29 and u19:GetAttribute("DialogVisible") ~= true then
                    u19:SetAttribute("DialogOpen", nil);
                end;

                u29 = false;
                restoreSelection();
            end);

            return;
        end;

        DialogMotion.Stop(u20);
        u28 = false;
        u27 = false;
        ScreenGui.Enabled = false;

        if u29 and u19:GetAttribute("DialogVisible") ~= true then
            u19:SetAttribute("DialogOpen", nil);
        end;

        u29 = false;
        restoreSelection();
    end;

    local function openMail() -- Line: 766
        -- upvalues: isInPocketWorld (ref), u19 (copy), GameAudio (ref), TextLabel4 (copy), Color3_fromRGB_ret11 (ref), ScrollingFrame (copy), measureTextAsync (copy), script_Parent (ref), u27 (ref), u28 (ref), TextBox (copy), DialogMotion (ref), u20 (copy), ScreenGui (copy), u29 (ref), restoreSelection (copy), Color3_fromRGB_ret2 (ref)
        if isInPocketWorld(u19) then
            GameAudio.Play("TradeError");
            TextLabel4.TextColor3 = Color3_fromRGB_ret11;
            TextLabel4.Text = "Return to a normal world to open Firefly Mail.";
            ScrollingFrame.CanvasPosition = Vector2.zero;
            measureTextAsync();

            return;
        end;

        local v115 = script_Parent:FindFirstChild("FireflyMailPanel") or script_Parent:FindFirstChild("MailboxPanel");

        if v115 and v115:IsA("ModuleScript") then
            local success, result = pcall(require, v115);

            if success and (type(result) == "table" and type(result.Open) == "function") then
                GameAudio.Play("Click");

                if u27 then
                    TextBox:ReleaseFocus();
                    DialogMotion.Stop(u20);
                    u28 = false;
                    u27 = false;
                    ScreenGui.Enabled = false;

                    if u29 and u19:GetAttribute("DialogVisible") ~= true then
                        u19:SetAttribute("DialogOpen", nil);
                    end;

                    u29 = false;
                    restoreSelection();
                end;

                if pcall(result.Open, u19) then
                    return;
                end;
            end;
        end;

        GameAudio.Play("TradeError");
        TextLabel4.TextColor3 = Color3_fromRGB_ret2;
        TextLabel4.Text = "Firefly Mail is not available right now.";
        ScrollingFrame.CanvasPosition = Vector2.zero;
        measureTextAsync();
    end;

    local function openModal() -- Line: 789
        -- upvalues: u27 (ref), u28 (ref), u32 (ref), GuiService (ref), ScreenGui (copy), Frame (copy), TextLabel4 (copy), Frame5 (copy), u35 (ref), u19 (copy), u29 (ref), GameAudio (ref), refreshPolicy (copy), refreshMailButton (copy), DialogMotion (ref), u20 (copy), UserInputService (ref), TextBox (copy)
        if u27 and not u28 then
            return;
        end;

        u32 = GuiService.SelectedObject;
        u27 = true;
        u28 = false;
        ScreenGui.Enabled = true;
        Frame.Visible = true;
        TextLabel4.Text = "";
        Frame5.Visible = false;
        u35 = 0;

        if u19:GetAttribute("DialogOpen") ~= true then
            u29 = true;
            u19:SetAttribute("DialogOpen", true);
        end;

        GameAudio.Play("DialogOpen");
        refreshPolicy();
        refreshMailButton();
        DialogMotion.Open(u20, {
            shadeAlpha = 0.5,
            shade = Frame
        });

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            pcall(function() -- Line: 811
                -- upvalues: GuiService (ref), TextBox (ref)
                GuiService.SelectedObject = TextBox;
            end);
        end;
    end;

    local u116 = {};

    local function track(p117: userdata) -- Line: 818
        -- upvalues: u116 (copy)
        table.insert(u116, p117);
    end;

    local v118 = u23.Activated:Connect(submit);
    table.insert(u116, v118);
    local v119 = u25.Activated:Connect(openMail);
    table.insert(u116, v119);
    local v120 = u22.Activated:Connect(function() -- Line: 824
        -- upvalues: u27 (ref), u28 (ref), TextBox (copy), GameAudio (ref), ScreenGui (copy), u29 (ref), u19 (copy), restoreSelection (copy), DialogMotion (ref), u20 (copy), Frame (copy)
        if u27 then
            if u28 then
                return;
            end;

            TextBox:ReleaseFocus();
            u28 = true;
            GameAudio.Play("DialogClose");
            DialogMotion.Close(u20, {
                shade = Frame
            }, function() -- Line: 752, Name: done
                -- upvalues: u28 (ref), u27 (ref), ScreenGui (ref), u29 (ref), u19 (ref), restoreSelection (ref)
                if not u28 then
                    return;
                end;

                u28 = false;
                u27 = false;
                ScreenGui.Enabled = false;

                if u29 and u19:GetAttribute("DialogVisible") ~= true then
                    u19:SetAttribute("DialogOpen", nil);
                end;

                u29 = false;
                restoreSelection();
            end);
        end;
    end);
    table.insert(u116, v120);
    local v121 = TextBox.Focused:Connect(function() -- Line: 826
        -- upvalues: u27 (ref), u28 (ref), measure (copy)
        if u27 and not u28 then
            measure();
        end;
    end);
    table.insert(u116, v121);
    local v123 = TextBox.FocusLost:Connect(function(p122) -- Line: 829
        -- upvalues: submit (copy), u27 (ref), u28 (ref), measure (copy)
        if p122 then
            submit();

            return;
        end;

        if u27 and not u28 then
            measure();
        end;
    end);
    table.insert(u116, v123);
    local v125 = Frame.InputBegan:Connect(function(p124) -- Line: 837
        -- upvalues: u20 (copy), u27 (ref), u28 (ref), TextBox (copy), GameAudio (ref), ScreenGui (copy), u29 (ref), u19 (copy), restoreSelection (copy), DialogMotion (ref), Frame (copy)
        local UserInputType = p124.UserInputType;

        if UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p124.Position.X, p124.Position.Y);
        local AbsolutePosition = u20.AbsolutePosition;
        local AbsoluteSize = u20.AbsoluteSize;

        if (Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize.Y))) and u27 then
            if u28 then
                return;
            end;

            TextBox:ReleaseFocus();
            u28 = true;
            GameAudio.Play("DialogClose");
            DialogMotion.Close(u20, {
                shade = Frame
            }, function() -- Line: 752, Name: done
                -- upvalues: u28 (ref), u27 (ref), ScreenGui (ref), u29 (ref), u19 (ref), restoreSelection (ref)
                if not u28 then
                    return;
                end;

                u28 = false;
                u27 = false;
                ScreenGui.Enabled = false;

                if u29 and u19:GetAttribute("DialogVisible") ~= true then
                    u19:SetAttribute("DialogOpen", nil);
                end;

                u29 = false;
                restoreSelection();
            end);
        end;
    end);
    table.insert(u116, v125);
    local v128 = UserInputService.InputBegan:Connect(function(p126, p127) -- Line: 847
        -- upvalues: u27 (ref), UserInputService (ref), u28 (ref), TextBox (copy), GameAudio (ref), ScreenGui (copy), u29 (ref), u19 (copy), restoreSelection (copy), DialogMotion (ref), u20 (copy), Frame (copy)
        if not u27 then
            return;
        end;

        if p126.KeyCode == Enum.KeyCode.Escape or p126.KeyCode == Enum.KeyCode.ButtonB then
            if p127 and UserInputService:GetFocusedTextBox() then
                return;
            end;

            if u27 then
                if u28 then
                    return;
                end;

                TextBox:ReleaseFocus();
                u28 = true;
                GameAudio.Play("DialogClose");
                DialogMotion.Close(u20, {
                    shade = Frame
                }, function() -- Line: 752, Name: done
                    -- upvalues: u28 (ref), u27 (ref), ScreenGui (ref), u29 (ref), u19 (ref), restoreSelection (ref)
                    if not u28 then
                        return;
                    end;

                    u28 = false;
                    u27 = false;
                    ScreenGui.Enabled = false;

                    if u29 and u19:GetAttribute("DialogVisible") ~= true then
                        u19:SetAttribute("DialogOpen", nil);
                    end;

                    u29 = false;
                    restoreSelection();
                end);
            end;
        end;
    end);
    table.insert(u116, v128);
    local v129 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(function() -- Line: 855
        -- upvalues: u27 (ref), u28 (ref), measure (copy)
        if u27 and not u28 then
            measure();
        end;
    end);
    table.insert(u116, v129);
    local v130 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"):Connect(function() -- Line: 858
        -- upvalues: u27 (ref), u28 (ref), measure (copy)
        if u27 and not u28 then
            measure();
        end;
    end);
    table.insert(u116, v130);
    local v131 = ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 861
        -- upvalues: u27 (ref), u28 (ref), measureTextAsync (copy)
        if u27 and not u28 then
            measureTextAsync();
        end;
    end);
    table.insert(u116, v131);
    local v132 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(function() -- Line: 864
        -- upvalues: u27 (ref), u28 (ref), measure (copy)
        if u27 and not u28 then
            measure();
        end;
    end);
    table.insert(u116, v132);
    local v133 = u19:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 869
        -- upvalues: u27 (ref), u19 (copy), u28 (ref), TextBox (copy), DialogMotion (ref), u20 (copy), ScreenGui (copy), u29 (ref), restoreSelection (copy)
        if u27 and (u19:GetAttribute("WorldMenuOpen") == true and u27) then
            TextBox:ReleaseFocus();
            DialogMotion.Stop(u20);
            u28 = false;
            u27 = false;
            ScreenGui.Enabled = false;

            if u29 and u19:GetAttribute("DialogVisible") ~= true then
                u19:SetAttribute("DialogOpen", nil);
            end;

            u29 = false;
            restoreSelection();
        end;
    end);
    table.insert(u116, v133);
    local v134 = u19:GetAttributeChangedSignal("PetBattleCamera"):Connect(function() -- Line: 874
        -- upvalues: u27 (ref), u19 (copy), u28 (ref), TextBox (copy), DialogMotion (ref), u20 (copy), ScreenGui (copy), u29 (ref), restoreSelection (copy)
        if u27 and (u19:GetAttribute("PetBattleCamera") == true and u27) then
            TextBox:ReleaseFocus();
            DialogMotion.Stop(u20);
            u28 = false;
            u27 = false;
            ScreenGui.Enabled = false;

            if u29 and u19:GetAttribute("DialogVisible") ~= true then
                u19:SetAttribute("DialogOpen", nil);
            end;

            u29 = false;
            restoreSelection();
        end;
    end);
    table.insert(u116, v134);
    local v135 = u19:GetAttributeChangedSignal("DialogVisible"):Connect(function() -- Line: 879
        -- upvalues: u27 (ref), u19 (copy), u28 (ref), TextBox (copy), DialogMotion (ref), u20 (copy), ScreenGui (copy), u29 (ref), restoreSelection (copy)
        if u27 and (u19:GetAttribute("DialogVisible") == true and u27) then
            TextBox:ReleaseFocus();
            DialogMotion.Stop(u20);
            u28 = false;
            u27 = false;
            ScreenGui.Enabled = false;

            if u29 and u19:GetAttribute("DialogVisible") ~= true then
                u19:SetAttribute("DialogOpen", nil);
            end;

            u29 = false;
            restoreSelection();
        end;
    end);
    table.insert(u116, v135);
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        local v136 = LocalPlayer:GetAttributeChangedSignal("PolicyLoaded"):Connect(refreshPolicy);
        table.insert(u116, v136);
        local v137 = LocalPlayer:GetAttributeChangedSignal("PaidRandomRestricted"):Connect(refreshPolicy);
        table.insert(u116, v137);
        local v138 = LocalPlayer:GetAttributeChangedSignal("MailUnread"):Connect(refreshMailButton);
        table.insert(u116, v138);
    end;

    refreshPolicy();
    refreshMailButton();
    ScreenGui.Destroying:Once(function() -- Line: 894
        -- upvalues: u116 (copy), u29 (ref), u19 (copy), u27 (ref), u28 (ref), u3 (ref), u2 (ref)
        for _, v in ipairs(u116) do
            v:Disconnect();
        end;

        table.clear(u116);

        if u29 and (u19.Parent ~= nil and u19:GetAttribute("DialogVisible") ~= true) then
            pcall(function() -- Line: 900
                -- upvalues: u19 (ref)
                u19:SetAttribute("DialogOpen", nil);
            end);
        end;

        u29 = false;
        u27 = false;
        u28 = false;

        if u3 == u19 then
            u2 = nil;
            u3 = nil;
        end;
    end);

    return {
        Open = openModal,

        Close = function() -- Line: 915, Name: Close
            -- upvalues: u27 (ref), u28 (ref), TextBox (copy), GameAudio (ref), ScreenGui (copy), u29 (ref), u19 (copy), restoreSelection (copy), DialogMotion (ref), u20 (copy), Frame (copy)
            if u27 then
                if u28 then
                    return;
                end;

                TextBox:ReleaseFocus();
                u28 = true;
                GameAudio.Play("DialogClose");
                DialogMotion.Close(u20, {
                    shade = Frame
                }, function() -- Line: 752, Name: done
                    -- upvalues: u28 (ref), u27 (ref), ScreenGui (ref), u29 (ref), u19 (ref), restoreSelection (ref)
                    if not u28 then
                        return;
                    end;

                    u28 = false;
                    u27 = false;
                    ScreenGui.Enabled = false;

                    if u29 and u19:GetAttribute("DialogVisible") ~= true then
                        u19:SetAttribute("DialogOpen", nil);
                    end;

                    u29 = false;
                    restoreSelection();
                end);
            end;
        end
    };
end;

function v1.Open(p139: userdata) -- Line: 919
    -- upvalues: u2 (ref), u3 (ref), build (copy)
    if not u2 or u3 ~= p139 then
        u2 = build(p139);
        u3 = p139;
    end;

    if u2 then
        u2.Open();
    end;
end;

function v1.Close() -- Line: 927
    -- upvalues: u2 (ref)
    if u2 then
        u2.Close();
    end;
end;

return v1;