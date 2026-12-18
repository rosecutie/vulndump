-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local script_Parent = script.Parent;
local AssetImages = require(script_Parent.AssetImages);
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(48, 98, 126);
local ACCENT = GameConsole.ACCENT;

function v1.mount(u2: userdata, u3: function, p4: function, p5: function, p6: function) -- Line: 21
    -- upvalues: GameConsole (copy), InventoryChrome (copy), AssetImages (copy), ACCENT (copy), Color3_fromRGB_ret (copy), GuiService (copy)
    local u7 = GameConsole.Box("ImageLabel", u2, "ArrangeBar", Color3.fromRGB(18, 61, 81), 0.04);
    u7.ZIndex = 1000;
    u7.Visible = false;
    u7.Active = true;
    u7:FindFirstChild("ChatFill").ZIndex = 1000;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Selection";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.fromOffset(17, 10);
    TextLabel.TextWrapped = true;
    TextLabel.ZIndex = 1002;
    TextLabel.Parent = u7;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "SizeSlider";
    TextButton.Text = "";
    TextButton.BackgroundTransparency = 1;
    TextButton.AutoButtonColor = false;
    TextButton.ZIndex = 1001;
    TextButton.Parent = u7;

    local function sprite(p8: userdata, p9: string, p10, p11: number) -- Line: 49
        -- upvalues: AssetImages (ref)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = p9;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ScaleType = Enum.ScaleType.Slice;
        ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageLabel.SliceCenter = Rect.new(9, 9, 22, 22);
        ImageLabel.ImageColor3 = p10;
        ImageLabel.ZIndex = p11 + 1000;
        ImageLabel.Parent = p8;

        return ImageLabel;
    end;

    local u12 = sprite(TextButton, "Track", Color3.fromRGB(69, 106, 123), 2);
    u12.Position = UDim2.new(0, 15, 0.5, -9);
    u12.Size = UDim2.new(1, -30, 0, 18);
    local u13 = sprite(u12, "Fill", ACCENT, 3);
    local u14 = sprite(u12, "Thumb", Color3.new(1, 1, 1), 4);
    u14.AnchorPoint = Vector2.new(0.5, 0.5);
    u14.Size = UDim2.fromOffset(30, 34);
    local u15 = nil;
    local u16 = 0;

    local function move(p17) -- Line: 72
        -- upvalues: u7 (copy), u15 (ref), u12 (copy), u16 (ref), u3 (copy)
        if not (u7.Visible and u15) then
            return;
        end;

        local v18 = (p17.X - u12.AbsolutePosition.X) / math.max(1, u12.AbsoluteSize.X);
        local v19 = math.clamp(v18, 0, 1) * 100;
        local math_round_ret = math.round(v19);

        if math_round_ret ~= u16 then
            u3(math_round_ret);
        end;
    end;

    local UIDragDetector = Instance.new("UIDragDetector");
    UIDragDetector.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset;
    UIDragDetector.DragStart:Connect(move);
    UIDragDetector.DragContinue:Connect(move);
    UIDragDetector.Parent = TextButton;

    local function button(p20: string, p21) -- Line: 83
        -- upvalues: GameConsole (ref), u7 (copy)
        local v22, v23 = GameConsole.PixelButton(u7, p20, p21);
        v22.ZIndex = 1001;
        v23.ZIndex = 1003;
        v23.Text = p20;

        return v22, v23;
    end;

    local u24, u25 = GameConsole.PixelButton(u7, "Dock", Color3_fromRGB_ret);
    u24.ZIndex = 1001;
    u25.ZIndex = 1003;
    u25.Text = "Dock";
    local u26, u27 = GameConsole.PixelButton(u7, "Reset", Color3_fromRGB_ret);
    u26.ZIndex = 1001;
    u27.ZIndex = 1003;
    u27.Text = "Reset";
    local u28, v29 = GameConsole.PixelButton(u7, "Cancel", Color3_fromRGB_ret);
    u28.ZIndex = 1001;
    v29.ZIndex = 1003;
    v29.Text = "Cancel";
    local u30 = v29;
    local u31, u32 = GameConsole.PixelButton(u7, "Done", ACCENT);
    u31.ZIndex = 1001;
    u32.ZIndex = 1003;
    u32.Text = "Done";
    local CaptionShadow = u31:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    local u33 = false;

    local function layout() -- Line: 98
        -- upvalues: GuiService (ref), u2 (copy), u7 (copy), u33 (ref), u25 (copy), TextLabel (copy), u15 (ref), TextButton (copy), u24 (copy), u26 (copy), u28 (copy), u31 (copy), u27 (copy), u30 (copy), u32 (copy)
        local InsetArea = GuiService:GetInsetArea(u2.ScreenInsets);
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets);
        local math_max_ret = math.max(0, InsetArea2.Min.Y - InsetArea.Min.Y);
        local math_max_ret2 = math.max(0, InsetArea.Max.Y - InsetArea2.Max.Y);
        local math_min_ret = math.min(520, u2.AbsoluteSize.X - 12, InsetArea2.Width - 12);
        local math_round_ret = math.round((InsetArea2.Min.X + InsetArea2.Max.X) * 0.5 - InsetArea.Min.X);
        u7.Size = UDim2.fromOffset(math_min_ret, 116);
        u7.AnchorPoint = Vector2.new(0.5, u33 and 1 or 0);
        local v34;

        if u33 then
            v34 = UDim2.new(0, math_round_ret, 1, -math_max_ret2 - 4);
        else
            v34 = UDim2.fromOffset(math_round_ret, math_max_ret + 4);
        end;

        u7.Position = v34;
        u25.Text = u33 and "Raise" or "Lower";
        local v35 = math_min_ret < 350 and 14 or (math_min_ret < 440 and 16 or 18);
        TextLabel.TextSize = v35;
        TextLabel.Size = UDim2.fromOffset(u15 and 130 or math_min_ret - 36, 44);
        TextButton.Position = UDim2.fromOffset(148, 10);
        TextButton.Size = UDim2.fromOffset(math_min_ret - 165, 44);
        local v36 = (math_min_ret - 24) / 4;

        for i, v in ipairs({
            u24,
            u26,
            u28,
            u31
        }) do
            v.Position = UDim2.fromOffset(math.round((i - 1) * v36) + 13, 56);
            v.Size = UDim2.fromOffset(math.floor(v36) - 5, 44);
        end;

        for _, v in ipairs({
            u25,
            u27,
            u30,
            u32
        }) do
            v.TextSize = v35;
        end;
    end;

    u24.Activated:Connect(function() -- Line: 123
        -- upvalues: u33 (ref), layout (copy)
        u33 = not u33;
        layout();
    end);
    u26.Activated:Connect(p4);
    u28.Activated:Connect(p5);
    u31.Activated:Connect(p6);

    local function selectButton(p37: string?, p38: number) -- Line: 130
        -- upvalues: u15 (ref), u16 (ref), TextLabel (copy), TextButton (copy), u13 (copy), u14 (copy), layout (copy)
        local v39 = u15 ~= p37;
        u15 = p37;
        local math_round_ret = math.round(p38);
        u16 = math.clamp(math_round_ret, 0, 100);
        TextLabel.Text = not p37 and "Drag a button to move it. Tap to resize." or string.format("%s\nSize %d%%", p37, u16);
        TextButton.Visible = p37 ~= nil;
        u13.Visible = u16 > 0;
        u13.Size = UDim2.fromScale(u16 / 100, 1);
        u14.Position = UDim2.fromScale(u16 / 100, 0.5);

        if v39 then
            layout();
        end;
    end;

    local function resize() -- Line: 142
        -- upvalues: u7 (copy), layout (copy)
        if u7.Visible then
            layout();
        end;
    end;

    local u40 = u2:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    local u41 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);
    u7.Destroying:Once(function() -- Line: 147
        -- upvalues: u40 (copy), u41 (copy)
        u40:Disconnect();
        u41:Disconnect();
    end);
    local v42 = u15 ~= nil;
    u15 = nil;
    u16 = 0;
    TextLabel.Text = "Drag a button to move it. Tap to resize.";
    TextButton.Visible = false;
    u13.Visible = u16 > 0;
    u13.Size = UDim2.fromScale(u16 / 100, 1);
    u14.Position = UDim2.fromScale(u16 / 100, 0.5);

    if v42 then
        layout();
    end;

    return {
        Show = function(p43: boolean) -- Line: 153, Name: Show
            -- upvalues: layout (copy), u7 (copy)
            if p43 then
                layout();
            end;

            u7.Visible = p43;
        end,

        Select = selectButton,

        Destroy = function() -- Line: 158, Name: Destroy
            -- upvalues: u7 (copy)
            u7:Destroy();
        end
    };
end;

return v1;