-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetImages = require(Shared.AssetImages);
local GameAudio = require(Shared.GameAudio);
local GrowtopiaText = require(Shared.GrowtopiaText);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local AdventureRules = require(Shared.AdventureRules);
local TileConfig = require(Shared.TileConfig);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local workspace_CurrentCamera = workspace.CurrentCamera;
local AdventureEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("AdventureEvent");
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "AdventureNotification";
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.DisplayOrder = 60;
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
ScreenGui.Parent = PlayerGui;
local u1 = nil;
local u2 = 0;
local u3 = {
    ["adventure.png"] = {
        aspect = 4,
        visibleWidth = 0.8515625,
        visibleBottom = 0.546875
    },
    ["game_on.png"] = {
        aspect = 4,
        visibleWidth = 0.72265625,
        visibleBottom = 0.734375
    },
    ["game_over.png"] = {
        aspect = 4,
        visibleWidth = 0.869140625,
        visibleBottom = 0.734375
    },
    ["special_event.png"] = {
        aspect = 4,
        visibleWidth = 0.8671875,
        visibleBottom = 0.734375
    }
};
local u4 = {
    aspect = 1,
    visibleWidth = 1,
    visibleBottom = 0.96875
};
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);

local function dismiss(u5: userdata, p6: number) -- Line: 62
    -- upvalues: u2 (ref), TweenService (copy), workspace_CurrentCamera (copy)
    if u2 ~= p6 or not u5.Parent then
        return;
    end;

    u2 = u2 + 1;
    local v7 = TweenService:Create(u5, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Position = UDim2.fromOffset(0, workspace_CurrentCamera.ViewportSize.Y)
    });
    v7.Completed:Once(function() -- Line: 67
        -- upvalues: u5 (copy)
        u5:Destroy();
    end);
    v7:Play();
end;

local function notify(p8: string, p9: string, u10: string?) -- Line: 73
    -- upvalues: u1 (ref), u2 (ref), workspace_CurrentCamera (copy), u3 (copy), u4 (copy), ScreenGui (copy), AssetImages (copy), Font_new_ret (copy), GrowtopiaText (copy), TweenService (copy), GameAudio (copy), dismiss (copy)
    if u1 then
        u1:Destroy();
    end;

    u2 = u2 + 1;
    local u11 = u2;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local math_min_ret = math.min(ViewportSize.X, ViewportSize.Y * 16 / 9);
    local math_floor_ret = math.floor(math_min_ret * 0.04 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 22, 64);
    local v12 = u3[p8];
    local v13;

    if v12 then
        v13 = math.max(200, math_min_ret * 0.26) / v12.visibleWidth;
    else
        v13 = math.floor(math_clamp_ret * 2.6);
    end;

    local v14 = v12 or u4;
    local v15 = v13 / v14.aspect;
    local v16 = ViewportSize.Y * 0.16;
    local Frame = Instance.new("Frame");
    Frame.Name = "Notification";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Position = UDim2.fromOffset(0, -ViewportSize.Y);
    Frame.Parent = ScreenGui;
    u1 = Frame;
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "NotificationPic";
    ImageButton.BackgroundTransparency = 1;
    ImageButton.AutoButtonColor = false;
    ImageButton.Image = AssetImages.Get(p8);
    ImageButton.ScaleType = Enum.ScaleType.Fit;
    ImageButton.AnchorPoint = Vector2.new(0.5, 0);
    ImageButton.Size = UDim2.fromOffset(v13, v15);
    ImageButton.Position = UDim2.new(0.5, 0, 0, v16);
    ImageButton.ZIndex = 3;
    ImageButton.Active = false;
    ImageButton.Parent = Frame;
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "NotificationText";
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
    TextButton.BackgroundTransparency = 0.32;
    TextButton.BorderSizePixel = 0;
    TextButton.AnchorPoint = Vector2.new(0.5, 0);
    TextButton.Position = UDim2.new(0.5, 0, 0, v16 + v15 * v14.visibleBottom + math_clamp_ret * 0.25);
    TextButton.Size = UDim2.fromOffset(math.min(ViewportSize.X * 0.9, math_min_ret * 0.95), 0);
    TextButton.AutomaticSize = Enum.AutomaticSize.Y;
    TextButton.ZIndex = 1;
    TextButton.Active = false;
    TextButton.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.PaddingTop = UDim.new(0, (math.floor(math_clamp_ret * 0.6)));
    UIPadding.PaddingBottom = UDim.new(0, (math.floor(math_clamp_ret * 0.7)));
    local UDim_new_ret = UDim.new(0, math_clamp_ret);
    local UDim_new_ret2 = UDim.new(0, math_clamp_ret);
    UIPadding.PaddingLeft = UDim_new_ret;
    UIPadding.PaddingRight = UDim_new_ret2;
    UIPadding.Parent = TextButton;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 0);
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextSize = math_clamp_ret;
    TextLabel.LineHeight = 1.05;
    TextLabel.TextWrapped = true;
    TextLabel.TextXAlignment = Enum.TextXAlignment.Center;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.RichText = true;
    TextLabel.Text = GrowtopiaText.ToRichText(p9);
    TextLabel.ZIndex = 3;
    TextLabel.Parent = TextButton;
    local v17 = TextLabel:Clone();
    v17.Name = "Shadow";
    v17.RichText = false;
    v17.Text = GrowtopiaText.Strip(p9);
    v17.TextColor3 = Color3.fromRGB(4, 12, 20);
    v17.TextTransparency = 0.64;
    v17.Position = UDim2.fromOffset(1, 1);
    v17.ZIndex = 2;
    v17.Parent = TextButton;
    TweenService:Create(Frame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.fromOffset(0, 0)
    }):Play();
    task.delay(0.8, function() -- Line: 154
        -- upvalues: u2 (ref), u11 (copy), ImageButton (copy), TextButton (copy), u10 (copy), GameAudio (ref)
        if u2 ~= u11 then
            return;
        end;

        ImageButton.Active = true;
        TextButton.Active = true;

        if u10 then
            GameAudio.Play(u10);
        end;
    end);
    ImageButton.Activated:Connect(function() -- Line: 159
        -- upvalues: dismiss (ref), Frame (copy), u11 (copy)
        dismiss(Frame, u11);
    end);
    TextButton.Activated:Connect(function() -- Line: 160
        -- upvalues: dismiss (ref), Frame (copy), u11 (copy)
        dismiss(Frame, u11);
    end);
    task.delay(3.3, function() -- Line: 161
        -- upvalues: dismiss (ref), Frame (copy), u11 (copy)
        dismiss(Frame, u11);
    end);
end;

local function visualRoot() -- Line: 168
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return nil;
    end;

    local TopianVisualRoot = Character:FindFirstChild("TopianVisualRoot");

    if TopianVisualRoot and TopianVisualRoot:IsA("BasePart") then
        return TopianVisualRoot;
    end;

    return Character.PrimaryPart;
end;

local BillboardGui = Instance.new("BillboardGui");
BillboardGui.Name = "AdventureStatus";
BillboardGui.Size = UDim2.fromOffset(300, 120);
BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 2.1, 0.2);
BillboardGui.LightInfluence = 0;
BillboardGui.MaxDistance = 110;
BillboardGui.Enabled = false;
BillboardGui.Parent = PlayerGui;
local Frame = Instance.new("Frame");
Frame.BackgroundTransparency = 1;
Frame.AnchorPoint = Vector2.new(0.5, 1);
Frame.Position = UDim2.new(0.5, 0, 0, 40);
Frame.Size = UDim2.fromOffset(300, 0);
Frame.AutomaticSize = Enum.AutomaticSize.Y;
Frame.Parent = BillboardGui;
local UIListLayout = Instance.new("UIListLayout");
UIListLayout.FillDirection = Enum.FillDirection.Vertical;
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom;
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout.Parent = Frame;
local TextLabel = Instance.new("TextLabel");
TextLabel.LayoutOrder = 1;
TextLabel.BackgroundTransparency = 1;
TextLabel.AutomaticSize = Enum.AutomaticSize.X;
TextLabel.Size = UDim2.fromOffset(0, 18);
TextLabel.FontFace = Font_new_ret2;
TextLabel.TextSize = 14;
TextLabel.TextColor3 = Color3.new(1, 1, 1);
TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
TextLabel.TextStrokeTransparency = 0.78;
TextLabel.RichText = true;
TextLabel.Parent = Frame;
local Frame2 = Instance.new("Frame");
Frame2.LayoutOrder = 2;
Frame2.BackgroundTransparency = 1;
Frame2.AutomaticSize = Enum.AutomaticSize.X;
Frame2.Size = UDim2.fromOffset(0, 24);
Frame2.Parent = Frame;
local UIListLayout2 = Instance.new("UIListLayout");
UIListLayout2.FillDirection = Enum.FillDirection.Horizontal;
UIListLayout2.Padding = UDim.new(0, 4);
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder;
UIListLayout2.Parent = Frame2;
local u18 = "";

local function drawItems() -- Line: 225
    -- upvalues: AdventureRules (copy), LocalPlayer (copy), u18 (ref), Frame2 (copy), ItemAtlas (copy), ItemIcon (copy)
    local v19 = AdventureRules.Held(LocalPlayer);
    local table_concat_ret = table.concat(v19, ",");

    if table_concat_ret == u18 then
        return;
    end;

    u18 = table_concat_ret;

    for _, child in ipairs(Frame2:GetChildren()) do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for i, v in ipairs(v19) do
        local v20;

        if v == 0 then
            v20 = nil;
        else
            v20 = ItemAtlas[v];
        end;

        if v20 then
            local Frame3 = Instance.new("Frame");
            Frame3.LayoutOrder = i;
            Frame3.BackgroundTransparency = 1;
            Frame3.Size = UDim2.fromOffset(22, 22);
            Frame3.Parent = Frame2;
            ItemIcon.Draw(Frame3, v20, UDim2.fromScale(1, 1));
        end;
    end;
end;

local function updateStatus() -- Line: 246
    -- upvalues: drawItems (copy), LocalPlayer (copy), TextLabel (copy), GrowtopiaText (copy), Frame2 (copy), u18 (ref), Frame (copy), BillboardGui (copy)
    drawItems();
    local Attribute = LocalPlayer:GetAttribute("AdventureLives");
    local Attribute2 = LocalPlayer:GetAttribute("AdventureEndsAt");
    local Attribute3 = LocalPlayer:GetAttribute("CarnivalScore");
    local Attribute4 = LocalPlayer:GetAttribute("CarnivalStatus");
    local v21 = {};

    if typeof(Attribute3) == "number" then
        table.insert(v21, string.format("`9%d pts``", Attribute3));
    end;

    if typeof(Attribute4) == "string" then
        table.insert(v21, Attribute4);
    end;

    if typeof(Attribute) == "number" and Attribute > 0 then
        local v22 = Attribute < 2 and "`4(last life!)``" or string.format("`w(%d lives)``", Attribute);
        table.insert(v21, v22);
    end;

    if typeof(Attribute2) == "number" then
        local ServerTimeNow = workspace:GetServerTimeNow();
        local math_ceil_ret = math.ceil(Attribute2 - ServerTimeNow);
        local math_max_ret = math.max(0, math_ceil_ret);
        local Attribute5 = LocalPlayer:GetAttribute("WolfRaceStart");
        local Attribute6 = LocalPlayer:GetAttribute("WolfRacePar");

        if typeof(Attribute5) == "number" and typeof(Attribute6) == "number" then
            local math_floor_ret = math.floor(ServerTimeNow - Attribute5);
            local math_max_ret2 = math.max(0, math_floor_ret);
            table.insert(v21, string.format("%s%d:%02d`` / %d:%02d   Left", math_max_ret2 < Attribute6 and "`2" or "`9", math_max_ret2 // 60, math_max_ret2 % 60, Attribute6 // 60, Attribute6 % 60));
        end;

        table.insert(v21, string.format("%s%d:%02d``", math_max_ret <= 10 and "`4" or "`w", math_max_ret // 60, math_max_ret % 60));
    end;

    TextLabel.Text = GrowtopiaText.ToRichText(table.concat(v21, " "));
    TextLabel.Visible = #v21 > 0;
    Frame2.Visible = u18 ~= "0,0,0,0,0";
    local v23 = LocalPlayer:GetAttribute("WolfRaceStart") and not Frame2.Visible and 26 or 0;
    Frame.Position = UDim2.new(0.5, 0, 0, 40 - v23);
    local Character = LocalPlayer.Character;
    local v24;

    if Character then
        v24 = Character:FindFirstChild("TopianVisualRoot");

        if not (v24 and v24:IsA("BasePart")) then
            v24 = Character.PrimaryPart;
        end;
    else
        v24 = nil;
    end;

    BillboardGui.Adornee = v24;
    local v25;

    if v24 == nil then
        v25 = false;
    else
        v25 = TextLabel.Visible or Frame2.Visible;
    end;

    BillboardGui.Enabled = v25;
end;

for _, v in ipairs({ "AdventureItems", "AdventureLives", "AdventureEndsAt", "WolfRaceStart", "WolfRacePar", "CarnivalScore", "CarnivalStatus" }) do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(updateStatus);
end;

LocalPlayer.CharacterAdded:Connect(function() -- Line: 285
    -- upvalues: updateStatus (copy)
    task.defer(updateStatus);
end);
local u26 = 0;
RunService.Heartbeat:Connect(function() -- Line: 287
    -- upvalues: u26 (ref), BillboardGui (copy), LocalPlayer (copy), updateStatus (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret < u26 then
        return;
    end;

    u26 = os_clock_ret + 0.25;

    if BillboardGui.Enabled or LocalPlayer:GetAttribute("AdventureEndsAt") ~= nil then
        updateStatus();
    end;
end);
updateStatus();
local ScreenGui2 = Instance.new("ScreenGui");
ScreenGui2.Name = "AdventureEffects";
ScreenGui2.ResetOnSpawn = false;
ScreenGui2.IgnoreGuiInset = true;
ScreenGui2.DisplayOrder = 5;
ScreenGui2.Parent = PlayerGui;

local function fly(p27: number, u28: vector, u29: boolean) -- Line: 308
    -- upvalues: ItemAtlas (copy), LocalPlayer (copy), ScreenGui2 (copy), ItemIcon (copy), RunService (copy), workspace_CurrentCamera (copy), TileConfig (copy)
    local v30 = ItemAtlas[p27];
    local Character = LocalPlayer.Character;
    local u31;

    if Character then
        u31 = Character:FindFirstChild("TopianVisualRoot");

        if not (u31 and u31:IsA("BasePart")) then
            u31 = Character.PrimaryPart;
        end;
    else
        u31 = nil;
    end;

    if not (v30 and u31) then
        return;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.BackgroundTransparency = 1;
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Parent = ScreenGui2;
    ItemIcon.Draw(Frame3, v30, UDim2.fromScale(1, 1));
    local os_clock_ret = os.clock();
    local u32 = nil;
    u32 = RunService.RenderStepped:Connect(function() -- Line: 320
        -- upvalues: os_clock_ret (copy), u31 (copy), u28 (copy), u29 (copy), workspace_CurrentCamera (ref), TileConfig (ref), Frame3 (copy), u32 (ref)
        local v33 = (os.clock() - os_clock_ret) / 0.45;
        local math_min_ret = math.min(1, v33);
        local v34;

        if u31.Parent then
            v34 = u31.Position;
        else
            v34 = u28;
        end;

        local v35;

        if u29 then
            v35 = u28;
        else
            v35 = v34;
        end;

        if not u29 then
            v34 = u28;
        end;

        local v36 = workspace_CurrentCamera:WorldToViewportPoint(v35:Lerp(v34, math_min_ret));
        local X = (workspace_CurrentCamera:WorldToViewportPoint(u28 + Vector3.new(TileConfig.TILE_SIZE_X, 0, 0)) - workspace_CurrentCamera:WorldToViewportPoint(u28)).X;
        local v37 = math.abs(X) * (1 - math_min_ret * 0.5);
        Frame3.Position = UDim2.fromOffset(v36.X, v36.Y);
        Frame3.Size = UDim2.fromOffset(v37, v37);

        if math_min_ret >= 1 then
            u32:Disconnect();
            Frame3:Destroy();
        end;
    end);
end;

AdventureEvent.OnClientEvent:Connect(function(p38: string, p39: any, p40: any, p41: any) -- Line: 337
    -- upvalues: notify (copy), fly (copy), AdventureRules (copy), GameAudio (copy)
    if p38 == "Notify" and (typeof(p39) == "string" and typeof(p40) == "string") then
        if typeof(p41) ~= "string" then
            p41 = nil;
        end;

        notify(p39, p40, p41);

        return;
    end;

    if p38 == "Pickup" and (typeof(p39) == "number" and typeof(p40) == "Vector3") then
        fly(p39, p40, true);

        return;
    end;

    if p38 == "Banana" and typeof(p39) == "Vector3" then
        fly(AdventureRules.BANANA, p39, false);

        return;
    end;

    if p38 == "Brazier" and typeof(p39) == "Vector3" then
        GameAudio.Play("FlameGo", p39);

        return;
    end;

    if p38 == "Idol" and typeof(p39) == "Vector3" then
        GameAudio.Play("Gong", p39);
    end;
end);