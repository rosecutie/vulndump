-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
require(script.Parent.AssetImages);
local InventoryChrome = require(script.Parent.InventoryChrome);
local DialogMotion = require(script.Parent.DialogMotion);
local GameConsole = require(script.Parent.GameConsole);
local TileConfig = require(script.Parent.TileConfig);
local TileMath = require(script.Parent.TileMath);
local TileArtCodec = require(script.Parent.TileArtCodec);
local TileIndex = require(script.Parent.TileIndex);
local WorldLoadingView = require(script.Parent.WorldLoadingView);
local ServerHopScreen = require(script.Parent.ServerHopScreen);
local TopianNames = require(script.Parent.TopianNames);
local WorldNames = require(script.Parent.WorldNames);
local RiftRankConfig = require(script.Parent.RiftRankConfig);
local GameAudio = require(script.Parent.GameAudio);
local StarlightChrome = require(script.Parent.StarlightChrome);
local TitleScreen = require(script.Parent.TitleScreen);
local WorldSelectorView = require(script.Parent.WorldSelectorView);
local WotwView = require(script.Parent.WotwView);
local GazettePanel = require(script.Parent.GazettePanel);
local SongWorlds = require(script.Parent.SongWorlds);
local WinterSeason = require(script.Parent.WinterSeason);
local v1 = {};
local FONT = InventoryChrome.FONT;
local FONT_SEMI = InventoryChrome.FONT_SEMI;
local FONT_SEMI2 = InventoryChrome.FONT_SEMI;
local FONT_BODY = InventoryChrome.FONT_BODY;
local Color3_fromRGB_ret = Color3.fromRGB(248, 252, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(77, 111, 127);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 232, 132);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 221, 163);
local GothamBold = Enum.Font.GothamBold;

local function measureBold(p2: string, p3: number) -- Line: 45
    -- upvalues: TextService (copy), GothamBold (copy)
    local X = TextService:GetTextSize(p2, p3, GothamBold, Vector2.new(2048, 100)).X;

    return math.ceil(X);
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(255, 214, 201);
local Color3_fromRGB_ret7 = Color3.fromRGB(242, 250, 253);
local Color3_fromRGB_ret8 = Color3.fromRGB(220, 232, 238);
local Color3_fromRGB_ret9 = Color3.fromRGB(87, 119, 132);
local Color3_fromRGB_ret10 = Color3.fromRGB(76, 107, 120);
local Color3_fromRGB_ret11 = Color3.fromRGB(70, 86, 96);
local Color3_fromRGB_ret12 = Color3.fromRGB(255, 232, 132);
local u4 = {
    idle = InventoryChrome.ButtonColors.Secondary,
    hover = InventoryChrome.ButtonColors.Hover,
    press = InventoryChrome.ButtonColors.Pressed,
    disabled = InventoryChrome.ButtonColors.Disabled,
    focusRim = Color3_fromRGB_ret2
};
local u5 = {
    idle = InventoryChrome.ButtonColors.Primary,
    hover = InventoryChrome.ButtonColors.Hover,
    press = InventoryChrome.ButtonColors.Pressed,
    disabled = InventoryChrome.ButtonColors.Disabled,
    focusRim = Color3_fromRGB_ret2
};
local u6 = {
    rimThickness = 2,
    idle = InventoryChrome.ButtonColors.Primary,
    hover = InventoryChrome.ButtonColors.Hover,
    press = InventoryChrome.ButtonColors.Pressed,
    disabled = InventoryChrome.ButtonColors.Disabled,
    rim = Color3_fromRGB_ret4,
    focusRim = Color3_fromRGB_ret2
};
local Color3_fromRGB_ret13 = Color3.fromRGB(18, 76, 99);
local Hover = InventoryChrome.ButtonColors.Hover;
local Primary = InventoryChrome.ButtonColors.Primary;
local Pressed = InventoryChrome.ButtonColors.Pressed;
local Secondary = InventoryChrome.ButtonColors.Secondary;
local Pressed2 = InventoryChrome.ButtonColors.Pressed;
local Color3_fromRGB_ret14 = Color3.fromRGB(220, 243, 252);
local Color3_fromRGB_ret15 = Color3.fromRGB(132, 166, 180);
local Color3_fromRGB_ret16 = Color3.fromRGB(120, 57, 136);
local Color3_fromRGB_ret17 = Color3.fromRGB(137, 69, 154);
local Color3_fromRGB_ret18 = Color3.fromRGB(92, 41, 106);
local Primary2 = InventoryChrome.ButtonColors.Primary;
local Hover2 = InventoryChrome.ButtonColors.Hover;
local Pressed3 = InventoryChrome.ButtonColors.Pressed;
local HomeEmerald = WorldSelectorView.HomeEmerald;
local Color3_fromRGB_ret19 = Color3.fromRGB(2, 93, 47);
local Color3_fromRGB_ret20 = Color3.fromRGB(1, 78, 39);
local HomeGold = WorldSelectorView.HomeGold;
local Secondary2 = InventoryChrome.ButtonColors.Secondary;
local Color3_fromRGB_ret21 = Color3.fromRGB(86, 101, 119);
local Color3_fromRGB_ret22 = Color3.fromRGB(74, 87, 103);

local function frame(p7: userdata, p8: string, p9, p10: number) -- Line: 111
    local Frame = Instance.new("Frame");
    Frame.Name = p8;
    Frame.BackgroundColor3 = p9;
    Frame.BackgroundTransparency = p10;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p7;

    return Frame;
end;

local function textStyle(p11: userdata, p12: string, p13: number, p14: userdata?) -- Line: 121
    -- upvalues: FONT (copy), Color3_fromRGB_ret (copy)
    p11.FontFace = p14 or FONT;
    p11.Text = p12;
    p11.TextSize = p13;
    p11.TextColor3 = Color3_fromRGB_ret;
    p11.TextStrokeTransparency = 1;
    p11.BorderSizePixel = 0;
end;

local function label(p15: userdata, p16: string, p17: string, p18: number, p19: userdata?) -- Line: 130
    -- upvalues: FONT (copy), Color3_fromRGB_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p16;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p19 or FONT;
    TextLabel.Text = p17;
    TextLabel.TextSize = p18;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Parent = p15;

    return TextLabel;
end;

local function bevel(p20: userdata) -- Line: 139
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, 7);
    UICorner.Parent = p20;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3.fromRGB(18, 33, 48);
    UIStroke.Thickness = 2;
    UIStroke.Parent = p20;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(207, 213, 220));
    UIGradient.Parent = UIStroke;
end;

local function button(p21: userdata, p22: string, p23: string, p24, p25: number) -- Line: 154
    -- upvalues: FONT (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), bevel (copy)
    local TextButton = Instance.new("TextButton");
    TextButton.Name = p22;
    TextButton.BackgroundColor3 = p24;
    TextButton.FontFace = FONT;
    TextButton.Text = p23;
    TextButton.TextSize = p25;
    TextButton.TextColor3 = Color3_fromRGB_ret;
    TextButton.TextStrokeTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.TextColor3 = Color3_fromRGB_ret2;
    bevel(TextButton);
    TextButton.Parent = p21;

    return TextButton;
end;

local function paper(p26: userdata, p27: string, p28: number, p29: number, p30: string) -- Line: 167
    -- upvalues: bevel (copy), FONT (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy)
    local Color3_fromRGB_ret23 = Color3.fromRGB(32, 97, 123);
    local Frame = Instance.new("Frame");
    Frame.Name = p27;
    Frame.BackgroundColor3 = Color3_fromRGB_ret23;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Parent = p26;
    Frame.Active = true;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.new(0.94, 0, 0, p28);
    local UISizeConstraint = Instance.new("UISizeConstraint");
    UISizeConstraint.MaxSize = Vector2.new(p29, p28);
    UISizeConstraint.Parent = Frame;
    bevel(Frame);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Color = Color3.fromRGB(137, 190, 210);
    UIStroke.Thickness = 3;
    UIStroke.Parent = Frame;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Heading";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT;
    TextLabel.Text = p30;
    TextLabel.TextSize = 49;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Parent = Frame;
    TextLabel.TextColor3 = Color3_fromRGB_ret4;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Position = UDim2.fromOffset(28, 16);
    TextLabel.Size = UDim2.new(1, -56, 0, 70);
    TextLabel.TextScaled = true;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MaxTextSize = 49;
    UITextSizeConstraint.Parent = TextLabel;

    return Frame, TextLabel;
end;

local function makeIdentity(p31: userdata) -- Line: 194
    -- upvalues: paper (copy), FONT_SEMI (copy), FONT (copy), Color3_fromRGB_ret (copy), FONT_BODY (copy), bevel (copy), FONT_SEMI2 (copy), Color3_fromRGB_ret5 (copy), InventoryChrome (copy), Color3_fromRGB_ret2 (copy)
    local v32 = paper(p31, "FireflySignIn", 420, 650, "FireflyTopia");
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "NamePrompt";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = FONT_SEMI or FONT;
    TextLabel.Text = "Choose your FireflyID";
    TextLabel.TextSize = 32;
    TextLabel.TextColor3 = Color3_fromRGB_ret;
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.Parent = v32;
    TextLabel.Position = UDim2.fromOffset(28, 89);
    TextLabel.Size = UDim2.new(1, -56, 0, 45);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "FireflyName";
    TextBox.Position = UDim2.fromOffset(28, 142);
    TextBox.Size = UDim2.new(1, -56, 0, 72);
    TextBox.BackgroundColor3 = Color3.fromRGB(13, 51, 69);
    TextBox.ClearTextOnFocus = false;
    TextBox.PlaceholderText = "FireflyID";
    TextBox.PlaceholderColor3 = Color3.fromRGB(206, 225, 235);
    TextBox.FontFace = FONT_BODY or FONT;
    TextBox.Text = "";
    TextBox.TextSize = 34;
    TextBox.TextColor3 = Color3_fromRGB_ret;
    TextBox.TextStrokeTransparency = 1;
    TextBox.BorderSizePixel = 0;
    bevel(TextBox);
    TextBox.Parent = v32;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "NameStatus";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.FontFace = FONT_SEMI2 or FONT;
    TextLabel2.Text = "";
    TextLabel2.TextSize = 24;
    TextLabel2.TextColor3 = Color3_fromRGB_ret;
    TextLabel2.TextStrokeTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.Parent = v32;
    TextLabel2.Position = UDim2.fromOffset(28, 217);
    TextLabel2.Size = UDim2.new(1, -56, 0, 64);
    TextLabel2.TextWrapped = true;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel2.TextColor3 = Color3_fromRGB_ret5;
    local Primary3 = InventoryChrome.ButtonColors.Primary;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Continue";
    TextButton.BackgroundColor3 = Primary3;
    TextButton.FontFace = FONT;
    TextButton.Text = "Continue";
    TextButton.TextSize = 32;
    TextButton.TextColor3 = Color3_fromRGB_ret;
    TextButton.TextStrokeTransparency = 1;
    TextButton.BorderSizePixel = 0;
    TextButton.TextColor3 = Color3_fromRGB_ret2;
    bevel(TextButton);
    TextButton.Parent = v32;
    TextButton.AnchorPoint = Vector2.new(1, 1);
    TextButton.Position = UDim2.new(1, -28, 1, -20);
    TextButton.Size = UDim2.fromOffset(216, 62);

    return v32, TextLabel, TextBox, TextLabel2, TextButton;
end;

function v1.mount(u33: userdata, u34: userdata, u35: userdata, u36: userdata, u37: function, u38: any) -- Line: 227
    -- upvalues: WorldSelectorView (copy), WinterSeason (copy), Color3_fromRGB_ret3 (copy), makeIdentity (copy), GuiService (copy), GameConsole (copy), ReplicatedStorage (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret7 (copy), u4 (copy), StarlightChrome (copy), u5 (copy), Color3_fromRGB_ret13 (copy), WorldLoadingView (copy), WorldNames (copy), UserInputService (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret12 (copy), RiftRankConfig (copy), GazettePanel (copy), SongWorlds (copy), Color3_fromRGB_ret6 (copy), RunService (copy), DialogMotion (copy), u6 (copy), GameAudio (copy), Primary (copy), HomeGold (copy), Color3_fromRGB_ret14 (copy), Pressed2 (copy), Pressed (copy), Hover (copy), frame (copy), Color3_fromRGB_ret15 (copy), Secondary (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret18 (copy), HomeEmerald (copy), Primary2 (copy), Color3_fromRGB_ret19 (copy), Hover2 (copy), Color3_fromRGB_ret20 (copy), Pressed3 (copy), Secondary2 (copy), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret22 (copy), WotwView (copy), TextService (copy), GothamBold (copy), TweenService (copy), Players (copy), ServerHopScreen (copy), InventoryChrome (copy), TopianNames (copy), TileConfig (copy), TileIndex (copy), TileArtCodec (copy), ContentProvider (copy), TileMath (copy), TitleScreen (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WorldMenuGui";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 30;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ClipToDeviceSafeArea = false;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = u34;
    local Color3_fromRGB_ret23 = Color3.fromRGB(18, 55, 73);
    local Frame = Instance.new("Frame");
    Frame.Name = "WorldSelectionBackground";
    Frame.BackgroundColor3 = Color3_fromRGB_ret23;
    Frame.BackgroundTransparency = 0;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Active = true;

    if require(script.Parent.FireflyRelease).Season then
        require(script.Parent.FireflySky).Mount(Frame, true);
        local Color3_fromRGB_ret24 = Color3.fromRGB(5, 16, 40);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "BackdropVignette";
        Frame2.BackgroundColor3 = Color3_fromRGB_ret24;
        Frame2.BackgroundTransparency = 0;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = Frame;
        Frame2.Size = UDim2.fromScale(1, 1);
        Frame2.ZIndex = 2;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = 90;
        UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.65), NumberSequenceKeypoint.new(0.62, 0.37), NumberSequenceKeypoint.new(1, 0.56) });
        UIGradient.Parent = Frame2;
    else
        WorldSelectorView.backdrop(Frame);
    end;

    local u39;

    if WinterSeason.IsOn() then
        u39 = WinterSeason.Snowfall(Frame, 24, 1, 1127);
    else
        u39 = nil;
    end;

    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Selector";
    Frame2.BackgroundColor3 = Color3_fromRGB_ret3;
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = ScreenGui;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.Visible = false;
    local Color3_fromRGB_ret24 = Color3.fromRGB(18, 55, 73);
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "MenuCanvas";
    Frame3.BackgroundColor3 = Color3_fromRGB_ret24;
    Frame3.BackgroundTransparency = 1;
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = ScreenGui;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame3;
    local u40, u41, u42, u43, u44 = makeIdentity(Frame3);
    u40.Visible = false;
    local u45 = nil;
    local u46 = true;
    local u47 = false;
    local u48, u49, u50, u51, u52, v53 = WorldSelectorView.console(Frame2);
    local Color3_new_ret = Color3.new(1, 1, 1);
    local Color3_fromRGB_ret25 = Color3.fromRGB(224, 248, 255);
    local Color3_fromRGB_ret26 = Color3.fromRGB(185, 224, 240);
    local u54 = "compact";
    local u55 = nil;
    local u56 = {
        top = 4,
        compactH = 128,
        maxH = 380,
        minOpenH = 54,
        handleH = 34
    };
    local u57 = 128;
    local u58 = nil;
    local u59 = false;
    local u60 = false;
    local u61 = nil;
    local u62 = nil;
    local u63 = nil;

    local function desiredConsoleHeight() -- Line: 309
        -- upvalues: u55 (ref), u56 (ref), u54 (ref)
        if u55 ~= nil then
            local math_round_ret = math.round(u55);

            return math.clamp(math_round_ret, 0, u56.maxH);
        end;

        if u54 == "collapsed" then
            return 0;
        end;

        if u54 == "expanded" then
            return u56.maxH;
        end;

        return u56.compactH;
    end;

    local function paintConsoleHandle() -- Line: 321
        -- upvalues: u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end;

    local function stopConsoleAnim() -- Line: 331
        -- upvalues: u61 (ref), u63 (ref), u62 (ref)
        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;
    end;

    local function cancelConsoleDrag() -- Line: 346
        -- upvalues: u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        if u58 ~= nil then
            u58 = nil;

            if u58 ~= nil then
                u52.ImageColor3 = Color3_fromRGB_ret26;

                return;
            end;

            if u59 or u60 then
                u52.ImageColor3 = Color3_fromRGB_ret25;

                return;
            end;

            u52.ImageColor3 = Color3_new_ret;
        end;
    end;

    local function applyConsoleHeight(p64: number) -- Line: 353
        -- upvalues: ScreenGui (copy), GuiService (ref), WorldSelectorView (ref), u48 (copy), u52 (copy), u56 (ref), u57 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local Y = GuiService:GetGuiInset().Y;
        local _, v65 = WorldSelectorView.layoutConsole(AbsoluteSize, Y, u48, u52, p64);
        u56 = v65;
        local math_round_ret = math.round(p64);
        u57 = math.clamp(math_round_ret, 0, v65.maxH);
    end;

    local u66 = 21;
    local u67 = false;
    local u68 = false;

    local function syncLogCanvas(p69: number?) -- Line: 366
        -- upvalues: u51 (copy), u49 (copy), u67 (ref)
        local Y = u51.AbsoluteContentSize.Y;
        local Y2 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y);

        if u67 then
            u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));

            return;
        end;

        if p69 ~= nil then
            local Vector2_new = Vector2.new;
            local math_max_ret = math.max(0, Y - Y2);
            u49.CanvasPosition = Vector2_new(0, (math.clamp(p69, 0, math_max_ret)));
        end;
    end;

    local function refreshLog(p70: boolean?) -- Line: 377
        -- upvalues: u49 (copy), u67 (ref), u50 (copy), u38 (copy), GameConsole (ref), u66 (ref), ReplicatedStorage (ref), syncLogCanvas (copy)
        local Y = u49.CanvasPosition.Y;

        if p70 == nil then
            p70 = u67;
        end;

        u67 = p70;

        for _, child in ipairs(u50:GetChildren()) do
            if child:IsA("TextLabel") then
                child:Destroy();
            end;
        end;

        local v71 = u38.History();
        local v72 = 0;
        local v73 = nil;

        for i = math.max(1, #v71 - 39), #v71 do
            v72 = v72 + 1;
            local v74 = v71[i];
            local v75;

            if v74.Minute == nil then
                v75 = false;
            else
                v75 = v74.Minute ~= v73;
            end;

            if v75 then
                v73 = v74.Minute;
            end;

            GameConsole.CreateZebraLine(u50, v74, u66, v72, v72, v75, 14);
            local _ = i;
        end;

        local Attribute = ReplicatedStorage:GetAttribute("WorldAnnouncement");

        if typeof(Attribute) == "string" and Attribute ~= "" then
            local v76 = v72 + 1;
            GameConsole.CreateZebraLine(u50, GameConsole.FormatLine(Attribute), u66, v76, v76, false, 14);
        end;

        task.defer(function() -- Line: 399
            -- upvalues: syncLogCanvas (ref), Y (copy)
            syncLogCanvas(Y);
        end);
    end;

    u51:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 402
        -- upvalues: u51 (copy), u49 (copy), u67 (ref)
        local Y = u51.AbsoluteContentSize.Y;
        local Y2 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y);

        if not u67 then
            return;
        end;

        u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));
    end);
    u49:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 405
        -- upvalues: u51 (copy), u49 (copy), u67 (ref)
        local Y = u51.AbsoluteContentSize.Y;
        local Y2 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y);

        if not u67 then
            return;
        end;

        u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));
    end);
    u49.InputBegan:Connect(function() -- Line: 408
        -- upvalues: u67 (ref)
        u67 = false;
    end);
    u49.InputChanged:Connect(function(p77) -- Line: 409
        -- upvalues: u67 (ref)
        if p77.UserInputType == Enum.UserInputType.MouseWheel then
            u67 = false;
        end;
    end);
    u38.HistoryChanged:Connect(function() -- Line: 412
        -- upvalues: ScreenGui (copy), Frame2 (copy), refreshLog (copy)
        if ScreenGui.Enabled and Frame2.Visible then
            refreshLog();
        end;
    end);
    ReplicatedStorage:GetAttributeChangedSignal("WorldAnnouncement"):Connect(function() -- Line: 415
        -- upvalues: ScreenGui (copy), refreshLog (copy)
        if ScreenGui.Enabled then
            refreshLog();
        end;
    end);
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "HintLabel";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.BorderSizePixel = 0;
    TextLabel.FontFace = WorldSelectorView.Bold;
    TextLabel.Text = "Type a world name below, or tap a world to enter!";
    TextLabel.TextSize = 20;
    TextLabel.TextColor3 = Color3_fromRGB_ret2;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel.ZIndex = 5;
    TextLabel.Parent = Frame2;
    WorldSelectorView.shadowText(TextLabel, 2);
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "WorldLabel";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.BorderSizePixel = 0;
    TextLabel2.FontFace = WorldSelectorView.Bold;
    TextLabel2.Text = "World Name:";
    TextLabel2.TextSize = 30;
    TextLabel2.TextColor3 = Color3_fromRGB_ret2;
    TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
    TextLabel2.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel2.ZIndex = 5;
    TextLabel2.Parent = Frame2;
    WorldSelectorView.shadowText(TextLabel2, 2);
    local u78, _, u79 = WorldSelectorView.guiInputBox(Frame2, "WorldInputWell", Color3_fromRGB_ret9, 4, 5, 5, 1.4);
    local TextBox = Instance.new("TextBox");
    TextBox.Name = "WorldName";
    TextBox.BackgroundTransparency = 1;
    TextBox.BorderSizePixel = 0;
    TextBox.ClearTextOnFocus = false;
    TextBox.ClipsDescendants = true;
    TextBox.PlaceholderText = "ENTER WORLD NAME";
    TextBox.PlaceholderColor3 = Color3_fromRGB_ret7;
    TextBox.TextXAlignment = Enum.TextXAlignment.Left;
    TextBox.TextYAlignment = Enum.TextYAlignment.Center;
    TextBox.FontFace = WorldSelectorView.Bold;
    TextBox.Text = "";
    TextBox.TextSize = 32;
    TextBox.TextColor3 = Color3_fromRGB_ret2;
    TextBox.TextStrokeTransparency = 1;
    TextBox.Selectable = true;
    TextBox.SelectionOrder = 1;
    TextBox.ZIndex = 7;
    TextBox.Parent = u78;
    WorldSelectorView.shadowTextBox(TextBox);
    local u80 = WorldSelectorView.matteButton(u78, "ClearWorldName", u4, 6, 2, 2, 8, 1);
    local button2 = u80.button;
    button2.AnchorPoint = Vector2.new(1, 0.5);
    button2.Position = UDim2.new(1, -10, 0.5, -1);
    button2.Size = UDim2.fromOffset(36, 36);
    button2.Selectable = true;
    button2.SelectionOrder = 2;
    button2.Visible = false;
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.Name = "Caption";
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.BorderSizePixel = 0;
    TextLabel3.Position = UDim2.fromOffset(-1, -2);
    TextLabel3.Size = UDim2.new(1, -2, 1, -2);
    TextLabel3.FontFace = WorldSelectorView.Bold;
    TextLabel3.Text = "×";
    TextLabel3.TextSize = 22;
    TextLabel3.TextColor3 = Color3_fromRGB_ret2;
    TextLabel3.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel3.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel3.ZIndex = 9;
    TextLabel3.Parent = button2;
    WorldSelectorView.shadowText(TextLabel3, 2);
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
    TextButton.Size = UDim2.fromOffset(44, 44);
    TextButton.ZIndex = 11;
    TextButton.Parent = button2;
    local u81 = WorldSelectorView.matteButton(Frame2, "FilterCategories", u4, 7, 3, 4, 9, 1);
    local button3 = u81.button;
    button3.Selectable = true;
    button3.SelectionOrder = 3;
    local TextLabel4 = Instance.new("TextLabel");
    TextLabel4.Name = "Caption";
    TextLabel4.BackgroundTransparency = 1;
    TextLabel4.BorderSizePixel = 0;
    TextLabel4.Position = UDim2.fromOffset(-1, -2);
    TextLabel4.Size = UDim2.new(1, -2, 1, -2);
    TextLabel4.FontFace = WorldSelectorView.Bold;
    TextLabel4.Text = "Filter World Categories";
    TextLabel4.TextSize = 18;
    TextLabel4.TextColor3 = Color3_fromRGB_ret2;
    TextLabel4.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel4.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel4.TextTruncate = Enum.TextTruncate.AtEnd;
    TextLabel4.ZIndex = 10;
    TextLabel4.Parent = button3;
    WorldSelectorView.shadowText(TextLabel4, 2);
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "WorldCategories";
    ScrollingFrame.Active = true;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame.ScrollBarThickness = 5;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame.ZIndex = 2;
    ScrollingFrame.Parent = Frame2;
    local u82 = WorldSelectorView.matteButton(Frame2, "ExtrasBtn", u4, 10, 4, 6, 6, 1.6);
    local button4 = u82.button;
    button4.Selectable = true;
    button4.SelectionOrder = 100;
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.Name = "Caption";
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.BorderSizePixel = 0;
    TextLabel5.Position = UDim2.fromOffset(0, -2);
    TextLabel5.Size = UDim2.new(1, -4, 1, -4);
    TextLabel5.FontFace = WorldSelectorView.Bold;
    TextLabel5.Text = "Extras";
    TextLabel5.TextSize = 58;
    TextLabel5.TextColor3 = Color3_fromRGB_ret2;
    TextLabel5.TextScaled = true;
    TextLabel5.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel5.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel5.ZIndex = 7;
    TextLabel5.Parent = button4;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0.14, 0);
    UIPadding.PaddingBottom = UDim.new(0.16, 0);
    UIPadding.PaddingLeft = UDim.new(0.08, 0);
    UIPadding.PaddingRight = UDim.new(0.08, 0);
    UIPadding.Parent = TextLabel5;
    local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint.MinTextSize = 18;
    UITextSizeConstraint.MaxTextSize = 58;
    UITextSizeConstraint.Parent = TextLabel5;
    WorldSelectorView.shadowText(TextLabel5, 2);
    local u83 = WorldSelectorView.matteButton(Frame2, "SettingsBtn", u4, 10, 4, 6, 6, 1.6);
    local button5 = u83.button;
    button5.Selectable = true;
    button5.SelectionOrder = 101;
    local u84 = StarlightChrome.Icon(button5, "Gear", "settings", 56, 8);
    u84.Position = UDim2.new(0.5, -2, 0.5, -2);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "GearShadow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.BorderSizePixel = 0;
    ImageLabel.Image = u84.Image;
    ImageLabel.ImageRectOffset = u84.ImageRectOffset;
    ImageLabel.ImageRectSize = u84.ImageRectSize;
    ImageLabel.ImageColor3 = Color3.fromRGB(0, 8, 14);
    ImageLabel.ImageTransparency = 0.22;
    ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.new(0.5, 1, 0.5, 2);
    ImageLabel.Size = u84.Size;
    ImageLabel.ZIndex = 7;
    ImageLabel.Parent = button5;
    local u85 = WorldSelectorView.matteButton(Frame2, "EnterBtn", u5, 10, 4, 6, 6, 1.6);
    local button6 = u85.button;
    button6.Selectable = true;
    button6.SelectionOrder = 102;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.Name = "Caption";
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.BorderSizePixel = 0;
    TextLabel6.Position = UDim2.fromOffset(0, -2);
    TextLabel6.Size = UDim2.new(1, -4, 1, -4);
    TextLabel6.FontFace = WorldSelectorView.Bold;
    TextLabel6.Text = "Enter World";
    TextLabel6.TextSize = 58;
    TextLabel6.TextColor3 = Color3_fromRGB_ret2;
    TextLabel6.TextScaled = true;
    TextLabel6.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel6.TextYAlignment = Enum.TextYAlignment.Center;
    TextLabel6.ZIndex = 7;
    TextLabel6.Parent = button6;
    local UIPadding2 = Instance.new("UIPadding");
    UIPadding2.PaddingTop = UDim.new(0.14, 0);
    UIPadding2.PaddingBottom = UDim.new(0.16, 0);
    UIPadding2.PaddingLeft = UDim.new(0.06, 0);
    UIPadding2.PaddingRight = UDim.new(0.06, 0);
    UIPadding2.Parent = TextLabel6;
    local UITextSizeConstraint2 = Instance.new("UITextSizeConstraint");
    UITextSizeConstraint2.MinTextSize = 18;
    UITextSizeConstraint2.MaxTextSize = 58;
    UITextSizeConstraint2.Parent = TextLabel6;
    WorldSelectorView.shadowText(TextLabel6, 2);
    local TextButton2 = Instance.new("TextButton");
    TextButton2.Name = "FilterDismiss";
    TextButton2.BackgroundTransparency = 1;
    TextButton2.BorderSizePixel = 0;
    TextButton2.Size = UDim2.fromScale(1, 1);
    TextButton2.Text = "";
    TextButton2.AutoButtonColor = false;
    TextButton2.Selectable = false;
    TextButton2.Active = true;
    TextButton2.Visible = false;
    TextButton2.ZIndex = 23;
    TextButton2.Parent = Frame2;
    local u86 = GameConsole.Box("ImageLabel", Frame2, "FilterPopover", Color3_fromRGB_ret13, 0.06);
    u86.ZIndex = 24;
    u86.Active = true;
    u86.Visible = false;
    u86.ClipsDescendants = false;
    u86.SelectionGroup = true;
    u86.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop;
    u86.SelectionBehaviorRight = Enum.SelectionBehavior.Stop;
    u86.SelectionBehaviorUp = Enum.SelectionBehavior.Stop;
    u86.SelectionBehaviorDown = Enum.SelectionBehavior.Stop;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = WinterSeason.CAP_NAME;
    Frame4.Visible = false;
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.new();
    Frame4.Parent = u86;
    local u87 = WorldSelectorView.dropShadow(u86, 4, 5, 6, 0.42);
    local ChatFill = u86:FindFirstChild("ChatFill");

    if ChatFill and ChatFill:IsA("GuiObject") then
        ChatFill.ZIndex = 24;
    end;

    local ScrollingFrame2 = Instance.new("ScrollingFrame");
    ScrollingFrame2.Name = "Body";
    ScrollingFrame2.BackgroundTransparency = 1;
    ScrollingFrame2.BorderSizePixel = 0;
    ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y;
    ScrollingFrame2.ScrollBarThickness = 0;
    ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(166, 213, 233);
    ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, 0);
    ScrollingFrame2.ScrollingEnabled = false;
    ScrollingFrame2.ZIndex = 25;
    ScrollingFrame2.Parent = u86;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Padding = UDim.new(0, 4);
    UIListLayout.Parent = ScrollingFrame2;
    local Color3_fromRGB_ret27 = Color3.fromRGB(7, 13, 20);
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "TransitionFade";
    Frame5.BackgroundColor3 = Color3_fromRGB_ret27;
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = ScreenGui;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.ZIndex = 20;
    Frame5.Visible = false;
    local u88 = WorldLoadingView.new(ScreenGui);
    local root = u88.root;
    local ScreenGui2 = Instance.new("ScreenGui");
    ScreenGui2.Name = "EnteringWorldOverlay";
    ScreenGui2.ResetOnSpawn = false;
    ScreenGui2.DisplayOrder = 29;
    ScreenGui2.IgnoreGuiInset = true;
    ScreenGui2.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui2.ClipToDeviceSafeArea = false;
    ScreenGui2.Enabled = false;
    ScreenGui2.Parent = u34;
    ScreenGui.Destroying:Once(function() -- Line: 710
        -- upvalues: ScreenGui2 (copy)
        ScreenGui2:Destroy();
    end);
    local u89 = WorldLoadingView.new(ScreenGui2, true);
    local root2 = u89.root;
    root2.Active = false;
    root2.Visible = true;

    local function overlayViewport() -- Line: 715
        -- upvalues: ScreenGui2 (copy), ScreenGui (copy)
        if ScreenGui2.AbsoluteSize.X > 1 and ScreenGui2.AbsoluteSize.Y > 1 then
            return ScreenGui2.AbsoluteSize;
        end;

        if ScreenGui.AbsoluteSize.X > 1 and ScreenGui.AbsoluteSize.Y > 1 then
            return ScreenGui.AbsoluteSize;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and (workspace_CurrentCamera.ViewportSize.X > 1 and workspace_CurrentCamera.ViewportSize.Y > 1) then
            return workspace_CurrentCamera.ViewportSize;
        end;

        return Vector2.new(1280, 720);
    end;

    ScreenGui2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 728
        -- upvalues: ScreenGui2 (copy), WorldLoadingView (ref), u89 (copy)
        if ScreenGui2.Enabled and (ScreenGui2.AbsoluteSize.X > 1 and ScreenGui2.AbsoluteSize.Y > 1) then
            WorldLoadingView.layout(u89, ScreenGui2.AbsoluteSize);
        end;
    end);
    local u90 = 0;
    local u91 = false;

    local function showOverlay(p92: string?, p93: boolean?) -- Line: 736
        -- upvalues: ScreenGui2 (copy), u91 (ref), WorldLoadingView (ref), u89 (copy), u90 (ref), overlayViewport (copy)
        if not ScreenGui2.Enabled or u91 then
            if not ScreenGui2.Enabled then
                WorldLoadingView.set(u89, false);
                ScreenGui2.Enabled = true;
            end;

            u90 = os.clock();
            u91 = false;
            WorldLoadingView.layout(u89, overlayViewport());
            WorldLoadingView.begin(u89, nil, p92 or "Entering World", p93 == true);
            WorldLoadingView.fade(u89, true);
            task.defer(function() -- Line: 747
                -- upvalues: ScreenGui2 (ref), WorldLoadingView (ref), u89 (ref), overlayViewport (ref)
                if ScreenGui2.Enabled then
                    WorldLoadingView.layout(u89, overlayViewport());
                end;
            end);
        end;

        return u90;
    end;

    local function hideOverlay() -- Line: 755
        -- upvalues: ScreenGui2 (copy), u91 (ref), WorldLoadingView (ref), u89 (copy)
        if not ScreenGui2.Enabled or u91 then
            return;
        end;

        u91 = true;

        local function finish() -- Line: 758
            -- upvalues: u91 (ref), ScreenGui2 (ref)
            if u91 then
                u91 = false;
                ScreenGui2.Enabled = false;
            end;
        end;

        local v94 = WorldLoadingView.fade(u89, false);

        if v94 then
            v94.Completed:Once(function(p95) -- Line: 769
                -- upvalues: u91 (ref), ScreenGui2 (ref)
                if p95 == Enum.PlaybackState.Completed and u91 then
                    u91 = false;
                    ScreenGui2.Enabled = false;
                end;
            end);

            return;
        end;

        if u91 then
            u91 = false;
            ScreenGui2.Enabled = false;
        end;
    end;

    local function travelIn() -- Line: 776
        -- upvalues: u34 (copy)
        u34:SetAttribute("TravelZoomOutFrom", nil);
        u34:SetAttribute("TravelZoomIn", os.clock());
    end;

    local function travelOut(p96: number?) -- Line: 780
        -- upvalues: u34 (copy)
        u34:SetAttribute("TravelZoomOutFrom", p96);
        u34:SetAttribute("TravelZoomOut", os.clock());
    end;

    local function travelReset() -- Line: 784
        -- upvalues: u34 (copy)
        u34:SetAttribute("TravelZoomIn", nil);
        u34:SetAttribute("TravelZoomOut", nil);
        u34:SetAttribute("TravelZoomOutFrom", nil);
    end;

    local u97 = {};
    local u98 = false;
    local u99 = "all";
    local u100 = "desktop";
    local u101 = 1;
    local u102 = 0;
    local u103 = 0;
    local u104 = false;
    local u105 = false;
    local u106 = false;
    local u107 = nil;
    local u108 = nil;
    local u109 = nil;
    local u110 = false;
    local u111 = nil;
    local u112 = nil;
    local u113 = "splash";
    local u114 = false;
    local v115 = nil;
    local u116 = false;
    local u117 = 0;
    local success, result = pcall(function() -- Line: 813
        return game:GetService("TeleportService"):GetLocalPlayerTeleportData();
    end);
    local u118;

    if success and typeof(result) == "table" then
        u118 = result.world or result.staffWorld;
    else
        u118 = nil;
    end;

    if typeof(u118) == "string" and WorldNames.Enterable(u118) then
        u114 = true;
    else
        u118 = v115;
    end;

    local u119 = u118 ~= nil;
    local u120 = false;
    local u121 = 0.12;

    local function selectControl(p122: userdata) -- Line: 825
        -- upvalues: UserInputService (ref), GuiService (ref)
        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = p122;
        end;
    end;

    local function setSelectorVisible(p123: boolean) -- Line: 831
        -- upvalues: Frame2 (copy)
        Frame2.Visible = p123;
    end;

    local function selectorBlocked() -- Line: 835
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy)
        return u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true);
    end;

    local function worldCounts() -- Line: 840
        -- upvalues: u97 (ref)
        local v124 = {};

        for _, v in ipairs(u97.Active or {}) do
            v124[v.Name] = v.Count or 0;
        end;

        return v124;
    end;

    local u125 = false;

    local function paintInputWell() -- Line: 847
        -- upvalues: u106 (ref), u78 (copy), Color3_fromRGB_ret11 (ref), u79 (copy), TextBox (copy), Color3_fromRGB_ret8 (ref), u125 (ref), GuiService (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret9 (ref)
        if u106 then
            u78.ImageColor3 = Color3_fromRGB_ret11;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret8;

            return;
        end;

        if not u125 and GuiService.SelectedObject ~= TextBox then
            u78.ImageColor3 = Color3_fromRGB_ret9;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret2;

            return;
        end;

        u78.ImageColor3 = Color3_fromRGB_ret10;
        u79.Color = Color3_fromRGB_ret12;
        u79.Thickness = 2;
        u79.Transparency = 0;
        TextBox.TextColor3 = Color3_fromRGB_ret2;
    end;

    local u126 = "";
    local u127 = "empty";
    local u128 = 0;
    local u129 = nil;
    local u130 = false;
    local u131 = (-1 / 0);
    local u132 = 36;
    local u133 = nil;
    local u134 = nil;

    local function cancelLookup() -- Line: 876
        -- upvalues: u129 (ref)
        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;
    end;

    local function riftHubName() -- Line: 883
        -- upvalues: WorldNames (ref), RiftRankConfig (ref)
        return WorldNames.Rift or RiftRankConfig.HUB_WORLD;
    end;

    local function isKnownWorld(p135: string) -- Line: 887
        -- upvalues: WorldNames (ref), RiftRankConfig (ref), u97 (ref)
        if p135 == WorldNames.Start or p135 == WorldNames.Delve or p135 == (WorldNames.Rift or RiftRankConfig.HUB_WORLD) then
            return true;
        end;

        if WorldNames.IsEventWorld(p135) or WorldNames.IsEventShard(p135) then
            return true;
        end;

        for _, v in ipairs({
            u97.Active,
            u97.Owned,
            u97.Recent,
            u97.Today
        }) do
            if typeof(v) == "table" then
                for _, v2 in ipairs(v) do
                    if typeof(v2) == "table" and v2.Name == p135 then
                        return true;
                    end;
                end;
            end;
        end;

        return false;
    end;

    local function scheduleLookup(u136: string, p137: boolean?) -- Line: 902
        -- upvalues: u126 (ref), u127 (ref), u129 (ref), WorldNames (ref), isKnownWorld (copy), u128 (ref), ScreenGui (copy), Frame2 (copy), u106 (ref), u35 (copy)
        if not (p137 or (u136 ~= u126 or u127 ~= "existing" and (u127 ~= "new" and u127 ~= "checking"))) then
            return;
        end;

        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;

        u126 = u136;

        if u136 == "" or not WorldNames.Enterable(u136) then
            u127 = "empty";

            return;
        end;

        if isKnownWorld(u136) then
            u127 = "existing";

            return;
        end;

        if not WorldNames.Valid(u136) then
            u127 = "unknown";

            return;
        end;

        u127 = "checking";
        u128 = u128 + 1;
        local u138 = u128;
        u129 = task.delay(0.45, function() -- Line: 924
            -- upvalues: u129 (ref), u126 (ref), u136 (copy), u128 (ref), u138 (copy), ScreenGui (ref), Frame2 (ref), u106 (ref), u35 (ref)
            u129 = nil;

            if u126 ~= u136 or u128 ~= u138 then
                return;
            end;

            if not (ScreenGui.Enabled and (Frame2.Visible and not u106)) then
                return;
            end;

            u35:FireServer("Lookup", u136, u138);
        end);
    end;

    local u139 = nil;

    local function showGazette(p140: string?) -- Line: 934
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), u139 (ref), TextBox (copy), button4 (copy), UserInputService (ref), GuiService (ref), GazettePanel (ref), Frame2 (copy), SongWorlds (ref), worldCounts (copy), u111 (ref)
        if u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        u139(false);
        TextBox:ReleaseFocus();
        local v141 = button4;

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = v141;
        end;

        GazettePanel.open(u34, function() -- Line: 939
            -- upvalues: Frame2 (ref), button4 (ref), UserInputService (ref), GuiService (ref)
            if Frame2.Visible then
                local v142 = button4;

                if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
                    GuiService.SelectedObject = v142;
                end;
            end;
        end, {
            names = SongWorlds,
            counts = worldCounts(),

            enter = function(p143) -- Line: 941, Name: enter
                -- upvalues: u111 (ref)
                u111(p143);
            end
        }, p140);
    end;

    local u144 = nil;

    local function refresh() -- Line: 945
        -- upvalues: u107 (ref), TextLabel (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret2 (ref), u127 (ref), u106 (ref), WorldNames (ref), TextBox (copy), button2 (copy), u80 (copy), TextLabel6 (copy), button6 (copy), u85 (copy), button4 (copy), u82 (copy), button5 (copy), u84 (copy), Color3_fromRGB_ret8 (ref), ImageLabel (copy), u83 (copy), button3 (copy), u81 (copy), u78 (copy), Color3_fromRGB_ret11 (ref), u79 (copy), u125 (ref), GuiService (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret9 (ref)
        local v145;

        if u107 == nil then
            v145 = false;
        else
            v145 = u107 ~= "";
        end;

        if v145 then
            TextLabel.Text = "! " .. u107;
            TextLabel.TextColor3 = Color3_fromRGB_ret6;
        else
            TextLabel.TextColor3 = Color3_fromRGB_ret2;

            if u127 == "empty" then
                TextLabel.Text = "Type a world name below, or tap a world to enter!";
            elseif u127 == "new" then
                TextLabel.Text = "Hit Enter or click \'Create World\' to make this world!";
            elseif u127 == "existing" then
                TextLabel.Text = "Hit Enter or click \'Enter World\' to enter this world!";
            else
                TextLabel.Text = "Hit Enter or click \'Enter World\' to visit or create this world!";
            end;
        end;

        local v146 = not u106 and WorldNames.Enterable(TextBox.Text);
        button2.Visible = not u106 and TextBox.Text ~= "";
        button2.Interactable = not u106;
        u80.paint();
        TextLabel6.Text = u127 == "new" and "Create World" or "Enter World";
        button6.Interactable = v146;
        TextLabel6:SetAttribute("TextHidden", u106);
        u85.paint();
        button4.Interactable = not u106;
        u82.paint();
        button5.Interactable = not u106;
        local v147;

        if u106 then
            v147 = Color3_fromRGB_ret8;
        else
            v147 = Color3_fromRGB_ret2;
        end;

        u84.ImageColor3 = v147;
        ImageLabel.ImageTransparency = u106 and 0.55 or 0.22;
        u83.paint();
        button3.Interactable = not u106;
        u81.paint();

        if u106 then
            u78.ImageColor3 = Color3_fromRGB_ret11;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret8;

            return;
        end;

        if not u125 and GuiService.SelectedObject ~= TextBox then
            u78.ImageColor3 = Color3_fromRGB_ret9;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret2;

            return;
        end;

        u78.ImageColor3 = Color3_fromRGB_ret10;
        u79.Color = Color3_fromRGB_ret12;
        u79.Thickness = 2;
        u79.Transparency = 0;
        TextBox.TextColor3 = Color3_fromRGB_ret2;
    end;

    local u148 = (-1 / 0);
    local u149 = 1;

    local function selectorZoom() -- Line: 991
        -- upvalues: u148 (ref)
        local v150 = (os.clock() - u148) / 0.7;

        return (1 - math.clamp(v150, 0, 1)) ^ 4 * 0.07 + 1;
    end;

    local u151 = {};
    local u157 = RunService.PreRender:Connect(function(p152) -- Line: 997
        -- upvalues: u148 (ref), UIScale (copy), u149 (ref), u106 (ref), u104 (ref), u121 (ref), u103 (ref), u105 (ref), WorldLoadingView (ref), u88 (copy), u89 (copy), ScreenGui (copy), root (copy), ScreenGui2 (copy), u39 (copy), GuiService (ref), Frame2 (copy), Frame5 (copy), u110 (ref), u34 (copy), u102 (ref), WorldSelectorView (ref), u151 (ref), u101 (ref)
        if os.clock() - u148 <= 0.75 then
            local v153 = (os.clock() - u148) / 0.7;
            UIScale.Scale = u149 * ((1 - math.clamp(v153, 0, 1)) ^ 4 * 0.07 + 1);
        end;

        if u106 and u104 then
            local v154 = -(os.clock() - u103) / 1.8;
            local v155 = (u121 <= 0.12 and 0.04 or u121) + (u121 > 0.12 and 0.1 or 0.08) * (1 - math.exp(v154));
            local v156 = u105 and "Syncing inventory from previous server..." or (u121 > 0.12 and "Preparing world..." or "Joining the world");
            WorldLoadingView.report(u88, v155, v156);
            WorldLoadingView.report(u89, v155, v156);
        end;

        if ScreenGui.Enabled and root.Visible then
            WorldLoadingView.step(u88, p152);
        end;

        if ScreenGui2.Enabled then
            WorldLoadingView.step(u89, p152);
        end;

        if u39 and (ScreenGui.Enabled and not GuiService.ReducedMotionEnabled) then
            u39(os.clock());
        end;

        if not (ScreenGui.Enabled and Frame2.Visible) or (u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true)) then
            return;
        end;

        u102 = u102 + p152;
        WorldSelectorView.animate(u151, u102, u101);
    end);
    ScreenGui.Destroying:Once(function() -- Line: 1017
        -- upvalues: u157 (copy)
        u157:Disconnect();
    end);
    local u158 = { {
            key = "all",
            popoverLabel = "All Categories",
            desktopPill = "Filter World Categories",
            compactPill = "Filter",
            emptyTitle = "No worlds yet",
            emptyBody = "Type any world name above and press Enter World to visit or create it."
        }, {
            key = "top",
            popoverLabel = "Top Worlds",
            desktopPill = "Filter: Top Worlds",
            compactPill = "Filter: Top",
            emptyTitle = "No top worlds yet",
            emptyBody = "Type any world name above and press Enter World to visit or create it."
        }, {
            key = "owned",
            popoverLabel = "Your Worlds",
            desktopPill = "Filter: Your Worlds",
            compactPill = "Filter: Yours",
            emptyTitle = "No locked worlds yet",
            emptyBody = "Place a World Lock inside any world to pin it here for one-tap travel."
        }, {
            key = "recent",
            popoverLabel = "Recently Visited",
            desktopPill = "Filter: Recently Visited",
            compactPill = "Filter: Recent",
            emptyTitle = "No recent worlds yet",
            emptyBody = "Worlds you visit during your travels will appear here in order."
        } };
    local u159 = {};
    local u160 = { "all", "top", "owned", "recent" };

    for _, v in ipairs(u158) do
        u159[v.key] = v;
    end;

    local function filterButtonCaption(p161) -- Line: 1065
        -- upvalues: u159 (copy), u99 (ref), u158 (copy)
        local v162 = u159[u99] or u158[1];

        if p161 == "landscape" or p161 == "phone" then
            return v162.compactPill;
        end;

        return v162.desktopPill;
    end;

    local u163 = {};
    local u164 = nil;
    local u165 = { "B", "D", "F", "G", "H", "K", "L", "M", "N", "P", "R", "S", "T", "V", "W", "Z" };
    local u166 = { "A", "E", "I", "O", "U" };
    local u167 = { "L", "N", "R", "S", "T", "X" };
    local Random_new_ret = Random.new();

    local function generateRandomWorldName() -- Line: 1092
        -- upvalues: Random_new_ret (copy), u167 (copy), u165 (copy), u166 (copy), WorldNames (ref), isKnownWorld (copy), TextBox (copy)
        local v168 = "KAVELOR";

        for i = 1, 20 do
            local v169 = Random_new_ret:NextInteger(0, 1) == 0 and 7 or 8;
            local table_create_ret = table.create(v169);
            local _ = i;
            local v170 = "";

            for i2 = 1, v169 do
                local v171;

                if i2 % 2 == 1 then
                    local v172;

                    if i2 == v169 then
                        v172 = u167;
                    else
                        v172 = u165;
                    end;

                    local v173 = v172[Random_new_ret:NextInteger(1, #v172)];

                    if v173 == v170 then
                        v170 = v172[Random_new_ret:NextInteger(1, #v172) % #v172 + 1];
                    else
                        v170 = v173;
                    end;

                    table_create_ret[i2] = v170;
                    v171 = i2;
                else
                    table_create_ret[i2] = u166[Random_new_ret:NextInteger(1, #u166)];
                    v171 = i2;
                end;
            end;

            v168 = table.concat(table_create_ret);

            if WorldNames.Valid(v168) and (not isKnownWorld(v168) and v168 ~= TextBox.Text) then
                return v168;
            end;
        end;

        return v168;
    end;

    local function layoutPopover() -- Line: 1122
        -- upvalues: DialogMotion (ref), u86 (copy), ScreenGui (copy), GuiService (ref), StarlightChrome (ref), WorldSelectorView (ref), button3 (copy), ScrollingFrame2 (copy)
        if DialogMotion.IsAnimating(u86) then
            return;
        end;

        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local Y = GuiService:GetGuiInset().Y;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local math_max_ret = math.max(0, InsetArea2.Min.X - InsetArea.Min.X);
        local math_max_ret2 = math.max(0, InsetArea.Max.X - InsetArea2.Max.X);
        local math_max_ret3 = math.max(0, InsetArea.Max.Y - InsetArea2.Max.Y);
        local RIM_LEFT = StarlightChrome.RIM_LEFT;
        local RIM_TOP = StarlightChrome.RIM_TOP;
        local RIM_RIGHT = StarlightChrome.RIM_RIGHT;
        local RIM_BOTTOM = StarlightChrome.RIM_BOTTOM;
        local _, v174 = WorldSelectorView.stageBounds(AbsoluteSize, Y);
        local math_min_ret = math.min(276, v174);
        local v175 = AbsoluteSize.X >= 680 and 4 or Y + 4;
        local v176 = AbsoluteSize.Y - math_max_ret3 - 8;
        local math_max_ret4 = math.max(120, v176 - v175);
        local v177 = RIM_TOP + RIM_BOTTOM + 16 + 309;
        local math_min_ret2 = math.min(v177, math_max_ret4);
        local Offset = button3.Position.X.Offset;
        local Offset2 = button3.Position.Y.Offset;
        local Offset3 = button3.Size.X.Offset;
        local Offset4 = button3.Size.Y.Offset;
        local v178 = math_max_ret + 8;
        local math_max_ret5 = math.max(v178, AbsoluteSize.X - math_max_ret2 - 8 - math_min_ret);
        local math_clamp_ret = math.clamp(Offset + Offset3 - math_min_ret, v178, math_max_ret5);
        local math_max_ret6 = math.max(v175, v176 - math_min_ret2);
        local math_clamp_ret2 = math.clamp(Offset2 + Offset4 + 6, v175, math_max_ret6);
        u86.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
        u86.Size = UDim2.fromOffset(math_min_ret, math_min_ret2);
        ScrollingFrame2.Position = UDim2.fromOffset(RIM_LEFT + 12, RIM_TOP + 8);
        ScrollingFrame2.Size = UDim2.new(1, -(RIM_LEFT + RIM_RIGHT + 24), 1, -(RIM_TOP + RIM_BOTTOM + 16));
        ScrollingFrame2.CanvasSize = UDim2.fromOffset(0, 309);
        ScrollingFrame2.ScrollingEnabled = math_min_ret2 < v177;
        ScrollingFrame2.ScrollBarThickness = math_min_ret2 < v177 and 3 or 0;
    end;

    u139 = function(p179: boolean?) -- Line: 1164
        -- upvalues: u130 (ref), u86 (copy), u87 (copy), DialogMotion (ref), TextButton2 (copy), GuiService (ref), button3 (copy), UserInputService (ref)
        if not u130 then
            return;
        end;

        u130 = false;
        u86.Interactable = false;
        u87.Parent = nil;
        DialogMotion.Close(u86);
        TextButton2.Visible = false;

        if p179 then
            if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u86) then
                GuiService.SelectedObject = button3;

                return;
            end;

            local v180 = button3;

            if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
                GuiService.SelectedObject = v180;
            end;
        end;
    end;

    local function syncPopoverRows() -- Line: 1180
        -- upvalues: u163 (copy)
        for _, v in pairs(u163) do
            v.paint();
        end;
    end;

    local function openPopover() -- Line: 1186
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), TextBox (copy), u163 (copy), layoutPopover (copy), u130 (ref), TextButton2 (copy), u86 (copy), u87 (copy), DialogMotion (ref), Frame2 (copy), u99 (ref), GuiService (ref), button3 (copy), UserInputService (ref)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        TextBox:ReleaseFocus();

        for _, v in pairs(u163) do
            v.paint();
        end;

        layoutPopover();
        u130 = true;
        TextButton2.Visible = true;
        u86.Interactable = true;
        u87.Parent = nil;
        DialogMotion.Open(u86, {
            onDone = function() -- Line: 1196, Name: onDone
                -- upvalues: layoutPopover (ref), u87 (ref), Frame2 (ref)
                layoutPopover();
                u87.Parent = Frame2;
            end
        });
        local v181 = u163[u99] or u163.all;

        if v181 and (GuiService.SelectedObject == button3 or UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled) then
            GuiService.SelectedObject = v181.button;
        end;
    end;

    local function setFilter(p182: string, p183: boolean?) -- Line: 1206
        -- upvalues: u159 (copy), u99 (ref), u81 (copy), u4 (ref), u6 (ref), GameAudio (ref), ScrollingFrame (copy), u163 (copy), u144 (ref), u164 (ref)
        local v184 = not u159[p182] and "all" or p182;
        local v185 = u99 ~= v184;
        u99 = v184;
        local v186;

        if u99 == "all" then
            v186 = u4;
        else
            v186 = u6;
        end;

        u81.setColors(v186);

        if v185 then
            if p183 then
                GameAudio.Play("InventorySelect");
            end;

            ScrollingFrame.CanvasPosition = Vector2.zero;
        end;

        for _, v in pairs(u163) do
            v.paint();
        end;

        if u144 then
            u144();
        end;

        u164();
    end;

    for i, v in ipairs(u158) do
        local TextButton3 = Instance.new("TextButton");
        TextButton3.Name = "FilterOption_" .. v.key;
        TextButton3.LayoutOrder = i;
        TextButton3.AutoButtonColor = false;
        TextButton3.BorderSizePixel = 0;
        TextButton3.BackgroundColor3 = Primary;
        TextButton3.BackgroundTransparency = 1;
        TextButton3.Size = UDim2.new(1, 0, 0, 46);
        TextButton3.Text = "";
        TextButton3.Selectable = true;
        TextButton3.SelectionOrder = i;
        TextButton3.ZIndex = 25;
        TextButton3.Parent = ScrollingFrame2;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = TextButton3;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = HomeGold;
        UIStroke.Thickness = 2;
        UIStroke.Enabled = false;
        UIStroke.Parent = TextButton3;
        local TextLabel7 = Instance.new("TextLabel");
        TextLabel7.Name = "Check";
        TextLabel7.BackgroundTransparency = 1;
        TextLabel7.BorderSizePixel = 0;
        TextLabel7.Position = UDim2.fromOffset(10, 0);
        TextLabel7.Size = UDim2.fromOffset(20, 46);
        TextLabel7.FontFace = WorldSelectorView.Bold;
        TextLabel7.Text = "✓";
        TextLabel7.TextSize = 16;
        TextLabel7.TextColor3 = HomeGold;
        TextLabel7.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel7.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel7.Visible = false;
        TextLabel7.ZIndex = 25;
        TextLabel7.Parent = TextButton3;
        WorldSelectorView.shadowText(TextLabel7, 2);
        local TextLabel8 = Instance.new("TextLabel");
        TextLabel8.Name = "Title";
        TextLabel8.BackgroundTransparency = 1;
        TextLabel8.BorderSizePixel = 0;
        TextLabel8.Position = UDim2.fromOffset(10, 0);
        TextLabel8.Size = UDim2.new(1, -58, 1, 0);
        TextLabel8.FontFace = WorldSelectorView.Bold;
        TextLabel8.Text = v.popoverLabel;
        TextLabel8.TextSize = 16;
        TextLabel8.TextColor3 = Color3_fromRGB_ret2;
        TextLabel8.TextXAlignment = Enum.TextXAlignment.Left;
        TextLabel8.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel8.TextTruncate = Enum.TextTruncate.AtEnd;
        TextLabel8.ZIndex = 25;
        TextLabel8.Parent = TextButton3;
        WorldSelectorView.shadowText(TextLabel8, 2);
        local TextLabel9 = Instance.new("TextLabel");
        TextLabel9.Name = "Count";
        TextLabel9.BackgroundTransparency = 1;
        TextLabel9.BorderSizePixel = 0;
        TextLabel9.Position = UDim2.new(1, -50, 0, 0);
        TextLabel9.Size = UDim2.fromOffset(40, 46);
        TextLabel9.FontFace = WorldSelectorView.Semi;
        TextLabel9.Text = "";
        TextLabel9.TextSize = 14;
        TextLabel9.TextColor3 = Color3_fromRGB_ret14;
        TextLabel9.TextStrokeTransparency = 1;
        TextLabel9.TextXAlignment = Enum.TextXAlignment.Right;
        TextLabel9.TextYAlignment = Enum.TextYAlignment.Center;
        TextLabel9.ZIndex = 25;
        TextLabel9.Parent = TextButton3;
        local u187 = {
            hovered = false,
            held = false,
            key = v.key,
            button = TextButton3,
            check = TextLabel7,
            title = TextLabel8,
            count = TextLabel9,
            stroke = UIStroke,

            paint = function() -- Line: 1304, Name: paint
            end
        };

        function u187.paint() -- Line: 1306
            -- upvalues: u99 (ref), v (copy), GuiService (ref), TextButton3 (copy), TextLabel7 (copy), TextLabel8 (copy), UIStroke (copy), u187 (copy), Pressed2 (ref), Pressed (ref), Primary (ref), Hover (ref)
            local v188 = u99 == v.key;
            local v189 = GuiService.SelectedObject == TextButton3;
            TextLabel7.Visible = v188;
            TextLabel8.Position = UDim2.fromOffset(v188 and 28 or 10, 0);
            TextLabel8.Size = UDim2.new(1, v188 and -74 or -56, 1, 0);
            UIStroke.Enabled = v189;

            if u187.held then
                TextButton3.BackgroundColor3 = Pressed2;
                TextButton3.BackgroundTransparency = 0;

                return;
            end;

            if not v188 then
                if not (u187.hovered or v189) then
                    TextButton3.BackgroundTransparency = 1;

                    return;
                end;

                TextButton3.BackgroundColor3 = Hover;
                TextButton3.BackgroundTransparency = 0;

                return;
            end;

            local v190;

            if u187.hovered or v189 then
                v190 = Pressed;
            else
                v190 = Primary;
            end;

            TextButton3.BackgroundColor3 = v190;
            TextButton3.BackgroundTransparency = 0;
        end;

        u163[v.key] = u187;
        TextButton3.MouseEnter:Connect(function() -- Line: 1328
            -- upvalues: u187 (copy)
            u187.hovered = true;
            u187.paint();
        end);
        TextButton3.MouseLeave:Connect(function() -- Line: 1329
            -- upvalues: u187 (copy)
            u187.hovered = false;
            u187.held = false;
            u187.paint();
        end);
        TextButton3.SelectionGained:Connect(u187.paint);
        TextButton3.SelectionLost:Connect(u187.paint);
        TextButton3.InputBegan:Connect(function(p191) -- Line: 1332
            -- upvalues: u187 (copy)
            if p191.UserInputType == Enum.UserInputType.MouseButton1 or p191.UserInputType == Enum.UserInputType.Touch then
                u187.held = true;
                u187.paint();
            end;
        end);
        TextButton3.InputEnded:Connect(function(p192) -- Line: 1338
            -- upvalues: u187 (copy)
            if p192.UserInputType == Enum.UserInputType.MouseButton1 or p192.UserInputType == Enum.UserInputType.Touch then
                u187.held = false;
                u187.paint();
            end;
        end);
        TextButton3.Activated:Connect(function() -- Line: 1344
            -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), u99 (ref), v (copy), GameAudio (ref), setFilter (copy), u139 (ref)
            if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
                return;
            end;

            if u99 == v.key then
                GameAudio.Play("Click");
            end;

            setFilter(v.key, true);
            u139(true);
        end);
        u187.paint();
    end;

    local v193 = frame(ScrollingFrame2, "Divider", Color3.new(0, 0, 0), 1);
    v193.LayoutOrder = 5;
    v193.Size = UDim2.new(1, 0, 0, 9);
    v193.ZIndex = 25;
    local v194 = frame(v193, "Line", Color3_fromRGB_ret15, 0.55);
    v194.AnchorPoint = Vector2.new(0, 0.5);
    v194.Position = UDim2.new(0, 4, 0.5, 0);
    v194.Size = UDim2.new(1, -8, 0, 1);
    v194.ZIndex = 25;

    local function makePopoverAction(p195: string, p196: string, p197: number, p198: number, u199: function) -- Line: 1364
        -- upvalues: Secondary (ref), WorldSelectorView (ref), Color3_fromRGB_ret2 (ref), ScrollingFrame2 (copy), HomeGold (ref), GuiService (ref), Pressed2 (ref), Hover (ref), u106 (ref), Frame5 (copy), u110 (ref), u34 (copy)
        local TextButton3 = Instance.new("TextButton");
        TextButton3.Name = p195;
        TextButton3.LayoutOrder = p197;
        TextButton3.AutoButtonColor = false;
        TextButton3.BorderSizePixel = 0;
        TextButton3.BackgroundColor3 = Secondary;
        TextButton3.BackgroundTransparency = 0;
        TextButton3.Size = UDim2.new(1, 0, 0, 46);
        TextButton3.FontFace = WorldSelectorView.Bold;
        TextButton3.Text = p196;
        TextButton3.TextSize = 16;
        TextButton3.TextColor3 = Color3_fromRGB_ret2;
        TextButton3.TextXAlignment = Enum.TextXAlignment.Center;
        TextButton3.TextYAlignment = Enum.TextYAlignment.Center;
        TextButton3.Selectable = true;
        TextButton3.SelectionOrder = p198;
        TextButton3.ZIndex = 25;
        TextButton3.Parent = ScrollingFrame2;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0, 6);
        UICorner.Parent = TextButton3;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
        UIStroke.Color = HomeGold;
        UIStroke.Thickness = 2;
        UIStroke.Enabled = false;
        UIStroke.Parent = TextButton3;
        WorldSelectorView.shadowText(TextButton3, 2);
        local u200 = false;
        local u201 = false;

        local function paint() -- Line: 1395
            -- upvalues: GuiService (ref), TextButton3 (copy), UIStroke (copy), u201 (ref), Pressed2 (ref), u200 (ref), Hover (ref), Secondary (ref)
            local v202 = GuiService.SelectedObject == TextButton3;
            UIStroke.Enabled = v202;

            if u201 then
                TextButton3.BackgroundColor3 = Pressed2;

                return;
            end;

            if u200 or v202 then
                TextButton3.BackgroundColor3 = Hover;

                return;
            end;

            TextButton3.BackgroundColor3 = Secondary;
        end;

        TextButton3.MouseEnter:Connect(function() -- Line: 1406
            -- upvalues: u200 (ref), GuiService (ref), TextButton3 (copy), UIStroke (copy), u201 (ref), Pressed2 (ref), Hover (ref), Secondary (ref)
            u200 = true;
            local v203 = GuiService.SelectedObject == TextButton3;
            UIStroke.Enabled = v203;

            if u201 then
                TextButton3.BackgroundColor3 = Pressed2;

                return;
            end;

            if u200 or v203 then
                TextButton3.BackgroundColor3 = Hover;

                return;
            end;

            TextButton3.BackgroundColor3 = Secondary;
        end);
        TextButton3.MouseLeave:Connect(function() -- Line: 1407
            -- upvalues: u200 (ref), u201 (ref), GuiService (ref), TextButton3 (copy), UIStroke (copy), Pressed2 (ref), Hover (ref), Secondary (ref)
            u200 = false;
            u201 = false;
            local v204 = GuiService.SelectedObject == TextButton3;
            UIStroke.Enabled = v204;

            if u201 then
                TextButton3.BackgroundColor3 = Pressed2;

                return;
            end;

            if u200 or v204 then
                TextButton3.BackgroundColor3 = Hover;

                return;
            end;

            TextButton3.BackgroundColor3 = Secondary;
        end);
        TextButton3.SelectionGained:Connect(paint);
        TextButton3.SelectionLost:Connect(paint);
        TextButton3.InputBegan:Connect(function(p205) -- Line: 1410
            -- upvalues: u201 (ref), GuiService (ref), TextButton3 (copy), UIStroke (copy), Pressed2 (ref), u200 (ref), Hover (ref), Secondary (ref)
            if p205.UserInputType == Enum.UserInputType.MouseButton1 or p205.UserInputType == Enum.UserInputType.Touch then
                u201 = true;
                local v206 = GuiService.SelectedObject == TextButton3;
                UIStroke.Enabled = v206;

                if u201 then
                    TextButton3.BackgroundColor3 = Pressed2;

                    return;
                end;

                if u200 or v206 then
                    TextButton3.BackgroundColor3 = Hover;

                    return;
                end;

                TextButton3.BackgroundColor3 = Secondary;
            end;
        end);
        TextButton3.InputEnded:Connect(function(p207) -- Line: 1416
            -- upvalues: u201 (ref), GuiService (ref), TextButton3 (copy), UIStroke (copy), Pressed2 (ref), u200 (ref), Hover (ref), Secondary (ref)
            if p207.UserInputType == Enum.UserInputType.MouseButton1 or p207.UserInputType == Enum.UserInputType.Touch then
                u201 = false;
                local v208 = GuiService.SelectedObject == TextButton3;
                UIStroke.Enabled = v208;

                if u201 then
                    TextButton3.BackgroundColor3 = Pressed2;

                    return;
                end;

                if u200 or v208 then
                    TextButton3.BackgroundColor3 = Hover;

                    return;
                end;

                TextButton3.BackgroundColor3 = Secondary;
            end;
        end);
        TextButton3.Activated:Connect(function() -- Line: 1422
            -- upvalues: u106 (ref), Frame5 (ref), u110 (ref), u34 (ref), u199 (copy)
            if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
                return;
            end;

            u199();
        end);
        local v209 = GuiService.SelectedObject == TextButton3;
        UIStroke.Enabled = v209;

        if u201 then
            TextButton3.BackgroundColor3 = Pressed2;
        elseif u200 or v209 then
            TextButton3.BackgroundColor3 = Hover;
        else
            TextButton3.BackgroundColor3 = Secondary;
        end;

        return TextButton3;
    end;

    makePopoverAction("RefreshList", "Refresh List", 6, 5, function() -- Line: 1430
        -- upvalues: GameAudio (ref), u131 (ref), u35 (copy), u139 (ref)
        GameAudio.Play("Click");
        local os_clock_ret = os.clock();

        if os_clock_ret - u131 >= 0.8 then
            u131 = os_clock_ret;
            u35:FireServer("Directory");
        end;

        u139(true);
    end);
    makePopoverAction("RandomName", "Random Name", 7, 6, function() -- Line: 1440
        -- upvalues: GameAudio (ref), generateRandomWorldName (copy), u107 (ref), TextBox (copy), scheduleLookup (copy), refresh (copy), u139 (ref)
        GameAudio.Play("Click");
        local v210 = generateRandomWorldName();
        u107 = nil;
        TextBox.Text = v210;
        scheduleLookup(v210, true);
        refresh();
        u139(false);
    end);

    local function collectCategories() -- Line: 1451
        -- upvalues: u97 (ref), WorldNames (ref), RiftRankConfig (ref)
        local v211 = {};
        local v212 = {};

        for _, v in ipairs(u97.Active or {}) do
            if typeof(v) == "table" and (typeof(v.Name) == "string" and WorldNames.Enterable(v.Name)) then
                local v213 = tonumber(v.Count) or 0;
                v211[v.Name] = math.max(v211[v.Name] or 0, v213);
                table.insert(v212, {
                    Name = v.Name,
                    Count = v213
                });
            end;
        end;

        table.sort(v212, function(p214: table, p215: table) -- Line: 1462
            local v216 = p214.Count or 0;
            local v217 = p215.Count or 0;

            if v216 == v217 then
                return p214.Name < p215.Name;
            end;

            return v217 < v216;
        end);
        local v218 = WorldNames.Rift or RiftRankConfig.HUB_WORLD;
        local v219 = v211[WorldNames.Start] or (typeof(u97.StartCount) ~= "number" and 0 or u97.StartCount);
        local v220 = v211[WorldNames.Delve] or (typeof(u97.DelveCount) ~= "number" and 0 or u97.DelveCount);
        local v221 = v211[v218] or (typeof(u97.RiftCount) ~= "number" and 0 or u97.RiftCount);
        v211[WorldNames.Start] = v219;
        v211[WorldNames.Delve] = v220;
        v211[v218] = v221;
        local u222 = {};
        local u223 = {};

        local function addTop(p224: string, p225: number) -- Line: 1482
            -- upvalues: u223 (copy), u222 (copy)
            local string_upper_ret = string.upper(p224);

            if u223[string_upper_ret] then
                return;
            end;

            u223[string_upper_ret] = true;
            table.insert(u222, {
                Name = p224,
                Count = p225
            });
        end;

        local v226 = false;
        local v227 = false;
        local v228 = false;

        for i = 1, math.min(#v212, 8) do
            local string_upper_ret = string.upper(v212[i].Name);
            v226 = string_upper_ret == WorldNames.Start and true or v226;
            v227 = string_upper_ret == WorldNames.Delve and true or v227;
            local v229;

            if string_upper_ret == v218 then
                v229 = i;
                v228 = true;
            else
                v229 = i;
            end;
        end;

        local v230 = 8 - ((v226 and 0 or 1) + (v227 and 0 or 1) + (v228 and 0 or 1));

        for _, v in ipairs(v212) do
            if v230 <= #u222 then
                break;
            end;

            local Name = v.Name;
            local v231 = v.Count or 0;
            local string_upper_ret = string.upper(Name);

            if not u223[string_upper_ret] then
                u223[string_upper_ret] = true;
                table.insert(u222, {
                    Name = Name,
                    Count = v231
                });
            end;
        end;

        if not u223[WorldNames.Start] and #u222 < 8 then
            local Start = WorldNames.Start;
            local string_upper_ret = string.upper(Start);

            if not u223[string_upper_ret] then
                u223[string_upper_ret] = true;
                table.insert(u222, {
                    Name = Start,
                    Count = v219
                });
            end;
        end;

        if not u223[WorldNames.Delve] and #u222 < 8 then
            local Delve = WorldNames.Delve;
            local string_upper_ret = string.upper(Delve);

            if not u223[string_upper_ret] then
                u223[string_upper_ret] = true;
                table.insert(u222, {
                    Name = Delve,
                    Count = v220
                });
            end;
        end;

        if not u223[v218] and #u222 < 8 then
            local string_upper_ret = string.upper(v218);

            if not u223[string_upper_ret] then
                u223[string_upper_ret] = true;
                table.insert(u222, {
                    Name = v218,
                    Count = v221
                });
            end;
        end;

        for _, v in ipairs(u97.Today or {}) do
            if #u222 >= 8 then
                break;
            end;

            if typeof(v) == "table" and (typeof(v.Name) == "string" and WorldNames.Enterable(v.Name)) then
                local v232 = v211[v.Name] or (tonumber(v.Count) or 0);
                local Name = v.Name;
                local string_upper_ret = string.upper(Name);

                if not u223[string_upper_ret] then
                    u223[string_upper_ret] = true;
                    table.insert(u222, {
                        Name = Name,
                        Count = v232
                    });
                end;
            end;
        end;

        local v233 = {};
        local v234 = {};
        local v235;

        if typeof(u97.Home) == "string" then
            v235 = u97.Home;
        else
            v235 = nil;
        end;

        for _, v in ipairs(u97.Owned or {}) do
            if typeof(v) == "table" and (typeof(v.Name) == "string" and WorldNames.Enterable(v.Name)) then
                local string_upper_ret = string.upper(v.Name);

                if not v234[string_upper_ret] then
                    v234[string_upper_ret] = true;
                    local v236 = v211[v.Name] or (tonumber(v.Count) or 0);
                    table.insert(v233, {
                        Name = v.Name,
                        Count = v236
                    });
                end;
            end;
        end;

        if v235 then
            for i, v in ipairs(v233) do
                if i > 1 and v.Name == v235 then
                    local table_remove_ret = table.remove(v233, i);
                    table.insert(v233, 1, table_remove_ret);
                    break;
                end;
            end;
        end;

        local v237 = {};
        local v238 = {};

        for _, v in ipairs(u97.Recent or {}) do
            if #v237 >= 12 then
                break;
            end;

            if typeof(v) == "table" and (typeof(v.Name) == "string" and WorldNames.Enterable(v.Name)) then
                local string_upper_ret = string.upper(v.Name);

                if not v238[string_upper_ret] then
                    v238[string_upper_ret] = true;
                    local v239 = v211[v.Name] or (tonumber(v.Count) or 0);
                    table.insert(v237, {
                        Name = v.Name,
                        Count = v239
                    });
                end;
            end;
        end;

        return {
            top = u222,
            owned = v233,
            recent = v237,
            home = v235
        };
    end;

    local function syncPopoverCounts(p240: table) -- Line: 1569
        -- upvalues: u163 (copy), u98 (ref)
        local v241 = {};

        for _, v in ipairs({ p240.top, p240.owned, p240.recent }) do
            for _, v2 in ipairs(v) do
                v241[string.upper(v2.Name)] = true;
            end;
        end;

        local v242 = 0;

        for _ in pairs(v241) do
            v242 = v242 + 1;
        end;

        local v243 = {
            all = v242,
            top = #p240.top,
            owned = #p240.owned,
            recent = #p240.recent
        };

        for i, v in pairs(u163) do
            v.count.Text = not u98 and "..." or tostring(v243[i] or 0);
            v.paint();
        end;
    end;

    u164 = function() -- Line: 1588
        -- upvalues: collectCategories (copy), syncPopoverCounts (copy), u100 (ref), u132 (ref), UserInputService (ref), u98 (ref), u151 (ref), WorldSelectorView (ref), ScrollingFrame (copy), u101 (ref), u111 (ref), u99 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret16 (ref), Color3_fromRGB_ret17 (ref), Color3_fromRGB_ret18 (ref), HomeEmerald (ref), Primary2 (ref), Color3_fromRGB_ret19 (ref), Hover2 (ref), Color3_fromRGB_ret20 (ref), Pressed3 (ref), HomeGold (ref), Secondary2 (ref), Color3_fromRGB_ret21 (ref), Color3_fromRGB_ret22 (ref), u159 (copy), u158 (copy), setFilter (copy)
        local v244 = collectCategories();
        syncPopoverCounts(v244);
        local v245;

        if u100 == "desktop" or u100 == "tablet" then
            v245 = u132;
        else
            v245 = nil;
        end;

        local v246 = UserInputService.TouchEnabled or (u100 == "phone" and true or u100 == "landscape");

        if not u98 then
            u151 = WorldSelectorView.renderFloaters(ScrollingFrame, {}, u101, u111, {
                loading = true,
                firstHeaderMinH = v245,
                touchMode = v246
            });

            return;
        end;

        local v247 = {};
        local v248 = u99 ~= "all";

        if (not v248 or u99 == "top") and #v244.top > 0 then
            table.insert(v247, {
                Header = "Top Worlds:",
                Name = "",
                Size = 24,
                Color = Color3_fromRGB_ret2
            });

            for _, v in ipairs(v244.top) do
                local v249 = v.Count or 0;
                local v250 = {
                    Size = 26,
                    Name = v.Name,
                    Count = v249,
                    Suffix = v249 <= 0 and "" or string.format(" (%d)", v249),
                    Color = Color3_fromRGB_ret16,
                    HoverColor = Color3_fromRGB_ret17,
                    PressColor = Color3_fromRGB_ret18,
                    TextColor = Color3_fromRGB_ret2,
                    FocusColor = Color3_fromRGB_ret2
                };
                table.insert(v247, v250);
            end;
        end;

        if (not v248 or u99 == "owned") and #v244.owned > 0 then
            table.insert(v247, {
                Header = "Your Worlds:",
                Name = "",
                Size = 24,
                Color = Color3_fromRGB_ret2
            });

            for _, v in ipairs(v244.owned) do
                local v251;

                if v244.home == nil then
                    v251 = false;
                else
                    v251 = v.Name == v244.home;
                end;

                local v252 = v.Count or 0;
                local v253;

                if v251 and v252 > 0 then
                    v253 = string.format(" (%d) · Home", v252);
                else
                    v253 = v251 and " · Home" or (v252 <= 0 and "" or string.format(" (%d)", v252));
                end;

                local v254 = {
                    Size = 26,
                    Name = v.Name,
                    Count = v252,
                    Suffix = v253
                };
                local v255;

                if v251 then
                    v255 = HomeEmerald;
                else
                    v255 = Primary2;
                end;

                v254.Color = v255;
                local v256;

                if v251 then
                    v256 = Color3_fromRGB_ret19;
                else
                    v256 = Hover2;
                end;

                v254.HoverColor = v256;
                local v257;

                if v251 then
                    v257 = Color3_fromRGB_ret20;
                else
                    v257 = Pressed3;
                end;

                v254.PressColor = v257;
                local v258;

                if v251 then
                    v258 = HomeGold;
                else
                    v258 = nil;
                end;

                v254.RimColor = v258;
                v254.RimThickness = v251 and 1.5 or nil;
                v254.TextColor = Color3_fromRGB_ret2;
                v254.FocusColor = Color3_fromRGB_ret2;
                v254.IsHome = v251;
                table.insert(v247, v254);
            end;
        end;

        if (not v248 or u99 == "recent") and #v244.recent > 0 then
            table.insert(v247, {
                Header = "Recently Visited:",
                Name = "",
                Size = 24,
                Color = Color3_fromRGB_ret2
            });

            for _, v in ipairs(v244.recent) do
                local v259 = v.Count or 0;
                local v260 = {
                    Size = 26,
                    Name = v.Name,
                    Count = v259,
                    Suffix = v259 <= 0 and "" or string.format(" (%d)", v259),
                    Color = Secondary2,
                    HoverColor = Color3_fromRGB_ret21,
                    PressColor = Color3_fromRGB_ret22,
                    TextColor = Color3_fromRGB_ret2,
                    FocusColor = Color3_fromRGB_ret2
                };
                table.insert(v247, v260);
            end;
        end;

        local v261 = u159[u99] or u158[1];
        u151 = WorldSelectorView.renderFloaters(ScrollingFrame, v247, u101, u111, {
            baseSelectionOrder = 10,
            singleCategory = v248,
            emptyTitle = v261.emptyTitle,
            emptyBody = v261.emptyBody,
            onResetFilter = v248 and function() -- Line: 1675
                -- upvalues: setFilter (ref)
                setFilter("all", true);
            end or nil,
            firstHeaderMinH = v245,
            touchMode = v246
        });
    end;

    local u263 = WotwView.Spotlight(Frame2, ScrollingFrame, u49, function(p262) -- Line: 1682
        -- upvalues: u111 (ref)
        u111(p262);
    end, function() -- Line: 1684
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), u139 (ref), u33 (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        u139(false);
        require(script.Parent.EventsPanel).Get(u34, u33).Open("wotw");
    end, function() -- Line: 1688
        -- upvalues: u144 (ref), u164 (ref)
        u144();
        u164();
    end);

    u144 = function() -- Line: 1693
        -- upvalues: ScreenGui (copy), GuiService (ref), u55 (ref), u54 (ref), WorldSelectorView (ref), u48 (copy), u52 (copy), u56 (ref), u57 (ref), u100 (ref), u101 (ref), UserInputService (ref), TextLabel4 (copy), u159 (copy), u99 (ref), u158 (copy), TextLabel2 (copy), TextService (ref), GothamBold (ref), TextLabel (copy), u78 (copy), TextBox (copy), button2 (copy), TextLabel3 (copy), button4 (copy), UITextSizeConstraint (copy), TextLabel5 (copy), button5 (copy), u84 (copy), ImageLabel (copy), button6 (copy), UITextSizeConstraint2 (copy), TextLabel6 (copy), button3 (copy), u132 (ref), ScrollingFrame (copy), u263 (copy), u130 (ref), layoutPopover (copy), u51 (copy), u49 (copy), u67 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local Y = GuiService:GetGuiInset().Y;
        local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
        local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
        local math_max_ret = math.max(0, InsetArea.Max.Y - InsetArea2.Max.Y);
        local v264;

        if u55 == nil then
            v264 = u54 == "collapsed" and 0 or (u54 == "expanded" and 9999 or nil);
        else
            v264 = u55;
        end;

        local v265, v266 = WorldSelectorView.layoutConsole(AbsoluteSize, Y, u48, u52, v264);
        u56 = v266;

        if u55 ~= nil then
            local math_round_ret = math.round(u55);
            u55 = math.clamp(math_round_ret, 0, v266.maxH);
        end;

        local v267;

        if u55 == nil then
            if u54 == "collapsed" then
                v267 = 0;
            elseif u54 == "expanded" then
                v267 = u56.maxH;
            else
                v267 = u56.compactH;
            end;
        else
            local math_round_ret = math.round(u55);
            v267 = math.clamp(math_round_ret, 0, u56.maxH);
        end;

        u57 = v267;
        local v268, v269, v270, v271 = WorldSelectorView.stageBounds(AbsoluteSize, Y);
        u100 = v270;
        u101 = v271;
        local Y2 = AbsoluteSize.Y;
        local v272 = UserInputService.TouchEnabled or (v270 == "phone" and true or v270 == "landscape");
        local v273 = u159[u99] or u158[1];
        local v274;

        if v270 == "landscape" or v270 == "phone" then
            v274 = v273.compactPill;
        else
            v274 = v273.desktopPill;
        end;

        TextLabel4.Text = v274;
        TextLabel2.Visible = true;

        if v270 == "desktop" then
            local math_round_ret = math.round(Y2 * 0.04);
            local math_clamp_ret = math.clamp(math_round_ret, 22, 34);
            local math_round_ret2 = math.round(Y2 * 0.034);
            local math_clamp_ret2 = math.clamp(math_round_ret2, 17, 28);
            local math_round_ret3 = math.round(Y2 * 0.1);
            local math_clamp_ret3 = math.clamp(math_round_ret3, 50, 78);
            local math_round_ret4 = math.round(math_clamp_ret3 * 0.52);
            local math_clamp_ret4 = math.clamp(math_round_ret4, 24, 40);
            local X = TextService:GetTextSize(TextLabel2.Text, math_clamp_ret4, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret = math.ceil(X);
            local v275 = math.ceil(math_ceil_ret) + 16;
            local v276 = v268 + v275 + 12;
            local math_max_ret2 = math.max(200, v269 - v275 - 12);
            local v277 = math.round(v269 * 0.87) - (v275 + 12);
            local math_max_ret3 = math.max(260, v277);
            local math_min_ret = math.min(math_max_ret2, math_max_ret3);
            local v278 = v265 + 4;
            local v279 = v278 + math_clamp_ret + 3;
            TextLabel2.Position = UDim2.fromOffset(v268, v279);
            TextLabel2.Size = UDim2.fromOffset(v275, math_clamp_ret3);
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.TextSize = math_clamp_ret4;
            TextLabel.Position = UDim2.fromOffset(v276, v278);
            TextLabel.Size = UDim2.fromOffset(math.max(120, v268 + v269 - v276), math_clamp_ret);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextWrapped = false;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.TextSize = math_clamp_ret2;
            u78.Position = UDim2.fromOffset(v276, v279);
            u78.Size = UDim2.fromOffset(math_min_ret, math_clamp_ret3);
            TextBox.Position = UDim2.fromOffset(18, -2);
            TextBox.Size = UDim2.new(1, -66, 1, -2);
            local math_round_ret5 = math.round(math_clamp_ret3 * 0.54);
            TextBox.TextSize = math.clamp(math_round_ret5, 24, 42);
            local math_round_ret6 = math.round(math_clamp_ret3 * 0.6);
            local math_clamp_ret5 = math.clamp(math_round_ret6, 34, 46);
            button2.Size = UDim2.fromOffset(math_clamp_ret5, math_clamp_ret5);
            button2.Position = UDim2.new(1, -12, 0.5, -1);
            local math_round_ret7 = math.round(math_clamp_ret5 * 0.62);
            TextLabel3.TextSize = math.clamp(math_round_ret7, 20, 28);
            local math_round_ret8 = math.round(Y2 * 0.155);
            local math_clamp_ret6 = math.clamp(math_round_ret8, 74, 122);
            local v280 = AbsoluteSize.Y - math_max_ret - math_clamp_ret6;
            local math_round_ret9 = math.round(Y2 * 0.016);
            local v281 = v280 - math.clamp(math_round_ret9, 8, 16);
            local math_round_ret10 = math.round(v269 * 0.22);
            local math_round_ret11 = math.round(v269 * 0.425);
            local math_round_ret12 = math.round(math_clamp_ret6 * 1.08);
            local math_clamp_ret7 = math.clamp(math_round_ret12, 82, 134);
            local v282 = v268 + math_round_ret10 + math.floor((v269 - math_round_ret10 - math_round_ret11 - math_clamp_ret7) / 2);
            local math_round_ret13 = math.round(math_clamp_ret6 * 0.58);
            local math_clamp_ret8 = math.clamp(math_round_ret13, 32, 66);
            local math_round_ret14 = math.round(math_clamp_ret6 * 0.62);
            local math_clamp_ret9 = math.clamp(math_round_ret14, 42, 76);
            button4.Position = UDim2.fromOffset(v268, v281);
            button4.Size = UDim2.fromOffset(math_round_ret10, math_clamp_ret6);
            UITextSizeConstraint.MaxTextSize = math_clamp_ret8;
            TextLabel5.TextSize = math_clamp_ret8;
            button5.Position = UDim2.fromOffset(v282, v281);
            button5.Size = UDim2.fromOffset(math_clamp_ret7, math_clamp_ret6);
            u84.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            ImageLabel.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            button6.Position = UDim2.fromOffset(v268 + v269 - math_round_ret11, v281);
            button6.Size = UDim2.fromOffset(math_round_ret11, math_clamp_ret6);
            UITextSizeConstraint2.MaxTextSize = math_clamp_ret8;
            TextLabel6.TextSize = math_clamp_ret8;
            local math_round_ret15 = math.round(Y2 * 0.052);
            local math_clamp_ret10 = math.clamp(math_round_ret15, v272 and 44 or 36, 46);
            local math_round_ret16 = math.round(math_clamp_ret10 * 0.5);
            local math_clamp_ret11 = math.clamp(math_round_ret16, 16, 22);
            local X2 = TextService:GetTextSize(TextLabel4.Text, math_clamp_ret11, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret2 = math.ceil(X2);
            local v283 = math.ceil(math_ceil_ret2) + 28;
            local math_clamp_ret12 = math.clamp(v283, 170, 290);
            local v284 = v279 + math_clamp_ret3 + 8;
            TextLabel4.TextSize = math_clamp_ret11;
            button3.Position = UDim2.fromOffset(v268 + v269 - math_clamp_ret12, v284);
            button3.Size = UDim2.fromOffset(math_clamp_ret12, math_clamp_ret10);
            u132 = math_clamp_ret10;
            ScrollingFrame.Position = UDim2.fromOffset(v268, v284);
            ScrollingFrame.Size = UDim2.fromOffset(v269, (math.max(96, v281 - 8 - v284)));
        elseif v270 == "tablet" then
            local math_round_ret = math.round(Y2 * 0.036);
            local math_clamp_ret = math.clamp(math_round_ret, 20, 30);
            local math_round_ret2 = math.round(Y2 * 0.03);
            local math_clamp_ret2 = math.clamp(math_round_ret2, 16, 24);
            local math_round_ret3 = math.round(Y2 * 0.09);
            local math_clamp_ret3 = math.clamp(math_round_ret3, 48, 66);
            local math_round_ret4 = math.round(math_clamp_ret3 * 0.48);
            local math_clamp_ret4 = math.clamp(math_round_ret4, 22, 32);
            local X = TextService:GetTextSize(TextLabel2.Text, math_clamp_ret4, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret = math.ceil(X);
            local v285 = math.ceil(math_ceil_ret) + 12;
            local v286 = v268 + v285 + 10;
            local math_max_ret2 = math.max(180, v269 - v285 - 10);
            local v287 = v265 + 4;
            local v288 = v287 + math_clamp_ret + 3;
            TextLabel2.Position = UDim2.fromOffset(v268, v288);
            TextLabel2.Size = UDim2.fromOffset(v285, math_clamp_ret3);
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Right;
            TextLabel2.TextSize = math_clamp_ret4;
            TextLabel.Position = UDim2.fromOffset(v286, v287);
            TextLabel.Size = UDim2.fromOffset(math.max(120, v268 + v269 - v286), math_clamp_ret);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextWrapped = false;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.TextSize = math_clamp_ret2;
            u78.Position = UDim2.fromOffset(v286, v288);
            u78.Size = UDim2.fromOffset(math_max_ret2, math_clamp_ret3);
            TextBox.Position = UDim2.fromOffset(16, -2);
            TextBox.Size = UDim2.new(1, -62, 1, -2);
            local math_round_ret5 = math.round(math_clamp_ret3 * 0.52);
            TextBox.TextSize = math.clamp(math_round_ret5, 22, 34);
            local math_round_ret6 = math.round(math_clamp_ret3 * 0.62);
            local math_clamp_ret5 = math.clamp(math_round_ret6, 34, 42);
            button2.Size = UDim2.fromOffset(math_clamp_ret5, math_clamp_ret5);
            button2.Position = UDim2.new(1, -10, 0.5, -1);
            local math_round_ret7 = math.round(math_clamp_ret5 * 0.62);
            TextLabel3.TextSize = math.clamp(math_round_ret7, 20, 26);
            local math_round_ret8 = math.round(Y2 * 0.145);
            local math_clamp_ret6 = math.clamp(math_round_ret8, 68, 100);
            local v289 = AbsoluteSize.Y - math_max_ret - math_clamp_ret6;
            local math_round_ret9 = math.round(Y2 * 0.015);
            local v290 = v289 - math.clamp(math_round_ret9, 8, 14);
            local math_round_ret10 = math.round(v269 * 0.23);
            local math_round_ret11 = math.round(v269 * 0.45);
            local math_round_ret12 = math.round(math_clamp_ret6 * 1.06);
            local math_clamp_ret7 = math.clamp(math_round_ret12, 74, 108);
            local v291 = v268 + math_round_ret10 + math.floor((v269 - math_round_ret10 - math_round_ret11 - math_clamp_ret7) / 2);
            local math_round_ret13 = math.round(math_clamp_ret6 * 0.56);
            local math_clamp_ret8 = math.clamp(math_round_ret13, 28, 56);
            local math_round_ret14 = math.round(math_clamp_ret6 * 0.62);
            local math_clamp_ret9 = math.clamp(math_round_ret14, 40, 64);
            button4.Position = UDim2.fromOffset(v268, v290);
            button4.Size = UDim2.fromOffset(math_round_ret10, math_clamp_ret6);
            UITextSizeConstraint.MaxTextSize = math_clamp_ret8;
            TextLabel5.TextSize = math_clamp_ret8;
            button5.Position = UDim2.fromOffset(v291, v290);
            button5.Size = UDim2.fromOffset(math_clamp_ret7, math_clamp_ret6);
            u84.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            ImageLabel.Size = UDim2.fromOffset(math_clamp_ret9, math_clamp_ret9);
            button6.Position = UDim2.fromOffset(v268 + v269 - math_round_ret11, v290);
            button6.Size = UDim2.fromOffset(math_round_ret11, math_clamp_ret6);
            UITextSizeConstraint2.MaxTextSize = math_clamp_ret8;
            TextLabel6.TextSize = math_clamp_ret8;
            local math_round_ret15 = math.round(Y2 * 0.052);
            local math_clamp_ret10 = math.clamp(math_round_ret15, v272 and 44 or 36, 46);
            local math_round_ret16 = math.round(math_clamp_ret10 * 0.48);
            local math_clamp_ret11 = math.clamp(math_round_ret16, 16, 20);
            local X2 = TextService:GetTextSize(TextLabel4.Text, math_clamp_ret11, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret2 = math.ceil(X2);
            local v292 = math.ceil(math_ceil_ret2) + 28;
            local math_clamp_ret12 = math.clamp(v292, 160, 270);
            local v293 = v288 + math_clamp_ret3 + 8;
            TextLabel4.TextSize = math_clamp_ret11;
            button3.Position = UDim2.fromOffset(v268 + v269 - math_clamp_ret12, v293);
            button3.Size = UDim2.fromOffset(math_clamp_ret12, math_clamp_ret10);
            u132 = math_clamp_ret10;
            ScrollingFrame.Position = UDim2.fromOffset(v268, v293);
            ScrollingFrame.Size = UDim2.fromOffset(v269, (math.max(96, v290 - 8 - v293)));
        elseif v270 == "landscape" then
            local v294 = v265 + 2;
            local v295 = v294 + 18 + 2;
            local X = TextService:GetTextSize(TextLabel2.Text, 18, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret = math.ceil(X);
            local v296 = math.ceil(math_ceil_ret) + 8;
            local X2 = TextService:GetTextSize(TextLabel4.Text, 16, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret2 = math.ceil(X2);
            local v297 = math.ceil(math_ceil_ret2) + 24;
            local math_clamp_ret = math.clamp(v297, 116, 166);
            local v298 = v268 + v296 + 8;
            local math_max_ret2 = math.max(160, v269 - v296 - 8 - 10 - math_clamp_ret);
            TextLabel2.Position = UDim2.fromOffset(v268, v295);
            TextLabel2.Size = UDim2.fromOffset(v296, 46);
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextSize = 18;
            TextLabel.Position = UDim2.fromOffset(v298, v294);
            TextLabel.Size = UDim2.fromOffset(math.max(120, v268 + v269 - v298), 18);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextWrapped = false;
            TextLabel.TextTruncate = Enum.TextTruncate.AtEnd;
            TextLabel.TextSize = 14;
            u78.Position = UDim2.fromOffset(v298, v295);
            u78.Size = UDim2.fromOffset(math_max_ret2, 46);
            TextBox.Position = UDim2.fromOffset(14, -2);
            TextBox.Size = UDim2.new(1, -54, 1, -2);
            TextBox.TextSize = 24;
            button2.Size = UDim2.fromOffset(34, 34);
            button2.Position = UDim2.new(1, -8, 0.5, -1);
            TextLabel3.TextSize = 20;
            TextLabel4.TextSize = 16;
            button3.Position = UDim2.fromOffset(v268 + v269 - math_clamp_ret, v295);
            button3.Size = UDim2.fromOffset(math_clamp_ret, 46);
            u132 = 0;
            local math_round_ret = math.round(Y2 * 0.165);
            local math_clamp_ret2 = math.clamp(math_round_ret, 58, 70);
            local v299 = AbsoluteSize.Y - math_max_ret - math_clamp_ret2 - 6;
            local math_round_ret2 = math.round(v269 * 0.24);
            local math_round_ret3 = math.round(v269 * 0.46);
            local math_round_ret4 = math.round(math_clamp_ret2 * 1.08);
            local math_clamp_ret3 = math.clamp(math_round_ret4, 62, 76);
            local v300 = v268 + math_round_ret2 + math.floor((v269 - math_round_ret2 - math_round_ret3 - math_clamp_ret3) / 2);
            local math_round_ret5 = math.round(math_clamp_ret2 * 0.56);
            local math_clamp_ret4 = math.clamp(math_round_ret5, 24, 38);
            local math_round_ret6 = math.round(math_clamp_ret2 * 0.62);
            local math_clamp_ret5 = math.clamp(math_round_ret6, 36, 44);
            button4.Position = UDim2.fromOffset(v268, v299);
            button4.Size = UDim2.fromOffset(math_round_ret2, math_clamp_ret2);
            UITextSizeConstraint.MaxTextSize = math_clamp_ret4;
            TextLabel5.TextSize = math_clamp_ret4;
            button5.Position = UDim2.fromOffset(v300, v299);
            button5.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret2);
            u84.Size = UDim2.fromOffset(math_clamp_ret5, math_clamp_ret5);
            ImageLabel.Size = UDim2.fromOffset(math_clamp_ret5, math_clamp_ret5);
            button6.Position = UDim2.fromOffset(v268 + v269 - math_round_ret3, v299);
            button6.Size = UDim2.fromOffset(math_round_ret3, math_clamp_ret2);
            UITextSizeConstraint2.MaxTextSize = math_clamp_ret4;
            TextLabel6.TextSize = math_clamp_ret4;
            local v301 = v295 + 46 + 6;
            ScrollingFrame.Position = UDim2.fromOffset(v268, v301);
            ScrollingFrame.Size = UDim2.fromOffset(v269, (math.max(88, v299 - 6 - v301)));
        else
            local v302 = v265 + 6;
            local X = TextService:GetTextSize(TextLabel4.Text, 16, GothamBold, Vector2.new(2048, 100)).X;
            local math_ceil_ret = math.ceil(X);
            local v303 = math.ceil(math_ceil_ret) + 24;
            local math_clamp_ret = math.clamp(v303, 108, 184);
            TextLabel4.TextSize = 16;
            button3.Position = UDim2.fromOffset(v268 + v269 - math_clamp_ret, v302);
            button3.Size = UDim2.fromOffset(math_clamp_ret, 46);
            u132 = 0;
            TextLabel2.Position = UDim2.fromOffset(v268, v302);
            TextLabel2.Size = UDim2.fromOffset(math.max(100, v269 - math_clamp_ret - 8), 46);
            TextLabel2.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel2.TextSize = 22;
            local v304 = v302 + 46 + 4;
            TextLabel.Position = UDim2.fromOffset(v268, v304);
            TextLabel.Size = UDim2.fromOffset(v269, 30);
            TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
            TextLabel.TextWrapped = true;
            TextLabel.TextTruncate = Enum.TextTruncate.None;
            TextLabel.TextSize = 15;
            local v305 = v304 + 30 + 4;
            u78.Position = UDim2.fromOffset(v268, v305);
            u78.Size = UDim2.fromOffset(v269, 54);
            TextBox.Position = UDim2.fromOffset(16, -2);
            TextBox.Size = UDim2.new(1, -60, 1, -2);
            TextBox.TextSize = 26;
            button2.Size = UDim2.fromOffset(38, 38);
            button2.Position = UDim2.new(1, -10, 0.5, -1);
            TextLabel3.TextSize = 22;
            local v306 = AbsoluteSize.Y - math_max_ret - 68 - 8;
            local math_round_ret = math.round(v269 * 0.27);
            local math_clamp_ret2 = math.clamp(math_round_ret, 96, 126);
            local math_max_ret2 = math.max(150, v269 - math_clamp_ret2 - 68 - 20);
            button4.Position = UDim2.fromOffset(v268, v306);
            button4.Size = UDim2.fromOffset(math_clamp_ret2, 68);
            UITextSizeConstraint.MaxTextSize = 36;
            TextLabel5.TextSize = 36;
            button5.Position = UDim2.fromOffset(v268 + math_clamp_ret2 + 10, v306);
            button5.Size = UDim2.fromOffset(68, 68);
            u84.Size = UDim2.fromOffset(42, 42);
            ImageLabel.Size = UDim2.fromOffset(42, 42);
            button6.Position = UDim2.fromOffset(v268 + math_clamp_ret2 + 10 + 68 + 10, v306);
            button6.Size = UDim2.fromOffset(math_max_ret2, 68);
            UITextSizeConstraint2.MaxTextSize = 36;
            TextLabel6.TextSize = 36;
            local v307 = v305 + 54 + 10;
            ScrollingFrame.Position = UDim2.fromOffset(v268, v307);
            ScrollingFrame.Size = UDim2.fromOffset(v269, (math.max(120, v306 - 10 - v307)));
        end;

        if v270 == "desktop" or v270 == "tablet" then
            local Offset = button3.Size.X.Offset;
            local math_floor_ret = math.floor(v269 * 0.32);
            local math_min_ret = math.min(Offset, math_floor_ret);
            local v308 = v268 + v269 - math_min_ret;
            button3.Size = UDim2.fromOffset(math_min_ret, u78.Size.Y.Offset);
            button3.Position = UDim2.fromOffset(v308, u78.Position.Y.Offset);
            u78.Size = UDim2.fromOffset(v308 - u78.Position.X.Offset - 10, u78.Size.Y.Offset);
            u132 = 0;
        end;

        u263.Layout(v270);

        if u130 then
            layoutPopover();
        end;

        local Y3 = u51.AbsoluteContentSize.Y;
        local Y4 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y3);

        if not u67 then
            return;
        end;

        u49.CanvasPosition = Vector2.new(0, (math.max(0, Y3 - Y4)));
    end;

    local function resize() -- Line: 2007
        -- upvalues: ScreenGui (copy), u61 (ref), u63 (ref), u62 (ref), GuiService (ref), Frame3 (copy), u149 (ref), UIScale (copy), u148 (ref), u144 (ref), WorldLoadingView (ref), u88 (copy), u100 (ref), u66 (ref), refreshLog (copy), u164 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        local Y = GuiService:GetGuiInset().Y;
        local math_max_ret = math.max(1, AbsoluteSize.Y - Y);
        local math_min_ret = math.min(AbsoluteSize.X / 680, math_max_ret / 470, 1);
        Frame3.Position = UDim2.new(0.5, 0, 0, Y + math_max_ret / 2);
        Frame3.Size = UDim2.fromOffset(680, 470);
        u149 = math_min_ret;
        local v309 = (os.clock() - u148) / 0.7;
        UIScale.Scale = u149 * ((1 - math.clamp(v309, 0, 1)) ^ 4 * 0.07 + 1);
        u144();
        WorldLoadingView.layout(u88, AbsoluteSize);
        local v310;

        if u100 == "phone" or AbsoluteSize.Y < 460 then
            local v311 = math.min(AbsoluteSize.X, AbsoluteSize.Y) * 0.046;
            local math_round_ret = math.round(v311);
            v310 = math.clamp(math_round_ret, 16, 20);
        else
            local math_round_ret = math.round(AbsoluteSize.Y * 0.031);
            v310 = math.clamp(math_round_ret, 20, 25);
        end;

        if u66 ~= v310 then
            u66 = v310;
            refreshLog();
        end;

        u164();
    end;

    local function setBusy(p312: boolean, p313: boolean?) -- Line: 2031
        -- upvalues: u106 (ref), u139 (ref), u129 (ref), u133 (ref), u134 (ref), u61 (ref), u63 (ref), u62 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), u105 (ref), u121 (ref), u34 (copy), u110 (ref), u103 (ref), u104 (ref), WorldLoadingView (ref), u88 (copy), WorldNames (ref), TextBox (copy), GuiService (ref), Frame3 (copy), Frame (copy), root (copy), hideOverlay (copy), refresh (copy)
        if u106 == p312 and p312 then
            return;
        end;

        u106 = p312;

        if p312 then
            u139(false);

            if u129 then
                task.cancel(u129);
                u129 = nil;
            end;

            u133 = nil;
            u134 = nil;

            if u61 then
                u61:Cancel();
                u61 = nil;
            end;

            if u63 then
                u63:Disconnect();
                u63 = nil;
            end;

            if u62 then
                u62:Destroy();
                u62 = nil;
            end;

            if u58 ~= nil then
                u58 = nil;

                if u58 == nil then
                    if u59 or u60 then
                        u52.ImageColor3 = Color3_fromRGB_ret25;
                    else
                        u52.ImageColor3 = Color3_new_ret;
                    end;
                else
                    u52.ImageColor3 = Color3_fromRGB_ret26;
                end;
            end;
        else
            u105 = false;
            u121 = 0.12;
        end;

        u34:SetAttribute("WorldSelectorActive", u110);

        if p312 then
            u103 = os.clock();
            u104 = true;

            if p313 then
                WorldLoadingView.set(u88, true);
            else
                u121 = 0.12;
                local begin = WorldLoadingView.begin;
                local v314;

                if WorldNames.Enterable(TextBox.Text) then
                    v314 = TextBox.Text;
                else
                    v314 = nil;
                end;

                begin(u88, v314, "Entering World", true);
                WorldLoadingView.set(u88, false);
                WorldLoadingView.fade(u88, true, 0.22);
            end;

            TextBox:ReleaseFocus();
            GuiService.SelectedObject = nil;
        end;

        Frame3.Visible = not p312;
        Frame.Visible = not p312 or u110;
        u88.backdrop.Visible = not u110;
        root.BackgroundTransparency = p312 and 0 or 1;
        root.Visible = p312;
        TextBox.TextEditable = not p312;

        if not p312 then
            hideOverlay();
        end;

        refresh();
    end;

    local function close() -- Line: 2071
        -- upvalues: WotwView (ref), u139 (ref), u129 (ref), u133 (ref), u134 (ref), u61 (ref), u63 (ref), u62 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), TextBox (copy), u110 (ref), Frame2 (copy), u34 (copy), GuiService (ref), ScreenGui (copy)
        WotwView.CloseZoom();
        u139(false);

        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;

        u133 = nil;
        u134 = nil;

        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        if u58 ~= nil then
            u58 = nil;

            if u58 == nil then
                if u59 or u60 then
                    u52.ImageColor3 = Color3_fromRGB_ret25;
                else
                    u52.ImageColor3 = Color3_new_ret;
                end;
            else
                u52.ImageColor3 = Color3_fromRGB_ret26;
            end;
        end;

        u59 = false;
        u60 = false;

        if u58 == nil then
            if u59 or u60 then
                u52.ImageColor3 = Color3_fromRGB_ret25;
            else
                u52.ImageColor3 = Color3_new_ret;
            end;
        else
            u52.ImageColor3 = Color3_fromRGB_ret26;
        end;

        TextBox:ReleaseFocus();
        u110 = false;
        Frame2.Visible = false;
        u34:SetAttribute("WorldSelectorActive", false);

        if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(ScreenGui) then
            GuiService.SelectedObject = nil;
        end;

        ScreenGui.Enabled = false;
        u34:SetAttribute("WorldMenuOpen", false);
        u34:SetAttribute("WorldExitZoom", nil);
    end;

    local function show() -- Line: 2094
        -- upvalues: u61 (ref), u63 (ref), u62 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), u54 (ref), u55 (ref), u56 (ref), ScreenGui (copy), u37 (copy), u34 (copy), resize (copy)
        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        if u58 ~= nil then
            u58 = nil;

            if u58 == nil then
                if u59 or u60 then
                    u52.ImageColor3 = Color3_fromRGB_ret25;
                else
                    u52.ImageColor3 = Color3_new_ret;
                end;
            else
                u52.ImageColor3 = Color3_fromRGB_ret26;
            end;
        end;

        u59 = false;
        u60 = false;

        if u58 == nil then
            if u59 or u60 then
                u52.ImageColor3 = Color3_fromRGB_ret25;
            else
                u52.ImageColor3 = Color3_new_ret;
            end;
        else
            u52.ImageColor3 = Color3_fromRGB_ret26;
        end;

        if u54 == "expanded" then
            u54 = "compact";
            u55 = nil;
        elseif u55 ~= nil and u55 > u56.compactH then
            u54 = "compact";
            u55 = nil;
        end;

        if not ScreenGui.Enabled then
            u37();
        end;

        u34:SetAttribute("WorldMenuOpen", true);
        ScreenGui.Enabled = true;
        resize();

        if ScreenGui.AbsoluteSize.X < 1 or ScreenGui.AbsoluteSize.Y < 1 then
            task.defer(function() -- Line: 2112
                -- upvalues: ScreenGui (ref), resize (ref)
                if ScreenGui.Enabled then
                    resize();
                end;
            end);
        end;
    end;

    local function fadeTo(p315: number, p316: number) -- Line: 2118
        -- upvalues: u108 (ref), Frame5 (copy), TweenService (ref), GuiService (ref), Color3_fromRGB_ret27 (copy)
        if u108 then
            u108:Cancel();
        end;

        Frame5.Visible = true;
        Frame5.Active = true;
        local v317 = TweenService:Create(Frame5, TweenInfo.new(GuiService.ReducedMotionEnabled and 0 or p316, Enum.EasingStyle.Quad), {
            BackgroundTransparency = p315
        });
        u108 = v317;
        v317:Play();

        if v317.Completed:Wait() ~= Enum.PlaybackState.Completed then
            return false;
        end;

        if p315 == 1 then
            Frame5.Active = false;
            Frame5.Visible = false;
            Frame5.BackgroundColor3 = Color3_fromRGB_ret27;
        end;

        return true;
    end;

    local function open(p318: string?, p319: number?, p320: string?) -- Line: 2136
        -- upvalues: u113 (ref), u120 (ref), GuiService (ref), u148 (ref), u139 (ref), u133 (ref), u134 (ref), u109 (ref), u34 (copy), hideOverlay (copy), u110 (ref), u40 (copy), DialogMotion (ref), Frame2 (copy), show (copy), u263 (copy), u106 (ref), u105 (ref), u121 (ref), Frame3 (copy), Frame (copy), u88 (copy), root (copy), TextBox (copy), refresh (copy), WorldNames (ref), ScrollingFrame (copy), u107 (ref), scheduleLookup (copy), u164 (ref), u45 (ref), u68 (ref), u38 (copy), Players (ref), refreshLog (copy), u35 (copy), Frame5 (copy), fadeTo (copy), Color3_fromRGB_ret27 (copy), button6 (copy), UserInputService (ref)
        local v321 = u113 == "transition";
        u113 = "selector";
        u120 = false;

        if v321 and not GuiService.ReducedMotionEnabled then
            u148 = os.clock();
        end;

        u139(false);
        u133 = nil;
        u134 = nil;
        u109 = nil;
        u34:SetAttribute("WorldExitZoom", nil);
        hideOverlay();
        u34:SetAttribute("TravelZoomIn", nil);
        u34:SetAttribute("TravelZoomOut", nil);
        u34:SetAttribute("TravelZoomOutFrom", nil);
        u110 = true;

        if u40.Visible then
            u40.Interactable = false;
            DialogMotion.Close(u40);
        end;

        Frame2.Visible = true;
        show();
        u263.Refresh();
        local _ = u106 == false;
        u106 = false;
        u105 = false;
        u121 = 0.12;
        u34:SetAttribute("WorldSelectorActive", u110);
        Frame3.Visible = true;
        Frame.Visible = true;
        u88.backdrop.Visible = not u110;
        root.BackgroundTransparency = 1;
        root.Visible = false;
        TextBox.TextEditable = true;
        hideOverlay();
        refresh();

        if not p320 then
            if TextBox.Text == "" then
                p320 = WorldNames.Start;
            else
                p320 = TextBox.Text;
            end;
        end;

        TextBox.Text = p320;
        ScrollingFrame.CanvasPosition = Vector2.zero;
        u107 = p318;
        scheduleLookup(TextBox.Text, true);
        refresh();
        u164();

        if u45 and not u68 then
            u68 = true;
            u38.Write(string.format("Welcome to `5FireflyTopia`o, `w%s`o.", u45));
            local Attribute = game:GetService("ReplicatedStorage"):GetAttribute("SeasonalEventLogin");

            if typeof(Attribute) == "string" and Attribute ~= "" then
                for _, v in ipairs(string.split(Attribute, "\n")) do
                    u38.Write(v);
                end;
            end;
        end;

        local Attribute = workspace:GetAttribute("OnlineAll");
        local Write = u38.Write;
        local string_format = string.format;
        local v322;

        if typeof(Attribute) == "number" then
            local v323 = #Players:GetPlayers();
            v322 = math.max(Attribute, v323);
        else
            v322 = #Players:GetPlayers();
        end;

        Write(string_format("Where would you like to go? (`w%d `oonline)", v322));
        refreshLog(true);
        u35:FireServer("Directory");

        if Frame5.Visible then
            local v324 = fadeTo(1, 0.28);
            Frame5.BackgroundColor3 = Color3_fromRGB_ret27;

            if not v324 then
                return;
            end;
        end;

        local v325 = button6;

        if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
            GuiService.SelectedObject = v325;
        end;
    end;

    local function enterFromTitle() -- Line: 2188
        -- upvalues: u113 (ref), u112 (ref), fadeTo (copy), open (copy), Frame5 (copy), Color3_fromRGB_ret27 (copy), u33 (copy), ReplicatedStorage (ref), u118 (ref), u116 (ref), WorldNames (ref), u38 (copy), u117 (ref), u110 (ref), u106 (ref), u34 (copy), u111 (ref), ServerHopScreen (ref)
        u113 = "transition";
        u112.playOutro();

        if not fadeTo(0, 0.24) then
            return;
        end;

        u112.hideMenu();
        open();
        Frame5.BackgroundColor3 = Color3_fromRGB_ret27;
        local v326 = os.clock() + 4;

        while u33:GetAttribute("TutorialChecked") ~= true and os.clock() < v326 do
            task.wait(0.1);
        end;

        local v327 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Tutorial");

        if u33:GetAttribute("TutorialPending") == true and (v327 and v327:IsA("RemoteEvent")) then
            u118 = nil;
            u116 = true;
            v327:FireServer("Begin");

            return;
        end;

        local v328 = u118;
        u118 = nil;
        local Attribute = u33:GetAttribute("ResumeWorld");

        if v328 or (u116 or (typeof(Attribute) ~= "string" or not WorldNames.Enterable(Attribute))) then
            Attribute = v328;
        else
            u38.Write(string.format("Reconnecting you to `w%s`o...", Attribute));
        end;

        u116 = true;

        if Attribute then
            local u329 = u117;
            task.spawn(function() -- Line: 2223
                -- upvalues: u110 (ref), u117 (ref), u329 (copy), u106 (ref), Frame5 (ref), u34 (ref), u111 (ref), Attribute (ref), ServerHopScreen (ref)
                local v330 = os.clock() + 210;

                while os.clock() < v330 and (u110 and u117 == u329) do
                    if not (u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true)) then
                        u111(Attribute);

                        return;
                    end;

                    task.wait(0.2);
                end;

                ServerHopScreen.Release(false);
            end);
        end;
    end;

    local function enterFromHop() -- Line: 2240
        -- upvalues: u112 (ref), ServerHopScreen (ref), u118 (ref), u45 (ref), u68 (ref), u38 (copy), u33 (copy), ReplicatedStorage (ref), u119 (ref), u116 (ref), u113 (ref), open (copy), u121 (ref), u120 (ref), u110 (ref), u34 (copy), Frame2 (copy), u40 (copy), show (copy), u117 (ref), TextBox (copy), u107 (ref), WorldLoadingView (ref), u88 (copy), setBusy (copy), u36 (copy)
        u112.hideMenu();
        ServerHopScreen.Update(0.58, "Preparing world...", u118);

        if u45 and not u68 then
            u68 = true;
            u38.Write(string.format("Welcome to `5FireflyTopia`o, `w%s`o.", u45));
            local Attribute = game:GetService("ReplicatedStorage"):GetAttribute("SeasonalEventLogin");

            if typeof(Attribute) == "string" and Attribute ~= "" then
                for _, v in ipairs(string.split(Attribute, "\n")) do
                    u38.Write(v);
                end;
            end;
        end;

        local v331 = os.clock() + 2;

        while u33:GetAttribute("TutorialChecked") ~= true and os.clock() < v331 do
            task.wait(0.05);
        end;

        local v332 = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Tutorial");

        if u33:GetAttribute("TutorialPending") == true and (v332 and v332:IsA("RemoteEvent")) then
            u118 = nil;
            u119 = false;
            u116 = true;
            u113 = "selector";
            v332:FireServer("Begin");
            ServerHopScreen.Release(false);

            return;
        end;

        local v333 = u118;
        u118 = nil;
        u116 = true;

        if not v333 then
            u119 = false;
            open();
            ServerHopScreen.Release(false);

            return;
        end;

        local v334 = ServerHopScreen.Snapshot();
        local v335 = typeof(v334.progress) ~= "number" and 0.58 or v334.progress;
        u121 = math.clamp(v335, 0.48, 0.72);
        u120 = true;
        u110 = false;
        u34:SetAttribute("WorldSelectorActive", false);
        Frame2.Visible = false;
        u40.Visible = false;
        show();
        u117 = u117 + 1;
        TextBox.Text = v333;
        u107 = nil;
        WorldLoadingView.continueFrom(u88, v333, "Entering World", {
            stage = "Preparing world...",
            tipIndex = v334.tipIndex,
            progress = u121,
            playerName = u45 or v334.playerName
        });
        setBusy(true, true);
        u36:FireServer("Enter", v333);
    end;

    local function showIdentity(p336: string?) -- Line: 2295
        -- upvalues: u113 (ref), u110 (ref), u34 (copy), Frame2 (copy), Frame3 (copy), show (copy), u41 (copy), u45 (ref), u47 (ref), u42 (copy), u46 (ref), u43 (copy), u44 (copy), InventoryChrome (ref), u40 (copy), DialogMotion (ref), UserInputService (ref), GuiService (ref)
        local v337 = u113 ~= "identity";
        u113 = "identity";
        u110 = false;
        u34:SetAttribute("WorldSelectorActive", false);
        Frame2.Visible = false;
        Frame3.Visible = true;
        show();
        local v338;

        if u45 then
            v338 = "Signed in as " .. u45;
        else
            v338 = u47 and "Choose your FireflyID" or "Welcome to FireflyTopia";
        end;

        u41.Text = v338;
        u42.Visible = u47 and u45 == nil;
        u42.TextEditable = not u46;
        u43.Text = p336 or (u45 and "Continue to the world menu." or (u47 and "Use 3 to 20 letters or numbers." or ""));
        u44.Text = u46 and "Please wait…" or ((u47 or u45) and "Continue" or "Try again");
        u44.Interactable = not u46;
        local v339;

        if u46 then
            v339 = InventoryChrome.ButtonColors.Disabled;
        else
            v339 = InventoryChrome.ButtonColors.Primary;
        end;

        u44.BackgroundColor3 = v339;

        if v337 then
            u40.Interactable = true;
            DialogMotion.Open(u40);
        end;

        if not u46 then
            local v340;

            if u42.Visible then
                v340 = u42;
            else
                v340 = u44;
            end;

            if UserInputService.GamepadEnabled and not UserInputService.KeyboardEnabled then
                GuiService.SelectedObject = v340;
            end;
        end;
    end;

    local function submitIdentity() -- Line: 2319
        -- upvalues: u46 (ref), u113 (ref), u40 (copy), u45 (ref), open (copy), u42 (copy), u47 (ref), TopianNames (ref), showIdentity (copy), u35 (copy)
        if u46 or (u113 ~= "identity" or not u40.Visible) then
            return;
        end;

        if u45 then
            open();

            return;
        end;

        local Text = u42.Text;

        if u47 and not TopianNames.Valid(Text) then
            showIdentity("Use 3 to 20 letters or numbers.");

            return;
        end;

        u46 = true;
        u42:ReleaseFocus();
        showIdentity(u47 and "Checking your FireflyID…" or "Looking up your FireflyID…");

        if not u47 then
            Text = nil;
        end;

        u35:FireServer(u47 and "Register" or "Identity", Text);
    end;

    local function animateExit(p341: number, p342: vector?) -- Line: 2336
        -- upvalues: u109 (ref), showOverlay (copy), u34 (copy), show (copy), Frame3 (copy), Frame (copy), root (copy), fadeTo (copy), u36 (copy), GameAudio (ref)
        u109 = p341;

        if not p342 then
            GameAudio.Play("WorldLeave");
            show();
            Frame3.Visible = false;
            Frame.Visible = false;
            root.Visible = false;
            u34:SetAttribute("WorldExitZoom", true);
            task.wait(0.31);

            if u109 ~= p341 then
                return;
            end;

            if fadeTo(0, 0.2) and u109 == p341 then
                u36:FireServer("FinishExit", p341);
            end;

            return;
        end;

        showOverlay("Exiting World");
        u34:SetAttribute("TravelZoomOutFrom", nil);
        u34:SetAttribute("TravelZoomIn", os.clock());
        task.wait(0.45);

        if u109 ~= p341 then
            return;
        end;

        show();
        Frame3.Visible = false;
        Frame.Visible = false;
        root.Visible = false;

        if fadeTo(0, 0.18) and u109 == p341 then
            u36:FireServer("FinishExit", p341);
        end;
    end;

    u111 = function(p343: string) -- Line: 2363
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), WorldNames (ref), u139 (ref), u129 (ref), u117 (ref), TextBox (copy), u107 (ref), setBusy (copy), u36 (copy)
        if u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true) or not WorldNames.Enterable(p343) then
            return;
        end;

        u139(false);

        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;

        u117 = u117 + 1;
        TextBox.Text = p343;
        u107 = nil;
        setBusy(true);
        u36:FireServer("Enter", p343);
    end;

    local function areaAround(p344: number, p345: number) -- Line: 2375
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v346 = math.ceil(((not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.Y <= 0) and 1.4 or workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y) * 12) + 2;
        local math_clamp_ret = math.clamp(v346, 8, 45);

        return p344 - math_clamp_ret, p344 + math_clamp_ret, p345 - 14, p345 + 14;
    end;

    local function preloadArea(p347: any, p348: number, p349: number, p350: userdata?, p351: function, u352: function?) -- Line: 2384
        -- upvalues: TileConfig (ref), TileIndex (ref), TileArtCodec (ref), ContentProvider (ref), RunService (ref)
        local u353 = {};

        local function collect(p354: userdata) -- Line: 2388
            -- upvalues: u353 (copy)
            if p354:IsA("ImageLabel") and p354.Image ~= "" then
                u353[p354.Image] = true;
            end;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v355 = math.ceil(((not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.Y <= 0) and 1.4 or workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y) * 12) + 2;
        local math_clamp_ret = math.clamp(v355, 8, 45);
        local v356 = p348 - math_clamp_ret;
        local v357 = p348 + math_clamp_ret;
        local v358 = p349 - 14;
        local v359 = p349 + 14;

        for _, v in ipairs({ TileConfig.Layers.FOREGROUND, TileConfig.Layers.BACKGROUND }) do
            local v360 = v;

            for i = v356, v357 do
                local v361 = i;

                for i2 = v358, v359 do
                    local v362 = TileIndex.Get(p347, v360, v361, i2);

                    if v362 then
                        v362 = v362:GetAttribute("Art");
                    end;

                    local v363;

                    if typeof(v362) == "string" then
                        TileArtCodec.Images(v362, u353);
                        v363 = i2;
                    else
                        v363 = i2;
                    end;
                end;
            end;
        end;

        if p350 then
            for _, descendant in ipairs(p350:GetDescendants()) do
                if descendant:IsA("ImageLabel") and descendant.Image ~= "" then
                    u353[descendant.Image] = true;
                end;
            end;
        end;

        local u364 = {};

        for i in pairs(u353) do
            table.insert(u364, i);
        end;

        local u365 = false;
        local v366 = os.clock() + 8;
        local u367 = 0;
        local u368 = #u364;
        task.spawn(function() -- Line: 2408
            -- upvalues: ContentProvider (ref), u364 (copy), u367 (ref), u352 (copy), u368 (copy), u365 (ref)
            pcall(function() -- Line: 2409
                -- upvalues: ContentProvider (ref), u364 (ref), u367 (ref), u352 (ref), u368 (ref)
                ContentProvider:PreloadAsync(u364, function() -- Line: 2410
                    -- upvalues: u367 (ref), u352 (ref), u368 (ref)
                    u367 = u367 + 1;

                    if u352 then
                        u352(u367 / u368);
                    end;
                end);
            end);
            u365 = true;
        end);

        while not (u365 or (os.clock() >= v366 or not p351())) do
            RunService.Heartbeat:Wait();
        end;
    end;

    local function afterArrival(u369: any, u370: function) -- Line: 2421
        task.spawn(function() -- Line: 2422
            -- upvalues: u369 (copy), u370 (copy)
            local v371 = os.clock() + 20;

            while not (u369.complete or (u369.dropped or os.clock() >= v371)) do
                task.wait(0.1);
            end;

            if u369.complete then
                u370(u369);
            end;
        end);
    end;

    local function reportLoad(p372: number, p373: string) -- Line: 2430
        -- upvalues: WorldLoadingView (ref), u88 (copy), u89 (copy)
        WorldLoadingView.report(u88, p372, p373);
        WorldLoadingView.report(u89, p372, p373);
    end;

    local u374 = nil;

    local function preloadRestOfWorld(u375) -- Line: 2439
        -- upvalues: u374 (ref), TileArtCodec (ref), ContentProvider (ref)
        if u374 == u375 then
            return;
        end;

        u374 = u375;
        task.spawn(function() -- Line: 2442
            -- upvalues: u375 (copy), TileArtCodec (ref), u374 (ref), ContentProvider (ref)
            local v376 = {};
            local v377 = 0;
            local v378 = {};

            for _, v in pairs(table.clone(u375.tiles)) do
                local Attribute = v:GetAttribute("Art");

                if typeof(Attribute) == "string" and not v376[Attribute] then
                    v376[Attribute] = true;
                    TileArtCodec.Images(Attribute, v378);
                end;

                v377 = v377 + 1;

                if v377 % 2500 == 0 then
                    task.wait();

                    if u374 ~= u375 or u375.dropped then
                        return;
                    end;
                end;
            end;

            local u379 = {};

            for i in pairs(v378) do
                table.insert(u379, i);
            end;

            if #u379 > 0 and u374 == u375 then
                pcall(function() -- Line: 2463
                    -- upvalues: ContentProvider (ref), u379 (copy)
                    ContentProvider:PreloadAsync(u379);
                end);
            end;
        end);
    end;

    local function preloadSpawn(p380: any, p381: userdata, u382: number, p383: function?) -- Line: 2468
        -- upvalues: u33 (copy), TileMath (ref), preloadArea (copy), u106 (ref)
        local Character = u33.Character;
        local v384, v385 = TileMath.WorldToGrid(p381.Position);
        preloadArea(p380, v384, v385, Character, function() -- Line: 2471
            -- upvalues: u106 (ref), Character (copy), u33 (ref), u382 (copy)
            local v386 = u106;

            if v386 then
                if Character == nil or u33.Character ~= Character then
                    v386 = false;
                else
                    v386 = Character:GetAttribute("WorldEpoch") == u382;
                end;
            end;

            return v386;
        end, p383);
    end;

    local u387 = false;
    TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 2477
        -- upvalues: u387 (ref), TextBox (copy), WorldNames (ref), u106 (ref), u107 (ref), scheduleLookup (copy), refresh (copy)
        if u387 then
            return;
        end;

        local Text = TextBox.Text;
        local CursorPosition = TextBox.CursorPosition;
        local v388 = WorldNames.CleanInput(Text);

        if v388 ~= Text then
            u387 = true;
            TextBox.Text = v388;

            if CursorPosition > 0 then
                TextBox.CursorPosition = #WorldNames.CleanInput(Text:sub(1, CursorPosition - 1)) + 1;
            end;

            u387 = false;
        end;

        if not u106 then
            u107 = nil;
            scheduleLookup(v388);
            refresh();
        end;
    end);
    TextBox.SelectionGained:Connect(paintInputWell);
    TextBox.SelectionLost:Connect(paintInputWell);
    TextBox.Focused:Connect(function() -- Line: 2495
        -- upvalues: u125 (ref), u139 (ref), u106 (ref), u78 (copy), Color3_fromRGB_ret11 (ref), u79 (copy), TextBox (copy), Color3_fromRGB_ret8 (ref), GuiService (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret9 (ref), UserInputService (ref), ScreenGui (copy), u54 (ref), u133 (ref), u134 (ref), u55 (ref), u61 (ref), u63 (ref), u62 (ref), u144 (ref)
        u125 = true;
        u139(false);

        if u106 then
            u78.ImageColor3 = Color3_fromRGB_ret11;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret8;
        elseif u125 or GuiService.SelectedObject == TextBox then
            u78.ImageColor3 = Color3_fromRGB_ret10;
            u79.Color = Color3_fromRGB_ret12;
            u79.Thickness = 2;
            u79.Transparency = 0;
            TextBox.TextColor3 = Color3_fromRGB_ret2;
        else
            u78.ImageColor3 = Color3_fromRGB_ret9;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret2;
        end;

        if not u106 and (UserInputService.TouchEnabled and (ScreenGui.AbsoluteSize.Y < 460 and u54 ~= "collapsed")) then
            u133 = u54;
            u134 = u55;
            u54 = "collapsed";
            u55 = nil;

            if u61 then
                u61:Cancel();
                u61 = nil;
            end;

            if u63 then
                u63:Disconnect();
                u63 = nil;
            end;

            if u62 then
                u62:Destroy();
                u62 = nil;
            end;

            u144();
        end;
    end);
    TextBox.FocusLost:Connect(function(p389) -- Line: 2508
        -- upvalues: u125 (ref), u106 (ref), u78 (copy), Color3_fromRGB_ret11 (ref), u79 (copy), TextBox (copy), Color3_fromRGB_ret8 (ref), GuiService (ref), Color3_fromRGB_ret10 (ref), Color3_fromRGB_ret12 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret9 (ref), u133 (ref), u54 (ref), u55 (ref), u134 (ref), ScreenGui (copy), Frame2 (copy), u144 (ref), u111 (ref)
        u125 = false;

        if u106 then
            u78.ImageColor3 = Color3_fromRGB_ret11;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret8;
        elseif u125 or GuiService.SelectedObject == TextBox then
            u78.ImageColor3 = Color3_fromRGB_ret10;
            u79.Color = Color3_fromRGB_ret12;
            u79.Thickness = 2;
            u79.Transparency = 0;
            TextBox.TextColor3 = Color3_fromRGB_ret2;
        else
            u78.ImageColor3 = Color3_fromRGB_ret9;
            u79.Transparency = 1;
            TextBox.TextColor3 = Color3_fromRGB_ret2;
        end;

        if u133 ~= nil then
            u54 = u133;
            u55 = u134;
            u133 = nil;
            u134 = nil;

            if not p389 and (ScreenGui.Enabled and (Frame2.Visible and not u106)) then
                u144();
            end;
        end;

        if p389 and ScreenGui.Enabled then
            u111(TextBox.Text);
        end;
    end);
    TextBox.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 2522
        -- upvalues: u111 (ref), TextBox (copy)
        u111(TextBox.Text);
    end);

    local function clearWorldInput() -- Line: 2523
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), TextBox (copy), GameAudio (ref), u107 (ref), u129 (ref), u126 (ref), u127 (ref), refresh (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) or TextBox.Text == "" then
            return;
        end;

        GameAudio.Play("Click");
        TextBox.Text = "";
        u107 = nil;

        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;

        u126 = "";
        u127 = "empty";
        refresh();
        TextBox:CaptureFocus();
    end;

    button2.Activated:Connect(clearWorldInput);
    TextButton.Activated:Connect(clearWorldInput);
    button3.Activated:Connect(function() -- Line: 2534
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), GameAudio (ref), u130 (ref), u139 (ref), openPopover (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        GameAudio.Play("Click");

        if u130 then
            u139(true);

            return;
        end;

        openPopover();
    end);
    TextButton2.Activated:Connect(function() -- Line: 2543
        -- upvalues: u130 (ref), GameAudio (ref), u139 (ref)
        if u130 then
            GameAudio.Play("Click");
            u139(false);
        end;
    end);
    button6.Activated:Connect(function() -- Line: 2549
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), GameAudio (ref), u139 (ref), u111 (ref), TextBox (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        GameAudio.Play("Click");
        u139(false);
        u111(TextBox.Text);
    end);
    u44.Activated:Connect(function() -- Line: 2555
        -- upvalues: GameAudio (ref), submitIdentity (copy)
        GameAudio.Play("Click");
        submitIdentity();
    end);
    u42.FocusLost:Connect(function(p390) -- Line: 2559
        -- upvalues: submitIdentity (copy)
        if p390 then
            submitIdentity();
        end;
    end);
    u42.ReturnPressedFromOnScreenKeyboard:Connect(submitIdentity);
    button4.Activated:Connect(function() -- Line: 2563
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), GameAudio (ref), showGazette (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        GameAudio.Play("Click");
        showGazette();
    end);
    button5.Activated:Connect(function() -- Line: 2568
        -- upvalues: u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), GameAudio (ref), u139 (ref), TextBox (copy), u35 (copy)
        if u106 or (Frame5.Visible or not u110 or u34:GetAttribute("DialogOpen") == true) then
            return;
        end;

        GameAudio.Play("Click");
        u139(false);
        TextBox:ReleaseFocus();
        u35:FireServer("TitleDialog", "Settings", "selector");
    end);
    local u391 = {
        [Enum.KeyCode.One] = "all",
        [Enum.KeyCode.Two] = "top",
        [Enum.KeyCode.Three] = "owned",
        [Enum.KeyCode.Four] = "recent"
    };
    local u396 = UserInputService.InputBegan:Connect(function(p392, p393) -- Line: 2581
        -- upvalues: ScreenGui (copy), Frame2 (copy), u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), WotwView (ref), u130 (ref), u139 (ref), UserInputService (ref), TextBox (copy), u160 (copy), u99 (ref), setFilter (copy), u391 (copy)
        if not (ScreenGui.Enabled and Frame2.Visible) or (u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true)) then
            return;
        end;

        if p392.KeyCode == Enum.KeyCode.Escape or p392.KeyCode == Enum.KeyCode.ButtonB then
            if WotwView.CloseZoom() then
                return;
            end;

            if u130 then
                u139(true);

                return;
            end;

            if UserInputService:GetFocusedTextBox() == TextBox then
                TextBox:ReleaseFocus();
            end;

            return;
        end;

        if UserInputService:GetFocusedTextBox() ~= nil or p393 then
            return;
        end;

        if p392.KeyCode ~= Enum.KeyCode.ButtonL1 and p392.KeyCode ~= Enum.KeyCode.ButtonR1 then
            local v394 = u391[p392.KeyCode];

            if v394 then
                u139(false);
                setFilter(v394, true);
            end;

            return;
        end;

        local v395 = ((table.find(u160, u99) or 1) - 1 + (p392.KeyCode == Enum.KeyCode.ButtonR1 and 1 or -1)) % #u160 + 1;
        u139(false);
        setFilter(u160[v395], true);
    end);

    local function animateConsoleTo(p397: number, p398: number) -- Line: 2609
        -- upvalues: u61 (ref), u63 (ref), u62 (ref), GuiService (ref), u144 (ref), u51 (copy), u49 (copy), u67 (ref), u55 (ref), u56 (ref), u54 (ref), ScreenGui (copy), WorldSelectorView (ref), u48 (copy), u52 (copy), u57 (ref), TweenService (ref)
        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        if GuiService.ReducedMotionEnabled or p397 == p398 then
            u144();
            local Y = u51.AbsoluteContentSize.Y;
            local Y2 = u49.AbsoluteWindowSize.Y;
            u49.CanvasSize = UDim2.fromOffset(0, Y);

            if not u67 then
                return;
            end;

            u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));

            return;
        end;

        if p398 > 0 and p397 == 0 then
            u144();

            if u55 == nil then
                if u54 == "collapsed" then
                    p398 = 0;
                elseif u54 == "expanded" then
                    p398 = u56.maxH;
                else
                    p398 = u56.compactH;
                end;
            else
                local math_round_ret = math.round(u55);
                p398 = math.clamp(math_round_ret, 0, u56.maxH);
            end;
        end;

        local v399 = p397 < 22 and 22 or p397;
        local v400 = p398 == 0 and 22 or p398;

        if v399 == v400 then
            u144();
            local Y = u51.AbsoluteContentSize.Y;
            local Y2 = u49.AbsoluteWindowSize.Y;
            u49.CanvasSize = UDim2.fromOffset(0, Y);

            if not u67 then
                return;
            end;

            u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));

            return;
        end;

        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = v399;
        u62 = NumberValue;
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X >= 1 and AbsoluteSize.Y >= 1 then
            local Y = GuiService:GetGuiInset().Y;
            local _, v401 = WorldSelectorView.layoutConsole(AbsoluteSize, Y, u48, u52, v399);
            u56 = v401;
            local math_round_ret = math.round(v399);
            u57 = math.clamp(math_round_ret, 0, v401.maxH);
        end;

        local Y = u51.AbsoluteContentSize.Y;
        local Y2 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y);

        if u67 then
            u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));
        end;

        u63 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 2632
            -- upvalues: NumberValue (copy), ScreenGui (ref), GuiService (ref), WorldSelectorView (ref), u48 (ref), u52 (ref), u56 (ref), u57 (ref), u51 (ref), u49 (ref), u67 (ref)
            local Value = NumberValue.Value;
            local AbsoluteSize2 = ScreenGui.AbsoluteSize;

            if AbsoluteSize2.X >= 1 and AbsoluteSize2.Y >= 1 then
                local Y3 = GuiService:GetGuiInset().Y;
                local _, v402 = WorldSelectorView.layoutConsole(AbsoluteSize2, Y3, u48, u52, Value);
                u56 = v402;
                local math_round_ret = math.round(Value);
                u57 = math.clamp(math_round_ret, 0, v402.maxH);
            end;

            local Y3 = u51.AbsoluteContentSize.Y;
            local Y4 = u49.AbsoluteWindowSize.Y;
            u49.CanvasSize = UDim2.fromOffset(0, Y3);

            if not u67 then
                return;
            end;

            u49.CanvasPosition = Vector2.new(0, (math.max(0, Y3 - Y4)));
        end);
        local u403 = TweenService:Create(NumberValue, TweenInfo.new(p398 == 0 and 0.15 or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Value = v400
        });
        u61 = u403;
        u403.Completed:Once(function(p404) -- Line: 2641
            -- upvalues: u61 (ref), u403 (copy), u63 (ref), u62 (ref), u144 (ref), u51 (ref), u49 (ref), u67 (ref)
            if u61 ~= u403 then
                return;
            end;

            if u61 then
                u61:Cancel();
                u61 = nil;
            end;

            if u63 then
                u63:Disconnect();
                u63 = nil;
            end;

            if u62 then
                u62:Destroy();
                u62 = nil;
            end;

            if p404 == Enum.PlaybackState.Completed then
                u144();
                local Y3 = u51.AbsoluteContentSize.Y;
                local Y4 = u49.AbsoluteWindowSize.Y;
                u49.CanvasSize = UDim2.fromOffset(0, Y3);

                if u67 then
                    u49.CanvasPosition = Vector2.new(0, (math.max(0, Y3 - Y4)));
                end;
            end;
        end);
        u403:Play();
    end;

    local function isConsolePointer(p405: userdata) -- Line: 2652
        return p405.UserInputType == Enum.UserInputType.MouseButton1 and true or p405.UserInputType == Enum.UserInputType.Touch;
    end;

    local function matchesConsoleDragChange(p406: table, p407: userdata) -- Line: 2657
        if p406.input.UserInputType == Enum.UserInputType.MouseButton1 then
            return p407.UserInputType == Enum.UserInputType.MouseMovement;
        end;

        return p407 == p406.input;
    end;

    local function matchesConsoleDragEnd(p408: table, p409: userdata) -- Line: 2664
        return p409 == p408.input and true or p408.input.UserInputType == Enum.UserInputType.MouseButton1 and p409.UserInputType == Enum.UserInputType.MouseButton1;
    end;

    local function beginConsoleDrag(p410: userdata) -- Line: 2673
        -- upvalues: ScreenGui (copy), Frame2 (copy), u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), u58 (ref), u139 (ref), u61 (ref), u63 (ref), u62 (ref), u57 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        if p410.UserInputType ~= Enum.UserInputType.MouseButton1 and p410.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if not (ScreenGui.Enabled and Frame2.Visible) or (u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true)) then
            return;
        end;

        if u58 ~= nil then
            return;
        end;

        u139(false);

        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        u58 = {
            moved = false,
            input = p410,
            originY = p410.Position.Y,
            originH = u57
        };

        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end;

    u52.MouseEnter:Connect(function() -- Line: 2688
        -- upvalues: u59 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        u59 = true;

        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end);
    u52.MouseLeave:Connect(function() -- Line: 2689
        -- upvalues: u59 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        u59 = false;

        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end);
    v53.MouseEnter:Connect(function() -- Line: 2690
        -- upvalues: u60 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        u60 = true;

        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end);
    v53.MouseLeave:Connect(function() -- Line: 2691
        -- upvalues: u60 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy)
        u60 = false;

        if u58 ~= nil then
            u52.ImageColor3 = Color3_fromRGB_ret26;

            return;
        end;

        if u59 or u60 then
            u52.ImageColor3 = Color3_fromRGB_ret25;

            return;
        end;

        u52.ImageColor3 = Color3_new_ret;
    end);
    u52.InputBegan:Connect(beginConsoleDrag);
    v53.InputBegan:Connect(beginConsoleDrag);
    local u416 = UserInputService.InputChanged:Connect(function(p411) -- Line: 2695
        -- upvalues: u58 (ref), u57 (ref), u56 (ref), u55 (ref), u144 (ref), ScreenGui (copy), GuiService (ref), WorldSelectorView (ref), u48 (copy), u52 (copy), u51 (copy), u49 (copy), u67 (ref)
        local v412 = u58;

        if v412 then
            local v413;

            if v412.input.UserInputType == Enum.UserInputType.MouseButton1 then
                v413 = p411.UserInputType == Enum.UserInputType.MouseMovement;
            else
                v413 = p411 == v412.input;
            end;

            if v413 then
                local v414 = p411.Position.Y - v412.originY;

                if not v412.moved and math.abs(v414) >= 5 then
                    v412.moved = true;
                end;

                if not v412.moved then
                    return;
                end;

                local math_round_ret = math.round(v412.originH + v414);
                local math_clamp_ret = math.clamp(math_round_ret, 0, u56.maxH);
                u55 = math_clamp_ret;

                if u57 == 0 ~= (math_clamp_ret == 0) then
                    u144();

                    return;
                end;

                local AbsoluteSize = ScreenGui.AbsoluteSize;

                if AbsoluteSize.X >= 1 and AbsoluteSize.Y >= 1 then
                    local Y = GuiService:GetGuiInset().Y;
                    local _, v415 = WorldSelectorView.layoutConsole(AbsoluteSize, Y, u48, u52, math_clamp_ret);
                    u56 = v415;
                    local math_round_ret2 = math.round(math_clamp_ret);
                    u57 = math.clamp(math_round_ret2, 0, v415.maxH);
                end;

                local Y = u51.AbsoluteContentSize.Y;
                local Y2 = u49.AbsoluteWindowSize.Y;
                u49.CanvasSize = UDim2.fromOffset(0, Y);

                if not u67 then
                    return;
                end;

                u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));
            end;
        end;
    end);
    local u421 = UserInputService.InputEnded:Connect(function(p417) -- Line: 2715
        -- upvalues: u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), ScreenGui (copy), Frame2 (copy), u106 (ref), Frame5 (copy), u110 (ref), u34 (copy), u57 (ref), u55 (ref), u54 (ref), GameAudio (ref), animateConsoleTo (copy), u56 (ref), u144 (ref), u51 (copy), u49 (copy), u67 (ref)
        local v418 = u58;

        if not (v418 and (p417 == v418.input or v418.input.UserInputType == Enum.UserInputType.MouseButton1 and p417.UserInputType == Enum.UserInputType.MouseButton1)) then
            return;
        end;

        u58 = nil;

        if u58 == nil then
            if u59 or u60 then
                u52.ImageColor3 = Color3_fromRGB_ret25;
            else
                u52.ImageColor3 = Color3_new_ret;
            end;
        else
            u52.ImageColor3 = Color3_fromRGB_ret26;
        end;

        if not (ScreenGui.Enabled and Frame2.Visible) or (u106 or Frame5.Visible or (not u110 or u34:GetAttribute("DialogOpen") == true)) then
            return;
        end;

        if not v418.moved then
            u55 = nil;

            if u54 == "compact" then
                u54 = "expanded";
            elseif u54 == "expanded" then
                u54 = "collapsed";
            else
                u54 = "compact";
            end;

            GameAudio.Play("Click");
            local v419;

            if u55 == nil then
                if u54 == "collapsed" then
                    v419 = 0;
                elseif u54 == "expanded" then
                    v419 = u56.maxH;
                else
                    v419 = u56.compactH;
                end;
            else
                local math_round_ret = math.round(u55);
                v419 = math.clamp(math_round_ret, 0, u56.maxH);
            end;

            animateConsoleTo(u57, v419);

            return;
        end;

        local v420 = u55 or 0;

        if v420 < 34 then
            u54 = "collapsed";
            u55 = nil;
        elseif u56.maxH - 18 <= v420 then
            u54 = "expanded";
            u55 = nil;
        elseif math.abs(v420 - u56.compactH) <= 14 then
            u54 = "compact";
            u55 = nil;
        else
            u54 = u56.compactH < v420 and "expanded" or "compact";
            u55 = math.clamp(v420, u56.minOpenH, u56.maxH);
        end;

        u144();
        local Y = u51.AbsoluteContentSize.Y;
        local Y2 = u49.AbsoluteWindowSize.Y;
        u49.CanvasSize = UDim2.fromOffset(0, Y);

        if not u67 then
            return;
        end;

        u49.CanvasPosition = Vector2.new(0, (math.max(0, Y - Y2)));
    end);
    local u422 = UserInputService.WindowFocusReleased:Connect(cancelConsoleDrag);
    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize);
    local u423 = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(resize);
    ScreenGui.Destroying:Once(function() -- Line: 2757
        -- upvalues: u129 (ref), u61 (ref), u63 (ref), u62 (ref), u58 (ref), u52 (copy), Color3_fromRGB_ret26 (copy), u59 (ref), u60 (ref), Color3_fromRGB_ret25 (copy), Color3_new_ret (copy), u396 (copy), u423 (copy), u416 (copy), u421 (copy), u422 (copy)
        if u129 then
            task.cancel(u129);
            u129 = nil;
        end;

        if u61 then
            u61:Cancel();
            u61 = nil;
        end;

        if u63 then
            u63:Disconnect();
            u63 = nil;
        end;

        if u62 then
            u62:Destroy();
            u62 = nil;
        end;

        if u58 ~= nil then
            u58 = nil;

            if u58 == nil then
                if u59 or u60 then
                    u52.ImageColor3 = Color3_fromRGB_ret25;
                else
                    u52.ImageColor3 = Color3_new_ret;
                end;
            else
                u52.ImageColor3 = Color3_fromRGB_ret26;
            end;
        end;

        u396:Disconnect();
        u423:Disconnect();
        u416:Disconnect();
        u421:Disconnect();
        u422:Disconnect();
    end);
    u35.OnClientEvent:Connect(function(p424, p425, p426, p427) -- Line: 2768
        -- upvalues: open (copy), animateExit (copy), u109 (ref), u34 (copy), fadeTo (copy), close (copy), u106 (ref), u105 (ref), u121 (ref), u110 (ref), Frame3 (copy), Frame (copy), u88 (copy), root (copy), TextBox (copy), hideOverlay (copy), refresh (copy), u38 (copy), u46 (ref), u47 (ref), u113 (ref), u114 (ref), u45 (ref), WorldLoadingView (ref), ServerHopScreen (ref), u35 (copy), enterFromHop (copy), u112 (ref), enterFromTitle (copy), showGazette (copy), u119 (ref), showIdentity (copy), u97 (ref), u98 (ref), u126 (ref), u127 (ref), isKnownWorld (copy), u129 (ref), u164 (ref), u128 (ref)
        if p424 == "Open" then
            open(p425, p426, p427);

            return;
        end;

        if p424 == "ExitStarted" then
            animateExit(p425, p426);

            return;
        end;

        if p424 ~= "ExitCancelled" then
            if p424 == "Notice" then
                u38.Write(p425, true);

                return;
            end;

            if p424 == "Identity" and u46 then
                u46 = false;

                if p425 ~= "Ready" then
                    u47 = u47 or (p425 == "Choose" and true or p425 == "Taken");

                    if u113 ~= "hop" and u113 ~= "title" then
                        showIdentity(p426);

                        return;
                    end;

                    u114 = false;

                    if u119 or u113 == "hop" then
                        u119 = false;
                        u113 = "title";
                        u112.showMenu();
                        ServerHopScreen.Release(false);
                    end;

                    u112.setIdentity({
                        status = p426
                    });

                    return;
                end;

                local v428 = u47;

                if v428 then
                    if u113 == "title" then
                        v428 = u114;
                    else
                        v428 = false;
                    end;
                end;

                u45 = p426;
                u47 = false;

                if typeof(p426) == "string" then
                    WorldLoadingView.setPlayerName(u88, p426);
                    ServerHopScreen.SetPlayerName(p426);
                end;

                u35:FireServer("Directory");

                if u113 == "hop" then
                    u114 = false;
                    task.spawn(enterFromHop);

                    return;
                end;

                if u113 ~= "title" then
                    open();
                    showGazette();

                    return;
                end;

                u112.setIdentity({
                    name = p426
                });

                if u114 then
                    u114 = false;

                    if v428 then
                        u112.runSetup(p426, function() -- Line: 2800
                            -- upvalues: u113 (ref), enterFromTitle (ref)
                            if u113 == "title" then
                                enterFromTitle();
                            end;
                        end);

                        return;
                    end;

                    enterFromTitle();

                    return;
                end;
            else
                if p424 == "OnRequestWorldSelectMenu" then
                    if typeof(p425) ~= "table" then
                        return;
                    end;

                    u97 = p425;
                    u98 = true;

                    if u126 ~= "" and (u127 ~= "existing" and isKnownWorld(u126)) then
                        if u129 then
                            task.cancel(u129);
                            u129 = nil;
                        end;

                        u127 = "existing";
                    end;

                    u164();
                    refresh();

                    return;
                end;

                if p424 == "Lookup" and (typeof(p425) == "string" and (p425 == u126 and p426 == u128)) then
                    u127 = p427 == true and "existing" or (p427 == false and "new" or "unknown");
                    refresh();
                end;
            end;

            return;
        end;

        u109 = nil;
        u34:SetAttribute("WorldExitZoom", nil);
        u34:SetAttribute("TravelZoomOutFrom", nil);
        u34:SetAttribute("TravelZoomOut", os.clock());
        fadeTo(1, 0.2);
        close();
        local _ = u106 == false;
        u106 = false;
        u105 = false;
        u121 = 0.12;
        u34:SetAttribute("WorldSelectorActive", u110);
        Frame3.Visible = true;
        Frame.Visible = true;
        u88.backdrop.Visible = not u110;
        root.BackgroundTransparency = 1;
        root.Visible = false;
        TextBox.TextEditable = true;
        hideOverlay();
        refresh();
    end);
    local u431 = game:GetService("TeleportService").TeleportInitFailed:Connect(function(p429) -- Line: 2847
        -- upvalues: u33 (copy), ServerHopScreen (ref), u120 (ref), u119 (ref), WorldNames (ref), u110 (ref), close (copy), u106 (ref), u105 (ref), u121 (ref), u34 (copy), Frame3 (copy), Frame (copy), u88 (copy), root (copy), TextBox (copy), hideOverlay (copy), refresh (copy), u38 (copy), open (copy)
        if p429 ~= u33 then
            return;
        end;

        ServerHopScreen.Release(false);
        u120 = false;
        u119 = false;
        local v430;

        if WorldNames.Folder(u33) == nil or u33.Character == nil then
            v430 = false;
        else
            v430 = u33.Character.Parent ~= nil;
        end;

        if not v430 or u110 then
            open("Could not switch servers right now. Try again.");

            return;
        end;

        close();
        local _ = u106 == false;
        u106 = false;
        u105 = false;
        u121 = 0.12;
        u34:SetAttribute("WorldSelectorActive", u110);
        Frame3.Visible = true;
        Frame.Visible = true;
        u88.backdrop.Visible = not u110;
        root.BackgroundTransparency = 1;
        root.Visible = false;
        TextBox.TextEditable = true;
        hideOverlay();
        refresh();
        u34:SetAttribute("TravelZoomOutFrom", nil);
        u34:SetAttribute("TravelZoomOut", os.clock());
        u38.Write("Could not switch servers right now. Try again.", true);
    end);
    ScreenGui.Destroying:Once(function() -- Line: 2862
        -- upvalues: u431 (copy)
        u431:Disconnect();
    end);
    u36.OnClientEvent:Connect(function(p432, p433, u434, p435, p436, p437, p438) -- Line: 2866
        -- upvalues: ScreenGui (copy), root (copy), hideOverlay (copy), u34 (copy), GameAudio (ref), ServerHopScreen (ref), u88 (copy), u45 (ref), u106 (ref), showOverlay (copy), ScreenGui2 (copy), u90 (ref), u105 (ref), setBusy (copy), u119 (ref), u120 (ref), u113 (ref), show (copy), WorldLoadingView (ref), u121 (ref), u104 (ref), u89 (copy), TileIndex (ref), RunService (ref), preloadArea (copy), preloadRestOfWorld (copy), u36 (copy), WorldNames (ref), u33 (copy), open (copy), u110 (ref), u107 (ref), Frame3 (copy), Frame (copy), TextBox (copy), refresh (copy), close (copy), u38 (copy), TileMath (ref), fadeTo (copy), Frame2 (copy)
        if p432 == "ServerHop" then
            if typeof(p433) ~= "string" then
                p433 = nil;
            end;

            local v439 = ScreenGui.Enabled and root.Visible;

            if not v439 then
                hideOverlay();
                u34:SetAttribute("TravelZoomOutFrom", nil);
                u34:SetAttribute("TravelZoomIn", os.clock());
                GameAudio.Play("TitleFirstLight");
            end;

            local Cover = ServerHopScreen.Cover;
            local v440 = {
                seamless = v439
            };
            local v441;

            if v439 then
                v441 = u88;
            else
                v441 = nil;
            end;

            v440.fromView = v441;
            v440.playerName = u45;
            local _, u442 = Cover(p433, v440);
            pcall(function() -- Line: 2884
                -- upvalues: u442 (copy)
                game:GetService("TeleportService"):SetTeleportGui(u442);
            end);

            return;
        end;

        if p432 == "DoorZoom" then
            if u106 then
                return;
            end;

            local u443 = showOverlay();
            u34:SetAttribute("TravelZoomOutFrom", nil);
            u34:SetAttribute("TravelZoomIn", os.clock());
            task.delay(1.5, function() -- Line: 2893
                -- upvalues: u106 (ref), ScreenGui2 (ref), u90 (ref), u443 (copy), hideOverlay (ref), u34 (ref)
                if not (u106 or (not ScreenGui2.Enabled or u90 ~= u443)) then
                    hideOverlay();
                    u34:SetAttribute("TravelZoomOutFrom", nil);
                    u34:SetAttribute("TravelZoomOut", os.clock());
                end;
            end);

            return;
        end;

        if p432 == "DoorArrived" then
            if not u106 then
                hideOverlay();
                u34:SetAttribute("TravelZoomOutFrom", nil);
                u34:SetAttribute("TravelZoomOut", os.clock());
            end;
        else
            if p432 == "Entering" then
                u105 = false;

                if typeof(p433) == "Vector3" then
                    setBusy(true);
                    showOverlay(nil, true);
                    u34:SetAttribute("TravelZoomOutFrom", nil);
                    u34:SetAttribute("TravelZoomIn", os.clock());

                    return;
                end;

                local v444 = u119 or u120 or u113 == "hop";
                show();

                if v444 then
                    local v445 = ServerHopScreen.Snapshot();
                    WorldLoadingView.setTip(u88, v445.tipIndex);

                    if typeof(v445.progress) == "number" then
                        local math_clamp_ret = math.clamp(v445.progress, 0.48, 0.78);
                        u121 = math.max(u121, math_clamp_ret);
                        WorldLoadingView.setProgressImmediate(u88, math.max(u88.shown, u121), u88.stage);
                    end;

                    u119 = false;
                    u120 = true;
                    u113 = "selector";
                end;

                setBusy(true, v444);
                task.defer(function() -- Line: 2930
                    -- upvalues: ServerHopScreen (ref)
                    ServerHopScreen.Release(true);
                end);

                return;
            end;

            if p432 == "Preload" then
                if not (u106 and (typeof(p433) == "string" and (typeof(p435) == "number" and typeof(p436) == "number"))) then
                    return;
                end;

                u104 = false;
                WorldLoadingView.name(u89, p433);
                local u446 = os.clock() + 7;
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v447 = math.ceil(((not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.Y <= 0) and 1.4 or workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y) * 12) + 2;
                local math_clamp_ret = math.clamp(v447, 8, 45);
                local v448 = p435 - math_clamp_ret;
                local v449 = p435 + math_clamp_ret;
                local v450 = p436 - 14;
                local v451 = p436 + 14;
                local u452 = nil;

                while true do
                    local v453 = TileIndex.Find(p433);

                    if v453 and TileIndex.Arrived(v453, v448, v449, v450, v451) then
                        u452 = v453;
                        break;
                    end;

                    local v454 = 0.12 + 0.2 * (not v453 and 0 or TileIndex.Progress(v453));
                    WorldLoadingView.report(u88, v454, "Receiving tiles");
                    WorldLoadingView.report(u89, v454, "Receiving tiles");
                    RunService.Heartbeat:Wait();

                    if u446 <= os.clock() or not u106 then
                        break;
                    end;
                end;

                if u452 and u106 then
                    WorldLoadingView.report(u88, 0.32, "Loading images");
                    WorldLoadingView.report(u89, 0.32, "Loading images");
                    preloadArea(u452, p435, p436, nil, function() -- Line: 2953
                        -- upvalues: u106 (ref), u446 (copy)
                        local v455 = u106 and os.clock() < u446;

                        return v455;
                    end, function(p456) -- Line: 2953
                        -- upvalues: WorldLoadingView (ref), u88 (ref), u89 (ref)
                        local v457 = 0.32 + 0.2 * p456;
                        WorldLoadingView.report(u88, v457, "Loading images");
                        WorldLoadingView.report(u89, v457, "Loading images");
                    end);
                    local u458 = preloadRestOfWorld;
                    task.spawn(function() -- Line: 2422
                        -- upvalues: u452 (copy), u458 (copy)
                        local v459 = os.clock() + 20;

                        while not (u452.complete or (u452.dropped or os.clock() >= v459)) do
                            task.wait(0.1);
                        end;

                        if u452.complete then
                            u458(u452);
                        end;
                    end);
                end;

                if u106 then
                    WorldLoadingView.report(u88, 0.52, "Entering");
                    WorldLoadingView.report(u89, 0.52, "Entering");
                    u36:FireServer("Preloaded", u434);
                end;
            elseif p432 == "Waiting" then
                if u106 then
                    u105 = true;
                    local v460 = ServerHopScreen.Snapshot();

                    if typeof(v460.tipIndex) == "number" then
                        WorldLoadingView.setTip(u88, v460.tipIndex);
                    end;

                    if typeof(v460.progress) == "number" then
                        local math_clamp_ret = math.clamp(v460.progress, 0.48, 0.78);
                        u121 = math.max(u121, math_clamp_ret);
                        WorldLoadingView.setProgressImmediate(u88, math.max(u88.shown, u121), "Syncing inventory from previous server...");
                    end;

                    WorldLoadingView.report(u88, math.max(u121, 0.62), "Syncing inventory from previous server...");
                    task.defer(function() -- Line: 2976
                        -- upvalues: ServerHopScreen (ref)
                        ServerHopScreen.Release(true);
                    end);
                end;
            else
                if p432 == "Error" then
                    u105 = false;
                    local v461 = u119 or (u120 or u113 == "hop");
                    u119 = false;
                    u120 = false;
                    u121 = 0.12;
                    local v462 = typeof(p433) ~= "string" and "Could not enter that world. Try again." or p433;
                    local v463;

                    if WorldNames.Folder(u33) == nil or u33.Character == nil then
                        v463 = false;
                    else
                        v463 = u33.Character.Parent ~= nil;
                    end;

                    if v461 then
                        open(v462);
                        ServerHopScreen.Release(false);

                        return;
                    end;

                    if u110 then
                        ServerHopScreen.Release(false);
                        u107 = v462;
                        local _ = u106 == false;
                        u106 = false;
                        u105 = false;
                        u121 = 0.12;
                        u34:SetAttribute("WorldSelectorActive", u110);
                        Frame3.Visible = true;
                        Frame.Visible = true;
                        u88.backdrop.Visible = not u110;
                        root.BackgroundTransparency = 1;
                        root.Visible = false;
                        TextBox.TextEditable = true;
                        hideOverlay();
                        refresh();

                        return;
                    end;

                    if not v463 then
                        ServerHopScreen.Release(false);
                        open(v462);

                        return;
                    end;

                    ServerHopScreen.Release(false);
                    close();
                    local _ = u106 == false;
                    u106 = false;
                    u105 = false;
                    u121 = 0.12;
                    u34:SetAttribute("WorldSelectorActive", u110);
                    Frame3.Visible = true;
                    Frame.Visible = true;
                    u88.backdrop.Visible = not u110;
                    root.BackgroundTransparency = 1;
                    root.Visible = false;
                    TextBox.TextEditable = true;
                    hideOverlay();
                    refresh();
                    u34:SetAttribute("TravelZoomOutFrom", nil);
                    u34:SetAttribute("TravelZoomOut", os.clock());
                    u38.Write(v462, true);

                    return;
                end;

                if p432 == "Ready" then
                    local v464 = os.clock() + 11;
                    u104 = false;
                    local u465, v466, u467;

                    if typeof(p433) == "string" then
                        WorldLoadingView.name(u88, p433);

                        if ScreenGui2.Enabled then
                            WorldLoadingView.name(u89, p433);
                            u465 = nil;
                            v466 = nil;
                            u467 = nil;
                        else
                            u465 = nil;
                            v466 = nil;
                            u467 = nil;
                        end;
                    else
                        u465 = nil;
                        v466 = nil;
                        u467 = nil;
                    end;

                    while true do
                        local Character = u33.Character;
                        local v468 = WorldNames.Folder(u33);
                        local v469 = TileIndex.Current();

                        if Character and (Character:GetAttribute("WorldEpoch") == u434 and (v468 and (v468.Name == p433 and (Character.PrimaryPart and (v469 and v469.Name == p433))))) then
                            u465 = Character.PrimaryPart;
                            u467 = v469;
                            v466 = v468;
                            break;
                        end;

                        WorldLoadingView.report(u88, 0.12, "Joining the world");
                        WorldLoadingView.report(u89, 0.12, "Joining the world");
                        RunService.Heartbeat:Wait();

                        if v464 <= os.clock() or not u106 then
                            break;
                        end;
                    end;

                    if not u106 then
                        return;
                    end;

                    if not (v466 and (u467 and u465)) then
                        u34:SetAttribute("TileLoadBoost", nil);
                        u36:FireServer("LoadFailed", u434);
                        task.delay(3, function() -- Line: 3033
                            -- upvalues: u106 (ref), WorldNames (ref), u33 (ref), ServerHopScreen (ref), open (ref)
                            if u106 and WorldNames.Folder(u33) == nil then
                                ServerHopScreen.Release(false);
                                open("The world took too long to load. Try again.");
                            end;
                        end);

                        return;
                    end;

                    u120 = false;
                    u34:SetAttribute("TileLoadBoost", true);
                    local v470, v471 = TileMath.WorldToGrid(u465.Position);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v472 = math.ceil(((not workspace_CurrentCamera or workspace_CurrentCamera.ViewportSize.Y <= 0) and 1.4 or workspace_CurrentCamera.ViewportSize.X / workspace_CurrentCamera.ViewportSize.Y) * 12) + 2;
                    local math_clamp_ret = math.clamp(v472, 8, 45);
                    local u473 = v470 - math_clamp_ret;
                    local u474 = v470 + math_clamp_ret;
                    local u475 = v471 - 14;
                    local u476 = v471 + 14;
                    local u477 = 0;
                    local u478 = false;
                    local u479 = os.clock() + 10;
                    task.spawn(function() -- Line: 3053
                        -- upvalues: u106 (ref), TileIndex (ref), u467 (copy), u473 (copy), u474 (copy), u475 (copy), u476 (copy), u479 (copy), RunService (ref), u465 (copy), u434 (copy), u477 (ref), u33 (ref), TileMath (ref), preloadArea (ref), u478 (ref)
                        while u106 and (not TileIndex.Arrived(u467, u473, u474, u475, u476) and os.clock() < u479) do
                            RunService.Heartbeat:Wait();
                        end;

                        local u480 = u434;

                        local function v482(p481) -- Line: 3057
                            -- upvalues: u477 (ref)
                            u477 = p481;
                        end;

                        local Character = u33.Character;
                        local v483, v484 = TileMath.WorldToGrid(u465.Position);
                        preloadArea(u467, v483, v484, Character, function() -- Line: 2471
                            -- upvalues: u106 (ref), Character (copy), u33 (ref), u480 (copy)
                            local v485 = u106;

                            if v485 then
                                if Character == nil or u33.Character ~= Character then
                                    v485 = false;
                                else
                                    v485 = Character:GetAttribute("WorldEpoch") == u480;
                                end;
                            end;

                            return v485;
                        end, v482);
                        u477 = 1;
                        u478 = true;
                    end);
                    local u486 = preloadRestOfWorld;
                    task.spawn(function() -- Line: 2422
                        -- upvalues: u467 (copy), u486 (copy)
                        local v487 = os.clock() + 20;

                        while not (u467.complete or (u467.dropped or os.clock() >= v487)) do
                            task.wait(0.1);
                        end;

                        if u467.complete then
                            u486(u467);
                        end;
                    end);

                    while u106 and (u34:GetAttribute("TilesReady") ~= v466.Name or not u478) and (os.clock() < u479 and (u33.Character and u33.Character:GetAttribute("WorldEpoch") == u434)) do
                        local v488 = TileIndex.Arrived(u467, u473, u474, u475, u476);
                        local v489 = u34:GetAttribute("TilesReady") == v466.Name and 1 or (tonumber(u34:GetAttribute("TileLoadProgress")) or 0);
                        local v490 = v488 and 1 or TileIndex.Progress(u467);
                        local v491 = u121;
                        local v492 = v491 + (1 - v491) * (0.32 * v490 + 0.4 * v489 + u477 * 0.28);
                        local v493 = v488 and (v489 < 1 and "Drawing the world" or (u478 and "Ready" or "Loading images")) or "Receiving tiles";
                        WorldLoadingView.report(u88, v492, v493);
                        WorldLoadingView.report(u89, v492, v493);
                        RunService.Heartbeat:Wait();
                    end;

                    u34:SetAttribute("TileLoadBoost", nil);
                    WorldLoadingView.report(u88, 1, "Ready");
                    WorldLoadingView.report(u89, 1, "Ready");
                    local v494;

                    if ScreenGui2.Enabled then
                        v494 = u89;
                    else
                        v494 = u88;
                    end;

                    local v495 = os.clock() + 0.4;

                    while u106 and (os.clock() < v495 and not WorldLoadingView.caughtUp(v494, 1)) do
                        RunService.Heartbeat:Wait();
                    end;

                    if p438 then
                        if not (u106 and (u33.Character and u33.Character:GetAttribute("WorldEpoch") == u434)) then
                            if u106 and WorldNames.Folder(u33) == nil then
                                ServerHopScreen.Release(false);
                                open("Could not enter that world. Try again.");
                            end;

                            return;
                        end;

                        u34:SetAttribute("WorldExitZoom", nil);
                        u36:FireServer("Loaded", u434);
                        close();
                        local _ = u106 == false;
                        u106 = false;
                        u105 = false;
                        u121 = 0.12;
                        u34:SetAttribute("WorldSelectorActive", u110);
                        Frame3.Visible = true;
                        Frame.Visible = true;
                        u88.backdrop.Visible = not u110;
                        root.BackgroundTransparency = 1;
                        root.Visible = false;
                        TextBox.TextEditable = true;
                        hideOverlay();
                        refresh();
                        u34:SetAttribute("TravelZoomOutFrom", nil);
                        u34:SetAttribute("TravelZoomOut", os.clock());

                        return;
                    end;

                    if not (u106 and (u33.Character and u33.Character:GetAttribute("WorldEpoch") == u434)) then
                        if u106 and WorldNames.Folder(u33) == nil then
                            ServerHopScreen.Release(false);
                            open("Could not enter that world. Try again.");
                        end;

                        return;
                    end;

                    if not fadeTo(0, 0.18) then
                        if u106 and (u33.Character and u33.Character:GetAttribute("WorldEpoch") == u434) then
                            u34:SetAttribute("WorldExitZoom", nil);
                            Frame2.Visible = false;
                            Frame.Visible = false;
                            root.Visible = false;
                            u36:FireServer("Loaded", u434);
                            close();
                            local _ = u106 == false;
                            u106 = false;
                            u105 = false;
                            u121 = 0.12;
                            u34:SetAttribute("WorldSelectorActive", u110);
                            Frame3.Visible = true;
                            Frame.Visible = true;
                            u88.backdrop.Visible = not u110;
                            root.BackgroundTransparency = 1;
                            root.Visible = false;
                            TextBox.TextEditable = true;
                            hideOverlay();
                            refresh();
                            u34:SetAttribute("TravelZoomOutFrom", 1);
                            u34:SetAttribute("TravelZoomOut", os.clock());
                        end;

                        return;
                    end;

                    u34:SetAttribute("WorldExitZoom", nil);
                    Frame2.Visible = false;
                    Frame.Visible = false;
                    root.Visible = false;

                    if not p438 then
                        GameAudio.Play(p437 and "Respawn" or "WorldEnter");
                    end;

                    u34:SetAttribute("TravelZoomOutFrom", 1);
                    u34:SetAttribute("TravelZoomOut", os.clock());
                    fadeTo(1, 0.3);

                    if not (u106 and (u33.Character and u33.Character:GetAttribute("WorldEpoch") == u434)) then
                        return;
                    end;

                    if WorldNames.Folder(u33) == nil then
                        open("Could not enter that world. Try again.");

                        return;
                    end;

                    u36:FireServer("Loaded", u434);
                    close();
                    local _ = u106 == false;
                    u106 = false;
                    u105 = false;
                    u121 = 0.12;
                    u34:SetAttribute("WorldSelectorActive", u110);
                    Frame3.Visible = true;
                    Frame.Visible = true;
                    u88.backdrop.Visible = not u110;
                    root.BackgroundTransparency = 1;
                    root.Visible = false;
                    TextBox.TextEditable = true;
                    hideOverlay();
                    refresh();
                end;
            end;
        end;
    end);
    u112 = TitleScreen.build(ScreenGui, {
        onStart = function() -- Line: 3138, Name: onStart
            -- upvalues: u113 (ref), u46 (ref), u45 (ref), enterFromTitle (copy), u112 (ref), TopianNames (ref), u114 (ref), u35 (copy)
            if u113 ~= "title" or u46 then
                return;
            end;

            if u45 then
                enterFromTitle();

                return;
            end;

            local Name = u112.getName();

            if not TopianNames.Valid(Name) then
                u112.setIdentity({
                    status = "Use 3 to 20 letters or numbers."
                });

                return;
            end;

            u114 = true;
            u46 = true;
            u112.setIdentity({
                busy = true,
                status = "Checking your FireflyID…"
            });
            u35:FireServer("Register", Name);
        end,

        onRetryIdentity = function() -- Line: 3153, Name: onRetryIdentity
            -- upvalues: u113 (ref), u46 (ref), u45 (ref), u112 (ref), u35 (copy)
            if u113 ~= "title" or (u46 or u45 ~= nil) then
                return;
            end;

            u46 = true;
            u112.setIdentity({
                busy = true,
                status = "Looking up your FireflyID..."
            });
            u35:FireServer("Identity");
        end,

        onDialog = function(p496) -- Line: 3159, Name: onDialog
            -- upvalues: u113 (ref), GazettePanel (ref), u34 (copy), u35 (copy)
            if u113 ~= "title" then
                return;
            end;

            if p496 == "News" then
                GazettePanel.open(u34);

                return;
            end;

            u35:FireServer("TitleDialog", p496);
        end
    });
    u113 = "splash";
    u37();
    u34:SetAttribute("WorldMenuOpen", true);
    Frame.Visible = false;
    Frame3.Visible = false;
    ScreenGui.Enabled = true;

    if u119 then
        u113 = "hop";
        ServerHopScreen.Adopt(u118, u45);
        u35:FireServer("Identity");
    else
        if ServerHopScreen.Current() then
            task.defer(function() -- Line: 3182
                -- upvalues: ServerHopScreen (ref)
                ServerHopScreen.Release(false);
            end);
        end;

        u112.playSplash(function() -- Line: 3184
            -- upvalues: u113 (ref), u112 (ref), u35 (copy)
            u113 = "title";
            u112.showMenu();
            u35:FireServer("Identity");
        end);
    end;

    return function() -- Line: 3190
        -- upvalues: ScreenGui (copy), u34 (copy), u36 (copy)
        if not (ScreenGui.Enabled or u34:GetAttribute("DialogOpen")) then
            u36:FireServer("Exit");
        end;
    end;
end;

return v1;