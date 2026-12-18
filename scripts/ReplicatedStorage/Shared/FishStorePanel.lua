-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local script_Parent = script.Parent;
local InventoryChrome = require(script_Parent.InventoryChrome);
local GameConsole = require(script_Parent.GameConsole);
local DialogMotion = require(script_Parent.DialogMotion);
local GameAudio = require(script_Parent.GameAudio);
local AssetImages = require(script_Parent.AssetImages);
local ItemAtlas = require(script_Parent.ItemAtlas);
local ItemIcon = require(script_Parent.ItemIcon);
local FishTokenIcon = require(script_Parent.FishTokenIcon);
local FishStoreConfig = require(script_Parent.FishStoreConfig);
local FishingCupRules = require(script_Parent.FishingCupRules);
local u1 = {};
local BindableEvent = Instance.new("BindableEvent");
u1.Requested = BindableEvent.Event;

function u1.Open(p2: string, p3: function?) -- Line: 21
    -- upvalues: BindableEvent (copy)
    BindableEvent:Fire(p2, p3);
end;

local u4 = { "Sell", "Store", "Workshop", "Cup" };
local Color3_fromRGB_ret = Color3.fromRGB(16, 44, 65);
local Color3_fromRGB_ret2 = Color3.fromRGB(36, 88, 116);
local Color3_fromRGB_ret3 = Color3.fromRGB(191, 222, 238);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 223, 134);
local Color3_fromRGB_ret5 = Color3.fromRGB(149, 244, 204);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 189, 180);
local Color3_new_ret = Color3.new(1, 1, 1);
local u5 = { Color3_fromRGB_ret4, Color3.fromRGB(211, 230, 249), Color3.fromRGB(255, 183, 128) };
local UDim2_fromScale_ret = UDim2.fromScale(1, 1);

local function number(p6: number) -- Line: 48
    return string.format("%d", p6):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
end;

local function duration(p7: number) -- Line: 53
    local math_ceil_ret = math.ceil(p7);
    local math_max_ret = math.max(0, math_ceil_ret);
    local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

    if math_max_ret >= 3600 then
        return string.format("%d:%s", math_max_ret // 3600, string_format_ret);
    end;

    return string_format_ret;
end;

local function resetTime(p8: number) -- Line: 59
    return os.date("!%a %d %b %H:%M UTC", p8);
end;

local function frame(p9: userdata, p10: string) -- Line: 63
    -- upvalues: UDim2_fromScale_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = p10;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromScale_ret;
    Frame.Parent = p9;

    return Frame;
end;

local function vertical(p11: userdata, p12: number) -- Line: 73
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, p12);
    UIListLayout.Parent = p11;
end;

local function label(p13: userdata, p14: string, p15: string, p16: number, p17, p18: boolean?) -- Line: 80
    -- upvalues: InventoryChrome (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p14;
    TextLabel.BackgroundTransparency = 1;
    local v19;

    if p18 then
        v19 = InventoryChrome.FONT;
    else
        v19 = InventoryChrome.FONT_BODY;
    end;

    TextLabel.FontFace = v19;
    TextLabel.TextSize = p16;
    TextLabel.Text = p15;
    TextLabel.TextColor3 = p17;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextWrapped = true;
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.Size = UDim2.new(1, 0, 0, p16 + 5);
    TextLabel.Parent = p13;

    return TextLabel;
end;

local function fit(p20: userdata, p21: number) -- Line: 96
    p20.AutomaticSize = Enum.AutomaticSize.None;
    p20.TextSize = p21;
    p20.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = p21;
    UITextSizeConstraint.Parent = p20;
end;

local function key(p22: userdata, p23: string, p24: string, p25, u26: function?) -- Line: 107
    -- upvalues: GameConsole (copy), GameAudio (copy)
    local v27, v28 = GameConsole.PixelButton(p22, p23, p25);
    v27.Size = UDim2.fromOffset(106, 46);
    v27.Selectable = u26 ~= nil;
    v27.Interactable = u26 ~= nil;
    v27.AutoButtonColor = u26 ~= nil;
    v28.Text = p24;
    v28.Size = UDim2.new(1, -16, 1, -8);
    v28.Position = UDim2.fromOffset(7, 2);
    v28.AutomaticSize = Enum.AutomaticSize.None;
    v28.TextSize = 17;
    v28.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 17;
    UITextSizeConstraint.Parent = v28;
    local CaptionShadow = v27:FindFirstChild("CaptionShadow");

    if CaptionShadow then
        CaptionShadow.Visible = false;
    end;

    if u26 then
        v27.Activated:Connect(function() -- Line: 120
            -- upvalues: GameAudio (ref), u26 (copy)
            GameAudio.Play("Click");
            u26();
        end);
    end;

    return v27;
end;

local function item(p29: userdata, p30: any) -- Line: 128
    -- upvalues: AssetImages (copy), ItemAtlas (copy), ItemIcon (copy), UDim2_fromScale_ret (copy)
    if typeof(p30) ~= "string" then
        local v31 = ItemAtlas[p30];

        if v31 then
            ItemIcon.Draw(p29, v31, UDim2_fromScale_ret);
        end;

        return;
    end;

    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "CrownRod";
    ImageLabel.Size = UDim2.fromOffset(32, 32);
    ImageLabel.Position = UDim2.fromOffset(2, 2);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.Image = AssetImages.Get(p30);
    ImageLabel.Parent = p29;
end;

local function float(u32: userdata, p33: table) -- Line: 145
    -- upvalues: UDim2_fromScale_ret (copy), Color3_fromRGB_ret3 (copy)
    local function band(p34: number, p35: number, p36: number, p37) -- Line: 146
        -- upvalues: u32 (copy), UDim2_fromScale_ret (ref)
        local Frame = Instance.new("Frame");
        Frame.Name = "Band";
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2_fromScale_ret;
        Frame.Parent = u32;
        Frame.Position = UDim2.fromOffset((36 - p35) / 2, p34);
        Frame.Size = UDim2.fromOffset(p35, p36);
        Frame.BackgroundTransparency = 0;
        Frame.BackgroundColor3 = p37;
    end;

    local v38 = p33[1];
    local Frame = Instance.new("Frame");
    Frame.Name = "Band";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromScale_ret;
    Frame.Parent = u32;
    Frame.Position = UDim2.fromOffset(16, 0);
    Frame.Size = UDim2.fromOffset(4, 8);
    Frame.BackgroundTransparency = 0;
    Frame.BackgroundColor3 = v38;
    local v39 = p33[2];
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Band";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2_fromScale_ret;
    Frame2.Parent = u32;
    Frame2.Position = UDim2.fromOffset(11, 6);
    Frame2.Size = UDim2.fromOffset(14, 3);
    Frame2.BackgroundTransparency = 0;
    Frame2.BackgroundColor3 = v39;
    local v40 = p33[2];
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Band";
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Size = UDim2_fromScale_ret;
    Frame3.Parent = u32;
    Frame3.Position = UDim2.fromOffset(7, 9);
    Frame3.Size = UDim2.fromOffset(22, 3);
    Frame3.BackgroundTransparency = 0;
    Frame3.BackgroundColor3 = v40;
    local v41 = p33[2];
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Band";
    Frame4.BackgroundTransparency = 1;
    Frame4.BorderSizePixel = 0;
    Frame4.Size = UDim2_fromScale_ret;
    Frame4.Parent = u32;
    Frame4.Position = UDim2.fromOffset(4, 12);
    Frame4.Size = UDim2.fromOffset(28, 6);
    Frame4.BackgroundTransparency = 0;
    Frame4.BackgroundColor3 = v41;
    local v42 = p33[3];
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Band";
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Size = UDim2_fromScale_ret;
    Frame5.Parent = u32;
    Frame5.Position = UDim2.fromOffset(4, 18);
    Frame5.Size = UDim2.fromOffset(28, 6);
    Frame5.BackgroundTransparency = 0;
    Frame5.BackgroundColor3 = v42;
    local v43 = p33[3];
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Band";
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.Size = UDim2_fromScale_ret;
    Frame6.Parent = u32;
    Frame6.Position = UDim2.fromOffset(7, 24);
    Frame6.Size = UDim2.fromOffset(22, 4);
    Frame6.BackgroundTransparency = 0;
    Frame6.BackgroundColor3 = v43;
    local v44 = p33[3];
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Band";
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.Size = UDim2_fromScale_ret;
    Frame7.Parent = u32;
    Frame7.Position = UDim2.fromOffset(11, 28);
    Frame7.Size = UDim2.fromOffset(14, 3);
    Frame7.BackgroundTransparency = 0;
    Frame7.BackgroundColor3 = v44;
    local v45 = p33[3];
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Band";
    Frame8.BackgroundTransparency = 1;
    Frame8.BorderSizePixel = 0;
    Frame8.Size = UDim2_fromScale_ret;
    Frame8.Parent = u32;
    Frame8.Position = UDim2.fromOffset(15, 31);
    Frame8.Size = UDim2.fromOffset(6, 2);
    Frame8.BackgroundTransparency = 0;
    Frame8.BackgroundColor3 = v45;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Band";
    Frame9.BackgroundTransparency = 1;
    Frame9.BorderSizePixel = 0;
    Frame9.Size = UDim2_fromScale_ret;
    Frame9.Parent = u32;
    Frame9.Position = UDim2.fromOffset(4, 34);
    Frame9.Size = UDim2.fromOffset(28, 2);
    Frame9.BackgroundTransparency = 0;
    Frame9.BackgroundColor3 = Color3_fromRGB_ret3;
end;

local function dialog(u46: userdata) -- Line: 164
    -- upvalues: UDim2_fromScale_ret (copy), GameConsole (copy), Color3_fromRGB_ret (copy), GameAudio (copy), DialogMotion (copy), GuiService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "FishStore";
    ScreenGui.DisplayOrder = 23;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui:SetAttribute("TransientModal", true);
    ScreenGui.Parent = u46;
    local Frame = Instance.new("Frame");
    Frame.Name = "Shade";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromScale_ret;
    Frame.Parent = ScreenGui;
    Frame.Active = true;
    Frame.BackgroundColor3 = Color3.fromRGB(3, 14, 25);
    Frame.BackgroundTransparency = 0.35;
    local u47 = GameConsole.Box("ImageLabel", Frame, "Store", Color3_fromRGB_ret, 0);
    u47.AnchorPoint = Vector2.new(0.5, 0.5);
    u47.Position = UDim2.fromScale(0.5, 0.5);
    u47.Size = UDim2.new(1, -12, 1, -12);
    u47.SelectionGroup = true;
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(720, 620);
    UISizeConstraint.Parent = u47;
    local u48 = false;
    local u49 = u46:GetAttribute("DialogOpen") ~= true;

    if u49 then
        u46:SetAttribute("DialogOpen", true);
    end;

    local u50 = u46:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 189
        -- upvalues: u48 (ref), u46 (copy), u49 (ref)
        if not u48 and u46:GetAttribute("DialogOpen") ~= true then
            u49 = true;
            u46:SetAttribute("DialogOpen", true);
        end;
    end);
    GameAudio.Play("DialogOpen");
    DialogMotion.Open(u47, {
        shade = Frame
    });

    return u47, function() -- Line: 197
        -- upvalues: u48 (ref), u50 (copy), GuiService (ref), ScreenGui (copy), u47 (copy), DialogMotion (ref), Frame (copy), u49 (ref), u46 (copy), GameAudio (ref)
        u48 = true;
        u50:Disconnect();

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        u47.Interactable = false;
        DialogMotion.Close(u47, {
            shade = Frame
        }, function() -- Line: 205
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);

        if u49 and u46:GetAttribute("DialogVisible") ~= true then
            u46:SetAttribute("DialogOpen", nil);
        end;

        GameAudio.Play("DialogClose");
    end;
end;

function u1.Mount(p51: userdata, p52: string, u53: function, u54: function, u55: table?) -- Line: 213
    -- upvalues: u4 (copy), GameConsole (copy), Color3_fromRGB_ret (copy), UDim2_fromScale_ret (copy), dialog (copy), label (copy), Color3_new_ret (copy), FishTokenIcon (copy), Color3_fromRGB_ret4 (copy), key (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), float (copy), item (copy), Color3_fromRGB_ret5 (copy), ItemAtlas (copy), InventoryChrome (copy), FishStoreConfig (copy), number (copy), FishingCupRules (copy), u5 (copy), GuiService (copy), UserInputService (copy), GameAudio (copy)
    local u56 = table.find(u4, p52) or 2;
    local u57 = nil;
    local u58 = nil;
    local u59 = nil;
    local u60 = 0;
    local u61 = 0;
    local u62 = false;
    local u63 = nil;
    local u64 = nil;
    local u65 = nil;
    local u66 = nil;
    local u67, u68;

    if u55 then
        u67 = GameConsole.Box("ImageLabel", u55.parent, "Store", Color3_fromRGB_ret, 0);
        u67.Size = UDim2_fromScale_ret;
        u67.ZIndex = 3;

        u68 = function() -- Line: 230
            -- upvalues: u67 (ref)
            u67:Destroy();
        end;
    else
        u67, u68 = dialog(p51);
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Contents";
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2_fromScale_ret;
    Frame.Parent = u67;
    Frame.Position = UDim2.fromOffset(16, u55 and 9 or 12);
    Frame.Size = UDim2.new(1, -36, 1, u55 and -22 or -28);
    Frame.ZIndex = 2;
    local v69;

    if u55 then
        v69 = u55.wallet;
    else
        v69 = Frame;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Balance";
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Size = UDim2_fromScale_ret;
    Frame2.Parent = v69;
    Frame2.Size = UDim2.fromOffset(134, 44);
    local v70;

    if u55 then
        v70 = UDim2.new();
    else
        v70 = UDim2.new(1, -188, 0, 0);
    end;

    Frame2.Position = v70;
    Frame2.ZIndex = 3;

    local function close(p71: boolean) -- Line: 242
        -- upvalues: u62 (ref), u64 (ref), u55 (copy), Frame2 (copy), u68 (ref), u54 (copy)
        if u62 then
            return;
        end;

        u62 = true;
        u64:Disconnect();

        if u55 then
            Frame2:Destroy();
        end;

        u68();
        u54(p71);
    end;

    local v72 = label(Frame, "Title", "Fish Store", 25, Color3_new_ret, true);
    v72.Visible = not u55;
    v72.Size = UDim2.new(1, -196, 0, 44);
    v72.AutomaticSize = Enum.AutomaticSize.None;
    v72.TextSize = 25;
    v72.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 25;
    UITextSizeConstraint.Parent = v72;
    local u73 = FishTokenIcon.Mount(Frame2, 32);
    u73.Position = UDim2.fromOffset(0, 6);
    local u74 = label(Frame2, "FishTokens", "...", 19, Color3_fromRGB_ret4, true);
    u74.Position = UDim2.fromOffset(39, 0);
    u74.Size = UDim2.fromOffset(94, 44);
    u74.AutomaticSize = Enum.AutomaticSize.None;
    u74.TextSize = 19;
    u74.TextScaled = true;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MaxTextSize = 19;
    UITextSizeConstraint2.Parent = u74;
    local v75 = key(Frame, "Close", "X", Color3_fromRGB_ret6, function() -- Line: 261
        -- upvalues: u62 (ref), u64 (ref), u55 (copy), Frame2 (copy), u68 (ref), u54 (copy)
        if u62 then
            return;
        end;

        u62 = true;
        u64:Disconnect();

        if u55 then
            Frame2:Destroy();
        end;

        u68();
        u54(true);
    end);
    v75.Visible = not u55;
    v75.Position = UDim2.new(1, -44, 0, 0);
    v75.Size = UDim2.fromOffset(44, 44);
    v75.SelectionOrder = 1000;
    local u76 = {};

    for i, v in u4 do
        if u55 and i == 4 then
            break;
        end;

        local v77;

        if u55 then
            v77 = ({ "Sell Fish", "Fish Store", "Workshop" })[i];
        else
            v77 = v;
        end;

        local v78 = key(Frame, v, v77, Color3_fromRGB_ret2, function() -- Line: 270
            -- upvalues: u66 (ref), i (copy)
            u66(i);
        end);
        local v79 = ({ 0, 0.215, 0.46, 0.8 })[i];
        local v80 = ({ 0.215, 0.245, 0.34, 0.2 })[i];
        v78.Position = UDim2.new(v79, 0, 0, 49);
        v78.Size = UDim2.new(v80, i == 4 and 0 or -5, 0, 44);

        if u55 then
            v78.Position = UDim2.new((i - 1) / 3, (i - 1) * 2, 0, 0);
            v78.Size = UDim2.new(0.3333333333333333, -4, 0, 44);
        end;

        v78.SelectionOrder = i;
        u76[i] = v78;
    end;

    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Body";
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.CanvasSize = UDim2.new();
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3_fromRGB_ret3;
    ScrollingFrame.Parent = Frame;
    local u81 = label(Frame, "Status", "", 14, Color3_fromRGB_ret4);
    u81.AnchorPoint = Vector2.new(0, 1);
    u81.Position = UDim2.fromScale(0, 1);
    u81.Size = UDim2.new(1, 0, 0, 0);
    u81.Visible = false;

    local function layout() -- Line: 298
        -- upvalues: u55 (copy), u56 (ref), ScrollingFrame (copy), u81 (copy)
        local v82 = u55 and (u56 == 4 and 0 or 52) or 101;
        ScrollingFrame.Position = UDim2.fromOffset(0, v82);
        ScrollingFrame.Size = UDim2.new(1, 0, 1, -v82 - (not u81.Visible and 0 or u81.AbsoluteSize.Y + 5));
    end;

    local function notice(p83: string, p84) -- Line: 303
        -- upvalues: u81 (copy), layout (copy)
        u81.Text = p83;
        u81.TextColor3 = p84;
        u81.Visible = p83 ~= "";
        layout();
    end;

    u81:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 309
        -- upvalues: u81 (copy), layout (copy)
        if u81.Visible then
            layout();
        end;
    end);

    local function request(p85: string, p86: any, p87: number?) -- Line: 313
        -- upvalues: u59 (ref), u62 (ref), u60 (ref), u57 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy)
        if u59 or u62 then
            return;
        end;

        local os_clock_ret = os.clock();
        u59 = p85;
        u60 = os_clock_ret;

        if p85 ~= "Get" or not u57 then
            ScrollingFrame.Interactable = false;
            local v88 = p85 == "Get" and "Loading..." or "Working...";
            u81.Text = v88;
            u81.TextColor3 = Color3_fromRGB_ret4;
            u81.Visible = v88 ~= "";
            layout();
        end;

        u53(p85, p86, p87);
    end;

    local function refresh() -- Line: 323
        -- upvalues: u59 (ref), u62 (ref), u60 (ref), u57 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy)
        if not u59 then
            if u62 then
                return;
            end;

            local os_clock_ret = os.clock();
            u59 = "Get";
            u60 = os_clock_ret;

            if not u57 then
                ScrollingFrame.Interactable = false;
                u81.Text = "Loading...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
            end;

            u53("Get", nil, nil);
        end;
    end;

    local u89 = 0;

    local function row(p90: string, p91: number) -- Line: 328
        -- upvalues: u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref)
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = p90;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, p91);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;

        return Frame3;
    end;

    local function divider() -- Line: 337
        -- upvalues: u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), Color3_fromRGB_ret2 (ref)
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Divider";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 2);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BackgroundTransparency = 0;
    end;

    local function note(p92: string, p93) -- Line: 343
        -- upvalues: label (ref), u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref)
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Note";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame3, "Text", p92, 15, p93 or Color3_fromRGB_ret3);
    end;

    local function entry(p94: string, p95: string, p96: string, p97, p98: any, p99: string?, p100: function?) -- Line: 347
        -- upvalues: u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), float (ref), item (ref), label (ref), Color3_fromRGB_ret3 (ref), key (ref), Color3_fromRGB_ret5 (ref)
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = p94;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 48);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        local v101 = p98 and 46 or 0;

        if p98 then
            local Frame4 = Instance.new("Frame");
            Frame4.Name = "Icon";
            Frame4.BackgroundTransparency = 1;
            Frame4.BorderSizePixel = 0;
            Frame4.Size = UDim2_fromScale_ret;
            Frame4.Parent = Frame3;
            Frame4.Position = UDim2.fromOffset(2, 6);
            Frame4.Size = UDim2.fromOffset(36, 36);

            if typeof(p98) == "table" then
                float(Frame4, p98);
            else
                item(Frame4, p98);
            end;
        end;

        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Copy";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = Frame3;
        Frame4.Position = UDim2.fromOffset(v101, 0);
        Frame4.Size = UDim2.new(1, -v101 - (p99 and 112 or 0), 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 1);
        UIListLayout.Parent = Frame4;
        label(Frame4, "Name", p95, 17, p97, true);
        local v102 = label(Frame4, "Detail", p96, 14, Color3_fromRGB_ret3);
        v102.LayoutOrder = 1;

        if p99 then
            local v103;

            if p100 then
                v103 = Color3_fromRGB_ret5;
            else
                v103 = Color3_fromRGB_ret3;
            end;

            local v104 = key(Frame3, p94 .. "Action", p99, v103, p100);
            v104.Position = UDim2.new(1, -106, 0, 1);
            v104.SelectionOrder = u89 + 10;
        end;

        return v102;
    end;

    local function sale(u105: table) -- Line: 373
        -- upvalues: ItemAtlas (ref), u57 (ref), entry (copy), Color3_fromRGB_ret4 (ref), u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), GameConsole (ref), Color3_fromRGB_ret2 (ref), InventoryChrome (ref), Color3_new_ret (ref), key (ref), label (ref), Color3_fromRGB_ret5 (ref), u66 (ref), u56 (ref), u59 (ref), u62 (ref), u60 (ref), u81 (copy), layout (copy), u53 (copy), FishStoreConfig (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret3 (ref), number (ref)
        local u106 = u105.id == 0;
        local u107;

        if u106 then
            u107 = u105.rate;
        else
            u107 = u105.lb * u105.rate;
        end;

        local v108 = u106 and "Sell all eligible fish?" or "Sell " .. ItemAtlas[u105.id].name .. "?";
        local v109;

        if u106 then
            v109 = string.format("%d", u105.lb):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " lb across " .. #u57.fish .. " species";
        else
            v109 = string.format("%d", u105.lb):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " lb available. Choose how much to sell.";
        end;

        local v110;

        if u106 then
            v110 = nil;
        else
            v110 = u105.id;
        end;

        entry("Sale", v108, v109, Color3_fromRGB_ret4, v110, nil, nil);
        local u111;

        if u106 then
            u111 = nil;
        else
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Weight";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 48);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            local v112 = GameConsole.Box("ImageLabel", Frame3, "Well", Color3_fromRGB_ret2, 0);
            v112.Position = UDim2.fromOffset(50, 0);
            v112.Size = UDim2.new(1, -180, 0, 46);
            u111 = Instance.new("TextBox");
            u111.Name = "Pounds";
            u111.Text = tostring(u105.lb);
            u111.BackgroundTransparency = 1;
            u111.FontFace = InventoryChrome.FONT;
            u111.TextSize = 17;
            u111.TextColor3 = Color3_new_ret;
            u111.SelectionOrder = 12;
            u111.Size = UDim2_fromScale_ret;
            u111.ZIndex = 2;
            u111.Parent = v112;

            local function setWeight(p113: number) -- Line: 399
                -- upvalues: u111 (copy), u105 (copy)
                local v114 = tonumber(u111.Text) or 0;
                local v115 = math.floor(v114) + p113;
                local math_clamp_ret = math.clamp(v115, 1, u105.lb);
                u111.Text = tostring(math_clamp_ret);
            end;

            local v118 = key(Frame3, "Minus", "-", Color3_fromRGB_ret2, function() -- Line: 403
                -- upvalues: u111 (copy), u105 (copy)
                local v116 = tonumber(u111.Text) or 0;
                local v117 = math.floor(v116) + -1;
                local math_clamp_ret = math.clamp(v117, 1, u105.lb);
                u111.Text = tostring(math_clamp_ret);
            end);
            v118.Size = UDim2.fromOffset(44, 46);
            v118.SelectionOrder = 11;
            local v121 = key(Frame3, "Plus", "+", Color3_fromRGB_ret2, function() -- Line: 406
                -- upvalues: u111 (copy), u105 (copy)
                local v119 = tonumber(u111.Text) or 0;
                local v120 = math.floor(v119) + 1;
                local math_clamp_ret = math.clamp(v120, 1, u105.lb);
                u111.Text = tostring(math_clamp_ret);
            end);
            v121.Position = UDim2.new(1, -124, 0, 0);
            v121.Size = UDim2.fromOffset(44, 46);
            v121.SelectionOrder = 13;
            local v122 = key(Frame3, "Max", "Max", Color3_fromRGB_ret2, function() -- Line: 410
                -- upvalues: u111 (copy), u105 (copy)
                u111.Text = tostring(u105.lb);
            end);
            v122.Position = UDim2.new(1, -74, 0, 0);
            v122.Size = UDim2.fromOffset(74, 46);
            v122.SelectionOrder = 14;
        end;

        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Payout";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        local u123 = label(Frame3, "Amount", "", 18, Color3_fromRGB_ret5, true);
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Confirm";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 48);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        local v124 = key(Frame4, "Cancel", "Back", Color3_fromRGB_ret2, function() -- Line: 418
            -- upvalues: u66 (ref), u56 (ref)
            u66(u56);
        end);
        v124.Size = UDim2.new(0.4, -4, 0, 46);
        v124.SelectionOrder = 15;

        local function amount() -- Line: 421
            -- upvalues: u111 (ref), u105 (copy)
            if not u111 then
                return u105.lb;
            end;

            local v125;

            if u111.Text:match("^%d+$") then
                v125 = tonumber(u111.Text);
            else
                v125 = nil;
            end;

            if v125 and (v125 >= 1 and v125 <= u105.lb) then
                return v125;
            end;

            return nil;
        end;

        local u127 = key(Frame4, "Sell", u106 and "Sell all" or "Sell fish", Color3_fromRGB_ret5, function() -- Line: 426
            -- upvalues: u111 (ref), u105 (copy), u106 (copy), u57 (ref), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
            local v126;

            if u111 then
                if u111.Text:match("^%d+$") then
                    v126 = tonumber(u111.Text);
                else
                    v126 = nil;
                end;

                if not (v126 and (v126 >= 1 and v126 <= u105.lb)) then
                    v126 = nil;
                end;
            else
                v126 = u105.lb;
            end;

            if not v126 then
                return;
            end;

            if u106 then
                local quote = u57.quote;

                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "SellAll";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("SellAll", quote, nil);
                end;
            else
                local id = u105.id;

                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "Sell";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("Sell", id, v126);
                end;
            end;
        end);
        u127.Size = UDim2.new(0.6, -4, 0, 46);
        u127.Position = UDim2.new(0.4, 4, 0, 0);
        u127.SelectionOrder = 16;

        local function recalculate() -- Line: 434
            -- upvalues: u111 (ref), u105 (copy), u106 (copy), u107 (copy), u57 (ref), FishStoreConfig (ref), u123 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), u127 (copy), InventoryChrome (ref)
            local v128;

            if u111 then
                if u111.Text:match("^%d+$") then
                    v128 = tonumber(u111.Text);
                else
                    v128 = nil;
                end;

                if not (v128 and (v128 >= 1 and v128 <= u105.lb)) then
                    v128 = nil;
                end;
            else
                v128 = u105.lb;
            end;

            local v129;

            if u106 then
                v129 = u107;
            else
                v129 = (v128 or 0) * u105.rate;
            end;

            local v130;

            if v128 then
                v130 = u57.tokens + v129 <= FishStoreConfig.MAX_TOKENS;
            else
                v130 = v128;
            end;

            local v131;

            if v128 then
                v131 = not v130 and "Spend some Fish Tokens first." or string.format("%s lb for %s Fish Token%s", string.format("%d", v128):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), string.format("%d", v129):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), v129 == 1 and "" or "s");
            else
                v131 = "Choose 1 to " .. string.format("%d", u105.lb):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " whole pounds.";
            end;

            u123.Text = v131;
            local v132;

            if v130 then
                v132 = Color3_fromRGB_ret5;
            else
                v132 = Color3_fromRGB_ret6;
            end;

            u123.TextColor3 = v132;
            u127.Interactable = v130 == true;
            u127.Selectable = v130 == true;
            local v133;

            if v130 then
                v133 = InventoryChrome.ButtonColors.Primary;
            else
                v133 = InventoryChrome.ButtonColors.Disabled;
            end;

            u127.ImageColor3 = v133;
        end;

        if u111 then
            u111:GetPropertyChangedSignal("Text"):Connect(recalculate);
        end;

        recalculate();
        u89 = u89 + 1;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Note";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Size = UDim2_fromScale_ret;
        Frame5.Parent = ScrollingFrame;
        Frame5.LayoutOrder = u89;
        Frame5.Size = UDim2.new(1, -10, 0, 0);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame5, "Text", "This sale pays Fish Tokens. To earn gems instead, sell from your backpack.", 15, Color3_fromRGB_ret3);

        if u106 then
            for _, v in u57.fish do
                u89 = u89 + 1;
                local Frame6 = Instance.new("Frame");
                Frame6.Name = "Divider";
                Frame6.BackgroundTransparency = 1;
                Frame6.BorderSizePixel = 0;
                Frame6.Size = UDim2_fromScale_ret;
                Frame6.Parent = ScrollingFrame;
                Frame6.LayoutOrder = u89;
                Frame6.Size = UDim2.new(1, -10, 0, 2);
                Frame6.AutomaticSize = Enum.AutomaticSize.Y;
                Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
                Frame6.BackgroundTransparency = 0;
                entry("Item" .. v.id, ItemAtlas[v.id].name, string.format("%s lb   /   %s tokens", string.format("%d", v.lb):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), number(v.lb * v.rate)), Color3_new_ret, v.id, nil, nil);
            end;
        end;
    end;

    local function treasures() -- Line: 460
        -- upvalues: u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), Color3_fromRGB_ret2 (ref), label (ref), Color3_fromRGB_ret4 (ref), u57 (ref), FishStoreConfig (ref), number (ref), entry (copy), Color3_new_ret (ref), u59 (ref), u62 (ref), u60 (ref), u81 (copy), layout (copy), u53 (copy), Color3_fromRGB_ret3 (ref)
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Divider";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 2);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Treasure";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame4, "Heading", "Rare catches", 18, Color3_fromRGB_ret4, true);
        local v134 = {};

        for _, v in u57.treasure or {} do
            v134[v.id] = v.count;
        end;

        for _, v in FishStoreConfig.Treasure do
            local v135 = v134[v.id] or 0;
            local string_format_ret = string.format("%s held   /   %s tokens each", string.format("%d", v135):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), number(v.tokens));
            entry("Treasure" .. v.id, v.name, string_format_ret, Color3_new_ret, v.id, v135 > 0 and "Sell 1" or nil, v135 > 0 and function() -- Line: 469
                -- upvalues: v (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                local id = v.id;

                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "SellTreasure";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("SellTreasure", id, nil);
                end;
            end or nil);
        end;

        local v136 = {};

        for _, v in FishStoreConfig.Treasure do
            local v137 = string.format("%.3f", 100 / v.chance):gsub("0+$", ""):gsub("%.$", "");
            local string_format = string.format;
            local name = v.name;
            local v138 = string.format("%d", v.chance):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
            table.insert(v136, string_format("%s 1 in %s (%s%%)", name, v138, v137));
        end;

        local v139 = "Odds per fish landed, any bait: " .. table.concat(v136, ", ") .. ". Both are tradeable.";
        u89 = u89 + 1;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Note";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Size = UDim2_fromScale_ret;
        Frame5.Parent = ScrollingFrame;
        Frame5.LayoutOrder = u89;
        Frame5.Size = UDim2.new(1, -10, 0, 0);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame5, "Text", v139, 15, Color3_fromRGB_ret3);
    end;

    local function sell() -- Line: 479
        -- upvalues: u58 (ref), sale (copy), u57 (ref), entry (copy), Color3_fromRGB_ret4 (ref), label (ref), u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref), Color3_new_ret (ref), u59 (ref), u62 (ref), u60 (ref), u81 (copy), layout (copy), u53 (copy), treasures (copy), u65 (ref), Color3_fromRGB_ret2 (ref), ItemAtlas (ref)
        if u58 then
            sale(u58);

            return;
        end;

        if #u57.fish == 0 then
            entry("Empty", "No fish to sell", "Equip a rod and cast ordinary bait into open water.", Color3_fromRGB_ret4, 2912, nil, nil);
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Note";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 0);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame3, "Text", "Fish in your backpack earn Fish Tokens by weight. Bound fish stay with you.", 15, Color3_fromRGB_ret3);

            if u57.salvage then
                entry("Dredge", "Dredge Bait is on", "Switch it off to catch fish.", Color3_new_ret, nil, "Turn off", function() -- Line: 489
                    -- upvalues: u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                    if not u59 then
                        if u62 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        u59 = "Salvage";
                        u60 = os_clock_ret;
                        ScrollingFrame.Interactable = false;
                        u81.Text = "Working...";
                        u81.TextColor3 = Color3_fromRGB_ret4;
                        u81.Visible = true;
                        layout();
                        u53("Salvage", nil, nil);
                    end;
                end);
            end;

            treasures();

            return;
        end;

        local u140 = 0;
        local u141 = 0;

        for _, v in u57.fish do
            u140 = u140 + v.lb * v.rate;
            u141 = u141 + v.lb;
        end;

        entry("SellAll", string.format("%d", u141):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " lb of fish", string.format("%d", u140):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Fish Tokens in total", Color3_fromRGB_ret4, nil, "Sell all", function() -- Line: 499
            -- upvalues: u58 (ref), u141 (ref), u140 (ref), u65 (ref)
            u58 = {
                id = 0,
                lb = u141,
                rate = u140
            };
            u65(true);
        end);

        for _, v in u57.fish do
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Divider";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 2);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
            Frame3.BackgroundTransparency = 0;
            local string_format_ret = string.format("%s lb   /   %d token%s per lb", string.format("%d", v.lb):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), v.rate, v.rate == 1 and "" or "s");
            entry("Fish" .. v.id, ItemAtlas[v.id].name, string_format_ret, Color3_new_ret, v.id, "Sell", function() -- Line: 506
                -- upvalues: u58 (ref), v (copy), u65 (ref)
                u58 = v;
                u65(true);
            end);
        end;

        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Divider";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 2);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Note";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame4, "Text", "Only tradable fish count here. For gems, sell from your backpack.", 15, Color3_fromRGB_ret3);
        treasures();
    end;

    local function buy(u142, p143) -- Line: 516
        -- upvalues: u57 (ref), FishStoreConfig (ref), entry (copy), Color3_new_ret (ref), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy)
        local price = u142.price;
        local v144 = price - u57.tokens;
        local v145;

        if u142.key == "bait" then
            v145 = u57.bait + FishStoreConfig.PACK > FishStoreConfig.MAX_BAIT;
        else
            v145 = false;
        end;

        local v146 = string.format("%d", price):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " tokens. " .. u142.description;
        local v147;

        if u142.key == "bait" then
            v147 = u142.name .. " x" .. FishStoreConfig.PACK;
        else
            v147 = u142.name;
        end;

        entry(u142.key, v147, v146, Color3_new_ret, p143, v145 and "Full" or (v144 <= 0 and "Buy" or "Need " .. string.format("%d", v144):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse()), not v145 and v144 <= 0 and function() -- Line: 523
            -- upvalues: u142 (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
            local key2 = u142.key;

            if not u59 then
                if u62 then
                    return;
                end;

                local os_clock_ret = os.clock();
                u59 = "Buy";
                u60 = os_clock_ret;
                ScrollingFrame.Interactable = false;
                u81.Text = "Working...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
                u53("Buy", key2, nil);
            end;
        end or nil);
    end;

    local function exchange() -- Line: 526
        -- upvalues: FishStoreConfig (ref), u57 (ref), refresh (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy), entry (copy), label (ref), u89 (ref), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
        local Exchange = FishStoreConfig.Exchange;
        local exchangeLeft = u57.exchangeLeft;
        local exchangeReset = u57.exchangeReset;
        local v148 = Exchange.price - u57.tokens;
        local lunarium = u57.lunarium;
        local v149;

        if exchangeLeft == 0 then
            v149 = "Sold out";
        elseif v148 > 0 then
            v149 = "Need " .. string.format("%d", v148):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
        else
            v149 = lunarium == nil and "Refresh" or "Exchange";
        end;

        local v150;

        if exchangeLeft > 0 and v148 <= 0 then
            if lunarium == nil then
                v150 = refresh;
            else
                v150 = function() -- Line: 536
                    -- upvalues: exchangeReset (copy), exchangeLeft (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                    local v151 = exchangeReset;
                    local v152 = exchangeLeft;

                    if not u59 then
                        if u62 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        u59 = "Exchange";
                        u60 = os_clock_ret;
                        ScrollingFrame.Interactable = false;
                        u81.Text = "Working...";
                        u81.TextColor3 = Color3_fromRGB_ret4;
                        u81.Visible = true;
                        layout();
                        u53("Exchange", v151, v152);
                    end;
                end;
            end;
        else
            v150 = nil;
        end;

        local string_format_ret = string.format("%s Fish Tokens\n%d/%d left this week", string.format("%d", Exchange.price):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), exchangeLeft, Exchange.limit);
        entry("Exchange", string.format("%d", Exchange.amount):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Lunarium", string_format_ret, Color3_fromRGB_ret4, Exchange.itemId, v149, v150);
        local v153 = lunarium == nil and "Checking your balance..." or "You have " .. string.format("%d", lunarium):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Lunarium.";
        local v154 = "Resets " .. os.date("!%a %d %b %H:%M UTC", exchangeReset) .. ". " .. v153;
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Note";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame3, "Text", v154, 15, Color3_fromRGB_ret3);
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Divider";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 2);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame4.BackgroundTransparency = 0;
    end;

    local function medalBuy(u155, p156) -- Line: 545
        -- upvalues: u57 (ref), entry (copy), Color3_new_ret (ref), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy)
        local v157 = u155.medals - (u57.medals or 0);
        local string_format_ret = string.format("%d Reef Medal%s. %s", u155.medals, u155.medals == 1 and "" or "s", u155.description);
        entry(u155.key, u155.name, string_format_ret, Color3_new_ret, p156, v157 <= 0 and "Buy" or "Need " .. string.format("%d", v157):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), v157 <= 0 and function() -- Line: 549
            -- upvalues: u155 (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
            local key2 = u155.key;

            if not u59 then
                if u62 then
                    return;
                end;

                local os_clock_ret = os.clock();
                u59 = "MedalBuy";
                u60 = os_clock_ret;
                ScrollingFrame.Interactable = false;
                u81.Text = "Working...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
                u53("MedalBuy", key2, nil);
            end;
        end or nil);
    end;

    local function store() -- Line: 552
        -- upvalues: u57 (ref), exchange (copy), entry (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret4 (ref), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), u81 (copy), layout (copy), u53 (copy), label (ref), u89 (ref), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref), FishStoreConfig (ref), buy (copy), Color3_fromRGB_ret2 (ref), medalBuy (copy), Color3_new_ret (ref)
        if u57.exchangeAllowed == true then
            exchange();
        end;

        local salvage = u57.salvage;
        local bait = u57.bait;
        local string_format_ret = string.format("%d casts left", bait);
        local v158;

        if salvage then
            v158 = Color3_fromRGB_ret5;
        else
            v158 = Color3_fromRGB_ret4;
        end;

        entry("Dredge", "Dredge Bait   /   " .. (salvage and "On" or "Off"), string_format_ret, v158, nil, salvage and "Turn off" or "Turn on", bait > 0 and function() -- Line: 559
            -- upvalues: u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
            if not u59 then
                if u62 then
                    return;
                end;

                local os_clock_ret = os.clock();
                u59 = "Salvage";
                u60 = os_clock_ret;
                ScrollingFrame.Interactable = false;
                u81.Text = "Working...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
                u53("Salvage", nil, nil);
            end;
        end or nil);
        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Note";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 0);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame3, "Text", "When on, cast with any regular bait selected. Each cast uses one Dredge Bait and saves your regular bait.", 15, Color3_fromRGB_ret3);
        local v159 = {};

        for _, v in FishStoreConfig.MedalShop do
            v159[v.key] = v;
        end;

        local v160 = {};

        for _, v in FishStoreConfig.Shop do
            v160[v.key] = v;

            if v.key == "bait" then
                buy(v, v.itemId);
            end;
        end;

        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Divider";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 2);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        Frame4.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame4.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Floats";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Size = UDim2_fromScale_ret;
        Frame5.Parent = ScrollingFrame;
        Frame5.LayoutOrder = u89;
        Frame5.Size = UDim2.new(1, -10, 0, 0);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame5, "Heading", "Fishing floats", 18, Color3_fromRGB_ret4, true);

        for _, v in FishStoreConfig.Floats do
            local key2 = v.key;
            local v161 = key2 == "classic" and true or u57.owned[key2];

            if v161 or not v160[key2] then
                if v161 or not v159[key2] then
                    local v162 = u57.float == key2;
                    entry(key2, v.name, v161 and (v162 and "On your line" or "Owned") or "Finish first or second in the Cup.", Color3_new_ret, v.colors, v161 and (v162 and "In use" or "Equip") or "Cup prize", v161 and not v162 and function() -- Line: 581
                        -- upvalues: key2 (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                        local v163 = key2;

                        if not u59 then
                            if u62 then
                                return;
                            end;

                            local os_clock_ret = os.clock();
                            u59 = "Float";
                            u60 = os_clock_ret;
                            ScrollingFrame.Interactable = false;
                            u81.Text = "Working...";
                            u81.TextColor3 = Color3_fromRGB_ret4;
                            u81.Visible = true;
                            layout();
                            u53("Float", v163, nil);
                        end;
                    end or nil);
                else
                    medalBuy(v159[key2], v.colors);
                end;
            else
                buy(v160[key2], v.colors);
            end;
        end;

        u89 = u89 + 1;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Divider";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Size = UDim2_fromScale_ret;
        Frame6.Parent = ScrollingFrame;
        Frame6.LayoutOrder = u89;
        Frame6.Size = UDim2.new(1, -10, 0, 2);
        Frame6.AutomaticSize = Enum.AutomaticSize.Y;
        Frame6.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame6.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Lines";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Size = UDim2_fromScale_ret;
        Frame7.Parent = ScrollingFrame;
        Frame7.LayoutOrder = u89;
        Frame7.Size = UDim2.new(1, -10, 0, 0);
        Frame7.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame7, "Heading", "Fishing lines   /   " .. string.format("%d", u57.medals or 0):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Reef Medals", 18, Color3_fromRGB_ret4, true);

        for i, v in FishStoreConfig.Lines do
            local v164 = (u57.line or "plain") == v.key;

            if i == 1 and true or u57.owned[v.key] == true or not v159[v.key] then
                entry("Line" .. v.key, v.name, v164 and "On your line" or "Owned", Color3_new_ret, nil, v164 and "In use" or "Equip", not v164 and function() -- Line: 593
                    -- upvalues: v (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                    local key2 = v.key;

                    if not u59 then
                        if u62 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        u59 = "Line";
                        u60 = os_clock_ret;
                        ScrollingFrame.Interactable = false;
                        u81.Text = "Working...";
                        u81.TextColor3 = Color3_fromRGB_ret4;
                        u81.Visible = true;
                        layout();
                        u53("Line", key2, nil);
                    end;
                end or nil);
            else
                medalBuy(v159[v.key], nil);
            end;
        end;

        u89 = u89 + 1;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Note";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.Size = UDim2_fromScale_ret;
        Frame8.Parent = ScrollingFrame;
        Frame8.LayoutOrder = u89;
        Frame8.Size = UDim2.new(1, -10, 0, 0);
        Frame8.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame8, "Text", "Reef Medals come from Cup podiums and the weekly Reef League.", 15, Color3_fromRGB_ret3);
        u89 = u89 + 1;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Divider";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.Size = UDim2_fromScale_ret;
        Frame9.Parent = ScrollingFrame;
        Frame9.LayoutOrder = u89;
        Frame9.Size = UDim2.new(1, -10, 0, 2);
        Frame9.AutomaticSize = Enum.AutomaticSize.Y;
        Frame9.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame9.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Note";
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.Size = UDim2_fromScale_ret;
        Frame10.Parent = ScrollingFrame;
        Frame10.LayoutOrder = u89;
        Frame10.Size = UDim2.new(1, -10, 0, 0);
        Frame10.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame10, "Text", "Store purchases and rewards stay on your account.", 15, Color3_fromRGB_ret3);
    end;

    local function workshop() -- Line: 601
        -- upvalues: entry (copy), u57 (ref), Color3_fromRGB_ret4 (ref), u66 (ref), FishStoreConfig (ref), u89 (ref), ScrollingFrame (copy), UDim2_fromScale_ret (ref), Color3_fromRGB_ret2 (ref), number (ref), Color3_fromRGB_ret5 (ref), Color3_new_ret (ref), u59 (ref), u62 (ref), u60 (ref), u81 (copy), layout (copy), u53 (copy), label (ref)
        entry("Parts", string.format("%d", u57.parts):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Reel Parts", "Win a Dredge Bait fight for 1 part. Perfect reels earn 2.", Color3_fromRGB_ret4, nil, "Get bait", function() -- Line: 603
            -- upvalues: u66 (ref)
            u66(2);
        end);

        for i, v in FishStoreConfig.Upgrades do
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Divider";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 2);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
            Frame3.BackgroundTransparency = 0;
            local v165 = i <= u57.tier;
            local v166 = u57.tier == i - 1;
            local v167;

            if u57.parts >= v.parts then
                if u57.tokens >= v.price then
                    v167 = v166;
                else
                    v167 = false;
                end;
            else
                v167 = false;
            end;

            local description = v.description;

            if not v165 then
                description = (description .. string.format(" %d parts + %s tokens.", v.parts, number(v.price))) .. string.format("\nOne-time bonus of %d Lunarium.", v.lunarium);

                if not v166 then
                    description = description .. " Build " .. FishStoreConfig.Upgrades[i - 1].name .. " first.";
                end;
            end;

            local v168;

            if v166 then
                v168 = Color3_fromRGB_ret5;
            else
                v168 = Color3_new_ret;
            end;

            entry("Tier" .. i, v.name, description, v168, v.itemId, u57.tier == i and "In use" or (v165 and "Built" or (v166 and "Build" or "Locked")), v167 and function() -- Line: 617
                -- upvalues: i (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                local v169 = i;

                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "Craft";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("Craft", v169, nil);
                end;
            end or nil);
        end;

        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Divider";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 2);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Rods";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame4, "Heading", "Rod fittings", 18, Color3_fromRGB_ret4, true);

        for _, v in FishStoreConfig.Rods do
            local v170 = u57.rod == v.key;
            local v171 = v.key == "base" and true or u57.owned[v.key];
            local v172;

            if v.key == "rod" then
                v172 = (v171 and "" or "Win the Cup. ") .. "Fit to any rod for a golden line and 10% shorter bite waits.";
            else
                v172 = v.description;
            end;

            entry(v.key, v.name, v172, Color3_new_ret, v.key == "rod" and "zzz_y_rod_crown.png" or v.itemId, v170 and "In use" or (v171 and "Equip" or "Cup prize"), v171 and not v170 and function() -- Line: 629
                -- upvalues: v (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                local key2 = v.key;

                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "Rod";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("Rod", key2, nil);
                end;
            end or nil);
        end;
    end;

    local function clockText(p173: any, p174: number) -- Line: 633
        if p174 < p173.endAt then
            local math_ceil_ret = math.ceil(p173.endAt - p174);
            local math_max_ret = math.max(0, math_ceil_ret);
            local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

            if math_max_ret >= 3600 then
                string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
            end;

            return "Ends in " .. string_format_ret;
        end;

        if p174 < p173.finalAt then
            local math_ceil_ret = math.ceil(p173.finalAt - p174);
            local math_max_ret = math.max(0, math_ceil_ret);
            local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

            if math_max_ret >= 3600 then
                string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
            end;

            return "Results in " .. string_format_ret;
        end;

        local math_ceil_ret = math.ceil(p173.nextAt - p174);
        local math_max_ret = math.max(0, math_ceil_ret);
        local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

        if math_max_ret >= 3600 then
            string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
        end;

        return "Next round in " .. string_format_ret;
    end;

    local function cupView() -- Line: 639
        -- upvalues: u57 (ref), u63 (ref), entry (copy), Color3_fromRGB_ret4 (ref), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), u81 (copy), layout (copy), u53 (copy), Color3_fromRGB_ret5 (ref), label (ref), u89 (ref), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret6 (ref), FishingCupRules (ref), FishStoreConfig (ref), number (ref), Color3_fromRGB_ret2 (ref), u5 (ref), Color3_new_ret (ref)
        local cup = u57.cup;
        local v175 = cup.now < cup.endAt;
        local v176;

        if v175 then
            v176 = not cup.joined;
        else
            v176 = v175;
        end;

        local now = cup.now;
        local v177;

        if now < cup.endAt then
            local math_ceil_ret = math.ceil(cup.endAt - now);
            local math_max_ret = math.max(0, math_ceil_ret);
            local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

            if math_max_ret >= 3600 then
                string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
            end;

            v177 = "Ends in " .. string_format_ret;
        elseif now < cup.finalAt then
            local math_ceil_ret = math.ceil(cup.finalAt - now);
            local math_max_ret = math.max(0, math_ceil_ret);
            local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

            if math_max_ret >= 3600 then
                string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
            end;

            v177 = "Results in " .. string_format_ret;
        else
            local math_ceil_ret = math.ceil(cup.nextAt - now);
            local math_max_ret = math.max(0, math_ceil_ret);
            local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

            if math_max_ret >= 3600 then
                string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
            end;

            v177 = "Next round in " .. string_format_ret;
        end;

        u63 = entry("Round", "Fishing Tournament", v177, Color3_fromRGB_ret4, "zzz_y_rod_crown.png", v176 and "Join" or (v175 and "Joined" or nil), v176 and function() -- Line: 645
            -- upvalues: u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
            if not u59 then
                if u62 then
                    return;
                end;

                local os_clock_ret = os.clock();
                u59 = "Join";
                u60 = os_clock_ret;
                ScrollingFrame.Interactable = false;
                u81.Text = "Working...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
                u53("Join", nil, nil);
            end;
        end or nil);

        if cup.joined then
            local string_format_ret = string.format("You   /   %s pts   /   %d fish   /   %d lb best", string.format("%d", cup.score):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), cup.catches, cup.best);
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Note";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 0);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame3, "Text", string_format_ret, 15, Color3_fromRGB_ret5 or Color3_fromRGB_ret3);
        end;

        if v175 and u57.salvage then
            entry("SwitchBait", "Dredge Bait is on", "Only fish score points.", Color3_fromRGB_ret6, nil, "Turn off", function() -- Line: 651
                -- upvalues: u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                if not u59 then
                    if u62 then
                        return;
                    end;

                    local os_clock_ret = os.clock();
                    u59 = "Salvage";
                    u60 = os_clock_ret;
                    ScrollingFrame.Interactable = false;
                    u81.Text = "Working...";
                    u81.TextColor3 = Color3_fromRGB_ret4;
                    u81.Visible = true;
                    layout();
                    u53("Salvage", nil, nil);
                end;
            end);
        end;

        local function allowance() -- Line: 653
            -- upvalues: cup (copy), FishingCupRules (ref), entry (ref), Color3_fromRGB_ret5 (ref), FishStoreConfig (ref), label (ref), u89 (ref), ScrollingFrame (ref), UDim2_fromScale_ret (ref), Color3_fromRGB_ret3 (ref)
            entry("CupLimit", string.format("%d/%d Lunarium left today", cup.lunariumLeft, FishingCupRules.DAILY_LUNARIUM), "Resets " .. os.date("!%a %d %b %H:%M UTC", cup.lunariumReset) .. ".", Color3_fromRGB_ret5, FishStoreConfig.Exchange.itemId, nil, nil);
            u89 = u89 + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.Name = "Note";
            Frame3.BackgroundTransparency = 1;
            Frame3.BorderSizePixel = 0;
            Frame3.Size = UDim2_fromScale_ret;
            Frame3.Parent = ScrollingFrame;
            Frame3.LayoutOrder = u89;
            Frame3.Size = UDim2.new(1, -10, 0, 0);
            Frame3.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame3, "Text", "Only Cup Lunarium counts toward this limit. You still get gems and other prizes.", 15, Color3_fromRGB_ret3);
        end;

        local v178 = false;

        for _, v in cup.claims do
            if not v.claimed then
                v178 = true;
                local string_format_ret = string.format("#%d   /   %s gems", v.rank, number(FishingCupRules.GEMS[v.rank]));
                local math_min_ret = math.min(FishingCupRules.LUNARIUM[v.rank], cup.lunariumLeft);
                local string_format = string.format;
                local math_ceil_ret = math.ceil(v.expiresAt - cup.now);
                local math_max_ret = math.max(0, math_ceil_ret);
                local string_format_ret2 = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

                if math_max_ret >= 3600 then
                    string_format_ret2 = string.format("%d:%s", math_max_ret // 3600, string_format_ret2);
                end;

                local v179 = string_format("%d Lunarium now\nClaim within %s", math_min_ret, string_format_ret2);
                entry("Claim" .. v.round, string_format_ret, v179, Color3_fromRGB_ret5, nil, "Claim", function() -- Line: 666
                    -- upvalues: v (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                    local round = v.round;

                    if not u59 then
                        if u62 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        u59 = "Claim";
                        u60 = os_clock_ret;
                        ScrollingFrame.Interactable = false;
                        u81.Text = "Working...";
                        u81.TextColor3 = Color3_fromRGB_ret4;
                        u81.Visible = true;
                        layout();
                        u53("Claim", round, nil);
                    end;
                end);
            end;
        end;

        if v178 then
            allowance();
        end;

        u89 = u89 + 1;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Divider";
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Size = UDim2_fromScale_ret;
        Frame3.Parent = ScrollingFrame;
        Frame3.LayoutOrder = u89;
        Frame3.Size = UDim2.new(1, -10, 0, 2);
        Frame3.AutomaticSize = Enum.AutomaticSize.Y;
        Frame3.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame3.BackgroundTransparency = 0;
        local v180 = cup.localOnly and "Local top three" or "Global top three";
        local v181 = cup.final and "Final" or (v175 and "Live" or "Settling");
        u89 = u89 + 1;
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Podium";
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.Size = UDim2_fromScale_ret;
        Frame4.Parent = ScrollingFrame;
        Frame4.LayoutOrder = u89;
        Frame4.Size = UDim2.new(1, -10, 0, 0);
        Frame4.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame4, "Heading", v180 .. "   /   " .. v181, 18, Color3_fromRGB_ret4, true);

        if cup.unavailable then
            u89 = u89 + 1;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Note";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Size = UDim2_fromScale_ret;
            Frame5.Parent = ScrollingFrame;
            Frame5.LayoutOrder = u89;
            Frame5.Size = UDim2.new(1, -10, 0, 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame5, "Text", "Rankings are delayed. Checking again shortly.", 15, Color3_fromRGB_ret6 or Color3_fromRGB_ret3);
        elseif cup.loading then
            u89 = u89 + 1;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Note";
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Size = UDim2_fromScale_ret;
            Frame5.Parent = ScrollingFrame;
            Frame5.LayoutOrder = u89;
            Frame5.Size = UDim2.new(1, -10, 0, 0);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame5, "Text", "Updating results...", 15, Color3_fromRGB_ret3);
        end;

        for i, v in u5 do
            local v182 = cup.rows[i];
            u89 = u89 + 1;
            local Frame5 = Instance.new("Frame");
            Frame5.Name = "Place" .. i;
            Frame5.BackgroundTransparency = 1;
            Frame5.BorderSizePixel = 0;
            Frame5.Size = UDim2_fromScale_ret;
            Frame5.Parent = ScrollingFrame;
            Frame5.LayoutOrder = u89;
            Frame5.Size = UDim2.new(1, -10, 0, v182 and 47 or 28);
            Frame5.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame5, "Rank", "#" .. i, 18, v, true).Size = UDim2.fromOffset(38, 24);
            local v183;

            if v182 then
                v183 = v182.name;
            else
                v183 = (cup.loading or cup.unavailable) and "..." or "No catch";
            end;

            local v184;

            if v182 then
                v184 = Color3_new_ret;
            else
                v184 = Color3_fromRGB_ret3;
            end;

            local v185 = label(Frame5, "Angler", v183, 17, v184, true);
            v185.Position = UDim2.fromOffset(40, 0);
            v185.Size = UDim2.new(1, -140, 0, 24);
            v185.AutomaticSize = Enum.AutomaticSize.None;
            v185.TextSize = 17;
            v185.TextScaled = true;
            local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
            UITextSizeConstraint3.MaxTextSize = 17;
            UITextSizeConstraint3.Parent = v185;

            if v182 then
                local v186 = label(Frame5, "Score", string.format("%d", v182.score):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " pts", 17, v, true);
                v186.Position = UDim2.new(1, -98, 0, 0);
                v186.Size = UDim2.fromOffset(98, 24);
                v186.TextXAlignment = Enum.TextXAlignment.Right;
                v186.AutomaticSize = Enum.AutomaticSize.None;
                v186.TextSize = 17;
                v186.TextScaled = true;
                local UITextSizeConstraint4 = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint4.MaxTextSize = 17;
                UITextSizeConstraint4.Parent = v186;
                local v187 = label(Frame5, "Stats", string.format("%d fish   /   %d lb best", v182.catches, v182.best), 14, Color3_fromRGB_ret3);
                v187.Position = UDim2.fromOffset(40, 24);
                v187.Size = UDim2.new(1, -40, 0, 20);
            end;
        end;

        u89 = u89 + 1;
        local Frame5 = Instance.new("Frame");
        Frame5.Name = "Divider";
        Frame5.BackgroundTransparency = 1;
        Frame5.BorderSizePixel = 0;
        Frame5.Size = UDim2_fromScale_ret;
        Frame5.Parent = ScrollingFrame;
        Frame5.LayoutOrder = u89;
        Frame5.Size = UDim2.new(1, -10, 0, 2);
        Frame5.AutomaticSize = Enum.AutomaticSize.Y;
        Frame5.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame5.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame6 = Instance.new("Frame");
        Frame6.Name = "Prizes";
        Frame6.BackgroundTransparency = 1;
        Frame6.BorderSizePixel = 0;
        Frame6.Size = UDim2_fromScale_ret;
        Frame6.Parent = ScrollingFrame;
        Frame6.LayoutOrder = u89;
        Frame6.Size = UDim2.new(1, -10, 0, 0);
        Frame6.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame6, "Heading", "Prizes   /   " .. string.format("%d", u57.medals):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse() .. " Reef Medals owned", 17, Color3_fromRGB_ret4, true);

        local function reward(p188: number) -- Line: 701
            -- upvalues: FishingCupRules (ref)
            return string.format("#%d   %s gems + %d Lunarium", p188, string.format("%d", FishingCupRules.GEMS[p188]):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), FishingCupRules.LUNARIUM[p188]);
        end;

        entry("Champion", string.format("#%d   %s gems + %d Lunarium", 1, string.format("%d", FishingCupRules.GEMS[1]):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), FishingCupRules.LUNARIUM[1]), "Crown Rod + Crown Float", Color3_fromRGB_ret4, "zzz_y_rod_crown.png", nil, nil);
        local v189 = string.format("#%d   %s gems + %d Lunarium", 2, string.format("%d", FishingCupRules.GEMS[2]):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), FishingCupRules.LUNARIUM[2]) .. " + Crown Float";
        local v190 = u5[2];
        u89 = u89 + 1;
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "Note";
        Frame7.BackgroundTransparency = 1;
        Frame7.BorderSizePixel = 0;
        Frame7.Size = UDim2_fromScale_ret;
        Frame7.Parent = ScrollingFrame;
        Frame7.LayoutOrder = u89;
        Frame7.Size = UDim2.new(1, -10, 0, 0);
        Frame7.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame7, "Text", v189, 15, v190 or Color3_fromRGB_ret3);
        local string_format_ret = string.format("#%d   %s gems + %d Lunarium", 3, string.format("%d", FishingCupRules.GEMS[3]):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), FishingCupRules.LUNARIUM[3]);
        local v191 = u5[3];
        u89 = u89 + 1;
        local Frame8 = Instance.new("Frame");
        Frame8.Name = "Note";
        Frame8.BackgroundTransparency = 1;
        Frame8.BorderSizePixel = 0;
        Frame8.Size = UDim2_fromScale_ret;
        Frame8.Parent = ScrollingFrame;
        Frame8.LayoutOrder = u89;
        Frame8.Size = UDim2.new(1, -10, 0, 0);
        Frame8.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame8, "Text", string_format_ret, 15, v191 or Color3_fromRGB_ret3);
        u89 = u89 + 1;
        local Frame9 = Instance.new("Frame");
        Frame9.Name = "Note";
        Frame9.BackgroundTransparency = 1;
        Frame9.BorderSizePixel = 0;
        Frame9.Size = UDim2_fromScale_ret;
        Frame9.Parent = ScrollingFrame;
        Frame9.LayoutOrder = u89;
        Frame9.Size = UDim2.new(1, -10, 0, 0);
        Frame9.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame9, "Text", "Every podium finish earns a Reef Medal, spent in Store. First place also unlocks the Reef Champion title.", 15, Color3_fromRGB_ret3);
        u89 = u89 + 1;
        local Frame10 = Instance.new("Frame");
        Frame10.Name = "Note";
        Frame10.BackgroundTransparency = 1;
        Frame10.BorderSizePixel = 0;
        Frame10.Size = UDim2_fromScale_ret;
        Frame10.Parent = ScrollingFrame;
        Frame10.LayoutOrder = u89;
        Frame10.Size = UDim2.new(1, -10, 0, 0);
        Frame10.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame10, "Text", "Claim here within 24 hours of the final results.", 15, Color3_fromRGB_ret3);

        if not v178 then
            allowance();
        end;

        local league = u57.league;

        if league then
            u89 = u89 + 1;
            local Frame11 = Instance.new("Frame");
            Frame11.Name = "Divider";
            Frame11.BackgroundTransparency = 1;
            Frame11.BorderSizePixel = 0;
            Frame11.Size = UDim2_fromScale_ret;
            Frame11.Parent = ScrollingFrame;
            Frame11.LayoutOrder = u89;
            Frame11.Size = UDim2.new(1, -10, 0, 2);
            Frame11.AutomaticSize = Enum.AutomaticSize.Y;
            Frame11.BackgroundColor3 = Color3_fromRGB_ret2;
            Frame11.BackgroundTransparency = 0;
            u89 = u89 + 1;
            local Frame12 = Instance.new("Frame");
            Frame12.Name = "League";
            Frame12.BackgroundTransparency = 1;
            Frame12.BorderSizePixel = 0;
            Frame12.Size = UDim2_fromScale_ret;
            Frame12.Parent = ScrollingFrame;
            Frame12.LayoutOrder = u89;
            Frame12.Size = UDim2.new(1, -10, 0, 0);
            Frame12.AutomaticSize = Enum.AutomaticSize.Y;
            local v192 = league.endsAt - os.time();
            local math_max_ret = math.max(0, v192);
            local math_ceil_ret = math.ceil(math_max_ret);
            local math_max_ret2 = math.max(0, math_ceil_ret);
            local string_format_ret2 = string.format("%02d:%02d", math_max_ret2 // 60 % 60, math_max_ret2 % 60);

            if math_max_ret2 >= 3600 then
                string_format_ret2 = string.format("%d:%s", math_max_ret2 // 3600, string_format_ret2);
            end;

            label(Frame12, "Heading", "Reef League   /   ends in " .. string_format_ret2, 18, Color3_fromRGB_ret4, true);
            local string_format_ret3 = string.format("You   /   %s pts   /   %d lb best%s", string.format("%d", league.points):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), league.best, not league.rank and "" or "   /   #" .. league.rank);
            u89 = u89 + 1;
            local Frame13 = Instance.new("Frame");
            Frame13.Name = "Note";
            Frame13.BackgroundTransparency = 1;
            Frame13.BorderSizePixel = 0;
            Frame13.Size = UDim2_fromScale_ret;
            Frame13.Parent = ScrollingFrame;
            Frame13.LayoutOrder = u89;
            Frame13.Size = UDim2.new(1, -10, 0, 0);
            Frame13.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame13, "Text", string_format_ret3, 15, Color3_fromRGB_ret5 or Color3_fromRGB_ret3);
            local claim = league.claim;

            if claim then
                local string_format_ret4 = string.format("Last week #%d   /   %s gems", claim.rank, number(claim.gems));
                local v193 = claim.medals <= 0 and "" or string.format("+ %d Reef Medal%s\n", claim.medals, claim.medals == 1 and "" or "s");
                local v194 = claim.expiresAt - os.time();
                local math_ceil_ret2 = math.ceil(v194);
                local math_max_ret3 = math.max(0, math_ceil_ret2);
                local string_format_ret5 = string.format("%02d:%02d", math_max_ret3 // 60 % 60, math_max_ret3 % 60);

                if math_max_ret3 >= 3600 then
                    string_format_ret5 = string.format("%d:%s", math_max_ret3 // 3600, string_format_ret5);
                end;

                entry("LeagueClaim", string_format_ret4, v193 .. "Claim within " .. string_format_ret5, Color3_fromRGB_ret5, nil, "Claim", function() -- Line: 723
                    -- upvalues: claim (copy), u59 (ref), u62 (ref), u60 (ref), ScrollingFrame (ref), Color3_fromRGB_ret4 (ref), u81 (ref), layout (ref), u53 (ref)
                    local week = claim.week;

                    if not u59 then
                        if u62 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        u59 = "LeagueClaim";
                        u60 = os_clock_ret;
                        ScrollingFrame.Interactable = false;
                        u81.Text = "Working...";
                        u81.TextColor3 = Color3_fromRGB_ret4;
                        u81.Visible = true;
                        layout();
                        u53("LeagueClaim", week, nil);
                    end;
                end);
            end;

            if league.unavailable then
                u89 = u89 + 1;
                local Frame14 = Instance.new("Frame");
                Frame14.Name = "Note";
                Frame14.BackgroundTransparency = 1;
                Frame14.BorderSizePixel = 0;
                Frame14.Size = UDim2_fromScale_ret;
                Frame14.Parent = ScrollingFrame;
                Frame14.LayoutOrder = u89;
                Frame14.Size = UDim2.new(1, -10, 0, 0);
                Frame14.AutomaticSize = Enum.AutomaticSize.Y;
                label(Frame14, "Text", "League standings are delayed. Checking again shortly.", 15, Color3_fromRGB_ret6 or Color3_fromRGB_ret3);
            elseif league.loading then
                u89 = u89 + 1;
                local Frame14 = Instance.new("Frame");
                Frame14.Name = "Note";
                Frame14.BackgroundTransparency = 1;
                Frame14.BorderSizePixel = 0;
                Frame14.Size = UDim2_fromScale_ret;
                Frame14.Parent = ScrollingFrame;
                Frame14.LayoutOrder = u89;
                Frame14.Size = UDim2.new(1, -10, 0, 0);
                Frame14.AutomaticSize = Enum.AutomaticSize.Y;
                label(Frame14, "Text", "Updating league standings...", 15, Color3_fromRGB_ret3);
            elseif #league.rows == 0 then
                u89 = u89 + 1;
                local Frame14 = Instance.new("Frame");
                Frame14.Name = "Note";
                Frame14.BackgroundTransparency = 1;
                Frame14.BorderSizePixel = 0;
                Frame14.Size = UDim2_fromScale_ret;
                Frame14.Parent = ScrollingFrame;
                Frame14.LayoutOrder = u89;
                Frame14.Size = UDim2.new(1, -10, 0, 0);
                Frame14.AutomaticSize = Enum.AutomaticSize.Y;
                label(Frame14, "Text", "No league points yet this week.", 15, Color3_fromRGB_ret3);
            end;

            for i, v in league.rows do
                local v195 = u5[i] or Color3_new_ret;
                u89 = u89 + 1;
                local Frame14 = Instance.new("Frame");
                Frame14.Name = "League" .. i;
                Frame14.BackgroundTransparency = 1;
                Frame14.BorderSizePixel = 0;
                Frame14.Size = UDim2_fromScale_ret;
                Frame14.Parent = ScrollingFrame;
                Frame14.LayoutOrder = u89;
                Frame14.Size = UDim2.new(1, -10, 0, 28);
                Frame14.AutomaticSize = Enum.AutomaticSize.Y;
                label(Frame14, "Rank", "#" .. i, 16, v195, true).Size = UDim2.fromOffset(38, 24);
                local v196 = label(Frame14, "Angler", v.name, 16, Color3_new_ret, true);
                v196.Position = UDim2.fromOffset(40, 0);
                v196.Size = UDim2.new(1, -170, 0, 24);
                v196.AutomaticSize = Enum.AutomaticSize.None;
                v196.TextSize = 16;
                v196.TextScaled = true;
                local UITextSizeConstraint3 = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint3.MaxTextSize = 16;
                UITextSizeConstraint3.Parent = v196;
                local v197 = label(Frame14, "Score", string.format("%s pts  %d lb", string.format("%d", v.points):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse(), v.best), 15, v195, true);
                v197.Position = UDim2.new(1, -128, 0, 0);
                v197.Size = UDim2.fromOffset(128, 24);
                v197.TextXAlignment = Enum.TextXAlignment.Right;
                v197.AutomaticSize = Enum.AutomaticSize.None;
                v197.TextSize = 15;
                v197.TextScaled = true;
                local UITextSizeConstraint4 = Instance.new("UITextSizeConstraint");
                UITextSizeConstraint4.MaxTextSize = 15;
                UITextSizeConstraint4.Parent = v197;
            end;

            local v198 = {};

            for _, v in FishStoreConfig.League.prizes do
                local v199;

                if v.from == v.to then
                    v199 = "#" .. v.from;
                else
                    v199 = string.format("#%d-%d", v.from, v.to);
                end;

                local v200 = string.format("%d", v.gems):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();
                table.insert(v198, v199 .. " " .. v200 .. " gems" .. (v.medals <= 0 and "" or " + " .. v.medals .. " medal" .. (v.medals == 1 and "" or "s")));
            end;

            local v201 = "Every Cup point counts toward the week, which ends Monday 00:00 UTC. Ties go to the heaviest fish. Top " .. FishStoreConfig.League.size .. ": " .. table.concat(v198, ", ") .. ". Claim within 7 days.";
            u89 = u89 + 1;
            local Frame14 = Instance.new("Frame");
            Frame14.Name = "Note";
            Frame14.BackgroundTransparency = 1;
            Frame14.BorderSizePixel = 0;
            Frame14.Size = UDim2_fromScale_ret;
            Frame14.Parent = ScrollingFrame;
            Frame14.LayoutOrder = u89;
            Frame14.Size = UDim2.new(1, -10, 0, 0);
            Frame14.AutomaticSize = Enum.AutomaticSize.Y;
            label(Frame14, "Text", v201, 15, Color3_fromRGB_ret3);
        end;

        u89 = u89 + 1;
        local Frame11 = Instance.new("Frame");
        Frame11.Name = "Divider";
        Frame11.BackgroundTransparency = 1;
        Frame11.BorderSizePixel = 0;
        Frame11.Size = UDim2_fromScale_ret;
        Frame11.Parent = ScrollingFrame;
        Frame11.LayoutOrder = u89;
        Frame11.Size = UDim2.new(1, -10, 0, 2);
        Frame11.AutomaticSize = Enum.AutomaticSize.Y;
        Frame11.BackgroundColor3 = Color3_fromRGB_ret2;
        Frame11.BackgroundTransparency = 0;
        u89 = u89 + 1;
        local Frame12 = Instance.new("Frame");
        Frame12.Name = "Scoring";
        Frame12.BackgroundTransparency = 1;
        Frame12.BorderSizePixel = 0;
        Frame12.Size = UDim2_fromScale_ret;
        Frame12.Parent = ScrollingFrame;
        Frame12.LayoutOrder = u89;
        Frame12.Size = UDim2.new(1, -10, 0, 0);
        Frame12.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame12, "Heading", "How to score", 17, Color3_fromRGB_ret4, true);
        u89 = u89 + 1;
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "Note";
        Frame13.BackgroundTransparency = 1;
        Frame13.BorderSizePixel = 0;
        Frame13.Size = UDim2_fromScale_ret;
        Frame13.Parent = ScrollingFrame;
        Frame13.LayoutOrder = u89;
        Frame13.Size = UDim2.new(1, -10, 0, 0);
        Frame13.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame13, "Text", "Join during the first 20 minutes of any even UTC hour. Land fish for 10 points each plus up to 50 for size within the species. Rare fish and perfect reels each add 10.", 15, Color3_fromRGB_ret3);
        u89 = u89 + 1;
        local Frame14 = Instance.new("Frame");
        Frame14.Name = "Note";
        Frame14.BackgroundTransparency = 1;
        Frame14.BorderSizePixel = 0;
        Frame14.Size = UDim2_fromScale_ret;
        Frame14.Parent = ScrollingFrame;
        Frame14.LayoutOrder = u89;
        Frame14.Size = UDim2.new(1, -10, 0, 0);
        Frame14.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame14, "Text", "Only the first fish on each line counts. Ties favor the heaviest fish, then the most catches. Results settle 2 minutes after fishing ends.", 15, Color3_fromRGB_ret3);
        local TakePart = FishStoreConfig.TakePart;
        local string_format_ret2 = string.format("Score %d points in a round from Fishing level %d for %d gems, up to %d rounds a UTC day.", TakePart.score, TakePart.level, TakePart.gems, TakePart.perDay);
        u89 = u89 + 1;
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "Note";
        Frame15.BackgroundTransparency = 1;
        Frame15.BorderSizePixel = 0;
        Frame15.Size = UDim2_fromScale_ret;
        Frame15.Parent = ScrollingFrame;
        Frame15.LayoutOrder = u89;
        Frame15.Size = UDim2.new(1, -10, 0, 0);
        Frame15.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame15, "Text", string_format_ret2, 15, Color3_fromRGB_ret5 or Color3_fromRGB_ret3);
        local string_format_ret3 = string.format("PERFECT reels pay a bonus of %d%% of the fish\'s gem value, Cup or not.", (math.round(FishStoreConfig.PERFECT_BONUS * 100)));
        u89 = u89 + 1;
        local Frame16 = Instance.new("Frame");
        Frame16.Name = "Note";
        Frame16.BackgroundTransparency = 1;
        Frame16.BorderSizePixel = 0;
        Frame16.Size = UDim2_fromScale_ret;
        Frame16.Parent = ScrollingFrame;
        Frame16.LayoutOrder = u89;
        Frame16.Size = UDim2.new(1, -10, 0, 0);
        Frame16.AutomaticSize = Enum.AutomaticSize.Y;
        label(Frame16, "Text", string_format_ret3, 15, Color3_fromRGB_ret5 or Color3_fromRGB_ret3);
    end;

    u65 = function(u202: boolean?) -- Line: 767
        -- upvalues: ScrollingFrame (copy), GuiService (ref), u63 (ref), layout (copy), u89 (ref), u76 (copy), u55 (copy), u56 (ref), InventoryChrome (ref), u74 (copy), u57 (ref), u59 (ref), entry (copy), Color3_new_ret (ref), refresh (copy), sell (copy), store (copy), workshop (copy), cupView (copy), u62 (ref), UserInputService (ref)
        local u203;

        if u202 then
            u203 = Vector2.zero;
        else
            u203 = ScrollingFrame.CanvasPosition;
        end;

        local SelectedObject = GuiService.SelectedObject;
        local u204 = (u202 or not (SelectedObject and SelectedObject:IsDescendantOf(ScrollingFrame))) and "" or SelectedObject.Name;
        u63 = nil;
        layout();
        ScrollingFrame:ClearAllChildren();
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Padding = UDim.new(0, 9);
        UIListLayout.Parent = ScrollingFrame;
        u89 = 0;

        for i, v in u76 do
            v.Visible = not u55 or u56 ~= 4;
            local v205;

            if i == u56 then
                v205 = InventoryChrome.ButtonColors.Primary;
            else
                v205 = InventoryChrome.ButtonColors.Secondary;
            end;

            v.ImageColor3 = v205;
        end;

        u74.Text = not u57 and "..." or string.format("%d", u57.tokens):reverse():gsub("(%d%d%d)", "%1,"):gsub(",$", ""):reverse();

        if u57 then
            if u56 == 1 then
                sell();
            elseif u56 == 2 then
                store();
            elseif u56 == 3 then
                workshop();
            else
                cupView();
            end;
        elseif not u59 then
            entry("Retry", "Fish Store", "Refresh to check your balance.", Color3_new_ret, nil, "Refresh", refresh);
        end;

        task.defer(function() -- Line: 789
            -- upvalues: u62 (ref), ScrollingFrame (ref), u203 (copy), UserInputService (ref), u55 (ref), u56 (ref), u204 (copy), GuiService (ref), u202 (copy), u76 (ref)
            if u62 then
                return;
            end;

            ScrollingFrame.CanvasPosition = u203;

            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and (not u55 or u56 ~= 4) then
                local v206 = ScrollingFrame:FindFirstChild(u204, true);

                if v206 and (v206:IsA("GuiObject") and v206.Selectable) then
                    GuiService.SelectedObject = v206;

                    return;
                end;

                if u202 or not GuiService.SelectedObject then
                    GuiService.SelectedObject = u76[u56];
                end;
            end;
        end);
    end;

    local function u208(p207: number) -- Line: 803
        -- upvalues: u59 (ref), u56 (ref), u58 (ref), u57 (ref), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u65 (ref), u61 (ref), u62 (ref), u60 (ref), ScrollingFrame (copy), u53 (copy)
        if u59 and u59 ~= "Get" then
            return;
        end;

        u56 = p207;
        u58 = nil;

        if u57 then
            u81.Text = "";
            u81.TextColor3 = Color3_fromRGB_ret4;
            u81.Visible = false;
            layout();
        end;

        u65(true);

        if u57 and (u56 == 4 and (os.clock() - u61 >= 1 and not u59)) then
            if u62 then
                return;
            end;

            local os_clock_ret = os.clock();
            u59 = "Get";
            u60 = os_clock_ret;

            if not u57 then
                ScrollingFrame.Interactable = false;
                u81.Text = "Loading...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
            end;

            u53("Get", nil, nil);
        end;
    end;

    u64 = UserInputService.InputBegan:Connect(function(p209, p210) -- Line: 810
        -- upvalues: u62 (ref), UserInputService (ref), u55 (copy), u58 (ref), u208 (ref), u56 (ref), u64 (ref), Frame2 (copy), u68 (ref), u54 (copy), u76 (copy)
        if u62 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        local KeyCode = p209.KeyCode;

        if KeyCode ~= Enum.KeyCode.Escape and KeyCode ~= Enum.KeyCode.ButtonB then
            if u55 and u56 == 4 then
                return;
            end;

            if KeyCode == Enum.KeyCode.ButtonL1 or KeyCode == Enum.KeyCode.Q and not p210 then
                u208((u56 - 2) % #u76 + 1);

                return;
            end;

            if KeyCode == Enum.KeyCode.ButtonR1 or KeyCode == Enum.KeyCode.E and not p210 then
                u208(u56 % #u76 + 1);
            end;

            return;
        end;

        if u55 then
            return;
        end;

        if u58 then
            u208(u56);

            return;
        end;

        if u62 then
            return;
        end;

        u62 = true;
        u64:Disconnect();

        if u55 then
            Frame2:Destroy();
        end;

        u68();
        u54(true);
    end);

    local function update(p211) -- Line: 825
        -- upvalues: u62 (ref), u59 (ref), ScrollingFrame (copy), u61 (ref), u57 (ref), GameConsole (ref), u73 (copy), GameAudio (ref), u81 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref), layout (copy), u58 (ref), u65 (ref)
        if u62 then
            return;
        end;

        local v212 = u59;
        u59 = nil;
        ScrollingFrame.Interactable = true;
        u61 = os.clock();
        local v213 = typeof(p211.tokens) == "number";

        if u57 and (v213 and p211.tokens ~= u57.tokens) then
            GameConsole.Pop(u73, 1.2);
        end;

        local v214;

        if v213 then
            v214 = p211;
        else
            v214 = nil;
        end;

        u57 = v214;
        local v215 = p211.message or "";

        if v212 ~= "Get" and v212 then
            GameAudio.Play(p211.ok and "SpliceSuccess" or "PunchLocked");
        end;

        if v212 ~= "Get" or (v215 ~= "" or (not v213 or u81.Text == "Loading...")) then
            local v216;

            if p211.ok then
                v216 = Color3_fromRGB_ret5;
            else
                v216 = Color3_fromRGB_ret6;
            end;

            u81.Text = v215;
            u81.TextColor3 = v216;
            u81.Visible = v215 ~= "";
            layout();
        end;

        local v217 = u58 ~= nil;
        u58 = nil;
        u65(v217);
    end;

    local function tick() -- Line: 846
        -- upvalues: u59 (ref), u60 (ref), update (copy), u57 (ref), u56 (ref), u61 (ref), u62 (ref), ScrollingFrame (copy), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u53 (copy), u63 (ref)
        local os_clock_ret = os.clock();

        if u59 then
            if os_clock_ret - u60 > 8 then
                update({
                    ok = false,
                    message = "No reply yet. Refresh before trying again."
                });
            end;

            return;
        end;

        if not u57 then
            return;
        end;

        if u56 == 2 and (u57.exchangeAllowed == true and (os_clock_ret - u61 >= 1 and (workspace:GetServerTimeNow() >= u57.exchangeReset and not (u59 or u62)))) then
            local os_clock_ret2 = os.clock();
            u59 = "Get";
            u60 = os_clock_ret2;

            if not u57 then
                ScrollingFrame.Interactable = false;
                u81.Text = "Loading...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
            end;

            u53("Get", nil, nil);
        end;

        if u56 ~= 4 then
            return;
        end;

        local cup = u57.cup;
        local v218 = cup.now + (os_clock_ret - u61);

        if u63 then
            local v219;

            if v218 < cup.endAt then
                local math_ceil_ret = math.ceil(cup.endAt - v218);
                local math_max_ret = math.max(0, math_ceil_ret);
                local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

                if math_max_ret >= 3600 then
                    string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
                end;

                v219 = "Ends in " .. string_format_ret;
            elseif v218 < cup.finalAt then
                local math_ceil_ret = math.ceil(cup.finalAt - v218);
                local math_max_ret = math.max(0, math_ceil_ret);
                local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

                if math_max_ret >= 3600 then
                    string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
                end;

                v219 = "Results in " .. string_format_ret;
            else
                local math_ceil_ret = math.ceil(cup.nextAt - v218);
                local math_max_ret = math.max(0, math_ceil_ret);
                local string_format_ret = string.format("%02d:%02d", math_max_ret // 60 % 60, math_max_ret % 60);

                if math_max_ret >= 3600 then
                    string_format_ret = string.format("%d:%s", math_max_ret // 3600, string_format_ret);
                end;

                v219 = "Next round in " .. string_format_ret;
            end;

            u63.Text = v219;
        end;

        local v220;

        if cup.now < cup.endAt then
            v220 = cup.endAt;
        elseif cup.now < cup.finalAt then
            v220 = cup.finalAt;
        else
            v220 = cup.nextAt;
        end;

        local math_min_ret = math.min(v220, cup.lunariumReset);

        if not (os_clock_ret - u61 < (cup.loading and 2 or 10) and (math_min_ret > v218 or os_clock_ret - u61 < 1) or u59) then
            if u62 then
                return;
            end;

            local os_clock_ret2 = os.clock();
            u59 = "Get";
            u60 = os_clock_ret2;

            if not u57 then
                ScrollingFrame.Interactable = false;
                u81.Text = "Loading...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
            end;

            u53("Get", nil, nil);
        end;
    end;

    local function show(p221: string) -- Line: 870
        -- upvalues: u4 (ref), u62 (ref), u56 (ref), u58 (ref), u59 (ref), Color3_fromRGB_ret4 (ref), u81 (copy), layout (copy), u65 (ref), u57 (ref), u61 (ref), u60 (ref), ScrollingFrame (copy), u53 (copy)
        local table_find_ret = table.find(u4, p221);

        if not table_find_ret or u62 then
            return;
        end;

        u56 = table_find_ret;
        u58 = nil;

        if not u59 then
            u81.Text = "";
            u81.TextColor3 = Color3_fromRGB_ret4;
            u81.Visible = false;
            layout();
        end;

        u65(true);

        if not (u59 or u57 and os.clock() - u61 < 1 or u59) then
            if u62 then
                return;
            end;

            local os_clock_ret = os.clock();
            u59 = "Get";
            u60 = os_clock_ret;

            if not u57 then
                ScrollingFrame.Interactable = false;
                u81.Text = "Loading...";
                u81.TextColor3 = Color3_fromRGB_ret4;
                u81.Visible = true;
                layout();
            end;

            u53("Get", nil, nil);
        end;
    end;

    local function back() -- Line: 880
        -- upvalues: u58 (ref), u208 (ref), u56 (ref)
        if not u58 then
            return false;
        end;

        u208(u56);

        return true;
    end;

    u65(true);

    return {
        Close = close,
        Tick = tick,
        Refresh = refresh,
        Update = update,
        Show = show,
        Back = back
    };
end;

function u1.Connect(p222: userdata, p223: string, u224: userdata, u225: function, p226: table?) -- Line: 890
    -- upvalues: u1 (copy)
    local u227 = nil;
    local u232 = u1.Mount(p222, p223, function(p228, p229, p230) -- Line: 892
        -- upvalues: u224 (copy)
        u224:FireServer("Port", p228, p229, p230);
    end, function(p231) -- Line: 894
        -- upvalues: u227 (ref), u225 (copy)
        u227:Disconnect();
        u225(p231);
    end, p226);
    u227 = u224.OnClientEvent:Connect(function(p233: string, p234: any) -- Line: 898
        -- upvalues: u232 (copy)
        if p233 == "Port" and typeof(p234) == "table" then
            u232.Update(p234);
        end;
    end);
    u232.Refresh();
    task.spawn(function() -- Line: 902
        -- upvalues: u227 (ref), u232 (copy)
        while u227.Connected do
            u232.Tick();
            task.wait(0.5);
        end;
    end);

    return u232;
end;

return u1;