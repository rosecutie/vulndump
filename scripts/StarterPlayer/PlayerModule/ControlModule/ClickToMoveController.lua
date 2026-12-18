-- Decompiled with Potassium's decompiler.

local success, result = pcall(function() -- Line: 10
    return UserSettings():IsUserFeatureEnabled("UserExcludeNonCollidableForPathfinding");
end);
local u1 = success and result;
local success2, result2 = pcall(function() -- Line: 17
    return UserSettings():IsUserFeatureEnabled("UserClickToMoveSupportAgentCanClimb2");
end);
local u2 = success2 and result2;
local UserInputService = game:GetService("UserInputService");
local PathfindingService = game:GetService("PathfindingService");
local Players = game:GetService("Players");
game:GetService("Debris");
local Workspace = game:GetService("Workspace");
local CollectionService = game:GetService("CollectionService");
local GuiService = game:GetService("GuiService");
local v3 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local UserFlag = v3.getUserFlag("UserPSIASClickToMoveRelaxTeleport");
local UserFlag2 = v3.getUserFlag("UserPlayerScriptsRefactor2");
local UserFlag3 = v3.getUserFlag("UserDoubleJumpButtonFix");
local CharacterContext = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("CharacterContext");
local ClickToMoveAction = CharacterContext:WaitForChild("ClickToMoveAction");
local ClickToMovePositionAction = CharacterContext:WaitForChild("ClickToMovePositionAction");
local u4 = true;
local u5 = true;
local u6 = false;
local u7 = 1;
local u8 = 8;
local LocalPlayer = Players.LocalPlayer;
local ClickToMoveDisplay = require(script.Parent:WaitForChild("ClickToMoveDisplay"));
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local u9 = {};

local function findPlayerHumanoid(p10: userdata) -- Line: 66
    -- upvalues: u9 (copy)
    local v11;

    if p10 then
        v11 = p10.Character;
    else
        v11 = p10;
    end;

    if v11 then
        local v12 = u9[p10];

        if v12 and v12.Parent == v11 then
            return v12;
        end;

        u9[p10] = nil;
        local v13 = v11:FindFirstChildOfClass("Humanoid");

        if v13 then
            u9[p10] = v13;
        end;

        return v13;
    end;
end;

local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = nil;

local function GetCharacter() -- Line: 90
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer and LocalPlayer.Character;
end;

local function UpdateIgnoreTag(p18) -- Line: 94
    -- upvalues: u15 (ref), u16 (ref), u17 (ref), u14 (ref), LocalPlayer (copy), CollectionService (copy)
    if p18 == u15 then
        return;
    end;

    if u16 then
        u16:Disconnect();
        u16 = nil;
    end;

    if u17 then
        u17:Disconnect();
        u17 = nil;
    end;

    u15 = p18;
    local v19 = {};
    v19[1] = LocalPlayer and LocalPlayer.Character;
    u14 = v19;

    if u15 ~= nil then
        local Tagged = CollectionService:GetTagged(u15);

        for _, v in ipairs(Tagged) do
            table.insert(u14, v);
        end;

        u16 = CollectionService:GetInstanceAddedSignal(u15):Connect(function(p20) -- Line: 114
            -- upvalues: u14 (ref)
            table.insert(u14, p20);
        end);
        u17 = CollectionService:GetInstanceRemovedSignal(u15):Connect(function(p21) -- Line: 118
            -- upvalues: u14 (ref)
            for i = 1, #u14 do
                if u14[i] == p21 then
                    u14[i] = u14[#u14];
                    table.remove(u14);

                    return;
                end;

                local _ = i;
            end;
        end);
    end;
end;

local function getIgnoreList() -- Line: 130
    -- upvalues: u14 (ref), LocalPlayer (copy)
    if u14 then
        return u14;
    end;

    u14 = {};
    assert(u14, "");
    table.insert(u14, LocalPlayer and LocalPlayer.Character);

    return u14;
end;

local function minV(p22: vector, p23: vector) -- Line: 140
    local math_min_ret = math.min(p22.X, p23.X);
    local math_min_ret2 = math.min(p22.Y, p23.Y);
    local math_min_ret3 = math.min(p22.Z, p23.Z);

    return Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
end;

local function maxV(p24, p25) -- Line: 143
    local math_max_ret = math.max(p24.X, p25.X);
    local math_max_ret2 = math.max(p24.Y, p25.Y);
    local math_max_ret3 = math.max(p24.Z, p25.Z);

    return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
end;

local function getCollidableExtentsSize(p26: userdata?) -- Line: 146
    if p26 ~= nil and p26.PrimaryPart ~= nil then
        assert(p26, "");
        assert(p26.PrimaryPart, "");
        local v27 = p26.PrimaryPart.CFrame:Inverse();
        local v28 = Vector3.new(inf, inf, inf);
        local v29 = Vector3.new(-inf, -inf, -inf);

        for _, descendant in pairs(p26:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.CanCollide then
                local v30 = v27 * descendant.CFrame;
                local Vector3_new_ret = Vector3.new(descendant.Size.X / 2, descendant.Size.Y / 2, descendant.Size.Z / 2);
                local v31 = {
                    Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z),
                    Vector3.new(Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z),
                    Vector3.new(Vector3_new_ret.X, -Vector3_new_ret.Y, Vector3_new_ret.Z),
                    Vector3.new(Vector3_new_ret.X, -Vector3_new_ret.Y, -Vector3_new_ret.Z),
                    Vector3.new(-Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z),
                    Vector3.new(-Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z),
                    Vector3.new(-Vector3_new_ret.X, -Vector3_new_ret.Y, Vector3_new_ret.Z),
                    (Vector3.new(-Vector3_new_ret.X, -Vector3_new_ret.Y, -Vector3_new_ret.Z))
                };

                for _, v in ipairs(v31) do
                    local v32 = v30 * v;
                    local math_min_ret = math.min(v28.X, v32.X);
                    local math_min_ret2 = math.min(v28.Y, v32.Y);
                    local math_min_ret3 = math.min(v28.Z, v32.Z);
                    v28 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
                    local math_max_ret = math.max(v29.X, v32.X);
                    local math_max_ret2 = math.max(v29.Y, v32.Y);
                    local math_max_ret3 = math.max(v29.Z, v32.Z);
                    v29 = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
                end;
            end;
        end;

        local v33 = v29 - v28;

        if v33.X < 0 or (v33.Y < 0 or v33.Z < 0) then
            return nil;
        end;

        return v33;
    end;
end;

local function Pather(p34: any, p35: any, p36: boolean?) -- Line: 185
    -- upvalues: u6 (ref), LocalPlayer (copy), u9 (copy), u7 (ref), u1 (copy), getCollidableExtentsSize (copy), u2 (copy), PathfindingService (copy), u4 (ref), ClickToMoveDisplay (copy), u8 (ref), UserFlag (copy), RaycastParams_new_ret (copy), u14 (ref), Workspace (copy)
    local u37 = {};
    local v38;

    if p36 == nil then
        v38 = u6;
        p36 = true;
    else
        v38 = p36;
    end;

    u37.Cancelled = false;
    u37.Started = false;
    u37.Finished = Instance.new("BindableEvent");
    u37.PathFailed = Instance.new("BindableEvent");
    u37.PathComputing = false;
    u37.PathComputed = false;
    u37.OriginalTargetPoint = p34;
    u37.TargetPoint = p34;
    u37.TargetSurfaceNormal = p35;
    u37.DiedConn = nil;
    u37.SeatedConn = nil;
    u37.BlockedConn = nil;
    u37.TeleportedConn = nil;
    u37.CurrentPoint = 0;
    u37.HumanoidOffsetFromPath = Vector3.new(0, 0, 0);
    u37.CurrentWaypointPosition = nil;
    u37.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0);
    u37.CurrentWaypointPlaneDistance = 0;
    u37.CurrentWaypointNeedsJump = false;
    u37.CurrentHumanoidPosition = Vector3.new(0, 0, 0);
    u37.CurrentHumanoidVelocity = 0;
    u37.NextActionMoveDirection = Vector3.new(0, 0, 0);
    u37.NextActionJump = false;
    u37.Timeout = 0;
    local v39 = LocalPlayer;
    local v40;

    if v39 then
        v40 = v39.Character;
    else
        v40 = v39;
    end;

    local v41;

    if v40 then
        v41 = u9[v39];

        if not v41 or v41.Parent ~= v40 then
            u9[v39] = nil;
            v41 = v40:FindFirstChildOfClass("Humanoid");

            if v41 then
                u9[v39] = v41;
            end;
        end;
    else
        v41 = nil;
    end;

    u37.Humanoid = v41;
    u37.OriginPoint = nil;
    u37.AgentCanFollowPath = false;
    u37.DirectPath = false;
    u37.DirectPathRiseFirst = false;
    u37.stopTraverseFunc = nil;
    u37.setPointFunc = nil;
    u37.pointList = nil;
    local v42 = u37.Humanoid and u37.Humanoid.RootPart;

    if v42 then
        u37.OriginPoint = v42.CFrame.Position;
        local v43 = 2;
        local v44 = 5;
        local v45 = true;
        local SeatPart = u37.Humanoid.SeatPart;

        if SeatPart and SeatPart:IsA("VehicleSeat") then
            local v46 = SeatPart:FindFirstAncestorOfClass("Model");

            if v46 then
                local PrimaryPart = v46.PrimaryPart;
                v46.PrimaryPart = SeatPart;

                if p36 then
                    local ExtentsSize = v46:GetExtentsSize();
                    v43 = u7 * 0.5 * math.sqrt(ExtentsSize.X * ExtentsSize.X + ExtentsSize.Z * ExtentsSize.Z);
                    v44 = u7 * ExtentsSize.Y;
                    u37.AgentCanFollowPath = true;
                    u37.DirectPath = p36;
                    v45 = false;
                end;

                v46.PrimaryPart = PrimaryPart;
            end;
        else
            local v47 = nil;

            if u1 then
                local v48 = LocalPlayer and LocalPlayer.Character;

                if v48 ~= nil then
                    v47 = getCollidableExtentsSize(v48);
                end;
            end;

            if v47 == nil then
                v47 = (LocalPlayer and LocalPlayer.Character):GetExtentsSize();
            end;

            assert(v47, "");
            v43 = u7 * 0.5 * math.sqrt(v47.X * v47.X + v47.Z * v47.Z);
            v44 = u7 * v47.Y;
            v45 = u37.Humanoid.JumpPower > 0;
            u37.AgentCanFollowPath = true;
            u37.DirectPath = v38;
            u37.DirectPathRiseFirst = u37.Humanoid.Sit;
        end;

        if u2 then
            u37.pathResult = PathfindingService:CreatePath({
                AgentCanClimb = true,
                AgentRadius = v43,
                AgentHeight = v44,
                AgentCanJump = v45
            });
        else
            u37.pathResult = PathfindingService:CreatePath({
                AgentRadius = v43,
                AgentHeight = v44,
                AgentCanJump = v45
            });
        end;
    end;

    function u37.Cleanup(p49) -- Line: 314
        -- upvalues: u37 (copy)
        if u37.stopTraverseFunc then
            u37.stopTraverseFunc();
            u37.stopTraverseFunc = nil;
        end;

        if u37.BlockedConn then
            u37.BlockedConn:Disconnect();
            u37.BlockedConn = nil;
        end;

        if u37.DiedConn then
            u37.DiedConn:Disconnect();
            u37.DiedConn = nil;
        end;

        if u37.SeatedConn then
            u37.SeatedConn:Disconnect();
            u37.SeatedConn = nil;
        end;

        if u37.TeleportedConn then
            u37.TeleportedConn:Disconnect();
            u37.TeleportedConn = nil;
        end;

        u37.Started = false;
    end;

    function u37.Cancel(p50) -- Line: 343
        -- upvalues: u37 (copy)
        u37.Cancelled = true;
        u37:Cleanup();
    end;

    function u37.IsActive(p51) -- Line: 348
        -- upvalues: u37 (copy)
        return u37.AgentCanFollowPath and u37.Started and not u37.Cancelled;
    end;

    function u37.OnPathInterrupted(p52) -- Line: 352
        -- upvalues: u37 (copy)
        u37.Cancelled = true;
        u37:OnPointReached(false);
    end;

    function u37.ComputePath(p53) -- Line: 358
        -- upvalues: u37 (copy)
        if u37.OriginPoint then
            if u37.PathComputed or u37.PathComputing then
                return;
            end;

            u37.PathComputing = true;

            if u37.AgentCanFollowPath then
                if u37.DirectPath then
                    u37.pointList = { PathWaypoint.new(u37.OriginPoint, Enum.PathWaypointAction.Walk), PathWaypoint.new(u37.TargetPoint, u37.DirectPathRiseFirst and Enum.PathWaypointAction.Jump or Enum.PathWaypointAction.Walk) };
                    u37.PathComputed = true;
                else
                    u37.pathResult:ComputeAsync(u37.OriginPoint, u37.TargetPoint);
                    u37.pointList = u37.pathResult:GetWaypoints();
                    u37.BlockedConn = u37.pathResult.Blocked:Connect(function(p54) -- Line: 377
                        -- upvalues: u37 (ref)
                        u37:OnPathBlocked(p54);
                    end);
                    u37.PathComputed = u37.pathResult.Status == Enum.PathStatus.Success;
                end;
            end;

            u37.PathComputing = false;
        end;
    end;

    function u37.IsValidPath(p55) -- Line: 387
        -- upvalues: u37 (copy)
        u37:ComputePath();

        return u37.PathComputed and u37.AgentCanFollowPath;
    end;

    u37.Recomputing = false;

    function u37.OnPathBlocked(p56, p57) -- Line: 393
        -- upvalues: u37 (copy), u4 (ref), ClickToMoveDisplay (ref)
        if u37.CurrentPoint > p57 or u37.Recomputing then
            return;
        end;

        u37.Recomputing = true;

        if u37.stopTraverseFunc then
            u37.stopTraverseFunc();
            u37.stopTraverseFunc = nil;
        end;

        u37.OriginPoint = u37.Humanoid.RootPart.CFrame.Position;
        u37.pathResult:ComputeAsync(u37.OriginPoint, u37.TargetPoint);
        u37.pointList = u37.pathResult:GetWaypoints();

        if #u37.pointList > 0 then
            u37.HumanoidOffsetFromPath = u37.pointList[1].Position - u37.OriginPoint;
        end;

        u37.PathComputed = u37.pathResult.Status == Enum.PathStatus.Success;

        if u4 then
            local v58, v59 = ClickToMoveDisplay.CreatePathDisplay(u37.pointList);
            u37.stopTraverseFunc = v58;
            u37.setPointFunc = v59;
        end;

        if u37.PathComputed then
            u37.CurrentPoint = 1;
            u37:OnPointReached(true);
        else
            u37.PathFailed:Fire();
            u37:Cleanup();
        end;

        u37.Recomputing = false;
    end;

    function u37.OnRenderStepped(p60: table, p61: number) -- Line: 429
        -- upvalues: u37 (copy), u8 (ref)
        if u37.Started and not u37.Cancelled then
            u37.Timeout = u37.Timeout + p61;

            if u8 < u37.Timeout then
                u37:OnPointReached(false);

                return;
            end;

            u37.CurrentHumanoidPosition = u37.Humanoid.RootPart.Position + u37.HumanoidOffsetFromPath;
            u37.CurrentHumanoidVelocity = u37.Humanoid.RootPart.Velocity;

            while u37.Started and u37:IsCurrentWaypointReached() do
                u37:OnPointReached(true);
            end;

            if u37.Started then
                u37.NextActionMoveDirection = u37.CurrentWaypointPosition - u37.CurrentHumanoidPosition;

                if u37.NextActionMoveDirection.Magnitude > 1e-6 then
                    u37.NextActionMoveDirection = u37.NextActionMoveDirection.Unit;
                else
                    u37.NextActionMoveDirection = Vector3.new(0, 0, 0);
                end;

                if u37.CurrentWaypointNeedsJump then
                    u37.NextActionJump = true;
                    u37.CurrentWaypointNeedsJump = false;

                    return;
                end;

                u37.NextActionJump = false;
            end;
        end;
    end;

    function u37.IsCurrentWaypointReached(p62) -- Line: 467
        -- upvalues: u37 (copy)
        local v63;

        if u37.CurrentWaypointPlaneNormal == Vector3.new(0, 0, 0) then
            v63 = true;
        else
            local v64 = u37.CurrentWaypointPlaneNormal:Dot(u37.CurrentHumanoidPosition) - u37.CurrentWaypointPlaneDistance;
            local v65 = 0.0625 * -u37.CurrentWaypointPlaneNormal:Dot(u37.CurrentHumanoidVelocity);
            v63 = v64 < math.max(1, v65);
        end;

        if v63 then
            u37.CurrentWaypointPosition = nil;
            u37.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0);
            u37.CurrentWaypointPlaneDistance = 0;
        end;

        return v63;
    end;

    function u37.OnPointReached(p66, p67) -- Line: 494
        -- upvalues: u37 (copy)
        if not p67 or u37.Cancelled then
            u37.PathFailed:Fire();
            u37:Cleanup();

            return;
        end;

        if u37.setPointFunc then
            u37.setPointFunc(u37.CurrentPoint);
        end;

        local v68 = u37.CurrentPoint + 1;

        if #u37.pointList < v68 then
            if u37.stopTraverseFunc then
                u37.stopTraverseFunc();
            end;

            u37.Finished:Fire();
            u37:Cleanup();

            return;
        end;

        local v69 = u37.pointList[u37.CurrentPoint];
        local v70 = u37.pointList[v68];
        local State = u37.Humanoid:GetState();

        if (State == Enum.HumanoidStateType.FallingDown or State == Enum.HumanoidStateType.Freefall) and true or State == Enum.HumanoidStateType.Jumping then
            local v71 = v70.Action == Enum.PathWaypointAction.Jump;

            if not v71 and u37.CurrentPoint > 1 then
                local v72 = v69.Position - u37.pointList[u37.CurrentPoint - 1].Position;
                local v73 = v70.Position - v69.Position;
                v71 = Vector2.new(v72.x, v72.z).Unit:Dot(Vector2.new(v73.x, v73.z).Unit) < 0.996;
            end;

            if v71 then
                u37.Humanoid.FreeFalling:Wait();
                wait(0.1);
            end;
        end;

        u37:MoveToNextWayPoint(v69, v70, v68);
    end;

    function u37.MoveToNextWayPoint(p74: table, p75: userdata, p76: userdata, p77: number) -- Line: 556
        -- upvalues: u37 (copy), u2 (ref)
        u37.CurrentWaypointPlaneNormal = p75.Position - p76.Position;

        if not u2 or p76.Label ~= "Climb" then
            u37.CurrentWaypointPlaneNormal = Vector3.new(u37.CurrentWaypointPlaneNormal.X, 0, u37.CurrentWaypointPlaneNormal.Z);
        end;

        if u37.CurrentWaypointPlaneNormal.Magnitude > 1e-6 then
            u37.CurrentWaypointPlaneNormal = u37.CurrentWaypointPlaneNormal.Unit;
            u37.CurrentWaypointPlaneDistance = u37.CurrentWaypointPlaneNormal:Dot(p76.Position);
        else
            u37.CurrentWaypointPlaneNormal = Vector3.new(0, 0, 0);
            u37.CurrentWaypointPlaneDistance = 0;
        end;

        u37.CurrentWaypointNeedsJump = p76.Action == Enum.PathWaypointAction.Jump;
        u37.CurrentWaypointPosition = p76.Position;
        u37.CurrentPoint = p77;
        u37.Timeout = 0;
    end;

    function u37.Start(p78, p79) -- Line: 589
        -- upvalues: u37 (copy), ClickToMoveDisplay (ref), u4 (ref), UserFlag (ref)
        if not u37.AgentCanFollowPath then
            u37.PathFailed:Fire();

            return;
        end;

        if u37.Started then
            return;
        end;

        u37.Started = true;
        ClickToMoveDisplay.CancelFailureAnimation();

        if u4 and (p79 == nil or p79) then
            local v80, v81 = ClickToMoveDisplay.CreatePathDisplay(u37.pointList, u37.OriginalTargetPoint);
            u37.stopTraverseFunc = v80;
            u37.setPointFunc = v81;
        end;

        if #u37.pointList <= 0 then
            u37.PathFailed:Fire();

            if u37.stopTraverseFunc then
                u37.stopTraverseFunc();
            end;

            return;
        end;

        u37.HumanoidOffsetFromPath = Vector3.new(0, u37.pointList[1].Position.Y - u37.OriginPoint.Y, 0);
        u37.CurrentHumanoidPosition = u37.Humanoid.RootPart.Position + u37.HumanoidOffsetFromPath;
        u37.CurrentHumanoidVelocity = u37.Humanoid.RootPart.Velocity;
        u37.SeatedConn = u37.Humanoid.Seated:Connect(function(p82, p83) -- Line: 619
            -- upvalues: u37 (ref)
            u37:OnPathInterrupted();
        end);
        u37.DiedConn = u37.Humanoid.Died:Connect(function() -- Line: 622
            -- upvalues: u37 (ref)
            u37:OnPathInterrupted();
        end);

        if UserFlag then
            u37.lastPosition = u37.Humanoid.RootPart.CFrame.Position;
            u37.TeleportedConn = u37.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 627
                -- upvalues: u37 (ref)
                local Position = u37.Humanoid.RootPart.CFrame.Position;
                local Magnitude = (Position - u37.lastPosition).Magnitude;
                u37.lastPosition = Position;

                if u37.Humanoid.WalkSpeed < Magnitude then
                    u37:OnPathInterrupted();
                end;
            end);
        else
            u37.TeleportedConn = u37.Humanoid.RootPart:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 636
                -- upvalues: u37 (ref)
                u37:OnPathInterrupted();
            end);
        end;

        u37.CurrentPoint = 1;
        u37:OnPointReached(true);
    end;

    local v84 = u37.TargetPoint + u37.TargetSurfaceNormal * 1.5;
    local v85;

    if u14 then
        v85 = u14;
    else
        u14 = {};
        assert(u14, "");
        table.insert(u14, LocalPlayer and LocalPlayer.Character);
        v85 = u14;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v85;
    local v86 = Workspace:Raycast(v84, Vector3.new(-0, -50, -0), RaycastParams_new_ret);

    if v86 then
        u37.TargetPoint = v86.Position;
    end;

    u37:ComputePath();

    return u37;
end;

local function CheckAlive() -- Line: 667
    -- upvalues: LocalPlayer (copy), u9 (copy)
    local v87 = LocalPlayer;
    local v88;

    if v87 then
        v88 = v87.Character;
    else
        v88 = v87;
    end;

    local v89;

    if v88 then
        v89 = u9[v87];

        if not v89 or v89.Parent ~= v88 then
            u9[v87] = nil;
            v89 = v88:FindFirstChildOfClass("Humanoid");

            if v89 then
                u9[v87] = v89;
            end;
        end;
    else
        v89 = nil;
    end;

    local v90;

    if v89 == nil then
        v90 = false;
    else
        v90 = v89.Health > 0;
    end;

    return v90;
end;

local function GetEquippedTool(p91: userdata?) -- Line: 672
    if p91 ~= nil then
        for _, child in pairs(p91:GetChildren()) do
            if child:IsA("Tool") then
                return child;
            end;
        end;
    end;
end;

local function DisconnectEvent(p92) -- Line: 682
    if p92 then
        p92:Disconnect();
    end;
end;

local function calculateLocalMoveVector(p93: vector) -- Line: 688
    -- upvalues: Workspace (copy)
    local Vector3_new_ret = Vector3.new(p93.X, 0, p93.Z);

    if Vector3_new_ret.Magnitude < 1e-6 then
        return Vector2.zero;
    end;

    local Unit = Vector3_new_ret.Unit;
    local CurrentCamera = Workspace.CurrentCamera;

    if not CurrentCamera then
        return Vector2.new(Unit.X, -Unit.Z);
    end;

    local _, v94, _ = CurrentCamera.CFrame:ToEulerAnglesYXZ();
    local v95 = CFrame.Angles(0, v94, 0):VectorToObjectSpace(Unit);

    return Vector2.new(v95.X, -v95.Z);
end;

local u96 = {};
u96.__index = u96;

function u96.new() -- Line: 708
    -- upvalues: u96 (copy), UserFlag3 (copy)
    local v97 = setmetatable({}, u96);
    v97.mouse2DownTime = tick();
    v97.mouse2DownPos = Vector2.new();
    v97.mouse2UpTime = tick();
    v97.humanoidDiedConn = nil;
    v97.characterChildAddedConn = nil;
    v97.onCharacterAddedConn = nil;
    v97.characterChildRemovedConn = nil;
    v97.renderSteppedConn = nil;
    v97.menuOpenedConnection = nil;
    v97.preferredInputChangedConnection = nil;

    if not UserFlag3 then
        v97.jumpEnabled = true;
    end;

    v97.clickPressedConn = nil;
    v97.clickReleasedConn = nil;
    v97.shouldCleanupPath = false;
    v97.lastPatherJumped = false;
    v97.data = nil;
    v97.running = false;

    return v97;
end;

local u98 = nil;
local u99 = nil;
local u100 = nil;

function u96.CleanupPath(p101) -- Line: 742
    -- upvalues: u98 (ref), u99 (ref), u100 (ref)
    if u98 then
        u98:Cancel();
        u98 = nil;
    end;

    if u99 then
        u99:Disconnect();
        u99 = nil;
    end;

    if u100 then
        u100:Disconnect();
        u100 = nil;
    end;

    p101.shouldCleanupPath = true;
end;

function u96.HandleMoveTo(u102, p103, u104, u105, u106, u107) -- Line: 761
    -- upvalues: u98 (ref), u99 (ref), GetEquippedTool (copy), u100 (ref), u5 (ref), ClickToMoveDisplay (copy)
    u102.shouldCleanupPath = false;

    if u98 then
        u102:CleanupPath();
    end;

    u98 = p103;
    p103:Start(u107);
    u99 = p103.Finished.Event:Connect(function() -- Line: 770
        -- upvalues: u102 (copy), u105 (copy), GetEquippedTool (ref), u106 (copy)
        u102:CleanupPath();
        local v108 = u105 and GetEquippedTool(u106);

        if v108 then
            v108:Activate();
        end;
    end);
    u100 = p103.PathFailed.Event:Connect(function() -- Line: 779
        -- upvalues: u102 (copy), u107 (copy), u5 (ref), u98 (ref), ClickToMoveDisplay (ref), u104 (copy)
        u102:CleanupPath();

        if u107 == nil or u107 then
            local v109 = u5;

            if v109 then
                local v110 = u98 and u98:IsActive();
                v109 = not v110;
            end;

            if v109 then
                ClickToMoveDisplay.PlayFailureAnimation();
            end;

            ClickToMoveDisplay.DisplayFailureWaypoint(u104);
        end;
    end);
end;

function u96.ShowPathFailedFeedback(p111, p112) -- Line: 791
    -- upvalues: u98 (ref), u5 (ref), ClickToMoveDisplay (copy)
    if u98 and u98:IsActive() then
        u98:Cancel();
    end;

    if u5 then
        ClickToMoveDisplay.PlayFailureAnimation();
    end;

    ClickToMoveDisplay.DisplayFailureWaypoint(p112);
end;

function u96.OnTap(p113: table, p114: table, p115: vector?) -- Line: 801
    -- upvalues: Workspace (copy), LocalPlayer (copy), u9 (copy), u14 (ref), RaycastParams_new_ret (copy), Pather (copy), GetEquippedTool (copy)
    local CurrentCamera = Workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v116 = LocalPlayer;
    local v117;

    if v116 then
        v117 = v116.Character;
    else
        v117 = v116;
    end;

    local v118;

    if v117 then
        v118 = u9[v116];

        if not v118 or v118.Parent ~= v117 then
            u9[v116] = nil;
            v118 = v117:FindFirstChildOfClass("Humanoid");

            if v118 then
                u9[v116] = v118;
            end;
        end;
    else
        v118 = nil;
    end;

    local v119;

    if v118 == nil then
        v119 = false;
    else
        v119 = v118.Health > 0;
    end;

    if not v119 then
        return;
    end;

    if #p114 ~= 1 and not p115 then
        local v120 = #p114 >= 2 and (CurrentCamera and GetEquippedTool(Character));

        if v120 then
            v120:Activate();
        end;

        return;
    end;

    if not CurrentCamera then
        return;
    end;

    local v121 = CurrentCamera:ScreenPointToRay(p114[1].X, p114[1].Y);
    local v122 = nil;
    local v123;

    if u14 then
        v123 = u14;
    else
        u14 = {};
        assert(u14, "");
        table.insert(u14, LocalPlayer and LocalPlayer.Character);
        v123 = u14;
    end;

    if not v123 then
        v123 = {};
    end;

    while true do
        local v124, v125;
        local v124, v125, v122;
        local v126 = 0;

        while true do
            if v126 == 0 then
                v126 = -1;
                v125 = true;
                RaycastParams_new_ret.FilterDescendantsInstances = v123;
                v124 = Workspace:Raycast(v121.Origin, v121.Direction * 1000, RaycastParams_new_ret);

                if v124 then
                    local Instance2 = v124.Instance;

                    if not Instance2.CanCollide then
                        local v127, v128;

                        while true do
                            v127 = Instance2:FindFirstChildOfClass("Humanoid");
                            v128 = Instance2.Parent;

                            if v127 or not v128 then
                                break;
                            end;

                            Instance2 = v128;
                        end;

                        if v127 or not v128 then
                            v122 = Instance2;
                        else
                            table.insert(v123, v128);
                            v125 = false;
                            v122 = nil;
                        end;

                        v126 = 1;
                        continue;
                    end;
                end;

                v126 = 1;
                continue;
            elseif v126 == 1 then
                v126 = -1;

                if v125 then
                    if not (v124 and Character) then
                        return;
                    end;

                    local Position = v124.Position;

                    if p115 then
                        v122 = nil;
                    else
                        p115 = Position;
                    end;

                    p113:CleanupPath();
                    local v129 = Pather(p115, v124.Normal);

                    if v129:IsValidPath() then
                        p113:HandleMoveTo(v129, p115, v122, Character);

                        return;
                    end;

                    v129:Cleanup();
                    p113:ShowPathFailedFeedback(p115);

                    return;
                end;

                break;
            else
                break;
            end;
        end;
    end;
end;

function u96.DisconnectEvents(p130) -- Line: 874
    local humanoidDiedConn = p130.humanoidDiedConn;

    if humanoidDiedConn then
        humanoidDiedConn:Disconnect();
    end;

    local characterChildAddedConn = p130.characterChildAddedConn;

    if characterChildAddedConn then
        characterChildAddedConn:Disconnect();
    end;

    local onCharacterAddedConn = p130.onCharacterAddedConn;

    if onCharacterAddedConn then
        onCharacterAddedConn:Disconnect();
    end;

    local renderSteppedConn = p130.renderSteppedConn;

    if renderSteppedConn then
        renderSteppedConn:Disconnect();
    end;

    local characterChildRemovedConn = p130.characterChildRemovedConn;

    if characterChildRemovedConn then
        characterChildRemovedConn:Disconnect();
    end;

    local menuOpenedConnection = p130.menuOpenedConnection;

    if menuOpenedConnection then
        menuOpenedConnection:Disconnect();
    end;

    local preferredInputChangedConnection = p130.preferredInputChangedConnection;

    if preferredInputChangedConnection then
        preferredInputChangedConnection:Disconnect();
    end;

    local clickPressedConn = p130.clickPressedConn;

    if clickPressedConn then
        clickPressedConn:Disconnect();
    end;

    local clickReleasedConn = p130.clickReleasedConn;

    if clickReleasedConn then
        clickReleasedConn:Disconnect();
    end;
end;

function u96.OnPreferredInputChanged(p131) -- Line: 886
    -- upvalues: LocalPlayer (copy), UserInputService (copy)
    local Character = LocalPlayer.Character;

    if Character then
        local v132 = UserInputService.PreferredInput == Enum.PreferredInput.Touch;

        for _, child in pairs(Character:GetChildren()) do
            if child:IsA("Tool") then
                child.ManualActivationOnly = v132;
            end;
        end;
    end;
end;

function u96.OnCharacterAdded(u133, p134) -- Line: 898
    -- upvalues: ClickToMoveAction (copy), GuiService (copy), ClickToMovePositionAction (copy), UserFlag2 (copy), u98 (ref), UserInputService (copy)
    u133:DisconnectEvents();
    u133.clickPressedConn = ClickToMoveAction.Pressed:Connect(function() -- Line: 901
        -- upvalues: GuiService (ref), ClickToMovePositionAction (ref), UserFlag2 (ref), u133 (copy)
        local GuiInset, _ = GuiService:GetGuiInset();
        local State = ClickToMovePositionAction:GetState();

        if State.X == -1 and State.Y == -1 then
            return;
        end;

        local v135;

        if UserFlag2 then
            local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min;
            v135 = Vector2.new(State.X + Min.X, State.Y + Min.Y);
        else
            v135 = Vector2.new(State.X - GuiInset.X, State.Y - GuiInset.Y);
        end;

        u133.mouse2DownPos = v135;
        u133.mouse2DownTime = tick();
    end);
    u133.clickReleasedConn = ClickToMoveAction.Released:Connect(function() -- Line: 917
        -- upvalues: u133 (copy), u98 (ref)
        u133.mouse2UpTime = tick();
        local mouse2DownPos = u133.mouse2DownPos;

        if not (u133.data and u133.data.controlModule.actions.MoveAction) then
            return;
        end;

        local v136 = u98 or u133.data.controlModule.actions.MoveAction:GetState().Magnitude <= 0;

        if u133.mouse2UpTime - u133.mouse2DownTime < 0.25 and v136 then
            u133:OnTap({ mouse2DownPos });
        end;
    end);
    u133.menuOpenedConnection = GuiService.MenuOpened:Connect(function() -- Line: 932
        -- upvalues: u133 (copy)
        u133:CleanupPath();
    end);

    local function OnCharacterChildAdded(p137) -- Line: 936
        -- upvalues: UserInputService (ref), u133 (copy)
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch and p137:IsA("Tool") then
            p137.ManualActivationOnly = true;
        end;

        if p137:IsA("Humanoid") then
            local humanoidDiedConn = u133.humanoidDiedConn;

            if humanoidDiedConn then
                humanoidDiedConn:Disconnect();
            end;

            u133.humanoidDiedConn = p137.Died:Connect(function() -- Line: 944
            end);
        end;
    end;

    u133.characterChildAddedConn = p134.ChildAdded:Connect(function(p138) -- Line: 952
        -- upvalues: OnCharacterChildAdded (copy)
        OnCharacterChildAdded(p138);
    end);
    u133.characterChildRemovedConn = p134.ChildRemoved:Connect(function(p139) -- Line: 955
        -- upvalues: UserInputService (ref)
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch and p139:IsA("Tool") then
            p139.ManualActivationOnly = false;
        end;
    end);

    for _, child in pairs(p134:GetChildren()) do
        OnCharacterChildAdded(child);
    end;

    u133.preferredInputChangedConnection = UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 967
        -- upvalues: u133 (copy)
        u133:OnPreferredInputChanged();
    end);
end;

function u96.Start(p140) -- Line: 972
    p140:Enable(true);
end;

function u96.Stop(p141) -- Line: 976
    p141:Enable(false);
end;

function u96.Enable(u142: table, p143: boolean, p144: boolean, p145: any) -- Line: 981
    -- upvalues: LocalPlayer (copy), UserFlag3 (copy), UserInputService (copy), ClickToMoveAction (copy), ClickToMovePositionAction (copy)
    if p143 then
        if not u142.running then
            if LocalPlayer.Character then
                u142:OnCharacterAdded(LocalPlayer.Character);
            end;

            u142.onCharacterAddedConn = LocalPlayer.CharacterAdded:Connect(function(p146) -- Line: 987
                -- upvalues: u142 (copy)
                u142:OnCharacterAdded(p146);
            end);
            u142.running = true;
        end;

        if not UserFlag3 then
            u142.touchJumpController = p145;

            if u142.touchJumpController then
                u142.touchJumpController:Enable(u142.jumpEnabled);
            end;
        end;
    else
        if u142.running then
            u142:DisconnectEvents();
            u142:CleanupPath();

            if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
                local Character = LocalPlayer.Character;

                if Character then
                    for _, child in pairs(Character:GetChildren()) do
                        if child:IsA("Tool") then
                            child.ManualActivationOnly = false;
                        end;
                    end;
                end;
            end;

            u142.running = false;
        end;

        if not UserFlag3 then
            if u142.touchJumpController and not u142.jumpEnabled then
                u142.touchJumpController:Enable(true);
            end;

            u142.touchJumpController = nil;
        end;
    end;

    ClickToMoveAction.Enabled = p143;
    ClickToMovePositionAction.Enabled = p143;
    u142.wasdEnabled = p143 and p144 and p144 or false;
    u142.enabled = p143;
end;

function u96.Update(p147, p148, p149) -- Line: 1030
    -- upvalues: u98 (ref), calculateLocalMoveVector (copy)
    assert(p148.controlModule.actions.MoveAction);
    assert(p148.controlModule.actions.JumpAction);

    if not p147.data then
        p147.data = p148;
    end;

    local v150 = u98;

    if v150 then
        v150:OnRenderStepped(p149);

        if u98 and u98 == v150 then
            local v151 = calculateLocalMoveVector(v150.NextActionMoveDirection);
            local ClickToMoveScriptableBinding = p148.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding");

            if ClickToMoveScriptableBinding then
                ClickToMoveScriptableBinding:Fire(v151);
            end;

            p148.controlModule.moveVector = v151;

            if v150.NextActionJump then
                local v152 = p148.controlModule.actions.JumpAction:GetState() ~= true and p148.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding");

                if v152 then
                    v152:Fire(true);
                end;

                p147.lastPatherJumped = true;
                p148.controlModule.isJumping = true;
            elseif p147.lastPatherJumped then
                local v153 = p148.controlModule.actions.JumpAction:GetState() == true and p148.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding");

                if v153 then
                    v153:Fire(false);
                end;

                p147.lastPatherJumped = false;
                p148.controlModule.isJumping = false;
            end;
        elseif p147.lastPatherJumped then
            local v154 = p148.controlModule.actions.JumpAction:GetState() == true and p148.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding");

            if v154 then
                v154:Fire(false);
            end;

            p147.lastPatherJumped = false;
        end;
    end;

    if p147.shouldCleanupPath then
        p147.shouldCleanupPath = false;
        local ClickToMoveScriptableBinding = p148.controlModule.actions.MoveAction:FindFirstChild("ClickToMoveScriptableBinding");

        if ClickToMoveScriptableBinding then
            ClickToMoveScriptableBinding:Fire(Vector2.zero);
        end;

        p148.controlModule.moveVector = Vector2.zero;
        p147.lastPatherJumped = false;
        local ClickToMoveScriptableBinding2 = p148.controlModule.actions.JumpAction:FindFirstChild("ClickToMoveScriptableBinding");

        if ClickToMoveScriptableBinding2 then
            ClickToMoveScriptableBinding2:Fire(false);
        end;

        p148.controlModule.isJumping = false;
    end;
end;

function u96.SetShowPath(p155, p156) -- Line: 1106
    -- upvalues: u4 (ref)
    u4 = p156;
end;

function u96.GetShowPath(p157) -- Line: 1110
    -- upvalues: u4 (ref)
    return u4;
end;

function u96.SetWaypointTexture(p158, p159) -- Line: 1114
    -- upvalues: ClickToMoveDisplay (copy)
    ClickToMoveDisplay.SetWaypointTexture(p159);
end;

function u96.GetWaypointTexture(p160) -- Line: 1118
    -- upvalues: ClickToMoveDisplay (copy)
    return ClickToMoveDisplay.GetWaypointTexture();
end;

function u96.SetWaypointRadius(p161, p162) -- Line: 1122
    -- upvalues: ClickToMoveDisplay (copy)
    ClickToMoveDisplay.SetWaypointRadius(p162);
end;

function u96.GetWaypointRadius(p163) -- Line: 1126
    -- upvalues: ClickToMoveDisplay (copy)
    return ClickToMoveDisplay.GetWaypointRadius();
end;

function u96.SetEndWaypointTexture(p164, p165) -- Line: 1130
    -- upvalues: ClickToMoveDisplay (copy)
    ClickToMoveDisplay.SetEndWaypointTexture(p165);
end;

function u96.GetEndWaypointTexture(p166) -- Line: 1134
    -- upvalues: ClickToMoveDisplay (copy)
    return ClickToMoveDisplay.GetEndWaypointTexture();
end;

function u96.SetWaypointsAlwaysOnTop(p167, p168) -- Line: 1138
    -- upvalues: ClickToMoveDisplay (copy)
    ClickToMoveDisplay.SetWaypointsAlwaysOnTop(p168);
end;

function u96.GetWaypointsAlwaysOnTop(p169) -- Line: 1142
    -- upvalues: ClickToMoveDisplay (copy)
    return ClickToMoveDisplay.GetWaypointsAlwaysOnTop();
end;

function u96.SetFailureAnimationEnabled(p170, p171) -- Line: 1146
    -- upvalues: u5 (ref)
    u5 = p171;
end;

function u96.GetFailureAnimationEnabled(p172) -- Line: 1150
    -- upvalues: u5 (ref)
    return u5;
end;

function u96.SetIgnoredPartsTag(p173, p174) -- Line: 1154
    -- upvalues: UpdateIgnoreTag (copy)
    UpdateIgnoreTag(p174);
end;

function u96.GetIgnoredPartsTag(p175) -- Line: 1158
    -- upvalues: u15 (ref)
    return u15;
end;

function u96.SetUseDirectPath(p176, p177) -- Line: 1162
    -- upvalues: u6 (ref)
    u6 = p177;
end;

function u96.GetUseDirectPath(p178) -- Line: 1166
    -- upvalues: u6 (ref)
    return u6;
end;

function u96.SetAgentSizeIncreaseFactor(p179: table, p180: number) -- Line: 1170
    -- upvalues: u7 (ref)
    u7 = p180 / 100 + 1;
end;

function u96.GetAgentSizeIncreaseFactor(p181) -- Line: 1174
    -- upvalues: u7 (ref)
    return (u7 - 1) * 100;
end;

function u96.SetUnreachableWaypointTimeout(p182, p183) -- Line: 1178
    -- upvalues: u8 (ref)
    u8 = p183;
end;

function u96.GetUnreachableWaypointTimeout(p184) -- Line: 1182
    -- upvalues: u8 (ref)
    return u8;
end;

if not UserFlag3 then
    function u96.SetUserJumpEnabled(p185, p186) -- Line: 1187
        p185.jumpEnabled = p186;

        if p185.touchJumpController then
            p185.touchJumpController:Enable(p186);
        end;
    end;

    function u96.GetUserJumpEnabled(p187) -- Line: 1194
        return p187.jumpEnabled;
    end;
end;

function u96.MoveTo(p188, p189, p190, p191) -- Line: 1199
    -- upvalues: LocalPlayer (copy), Pather (copy)
    local Character = LocalPlayer.Character;

    if Character == nil then
        return false;
    end;

    local v192 = Pather(p189, Vector3.new(0, 1, 0), p191);

    if not (v192 and v192:IsValidPath()) then
        return false;
    end;

    p188:HandleMoveTo(v192, p189, nil, Character, p190);

    return true;
end;

return u96;