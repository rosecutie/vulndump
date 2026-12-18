-- Decompiled with Potassium's decompiler.

local AssetImages = require(script.Parent.AssetImages);
local u1 = {};
local table_freeze_ret = table.freeze({
    Text = Color3.new(1, 1, 1),
    Primary = Color3.fromRGB(36, 116, 94),
    Secondary = Color3.fromRGB(45, 98, 106),
    Hover = Color3.fromRGB(48, 123, 105),
    Pressed = Color3.fromRGB(35, 83, 79),
    Disabled = Color3.fromRGB(64, 86, 96),
    Danger = Color3.fromRGB(146, 62, 73)
});
u1.ButtonColors = table_freeze_ret;

function u1.ButtonTint(p2) -- Line: 20
    -- upvalues: table_freeze_ret (copy)
    if p2 == table_freeze_ret.Hover or (p2 == table_freeze_ret.Pressed or p2 == table_freeze_ret.Disabled) then
        return p2;
    end;

    if p2.R > p2.G * 1.5 and p2.R > p2.B then
        return table_freeze_ret.Danger;
    end;

    if p2.G > p2.B or p2.G > 0.68 then
        return table_freeze_ret.Primary;
    end;

    return table_freeze_ret.Secondary;
end;

local Color3_fromRGB_ret = Color3.fromRGB(247, 253, 255);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
u1.FONT = Font_new_ret;
u1.FONT_SEMI = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
u1.FONT_MEDIUM = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
u1.FONT_BODY = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
u1.FONT_EXTRA = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
u1.FONT_HEAVY = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
u1.COUNT_FONT = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
u1.COUNT_HEIGHT = 0.31;
local Color3_fromRGB_ret2 = Color3.fromRGB(4, 12, 20);
local Color3_fromRGB_ret3 = Color3.fromRGB(0, 0, 0);

function u1.Skin(p3: userdata, p4: string) -- Line: 49
    -- upvalues: AssetImages (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p4;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ImageRectSize = Vector2.new(30, 30);
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageLabel.Parent = p3;

    return ImageLabel;
end;

local u5 = {};

for i, v in ipairs({ "backpack", "keepsake", "all", "blocks", "seeds", "clothes", "consumables", "locks", "fish", "search", "sort", "trash", "store", "drop", "info", "sell", "star_on", "star_off", "upgrade" }) do
    u5[v] = i - 1;
end;

function u1.SetIcon(p6: userdata, p7: string) -- Line: 68
    -- upvalues: u5 (copy)
    local v8 = u5[p7] or 0;
    p6.ImageRectOffset = Vector2.new(v8 % 8 * 16, math.floor(v8 / 8) * 16);
end;

function u1.Icon(p9: userdata, p10: string, p11: string?) -- Line: 73
    -- upvalues: AssetImages (copy), u1 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p11 or "Icon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("backpack_icons.png");
    ImageLabel.ImageRectSize = Vector2.new(16, 16);
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ZIndex = 3;
    u1.SetIcon(ImageLabel, p10);
    ImageLabel.Parent = p9;

    return ImageLabel;
end;

local function frame(p12: userdata, p13: string) -- Line: 86
    local Frame = Instance.new("Frame");
    Frame.Name = p13;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p12;

    return Frame;
end;

local function button(p14: userdata, p15: string, p16) -- Line: 95
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p15;
    TextButton.Text = "";
    TextButton.Selectable = true;
    TextButton.AutoButtonColor = true;
    TextButton.BackgroundColor3 = p16;
    TextButton.BorderColor3 = Color3.fromRGB(8, 30, 40);
    TextButton.BorderSizePixel = 2;
    TextButton.BorderMode = Enum.BorderMode.Inset;
    TextButton.Parent = p14;

    return TextButton;
end;

local function label(p17: userdata, p18: string) -- Line: 109
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = p18;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = p17;

    return TextLabel;
end;

local function shadowRich(p19: string) -- Line: 122
    return p19:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
end;

local u20 = { "TextSize", "TextScaled", "FontFace", "TextXAlignment", "TextYAlignment", "TextTruncate", "TextWrapped", "Size", "AutomaticSize", "AnchorPoint", "Visible" };

function u1.Shadow(u21: userdata) -- Line: 132
    -- upvalues: Color3_fromRGB_ret2 (copy), u20 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = u21.Name .. "Shadow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextTransparency = 0.64;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = u21.ZIndex - 1;
    u21.TextStrokeTransparency = 1;

    local function syncText() -- Line: 144
        -- upvalues: TextLabel (copy), u21 (copy)
        TextLabel.RichText = u21.RichText;
        local v22;

        if u21.RichText then
            v22 = u21.Text:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
        else
            v22 = u21.Text;
        end;

        TextLabel.Text = v22;
    end;

    local function place() -- Line: 141
        -- upvalues: TextLabel (copy), u21 (copy)
        TextLabel.Position = u21.Position + UDim2.fromOffset(1, 1);
    end;

    for _, v in ipairs(u20) do
        TextLabel[v] = u21[v];
        u21:GetPropertyChangedSignal(v):Connect(function() -- Line: 150
            -- upvalues: TextLabel (copy), v (copy), u21 (copy)
            TextLabel[v] = u21[v];
        end);
    end;

    TextLabel.RichText = u21.RichText;
    local v23;

    if u21.RichText then
        v23 = u21.Text:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
    else
        v23 = u21.Text;
    end;

    TextLabel.Text = v23;
    u21:GetPropertyChangedSignal("Text"):Connect(syncText);
    u21:GetPropertyChangedSignal("RichText"):Connect(syncText);
    local u24 = u21:FindFirstChildOfClass("UITextSizeConstraint");

    if u24 then
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MinTextSize = u24.MinTextSize;
        UITextSizeConstraint.MaxTextSize = u24.MaxTextSize;
        UITextSizeConstraint.Parent = TextLabel;
        u24:GetPropertyChangedSignal("MaxTextSize"):Connect(function() -- Line: 163
            -- upvalues: UITextSizeConstraint (copy), u24 (copy)
            UITextSizeConstraint.MaxTextSize = u24.MaxTextSize;
        end);
        u24:GetPropertyChangedSignal("MinTextSize"):Connect(function() -- Line: 166
            -- upvalues: UITextSizeConstraint (copy), u24 (copy)
            UITextSizeConstraint.MinTextSize = u24.MinTextSize;
        end);
    end;

    u21:GetPropertyChangedSignal("Position"):Connect(place);
    u21:GetPropertyChangedSignal("TextBounds"):Connect(place);
    u21:GetPropertyChangedSignal("ZIndex"):Connect(function() -- Line: 172
        -- upvalues: TextLabel (copy), u21 (copy)
        TextLabel.ZIndex = u21.ZIndex - 1;
    end);
    u21.Destroying:Once(function() -- Line: 173
        -- upvalues: TextLabel (copy)
        TextLabel:Destroy();
    end);
    TextLabel.Position = u21.Position + UDim2.fromOffset(1, 1);
    TextLabel.Parent = u21.Parent;

    return TextLabel;
end;

function u1.CountShadow(u25: userdata) -- Line: 181
    -- upvalues: Color3_fromRGB_ret3 (copy), u20 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = u25.Name .. "Shadow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.TextColor3 = Color3_fromRGB_ret3;
    TextLabel.TextTransparency = 0.14;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = u25.ZIndex - 1;
    u25.TextStrokeTransparency = 1;

    local function v27() -- Line: 193
        -- upvalues: TextLabel (copy), u25 (copy)
        TextLabel.RichText = u25.RichText;
        local v26;

        if u25.RichText then
            v26 = u25.Text:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
        else
            v26 = u25.Text;
        end;

        TextLabel.Text = v26;
    end;

    local function v28() -- Line: 190
        -- upvalues: TextLabel (copy), u25 (copy)
        TextLabel.Position = u25.Position + UDim2.fromOffset(1, 2);
    end;

    for _, v in ipairs(u20) do
        TextLabel[v] = u25[v];
        u25:GetPropertyChangedSignal(v):Connect(function() -- Line: 199
            -- upvalues: TextLabel (copy), v (copy), u25 (copy)
            TextLabel[v] = u25[v];
        end);
    end;

    TextLabel.RichText = u25.RichText;
    local v29;

    if u25.RichText then
        v29 = u25.Text:gsub("(<font%s+[^>]-)color%s*=%s*\"[^\"]*\"", "%1color=\"#040c14\""):gsub("(<font%s+[^>]-)color%s*=%s*\'[^\']*\'", "%1color=\'#040c14\'");
    else
        v29 = u25.Text;
    end;

    TextLabel.Text = v29;
    u25:GetPropertyChangedSignal("Text"):Connect(v27);
    u25:GetPropertyChangedSignal("RichText"):Connect(v27);
    local u30 = u25:FindFirstChildOfClass("UITextSizeConstraint");

    if u30 then
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
        UITextSizeConstraint.MinTextSize = u30.MinTextSize;
        UITextSizeConstraint.MaxTextSize = u30.MaxTextSize;
        UITextSizeConstraint.Parent = TextLabel;
        u30:GetPropertyChangedSignal("MaxTextSize"):Connect(function() -- Line: 212
            -- upvalues: UITextSizeConstraint (copy), u30 (copy)
            UITextSizeConstraint.MaxTextSize = u30.MaxTextSize;
        end);
        u30:GetPropertyChangedSignal("MinTextSize"):Connect(function() -- Line: 215
            -- upvalues: UITextSizeConstraint (copy), u30 (copy)
            UITextSizeConstraint.MinTextSize = u30.MinTextSize;
        end);
    end;

    u25:GetPropertyChangedSignal("Position"):Connect(v28);
    u25:GetPropertyChangedSignal("TextBounds"):Connect(v28);
    u25:GetPropertyChangedSignal("ZIndex"):Connect(function() -- Line: 221
        -- upvalues: TextLabel (copy), u25 (copy)
        TextLabel.ZIndex = u25.ZIndex - 1;
    end);
    u25.Destroying:Once(function() -- Line: 222
        -- upvalues: TextLabel (copy)
        TextLabel:Destroy();
    end);
    TextLabel.Position = u25.Position + UDim2.fromOffset(1, 2);
    TextLabel.Parent = u25.Parent;

    return TextLabel;
end;

function u1.Tip(p31: userdata, p32: string, u33: number) -- Line: 230
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p32;
    Frame.AutomaticSize = Enum.AutomaticSize.XY;
    Frame.Size = UDim2.fromOffset(0, 0);
    Frame.BackgroundColor3 = Color3.fromRGB(9, 24, 33);
    Frame.BackgroundTransparency = 0.15;
    Frame.BorderSizePixel = 0;
    Frame.Visible = false;
    Frame.ZIndex = u33;
    Frame.Parent = p31;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 6);
    UICorner.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 10);
    UIPadding.PaddingRight = UDim.new(0, 10);
    UIPadding.PaddingTop = UDim.new(0, 5);
    UIPadding.PaddingBottom = UDim.new(0, 5);
    UIPadding.Parent = Frame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 10);
    UIListLayout.Parent = Frame;

    local function part(p34: number, p35) -- Line: 256
        -- upvalues: Frame (copy), Font_new_ret (ref), Color3_fromRGB_ret (ref), u33 (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = "";
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = Frame;
        TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
        TextLabel.Size = UDim2.fromOffset(0, 0);
        TextLabel.TextColor3 = p35;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.LayoutOrder = p34;
        TextLabel.ZIndex = u33;

        return TextLabel;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.Text = "";
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.Parent = Frame;
    TextLabel.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel.Size = UDim2.fromOffset(0, 0);
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.LayoutOrder = 1;
    TextLabel.ZIndex = u33;
    local Color3_fromRGB_ret4 = Color3.fromRGB(122, 222, 255);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.Text = "";
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.Parent = Frame;
    TextLabel2.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel2.Size = UDim2.fromOffset(0, 0);
    TextLabel2.TextColor3 = Color3_fromRGB_ret4;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.LayoutOrder = 2;
    TextLabel2.ZIndex = u33;

    return Frame, TextLabel, TextLabel2;
end;

function u1.mount(p36: userdata, p37: userdata, p38: string) -- Line: 269
    -- upvalues: u1 (copy), AssetImages (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local u39 = u1.Skin(p36, p38);
    u39.Active = true;
    u39.AnchorPoint = Vector2.new(0.5, 1);
    u39.Position = UDim2.new(0.5, 0, 0, -2);
    local Frame = Instance.new("Frame");
    Frame.Name = "Slots";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u39;
    Frame.Size = UDim2.fromScale(1, 1);
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.Parent = Frame;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "InventoryHandle";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("handle_big.png");
    ImageButton.ImageRectOffset = Vector2.new(20, 0);
    ImageButton.ImageRectSize = Vector2.new(89, 64);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Fit;
    ImageButton.AnchorPoint = Vector2.new(0.5, 1);
    ImageButton.Position = UDim2.new(0.5, 0, 0, 0);
    ImageButton.Parent = u39;
    local u40 = u1.Skin(p37, "InventoryBGMenu");
    u40.Active = true;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Items";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Active = true;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(158, 218, 240);
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.Parent = u40;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Parent = ScrollingFrame;
    local UIGridLayout = Instance.new("UIGridLayout");
    UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIGridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIGridLayout.Parent = ScrollingFrame;
    local u41, u42 = u1.Tip(u40, "InventoryFeedback", 20);
    u41.AnchorPoint = Vector2.new(0.5, 1);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "InventoryTools";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = u40;
    Frame2.Visible = false;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "NoMatches";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u40;
    Frame3.Visible = false;
    Frame3.ZIndex = 6;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Pockets";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = u40;
    Frame4.Visible = false;
    local u43 = u1.Skin(p37, "InventoryActions");
    u43.Active = true;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Parent = u43;
    local u44 = { "Trash", "Store", "Drop", "Info", "Star" };
    local v45 = {};
    local v46 = {
        Trash = "trash",
        Store = "store",
        Drop = "drop",
        Info = "info",
        Star = "star_off"
    };
    local v47 = {
        Trash = "TRASH",
        Store = "STORE",
        Drop = "DROP",
        Info = "INFO",
        Star = "FAV"
    };
    local u48 = {};
    local u49 = nil;
    local u50 = nil;
    local u51 = nil;

    for i, v in ipairs(u44) do
        local v52;

        if v == "Trash" then
            v52 = u1.ButtonColors.Danger;
        else
            v52 = u1.ButtonColors.Secondary;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = v;
        TextButton.Text = "";
        TextButton.Selectable = true;
        TextButton.AutoButtonColor = true;
        TextButton.BackgroundColor3 = v52;
        TextButton.BorderColor3 = Color3.fromRGB(8, 30, 40);
        TextButton.BorderSizePixel = 2;
        TextButton.BorderMode = Enum.BorderMode.Inset;
        TextButton.Parent = u43;
        TextButton.LayoutOrder = i;
        local v53 = v47[v] or v:upper();
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.TextColor3 = Color3_fromRGB_ret;
        TextLabel.Text = v53;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.Parent = TextButton;
        TextLabel.Name = "Caption";
        TextLabel.TextColor3 = u1.ButtonColors.Text;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.ZIndex = 2;
        u1.Shadow(TextLabel).TextTransparency = 0.45;
        table.insert(v45, TextLabel);
        u1.Icon(TextButton, v46[v]);
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = TextButton;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = Color3.fromRGB(19, 60, 78);
        UIStroke.Thickness = 2;
        UIStroke.Parent = TextButton;
        u48[v] = TextButton;
    end;

    local u54 = 14;
    local u55 = false;
    local u56 = nil;

    local function applyVertical(p57: number) -- Line: 402
        -- upvalues: u56 (ref), u40 (copy), u43 (copy), UIListLayout2 (copy), u54 (ref), u48 (copy), ScrollingFrame (copy), Frame4 (copy), u50 (ref), u41 (copy), u42 (copy), Frame3 (copy)
        local v58 = u56;

        if not v58 then
            return;
        end;

        local v59, v60;

        if v58.horizontalRail then
            v59 = math.max(v58.minPanelHeight, p57 - v58.railHeight - v58.railGap);
            v60 = v58.railHeight;
        else
            v59 = math.max(v58.minPanelHeight, p57);
            v60 = math.min(v59, v58.railHeight);
        end;

        local math_max_ret = math.max(v58.cell + v58.pad * 2, v59 - v58.gridTop - v58.gridBottom);
        u40.Size = UDim2.fromOffset(v58.panelWidth, v59);
        local v61;

        if v58.horizontalRail then
            v61 = UDim2.fromOffset(v58.width, v60);
        else
            v61 = UDim2.fromOffset(v58.railWidth, v60);
        end;

        u43.Size = v61;
        local v62;

        if v58.horizontalRail then
            v62 = UDim2.fromOffset(0, v59 + v58.railGap);
        else
            v62 = UDim2.fromOffset(v58.panelWidth + v58.railGap, 0);
        end;

        u43.Position = v62;
        local v63;

        if v58.horizontalRail then
            v63 = Enum.FillDirection.Horizontal;
        else
            v63 = Enum.FillDirection.Vertical;
        end;

        UIListLayout2.FillDirection = v63;
        local v64 = v60 < 260 and 14 or 20;
        local math_floor_ret = math.floor((v60 - v64 - (v58.actionCount - 1) * 4) / v58.actionCount);
        local math_round_ret = math.round(v58.actionHeight * 1.5);
        local math_min_ret = math.min(math_round_ret, math_floor_ret);
        local math_max_ret2 = math.max(18, math_min_ret);
        local math_floor_ret2 = math.floor((v60 - v64 - v58.actionCount * math_max_ret2) / (v58.actionCount - 1));
        local math_min_ret2 = math.min(10, math_floor_ret2);
        local math_max_ret3 = math.max(4, math_min_ret2);
        UIListLayout2.Padding = UDim.new(0, v58.horizontalRail and 4 or math_max_ret3);

        if v58.horizontalRail then
            math_max_ret2 = not v58.narrow and 44 or v58.actionHeight;
        end;

        local v65;

        if v58.horizontalRail then
            v65 = math.floor((v58.width - 8 - 4 * (v58.actionCount - 1)) / v58.actionCount);
        else
            v65 = v58.railWidth - math.round(22 * v58.scale);
        end;

        local v66 = (not v58.horizontalRail or v58.narrow) and math_max_ret2 >= 50;
        local v67;

        if v58.narrow then
            local math_round_ret2 = math.round(u54 * 0.68);
            v67 = math.max(11, math_round_ret2);
        elseif v66 then
            local math_round_ret2 = math.round(u54 * 0.8);
            v67 = math.max(13, math_round_ret2);
        else
            local math_floor_ret3 = math.floor(v65 / 6.2);
            local math_min_ret3 = math.min(u54, math_floor_ret3);
            v67 = math.max(12, math_min_ret3);
        end;

        local v68 = v66 and math_max_ret2 >= 76 and 32 or 16;

        for _, v in pairs(u48) do
            v.Size = UDim2.fromOffset(v65, math_max_ret2);
            local Icon = v:FindFirstChild("Icon");
            local Caption = v:FindFirstChild("Caption");

            if Icon and Caption then
                Icon.Size = UDim2.fromOffset(v68, v68);
                Caption.TextSize = v67;

                if v66 then
                    local math_floor_ret3 = math.floor((math_max_ret2 - (v68 + 4 + v67)) / 2);
                    Icon.AnchorPoint = Vector2.new(0.5, 0);
                    Icon.Position = UDim2.new(0.5, 0, 0, math_floor_ret3);
                    Caption.TextXAlignment = Enum.TextXAlignment.Center;
                    Caption.Position = UDim2.fromOffset(0, math_floor_ret3 + v68 + 4);
                    Caption.Size = UDim2.new(1, 0, 0, v67);
                else
                    local math_round_ret2 = math.round(#Caption.Text * v67 * 0.66);
                    local math_floor_ret3 = math.floor((v65 - v68 - 5 - math_round_ret2) / 2);
                    local math_max_ret4 = math.max(4, math_floor_ret3);
                    Icon.AnchorPoint = Vector2.new(0, 0.5);
                    Icon.Position = UDim2.new(0, math_max_ret4, 0.5, 0);
                    Caption.TextXAlignment = Enum.TextXAlignment.Left;
                    Caption.Position = UDim2.fromOffset(math_max_ret4 + v68 + 5, 0);
                    Caption.Size = UDim2.new(1, -(math_max_ret4 + v68 + 5), 1, 0);
                end;
            end;
        end;

        ScrollingFrame.Position = UDim2.fromOffset(6 + v58.side, v58.gridTop);
        ScrollingFrame.Size = UDim2.fromOffset(v58.panelWidth - 12 - v58.side, math_max_ret);
        Frame4.Visible = v58.pocketMode ~= "none";

        if v58.pocketMode == "side" then
            Frame4.Position = UDim2.fromOffset(12, 10);
            Frame4.Size = UDim2.fromOffset(v58.pocketWidth, (math.max(0, v59 - 22)));
        elseif v58.pocketMode == "row" then
            Frame4.Position = UDim2.fromOffset(12, 10);
            Frame4.Size = UDim2.fromOffset(v58.panelWidth - 24, v58.pocketRow);
        elseif v58.pocketMode == "compact_pair" then
            Frame4.Position = UDim2.fromOffset(10, 8);
            Frame4.Size = UDim2.fromOffset(v58.pocketWidth, (math.max(48, v59 - 16)));
        end;

        if v58.pocketMode ~= "none" and u50 then
            u50(v58.pocketMode, Frame4.Size.X.Offset, Frame4.Size.Y.Offset, v58.toolText, v58.compact);
        end;

        u41.Position = UDim2.new(0.5, 0, 0, v58.gridTop + math_max_ret - v58.pad - 2);
        u42.TextSize = u54;
        Frame3.Position = ScrollingFrame.Position;
        Frame3.Size = ScrollingFrame.Size;
    end;

    return {
        Hotbar = u39,
        Strip = Frame,
        Handle = ImageButton,
        Grid = ScrollingFrame,
        Buttons = u48,
        Notice = u41,
        NoticeText = u42,
        Tools = Frame2,
        Empty = Frame3,
        Pockets = Frame4,

        SetTools = function(p69: boolean, p70: function, p71: function) -- Line: 698, Name: SetTools
            -- upvalues: u55 (ref), Frame2 (copy), u49 (ref), u51 (ref)
            u55 = p69;
            Frame2.Visible = p69;
            u49 = p70;
            u51 = p71;
        end,

        SetPockets = function(p72: function) -- Line: 707, Name: SetPockets
            -- upvalues: u50 (ref)
            u50 = p72;
        end,

        Resize = function(p73, p74: number, p75, p76: boolean?, p77: boolean?) -- Line: 491, Name: resize
            -- upvalues: u54 (ref), u44 (copy), u55 (ref), ScrollingFrame (copy), u39 (copy), UIListLayout (copy), ImageButton (copy), u51 (ref), Frame2 (copy), u56 (ref), applyVertical (copy), UIPadding (copy), UIGridLayout (copy), u49 (ref)
            local u78 = p73.X < 620;
            local v79;

            if p73.Y < 480 then
                v79 = not u78;
            else
                v79 = false;
            end;

            local math_min_ret = math.min(p73.X / 1280, p73.Y / 960);
            local math_clamp_ret = math.clamp(math_min_ret, 0.5, 1.25);
            local math_clamp_ret2 = math.clamp(p73.X * 0.028, 8, 48);
            local math_round_ret = math.round(math_clamp_ret2);
            local math_min_ret2 = math.min(p73.Y * 0.11, p73.X * 0.13);
            local math_round_ret2 = math.round(math_min_ret2);
            local math_clamp_ret3 = math.clamp(math_round_ret2, 50, 104);
            local math_round_ret3 = math.round(p73.X * 0.004);
            local math_max_ret = math.max(3, math_round_ret3);
            local math_round_ret4 = math.round(math_clamp_ret * 27);
            u54 = math.max(14, math_round_ret4);
            local math_round_ret5 = math.round(p73.X * 0.084);
            local math_max_ret2 = math.max(86, math_round_ret5);
            local math_round_ret6 = math.round(p73.X * 0.004);
            local math_max_ret3 = math.max(4, math_round_ret6);
            local math_round_ret7 = math.round(math_clamp_ret * 50);
            local math_max_ret4 = math.max(40, math_round_ret7);
            local v80 = #u44;

            if u78 then
                math_max_ret4 = math.max(50, math_max_ret4);
            end;

            local v81;

            if u78 then
                v81 = math_max_ret4 + 12;
            else
                v81 = v80 * math.round(math_max_ret4 * 1.5) + 20 + (v80 - 1) * 8;
            end;

            local math_round_ret8 = math.round(math_clamp_ret * 6);
            local math_max_ret5 = math.max(4, math_round_ret8);
            local u82;

            if u78 then
                local math_round_ret9 = math.round(math_round_ret / 3);
                u82 = math.max(8, math_round_ret9);
            else
                u82 = math.round(p73.X * 0.021);
            end;

            local u83;

            if u78 then
                u83 = p73.X - u82;
            else
                u83 = p73.X - math.round(p73.X * 0.088);
            end;

            local v84 = u55 and (u78 and "row" or "side") or "none";
            local v85;

            if v79 then
                v85 = 84;
            else
                local math_round_ret9 = math.round(math_clamp_ret * 140);
                v85 = math.clamp(math_round_ret9, 104, 150);
            end;

            local u86 = v84 ~= "side" and 0 or v85 + 8;
            local u87 = 12;
            local u88 = 1;
            local u89 = 1;
            local u90 = 1;

            local function fit() -- Line: 527
                -- upvalues: u90 (ref), u83 (ref), u82 (copy), u89 (ref), u78 (copy), math_max_ret2 (copy), math_max_ret3 (copy), ScrollingFrame (ref), math_max_ret5 (copy), u86 (copy), u87 (ref), math_max_ret (copy), u88 (ref), math_clamp_ret3 (copy)
                u90 = math.max(1, u83 - u82);
                local v91;

                if u78 then
                    v91 = u90;
                else
                    v91 = u90 - math_max_ret2 - math_max_ret3;
                end;

                u89 = v91;
                local v92 = u89 - 12 - ScrollingFrame.ScrollBarThickness - math_max_ret5 * 2 - u86;
                local math_floor_ret = math.floor((v92 + math_max_ret) / (math_max_ret + 44));
                u87 = math.clamp(math_floor_ret, 6, 12);
                local math_round_ret9 = math.round(math_clamp_ret3 * 1.4);
                local math_floor_ret2 = math.floor((v92 - (u87 - 1) * math_max_ret) / u87);
                local math_min_ret3 = math.min(math_round_ret9, math_floor_ret2);
                u88 = math.max(1, math_min_ret3);
                u89 = u87 * u88 + (u87 - 1) * math_max_ret + math_max_ret5 * 2 + ScrollingFrame.ScrollBarThickness + 12 + u86;
                local v93;

                if u78 then
                    v93 = u89;
                else
                    v93 = u89 + math_max_ret2 + math_max_ret3;
                end;

                u90 = v93;
            end;

            fit();
            local math_floor_ret = math.floor((p73.X - math_round_ret * 2 - 20) / 4);
            local math_min_ret3 = math.min(u88, math_floor_ret);
            local v94 = math_min_ret3 + math.round(math_clamp_ret * 20);
            local math_floor_ret2 = math.floor(p73.Y * (v79 and 0.7 or 0.6));
            local math_floor_ret3 = math.floor(p73.Y - p74 - v94 - (v79 and 30 or 42));
            local math_min_ret4 = math.min(math_floor_ret2, math_floor_ret3);
            local math_max_ret6 = math.max(0, math_min_ret4);

            if p75 and (p73.Y - 4 - math_max_ret6 < p75.Y + 6 and u82 + u90 > p75.X - math.max(8, u82)) then
                u83 = p75.X - math.max(8, u82);
                fit();
            end;

            u39.Size = UDim2.fromOffset(math_min_ret3 * 4 + math_max_ret * 3 + math.round(math_clamp_ret * 24), v94);
            UIListLayout.Padding = UDim.new(0, math_max_ret);
            local math_round_ret9 = math.round(math_clamp_ret * 42);
            local math_max_ret7 = math.max(34, math_round_ret9);
            ImageButton.Size = UDim2.fromOffset(math.round(math_max_ret7 * 89 / 64), math_max_ret7);
            local math_round_ret10 = math.round(math_clamp_ret * 46);
            local math_max_ret8 = math.max(40, math_round_ret10);
            local v95 = u89 - 24 - u86;
            local math_round_ret11 = math.round(u54 * 0.8);
            local math_max_ret9 = math.max(14, math_round_ret11);
            local math_clamp_ret4 = math.clamp(math_max_ret9 + ((v79 or u78) and 1 or 2), 15, 25);
            local v96;

            if u55 then
                if v79 then
                    v96 = 1;
                elseif u51 then
                    v96 = u51(v95, math_clamp_ret4);
                else
                    v96 = v95 >= 560 and 1 or 2;
                end;
            else
                v96 = 0;
            end;

            local v97 = v84 ~= "row" and 0 or math_max_ret8 + 6;
            local v98 = 6;

            if v96 > 0 then
                v98 = (v97 <= 0 and 0 or v97 + 8) + 10 + (v96 * math_max_ret8 + (v96 - 1) * 6) + 2;
            elseif v97 > 0 then
                v98 = v97 + 10 + 6;
            end;

            local v99 = math_max_ret6 - (not u78 and 0 or v81 + math_max_ret3);
            local math_floor_ret4 = math.floor((v99 - v98 - 6 - math_max_ret5 * 2 + math_max_ret) / (u88 + math_max_ret));
            local math_max_ret10 = math.max(1, math_floor_ret4);

            local function gridHeightFor(p100: number) -- Line: 573
                -- upvalues: u88 (ref), math_max_ret (copy), math_max_ret5 (copy)
                return p100 * u88 + (p100 - 1) * math_max_ret + math_max_ret5 * 2;
            end;

            local math_min_ret5 = math.min(v99, v98 + (math_max_ret10 * u88 + (math_max_ret10 - 1) * math_max_ret + math_max_ret5 * 2) + 6);
            local v101 = math.max(0, math_min_ret5) + (not u78 and 0 or v81 + math_max_ret3);
            local v102 = false;
            local v103;

            if math_max_ret10 >= 2 then
                if v79 then
                    local v104 = u55 and p77 == true;
                    local v105 = math.max((not v104 and 6 or math_max_ret8 + 10 + 2) + (u88 * 1 + math_max_ret * 0 + math_max_ret5 * 2) + 6, v104 and 0 or 64) + 52 + math_max_ret3;
                    v103 = math.min(v101, v105);
                elseif u78 then
                    local math_min_ret6 = math.min(2, math_max_ret10 - 1);
                    local math_max_ret11 = math.max(1, math_min_ret6);

                    if not (u55 and p77 == true) then
                        v98 = v97 <= 0 and 6 or v97 + 10 + 6;
                    end;

                    v103 = math.min(v101, v98 + (math_max_ret11 * u88 + (math_max_ret11 - 1) * math_max_ret + math_max_ret5 * 2) + 6 + v81 + math_max_ret3);
                else
                    local v106;

                    if math_max_ret10 >= 6 then
                        v106 = 3;
                    else
                        local math_min_ret6 = math.min(2, math_max_ret10 - 1);
                        v106 = math.max(1, math_min_ret6);
                    end;

                    v102 = u55;

                    if v102 then
                        if v96 > 1 then
                            v102 = v106 >= 2;
                        else
                            v102 = false;
                        end;
                    end;

                    if v102 then
                        v98 = math_max_ret8 + 10 + 2;
                    end;

                    while v106 < math_max_ret10 - 1 and math.floor((v98 + (v106 * u88 + (v106 - 1) * math_max_ret + math_max_ret5 * 2) + 6 - 14 - (v80 - 1) * 4) / v80) < 34 do
                        v106 = v106 + 1;
                    end;

                    v103 = math.min(v101, v98 + (v106 * u88 + (v106 - 1) * math_max_ret + math_max_ret5 * 2) + 6);
                end;
            else
                v103 = v101;
            end;

            local v107;

            if p76 == true then
                v107 = v103 < v101 - 8;
            else
                v107 = false;
            end;

            local v108 = u55 and (u78 and "row" or (v79 and v107 and "compact_pair" or "side")) or "none";
            local v109 = v108 == "compact_pair" and 116 or v85;
            local v110 = v108 ~= "side" and v108 ~= "compact_pair" and 0 or v109 + 8;
            local v111;

            if v79 and v107 then
                v111 = u90;
            else
                v111 = u89;
            end;

            local v112 = u87;

            if v79 and v107 then
                local math_floor_ret5 = math.floor((v111 - 12 - ScrollingFrame.ScrollBarThickness - math_max_ret5 * 2 - v110 + math_max_ret) / (u88 + math_max_ret));
                v112 = math.max(1, math_floor_ret5);
            end;

            local v113 = v111 - 24 - v110;
            local v114;

            if u55 and (not v107 or (not (u78 or v79) or p77 == true)) then
                if v79 or v107 and v102 then
                    v114 = 1;
                elseif u51 then
                    v114 = u51(v113, math_clamp_ret4);
                else
                    v114 = v113 >= 560 and 1 or 2;
                end;
            else
                v114 = 0;
            end;

            Frame2.Visible = v114 > 0;
            local v115 = 6;

            if v114 > 0 then
                local v116 = (v97 <= 0 and 0 or v97 + 8) + 10;
                local v117 = v114 * math_max_ret8 + (v114 - 1) * 6;
                Frame2.Position = UDim2.fromOffset(v110 + 12, v116);
                Frame2.Size = UDim2.fromOffset(v113, v117);
                v115 = v116 + v117 + 2;
            elseif v97 > 0 then
                v115 = v97 + 10 + 6;
            end;

            local math_round_ret12 = math.round(u82 + u90 / 2 - p73.X / 2);
            u39.Position = UDim2.new(0.5, -math_round_ret12, 0, -2);
            local v118;

            if v107 then
                v118 = v103;
            else
                v118 = v101;
            end;

            u56 = {
                gridBottom = 6,
                width = u90,
                panelWidth = v111,
                railWidth = math_max_ret2,
                railGap = math_max_ret3,
                railHeight = v79 and v107 and 52 or v81,
                horizontalRail = u78 or v79 and v107,
                narrow = u78,
                compact = v79,
                scale = math_clamp_ret,
                actionHeight = math_max_ret4,
                actionCount = v80,
                gridTop = v115,
                pad = math_max_ret5,
                side = v110,
                pocketMode = v108,
                pocketWidth = v109,
                pocketRow = v97,
                toolText = math_clamp_ret4,
                cell = u88,
                minPanelHeight = math.max(v115 + (u88 * 1 + math_max_ret * 0 + math_max_ret5 * 2) + 6, v108 == "compact_pair" and 64 or 0)
            };
            applyVertical(v118);
            UIPadding.PaddingLeft = UDim.new(0, math_max_ret5);
            UIPadding.PaddingRight = UDim.new(0, math_max_ret5);
            UIPadding.PaddingTop = UDim.new(0, math_max_ret5);
            UIPadding.PaddingBottom = UDim.new(0, math_max_ret5);
            UIGridLayout.FillDirectionMaxCells = v112;
            UIGridLayout.CellSize = UDim2.fromOffset(u88, u88);
            UIGridLayout.CellPadding = UDim2.fromOffset(math_max_ret, math_max_ret);

            if v114 > 0 and u49 then
                u49(v113, math_max_ret8, v114, math_clamp_ret4, v79);
            end;

            return u90, v101, 4, math_min_ret3, math_round_ret12, v103;
        end,

        ApplyHeight = applyVertical,

        LabelSize = function() -- Line: 712, Name: LabelSize
            -- upvalues: u54 (ref)
            return u54;
        end
    };
end;

return u1;