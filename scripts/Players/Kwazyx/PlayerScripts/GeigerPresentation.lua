-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local GameAudio = require(Shared.GameAudio);
local TileConfig = require(Shared.TileConfig);
local GeigerPulse = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GeigerPulse");
local u1 = {
    [0] = Color3.fromRGB(255, 64, 54),
    [1] = Color3.fromRGB(255, 220, 46),
    [2] = Color3.fromRGB(76, 255, 96),
    [3] = Color3.fromRGB(255, 255, 255)
};
local TILE_SIZE_X = TileConfig.TILE_SIZE_X;
local Font_new_ret = Font.new("rbxassetid://11702779409", Enum.FontWeight.Bold);

local function ring(p2: userdata, p3, p4: number, p5: number, p6: number, p7: number, p8: number) -- Line: 31
    -- upvalues: TILE_SIZE_X (copy), TweenService (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "GeigerRing";
    BillboardGui.Size = UDim2.fromScale(p4 * TILE_SIZE_X, p4 * TILE_SIZE_X);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.Adornee = p2;
    local Frame = Instance.new("Frame");
    Frame.BackgroundColor3 = p3;
    Frame.BackgroundTransparency = 0.82;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = BillboardGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = p3;
    UIStroke.Thickness = p8;
    UIStroke.Parent = Frame;
    BillboardGui.Parent = p2;
    local TweenInfo_new_ret = TweenInfo.new(p6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p7);
    TweenService:Create(BillboardGui, TweenInfo_new_ret, {
        Size = UDim2.fromScale(p5 * TILE_SIZE_X, p5 * TILE_SIZE_X)
    }):Play();
    TweenService:Create(UIStroke, TweenInfo_new_ret, {
        Transparency = 1
    }):Play();
    TweenService:Create(Frame, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();
end;

local function arrow(p9: userdata, p10, p11) -- Line: 58
    -- upvalues: TILE_SIZE_X (copy), Font_new_ret (copy), TweenService (copy)
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "GeigerArrow";
    BillboardGui.Size = UDim2.fromOffset(44, 44);
    BillboardGui.LightInfluence = 0;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.Adornee = p9;
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(p11.X, p11.Y, 0) * TILE_SIZE_X * 1.5;
    local TextLabel = Instance.new("TextLabel");
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.FontFace = Font_new_ret;
    TextLabel.Text = "➤";
    TextLabel.TextScaled = true;
    TextLabel.TextColor3 = p10;
    TextLabel.TextStrokeColor3 = Color3.fromRGB(4, 12, 20);
    TextLabel.TextStrokeTransparency = 0.78;
    local math_atan2_ret = math.atan2(p11.Y, p11.X);
    TextLabel.Rotation = -math.deg(math_atan2_ret);
    TextLabel.Parent = BillboardGui;
    BillboardGui.Parent = p9;
    TweenService:Create(TextLabel, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    }):Play();
end;

GeigerPulse.OnClientEvent:Connect(function(p12, p13, p14) -- Line: 82
    -- upvalues: u1 (copy), ring (copy), GameAudio (copy), arrow (copy)
    if typeof(p12) ~= "number" or typeof(p13) ~= "Vector3" then
        return;
    end;

    local v15 = u1[p12];

    if not v15 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "GeigerPulse";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.Position = p13;
    Part.Parent = workspace;

    if p12 ~= 3 then
        ring(Part, v15, 0.5, 3, 0.75, 0, 3);

        if typeof(p14) == "Vector2" and p14.Magnitude > 0.5 then
            arrow(Part, v15, p14);
        end;

        GameAudio.Play("Beep", p13);
        task.delay(0.9, function() -- Line: 107
            -- upvalues: Part (copy)
            Part:Destroy();
        end);

        return;
    end;

    ring(Part, v15, 0.4, 5, 0.9, 0, 5);
    ring(Part, u1[2], 0.4, 4, 0.8, 0.1, 3);
    ring(Part, u1[1], 0.4, 3.2, 0.7, 0.2, 3);
    ring(Part, u1[0], 0.4, 2.4, 0.6, 0.3, 3);
    GameAudio.Play("SpliceSuccess", p13);
    task.delay(1.4, function() -- Line: 102
        -- upvalues: Part (copy)
        Part:Destroy();
    end);
end);