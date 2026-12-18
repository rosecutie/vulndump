-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GrowtopiaText = require(script.Parent.GrowtopiaText);
local TitledName = require(script.Parent.TitledName);
local GameAudio = require(script.Parent.GameAudio);
local ItemAtlas = require(script.Parent.ItemAtlas);
local ItemIcon = require(script.Parent.ItemIcon);
local InventoryConfig = require(script.Parent.InventoryConfig);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_EXTRA = InventoryChrome.FONT_EXTRA;
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(39, 125, 159);
local Color3_fromRGB_ret4 = Color3.fromRGB(135, 184, 204);
local Color3_fromRGB_ret5 = Color3.fromRGB(17, 44, 57);
local Color3_fromRGB_ret6 = Color3.fromRGB(19, 44, 54);
local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);

local function skin(p2: userdata, p3: string) -- Line: 87
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p3;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(9, 9, 21, 21);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Parent = p2;

    return ImageLabel;
end;

local function text(p4: userdata, p5: string, p6: string, p7, p8: number, p9: userdata?, p10: number?) -- Line: 99
    -- upvalues: FONT (copy), TitledName (copy), GrowtopiaText (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p5;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.TextWrapped = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.FontFace = p9 or FONT;
    TextLabel.TextColor3 = p7;
    TextLabel.TextSize = p8;
    TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel.TextStrokeTransparency = p10 == nil and 1 or p10;

    if TitledName.Has(p6) then
        TextLabel.RichText = true;
        TextLabel.Text = GrowtopiaText.ToRichText(p6);
    else
        TextLabel.Text = p6;
    end;

    TextLabel.Parent = p4;

    return TextLabel;
end;

local function rounded(p11: userdata, p12: string, p13, p14, p15, p16: number) -- Line: 125
    local Frame = Instance.new("Frame");
    Frame.Name = p12;
    Frame.Position = p13;
    Frame.Size = p14;
    Frame.BackgroundColor3 = p15;
    Frame.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p16);
    UICorner.Parent = Frame;
    Frame.Parent = p11;

    return Frame;
end;

local function button(p17: userdata, p18: string, p19: string, p20) -- Line: 139
    -- upvalues: AssetImages (copy), InventoryChrome (copy), text (copy), FONT (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p18;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = InventoryChrome.ButtonTint(p20);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect.new(9, 9, 22, 22);
    ImageButton.Parent = p17;
    local v21 = text(ImageButton, "Caption", p19, InventoryChrome.ButtonColors.Text, 28, FONT, 1);
    v21.AutomaticSize = Enum.AutomaticSize.None;
    v21.Position = UDim2.fromOffset(0, -1);
    v21.Size = UDim2.new(1, -3, 1, -2);
    v21.TextWrapped = false;
    v21.TextXAlignment = Enum.TextXAlignment.Center;
    v21.TextStrokeTransparency = 1;
    local v22 = v21:Clone();
    v22.Name = "Shadow";
    v22.Position = UDim2.fromOffset(1, 0);
    v22.TextColor3 = Color3.fromRGB(4, 12, 20);
    v22.TextTransparency = 0.64;
    v22.Parent = ImageButton;
    v21.ZIndex = v22.ZIndex + 1;

    return ImageButton, v21;
end;

local function render(u23: userdata, u24: table, u25: function, u26: function) -- Line: 166
    -- upvalues: UDim2_fromScale_ret (copy), skin (copy), Color3_fromRGB_ret3 (copy), text (copy), Color3_fromRGB_ret (copy), FONT_EXTRA (copy), FONT (copy), ItemAtlas (copy), ItemIcon (copy), AssetImages (copy), InventoryChrome (copy), FONT_BODY (copy), Color3_fromRGB_ret2 (copy), TitledName (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), button (copy), Color3_fromRGB_ret6 (copy), InventoryConfig (copy), GameAudio (copy), GuiService (copy), UserInputService (copy), TextService (copy), DialogMotion (copy)
    if u24.vending then
        return require(script.Parent.VendingPanel).render(u23, u24, u25, u26);
    end;

    if u24.autoclave then
        return require(script.Parent.AutoclavePanel).render(u23, u24, u25, u26);
    end;

    if u24.sewing then
        return require(script.Parent.SewingPanel).render(u23, u24, u25, u26);
    end;

    if u24.transmute then
        return require(script.Parent.TransmutePanel).render(u23, u24, u25, u26);
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "DialogRequest";
    ScreenGui.DisplayOrder = u24.overWorldMenu and 40 or 20;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;

    if u24.scrollActions or u24.overWorldMenu then
        ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Modal";
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.fromRGB(4, 16, 24);
    local v27 = u24.overWorldMenu and 0.48 or 1;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Active = true;
    Frame.SelectionGroup = true;

    if u24.overWorldMenu then
        Frame.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
        Frame.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
        Frame.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
        Frame.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    end;

    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "DialogTransition";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2_fromScale_ret;
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ClipsDescendants = false;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local u28 = skin(Frame2, u24.name);
    u28.AnchorPoint = Vector2.new(0.5, 0.5);
    u28.Position = UDim2_fromScale_ret;
    u28.Size = UDim2.new(1, -32, 1, -32);
    local u29 = false;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Fill";
    Frame3.Position = UDim2.fromOffset(4, 4);
    Frame3.Size = UDim2.new(1, -9, 1, -9);
    local v30;

    if u24.overWorldMenu then
        v30 = Color3.fromRGB(26, 86, 112);
    else
        v30 = Color3_fromRGB_ret3;
    end;

    Frame3.BackgroundColor3 = v30;
    Frame3.BackgroundTransparency = u24.overWorldMenu and 0.09 or 0.42;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u28;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Body";
    ScrollingFrame.Position = UDim2.fromOffset(20, 16);
    ScrollingFrame.Size = UDim2.new(1, -40, 1, -91);
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.Parent = u28;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 7);
    UIListLayout.Parent = ScrollingFrame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Heading";
    Frame4.LayoutOrder = 0;
    Frame4.Size = UDim2.new(1, 0, 0, 50);
    Frame4.AutomaticSize = Enum.AutomaticSize.Y;
    Frame4.BackgroundTransparency = 1;
    Frame4.Parent = ScrollingFrame;
    local v31;

    if u24.overWorldMenu then
        v31 = FONT_EXTRA;
    else
        v31 = FONT;
    end;

    local u32 = text(Frame4, "Title", u24.title, u24.titleColor or Color3_fromRGB_ret, 40, v31, 1);
    u32.Size = UDim2.new(1, 0, 0, 50);
    u32.ZIndex = 2;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.Parent = u32;
    u32.TextScaled = true;
    local v33;

    if u24.itemId then
        v33 = ItemAtlas[u24.itemId];
    else
        v33 = nil;
    end;

    if v33 then
        ItemIcon.Draw(Frame4, v33, UDim2.fromOffset(46, 46));
    elseif u24.friendIcon then
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("friend_button.png");
        ImageLabel.ImageRectOffset = Vector2.new(18, 18);
        ImageLabel.ImageRectSize = Vector2.new(109, 109);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Size = UDim2.fromOffset(46, 46);
        ImageLabel.Parent = Frame4;
    end;

    local u34 = v33 ~= nil and true or u24.friendIcon == true;

    if u34 then
        u32.Position = UDim2.fromOffset(56, 0);
        u32.Size = UDim2.new(1, -56, 0, 50);
    end;

    InventoryChrome.Shadow(u32);
    local u35 = {};
    local u36 = {};
    local u37 = {};
    local ClientSettings = require(script.Parent.ClientSettings);

    local function submit() -- Line: 290
        -- upvalues: u29 (ref), u36 (copy), u35 (copy), u37 (copy), ClientSettings (copy), u26 (copy)
        if u29 then
            return;
        end;

        for i, v in pairs(u36) do
            u35[i] = v.Text;
        end;

        for _, v in ipairs(u37) do
            local v38 = u35[v.key] == true;

            if v38 ~= v.initial then
                if v.value == nil then
                    ClientSettings.Set(v.setting, v38);
                elseif v38 then
                    ClientSettings.Set(v.setting, v.value);
                end;
            end;
        end;

        u26(u35);
    end;

    local u39 = {};
    local u40 = {};
    local u41 = {};
    local u42 = {};
    local u43 = {};
    local u44 = {};
    local u45 = {};

    for i, v in ipairs(u24.rows) do
        if v.kind == "text" then
            local v46;

            if v.itemId then
                v46 = ItemAtlas[v.itemId];
            else
                v46 = nil;
            end;

            local Frame5 = Instance.new("Frame");
            Frame5.Name = v46 and "IconText" or "TextRow";
            Frame5.LayoutOrder = i;
            Frame5.Size = UDim2.new(1, 0, 0, v46 and 32 or 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            Frame5.BackgroundTransparency = 1;
            Frame5.Parent = ScrollingFrame;

            if v46 then
                ItemIcon.Draw(Frame5, v46, UDim2.fromOffset(32, 32));
            end;

            local v47;

            if v.headline then
                if u24.overWorldMenu then
                    v47 = FONT_EXTRA;
                else
                    v47 = FONT;
                end;
            else
                v47 = FONT_BODY;
            end;

            local v48 = text(Frame5, "Text", v.text, Color3_fromRGB_ret2, v.headline and 32 or 28, v47, 1);
            v48.ZIndex = 2;

            if v46 then
                v48.Position = UDim2.fromOffset(42, 0);
                v48.Size = UDim2.new(1, -44, 0, 0);
            else
                v48.Size = UDim2.new(1, -2, 0, 0);
            end;

            v48.RichText = v.richText == true and true or TitledName.Has(v.text);
            InventoryChrome.Shadow(v48).TextTransparency = 0.55;
            u45[v48] = v.headline == true;
        elseif v.kind == "notice" then
            local v49 = v.tone ~= "info";
            local v50;

            if v49 then
                v50 = Color3.fromRGB(255, 118, 108);
            else
                v50 = Color3.fromRGB(122, 214, 240);
            end;

            local Frame5 = Instance.new("Frame");
            Frame5.Name = "NoticeRow";
            Frame5.LayoutOrder = i;
            Frame5.Size = UDim2.new(1, 0, 0, 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            Frame5.BackgroundColor3 = Color3.fromRGB(15, 42, 56);
            Frame5.BackgroundTransparency = 0.08;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame;
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Accent";
            Frame6.BackgroundColor3 = v50;
            Frame6.BorderSizePixel = 0;
            Frame6.Position = UDim2.fromOffset(0, 0);
            Frame6.Size = UDim2.new(0, 4, 1, 0);
            Frame6.ZIndex = 2;
            Frame6.Parent = Frame5;
            local v51 = v;

            for _, v2 in ipairs({
                {
                    n = "TopEdge",
                    p = UDim2.fromOffset(4, 0),
                    s = UDim2.new(1, -4, 0, 1)
                },
                {
                    n = "BotEdge",
                    p = UDim2.new(0, 4, 1, -1),
                    s = UDim2.new(1, -4, 0, 1)
                },
                {
                    n = "RightEdge",
                    p = UDim2.new(1, -1, 0, 0),
                    s = UDim2.new(0, 1, 1, 0)
                }
            }) do
                local Frame7 = Instance.new("Frame");
                Frame7.Name = v2.n;
                Frame7.BackgroundColor3 = Color3.fromRGB(84, 134, 158);
                Frame7.BackgroundTransparency = 0.35;
                Frame7.BorderSizePixel = 0;
                Frame7.Position = v2.p;
                Frame7.Size = v2.s;
                Frame7.ZIndex = 2;
                Frame7.Parent = Frame5;
            end;

            local Frame7 = Instance.new("Frame");
            Frame7.Name = "NoticeInner";
            Frame7.BackgroundTransparency = 1;
            Frame7.BorderSizePixel = 0;
            Frame7.Size = UDim2.new(1, 0, 0, 0);
            Frame7.AutomaticSize = Enum.AutomaticSize.Y;
            Frame7.ZIndex = 3;
            Frame7.Parent = Frame5;
            local UIPadding = Instance.new("UIPadding");
            UIPadding.PaddingLeft = UDim.new(0, 14);
            UIPadding.PaddingRight = UDim.new(0, 12);
            UIPadding.PaddingTop = UDim.new(0, 9);
            UIPadding.PaddingBottom = UDim.new(0, 9);
            UIPadding.Parent = Frame7;
            local v52;

            if typeof(v51.icon) == "string" and v51.icon ~= "" then
                v52 = Instance.new("ImageLabel");
                v52.Name = "NoticeIcon";
                v52.BackgroundTransparency = 1;
                v52.BorderSizePixel = 0;
                v52.Image = AssetImages.Get(v51.icon);
                v52.ScaleType = Enum.ScaleType.Fit;
                v52.ResampleMode = Enum.ResamplerMode.Pixelated;
                v52.Position = UDim2.fromOffset(0, 4);
                v52.Size = UDim2.fromOffset(24, 24);
                v52.ZIndex = 3;
                v52.Parent = Frame7;
            else
                v52 = nil;
            end;

            local Frame8 = Instance.new("Frame");
            Frame8.Name = "NoticeText";
            Frame8.BackgroundTransparency = 1;
            Frame8.BorderSizePixel = 0;
            Frame8.Position = UDim2.fromOffset(v52 and 34 or 0, 0);
            Frame8.Size = UDim2.new(1, v52 and -34 or 0, 0, 0);
            Frame8.AutomaticSize = Enum.AutomaticSize.Y;
            Frame8.ZIndex = 3;
            Frame8.Parent = Frame7;
            local UIListLayout2 = Instance.new("UIListLayout");
            UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout2.Padding = UDim.new(0, 3);
            UIListLayout2.Parent = Frame8;
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "NoticeTitleWrap";
            Frame9.LayoutOrder = 1;
            Frame9.BackgroundTransparency = 1;
            Frame9.BorderSizePixel = 0;
            Frame9.Size = UDim2.new(1, 0, 0, 0);
            Frame9.AutomaticSize = Enum.AutomaticSize.Y;
            Frame9.ZIndex = 3;
            Frame9.Parent = Frame8;
            local title = v51.title;
            local v53;

            if v49 then
                v53 = Color3.fromRGB(255, 224, 132);
            else
                v53 = Color3_fromRGB_ret;
            end;

            local v54 = text(Frame9, "NoticeTitle", title, v53, 20, FONT, 1);
            v54.Size = UDim2.new(1, -2, 0, 0);
            v54.ZIndex = 4;
            InventoryChrome.Shadow(v54).TextTransparency = 0.55;
            local v55 = text(Frame8, "NoticeBody", v51.text, Color3.fromRGB(214, 236, 248), 16, FONT_BODY, 1);
            v55.LayoutOrder = 2;
            v55.Size = UDim2.new(1, -2, 0, 0);
            v55.ZIndex = 3;
            table.insert(u42, {
                title = v54,
                body = v55,
                icon = v52,
                bodyStack = Frame8
            });
        elseif v.kind == "image" then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "ImageRow";
            Frame5.BackgroundTransparency = 1;
            Frame5.LayoutOrder = i;
            Frame5.Size = UDim2.new(1, 0, 0, 120);
            Frame5.Parent = ScrollingFrame;
            local UDim2_fromScale_ret2 = UDim2.fromScale(0.5, 0.5);
            local UDim2_new_ret = UDim2.new(1, -16, 1, 0);
            local Color3_fromRGB_ret7 = Color3.fromRGB(252, 245, 229);
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "ArtworkBackground";
            Frame6.Position = UDim2_fromScale_ret2;
            Frame6.Size = UDim2_new_ret;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame6.BorderSizePixel = 0;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 8);
            UICorner.Parent = Frame6;
            Frame6.Parent = Frame5;
            Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
            UIAspectRatioConstraint.AspectRatio = v.aspectRatio;
            UIAspectRatioConstraint.Parent = Frame6;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Artwork";
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = AssetImages.Get(v.asset);
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel.Size = UDim2.new(1, -24, 1, -16);
            ImageLabel.ScaleType = Enum.ScaleType.Fit;
            ImageLabel.Parent = Frame6;
        elseif v.kind == "spacer" then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Spacer";
            Frame5.LayoutOrder = i;
            Frame5.BackgroundTransparency = 1;
            Frame5.Size = UDim2.fromOffset(0, 12);
            Frame5.Parent = ScrollingFrame;
        elseif v.kind == "progress" then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "LevelProgress";
            Frame5.LayoutOrder = i;
            Frame5.BackgroundTransparency = 1;
            Frame5.Size = UDim2.new(1, 0, 0, 32);
            Frame5.Parent = ScrollingFrame;
            local UIListLayout2 = Instance.new("UIListLayout");
            UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
            UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
            UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
            UIListLayout2.Padding = UDim.new(0, 8);
            UIListLayout2.Parent = Frame5;
            local v56 = text(Frame5, "Level", v.label or "Level " .. v.level, Color3_fromRGB_ret, 20, FONT_BODY, 1);
            v56.Size = UDim2.fromOffset(0, 28);
            v56.AutomaticSize = Enum.AutomaticSize.X;
            v56.TextWrapped = false;
            local UDim2_fromOffset_ret = UDim2.fromOffset(0, 0);
            local UDim2_new_ret = UDim2.new(0.28, 0, 0, 16);
            local Color3_new_ret = Color3.new();
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Track";
            Frame6.Position = UDim2_fromOffset_ret;
            Frame6.Size = UDim2_new_ret;
            Frame6.BackgroundColor3 = Color3_new_ret;
            Frame6.BorderSizePixel = 0;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 0);
            UICorner.Parent = Frame6;
            Frame6.Parent = Frame5;
            Frame6.LayoutOrder = 1;
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(2, 2);
            local UDim2_new_ret2 = UDim2.new(1, -4, 1, -4);
            local Color3_new_ret2 = Color3.new();
            local Frame7 = Instance.new("Frame");
            Frame7.Name = "Interior";
            Frame7.Position = UDim2_fromOffset_ret2;
            Frame7.Size = UDim2_new_ret2;
            Frame7.BackgroundColor3 = Color3_new_ret2;
            Frame7.BorderSizePixel = 0;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 0);
            UICorner2.Parent = Frame7;
            Frame7.Parent = Frame6;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(0, 0);
            local UDim2_fromScale_ret2 = UDim2.fromScale(math.clamp(v.current / v.goal, 0, 1), 1);
            local v57 = v.fill or Color3_fromRGB_ret;
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Fill";
            Frame8.Position = UDim2_fromOffset_ret3;
            Frame8.Size = UDim2_fromScale_ret2;
            Frame8.BackgroundColor3 = v57;
            Frame8.BorderSizePixel = 0;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, 0);
            UICorner3.Parent = Frame8;
            Frame8.Parent = Frame7;
            local v58 = text(Frame5, "Experience", v.caption or string.format("(%d/%d)", v.current, v.goal), Color3_fromRGB_ret, 20, FONT_BODY, 1);
            v58.LayoutOrder = 2;
            v58.Size = UDim2.fromOffset(0, 28);
            v58.AutomaticSize = Enum.AutomaticSize.X;
            v58.TextWrapped = false;
        elseif v.kind == "input" then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = v.key .. "Field";
            Frame5.BackgroundTransparency = 1;
            local math_max_ret = math.max(1, v.lines or 1);
            local v59 = (math_max_ret - 1) * 30 + 49;
            local v60;

            if v.width then
                v60 = UDim2.fromOffset(v.width + 10, v59);
            else
                v60 = UDim2.new(1, 0, 0, v59);
            end;

            Frame5.Size = v60;
            Frame5.ClipsDescendants = true;
            Frame5.LayoutOrder = i;
            Frame5.Parent = ScrollingFrame;
            local UDim2_fromOffset_ret = UDim2.fromOffset(10, 2);
            local UDim2_new_ret = UDim2.new(1, -10, 1, -2);
            local Color3_fromRGB_ret7 = Color3.fromRGB(4, 12, 17);
            local Frame6 = Instance.new("Frame");
            Frame6.Name = "Shadow";
            Frame6.Position = UDim2_fromOffset_ret;
            Frame6.Size = UDim2_new_ret;
            Frame6.BackgroundColor3 = Color3_fromRGB_ret7;
            Frame6.BorderSizePixel = 0;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0, 6);
            UICorner.Parent = Frame6;
            Frame6.Parent = Frame5;
            local UDim2_fromOffset_ret2 = UDim2.fromOffset(8, 0);
            local UDim2_new_ret2 = UDim2.new(1, -10, 1, -3);
            local Frame7 = Instance.new("Frame");
            Frame7.Name = "Bezel";
            Frame7.Position = UDim2_fromOffset_ret2;
            Frame7.Size = UDim2_new_ret2;
            Frame7.BackgroundColor3 = Color3_fromRGB_ret4;
            Frame7.BorderSizePixel = 0;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0, 6);
            UICorner2.Parent = Frame7;
            Frame7.Parent = Frame5;
            local UDim2_fromOffset_ret3 = UDim2.fromOffset(4, 4);
            local UDim2_new_ret3 = UDim2.new(1, -8, 1, -8);
            local Frame8 = Instance.new("Frame");
            Frame8.Name = "Recess";
            Frame8.Position = UDim2_fromOffset_ret3;
            Frame8.Size = UDim2_new_ret3;
            Frame8.BackgroundColor3 = Color3_fromRGB_ret5;
            Frame8.BorderSizePixel = 0;
            local UICorner3 = Instance.new("UICorner");
            UICorner3.CornerRadius = UDim.new(0, 3);
            UICorner3.Parent = Frame8;
            Frame8.Parent = Frame7;
            local UDim2_fromOffset_ret4 = UDim2.fromOffset(2, 2);
            local UDim2_new_ret4 = UDim2.new(1, -3, 1, -3);
            local Frame9 = Instance.new("Frame");
            Frame9.Name = "Face";
            Frame9.Position = UDim2_fromOffset_ret4;
            Frame9.Size = UDim2_new_ret4;
            Frame9.BackgroundColor3 = Color3_fromRGB_ret3;
            Frame9.BorderSizePixel = 0;
            local UICorner4 = Instance.new("UICorner");
            UICorner4.CornerRadius = UDim.new(0, 2);
            UICorner4.Parent = Frame9;
            Frame9.Parent = Frame8;
            local TextBox = Instance.new("TextBox");
            TextBox.Name = v.key;
            TextBox.Position = UDim2.fromOffset(18, 0);
            TextBox.Size = UDim2.new(1, -24, 1, -3);
            TextBox.BackgroundTransparency = 1;
            TextBox.ClearTextOnFocus = false;
            TextBox.FontFace = FONT_BODY;
            TextBox.TextSize = 34;
            TextBox.TextColor3 = Color3_fromRGB_ret;
            TextBox.TextStrokeTransparency = 1;
            TextBox.TextXAlignment = Enum.TextXAlignment.Left;

            if math_max_ret > 1 then
                TextBox.Position = UDim2.fromOffset(18, 8);
                TextBox.Size = UDim2.new(1, -30, 1, -17);
                TextBox.TextSize = 26;
                TextBox.TextWrapped = true;
                TextBox.TextYAlignment = Enum.TextYAlignment.Top;
            end;

            TextBox.Text = v.value;
            TextBox.Parent = Frame5;
            local maxLength = v.maxLength;

            if maxLength then
                TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 540
                    -- upvalues: TextBox (copy), maxLength (copy)
                    local utf8_offset_ret = utf8.offset(TextBox.Text, maxLength + 1);

                    if utf8_offset_ret then
                        TextBox.Text = TextBox.Text:sub(1, utf8_offset_ret - 1);
                    end;
                end);
            end;

            TextBox.FocusLost:Connect(function(p61) -- Line: 545
                -- upvalues: submit (copy)
                if p61 then
                    submit();
                end;
            end);
            TextBox.ReturnPressedFromOnScreenKeyboard:Connect(submit);
            u36[v.key] = TextBox;
            table.insert(u43, TextBox);
        elseif v.kind == "checkbox" then
            u35[v.key] = v.checked;
            local TextButton = Instance.new("TextButton");
            TextButton.Name = v.key;
            TextButton.Size = UDim2.new(1, 0, 0, 44);
            TextButton.AutomaticSize = Enum.AutomaticSize.Y;
            TextButton.LayoutOrder = i;
            TextButton.BackgroundTransparency = 1;
            TextButton.Text = "";
            TextButton.Parent = ScrollingFrame;
            local u62 = ItemIcon.Sprite(TextButton, "checkbox.png", Vector2.new(v.checked and 32 or 0, 0), 32, UDim2.fromOffset(32, 32));
            u62.Name = "Box";
            u62.Position = UDim2.fromOffset(0, 6);
            local v63 = 42;
            local v64;

            if v.itemId then
                v64 = ItemAtlas[v.itemId];
            else
                v64 = nil;
            end;

            if v64 then
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Icon";
                Frame5.BackgroundTransparency = 1;
                Frame5.Position = UDim2.fromOffset(40, 4);
                Frame5.Size = UDim2.fromOffset(36, 36);
                Frame5.Parent = TextButton;
                ItemIcon.Draw(Frame5, v64, UDim2.fromScale(1, 1));
                v63 = 84;
            end;

            local v65 = text(TextButton, "Caption", v.text, Color3_fromRGB_ret2, 28, FONT_BODY, 1);
            v65.Position = UDim2.fromOffset(v63, 0);
            v65.Size = UDim2.new(1, -(v63 + 2), 0, 44);
            v65.ZIndex = 2;
            InventoryChrome.Shadow(v65).TextTransparency = 0.55;
            table.insert(u40, v65);
            local key = v.key;
            local group = v.group;

            if group then
                table.insert(u41, {
                    key = key,
                    box = u62,
                    group = group
                });
            end;

            if v.setting then
                table.insert(u37, {
                    initial = false,
                    key = key,
                    box = u62,
                    setting = v.setting,
                    value = v.settingValue,
                    min = v.settingMin or 0,
                    group = group
                });
            end;

            local function toggle() -- Line: 593
                -- upvalues: group (copy), u35 (copy), key (copy), u41 (copy), u62 (copy)
                if group then
                    if u35[key] == true then
                        return;
                    end;

                    for _, v2 in ipairs(u41) do
                        if v2.group == group then
                            u35[v2.key] = v2.key == key;
                            v2.box.ImageRectOffset = Vector2.new(v2.key == key and 32 or 0, 0);
                        end;
                    end;

                    return;
                end;

                local v66 = u35[key] ~= true;
                u35[key] = v66;
                u62.ImageRectOffset = Vector2.new(v66 and 32 or 0, 0);
            end;

            TextButton.Activated:Connect(toggle);
            u44[TextButton] = toggle;
            table.insert(u43, TextButton);
        elseif v.kind == "submit" then
            local v67, v68 = button(ScrollingFrame, v.key, v.text, v.color or InventoryChrome.ButtonColors.Secondary);
            v67.LayoutOrder = i;
            v68.TextScaled = true;
            v67.Shadow.TextScaled = true;
            u39[v67] = v68;
            local key = v.key;

            local function submitAction() -- Line: 620
                -- upvalues: u35 (copy), key (copy), submit (copy)
                u35[key] = true;
                submit();
                u35[key] = nil;
            end;

            v67.Activated:Connect(submitAction);
            u44[v67] = submitAction;
            table.insert(u43, v67);
        elseif v.kind == "items" then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = v.key .. "Grid";
            Frame5.LayoutOrder = i;
            Frame5.BackgroundTransparency = 1;
            Frame5.Size = UDim2.fromScale(1, 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            Frame5.Parent = ScrollingFrame;
            local UIGridLayout = Instance.new("UIGridLayout");
            UIGridLayout.CellSize = UDim2.fromOffset(64, 64);
            UIGridLayout.CellPadding = UDim2.fromOffset(6, 6);
            UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
            UIGridLayout.Parent = Frame5;
            local key = v.key;

            for i2, v2 in ipairs(v.items) do
                local v69 = ItemAtlas[v2.id];

                if v69 then
                    local ImageButton = Instance.new("ImageButton");
                    ImageButton.Name = tostring(v2.id);
                    ImageButton.LayoutOrder = i2;
                    ImageButton.BackgroundTransparency = 1;
                    ImageButton.Image = "";
                    ImageButton.Parent = Frame5;
                    local Frame6 = Instance.new("Frame");
                    Frame6.BackgroundColor3 = Color3_fromRGB_ret6;
                    Frame6.BorderSizePixel = 0;
                    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
                    Frame6.Position = UDim2.fromScale(0.5, 0.5);
                    Frame6.Size = UDim2.fromScale(0.84, 0.84);
                    Frame6.Parent = ImageButton;
                    local _, _, v70 = InventoryConfig.Category(v69);
                    local v71 = ItemIcon.Sprite(ImageButton, "gui_itembox.png", Vector2.new(v70 % 3, v70 // 3) * 40, 40, UDim2.fromScale(1, 1));
                    v71.AnchorPoint = Vector2.new(0.5, 0.5);
                    v71.Position = UDim2.fromScale(0.5, 0.5);
                    local v72 = v69.seed and 0.45 or 0.73;
                    ItemIcon.Draw(ImageButton, v69, UDim2.fromScale(v72, v72), true);
                    local v73 = text(ImageButton, "Count", tostring(v2.count), Color3_fromRGB_ret, 16, InventoryChrome.COUNT_FONT, 1);
                    v73.AutomaticSize = Enum.AutomaticSize.None;
                    v73.TextWrapped = false;
                    v73.AnchorPoint = Vector2.new(0, 1);
                    v73.Position = UDim2.new(0, 2, 1, -3);
                    v73.Size = UDim2.new(1, -7, 0, 18);
                    v73.TextXAlignment = Enum.TextXAlignment.Right;
                    v73.TextStrokeTransparency = 1;
                    v73.ZIndex = 4;
                    InventoryChrome.CountShadow(v73);

                    if v2.bound == true then
                        local v74 = InventoryChrome.Icon(ImageButton, "keepsake");
                        v74.Name = "BoundMark";
                        v74.AnchorPoint = Vector2.new(1, 0);
                        v74.Size = UDim2.fromScale(0.28, 0.28);
                        v74.Position = UDim2.fromScale(0.94, 0.06);
                        v74.ZIndex = 4;
                    end;

                    local u75 = tostring(v2.id);

                    local function pick() -- Line: 684
                        -- upvalues: GameAudio (ref), u35 (copy), key (copy), u75 (copy), submit (copy)
                        GameAudio.Play("InventorySelect");
                        u35[key] = u75;
                        submit();
                        u35[key] = nil;
                    end;

                    ImageButton.Activated:Connect(pick);
                    u44[ImageButton] = pick;
                    table.insert(u43, ImageButton);
                end;
            end;
        end;
    end;

    for _, v in ipairs(u37) do
        local v76 = ClientSettings.Get(v.setting);
        local v77 = v76 == true;
        local v78;

        if v.value == nil or typeof(v76) ~= "number" then
            v78 = v;
        else
            v77 = v.min <= v76;
            v78 = v;

            for _, v2 in ipairs(u37) do
                if v2.group == v78.group and (v2.min > v78.min and v2.min <= v76) then
                    v77 = false;
                end;
            end;
        end;

        v78.initial = v77;
        u35[v78.key] = v77;
        v78.box.ImageRectOffset = Vector2.new(v77 and 32 or 0, 0);
    end;

    local u79 = text(ScrollingFrame, "Feedback", "", Color3_fromRGB_ret, 20, FONT_BODY, 1);
    u79.LayoutOrder = #u24.rows + 1;
    u79.Visible = false;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Actions";
    Frame5.BackgroundTransparency = 1;
    Frame5.Position = UDim2.new(0, 20, 1, -63);
    Frame5.Size = UDim2.new(1, -40, 0, 50);
    Frame5.LayoutOrder = #u24.rows + 2;
    local v80;

    if u24.scrollActions then
        v80 = ScrollingFrame;
    else
        v80 = u28;
    end;

    Frame5.Parent = v80;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 16);
    UIListLayout2.Parent = Frame5;
    local u81, u82 = button(Frame5, "Cancel", u24.cancel, InventoryChrome.ButtonColors.Secondary);
    u81.Activated:Connect(u25);
    u44[u81] = u25;
    local u83, u84 = button(Frame5, "Confirm", u24.confirm, InventoryChrome.ButtonColors.Primary);
    u83.LayoutOrder = 1;
    u83.Activated:Connect(submit);
    u44[u83] = submit;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Close";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("cross.png");
    ImageButton.ImageRectSize = Vector2.new(46, 44);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.Size = UDim2.fromOffset(44, 44);
    ImageButton.Position = UDim2.new(1, -34, 0, -11);
    ImageButton.Parent = u28;
    ImageButton.Activated:Connect(u25);
    u44[ImageButton] = u25;
    ImageButton.Visible = not (u24.overWorldMenu and u24.scrollActions);
    u81.Visible = u24.cancel ~= "";

    if u81.Visible then
        table.insert(u43, u81);
    end;

    u83.Visible = u24.confirm ~= "";

    if u83.Visible then
        table.insert(u43, u83);
    end;

    if ImageButton.Visible then
        table.insert(u43, ImageButton);
    end;

    local SelectedObject = GuiService.SelectedObject;
    local u94 = UserInputService.InputBegan:Connect(function(p85, p86) -- Line: 755
        -- upvalues: u29 (ref), Frame2 (copy), UserInputService (ref), GuiService (ref), u25 (copy), u24 (copy), u43 (copy), u44 (copy), u83 (copy), submit (copy)
        if u29 or not Frame2.Visible then
            return;
        end;

        local FocusedTextBox = UserInputService:GetFocusedTextBox();
        local SelectedObject2 = GuiService.SelectedObject;

        if p85.KeyCode == Enum.KeyCode.Escape then
            u25();

            return;
        end;

        if u24.overWorldMenu and p85.KeyCode == Enum.KeyCode.ButtonB then
            task.defer(u25);

            return;
        end;

        if p85.KeyCode == Enum.KeyCode.Tab and #u43 > 0 then
            local v87 = FocusedTextBox or SelectedObject2;
            local v88;

            if v87 then
                v88 = table.find(u43, v87);
            else
                v88 = nil;
            end;

            local v89 = v88 or 0;
            local v90 = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift);
            local v91;

            if v89 == 0 then
                v91 = v90 and #u43 or 1;
            else
                v91 = (v89 - 1 + (v90 and -1 or 1)) % #u43 + 1;
            end;

            local v92 = u43[v91];

            if FocusedTextBox then
                FocusedTextBox:ReleaseFocus();
            end;

            GuiService.SelectedObject = v92;

            if v92:IsA("TextBox") then
                v92:CaptureFocus();
            end;
        elseif not (p86 or (FocusedTextBox or p85.KeyCode ~= Enum.KeyCode.Return and p85.KeyCode ~= Enum.KeyCode.KeypadEnter)) then
            local v93;

            if SelectedObject2 then
                v93 = u44[SelectedObject2];
            else
                v93 = nil;
            end;

            if v93 then
                v93();

                return;
            end;

            if u83.Visible then
                submit();

                return;
            end;

            if u24.overWorldMenu then
                u25();
            end;
        end;
    end);
    local v95 = v27 < 1;
    local u96 = {};
    local v97;

    if v95 then
        v97 = Frame;
    else
        v97 = nil;
    end;

    u96.shade = v97;

    if not v95 then
        v27 = nil;
    end;

    u96.shadeAlpha = v27;
    u96.fill = Frame3;

    function u96.onDone() -- Line: 786
        -- upvalues: u29 (ref), GuiService (ref), SelectedObject (copy), u24 (copy), UserInputService (ref), u43 (copy)
        if u29 then
            return;
        end;

        if not GuiService.SelectedObject and (SelectedObject and not u24.overWorldMenu or u24.overWorldMenu and UserInputService.GamepadEnabled) then
            GuiService.SelectedObject = u43[1];
        end;
    end;

    local u98 = {};

    if not v95 then
        Frame = nil;
    end;

    u98.shade = Frame;
    u98.fill = Frame3;

    local function resize() -- Line: 800
        -- upvalues: u29 (ref), ScreenGui (copy), u24 (copy), u81 (copy), u83 (copy), Frame4 (copy), u32 (copy), u34 (copy), UITextSizeConstraint (copy), u45 (copy), u42 (copy), u40 (copy), u36 (copy), u39 (copy), TextService (ref), u82 (copy), u84 (copy), UIListLayout2 (copy), Frame5 (copy), ScrollingFrame (copy), UIListLayout (copy), Frame2 (copy)
        if u29 then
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

        local v99 = u24.overTitleMenu and 670 or 1000;
        local v100 = AbsoluteSize.X * 0.77;
        local math_min_ret = math.min(460, AbsoluteSize.X - 32);
        local math_max_ret = math.max(v100, math_min_ret);
        local math_min_ret2 = math.min(v99, math_max_ret);
        local u101 = math_min_ret2 < 550 and true or AbsoluteSize.Y < 420;
        local v102 = u101 and 50 or 60;
        local u103;

        if u24.scrollActions then
            local math_round_ret = math.round(AbsoluteSize.Y * 0.097);
            u103 = math.clamp(math_round_ret, 48, 66);
        else
            u103 = u101 and 48 or 66;
        end;

        local v104 = u101 and 16 or 22;
        local v105 = u101 and 13 or 18;
        local v106 = v104 + v105 + (not (not u24.scrollActions and (u81.Visible or u83.Visible)) and 0 or u103 + 9);
        Frame4.Size = UDim2.new(1, 0, 0, v102);
        u32.Size = UDim2.new(1, u34 and -56 or 0, 0, v102);
        UITextSizeConstraint.MaxTextSize = u101 and 26 or 48;

        for i, v in pairs(u45) do
            local v107;

            if v then
                v107 = u101 and 24 or 32;
            else
                v107 = u101 and 20 or 28;
            end;

            i.TextSize = v107;
        end;

        for _, v in ipairs(u42) do
            v.title.TextSize = u101 and 16 or 21;
            v.body.TextSize = u101 and 14 or 17;

            if v.icon then
                local v108 = u101 and 20 or 24;
                v.icon.Size = UDim2.fromOffset(v108, v108);
                local v109 = v108 + 10;
                v.bodyStack.Position = UDim2.fromOffset(v109, 0);
                v.bodyStack.Size = UDim2.new(1, -v109, 0, 0);
            end;
        end;

        local v110 = u101 and 20 or 28;

        for _, v in ipairs(u40) do
            v.TextSize = v110;
        end;

        for _, v in pairs(u36) do
            local v111;

            if v.TextWrapped then
                v111 = u101 and 20 or 26;
            else
                v111 = u101 and 28 or 34;
            end;

            v.TextSize = v111;
        end;

        local u112 = u101 and 26 or 40;

        for i, v in pairs(u39) do
            local TextSize = TextService:GetTextSize(v.Text, u112, Enum.Font.GothamBold, Vector2.new(2000, u103));
            local v113 = math.ceil(TextSize.X) + 22;
            local math_max_ret2 = math.max(48, v113);
            local math_min_ret3 = math.min(math_min_ret2 - 50, math_max_ret2);
            i.Size = UDim2.fromOffset(math.max(1, math_min_ret3), u103);
            local v114 = v;

            for _, child in ipairs(i:GetChildren()) do
                if child:IsA("TextLabel") then
                    child.Size = UDim2.new(1, -14, 1, -6);
                    child.Position = UDim2.fromOffset(child == v114 and 6 or 7, child == v114 and 1 or 2);
                    local v115 = child:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint");
                    v115.MaxTextSize = u112;
                    v115.Parent = child;
                end;
            end;
        end;

        local function sizeButton(p116: userdata, p117: userdata) -- Line: 858
            -- upvalues: u112 (copy), TextService (ref), math_min_ret2 (copy), u103 (copy), u101 (copy)
            p117.TextSize = u112;
            local TextSize = TextService:GetTextSize(p117.Text, u112, Enum.Font.GothamBold, Vector2.new(math_min_ret2, u103));
            p116:FindFirstChild("Shadow").TextSize = u112;
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_ceil_ret = math.ceil(TextSize.X);
            p116.Size = UDim2_fromOffset(math.max(48, math_ceil_ret + (u101 and 30 or 44)), u103);
        end;

        sizeButton(u81, u82);
        sizeButton(u83, u84);
        UIListLayout2.Padding = UDim.new(0, u101 and 14 or 36);

        if u24.scrollActions then
            Frame5.Size = UDim2.new(1, 0, 0, u103);
        else
            Frame5.Position = UDim2.new(0, 20, 1, -u103 - v105);
            Frame5.Size = UDim2.new(1, -40, 0, u103);
        end;

        ScrollingFrame.Position = UDim2.fromOffset(20, v104);
        ScrollingFrame.Size = UDim2.new(1, -40, 1, -v106);
        local v118;

        if u24.overWorldMenu and u24.scrollActions then
            v118 = AbsoluteSize.Y * 0.8;
        else
            v118 = AbsoluteSize.Y - 34;
        end;

        local v119 = math.ceil(UIListLayout.AbsoluteContentSize.Y) + v106 + 1;
        local math_min_ret3 = math.min(v119, v118);
        local UDim2_fromOffset_ret = UDim2.fromOffset(math.max(0, math_min_ret2) + 32, math.max(0, math_min_ret3) + 32);

        if Frame2.Size == UDim2_fromOffset_ret then
            return;
        end;

        Frame2.Size = UDim2_fromOffset_ret;
    end;

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(resize);
    ScreenGui.Destroying:Once(function() -- Line: 885
        -- upvalues: DialogMotion (ref), u28 (copy), u94 (copy)
        DialogMotion.Stop(u28);
        u94:Disconnect();
    end);
    ScreenGui.Parent = u23;
    GuiService.SelectedObject = nil;
    resize();

    return {
        showError = function(p120: string) -- Line: 892, Name: showError
            -- upvalues: u79 (copy), ScrollingFrame (copy)
            u79.Text = p120;
            u79.Visible = true;
            task.defer(function() -- Line: 895
                -- upvalues: ScrollingFrame (ref)
                if ScrollingFrame.Parent then
                    ScrollingFrame.CanvasPosition = Vector2.new(0, ScrollingFrame.AbsoluteCanvasSize.Y);
                end;
            end);
        end,

        enter = function() -- Line: 899, Name: enter
            -- upvalues: u29 (ref), Frame2 (copy), UDim2_fromScale_ret (ref), u28 (copy), resize (copy), DialogMotion (ref), u96 (copy), SelectedObject (copy), u24 (copy), UserInputService (ref), GuiService (ref), u43 (copy)
            if u29 then
                return;
            end;

            Frame2.Position = UDim2_fromScale_ret;
            Frame2.Visible = true;
            u28.Visible = true;
            resize();
            DialogMotion.Open(u28, u96);

            if SelectedObject and not u24.overWorldMenu or u24.overWorldMenu and UserInputService.GamepadEnabled then
                GuiService.SelectedObject = u43[1];
            end;
        end,

        exit = function(u121: function) -- Line: 910, Name: exit
            -- upvalues: u29 (ref), Frame2 (copy), ScrollingFrame (copy), UserInputService (ref), u28 (copy), GuiService (ref), ScreenGui (copy), SelectedObject (copy), u23 (copy), DialogMotion (ref), u98 (copy)
            if u29 then
                return;
            end;

            u29 = true;
            Frame2.Interactable = false;
            ScrollingFrame.ScrollingEnabled = false;
            local FocusedTextBox = UserInputService:GetFocusedTextBox();

            if FocusedTextBox and FocusedTextBox:IsDescendantOf(u28) then
                FocusedTextBox:ReleaseFocus();
            end;

            local u122 = false;

            local function finish() -- Line: 921
                -- upvalues: u122 (ref), GuiService (ref), ScreenGui (ref), SelectedObject (ref), u23 (ref), u121 (copy)
                if u122 then
                    return;
                end;

                u122 = true;
                local SelectedObject2 = GuiService.SelectedObject;
                local v123 = not SelectedObject2 or SelectedObject2:IsDescendantOf(ScreenGui);

                if ScreenGui.Parent then
                    ScreenGui:Destroy();
                end;

                if v123 and (SelectedObject and SelectedObject:IsDescendantOf(u23)) then
                    GuiService.SelectedObject = SelectedObject;
                end;

                u121();
            end;

            DialogMotion.Close(u28, u98, finish);
            task.delay(DialogMotion.CLOSE_DURATION + 0.5, finish);
        end
    };
end;

function v1.mount(u124: userdata, p125: userdata, u126: userdata, u127: function?) -- Line: 938
    -- upvalues: UserInputService (copy), render (copy), GameAudio (copy)
    local u128 = nil;
    local u129 = nil;
    local u130 = false;

    local function contextMatches(p131: table) -- Line: 943
        -- upvalues: u124 (copy)
        local v132 = u124:GetAttribute("WorldMenuOpen") == true;

        if p131.overWorldMenu == true == v132 then
            return not v132 and true or u124:GetAttribute(p131.overTitleMenu and "TitleMenuActive" or "WorldSelectorActive") == true;
        end;

        return false;
    end;

    local u133 = nil;

    local function show(u134: table) -- Line: 952
        -- upvalues: u124 (copy), UserInputService (ref), render (ref), u128 (ref), u133 (ref), u126 (copy), GameAudio (ref), u129 (ref), u130 (ref), u127 (copy)
        local spec = u134.spec;
        u124:SetAttribute("DialogOpen", true);
        local FocusedTextBox = UserInputService:GetFocusedTextBox();

        if FocusedTextBox then
            FocusedTextBox:ReleaseFocus();
        end;

        local v136 = render(u124, spec, function() -- Line: 957
            -- upvalues: u128 (ref), u134 (copy), u133 (ref), u126 (ref)
            if u128 ~= u134 or u134.waiting then
                return;
            end;

            u128 = nil;
            u133("DialogCancel");
            u126:FireServer(u134.id, false);
        end, function(p135) -- Line: 962
            -- upvalues: u128 (ref), u134 (copy), GameAudio (ref), u126 (ref), u129 (ref), u130 (ref)
            if u128 ~= u134 or u134.waiting then
                return;
            end;

            u134.waiting = true;
            GameAudio.Play("DialogClose");
            u126:FireServer(u134.id, true, p135);
            task.delay(10, function() -- Line: 969
                -- upvalues: u128 (ref), u134 (ref), u129 (ref), u130 (ref)
                if u128 ~= u134 or not (u134.waiting and (u129 ~= nil and not u130)) then
                    return;
                end;

                u134.waiting = false;
                u129.showError("The server didn\'t answer. Try again, or close this.");
            end);
        end);
        u129 = v136;
        local v137 = spec.keepInventoryOpen == true;
        local v138 = u124:GetAttribute("DialogVisible") == true;
        local v139 = u124:GetAttribute("DialogKeepInventory") == true;
        u124:SetAttribute("DialogKeepInventory", v137 and true or nil);

        if u127 and not (spec.overWorldMenu or v138 and (not v139 or v137)) then
            u127(v137);
        end;

        u124:SetAttribute("DialogVisible", true);
        GameAudio.Play("DialogOpen");
        v136.enter();
    end;

    u133 = function(p140: string?) -- Line: 988
        -- upvalues: u130 (ref), u129 (ref), GameAudio (ref), u133 (ref), u128 (ref), show (copy), u124 (copy)
        if u130 then
            return;
        end;

        local v141 = u129;

        if v141 then
            u130 = true;

            if p140 then
                GameAudio.Play(p140);
            end;

            v141.exit(function() -- Line: 994
                -- upvalues: u129 (ref), u130 (ref), u133 (ref)
                u129 = nil;
                u130 = false;
                u133(nil);
            end);

            return;
        end;

        if u128 then
            show(u128);

            return;
        end;

        u124:SetAttribute("DialogKeepInventory", nil);
        u124:SetAttribute("DialogVisible", nil);
        u124:SetAttribute("DialogOpen", nil);
    end;

    local u148 = p125.OnClientEvent:Connect(function(p142: string, p143: number, p144: any) -- Line: 1008
        -- upvalues: u128 (ref), u124 (copy), u126 (copy), u133 (ref), u129 (ref), u130 (ref)
        local v145 = u128;

        if p142 ~= "Open" then
            if v145 and p143 == v145.id then
                if p142 == "Error" and (u129 and not u130) then
                    v145.waiting = false;
                    u129.showError(p144);

                    return;
                end;

                if p142 == "Close" then
                    u128 = nil;
                    u133(not v145.waiting and "DialogClose" or nil);
                end;
            end;

            return;
        end;

        local v146 = u124:GetAttribute("WorldMenuOpen") == true;
        local v147;

        if p144.overWorldMenu == true == v146 then
            v147 = not v146 and true or u124:GetAttribute(p144.overTitleMenu and "TitleMenuActive" or "WorldSelectorActive") == true;
        else
            v147 = false;
        end;

        if not v147 then
            u126:FireServer(p143, false);

            return;
        end;

        u128 = {
            waiting = false,
            id = p143,
            spec = p144
        };
        u133(nil);
    end);

    local function syncContext() -- Line: 1027
        -- upvalues: u128 (ref), u124 (copy), u126 (copy), u133 (ref)
        local v149 = u128;

        if v149 then
            local spec = v149.spec;
            local v150 = u124:GetAttribute("WorldMenuOpen") == true;
            local v151;

            if spec.overWorldMenu == true == v150 then
                v151 = not v150 and true or u124:GetAttribute(spec.overTitleMenu and "TitleMenuActive" or "WorldSelectorActive") == true;
            else
                v151 = false;
            end;

            if not v151 then
                u128 = nil;
                u126:FireServer(v149.id, false);
                u133(nil);
            end;
        end;
    end;

    local u152 = u124:GetAttributeChangedSignal("WorldMenuOpen"):Connect(syncContext);
    local u153 = u124:GetAttributeChangedSignal("WorldSelectorActive"):Connect(syncContext);
    local u154 = u124:GetAttributeChangedSignal("TitleMenuActive"):Connect(syncContext);
    u124.Destroying:Once(function() -- Line: 1037
        -- upvalues: u128 (ref), u148 (copy), u152 (copy), u153 (copy), u154 (copy)
        u128 = nil;
        u148:Disconnect();
        u152:Disconnect();
        u153:Disconnect();
        u154:Disconnect();
    end);
end;

return v1;