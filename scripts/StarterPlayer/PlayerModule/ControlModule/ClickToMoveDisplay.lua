-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = "rbxasset://textures/ui/traildot.png";
local u3 = "rbxasset://textures/ui/waypoint.png";
local u4 = false;
local UDim2_fromOffset_ret = UDim2.fromOffset(42, 50);
local Vector2_new_ret = Vector2.new(0, 0.5);
local Vector2_new_ret2 = Vector2.new(0, 1);
local Vector2_new_ret3 = Vector2.new(0, 0.5);
local Vector2_new_ret4 = Vector2.new(0.1, 0.5);
local Vector2_new_ret5 = Vector2.new(-0.1, 0.5);
local Vector2_new_ret6 = Vector2.new(1.5, 1.5);
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Workspace = game:GetService("Workspace");
local LocalPlayer = Players.LocalPlayer;

local function CreateWaypointTemplates() -- Line: 50
    -- upvalues: Vector2_new_ret6 (ref), u4 (ref), u2 (ref), UDim2_fromOffset_ret (copy), Vector2_new_ret (copy), u3 (ref), Vector2_new_ret3 (copy)
    local Part = Instance.new("Part");
    Part.Size = Vector3.new(1, 1, 1);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.Name = "TrailDot";
    Part.Transparency = 1;
    local ImageHandleAdornment = Instance.new("ImageHandleAdornment");
    ImageHandleAdornment.Name = "TrailDotImage";
    ImageHandleAdornment.Size = Vector2_new_ret6;
    ImageHandleAdornment.SizeRelativeOffset = Vector3.new(0, 0, -0.1);
    ImageHandleAdornment.AlwaysOnTop = u4;
    ImageHandleAdornment.Image = u2;
    ImageHandleAdornment.Adornee = Part;
    ImageHandleAdornment.Parent = Part;
    local Part2 = Instance.new("Part");
    Part2.Size = Vector3.new(2, 2, 2);
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.Name = "EndWaypoint";
    Part2.Transparency = 1;
    local ImageHandleAdornment2 = Instance.new("ImageHandleAdornment");
    ImageHandleAdornment2.Name = "TrailDotImage";
    ImageHandleAdornment2.Size = Vector2_new_ret6;
    ImageHandleAdornment2.SizeRelativeOffset = Vector3.new(0, 0, -0.1);
    ImageHandleAdornment2.AlwaysOnTop = u4;
    ImageHandleAdornment2.Image = u2;
    ImageHandleAdornment2.Adornee = Part2;
    ImageHandleAdornment2.Parent = Part2;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "EndWaypointBillboard";
    BillboardGui.Size = UDim2_fromOffset_ret;
    BillboardGui.LightInfluence = 0;
    BillboardGui.SizeOffset = Vector2_new_ret;
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.Adornee = Part2;
    BillboardGui.Parent = Part2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = u3;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Parent = BillboardGui;
    local Part3 = Instance.new("Part");
    Part3.Size = Vector3.new(2, 2, 2);
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.Name = "FailureWaypoint";
    Part3.Transparency = 1;
    local ImageHandleAdornment3 = Instance.new("ImageHandleAdornment");
    ImageHandleAdornment3.Name = "TrailDotImage";
    ImageHandleAdornment3.Size = Vector2_new_ret6;
    ImageHandleAdornment3.SizeRelativeOffset = Vector3.new(0, 0, -0.1);
    ImageHandleAdornment3.AlwaysOnTop = u4;
    ImageHandleAdornment3.Image = u2;
    ImageHandleAdornment3.Adornee = Part3;
    ImageHandleAdornment3.Parent = Part3;
    local BillboardGui2 = Instance.new("BillboardGui");
    BillboardGui2.Name = "FailureWaypointBillboard";
    BillboardGui2.Size = UDim2_fromOffset_ret;
    BillboardGui2.LightInfluence = 0;
    BillboardGui2.SizeOffset = Vector2_new_ret3;
    BillboardGui2.AlwaysOnTop = true;
    BillboardGui2.Adornee = Part3;
    BillboardGui2.Parent = Part3;
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.new(0, 0, 0, 0);
    Frame.Position = UDim2.fromScale(0.5, 1);
    Frame.Parent = BillboardGui2;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Image = u3;
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Position = UDim2.fromOffset(-UDim2_fromOffset_ret.X.Offset / 2, -UDim2_fromOffset_ret.Y.Offset);
    ImageLabel2.Size = UDim2_fromOffset_ret;
    ImageLabel2.Parent = Frame;

    return Part, Part2, Part3;
end;

local u5, u6, u7 = CreateWaypointTemplates();

local function getTrailDotParent() -- Line: 134
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera;
    local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay");

    if not ClickToMoveDisplay then
        ClickToMoveDisplay = Instance.new("Model");
        ClickToMoveDisplay.Name = "ClickToMoveDisplay";
        ClickToMoveDisplay.Parent = CurrentCamera;
    end;

    return ClickToMoveDisplay;
end;

local function placePathWaypoint(p8: any, p9: vector) -- Line: 145
    -- upvalues: RaycastParams_new_ret (copy), Workspace (copy), LocalPlayer (copy)
    RaycastParams_new_ret.FilterDescendantsInstances = { Workspace.CurrentCamera, LocalPlayer.Character };
    local v10 = Workspace:Raycast(p9 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), RaycastParams_new_ret);

    if v10 then
        p8.CFrame = CFrame.lookAlong(v10.Position, v10.Normal);
        local CurrentCamera = Workspace.CurrentCamera;
        local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay");

        if not ClickToMoveDisplay then
            ClickToMoveDisplay = Instance.new("Model");
            ClickToMoveDisplay.Name = "ClickToMoveDisplay";
            ClickToMoveDisplay.Parent = CurrentCamera;
        end;

        p8.Parent = ClickToMoveDisplay;
    end;
end;

local u11 = {};
u11.__index = u11;

function u11.Destroy(p12) -- Line: 158
    p12.DisplayModel:Destroy();
end;

function u11.NewDisplayModel(p13, p14) -- Line: 162
    -- upvalues: u5 (ref), placePathWaypoint (copy)
    local v15 = u5:Clone();
    placePathWaypoint(v15, p14);

    return v15;
end;

function u11.new(p16, p17) -- Line: 168
    -- upvalues: u11 (copy)
    local v18 = setmetatable({}, u11);
    v18.DisplayModel = v18:NewDisplayModel(p16);
    v18.ClosestWayPoint = p17;

    return v18;
end;

local u19 = {};
u19.__index = u19;

function u19.Destroy(p20) -- Line: 180
    p20.Destroyed = true;
    p20.Tween:Cancel();
    p20.DisplayModel:Destroy();
end;

function u19.NewDisplayModel(p21, p22) -- Line: 186
    -- upvalues: u6 (ref), placePathWaypoint (copy)
    local v23 = u6:Clone();
    placePathWaypoint(v23, p22);

    return v23;
end;

function u19.CreateTween(p24) -- Line: 192
    -- upvalues: TweenService (copy), Vector2_new_ret2 (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, true);
    local v25 = TweenService:Create(p24.DisplayModel.EndWaypointBillboard, TweenInfo_new_ret, {
        SizeOffset = Vector2_new_ret2
    });
    v25:Play();

    return v25;
end;

function u19.TweenInFrom(p26: table, p27: vector) -- Line: 203
    -- upvalues: TweenService (copy)
    p26.DisplayModel.EndWaypointBillboard.StudsOffset = Vector3.new(0, (p27 - p26.DisplayModel.Position).Y, 0);
    local TweenInfo_new_ret = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v28 = TweenService:Create(p26.DisplayModel.EndWaypointBillboard, TweenInfo_new_ret, {
        StudsOffset = Vector3.new(0, 0, 0)
    });
    v28:Play();

    return v28;
end;

function u19.new(p29: vector, p30: number?, p31: vector?) -- Line: 214
    -- upvalues: u19 (copy)
    local u32 = setmetatable({}, u19);
    u32.DisplayModel = u32:NewDisplayModel(p29);
    u32.Destroyed = false;

    if p31 and (p31 - p29).Magnitude > 5 then
        u32.Tween = u32:TweenInFrom(p31);
        coroutine.wrap(function() -- Line: 221
            -- upvalues: u32 (copy)
            u32.Tween.Completed:Wait();

            if not u32.Destroyed then
                u32.Tween = u32:CreateTween();
            end;
        end)();
    else
        u32.Tween = u32:CreateTween();
    end;

    u32.ClosestWayPoint = p30;

    return u32;
end;

local u33 = {};
u33.__index = u33;

function u33.Hide(p34) -- Line: 238
    p34.DisplayModel.Parent = nil;
end;

function u33.Destroy(p35) -- Line: 242
    p35.DisplayModel:Destroy();
end;

function u33.NewDisplayModel(p36, p37) -- Line: 246
    -- upvalues: u7 (ref), placePathWaypoint (copy), RaycastParams_new_ret (copy), Workspace (copy), LocalPlayer (copy)
    local v38 = u7:Clone();
    placePathWaypoint(v38, p37);
    RaycastParams_new_ret.FilterDescendantsInstances = { Workspace.CurrentCamera, LocalPlayer.Character };
    local v39 = Workspace:Raycast(p37 + Vector3.new(0, 2.5, 0), Vector3.new(-0, -10, -0), RaycastParams_new_ret);

    if v39 then
        v38.CFrame = CFrame.lookAlong(v39.Position, v39.Normal);
        local CurrentCamera = Workspace.CurrentCamera;
        local ClickToMoveDisplay = CurrentCamera:FindFirstChild("ClickToMoveDisplay");

        if not ClickToMoveDisplay then
            ClickToMoveDisplay = Instance.new("Model");
            ClickToMoveDisplay.Name = "ClickToMoveDisplay";
            ClickToMoveDisplay.Parent = CurrentCamera;
        end;

        v38.Parent = ClickToMoveDisplay;
    end;

    return v38;
end;

function u33.RunFailureTween(p40) -- Line: 259
    -- upvalues: TweenService (copy), Vector2_new_ret4 (copy), Vector2_new_ret5 (copy), Vector2_new_ret3 (copy)
    wait(0.125);
    local TweenInfo_new_ret = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v41 = TweenService:Create(p40.DisplayModel.FailureWaypointBillboard, TweenInfo_new_ret, {
        SizeOffset = Vector2_new_ret4
    });
    v41:Play();
    TweenService:Create(p40.DisplayModel.FailureWaypointBillboard.Frame, TweenInfo_new_ret, {
        Rotation = 10
    }):Play();
    v41.Completed:wait();
    local TweenInfo_new_ret2 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true);
    local v42 = TweenService:Create(p40.DisplayModel.FailureWaypointBillboard, TweenInfo_new_ret2, {
        SizeOffset = Vector2_new_ret5
    });
    v42:Play();
    local TweenInfo_new_ret3 = TweenInfo.new(0.125, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 3, true);
    TweenService:Create(p40.DisplayModel.FailureWaypointBillboard.Frame.ImageLabel, TweenInfo_new_ret3, {
        ImageColor3 = Color3.new(0.75, 0.75, 0.75)
    }):Play();
    TweenService:Create(p40.DisplayModel.FailureWaypointBillboard.Frame, TweenInfo_new_ret3, {
        Rotation = -10
    }):Play();
    v42.Completed:wait();
    local TweenInfo_new_ret4 = TweenInfo.new(0.0625, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v43 = TweenService:Create(p40.DisplayModel.FailureWaypointBillboard, TweenInfo_new_ret4, {
        SizeOffset = Vector2_new_ret3
    });
    v43:Play();
    TweenService:Create(p40.DisplayModel.FailureWaypointBillboard.Frame, TweenInfo_new_ret4, {
        Rotation = 0
    }):Play();
    v43.Completed:wait();
    wait(0.125);
end;

function u33.new(p44) -- Line: 330
    -- upvalues: u33 (copy)
    local v45 = setmetatable({}, u33);
    v45.DisplayModel = v45:NewDisplayModel(p44);

    return v45;
end;

local Animation = Instance.new("Animation");
Animation.AnimationId = "rbxassetid://2874840706";
local u46 = nil;

local function getFailureAnimationTrack(p47) -- Line: 344
    -- upvalues: u46 (ref), Animation (copy)
    if p47 == nil then
        return u46;
    end;

    u46 = p47:LoadAnimation(Animation);
    assert(u46, "");
    u46.Priority = Enum.AnimationPriority.Action;
    u46.Looped = false;

    return u46;
end;

local function findPlayerHumanoid() -- Line: 355
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        return Character:FindFirstChildOfClass("Humanoid");
    end;
end;

local function createTrailDots(p48: table, p49: vector) -- Line: 362
    -- upvalues: u11 (copy), u19 (copy)
    local v50 = {};
    local v51 = 1;

    for i = 1, #p48 - 1 do
        local v52 = (p48[i].Position - p48[#p48].Position).Magnitude < 3;
        local v53;

        if i % 2 == 0 then
            v53 = not v52;
        else
            v53 = false;
        end;

        local v54;

        if v53 then
            v50[v51] = u11.new(p48[i].Position, i);
            v51 = v51 + 1;
            v54 = i;
        else
            v54 = i;
        end;
    end;

    local v55 = u19.new(p48[#p48].Position, #p48, p49);
    table.insert(v50, v55);
    local v56 = {};
    local v57 = 1;

    for i = #v50, 1, -1 do
        v56[v57] = v50[i];
        v57 = v57 + 1;
        local _ = i;
    end;

    return v56;
end;

local function getTrailDotScale(p58: number, p59) -- Line: 387
    return p59 * (math.clamp(p58 - 10, 0, 90) / 90 * 1.5 + 1);
end;

local u60 = 0;

function v1.CreatePathDisplay(u61, p62) -- Line: 396
    -- upvalues: u60 (ref), createTrailDots (copy), RunService (copy), Workspace (copy), Vector2_new_ret6 (ref)
    u60 = u60 + 1;
    local u63 = createTrailDots(u61, p62);

    local function removePathBeforePoint(p64) -- Line: 400
        -- upvalues: u63 (copy)
        for i = #u63, 1, -1 do
            local v65 = u63[i];

            if v65.ClosestWayPoint > p64 then
                break;
            end;

            v65:Destroy();
            u63[i] = nil;
            local _ = i;
        end;
    end;

    local u66 = "ClickToMoveResizeTrail" .. u60;
    RunService:BindToRenderStep(u66, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 414, Name: resizeTrailDots
        -- upvalues: u63 (copy), RunService (ref), u66 (copy), Workspace (ref), Vector2_new_ret6 (ref)
        if #u63 == 0 then
            RunService:UnbindFromRenderStep(u66);

            return;
        end;

        local Position = Workspace.CurrentCamera.CFrame.Position;

        for i = 1, #u63 do
            local TrailDotImage = u63[i].DisplayModel:FindFirstChild("TrailDotImage");
            local v67;

            if TrailDotImage then
                TrailDotImage.Size = Vector2_new_ret6 * (math.clamp((u63[i].DisplayModel.Position - Position).Magnitude - 10, 0, 90) / 90 * 1.5 + 1);
                v67 = i;
            else
                v67 = i;
            end;
        end;
    end);

    return function() -- Line: 430, Name: removePath
        -- upvalues: removePathBeforePoint (copy), u61 (copy)
        removePathBeforePoint(#u61);
    end, removePathBeforePoint;
end;

local u68 = nil;

function v1.DisplayFailureWaypoint(p69) -- Line: 438
    -- upvalues: u68 (ref), u33 (copy)
    if u68 then
        u68:Hide();
    end;

    local u70 = u33.new(p69);
    u68 = u70;
    coroutine.wrap(function() -- Line: 444
        -- upvalues: u70 (ref)
        u70:RunFailureTween();
        u70:Destroy();
        u70 = nil;
    end)();
end;

function v1.CreateEndWaypoint(p71) -- Line: 451
    -- upvalues: u19 (copy)
    return u19.new(p71);
end;

function v1.PlayFailureAnimation() -- Line: 455
    -- upvalues: LocalPlayer (copy), u46 (ref), Animation (copy)
    local Character = LocalPlayer.Character;
    local v72;

    if Character then
        v72 = Character:FindFirstChildOfClass("Humanoid");
    else
        v72 = nil;
    end;

    if v72 then
        local v73;

        if v72 == nil then
            v73 = u46;
        else
            u46 = v72:LoadAnimation(Animation);
            assert(u46, "");
            u46.Priority = Enum.AnimationPriority.Action;
            u46.Looped = false;
            v73 = u46;
        end;

        v73:Play();
    end;
end;

function v1.CancelFailureAnimation() -- Line: 463
    -- upvalues: u46 (ref)
    if u46 ~= nil and u46.IsPlaying then
        u46:Stop();
    end;
end;

function v1.SetWaypointTexture(p74) -- Line: 469
    -- upvalues: u2 (ref), u5 (ref), u6 (ref), u7 (ref), CreateWaypointTemplates (copy)
    u2 = p74;
    local v75, v76, v77 = CreateWaypointTemplates();
    u5 = v75;
    u6 = v76;
    u7 = v77;
end;

function v1.GetWaypointTexture() -- Line: 474
    -- upvalues: u2 (ref)
    return u2;
end;

function v1.SetWaypointRadius(p78) -- Line: 478
    -- upvalues: Vector2_new_ret6 (ref), u5 (ref), u6 (ref), u7 (ref), CreateWaypointTemplates (copy)
    Vector2_new_ret6 = Vector2.new(p78, p78);
    local v79, v80, v81 = CreateWaypointTemplates();
    u5 = v79;
    u6 = v80;
    u7 = v81;
end;

function v1.GetWaypointRadius() -- Line: 483
    -- upvalues: Vector2_new_ret6 (ref)
    return Vector2_new_ret6.X;
end;

function v1.SetEndWaypointTexture(p82) -- Line: 487
    -- upvalues: u3 (ref), u5 (ref), u6 (ref), u7 (ref), CreateWaypointTemplates (copy)
    u3 = p82;
    local v83, v84, v85 = CreateWaypointTemplates();
    u5 = v83;
    u6 = v84;
    u7 = v85;
end;

function v1.GetEndWaypointTexture() -- Line: 492
    -- upvalues: u3 (ref)
    return u3;
end;

function v1.SetWaypointsAlwaysOnTop(p86) -- Line: 496
    -- upvalues: u4 (ref), u5 (ref), u6 (ref), u7 (ref), CreateWaypointTemplates (copy)
    u4 = p86;
    local v87, v88, v89 = CreateWaypointTemplates();
    u5 = v87;
    u6 = v88;
    u7 = v89;
end;

function v1.GetWaypointsAlwaysOnTop() -- Line: 501
    -- upvalues: u4 (ref)
    return u4;
end;

return v1;