-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Workspace = game:GetService("Workspace");
local StarterPlayer = game:GetService("StarterPlayer");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local VRService = game:GetService("VRService");
local ContextActionService = game:GetService("ContextActionService");
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"));
local v2 = CommonUtils.get("FlagUtil");
local UserFlag = v2.getUserFlag("UserVRFixCameraCloseArticulation");
local u3 = v2.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v2.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local UserFlag2 = v2.getUserFlag("UserPlayerScriptsBindActivateOnIAS");
local u4 = v2.getUserFlag("UserPlayerScriptsPlayerControlState2") or v2.getUserFlag("UserPlayerScriptsPlayerControlState2GA");
local UserFlag3 = v2.getUserFlag("UserPlayerScriptsTaskDeferSimulation");
local UserFlag4 = v2.getUserFlag("UserPlayerScriptsFixSAuthRenderStepMove");
local UserFlag5 = v2.getUserFlag("UserPlayerScriptsSupportMicroGamepad");
local UserFlag6 = v2.getUserFlag("UserAbilitiesUserInterfaceA");
local UserFlag7 = v2.getUserFlag("UserAbilitiesUserInterfaceC");
local UserFlag8 = v2.getUserFlag("UserPSUseBindToAnimation");
local UserFlag9 = v2.getUserFlag("UserServerAuthorityDontSetAutoRotate");
local UserFlag10 = v2.getUserFlag("UserPlayerModuleEngineAPI");
local UserFlag11 = v2.getUserFlag("UserControlModuleDisabledUpdate");
local ActionController = require(script:WaitForChild("ActionController"));
local u5;

if u3 or u4 then
    u5 = require(script:WaitForChild("InputReplication"));
else
    u5 = nil;
end;

local u6;

if u3 then
    u6 = require(script:WaitForChild("InputSlots"));
else
    u6 = nil;
end;

local u7;

if RunService:IsClient() then
    u7 = require(script:WaitForChild("DynamicThumbstick"));
else
    u7 = nil;
end;

local ClassicThumbstick = require(script:WaitForChild("ClassicThumbstick"));
local ClickToMoveController = require(script:WaitForChild("ClickToMoveController"));
local TouchJump = require(script:WaitForChild("TouchJump"));
local u8;

if u3 then
    u8 = require(script:WaitForChild("TouchAbilities"));
else
    u8 = nil;
end;

local u9;

if u3 then
    u9 = require(script:WaitForChild("AbilitiesOverflowMenu"));
else
    u9 = nil;
end;

local u10;

if u3 then
    u10 = require(script:WaitForChild("AbilitiesKeybindBar"));
else
    u10 = nil;
end;

local VehicleController = require(script:WaitForChild("VehicleController"));
local u11, u12;

if u3 then
    u11 = require(script:WaitForChild("AvatarAbilitiesInterface"));
    u12 = u11.get(Players.LocalPlayer);
else
    u12 = nil;
    u11 = nil;
end;

local CameraRotationAction = script.Parent:WaitForChild("InputContexts"):WaitForChild("CameraContext"):WaitForChild("CameraRotationAction");
local u13 = CommonUtils.get("VRFirstPersonState");
local u14 = {
    [Enum.TouchMovementMode.DPad] = u7,
    [Enum.DevTouchMovementMode.DPad] = u7,
    [Enum.TouchMovementMode.Thumbpad] = u7,
    [Enum.DevTouchMovementMode.Thumbpad] = u7,
    [Enum.TouchMovementMode.Thumbstick] = ClassicThumbstick,
    [Enum.DevTouchMovementMode.Thumbstick] = ClassicThumbstick,
    [Enum.TouchMovementMode.DynamicThumbstick] = u7,
    [Enum.DevTouchMovementMode.DynamicThumbstick] = u7,
    [Enum.TouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevTouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.TouchMovementMode.Default] = u7,
    [Enum.ComputerMovementMode.Default] = ActionController,
    [Enum.ComputerMovementMode.KeyboardMouse] = ActionController,
    [Enum.DevComputerMovementMode.KeyboardMouse] = ActionController,
    [Enum.DevComputerMovementMode.Scriptable] = nil,
    [Enum.ComputerMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevComputerMovementMode.ClickToMove] = ClickToMoveController
};

function u1.new() -- Line: 122
    -- upvalues: u1 (copy), RunService (copy), Players (copy), VehicleController (copy), UserFlag10 (copy), UserGameSettings (copy), u3 (copy), u12 (ref), GuiService (copy), UserInputService (copy), UserFlag2 (copy), ContextActionService (copy)
    local u15 = setmetatable({}, u1);

    if RunService:IsServer() then
        return u15;
    end;

    u15.controllers = {};
    u15.activeControlModule = nil;
    u15.activeController = nil;
    u15.touchJumpController = nil;
    u15.touchAbilitiesController = nil;
    u15.abilitiesOverflowController = nil;
    u15.abilitiesKeybindBarController = nil;
    u15.moveFunction = Players.LocalPlayer.Move;
    u15.humanoid = nil;
    u15.controlsEnabled = true;
    u15.enabled = false;
    u15.humanoidSeatedConn = nil;
    u15.vehicleController = nil;
    u15.touchControlFrame = nil;
    u15.abilitiesGui = nil;
    u15.abilitiesFrame = nil;
    u15.currentTorsoAngle = 0;
    u15.inputMoveVector = Vector3.new(0, 0, 0);
    u15.renderedRotationOverride = nil;
    u15.vehicleController = VehicleController.new();

    if not UserFlag10 then
        Players.LocalPlayer.CharacterAdded:Connect(function(p16) -- Line: 160
            -- upvalues: u15 (copy)
            u15:OnCharacterAdded(p16);
        end);
        Players.LocalPlayer.CharacterRemoving:Connect(function(p17) -- Line: 163
            -- upvalues: u15 (copy)
            u15:OnCharacterRemoving(p17);
        end);

        if Players.LocalPlayer.Character then
            u15:OnCharacterAdded(Players.LocalPlayer.Character);
        end;
    end;

    UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() -- Line: 171
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() -- Line: 174
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
    end);
    UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function() -- Line: 178
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- Line: 181
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
    end);

    if u3 then
        u12:GetEnabledChangedSignal():Connect(function() -- Line: 185
            -- upvalues: u15 (copy)
            u15:UpdateAbilitiesControllers();
        end);
    end;

    u15.playerGui = nil;
    u15.touchGui = nil;
    u15.playerGuiAddedConn = nil;
    GuiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function() -- Line: 196
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
        u15:UpdateActiveControlModuleEnabled();
    end);
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 201
        -- upvalues: u15 (copy)
        u15:UpdateMovementMode();
    end);
    u15.playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not u15.playerGui then
        u15.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(p18) -- Line: 207
            -- upvalues: u15 (copy), u3 (ref)
            if p18:IsA("PlayerGui") then
                u15.playerGui = p18;
                u15.playerGuiAddedConn:Disconnect();
                u15.playerGuiAddedConn = nil;
                u15:UpdateMovementMode();

                if u3 then
                    u15:UpdateAbilitiesControllers();
                end;
            end;
        end);
    end;

    if UserFlag2 then
        ContextActionService:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2);
    end;

    return u15;
end;

local function _fireCustomInputs(p19: userdata) -- Line: 228
    -- upvalues: UserFlag11 (copy), UserGameSettings (copy)
    assert(not UserFlag11);
    local InputContexts = p19:FindFirstChild("InputContexts");

    if InputContexts == nil then
        return;
    end;

    local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

    if CharacterContext == nil then
        return;
    end;

    local RotationAction = CharacterContext:FindFirstChild("RotationAction");
    local v20 = RotationAction and RotationAction:FindFirstChild("RotationScriptableBinding");

    if v20 then
        v20:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative);
    end;
end;

function u1.restoreSimulatedRotation(p21) -- Line: 249
    local renderedRotationOverride = p21.renderedRotationOverride;

    if renderedRotationOverride == nil then
        return;
    end;

    if renderedRotationOverride.rootPart.Parent ~= nil then
        renderedRotationOverride.rootPart.CFrame = CFrame.new(renderedRotationOverride.rootPart.CFrame.Position) * renderedRotationOverride.simulatedRotation;
    end;

    p21.renderedRotationOverride = nil;
end;

function u1.applyRenderedRotation(p22) -- Line: 260
    -- upvalues: Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera;
    local humanoid = p22.humanoid;
    local v23;

    if humanoid then
        v23 = humanoid.RootPart;
    else
        v23 = humanoid;
    end;

    if CurrentCamera == nil or (v23 == nil or (humanoid.Sit or (humanoid.SeatPart ~= nil or (v23:IsGrounded() or humanoid:GetState() == Enum.HumanoidStateType.Swimming)))) then
        return;
    end;

    local LookVector = CurrentCamera.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        return;
    end;

    if p22.renderedRotationOverride ~= nil and p22.renderedRotationOverride.rootPart ~= v23 then
        p22:restoreSimulatedRotation();
    end;

    if p22.renderedRotationOverride == nil then
        p22.renderedRotationOverride = {
            rootPart = v23,
            simulatedRotation = v23.CFrame.Rotation
        };
    end;

    local Position = v23.CFrame.Position;
    v23.CFrame = CFrame.lookAt(Position, Position + Vector3_new_ret);
end;

local function _cloneInputs(p24: userdata) -- Line: 292
    -- upvalues: StarterPlayer (copy)
    local v25 = StarterPlayer.PlayerModule.InputContexts:Clone();
    v25.CharacterContext.Enabled = true;
    v25.CameraContext.Enabled = true;
    v25.Parent = p24;
end;

function u1.InitializeServerAuthority(u26) -- Line: 299
    -- upvalues: RunService (copy), u3 (copy), Players (copy), u5 (copy), StarterPlayer (copy), _cloneInputs (copy), u4 (copy), UserFlag3 (copy), u11 (ref), UserFlag8 (copy), UserFlag9 (copy), UserFlag11 (copy), _fireCustomInputs (copy), UserGameSettings (copy), u12 (ref)
    if RunService:IsServer() then
        if u3 then
            for _, v in Players:GetPlayers() do
                u5.CloneInputsIfAbsent(v);
            end;

            Players.PlayerAdded:Connect(u5.CloneInputsIfAbsent);
        else
            for _, v in Players:GetPlayers() do
                local v27 = StarterPlayer.PlayerModule.InputContexts:Clone();
                v27.CharacterContext.Enabled = true;
                v27.CameraContext.Enabled = true;
                v27.Parent = v;
            end;

            Players.PlayerAdded:Connect(_cloneInputs);
        end;

        if u4 then
            for _, v in Players:GetPlayers() do
                u5.createPlayerControlState(v);
            end;

            Players.PlayerAdded:Connect(u5.createPlayerControlState);
        end;

        if u3 and UserFlag3 then
            for _, v in Players:GetPlayers() do
                u11.get(v);
            end;

            Players.PlayerAdded:Connect(function(p28) -- Line: 324
                -- upvalues: u11 (ref)
                u11.get(p28);
            end);
        end;

        if UserFlag8 then
            RunService:BindToAnimation(function(p29) -- Line: 330
                -- upvalues: Players (ref), u26 (copy)
                for _, v in Players:GetPlayers() do
                    u26:ProcessInputs(v);
                end;
            end, Enum.StepFrequency.Hz60);
        else
            RunService:BindToSimulation(function(p30) -- Line: 336
                -- upvalues: Players (ref), u26 (copy)
                for _, v in Players:GetPlayers() do
                    u26:ProcessInputs(v);
                end;
            end, Enum.StepFrequency.Hz60);
        end;
    else
        if u4 then
            u5.watchForPlayerControlState(Players.LocalPlayer);
        end;

        if UserFlag9 then
            RunService.PreAnimation:Connect(function() -- Line: 348
                -- upvalues: u26 (copy)
                u26:restoreSimulatedRotation();
            end);
        end;

        RunService:BindToRenderStep("CameraInput", Enum.RenderPriority.Last.Value, function() -- Line: 353
            -- upvalues: UserFlag11 (ref), u4 (ref), u5 (ref), Players (ref), u26 (copy), u3 (ref), _fireCustomInputs (ref), UserFlag9 (ref), UserGameSettings (ref), u12 (ref)
            if not UserFlag11 then
                if u4 then
                    u5.writeInputToCS(Players.LocalPlayer, u26);
                elseif u3 then
                    u5.FireCustomInputs(Players.LocalPlayer);
                else
                    _fireCustomInputs(Players.LocalPlayer);
                end;
            end;

            if UserFlag9 and (UserGameSettings.RotationType == Enum.RotationType.CameraRelative and not (u3 and u12:isEnabled())) then
                u26:applyRenderedRotation();
            end;
        end);

        if UserFlag8 then
            RunService:BindToAnimation(function(p31) -- Line: 373
                -- upvalues: u26 (copy), Players (ref)
                u26:ProcessInputs(Players.LocalPlayer);
            end, Enum.StepFrequency.Hz60);
        else
            RunService:BindToSimulation(function(p32) -- Line: 377
                -- upvalues: u26 (copy), Players (ref)
                u26:ProcessInputs(Players.LocalPlayer);
            end, Enum.StepFrequency.Hz60);
        end;
    end;

    if u26.data and u26.data.eventBus then
        u26.data.isServerAuthority = true;
        u26.data.eventBus:publish("SERVER_AUTHORITY_CHANGED", true);
    end;
end;

local function NormalizeAngle(p33) -- Line: 389
    local v34 = (p33 + 12.566370614359172) % 6.283185307179586;

    if v34 > 3.141592653589793 then
        v34 = v34 - 6.283185307179586;
    end;

    return v34;
end;

local function AverageAngle(p35, p36) -- Line: 397
    local v37 = (p36 - p35 + 12.566370614359172) % 6.283185307179586;

    if v37 > 3.141592653589793 then
        v37 = v37 - 6.283185307179586;
    end;

    local v38 = (p35 + v37 / 2 + 12.566370614359172) % 6.283185307179586;

    if v38 > 3.141592653589793 then
        v38 = v38 - 6.283185307179586;
    end;

    return v38;
end;

function u1.GetEstimatedVRTorsoFrame(p39) -- Line: 402
    -- upvalues: VRService (copy)
    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
    local _, v40, _ = UserCFrame:ToEulerAnglesYXZ();
    local v41 = -v40;

    if VRService:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and VRService:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        local UserCFrame2 = VRService:GetUserCFrame(Enum.UserCFrame.LeftHand);
        local UserCFrame3 = VRService:GetUserCFrame(Enum.UserCFrame.RightHand);
        local v42 = UserCFrame.Position - UserCFrame2.Position;
        local v43 = UserCFrame.Position - UserCFrame3.Position;
        local v44 = -math.atan2(v42.X, v42.Z);
        local v45 = (-math.atan2(v43.X, v43.Z) - v44 + 12.566370614359172) % 6.283185307179586;

        if v45 > 3.141592653589793 then
            v45 = v45 - 6.283185307179586;
        end;

        local v46 = (v44 + v45 / 2 + 12.566370614359172) % 6.283185307179586;

        if v46 > 3.141592653589793 then
            v46 = v46 - 6.283185307179586;
        end;

        local v47 = (v41 - p39.currentTorsoAngle + 12.566370614359172) % 6.283185307179586;

        if v47 > 3.141592653589793 then
            v47 = v47 - 6.283185307179586;
        end;

        local v48 = (v46 - p39.currentTorsoAngle + 12.566370614359172) % 6.283185307179586;

        if v48 > 3.141592653589793 then
            v48 = v48 - 6.283185307179586;
        end;

        local v49;

        if v48 > -1.5707963267948966 then
            v49 = v48 < 1.5707963267948966;
        else
            v49 = false;
        end;

        if not v49 then
            v48 = v47;
        end;

        local math_min_ret = math.min(v48, v47);
        local math_max_ret = math.max(v48, v47);
        local v50 = 0;

        if math_min_ret > 0 then
            math_max_ret = math_min_ret;
        elseif math_max_ret >= 0 then
            math_max_ret = v50;
        end;

        p39.currentTorsoAngle = math_max_ret + p39.currentTorsoAngle;
    else
        p39.currentTorsoAngle = v41;
    end;

    return CFrame.new(UserCFrame.Position) * CFrame.fromEulerAnglesYXZ(0, -p39.currentTorsoAngle, 0);
end;

function u1.GetActiveController(p51) -- Line: 447
    return p51.activeController;
end;

function u1.UpdateAbilitiesControllers(p52) -- Line: 451
    -- upvalues: UserInputService (copy), ClickToMoveController (copy), ClassicThumbstick (copy), u7 (ref), u12 (ref), TouchJump (copy), u8 (copy), UserFlag6 (copy), UserFlag7 (copy), u9 (copy), u10 (copy)
    local v53 = p52.enabled and p52.touchControlFrame;

    if v53 then
        if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
            v53 = (p52.activeControlModule == ClickToMoveController or p52.activeControlModule == ClassicThumbstick) and true or p52.activeControlModule == u7;
        else
            v53 = false;
        end;
    end;

    local v54;

    if v53 then
        v54 = not u12:isEnabled();
    else
        v54 = v53;
    end;

    if v53 then
        v53 = u12:isEnabled();
    end;

    if v54 then
        if not p52.controllers[TouchJump] then
            p52.controllers[TouchJump] = TouchJump.new(p52.data);
        end;

        p52.touchJumpController = p52.controllers[TouchJump];
        p52.touchJumpController:Enable(true, p52.touchControlFrame);
    elseif p52.touchJumpController then
        if v53 then
            p52.touchJumpController:Destroy();
            p52.controllers[TouchJump] = nil;
            p52.touchJumpController = nil;
        else
            p52.touchJumpController:Enable(false);
        end;
    end;

    if v53 then
        if not p52.controllers[u8] then
            p52.controllers[u8] = u8.new(p52.touchControlFrame);
        end;

        p52.touchAbilitiesController = p52.controllers[u8];
        p52.touchAbilitiesController:Enable(true);
    elseif p52.touchAbilitiesController then
        if v54 then
            p52.touchAbilitiesController:Destroy();
            p52.controllers[u8] = nil;
            p52.touchAbilitiesController = nil;
        else
            p52.touchAbilitiesController:Enable(false);
        end;
    end;

    local v55 = p52.enabled and (UserFlag6 and UserFlag7) and u12:isEnabled();

    if v55 then
        if not p52.abilitiesGui then
            p52:CreateAbilitiesGuiContainer();
        end;

        if p52.abilitiesGui then
            if not p52.controllers[u9] then
                p52.controllers[u9] = u9.new(p52.abilitiesFrame);
            end;

            p52.abilitiesOverflowController = p52.controllers[u9];
            p52.abilitiesOverflowController:Enable(true);

            if u10 then
                if not p52.controllers[u10] then
                    p52.controllers[u10] = u10.new(p52.abilitiesGui);
                end;

                p52.abilitiesKeybindBarController = p52.controllers[u10];
                p52.abilitiesKeybindBarController:Enable(true);
            end;

            p52.abilitiesGui.Enabled = true;
        end;
    else
        if p52.abilitiesOverflowController then
            p52.abilitiesOverflowController:Enable(false);
        end;

        if p52.abilitiesKeybindBarController then
            p52.abilitiesKeybindBarController:Enable(false);
        end;

        if p52.abilitiesGui then
            p52.abilitiesGui.Enabled = false;
        end;
    end;
end;

function u1.UpdateActiveControlModuleEnabled(u56) -- Line: 532
    -- upvalues: u3 (copy), u12 (ref), Players (copy), UserInputService (copy), ClickToMoveController (copy), ClassicThumbstick (copy), u7 (ref), TouchJump (copy), GuiService (copy)
    local function v57() -- Line: 534
        -- upvalues: u3 (ref), u56 (copy), u12 (ref), Players (ref)
        if u3 then
            u56.enabled = false;
        end;

        u56.activeController:Enable(false);

        if u3 then
            u56:UpdateAbilitiesControllers();
        elseif u56.touchJumpController then
            u56.touchJumpController:Enable(false);
        end;

        if u56.moveFunction and not (u3 and u12:isEnabled()) then
            u56.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true);
        end;
    end;

    local function v58() -- Line: 554
        -- upvalues: u3 (ref), u56 (copy), UserInputService (ref), ClickToMoveController (ref), ClassicThumbstick (ref), u7 (ref), TouchJump (ref), Players (ref)
        if u3 then
            u56.enabled = true;
            u56:UpdateAbilitiesControllers();
        elseif u56.touchControlFrame and (UserInputService.PreferredInput == Enum.PreferredInput.Touch and (u56.activeControlModule == ClickToMoveController or (u56.activeControlModule == ClassicThumbstick or u56.activeControlModule == u7))) then
            if not u56.controllers[TouchJump] then
                u56.controllers[TouchJump] = TouchJump.new(u56.data);
            end;

            u56.touchJumpController = u56.controllers[TouchJump];
            u56.touchJumpController:Enable(true, u56.touchControlFrame);
        elseif u56.touchJumpController then
            u56.touchJumpController:Enable(false);
        end;

        if u56.activeControlModule == ClickToMoveController then
            u56.activeController:Enable(true, Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, u56.touchJumpController);

            return;
        end;

        if u56.touchControlFrame then
            u56.activeController:Enable(true, u56.touchControlFrame);

            return;
        end;

        u56.activeController:Enable(true);
    end;

    if not u56.activeController then
        return;
    end;

    if not u56.controlsEnabled then
        v57();

        return;
    end;

    if GuiService.TouchControlsEnabled or (UserInputService.PreferredInput ~= Enum.PreferredInput.Touch or u56.activeControlModule ~= ClickToMoveController and (u56.activeControlModule ~= ClassicThumbstick and u56.activeControlModule ~= u7)) then
        v58();

        return;
    end;

    v57();
end;

function u1.Enable(p59: table, p60: boolean?) -- Line: 627
    -- upvalues: UserFlag11 (copy)
    if UserFlag11 then
        warn("ControlModule:Enable() and ControlModule:Disable() are deprecated and will be removed soon; set require(\"@rbx/PlayerModule\").ControlModule.Enabled instead");

        return;
    end;

    local v61 = p60 == nil and true or p60;

    if p59.controlsEnabled == v61 then
        return;
    end;

    p59.controlsEnabled = v61;

    if not p59.activeController then
        return;
    end;

    p59:UpdateActiveControlModuleEnabled();
end;

function u1.Disable(p62) -- Line: 650
    p62:Enable(false);
end;

function u1.SelectComputerMovementModule(p63) -- Line: 655
    -- upvalues: UserFlag5 (copy), UserInputService (copy), ActionController (copy), Players (copy), UserGameSettings (copy), ClickToMoveController (copy), u14 (copy)
    local u64 = false;

    if UserFlag5 then
        pcall(function() -- Line: 658
            -- upvalues: u64 (ref), UserInputService (ref)
            u64 = UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad;
        end);
    end;

    if UserInputService.PreferredInput ~= Enum.PreferredInput.KeyboardAndMouse and (UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad and not u64) then
        return nil, false;
    end;

    local v65 = ActionController;
    local DevComputerMovementMode = Players.LocalPlayer.DevComputerMovementMode;

    if DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice then
        if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            v65 = ClickToMoveController;
        end;
    else
        v65 = u14[DevComputerMovementMode];

        if not v65 and DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
            warn("No character control module is associated with DevComputerMovementMode ", DevComputerMovementMode);
        end;
    end;

    if v65 then
        return v65, true;
    end;

    if DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
        return nil, true;
    end;

    return nil, false;
end;

function u1.SelectTouchModule(p66) -- Line: 704
    -- upvalues: Players (copy), u14 (copy), UserGameSettings (copy)
    local DevTouchMovementMode = Players.LocalPlayer.DevTouchMovementMode;
    local v67;

    if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        v67 = u14[UserGameSettings.TouchMovementMode];
    else
        if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
            return nil, true;
        end;

        v67 = u14[DevTouchMovementMode];
    end;

    return v67, true;
end;

function u1.calculateRawMoveVector(p68: table, p69: userdata, p70: vector) -- Line: 717
    -- upvalues: Workspace (copy), VRService (copy), CameraRotationAction (copy)
    local CurrentCamera = Workspace.CurrentCamera;

    if not CurrentCamera then
        return p70;
    end;

    local CFrame2 = CurrentCamera.CFrame;

    if VRService.VREnabled and p69.RootPart then
        local EstimatedVRTorsoFrame = p68:GetEstimatedVRTorsoFrame();

        if (CurrentCamera.Focus.Position - CFrame2.Position).Magnitude < 3 then
            CFrame2 = CFrame2 * EstimatedVRTorsoFrame;
        else
            CFrame2 = CurrentCamera.CFrame * (EstimatedVRTorsoFrame.Rotation + EstimatedVRTorsoFrame.Position * CurrentCamera.HeadScale);
        end;
    end;

    if p69:GetState() ~= Enum.HumanoidStateType.Swimming then
        local _, _, _, v71, v72, v73, _, _, v74, _, _, v71 = CFrame2:GetComponents();

        if v74 >= 1 or v74 <= -1 then
            v73 = -v72 * math.sign(v74);
        end;

        local math_sqrt_ret = math.sqrt(v71 * v71 + v73 * v73);

        return Vector3.new((v71 * p70.X + v73 * p70.Z) / math_sqrt_ret, 0, (v71 * p70.Z - v73 * p70.X) / math_sqrt_ret);
    end;

    if not VRService.VREnabled then
        return CFrame2:VectorToWorldSpace(p70);
    end;

    local Vector3_new_ret = Vector3.new(p70.X, 0, p70.Z);

    if Vector3_new_ret.Magnitude < 0.01 then
        return Vector3.new(0, 0, 0);
    end;

    local v75 = not (CameraRotationAction and CameraRotationAction.Enabled) and 0 or -CameraRotationAction:GetState().Y / 2.31;
    local math_atan2_ret = math.atan2(-Vector3_new_ret.X, -Vector3_new_ret.Z);
    local _, v76, _ = CFrame2:ToEulerAnglesYXZ();

    return CFrame.fromEulerAnglesYXZ(v75, math_atan2_ret + v76, 0).LookVector;
end;

function u1.initialize(p77, p78) -- Line: 778
    -- upvalues: UserFlag10 (copy), ActionController (copy), u3 (copy), u6 (copy)
    p77.data = p78;
    p77:UpdateMovementMode();

    if not UserFlag10 then
        ActionController.initializeActions(p77.data);
    end;

    if u3 then
        u6.setupSlotActions(p77.data.engineInterface.player, p77.data.isServerAuthority, p77.data.eventBus);
    end;
end;

function u1.Update(p79, p80, p81) -- Line: 791
    -- upvalues: UserFlag10 (copy), UserFlag11 (copy), ActionController (copy), VRService (copy)
    assert(p80.engineInterface.player);
    local controlModule = p80.controlModule;
    local ControlModule = p80.playerModule.ControlModule;
    local engineInterface = p80.engineInterface;

    if UserFlag10 then
        local humanoid = engineInterface.humanoid;

        if engineInterface.characterChanged then
            p79:OnCharacterChanged(humanoid);
        end;

        if not (UserFlag11 or humanoid) then
            return;
        end;
    else
        assert(engineInterface.character);

        if not (UserFlag11 or p79.humanoid) then
            return;
        end;
    end;

    local Enabled = ControlModule.Enabled;

    if UserFlag11 then
        controlModule.enabled = Enabled;

        if Enabled == p79.controlsEnabled then
            if not Enabled then
                return;
            end;
        else
            p79.controlsEnabled = Enabled;
            p79:UpdateActiveControlModuleEnabled();
        end;
    end;

    if Enabled then
        if UserFlag11 and not p79.humanoid then
            return;
        end;

        ActionController.initializeActions(p80);

        if UserFlag11 and not (controlModule.actions.MoveAction and controlModule.actions.JumpAction) then
            return;
        end;

        if p79.activeController and (p79.activeController.enabled and p79.humanoid) then
            ActionController.update(p80);
            p79:GetClickToMoveController():Update(p80, p81);
            local Vector3_new_ret = Vector3.new(controlModule.moveVector.X, 0, -controlModule.moveVector.Y);

            if p79.vehicleController then
                local v82;
                Vector3_new_ret, v82 = p79.vehicleController:Update(Vector3_new_ret, true);
                _ = v82;
            end;

            local v83 = p79:calculateRawMoveVector(p79.humanoid, Vector3_new_ret);
            p79.inputMoveVector = v83;

            if VRService.VREnabled then
                v83 = p79:updateVRMoveVector(v83);
            end;

            controlModule.worldMoveVector = v83;
            p79:characterMove(p80);
        end;

        return;
    end;

    controlModule.isJumping = false;
    controlModule.moveVector = Vector2.new();
    controlModule.worldMoveVector = Vector3.new();
    ActionController.update(p80);
    p79.inputMoveVector = Vector3.new();

    if p79.vehicleController then
        p79.vehicleController:Update(Vector3.new(), true);
    end;

    p79:characterMove(p80);
end;

function u1.characterMove(p84, p85) -- Line: 882
    -- upvalues: UserFlag11 (copy), u4 (copy), u3 (copy), u12 (ref), u5 (copy), Players (copy), UserFlag4 (copy)
    if UserFlag11 and not p84.humanoid then
        return;
    end;

    local controlModule = p85.controlModule;

    if u4 then
        if not p85.isServerAuthority then
            if not (u3 and u12:isEnabled()) then
                p84.moveFunction(Players.LocalPlayer, controlModule.worldMoveVector, false);
                p84.humanoid.Jump = controlModule.isJumping;

                return;
            end;

            if not UserFlag11 then
                u5.writeInputToCS(Players.LocalPlayer, p84);
            end;
        end;
    elseif not (UserFlag4 and p85.isServerAuthority or u3 and u12:isEnabled()) then
        p84.moveFunction(Players.LocalPlayer, controlModule.worldMoveVector, false);
        p84.humanoid.Jump = controlModule.isJumping;
    end;
end;

function u1.updateVRMoveVector(p86, p87) -- Line: 912
    -- upvalues: UserFlag (copy), u13 (copy), VRService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v88 = workspace_CurrentCamera.Focus.Position - workspace_CurrentCamera.CFrame.Position;
    local v89;

    if UserFlag then
        v89 = u13.inFirstPerson;
    else
        v89 = v88.Magnitude < 5;
    end;

    if p87.Magnitude ~= 0 or not (v89 and (VRService.AvatarGestures and (p86.humanoid and not p86.humanoid.Sit))) then
        return p87;
    end;

    local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
    local v90 = (workspace_CurrentCamera.CFrame * (UserCFrame.Rotation + UserCFrame.Position * workspace_CurrentCamera.HeadScale) * CFrame.new(0, -0.7 * p86.humanoid.RootPart.Size.Y / 2, 0)).Position - p86.humanoid.RootPart.CFrame.Position;
    local Vector3_new_ret = Vector3.new(v90.x, 0, v90.z);

    if UserFlag and (workspace_CurrentCamera.Focus.Position - workspace_CurrentCamera.CFrame.Position).Magnitude > math.max(4 * workspace_CurrentCamera.HeadScale, 1) then
        return p87;
    end;

    return Vector3_new_ret;
end;

function u1.OnHumanoidSeated(p91: table, p92: boolean, p93: userdata) -- Line: 962
    if p92 then
        if p93 and p93:IsA("VehicleSeat") then
            if not p91.vehicleController then
                p91.vehicleController = p91.vehicleController.new();
            end;

            p91.vehicleController:Enable(true, p93);
        end;
    elseif p91.vehicleController then
        p91.vehicleController:Enable(false, p93);
    end;
end;

if UserFlag10 then
    function u1.OnCharacterChanged(u94, p95) -- Line: 978
        u94.humanoid = p95;
        u94:UpdateMovementMode();

        if not p95 then
            return;
        end;

        if u94.humanoidSeatedConn then
            u94.humanoidSeatedConn:Disconnect();
            u94.humanoidSeatedConn = nil;
        end;

        u94.humanoidSeatedConn = p95.Seated:Connect(function(p96, p97) -- Line: 989
            -- upvalues: u94 (copy)
            u94:OnHumanoidSeated(p96, p97);
        end);
    end;
else
    function u1.OnCharacterAdded(u98, p99) -- Line: 994
        u98.humanoid = p99:FindFirstChildOfClass("Humanoid");

        while not u98.humanoid do
            p99.ChildAdded:wait();
            u98.humanoid = p99:FindFirstChildOfClass("Humanoid");
        end;

        if u98.humanoidSeatedConn then
            u98.humanoidSeatedConn:Disconnect();
            u98.humanoidSeatedConn = nil;
        end;

        u98.humanoidSeatedConn = u98.humanoid.Seated:Connect(function(p100, p101) -- Line: 1005
            -- upvalues: u98 (copy)
            u98:OnHumanoidSeated(p100, p101);
        end);
        u98:UpdateMovementMode();
    end;

    function u1.OnCharacterRemoving(p102, p103) -- Line: 1012
        p102.humanoid = nil;
        p102:UpdateMovementMode();
    end;
end;

function u1.UpdateTouchGuiVisibility(p104) -- Line: 1019
    -- upvalues: GuiService (copy), UserInputService (copy)
    local v105 = p104.humanoid and GuiService.TouchControlsEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Touch;

    if v105 and not p104.touchGui then
        p104:CreateTouchGuiContainer();
    end;

    if p104.touchGui then
        p104.touchGui.Enabled = v105 and true or false;
    end;
end;

function u1.SwitchToController(p106, p107) -- Line: 1040
    if p107 then
        if not p106.controllers[p107] then
            p106.controllers[p107] = p107.new(p106.data);
        end;

        if p106.activeController ~= p106.controllers[p107] then
            if p106.activeController then
                p106.activeController:Enable(false);
            end;

            p106.activeController = p106.controllers[p107];
            p106.activeControlModule = p107;
            p106:UpdateActiveControlModuleEnabled();
        end;

        return;
    end;

    if p106.activeController then
        p106.activeController:Enable(false);
    end;

    p106.activeController = nil;
    p106.activeControlModule = nil;
end;

function u1.UpdateMovementMode(p108) -- Line: 1080
    -- upvalues: UserInputService (copy)
    p108:UpdateTouchGuiVisibility();

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        local v109, v110 = p108:SelectTouchModule();

        if v110 and p108.touchControlFrame then
            p108:SwitchToController(v109);
        end;
    else
        p108:SwitchToController((p108:SelectComputerMovementModule()));
    end;
end;

function u1.CreateTouchGuiContainer(p111) -- Line: 1096
    -- upvalues: u3 (copy), UserFlag7 (copy)
    if not p111.playerGui then
        return;
    end;

    if p111.touchGui then
        p111.touchGui:Destroy();
    end;

    p111.touchGui = Instance.new("ScreenGui");
    p111.touchGui.Name = "TouchGui";
    p111.touchGui.ResetOnSpawn = false;
    p111.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;

    if u3 and UserFlag7 then
        p111.touchGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    end;

    p111.touchGui.ClipToDeviceSafeArea = false;
    p111.touchControlFrame = Instance.new("Frame");
    p111.touchControlFrame.Name = "TouchControlFrame";
    p111.touchControlFrame.Size = UDim2.fromScale(1, 1);
    p111.touchControlFrame.BackgroundTransparency = 1;
    p111.touchControlFrame.Parent = p111.touchGui;
    p111.touchGui.Parent = p111.playerGui;
end;

function u1.CreateAbilitiesGuiContainer(p112) -- Line: 1127
    if not p112.playerGui then
        return;
    end;

    if p112.abilitiesGui then
        p112.abilitiesGui:Destroy();
    end;

    p112.abilitiesGui = Instance.new("ScreenGui");
    p112.abilitiesGui.Name = "AbilitiesGui";
    p112.abilitiesGui.ResetOnSpawn = false;
    p112.abilitiesGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    p112.abilitiesGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    p112.abilitiesGui.ClipToDeviceSafeArea = false;
    p112.abilitiesFrame = Instance.new("Frame");
    p112.abilitiesFrame.Name = "AbilitiesFrame";
    p112.abilitiesFrame.Size = UDim2.fromScale(1, 1);
    p112.abilitiesFrame.BackgroundTransparency = 1;
    p112.abilitiesFrame.Parent = p112.abilitiesGui;
    p112.abilitiesGui.Parent = p112.playerGui;
end;

function u1.GetClickToMoveController(p113) -- Line: 1152
    -- upvalues: ClickToMoveController (copy)
    if not p113.controllers[ClickToMoveController] then
        p113.controllers[ClickToMoveController] = ClickToMoveController.new();
    end;

    return p113.controllers[ClickToMoveController];
end;

function u1.ProcessInputs(p114: table, p115: userdata) -- Line: 1159
    -- upvalues: u3 (copy), u11 (ref), u4 (copy), u5 (copy)
    if u3 then
        if not u11.get(p115):isEnabled() then
            if u4 then
                u5.processPCSInputs(p115);

                return;
            end;

            u5.SendInputToHumanoidForServerAuth(p115);
        end;
    else
        if u4 then
            u5.processPCSInputs(p115);

            return;
        end;

        local Character = p115.Character;

        if Character == nil then
            return;
        end;

        local Humanoid = Character:FindFirstChild("Humanoid");

        if Humanoid == nil then
            return;
        end;

        local InputContexts = p115:FindFirstChild("InputContexts");

        if InputContexts == nil then
            return;
        end;

        local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

        if CharacterContext == nil then
            return;
        end;

        local MoveAction = CharacterContext.MoveAction;
        local RotationAction = CharacterContext.RotationAction;
        local JumpAction = CharacterContext.JumpAction;

        local function isValidInput2D(p116) -- Line: 1195
            return p116.X == p116.X and (p116.Y == p116.Y and p116.X ~= (1 / 0)) and p116.Y ~= (1 / 0);
        end;

        local function isValidInput3D(p117: vector) -- Line: 1204
            return p117.X == p117.X and (p117.Y == p117.Y and (p117.Z == p117.Z and (p117.X ~= (1 / 0) and p117.Y ~= (1 / 0)))) and p117.Z ~= (1 / 0);
        end;

        local v118;

        if MoveAction == nil then
            v118 = Vector2.new(0, 0);
        else
            v118 = MoveAction:GetState();
        end;

        local LookVector = p115:GetCameraState().CFrame.LookVector;

        if not (v118.X ~= v118.X or (v118.Y ~= v118.Y or v118.X == (1 / 0)) or v118.Y == (1 / 0) or (LookVector.X ~= LookVector.X or (LookVector.Y ~= LookVector.Y or (LookVector.Z ~= LookVector.Z or (LookVector.X == (1 / 0) or LookVector.Y == (1 / 0)))) or LookVector.Z == (1 / 0) or LookVector.Magnitude <= 0)) then
            if Humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
                LookVector = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
            end;

            local Unit = LookVector:Cross(Vector3.new(0, 1, 0)).Unit;
            Humanoid:Move(LookVector * v118.Y + Unit * v118.X);

            if RotationAction:GetState() then
                Humanoid.AutoRotate = false;

                if Humanoid.SeatPart == nil and (Humanoid.RootPart ~= nil and not (Humanoid.Sit or Humanoid.RootPart:IsGrounded())) then
                    Humanoid.RootPart.CFrame = CFrame.new(Humanoid.RootPart.CFrame.Position, Humanoid.RootPart.CFrame.Position + LookVector);
                end;
            else
                Humanoid.AutoRotate = true;
            end;
        end;

        local v119;

        if JumpAction == nil then
            v119 = false;
        else
            v119 = JumpAction:GetState();
        end;

        Humanoid.Jump = v119;
    end;
end;

if RunService:IsClient() then
    return u1.new();
end;

return u1;