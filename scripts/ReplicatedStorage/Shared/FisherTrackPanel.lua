-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GrowtopiaText = require(script_Parent.GrowtopiaText);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local FisherLevels = require(script_Parent.FisherLevels);
local FisherSkillsPanel = require(script_Parent.FisherSkillsPanel);
local FisherDropsPanel = require(script_Parent.FisherDropsPanel);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(176, 210, 224);
local Color3_fromRGB_ret2 = Color3.fromRGB(44, 98, 122);
local Color3_fromRGB_ret3 = Color3.fromRGB(96, 158, 186);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret6 = Color3.fromRGB(42, 124, 156);
local Color3_fromRGB_ret7 = Color3.fromRGB(56, 146, 178);
local Color3_fromRGB_ret8 = Color3.fromRGB(92, 78, 40);
local Color3_fromRGB_ret9 = Color3.fromRGB(18, 66, 88);
local Color3_fromRGB_ret10 = Color3.fromRGB(50, 138, 170);
local Color3_fromRGB_ret11 = Color3.fromRGB(96, 120, 132);
local ACCENT = GameConsole.ACCENT;
local Color3_fromRGB_ret12 = Color3.fromRGB(19, 38, 12);

local function grouped(p2: number) -- Line: 63
    return string.format("%d", (math.floor(p2))):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function blank(p3: userdata, p4: string) -- Line: 68
    local Frame = Instance.new("Frame");
    Frame.Name = p4;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p3;

    return Frame;
end;

local function text(p5: userdata, p6: string, p7: string, p8: number, p9, p10: boolean?) -- Line: 77
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p7;
    TextLabel.TextSize = p8;
    TextLabel.TextColor3 = p9;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p5;

    if p10 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function shrinkToFit(p11: userdata, p12: number) -- Line: 97
    p11.TextScaled = true;
    local v13 = p11.Parent and p11.Parent:FindFirstChild(p11.Name .. "Shadow");

    if v13 and p11.TextWrapped then
        v13:Destroy();
        v13 = nil;
    end;

    for _, v in ipairs({ p11, v13 }) do
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MaxTextSize = p12;
        UITextSizeConstraint.Parent = v;
    end;
end;

local function slotCount(p14: number, p15: number) -- Line: 112
    -- upvalues: grouped (copy)
    if p15 >= 34 or p14 < 1000 then
        return grouped(p14);
    end;

    local v16 = p14 / 1000;
    local v17;

    if v16 == math.floor(v16) then
        v17 = string.format("%d", v16);
    else
        v17 = string.format("%.1f", v16);
    end;

    return v17 .. "k";
end;

local function itemSlot(p18: userdata, p19: number, p20: number, p21: number, p22: number) -- Line: 121
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret10 (copy), ItemAtlas (copy), ItemIcon (copy), slotCount (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), shrinkToFit (copy)
    local v23 = GameConsole.Box("ImageLabel", p18, "Item" .. p19, Color3_fromRGB_ret10, 0);
    v23.Size = UDim2.fromOffset(p21, p21);
    v23.ZIndex = 3;

    for _, child in ipairs(v23:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 3;
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = v23;
    local math_round_ret = math.round(p21 * 0.18);
    Frame.Position = UDim2.fromOffset(math_round_ret - 1, math_round_ret - 2);
    Frame.Size = UDim2.fromOffset(p21 - math_round_ret * 2, p21 - math_round_ret * 2);
    Frame.ZIndex = 4;
    local v24 = ItemAtlas[p19];

    if v24 then
        ItemIcon.Draw(Frame, v24, UDim2.fromScale(1, 1));
    end;

    for _, child in ipairs(Frame:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 4;
        end;
    end;

    if p20 > 1 then
        local v25 = slotCount(p20, p21);
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "Count";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = FONT;
        TextLabel.Text = v25;
        TextLabel.TextSize = p22;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = v23;
        InventoryChrome.Shadow(TextLabel);
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel.TextYAlignment = Enum.TextYAlignment.Bottom;
        TextLabel.AnchorPoint = Vector2.new(1, 1);
        TextLabel.Position = UDim2.new(1, -3, 1, -3);
        TextLabel.Size = UDim2.fromOffset(math.max(p21 - 8, p21 * 2), p21 - 8);
        TextLabel.ZIndex = 5;
        shrinkToFit(TextLabel, p22);
    end;

    return v23;
end;

function v1.mount(p26: userdata, u27: userdata, u28: table) -- Line: 156
    -- upvalues: FisherSkillsPanel (copy), FisherDropsPanel (copy), AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret12 (copy), FONT (copy), GameConsole (copy), Color3_fromRGB_ret9 (copy), Color3_new_ret (copy), InventoryChrome (copy), Color3_fromRGB_ret5 (copy), shrinkToFit (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret (copy), itemSlot (copy), ItemAtlas (copy), GrowtopiaText (copy), grouped (copy), FisherLevels (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), script_Parent (copy), GameAudio (copy), ReplicatedStorage (copy)
    local u29 = nil;

    local function send(p30: string, p31: any) -- Line: 158
        -- upvalues: u29 (ref)
        if u29 then
            u29:FireServer(p30, p31);
        end;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Rewards";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p26;
    Frame.Size = UDim2.fromScale(1, 1);
    local v32 = u28.overlay or p26;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "FishingSkillsOverlay";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = v32;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Visible = false;
    Frame2.ZIndex = 22;
    local u33 = false;
    local u34 = FisherSkillsPanel.mount(Frame2, send, {
        onBack = function() -- Line: 173, Name: onBack
            -- upvalues: u28 (copy), u33 (ref), Frame2 (copy), Frame (copy)
            if u28.closeOverlay then
                u28.closeOverlay();

                return;
            end;

            u33 = false;
            Frame2.Visible = false;
            Frame.Visible = true;
        end,

        onClose = u28.close
    });
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "FishingDropsOverlay";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = v32;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Visible = false;
    Frame3.ZIndex = 22;
    local u35 = false;
    local u36 = FisherDropsPanel.mount(Frame3, send, {
        onBack = function() -- Line: 192, Name: onBack
            -- upvalues: u28 (copy), u35 (ref), Frame3 (copy), Frame (copy)
            if u28.closeOverlay then
                u28.closeOverlay();

                return;
            end;

            u35 = false;
            Frame3.Visible = false;
            Frame.Visible = true;
        end,

        onClose = u28.close
    });
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Header";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame;
    Frame4.LayoutOrder = -1;
    local u37 = 0;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Progress";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame4;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Level";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame5;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "Lv 1";
    TextLabel.TextSize = 16;
    TextLabel.TextColor3 = Color3_fromRGB_ret12;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = ImageLabel;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = 4;
    local u38 = GameConsole.Box("ImageLabel", Frame5, "Meter", Color3_fromRGB_ret9, 0);
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Done";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = u38;
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = ACCENT;
    Frame6.ZIndex = 2;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Text";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 14;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel2.ZIndex = 3;
    TextLabel2.Parent = u38;
    InventoryChrome.Shadow(TextLabel2);
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.ZIndex = 4;
    local u39, v40 = GameConsole.PixelButton(Frame4, "OpenFishStore", Color3_fromRGB_ret5);
    u39.Selectable = true;
    u39.ZIndex = 4;
    v40.Text = "Fish Store";
    v40.Size = UDim2.new(1, -12, 1, -6);
    v40.Position = UDim2.fromOffset(6, 1);
    local CaptionShadow = u39:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    shrinkToFit(v40, 16);
    local u41, u42 = GameConsole.PixelButton(Frame4, "OpenDrops", Color3_fromRGB_ret2);
    u41.Selectable = true;
    u41.ZIndex = 4;
    u42.Text = "Drop Pool";
    u42.TextScaled = true;
    u42.Size = UDim2.new(1, -12, 1, -6);
    u42.Position = UDim2.fromOffset(6, 1);
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 15;
    UITextSizeConstraint.MinTextSize = 10;
    UITextSizeConstraint.Parent = u42;
    local CaptionShadow2 = u41:FindFirstChild("CaptionShadow");

    if CaptionShadow2 then
        CaptionShadow2.Visible = false;
    end;

    local u43, u44 = GameConsole.PixelButton(Frame4, "OpenSkills", Color3_fromRGB_ret3);
    u43.Selectable = true;
    u43.ZIndex = 4;
    u44.Text = "Skills";
    u44.TextScaled = true;
    u44.Size = UDim2.new(1, -12, 1, -6);
    u44.Position = UDim2.fromOffset(6, 1);
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = 15;
    UITextSizeConstraint2.MinTextSize = 10;
    UITextSizeConstraint2.Parent = u44;
    local CaptionShadow3 = u43:FindFirstChild("CaptionShadow");

    if CaptionShadow3 then
        CaptionShadow3.Visible = false;
    end;

    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Stats";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = FONT;
    TextLabel3.Text = "";
    TextLabel3.TextSize = 13;
    TextLabel3.TextColor3 = Color3_fromRGB_ret4;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel3.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel3.ZIndex = 3;
    TextLabel3.Parent = Frame4;
    InventoryChrome.Shadow(TextLabel3);
    TextLabel3.TextWrapped = true;
    TextLabel3.TextTruncate = Enum.TextTruncate.None;
    local u45 = GameConsole.Box("ImageLabel", Frame4, "Rod", Color3_fromRGB_ret6, 0);
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Slot";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Parent = u45;
    Frame7.ZIndex = 3;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Name";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.FontFace = FONT;
    TextLabel4.Text = "";
    TextLabel4.TextSize = 16;
    TextLabel4.TextColor3 = Color3_fromRGB_ret4;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 3;
    TextLabel4.Parent = u45;
    InventoryChrome.Shadow(TextLabel4);
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Durability";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = FONT;
    TextLabel5.Text = "";
    TextLabel5.TextSize = 14;
    TextLabel5.TextColor3 = Color3_new_ret;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel5.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel5.ZIndex = 3;
    TextLabel5.Parent = u45;
    InventoryChrome.Shadow(TextLabel5);
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Right;
    local u46 = GameConsole.Box("ImageLabel", u45, "Bar", Color3_fromRGB_ret9, 0);
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Left";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Parent = u46;
    Frame8.BackgroundTransparency = 0;
    Frame8.ZIndex = 4;
    local u47, u48 = GameConsole.PixelButton(u45, "Repair", ACCENT);
    u48.TextScaled = true;
    u48.Size = UDim2.new(1, -16, 1, -8);
    u48.Position = UDim2.fromOffset(7, 2);
    local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint3.Parent = u48;
    local CaptionShadow4 = u47:FindFirstChild("CaptionShadow");

    if CaptionShadow4 then
        CaptionShadow4.Visible = false;
    end;

    u47.AnchorPoint = Vector2.new(0.5, 0.5);
    u47.ZIndex = 4;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "State";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = FONT;
    TextLabel6.Text = "";
    TextLabel6.TextSize = 14;
    TextLabel6.TextColor3 = Color3_fromRGB_ret;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel6.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel6.ZIndex = 3;
    TextLabel6.Parent = u45;
    InventoryChrome.Shadow(TextLabel6);
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Right;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Levels";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 6);
    UIListLayout.Parent = ScrollingFrame;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Foot";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Parent = Frame;
    Frame9.LayoutOrder = 1000000;
    local TextLabel7 = Instance.new("TextLabel");
    TextLabel7.Name = "Note";
    TextLabel7.BackgroundTransparency = 1;
    TextLabel7.FontFace = FONT;
    TextLabel7.Text = "Land fish to earn Fishing XP: bigger fish, better bait and PERFECT fights earn more. Reward items can be traded, sold and dropped.";
    TextLabel7.TextSize = 12;
    TextLabel7.TextColor3 = Color3_fromRGB_ret;
    TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel7.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel7.ZIndex = 3;
    TextLabel7.Parent = Frame9;
    InventoryChrome.Shadow(TextLabel7);
    TextLabel7.TextWrapped = true;
    TextLabel7.TextTruncate = Enum.TextTruncate.None;
    local TextLabel8 = Instance.new("TextLabel");
    TextLabel8.Name = "Status";
    TextLabel8.BackgroundTransparency = 1;
    TextLabel8.FontFace = FONT;
    TextLabel8.Text = "";
    TextLabel8.TextSize = 13;
    TextLabel8.TextColor3 = Color3_fromRGB_ret5;
    TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel8.ZIndex = 3;
    TextLabel8.Parent = Frame9;
    InventoryChrome.Shadow(TextLabel8);
    TextLabel8.TextWrapped = true;
    TextLabel8.TextTruncate = Enum.TextTruncate.None;

    local function setStatus(p49: string) -- Line: 325
        -- upvalues: TextLabel8 (copy), TextLabel7 (copy)
        TextLabel8.Text = p49;
        TextLabel7.Visible = p49 == "";
    end;

    local u50, u51 = GameConsole.PixelButton(Frame, "ClaimAll", ACCENT);
    local CaptionShadow5 = u50:FindFirstChild("CaptionShadow");

    if CaptionShadow5 then
        CaptionShadow5.Visible = false;
    end;

    u50.AnchorPoint = Vector2.new(0.5, 0.5);
    u50.Visible = false;
    local u52 = nil;
    local u53 = {};
    local u54 = false;
    local u55 = false;
    local u56 = {
        nameWidth = 200,
        line = 24,
        wide = 400,
        barWidth = 200,
        barHeight = 4,
        slot = 40
    };
    local u57 = 0;
    local u58 = {
        text = 16,
        head = 19,
        button = 42,
        row = 64,
        inner = 600
    };
    local u59 = {};

    local function place(p60: table) -- Line: 346
        -- upvalues: Frame (copy), u28 (copy), Frame2 (copy), u34 (copy), Frame3 (copy), u36 (copy), u58 (ref), Frame5 (copy), ImageLabel (copy), TextLabel (copy), UITextSizeConstraint (copy), UITextSizeConstraint2 (copy), u42 (copy), u43 (copy), u41 (copy), u38 (copy), u39 (copy), TextLabel2 (copy), TextLabel3 (copy), u45 (copy), Frame7 (copy), TextLabel4 (copy), u56 (ref), TextLabel5 (copy), u46 (copy), u47 (copy), UITextSizeConstraint3 (copy), TextLabel6 (copy), TextLabel7 (copy), TextLabel8 (copy), u51 (copy), u50 (copy), Frame9 (copy), Frame4 (copy), ScrollingFrame (copy), u37 (ref)
        local width = p60.width;
        local height = p60.height;
        Frame.Position = UDim2.fromOffset(0, 0);
        Frame.Size = UDim2.fromOffset(width + 4, height);

        if not u28.overlay then
            Frame2.Position = UDim2.fromOffset(0, 0);
            Frame2.Size = UDim2.fromOffset(width + 4, height);
            u34.Layout(p60);
            Frame3.Position = UDim2.fromOffset(0, 0);
            Frame3.Size = UDim2.fromOffset(width + 4, height);
            u36.Layout(p60);
        end;

        local v61 = {
            text = p60.text,
            head = p60.head,
            button = p60.button
        };
        local math_round_ret = math.round(p60.text * 3.4);
        v61.row = math.clamp(math_round_ret, 48, 66);
        v61.inner = width;
        u58 = v61;
        local v62 = width >= 580;
        local math_round_ret2 = math.round(u58.text * 2.1);
        local math_max_ret = math.max(v62 and 44 or 32, math_round_ret2);
        local math_round_ret3 = math.round(u58.text * 4);
        Frame5.Position = UDim2.fromOffset(0, 0);
        Frame5.Size = UDim2.fromOffset(width, math_max_ret);
        ImageLabel.Size = UDim2.fromOffset(math_round_ret3, math_max_ret);
        TextLabel.TextSize = u58.text;
        UITextSizeConstraint.MaxTextSize = u58.text;
        UITextSizeConstraint2.MaxTextSize = u58.text;
        local v63;

        if v62 then
            local math_round_ret4 = math.round(u58.text * 6.4);
            local math_clamp_ret = math.clamp(math_round_ret4, 92, 118);
            local math_round_ret5 = math.round(u58.text * 6.2);
            local math_clamp_ret2 = math.clamp(math_round_ret5, 90, 116);
            local math_round_ret6 = math.round(u58.text * 7.2);
            local math_clamp_ret3 = math.clamp(math_round_ret6, 104, 128);
            u42.Text = math_clamp_ret2 >= 104 and "Drop Pool" or "Drops";
            u43.Size = UDim2.fromOffset(math_clamp_ret, math_max_ret);
            u43.Position = UDim2.fromOffset(width - math_clamp_ret - 4, 0);
            u41.Size = UDim2.fromOffset(math_clamp_ret2, math_max_ret);
            u41.Position = UDim2.fromOffset(width - math_clamp_ret - math_clamp_ret2 - 10, 0);
            u38.Position = UDim2.fromOffset(math_round_ret3 + 6, 0);
            u39.Size = UDim2.fromOffset(math_clamp_ret3, math_max_ret);
            u39.Position = UDim2.fromOffset(width - math_clamp_ret - math_clamp_ret2 - math_clamp_ret3 - 16, 0);
            u38.Size = UDim2.fromOffset(width - math_round_ret3 - math_clamp_ret - math_clamp_ret2 - math_clamp_ret3 - 28, math_max_ret);
            v63 = math_max_ret + 6;
        else
            local math_max_ret2 = math.max(44, math_max_ret);
            local math_floor_ret = math.floor((width - 16) / 3);
            u42.Text = math_floor_ret >= 100 and "Drop Pool" or "Drops";
            u38.Position = UDim2.fromOffset(math_round_ret3 + 6, 0);
            u38.Size = UDim2.fromOffset(math.max(80, width - math_round_ret3 - 10), math_max_ret);
            u39.Size = UDim2.fromOffset(width - 16 - math_floor_ret * 2, math_max_ret2);
            u39.Position = UDim2.fromOffset(0, math_max_ret + 6);
            u41.Size = UDim2.fromOffset(math_floor_ret, math_max_ret2);
            u41.Position = UDim2.fromOffset(width - 10 - math_floor_ret * 2, math_max_ret + 6);
            u43.Size = UDim2.fromOffset(math_floor_ret, math_max_ret2);
            u43.Position = UDim2.fromOffset(width - 4 - math_floor_ret, math_max_ret + 6);
            v63 = math_max_ret + 6 + math_max_ret2 + 6;
        end;

        TextLabel2.Position = UDim2.fromOffset(7, 6);
        TextLabel2.Size = UDim2.new(1, -17, 1, -16);
        TextLabel2.TextSize = math.max(12, u58.text - 2);
        local v64 = (math.max(12, u58.text - 3) + 4) * (width < 420 and 3 or 2);
        TextLabel3.Position = UDim2.fromOffset(0, v63);
        TextLabel3.Size = UDim2.fromOffset(width, v64);
        TextLabel3.TextSize = math.max(12, u58.text - 3);
        local v65 = v63 + v64 + 6;
        local row = u58.row;
        local v66 = row - 24;
        local v67;

        if width < 420 then
            v67 = math.round(width * 0.42);
        else
            local math_round_ret4 = math.round(u58.button * 4);
            v67 = math.max(150, math_round_ret4);
        end;

        u45.Position = UDim2.fromOffset(0, v65);
        u45.Size = UDim2.fromOffset(width - 6, row);
        Frame7.Position = UDim2.fromOffset(12, 10);
        Frame7.Size = UDim2.fromOffset(v66, v66);
        local v68 = v66 + 12 + 10;
        local v69 = width - 10 - v68 - v67 - 26;
        local math_round_ret4 = math.round((row - 12) / 2);
        TextLabel4.Position = UDim2.fromOffset(v68, 4);
        TextLabel4.Size = UDim2.fromOffset(math.round(v69 * 0.6), math_round_ret4);
        u56 = {
            nameWidth = math.round(v69 * 0.6),
            line = math_round_ret4,
            wide = width - 10 - v68 - 18,
            barWidth = v69 - 17,
            barHeight = math.max(18, math_round_ret4 - 6) - 16,
            slot = v66
        };
        TextLabel4.TextSize = math.max(12, u58.text - 1);
        TextLabel5.Position = UDim2.fromOffset(v68 + math.round(v69 * 0.6), 4);
        TextLabel5.Size = UDim2.fromOffset(v69 - math.round(v69 * 0.6), math_round_ret4);
        TextLabel5.TextSize = math.max(11, u58.text - 3);
        u46.Position = UDim2.fromOffset(v68, math_round_ret4 + 4);
        u46.Size = UDim2.fromOffset(v69, (math.max(18, math_round_ret4 - 6)));
        u47.Size = UDim2.fromOffset(v67, (math.min(u58.button, row - 16)));
        u47.Position = UDim2.new(1, -18 - math.round(v67 / 2), 0.5, -1);
        UITextSizeConstraint3.MaxTextSize = u58.text;
        TextLabel6.AnchorPoint = Vector2.new(1, 0);
        TextLabel6.Position = UDim2.new(1, -18, 0, 0);
        TextLabel6.Size = UDim2.new(0, v67, 1, -4);
        TextLabel6.TextSize = math.max(12, u58.text - 2);
        local v70 = v65 + row + 6;
        TextLabel7.TextSize = math.max(11, u58.text - 4);
        TextLabel8.TextSize = math.max(12, u58.text - 3);
        u51.TextSize = u58.text;
        local UDim2_new_ret = UDim2.new();
        local UDim2_fromScale_ret = UDim2.fromScale(1, 1);
        TextLabel7.Position = UDim2_new_ret;
        TextLabel7.Size = UDim2_fromScale_ret;
        local UDim2_new_ret2 = UDim2.new();
        local UDim2_fromScale_ret2 = UDim2.fromScale(1, 1);
        TextLabel8.Position = UDim2_new_ret2;
        TextLabel8.Size = UDim2_fromScale_ret2;
        u50.ZIndex = 8;
        u51.ZIndex = 9;
        local v71;

        if width < 420 then
            local v72 = (TextLabel8.TextSize + 3) * 4;
            Frame9.Position = UDim2.fromOffset(0, height - v72);
            Frame9.Size = UDim2.fromOffset(width, v72);
            u50.Size = UDim2.fromOffset(width, u58.button);
            u50.Position = UDim2.fromOffset(math.round(width / 2), height - v72 - 6 - math.round(u58.button / 2));
            v71 = v72 + 6 + u58.button;
        else
            local math_round_ret5 = math.round(u58.text * 2.8);
            v71 = math.max(math_round_ret5, 40);
            local math_round_ret6 = math.round(width * 0.64);
            Frame9.Position = UDim2.fromOffset(0, height - v71);
            Frame9.Size = UDim2.fromOffset(math_round_ret6, v71);
            local v73 = width - math_round_ret6 - 8;
            u50.Size = UDim2.fromOffset(v73, (math.min(u58.button, v71 + 6)));
            u50.Position = UDim2.fromOffset(math_round_ret6 + 8 + math.round(v73 / 2), height - math.round(v71 / 2));
        end;

        local v74 = height - v70 - v71 - 8;

        if v74 >= u58.row * 2 + 12 then
            Frame9.Parent = Frame;
            Frame4.Parent = Frame;
            Frame4.Position = UDim2.fromOffset(0, 0);
            Frame4.Size = UDim2.fromOffset(width, v70 - 6);
            u37 = 0;
            ScrollingFrame.Position = UDim2.fromOffset(0, v70);
            ScrollingFrame.Size = UDim2.fromOffset(width + 4, (math.max(60, v74)));

            return;
        end;

        Frame4.Parent = ScrollingFrame;
        Frame4.Size = UDim2.fromOffset(width, v70 - 6);
        u37 = v70;
        Frame9.Parent = ScrollingFrame;
        Frame9.Size = UDim2.fromOffset(width - 10, (TextLabel8.TextSize + 3) * 3);
        local math_round_ret5 = math.round(width * 0.4);
        local math_min_ret = math.min(math_round_ret5, 220);
        u50.Size = UDim2.fromOffset(math_min_ret, u58.button);
        u50.Position = UDim2.fromOffset(width - 14 - math.round(math_min_ret / 2), height - 4 - math.round(u58.button / 2));
        ScrollingFrame.Position = UDim2.fromOffset(0, 0);
        ScrollingFrame.Size = UDim2.fromOffset(width + 4, height);
    end;

    local function claimedSet() -- Line: 491
        -- upvalues: u52 (ref)
        local v75 = {};

        if u52 and typeof(u52.claimed) == "table" then
            for _, v in ipairs(u52.claimed) do
                v75[v] = true;
            end;
        end;

        return v75;
    end;

    local u76 = nil;

    local function paintRod() -- Line: 502
        -- upvalues: Frame7 (copy), u52 (ref), u46 (copy), TextLabel5 (copy), TextLabel4 (copy), Color3_fromRGB_ret (ref), u56 (ref), u47 (copy), TextLabel6 (copy), itemSlot (ref), ItemAtlas (ref), GrowtopiaText (ref), Color3_fromRGB_ret4 (ref), grouped (ref), FisherLevels (ref), Color3_fromRGB_ret5 (ref), Color3_new_ret (ref), Frame8 (copy), ACCENT (ref), u55 (ref), InventoryChrome (ref), u48 (copy)
        for _, child in ipairs(Frame7:GetChildren()) do
            child:Destroy();
        end;

        local v77;

        if u52 == nil then
            v77 = false;
        else
            v77 = not u52.loading;
        end;

        local v78 = (not v77 or typeof(u52.rods) ~= "table") and {} or u52.rods;
        local v79 = nil;

        for _, v in ipairs(v78) do
            if v.id == u52.held then
                v79 = v;
            end;
        end;

        if not v79 then
            for _, v in ipairs(v78) do
                if not v79 or v.left / v.max < v79.left / v79.max then
                    v79 = v;
                end;
            end;
        end;

        u46.Visible = v79 ~= nil;
        TextLabel5.Visible = v79 ~= nil;

        if not v79 then
            TextLabel4.Text = v77 and "Hold a fishing rod to see how worn it is." or "";
            TextLabel4.TextColor3 = Color3_fromRGB_ret;
            TextLabel4.TextWrapped = true;
            TextLabel4.Size = UDim2.new(0, u56.wide, 1, -8);
            u47.Visible = false;
            TextLabel6.Visible = false;

            return;
        end;

        itemSlot(Frame7, v79.id, 1, u56.slot, 12).Position = UDim2.fromOffset(0, 0);
        local v80 = ItemAtlas[v79.id];
        TextLabel4.Text = not v80 and "Rod" or GrowtopiaText.Strip(v80.name);
        TextLabel4.TextColor3 = Color3_fromRGB_ret4;
        TextLabel4.TextWrapped = false;
        TextLabel4.Size = UDim2.fromOffset(u56.nameWidth, u56.line);
        local math_clamp_ret = math.clamp(v79.left / v79.max, 0, 1);
        TextLabel5.Text = v79.left <= 0 and "Worn out" or string.format("%s / %s", grouped(v79.left), grouped(v79.max));
        local v81;

        if math_clamp_ret <= FisherLevels.LOW_DURABILITY then
            v81 = Color3_fromRGB_ret5;
        else
            v81 = Color3_new_ret;
        end;

        TextLabel5.TextColor3 = v81;
        Frame8.Visible = math_clamp_ret > 0;
        local v82;

        if math_clamp_ret <= FisherLevels.LOW_DURABILITY then
            v82 = Color3_fromRGB_ret5;
        else
            v82 = ACCENT;
        end;

        Frame8.BackgroundColor3 = v82;
        Frame8.Position = UDim2.fromOffset(7, 8);
        Frame8.Size = UDim2.fromOffset(math.round(u56.barWidth * math_clamp_ret), (math.max(2, u56.barHeight)));
        local v83 = 0;
        local v84 = 0;

        for _, v in ipairs(v78) do
            if v.left < v.max then
                v83 = v83 + 1;
                v84 = v84 + FisherLevels.RepairCost(v.id, v.max - v.left);
            end;
        end;

        u47.Visible = v83 > 0;
        TextLabel6.Visible = v83 == 0;
        TextLabel6.Text = "In good shape";
        local v85;

        if u55 then
            v85 = InventoryChrome.ButtonColors.Disabled;
        else
            v85 = InventoryChrome.ButtonColors.Primary;
        end;

        u47.ImageColor3 = v85;
        u48.Text = u55 and "..." or (v83 > 1 and "Repair all: " or "Repair: ") .. (v84 <= 0 and "free" or grouped(v84) .. " gems");
    end;

    local function paintProgress() -- Line: 554
        -- upvalues: paintRod (copy), u52 (ref), TextLabel (copy), Frame6 (copy), TextLabel2 (copy), TextLabel3 (copy), Frame5 (copy), u38 (copy), grouped (ref), FisherLevels (ref)
        paintRod();

        if not u52 or u52.loading then
            TextLabel.Text = "Lv ?";
            Frame6.Size = UDim2.fromOffset(0, 0);
            TextLabel2.Text = "Your fishing records are loading...";
            TextLabel3.Text = "";

            return;
        end;

        local Offset = Frame5.Size.Y.Offset;
        local math_max_ret = math.max(0, u38.AbsoluteSize.X - 17);

        if math_max_ret <= 0 then
            math_max_ret = math.max(0, u38.Size.X.Offset - 17);
        end;

        TextLabel.Text = "Lv " .. tostring(u52.level);
        Frame6.Position = UDim2.fromOffset(7, 8);

        if (u52.need or 0) <= 0 then
            Frame6.Size = UDim2.fromOffset(math_max_ret, (math.max(0, Offset - 18)));
            TextLabel2.Text = "Top Fishing level!";
        else
            local math_clamp_ret = math.clamp(u52.into or 0, 0, u52.need);
            Frame6.Size = UDim2.fromOffset(math.round(math_max_ret * math_clamp_ret / u52.need), (math.max(0, Offset - 18)));
            TextLabel2.Text = string.format("%s / %s XP to level %d", grouped(math_clamp_ret), grouped(u52.need), u52.level + 1);
        end;

        local v86 = tonumber(u52.today) or 0;
        local v87 = tonumber(u52.resetIn) or 0;
        local math_floor_ret = math.floor(v87);
        local math_max_ret2 = math.max(0, math_floor_ret);
        local string_format_ret = string.format("%dh %dm", math_max_ret2 // 3600, math_max_ret2 % 3600 // 60);
        local v88;

        if v86 < FisherLevels.DAILY_BITE then
            v88 = string.format("Daily Bite: double XP for %d more fish today.", FisherLevels.DAILY_BITE - v86);
        elseif FisherLevels.SOFT_CAP <= v86 then
            v88 = string.format("You\'ve landed %s fish today, so XP is halved for the next %s.", grouped(v86), string_format_ret);
        else
            v88 = string.format("Daily Bite is used up for today. It comes back in %s.", string_format_ret);
        end;

        TextLabel3.Text = string.format("%s\nLanded %s, PERFECT %s.", v88, grouped(tonumber(u52.landed) or 0), grouped(tonumber(u52.perfect) or 0));
    end;

    local function claim(p89: number) -- Line: 588
        -- upvalues: u53 (copy), u54 (ref), TextLabel8 (copy), TextLabel7 (copy), u29 (ref), u76 (ref)
        if u53[p89] or u54 then
            return;
        end;

        u53[p89] = true;
        TextLabel8.Text = "";
        TextLabel7.Visible = true;

        if u29 then
            u29:FireServer("Claim", p89);
        end;

        u76();
    end;

    u47.Activated:Connect(function() -- Line: 596
        -- upvalues: u55 (ref), u52 (ref), TextLabel8 (copy), TextLabel7 (copy), u29 (ref), paintRod (copy)
        if u55 or (not u52 or u52.loading) then
            return;
        end;

        u55 = true;
        TextLabel8.Text = "";
        TextLabel7.Visible = true;

        if u29 then
            u29:FireServer("Repair", nil);
        end;

        paintRod();
    end);
    u50.Activated:Connect(function() -- Line: 604
        -- upvalues: u54 (ref), u52 (ref), TextLabel8 (copy), TextLabel7 (copy), u29 (ref), u76 (ref)
        if u54 or (not u52 or u52.loading) then
            return;
        end;

        u54 = true;
        TextLabel8.Text = "";
        TextLabel7.Visible = true;

        if u29 then
            u29:FireServer("Claim", "all");
        end;

        u76();
    end);

    local function buildRow(u90: number, p91: table, p92: number) -- Line: 612
        -- upvalues: FisherLevels (ref), GameConsole (ref), ScrollingFrame (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), u58 (ref), u52 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), ItemAtlas (ref), GrowtopiaText (ref), grouped (ref), itemSlot (ref), Color3_new_ret (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret5 (ref), shrinkToFit (ref), u53 (copy), u54 (ref), Color3_fromRGB_ret11 (ref), ACCENT (ref), TextLabel8 (copy), TextLabel7 (copy), u29 (ref), u76 (ref)
        local v93 = FisherLevels.Reward(u90);
        assert(v93, "no reward");
        local v94 = #v93.milestone > 0;
        local v95;

        if v93.rod then
            v95 = Color3_fromRGB_ret8;
        elseif v94 then
            v95 = Color3_fromRGB_ret7;
        else
            v95 = Color3_fromRGB_ret6;
        end;

        local v96 = GameConsole.Box("ImageLabel", ScrollingFrame, "Level" .. u90, v95, 0);
        v96.LayoutOrder = p92;
        v96.Size = UDim2.new(1, -10, 0, u58.row);
        local v97 = u52 and not u52.loading and u90 <= u52.level;
        local v98 = p91[u90] == true;
        local math_round_ret = math.round(u58.text * 3.2);
        local head = u58.head;
        local v99;

        if v97 then
            v99 = Color3_fromRGB_ret4;
        else
            v99 = Color3_fromRGB_ret;
        end;

        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "Lv";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.FontFace = FONT;
        TextLabel9.Text = "Lv " .. u90;
        TextLabel9.TextSize = head;
        TextLabel9.TextColor3 = v99;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel9.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel9.ZIndex = 3;
        TextLabel9.Parent = v96;
        InventoryChrome.Shadow(TextLabel9);
        TextLabel9.Position = UDim2.fromOffset(14, 0);
        TextLabel9.Size = UDim2.new(0, math_round_ret, 1, -4);
        local v100 = u58.row - 24;
        local math_round_ret2 = math.round(u58.button * 2.3);
        local math_max_ret = math.max(96, math_round_ret2);
        local v101 = math_round_ret + 14 + 2;
        local v102 = u58.inner - 10 - v101 - math_max_ret - 24;
        local v103 = {};

        for _, v in ipairs(v93.milestone) do
            table.insert(v103, v);
        end;

        for i, v in ipairs(v93.items) do
            if not table.find(v93.milestone, v) then
                table.insert(v103, v);
            end;

            if i == 1 then
                table.insert(v103, {
                    id = FisherLevels.GEMS,
                    count = v93.gems
                });
            end;
        end;

        local v104;

        if #v93.milestone > 0 then
            local v105 = {};

            for _, v in ipairs(v93.milestone) do
                local v106 = ItemAtlas[v.id];

                if v106 then
                    local v107 = GrowtopiaText.Strip(v106.name);

                    if v.trophy then
                        table.insert(v105, string.format("%s trophy, %d lb", v107, v.count));
                    else
                        local v108 = v.count <= 1 and "" or grouped(v.count) .. " ";
                        table.insert(v105, v108 .. v107);
                    end;
                end;
            end;

            v104 = table.concat(v105, ", ");
        else
            v104 = nil;
        end;

        local v109 = not v104 and 0 or math.round(u58.text * 7.5);
        local math_floor_ret = math.floor((v102 - v109 + 6) / (v100 + 6));
        local math_max_ret2 = math.max(1, math_floor_ret);
        local v110;

        if math_max_ret2 < #v103 then
            v110 = math.max(1, math_max_ret2 - 1);
        else
            v110 = #v103;
        end;

        local v111 = #v103 - v110;

        for i, v in ipairs(v103) do
            if v110 < i then
                break;
            end;

            local v112 = itemSlot(v96, v.id, v.count, v100, (math.max(11, u58.text - 4)));
            v112.Position = UDim2.fromOffset(v101, 10);

            if v111 > 0 and math_max_ret2 < 2 then
                local math_max_ret3 = math.max(11, u58.text - 3);
                local TextLabel10 = Instance.new("TextLabel");
                TextLabel10.Name = "More";
                TextLabel10.BackgroundTransparency = 1;
                TextLabel10.FontFace = FONT;
                TextLabel10.Text = "+" .. v111;
                TextLabel10.TextSize = math_max_ret3;
                TextLabel10.TextColor3 = Color3_new_ret;
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
                TextLabel10.ZIndex = 3;
                TextLabel10.Parent = v112;
                InventoryChrome.Shadow(TextLabel10);
                TextLabel10.TextXAlignment = Enum.TextXAlignment.Right;
                TextLabel10.TextYAlignment = Enum.TextYAlignment.Top;
                TextLabel10.Position = UDim2.fromOffset(0, 2);
                TextLabel10.Size = UDim2.fromOffset(v100 - 6, v100 - 8);
                TextLabel10.ZIndex = 6;
            end;

            v101 = v101 + (v100 + 6);
        end;

        if v111 > 0 and math_max_ret2 >= 2 then
            local v113 = GameConsole.Box("ImageLabel", v96, "More", Color3_fromRGB_ret10, 0);
            v113.Size = UDim2.fromOffset(v100, v100);
            v113.Position = UDim2.fromOffset(v101, 10);
            v113.ZIndex = 3;

            for _, child in ipairs(v113:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.ZIndex = 3;
                end;
            end;

            local math_max_ret3 = math.max(12, u58.text - 1);
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Count";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = "+" .. v111;
            TextLabel10.TextSize = math_max_ret3;
            TextLabel10.TextColor3 = Color3_new_ret;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.ZIndex = 3;
            TextLabel10.Parent = v113;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel10.Size = UDim2.fromOffset(v100 - 4, v100 - 4);
            TextLabel10.ZIndex = 5;
            v101 = v101 + (v100 + 6);
        end;

        if v104 then
            local math_max_ret3 = math.max(12, u58.text - 3);
            local v114;

            if v93.rod then
                v114 = Color3_fromRGB_ret5;
            else
                v114 = Color3_fromRGB_ret4;
            end;

            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "Extra";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = v104;
            TextLabel10.TextSize = math_max_ret3;
            TextLabel10.TextColor3 = v114;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.ZIndex = 3;
            TextLabel10.Parent = v96;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextWrapped = true;
            TextLabel10.TextTruncate = Enum.TextTruncate.None;
            TextLabel10.Position = UDim2.fromOffset(v101 + 2, 0);
            TextLabel10.Size = UDim2.new(0, math.max(40, u58.inner - 10 - v101 - math_max_ret - 26), 1, -4);
            shrinkToFit(TextLabel10, (math.max(12, u58.text - 3)));
        end;

        if v98 then
            local text2 = u58.text;
            local TextLabel10 = Instance.new("TextLabel");
            TextLabel10.Name = "State";
            TextLabel10.BackgroundTransparency = 1;
            TextLabel10.FontFace = FONT;
            TextLabel10.Text = "Claimed";
            TextLabel10.TextSize = text2;
            TextLabel10.TextColor3 = Color3_fromRGB_ret;
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel10.ZIndex = 3;
            TextLabel10.Parent = v96;
            InventoryChrome.Shadow(TextLabel10);
            TextLabel10.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel10.AnchorPoint = Vector2.new(1, 0);
            TextLabel10.Position = UDim2.new(1, -18, 0, 0);
            TextLabel10.Size = UDim2.new(0, math_max_ret, 1, -4);

            return v96;
        end;

        if v97 then
            local v115 = u53[u90] or u54;
            local v116;

            if v115 then
                v116 = Color3_fromRGB_ret11;
            else
                v116 = ACCENT;
            end;

            local v117, v118 = GameConsole.PixelButton(v96, "Claim", v116);
            v118.Text = v115 and "..." or "Claim";
            v118.TextSize = u58.text + 1;
            local CaptionShadow6 = v117:FindFirstChild("CaptionShadow");

            if CaptionShadow6 then
                CaptionShadow6.Visible = v115 == true;
            end;

            v117.AnchorPoint = Vector2.new(0.5, 0.5);
            v117.Size = UDim2.fromOffset(math_max_ret, (math.min(u58.button, u58.row - 16)));
            v117.Position = UDim2.new(1, -18 - math.round(math_max_ret / 2), 0.5, -1);
            v117.ZIndex = 4;
            v117.Activated:Connect(function() -- Line: 714
                -- upvalues: u90 (copy), u53 (ref), u54 (ref), TextLabel8 (ref), TextLabel7 (ref), u29 (ref), u76 (ref)
                local v119 = u90;

                if not u53[v119] then
                    if u54 then
                        return;
                    end;

                    u53[v119] = true;
                    TextLabel8.Text = "";
                    TextLabel7.Visible = true;

                    if u29 then
                        u29:FireServer("Claim", v119);
                    end;

                    u76();
                end;
            end);

            return v96;
        end;

        local math_max_ret3 = math.max(12, u58.text - 2);
        local TextLabel10 = Instance.new("TextLabel");
        TextLabel10.Name = "State";
        TextLabel10.BackgroundTransparency = 1;
        TextLabel10.FontFace = FONT;
        TextLabel10.Text = "Reach Lv " .. u90;
        TextLabel10.TextSize = math_max_ret3;
        TextLabel10.TextColor3 = Color3_fromRGB_ret;
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel10.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel10.ZIndex = 3;
        TextLabel10.Parent = v96;
        InventoryChrome.Shadow(TextLabel10);
        TextLabel10.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel10.AnchorPoint = Vector2.new(1, 0);
        TextLabel10.Position = UDim2.new(1, -18, 0, 0);
        TextLabel10.Size = UDim2.new(0, math_max_ret, 1, -4);

        return v96;
    end;

    u76 = function(p120: boolean?) -- Line: 725
        -- upvalues: paintProgress (copy), ScrollingFrame (copy), UIListLayout (copy), Frame4 (copy), Frame9 (copy), u59 (copy), u52 (ref), u50 (copy), FisherLevels (ref), buildRow (copy), u54 (ref), InventoryChrome (ref), u51 (copy), u58 (ref), u37 (ref)
        paintProgress();
        local CanvasPosition = ScrollingFrame.CanvasPosition;

        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout and (child ~= Frame4 and child ~= Frame9) then
                child:Destroy();
            end;
        end;

        table.clear(u59);

        if not u52 or u52.loading then
            u50.Visible = false;

            return;
        end;

        local v121 = {};

        if u52 and typeof(u52.claimed) == "table" then
            for _, v in ipairs(u52.claimed) do
                v121[v] = true;
            end;
        end;

        local v122 = FisherLevels.Claimable(u52.level, v121);
        local v123 = 0;
        local v124 = nil;

        for i = FisherLevels.FIRST_REWARD, FisherLevels.MAX do
            v123 = v123 + 1;
            u59[i] = buildRow(i, v121, v123);
            local v125;

            if v124 or (i > u52.level or v121[i]) then
                v125 = i;
            else
                v124 = v123;
                v125 = i;
            end;
        end;

        local v126 = v124 or math.max(1, u52.level - FisherLevels.FIRST_REWARD + 1);
        u50.Visible = #v122 >= 2 and true or u54;
        local v127;

        if u54 then
            v127 = InventoryChrome.ButtonColors.Disabled;
        else
            v127 = InventoryChrome.ButtonColors.Primary;
        end;

        u50.ImageColor3 = v127;
        u51.Text = u54 and "..." or string.format("Claim all (%d)", #v122);

        if p120 then
            local v128 = math.max(0, (v126 or 1) - 2) * (u58.row + 6);
            CanvasPosition = Vector2.new(0, v128 <= 0 and 0 or u37 + v128);
        end;

        task.defer(function() -- Line: 755
            -- upvalues: ScrollingFrame (ref), CanvasPosition (ref)
            ScrollingFrame.CanvasPosition = CanvasPosition;
        end);
    end;

    local function waiting() -- Line: 758
        -- upvalues: u27 (copy), FisherLevels (ref)
        local Attribute = u27:GetAttribute(FisherLevels.WAITING_ATTRIBUTE);

        if typeof(Attribute) ~= "number" then
            return 0;
        end;

        local math_floor_ret = math.floor(Attribute);

        return math.max(0, math_floor_ret);
    end;

    local function refresh() -- Line: 763
        -- upvalues: u57 (ref), u29 (ref)
        u57 = os.clock();

        if u29 then
            u29:FireServer("Track", nil);
        end;
    end;

    local function paintSkillsButton() -- Line: 769
        -- upvalues: u34 (copy), u44 (copy), u43 (copy), InventoryChrome (ref)
        local v129 = u34.PointsLeft();
        u44.Text = v129 <= 0 and "Skills" or string.format("Skills (%d)", v129);
        local v130;

        if v129 > 0 then
            v130 = InventoryChrome.ButtonColors.Primary;
        else
            v130 = InventoryChrome.ButtonColors.Secondary;
        end;

        u43.ImageColor3 = v130;
    end;

    local function openSkills() -- Line: 775
        -- upvalues: u33 (ref), u35 (ref), Frame3 (copy), Frame2 (copy), u28 (copy), u34 (copy), u44 (copy), u43 (copy), InventoryChrome (ref), Frame (copy)
        if u33 then
            return;
        end;

        u35 = false;
        Frame3.Visible = false;
        u33 = true;
        Frame2.Visible = true;

        if u28.openOverlay then
            u28.openOverlay(function(p131: table) -- Line: 782
                -- upvalues: u34 (ref)
                u34.Layout(p131);
            end, function() -- Line: 784
                -- upvalues: u33 (ref), Frame2 (ref), u34 (ref), u44 (ref), u43 (ref), InventoryChrome (ref)
                u33 = false;
                Frame2.Visible = false;
                local v132 = u34.PointsLeft();
                u44.Text = v132 <= 0 and "Skills" or string.format("Skills (%d)", v132);
                local v133;

                if v132 > 0 then
                    v133 = InventoryChrome.ButtonColors.Primary;
                else
                    v133 = InventoryChrome.ButtonColors.Secondary;
                end;

                u43.ImageColor3 = v133;
            end);

            return;
        end;

        Frame.Visible = false;
    end;

    local function openDrops() -- Line: 794
        -- upvalues: u35 (ref), u33 (ref), Frame2 (copy), Frame3 (copy), u36 (copy), u29 (ref), u28 (copy), Frame (copy)
        if u35 then
            return;
        end;

        u33 = false;
        Frame2.Visible = false;
        u35 = true;
        Frame3.Visible = true;
        u36.BeginLoading();

        if u29 then
            u29:FireServer("Drops", nil);
        end;

        if u28.openOverlay then
            u28.openOverlay(function(p134: table) -- Line: 803
                -- upvalues: u36 (ref)
                u36.Layout(p134);
            end, function() -- Line: 805
                -- upvalues: u35 (ref), Frame3 (ref)
                u35 = false;
                Frame3.Visible = false;
            end);

            return;
        end;

        Frame.Visible = false;
    end;

    u39.Activated:Connect(function() -- Line: 814
        -- upvalues: script_Parent (ref), u28 (copy)
        local FishStorePanel = require(script_Parent.FishStorePanel);

        if u28.close then
            u28.close();
        end;

        FishStorePanel.Open("Sell", function() -- Line: 817
            -- upvalues: u28 (ref)
            u28.open("fishing");
        end);
    end);
    u43.Activated:Connect(function() -- Line: 819
        -- upvalues: GameAudio (ref), openSkills (copy)
        GameAudio.Play("Click");
        openSkills();
    end);
    u41.Activated:Connect(function() -- Line: 823
        -- upvalues: GameAudio (ref), openDrops (copy)
        GameAudio.Play("Click");
        openDrops();
    end);

    local function onTrack(p135) -- Line: 828
        -- upvalues: u52 (ref), u34 (copy), u44 (copy), u43 (copy), InventoryChrome (ref), u57 (ref), u28 (copy), openSkills (copy), openDrops (copy), u76 (ref)
        if typeof(p135) ~= "table" then
            return;
        end;

        local v136 = not u52 or u52.loading;
        u52 = p135;
        u34.Update(p135);
        local v137 = u34.PointsLeft();
        u44.Text = v137 <= 0 and "Skills" or string.format("Skills (%d)", v137);
        local v138;

        if v137 > 0 then
            v138 = InventoryChrome.ButtonColors.Primary;
        else
            v138 = InventoryChrome.ButtonColors.Secondary;
        end;

        u43.ImageColor3 = v138;
        local v139 = os.clock() - u57 < 5;

        if p135.open and v139 then
            u57 = 0;
        end;

        if p135.open and not v139 then
            u28.open("fishing");

            if p135.view == "skills" then
                openSkills();

                return;
            end;

            if p135.view == "drops" then
                openDrops();

                return;
            end;

            if u28.shown() then
                u76(true);
            end;
        elseif u28.shown() then
            u76(v136 == true);
        end;
    end;

    local function onClaimed(p140) -- Line: 851
        -- upvalues: u54 (ref), u53 (copy), TextLabel8 (copy), TextLabel7 (copy), GameAudio (ref), u28 (copy), u76 (ref), u59 (copy), GameConsole (ref), ImageLabel (copy)
        if typeof(p140) ~= "table" then
            return;
        end;

        local which = p140.which;

        if which == "all" then
            u54 = false;
        elseif typeof(which) == "number" then
            u53[which] = nil;
        end;

        if p140.ok then
            local message = p140.message;
            local v141 = (typeof(message) ~= "string" or message == "Claimed!") and "" or message;
            TextLabel8.Text = v141;
            TextLabel7.Visible = v141 == "";
            GameAudio.Play("SpliceSuccess");
        else
            local v142 = typeof(p140.message) ~= "string" and "That didn\'t work. Try again." or p140.message;
            TextLabel8.Text = v142;
            TextLabel7.Visible = v142 == "";
            GameAudio.Play("PunchLocked");
        end;

        if u28.shown() then
            u76();
            local v143;

            if typeof(which) == "number" then
                v143 = u59[which];
            else
                v143 = nil;
            end;

            if v143 then
                v143 = v143:FindFirstChild("State");
            end;

            if p140.ok and v143 then
                GameConsole.Pop(v143, 1.3);
            end;

            if p140.ok and which == "all" then
                GameConsole.Pop(ImageLabel, 1.2);
            end;
        end;
    end;

    local function firstButton() -- Line: 874
        -- upvalues: u50 (copy), FisherLevels (ref), u59 (copy)
        if u50.Visible then
            return u50;
        end;

        for i = FisherLevels.FIRST_REWARD, FisherLevels.MAX do
            local v144 = u59[i];

            if v144 then
                v144 = v144:FindFirstChild("Claim");
            end;

            if v144 then
                return v144;
            end;

            local _ = i;
        end;

        return nil;
    end;

    task.spawn(function() -- Line: 885
        -- upvalues: ReplicatedStorage (ref), u29 (ref), onTrack (copy), u36 (copy), onClaimed (copy), u34 (copy), u55 (ref), TextLabel8 (copy), TextLabel7 (copy), GameAudio (ref), u28 (copy), paintRod (copy), GameConsole (ref), u45 (copy), u57 (ref)
        local Fishing = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Fishing", 120);

        if not (Fishing and Fishing:IsA("RemoteEvent")) then
            return;
        end;

        u29 = Fishing;
        Fishing.OnClientEvent:Connect(function(p145, p146) -- Line: 889
            -- upvalues: onTrack (ref), u36 (ref), onClaimed (ref), u34 (ref), u55 (ref), TextLabel8 (ref), TextLabel7 (ref), GameAudio (ref), u28 (ref), paintRod (ref), GameConsole (ref), u45 (ref)
            if p145 == "Track" then
                onTrack(p146);

                return;
            end;

            if p145 == "Drops" then
                u36.Update(p146);

                return;
            end;

            if p145 == "Claimed" then
                onClaimed(p146);

                return;
            end;

            if p145 == "Learned" then
                u34.Learned(p146);

                return;
            end;

            if p145 == "Respecced" then
                u34.Respecced(p146);

                return;
            end;

            if p145 == "Repaired" and typeof(p146) == "table" then
                u55 = false;
                local v147 = typeof(p146.message) ~= "string" and "" or p146.message;
                TextLabel8.Text = v147;
                TextLabel7.Visible = v147 == "";
                GameAudio.Play(p146.ok and "Repair" or "PunchLocked");

                if u28.shown() then
                    paintRod();

                    if p146.ok then
                        GameConsole.Pop(u45, 1.1);
                    end;
                end;
            end;
        end);

        if u28.shown() then
            u57 = os.clock();

            if u29 then
                u29:FireServer("Track", nil);
            end;
        end;
    end);
    u27:GetAttributeChangedSignal(FisherLevels.WAITING_ATTRIBUTE):Connect(function() -- Line: 912
        -- upvalues: u28 (copy), u54 (ref), u53 (copy), u57 (ref), u29 (ref)
        u28.changed();

        if u28.shown() and (not u54 and next(u53) == nil) then
            u57 = os.clock();

            if u29 then
                u29:FireServer("Track", nil);
            end;
        end;
    end);

    return {
        Layout = place,

        Render = function(p148: boolean?) -- Line: 920, Name: Render
            -- upvalues: u76 (ref)
            u76(p148);
        end,

        Show = function() -- Line: 921, Name: Show
            -- upvalues: TextLabel8 (copy), TextLabel7 (copy), u34 (copy), u44 (copy), u43 (copy), InventoryChrome (ref), u76 (ref)
            TextLabel8.Text = "";
            TextLabel7.Visible = true;
            local v149 = u34.PointsLeft();
            u44.Text = v149 <= 0 and "Skills" or string.format("Skills (%d)", v149);
            local v150;

            if v149 > 0 then
                v150 = InventoryChrome.ButtonColors.Primary;
            else
                v150 = InventoryChrome.ButtonColors.Secondary;
            end;

            u43.ImageColor3 = v150;
            u76(true);
        end,

        Refresh = refresh,
        Waiting = waiting,

        Focus = function() -- Line: 928, Name: Focus
            -- upvalues: u33 (ref), u34 (copy), u35 (ref), u36 (copy), firstButton (copy), u39 (copy)
            if u33 then
                return u34.Focus();
            end;

            if u35 then
                return u36.Focus();
            end;

            return firstButton() or u39;
        end
    };
end;

return v1;