-- Decompiled with Potassium's decompiler.

local InventoryChrome = require(script.Parent.InventoryChrome);
local GameConsole = require(script.Parent.GameConsole);
local AssetImages = require(script.Parent.AssetImages);
local GrowtopiaText = require(script.Parent.GrowtopiaText);
local u1 = {};
local UDim2_fromOffset = UDim2.fromOffset;
local Color3_fromRGB = Color3.fromRGB;
local ButtonColors = InventoryChrome.ButtonColors;
local u2 = {};

local function bind(u3: userdata, p4: function) -- Line: 13
    -- upvalues: u2 (copy)
    u2[u3] = p4;
    u3.Activated:Connect(p4);
    u3.Destroying:Once(function() -- Line: 16
        -- upvalues: u2 (ref), u3 (copy)
        u2[u3] = nil;
    end);
end;

function u1.activate(p5: userdata) -- Line: 19
    -- upvalues: u2 (copy)
    local v6 = u2[p5];

    if v6 and p5.Interactable then
        v6();
    end;
end;

u1.keys = ButtonColors;
u1.gold = Color3_fromRGB(255, 223, 134);
u1.ice = Color3_fromRGB(191, 227, 241);
u1.mint = Color3_fromRGB(143, 248, 189);
u1.dim = Color3_fromRGB(190, 212, 226);
u1.deep = Color3_fromRGB(14, 53, 74);
u1.line = Color3_fromRGB(37, 82, 104);
u1.white = ButtonColors.Text;
local u7 = {
    scene = { "zzzzzz_friends_ui.png", 0, 0, 224, 96 },
    smile = { "friend_button.png", 18, 18, 109 },
    group = { "profile_icons.png", 32, 32, 16 },
    world = { "profile_icons.png", 16, 0, 16 },
    gear = { "phone_menu_icons.png", 32, 0, 32 },
    close = { "phone_menu_icons.png", 0, 0, 32 },
    mail = { "mail_icons.png", 0, 0, 32 },
    clear = { "mail_icons.png", 160, 0, 32 },
    portal = { "rift_ui_icons.png", 0, 0, 32 },
    chat = { "options_icons.png", 16, 0, 16 },
    heart = { "title_credits.png", 0, 0, 16 }
};

for i, v in { "plus", "search", "arrow", "back", "ban", "tick", "pencil" } do
    u7[v] = {
        "zzzzzz_friends_ui.png",
        (i - 1) * 18,
        98,
        16
    };
end;

function u1.place(p8: userdata, p9: number, p10: number, p11: number, p12: number) -- Line: 51
    -- upvalues: UDim2_fromOffset (copy)
    p8.Position = UDim2_fromOffset(math.round(p9), (math.round(p10)));
    local math_round_ret = math.round(p11);
    local math_max_ret = math.max(0, math_round_ret);
    local math_round_ret2 = math.round(p12);
    p8.Size = UDim2_fromOffset(math_max_ret, (math.max(0, math_round_ret2)));
end;

function u1.frame(p13: userdata, p14: string, p15: number, p16: number, p17: number, p18: number, p19) -- Line: 56
    -- upvalues: u1 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p14;
    Frame.BorderSizePixel = 0;

    if p19 then
        Frame.BackgroundColor3 = p19;
    else
        Frame.BackgroundTransparency = 1;
    end;

    u1.place(Frame, p15, p16, p17, p18);
    Frame.Parent = p13;

    return Frame;
end;

function u1.icon(p20: userdata, p21: string, p22: number, p23: number, p24: number, p25) -- Line: 66
    -- upvalues: u7 (copy), AssetImages (copy), u1 (copy)
    local v26 = u7[p21];
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p21;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get(v26[1]);
    ImageLabel.ImageRectOffset = Vector2.new(v26[2], v26[3]);
    ImageLabel.ImageRectSize = Vector2.new(v26[4], v26[5] or v26[4]);
    ImageLabel.ImageColor3 = p25 or u1.white;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    u1.place(ImageLabel, p22, p23, p24, p24);
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = p20;

    return ImageLabel;
end;

function u1.label(p27: userdata, p28: string, p29: number, p30: number, p31: number, p32: number, p33: number, p34, p35: boolean?, p36: boolean?) -- Line: 82
    -- upvalues: u1 (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Text";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p28;
    TextLabel.TextColor3 = p34 or u1.white;
    local v37;

    if p36 then
        v37 = InventoryChrome.FONT_SEMI;
    else
        v37 = InventoryChrome.FONT;
    end;

    TextLabel.FontFace = v37;
    TextLabel.TextSize = p33;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local v38;

    if p35 then
        v38 = Enum.TextXAlignment.Left;
    else
        v38 = Enum.TextXAlignment.Center;
    end;

    TextLabel.TextXAlignment = v38;
    TextLabel.ZIndex = 3;
    u1.place(TextLabel, p29, p30, p31, p32);
    TextLabel.Parent = p27;

    return TextLabel;
end;

function u1.title(p39: userdata, p40: string, p41: number, p42: number, p43: number, p44: number, p45: number, p46: boolean?) -- Line: 99
    -- upvalues: u1 (copy), GrowtopiaText (copy), InventoryChrome (copy)
    local v47 = u1.label(p39, p40, p41, p42, p43, p44, p45, nil, p46);
    v47.Name = "Name";
    v47.RichText = true;
    v47.Text = GrowtopiaText.ToRichText(p40);
    InventoryChrome.Shadow(v47);

    return v47;
end;

function u1.dot(p48: userdata, p49: number, p50: number, p51: boolean) -- Line: 108
    -- upvalues: Color3_fromRGB (copy), u1 (copy)
    local v52;

    if p51 then
        v52 = Color3_fromRGB(113, 246, 163);
    else
        v52 = Color3_fromRGB(162, 186, 202);
    end;

    u1.frame(p48, "Presence", p49 + 2, p50, 7, 2, v52);
    u1.frame(p48, "Presence", p49 + 2, p50 + 9, 7, 2, v52);
    u1.frame(p48, "Presence", p49, p50 + 2, 2, 7, v52);
    u1.frame(p48, "Presence", p49 + 9, p50 + 2, 2, 7, v52);

    if p51 then
        u1.frame(p48, "Presence", p49 + 2, p50 + 2, 7, 7, v52);
        u1.frame(p48, "Shine", p49 + 2, p50 + 1, 5, 2, Color3_fromRGB(194, 255, 181));
    end;
end;

function u1.outline(p53: userdata, p54) -- Line: 120
    -- upvalues: u1 (copy)
    local v55 = u1.frame(p53, "Outline", 0, 0, 0, 0);
    v55.ZIndex = 7;
    v55.Size = UDim2.fromScale(1, 1);

    for _, v in { { 0, 0, 1, 0 }, { 0, 1, 1, 0 }, { 0, 0, 0, 1 }, { 1, 0, 0, 1 } } do
        local v56 = u1.frame(v55, "Edge", 0, 0, 0, 0, p54);
        v56.Position = UDim2.new(v[1], -2 * v[1], v[2], -2 * v[2]);
        v56.Size = UDim2.new(v[3], 2 - 2 * v[3], v[4], 2 - 2 * v[4]);
    end;
end;

function u1.hit(p57: userdata, p58: string, p59: number, p60: number, p61: number, p62: number, p63: function, u64) -- Line: 131
    -- upvalues: u1 (copy), u2 (copy), Color3_fromRGB (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p58;
    TextButton.Text = "";
    TextButton.BorderSizePixel = 0;
    TextButton.BackgroundTransparency = u64 and 0 or 1;
    TextButton.BackgroundColor3 = u64 or u1.deep;
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = true;
    u1.place(TextButton, p59, p60, p61, p62);
    TextButton.Parent = p57;
    u2[TextButton] = p63;
    TextButton.Activated:Connect(p63);
    TextButton.Destroying:Once(function() -- Line: 16
        -- upvalues: u2 (ref), TextButton (copy)
        u2[TextButton] = nil;
    end);
    TextButton.MouseEnter:Connect(function() -- Line: 143
        -- upvalues: TextButton (copy), Color3_fromRGB (ref)
        TextButton.BackgroundTransparency = 0;
        TextButton.BackgroundColor3 = Color3_fromRGB(32, 94, 119);
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 147
        -- upvalues: TextButton (copy), u64 (copy), u1 (ref)
        TextButton.BackgroundTransparency = u64 and 0 or 1;
        TextButton.BackgroundColor3 = u64 or u1.deep;
    end);

    return TextButton;
end;

function u1.key(p65: userdata, p66: string, p67: string, p68: number, p69: number, u70: number, u71: number, p72: function, p73, p74: number?, p75: string?, p76: number?) -- Line: 154
    -- upvalues: ButtonColors (copy), GameConsole (copy), u1 (copy), Color3_fromRGB (copy), UDim2_fromOffset (copy), u2 (copy)
    local u77 = p73 or ButtonColors.Secondary;
    local u78, u79 = GameConsole.PixelButton(p65, p66, u77);
    u1.place(u78, p68, p69, u70, u71);
    u79.TextSize = p74 or 16;
    u79.Text = p67;
    u79.TextTruncate = Enum.TextTruncate.AtEnd;
    local v80;

    if u77 == ButtonColors.Primary then
        v80 = Color3_fromRGB(121, 232, 176);
    elseif u77 == ButtonColors.Danger then
        v80 = Color3_fromRGB(237, 136, 144);
    else
        v80 = Color3_fromRGB(100, 155, 171);
    end;

    u1.frame(u78, "TopLip", 5, 0, u70 - 13, 2, v80);
    u1.frame(u78, "LowerLip", 5, u71 - 6, u70 - 13, 2, Color3_fromRGB(8, 41, 60)).BackgroundTransparency = 0.48;

    if p75 then
        local u81 = p76 or 22;
        local u82 = u1.icon(u78, p75, (u70 - u81) / 2 - 1, (u71 - u81) / 2 - 1, u81);

        if p67 ~= "" then
            local u83 = u81 + 6;
            u79.Position = UDim2_fromOffset(u83 - 1, -2);
            u79.Size = UDim2.new(1, -u83, 1, 0);

            local function align() -- Line: 173
                -- upvalues: u70 (copy), u83 (copy), u79 (copy), u82 (copy), UDim2_fromOffset (ref), u71 (copy), u81 (copy)
                local math_max_ret = math.max(3, (u70 - u83 - u79.TextBounds.X) / 2 - 1);
                u82.Position = UDim2_fromOffset(math.floor(math_max_ret), (math.floor((u71 - u81) / 2 - 1)));
            end;

            u79:GetPropertyChangedSignal("TextBounds"):Connect(align);
            local math_max_ret = math.max(3, (u70 - u83 - u79.TextBounds.X) / 2 - 1);
            u82.Position = UDim2_fromOffset(math.floor(math_max_ret), (math.floor((u71 - u81) / 2 - 1)));
        end;
    end;

    u78.Selectable = u77 ~= ButtonColors.Disabled;
    u78.Interactable = u78.Selectable;

    if u78.Interactable then
        u78.MouseEnter:Connect(function() -- Line: 184
            -- upvalues: u78 (copy), u77 (copy), ButtonColors (ref), Color3_fromRGB (ref)
            local v84;

            if u77 == ButtonColors.Danger then
                v84 = Color3_fromRGB(165, 65, 76);
            else
                v84 = ButtonColors.Hover;
            end;

            u78.ImageColor3 = v84;
        end);
        u78.MouseLeave:Connect(function() -- Line: 185
            -- upvalues: u78 (copy), u77 (copy)
            u78.ImageColor3 = u77;
        end);
        u78.MouseButton1Down:Connect(function() -- Line: 186
            -- upvalues: u78 (copy), ButtonColors (ref)
            u78.ImageColor3 = ButtonColors.Pressed;
        end);
        u78.MouseButton1Up:Connect(function() -- Line: 187
            -- upvalues: u78 (copy), u77 (copy)
            u78.ImageColor3 = u77;
        end);
        u2[u78] = p72;
        u78.Activated:Connect(p72);
        u78.Destroying:Once(function() -- Line: 16
            -- upvalues: u2 (ref), u78 (copy)
            u2[u78] = nil;
        end);
    end;

    return u78;
end;

function u1.input(p85: userdata, p86: string, p87: string, p88: string, p89: number, p90: number, p91: number, p92: number, p93: boolean) -- Line: 193
    -- upvalues: u1 (copy), Color3_fromRGB (copy), InventoryChrome (copy)
    local v94 = u1.frame(p85, p86, p89, p90, p91, p92, Color3_fromRGB(9, 41, 59));
    u1.frame(v94, "Inset", 0, 0, p91, 3, Color3_fromRGB(6, 29, 45));
    u1.frame(v94, "Lip", 0, p92, p91, 2, Color3_fromRGB(57, 119, 139));
    local v95 = p93 and 40 or 12;

    if p93 then
        u1.icon(v94, "search", 11, (p92 - 20) / 2, 20, u1.ice);
    end;

    local TextBox = Instance.new("TextBox");
    TextBox.Name = p86 .. "Input";
    TextBox.Text = p88;
    TextBox.PlaceholderText = p87;
    TextBox.PlaceholderColor3 = Color3_fromRGB(177, 210, 223);
    TextBox.ClearTextOnFocus = false;
    TextBox.TextColor3 = u1.white;
    TextBox.BackgroundTransparency = 1;
    TextBox.FontFace = InventoryChrome.FONT_SEMI;
    TextBox.TextSize = p91 < 194 and 14 or 16;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextTruncate = Enum.TextTruncate.AtEnd;
    TextBox.Selectable = true;
    TextBox.ZIndex = 2;
    u1.place(TextBox, v95, 0, p91 - v95 - 6, p92);
    TextBox.Parent = v94;
    u1.outline(v94, u1.gold);
    local Outline = v94:FindFirstChild("Outline");
    Outline.Visible = false;
    TextBox.Focused:Connect(function() -- Line: 218
        -- upvalues: Outline (copy)
        Outline.Visible = true;
    end);
    TextBox.FocusLost:Connect(function() -- Line: 219
        -- upvalues: Outline (copy)
        Outline.Visible = false;
    end);

    return TextBox;
end;

function u1.scroll(p96: userdata, p97: string, p98: number, p99: number, p100: number, p101: number, p102: number) -- Line: 223
    -- upvalues: UDim2_fromOffset (copy), Color3_fromRGB (copy), u1 (copy)
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = p97;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.CanvasSize = UDim2_fromOffset(0, p102);
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB(113, 174, 194);
    ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable;
    u1.place(ScrollingFrame, p98, p99, p100, p101);
    ScrollingFrame.Parent = p96;

    return ScrollingFrame;
end;

return u1;