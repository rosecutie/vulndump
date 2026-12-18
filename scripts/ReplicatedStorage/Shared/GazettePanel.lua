-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script.Parent.GameAudio);
local GazetteData = require(script.Parent.GazetteData);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret4 = Color3.fromRGB(135, 184, 204);
local Color3_fromRGB_ret5 = Color3.fromRGB(26, 86, 112);
local Color3_fromRGB_ret6 = Color3.fromRGB(21, 66, 87);
local Color3_fromRGB_ret7 = Color3.fromRGB(150, 200, 218);
local u2 = {
    New = Color3.fromHex("79e35f"),
    Improved = Color3.fromHex("adf4ff"),
    Changed = Color3.fromHex("ffe08a"),
    Fixed = Color3.fromHex("ffb0a3")
};
local FONT = InventoryChrome.FONT;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local u3 = nil;

local function escape(p4: string) -- Line: 50
    return p4:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function rich(p5: string) -- Line: 55
    return p5:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>");
end;

local function corner(p6: userdata, p7: number) -- Line: 59
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p7);
    UICorner.Parent = p6;
end;

local function padding(p8: userdata, p9: number, p10: number) -- Line: 65
    local UIPadding = Instance.new("UIPadding");
    local UDim_new_ret = UDim.new(0, p9);
    local UDim_new_ret2 = UDim.new(0, p9);
    UIPadding.PaddingLeft = UDim_new_ret;
    UIPadding.PaddingRight = UDim_new_ret2;
    local UDim_new_ret3 = UDim.new(0, p10);
    local UDim_new_ret4 = UDim.new(0, p10);
    UIPadding.PaddingTop = UDim_new_ret3;
    UIPadding.PaddingBottom = UDim_new_ret4;
    UIPadding.Parent = p8;
end;

local function list(p11: userdata, p12: number) -- Line: 72
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, p12);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = p11;

    return UIListLayout;
end;

local function label(p13: userdata, p14: string, p15: string, p16: userdata, p17: number, p18) -- Line: 80
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p16;
    TextLabel.TextSize = p17;
    TextLabel.TextColor3 = p18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = true;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.Text = p15;
    TextLabel.Parent = p13;

    return TextLabel;
end;

local function stack(p19: userdata, p20: string, p21: number, p22: number) -- Line: 99
    local Frame = Instance.new("Frame");
    Frame.Name = p20;
    Frame.LayoutOrder = p21;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.Parent = p19;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, p22);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;

    return Frame;
end;

local function rule(p23: userdata, p24: number) -- Line: 111
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Rule";
    Frame.LayoutOrder = p24;
    Frame.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame.BackgroundTransparency = 0.6;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.new(1, 0, 0, 1);
    Frame.Parent = p23;
end;

local function button(p25: userdata, p26: string, p27: string, p28, p29: number, p30: number) -- Line: 123
    -- upvalues: AssetImages (copy), padding (copy), label (copy), FONT_SEMI (copy), InventoryChrome (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p26;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = p28;
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageButton.AutomaticSize = Enum.AutomaticSize.X;
    ImageButton.Size = UDim2.fromOffset(0, p29);
    ImageButton.Parent = p25;
    padding(ImageButton, 22, 0);
    local v31 = label(ImageButton, "Caption", p27, FONT_SEMI, p30, InventoryChrome.ButtonColors.Text);
    v31.RichText = false;
    v31.TextWrapped = false;
    v31.AutomaticSize = Enum.AutomaticSize.X;
    v31.Size = UDim2.new(0, 0, 1, -2);
    v31.TextYAlignment = Enum.TextYAlignment.Center;
    v31.TextStrokeTransparency = 1;
    v31.ZIndex = 2;
    local v32 = v31:Clone();
    v32.Name = "Shadow";
    v32.Position = UDim2.fromOffset(1, 1);
    v32.TextColor3 = Color3.fromRGB(4, 12, 20);
    v32.TextTransparency = 0.64;
    v32.ZIndex = 1;
    v32.Parent = ImageButton;

    return ImageButton;
end;

local function icon(p33: userdata, p34: number, p35: number) -- Line: 154
    -- upvalues: ItemAtlas (copy), ItemIcon (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Icon";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromOffset(p35, p35);
    Frame.Parent = p33;
    local v36 = ItemAtlas[p34];

    if v36 then
        ItemIcon.Draw(Frame, v36, UDim2.fromScale(1, 1));
    end;

    return Frame;
end;

local function sideRow(p37: userdata, p38: string, p39: number, p40: number) -- Line: 166
    local Frame = Instance.new("Frame");
    Frame.Name = p38;
    Frame.LayoutOrder = p39;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.Parent = p37;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Content";
    Frame2.BackgroundTransparency = 1;
    Frame2.Position = UDim2.fromOffset(p40, 0);
    Frame2.Size = UDim2.new(1, -p40, 0, 0);
    Frame2.AutomaticSize = Enum.AutomaticSize.Y;
    Frame2.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Padding = UDim.new(0, 1);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame2;

    return Frame, Frame2;
end;

local function bullet(p41: userdata, p42: number, p43: string, p44: number) -- Line: 185
    -- upvalues: sideRow (copy), label (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local v45, v46 = sideRow(p41, "Bullet", p42, 18);
    local v47 = label(v45, "Dot", "•", FONT_MEDIUM, p44, Color3_fromRGB_ret3);
    v47.AutomaticSize = Enum.AutomaticSize.None;
    v47.Size = UDim2.fromOffset(14, p44 + 4);
    v47.RichText = false;
    label(v46, "Text", p43:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, p44, Color3_fromRGB_ret2);
end;

function v1.open(u48: userdata, u49: function?, u50: table?, p51: string?) -- Line: 200
    -- upvalues: u3 (ref), GazetteData (copy), AssetImages (copy), Color3_fromRGB_ret5 (copy), padding (copy), icon (copy), label (copy), FONT (copy), Color3_fromRGB_ret (copy), InventoryChrome (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret4 (copy), button (copy), GameAudio (copy), FONT_SEMI (copy), Color3_fromRGB_ret2 (copy), sideRow (copy), FONT_BODY (copy), bullet (copy), Color3_fromRGB_ret6 (copy), u2 (copy), Color3_fromRGB_ret3 (copy), GuiService (copy), DialogMotion (copy), UserInputService (copy)
    if u3 then
        return u3;
    end;

    local u52 = GazetteData;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "Gazette";
    ScreenGui.DisplayOrder = 40;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Backdrop";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.BackgroundColor3 = Color3.fromRGB(4, 16, 24);
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Selectable = false;
    TextButton.Parent = ScreenGui;
    local Frame = Instance.new("Frame");
    Frame.Name = "Transition";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.ClipsDescendants = false;
    Frame.SelectionGroup = true;
    Frame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    Frame.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    Frame.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    Frame.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    Frame.Parent = ScreenGui;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Panel";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Active = true;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Fill";
    Frame2.Position = UDim2.fromOffset(4, 4);
    Frame2.Size = UDim2.new(1, -9, 1, -9);
    Frame2.BackgroundColor3 = Color3_fromRGB_ret5;
    Frame2.BackgroundTransparency = 0.06;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = ImageLabel;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Body";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.Parent = ImageLabel;
    padding(Frame3, 20, 16);
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Masthead";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.new(1, 0, 0, 58);
    Frame4.Parent = Frame3;
    local u53 = icon(Frame4, 2918, 46);
    u53.AnchorPoint = Vector2.new(0, 0.5);
    u53.Position = UDim2.fromScale(0, 0.5);
    local u54 = label(Frame4, "Title", "The FireflyTopia Gazette", FONT, 34, Color3_fromRGB_ret);
    u54.AutomaticSize = Enum.AutomaticSize.None;
    u54.TextWrapped = false;
    u54.TextTruncate = Enum.TextTruncate.AtEnd;
    u54.RichText = false;
    u54.ZIndex = 2;
    InventoryChrome.Shadow(u54);
    local u55 = label(Frame4, "Edition", (u52.edition .. "  ·  " .. u52.date):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_MEDIUM, 15, Color3_fromRGB_ret7);
    u55.AutomaticSize = Enum.AutomaticSize.None;
    u55.TextWrapped = false;
    u55.TextTruncate = Enum.TextTruncate.AtEnd;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Close";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("cross.png");
    ImageButton.ImageRectSize = Vector2.new(46, 44);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.AnchorPoint = Vector2.new(1, 0);
    ImageButton.Size = UDim2.fromOffset(40, 40);
    ImageButton.Position = UDim2.new(1, 6, 0, -2);
    ImageButton.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "RuleThick";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame5.BackgroundTransparency = 0.2;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame3;
    local u56 = Frame5:Clone();
    u56.Name = "RuleThin";
    u56.BackgroundTransparency = 0.55;
    u56.Parent = Frame3;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Tabs";
    Frame6.BackgroundTransparency = 1;
    Frame6.Parent = Frame3;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Parent = Frame6;

    local function page(p57: string) -- Line: 316
        -- upvalues: Color3_fromRGB_ret4 (ref), Frame3 (copy)
        local ScrollingFrame = Instance.new("ScrollingFrame");
        ScrollingFrame.Name = p57;
        ScrollingFrame.BackgroundTransparency = 1;
        ScrollingFrame.BorderSizePixel = 0;
        ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
        ScrollingFrame.ScrollBarThickness = 5;
        ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret4;
        ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
        ScrollingFrame.CanvasSize = UDim2.new();
        ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
        ScrollingFrame.Selectable = false;
        ScrollingFrame.Parent = Frame3;

        return ScrollingFrame;
    end;

    local u58 = page("FrontPage");
    local u59 = page("PatchNotes");
    local u60;

    if u50 then
        u60 = page("SongWorlds");
    else
        u60 = nil;
    end;

    local u61 = {
        FrontPage = u58,
        PatchNotes = u59
    };

    if u60 then
        u61.SongWorlds = u60;
    end;

    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Footer";
    Frame7.BackgroundTransparency = 1;
    Frame7.AnchorPoint = Vector2.new(0, 1);
    Frame7.Position = UDim2.fromScale(0, 1);
    Frame7.Parent = Frame3;
    local u62 = button(Frame7, "OK", "OK", InventoryChrome.ButtonColors.Primary, 44, 26);
    local u63 = not (p51 and u61[p51]) and "FrontPage" or p51;
    local u64 = {};
    local u65 = false;
    local u66 = false;
    local u67 = nil;

    local function styleTabs() -- Line: 351
        -- upvalues: u64 (copy), u63 (ref), InventoryChrome (ref), u61 (copy)
        for i, v in pairs(u64) do
            local v68;

            if i == u63 then
                v68 = InventoryChrome.ButtonColors.Primary;
            else
                v68 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.BackgroundColor3 = v68;
        end;

        for i, v in pairs(u61) do
            v.Visible = i == u63;
        end;
    end;

    local function showTab(p69: string) -- Line: 359
        -- upvalues: u63 (ref), GameAudio (ref), styleTabs (copy), u61 (copy)
        if u63 == p69 then
            return;
        end;

        u63 = p69;
        GameAudio.Play("InventorySelect");
        styleTabs();
        u61[p69].CanvasPosition = Vector2.zero;
    end;

    local function addTab(p70: number, u71: string, p72: string) -- Line: 367
        -- upvalues: Frame6 (copy), padding (ref), label (ref), FONT_SEMI (ref), InventoryChrome (ref), u64 (copy), u63 (ref), GameAudio (ref), styleTabs (copy), u61 (copy)
        local TextButton2 = Instance.new("TextButton");
        TextButton2.Name = u71;
        TextButton2.LayoutOrder = p70;
        TextButton2.Text = "";
        TextButton2.AutoButtonColor = false;
        TextButton2.AutomaticSize = Enum.AutomaticSize.X;
        TextButton2.Size = UDim2.fromScale(0, 1);
        TextButton2.Parent = Frame6;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 15);
        UICorner.Parent = TextButton2;
        padding(TextButton2, 14, 0);
        local v73 = label(TextButton2, "Caption", p72, FONT_SEMI, 15, InventoryChrome.ButtonColors.Text);
        v73.AutomaticSize = Enum.AutomaticSize.X;
        v73.TextStrokeTransparency = 1;
        v73.Size = UDim2.fromScale(0, 1);
        v73.TextWrapped = false;
        v73.RichText = false;
        v73.TextYAlignment = Enum.TextYAlignment.Center;
        u64[u71] = TextButton2;
        TextButton2.Activated:Connect(function() -- Line: 386
            -- upvalues: u71 (copy), u63 (ref), GameAudio (ref), styleTabs (ref), u61 (ref)
            local v74 = u71;

            if u63 == v74 then
                return;
            end;

            u63 = v74;
            GameAudio.Play("InventorySelect");
            styleTabs();
            u61[v74].CanvasPosition = Vector2.zero;
        end);
    end;

    addTab(1, "FrontPage", "Front page");

    if u50 then
        addTab(2, "SongWorlds", "Song worlds");
    end;

    addTab(3, "PatchNotes", "Patch notes");

    local function clear(p75: userdata) -- Line: 392
        for _, child in ipairs(p75:GetChildren()) do
            child:Destroy();
        end;
    end;

    local function buildFront() -- Line: 396
        -- upvalues: u58 (copy), u65 (ref), u52 (copy), label (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret2 (ref), u50 (copy), button (ref), InventoryChrome (ref), u63 (ref), GameAudio (ref), styleTabs (copy), u61 (copy), Color3_fromRGB_ret4 (ref), sideRow (ref), icon (ref), FONT_BODY (ref), Color3_fromRGB_ret7 (ref), bullet (ref), Color3_fromRGB_ret6 (ref), u2 (ref), padding (ref), FONT_SEMI (ref)
        for _, child in ipairs(u58:GetChildren()) do
            child:Destroy();
        end;

        local v76 = u65 and 16 or 18;
        local v77 = u65 and 14 or 15;
        local v78 = u65 and 19 or 21;
        local front = u52.front;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.Padding = UDim.new(0, u65 and 10 or 12);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = u58;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Lead";
        Frame8.LayoutOrder = 1;
        Frame8.BackgroundTransparency = 1;
        Frame8.Size = UDim2.fromScale(1, 0);
        Frame8.AutomaticSize = Enum.AutomaticSize.Y;
        Frame8.Parent = u58;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.Padding = UDim.new(0, 8);
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Parent = Frame8;
        label(Frame8, "Headline", front.headline:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT, u65 and 25 or 31, Color3_fromRGB_ret);

        for i, v in ipairs(front.story) do
            label(Frame8, "Paragraph" .. i, v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, v76, Color3_fromRGB_ret2).LayoutOrder = i;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "ReadNotes";
        Frame9.LayoutOrder = #front.story + 1;
        Frame9.BackgroundTransparency = 1;
        Frame9.Size = UDim2.new(1, 0, 0, u65 and 46 or 50);
        Frame9.Parent = Frame8;
        local UIListLayout4 = Instance.new("UIListLayout");
        UIListLayout4.Padding = UDim.new(0, 10);
        UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout4.Parent = Frame9;
        UIListLayout4.FillDirection = Enum.FillDirection.Horizontal;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingTop = UDim.new(0, 6);
        UIPadding.Parent = Frame9;

        if u50 then
            button(Frame9, "SongWorlds", "Song worlds", InventoryChrome.ButtonColors.Primary, u65 and 38 or 42, u65 and 17 or 19).Activated:Connect(function() -- Line: 422
                -- upvalues: u63 (ref), GameAudio (ref), styleTabs (ref), u61 (ref)
                if u63 == "SongWorlds" then
                    return;
                end;

                u63 = "SongWorlds";
                GameAudio.Play("InventorySelect");
                styleTabs();
                u61.SongWorlds.CanvasPosition = Vector2.zero;
            end);
        end;

        local v79;

        if u50 then
            v79 = InventoryChrome.ButtonColors.Secondary;
        else
            v79 = InventoryChrome.ButtonColors.Primary;
        end;

        local v80 = button(Frame9, "ReadNotes", u50 and "Patch notes" or "Read the patch notes", v79, u65 and 38 or 42, u65 and 17 or 19);
        v80.LayoutOrder = 1;
        v80.Activated:Connect(function() -- Line: 427
            -- upvalues: u63 (ref), GameAudio (ref), styleTabs (ref), u61 (ref)
            if u63 == "PatchNotes" then
                return;
            end;

            u63 = "PatchNotes";
            GameAudio.Play("InventorySelect");
            styleTabs();
            u61.PatchNotes.CanvasPosition = Vector2.zero;
        end);
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Rule";
        Frame10.LayoutOrder = 2;
        Frame10.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame10.BackgroundTransparency = 0.6;
        Frame10.BorderSizePixel = 0;
        Frame10.Size = UDim2.new(1, 0, 0, 1);
        Frame10.Parent = u58;
        local Frame11 = Instance.new("Frame");
        Frame11.Name = "Columns";
        Frame11.LayoutOrder = 3;
        Frame11.BackgroundTransparency = 1;
        Frame11.Size = UDim2.fromScale(1, 0);
        Frame11.AutomaticSize = Enum.AutomaticSize.Y;
        Frame11.Parent = u58;
        local UIListLayout5 = Instance.new("UIListLayout");
        UIListLayout5.Padding = UDim.new(0, u65 and 14 or 24);
        UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout5.Parent = Frame11;
        local v81;

        if u65 then
            v81 = Enum.FillDirection.Vertical;
        else
            v81 = Enum.FillDirection.Horizontal;
        end;

        UIListLayout5.FillDirection = v81;
        local v82;

        if u65 then
            v82 = UDim2.fromScale(1, 0);
        else
            v82 = UDim2.new(0.5, -12, 0, 0);
        end;

        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Store";
        Frame12.LayoutOrder = 1;
        Frame12.BackgroundTransparency = 1;
        Frame12.Size = UDim2.fromScale(1, 0);
        Frame12.AutomaticSize = Enum.AutomaticSize.Y;
        Frame12.Parent = Frame11;
        local UIListLayout6 = Instance.new("UIListLayout");
        UIListLayout6.Padding = UDim.new(0, 8);
        UIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout6.Parent = Frame12;
        Frame12.Size = v82;
        label(Frame12, "Heading", front.store.heading:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT, v78, Color3_fromRGB_ret);

        for i, v in ipairs(front.store.items) do
            local v83, v84 = sideRow(Frame12, "Item" .. i, i, 44);
            icon(v83, v.itemId, 34);
            label(v84, "Name", string.format("%s  <font color=\"#ffca08\">%s</font>", v.name:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), (v.price:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))), FONT_BODY, v76, Color3_fromRGB_ret);
            label(v84, "Note", v.note:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, v77, Color3_fromRGB_ret7).LayoutOrder = 1;
        end;

        label(Frame12, "Footnote", front.store.footnote:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, v77, Color3_fromRGB_ret7).LayoutOrder = #front.store.items + 1;
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "Tips";
        Frame13.LayoutOrder = 2;
        Frame13.BackgroundTransparency = 1;
        Frame13.Size = UDim2.fromScale(1, 0);
        Frame13.AutomaticSize = Enum.AutomaticSize.Y;
        Frame13.Parent = Frame11;
        local UIListLayout7 = Instance.new("UIListLayout");
        UIListLayout7.Padding = UDim.new(0, 8);
        UIListLayout7.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout7.Parent = Frame13;
        Frame13.Size = v82;
        label(Frame13, "Heading", front.tips.heading:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT, v78, Color3_fromRGB_ret);

        for i, v in ipairs(front.tips.items) do
            bullet(Frame13, i, v, v76 - 1);
        end;

        local Frame14 = Instance.new("Frame");
        Frame14.Name = "Rule";
        Frame14.LayoutOrder = 4;
        Frame14.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame14.BackgroundTransparency = 0.6;
        Frame14.BorderSizePixel = 0;
        Frame14.Size = UDim2.new(1, 0, 0, 1);
        Frame14.Parent = u58;
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "Notice";
        Frame15.LayoutOrder = 5;
        Frame15.BackgroundColor3 = Color3_fromRGB_ret6;
        Frame15.Size = UDim2.fromScale(1, 0);
        Frame15.AutomaticSize = Enum.AutomaticSize.Y;
        Frame15.Parent = u58;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 8);
        UICorner.Parent = Frame15;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.Color = u2.Fixed;
        UIStroke.Transparency = 0.55;
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Parent = Frame15;
        padding(Frame15, 12, 10);
        local v85, v86 = sideRow(Frame15, "Row", 1, 46);
        icon(v85, front.notice.itemId, 34);
        label(v86, "Heading", front.notice.heading:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_SEMI, v76, Color3_fromRGB_ret);
        label(v86, "Text", front.notice.text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, v76 - 1, Color3_fromRGB_ret2).LayoutOrder = 1;
        local Frame16 = Instance.new("Frame");
        Frame16.Name = "Signoff";
        Frame16.LayoutOrder = 6;
        Frame16.BackgroundTransparency = 1;
        Frame16.Size = UDim2.fromScale(1, 0);
        Frame16.AutomaticSize = Enum.AutomaticSize.Y;
        Frame16.Parent = u58;
        local UIListLayout8 = Instance.new("UIListLayout");
        UIListLayout8.Padding = UDim.new(0, 0);
        UIListLayout8.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout8.Parent = Frame16;

        for i, v in ipairs(front.signoff) do
            local v87 = v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>");
            local v88;

            if i == 1 then
                v88 = v76;
            else
                v88 = v77;
            end;

            local v89;

            if i == 1 then
                v89 = Color3_fromRGB_ret2;
            else
                v89 = Color3_fromRGB_ret7;
            end;

            label(Frame16, "Line" .. i, v87, FONT_MEDIUM, v88, v89).LayoutOrder = i;
        end;

        local UIPadding2 = Instance.new("UIPadding");
        UIPadding2.PaddingBottom = UDim.new(0, 6);
        UIPadding2.PaddingRight = UDim.new(0, 8);
        UIPadding2.Parent = u58;
    end;

    local function buildNotes() -- Line: 492
        -- upvalues: u59 (copy), u65 (ref), u52 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret4 (ref), padding (ref), label (ref), FONT_BODY (ref), Color3_fromRGB_ret3 (ref), FONT (ref), Color3_fromRGB_ret (ref), FONT_SEMI (ref), u2 (ref), Color3_fromRGB_ret7 (ref), bullet (ref)
        for _, child in ipairs(u59:GetChildren()) do
            child:Destroy();
        end;

        local v90 = u65 and 15 or 17;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.Padding = UDim.new(0, 10);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = u59;

        for i, v in ipairs(u52.patches) do
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Patch" .. i;
            Frame8.LayoutOrder = i;
            Frame8.BackgroundTransparency = 1;
            Frame8.Size = UDim2.fromScale(1, 0);
            Frame8.AutomaticSize = Enum.AutomaticSize.Y;
            Frame8.Parent = u59;
            local UIListLayout3 = Instance.new("UIListLayout");
            UIListLayout3.Padding = UDim.new(0, 3);
            UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout3.Parent = Frame8;
            Frame8.BackgroundTransparency = 0;
            Frame8.BackgroundColor3 = Color3_fromRGB_ret6;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 8);
            UICorner.Parent = Frame8;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret4;
            UIStroke.Transparency = 0.75;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = Frame8;
            padding(Frame8, 14, 12);
            label(Frame8, "Date", v.date:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_BODY, u65 and 14 or 15, Color3_fromRGB_ret3);
            label(Frame8, "Title", v.title:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT, u65 and 21 or 25, Color3_fromRGB_ret).LayoutOrder = 1;
            local v91 = 1;

            for _, v2 in ipairs(v.groups) do
                v91 = v91 + 1;
                local v92 = label(Frame8, v2.kind, v2.kind:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_SEMI, v90, u2[v2.kind] or Color3_fromRGB_ret7);
                v92.LayoutOrder = v91;
                local UIPadding = Instance.new("UIPadding");
                UIPadding.PaddingTop = UDim.new(0, 8);
                UIPadding.Parent = v92;

                for _, v3 in ipairs(v2.items) do
                    v91 = v91 + 1;
                    bullet(Frame8, v91, v3, v90);
                end;
            end;
        end;

        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingBottom = UDim.new(0, 6);
        UIPadding.PaddingRight = UDim.new(0, 8);
        UIPadding.Parent = u59;
    end;

    local function buildSongs() -- Line: 529
        -- upvalues: u60 (copy), u50 (copy), u65 (ref), label (ref), u52 (copy), FONT (ref), Color3_fromRGB_ret (ref), FONT_MEDIUM (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret6 (ref), icon (ref), FONT_SEMI (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret7 (ref), u66 (ref), GameAudio (ref), u67 (ref)
        if not (u60 and u50) then
            return;
        end;

        for _, child in ipairs(u60:GetChildren()) do
            child:Destroy();
        end;

        local v93 = u65 and 16 or 18;
        local UIListLayout2 = Instance.new("UIListLayout");
        UIListLayout2.Padding = UDim.new(0, u65 and 10 or 12);
        UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout2.Parent = u60;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Intro";
        Frame8.LayoutOrder = 1;
        Frame8.BackgroundTransparency = 1;
        Frame8.Size = UDim2.fromScale(1, 0);
        Frame8.AutomaticSize = Enum.AutomaticSize.Y;
        Frame8.Parent = u60;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.Padding = UDim.new(0, 8);
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Parent = Frame8;
        label(Frame8, "Headline", u52.songs.headline:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT, u65 and 25 or 31, Color3_fromRGB_ret);

        for i, v in ipairs(u52.songs.story) do
            label(Frame8, "Paragraph" .. i, v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("`([^`]+)`", "<font color=\"#ffca08\">%1</font>"), FONT_MEDIUM, v93, Color3_fromRGB_ret2).LayoutOrder = i;
        end;

        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Rule";
        Frame9.LayoutOrder = 2;
        Frame9.BackgroundColor3 = Color3_fromRGB_ret4;
        Frame9.BackgroundTransparency = 0.6;
        Frame9.BorderSizePixel = 0;
        Frame9.Size = UDim2.new(1, 0, 0, 1);
        Frame9.Parent = u60;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Worlds";
        Frame10.LayoutOrder = 3;
        Frame10.BackgroundTransparency = 1;
        Frame10.Size = UDim2.fromScale(1, 0);
        Frame10.AutomaticSize = Enum.AutomaticSize.Y;
        Frame10.Parent = u60;
        local v94 = u65 and 2 or 3;
        local v95 = u65 and 8 or 10;
        local v96 = u65 and 54 or 62;
        local UIGridLayout = Instance.new("UIGridLayout");
        UIGridLayout.CellPadding = UDim2.fromOffset(v95, v95);
        UIGridLayout.CellSize = UDim2.new(1 / v94, -v95 * (v94 - 1) / v94, 0, v96);
        UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIGridLayout.Parent = Frame10;
        local v97 = u50.counts or {};

        for i, v in ipairs(u50.names) do
            local TextButton2 = Instance.new("TextButton");
            TextButton2.Name = v;
            TextButton2.LayoutOrder = i;
            TextButton2.Text = "";
            TextButton2.AutoButtonColor = true;
            TextButton2.BackgroundColor3 = Color3_fromRGB_ret6;
            TextButton2.Parent = Frame10;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 8);
            UICorner.Parent = TextButton2;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret4;
            UIStroke.Transparency = 0.7;
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
            UIStroke.Parent = TextButton2;
            local v98 = v96 - 22;
            local v99 = icon(TextButton2, u52.songs.iconId, v98);
            v99.AnchorPoint = Vector2.new(0, 0.5);
            v99.Position = UDim2.new(0, 10, 0.5, 0);
            local v100 = v98 + 20;
            local v101 = label(TextButton2, "WorldName", v:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"), FONT_SEMI, u65 and 15 or 17, Color3_fromRGB_ret);
            v101.AutomaticSize = Enum.AutomaticSize.None;
            v101.TextWrapped = false;
            v101.TextTruncate = Enum.TextTruncate.AtEnd;
            v101.RichText = false;
            v101.Position = UDim2.new(0, v100, 0.5, u65 and -17 or -19);
            v101.Size = UDim2.new(1, -v100 - 8, 0, u65 and 19 or 21);
            local v102 = v97[v] or 0;
            local v103 = v102 <= 0 and "Tap to visit" or string.format("%d here now", v102);
            local v104;

            if v102 > 0 then
                v104 = Color3_fromRGB_ret3;
            else
                v104 = Color3_fromRGB_ret7;
            end;

            local v105 = label(TextButton2, "Status", v103, FONT_MEDIUM, u65 and 13 or 14, v104);
            v105.AutomaticSize = Enum.AutomaticSize.None;
            v105.TextWrapped = false;
            v105.RichText = false;
            v105.Position = UDim2.new(0, v100, 0.5, u65 and 2 or 3);
            v105.Size = UDim2.new(1, -v100 - 8, 0, 17);
            TextButton2.Activated:Connect(function() -- Line: 591
                -- upvalues: u66 (ref), GameAudio (ref), u67 (ref), u50 (ref), v (copy)
                if u66 then
                    return;
                end;

                GameAudio.Play("DialogClose");
                u67();
                u50.enter(v);
            end);
        end;

        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingBottom = UDim.new(0, 6);
        UIPadding.PaddingRight = UDim.new(0, 8);
        UIPadding.Parent = u60;
    end;

    local function resize() -- Line: 604
        -- upvalues: u66 (ref), ScreenGui (copy), u65 (ref), Frame (copy), Frame4 (copy), u53 (copy), u54 (copy), u55 (copy), Frame5 (copy), u56 (copy), Frame6 (copy), Frame7 (copy), u62 (copy), u61 (copy), u58 (copy), buildFront (copy), buildSongs (copy), buildNotes (copy)
        if u66 then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                AbsoluteSize = workspace_CurrentCamera.ViewportSize;
            else
                AbsoluteSize = Vector2.new(1280, 720);
            end;
        end;

        local math_min_ret = math.min(840, AbsoluteSize.X - 24);
        local math_min_ret2 = math.min(660, AbsoluteSize.Y - 24);
        local UDim2_fromOffset_ret = UDim2.fromOffset(math.max(0, math_min_ret), (math.max(0, math_min_ret2)));
        local v106 = u65;
        u65 = math_min_ret < 600 and true or math_min_ret2 < 460;
        Frame.Size = UDim2_fromOffset_ret;
        local v107 = u65 and 46 or 58;
        local v108 = u65 and 36 or 46;
        Frame4.Size = UDim2.new(1, 0, 0, v107);
        u53.Size = UDim2.fromOffset(v108, v108);
        local v109 = v108 + 12;
        u54.TextSize = u65 and 23 or 33;
        u54.Position = UDim2.fromOffset(v109, u65 and 1 or 2);
        u54.Size = UDim2.new(1, -v109 - 40, 0, u65 and 26 or 36);
        u55.TextSize = u65 and 13 or 15;
        u55.Position = UDim2.fromOffset(v109, u65 and 27 or 38);
        u55.Size = UDim2.new(1, -v109 - 40, 0, 18);
        local v110 = v107 + 6;
        Frame5.Position = UDim2.fromOffset(0, v110);
        Frame5.Size = UDim2.new(1, 0, 0, 2);
        u56.Position = UDim2.fromOffset(0, v110 + 4);
        u56.Size = UDim2.new(1, 0, 0, 1);
        local v111 = v110 + 13;
        local v112 = u65 and 28 or 30;
        Frame6.Position = UDim2.fromOffset(0, v111);
        Frame6.Size = UDim2.new(1, 0, 0, v112);
        local v113 = v111 + (v112 + 10);
        local v114 = u65 and 38 or 44;
        Frame7.Size = UDim2.new(1, 0, 0, v114);
        u62.Size = UDim2.fromOffset(0, v114);

        for _, v in ipairs({ "Caption", "Shadow" }) do
            local v115 = u62:FindFirstChild(v);

            if v115 then
                v115.TextSize = u65 and 22 or 26;
            end;
        end;

        local v116 = -(v113 + v114 + 12);

        for _, v in pairs(u61) do
            v.Position = UDim2.fromOffset(0, v113);
            v.Size = UDim2.new(1, 0, 1, v116);
        end;

        if u65 ~= v106 or #u58:GetChildren() == 0 then
            buildFront();
            buildSongs();
            buildNotes();
        end;
    end;

    local SelectedObject = GuiService.SelectedObject;
    local u117 = nil;

    u67 = function() -- Line: 662
        -- upvalues: u66 (ref), u3 (ref), u117 (ref), u48 (copy), Frame (copy), GuiService (ref), ScreenGui (copy), SelectedObject (copy), DialogMotion (ref), ImageLabel (copy), TextButton (copy), Frame2 (copy), u49 (copy)
        if u66 then
            return;
        end;

        u66 = true;
        u3 = nil;
        u117:Disconnect();

        if u48:GetAttribute("DialogVisible") ~= true then
            u48:SetAttribute("DialogOpen", nil);
        end;

        Frame.Interactable = false;

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            local v118;

            if SelectedObject and SelectedObject.Parent then
                v118 = SelectedObject;
            else
                v118 = nil;
            end;

            GuiService.SelectedObject = v118;
        end;

        DialogMotion.Close(ImageLabel, {
            shade = TextButton,
            fill = Frame2
        }, function() -- Line: 672
            -- upvalues: ScreenGui (ref)
            if ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end);

        if u49 then
            task.spawn(u49);
        end;
    end;

    u3 = u67;
    u117 = UserInputService.InputBegan:Connect(function(p119) -- Line: 679
        -- upvalues: u66 (ref), GameAudio (ref), u67 (ref)
        if u66 then
            return;
        end;

        if p119.KeyCode == Enum.KeyCode.Escape or p119.KeyCode == Enum.KeyCode.ButtonB then
            GameAudio.Play("DialogCancel");
            u67();
        end;
    end);
    u62.Activated:Connect(function() -- Line: 686
        -- upvalues: GameAudio (ref), u67 (ref)
        GameAudio.Play("DialogClose");
        u67();
    end);
    ImageButton.Activated:Connect(function() -- Line: 690
        -- upvalues: GameAudio (ref), u67 (ref)
        GameAudio.Play("DialogCancel");
        u67();
    end);
    TextButton.Activated:Connect(function() -- Line: 694
        -- upvalues: GameAudio (ref), u67 (ref)
        GameAudio.Play("DialogCancel");
        u67();
    end);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    u48:SetAttribute("DialogOpen", true);
    ScreenGui.Parent = u48;
    styleTabs();
    resize();
    GameAudio.Play("DialogOpen");
    DialogMotion.Open(ImageLabel, {
        shadeAlpha = 0.5,
        shade = TextButton,
        fill = Frame2,

        onDone = function() -- Line: 709, Name: onDone
            -- upvalues: u66 (ref), UserInputService (ref), GuiService (ref), u62 (copy)
            if not (u66 or (not UserInputService.GamepadEnabled or GuiService.SelectedObject)) then
                GuiService.SelectedObject = u62;
            end;
        end
    });

    if UserInputService.GamepadEnabled then
        task.defer(function() -- Line: 716
            -- upvalues: u66 (ref), GuiService (ref), u62 (copy)
            if not u66 then
                GuiService.SelectedObject = u62;
            end;
        end);
    end;

    return u67;
end;

return v1;