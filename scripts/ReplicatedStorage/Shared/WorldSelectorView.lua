-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local GameAudio = require(script.Parent.GameAudio);
local GameConsole = require(script.Parent.GameConsole);
local WinterSeason = require(script.Parent.WinterSeason);
local u1 = {
    Bold = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold),
    Semi = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold),
    Font = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold),
    Input = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold),
    ExtraBold = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold)
};
local GothamBold = Enum.Font.GothamBold;
local Vector2_new_ret = Vector2.new(4096, 100);
u1.Blue = Color3.fromRGB(87, 119, 132);
u1.Purple = Color3.fromRGB(120, 57, 136);
u1.Mauve = Color3.fromRGB(120, 57, 136);
u1.Emerald = Color3.fromRGB(3, 134, 68);
u1.HomeEmerald = Color3.fromRGB(2, 110, 56);
u1.HomeGold = Color3.fromRGB(255, 232, 132);
u1.Steel = Color3.fromRGB(99, 114, 132);
u1.FilterCyan = Color3.fromRGB(5, 127, 166);
u1.FilterActive = Color3.fromRGB(11, 106, 136);
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(2, 8, 14);
local Color3_fromRGB_ret3 = Color3.fromRGB(0, 6, 12);
local HomeGold = u1.HomeGold;
local Color3_fromRGB_ret4 = Color3.fromRGB(220, 243, 252);
local Color3_fromRGB_ret5 = Color3.fromRGB(76, 93, 102);
local Color3_fromRGB_ret6 = Color3.fromRGB(18, 76, 99);
local Rect_new_ret = Rect.new(9, 9, 22, 22);

local function round(p2: userdata, p3: number) -- Line: 104
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p3);
    UICorner.Parent = p2;
end;

local function measureBoldWidth(p4: string, p5: number) -- Line: 110
    -- upvalues: TextService (copy), GothamBold (copy), Vector2_new_ret (copy)
    local X = TextService:GetTextSize(p4, p5, GothamBold, Vector2_new_ret).X;

    return math.ceil(X) + 4;
end;

local u6 = { "Text", "TextSize", "TextScaled", "FontFace", "TextXAlignment", "TextYAlignment", "TextTruncate", "TextWrapped", "RichText" };
local u7 = setmetatable({}, {
    __mode = "k"
});

function u1.flushShadows(p8: userdata) -- Line: 123
    -- upvalues: u7 (copy)
    local v9 = u7[p8];

    if v9 then
        v9();
    end;

    for _, descendant in ipairs(p8:GetDescendants()) do
        local v10 = u7[descendant];

        if v10 then
            v10();
        end;
    end;
end;

function u1.shadowText(u11: userdata, u12: number?) -- Line: 132
    -- upvalues: Color3_fromRGB_ret2 (copy), u6 (copy), u7 (copy)
    local u13 = {};

    for i, v in ipairs({ "TextShadow", "TextFace" }) do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = v;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.TextTransparency = i == 1 and 0.28 or 0;
        TextLabel.TextStrokeTransparency = 1;
        TextLabel.ZIndex = u11.ZIndex + (i == 2 and 1 or 0);
        Instance.new("UITextSizeConstraint").Parent = TextLabel;
        TextLabel.Parent = u11;
        u13[i] = TextLabel;
    end;

    local u14 = u13[1];
    local u15 = u13[2];
    local u16 = nil;

    local function sync() -- Line: 150
        -- upvalues: u11 (copy), u16 (ref), sync (copy), u12 (copy), u14 (copy), u13 (copy), u6 (ref), u15 (copy)
        local v17 = u11:FindFirstChildOfClass("UITextSizeConstraint");

        if v17 and v17 ~= u16 then
            u16 = v17;
            v17:GetPropertyChangedSignal("MaxTextSize"):Connect(sync);
            v17:GetPropertyChangedSignal("MinTextSize"):Connect(sync);
        end;

        local v18 = u12 or ((u11.TextScaled or u11.TextSize >= 22) and 2 or 1);
        u14.Position = UDim2.fromOffset(v18, v18);
        local v19 = u11:GetAttribute("TextHidden") == true;

        for _, v in ipairs(u13) do
            local v20 = v;

            for _, v2 in ipairs(u6) do
                v20[v2] = u11[v2];
            end;

            local v21 = v20:FindFirstChildOfClass("UITextSizeConstraint");

            if v17 then
                v21.MaxTextSize = v17.MaxTextSize;
                v21.MinTextSize = v17.MinTextSize;
            elseif u11.TextScaled then
                v21.MaxTextSize = 100;
                v21.MinTextSize = 1;
            else
                v21.MaxTextSize = math.clamp(u11.TextSize, 1, 100);
                v21.MinTextSize = 1;
            end;

            v20.Visible = not v19;
        end;

        u15.TextColor3 = u11.TextColor3;
        u15.TextTransparency = u11:GetAttribute("FaceTransparency") == nil and 0 or (tonumber(u11:GetAttribute("FaceTransparency")) or 0);
        u14.TextTransparency = v19 and 1 or 0.28 + 0.72 * u15.TextTransparency;
    end;

    local function syncZ() -- Line: 185
        -- upvalues: u14 (copy), u11 (copy), u15 (copy)
        u14.ZIndex = u11.ZIndex;
        u15.ZIndex = u11.ZIndex + 1;
    end;

    for _, v in ipairs(u6) do
        u11:GetPropertyChangedSignal(v):Connect(sync);
    end;

    u11:GetPropertyChangedSignal("TextColor3"):Connect(sync);
    u11:GetPropertyChangedSignal("ZIndex"):Connect(syncZ);
    u11:GetAttributeChangedSignal("TextHidden"):Connect(sync);
    u11:GetAttributeChangedSignal("FaceTransparency"):Connect(sync);
    u11.ChildAdded:Connect(function(p22) -- Line: 194
        -- upvalues: sync (copy)
        if p22:IsA("UITextSizeConstraint") then
            sync();
        end;
    end);
    u11.ChildRemoved:Connect(function(p23) -- Line: 197
        -- upvalues: u16 (ref), sync (copy)
        if p23 == u16 then
            u16 = nil;
            sync();
        end;
    end);

    u7[u11] = function() -- Line: 203
        -- upvalues: sync (copy), u14 (copy), u11 (copy), u15 (copy)
        sync();
        u14.ZIndex = u11.ZIndex;
        u15.ZIndex = u11.ZIndex + 1;
    end;

    u11.TextTransparency = 1;
    sync();
    u14.ZIndex = u11.ZIndex;
    u15.ZIndex = u11.ZIndex + 1;
end;

function u1.shadowTextBox(u24: userdata) -- Line: 214
    -- upvalues: Color3_fromRGB_ret2 (copy)
    u24.TextStrokeTransparency = 1;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = u24.Name .. "Shadow";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.ClipsDescendants = true;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.ZIndex = math.max(0, u24.ZIndex - 1);
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.Parent = TextLabel;
    local u25 = nil;

    local function u28() -- Line: 228
        -- upvalues: u24 (copy), u25 (ref), u28 (copy), TextLabel (copy), UITextSizeConstraint (copy)
        local v26 = u24:FindFirstChildOfClass("UITextSizeConstraint");

        if v26 and v26 ~= u25 then
            u25 = v26;
            v26:GetPropertyChangedSignal("MaxTextSize"):Connect(u28);
            v26:GetPropertyChangedSignal("MinTextSize"):Connect(u28);
        end;

        local v27 = (u24.TextScaled or u24.TextSize >= 24) and 2 or 1;
        TextLabel.AnchorPoint = u24.AnchorPoint;
        TextLabel.Position = u24.Position + UDim2.fromOffset(v27, v27);
        TextLabel.Size = u24.Size;
        TextLabel.FontFace = u24.FontFace;
        TextLabel.TextSize = u24.TextSize;
        TextLabel.TextScaled = u24.TextScaled;
        TextLabel.TextXAlignment = u24.TextXAlignment;
        TextLabel.TextYAlignment = u24.TextYAlignment;

        if v26 then
            UITextSizeConstraint.MaxTextSize = v26.MaxTextSize;
            UITextSizeConstraint.MinTextSize = v26.MinTextSize;
        elseif u24.TextScaled then
            UITextSizeConstraint.MaxTextSize = 100;
            UITextSizeConstraint.MinTextSize = 1;
        else
            UITextSizeConstraint.MaxTextSize = math.clamp(u24.TextSize, 1, 100);
            UITextSizeConstraint.MinTextSize = 1;
        end;

        TextLabel.Visible = u24.Visible and u24.Text ~= "";
        TextLabel.ZIndex = math.max(0, u24.ZIndex - 1);

        if u24.Text == "" then
            TextLabel.Text = "";
            TextLabel.TextTransparency = 1;

            return;
        end;

        TextLabel.Text = u24.Text;
        TextLabel.TextTransparency = 0.3;
    end;

    for _, v in ipairs({ "Text", "PlaceholderText", "Position", "Size", "AnchorPoint", "FontFace", "TextSize", "TextScaled", "TextXAlignment", "TextYAlignment", "Visible", "ZIndex" }) do
        u24:GetPropertyChangedSignal(v):Connect(u28);
    end;

    u24.ChildAdded:Connect(function(p29) -- Line: 268
        -- upvalues: u28 (copy)
        if p29:IsA("UITextSizeConstraint") then
            u28();
        end;
    end);
    u24.Destroying:Once(function() -- Line: 271
        -- upvalues: TextLabel (copy)
        TextLabel:Destroy();
    end);
    u28();
    TextLabel.Parent = u24.Parent;

    return TextLabel;
end;

function u1.dropShadow(u30: userdata, p31: number?, p32: number?, p33: number?, p34: number?, p35: number?, p36: number?) -- Line: 278
    -- upvalues: Color3_fromRGB_ret3 (copy), u7 (copy)
    local u37 = p31 or 4;
    local u38 = p32 or 5;
    local u39 = p35 or 0;
    local u40 = p36 or 0;
    local Frame = Instance.new("Frame");
    Frame.Name = u30.Name .. "Shadow";
    Frame.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame.BackgroundTransparency = p34 or 0.14;
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = math.max(0, u30.ZIndex - 1);
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p33 or 8);
    UICorner.Parent = Frame;

    local function v43() -- Line: 298
        -- upvalues: u30 (copy), u39 (copy), u40 (copy), Frame (copy), u37 (copy), u38 (copy)
        local X = u30.AnchorPoint.X;
        local Y = u30.AnchorPoint.Y;
        local v41;

        if u30.Size.X.Scale == 0 then
            v41 = math.max(0, u30.Size.X.Offset - u39);
        else
            v41 = u30.Size.X.Offset - u39;
        end;

        local v42;

        if u30.Size.Y.Scale == 0 then
            v42 = math.max(0, u30.Size.Y.Offset - u40);
        else
            v42 = u30.Size.Y.Offset - u40;
        end;

        Frame.AnchorPoint = u30.AnchorPoint;
        Frame.Position = u30.Position + UDim2.fromOffset(math.round(u37 - X * u39), (math.round(u38 - Y * u40)));
        Frame.Size = UDim2.new(u30.Size.X.Scale, v41, u30.Size.Y.Scale, v42);
        Frame.Visible = u30.Visible;
        Frame.ZIndex = math.max(0, u30.ZIndex - 1);
    end;

    for _, v in ipairs({ "Position", "Size", "AnchorPoint", "Visible", "ZIndex" }) do
        u30:GetPropertyChangedSignal(v):Connect(v43);
    end;

    u7[u30] = v43;
    u30.Destroying:Once(function() -- Line: 319
        -- upvalues: Frame (copy)
        Frame:Destroy();
    end);
    v43();
    Frame.Parent = u30.Parent;

    return Frame;
end;

local function sliceDropShadow(u44: userdata, p45: number?, p46: number?, p47: number?) -- Line: 327
    -- upvalues: AssetImages (copy), Rect_new_ret (copy), u7 (copy)
    local u48 = p45 or 3;
    local u49 = p46 or 4;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = u44.Name .. "Shadow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0);
    ImageLabel.ImageTransparency = p47 or 0.34;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.SliceScale = u44.SliceScale;
    ImageLabel.ZIndex = math.max(0, u44.ZIndex - 2);

    local function v50() -- Line: 347
        -- upvalues: ImageLabel (copy), u44 (copy), u48 (copy), u49 (copy)
        ImageLabel.AnchorPoint = u44.AnchorPoint;
        ImageLabel.Position = u44.Position + UDim2.fromOffset(u48, u49);
        ImageLabel.Size = u44.Size;
        ImageLabel.SliceScale = u44.SliceScale;
        ImageLabel.Visible = u44.Visible;
        ImageLabel.ZIndex = math.max(0, u44.ZIndex - 2);
    end;

    for _, v in ipairs({ "Position", "Size", "AnchorPoint", "Visible", "ZIndex", "SliceScale" }) do
        u44:GetPropertyChangedSignal(v):Connect(v50);
    end;

    u7[u44] = v50;
    u44.Destroying:Once(function() -- Line: 359
        -- upvalues: ImageLabel (copy)
        ImageLabel:Destroy();
    end);
    ImageLabel.AnchorPoint = u44.AnchorPoint;
    ImageLabel.Position = u44.Position + UDim2.fromOffset(u48, u49);
    ImageLabel.Size = u44.Size;
    ImageLabel.SliceScale = u44.SliceScale;
    ImageLabel.Visible = u44.Visible;
    ImageLabel.ZIndex = math.max(0, u44.ZIndex - 2);
    ImageLabel.Parent = u44.Parent;

    return ImageLabel;
end;

local function sliceRimUnderlay(u51: userdata) -- Line: 367
    -- upvalues: AssetImages (copy), Rect_new_ret (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = u51.Name .. "Rim";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = Color3.new(1, 1, 1);
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.SliceScale = u51.SliceScale;
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = math.max(0, u51.ZIndex - 1);

    local function v52() -- Line: 382
        -- upvalues: u51 (copy), ImageLabel (copy)
        local X = u51.AnchorPoint.X;
        local Y = u51.AnchorPoint.Y;
        ImageLabel.AnchorPoint = u51.AnchorPoint;
        ImageLabel.Position = u51.Position + UDim2.fromOffset(math.round(-2 + X * 2 * 2), (math.round(-2 + Y * 2 * 2)));
        ImageLabel.Size = UDim2.new(u51.Size.X.Scale, u51.Size.X.Offset + 4, u51.Size.Y.Scale, u51.Size.Y.Offset + 4);
        ImageLabel.SliceScale = u51.SliceScale;
        ImageLabel.Visible = u51.Visible and ImageLabel.ImageTransparency < 0.99;
        ImageLabel.ZIndex = math.max(0, u51.ZIndex - 1);
    end;

    for _, v in ipairs({ "Position", "Size", "AnchorPoint", "Visible", "ZIndex", "SliceScale" }) do
        u51:GetPropertyChangedSignal(v):Connect(v52);
    end;

    ImageLabel:GetPropertyChangedSignal("ImageTransparency"):Connect(v52);
    u51.Destroying:Once(function() -- Line: 395
        -- upvalues: ImageLabel (copy)
        ImageLabel:Destroy();
    end);
    v52();
    ImageLabel.Parent = u51.Parent;

    return ImageLabel;
end;

function u1.pixelButton(p53: userdata, p54: string, p55, p56: number?, p57: number?, p58: number?) -- Line: 402
    -- upvalues: AssetImages (copy), Rect_new_ret (copy), sliceDropShadow (copy), GameConsole (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p54;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.BorderSizePixel = 0;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = p55;
    ImageButton.ResampleMode = Enum.ResamplerMode.Default;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect_new_ret;
    ImageButton.ZIndex = p56 or 4;
    ImageButton.Parent = p53;
    local v59 = sliceDropShadow(ImageButton, p57 or 3, p58 or 4, 0.34);
    GameConsole.Pressable(ImageButton);

    return ImageButton, v59;
end;

function u1.matteButton(p60: userdata, p61: string, p62: table, p63: number?, p64: number?, p65: number?, p66: number?, p67: number?) -- Line: 429
    -- upvalues: AssetImages (copy), Rect_new_ret (copy), sliceDropShadow (copy), sliceRimUnderlay (copy), GuiService (copy), Color3_fromRGB_ret5 (copy), GameConsole (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p61;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.BorderSizePixel = 0;
    ImageButton.AutoButtonColor = false;
    ImageButton.Selectable = true;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = p62.idle;
    ImageButton.ResampleMode = Enum.ResamplerMode.Default;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect_new_ret;
    ImageButton.SliceScale = math.min(p67 or 1, 1.15);
    ImageButton.ZIndex = math.max(2, p66 or 4);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Enabled = false;
    UIStroke.Transparency = 1;
    UIStroke.Parent = ImageButton;
    ImageButton.Parent = p60;
    local v68 = sliceDropShadow(ImageButton, p64 or 4, p65 or 5, 0.34);
    local u69 = sliceRimUnderlay(ImageButton);
    local u70 = p62;
    local u71 = false;
    local u72 = false;
    local u73 = GuiService.SelectedObject == ImageButton;

    local function applyRestRim() -- Line: 469
        -- upvalues: u70 (ref), u69 (copy)
        if u70.rim == nil then
            u69.ImageTransparency = 1;

            return;
        end;

        u69.ImageColor3 = u70.rim;
        u69.ImageTransparency = 0;
    end;

    local function paintState(p74: boolean?) -- Line: 478
        -- upvalues: u73 (ref), GuiService (ref), ImageButton (copy), u70 (ref), Color3_fromRGB_ret5 (ref), u69 (copy), u72 (ref), u71 (ref)
        if p74 == nil then
            p74 = u73 or GuiService.SelectedObject == ImageButton;
        end;

        if not ImageButton.Interactable then
            ImageButton.ImageColor3 = u70.disabled or Color3_fromRGB_ret5;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        if p74 then
            local v75;

            if u72 then
                v75 = u70.press;
            elseif u71 then
                v75 = u70.hover;
            else
                v75 = u70.idle;
            end;

            ImageButton.ImageColor3 = v75;
            u69.ImageColor3 = u70.focusRim or Color3.new(1, 1, 1);
            u69.ImageTransparency = 0;

            return;
        end;

        if u72 then
            ImageButton.ImageColor3 = u70.press;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        if u71 then
            ImageButton.ImageColor3 = u70.hover;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        ImageButton.ImageColor3 = u70.idle;

        if u70.rim == nil then
            u69.ImageTransparency = 1;

            return;
        end;

        u69.ImageColor3 = u70.rim;
        u69.ImageTransparency = 0;
    end;

    local function setColors(p76: table) -- Line: 507
        -- upvalues: u70 (ref), paintState (copy)
        u70 = p76;
        paintState(nil);
    end;

    ImageButton.MouseEnter:Connect(function() -- Line: 512
        -- upvalues: u71 (ref), paintState (copy)
        u71 = true;
        paintState(nil);
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 516
        -- upvalues: u71 (ref), u72 (ref), paintState (copy)
        u71 = false;
        u72 = false;
        paintState(nil);
    end);
    ImageButton.SelectionGained:Connect(function() -- Line: 521
        -- upvalues: u73 (ref), ImageButton (copy), u70 (ref), Color3_fromRGB_ret5 (ref), u69 (copy), u72 (ref), u71 (ref)
        u73 = true;

        if not ImageButton.Interactable then
            ImageButton.ImageColor3 = u70.disabled or Color3_fromRGB_ret5;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        local v77;

        if u72 then
            v77 = u70.press;
        elseif u71 then
            v77 = u70.hover;
        else
            v77 = u70.idle;
        end;

        ImageButton.ImageColor3 = v77;
        u69.ImageColor3 = u70.focusRim or Color3.new(1, 1, 1);
        u69.ImageTransparency = 0;
    end);
    ImageButton.SelectionLost:Connect(function() -- Line: 525
        -- upvalues: u73 (ref), ImageButton (copy), u70 (ref), Color3_fromRGB_ret5 (ref), u69 (copy), u72 (ref), u71 (ref)
        u73 = false;

        if not ImageButton.Interactable then
            ImageButton.ImageColor3 = u70.disabled or Color3_fromRGB_ret5;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        if u72 then
            ImageButton.ImageColor3 = u70.press;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        if u71 then
            ImageButton.ImageColor3 = u70.hover;

            if u70.rim == nil then
                u69.ImageTransparency = 1;

                return;
            end;

            u69.ImageColor3 = u70.rim;
            u69.ImageTransparency = 0;

            return;
        end;

        ImageButton.ImageColor3 = u70.idle;

        if u70.rim == nil then
            u69.ImageTransparency = 1;

            return;
        end;

        u69.ImageColor3 = u70.rim;
        u69.ImageTransparency = 0;
    end);
    ImageButton.InputBegan:Connect(function(p78) -- Line: 529
        -- upvalues: ImageButton (copy), u72 (ref), paintState (copy)
        if not ImageButton.Interactable then
            return;
        end;

        local UserInputType = p78.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            u72 = true;
            paintState(nil);
        end;
    end);
    ImageButton.InputEnded:Connect(function(p79) -- Line: 537
        -- upvalues: u72 (ref), paintState (copy)
        local UserInputType = p79.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            u72 = false;
            paintState(nil);
        end;
    end);
    ImageButton:GetPropertyChangedSignal("Interactable"):Connect(function() -- Line: 544
        -- upvalues: ImageButton (copy), u72 (ref), paintState (copy)
        if not ImageButton.Interactable then
            u72 = false;
        end;

        paintState(nil);
    end);
    GameConsole.Pressable(ImageButton);
    paintState(nil);

    return {
        button = ImageButton,
        shadow = v68,
        stroke = UIStroke,

        paint = function() -- Line: 503, Name: paint
            -- upvalues: paintState (copy)
            paintState(nil);
        end,

        setColors = setColors
    };
end;

function u1.guiInputBox(p80: userdata, p81: string, p82, p83: number?, p84: number?, p85: number?, p86: number?) -- Line: 563
    -- upvalues: AssetImages (copy), Rect_new_ret (copy), HomeGold (copy), sliceDropShadow (copy), sliceRimUnderlay (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p81;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = p82;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.SliceScale = math.min(p86 or 1.15, 1.15);
    ImageLabel.ZIndex = math.max(2, p85 or 4);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Enabled = false;
    UIStroke.Color = HomeGold;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 1;
    UIStroke.Parent = ImageLabel;
    ImageLabel.Parent = p80;
    local v87 = sliceDropShadow(ImageLabel, p83 or 4, p84 or 5, 0.34);
    local u88 = sliceRimUnderlay(ImageLabel);

    local function syncProxyRim() -- Line: 595
        -- upvalues: u88 (copy), UIStroke (copy)
        u88.ImageColor3 = UIStroke.Color;
        u88.ImageTransparency = UIStroke.Transparency;
    end;

    UIStroke:GetPropertyChangedSignal("Color"):Connect(syncProxyRim);
    UIStroke:GetPropertyChangedSignal("Transparency"):Connect(syncProxyRim);
    u88.ImageColor3 = UIStroke.Color;
    u88.ImageTransparency = UIStroke.Transparency;

    return ImageLabel, v87, UIStroke;
end;

function u1.style(p89: userdata, p90: number, p91: number) -- Line: 605
    -- upvalues: u1 (copy), Color3_fromRGB_ret (copy)
    local v92 = p89:FindFirstChildOfClass("UICorner");

    if v92 then
        v92:Destroy();
    end;

    local v93 = p89:FindFirstChildOfClass("UIStroke");

    if v93 then
        v93:Destroy();
    end;

    p89.FontFace = u1.Bold;
    p89.TextColor3 = Color3_fromRGB_ret;
    p89.TextStrokeTransparency = 1;
    p89.BorderSizePixel = 0;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p90);
    UICorner.Parent = p89;
    local math_ceil_ret = math.ceil(p91 * 0.8);
    local math_max_ret = math.max(3, math_ceil_ret);
    local v94 = u1.dropShadow(p89, math_max_ret, p91, p90, 0.14);

    if p89:IsA("TextBox") then
        u1.shadowTextBox(p89);

        return v94;
    end;

    u1.shadowText(p89);

    return v94;
end;

function u1.backdrop(p95: userdata) -- Line: 626
    -- upvalues: AssetImages (copy), WinterSeason (copy)
    p95.ClipsDescendants = true;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "GenericMenuBG";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(WinterSeason.IsOn() and "generic_menu_winter.png" or "generic_menu.png");
    ImageLabel.ImageRectSize = Vector2.new(1024, 768);
    ImageLabel.ScaleType = Enum.ScaleType.Crop;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.ZIndex = 0;
    ImageLabel.Parent = p95;
    local Frame = Instance.new("Frame");
    Frame.Name = "BackdropVignette";
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = 2;
    Frame.Parent = p95;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.fromRGB(6, 22, 32), Color3.fromRGB(10, 36, 50));
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 0.16) });
    UIGradient.Parent = Frame;
end;

function u1.stageBounds(p96, p97: number) -- Line: 666
    -- upvalues: GuiService (copy)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
    local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local math_max_ret = math.max(0, InsetArea2.Min.X - InsetArea.Min.X);
    local math_max_ret2 = math.max(0, InsetArea.Max.X - InsetArea2.Max.X);
    local math_max_ret3 = math.max(260, p96.X - math_max_ret - math_max_ret2);
    local v98 = p96.Y < 460 and math_max_ret3 >= 500 and "landscape" or (math_max_ret3 < 620 and "phone" or (math_max_ret3 < 960 and "tablet" or "desktop"));
    local v99;

    if v98 == "desktop" then
        local math_round_ret = math.round(math_max_ret3 * 0.02);
        v99 = math.clamp(math_round_ret, 18, 36);
    elseif v98 == "tablet" then
        local math_round_ret = math.round(math_max_ret3 * 0.02);
        v99 = math.clamp(math_round_ret, 14, 24);
    else
        v99 = v98 == "landscape" and 12 or 10;
    end;

    local math_max_ret4 = math.max(240, math_max_ret3 - v99 * 2);

    return math_max_ret + v99, math_max_ret4, v98, math.clamp(p96.Y / 737, 0.65, 1.35);
end;

local function renderStageCard(p100: userdata, p101: number, p102: string, p103: string, p104: string?, u105: function?, p106: number?) -- Line: 696
    -- upvalues: GameConsole (copy), Color3_fromRGB_ret6 (copy), u1 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), InventoryChrome (copy), HomeGold (copy), GameAudio (copy)
    local math_max_ret = math.max(260, p101 - 24);
    local math_min_ret = math.min(480, math_max_ret);
    local v107 = p104 and 180 or 120;
    local v108 = GameConsole.Box("ImageLabel", p100, "StageNotice", Color3_fromRGB_ret6, 0.06);
    v108.AnchorPoint = Vector2.new(0.5, 0);
    v108.Position = UDim2.new(0.5, 0, 0, 18);
    v108.Size = UDim2.fromOffset(math_min_ret, v107);
    v108.ZIndex = 3;
    u1.dropShadow(v108, 4, 5, 8, 0.14);
    local ChatFill = v108:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 3;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Inner";
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.fromOffset(18, 16);
    Frame.Size = UDim2.new(1, -36, 1, -32);
    Frame.ZIndex = 4;
    Frame.Parent = v108;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = u1.Bold;
    TextLabel.Text = p102;
    TextLabel.TextSize = 22;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.Size = UDim2.new(1, 0, 0, 28);
    TextLabel.ZIndex = 4;
    TextLabel.Parent = Frame;
    u1.shadowText(TextLabel, 2);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Body";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = u1.Semi;
    TextLabel2.Text = p103;
    TextLabel2.TextSize = 16;
    TextLabel2.TextColor3 = Color3_fromRGB_ret4;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel2.Position = UDim2.fromOffset(0, 34);
    TextLabel2.Size = UDim2.new(1, 0, 0, 48);
    TextLabel2.ZIndex = 4;
    TextLabel2.Parent = Frame;

    if p104 and u105 then
        local button = u1.matteButton(Frame, "ResetFilter", {
            idle = InventoryChrome.ButtonColors.Primary,
            hover = InventoryChrome.ButtonColors.Hover,
            press = InventoryChrome.ButtonColors.Pressed,
            focusRim = HomeGold
        }, 8, 4, 5, 5, 1).button;
        button.AnchorPoint = Vector2.new(0.5, 1);
        button.Position = UDim2.new(0.5, 0, 1, -2);
        button.Size = UDim2.fromOffset(math.min(248, math_min_ret - 36), 46);
        button.SelectionOrder = p106 or 10;
        local TextLabel3 = Instance.new("TextLabel");
        TextLabel3.Name = "Caption";
        TextLabel3.BackgroundTransparency = 1;
        TextLabel3.Position = UDim2.fromOffset(-1, -2);
        TextLabel3.Size = UDim2.new(1, -2, 1, -2);
        TextLabel3.FontFace = u1.Bold;
        TextLabel3.Text = p104;
        TextLabel3.TextSize = 18;
        TextLabel3.TextColor3 = Color3_fromRGB_ret;
        TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel3.ZIndex = 6;
        TextLabel3.Parent = button;
        u1.shadowText(TextLabel3, 2);
        button.Activated:Connect(function() -- Line: 781
            -- upvalues: GameAudio (ref), u105 (copy)
            GameAudio.Play("Click");
            u105();
        end);
    end;

    p100.CanvasSize = UDim2.fromOffset(0, v107 + 44);
    p100.CanvasPosition = Vector2.zero;
end;

function u1.renderFloaters(p109: userdata, p110: table, p111: number, u112: function, p113: table?) -- Line: 790
    -- upvalues: GuiService (copy), renderStageCard (copy), UserInputService (copy), TextService (copy), GothamBold (copy), Vector2_new_ret (copy), u1 (copy), HomeGold (copy), InventoryChrome (copy), GameAudio (copy)
    local SelectedObject = GuiService.SelectedObject;
    local v114;

    if SelectedObject and SelectedObject.Parent == p109 then
        v114 = SelectedObject.Name;
    else
        v114 = nil;
    end;

    local CanvasPosition = p109.CanvasPosition;
    p109:ClearAllChildren();
    local v115 = {};
    local v116;

    if p109.Size.X.Offset > 0 then
        v116 = p109.Size.X.Offset - 10;
    elseif p109.AbsoluteWindowSize.X > 0 then
        v116 = p109.AbsoluteWindowSize.X - 6;
    else
        v116 = p109.AbsoluteSize.X - 10;
    end;

    local math_max_ret = math.max(220, v116);
    local v117 = not (p113 and p113.baseSelectionOrder) and 10 or p113.baseSelectionOrder;

    if p113 and p113.loading then
        renderStageCard(p109, math_max_ret, "Loading worlds...", "Fetching top, owned, and recent worlds.");

        return v115;
    end;

    if #p110 == 0 and (p113 and p113.emptyTitle) then
        renderStageCard(p109, math_max_ret, p113.emptyTitle, p113.emptyBody or "", p113.onResetFilter and "Show All Categories" or nil, p113.onResetFilter, v117);

        return v115;
    end;

    local v118 = p113 ~= nil and p113.touchMode == true and true or (UserInputService.TouchEnabled or math_max_ret < 600);
    local v119 = math.max(p111, 0.85) * 14;
    local math_round_ret = math.round(v119);
    local math_clamp_ret = math.clamp(math_round_ret, 10, 18);
    local v120 = math.max(p111, 0.85) * 10;
    local math_round_ret2 = math.round(v120);
    local math_clamp_ret2 = math.clamp(math_round_ret2, 8, 14);
    local math_round_ret3 = math.round(p111 * 12);
    local math_clamp_ret3 = math.clamp(math_round_ret3, 8, 16);
    local math_round_ret4 = math.round(p111 * 5);
    local math_clamp_ret4 = math.clamp(math_round_ret4, 4, 8);
    local v121;

    if v118 then
        local v122 = math.max(p111, 0.92) * 48;
        local math_round_ret5 = math.round(v122);
        v121 = math.clamp(math_round_ret5, 46, 56);
    else
        local v123 = math.max(p111, 0.86) * 44;
        local math_round_ret5 = math.round(v123);
        v121 = math.clamp(math_round_ret5, 40, 56);
    end;

    local math_round_ret5 = math.round(v121 * 0.56);
    local math_clamp_ret5 = math.clamp(math_round_ret5, 21, 32);
    local v124 = math.round(v121 * 0.56) + 4;
    local v125 = v121 + 16;
    local v126 = p113 and (p113.firstHeaderMinH and p113.firstHeaderMinH > 0) and 2 or 4;
    local v127 = 0;
    local v128 = 2;
    local v129 = 0;

    for _, v in ipairs(p110) do
        if v.Header then
            v127 = v127 + 1;

            if v128 > 2 or v129 > 0 then
                v126 = v126 + (v129 + math_clamp_ret3);
            end;

            v128 = 2;
            v129 = 0;
            local math_round_ret6 = math.round(v.Size * p111);
            local math_clamp_ret6 = math.clamp(math_round_ret6, v118 and 18 or 20, 30);
            local v130 = math_clamp_ret6 + 6;

            if v127 == 1 and (p113 and p113.firstHeaderMinH) then
                v130 = math.max(v130, p113.firstHeaderMinH);
            end;

            local X = TextService:GetTextSize(v.Header, math_clamp_ret6, GothamBold, Vector2_new_ret).X;
            local v131 = math.ceil(X) + 4;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Section" .. v.Header:gsub("%W+", "");
            TextLabel.BackgroundTransparency = 1;
            TextLabel.FontFace = u1.Bold;
            TextLabel.Text = v.Header;
            TextLabel.TextSize = math_clamp_ret6;
            TextLabel.TextColor3 = v.Color;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.Position = UDim2.fromOffset(2, v126);
            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret2 = math.max(1, math_max_ret - 2 - 4);
            TextLabel.Size = UDim2_fromOffset(math.min(v131, math_max_ret2), v130);
            TextLabel.ZIndex = 3;
            TextLabel.Parent = p109;
            u1.shadowText(TextLabel, 2);
            v126 = v126 + (v130 + math_clamp_ret4);
        else
            local v132 = v.Suffix or ((not v.Count or v.Count <= 0) and "" or string.format(" (%d)", v.Count));
            local v133 = v.Name .. v132;
            local X = TextService:GetTextSize(v133, math_clamp_ret5, GothamBold, Vector2_new_ret).X;
            local v134 = math.ceil(X) + 4;
            local math_max_ret2 = math.max(120, math_max_ret - 2 - 6);
            local u135;

            if math_max_ret2 < v134 + v124 then
                local Name = v.Name;
                u135 = v;

                repeat
                    Name = Name:sub(1, -2);
                    v133 = Name .. "..." .. v132;
                    local X2 = TextService:GetTextSize(v133, math_clamp_ret5, GothamBold, Vector2_new_ret).X;
                    v134 = math.ceil(X2) + 4;
                until v134 + v124 <= math_max_ret2 or Name == "";
            else
                u135 = v;
            end;

            local math_max_ret3 = math.max(v125, v134 + v124);
            local math_min_ret = math.min(math_max_ret2, math_max_ret3);

            if v128 > 2 and math_max_ret < v128 + math_min_ret + 6 then
                v126 = v126 + (v129 + math_clamp_ret2);
                v129 = 0;
                v128 = 2;
            end;

            local v136;

            if u135.IsHome then
                v136 = HomeGold;
            else
                v136 = nil;
            end;

            local v137 = u135.IsHome and 1.5 or nil;
            local button = u1.matteButton(p109, u135.Name, {
                idle = u135.Color,
                hover = u135.HoverColor or u135.Color:Lerp(Color3.new(1, 1, 1), 0.14),
                press = u135.PressColor or u135.Color:Lerp(Color3.new(0, 0, 0), 0.2),
                rim = u135.RimColor or v136,
                rimThickness = u135.RimThickness or v137,
                focusRim = u135.FocusColor or Color3.new(1, 1, 1)
            }, 7, 3, 4, 3, 1).button;
            button.Position = UDim2.fromOffset(v128, v126);
            button.Size = UDim2.fromOffset(math_min_ret, v121);
            button.SelectionOrder = v117 + #v115;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "Caption";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.Position = UDim2.fromOffset(-1, -2);
            TextLabel.Size = UDim2.new(1, -2, 1, -2);
            TextLabel.FontFace = u1.Bold;
            TextLabel.Text = v133;
            TextLabel.TextSize = math_clamp_ret5;
            TextLabel.TextColor3 = u135.TextColor or InventoryChrome.ButtonColors.Text;
            TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
            TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.ZIndex = 4;
            TextLabel.Parent = button;
            u1.shadowText(TextLabel, 2);
            button.Activated:Connect(function() -- Line: 930
                -- upvalues: GameAudio (ref), u112 (copy), u135 (copy)
                GameAudio.Play("Click");
                u112(u135.Name);
            end);

            if u135.Name == v114 then
                GuiService.SelectedObject = button;
            end;

            table.insert(v115, {
                Button = button,
                X = v128,
                Y = v126,
                Phase = #v115 * 1.55
            });
            v128 = v128 + (math_min_ret + math_clamp_ret);
            v129 = math.max(v129, v121);
        end;
    end;

    p109.CanvasSize = UDim2.fromOffset(0, v126 + v129 + 2 + 16);
    local Vector2_new = Vector2.new;
    local Y = CanvasPosition.Y;
    local math_max_ret2 = math.max(0, p109.CanvasSize.Y.Offset - p109.AbsoluteWindowSize.Y);
    p109.CanvasPosition = Vector2_new(0, (math.min(Y, math_max_ret2)));

    return v115;
end;

function u1.animate(p138: table, p139: number, p140: number) -- Line: 946
    -- upvalues: GuiService (copy)
    local v141;

    if GuiService.ReducedMotionEnabled then
        v141 = 0;
    else
        local math_round_ret = math.round(p140 * 2.5);
        v141 = math.max(1, math_round_ret);
    end;

    for _, v in ipairs(p138) do
        local Button = v.Button;
        local UDim2_fromOffset = UDim2.fromOffset;
        local X = v.X;
        local Y = v.Y;
        local v142 = v141 * math.sin(p139 * 2 + v.Phase);
        Button.Position = UDim2_fromOffset(X, Y + math.round(v142));
    end;
end;

function u1.console(p143: userdata) -- Line: 957
    -- upvalues: GameConsole (copy), u1 (copy), AssetImages (copy)
    local v144 = GameConsole.Box("ImageLabel", p143, "TopStatusConsole", Color3.fromRGB(48, 138, 172), 0.34);
    v144.ZIndex = 12;
    v144.Active = true;
    v144.ClipsDescendants = false;
    u1.dropShadow(v144, 4, 5, 8, 0.14);
    local ChatFill = v144:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 12;
    end;

    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Messages";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Active = true;
    ScrollingFrame.Position = UDim2.fromOffset(8, 10);
    ScrollingFrame.Size = UDim2.new(1, -18, 1, -20);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.None;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(165, 227, 251);
    ScrollingFrame.ScrollBarImageTransparency = 0.42;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
    ScrollingFrame.ZIndex = 13;
    ScrollingFrame.Parent = v144;
    local Frame = Instance.new("Frame");
    Frame.Name = "LogContainer";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Position = UDim2.fromOffset(0, 0);
    Frame.Size = UDim2.new(1, 0, 0, 0);
    Frame.AutomaticSize = Enum.AutomaticSize.Y;
    Frame.ZIndex = 13;
    Frame.Parent = ScrollingFrame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 0);
    UIListLayout.Parent = Frame;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "WorldConsoleHandle";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.BorderSizePixel = 0;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get("handle_big.png");
    ImageButton.ImageRectOffset = Vector2.new(20, 0);
    ImageButton.ImageRectSize = Vector2.new(89, 64);
    ImageButton.Rotation = 180;
    ImageButton.ScaleType = Enum.ScaleType.Fit;
    ImageButton.ResampleMode = Enum.ResamplerMode.Default;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0);
    ImageButton.ZIndex = 15;
    ImageButton.Parent = p143;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TouchPad";
    TextButton.BackgroundTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.Active = true;
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
    TextButton.Position = UDim2.fromScale(0.5, 0.5);
    TextButton.Size = UDim2.new(1, 36, 1, 20);
    TextButton.ZIndex = 16;
    TextButton.Parent = ImageButton;

    return v144, ScrollingFrame, Frame, UIListLayout, ImageButton, TextButton;
end;

function u1.layoutConsole(p145, p146: number, p147: userdata, p148: userdata, p149: number?) -- Line: 1030
    -- upvalues: GuiService (copy)
    local v150 = p145.Y < 460;
    local v151;

    if p145.X < 620 then
        v151 = not v150;
    else
        v151 = false;
    end;

    local v152 = p145.X >= 680;
    local v153 = p145.X < 620 and true or v150;
    local v154;

    if p145.X >= 960 then
        v154 = not v150;
    else
        v154 = false;
    end;

    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
    local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
    local math_max_ret = math.max(0, InsetArea2.Min.X - InsetArea.Min.X);
    local math_max_ret2 = math.max(0, InsetArea.Max.X - InsetArea2.Max.X);
    local math_round_ret = math.round(GuiService.TopbarInset.Min.X - InsetArea.Min.X);
    local math_max_ret3 = math.max(0, math_round_ret);
    local v155, v156, v157;

    if v152 then
        v155 = math.max(math_max_ret + 10, math_max_ret3 + 8);
        local v158 = p145.X - math.max(math_max_ret2 + 10, 12) - v155;
        v156 = math.max(300, v158);
        v157 = 4;
    else
        v157 = p146 + 2;
        v155 = math_max_ret + 8;
        v156 = math.max(240, p145.X - math_max_ret - math_max_ret2 - 16);
    end;

    local v159;

    if v150 then
        v159 = 64;
    elseif v151 then
        local math_round_ret2 = math.round(p145.Y * 0.13);
        v159 = math.clamp(math_round_ret2, 92, 114);
    else
        local math_round_ret2 = math.round(p145.Y * 0.165);
        v159 = math.clamp(math_round_ret2, 88, 134);
    end;

    local math_round_ret2 = math.round(p145.Y * 0.58);
    local math_clamp_ret = math.clamp(math_round_ret2, v159 + 60, 460);
    local v160 = v153 and 28 or (v154 and 34 or 31);
    local v161;

    if p149 == nil then
        v161 = v159;
    else
        local math_round_ret3 = math.round(p149);
        v161 = math.clamp(math_round_ret3, 0, math_clamp_ret);
    end;

    local math_round_ret3 = math.round(v155 + v156 * 0.5);
    local Messages = p147:FindFirstChild("Messages");
    p147.Position = UDim2.fromOffset(v155, v157);
    p148.Size = UDim2.fromOffset(v153 and 40 or (v154 and 48 or 44), v160);
    local v162;

    if v161 > 0 then
        local math_max_ret4 = math.max(22, v161);
        p147.Size = UDim2.fromOffset(v156, math_max_ret4);
        p147.Visible = true;

        if Messages and Messages:IsA("GuiObject") then
            Messages.Visible = v161 >= 30;
        end;

        p148.Position = UDim2.fromOffset(math_round_ret3, v157 + math_max_ret4 - 3);
        v162 = v157 + v159 + v160 + 2;
    else
        p147.Size = UDim2.fromOffset(v156, 1);
        p147.Visible = false;

        if Messages and Messages:IsA("GuiObject") then
            Messages.Visible = false;
        end;

        if v152 then
            p148.Position = UDim2.fromOffset(math_round_ret3, 2);
            v162 = math.max(p146 + 8, v160 + 2 + 6);
        else
            p148.Position = UDim2.fromOffset(math_round_ret3, p146 + 2);
            v162 = p146 + v160 + 8;
        end;
    end;

    return v162, {
        minOpenH = 54,
        top = v157,
        compactH = v159,
        maxH = math_clamp_ret,
        handleH = v160
    };
end;

return u1;