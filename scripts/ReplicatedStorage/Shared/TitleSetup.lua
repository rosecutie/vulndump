-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local ClientSettings = require(script_Parent.ClientSettings);
local DialogMotion = require(script.Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local GameConsole = require(script_Parent.GameConsole);
local GraphicsSettings = require(script_Parent.GraphicsSettings);
local v1 = {};
local FONT = InventoryChrome.FONT;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(190, 222, 234);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 231, 178);
local Color3_fromRGB_ret3 = Color3.fromRGB(30, 106, 138);
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Primary = InventoryChrome.ButtonColors.Primary;
local Color3_fromRGB_ret4 = Color3.fromRGB(10, 44, 60);
local TweenInfo_new_ret = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u2 = { {
        tier = "Low",
        value = 0.2
    }, {
        tier = "Medium",
        value = 0.6
    }, {
        tier = "High",
        value = 1
    } };
local u3 = {
    Low = "No shadows, lighter weather, the fewest particles and a shorter zoom-out. Smoothest on phones and older computers.",
    Medium = "Fewer particles and lighter weather. Computers keep the shadows; phones skip them.",
    High = "Every shadow, particle and weather effect."
};

local function moving() -- Line: 58
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function blank(p4: userdata, p5: string) -- Line: 62
    local Frame = Instance.new("Frame");
    Frame.Name = p5;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p4;

    return Frame;
end;

local function solid(p6: userdata, p7: string, p8, p9: number?) -- Line: 71
    local Frame = Instance.new("Frame");
    Frame.Name = p7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p6;
    Frame.BackgroundColor3 = p8;
    Frame.BackgroundTransparency = p9 or 0;

    return Frame;
end;

local function text(p10: userdata, p11: string, p12: string, p13: number, p14, p15: boolean?) -- Line: 80
    -- upvalues: FONT (copy), InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p11;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p12;
    TextLabel.TextSize = p13;
    TextLabel.TextColor3 = p14;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = p10;

    if p15 then
        InventoryChrome.Shadow(TextLabel);
    end;

    return TextLabel;
end;

local function cross(p16: userdata) -- Line: 96
    -- upvalues: Color3_new_ret (copy)
    for _, v in ipairs({ 45, -45 }) do
        local Frame = Instance.new("Frame");
        Frame.Name = "Bar";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = p16;
        Frame.BackgroundColor3 = Color3_new_ret;
        Frame.BackgroundTransparency = 0;
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.new(0.5, -1, 0.5, -2);
        Frame.Size = UDim2.new(0.44, 0, 0, 4);
        Frame.Rotation = v;
        Frame.ZIndex = 4;
    end;
end;

local function paintButton(p17: userdata, p18: boolean) -- Line: 108
    -- upvalues: GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy), Primary (copy), Secondary (copy)
    if GuiService.ReducedMotionEnabled then
        local v19;

        if p18 then
            v19 = Primary;
        else
            v19 = Secondary;
        end;

        p17.ImageColor3 = v19;

        return;
    end;

    local v20 = {};
    local v21;

    if p18 then
        v21 = Primary;
    else
        v21 = Secondary;
    end;

    v20.ImageColor3 = v21;
    TweenService:Create(p17, TweenInfo_new_ret, v20):Play();
end;

function v1.mount(u22: userdata, u23: table) -- Line: 116
    -- upvalues: Color3_fromRGB_ret4 (copy), GameConsole (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), FONT (copy), InventoryChrome (copy), Secondary (copy), cross (copy), Primary (copy), GuiService (copy), UserInputService (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u2 (copy), GraphicsSettings (copy), ClientSettings (copy), paintButton (copy), u3 (copy), AssetImages (copy), DialogMotion (copy), GameAudio (copy)
    local Parent = u22.Parent;
    local Frame = Instance.new("Frame");
    Frame.Name = "TitlePanelShade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = u22;
    Frame.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;
    Frame.Visible = false;
    Frame.ZIndex = 8;
    local u24 = GameConsole.Box("ImageLabel", Frame, "TitlePanel", Color3_fromRGB_ret3, 0.04);
    u24.AnchorPoint = Vector2.new(0.5, 0.5);
    u24.Active = true;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Title";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = "";
    TextLabel.TextSize = 28;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.ZIndex = 3;
    TextLabel.Parent = u24;
    InventoryChrome.Shadow(TextLabel);
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    local u25 = GameConsole.PixelButton(u24, "Close", Secondary);
    cross(u25);
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Page";
    Frame2.BackgroundTransparency = 1;
    Frame2.Parent = u24;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Rows";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Size = UDim2.fromScale(1, 1);
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 6;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.Parent = Frame2;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 8);
    UIListLayout.Parent = ScrollingFrame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Footer";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = u24;
    local u26, u27 = GameConsole.PixelButton(Frame3, "Play", Primary);
    local u28 = nil;
    local u29 = "";
    local u30 = nil;
    local u31 = false;
    local u32 = false;
    local u33 = {};
    local u34 = nil;

    local function metrics() -- Line: 167
        -- upvalues: u22 (copy), GuiService (ref)
        local AbsoluteSize = u22.AbsoluteSize;
        local Y = GuiService:GetGuiInset().Y;
        local math_max_ret = math.max(1, AbsoluteSize.Y - Y);
        local v35 = AbsoluteSize.X < 600 and true or math_max_ret < 430;
        local math_min_ret = math.min(AbsoluteSize.X / 34, math_max_ret / 24);
        local math_round_ret = math.round(math_min_ret);
        local math_clamp_ret = math.clamp(math_round_ret, 14, 20);
        local v36 = {
            text = math_clamp_ret,
            head = math_clamp_ret + 3,
            title = math_clamp_ret + 9
        };
        local math_round_ret2 = math.round(math_clamp_ret * 2.4);
        v36.button = math.clamp(math_round_ret2, 38, 50);
        v36.pad = v35 and 12 or 18;
        local math_min_ret2 = math.min(AbsoluteSize.X - 16, 600);
        v36.width = math.max(1, math_min_ret2);
        v36.maxHeight = math_max_ret - (v35 and 8 or 40);
        v36.top = Y;
        v36.usable = math_max_ret;
        v36.narrow = v35;

        return v36;
    end;

    local u37 = metrics();

    local function selectControl(p38: userdata?) -- Line: 188
        -- upvalues: UserInputService (ref), GuiService (ref)
        if p38 and (UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) then
            GuiService.SelectedObject = p38;
        end;
    end;

    local u39 = 0;

    local function nextOrder() -- Line: 196
        -- upvalues: u39 (ref)
        u39 = u39 + 1;

        return u39;
    end;

    local function rowWidth() -- Line: 200
        -- upvalues: u37 (ref)
        return u37.width - 17 - u37.pad * 2 - 10;
    end;

    local function holder(p40: string, p41: number?) -- Line: 203
        -- upvalues: ScrollingFrame (copy), u39 (ref)
        local Frame4 = Instance.new("Frame");
        Frame4.Name = p40;
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame4.LayoutOrder = u39;
        Frame4.Size = UDim2.new(1, -10, 0, p41 or 0);

        if not p41 then
            Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        return Frame4;
    end;

    local function heading(p42: string) -- Line: 210
        -- upvalues: u37 (ref), ScrollingFrame (copy), u39 (ref), Color3_fromRGB_ret2 (ref), FONT (ref), InventoryChrome (ref)
        local v43 = u37.head + 10;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Heading";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame4.LayoutOrder = u39;
        Frame4.Size = UDim2.new(1, -10, 0, v43 or 0);

        if not v43 then
            Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        local head = u37.head;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = p42;
        TextLabel2.TextSize = head;
        TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame4;
        InventoryChrome.Shadow(TextLabel2);
        TextLabel2.Position = UDim2.fromOffset(0, 6);
        TextLabel2.Size = UDim2.new(1, 0, 0, u37.head + 4);
    end;

    local function hint(p44: string) -- Line: 216
        -- upvalues: ScrollingFrame (copy), u39 (ref), u37 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref)
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Hint";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame4.LayoutOrder = u39;
        Frame4.Size = UDim2.new(1, -10, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        local text2 = u37.text;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = p44;
        TextLabel2.TextSize = text2;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame4;
        InventoryChrome.Shadow(TextLabel2);
        TextLabel2.TextWrapped = true;
        TextLabel2.Size = UDim2.fromScale(1, 0);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;

        return TextLabel2;
    end;

    local function detailRow() -- Line: 226
        -- upvalues: u37 (ref), ScrollingFrame (copy), u39 (ref), u2 (ref), GameConsole (ref), Secondary (ref), GraphicsSettings (ref), ClientSettings (ref), u34 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), u33 (copy), paintButton (ref), u3 (ref)
        local button = u37.button;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Detail";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame4.LayoutOrder = u39;
        Frame4.Size = UDim2.new(1, -10, 0, button or 0);

        if not button then
            Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        local math_floor_ret = math.floor((u37.width - 17 - u37.pad * 2 - 10 - 16) / 3);
        local u45 = {};

        for i, v in ipairs(u2) do
            local u46, v47 = GameConsole.PixelButton(Frame4, v.tier, Secondary);
            u46.AnchorPoint = Vector2.new(0.5, 0.5);
            u46.Position = UDim2.fromOffset(math.round((i - 1) * (math_floor_ret + 8) + math_floor_ret / 2), (math.round(u37.button / 2)));
            u46.Size = UDim2.fromOffset(math_floor_ret, u37.button);
            v47.Text = v.tier;
            v47.TextSize = u37.text + 1;
            u46.Activated:Connect(function() -- Line: 238
                -- upvalues: GraphicsSettings (ref), v (copy), ClientSettings (ref), GameConsole (ref), u46 (copy)
                if GraphicsSettings.Tier() == v.tier then
                    return;
                end;

                ClientSettings.Set("d", v.value);
                GameConsole.Pop(u46, 1.08);
            end);
            u45[v.tier] = u46;
            u34 = u34 or u46;
        end;

        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Hint";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame5.LayoutOrder = u39;
        Frame5.Size = UDim2.new(1, -10, 0, 0);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        local text2 = u37.text;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = "";
        TextLabel2.TextSize = text2;
        TextLabel2.TextColor3 = Color3_fromRGB_ret;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame5;
        InventoryChrome.Shadow(TextLabel2);
        TextLabel2.TextWrapped = true;
        TextLabel2.Size = UDim2.fromScale(1, 0);
        TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
        table.insert(u33, function() -- Line: 247
            -- upvalues: GraphicsSettings (ref), u45 (copy), paintButton (ref), TextLabel2 (copy), u3 (ref)
            local v48 = GraphicsSettings.Tier();

            for i, v in pairs(u45) do
                paintButton(v, i == v48);
            end;

            TextLabel2.Text = u3[v48] or "";
        end);
    end;

    local function toggleRow(p49: string, p50: string, u51: function, u52: function, p53: string?) -- Line: 255
        -- upvalues: u37 (ref), ScrollingFrame (copy), u39 (ref), AssetImages (ref), Color3_new_ret (ref), FONT (ref), InventoryChrome (ref), GameConsole (ref), Color3_fromRGB_ret (ref), u33 (copy), u34 (ref)
        local math_round_ret = math.round(u37.text * 2.2);
        local math_max_ret = math.max(40, math_round_ret);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = p49;
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Parent = ScrollingFrame;
        u39 = u39 + 1;
        Frame4.LayoutOrder = u39;
        Frame4.Size = UDim2.new(1, -10, 0, math_max_ret or 0);

        if not math_max_ret then
            Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Toggle";
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.Parent = Frame4;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Box";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = AssetImages.Get("checkbox.png");
        ImageLabel.ImageRectSize = Vector2.new(32, 32);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
        ImageLabel.Position = UDim2.new(0, 0, 0.5, 0);
        ImageLabel.Size = UDim2.fromOffset(32, 32);
        ImageLabel.ZIndex = 3;
        ImageLabel.Parent = Frame4;
        local v54 = u37.text + 1;
        local TextLabel2 = Instance.new("TextLabel");
        TextLabel2.Name = "Text";
        TextLabel2.BackgroundTransparency = 1;
        TextLabel2.FontFace = FONT;
        TextLabel2.Text = p50;
        TextLabel2.TextSize = v54;
        TextLabel2.TextColor3 = Color3_new_ret;
        TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel2.ZIndex = 3;
        TextLabel2.Parent = Frame4;
        InventoryChrome.Shadow(TextLabel2);
        TextLabel2.Position = UDim2.fromOffset(42, 0);
        TextLabel2.Size = UDim2.new(1, -42, 1, 0);
        TextButton.Activated:Connect(function() -- Line: 278
            -- upvalues: u52 (copy), u51 (copy), GameConsole (ref), ImageLabel (copy)
            u52(not u51());
            GameConsole.Pop(ImageLabel, 1.25);
        end);

        if p53 then
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Hint";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Parent = ScrollingFrame;
            u39 = u39 + 1;
            Frame5.LayoutOrder = u39;
            Frame5.Size = UDim2.new(1, -10, 0, 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            local text2 = u37.text;
            local TextLabel3 = Instance.new("TextLabel");
            TextLabel3.Name = "Text";
            TextLabel3.BackgroundTransparency = 1;
            TextLabel3.FontFace = FONT;
            TextLabel3.Text = p53;
            TextLabel3.TextSize = text2;
            TextLabel3.TextColor3 = Color3_fromRGB_ret;
            TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel3.ZIndex = 3;
            TextLabel3.Parent = Frame5;
            InventoryChrome.Shadow(TextLabel3);
            TextLabel3.TextWrapped = true;
            TextLabel3.Size = UDim2.fromScale(1, 0);
            TextLabel3.AutomaticSize = Enum.AutomaticSize.Y;
        end;

        table.insert(u33, function() -- Line: 283
            -- upvalues: ImageLabel (copy), u51 (copy)
            ImageLabel.ImageRectOffset = Vector2.new(u51() and 32 or 0, 0);
        end);
        u34 = u34 or TextButton;
    end;

    local function settingToggle(p55: string, p56: string, u57: any, p58: string?) -- Line: 288
        -- upvalues: toggleRow (copy), ClientSettings (ref)
        toggleRow(p55, p56, function() -- Line: 289
            -- upvalues: ClientSettings (ref), u57 (copy)
            return ClientSettings.Get(u57) == true;
        end, function(p59) -- Line: 290
            -- upvalues: ClientSettings (ref), u57 (copy)
            ClientSettings.Set(u57, p59);
        end, p58);
    end;

    local function fillRows() -- Line: 293
        -- upvalues: ScrollingFrame (copy), UIListLayout (copy), u33 (copy), u34 (ref), u39 (ref), u28 (ref), heading (copy), detailRow (copy), toggleRow (copy), ClientSettings (ref), u23 (copy), u37 (ref), Color3_fromRGB_ret (ref), FONT (ref), InventoryChrome (ref), UserInputService (ref)
        for _, child in ipairs(ScrollingFrame:GetChildren()) do
            if child ~= UIListLayout then
                child:Destroy();
            end;
        end;

        table.clear(u33);
        u34 = nil;
        u39 = 0;
        ScrollingFrame.CanvasPosition = Vector2.zero;

        if u28 == "settings" then
            heading("Graphics");
            detailRow();
            local u60 = "sh";
            local u61 = "sh";
            toggleRow("Shaders", "Shaders", function() -- Line: 289
                -- upvalues: ClientSettings (ref), u60 (copy)
                return ClientSettings.Get(u60) == true;
            end, function(p62) -- Line: 290
                -- upvalues: ClientSettings (ref), u61 (copy)
                ClientSettings.Set(u61, p62);
            end, "Dynamic lighting, bloom glow, reflections, and soft shadows. Heavy on performance — best on beefy PCs.");
            local u63 = "b";
            local u64 = "b";
            toggleRow("Boost", "Performance Boost", function() -- Line: 289
                -- upvalues: ClientSettings (ref), u63 (copy)
                return ClientSettings.Get(u63) == true;
            end, function(p65) -- Line: 290
                -- upvalues: ClientSettings (ref), u64 (copy)
                ClientSettings.Set(u64, p65);
            end, "Smoother play on slower devices: plain blue sky, shorter zoom-out, lighter effects and animation.");
            local u66 = "f";
            local u67 = "f";
            toggleRow("Fps", "Show FPS", function() -- Line: 289
                -- upvalues: ClientSettings (ref), u66 (copy)
                return ClientSettings.Get(u66) == true;
            end, function(p68) -- Line: 290
                -- upvalues: ClientSettings (ref), u67 (copy)
                ClientSettings.Set(u67, p68);
            end, nil);
            heading("Sound");
            toggleRow("Music", "Menu music", u23.music, u23.setMusic, "Music on the title screen and in world selection.");
        else
            heading("Pick your graphics");
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Hint";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.Parent = ScrollingFrame;
            u39 = u39 + 1;
            Frame4.LayoutOrder = u39;
            Frame4.Size = UDim2.new(1, -10, 0, 0);
            Frame4.AutomaticSize = Enum.AutomaticSize.Y;
            local text2 = u37.text;
            local TextLabel2 = Instance.new("TextLabel");
            TextLabel2.Name = "Text";
            TextLabel2.BackgroundTransparency = 1;
            TextLabel2.FontFace = FONT;
            TextLabel2.Text = "Go for what runs smoothly on this device. You can change it any time in Options.";
            TextLabel2.TextSize = text2;
            TextLabel2.TextColor3 = Color3_fromRGB_ret;
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.ZIndex = 3;
            TextLabel2.Parent = Frame4;
            InventoryChrome.Shadow(TextLabel2);
            TextLabel2.TextWrapped = true;
            TextLabel2.Size = UDim2.fromScale(1, 0);
            TextLabel2.AutomaticSize = Enum.AutomaticSize.Y;
            detailRow();
            local u69 = "b";
            local u70 = "b";
            toggleRow("Boost", "Performance Boost", function() -- Line: 289
                -- upvalues: ClientSettings (ref), u69 (copy)
                return ClientSettings.Get(u69) == true;
            end, function(p71) -- Line: 290
                -- upvalues: ClientSettings (ref), u70 (copy)
                ClientSettings.Set(u70, p71);
            end, "Smoother play on slower devices: plain blue sky, shorter zoom-out, lighter effects and animation.");

            if UserInputService.TouchEnabled then
                local Frame5 = Instance.new("Frame");
                Frame5.Name = "Hint";
                Frame5.BackgroundTransparency = 1;
                Frame5.BorderSizePixel = 0;
                Frame5.Parent = ScrollingFrame;
                u39 = u39 + 1;
                Frame5.LayoutOrder = u39;
                Frame5.Size = UDim2.new(1, -10, 0, 0);
                Frame5.AutomaticSize = Enum.AutomaticSize.Y;
                local text3 = u37.text;
                local TextLabel3 = Instance.new("TextLabel");
                TextLabel3.Name = "Text";
                TextLabel3.BackgroundTransparency = 1;
                TextLabel3.FontFace = FONT;
                TextLabel3.Text = "Once you\'re in a world, Options > Controls lets you move and size the touch buttons.";
                TextLabel3.TextSize = text3;
                TextLabel3.TextColor3 = Color3_fromRGB_ret;
                TextLabel3.TextXAlignment = Enum.TextXAlignment.Left;
                TextLabel3.ZIndex = 3;
                TextLabel3.Parent = Frame5;
                InventoryChrome.Shadow(TextLabel3);
                TextLabel3.TextWrapped = true;
                TextLabel3.Size = UDim2.fromScale(1, 0);
                TextLabel3.AutomaticSize = Enum.AutomaticSize.Y;
            end;
        end;

        for _, v in ipairs(u33) do
            v();
        end;
    end;

    local AbsoluteSize = u22.AbsoluteSize;

    local function fit() -- Line: 328
        -- upvalues: u32 (ref), u37 (ref), u28 (ref), UIListLayout (copy), DialogMotion (ref), u24 (copy), fit (copy), TextLabel (copy), u25 (copy), Frame2 (copy), Frame3 (copy), u26 (copy), u27 (copy)
        if u32 then
            return;
        end;

        local v72 = u37.pad + 8 + u37.title + 8;
        local v73;

        if u28 == "setup" then
            v73 = u37.button + (u37.narrow and 18 or u37.pad + 14);
        else
            v73 = u37.pad + 10;
        end;

        local math_min_ret = math.min(UIListLayout.AbsoluteContentSize.Y + 4, u37.maxHeight - v72 - v73);
        local math_max_ret = math.max(60, math_min_ret);
        local v74 = v72 + math_max_ret + v73;
        local UDim2_new_ret = UDim2.new(0.5, 0, 0, (math.round(u37.top + u37.usable / 2)));
        local UDim2_fromOffset_ret = UDim2.fromOffset(u37.width, v74);

        if DialogMotion.DeferLayout(u24, fit) then
            return;
        end;

        u24.Position = UDim2_new_ret;
        u24.Size = UDim2_fromOffset_ret;
        local v75 = u37.pad + 7;
        local v76 = u37.width - 17 - u37.pad * 2;
        local v77 = u28 ~= "settings" and 0 or math.round(u37.button * 0.9);
        TextLabel.Position = UDim2.fromOffset(v75, u37.pad + 8 - 2);
        TextLabel.Size = UDim2.fromOffset(v76 - v77 - 8, u37.title + 4);
        TextLabel.TextSize = u37.title;
        u25.Visible = u28 == "settings";
        u25.AnchorPoint = Vector2.new(0.5, 0.5);
        u25.Size = UDim2.fromOffset(v77, v77);
        u25.Position = UDim2.fromOffset(v75 + v76 - math.round(v77 / 2), u37.pad + 8 - 2 + math.round((u37.title + 4) / 2));
        Frame2.Position = UDim2.fromOffset(v75, v72);
        Frame2.Size = UDim2.fromOffset(v76, math_max_ret);
        Frame3.Visible = u28 == "setup";
        Frame3.Position = UDim2.fromOffset(v75, v74 - v73 + 4);
        Frame3.Size = UDim2.fromOffset(v76, u37.button);
        local math_round_ret = math.round(u37.button * 3);
        local math_max_ret2 = math.max(120, math_round_ret);
        u26.AnchorPoint = Vector2.new(0.5, 0.5);
        u26.Size = UDim2.fromOffset(math_max_ret2, u37.button);
        u27.TextSize = u37.text + 2;
        u26.Position = UDim2.fromOffset(v76 - math.round(math_max_ret2 / 2), (math.round(u37.button / 2)));
    end;

    UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 362
        -- upvalues: u28 (ref), u32 (ref), fit (copy)
        if u28 and not u32 then
            fit();
        end;
    end);

    local function render() -- Line: 366
        -- upvalues: u37 (ref), metrics (copy), UIListLayout (copy), TextLabel (copy), u28 (ref), u29 (ref), fillRows (copy), fit (copy)
        u37 = metrics();
        UIListLayout.Padding = UDim.new(0, u37.narrow and 6 or 8);
        TextLabel.Text = u28 == "settings" and "Settings" or `Welcome, {u29}!`;
        fillRows();
        fit();
    end;

    local u78 = ClientSettings.Changed:Connect(function() -- Line: 375
        -- upvalues: u28 (ref), u33 (copy)
        if u28 then
            for _, v in ipairs(u33) do
                v();
            end;
        end;
    end);

    local function open(p79: string) -- Line: 382
        -- upvalues: u28 (ref), u32 (ref), Parent (copy), u31 (ref), DialogMotion (ref), u24 (copy), Frame (copy), AbsoluteSize (ref), u22 (copy), u37 (ref), metrics (copy), UIListLayout (copy), TextLabel (copy), u29 (ref), fillRows (copy), fit (copy), GameAudio (ref), u26 (copy), u34 (ref), UserInputService (ref), GuiService (ref)
        u28 = p79;
        u32 = false;

        if Parent:GetAttribute("DialogOpen") ~= true then
            u31 = true;
            Parent:SetAttribute("DialogOpen", true);
        end;

        DialogMotion.Stop(u24);
        Frame.Visible = true;
        u24.Visible = true;
        AbsoluteSize = u22.AbsoluteSize;
        u37 = metrics();
        UIListLayout.Padding = UDim.new(0, u37.narrow and 6 or 8);
        TextLabel.Text = u28 == "settings" and "Settings" or `Welcome, {u29}!`;
        fillRows();
        fit();
        GameAudio.Play("DialogOpen");
        DialogMotion.Open(u24, {
            shadeAlpha = 0.5,
            shade = Frame
        });
        local v80;

        if u28 == "setup" then
            v80 = u26;
        else
            v80 = u34;
        end;

        if v80 and (UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) then
            GuiService.SelectedObject = v80;
        end;
    end;

    local function close(u81: function?) -- Line: 399
        -- upvalues: u28 (ref), u32 (ref), Frame (copy), GuiService (ref), u31 (ref), Parent (copy), DialogMotion (ref), u24 (copy)
        if not u28 or u32 then
            return;
        end;

        u32 = true;
        DialogMotion.Close(u24, {
            shade = Frame
        }, function() -- Line: 402, Name: done
            -- upvalues: u32 (ref), u28 (ref), Frame (ref), GuiService (ref), u31 (ref), Parent (ref), u81 (copy)
            if not u32 then
                return;
            end;

            u32 = false;
            u28 = nil;
            Frame.Visible = false;

            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(Frame) then
                GuiService.SelectedObject = nil;
            end;

            if u31 then
                u31 = false;
                Parent:SetAttribute("DialogOpen", nil);
            end;

            if u81 then
                u81();
            end;
        end);
    end;

    local function advance() -- Line: 419
        -- upvalues: u28 (ref), u32 (ref), u30 (ref), close (copy)
        if u28 ~= "setup" or u32 then
            return;
        end;

        local v82 = u30;
        u30 = nil;
        close(v82);
    end;

    u25.Activated:Connect(function() -- Line: 426
        -- upvalues: close (copy)
        close();
    end);
    u26.Activated:Connect(advance);
    Frame.InputBegan:Connect(function(p83) -- Line: 429
        -- upvalues: u28 (ref), u32 (ref), u24 (copy), close (copy)
        if u28 ~= "settings" or u32 then
            return;
        end;

        if p83.UserInputType ~= Enum.UserInputType.MouseButton1 and p83.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p83.Position.X, p83.Position.Y);
        local AbsolutePosition = u24.AbsolutePosition;
        local AbsoluteSize2 = u24.AbsoluteSize;

        if Vector2_new_ret.X < AbsolutePosition.X or (Vector2_new_ret.Y < AbsolutePosition.Y or (Vector2_new_ret.X > AbsolutePosition.X + AbsoluteSize2.X or Vector2_new_ret.Y > AbsolutePosition.Y + AbsoluteSize2.Y)) then
            close();
        end;
    end);
    local u87 = UserInputService.InputBegan:Connect(function(p84, p85) -- Line: 436
        -- upvalues: u28 (ref), UserInputService (ref), close (copy), u32 (ref), u30 (ref)
        if not u28 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        local KeyCode = p84.KeyCode;

        if KeyCode == Enum.KeyCode.Escape or KeyCode == Enum.KeyCode.ButtonB then
            if u28 == "settings" then
                close();
            end;
        elseif u28 == "setup" and not (p85 or KeyCode ~= Enum.KeyCode.Return and KeyCode ~= Enum.KeyCode.KeypadEnter) and u28 == "setup" then
            if u32 then
                return;
            end;

            local v86 = u30;
            u30 = nil;
            close(v86);
        end;
    end);
    local u88 = u22:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 445
        -- upvalues: u28 (ref), u32 (ref), u22 (copy), AbsoluteSize (ref), DialogMotion (ref), u24 (copy), render (copy), u37 (ref), metrics (copy), UIListLayout (copy), TextLabel (copy), u29 (ref), fillRows (copy), fit (copy)
        if not u28 or u32 then
            return;
        end;

        local AbsoluteSize2 = u22.AbsoluteSize;

        if AbsoluteSize2 == AbsoluteSize then
            return;
        end;

        AbsoluteSize = AbsoluteSize2;

        if not DialogMotion.DeferLayout(u24, render) then
            u37 = metrics();
            UIListLayout.Padding = UDim.new(0, u37.narrow and 6 or 8);
            TextLabel.Text = u28 == "settings" and "Settings" or `Welcome, {u29}!`;
            fillRows();
            fit();
        end;
    end);
    u22.Destroying:Once(function() -- Line: 452
        -- upvalues: DialogMotion (ref), u24 (copy), u87 (copy), u88 (copy), u78 (copy)
        DialogMotion.Stop(u24);
        u87:Disconnect();
        u88:Disconnect();
        u78:Disconnect();
    end);

    return {
        OpenSettings = function() -- Line: 460, Name: OpenSettings
            -- upvalues: u28 (ref), open (copy)
            if u28 then
                return;
            end;

            open("settings");
        end,

        RunSetup = function(p89: string, p90: function) -- Line: 464, Name: RunSetup
            -- upvalues: u29 (ref), u30 (ref), u28 (ref), DialogMotion (ref), u24 (copy), u37 (ref), metrics (copy), UIListLayout (copy), TextLabel (copy), fillRows (copy), fit (copy), u26 (copy), UserInputService (ref), GuiService (ref), open (copy)
            u29 = p89;
            u30 = p90;

            if u28 ~= "settings" then
                open("setup");

                return;
            end;

            DialogMotion.Stop(u24);
            u28 = "setup";
            u37 = metrics();
            UIListLayout.Padding = UDim.new(0, u37.narrow and 6 or 8);
            TextLabel.Text = u28 == "settings" and "Settings" or `Welcome, {u29}!`;
            fillRows();
            fit();
            local v91 = u26;

            if v91 and (UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) then
                GuiService.SelectedObject = v91;
            end;
        end,

        IsOpen = function() -- Line: 477, Name: IsOpen
            -- upvalues: u28 (ref)
            return u28 ~= nil;
        end
    };
end;

return v1;