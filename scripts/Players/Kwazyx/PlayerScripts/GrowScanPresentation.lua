-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GameAudio = require(Shared.GameAudio);
local ItemAtlas = require(Shared.ItemAtlas);
local ItemIcon = require(Shared.ItemIcon);
local TileConfig = require(Shared.TileConfig);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local GrowScanTarget = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GrowScanTarget");
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local u1 = TILE_SIZE_X * 1.65;
local Color3_fromRGB_ret = Color3.fromRGB(76, 255, 180);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 209, 102);
local Color3_fromRGB_ret3 = Color3.fromRGB(125, 255, 90);
local Color3_fromRGB_ret4 = Color3.fromRGB(12, 26, 36);
local Color3_fromRGB_ret5 = Color3.fromRGB(235, 255, 245);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 244, 214);
local Color3_fromRGB_ret7 = Color3.fromRGB(8, 18, 26);
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://11702779409", Enum.FontWeight.SemiBold);
local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "GrowScanLocator";
ScreenGui.ResetOnSpawn = false;
ScreenGui.IgnoreGuiInset = true;
ScreenGui.DisplayOrder = 18;
ScreenGui.Parent = PlayerGui;
local Frame = Instance.new("Frame");
Frame.Name = "TargetBox";
Frame.AnchorPoint = Vector2.new(0.5, 0.5);
Frame.BackgroundColor3 = Color3_fromRGB_ret;
Frame.BackgroundTransparency = 0.82;
Frame.BorderSizePixel = 0;
Frame.Visible = false;
Frame.Parent = ScreenGui;
local UICorner = Instance.new("UICorner");
UICorner.CornerRadius = UDim.new(0, 6);
UICorner.Parent = Frame;
local UIStroke = Instance.new("UIStroke");
UIStroke.Color = Color3_fromRGB_ret;
UIStroke.Thickness = 3;
UIStroke.Parent = Frame;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Icon";
Frame2.AnchorPoint = Vector2.new(0.5, 1);
Frame2.Position = UDim2.new(0.5, 0, 0, -6);
Frame2.Size = UDim2.fromOffset(26, 26);
Frame2.BackgroundColor3 = Color3_fromRGB_ret4;
Frame2.BackgroundTransparency = 0.15;
Frame2.BorderSizePixel = 0;
Frame2.Parent = Frame;
local UICorner2 = Instance.new("UICorner");
UICorner2.CornerRadius = UDim.new(0, 5);
UICorner2.Parent = Frame2;
local UIStroke2 = Instance.new("UIStroke");
UIStroke2.Color = Color3_fromRGB_ret;
UIStroke2.Thickness = 1.5;
UIStroke2.Parent = Frame2;
local Frame3 = Instance.new("Frame");
Frame3.Name = "Pointer";
Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
Frame3.Size = UDim2.fromOffset(56, 56);
Frame3.BackgroundTransparency = 1;
Frame3.Visible = false;
Frame3.Parent = ScreenGui;
local TextLabel = Instance.new("TextLabel");
TextLabel.Name = "Arrow";
TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
TextLabel.Position = UDim2.fromScale(0.5, 0.42);
TextLabel.Size = UDim2.fromOffset(36, 36);
TextLabel.BackgroundTransparency = 1;
TextLabel.FontFace = Font_new_ret;
TextLabel.Text = "➤";
TextLabel.TextScaled = true;
TextLabel.TextColor3 = Color3_fromRGB_ret;
TextLabel.TextStrokeColor3 = Color3_fromRGB_ret7;
TextLabel.TextStrokeTransparency = 0.78;
TextLabel.Parent = Frame3;
local TextLabel2 = Instance.new("TextLabel");
TextLabel2.Name = "Distance";
TextLabel2.AnchorPoint = Vector2.new(0.5, 1);
TextLabel2.Position = UDim2.fromScale(0.5, 1);
TextLabel2.Size = UDim2.fromOffset(44, 18);
TextLabel2.BackgroundColor3 = Color3_fromRGB_ret4;
TextLabel2.BackgroundTransparency = 0.15;
TextLabel2.BorderSizePixel = 0;
TextLabel2.FontFace = Font_new_ret2;
TextLabel2.TextSize = 12;
TextLabel2.TextColor3 = Color3_fromRGB_ret5;
TextLabel2.TextStrokeTransparency = 1;
TextLabel2.Text = "";
TextLabel2.Parent = Frame3;
local UICorner3 = Instance.new("UICorner");
UICorner3.CornerRadius = UDim.new(0, 4);
UICorner3.Parent = TextLabel2;
local UIStroke3 = Instance.new("UIStroke");
UIStroke3.Color = Color3_fromRGB_ret;
UIStroke3.Thickness = 1.2;
UIStroke3.Parent = TextLabel2;
local u2 = nil;

local function clearTrack() -- Line: 140
    -- upvalues: u2 (ref), Frame3 (copy), Frame (copy)
    u2 = nil;
    Frame3.Visible = false;
    Frame.Visible = false;
end;

local function setBoxIcon(p3: number) -- Line: 146
    -- upvalues: Frame2 (copy), ItemAtlas (copy), ItemIcon (copy)
    for _, child in ipairs(Frame2:GetChildren()) do
        if not (child:IsA("UICorner") or child:IsA("UIStroke")) then
            child:Destroy();
        end;
    end;

    local v4 = ItemAtlas[p3];

    if not v4 then
        Frame2.Visible = false;

        return;
    end;

    Frame2.Visible = true;
    local v5 = v4.seed and 0.65 or 0.82;
    ItemIcon.Draw(Frame2, v4, UDim2.fromScale(v5, v5), true);
end;

GrowScanTarget.OnClientEvent:Connect(function(p6, p7, p8, p9) -- Line: 162
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), setBoxIcon (copy), TextLabel (copy), UIStroke3 (copy), TextLabel2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), UIStroke (copy), UIStroke2 (copy), Frame (copy), u2 (ref)
    if typeof(p6) ~= "number" or (typeof(p7) ~= "table" or typeof(p9) ~= "string") then
        return;
    end;

    local v10 = {};

    for _, v in ipairs(p7) do
        if typeof(v) == "Vector3" then
            table.insert(v10, v);
        end;
    end;

    if #v10 == 0 then
        return;
    end;

    local v11 = typeof(p8) ~= "string" and "block" or p8;
    local v12 = v11 == "bound";
    local v13;

    if v12 then
        v13 = Color3_fromRGB_ret2;
    else
        v13 = Color3_fromRGB_ret;
    end;

    setBoxIcon(p6);
    TextLabel.TextColor3 = v13;
    UIStroke3.Color = v13;
    local v14;

    if v12 then
        v14 = Color3_fromRGB_ret6;
    else
        v14 = Color3_fromRGB_ret5;
    end;

    TextLabel2.TextColor3 = v14;
    UIStroke.Color = v13;
    UIStroke2.Color = v13;
    Frame.BackgroundColor3 = v13;
    u2 = {
        arrivedAt = nil,
        itemId = p6,
        positions = v10,
        mode = v11,
        worldName = p9,
        expiresAt = os.clock() + 15
    };
end);
RunService:BindToRenderStep("GrowScanLocator", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 191
    -- upvalues: u2 (ref), Frame3 (copy), Frame (copy), LocalPlayer (copy), PlayerGui (copy), TILE_SIZE_X (copy), u1 (copy), UIStroke (copy), Color3_fromRGB_ret3 (copy), UIStroke2 (copy), GameAudio (copy), TextLabel (copy), TextLabel2 (copy)
    local v15 = u2;

    if not v15 then
        return;
    end;

    local os_clock_ret = os.clock();

    if v15.expiresAt <= os_clock_ret then
        u2 = nil;
        Frame3.Visible = false;
        Frame.Visible = false;

        return;
    end;

    local Character = LocalPlayer.Character;
    local v16;

    if Character then
        v16 = Character:FindFirstChild("HumanoidRootPart");
    else
        v16 = Character;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (Character and (v16 and (v16:IsA("BasePart") and workspace_CurrentCamera))) then
        u2 = nil;
        Frame3.Visible = false;
        Frame.Visible = false;

        return;
    end;

    if Character:GetAttribute("WorldName") ~= v15.worldName then
        u2 = nil;
        Frame3.Visible = false;
        Frame.Visible = false;

        return;
    end;

    if PlayerGui:GetAttribute("PetBattleCamera") == true or PlayerGui:GetAttribute("WorldMenuOpen") == true then
        Frame3.Visible = false;
        Frame.Visible = false;

        return;
    end;

    local Position = v16.Position;
    local v17 = v15.positions[1];
    local v18 = (1 / 0);

    for _, v in ipairs(v15.positions) do
        local v19 = v.X - Position.X;
        local v20 = v.Y - Position.Y;
        local v21 = v19 * v19 + v20 * v20;

        if v21 < v18 then
            v17 = v;
            v18 = v21;
        end;
    end;

    local math_sqrt_ret = math.sqrt(v18);
    local v22, v23 = workspace_CurrentCamera:WorldToViewportPoint(v17);
    local v24 = workspace_CurrentCamera:WorldToViewportPoint(v17 + Vector3.new(TILE_SIZE_X, 0, 0)).X - v22.X;
    local math_abs_ret = math.abs(v24);
    local math_clamp_ret = math.clamp(math_abs_ret, 28, 128);

    if v23 and v22.Z > 0 then
        Frame.Visible = true;
        Frame.Size = UDim2.fromOffset(math.round(math_clamp_ret * 1.12), (math.round(math_clamp_ret * 1.12)));
        Frame.Position = UDim2.fromOffset(math.round(v22.X), (math.round(v22.Y)));
    else
        Frame.Visible = false;
    end;

    if math_sqrt_ret <= u1 then
        if not v15.arrivedAt then
            v15.arrivedAt = os_clock_ret;
            v15.expiresAt = math.min(v15.expiresAt, os_clock_ret + 1.6);
            UIStroke.Color = Color3_fromRGB_ret3;
            UIStroke2.Color = Color3_fromRGB_ret3;
            Frame.BackgroundColor3 = Color3_fromRGB_ret3;
            GameAudio.Play("Beep", v17);
        end;

        Frame3.Visible = false;

        return;
    end;

    local v25 = (v17.X - Position.X) / math_sqrt_ret;
    local v26 = (v17.Y - Position.Y) / math_sqrt_ret;
    local v27, v28 = workspace_CurrentCamera:WorldToViewportPoint((Vector3.new(Position.X + v25 * TILE_SIZE_X * 1.65, Position.Y + v26 * TILE_SIZE_X * 1.65, Position.Z)));

    if not v28 or v27.Z <= 0 then
        Frame3.Visible = false;

        return;
    end;

    Frame3.Visible = true;
    Frame3.Position = UDim2.fromOffset(math.round(v27.X), (math.round(v27.Y)));
    local math_atan2_ret = math.atan2(v26, v25);
    TextLabel.Rotation = -math.deg(math_atan2_ret);
    local string_format = string.format;
    local math_floor_ret = math.floor(math_sqrt_ret / TILE_SIZE_X + 0.5);
    TextLabel2.Text = string_format("%dt", (math.max(1, math_floor_ret)));
end);