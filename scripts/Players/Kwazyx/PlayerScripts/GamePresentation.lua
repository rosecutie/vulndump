-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GameAudio = require(Shared.GameAudio);
local GameRules = require(Shared.GameRules);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TileConfig = require(Shared.TileConfig);
local TopianNames = require(Shared.TopianNames);
local WorldNames = require(Shared.WorldNames);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local workspace_CurrentCamera = workspace.CurrentCamera;
local GameEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GameEvent");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local MAX_HP = GameRules.MAX_HP;
local Color3_fromRGB_ret = Color3.fromRGB(16, 24, 38);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 236, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 202, 8);
local Color3_fromRGB_ret4 = Color3.fromRGB(170, 176, 188);
local Color3_fromRGB_ret5 = Color3.fromRGB(110, 230, 255);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);

local function nameOf(p1: userdata) -- Line: 46
    -- upvalues: TopianNames (copy)
    local success, result = pcall(TopianNames.Get, p1);

    if success and typeof(result) == "string" then
        return result;
    end;

    return p1.DisplayName;
end;

local function hex(p2) -- Line: 51
    return string.format("#%02x%02x%02x", math.floor(p2.R * 255), math.floor(p2.G * 255), (math.floor(p2.B * 255)));
end;

local function paint(p3: string, p4) -- Line: 55
    return string.format("<font color=\"%s\">%s</font>", string.format("#%02x%02x%02x", math.floor(p4.R * 255), math.floor(p4.G * 255), (math.floor(p4.B * 255))), (p3:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")));
end;

local function corner(p5: userdata, p6: number) -- Line: 59
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0, p6);
    UICorner.Parent = p5;
end;

local function stroke(p7: userdata, p8, p9: number) -- Line: 65
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p8;
    UIStroke.Thickness = p9;
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke.Parent = p7;

    return UIStroke;
end;

local function label(p10: userdata, p11: number, p12, p13: userdata?) -- Line: 74
    -- upvalues: Font_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = p13 or Font_new_ret;
    TextLabel.TextSize = p11;
    TextLabel.TextColor3 = p12;
    TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel.TextStrokeTransparency = 1;
    TextLabel.RichText = true;
    TextLabel.Text = "";
    TextLabel.Parent = p10;

    return TextLabel;
end;

local function visualRoot(p14: userdata) -- Line: 88
    local Character = p14.Character;

    if not Character then
        return nil;
    end;

    local TopianVisualRoot = Character:FindFirstChild("TopianVisualRoot");

    if TopianVisualRoot and TopianVisualRoot:IsA("BasePart") then
        return TopianVisualRoot;
    end;

    return Character.PrimaryPart;
end;

local function playerById(p15) -- Line: 96
    -- upvalues: Players (copy)
    if typeof(p15) == "number" and p15 ~= 0 then
        return Players:GetPlayerByUserId(p15);
    end;

    return nil;
end;

local function sameWorld(p16: userdata) -- Line: 100
    -- upvalues: WorldNames (copy), LocalPlayer (copy)
    local v17 = WorldNames.Current(LocalPlayer);
    local v18;

    if v17 == nil then
        v18 = false;
    else
        v18 = WorldNames.Current(p16) == v17;
    end;

    return v18;
end;

local u19 = nil;
local u20 = nil;

local function currentGame() -- Line: 108
    -- upvalues: WorldNames (copy), LocalPlayer (copy), u19 (ref), HttpService (copy), u20 (ref)
    local v21 = WorldNames.Folder(LocalPlayer);
    local v22;

    if v21 then
        v22 = v21:GetAttribute("Game");
    else
        v22 = v21;
    end;

    if typeof(v22) ~= "string" then
        return nil, v21;
    end;

    if v22 ~= u19 then
        u19 = v22;
        local success, result = pcall(HttpService.JSONDecode, HttpService, v22);

        if not success or typeof(result) ~= "table" then
            result = nil;
        end;

        u20 = result;
    end;

    return u20, v21;
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "GameHud";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 4;
ScreenGui.Enabled = false;
ScreenGui.Parent = PlayerGui;
local UIScale = Instance.new("UIScale");
UIScale.Parent = ScreenGui;
local Frame = Instance.new("Frame");
Frame.Name = "Top";
Frame.BackgroundTransparency = 1;
Frame.AnchorPoint = Vector2.new(0.5, 0);
Frame.Position = UDim2.new(0.5, 0, 0, 6);
Frame.Size = UDim2.fromOffset(420, 0);
Frame.AutomaticSize = Enum.AutomaticSize.Y;
Frame.Parent = ScreenGui;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Padding = UDim.new(0, 6);
UIListLayout.Parent = Frame;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Board";
Frame2.BackgroundColor3 = Color3_fromRGB_ret;
Frame2.BackgroundTransparency = 0.15;
Frame2.AutomaticSize = Enum.AutomaticSize.XY;
Frame2.Size = UDim2.fromOffset(180, 0);
Frame2.Parent = Frame;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 12);
UICorner.Parent = Frame2;
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 255, 255);
local UIStroke = Instance.new("UIStroke");
UIStroke.Color = Color3_fromRGB_ret6;
UIStroke.Thickness = 2;
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
UIStroke.Parent = Frame2;
UIStroke.Transparency = 0.75;
local UIPadding = Instance.new("UIPadding");
local UDim_new_ret = UDim.new(0, 14);
local UDim_new_ret2 = UDim.new(0, 14);
UIPadding.PaddingLeft = UDim_new_ret;
UIPadding.PaddingRight = UDim_new_ret2;
local UDim_new_ret3 = UDim.new(0, 6);
local UDim_new_ret4 = UDim.new(0, 8);
UIPadding.PaddingTop = UDim_new_ret3;
UIPadding.PaddingBottom = UDim_new_ret4;
UIPadding.Parent = Frame2;
local UIListLayout2 = Instance.new("UIListLayout");
UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout2.Padding = UDim.new(0, 2);
UIListLayout2.Parent = Frame2;
local TextLabel = Instance.new("TextLabel");
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = Font_new_ret2 or Font_new_ret;
TextLabel.TextSize = 13;
TextLabel.TextColor3 = Color3_fromRGB_ret2;
TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel.TextStrokeTransparency = 1;
TextLabel.RichText = true;
TextLabel.Text = "";
TextLabel.Parent = Frame2;
TextLabel.LayoutOrder = 1;
TextLabel.AutomaticSize = Enum.AutomaticSize.X;
TextLabel.Size = UDim2.fromOffset(0, 16);
local Color3_new_ret, v23 = Color3.new(1, 1, 1);
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.BackgroundTransparency = 1;
TextLabel2.FontFace = v23 or Font_new_ret;
TextLabel2.TextSize = 30;
TextLabel2.TextColor3 = Color3_new_ret;
TextLabel2.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel2.TextStrokeTransparency = 1;
TextLabel2.RichText = true;
TextLabel2.Text = "";
TextLabel2.Parent = Frame2;
TextLabel2.LayoutOrder = 2;
TextLabel2.AutomaticSize = Enum.AutomaticSize.X;
TextLabel2.Size = UDim2.fromOffset(0, 32);
local UIScale2 = Instance.new("UIScale");
UIScale2.Parent = TextLabel2;
local Frame3 = Instance.new("Frame");
Frame3.LayoutOrder = 3;
Frame3.BackgroundTransparency = 1;
Frame3.AutomaticSize = Enum.AutomaticSize.X;
Frame3.Size = UDim2.fromOffset(0, 28);
Frame3.Parent = Frame2;
local UIListLayout3 = Instance.new("UIListLayout");
UIListLayout3.FillDirection = Enum.FillDirection.Horizontal;
UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout3.VerticalAlignment = Enum.VerticalAlignment.Center;
UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout3.Padding = UDim.new(0, 6);
UIListLayout3.Parent = Frame3;
local u24 = {};

for i = 0, 3 do
    local v25 = GameRules.Team(i);
    local Frame4 = Instance.new("Frame");
    Frame4.LayoutOrder = i;
    Frame4.BackgroundColor3 = v25.color;
    Frame4.Size = UDim2.fromOffset(54, 26);
    Frame4.Visible = false;
    Frame4.Parent = Frame3;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame4;
    local Color3_new_ret2 = Color3.new(1, 1, 1);
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_new_ret2;
    UIStroke2.Thickness = 2;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame4;
    local Color3_new_ret3, v26 = Color3.new(1, 1, 1);
    local TextLabel3 = Instance.new("TextLabel");
    TextLabel3.BackgroundTransparency = 1;
    TextLabel3.FontFace = v26 or Font_new_ret;
    TextLabel3.TextSize = 18;
    TextLabel3.TextColor3 = Color3_new_ret3;
    TextLabel3.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel3.TextStrokeTransparency = 1;
    TextLabel3.RichText = true;
    TextLabel3.Text = "";
    TextLabel3.Parent = Frame4;
    TextLabel3.Size = UDim2.fromScale(1, 1);
    TextLabel3.TextStrokeTransparency = 0.78;
    u24[i] = {
        frame = Frame4,
        text = TextLabel3,
        outline = UIStroke2
    };
    local _ = i;
end;

local Color3_new_ret2 = Color3.new(1, 1, 1);
local TextLabel3 = Instance.new("TextLabel");
TextLabel3.BackgroundTransparency = 1;
TextLabel3.FontFace = Font_new_ret2 or Font_new_ret;
TextLabel3.TextSize = 15;
TextLabel3.TextColor3 = Color3_new_ret2;
TextLabel3.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel3.TextStrokeTransparency = 1;
TextLabel3.RichText = true;
TextLabel3.Text = "";
TextLabel3.Parent = Frame3;
TextLabel3.LayoutOrder = 10;
TextLabel3.AutomaticSize = Enum.AutomaticSize.X;
TextLabel3.Size = UDim2.fromOffset(0, 26);
local TextLabel4 = Instance.new("TextLabel");
TextLabel4.BackgroundTransparency = 1;
TextLabel4.FontFace = Font_new_ret2 or Font_new_ret;
TextLabel4.TextSize = 14;
TextLabel4.TextColor3 = Color3_fromRGB_ret2;
TextLabel4.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel4.TextStrokeTransparency = 1;
TextLabel4.RichText = true;
TextLabel4.Text = "";
TextLabel4.Parent = Frame2;
TextLabel4.LayoutOrder = 4;
TextLabel4.AutomaticSize = Enum.AutomaticSize.X;
TextLabel4.Size = UDim2.fromOffset(0, 18);
local Frame4 = Instance.new("Frame");
Frame4.Name = "Feed";
Frame4.LayoutOrder = 2;
Frame4.BackgroundTransparency = 1;
Frame4.AutomaticSize = Enum.AutomaticSize.XY;
Frame4.Size = UDim2.fromOffset(0, 0);
Frame4.Parent = Frame;
local UIListLayout4 = Instance.new("UIListLayout");
UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout4.Padding = UDim.new(0, 3);
UIListLayout4.Parent = Frame4;
local u27 = 0;

local function addFeed(p28: string) -- Line: 233
    -- upvalues: u27 (ref), Frame4 (copy), Color3_fromRGB_ret (copy), Font_new_ret2 (copy), Font_new_ret (copy), TweenService (copy)
    u27 = u27 + 1;
    local v29 = {};

    for _, child in ipairs(Frame4:GetChildren()) do
        if child:IsA("Frame") then
            table.insert(v29, child);
        end;
    end;

    table.sort(v29, function(p30, p31) -- Line: 239
        return p30.LayoutOrder < p31.LayoutOrder;
    end);

    for i = 1, #v29 - 2 do
        v29[i]:Destroy();
        local _ = i;
    end;

    local Frame5 = Instance.new("Frame");
    Frame5.LayoutOrder = u27;
    Frame5.BackgroundColor3 = Color3_fromRGB_ret;
    Frame5.BackgroundTransparency = 0.3;
    Frame5.AutomaticSize = Enum.AutomaticSize.XY;
    Frame5.Size = UDim2.fromOffset(0, 0);
    Frame5.Parent = Frame4;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 8);
    UICorner2.Parent = Frame5;
    local UIPadding2 = Instance.new("UIPadding");
    local UDim_new_ret5 = UDim.new(0, 10);
    local UDim_new_ret6 = UDim.new(0, 10);
    UIPadding2.PaddingLeft = UDim_new_ret5;
    UIPadding2.PaddingRight = UDim_new_ret6;
    local UDim_new_ret7 = UDim.new(0, 3);
    local UDim_new_ret8 = UDim.new(0, 3);
    UIPadding2.PaddingTop = UDim_new_ret7;
    UIPadding2.PaddingBottom = UDim_new_ret8;
    UIPadding2.Parent = Frame5;
    local Color3_new_ret3 = Color3.new(1, 1, 1);
    local TextLabel5 = Instance.new("TextLabel");
    TextLabel5.BackgroundTransparency = 1;
    TextLabel5.FontFace = Font_new_ret2 or Font_new_ret;
    TextLabel5.TextSize = 15;
    TextLabel5.TextColor3 = Color3_new_ret3;
    TextLabel5.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel5.TextStrokeTransparency = 1;
    TextLabel5.RichText = true;
    TextLabel5.Text = "";
    TextLabel5.Parent = Frame5;
    TextLabel5.AutomaticSize = Enum.AutomaticSize.XY;
    TextLabel5.Size = UDim2.fromOffset(0, 0);
    TextLabel5.Text = p28;
    task.delay(5, function() -- Line: 257
        -- upvalues: Frame5 (copy), TweenService (ref), TextLabel5 (copy)
        if not Frame5.Parent then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.4);
        TweenService:Create(Frame5, TweenInfo_new_ret, {
            BackgroundTransparency = 1
        }):Play();
        TweenService:Create(TextLabel5, TweenInfo_new_ret, {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play();
        task.delay(0.4, function() -- Line: 262
            -- upvalues: Frame5 (ref)
            Frame5:Destroy();
        end);
    end);
end;

local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "GameCallout";
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.IgnoreGuiInset = true;
ScreenGui2.DisplayOrder = 6;
ScreenGui2.Parent = PlayerGui;
local Color3_new_ret3, v32 = Color3.new(1, 1, 1);
local TextLabel5 = Instance.new("TextLabel");
TextLabel5.BackgroundTransparency = 1;
TextLabel5.FontFace = v32 or Font_new_ret;
TextLabel5.TextSize = 44;
TextLabel5.TextColor3 = Color3_new_ret3;
TextLabel5.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel5.TextStrokeTransparency = 1;
TextLabel5.RichText = true;
TextLabel5.Text = "";
TextLabel5.Parent = ScreenGui2;
TextLabel5.AnchorPoint = Vector2.new(0.5, 0.5);
TextLabel5.Position = UDim2.fromScale(0.5, 0.34);
TextLabel5.Size = UDim2.new(0.9, 0, 0, 90);
TextLabel5.TextWrapped = true;
TextLabel5.TextStrokeTransparency = 0.78;
TextLabel5.Visible = false;
local UIScale3 = Instance.new("UIScale");
UIScale3.Parent = TextLabel5;
local u33 = 0;

local function showCallout(p34: string, p35, p36: number?, p37: number?) -- Line: 283
    -- upvalues: u33 (ref), TextLabel5 (copy), UIScale3 (copy), TweenService (copy)
    u33 = u33 + 1;
    local u38 = u33;
    TextLabel5.Text = p34;
    TextLabel5.TextColor3 = p35;
    TextLabel5.TextSize = p37 or 44;
    TextLabel5.TextTransparency = 0;
    TextLabel5.Visible = true;
    UIScale3.Scale = 1.6;
    TweenService:Create(UIScale3, TweenInfo.new(0.35, Enum.EasingStyle.Back), {
        Scale = 1
    }):Play();
    task.delay(p36 or 1.6, function() -- Line: 293
        -- upvalues: u33 (ref), u38 (copy), TweenService (ref), TextLabel5 (ref)
        if u33 ~= u38 then
            return;
        end;

        TweenService:Create(TextLabel5, TweenInfo.new(0.3), {
            TextTransparency = 1
        }):Play();
        task.delay(0.3, function() -- Line: 296
            -- upvalues: u33 (ref), u38 (ref), TextLabel5 (ref)
            if u33 == u38 then
                TextLabel5.Visible = false;
            end;
        end);
    end);
end;

local ScreenGui3 = Instance.new("ScreenGui");
ScreenGui3.Name = "GameLowHealth";
ScreenGui3.ResetOnSpawn = false;
ScreenGui3.IgnoreGuiInset = true;
ScreenGui3.DisplayOrder = 3;
ScreenGui3.Enabled = false;
ScreenGui3.Parent = PlayerGui;
local u39 = {};

for _, v in ipairs({ { 0, 0.5, 0, 0.5, 0.18, 1, 0 }, { 1, 0.5, 1, 0.5, 0.18, 1, 180 }, { 0.5, 0, 0.5, 0, 1, 0.18, 90 }, { 0.5, 1, 0.5, 1, 1, 0.18, -90 } }) do
    local Frame5 = Instance.new("Frame");
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = Color3.fromRGB(220, 20, 20);
    Frame5.AnchorPoint = Vector2.new(v[1], v[2]);
    Frame5.Position = UDim2.fromScale(v[3], v[4]);
    Frame5.Size = UDim2.fromScale(v[5], v[6]);
    Frame5.Parent = ScreenGui3;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = v[7];
    UIGradient.Transparency = NumberSequence.new(0.35, 1);
    UIGradient.Parent = Frame5;
    table.insert(u39, Frame5);
end;

local function anchorAt(p40: vector, p41: number) -- Line: 331
    local Part = Instance.new("Part");
    Part.Name = "GameEffect";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = p40;
    Part.Parent = workspace;
    task.delay(p41, function() -- Line: 342
        -- upvalues: Part (copy)
        Part:Destroy();
    end);

    return Part;
end;

local function ring(p42: userdata, p43, p44: number, p45: number, p46: number, p47: number, p48: number) -- Line: 346
    -- upvalues: TILE_SIZE_X (copy), TweenService (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromScale(p44 * TILE_SIZE_X, p44 * TILE_SIZE_X);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.Adornee = p42;
    local Frame5 = Instance.new("Frame");
    Frame5.BackgroundColor3 = p43;
    Frame5.BackgroundTransparency = 0.7;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.Parent = BillboardGui;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 999);
    UICorner2.Parent = Frame5;
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = p43;
    UIStroke2.Thickness = p48;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame5;
    BillboardGui.Parent = p42;
    local TweenInfo_new_ret = TweenInfo.new(p46, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p47);
    TweenService:Create(BillboardGui, TweenInfo_new_ret, {
        Size = UDim2.fromScale(p45 * TILE_SIZE_X, p45 * TILE_SIZE_X)
    }):Play();
    TweenService:Create(UIStroke2, TweenInfo_new_ret, {
        Transparency = 1
    }):Play();
    TweenService:Create(Frame5, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();
end;

local function burst(p49: vector, p50, p51: boolean) -- Line: 366
    -- upvalues: anchorAt (copy), ring (copy)
    local v52 = anchorAt(p49, 1.2);
    ring(v52, Color3.new(1, 1, 1), 0.3, p51 and 2.6 or 1.6, 0.5, 0, 4);
    ring(v52, p50, 0.3, p51 and 3.6 or 2.2, 0.75, 0.05, 5);
end;

local function floatText(p53: any, p54: string, p55, p56: number, p57: number?) -- Line: 373
    -- upvalues: anchorAt (copy), Font_new_ret (copy), PlayerGui (copy), TweenService (copy)
    if typeof(p53) == "Vector3" then
        p53 = anchorAt(p53, 1.2);
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(160, 50);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.Adornee = p53;
    local v58 = (math.random() - 0.5) * 1.2;
    local Vector3_new_ret = Vector3.new(v58, p57 or 2.9, 0.4);
    BillboardGui.StudsOffsetWorldSpace = Vector3_new_ret;
    local TextLabel6 = Instance.new("TextLabel");
    TextLabel6.BackgroundTransparency = 1;
    TextLabel6.FontFace = Font_new_ret;
    TextLabel6.TextSize = p56;
    TextLabel6.TextColor3 = p55;
    TextLabel6.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel6.TextStrokeTransparency = 1;
    TextLabel6.RichText = true;
    TextLabel6.Text = "";
    TextLabel6.Parent = BillboardGui;
    TextLabel6.Size = UDim2.fromScale(1, 1);
    TextLabel6.Text = p54;
    TextLabel6.TextStrokeTransparency = 0.78;
    local UIScale4 = Instance.new("UIScale");
    UIScale4.Scale = 0.4;
    UIScale4.Parent = TextLabel6;
    BillboardGui.Parent = PlayerGui;
    TweenService:Create(UIScale4, TweenInfo.new(0.22, Enum.EasingStyle.Back), {
        Scale = 1
    }):Play();
    TweenService:Create(BillboardGui, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        StudsOffsetWorldSpace = Vector3_new_ret + Vector3.new(0, 1.8, 0)
    }):Play();
    TweenService:Create(TextLabel6, TweenInfo.new(0.35, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0.5), {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }):Play();
    task.delay(0.9, function() -- Line: 395
        -- upvalues: BillboardGui (copy)
        BillboardGui:Destroy();
    end);
end;

local u59 = {};

local function hpColor(p60: number) -- Line: 408
    if p60 > 0.6 then
        return Color3.fromRGB(88, 224, 92);
    end;

    if p60 > 0.3 then
        return Color3.fromRGB(255, 206, 46);
    end;

    return Color3.fromRGB(255, 64, 54);
end;

local function newBar(p61: userdata) -- Line: 414
    -- upvalues: PlayerGui (copy), ItemAtlas (copy), GameRules (copy), ItemIcon (copy), MAX_HP (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "GameHealth_" .. p61.UserId;
    BillboardGui.Size = UDim2.fromOffset(160, 120);
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.1, 0.25);
    BillboardGui.LightInfluence = 0;
    BillboardGui.MaxDistance = 110;
    BillboardGui.Parent = PlayerGui;
    local Frame5 = Instance.new("Frame");
    Frame5.BackgroundTransparency = 1;
    Frame5.AnchorPoint = Vector2.new(0.5, 1);
    Frame5.Position = UDim2.new(0.5, 0, 0, 38);
    Frame5.Size = UDim2.fromOffset(74, 11);
    Frame5.Parent = BillboardGui;
    local Frame6 = Instance.new("Frame");
    Frame6.BackgroundColor3 = Color3.fromRGB(28, 20, 26);
    Frame6.Size = UDim2.fromScale(1, 1);
    Frame6.ClipsDescendants = true;
    Frame6.Parent = Frame5;
    local UICorner2 = Instance.new("UICorner");
    UICorner2.CornerRadius = UDim.new(0, 4);
    UICorner2.Parent = Frame6;
    local Color3_new_ret4 = Color3.new(1, 1, 1);
    local UIStroke2 = Instance.new("UIStroke");
    UIStroke2.Color = Color3_new_ret4;
    UIStroke2.Thickness = 2;
    UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border;
    UIStroke2.Parent = Frame6;
    local Frame7 = Instance.new("Frame");
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame7.Size = UDim2.fromScale(1, 1);
    Frame7.Parent = Frame6;
    local Frame8 = Instance.new("Frame");
    Frame8.BorderSizePixel = 0;
    Frame8.BackgroundColor3 = Color3.fromRGB(88, 224, 92);
    Frame8.Size = UDim2.fromScale(1, 1);
    Frame8.Parent = Frame6;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(170, 170, 170));
    UIGradient.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.BackgroundTransparency = 1;
    Frame9.AnchorPoint = Vector2.new(0, 0.5);
    Frame9.Position = UDim2.new(1, 4, 0.5, -2);
    Frame9.Size = UDim2.fromOffset(20, 20);
    Frame9.Visible = false;
    Frame9.Parent = Frame5;
    local v62 = ItemAtlas[GameRules.FLAG];

    if v62 then
        ItemIcon.Draw(Frame9, v62, UDim2.fromScale(1, 1));
    end;

    return {
        team = -1,
        flagTeam = nil,
        shake = 0,
        gui = BillboardGui,
        holder = Frame5,
        back = Frame6,
        fill = Frame8,
        ghost = Frame7,
        edge = UIStroke2,
        flag = Frame9,
        hp = MAX_HP
    };
end;

local function setHp(p63: table, p64: number) -- Line: 464
    -- upvalues: MAX_HP (copy), hpColor (copy), TweenService (copy)
    if p64 == p63.hp then
        return;
    end;

    local math_clamp_ret = math.clamp(p64 / MAX_HP, 0, 1);
    local v65 = p64 < p63.hp;
    p63.hp = p64;
    p63.fill.BackgroundColor3 = hpColor(math_clamp_ret);
    TweenService:Create(p63.fill, TweenInfo.new(0.12), {
        Size = UDim2.fromScale(math_clamp_ret, 1)
    }):Play();

    if not v65 then
        p63.ghost.Size = UDim2.fromScale(math_clamp_ret, 1);

        return;
    end;

    p63.shake = os.clock() + 0.25;
    TweenService:Create(p63.ghost, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
        Size = UDim2.fromScale(math_clamp_ret, 1)
    }):Play();
end;

local function syncBar(p66: userdata, p67: number, p68: number) -- Line: 480
    -- upvalues: u59 (copy), WorldNames (copy), LocalPlayer (copy), newBar (copy), GameRules (copy), setHp (copy), MAX_HP (copy), Color3_fromRGB_ret5 (copy)
    local Attribute = p66:GetAttribute("GameTeam");
    local Character = p66.Character;
    local v69;

    if Character then
        v69 = Character:FindFirstChild("TopianVisualRoot");

        if not (v69 and v69:IsA("BasePart")) then
            v69 = Character.PrimaryPart;
        end;
    else
        v69 = nil;
    end;

    local v70 = u59[p66];

    if typeof(Attribute) == "number" and v69 then
        local v71 = WorldNames.Current(LocalPlayer);
        local v72;

        if v71 == nil then
            v72 = false;
        else
            v72 = WorldNames.Current(p66) == v71;
        end;

        if v72 then
            if not v70 then
                v70 = newBar(p66);
                u59[p66] = v70;
            end;

            v70.gui.Adornee = v69;

            if v70.team ~= Attribute then
                v70.team = Attribute;
                v70.edge.Color = GameRules.Team(Attribute).color;
            end;

            local Attribute2 = p66:GetAttribute("GameHP");

            if typeof(Attribute2) ~= "number" then
                Attribute2 = MAX_HP;
            end;

            setHp(v70, Attribute2);
            local Attribute3 = p66:GetAttribute("GameShield");

            if typeof(Attribute3) == "number" and p68 < Attribute3 then
                v70.edge.Color = Color3_fromRGB_ret5;
                v70.edge.Thickness = math.sin(p67 * 12) + 2.5;
            elseif v70.edge.Thickness ~= 2 then
                v70.edge.Thickness = 2;
                v70.edge.Color = GameRules.Team(Attribute).color;
            end;

            local Attribute4 = p66:GetAttribute("GameFlag");

            if typeof(Attribute4) ~= "number" then
                Attribute4 = nil;
            end;

            if Attribute4 ~= v70.flagTeam then
                v70.flagTeam = Attribute4;
                v70.flag.Visible = Attribute4 ~= nil;

                if Attribute4 then
                    for _, descendant in ipairs(v70.flag:GetDescendants()) do
                        if descendant:IsA("ImageLabel") then
                            descendant.ImageColor3 = GameRules.Team(Attribute4).color;
                        end;
                    end;
                end;
            end;

            if Attribute4 then
                v70.flag.Rotation = math.sin(p67 * 6) * 12;
            end;

            local holder = v70.holder;
            local v73;

            if p67 < v70.shake then
                v73 = UDim2.new(0.5, math.random(-2, 2), 0, 38 + math.random(-1, 1));
            else
                v73 = UDim2.new(0.5, 0, 0, 38);
            end;

            holder.Position = v73;

            return;
        end;
    end;

    if v70 then
        v70.gui:Destroy();
        u59[p66] = nil;
    end;
end;

Players.PlayerRemoving:Connect(function(p74) -- Line: 527
    -- upvalues: u59 (copy)
    local v75 = u59[p74];

    if v75 then
        v75.gui:Destroy();
    end;

    u59[p74] = nil;
end);
local u76 = -1;

local function refreshHud(p77: any, p78: userdata?, p79: number) -- Line: 538
    -- upvalues: UIScale (copy), workspace_CurrentCamera (copy), TextLabel (copy), TextLabel2 (copy), GameRules (copy), u76 (ref), UIScale2 (copy), TweenService (copy), LocalPlayer (copy), TextLabel3 (copy), u24 (copy), Players (copy), WorldNames (copy), paint (copy), Color3_fromRGB_ret3 (copy), TopianNames (copy), Color3_fromRGB_ret2 (copy), MAX_HP (copy), TextLabel4 (copy), Color3_fromRGB_ret4 (copy)
    UIScale.Scale = math.clamp(workspace_CurrentCamera.ViewportSize.Y / 720, 0.72, 1.1);
    TextLabel.Text = string.upper((tostring(p77.n or "Game")));
    local v80 = tonumber(p77.e) or 0;

    if v80 > 0 then
        local math_ceil_ret = math.ceil(v80 - p79);
        local math_max_ret = math.max(0, math_ceil_ret);
        TextLabel2.Text = GameRules.FormatTime(math_max_ret);
        local v81;

        if math_max_ret <= 10 then
            v81 = Color3.fromRGB(255, 80, 70);
        else
            v81 = Color3.new(1, 1, 1);
        end;

        TextLabel2.TextColor3 = v81;

        if math_max_ret ~= u76 then
            u76 = math_max_ret;

            if math_max_ret <= 10 then
                UIScale2.Scale = 1.25;
                TweenService:Create(UIScale2, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                    Scale = 1
                }):Play();
            end;
        end;
    else
        TextLabel2.Text = "--:--";
        TextLabel2.TextColor3 = Color3.new(1, 1, 1);
    end;

    local Attribute = LocalPlayer:GetAttribute("GameTeam");
    local v82 = tonumber(p77.t) or 0;

    if v82 > 0 then
        TextLabel3.Visible = false;

        if p78 then
            p78 = p78:GetAttribute("GameScores");
        end;

        local v83 = {};

        if typeof(p78) == "string" then
            for i in p78:gmatch("-?%d+") do
                local v84 = tonumber(i);
                table.insert(v83, v84);
            end;
        end;

        for i = 0, 3 do
            local v85 = u24[i];
            v85.frame.Visible = i < v82;
            v85.text.Text = tostring(v83[i + 1] or 0);
            v85.outline.Transparency = Attribute == i and 0 or 0.85;
            v85.outline.Thickness = Attribute == i and 3 or 2;
            local _ = i;
        end;
    else
        u24[0].frame.Visible = false;
        u24[1].frame.Visible = false;
        u24[2].frame.Visible = false;
        u24[3].frame.Visible = false;
        TextLabel3.Visible = true;
        local v86 = (-1 / 0);
        local v87 = nil;

        for _, v in ipairs(Players:GetPlayers()) do
            local Attribute2 = v:GetAttribute("GameScore");

            if typeof(Attribute2) == "number" and v:GetAttribute("GameTeam") ~= nil then
                local v88 = WorldNames.Current(LocalPlayer);
                local v89;

                if v88 == nil then
                    v89 = false;
                else
                    v89 = WorldNames.Current(v) == v88;
                end;

                if v89 and v86 < Attribute2 then
                    v87 = v;
                    v86 = Attribute2;
                end;
            end;
        end;

        local Attribute2 = LocalPlayer:GetAttribute("GameScore");
        local v90 = {};

        if typeof(Attribute2) == "number" then
            local v91 = "You " .. paint(tostring(Attribute2), Color3_fromRGB_ret3);
            table.insert(v90, v91);
        end;

        if v87 and v87 ~= LocalPlayer then
            local success, result = pcall(TopianNames.Get, v87);

            if not success or typeof(result) ~= "string" then
                result = v87.DisplayName;
            end;

            local v92 = "1st " .. paint(result, Color3_fromRGB_ret2) .. " " .. paint(tostring(v86), Color3_fromRGB_ret3);
            table.insert(v90, v92);
        elseif v87 == LocalPlayer then
            table.insert(v90, paint("You\'re winning!", Color3.fromRGB(120, 255, 120)));
        end;

        TextLabel3.Text = #v90 <= 0 and "Free-for-all" or table.concat(v90, "  ·  ");
    end;

    if typeof(Attribute) ~= "number" then
        TextLabel4.Text = paint("Spectating", Color3_fromRGB_ret4);

        return;
    end;

    local v93 = GameRules.Team(Attribute);
    local Attribute2 = LocalPlayer:GetAttribute("GameLives");
    local Attribute3 = LocalPlayer:GetAttribute("GameHP");
    local v94 = {};
    local v95;

    if Attribute == GameRules.NO_TEAM then
        v95 = paint("Free-for-all", Color3_fromRGB_ret2);
    else
        v95 = paint(v93.name, v93.color);
    end;

    local string_format = string.format;

    if typeof(Attribute3) ~= "number" then
        Attribute3 = MAX_HP;
    end;

    v94[1], v94[2] = v95, paint(string_format("%d HP", Attribute3), Color3.fromRGB(150, 255, 150));

    if typeof(Attribute2) == "number" then
        table.insert(v94, paint(Attribute2 .. (Attribute2 == 1 and " life" or " lives"), Color3.fromRGB(255, 92, 110)));
    end;

    if typeof(LocalPlayer:GetAttribute("GameFlag")) == "number" then
        table.insert(v94, paint("Carrying a flag! Bring it to your Game Goal", Color3_fromRGB_ret3));
    end;

    TextLabel4.Text = table.concat(v94, "   ");
end;

local u96 = 0;
local u97 = 0;
RunService.Heartbeat:Connect(function() -- Line: 615
    -- upvalues: currentGame (copy), ScreenGui (copy), u96 (ref), refreshHud (copy), Players (copy), u59 (copy), syncBar (copy), LocalPlayer (copy), u97 (ref), ScreenGui3 (copy), u39 (copy)
    local os_clock_ret = os.clock();
    local v98, v99 = currentGame();
    local ServerTimeNow = workspace:GetServerTimeNow();
    ScreenGui.Enabled = v98 ~= nil;

    if v98 and u96 <= os_clock_ret then
        u96 = os_clock_ret + 0.2;
        refreshHud(v98, v99, ServerTimeNow);
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        if u59[v] or v:GetAttribute("GameTeam") ~= nil then
            syncBar(v, os_clock_ret, ServerTimeNow);
        end;
    end;

    local Attribute = LocalPlayer:GetAttribute("GameHP");
    local v100;

    if typeof(Attribute) == "number" and Attribute > 0 then
        v100 = Attribute <= 35;
    else
        v100 = false;
    end;

    local v101 = os_clock_ret < u97;
    ScreenGui3.Enabled = v100 or v101;

    if v100 or v101 then
        local v102 = v101 and 0.1 or math.sin(os_clock_ret * 7) * 0.25 + 0.35;

        for _, v in ipairs(u39) do
            v.BackgroundTransparency = v102;
        end;
    end;
end);

local function teamColorOf(p103: userdata?) -- Line: 644
    -- upvalues: GameRules (copy)
    if p103 then
        p103 = p103:GetAttribute("GameTeam");
    end;

    return GameRules.Team(p103).color;
end;

local function coloredName(p104: userdata?, p105: string) -- Line: 649
    -- upvalues: paint (copy), TopianNames (copy), GameRules (copy)
    if not p104 then
        return p105;
    end;

    local success, result = pcall(TopianNames.Get, p104);

    if not success or typeof(result) ~= "string" then
        result = p104.DisplayName;
    end;

    if p104 then
        p104 = p104:GetAttribute("GameTeam");
    end;

    return paint(result, GameRules.Team(p104).color);
end;

local u106 = {
    [3] = "RAMPAGE!",
    [5] = "KILLING SPREE!",
    [10] = "LEGENDARY!"
};
GameEvent.OnClientEvent:Connect(function(p107, p108, p109, p110, p111) -- Line: 656
    -- upvalues: Players (copy), floatText (copy), Color3_fromRGB_ret3 (copy), GameAudio (copy), LocalPlayer (copy), u97 (ref), Color3_fromRGB_ret5 (copy), GameRules (copy), burst (copy), paint (copy), TopianNames (copy), addFeed (copy), Color3_fromRGB_ret4 (copy), showCallout (copy), Color3_fromRGB_ret2 (copy), u106 (copy), anchorAt (copy), ring (copy), Frame4 (copy)
    if p107 == "Hit" then
        local v112;

        if typeof(p108) == "number" and p108 ~= 0 then
            v112 = Players:GetPlayerByUserId(p108);
        else
            v112 = nil;
        end;

        local v113;

        if v112 then
            local Character = v112.Character;

            if Character then
                v113 = Character:FindFirstChild("TopianVisualRoot");

                if not (v113 and v113:IsA("BasePart")) then
                    v113 = Character.PrimaryPart;
                end;
            else
                v113 = nil;
            end;
        else
            v113 = v112;
        end;

        if not v113 or typeof(p109) ~= "number" then
            return;
        end;

        if p110 == true then
            floatText(v113, "-" .. p109 .. "!", Color3_fromRGB_ret3, 30);
            floatText(v113, "CRIT", Color3.fromRGB(255, 140, 40), 16, 3.6);
            GameAudio.Play("Slap", v113.Position);
        else
            floatText(v113, "-" .. p109, Color3.new(1, 1, 1), 22);
        end;

        if v112 == LocalPlayer then
            u97 = os.clock() + 0.18;
        end;
    elseif p107 == "Shield" then
        local v114;

        if typeof(p108) == "number" and p108 ~= 0 then
            v114 = Players:GetPlayerByUserId(p108);
        else
            v114 = nil;
        end;

        if v114 then
            local Character = v114.Character;

            if Character then
                v114 = Character:FindFirstChild("TopianVisualRoot");

                if not (v114 and v114:IsA("BasePart")) then
                    v114 = Character.PrimaryPart;
                end;
            else
                v114 = nil;
            end;
        end;

        if v114 then
            floatText(v114, "SHIELD", Color3_fromRGB_ret5, 18);
            GameAudio.Play("GlassHit", v114.Position);
        end;
    elseif p107 == "KO" then
        local v115;

        if typeof(p108) == "number" and p108 ~= 0 then
            v115 = Players:GetPlayerByUserId(p108);
        else
            v115 = nil;
        end;

        local v116;

        if typeof(p109) == "number" and p109 ~= 0 then
            v116 = Players:GetPlayerByUserId(p109);
        else
            v116 = nil;
        end;

        if typeof(p110) ~= "Vector3" then
            p110 = nil;
        end;

        local v117;

        if v115 then
            local v118;

            if v115 then
                v118 = v115:GetAttribute("GameTeam");
            else
                v118 = v115;
            end;

            v117 = GameRules.Team(v118).color;
        else
            v117 = Color3.fromRGB(255, 255, 255);
        end;

        if p110 then
            burst(p110, v117, true);
            floatText(p110, "KO!", v117, 34, 1.4);
        end;

        local v119;

        if v116 then
            local success, result = pcall(TopianNames.Get, v116);

            if not success or typeof(result) ~= "string" then
                result = v116.DisplayName;
            end;

            local v120;

            if v116 then
                v120 = v116:GetAttribute("GameTeam");
            else
                v120 = v116;
            end;

            v119 = paint(result, GameRules.Team(v120).color);
        else
            v119 = "Someone";
        end;

        if v115 then
            local v121;

            if v115 then
                local success, result = pcall(TopianNames.Get, v115);

                if not success or typeof(result) ~= "string" then
                    result = v115.DisplayName;
                end;

                local v122;

                if v115 then
                    v122 = v115:GetAttribute("GameTeam");
                else
                    v122 = v115;
                end;

                v121 = paint(result, GameRules.Team(v122).color);
            else
                v121 = "Someone";
            end;

            addFeed(v121 .. paint("  knocked out  ", Color3_fromRGB_ret4) .. v119);
        else
            addFeed(v119 .. paint("  was knocked out", Color3_fromRGB_ret4));
        end;

        if v116 == LocalPlayer then
            local v123;

            if v115 then
                local success, result = pcall(TopianNames.Get, v115);

                if not success or typeof(result) ~= "string" then
                    result = v115.DisplayName;
                end;

                v123 = "KNOCKED OUT\n" .. paint("by " .. result, Color3_fromRGB_ret2);
            else
                v123 = "KNOCKED OUT";
            end;

            showCallout(v123, Color3.fromRGB(255, 80, 70), 1.8);

            return;
        end;

        if v115 == LocalPlayer then
            showCallout("KO!", Color3_fromRGB_ret3, 0.9, 52);
        end;
    elseif p107 == "Streak" then
        local v124;

        if typeof(p108) == "number" and p108 ~= 0 then
            v124 = Players:GetPlayerByUserId(p108);
        else
            v124 = nil;
        end;

        local v125 = u106[p109];

        if v124 and v125 then
            if v124 == LocalPlayer then
                showCallout(v125, Color3_fromRGB_ret3, 1.8, 50);
            else
                local v126;

                if v124 then
                    local success, result = pcall(TopianNames.Get, v124);

                    if not success or typeof(result) ~= "string" then
                        result = v124.DisplayName;
                    end;

                    if v124 then
                        v124 = v124:GetAttribute("GameTeam");
                    end;

                    v126 = paint(result, GameRules.Team(v124).color);
                else
                    v126 = "Someone";
                end;

                addFeed(v126 .. paint(" is on a " .. v125:lower():gsub("!", "") .. "!", Color3_fromRGB_ret3));
            end;

            GameAudio.Play("SpliceSuccess");
        end;
    elseif p107 == "Points" then
        local v127;

        if typeof(p108) == "number" and p108 ~= 0 then
            v127 = Players:GetPlayerByUserId(p108);
        else
            v127 = nil;
        end;

        if v127 then
            local Character = v127.Character;

            if Character then
                v127 = Character:FindFirstChild("TopianVisualRoot");

                if not (v127 and v127:IsA("BasePart")) then
                    v127 = Character.PrimaryPart;
                end;
            else
                v127 = nil;
            end;
        end;

        if v127 and typeof(p109) == "number" then
            local v128;

            if p109 > 0 then
                v128 = Color3_fromRGB_ret3;
            else
                v128 = Color3.fromRGB(255, 90, 90);
            end;

            floatText(v127, (p109 > 0 and "+" or "") .. p109, v128, 24, 3.5);
        end;
    elseif p107 == "Flag" then
        local v129;

        if typeof(p109) == "number" and p109 ~= 0 then
            v129 = Players:GetPlayerByUserId(p109);
        else
            v129 = nil;
        end;

        local v130 = GameRules.Team(p110);
        local v131 = paint(v130.name .. " flag", v130.color);

        if p108 == "take" then
            local v132;

            if v129 then
                local success, result = pcall(TopianNames.Get, v129);

                if not success or typeof(result) ~= "string" then
                    result = v129.DisplayName;
                end;

                local v133;

                if v129 then
                    v133 = v129:GetAttribute("GameTeam");
                else
                    v133 = v129;
                end;

                v132 = paint(result, GameRules.Team(v133).color);
            else
                v132 = "Someone";
            end;

            addFeed(v132 .. paint(" stole the ", Color3_fromRGB_ret4) .. v131);
            GameAudio.Play("Beep");

            if v129 == LocalPlayer then
                showCallout("FLAG TAKEN!\n" .. paint("Run it to your Game Goal!", Color3_fromRGB_ret2), v130.color, 2, 40);
            end;
        elseif p108 == "capture" then
            local v134;

            if v129 then
                local success, result = pcall(TopianNames.Get, v129);

                if not success or typeof(result) ~= "string" then
                    result = v129.DisplayName;
                end;

                local v135;

                if v129 then
                    v135 = v129:GetAttribute("GameTeam");
                else
                    v135 = v129;
                end;

                v134 = paint(result, GameRules.Team(v135).color);
            else
                v134 = "Someone";
            end;

            addFeed(v134 .. paint(" captured the ", Color3_fromRGB_ret4) .. v131);
            GameAudio.Play("SlotWin");

            if v129 == LocalPlayer then
                showCallout("FLAG CAPTURED!", Color3_fromRGB_ret3, 1.8, 46);
            end;
        elseif p108 == "return" then
            addFeed(paint("The ", Color3_fromRGB_ret4) .. v131 .. paint(" went home", Color3_fromRGB_ret4));
        end;
    else
        if p107 == "Goal" then
            local v136;

            if typeof(p108) == "number" and p108 ~= 0 then
                v136 = Players:GetPlayerByUserId(p108);
            else
                v136 = nil;
            end;

            if typeof(p109) == "Vector3" then
                burst(p109, GameRules.Team(p110).color, true);
            end;

            if v136 == LocalPlayer then
                showCallout("GOAL!", Color3_fromRGB_ret3, 1.2, 52);
            end;

            local Play = GameAudio.Play;

            if typeof(p109) ~= "Vector3" then
                p109 = nil;
            end;

            Play("SlotWin", p109);

            return;
        end;

        if p107 == "Smash" then
            if typeof(p108) == "Vector3" then
                burst(p108, GameRules.Team(p109).color, false);
            end;
        elseif p107 == "BlockHit" then
            if typeof(p108) == "Vector3" then
                ring(anchorAt(p108, 0.6), Color3.new(1, 1, 1), 0.6, 1.3, 0.25, 0, 3);
            end;
        elseif p107 == "Out" then
            local v137;

            if typeof(p108) == "number" and p108 ~= 0 then
                v137 = Players:GetPlayerByUserId(p108);
            else
                v137 = nil;
            end;

            local v138;

            if v137 then
                local success, result = pcall(TopianNames.Get, v137);

                if not success or typeof(result) ~= "string" then
                    result = v137.DisplayName;
                end;

                local v139;

                if v137 then
                    v139 = v137:GetAttribute("GameTeam");
                else
                    v139 = v137;
                end;

                v138 = paint(result, GameRules.Team(v139).color);
            else
                v138 = "Someone";
            end;

            addFeed(v138 .. paint(" is out of lives!", Color3.fromRGB(255, 92, 110)));

            if v137 == LocalPlayer then
                showCallout("OUT OF LIVES", Color3.fromRGB(255, 92, 110), 2.2);
            end;
        else
            if p107 == "Tick" then
                GameAudio.Play("Beep");

                return;
            end;

            if p107 == "Reset" then
                showCallout("ROUND RESET", Color3_fromRGB_ret2, 1.2, 40);

                return;
            end;

            if p107 == "Start" then
                for _, child in ipairs(Frame4:GetChildren()) do
                    if child:IsA("Frame") then
                        child:Destroy();
                    end;
                end;

                return;
            end;

            if p107 == "End" then
                for _, child in ipairs(Frame4:GetChildren()) do
                    if child:IsA("Frame") then
                        child:Destroy();
                    end;
                end;
            end;
        end;
    end;
end);