-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local AssetImages = require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local CosmeticStyles = require(script.Parent.CosmeticStyles);
local GameAudio = require(script.Parent.GameAudio);
local GrowtopiaText = require(script.Parent.GrowtopiaText);
local HudDevice = require(script.Parent.HudDevice);
local u1 = {};
local u2 = {
    ["0"] = "#ffffff",
    ["1"] = "#adf4ff",
    ["2"] = "#49fc00",
    ["3"] = "#bfdaff",
    ["4"] = "#ff271d",
    ["5"] = "#ebb7ff",
    ["6"] = "#ffca6f",
    ["7"] = "#e6e6e6",
    ["8"] = "#ff9445",
    ["9"] = "#ffee7d",
    ["!"] = "#d1fff9",
    ["@"] = "#ffcdc9",
    ["#"] = "#ff8ff3",
    ["$"] = "#fffcc5",
    ["^"] = "#b5ff97",
    ["&"] = "#feebff",
    w = "#ffffff",
    o = "#fce6ba",
    p = "#ffdff1",
    b = "#000000",
    q = "#0c60a4",
    e = "#19b9ff",
    r = "#6fd357",
    t = "#2f830d",
    a = "#515151",
    s = "#9e9e9e",
    c = "#50ffff"
};
local u3 = nil;
local BindableEvent = Instance.new("BindableEvent");
u1.ACCENT = Color3.fromRGB(201, 242, 101);
u1.GLASS = Color3.fromRGB(48, 140, 172);
u1.GLASS_TRANSPARENCY = 0.42;
local Color3_fromRGB_ret = Color3.fromRGB(19, 38, 12);
local Color3_fromRGB_ret2 = Color3.fromRGB(64, 134, 164);
local Disabled = InventoryChrome.ButtonColors.Disabled;
local Color3_fromRGB_ret3 = Color3.fromRGB(54, 146, 178);
local Color3_fromRGB_ret4 = Color3.fromRGB(48, 134, 164);
local Color3_fromRGB_ret5 = Color3.fromRGB(48, 138, 172);
local Color3_fromRGB_ret6 = Color3.fromRGB(22, 92, 122);
local Color3_fromRGB_ret7 = Color3.fromRGB(10, 34, 48);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret9 = Color3.fromRGB(206, 238, 248);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret10 = Color3.fromRGB(224, 248, 255);
local Color3_fromRGB_ret11 = Color3.fromRGB(185, 224, 240);

local function logTransparency(p4: number) -- Line: 76
    return math.clamp(0.62 - p4 * 0.44, 0.18, 0.62);
end;

local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local FONT_BODY = InventoryChrome.FONT_BODY;
local FONT_MEDIUM = InventoryChrome.FONT_MEDIUM;
local u5 = {
    world = "chat_world.png",
    private = "chat_private.png",
    system = "chat_system.png",
    global = "chat_global.png"
};
local u6 = {
    all = "chat_all.png",
    world = "chat_world.png",
    private = "chat_private.png",
    system = "chat_system.png"
};
local u7 = {
    all = "No messages yet",
    world = "No world chat yet",
    private = "No private messages yet",
    system = "No game messages yet"
};
local Rect_new_ret = Rect.new(9, 9, 22, 22);
local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret6 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret7 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u8 = { "top", "right", "left" };
local u9 = { {
        key = "all",
        label = "All"
    }, {
        key = "world",
        label = "World"
    }, {
        key = "private",
        label = "PM"
    }, {
        key = "system",
        label = "Sys"
    } };

local function escapeRichText(p10: string) -- Line: 122
    return p10:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
end;

local function richText(p11: string) -- Line: 127
    -- upvalues: GrowtopiaText (copy)
    return GrowtopiaText.ToRichText(p11);
end;

local function kindOf(p12: string) -- Line: 133
    return (p12:find("^`c>> from") or (p12:find("^`c>> %(") or p12:find("^`6>>"))) and "private" or ((p12:find("^`w%*%* `5") or p12:find("^`.%*%* `.%[%u+%] Super%-Broadcast")) and "global" or "system");
end;

local function isIncomingPrivate(p13: string) -- Line: 139
    return p13:find("^`c>> from") ~= nil and true or p13:find("^`c>> %(") ~= nil;
end;

local function isSameInput(p14: userdata?, p15: userdata) -- Line: 143
    if p14 then
        return p14 == p15 and true or p14.UserInputType == Enum.UserInputType.MouseButton1 and p15.UserInputType == Enum.UserInputType.MouseButton1;
    end;

    return false;
end;

local function moving() -- Line: 152
    -- upvalues: GuiService (copy)
    return not GuiService.ReducedMotionEnabled;
end;

local function placedByLayout(p16: userdata) -- Line: 158
    local Parent = p16.Parent;
    local v17;

    if Parent == nil then
        v17 = false;
    else
        v17 = Parent:FindFirstChildOfClass("UIListLayout") ~= nil and true or Parent:FindFirstChildOfClass("UIGridLayout") ~= nil;
    end;

    return v17;
end;

local u18 = setmetatable({}, {
    __mode = "k"
});

function u1.ScaleTo(u19: userdata, u20: number, p21: userdata, p22: number?) -- Line: 169
    -- upvalues: u18 (copy), TweenService (copy)
    local u23 = u19:FindFirstChildOfClass("UIScale");

    if not u23 then
        u23 = Instance.new("UIScale");
        u23.Parent = u19;
    end;

    local v24 = u18[u19];
    local u25;

    if v24 then
        u25 = v24.base;
    else
        u25 = u19.Position;
    end;

    if v24 then
        v24.tween:Cancel();
        v24.connection:Disconnect();
    end;

    local AnchorPoint = u19.AnchorPoint;
    local Parent = u19.Parent;
    local v26;

    if Parent == nil then
        v26 = false;
    else
        v26 = Parent:FindFirstChildOfClass("UIListLayout") ~= nil and true or Parent:FindFirstChildOfClass("UIGridLayout") ~= nil;
    end;

    local u27 = not v26 and (AnchorPoint.X ~= 0.5 and true or AnchorPoint.Y ~= 0.5);
    local u28 = u19.AbsoluteSize / math.max(u23.Scale, 0.01);
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = p22 or u23.Scale;
    local u29 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 187, Name: apply
        -- upvalues: NumberValue (copy), u23 (copy), u27 (copy), u19 (copy), u25 (copy), u28 (copy), AnchorPoint (copy)
        local Value = NumberValue.Value;
        u23.Scale = Value;

        if u27 then
            u19.Position = u25 + UDim2.fromOffset(math.round(u28.X * (1 - Value) * (0.5 - AnchorPoint.X)), (math.round(u28.Y * (1 - Value) * (0.5 - AnchorPoint.Y))));
        end;
    end);
    local Value = NumberValue.Value;
    u23.Scale = Value;

    if u27 then
        u19.Position = u25 + UDim2.fromOffset(math.round(u28.X * (1 - Value) * (0.5 - AnchorPoint.X)), (math.round(u28.Y * (1 - Value) * (0.5 - AnchorPoint.Y))));
    end;

    local v30 = TweenService:Create(NumberValue, p21, {
        Value = u20
    });
    local u31 = {
        tween = v30,
        connection = u29,
        base = u25
    };
    u18[u19] = u31;
    v30.Completed:Once(function(p32) -- Line: 200
        -- upvalues: u18 (ref), u19 (copy), u31 (copy), u29 (copy), NumberValue (copy), u20 (copy), u23 (copy), u27 (copy), u25 (copy)
        if u18[u19] ~= u31 or p32 ~= Enum.PlaybackState.Completed then
            return;
        end;

        u29:Disconnect();
        NumberValue:Destroy();

        if u20 == 1 then
            u18[u19] = nil;
            u23.Scale = 1;

            if u27 then
                u19.Position = u25;
            end;
        end;
    end);
    v30:Play();
end;

function u1.Pressable(u33: userdata) -- Line: 215
    -- upvalues: GuiService (copy), u1 (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy)
    local u34 = false;

    local function push(p35: boolean) -- Line: 217
        -- upvalues: u34 (ref), u33 (copy), GuiService (ref), u1 (ref), TweenInfo_new_ret2 (ref), TweenInfo_new_ret3 (ref)
        if u34 == p35 then
            return;
        end;

        u34 = p35;
        local Parent = u33.Parent;
        local v36;

        if Parent == nil then
            v36 = false;
        else
            v36 = Parent:FindFirstChildOfClass("UIListLayout") ~= nil and true or Parent:FindFirstChildOfClass("UIGridLayout") ~= nil;
        end;

        if v36 then
            local Caption = u33:FindFirstChild("Caption");

            if Caption then
                Caption.Position = Caption.Position + UDim2.fromOffset(0, p35 and 2 or -2);
            end;
        elseif p35 then
            if not GuiService.ReducedMotionEnabled then
                u1.ScaleTo(u33, 0.92, TweenInfo_new_ret2);
            end;
        else
            u1.ScaleTo(u33, 1, TweenInfo_new_ret3);
        end;
    end;

    u33.InputBegan:Connect(function(p37) -- Line: 229
        -- upvalues: push (copy)
        local UserInputType = p37.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            push(true);
        end;
    end);
    u33.InputEnded:Connect(function(p38) -- Line: 233
        -- upvalues: u34 (ref), u33 (copy), u1 (ref), TweenInfo_new_ret3 (ref)
        local UserInputType = p38.UserInputType;

        if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
            if u34 == false then
                return;
            end;

            u34 = false;
            local Parent = u33.Parent;
            local v39;

            if Parent == nil then
                v39 = false;
            else
                v39 = Parent:FindFirstChildOfClass("UIListLayout") ~= nil and true or Parent:FindFirstChildOfClass("UIGridLayout") ~= nil;
            end;

            if v39 then
                local Caption = u33:FindFirstChild("Caption");

                if Caption then
                    Caption.Position = Caption.Position + UDim2.fromOffset(0, -2);
                end;
            else
                u1.ScaleTo(u33, 1, TweenInfo_new_ret3);
            end;
        end;
    end);
end;

function u1.Pop(p40: userdata, p41: number?) -- Line: 240
    -- upvalues: GuiService (copy), u1 (copy), TweenInfo_new_ret6 (copy)
    if GuiService.ReducedMotionEnabled then
        return;
    end;

    u1.ScaleTo(p40, 1, TweenInfo_new_ret6, p41 or 1.3);
end;

function u1.PixelButton(p42: userdata, p43: string, p44) -- Line: 247
    -- upvalues: AssetImages (copy), InventoryChrome (copy), Rect_new_ret (copy), u1 (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p43;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageButton.ImageColor3 = InventoryChrome.ButtonTint(p44);
    ImageButton.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageButton.ScaleType = Enum.ScaleType.Slice;
    ImageButton.SliceCenter = Rect_new_ret;
    ImageButton.Parent = p42;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Caption";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = InventoryChrome.FONT;
    TextLabel.TextColor3 = InventoryChrome.ButtonColors.Text;
    TextLabel.Text = "";
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.ZIndex = 2;
    TextLabel.Parent = ImageButton;
    local v45 = InventoryChrome.Shadow(TextLabel);
    v45.TextTransparency = 0.64;
    v45.Position = TextLabel.Position + UDim2.fromOffset(1, 1);
    u1.Pressable(ImageButton);

    return ImageButton, TextLabel;
end;

function u1.RichText(p46: string) -- Line: 322
    -- upvalues: richText (copy)
    return richText(p46);
end;

function u1.FormatLine(p47: string, p48: boolean?, p49: string?) -- Line: 326
    -- upvalues: GrowtopiaText (copy), CosmeticStyles (copy), kindOf (copy)
    local v50;

    if p48 then
        v50 = p47;
    else
        v50 = GrowtopiaText.ToRichText(p47);
    end;

    if not (p48 or (not p49 or p49 == "classic")) then
        local Broadcast = CosmeticStyles.GetBroadcast(p49);

        if Broadcast.tag and Broadcast.gradientStops then
            local v51 = CosmeticStyles.GradientRichText(Broadcast.tag .. " Super-Broadcast", Broadcast.gradientStops);
            v50 = v50:gsub((Broadcast.tag .. " Super-Broadcast"):gsub("%[", "%%["):gsub("%]", "%%]"):gsub("%-", "%%-"), v51, 1);
        end;
    end;

    local v52 = p49 and p49 ~= "classic" and "global" or kindOf(p47);
    local v53;

    if v52 == "private" then
        v53 = p47:find("^`c>> from") ~= nil and true or p47:find("^`c>> %(") ~= nil;
    else
        v53 = false;
    end;

    local v54 = {
        Text = v50,
        RichText = not p48,
        Color = Color3.fromHex(p48 and "#ffffff" or "#fce6ba"),
        Kind = v52,
        Time = os.date("%H:%M:%S"),
        Minute = os.date("%H:%M"),
        SbStyle = p49
    };
    local v55;

    if v52 == "private" then
        v55 = not v53;
    else
        v55 = false;
    end;

    v54.IsSelf = v55;
    v54.IncomingPrivate = v53;

    return v54;
end;

local function styleLine(p56: userdata, p57: string, p58: boolean, p59, p60: number, p61: number?) -- Line: 352
    -- upvalues: FONT_BODY (copy), Color3_fromRGB_ret7 (copy)
    p56.FontFace = FONT_BODY;
    p56.TextSize = p60;
    p56.TextColor3 = p59;
    p56.TextTransparency = 0;
    p56.TextStrokeColor3 = Color3_fromRGB_ret7;
    p56.TextStrokeTransparency = 1;
    p56.TextXAlignment = Enum.TextXAlignment.Left;
    p56.TextYAlignment = Enum.TextYAlignment.Top;
    p56.TextWrapped = true;
    p56.RichText = p58;
    p56.Text = p57;

    if p61 then
        p56.ZIndex = p61;
    end;
end;

function u1.CreateLine(p62: userdata, p63: table, p64: number, p65: number) -- Line: 376
    -- upvalues: FONT_BODY (copy), Color3_fromRGB_ret7 (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "ConsoleLine";
    TextLabel.LayoutOrder = p65;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    local Text = p63.Text;
    local RichText = p63.RichText;
    local Color = p63.Color;
    TextLabel.FontFace = FONT_BODY;
    TextLabel.TextSize = p64;
    TextLabel.TextColor3 = Color;
    TextLabel.TextTransparency = 0;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = RichText;
    TextLabel.Text = Text;
    TextLabel.Parent = p62;

    return TextLabel;
end;

function u1.CreateZebraLine(p66: userdata, p67: table, p68: number, p69: number, p70: number, p71: boolean?, p72: number?) -- Line: 390
    -- upvalues: FONT_BODY (copy), Color3_fromRGB_ret7 (copy), AssetImages (copy), u5 (copy), CosmeticStyles (copy), Color3_fromRGB_ret6 (copy)
    local v73 = p72 or 6;
    local math_round_ret = math.round(p68 * 0.88);
    local math_clamp_ret = math.clamp(math_round_ret, 16, 22);
    local v74 = math_clamp_ret + 7;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "ConsoleLine";
    TextLabel.LayoutOrder = p69;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.ZIndex = v73;
    TextLabel.Parent = p66;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Name = "ButtonGap";
    UIPadding.PaddingLeft = UDim.new(0, v74 + 8);
    UIPadding.PaddingRight = UDim.new(0, 8);
    UIPadding.PaddingTop = UDim.new(0, 3);
    UIPadding.PaddingBottom = UDim.new(0, 3);
    UIPadding.Parent = TextLabel;
    local NewText = p67.NewText;

    if not NewText then
        if p67.RichText then
            NewText = p67.Text;
        else
            NewText = p67.Text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
        end;
    end;

    if p71 and p67.Minute then
        local math_max_ret = math.max(13, p68 - 3);
        NewText = string.format("%s  <font color=\"#D4F0FA\" size=\"%d\">%s</font>", NewText, math_max_ret, p67.Minute);
    end;

    local Color = p67.Color;
    TextLabel.FontFace = FONT_BODY;
    TextLabel.TextSize = p68;
    TextLabel.TextColor3 = Color;
    TextLabel.TextTransparency = 0;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Top;
    TextLabel.TextWrapped = true;
    TextLabel.RichText = true;
    TextLabel.Text = NewText;

    if v73 then
        TextLabel.ZIndex = v73;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "KindIcon";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = AssetImages.Get(u5[p67.Kind or "system"] or "chat_system.png");
    ImageLabel.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_floor_ret = math.floor((p68 - math_clamp_ret) / 2);
    ImageLabel.Position = UDim2_fromOffset(-v74 + 2, (math.max(0, math_floor_ret)));
    ImageLabel.ZIndex = v73 + 1;
    ImageLabel.Parent = TextLabel;
    local v75;

    if p67.SbStyle and p67.SbStyle ~= "classic" then
        v75 = CosmeticStyles.GetBroadcast(p67.SbStyle);
    else
        v75 = nil;
    end;

    if not (v75 and (v75.rowBgStart and v75.rowBgEnd)) then
        if p70 % 2 ~= 1 then
            TextLabel.BackgroundTransparency = 1;

            return TextLabel;
        end;

        TextLabel.BackgroundColor3 = Color3_fromRGB_ret6;
        TextLabel.BackgroundTransparency = 0.78;

        return TextLabel;
    end;

    TextLabel.BackgroundColor3 = v75.rowBgStart;
    TextLabel.BackgroundTransparency = 0.24;
    local Frame = Instance.new("Frame");
    Frame.Name = "SbAccent";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = v75.rowAccent or v75.rowBgStart;
    Frame.Position = UDim2.fromOffset(-8 - v74, 0);
    Frame.Size = UDim2.new(0, 3, 1, 0);
    Frame.ZIndex = v73 + 1;
    Frame.Parent = TextLabel;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "SbTopLine";
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = v75.rowAccent or v75.rowBgStart;
    Frame2.BackgroundTransparency = 0.55;
    Frame2.Position = UDim2.fromOffset(-8 - v74, 0);
    Frame2.Size = UDim2.new(1, v74 + 16, 0, 1);
    Frame2.ZIndex = v73 + 1;
    Frame2.Parent = TextLabel;

    return TextLabel;
end;

function u1.Box(p76: string, p77: userdata, p78: string, p79, p80: number) -- Line: 471
    -- upvalues: AssetImages (copy), u1 (copy)
    local Instance_new_ret = Instance.new(p76);
    Instance_new_ret.Name = p78;
    Instance_new_ret.BackgroundTransparency = 1;
    Instance_new_ret.Image = AssetImages.Get("gui_box.png");
    Instance_new_ret.ImageRectSize = Vector2.new(30, 30);
    Instance_new_ret.ScaleType = Enum.ScaleType.Slice;
    Instance_new_ret.SliceCenter = Rect.new(8, 8, 21, 21);
    Instance_new_ret.ResampleMode = Enum.ResamplerMode.Pixelated;

    if p76 == "ImageButton" then
        Instance_new_ret.AutoButtonColor = false;
    end;

    Instance_new_ret.Parent = p77;
    u1.AddFrameFill(Instance_new_ret, p79, p80);

    return Instance_new_ret;
end;

function u1.AddFrameFill(p81: userdata, p82, p83: number) -- Line: 487
    local Frame = Instance.new("Frame");
    Frame.Name = "ChatFill";
    Frame.Position = UDim2.fromOffset(7, 8);
    Frame.Size = UDim2.new(1, -17, 1, -18);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p82;
    Frame.BackgroundTransparency = p83;
    Frame.Parent = p81;
end;

function u1.WaitForMount() -- Line: 498
    -- upvalues: u3 (ref), BindableEvent (copy)
    return u3 or BindableEvent.Event:Wait();
end;

local function makeUnreadBadge(p84: userdata, p85: string, p86: number) -- Line: 502
    -- upvalues: AssetImages (copy), u1 (copy), Rect_new_ret (copy), Font_new_ret (copy), Color3_fromRGB_ret (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p85;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = AssetImages.Get("gui_box_upwhite.png");
    ImageLabel.ImageColor3 = u1.ACCENT;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect_new_ret;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.AutomaticSize = Enum.AutomaticSize.X;
    ImageLabel.Size = UDim2.fromOffset(0, 20);
    ImageLabel.Visible = false;
    ImageLabel.ZIndex = p86;
    ImageLabel.Parent = p84;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Count";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextSize = 12;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.AutomaticSize = Enum.AutomaticSize.X;
    TextLabel.Size = UDim2.fromScale(0, 1);
    TextLabel.Position = UDim2.fromOffset(-1, -2);
    TextLabel.ZIndex = p86 + 1;
    TextLabel.Parent = ImageLabel;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingLeft = UDim.new(0, 6);
    UIPadding.PaddingRight = UDim.new(0, 7);
    UIPadding.Parent = ImageLabel;

    return ImageLabel, TextLabel;
end;

function u1.new(u87: userdata) -- Line: 536
    -- upvalues: AssetImages (copy), u1 (copy), Color3_fromRGB_ret3 (copy), FONT_MEDIUM (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret7 (copy), Font_new_ret (copy), u9 (copy), Color3_fromRGB_ret2 (copy), u6 (copy), makeUnreadBadge (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret4 (copy), FONT_BODY (copy), Color3_new_ret (copy), Disabled (copy), InventoryChrome (copy), HudDevice (copy), u8 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret10 (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret7 (copy), u5 (copy), CosmeticStyles (copy), Color3_fromRGB_ret6 (copy), u7 (copy), TweenInfo_new_ret (copy), GameAudio (copy), Color3_fromRGB_ret5 (copy), TweenInfo_new_ret4 (copy), UserInputService (copy), Rect_new_ret (copy), Color3_fromRGB_ret (copy), u3 (ref), TweenInfo_new_ret5 (copy), GrowtopiaText (copy), u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "GameConsole";
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.fromOffset(0, 0);
    Frame.Size = UDim2.fromScale(1, 0);
    Frame.ZIndex = 5;
    Frame.ClipsDescendants = false;
    Frame.Parent = u87;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "LogFrame";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Active = true;
    ImageLabel.Position = UDim2.fromOffset(0, 0);
    ImageLabel.Size = UDim2.new(1, 0, 0, 0);
    ImageLabel.ImageRectSize = Vector2.new(30, 30);
    ImageLabel.Image = AssetImages.Get("gui_box.png");
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Slice;
    ImageLabel.SliceCenter = Rect.new(8, 8, 21, 21);
    ImageLabel.ClipsDescendants = false;
    ImageLabel.ZIndex = 5;
    ImageLabel.Parent = Frame;
    u1.AddFrameFill(ImageLabel, Color3_fromRGB_ret3, 0.4);
    local ChatFill = ImageLabel:FindFirstChild("ChatFill");
    ChatFill.ZIndex = 6;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Messages";
    ScrollingFrame.Position = UDim2.fromOffset(10, 16);
    ScrollingFrame.Size = UDim2.new(1, -22, 1, -28);
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.Active = true;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 3;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(168, 224, 242);
    ScrollingFrame.ScrollBarImageTransparency = 0.62;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
    ScrollingFrame.ZIndex = 7;
    ScrollingFrame.Parent = ImageLabel;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "LogContainer";
    Frame2.BackgroundTransparency = 1;
    Frame2.Position = UDim2.fromOffset(0, 0);
    Frame2.Size = UDim2.new(1, 0, 0, 0);
    Frame2.AutomaticSize = Enum.AutomaticSize.Y;
    Frame2.ZIndex = 7;
    Frame2.Parent = ScrollingFrame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 0);
    UIListLayout.Parent = Frame2;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "EmptyHint";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_MEDIUM;
    TextLabel.TextColor3 = Color3_fromRGB_ret9;
    TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.Position = UDim2.fromOffset(16, 14);
    TextLabel.Size = UDim2.new(1, -34, 1, -26);
    TextLabel.Visible = false;
    TextLabel.ZIndex = 7;
    TextLabel.Parent = ImageLabel;
    local u88, u89 = u1.PixelButton(ImageLabel, "JumpLatest", u1.ACCENT);
    local CaptionShadow = u88:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow:Destroy();
    end;

    u88.Selectable = false;
    u88.AnchorPoint = Vector2.new(0.5, 1);
    u88.Position = UDim2.new(0.5, 0, 1, -14);
    u88.Size = UDim2.fromOffset(88, 26);
    u88.Visible = false;
    u88.ZIndex = 12;
    u89.Text = "v Latest";
    u89.FontFace = Font_new_ret;
    u89.TextSize = 13;
    u89.Position = UDim2.fromOffset(-1, -1);
    u89.ZIndex = 14;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "ChatToolbar";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2.new(1, 0, 0, 24);
    Frame3.Visible = false;
    Frame3.ZIndex = 8;
    Frame3.Parent = Frame;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Filters";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.new(1, -110, 1, 0);
    Frame4.ZIndex = 8;
    Frame4.Parent = Frame3;
    local UIListLayout2 = Instance.new("UIListLayout");
    UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout2.Padding = UDim.new(0, 3);
    UIListLayout2.Parent = Frame4;
    local u90 = {};

    for i, v in ipairs(u9) do
        local u91, v92 = u1.PixelButton(Frame4, v.label .. "Filter", Color3_fromRGB_ret2);
        local CaptionShadow2 = u91:FindFirstChild("CaptionShadow");
        u91.Selectable = true;
        u91.LayoutOrder = i;
        u91.AutomaticSize = Enum.AutomaticSize.X;
        u91.Size = UDim2.fromOffset(0, 22);
        u91.ZIndex = 9;
        v92.Text = v.label;
        v92.FontFace = Font_new_ret;
        v92.TextSize = 12;
        v92.AutomaticSize = Enum.AutomaticSize.X;
        v92.Size = UDim2.fromScale(0, 1);
        v92.Position = UDim2.fromOffset(0, -1);
        v92.LayoutOrder = 2;
        v92.ZIndex = 11;
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Icon";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = AssetImages.Get(u6[v.key]);
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.Size = UDim2.fromOffset(13, 13);
        ImageLabel2.LayoutOrder = 1;
        ImageLabel2.ZIndex = 11;
        ImageLabel2.Parent = u91;
        local UIListLayout3 = Instance.new("UIListLayout");
        UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout3.Padding = UDim.new(0, 4);
        UIListLayout3.Parent = u91;
        local UIPadding = Instance.new("UIPadding");
        UIPadding.PaddingLeft = UDim.new(0, 6);
        UIPadding.PaddingRight = UDim.new(0, 6);
        UIPadding.PaddingBottom = UDim.new(0, 2);
        UIPadding.Parent = u91;
        local u93, v94 = makeUnreadBadge(Frame3, v.label .. "Unread", 13);

        local function placeBadge() -- Line: 700
            -- upvalues: u91 (copy), Frame3 (copy), u93 (copy)
            local v95 = u91.AbsolutePosition - Frame3.AbsolutePosition;
            u93.Position = UDim2.fromOffset(math.round(v95.X + u91.AbsoluteSize.X - 3), (math.round(v95.Y + 2)));
        end;

        u91:GetPropertyChangedSignal("AbsolutePosition"):Connect(placeBadge);
        u91:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeBadge);
        u90[v.key] = {
            button = u91,
            caption = v92,
            shadow = CaptionShadow2,
            badge = u93,
            count = v94,
            pad = UIPadding
        };
    end;

    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Actions";
    Frame5.BackgroundTransparency = 1;
    Frame5.AnchorPoint = Vector2.new(1, 0);
    Frame5.Position = UDim2.new(1, 0, 0, 0);
    Frame5.Size = UDim2.fromOffset(92, 22);
    Frame5.ZIndex = 8;
    Frame5.Parent = Frame3;
    local UIListLayout3 = Instance.new("UIListLayout");
    UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout3.Padding = UDim.new(0, 3);
    UIListLayout3.Parent = Frame5;
    local u96, v97 = u1.PixelButton(Frame5, "PcReply", Color3_fromRGB_ret2);
    u96.Selectable = true;
    u96.LayoutOrder = 1;
    u96.Size = UDim2.fromOffset(46, 22);
    u96.Visible = false;
    u96.ZIndex = 9;
    v97.Text = "Reply";
    v97.FontFace = Font_new_ret;
    v97.TextSize = 11;
    v97.TextColor3 = Color3_fromRGB_ret8;
    v97.Position = UDim2.fromOffset(-1, -2);
    v97.ZIndex = 11;
    local u98, v99 = u1.PixelButton(Frame5, "MoveDock", Color3_fromRGB_ret2);
    local CaptionShadow2 = u98:FindFirstChild("CaptionShadow");

    if CaptionShadow2 then
        CaptionShadow2:Destroy();
    end;

    v99.Visible = false;
    u98.Selectable = true;
    u98.LayoutOrder = 2;
    u98.Size = UDim2.fromOffset(24, 22);
    u98.ZIndex = 9;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Screen";
    Frame6.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame6.Position = UDim2.new(0.5, -1, 0.5, -1);
    Frame6.Size = UDim2.fromOffset(15, 11);
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3.fromRGB(17, 48, 64);
    Frame6.BackgroundTransparency = 0.25;
    Frame6.ZIndex = 10;
    Frame6.Parent = u98;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Box";
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3_fromRGB_ret8;
    Frame7.ZIndex = 11;
    Frame7.Parent = Frame6;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "ChatComposer";
    ImageLabel2.AnchorPoint = Vector2.new(0, 1);
    ImageLabel2.Position = UDim2.fromScale(0, 1);
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Active = true;
    ImageLabel2.Image = ImageLabel.Image;
    ImageLabel2.ImageRectSize = ImageLabel.ImageRectSize;
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel2.ScaleType = ImageLabel.ScaleType;
    ImageLabel2.SliceCenter = ImageLabel.SliceCenter;
    ImageLabel2.ClipsDescendants = true;
    ImageLabel2.Visible = false;
    ImageLabel2.ZIndex = 5;
    ImageLabel2.Parent = Frame;
    u1.AddFrameFill(ImageLabel2, Color3_fromRGB_ret4, 0.26);
    local ChatFill2 = ImageLabel2:FindFirstChild("ChatFill");
    ChatFill2.ZIndex = 6;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "FocusMark";
    Frame8.BorderSizePixel = 0;
    Frame8.BackgroundColor3 = u1.ACCENT;
    Frame8.Position = UDim2.fromOffset(7, 8);
    Frame8.Size = UDim2.new(0, 3, 1, -18);
    Frame8.Visible = false;
    Frame8.ZIndex = 8;
    Frame8.Parent = ImageLabel2;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "InputClip";
    Frame9.Position = UDim2.fromOffset(14, 9);
    Frame9.Size = UDim2.new(1, -28, 1, -20);
    Frame9.BackgroundTransparency = 1;
    Frame9.ClipsDescendants = true;
    Frame9.ZIndex = 7;
    Frame9.Parent = ImageLabel2;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "ChatInput";
    TextBox.Size = UDim2.fromScale(1, 1);
    TextBox.BackgroundTransparency = 1;
    TextBox.ClearTextOnFocus = false;
    TextBox.FontFace = FONT_BODY;
    TextBox.PlaceholderText = "Enter Message Here";
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret9;
    TextBox.Text = "";
    TextBox.TextColor3 = Color3_fromRGB_ret8;
    TextBox.TextStrokeColor3 = Color3_fromRGB_ret7;
    TextBox.TextStrokeTransparency = 1;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.ZIndex = 8;
    TextBox.Parent = Frame9;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "CharacterCount";
    TextLabel2.AnchorPoint = Vector2.new(1, 0.5);
    TextLabel2.Position = UDim2.new(1, -14, 0.5, -1);
    TextLabel2.Size = UDim2.fromOffset(68, 22);
    TextLabel2.BackgroundColor3 = Color3.fromRGB(36, 112, 142);
    TextLabel2.BackgroundTransparency = 0.48;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.FontFace = Font_new_ret;
    TextLabel2.TextColor3 = Color3_fromRGB_ret8;
    TextLabel2.TextSize = 15;
    TextLabel2.Text = "0/120";
    TextLabel2.Visible = false;
    TextLabel2.ZIndex = 8;
    TextLabel2.Parent = ImageLabel2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 3);
    UICorner.Parent = TextLabel2;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "ConsoleHandle";
    ImageButton.AnchorPoint = Vector2.new(0.5, 0);
    ImageButton.Position = UDim2.new(0.5, 0, 0, 0);
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get("handle_big.png");
    ImageButton.ImageRectOffset = Vector2.new(20, 0);
    ImageButton.ImageRectSize = Vector2.new(89, 64);
    ImageButton.Rotation = 180;
    ImageButton.ScaleType = Enum.ScaleType.Fit;
    ImageButton.ResampleMode = Enum.ResamplerMode.Default;
    ImageButton.ImageColor3 = Color3_new_ret;
    ImageButton.ImageTransparency = 0;
    ImageButton.ZIndex = 10;
    ImageButton.Parent = Frame;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TouchPad";
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5);
    TextButton.Position = UDim2.fromScale(0.5, 0.5);
    TextButton.Size = UDim2.new(1, 24, 1, 14);
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Selectable = false;
    TextButton.Active = true;
    TextButton.ZIndex = 11;
    TextButton.Parent = ImageButton;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "RequestedHeight";
    NumberValue.Parent = Frame;
    local u100, v101 = u1.PixelButton(Frame, "ResizeGrip", Color3_fromRGB_ret2);
    local CaptionShadow3 = u100:FindFirstChild("CaptionShadow");

    if CaptionShadow3 then
        CaptionShadow3:Destroy();
    end;

    v101.Visible = false;
    u100.ImageTransparency = 0;
    u100.Visible = false;
    u100.ZIndex = 9;

    for i, v in ipairs({ 10, 5 }) do
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Line" .. i;
        Frame10.BorderSizePixel = 0;
        Frame10.BackgroundColor3 = Color3_fromRGB_ret8;
        Frame10.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame10.Position = UDim2.new(0.5, i * 3 - 4, 0.5, i * 3 - 6);
        Frame10.Size = UDim2.fromOffset(v, 2);
        Frame10.Rotation = -45;
        Frame10.ZIndex = 10;
        Frame10.Parent = u100;
    end;

    local Frame10 = Instance.new("Frame");
    Frame10.Name = "PhoneComposer";
    Frame10.BackgroundTransparency = 1;
    Frame10.AnchorPoint = Vector2.new(0, 1);
    Frame10.Position = UDim2.new(0, 10, 1, -10);
    Frame10.Size = UDim2.new(1, -22, 0, 38);
    Frame10.Visible = false;
    Frame10.ZIndex = 9;
    Frame10.Parent = ImageLabel;
    local Frame11 = Instance.new("Frame");
    Frame11.Name = "QuickActions";
    Frame11.BackgroundTransparency = 1;
    Frame11.Position = UDim2.fromOffset(0, 1);
    Frame11.Size = UDim2.fromOffset(0, 36);
    Frame11.AutomaticSize = Enum.AutomaticSize.X;
    Frame11.ZIndex = 9;
    Frame11.Parent = Frame10;
    local UIListLayout4 = Instance.new("UIListLayout");
    UIListLayout4.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout4.Padding = UDim.new(0, 4);
    UIListLayout4.Parent = Frame11;

    local function makeQuickPill(p102: userdata, p103: string, p104: string, p105: number, p106: number) -- Line: 926
        -- upvalues: u1 (ref), Color3_fromRGB_ret2 (ref), Font_new_ret (ref), Color3_fromRGB_ret8 (ref)
        local v107, v108 = u1.PixelButton(p102, p103, Color3_fromRGB_ret2);
        v107.Selectable = true;
        v107.LayoutOrder = p105;
        v107.Size = UDim2.fromOffset(p106, 36);
        v107.ZIndex = 10;
        v108.Text = p104;
        v108.FontFace = Font_new_ret;
        v108.TextSize = 13;
        v108.TextColor3 = Color3_fromRGB_ret8;
        v108.TextXAlignment = Enum.TextXAlignment.Center;
        v108.Size = UDim2.fromScale(1, 1);
        v108.Position = UDim2.fromOffset(-1, -2);
        v108.ZIndex = 12;

        return v107;
    end;

    local u109 = makeQuickPill(Frame11, "SlashPill", "/", 1, 36);
    local u110 = makeQuickPill(Frame11, "ReplyPill", "Reply", 2, 52);
    u110.Visible = false;
    local u111 = makeQuickPill(Frame11, "LastPill", "Last", 3, 46);
    u111.Visible = false;
    local Frame12 = Instance.new("Frame");
    Frame12.Name = "InputWell";
    Frame12.BackgroundColor3 = Color3_fromRGB_ret4;
    Frame12.BackgroundTransparency = 0.26;
    Frame12.BorderSizePixel = 0;
    Frame12.Position = UDim2.fromOffset(42, 1);
    Frame12.Size = UDim2.new(1, -110, 0, 36);
    Frame12.ZIndex = 10;
    Frame12.Parent = Frame10;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 4);
    UICorner2.Parent = Frame12;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3.fromRGB(150, 212, 234);
    UIStroke.Thickness = 1;
    UIStroke.Transparency = 0.42;
    UIStroke.Parent = Frame12;
    local Frame13 = Instance.new("Frame");
    Frame13.Name = "FocusMark";
    Frame13.BorderSizePixel = 0;
    Frame13.BackgroundColor3 = u1.ACCENT;
    Frame13.Position = UDim2.fromOffset(2, 3);
    Frame13.Size = UDim2.new(0, 3, 1, -6);
    Frame13.Visible = false;
    Frame13.ZIndex = 11;
    Frame13.Parent = Frame12;
    local Frame14 = Instance.new("Frame");
    Frame14.Name = "InputClip";
    Frame14.BackgroundTransparency = 1;
    Frame14.Position = UDim2.fromOffset(9, 1);
    Frame14.Size = UDim2.new(1, -14, 1, -2);
    Frame14.ClipsDescendants = true;
    Frame14.ZIndex = 11;
    Frame14.Parent = Frame12;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "CharacterCount";
    TextLabel3.AnchorPoint = Vector2.new(1, 0.5);
    TextLabel3.Position = UDim2.new(1, -5, 0.5, 0);
    TextLabel3.Size = UDim2.fromOffset(52, 20);
    TextLabel3.BackgroundColor3 = Color3.fromRGB(36, 112, 142);
    TextLabel3.BackgroundTransparency = 0.48;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.FontFace = Font_new_ret;
    TextLabel3.TextColor3 = Color3_fromRGB_ret8;
    TextLabel3.TextSize = 12;
    TextLabel3.Text = "0/120";
    TextLabel3.Visible = false;
    TextLabel3.ZIndex = 12;
    TextLabel3.Parent = Frame12;
    local UICorner3 = Instance.new("UICorner");
    UICorner3.CornerRadius = UDim.new(0, 3);
    UICorner3.Parent = TextLabel3;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "ReadOnlyNotice";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.Position = UDim2.fromOffset(9, 0);
    TextLabel4.Size = UDim2.new(1, -18, 1, 0);
    TextLabel4.FontFace = FONT_MEDIUM;
    TextLabel4.TextColor3 = Color3_fromRGB_ret9;
    TextLabel4.TextSize = 13;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel4.Text = "Chat is off in Roblox settings";
    TextLabel4.Visible = false;
    TextLabel4.ZIndex = 12;
    TextLabel4.Parent = Frame12;
    local u112, v113 = u1.PixelButton(Frame10, "SendButton", Disabled);
    local CaptionShadow4 = u112:FindFirstChild("CaptionShadow");
    u112.Selectable = true;
    u112.AnchorPoint = Vector2.new(1, 0);
    u112.Position = UDim2.new(1, 0, 0, 1);
    u112.Size = UDim2.fromOffset(62, 36);
    u112.ZIndex = 10;
    v113.Text = "Send";
    v113.FontFace = InventoryChrome.FONT;
    v113.TextSize = 14;
    v113.Position = UDim2.fromOffset(-1, -2);
    v113.ZIndex = 12;
    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "PhoneCommandSuggest";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.Position = UDim2.fromOffset(10, 17);
    ScrollingFrame2.Size = UDim2.new(1, -22, 1, -67);
    ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ScrollBarThickness = 4;
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(168, 224, 242);
    ScrollingFrame2.ScrollBarImageTransparency = 0.28;
    ScrollingFrame2.Visible = false;
    ScrollingFrame2.ZIndex = 10;
    ScrollingFrame2.Parent = ImageLabel;
    local BindableEvent2 = Instance.new("BindableEvent");
    BindableEvent2.Parent = Frame;
    local BindableEvent3 = Instance.new("BindableEvent");
    BindableEvent3.Parent = Frame;
    local BindableEvent4 = Instance.new("BindableEvent");
    BindableEvent4.Parent = Frame;
    local BindableEvent5 = Instance.new("BindableEvent");
    BindableEvent5.Parent = Frame;
    local BindableEvent6 = Instance.new("BindableEvent");
    BindableEvent6.Parent = Frame;
    local BindableEvent7 = Instance.new("BindableEvent");
    BindableEvent7.Parent = Frame;
    local u114 = {};
    local u115 = {};
    local u116 = {};
    local u117 = nil;
    local u118 = false;
    local u119 = 0;
    local u120 = 20;
    local u121 = 26;
    local u122 = 136;
    local u123 = 280;
    local u124 = 58;
    local u125 = u122;
    local u126 = nil;
    local u127 = nil;
    local u128 = false;
    local u129 = 0;
    local u130 = 0;
    local u131 = "top";
    local u132 = false;
    local u133 = false;
    local u134 = 0;
    local u135 = nil;
    local u136 = nil;
    local u137 = 1;
    local u138 = 0.5;
    local u139 = "all";
    local u140 = {
        world = 0,
        private = 0
    };
    local u141 = false;
    local u142 = 28;
    local u143 = 8;
    local u144 = 3;
    local u145 = 18;
    local u146 = 25;
    local u147 = 7;
    local u148 = 0;
    local u149 = 8;
    local u150 = 440;
    local u151 = nil;
    local u152 = nil;
    local u153 = nil;
    local u154 = false;
    local u155 = false;
    local u156 = 0;
    local u157 = 0;
    local u158 = false;
    local u159 = nil;
    local Vector2_zero = Vector2.zero;
    local u160 = 0;
    local u161 = 0;
    local u162 = false;
    local u163 = 0;
    local u164 = nil;
    local u165 = false;
    local u166 = true;
    local u167 = false;
    local u168 = false;
    local u169 = 0;
    local u170 = true;
    local u171 = false;
    local u172 = false;
    local u173 = false;
    local u174 = false;
    local u175 = 0;
    local u176 = nil;
    local u177 = nil;
    local u178 = nil;
    local u179 = {};

    local function inWorld() -- Line: 1129
        -- upvalues: u165 (ref)
        return not u165;
    end;

    local function touchCompact() -- Line: 1133
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy)
        local v180 = not u165 and HudDevice.Compact(u87);

        return v180;
    end;

    local u181 = u87:FindFirstAncestorOfClass("PlayerGui");

    local function setPhoneChatAttribute(p182: boolean) -- Line: 1138
        -- upvalues: u181 (ref), u87 (copy)
        local v183 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

        if v183 then
            u181 = v183;
            v183:SetAttribute("PhoneChatOpen", p182 and true or nil);
        end;
    end;

    local function nextDock() -- Line: 1146
        -- upvalues: u8 (ref), u131 (ref)
        return u8[(table.find(u8, u131) or 1) % #u8 + 1];
    end;

    local function paintMoveIcon() -- Line: 1151
        -- upvalues: u8 (ref), u131 (ref), Frame7 (copy)
        local v184 = u8[(table.find(u8, u131) or 1) % #u8 + 1];

        if v184 == "top" then
            Frame7.Position = UDim2.fromOffset(3, 2);
            Frame7.Size = UDim2.fromOffset(9, 3);

            return;
        end;

        if v184 == "left" then
            Frame7.Position = UDim2.fromOffset(2, 2);
            Frame7.Size = UDim2.fromOffset(4, 7);

            return;
        end;

        Frame7.Position = UDim2.fromOffset(9, 2);
        Frame7.Size = UDim2.fromOffset(4, 7);
    end;

    local function layoutBoundBadge(p185: string) -- Line: 1165
        -- upvalues: u176 (ref), u177 (ref), u178 (ref), u165 (ref), HudDevice (ref), u87 (copy)
        local v186 = u176;
        local v187 = u177;
        local v188 = u178;

        if not (v186 and (v187 and v188)) then
            return;
        end;

        local X = v186.AbsoluteSize.X;

        if X <= 1 then
            X = v186.Size.X.Offset;
        end;

        if X <= 1 then
            local v189 = not u165 and HudDevice.Compact(u87);
            X = v189 and 46 or 80;
        end;

        local v190 = not u165 and HudDevice.Compact(u87);
        local v191 = v190 or X <= 54;
        local v192;

        if v191 then
            local math_round_ret = math.round(X * 0.52);
            v192 = math.clamp(math_round_ret, 24, 26);
        else
            local math_round_ret = math.round(X * 0.36);
            v192 = math.clamp(math_round_ret, 30, 36);
        end;

        local v193 = #p185;
        local v194;

        if v193 >= 3 then
            v194 = math.round(v192 * 1.62);
        elseif v193 == 2 then
            v194 = math.round(v192 * 1.32);
        else
            v194 = v192;
        end;

        v187.Size = UDim2.fromOffset(v194, v192);
        local v195;

        if v191 then
            local math_round_ret = math.round(v192 * 0.56);
            v195 = math.clamp(math_round_ret, 13, 15);
        else
            local math_round_ret = math.round(v192 * 0.56);
            v195 = math.clamp(math_round_ret, 17, 20);
        end;

        v188.TextSize = v195;
    end;

    local function paintBoundButton(p196: boolean?) -- Line: 1188
        -- upvalues: u176 (ref), u165 (ref), HudDevice (ref), u87 (copy), u125 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy), u1 (ref)
        local v197 = u176;

        if not (v197 and v197.Parent) then
            return;
        end;

        local v198 = not u165;

        if v198 then
            local v199 = not u165 and HudDevice.Compact(u87);

            if v199 then
                v198 = u125 <= 0;
            else
                v198 = u133;
            end;
        end;

        v197.ImageTransparency = v198 and 0.34 or 0;

        if u177 and u178 then
            local v200 = v197.Visible and u134 > 0;
            local v201 = u134 > 99 and "99+" or tostring(u134);
            u177.Visible = v200;
            u178.Text = v201;
            layoutBoundBadge(v201);

            if p196 and (v200 and u87.Enabled) then
                u1.Pop(u177, 1.28);
            end;
        end;
    end;

    local function paintHandle() -- Line: 1205
        -- upvalues: ImageButton (copy), u153 (ref), Color3_fromRGB_ret11 (ref), u154 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref)
        local v202;

        if u153 == nil then
            if u154 or u155 then
                v202 = Color3_fromRGB_ret10;
            else
                v202 = Color3_new_ret;
            end;
        else
            v202 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v202;
    end;

    local function paintSend() -- Line: 1212
        -- upvalues: TextBox (copy), u112 (copy), InventoryChrome (ref), CaptionShadow4 (copy)
        local v203 = TextBox.Text:match("%S") ~= nil;
        local v204;

        if v203 then
            v204 = InventoryChrome.ButtonColors.Primary;
        else
            v204 = InventoryChrome.ButtonColors.Disabled;
        end;

        u112.ImageColor3 = v204;

        if CaptionShadow4 then
            CaptionShadow4.Visible = not v203;
        end;
    end;

    local function paintFilters(p205: boolean?) -- Line: 1218
        -- upvalues: u9 (ref), u90 (copy), u139 (ref), InventoryChrome (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret7 (ref), u140 (copy), Frame3 (copy)
        for _, v in ipairs(u9) do
            local v206 = u90[v.key];
            local v207 = v.key == u139;
            local v208;

            if v207 then
                v208 = InventoryChrome.ButtonColors.Primary;
            else
                v208 = InventoryChrome.ButtonColors.Secondary;
            end;

            if p205 and not GuiService.ReducedMotionEnabled then
                TweenService:Create(v206.button, TweenInfo_new_ret7, {
                    ImageColor3 = v208
                }):Play();
            else
                v206.button.ImageColor3 = v208;
            end;

            v206.caption.Visible = v207;

            if v206.shadow then
                v206.shadow.Visible = false;
            end;

            local v209 = u140[v.key];
            local Visible = Frame3.Visible;

            if Visible then
                if v209 == nil then
                    Visible = false;
                else
                    Visible = v209 > 0;
                end;
            end;

            v206.badge.Visible = Visible;
            v206.count.Text = v209 and v209 > 99 and "99+" or tostring(v209 or 0);
        end;
    end;

    local function syncQuickPills() -- Line: 1238
        -- upvalues: u150 (ref), TextBox (copy), u132 (ref), u141 (ref), u116 (copy), u109 (copy), u110 (copy), u111 (copy), u96 (copy), Frame12 (copy), paintFilters (copy)
        local math_max_ret = math.max(180, u150 - 22);
        local v210 = TextBox.Text == "";
        local v211 = u132;
        local v212 = v211 and 36 or 0;
        local v213 = u132 and 68 or 0;
        local v214 = u132 and u141;

        if v214 then
            if v210 then
                v214 = math_max_ret - v212 - 56 - v213 >= 175;
            else
                v214 = v210;
            end;
        end;

        if v214 then
            v212 = v212 + ((v212 > 0 and 4 or 0) + 52);
        end;

        local v215 = u132;

        if v215 then
            if #u116 > 0 then
                if v210 then
                    v210 = math_max_ret - v212 - 50 - v213 >= 175;
                end;
            else
                v210 = false;
            end;
        else
            v210 = v215;
        end;

        if v210 then
            v212 = v212 + ((v212 > 0 and 4 or 0) + 46);
        end;

        u109.Visible = v211;
        u110.Visible = v214;
        u111.Visible = v210;
        u96.Visible = u132 and u141;
        local v216 = v212 <= 0 and 0 or v212 + 5;
        Frame12.Position = UDim2.fromOffset(v216, 1);
        Frame12.Size = UDim2.new(1, -(v216 + v213), 0, 36);
        paintFilters(false);
    end;

    local function updateCounterLayout() -- Line: 1260
        -- upvalues: TextBox (copy), u171 (ref), ImageLabel2 (copy), u132 (ref), u172 (ref), Color3_fromRGB_ret8 (ref), TextLabel2 (copy), TextLabel3 (copy), Frame9 (copy), Frame14 (copy)
        local v217 = utf8.len(TextBox.Text) or 0;
        local v218;

        if v217 >= 0 then
            v218 = u171 or ImageLabel2.Visible or (TextBox:IsFocused() or v217 > 0);
        else
            v218 = false;
        end;

        local v219 = u132;

        if v219 then
            if v217 >= 0 then
                v219 = u172 or (TextBox:IsFocused() or v217 > 0);
            else
                v219 = false;
            end;
        end;

        local string_format_ret = string.format("%d/%d", v217, 120);
        local v220;

        if v217 >= 100 then
            v220 = Color3.fromHex("#ffee7d");
        else
            v220 = Color3_fromRGB_ret8;
        end;

        TextLabel2.Text = string_format_ret;
        TextLabel3.Text = string_format_ret;
        TextLabel2.TextColor3 = v220;
        TextLabel3.TextColor3 = v220;
        TextLabel2.Visible = v218;
        TextLabel3.Visible = v219;
        Frame9.Size = UDim2.new(1, v218 and -98 or -28, 1, -20);
        Frame14.Size = UDim2.new(1, v219 and -70 or -14, 1, -2);
    end;

    local function applyLineZ(p221: userdata, p222: number) -- Line: 1276
        p221.ZIndex = p222;
        local KindIcon = p221:FindFirstChild("KindIcon");

        if KindIcon then
            KindIcon.ZIndex = p222 + 1;
        end;

        local SbAccent = p221:FindFirstChild("SbAccent");

        if SbAccent then
            SbAccent.ZIndex = p222 + 1;
        end;

        local SbTopLine = p221:FindFirstChild("SbTopLine");

        if SbTopLine then
            SbTopLine.ZIndex = p222 + 1;
        end;
    end;

    local function updateIndents() -- Line: 1286
        -- upvalues: u165 (ref), u143 (ref), u146 (ref), u144 (ref), u114 (copy)
        local v223 = u165 and 0 or u143 + u146;
        local v224 = u165 and 0 or u143;
        local v225 = u165 and 0 or u144;
        local v226 = false;

        for _, v in ipairs(u114) do
            local ButtonGap = v:FindFirstChild("ButtonGap");

            if ButtonGap then
                if ButtonGap.PaddingLeft.Offset ~= v223 or (ButtonGap.PaddingRight.Offset ~= v224 or (ButtonGap.PaddingTop.Offset ~= v225 or ButtonGap.PaddingBottom.Offset ~= v225)) then
                    ButtonGap.PaddingLeft = UDim.new(0, v223);
                    ButtonGap.PaddingRight = UDim.new(0, v224);
                    ButtonGap.PaddingTop = UDim.new(0, v225);
                    ButtonGap.PaddingBottom = UDim.new(0, v225);
                    v226 = true;
                end;
            elseif v223 ~= 0 or v225 ~= 0 then
                ButtonGap = Instance.new("UIPadding");
                ButtonGap.Name = "ButtonGap";
                ButtonGap.Parent = v;

                if ButtonGap.PaddingLeft.Offset ~= v223 or (ButtonGap.PaddingRight.Offset ~= v224 or (ButtonGap.PaddingTop.Offset ~= v225 or ButtonGap.PaddingBottom.Offset ~= v225)) then
                    ButtonGap.PaddingLeft = UDim.new(0, v223);
                    ButtonGap.PaddingRight = UDim.new(0, v224);
                    ButtonGap.PaddingTop = UDim.new(0, v225);
                    ButtonGap.PaddingBottom = UDim.new(0, v225);
                    v226 = true;
                end;
            end;
        end;

        return v226;
    end;

    local function renderLine(p227: userdata, p228: table, p229: boolean) -- Line: 1312
        -- upvalues: u165 (ref), u120 (ref), u147 (ref), FONT_BODY (ref), Color3_fromRGB_ret7 (ref), AssetImages (ref), u5 (ref), u145 (ref), u146 (ref)
        if u165 then
            local KindIcon = p227:FindFirstChild("KindIcon");

            if KindIcon then
                KindIcon:Destroy();
            end;

            local Text = p228.Text;
            local RichText = p228.RichText;
            local Color = p228.Color;
            local v230 = u147;
            p227.FontFace = FONT_BODY;
            p227.TextSize = u120;
            p227.TextColor3 = Color;
            p227.TextTransparency = 0;
            p227.TextStrokeColor3 = Color3_fromRGB_ret7;
            p227.TextStrokeTransparency = 1;
            p227.TextXAlignment = Enum.TextXAlignment.Left;
            p227.TextYAlignment = Enum.TextYAlignment.Top;
            p227.TextWrapped = true;
            p227.RichText = RichText;
            p227.Text = Text;

            if v230 then
                p227.ZIndex = v230;
            end;

            local v231 = u147;
            p227.ZIndex = v231;
            local KindIcon2 = p227:FindFirstChild("KindIcon");

            if KindIcon2 then
                KindIcon2.ZIndex = v231 + 1;
            end;

            local SbAccent = p227:FindFirstChild("SbAccent");

            if SbAccent then
                SbAccent.ZIndex = v231 + 1;
            end;

            local SbTopLine = p227:FindFirstChild("SbTopLine");

            if SbTopLine then
                SbTopLine.ZIndex = v231 + 1;
            end;

            p227:SetAttribute("StyledMode", "menu");

            return;
        end;

        local NewText = p228.NewText;

        if not NewText then
            if p228.RichText then
                NewText = p228.Text;
            else
                NewText = p228.Text:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");
            end;
        end;

        if p229 and p228.Minute then
            local math_max_ret = math.max(13, u120 - 3);
            NewText = string.format("%s  <font color=\"#D4F0FA\" size=\"%d\">%s</font>", NewText, math_max_ret, p228.Minute);
        end;

        local Color = p228.Color;
        local v232 = u147;
        p227.FontFace = FONT_BODY;
        p227.TextSize = u120;
        p227.TextColor3 = Color;
        p227.TextTransparency = 0;
        p227.TextStrokeColor3 = Color3_fromRGB_ret7;
        p227.TextStrokeTransparency = 1;
        p227.TextXAlignment = Enum.TextXAlignment.Left;
        p227.TextYAlignment = Enum.TextYAlignment.Top;
        p227.TextWrapped = true;
        p227.RichText = true;
        p227.Text = NewText;

        if v232 then
            p227.ZIndex = v232;
        end;

        local KindIcon = p227:FindFirstChild("KindIcon");

        if not KindIcon then
            KindIcon = Instance.new("ImageLabel");
            KindIcon.Name = "KindIcon";
            KindIcon.BackgroundTransparency = 1;
            KindIcon.ResampleMode = Enum.ResamplerMode.Pixelated;
            KindIcon.Parent = p227;
        end;

        KindIcon.Image = AssetImages.Get(u5[p228.Kind or "system"] or "chat_system.png");
        KindIcon.Size = UDim2.fromOffset(u145, u145);
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_floor_ret = math.floor((u120 - u145) / 2);
        KindIcon.Position = UDim2_fromOffset(-u146 + 2, (math.max(0, math_floor_ret)));
        local v233 = u147;
        p227.ZIndex = v233;
        local KindIcon2 = p227:FindFirstChild("KindIcon");

        if KindIcon2 then
            KindIcon2.ZIndex = v233 + 1;
        end;

        local SbAccent = p227:FindFirstChild("SbAccent");

        if SbAccent then
            SbAccent.ZIndex = v233 + 1;
        end;

        local SbTopLine = p227:FindFirstChild("SbTopLine");

        if SbTopLine then
            SbTopLine.ZIndex = v233 + 1;
        end;

        p227:SetAttribute("StyledMode", p229 and "world_time" or "world");
    end;

    local function restripe() -- Line: 1345
        -- upvalues: u114 (copy), u115 (copy), u165 (ref), u139 (ref), renderLine (copy), u147 (ref), CosmeticStyles (ref), u143 (ref), u146 (ref), Color3_fromRGB_ret6 (ref), u7 (ref), TextLabel (copy), ImageLabel (copy), u173 (ref), u120 (ref)
        local v234 = 0;
        local v235 = nil;

        for i, v in ipairs(u114) do
            local v236 = u115[i];
            v.Visible = u165 or (u139 == "all" and true or u139 == (v236.Kind or "system"));
            v.BorderSizePixel = 0;

            if v.Visible then
                v234 = v234 + 1;
                local v237 = not u165;

                if v237 then
                    if v236.Minute == nil then
                        v237 = false;
                    else
                        v237 = v236.Minute ~= v235;
                    end;
                end;

                if v237 then
                    v235 = v236.Minute;
                end;

                if (u165 and "menu" or (v237 and "world_time" or "world")) == v:GetAttribute("StyledMode") then
                    local v238 = u147;
                    v.ZIndex = v238;
                    local KindIcon = v:FindFirstChild("KindIcon");

                    if KindIcon then
                        KindIcon.ZIndex = v238 + 1;
                    end;

                    local SbAccent = v:FindFirstChild("SbAccent");

                    if SbAccent then
                        SbAccent.ZIndex = v238 + 1;
                    end;

                    local SbTopLine = v:FindFirstChild("SbTopLine");

                    if SbTopLine then
                        SbTopLine.ZIndex = v238 + 1;
                    end;
                else
                    renderLine(v, v236, v237);
                end;

                local v239;

                if u165 or (not v236.SbStyle or v236.SbStyle == "classic") then
                    v239 = nil;
                else
                    v239 = CosmeticStyles.GetBroadcast(v236.SbStyle);
                end;

                if v239 and (v239.rowBgStart and v239.rowBgEnd) then
                    v.BackgroundColor3 = v239.rowBgStart;
                    v.BackgroundTransparency = 0.24;
                    local SbAccent = v:FindFirstChild("SbAccent");

                    if not SbAccent then
                        SbAccent = Instance.new("Frame");
                        SbAccent.Name = "SbAccent";
                        SbAccent.BorderSizePixel = 0;
                        SbAccent.Size = UDim2.new(0, 3, 1, 0);
                        SbAccent.Parent = v;
                    end;

                    SbAccent.BackgroundColor3 = v239.rowAccent or v239.rowBgStart;
                    SbAccent.Position = UDim2.fromOffset(-u143 - u146, 0);
                    SbAccent.ZIndex = u147 + 1;
                    SbAccent.Visible = true;
                    local SbTopLine = v:FindFirstChild("SbTopLine");

                    if not SbTopLine then
                        SbTopLine = Instance.new("Frame");
                        SbTopLine.Name = "SbTopLine";
                        SbTopLine.BorderSizePixel = 0;
                        SbTopLine.BackgroundTransparency = 0.55;
                        SbTopLine.Parent = v;
                    end;

                    SbTopLine.BackgroundColor3 = v239.rowAccent or v239.rowBgStart;
                    SbTopLine.Position = UDim2.fromOffset(-u143 - u146, 0);
                    SbTopLine.Size = UDim2.new(1, u143 * 2 + u146, 0, 1);
                    SbTopLine.ZIndex = u147 + 1;
                    SbTopLine.Visible = true;
                else
                    if u165 then
                        v.BackgroundTransparency = 1;
                    elseif v234 % 2 == 1 then
                        v.BackgroundColor3 = Color3_fromRGB_ret6;
                        v.BackgroundTransparency = 0.78;
                    else
                        v.BackgroundTransparency = 1;
                    end;

                    local SbAccent = v:FindFirstChild("SbAccent");

                    if SbAccent then
                        SbAccent.Visible = false;
                    end;

                    local SbTopLine = v:FindFirstChild("SbTopLine");

                    if SbTopLine then
                        SbTopLine.Visible = false;
                    end;
                end;
            else
                v.BackgroundTransparency = 1;
            end;
        end;

        local v240 = u7[u139] or "No messages yet";
        TextLabel.Visible = not u165 and (ImageLabel.Visible and not u173) and v234 == 0;
        TextLabel.Text = v240;
        TextLabel.TextSize = u120;
    end;

    local function markSeen() -- Line: 1421
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u125 (ref), u172 (ref), u133 (ref), u134 (ref), BindableEvent3 (copy), u176 (ref), u177 (ref), u178 (ref), layoutBoundBadge (copy), u139 (ref), u140 (copy), paintFilters (copy)
        if u165 then
            return;
        end;

        local v241 = not u165 and HudDevice.Compact(u87);

        if v241 then
            if u125 <= 0 and not u172 then
                return;
            end;
        elseif u133 or u125 <= 0 then
            return;
        end;

        if u134 > 0 then
            u134 = 0;
            BindableEvent3:Fire(0);
            local v242 = u176;

            if v242 and v242.Parent then
                local v243 = not u165;

                if v243 then
                    local v244 = not u165 and HudDevice.Compact(u87);

                    if v244 then
                        v243 = u125 <= 0;
                    else
                        v243 = u133;
                    end;
                end;

                v242.ImageTransparency = v243 and 0.34 or 0;

                if u177 and u178 then
                    local v245 = v242.Visible and u134 > 0;
                    local v246 = u134 > 99 and "99+" or tostring(u134);
                    u177.Visible = v245;
                    u178.Text = v246;
                    layoutBoundBadge(v246);
                end;
            end;
        end;

        if u139 == "all" then
            u140.world = 0;
            u140.private = 0;
        elseif u140[u139] then
            u140[u139] = 0;
        end;

        paintFilters(false);
    end;

    local function allowedInWorld() -- Line: 1441
        -- upvalues: u166 (ref), u165 (ref), u87 (copy)
        local v247 = u166 and not u165;

        if v247 then
            if u87:GetAttribute("StoreOpen") == true then
                v247 = false;
            else
                local v248;

                if u87:GetAttribute("InventoryOpen") == true then
                    v248 = u87.AbsoluteSize.Y < 370;
                else
                    v248 = false;
                end;

                v247 = not v248;
            end;
        end;

        return v247;
    end;

    local function syncJumpPill() -- Line: 1447
        -- upvalues: UIListLayout (copy), ScrollingFrame (copy), u165 (ref), Frame (copy), ImageLabel (copy), u173 (ref), u170 (ref), u88 (copy), HudDevice (ref), u87 (copy), u172 (ref), u89 (copy)
        local math_max_ret = math.max(0, UIListLayout.AbsoluteContentSize.Y - ScrollingFrame.AbsoluteWindowSize.Y);
        u88.Visible = not u165 and (Frame.Visible and ImageLabel.Visible and not (u173 or u170)) and math_max_ret > 12;
        local UDim2_new = UDim2.new;
        local v249 = not u165 and HudDevice.Compact(u87);
        u88.Position = UDim2_new(0.5, 0, 1, v249 and u172 and -54 or -14);
        u88.ZIndex = 12;
        u89.ZIndex = 14;
    end;

    local function u250() -- Line: 1458
        -- upvalues: ScrollingFrame (copy), UIListLayout (copy), u167 (ref), Frame2 (copy), u170 (ref), Frame (copy), u165 (ref), u87 (copy), u169 (ref), updateIndents (copy), syncJumpPill (copy)
        local Y = ScrollingFrame.AbsoluteWindowSize.Y;
        local Y2 = UIListLayout.AbsoluteContentSize.Y;
        u167 = true;
        local math_max_ret = math.max(0, Y - Y2);
        Frame2.Position = UDim2.fromOffset(0, math_max_ret);
        ScrollingFrame.CanvasSize = UDim2.fromOffset(0, Y2 + math_max_ret);

        if u170 and (Frame.Visible and (u165 or u87.Enabled)) then
            local math_max_ret2 = math.max(0, Y2 - Y);
            ScrollingFrame.CanvasPosition = Vector2.new(0, math_max_ret2);
        end;

        u169 = ScrollingFrame.CanvasPosition.Y;
        u167 = false;
        updateIndents();
        syncJumpPill();
    end;

    local function queueLogLayout() -- Line: 1476
        -- upvalues: u168 (ref), ScrollingFrame (copy), u250 (ref)
        if u168 then
            return;
        end;

        u168 = true;
        task.defer(function() -- Line: 1479
            -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
            u168 = false;

            if ScrollingFrame.Parent then
                u250();
            end;
        end);
    end;

    local function attachSharedHosts() -- Line: 1485
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), TextBox (copy), Frame14 (copy), ScrollingFrame (copy), Frame9 (copy), u172 (ref), TextLabel (copy), u147 (ref), u114 (copy), syncJumpPill (copy)
        local v251 = not u165 and HudDevice.Compact(u87);

        if v251 then
            if TextBox.Parent ~= Frame14 then
                TextBox.Parent = Frame14;
                TextBox.ZIndex = 12;
            end;

            ScrollingFrame.ScrollBarThickness = 4;
            ScrollingFrame.ScrollBarImageTransparency = 0.28;
        else
            if TextBox.Parent ~= Frame9 then
                TextBox.Parent = Frame9;
                TextBox.ZIndex = 8;
            end;

            ScrollingFrame.ScrollBarThickness = 3;
            ScrollingFrame.ScrollBarImageTransparency = 0.4;
        end;

        TextBox.PlaceholderText = "Enter Message Here";
        local v252 = v251 and u172 and 67 or 25;
        ScrollingFrame.Position = UDim2.fromOffset(8, 17);
        ScrollingFrame.Size = UDim2.new(1, -18, 1, -v252);
        TextLabel.Position = UDim2.fromOffset(14, 17);
        TextLabel.Size = UDim2.new(1, -30, 1, -v252);
        u147 = 7;

        for _, v in ipairs(u114) do
            local v253 = u147;
            v.ZIndex = v253;
            local KindIcon = v:FindFirstChild("KindIcon");

            if KindIcon then
                KindIcon.ZIndex = v253 + 1;
            end;

            local SbAccent = v:FindFirstChild("SbAccent");

            if SbAccent then
                SbAccent.ZIndex = v253 + 1;
            end;

            local SbTopLine = v:FindFirstChild("SbTopLine");

            if SbTopLine then
                SbTopLine.ZIndex = v253 + 1;
            end;
        end;

        syncJumpPill();
    end;

    local function wantToolbar() -- Line: 1516
        -- upvalues: u165 (ref), NumberValue (copy), HudDevice (ref), u87 (copy), u172 (ref)
        if u165 then
            return false;
        end;

        if NumberValue.Value <= 0 then
            return false;
        end;

        local v254 = not u165 and HudDevice.Compact(u87);

        return not (v254 and u172);
    end;

    local function layoutDock() -- Line: 1523
        -- upvalues: u165 (ref), Frame (copy), ImageLabel (copy), Frame10 (copy), ScrollingFrame2 (copy), ScrollingFrame (copy), Frame3 (copy), ImageLabel2 (copy), ImageButton (copy), TextButton (copy), u154 (ref), u155 (ref), u153 (ref), Color3_fromRGB_ret11 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref), u100 (copy), u87 (copy), HudDevice (ref), u151 (ref), u148 (ref), u149 (ref), NumberValue (copy), u172 (ref), u98 (copy), u131 (ref), Frame4 (copy), Frame5 (copy), u9 (ref), u90 (copy), u96 (copy), UIListLayout2 (copy), u150 (ref), u125 (ref), u124 (ref), u121 (ref), u142 (ref), u136 (ref), u159 (ref), u122 (ref), UIListLayout (copy), u173 (ref), u130 (ref), u134 (ref), paintFilters (copy)
        if u165 then
            Frame.Size = UDim2.fromScale(0.75, 0.28);
            ImageLabel.Position = UDim2.fromOffset(0, 0);
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.Visible = true;
            Frame10.Visible = false;
            ScrollingFrame2.Visible = false;
            ScrollingFrame.Visible = true;
            Frame3.Visible = false;
            ImageLabel2.Visible = false;
            ImageButton.Visible = false;
            TextButton.Visible = false;
            u154 = false;
            u155 = false;
            local v255;

            if u153 == nil then
                if u154 or u155 then
                    v255 = Color3_fromRGB_ret10;
                else
                    v255 = Color3_new_ret;
                end;
            else
                v255 = Color3_fromRGB_ret11;
            end;

            ImageButton.ImageColor3 = v255;
            u100.Visible = false;
            u87:SetAttribute("ConsolePanHeight", 0);

            return;
        end;

        local v256 = not u165 and HudDevice.Compact(u87);

        if not u151 then
            Frame.Position = UDim2.fromOffset(u148, u149);
        end;

        local v257 = NumberValue.Value <= 0;

        if v256 then
            local v258;

            if v257 then
                v258 = UDim2.fromOffset(38, 25);
            else
                v258 = UDim2.fromOffset(40, 28);
            end;

            ImageButton.Size = v258;
            TextButton.Size = UDim2.new(1, 44, 1, 24);
        else
            ImageButton.Size = UDim2.fromOffset(44, 31);
            TextButton.Size = UDim2.new(1, 24, 1, 14);
        end;

        local v259;

        if u165 or NumberValue.Value <= 0 then
            v259 = false;
        else
            local v260 = not u165 and HudDevice.Compact(u87);
            v259 = not (v260 and u172);
        end;

        local v261 = v256 and 24 or 22;
        Frame3.Visible = v259;
        u98.Visible = not v256;
        local v262 = not v256 and u131 == "right";
        local v263 = not v256 and u131 ~= "right";
        Frame4.Position = UDim2.fromOffset(v262 and 27 or 0, 0);
        Frame4.Size = UDim2.new(1, -(v256 and 54 or 112), 1, 0);
        Frame5.Position = UDim2.new(1, v263 and -27 or 0, 0, 0);
        Frame5.Size = UDim2.fromOffset(v256 and 54 or 82, v261);

        for _, v in ipairs(u9) do
            u90[v.key].button.Size = UDim2.fromOffset(0, v261);
        end;

        u96.Size = UDim2.fromOffset(v256 and 48 or 46, v261);
        local v264 = not v259 and 0 or v261 + 2;
        local v265 = (v256 or not ImageLabel2.Visible) and 0 or ImageLabel2.Size.Y.Offset + 3;
        local v266 = (v262 and 27 or 0) + (UIListLayout2.AbsoluteContentSize.X <= 0 and 155 or math.ceil(UIListLayout2.AbsoluteContentSize.X));
        local v267;

        if v256 then
            v267 = u96.Visible and 48 or 0;
        else
            v267 = (v263 and 27 or 0) + 24 + (u96.Visible and 49 or 0);
        end;

        local v268 = math.ceil(ImageButton.Size.X.Offset * 0.5) + (v256 and 22 or 12) + 4;
        local v269;

        if v259 then
            v269 = math.max(v266, v267) + v268 > u150 * 0.5;
        else
            v269 = v259;
        end;

        if v256 and v259 then
            v269 = u150 < 340 and true or v269;
        end;

        local v270;

        if v256 then
            if u125 <= 0 and u87:GetAttribute("DungeonMode") == true then
                v270 = not u151;
            else
                v270 = false;
            end;
        else
            v270 = v256;
        end;

        local v271;

        if v256 then
            v271 = not u172 and not v270;
        else
            v271 = not v257;
        end;

        local v272;

        if v271 and not v257 then
            if v269 then
                v272 = math.max(0, ImageButton.Size.Y.Offset - 3);
            else
                v272 = math.max(0, ImageButton.Size.Y.Offset - 3 - v264);
            end;
        else
            v272 = 0;
        end;

        local Value = NumberValue.Value;
        local Attribute = u87:GetAttribute("InventoryTop");

        if Value > 0 and (typeof(Attribute) == "number" and not (v256 and u172)) then
            local v273;

            if v256 then
                v273 = u124;
            else
                v273 = u121 * 2 + u142;
            end;

            local v274 = Attribute - u149 - (v264 + v272) - v265 - 4;

            if v273 <= v274 then
                Value = math.min(Value, v274);
            else
                local math_max_ret = math.max(v273, v274);
                Value = math.min(Value, math_max_ret);
            end;
        end;

        local v275;

        if v256 or (u153 or (u159 or (u136 ~= nil or u125 ~= u122))) then
            v275 = Value;
        else
            local v276 = math.max(u121 * 2, UIListLayout.AbsoluteContentSize.Y) + u142;
            v275 = math.min(Value, v276);
        end;

        ImageLabel.Position = UDim2.fromOffset(0, 0);
        ImageLabel.Size = UDim2.new(1, 0, 0, v275);
        ImageLabel.Visible = v275 > 0;
        Frame10.Visible = v256 and u172 and v275 >= 60;
        ScrollingFrame2.Visible = v256 and (u172 and u173) and v275 >= 84;
        local v277;

        if v275 > 0 then
            v277 = not ScrollingFrame2.Visible;
        else
            v277 = false;
        end;

        ScrollingFrame.Visible = v277;
        Frame3.Position = UDim2.fromOffset(0, v275 + 2);
        Frame3.Size = UDim2.new(1, 0, 0, v261);
        Frame.Size = UDim2.fromOffset(u150, v275 + v264 + v272 + v265);
        local v278;

        if v256 then
            v278 = not u172 and not v270;
        else
            v278 = v275 > 0;
        end;

        ImageButton.Visible = v278;
        TextButton.Visible = ImageButton.Visible;

        if not ImageButton.Visible then
            u154 = false;
            u155 = false;
        end;

        if v275 <= 0 then
            local v279 = (not v256 or u148 + u150 * 0.5 - ImageButton.Size.X.Offset * 0.5 >= u130 + 6) and 0 or math.round(u130 + 6 + ImageButton.Size.X.Offset * 0.5 - (u148 + u150 * 0.5));
            ImageButton.Position = UDim2.new(0.5, v279, 0, -u149);
            ImageButton.ImageTransparency = (u134 > 0 or u153 ~= nil) and 0 or 0.06;
        else
            local v280;

            if v269 then
                v280 = v275 + v264 - 3;
            else
                v280 = v275 - 3;
            end;

            ImageButton.Position = UDim2.new(0.5, 0, 0, v280);
            ImageButton.ImageTransparency = 0;
        end;

        local v281;

        if u153 == nil then
            if u154 or u155 then
                v281 = Color3_fromRGB_ret10;
            else
                v281 = Color3_new_ret;
            end;
        else
            v281 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v281;

        if v256 then
            u100.Visible = false;
        else
            u100.Size = UDim2.fromOffset(24, v261);
            local v282;

            if v262 then
                v282 = Vector2.new(0, 0);
            else
                v282 = Vector2.new(1, 0);
            end;

            u100.AnchorPoint = v282;
            local v283;

            if v262 then
                v283 = UDim2.new(0, 0, 0, v275 + 2);
            else
                v283 = UDim2.new(1, 0, 0, v275 + 2);
            end;

            u100.Position = v283;
            u100.Visible = v275 > 0;
            u100.ImageTransparency = 0;
        end;

        paintFilters(false);
        u87:SetAttribute("ConsolePanHeight", not (Frame.Visible and not v256 and u131 == "top") and 0 or math.max(0, Value - u122));
    end;

    local function setHeight(p284: number) -- Line: 1665
        -- upvalues: NumberValue (copy), layoutDock (copy)
        NumberValue.Value = p284;
        layoutDock();
    end;

    local function cancelMotion() -- Line: 1670
        -- upvalues: u152 (ref)
        if u152 then
            u152:Cancel();
            u152 = nil;
        end;
    end;

    local function settle(p285: number) -- Line: 1677
        -- upvalues: u152 (ref), u125 (ref), ImageLabel2 (copy), TextBox (copy), markSeen (copy), GuiService (ref), NumberValue (copy), layoutDock (copy), TweenService (ref), TweenInfo_new_ret (ref)
        if u152 then
            u152:Cancel();
            u152 = nil;
        end;

        u125 = p285;

        if p285 == 0 and ImageLabel2.Visible then
            ImageLabel2.Visible = false;
            TextBox:ReleaseFocus();
        end;

        markSeen();

        if GuiService.ReducedMotionEnabled or NumberValue.Value == p285 then
            NumberValue.Value = p285;
            layoutDock();

            return;
        end;

        u152 = TweenService:Create(NumberValue, TweenInfo_new_ret, {
            Value = p285
        });
        u152:Play();
    end;

    local function toggleHeight() -- Line: 1693
        -- upvalues: GameAudio (ref), NumberValue (copy), u165 (ref), HudDevice (ref), u87 (copy), u123 (ref), u122 (ref), u126 (ref), u124 (ref), settle (copy)
        GameAudio.Play("UiSwoosh");
        local Value = NumberValue.Value;
        local v286 = not u165 and HudDevice.Compact(u87);

        if not v286 then
            if Value <= u122 + 10 then
                settle(u123);

                return;
            end;

            settle(u122);

            return;
        end;

        local math_round_ret = math.round(u87.AbsoluteSize.Y * 0.64);
        local math_max_ret = math.max(u122 + 60, math_round_ret);
        local math_min_ret = math.min(u123, math_max_ret);

        if Value <= 8 then
            local v287;

            if u126 and u124 <= u126 then
                v287 = math.min(u126, u123);
            else
                v287 = u122;
            end;

            settle(v287);

            return;
        end;

        if Value <= u122 + 24 then
            u126 = math_min_ret;
            settle(math_min_ret);

            return;
        end;

        u126 = u122;
        settle(u122);
    end;

    local function syncComposerVisibility() -- Line: 1718
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), ImageLabel2 (copy), Frame (copy), u132 (ref), TextLabel4 (copy), Frame14 (copy), u112 (copy), updateCounterLayout (copy), syncQuickPills (copy), u171 (ref), u133 (ref), u125 (ref), TextBox (copy), paintFilters (copy)
        if u165 then
            return;
        end;

        local v288 = not u165 and HudDevice.Compact(u87);

        if not v288 then
            local v289 = u132 and (u171 and not u133) and u125 > 0;

            if ImageLabel2.Visible ~= v289 then
                ImageLabel2.Visible = v289;

                if not v289 then
                    TextBox:ReleaseFocus();
                end;
            end;

            Frame:SetAttribute("PcComposing", v289 and true or nil);
            updateCounterLayout();
            paintFilters(false);

            return;
        end;

        ImageLabel2.Visible = false;
        Frame:SetAttribute("PcComposing", nil);
        local v290 = not u132;
        TextLabel4.Visible = v290;
        Frame14.Visible = not v290;
        u112.Visible = not v290;
        updateCounterLayout();
        syncQuickPills();
    end;

    local function syncInventory() -- Line: 1741
        -- upvalues: u166 (ref), u165 (ref), u87 (copy), Frame (copy), HudDevice (ref), u172 (ref), u173 (ref), ScrollingFrame2 (copy), ScrollingFrame (copy), TextBox (copy), u181 (ref), u133 (ref), u171 (ref), layoutDock (copy), u168 (ref), u250 (ref), markSeen (copy), u176 (ref), u125 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy)
        local v291 = u166 and not u165;

        if v291 then
            if u87:GetAttribute("StoreOpen") == true then
                v291 = false;
            else
                local v292;

                if u87:GetAttribute("InventoryOpen") == true then
                    v292 = u87.AbsoluteSize.Y < 370;
                else
                    v292 = false;
                end;

                v291 = not v292;
            end;
        end;

        if u165 then
            Frame.Visible = u166;
        else
            local v293 = not u165 and HudDevice.Compact(u87);

            if v293 then
                if not v291 and u172 then
                    u172 = false;
                    Frame:SetAttribute("PhoneSheetOpen", nil);
                    u173 = false;
                    ScrollingFrame2.Visible = false;
                    ScrollingFrame.Visible = true;
                    TextBox:ReleaseFocus();
                    local v294 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

                    if v294 then
                        u181 = v294;
                        v294:SetAttribute("PhoneChatOpen", nil);
                    end;
                end;

                if v291 then
                    local v295;

                    if u87:GetAttribute("HudHidden") == true then
                        v295 = not u172 and not TextBox:IsFocused();
                    else
                        v295 = false;
                    end;

                    v291 = not v295;
                end;

                Frame.Visible = v291;
            else
                local v296 = v291 and not u133;

                if v296 then
                    local v297;

                    if u87:GetAttribute("HudHidden") == true then
                        v297 = not u171 and not TextBox:IsFocused();
                    else
                        v297 = false;
                    end;

                    v296 = not v297;
                end;

                Frame.Visible = v296;
            end;
        end;

        layoutDock();

        if Frame.Visible and not u168 then
            u168 = true;
            task.defer(function() -- Line: 1479
                -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                u168 = false;

                if ScrollingFrame.Parent then
                    u250();
                end;
            end);
        end;

        markSeen();
        local v298 = u176;

        if v298 then
            if not v298.Parent then
                return;
            end;

            local v299 = not u165;

            if v299 then
                local v300 = not u165 and HudDevice.Compact(u87);

                if v300 then
                    v299 = u125 <= 0;
                else
                    v299 = u133;
                end;
            end;

            v298.ImageTransparency = v299 and 0.34 or 0;

            if u177 and u178 then
                local v301 = v298.Visible and u134 > 0;
                local v302 = u134 > 99 and "99+" or tostring(u134);
                u177.Visible = v301;
                u178.Text = v302;
                layoutBoundBadge(v302);
            end;
        end;
    end;

    local function narrowest() -- Line: 1768
        -- upvalues: UIListLayout2 (copy), u131 (ref)
        local v303 = UIListLayout2.AbsoluteContentSize.X <= 0 and 155 or math.ceil(UIListLayout2.AbsoluteContentSize.X);

        return math.max(280, ((u131 == "right" and 27 or 0) + v303 + 38) * 2);
    end;

    local function phoneTypingHeight() -- Line: 1776
        -- upvalues: u87 (copy), u123 (ref)
        local Y = u87.AbsoluteSize.Y;
        local math_floor_ret = math.floor(Y * 0.43);
        local math_min_ret = math.min(124, u123);
        local math_floor_ret2 = math.floor(Y * 0.44);
        local math_min_ret2 = math.min(u123, math_floor_ret2);

        return math.clamp(math_floor_ret, math_min_ret, math_min_ret2);
    end;

    local function resize() -- Line: 1782
        -- upvalues: u87 (copy), u125 (ref), u122 (ref), u123 (ref), GuiService (ref), u129 (ref), u130 (ref), u165 (ref), HudDevice (ref), u120 (ref), u137 (ref), u143 (ref), u144 (ref), u142 (ref), u145 (ref), u146 (ref), UIListLayout (copy), u121 (ref), u124 (ref), u150 (ref), u148 (ref), u149 (ref), u172 (ref), ImageButton (copy), UIListLayout2 (copy), u131 (ref), u135 (ref), u136 (ref), ImageLabel2 (copy), TextBox (copy), attachSharedHosts (copy), u114 (copy), restripe (copy), u126 (ref), u152 (ref), syncComposerVisibility (copy), layoutDock (copy), NumberValue (copy), u176 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy), u168 (ref), ScrollingFrame (copy), u250 (ref)
        local AbsoluteSize = u87.AbsoluteSize;
        local math_min_ret = math.min(AbsoluteSize.X / 1280, AbsoluteSize.Y / 900);
        local math_clamp_ret = math.clamp(math_min_ret, 0.55, 1.25);
        local v304 = u125 <= 0;
        local v305 = math.abs(u125 - u122) <= 2;
        local v306 = math.abs(u125 - u123) <= 2;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local v307 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
        local math_round_ret = math.round(v307);
        u129 = math.max(0, math_round_ret);
        local v308;

        if u129 > 0 then
            local math_round_ret2 = math.round(GuiService.TopbarInset.Min.X - InsetArea.Min.X);
            v308 = math.max(0, math_round_ret2);
        else
            v308 = 0;
        end;

        local Attribute = u87:GetAttribute("HudEyeRight");

        if typeof(Attribute) == "number" then
            v308 = math.max(v308, Attribute);
        end;

        u130 = v308;
        local math_min_ret2 = math.min(AbsoluteSize.X * 0.078, AbsoluteSize.Y * 0.104);
        local v309 = math.clamp(math_min_ret2, 46, 100) * 1.18;
        local math_round_ret2 = math.round(v309);
        local v310 = not u165 and HudDevice.Compact(u87);
        local v311;

        if v310 then
            local v312 = math.min(AbsoluteSize.X, AbsoluteSize.Y) * 0.048;
            local math_round_ret3 = math.round(v312);
            v311 = math.clamp(math_round_ret3, 16, 21);
        else
            local math_round_ret3 = math.round(AbsoluteSize.Y * 0.0325);
            v311 = math.clamp(math_round_ret3, 20, 26);
        end;

        u120 = math.round(v311 * u137);
        u143 = 8;
        u144 = 3;
        u142 = 28;
        local math_round_ret3 = math.round(u120 * 0.88);
        u145 = math.clamp(math_round_ret3, 16, 22);
        u146 = u145 + 7;
        UIListLayout.Padding = UDim.new(0, 0);
        u121 = u120 + u144 * 2;
        u124 = math.max(54, u121 * 2 + u142);
        local math_round_ret4 = math.round(math_clamp_ret * 8);
        local math_max_ret = math.max(6, math_round_ret4);
        local Attribute2 = u87:GetAttribute("HudRailLeft");
        local v313;

        if typeof(Attribute2) == "number" then
            v313 = Attribute2 - math_max_ret;
        else
            v313 = AbsoluteSize.X - math_round_ret2 - math_max_ret;
        end;

        local Attribute3 = u87:GetAttribute("HudProfileRight");
        local Attribute4 = u87:GetAttribute("HudProfileBottom");
        local Attribute5 = u87:GetAttribute("HudProfileLeft");
        local Attribute6 = u87:GetAttribute("HudShortcutsRight");
        local Attribute7 = u87:GetAttribute("HudShortcutsBottom");

        if v310 then
            local v314 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
            local v315 = math.max(v308, v314) + 6;
            local v316 = v313 - v315;

            if v316 >= 220 then
                local math_round_ret5 = math.round(AbsoluteSize.X * 0.6);
                local math_max_ret2 = math.max(540, math_round_ret5);
                u150 = math.min(v316, math_max_ret2);
                local math_round_ret6 = math.round((AbsoluteSize.X - u150) / 2);
                u148 = math.max(v315, math_round_ret6);

                if v313 < u148 + u150 then
                    u148 = math.max(v315, v313 - u150);
                end;

                u149 = 4;
            else
                u148 = 8;
                u150 = math.max(200, v313 - 8);

                if u172 then
                    u149 = math.max(6, u129 + 4);
                else
                    if typeof(Attribute4) ~= "number" then
                        Attribute4 = u129 + 56;
                    end;

                    local v317 = typeof(Attribute7) ~= "number" and 0 or Attribute7;
                    u149 = math.max(Attribute4, v317) + 6;
                end;
            end;

            local math_floor_ret = math.floor(AbsoluteSize.Y * 0.28);
            u122 = math.clamp(u121 * 3 + u142, u124, math_floor_ret);
            local v318 = math.floor(AbsoluteSize.Y * 0.74) - u149 - 28;
            u123 = math.max(u122, v318);
            ImageButton.Size = UDim2.fromOffset(40, 28);
        else
            local v319 = UIListLayout2.AbsoluteContentSize.X <= 0 and 155 or math.ceil(UIListLayout2.AbsoluteContentSize.X);
            local math_max_ret2 = math.max(280, ((u131 == "right" and 27 or 0) + v319 + 38) * 2);
            local v320;

            if u135 then
                local math_round_ret5 = math.round(u135 * AbsoluteSize.X);
                v320 = math.max(math_max_ret2, math_round_ret5);
            else
                v320 = nil;
            end;

            local v321;

            if v320 then
                v321 = v320;
            else
                local math_round_ret5 = math.round(AbsoluteSize.X * 0.36);
                local math_clamp_ret2 = math.clamp(math_round_ret5, 300, 480);
                v321 = math.max(math_max_ret2, math_clamp_ret2);
            end;

            if u131 == "left" and typeof(Attribute4) == "number" then
                if u87:GetAttribute("HudShortcutsRow") == true and typeof(Attribute7) == "number" then
                    if typeof(Attribute5) ~= "number" then
                        Attribute5 = math_max_ret;
                    end;

                    u148 = Attribute5;
                    u149 = Attribute7 + math_max_ret;
                else
                    if typeof(Attribute6) == "number" then
                        Attribute5 = Attribute6 + math_max_ret;
                    elseif typeof(Attribute5) ~= "number" then
                        Attribute5 = math_max_ret;
                    end;

                    u148 = Attribute5;
                    u149 = Attribute4 + math_max_ret;
                end;

                local math_max_ret3 = math.max(240, v313 - u148);
                u150 = math.min(math_max_ret3, v321);
            elseif u131 == "right" then
                local v322 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
                local v323 = math.max(v308, v322) + math_max_ret;
                local math_max_ret3 = math.max(240, v313 - v323);
                u150 = math.min(math_max_ret3, v321);
                u148 = v313 - u150;
                local math_round_ret5 = math.round(math_clamp_ret * 10);
                u149 = math.max(8, math_round_ret5);
            else
                local v324 = typeof(Attribute3) ~= "number" and 0 or Attribute3;
                local v325 = math.max(v308, v324) + math_max_ret;
                local math_max_ret3 = math.max(180, v313 - v325);

                if not v320 then
                    local math_round_ret5 = math.round(AbsoluteSize.X * 0.44);
                    v320 = math.clamp(math_round_ret5, 340, 560);
                end;

                local math_max_ret4 = math.max(math_max_ret2, v320);
                u150 = math.min(math_max_ret3, math_max_ret4);
                local math_round_ret5 = math.round((AbsoluteSize.X - u150) / 2);
                u148 = math.max(v325, math_round_ret5);

                if v313 < u148 + u150 then
                    u148 = math.max(v325, v313 - u150);
                end;

                local math_round_ret6 = math.round(math_clamp_ret * 10);
                u149 = math.max(8, math_round_ret6);
            end;

            local math_max_ret3 = math.max(46, u120 + 26);
            local math_floor_ret = math.floor(AbsoluteSize.Y * 0.21 / u121);
            local math_clamp_ret2 = math.clamp(math_floor_ret, 4, 6);
            local math_floor_ret2 = math.floor(AbsoluteSize.Y * 0.34);
            u122 = math.min(math_floor_ret2, math_clamp_ret2 * u121 + u142);
            local v326;

            if u131 == "top" then
                v326 = math.floor(AbsoluteSize.Y * 0.5);
            else
                v326 = math.floor(AbsoluteSize.Y * 0.72) - u149 - 30 - math_max_ret3;
            end;

            u123 = math.max(u122, v326);

            if u136 then
                local v327 = math.floor(AbsoluteSize.Y * 0.78) - u149 - 30 - math_max_ret3;
                u123 = math.max(u123, v327);
                local math_round_ret5 = math.round(u136 * AbsoluteSize.Y);
                u122 = math.clamp(math_round_ret5, u121 * 2 + u142, u123);
            end;

            ImageLabel2.Size = UDim2.new(1, 0, 0, math_max_ret3);
            ImageButton.Size = UDim2.fromOffset(44, 31);
        end;

        local v328;

        if v310 then
            v328 = math.clamp(u120, 16, 19);
        else
            v328 = math.clamp(u120, 19, 24);
        end;

        TextBox.TextSize = v328;
        attachSharedHosts();
        local v329 = false;

        for _, v in ipairs(u114) do
            if v.TextSize ~= u120 then
                v.TextSize = u120;
                v329 = true;
            end;
        end;

        if v329 then
            for _, v in ipairs(u114) do
                v:SetAttribute("StyledMode", nil);
            end;

            restripe();
        end;

        if v310 then
            if u172 then
                local Y = u87.AbsoluteSize.Y;
                local math_floor_ret = math.floor(Y * 0.43);
                local math_min_ret3 = math.min(124, u123);
                local math_floor_ret2 = math.floor(Y * 0.44);
                local math_min_ret4 = math.min(u123, math_floor_ret2);
                u125 = math.clamp(math_floor_ret, math_min_ret3, math_min_ret4);
            elseif v304 then
                u125 = 0;
            elseif u126 then
                u125 = math.clamp(u126, u124, u123);
            elseif v305 then
                u125 = u122;
            elseif v306 then
                u125 = u123;
            else
                u125 = math.clamp(u125, u124, u123);
            end;
        elseif v305 then
            u125 = u122;
        elseif v306 then
            u125 = u123;
        else
            u125 = math.clamp(u125, u121 * 2 + u142, u123);
        end;

        if u152 then
            u152:Cancel();
            u152 = nil;
        end;

        syncComposerVisibility();

        if u165 then
            layoutDock();
        else
            NumberValue.Value = u125;
            layoutDock();
        end;

        local v330 = u176;

        if v330 and v330.Parent then
            local v331 = not u165;

            if v331 then
                local v332 = not u165 and HudDevice.Compact(u87);

                if v332 then
                    v331 = u125 <= 0;
                else
                    v331 = u133;
                end;
            end;

            v330.ImageTransparency = v331 and 0.34 or 0;

            if u177 and u178 then
                local v333 = v330.Visible and u134 > 0;
                local v334 = u134 > 99 and "99+" or tostring(u134);
                u177.Visible = v333;
                u178.Text = v334;
                layoutBoundBadge(v334);
            end;
        end;

        if u168 then
            return;
        end;

        u168 = true;
        task.defer(function() -- Line: 1479
            -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
            u168 = false;

            if ScrollingFrame.Parent then
                u250();
            end;
        end);
    end;

    local function applyStyleChrome() -- Line: 1944
        -- upvalues: u165 (ref), ImageLabel (copy), ImageLabel2 (copy), u138 (ref), ChatFill (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret5 (ref), ChatFill2 (copy), Color3_fromRGB_ret4 (ref), TextBox (copy), FONT_BODY (ref), Color3_fromRGB_ret9 (ref), Frame8 (copy), HudDevice (ref), u87 (copy), Frame13 (copy), u114 (copy), attachSharedHosts (copy), restripe (copy), paintFilters (copy)
        local v335 = not u165;
        ImageLabel.ImageTransparency = 0;
        ImageLabel2.ImageTransparency = 0;
        local math_clamp_ret = math.clamp(0.62 - u138 * 0.44, 0.18, 0.62);
        local v336;

        if v335 then
            v336 = Color3_fromRGB_ret3;
        else
            v336 = Color3_fromRGB_ret5;
        end;

        ChatFill.BackgroundColor3 = v336;
        ChatFill.BackgroundTransparency = not v335 and 0.3 or math_clamp_ret;
        ChatFill2.BackgroundColor3 = Color3_fromRGB_ret4;
        ChatFill2.BackgroundTransparency = math.clamp(math_clamp_ret - 0.14, 0.14, 0.48);
        TextBox.FontFace = FONT_BODY;
        TextBox.PlaceholderText = "Enter Message Here";
        TextBox.PlaceholderColor3 = Color3_fromRGB_ret9;
        local v337 = TextBox:IsFocused();

        if v337 then
            local v338 = not u165 and HudDevice.Compact(u87);
            v337 = not v338;
        end;

        Frame8.Visible = v337;
        local v339 = TextBox:IsFocused() and not u165 and HudDevice.Compact(u87);
        Frame13.Visible = v339;

        for _, v in ipairs(u114) do
            v:SetAttribute("StyledMode", nil);
        end;

        attachSharedHosts();
        restripe();
        paintFilters(false);
    end;

    local function setFilter(p340: string) -- Line: 1966
        -- upvalues: u139 (ref), u170 (ref), restripe (copy), u125 (ref), settle (copy), u122 (ref), markSeen (copy), paintFilters (copy), layoutDock (copy), u168 (ref), ScrollingFrame (copy), u250 (ref)
        local v341 = u139 ~= p340;
        u139 = p340;
        u170 = true;
        restripe();

        if u125 <= 0 then
            settle(u122);
        end;

        markSeen();
        paintFilters(v341);
        layoutDock();

        if u168 then
            return;
        end;

        u168 = true;
        task.defer(function() -- Line: 1479
            -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
            u168 = false;

            if ScrollingFrame.Parent then
                u250();
            end;
        end);
    end;

    local function setHidden(p342: boolean) -- Line: 1978
        -- upvalues: u133 (ref), u175 (ref), u171 (ref), TextBox (copy), syncComposerVisibility (copy), u170 (ref), u125 (ref), settle (copy), u122 (ref), markSeen (copy), BindableEvent4 (copy), syncInventory (copy)
        if u133 == p342 then
            return;
        end;

        u133 = p342;

        if p342 then
            u175 = u175 + 1;
            u171 = false;
            TextBox:ReleaseFocus();
            syncComposerVisibility();
        else
            u170 = true;

            if u125 <= 0 then
                settle(u122);
            end;

            markSeen();
        end;

        BindableEvent4:Fire(u133);
        syncInventory();
    end;

    local function setPhoneComposing(p343: boolean, p344: boolean?) -- Line: 1995
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u172 (ref), u132 (ref), TextBox (copy), Frame (copy), u127 (ref), u125 (ref), u128 (ref), u173 (ref), ScrollingFrame2 (copy), ScrollingFrame (copy), u170 (ref), attachSharedHosts (copy), syncComposerVisibility (copy), syncInventory (copy), resize (copy), u123 (ref), u152 (ref), NumberValue (copy), layoutDock (copy), markSeen (copy), restripe (copy), u168 (ref), u250 (ref), u181 (ref), u122 (ref), GuiService (ref), settle (copy), u176 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy), syncJumpPill (copy)
        local v345 = not u165 and HudDevice.Compact(u87);

        if not v345 then
            return;
        end;

        if u172 == p343 then
            if p343 and (p344 and (u132 and not TextBox:IsFocused())) then
                TextBox:CaptureFocus();
            end;

            return;
        end;

        u172 = p343;
        Frame:SetAttribute("PhoneSheetOpen", p343 and true or nil);

        if p343 then
            u127 = u125;
            u128 = false;
            u173 = false;
            ScrollingFrame2.Visible = false;
            ScrollingFrame.Visible = true;
            u170 = true;
            attachSharedHosts();
            syncComposerVisibility();

            if u87:GetAttribute("HudHidden") == true then
                syncInventory();
            end;

            resize();
            local Y = u87.AbsoluteSize.Y;
            local math_floor_ret = math.floor(Y * 0.43);
            local math_min_ret = math.min(124, u123);
            local math_floor_ret2 = math.floor(Y * 0.44);
            local math_min_ret2 = math.min(u123, math_floor_ret2);
            local math_clamp_ret = math.clamp(math_floor_ret, math_min_ret, math_min_ret2);

            if u152 then
                u152:Cancel();
                u152 = nil;
            end;

            u125 = math_clamp_ret;
            NumberValue.Value = math_clamp_ret;
            layoutDock();
            markSeen();
            restripe();

            if not u168 then
                u168 = true;
                task.defer(function() -- Line: 1479
                    -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                    u168 = false;

                    if ScrollingFrame.Parent then
                        u250();
                    end;
                end);
            end;

            if p344 and u132 then
                task.defer(function() -- Line: 2024
                    -- upvalues: u172 (ref), u132 (ref), TextBox (ref)
                    if u172 and (u132 and TextBox.Parent) then
                        TextBox:CaptureFocus();
                    end;
                end);
            end;
        else
            local Value = NumberValue.Value;
            u173 = false;
            ScrollingFrame2.Visible = false;
            ScrollingFrame.Visible = true;

            if TextBox.Text == "/" then
                TextBox.Text = "";
            end;

            TextBox:ReleaseFocus();
            local v346 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

            if v346 then
                u181 = v346;
                v346:SetAttribute("PhoneChatOpen", nil);
            end;

            local v347 = u127;
            u127 = nil;
            local v348;

            if v347 == nil then
                v348 = u122;
            elseif v347 <= 0 and u128 then
                v348 = u122;
            else
                v348 = math.clamp(v347, 0, u123);
            end;

            u128 = false;
            attachSharedHosts();
            syncComposerVisibility();

            if u87:GetAttribute("HudHidden") == true then
                syncInventory();
            end;

            resize();

            if not (GuiService.ReducedMotionEnabled or GuiService.ReducedMotionEnabled) then
                NumberValue.Value = Value;
                layoutDock();
            end;

            settle(v348);
            restripe();

            if not u168 then
                u168 = true;
                task.defer(function() -- Line: 1479
                    -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                    u168 = false;

                    if ScrollingFrame.Parent then
                        u250();
                    end;
                end);
            end;
        end;

        local v349 = u176;

        if v349 and v349.Parent then
            local v350 = not u165;

            if v350 then
                local v351 = not u165 and HudDevice.Compact(u87);

                if v351 then
                    v350 = u125 <= 0;
                else
                    v350 = u133;
                end;
            end;

            v349.ImageTransparency = v350 and 0.34 or 0;

            if u177 and u178 then
                local v352 = v349.Visible and u134 > 0;
                local v353 = u134 > 99 and "99+" or tostring(u134);
                u177.Visible = v352;
                u178.Text = v353;
                layoutBoundBadge(v353);
            end;
        end;

        syncJumpPill();
    end;

    local function setComposerOpen(p354: boolean?) -- Line: 2060
        -- upvalues: u165 (ref), ImageLabel2 (copy), layoutDock (copy), TextBox (copy), HudDevice (ref), u87 (copy), u172 (ref), setPhoneComposing (copy), u171 (ref), u132 (ref), u175 (ref), u117 (ref), u133 (ref), BindableEvent4 (copy), u125 (ref), u122 (ref), settle (copy), syncInventory (copy), syncComposerVisibility (copy)
        if u165 then
            if p354 == nil then
                p354 = not ImageLabel2.Visible;
            end;

            ImageLabel2.Visible = p354 == true;
            layoutDock();

            if p354 then
                TextBox:CaptureFocus();

                return;
            end;

            TextBox:ReleaseFocus();

            return;
        end;

        local v355 = not u165 and HudDevice.Compact(u87);

        if v355 then
            if p354 == nil then
                p354 = not u172;
            end;

            setPhoneComposing(p354, p354);

            return;
        end;

        if p354 == nil then
            local v356 = u171 and TextBox:IsFocused();
            p354 = not v356;
        end;

        if p354 then
            if not u132 then
                return;
            end;

            u175 = u175 + 1;
            u171 = true;
            u117 = nil;

            if u133 then
                u133 = false;
                BindableEvent4:Fire(false);
            end;

            if u125 < u122 then
                settle(u122);
            end;

            syncInventory();
            syncComposerVisibility();
            layoutDock();

            if ImageLabel2.Visible then
                TextBox:CaptureFocus();
            end;
        else
            u175 = u175 + 1;
            u171 = false;
            u117 = nil;

            if TextBox.Text == "/" then
                TextBox.Text = "";
            end;

            TextBox:ReleaseFocus();
            syncComposerVisibility();
            layoutDock();

            if u87:GetAttribute("HudHidden") == true then
                syncInventory();
            end;
        end;
    end;

    local function setDock(p357: string) -- Line: 2102
        -- upvalues: u131 (ref), paintMoveIcon (copy), Frame (copy), u151 (ref), resize (copy), u148 (ref), u149 (ref), GuiService (ref), u87 (copy), u165 (ref), HudDevice (ref), TweenService (ref), TweenInfo_new_ret4 (ref), layoutDock (copy)
        if u131 == p357 then
            return;
        end;

        u131 = p357;
        paintMoveIcon();
        local Position = Frame.Position;

        if u151 then
            u151:Cancel();
            u151 = nil;
        end;

        resize();
        local UDim2_fromOffset_ret = UDim2.fromOffset(u148, u149);

        if not GuiService.ReducedMotionEnabled and (Frame.Visible and (u87.Enabled and not u165)) then
            local v358 = not u165 and HudDevice.Compact(u87);

            if not v358 then
                Frame.Position = Position;
                local u359 = TweenService:Create(Frame, TweenInfo_new_ret4, {
                    Position = UDim2_fromOffset_ret
                });
                u151 = u359;
                u359.Completed:Once(function() -- Line: 2117
                    -- upvalues: u151 (ref), u359 (copy), layoutDock (ref)
                    if u151 == u359 then
                        u151 = nil;
                        layoutDock();
                    end;
                end);
                u359:Play();
            end;
        end;
    end;

    local function recordSent(p360: string) -- Line: 2127
        -- upvalues: u116 (copy), u165 (ref), HudDevice (ref), u87 (copy), u172 (ref), u128 (ref), u117 (ref), syncQuickPills (copy)
        local v361 = p360:match("^%s*(.-)%s*$");

        if not v361 or v361 == "" then
            return;
        end;

        if u116[#u116] ~= v361 then
            table.insert(u116, v361);

            while #u116 > 10 do
                table.remove(u116, 1);
            end;
        end;

        local v362 = not u165 and HudDevice.Compact(u87);

        if v362 and u172 then
            u128 = true;
        end;

        u117 = nil;
        syncQuickPills();
    end;

    local function guardToolbarPress(p363: userdata) -- Line: 2146
        -- upvalues: u174 (ref)
        p363.InputBegan:Connect(function(p364) -- Line: 2147
            -- upvalues: u174 (ref)
            if p364.UserInputType == Enum.UserInputType.MouseButton1 or p364.UserInputType == Enum.UserInputType.Touch then
                u174 = true;
            end;
        end);
        p363.InputEnded:Connect(function(p365) -- Line: 2152
            -- upvalues: u174 (ref)
            if p365.UserInputType == Enum.UserInputType.MouseButton1 or p365.UserInputType == Enum.UserInputType.Touch then
                task.defer(function() -- Line: 2154
                    -- upvalues: u174 (ref)
                    u174 = false;
                end);
            end;
        end);
    end;

    for _, v in ipairs(u9) do
        local button = u90[v.key].button;
        guardToolbarPress(button);
        button.Activated:Connect(function() -- Line: 2162
            -- upvalues: GameAudio (ref), v (copy), u139 (ref), u170 (ref), restripe (copy), u125 (ref), settle (copy), u122 (ref), markSeen (copy), paintFilters (copy), layoutDock (copy), u168 (ref), ScrollingFrame (copy), u250 (ref)
            GameAudio.Play("TabSwitch");
            local key = v.key;
            local v366 = u139 ~= key;
            u139 = key;
            u170 = true;
            restripe();

            if u125 <= 0 then
                settle(u122);
            end;

            markSeen();
            paintFilters(v366);
            layoutDock();

            if u168 then
                return;
            end;

            u168 = true;
            task.defer(function() -- Line: 1479
                -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                u168 = false;

                if ScrollingFrame.Parent then
                    u250();
                end;
            end);
        end);
    end;

    guardToolbarPress(u96);
    u96.Activated:Connect(function() -- Line: 2169
        -- upvalues: GameAudio (ref), TextBox (copy), setComposerOpen (copy)
        GameAudio.Play("Click");
        TextBox.Text = "/r ";
        setComposerOpen(true);
        task.defer(function() -- Line: 2173
            -- upvalues: TextBox (ref)
            TextBox.CursorPosition = #TextBox.Text + 1;
        end);
    end);
    guardToolbarPress(u98);
    u98.Activated:Connect(function() -- Line: 2177
        -- upvalues: GameAudio (ref), setDock (copy), u8 (ref), u131 (ref), BindableEvent5 (copy)
        GameAudio.Play("Click");
        setDock(u8[(table.find(u8, u131) or 1) % #u8 + 1]);
        BindableEvent5:Fire(u131);
    end);
    paintMoveIcon();
    u88.Activated:Connect(function() -- Line: 2184
        -- upvalues: GameAudio (ref), u170 (ref), u250 (ref)
        GameAudio.Play("Click");
        u170 = true;
        u250();
    end);
    ScrollingFrame.InputBegan:Connect(function(p367) -- Line: 2191
        -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u172 (ref), TextBox (copy)
        local v368 = not u165 and HudDevice.Compact(u87);

        if v368 and (u172 and (TextBox:IsFocused() and (p367.UserInputType == Enum.UserInputType.Touch or p367.UserInputType == Enum.UserInputType.MouseButton1))) then
            TextBox:ReleaseFocus();
        end;
    end);
    u112.Activated:Connect(function() -- Line: 2198
        -- upvalues: TextBox (copy), GameAudio (ref), BindableEvent2 (copy)
        if TextBox.Text:match("%S") == nil then
            return;
        end;

        GameAudio.Play("Click");
        BindableEvent2:Fire();
    end);
    u109.Activated:Connect(function() -- Line: 2203
        -- upvalues: GameAudio (ref), TextBox (copy)
        GameAudio.Play("Click");

        if TextBox.Text:sub(1, 1) ~= "/" then
            TextBox.Text = "/" .. TextBox.Text;
        end;

        TextBox:CaptureFocus();
        task.defer(function() -- Line: 2209
            -- upvalues: TextBox (ref)
            TextBox.CursorPosition = #TextBox.Text + 1;
        end);
    end);
    u110.Activated:Connect(function() -- Line: 2211
        -- upvalues: GameAudio (ref), TextBox (copy)
        GameAudio.Play("Click");
        TextBox.Text = "/r ";
        TextBox:CaptureFocus();
        task.defer(function() -- Line: 2215
            -- upvalues: TextBox (ref)
            TextBox.CursorPosition = #TextBox.Text + 1;
        end);
    end);
    u111.Activated:Connect(function() -- Line: 2217
        -- upvalues: u116 (copy), GameAudio (ref), TextBox (copy)
        local v369 = u116[#u116];

        if not v369 then
            return;
        end;

        GameAudio.Play("Click");
        TextBox.Text = v369;
        TextBox:CaptureFocus();
        task.defer(function() -- Line: 2223
            -- upvalues: TextBox (ref)
            TextBox.CursorPosition = #TextBox.Text + 1;
        end);
    end);

    local function beginHandleDrag(p370: userdata) -- Line: 2227
        -- upvalues: u153 (ref), u159 (ref), u152 (ref), u156 (ref), u157 (ref), ImageLabel (copy), NumberValue (copy), u158 (ref), ImageButton (copy), Color3_fromRGB_ret11 (ref), u154 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref), layoutDock (copy)
        if u153 or u159 then
            return;
        end;

        if p370.UserInputType ~= Enum.UserInputType.MouseButton1 and p370.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if u152 then
            u152:Cancel();
            u152 = nil;
        end;

        u153 = p370;
        u156 = p370.Position.Y;
        u157 = not ImageLabel.Visible and 0 or NumberValue.Value;
        NumberValue.Value = u157;
        u158 = false;
        local v371;

        if u153 == nil then
            if u154 or u155 then
                v371 = Color3_fromRGB_ret10;
            else
                v371 = Color3_new_ret;
            end;
        else
            v371 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v371;
        layoutDock();
    end;

    ImageButton.InputBegan:Connect(beginHandleDrag);
    TextButton.InputBegan:Connect(beginHandleDrag);
    ImageButton.MouseEnter:Connect(function() -- Line: 2243
        -- upvalues: u154 (ref), ImageButton (copy), u153 (ref), Color3_fromRGB_ret11 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref)
        u154 = true;
        local v372;

        if u153 == nil then
            if u154 or u155 then
                v372 = Color3_fromRGB_ret10;
            else
                v372 = Color3_new_ret;
            end;
        else
            v372 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v372;
    end);
    ImageButton.MouseLeave:Connect(function() -- Line: 2247
        -- upvalues: u154 (ref), ImageButton (copy), u153 (ref), Color3_fromRGB_ret11 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref)
        u154 = false;
        local v373;

        if u153 == nil then
            if u154 or u155 then
                v373 = Color3_fromRGB_ret10;
            else
                v373 = Color3_new_ret;
            end;
        else
            v373 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v373;
    end);
    TextButton.MouseEnter:Connect(function() -- Line: 2251
        -- upvalues: u155 (ref), ImageButton (copy), u153 (ref), Color3_fromRGB_ret11 (ref), u154 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref)
        u155 = true;
        local v374;

        if u153 == nil then
            if u154 or u155 then
                v374 = Color3_fromRGB_ret10;
            else
                v374 = Color3_new_ret;
            end;
        else
            v374 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v374;
    end);
    TextButton.MouseLeave:Connect(function() -- Line: 2255
        -- upvalues: u155 (ref), ImageButton (copy), u153 (ref), Color3_fromRGB_ret11 (ref), u154 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref)
        u155 = false;
        local v375;

        if u153 == nil then
            if u154 or u155 then
                v375 = Color3_fromRGB_ret10;
            else
                v375 = Color3_new_ret;
            end;
        else
            v375 = Color3_fromRGB_ret11;
        end;

        ImageButton.ImageColor3 = v375;
    end);
    ImageButton.Activated:Connect(function(p376) -- Line: 2259
        -- upvalues: toggleHeight (copy)
        if p376.UserInputType == Enum.UserInputType.Gamepad1 then
            toggleHeight();
        end;
    end);
    u100.InputBegan:Connect(function(p377) -- Line: 2264
        -- upvalues: u159 (ref), u153 (ref), Vector2_zero (ref), u160 (ref), u150 (ref), u161 (ref), ImageLabel (copy), u162 (ref), u152 (ref), layoutDock (copy)
        local UserInputType = p377.UserInputType;

        if u159 or (u153 or UserInputType ~= Enum.UserInputType.MouseButton1 and UserInputType ~= Enum.UserInputType.Touch) then
            return;
        end;

        u159 = p377;
        Vector2_zero = Vector2.new(p377.Position.X, p377.Position.Y);
        u160 = u150;
        u161 = not ImageLabel.Visible and 0 or ImageLabel.Size.Y.Offset;
        u162 = false;

        if u152 then
            u152:Cancel();
            u152 = nil;
        end;

        layoutDock();
    end);

    local function resizeTo(p378: vector) -- Line: 2275
        -- upvalues: u87 (copy), Vector2_zero (ref), u162 (ref), u131 (ref), u135 (ref), UIListLayout2 (copy), u160 (ref), u136 (ref), u121 (ref), u142 (ref), u161 (ref), u125 (ref), u122 (ref), resize (copy), u150 (ref)
        local AbsoluteSize = u87.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local v379 = p378.X - Vector2_zero.X;
        local v380 = p378.Y - Vector2_zero.Y;

        if math.abs(v379) >= 3 or math.abs(v380) >= 3 then
            u162 = true;
        end;

        if u131 == "top" then
            v379 = v379 * 2;
        elseif u131 == "right" then
            v379 = -v379;
        end;

        local v381 = UIListLayout2.AbsoluteContentSize.X <= 0 and 155 or math.ceil(UIListLayout2.AbsoluteContentSize.X);
        local math_max_ret = math.max(280, ((u131 == "right" and 27 or 0) + v381 + 38) * 2);
        u135 = math.max(math_max_ret, u160 + v379) / AbsoluteSize.X;
        u136 = math.max(u121 * 2 + u142, u161 + v380) / AbsoluteSize.Y;
        u125 = u122;
        resize();
        u135 = u150 / AbsoluteSize.X;
        u136 = u122 / AbsoluteSize.Y;
    end;

    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2290
        -- upvalues: TextBox (copy), u118 (ref), u117 (ref), updateCounterLayout (copy), syncQuickPills (copy), u112 (copy), InventoryChrome (ref), CaptionShadow4 (copy)
        local Text = TextBox.Text;
        local utf8_offset_ret = utf8.offset(Text, 121);

        if utf8_offset_ret then
            TextBox.Text = Text:sub(1, utf8_offset_ret - 1);
        end;

        if not u118 then
            u117 = nil;
        end;

        updateCounterLayout();
        syncQuickPills();
        local v382 = TextBox.Text:match("%S") ~= nil;
        local v383;

        if v382 then
            v383 = InventoryChrome.ButtonColors.Primary;
        else
            v383 = InventoryChrome.ButtonColors.Disabled;
        end;

        u112.ImageColor3 = v383;

        if CaptionShadow4 then
            CaptionShadow4.Visible = not v382;
        end;
    end);
    paintSend();
    local u426 = {
        u87:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize),
        u87:GetPropertyChangedSignal("AbsoluteSize"):Connect(syncInventory),
        u87:GetPropertyChangedSignal("Enabled"):Connect(syncInventory),
        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize),
        u87:GetAttributeChangedSignal("InventoryOpen"):Connect(syncInventory),
        u87:GetAttributeChangedSignal("InventoryTop"):Connect(layoutDock),
        u87:GetAttributeChangedSignal("StoreOpen"):Connect(syncInventory),
        u87:GetAttributeChangedSignal("HudHidden"):Connect(syncInventory),
        UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(queueLogLayout),
        UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(layoutDock),
        UIListLayout2:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 2317
            -- upvalues: u165 (ref), Frame3 (copy), layoutDock (copy)
            if not u165 and Frame3.Visible then
                layoutDock();
            end;
        end),
        ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(queueLogLayout),
        ScrollingFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 2321
            -- upvalues: u167 (ref), u168 (ref), Frame (copy), u165 (ref), u87 (copy), updateIndents (copy), UIListLayout (copy), ScrollingFrame (copy), u170 (ref), u169 (ref), syncJumpPill (copy)
            if u167 or (u168 or not (Frame.Visible and (u165 or u87.Enabled))) then
                return;
            end;

            updateIndents();
            local math_max_ret = math.max(0, UIListLayout.AbsoluteContentSize.Y - ScrollingFrame.AbsoluteWindowSize.Y);
            local Y = ScrollingFrame.CanvasPosition.Y;
            local v384;

            if math_max_ret - 8 <= Y then
                v384 = true;
            else
                v384 = u170 and math.abs(Y - u169) < 2;
            end;

            u170 = v384;
            syncJumpPill();
        end),
        NumberValue:GetPropertyChangedSignal("Value"):Connect(layoutDock),
        TextBox.Focused:Connect(function() -- Line: 2330
            -- upvalues: u175 (ref), u165 (ref), HudDevice (ref), u87 (copy), Frame8 (copy), Frame13 (copy), updateCounterLayout (copy), u181 (ref), u123 (ref), NumberValue (copy), settle (copy), syncInventory (copy), layoutDock (copy)
            u175 = u175 + 1;
            local v385 = not u165 and HudDevice.Compact(u87);
            Frame8.Visible = not v385;
            Frame13.Visible = v385;
            updateCounterLayout();

            if v385 then
                local v386 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

                if v386 then
                    u181 = v386;
                    v386:SetAttribute("PhoneChatOpen", true);
                end;

                local Y = u87.AbsoluteSize.Y;
                local math_floor_ret = math.floor(Y * 0.43);
                local math_min_ret = math.min(124, u123);
                local math_floor_ret2 = math.floor(Y * 0.44);
                local math_min_ret2 = math.min(u123, math_floor_ret2);
                local math_clamp_ret = math.clamp(math_floor_ret, math_min_ret, math_min_ret2);

                if NumberValue.Value > math_clamp_ret + 8 then
                    settle(math_clamp_ret);
                end;
            end;

            if u87:GetAttribute("HudHidden") == true then
                syncInventory();
            end;

            layoutDock();
        end),
        TextBox.FocusLost:Connect(function(p387) -- Line: 2346
            -- upvalues: Frame8 (copy), Frame13 (copy), updateCounterLayout (copy), u165 (ref), HudDevice (ref), u87 (copy), u181 (ref), u171 (ref), syncInventory (copy), u175 (ref), TextBox (copy), setComposerOpen (copy), u174 (ref), Frame (copy)
            Frame8.Visible = false;
            Frame13.Visible = false;
            updateCounterLayout();
            local v388 = not u165 and HudDevice.Compact(u87);

            if v388 then
                local v389 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

                if v389 then
                    u181 = v389;
                    v389:SetAttribute("PhoneChatOpen", nil);
                end;

                return;
            end;

            if not u171 then
                if u87:GetAttribute("HudHidden") == true then
                    syncInventory();
                end;

                return;
            end;

            if p387 then
                u175 = u175 + 1;
                local u390 = u175;
                task.defer(function() -- Line: 2362
                    -- upvalues: u390 (copy), u175 (ref), u171 (ref), TextBox (ref), setComposerOpen (ref)
                    if u390 == u175 and (u171 and not TextBox:IsFocused()) then
                        setComposerOpen(false);
                    end;
                end);

                return;
            end;

            u175 = u175 + 1;
            local u391 = u175;
            task.delay(0.14, function() -- Line: 2370
                -- upvalues: u391 (copy), u175 (ref), u171 (ref), TextBox (ref), u174 (ref), Frame (ref), setComposerOpen (ref)
                if u391 == u175 and (u171 and not (TextBox:IsFocused() or (u174 or Frame:GetAttribute("SuggestPressed") == true))) then
                    setComposerOpen(false);
                end;
            end);
        end),
        UserInputService.InputChanged:Connect(function(p392) -- Line: 2379
            -- upvalues: u153 (ref), u156 (ref), u158 (ref), u165 (ref), HudDevice (ref), u87 (copy), TextBox (copy), u157 (ref), u123 (ref), NumberValue (copy), layoutDock (copy), u159 (ref), resizeTo (copy)
            if u153 then
                local v393;

                if u153.UserInputType == Enum.UserInputType.MouseButton1 then
                    v393 = p392.UserInputType == Enum.UserInputType.MouseMovement;
                else
                    v393 = false;
                end;

                local v394;

                if u153.UserInputType == Enum.UserInputType.Touch then
                    v394 = p392 == u153;
                else
                    v394 = false;
                end;

                if not (v393 or v394) then
                    return;
                end;

                local v395 = p392.Position.Y - u156;

                if not u158 and math.abs(v395) >= 5 then
                    u158 = true;
                    local v396 = not u165 and HudDevice.Compact(u87);

                    if v396 and TextBox:IsFocused() then
                        TextBox:ReleaseFocus();
                    end;
                end;

                if u158 then
                    local math_round_ret = math.round(u157 + v395);
                    NumberValue.Value = math.clamp(math_round_ret, 0, u123);
                    layoutDock();
                end;
            elseif u159 then
                local v397 = u159;
                local v398;

                if v397.UserInputType == Enum.UserInputType.MouseButton1 then
                    v398 = p392.UserInputType == Enum.UserInputType.MouseMovement;
                else
                    v398 = false;
                end;

                if p392 ~= v397 and not v398 then
                    return;
                end;

                resizeTo(p392.Position);
            end;
        end),
        UserInputService.InputEnded:Connect(function(p399) -- Line: 2403
            -- upvalues: u153 (ref), ImageButton (copy), Color3_fromRGB_ret11 (ref), u154 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref), settle (copy), u125 (ref), u158 (ref), toggleHeight (copy), u165 (ref), HudDevice (ref), u87 (copy), NumberValue (copy), u126 (ref), u172 (ref), u127 (ref), setPhoneComposing (copy), u176 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy), u123 (ref), u124 (ref), u121 (ref), u122 (ref), u175 (ref), u171 (ref), TextBox (copy), syncComposerVisibility (copy), BindableEvent4 (copy), syncInventory (copy), u142 (ref), u159 (ref), u162 (ref), u163 (ref), u135 (ref), u136 (ref), GameAudio (ref), resize (copy), BindableEvent6 (copy), layoutDock (copy)
            local v400, v401, v402, v403;

            if u153 then
                local v404 = u153;
                local v405;

                if v404 then
                    v405 = v404 == p399 and true or v404.UserInputType == Enum.UserInputType.MouseButton1 and p399.UserInputType == Enum.UserInputType.MouseButton1;
                else
                    v405 = false;
                end;

                if v405 then
                    u153 = nil;
                    local v406;

                    if u153 == nil then
                        if u154 or u155 then
                            v406 = Color3_fromRGB_ret10;
                        else
                            v406 = Color3_new_ret;
                        end;
                    else
                        v406 = Color3_fromRGB_ret11;
                    end;

                    ImageButton.ImageColor3 = v406;

                    if p399.UserInputState == Enum.UserInputState.Cancel then
                        settle(u125);

                        return;
                    end;

                    if not u158 then
                        toggleHeight();

                        return;
                    end;

                    local v407 = not u165 and HudDevice.Compact(u87);

                    if not v407 then
                        local Value = NumberValue.Value;

                        if Value >= u121 * 0.8 then
                            local math_round_ret = math.round((Value - u142) / u121);
                            local v408 = math.max(2, math_round_ret) * u121 + u142;
                            local math_min_ret = math.min(u121 * 2 + u142, u123);
                            settle((math.clamp(v408, math_min_ret, u123)));

                            return;
                        end;

                        u125 = u122;
                        NumberValue.Value = u122;

                        if u133 == true then
                            return;
                        end;

                        u133 = true;
                        u175 = u175 + 1;
                        u171 = false;
                        TextBox:ReleaseFocus();
                        syncComposerVisibility();
                        BindableEvent4:Fire(u133);
                        syncInventory();

                        return;
                    end;

                    local Value = NumberValue.Value;

                    if Value < 34 then
                        u126 = 0;

                        if u172 then
                            u127 = 0;
                            setPhoneComposing(false, false);

                            return;
                        end;

                        settle(0);
                        local v409 = u176;

                        if v409 then
                            if not v409.Parent then
                                return;
                            end;

                            local v410 = not u165;

                            if v410 then
                                local v411 = not u165 and HudDevice.Compact(u87);

                                if v411 then
                                    v410 = u125 <= 0;
                                else
                                    v410 = u133;
                                end;
                            end;

                            v409.ImageTransparency = v410 and 0.34 or 0;

                            if u177 and u178 then
                                local v412 = v409.Visible and u134 > 0;
                                local v413 = u134 > 99 and "99+" or tostring(u134);
                                u177.Visible = v412;
                                u178.Text = v413;
                                layoutBoundBadge(v413);
                            end;
                        end;
                    else
                        local v414;

                        if u172 then
                            v414 = math.min(112, u123);
                        else
                            v414 = u124;
                        end;

                        local math_round_ret = math.round(Value);
                        local math_clamp_ret = math.clamp(math_round_ret, v414, u123);

                        if not u172 then
                            u126 = math_clamp_ret;
                        end;

                        settle(math_clamp_ret);
                        local v415 = u176;

                        if v415 then
                            if not v415.Parent then
                                return;
                            end;

                            local v416 = not u165;

                            if v416 then
                                local v417 = not u165 and HudDevice.Compact(u87);

                                if v417 then
                                    v416 = u125 <= 0;
                                else
                                    v416 = u133;
                                end;
                            end;

                            v415.ImageTransparency = v416 and 0.34 or 0;

                            if u177 and u178 then
                                local v418 = v415.Visible and u134 > 0;
                                local v419 = u134 > 99 and "99+" or tostring(u134);
                                u177.Visible = v418;
                                u178.Text = v419;
                                layoutBoundBadge(v419);
                            end;
                        end;
                    end;
                elseif u159 then
                    v400 = u159;

                    if v400 then
                        v401 = v400 == p399 and true or v400.UserInputType == Enum.UserInputType.MouseButton1 and p399.UserInputType == Enum.UserInputType.MouseButton1;
                    else
                        v401 = false;
                    end;

                    if v401 then
                        v402 = u162;
                        u159 = nil;
                        u162 = false;

                        if not v402 then
                            v403 = os.clock();

                            if v403 - u163 < 0.38 then
                                u163 = 0;
                                u135 = nil;
                                u136 = nil;
                                GameAudio.Play("UiSwoosh");
                                resize();
                                BindableEvent6:Fire(0, 0);

                                return;
                            end;

                            u163 = v403;
                        end;

                        layoutDock();

                        if v402 and (u135 and u136) then
                            BindableEvent6:Fire(u135, u136);
                        end;
                    end;
                end;
            elseif u159 then
                v400 = u159;

                if v400 then
                    v401 = v400 == p399 and true or v400.UserInputType == Enum.UserInputType.MouseButton1 and p399.UserInputType == Enum.UserInputType.MouseButton1;
                else
                    v401 = false;
                end;

                if v401 then
                    v402 = u162;
                    u159 = nil;
                    u162 = false;

                    if not v402 then
                        v403 = os.clock();

                        if v403 - u163 < 0.38 then
                            u163 = 0;
                            u135 = nil;
                            u136 = nil;
                            GameAudio.Play("UiSwoosh");
                            resize();
                            BindableEvent6:Fire(0, 0);

                            return;
                        end;

                        u163 = v403;
                    end;

                    layoutDock();

                    if v402 and (u135 and u136) then
                        BindableEvent6:Fire(u135, u136);
                    end;
                end;
            end;
        end),
        UserInputService.InputBegan:Connect(function(p420) -- Line: 2464
            -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u172 (ref), u181 (ref), Frame (copy), u176 (ref), setPhoneComposing (copy), u171 (ref), TextBox (copy), u116 (copy), u117 (ref), u118 (ref)
            local v421 = not u165 and HudDevice.Compact(u87);

            if not (v421 and (u172 and (p420.UserInputType == Enum.UserInputType.Touch or p420.UserInputType == Enum.UserInputType.MouseButton1))) then
                local v422 = not u165 and HudDevice.Compact(u87);

                if v422 or not (u171 and TextBox:IsFocused()) then
                    return;
                end;

                if Frame:GetAttribute("SuggestNamesOpen") == true then
                    return;
                end;

                if #u116 == 0 then
                    return;
                end;

                if p420.KeyCode ~= Enum.KeyCode.Up then
                    if p420.KeyCode == Enum.KeyCode.Down and u117 ~= nil then
                        local v423 = u117 + 1;
                        u118 = true;

                        if #u116 < v423 then
                            u117 = nil;
                            TextBox.Text = "";
                        else
                            u117 = v423;
                            TextBox.Text = u116[v423] or "";
                        end;

                        u118 = false;
                        task.defer(function() -- Line: 2513
                            -- upvalues: TextBox (ref)
                            TextBox.CursorPosition = #TextBox.Text + 1;
                        end);
                    end;

                    return;
                end;

                if u117 == nil then
                    if TextBox.Text ~= "" then
                        return;
                    end;

                    u117 = #u116;
                else
                    u117 = math.max(1, u117 - 1);
                end;

                u118 = true;
                TextBox.Text = u116[u117] or "";
                u118 = false;
                task.defer(function() -- Line: 2501
                    -- upvalues: TextBox (ref)
                    TextBox.CursorPosition = #TextBox.Text + 1;
                end);

                return;
            end;

            local v424 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");
            local v425 = false;

            if v424 then
                local GuiObjectsAtPosition = v424:GetGuiObjectsAtPosition(p420.Position.X, p420.Position.Y);

                for _, v in ipairs(GuiObjectsAtPosition) do
                    if v == Frame or (v:IsDescendantOf(Frame) or u176 ~= nil and (v == u176 or v:IsDescendantOf(u176))) then
                        v425 = true;
                        break;
                    end;
                end;
            end;

            if not v425 then
                task.defer(function() -- Line: 2480
                    -- upvalues: u172 (ref), setPhoneComposing (ref)
                    if u172 then
                        setPhoneComposing(false, false);
                    end;
                end);
            end;
        end)
    };

    for _, v in ipairs({ "HudProfileRight", "HudProfileBottom", "HudProfileLeft", "HudRailLeft", "HudShortcutsRight", "HudShortcutsBottom", "HudShortcutsRow", "HudEyeRight" }) do
        local AttributeChangedSignal = u87:GetAttributeChangedSignal(v);
        table.insert(u426, AttributeChangedSignal:Connect(function() -- Line: 2520
            -- upvalues: u151 (ref), resize (copy)
            if not u151 then
                resize();
            end;
        end));
    end;

    local u427 = u87:GetAttribute("DungeonMode") == true;
    local AttributeChangedSignal = u87:GetAttributeChangedSignal("DungeonMode");
    table.insert(u426, AttributeChangedSignal:Connect(function() -- Line: 2526
        -- upvalues: u87 (copy), u427 (ref), u165 (ref), HudDevice (ref), u172 (ref), u125 (ref), u153 (ref), ImageButton (copy), Color3_fromRGB_ret11 (ref), u154 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref), u152 (ref), NumberValue (copy), layoutDock (copy), syncComposerVisibility (copy), u176 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (copy), u151 (ref), resize (copy)
        local v428 = u87:GetAttribute("DungeonMode") == true;
        local v429;

        if v428 then
            v429 = not u427;
        else
            v429 = v428;
        end;

        u427 = v428;

        if v429 then
            local v430 = not u165 and HudDevice.Compact(u87);

            if v430 and not (u172 or (u125 <= 0 or u165)) then
                u153 = nil;
                local v431;

                if u153 == nil then
                    if u154 or u155 then
                        v431 = Color3_fromRGB_ret10;
                    else
                        v431 = Color3_new_ret;
                    end;
                else
                    v431 = Color3_fromRGB_ret11;
                end;

                ImageButton.ImageColor3 = v431;

                if u152 then
                    u152:Cancel();
                    u152 = nil;
                end;

                u125 = 0;
                NumberValue.Value = 0;
                layoutDock();
                syncComposerVisibility();
                local v432 = u176;

                if v432 and v432.Parent then
                    local v433 = not u165;

                    if v433 then
                        local v434 = not u165 and HudDevice.Compact(u87);

                        if v434 then
                            v433 = u125 <= 0;
                        else
                            v433 = u133;
                        end;
                    end;

                    v432.ImageTransparency = v433 and 0.34 or 0;

                    if u177 and u178 then
                        local v435 = v432.Visible and u134 > 0;
                        local v436 = u134 > 99 and "99+" or tostring(u134);
                        u177.Visible = v435;
                        u178.Text = v436;
                        layoutBoundBadge(v436);
                    end;
                end;
            end;
        end;

        if u151 then
            layoutDock();

            return;
        end;

        resize();
    end));

    local function clearBoundButton() -- Line: 2546
        -- upvalues: u179 (copy), u177 (ref), u178 (ref), u176 (ref)
        for _, v in ipairs(u179) do
            v:Disconnect();
        end;

        table.clear(u179);

        if u177 then
            u177:Destroy();
            u177 = nil;
            u178 = nil;
        end;

        u176 = nil;
    end;

    local function bindChatButton(p437: userdata) -- Line: 2557
        -- upvalues: clearBoundButton (copy), u176 (ref), AssetImages (ref), u1 (ref), Rect_new_ret (ref), Font_new_ret (ref), Color3_fromRGB_ret (ref), u177 (ref), u178 (ref), u179 (copy), u165 (ref), HudDevice (ref), u87 (copy), u125 (ref), u133 (ref), u134 (ref), layoutBoundBadge (copy)
        clearBoundButton();
        u176 = p437;
        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.Name = "ChatUnread";
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = AssetImages.Get("gui_box_upwhite.png");
        ImageLabel3.ImageColor3 = u1.ACCENT;
        ImageLabel3.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel3.ScaleType = Enum.ScaleType.Slice;
        ImageLabel3.SliceCenter = Rect_new_ret;
        ImageLabel3.AnchorPoint = Vector2.new(1, 0);
        ImageLabel3.Position = UDim2.new(1, 4, 0, -4);
        ImageLabel3.Visible = false;
        ImageLabel3.ZIndex = p437.ZIndex + 3;
        ImageLabel3.Parent = p437;
        local TextLabel5 = Instance.new("TextLabel");
        TextLabel5.Name = "Count";
        TextLabel5.BackgroundTransparency = 1;
        TextLabel5.FontFace = Font_new_ret;
        TextLabel5.TextColor3 = Color3_fromRGB_ret;
        TextLabel5.TextStrokeTransparency = 1;
        TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
        TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel5.Size = UDim2.fromScale(1, 1);
        TextLabel5.Position = UDim2.fromOffset(-1, -2);
        TextLabel5.ZIndex = p437.ZIndex + 4;
        TextLabel5.Parent = ImageLabel3;
        u177 = ImageLabel3;
        u178 = TextLabel5;
        local PropertyChangedSignal = p437:GetPropertyChangedSignal("Visible");
        table.insert(u179, PropertyChangedSignal:Connect(function() -- Line: 2587
            -- upvalues: u176 (ref), u165 (ref), HudDevice (ref), u87 (ref), u125 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (ref)
            local v438 = u176;

            if v438 then
                if not v438.Parent then
                    return;
                end;

                local v439 = not u165;

                if v439 then
                    local v440 = not u165 and HudDevice.Compact(u87);

                    if v440 then
                        v439 = u125 <= 0;
                    else
                        v439 = u133;
                    end;
                end;

                v438.ImageTransparency = v439 and 0.34 or 0;

                if u177 and u178 then
                    local v441 = v438.Visible and u134 > 0;
                    local v442 = u134 > 99 and "99+" or tostring(u134);
                    u177.Visible = v441;
                    u178.Text = v442;
                    layoutBoundBadge(v442);
                end;
            end;
        end));
        local PropertyChangedSignal2 = p437:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(u179, PropertyChangedSignal2:Connect(function() -- Line: 2590
            -- upvalues: u176 (ref), u165 (ref), HudDevice (ref), u87 (ref), u125 (ref), u133 (ref), u177 (ref), u178 (ref), u134 (ref), layoutBoundBadge (ref)
            local v443 = u176;

            if v443 then
                if not v443.Parent then
                    return;
                end;

                local v444 = not u165;

                if v444 then
                    local v445 = not u165 and HudDevice.Compact(u87);

                    if v445 then
                        v444 = u125 <= 0;
                    else
                        v444 = u133;
                    end;
                end;

                v443.ImageTransparency = v444 and 0.34 or 0;

                if u177 and u178 then
                    local v446 = v443.Visible and u134 > 0;
                    local v447 = u134 > 99 and "99+" or tostring(u134);
                    u177.Visible = v446;
                    u178.Text = v447;
                    layoutBoundBadge(v447);
                end;
            end;
        end));
        table.insert(u179, p437.Destroying:Once(clearBoundButton));
        local v448 = u176;

        if v448 then
            if not v448.Parent then
                return;
            end;

            local v449 = not u165;

            if v449 then
                local v450 = not u165 and HudDevice.Compact(u87);

                if v450 then
                    v449 = u125 <= 0;
                else
                    v449 = u133;
                end;
            end;

            v448.ImageTransparency = v449 and 0.34 or 0;

            if u177 and u178 then
                local v451 = v448.Visible and u134 > 0;
                local v452 = u134 > 99 and "99+" or tostring(u134);
                u177.Visible = v451;
                u178.Text = v452;
                layoutBoundBadge(v452);
            end;
        end;
    end;

    Frame.Destroying:Once(function() -- Line: 2597
        -- upvalues: u3 (ref), Frame (copy), u152 (ref), u181 (ref), u87 (copy), clearBoundButton (copy), u426 (copy)
        if u3 and u3.Dock == Frame then
            u3 = nil;
        end;

        if u152 then
            u152:Cancel();
            u152 = nil;
        end;

        local v453 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

        if v453 then
            u181 = v453;
            v453:SetAttribute("PhoneChatOpen", nil);
        end;

        clearBoundButton();

        for _, v in ipairs(u426) do
            v:Disconnect();
        end;
    end);

    local function appendLine(p454: table) -- Line: 2607
        -- upvalues: u119 (ref), u141 (ref), u114 (copy), u115 (copy), u1 (ref), Frame2 (copy), u120 (ref), restripe (copy), u165 (ref), Frame (copy), ImageLabel (copy), u87 (copy), HudDevice (ref), u125 (ref), u133 (ref), GuiService (ref), TweenService (ref), TweenInfo_new_ret5 (ref), u147 (ref), u140 (copy), u172 (ref), u134 (ref), BindableEvent3 (copy), paintBoundButton (copy), u139 (ref), paintFilters (copy), u90 (copy), syncQuickPills (copy), layoutDock (copy), u168 (ref), ScrollingFrame (copy), u250 (ref), BindableEvent7 (copy)
        u119 = u119 + 1;
        p454.Time = p454.Time or os.date("%H:%M:%S");
        p454.Minute = p454.Minute or os.date("%H:%M");
        p454.Kind = p454.Kind or "system";

        if p454.Kind == "private" and p454.IncomingPrivate then
            u141 = true;
        end;

        if #u114 >= 120 then
            local table_remove_ret = table.remove(u114, 1);

            if table_remove_ret then
                table_remove_ret:Destroy();
            end;

            table.remove(u115, 1);
        end;

        table.insert(u115, p454);
        local v455 = u1.CreateLine(Frame2, p454, u120, u119);
        table.insert(u114, v455);
        restripe();
        local v456 = not u165 and (v455.Visible and Frame.Visible and (ImageLabel.Visible and u87.Enabled));

        if v456 then
            local v457 = not u165 and HudDevice.Compact(u87);

            if v457 then
                v456 = u125 > 0;
            else
                v456 = not u133;
            end;
        end;

        if v456 and not GuiService.ReducedMotionEnabled then
            v455.TextTransparency = 1;
            v455.TextStrokeTransparency = 1;
            TweenService:Create(v455, TweenInfo_new_ret5, {
                TextTransparency = 0
            }):Play();

            if p454.SbStyle and p454.SbStyle ~= "classic" then
                local Frame15 = Instance.new("Frame");
                Frame15.Name = "SbSweep";
                Frame15.BackgroundColor3 = Color3.fromRGB(255, 246, 206);
                Frame15.BackgroundTransparency = 0.55;
                Frame15.BorderSizePixel = 0;
                Frame15.Size = UDim2.new(0, 44, 1, 0);
                Frame15.Position = UDim2.new(-0.1, 0, 0, 0);
                Frame15.ZIndex = u147 + 2;
                Frame15.Parent = v455;
                local UIGradient = Instance.new("UIGradient");
                UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.2), NumberSequenceKeypoint.new(1, 1) });
                UIGradient.Parent = Frame15;
                local v458 = TweenService:Create(Frame15, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2.new(1.08, 0, 0, 0)
                });
                v458.Completed:Once(function() -- Line: 2653
                    -- upvalues: Frame15 (copy)
                    Frame15:Destroy();
                end);
                v458:Play();
            end;
        end;

        local Kind = p454.Kind;

        if not (u165 or (u140[Kind] == nil or p454.IsSelf)) then
            local v459 = not u165 and HudDevice.Compact(u87);
            local v460;

            if v459 then
                if u125 <= 0 then
                    v460 = not u172;
                else
                    v460 = false;
                end;
            else
                v460 = u133 or u125 <= 0;
            end;

            if v460 then
                u134 = u134 + 1;
                BindableEvent3:Fire(u134);
                paintBoundButton(true);
            end;

            if v460 or u139 ~= "all" and u139 ~= Kind then
                local v461 = u140;
                v461[Kind] = v461[Kind] + 1;
                paintFilters(false);
                local v462 = u90[Kind];

                if v462 and v462.badge.Visible then
                    u1.Pop(v462.badge, 1.4);
                end;
            end;
        end;

        syncQuickPills();
        layoutDock();

        if not u168 then
            u168 = true;
            task.defer(function() -- Line: 1479
                -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                u168 = false;

                if ScrollingFrame.Parent then
                    u250();
                end;
            end);
        end;

        BindableEvent7:Fire();
    end;

    local function write(p463: string, p464: boolean?, p465: string?) -- Line: 2681
        -- upvalues: appendLine (copy), u1 (ref)
        appendLine(u1.FormatLine(p463, p464, p465));
    end;

    local function writeChat(p466: string, p467: string, p468: string?, p469: boolean?, p470: boolean?) -- Line: 2685
        -- upvalues: GrowtopiaText (ref), u2 (ref), appendLine (copy)
        local v471 = not p470 and "" or string.format("<font color=\"%s\">★</font> ", "#ffee7d");
        local v472 = GrowtopiaText.ToRichText(p466, "#ffffff");
        local v473;

        if p468 then
            v473 = u2[p468];
        else
            v473 = nil;
        end;

        local v474 = GrowtopiaText.ToRichText(p467, v473);
        local string_format_ret = string.format("%s&lt;%s&gt; %s", v471, v472, v474);
        appendLine({
            RichText = true,
            Kind = "world",
            Text = string_format_ret,
            NewText = string_format_ret,
            Color = Color3.fromHex("#fce6ba"),
            IsSelf = p469 == true
        });
    end;

    local function syncMode() -- Line: 2700
        -- upvalues: Frame (copy), u165 (ref), u164 (ref), u87 (copy), u151 (ref), u172 (ref), u181 (ref), u148 (ref), u149 (ref), applyStyleChrome (copy), resize (copy), syncInventory (copy)
        local v475;

        if u165 and u164 then
            v475 = u164;
        else
            v475 = u87;
        end;

        Frame.Parent = v475;

        if u151 then
            u151:Cancel();
            u151 = nil;
        end;

        if u165 and u172 then
            u172 = false;
            Frame:SetAttribute("PhoneSheetOpen", nil);
            local v476 = u181 or u87:FindFirstAncestorOfClass("PlayerGui");

            if v476 then
                u181 = v476;
                v476:SetAttribute("PhoneChatOpen", nil);
            end;
        end;

        local v477;

        if u165 then
            v477 = UDim2.fromScale(0.125, 0.03);
        else
            v477 = UDim2.fromOffset(u148, u149);
        end;

        Frame.Position = v477;
        applyStyleChrome();
        resize();
        syncInventory();
    end;

    resize();
    syncInventory();
    local v495 = {
        Hud = u87,
        Dock = Frame,
        Input = TextBox,

        Close = function() -- Line: 2724, Name: Close
            -- upvalues: u153 (ref), ImageButton (copy), Color3_fromRGB_ret11 (ref), u154 (ref), u155 (ref), Color3_fromRGB_ret10 (ref), Color3_new_ret (ref), u159 (ref), u165 (ref), HudDevice (ref), u87 (copy), setPhoneComposing (copy), setComposerOpen (copy), u125 (ref), u122 (ref), settle (copy)
            u153 = nil;
            local v478;

            if u153 == nil then
                if u154 or u155 then
                    v478 = Color3_fromRGB_ret10;
                else
                    v478 = Color3_new_ret;
                end;
            else
                v478 = Color3_fromRGB_ret11;
            end;

            ImageButton.ImageColor3 = v478;
            u159 = nil;
            local v479 = not u165 and HudDevice.Compact(u87);

            if v479 then
                setPhoneComposing(false, false);

                return;
            end;

            setComposerOpen(false);

            if not u165 and u122 < u125 then
                settle(u122);
            end;
        end,

        Reveal = function() -- Line: 2735, Name: Reveal
            -- upvalues: u170 (ref), u165 (ref), HudDevice (ref), u87 (copy), u125 (ref), u122 (ref), settle (copy), u250 (ref), u133 (ref)
            u170 = true;
            local v480 = not u165 and HudDevice.Compact(u87);

            if not v480 then
                if not u133 then
                    if u125 < u122 then
                        settle(u122);
                    end;

                    u250();
                end;

                return;
            end;

            if u125 < u122 then
                settle(u122);
            end;

            u250();
        end,

        SetComposerOpen = setComposerOpen,
        Write = write,
        WriteChat = writeChat,

        History = function() -- Line: 2748, Name: History
            -- upvalues: u115 (copy)
            return table.clone(u115);
        end,

        HistoryChanged = BindableEvent7.Event,

        Missed = function() -- Line: 2750, Name: Missed
            -- upvalues: u134 (ref)
            return u134;
        end,

        MissedChanged = BindableEvent3.Event,
        HiddenChanged = BindableEvent4.Event,

        IsHidden = function() -- Line: 2753, Name: IsHidden
            -- upvalues: u133 (ref)
            return u133;
        end,

        IsComposing = function() -- Line: 2754, Name: IsComposing
            -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u172 (ref), u171 (ref)
            local v481 = not u165 and HudDevice.Compact(u87);

            if v481 then
                return u172;
            end;

            return u171;
        end,

        IsPhoneSheetOpen = function() -- Line: 2757, Name: IsPhoneSheetOpen
            -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), u172 (ref)
            local v482 = not u165 and HudDevice.Compact(u87) and u172;

            return v482;
        end,

        ComposerHost = function() -- Line: 2758, Name: ComposerHost
            -- upvalues: u165 (ref), HudDevice (ref), u87 (copy), Frame12 (copy), ImageLabel2 (copy)
            local v483 = not u165 and HudDevice.Compact(u87);

            if v483 then
                return Frame12;
            end;

            return ImageLabel2;
        end,

        PhoneSuggestHost = ScrollingFrame2,

        SetPhoneSuggestVisible = function(p484: boolean) -- Line: 2762, Name: SetPhoneSuggestVisible
            -- upvalues: u173 (ref), ScrollingFrame2 (copy), u172 (ref), ScrollingFrame (copy), ImageLabel (copy), syncJumpPill (copy), restripe (copy), u168 (ref), u250 (ref)
            u173 = p484;
            local v485;

            if p484 then
                v485 = u172;
            else
                v485 = p484;
            end;

            ScrollingFrame2.Visible = v485;
            ScrollingFrame.Visible = ImageLabel.Visible and not ScrollingFrame2.Visible;
            syncJumpPill();

            if not p484 then
                restripe();

                if u168 then
                    return;
                end;

                u168 = true;
                task.defer(function() -- Line: 1479
                    -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                    u168 = false;

                    if ScrollingFrame.Parent then
                        u250();
                    end;
                end);
            end;
        end,

        RecordSent = recordSent,
        BindChatButton = bindChatButton,

        SetMode = function(p486, p487) -- Line: 2774, Name: SetMode
            -- upvalues: u165 (ref), u166 (ref), syncMode (copy)
            u165 = p486;
            u166 = p487;
            syncMode();
        end,

        SetMenuHost = function(p488) -- Line: 2778, Name: SetMenuHost
            -- upvalues: u164 (ref), u165 (ref), syncMode (copy)
            u164 = p488;

            if u165 then
                syncMode();
            end;
        end,

        SetDock = setDock,
        DockChanged = BindableEvent5.Event,

        SetChatEnabled = function(p489) -- Line: 2784, Name: SetChatEnabled
            -- upvalues: u132 (ref), syncComposerVisibility (copy), layoutDock (copy)
            if u132 == p489 then
                return;
            end;

            u132 = p489;
            syncComposerVisibility();
            layoutDock();
        end,

        SetCustomSize = function(p490, p491) -- Line: 2790, Name: SetCustomSize
            -- upvalues: u135 (ref), u136 (ref), resize (copy)
            if not p490 or p490 <= 0 then
                p490 = nil;
            end;

            if not p491 or p491 <= 0 then
                p491 = nil;
            end;

            if p490 == u135 and p491 == u136 then
                return;
            end;

            u135 = p490;
            u136 = p491;
            resize();
        end,

        SizeChanged = BindableEvent6.Event,

        SetLook = function(p492, p493) -- Line: 2798, Name: SetLook
            -- upvalues: u137 (ref), u138 (ref), u165 (ref), ChatFill (copy), ChatFill2 (copy), resize (copy), u168 (ref), ScrollingFrame (copy), u250 (ref)
            if p492 == u137 and p493 == u138 then
                return;
            end;

            u137 = p492;
            u138 = p493;

            if not u165 then
                local math_clamp_ret = math.clamp(0.62 - u138 * 0.44, 0.18, 0.62);
                ChatFill.BackgroundTransparency = math_clamp_ret;
                ChatFill2.BackgroundTransparency = math.clamp(math_clamp_ret - 0.14, 0.14, 0.48);
            end;

            resize();

            if u168 then
                return;
            end;

            u168 = true;
            task.defer(function() -- Line: 1479
                -- upvalues: u168 (ref), ScrollingFrame (ref), u250 (ref)
                u168 = false;

                if ScrollingFrame.Parent then
                    u250();
                end;
            end);
        end,

        ChatButton = function() -- Line: 2809, Name: ChatButton
            -- upvalues: u165 (ref), setComposerOpen (copy), HudDevice (ref), u87 (copy), GameAudio (ref), setPhoneComposing (copy), u172 (ref), setHidden (copy), u133 (ref)
            if u165 then
                setComposerOpen(nil);

                return;
            end;

            local v494 = not u165 and HudDevice.Compact(u87);

            if v494 then
                GameAudio.Play("UiSwoosh");
                setPhoneComposing(not u172, not u172);

                return;
            end;

            GameAudio.Play("UiSwoosh");
            setHidden(not u133);
        end,

        SendRequested = BindableEvent2.Event
    };
    syncMode();

    return v495;
end;

function u1.mount(p496: userdata) -- Line: 2828
    -- upvalues: u1 (copy), u3 (ref), BindableEvent (copy)
    local v497 = u1.new(p496);
    u3 = v497;
    BindableEvent:Fire(v497);

    return v497;
end;

return u1;