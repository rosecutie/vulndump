-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = { "CameraMinZoomDistance", "CameraMaxZoomDistance", "CameraMode", "DevCameraOcclusionMode", "DevComputerCameraMode", "DevTouchCameraMode", "DevComputerMovementMode", "DevTouchMovementMode", "DevEnableMouseLock" };
local u3 = { "ComputerCameraMovementMode", "ComputerMovementMode", "ControlMode", "GamepadCameraSensitivity", "MouseSensitivity", "RotationType", "TouchCameraMovementMode", "TouchMovementMode" };
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local VRService = game:GetService("VRService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"));
local u4 = CommonUtils.get("ConnectionUtil");
local v5 = CommonUtils.get("FlagUtil");
local CameraUtils = require(script:WaitForChild("CameraUtils"));
require(script:WaitForChild("CameraInput"));
local ClassicCamera = require(script:WaitForChild("ClassicCamera"));
local OrbitalCamera = require(script:WaitForChild("OrbitalCamera"));
local LegacyCamera = require(script:WaitForChild("LegacyCamera"));
local VehicleCamera = require(script:WaitForChild("VehicleCamera"));
local VRCamera = require(script:WaitForChild("VRCamera"));
local VRVehicleCamera = require(script:WaitForChild("VRVehicleCamera"));
local Invisicam = require(script:WaitForChild("Invisicam"));
local Poppercam = require(script:WaitForChild("Poppercam"));
local TransparencyController = require(script:WaitForChild("TransparencyController"));
local MouseLockController = require(script:WaitForChild("MouseLockController"));
local u6 = {};
local u7 = {};

if not Players.LocalPlayer then
    return {};
end;

assert(Players.LocalPlayer, "Strict typing check");
local PlayerScripts = Players.LocalPlayer:WaitForChild("PlayerScripts");
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default);
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow);
PlayerScripts:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic);
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default);
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow);
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic);
PlayerScripts:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.CameraToggle);
local UserFlag = v5.getUserFlag("UserPlayerConnectionMemoryLeak");
local UserFlag2 = v5.getUserFlag("UserPSFixCameraControllerReset");
local UserFlag3 = v5.getUserFlag("UserPlayerModuleEngineAPI");
local UserFlag4 = v5.getUserFlag("UserVRFixCameraCloseArticulation");
local u8 = CommonUtils.get("VRFirstPersonState");

function u1.new() -- Line: 157
    -- upvalues: TransparencyController (copy), UserFlag (copy), u4 (copy), u1 (copy), UserFlag3 (copy), Players (copy), MouseLockController (copy), u2 (copy), u3 (copy), UserGameSettings (copy), UserInputService (copy)
    local v9 = {
        activeTransparencyController = TransparencyController.new()
    };
    local v10;

    if UserFlag then
        v10 = u4.new();
    else
        v10 = nil;
    end;

    v9.connectionUtil = v10;
    local u11 = setmetatable(v9, u1);
    u11.activeCameraController = nil;
    u11.activeOcclusionModule = nil;
    u11.activeMouseLockController = nil;
    u11.currentComputerCameraMovementMode = nil;
    u11.cameraSubjectChangedConn = nil;
    u11.cameraTypeChangedConn = nil;

    if not UserFlag3 then
        for _, v in pairs(Players:GetPlayers()) do
            u11:OnPlayerAdded(v);
        end;

        Players.PlayerAdded:Connect(function(p12) -- Line: 181
            -- upvalues: u11 (copy)
            u11:OnPlayerAdded(p12);
        end);

        if UserFlag then
            Players.PlayerRemoving:Connect(function(p13) -- Line: 186
                -- upvalues: u11 (copy)
                u11:OnPlayerRemoving(p13);
            end);
        end;
    end;

    u11.activeTransparencyController:Enable(true);
    u11.activeMouseLockController = MouseLockController.new();
    assert(u11.activeMouseLockController, "Strict typing check");
    local BindableToggleEvent = u11.activeMouseLockController:GetBindableToggleEvent();

    if BindableToggleEvent then
        BindableToggleEvent:Connect(function() -- Line: 199
            -- upvalues: u11 (copy)
            u11:OnMouseLockToggled();
        end);
    end;

    u11:ActivateCameraController();
    u11:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode);
    u11:OnCurrentCameraChanged();

    for _, v in pairs(u2) do
        Players.LocalPlayer:GetPropertyChangedSignal(v):Connect(function() -- Line: 209
            -- upvalues: u11 (copy), v (copy)
            u11:OnLocalPlayerCameraPropertyChanged(v);
        end);
    end;

    for _, v in pairs(u3) do
        UserGameSettings:GetPropertyChangedSignal(v):Connect(function() -- Line: 215
            -- upvalues: u11 (copy), v (copy)
            u11:OnUserGameSettingsPropertyChanged(v);
        end);
    end;

    game.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line: 219
        -- upvalues: u11 (copy)
        u11:OnCurrentCameraChanged();
    end);
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 222
        -- upvalues: u11 (copy)
        u11:OnPreferredInputChanged();
    end);

    return u11;
end;

function u1.GetCameraMovementModeFromSettings(p14) -- Line: 229
    -- upvalues: Players (copy), CameraUtils (copy), UserInputService (copy), UserGameSettings (copy)
    if Players.LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        return CameraUtils.ConvertCameraModeEnumToStandard(Enum.ComputerCameraMovementMode.Classic);
    end;

    local v15, v16;

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v15 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevTouchCameraMode);
        v16 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.TouchCameraMovementMode);
    else
        v15 = CameraUtils.ConvertCameraModeEnumToStandard(Players.LocalPlayer.DevComputerCameraMode);
        v16 = CameraUtils.ConvertCameraModeEnumToStandard(UserGameSettings.ComputerCameraMovementMode);
    end;

    if v15 == Enum.DevComputerCameraMovementMode.UserChoice then
        return v16;
    end;

    return v15;
end;

function u1.ActivateOcclusionModule(p17, p18) -- Line: 254
    -- upvalues: Poppercam (copy), Invisicam (copy), u7 (copy), Players (copy)
    local v19;

    if p18 == Enum.DevCameraOcclusionMode.Zoom then
        v19 = Poppercam;
    else
        if p18 ~= Enum.DevCameraOcclusionMode.Invisicam then
            warn("CameraScript ActivateOcclusionModule called with unsupported mode");

            return;
        end;

        v19 = Invisicam;
    end;

    p17.occlusionMode = p18;

    if p17.activeOcclusionModule and p17.activeOcclusionModule:GetOcclusionMode() == p18 then
        if not p17.activeOcclusionModule:GetEnabled() then
            p17.activeOcclusionModule:Enable(true);
        end;

        return;
    end;

    local activeOcclusionModule = p17.activeOcclusionModule;
    p17.activeOcclusionModule = u7[v19];

    if not p17.activeOcclusionModule then
        p17.activeOcclusionModule = v19.new();

        if p17.activeOcclusionModule then
            u7[v19] = p17.activeOcclusionModule;
        end;
    end;

    if p17.activeOcclusionModule then
        if p17.activeOcclusionModule:GetOcclusionMode() ~= p18 then
            warn("CameraScript ActivateOcclusionModule mismatch: ", p17.activeOcclusionModule:GetOcclusionMode(), "~=", p18);
        end;

        if activeOcclusionModule then
            if activeOcclusionModule == p17.activeOcclusionModule then
                warn("CameraScript ActivateOcclusionModule failure to detect already running correct module");
            else
                activeOcclusionModule:Enable(false);
            end;
        end;

        if p18 == Enum.DevCameraOcclusionMode.Invisicam then
            if Players.LocalPlayer.Character then
                p17.activeOcclusionModule:CharacterAdded(Players.LocalPlayer.Character, Players.LocalPlayer);
            end;
        else
            for _, v in pairs(Players:GetPlayers()) do
                if v and v.Character then
                    p17.activeOcclusionModule:CharacterAdded(v.Character, v);
                end;
            end;

            p17.activeOcclusionModule:OnCameraSubjectChanged(game.Workspace.CurrentCamera.CameraSubject);
        end;

        p17.activeOcclusionModule:Enable(true);
    end;
end;

function u1.ShouldUseVehicleCamera(p20) -- Line: 338
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    local CameraType = workspace_CurrentCamera.CameraType;
    local CameraSubject = workspace_CurrentCamera.CameraSubject;
    local v21 = CameraType == Enum.CameraType.Custom and true or CameraType == Enum.CameraType.Follow;
    local v22 = CameraSubject and CameraSubject:IsA("VehicleSeat") or false;
    local v23 = p20.occlusionMode ~= Enum.DevCameraOcclusionMode.Invisicam;

    if v22 then
        if not v21 then
            v23 = v21;
        end;
    else
        v23 = v22;
    end;

    return v23;
end;

function u1.ActivateCameraController(p24) -- Line: 354
    -- upvalues: LegacyCamera (copy), VRService (copy), VRCamera (copy), ClassicCamera (copy), OrbitalCamera (copy), VRVehicleCamera (copy), VehicleCamera (copy), u6 (copy), UserFlag2 (copy)
    local CameraType = workspace.CurrentCamera.CameraType;
    local CameraMovementModeFromSettings = p24:GetCameraMovementModeFromSettings();
    local v25 = nil;

    if CameraType == Enum.CameraType.Scriptable then
        if p24.activeCameraController then
            p24.activeCameraController:Enable(false);
            p24.activeCameraController = nil;
        end;

        return;
    end;

    if CameraType == Enum.CameraType.Custom then
        CameraMovementModeFromSettings = p24:GetCameraMovementModeFromSettings();
    elseif CameraType == Enum.CameraType.Track then
        CameraMovementModeFromSettings = Enum.ComputerCameraMovementMode.Classic;
    elseif CameraType == Enum.CameraType.Follow then
        CameraMovementModeFromSettings = Enum.ComputerCameraMovementMode.Follow;
    elseif CameraType == Enum.CameraType.Orbital then
        CameraMovementModeFromSettings = Enum.ComputerCameraMovementMode.Orbital;
    elseif CameraType == Enum.CameraType.Attach or (CameraType == Enum.CameraType.Watch or CameraType == Enum.CameraType.Fixed) then
        v25 = LegacyCamera;
    else
        warn("CameraScript encountered an unhandled Camera.CameraType value: ", CameraType);
    end;

    if not v25 then
        if VRService.VREnabled then
            v25 = VRCamera;
        elseif CameraMovementModeFromSettings == Enum.ComputerCameraMovementMode.Classic or (CameraMovementModeFromSettings == Enum.ComputerCameraMovementMode.Follow or (CameraMovementModeFromSettings == Enum.ComputerCameraMovementMode.Default or CameraMovementModeFromSettings == Enum.ComputerCameraMovementMode.CameraToggle)) then
            v25 = ClassicCamera;
        else
            if CameraMovementModeFromSettings ~= Enum.ComputerCameraMovementMode.Orbital then
                warn("ActivateCameraController did not select a module.");

                return;
            end;

            v25 = OrbitalCamera;
        end;
    end;

    if p24:ShouldUseVehicleCamera() then
        if VRService.VREnabled then
            v25 = VRVehicleCamera;
        else
            v25 = VehicleCamera;
        end;
    end;

    local v26;

    if u6[v25] then
        v26 = u6[v25];

        if UserFlag2 then
            if v26.Reset and p24.activeCameraController ~= v26 then
                v26:Reset();
            end;
        elseif v26.Reset then
            v26:Reset();
        end;
    else
        v26 = v25.new();
        u6[v25] = v26;
    end;

    if p24.activeCameraController then
        if p24.activeCameraController == v26 then
            if not p24.activeCameraController:GetEnabled() then
                p24.activeCameraController:Enable(true);
            end;
        else
            if v26.HandleSubjectDistance then
                v26:HandleSubjectDistance(p24.activeCameraController);
            end;

            p24.activeCameraController:Enable(false);
            p24.activeCameraController = v26;
            p24.activeCameraController:Enable(true);
        end;
    elseif v26 ~= nil then
        p24.activeCameraController = v26;
        assert(p24.activeCameraController, "Strict typing check");
        p24.activeCameraController:Enable(true);
    end;

    if p24.activeCameraController then
        p24.activeCameraController:SetCameraMovementMode(CameraMovementModeFromSettings);
        p24.activeCameraController:SetCameraType(CameraType);
    end;
end;

function u1.OnCameraSubjectChanged(p27) -- Line: 465
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v28;

    if workspace_CurrentCamera then
        v28 = workspace_CurrentCamera.CameraSubject;
    else
        v28 = nil;
    end;

    if p27.activeTransparencyController then
        p27.activeTransparencyController:SetSubject(v28);
    end;

    if p27.activeOcclusionModule then
        p27.activeOcclusionModule:OnCameraSubjectChanged(v28);
    end;

    p27:ActivateCameraController();
end;

function u1.OnCameraTypeChanged(p29, p30) -- Line: 480
    -- upvalues: UserInputService (copy), CameraUtils (copy)
    if p30 == Enum.CameraType.Scriptable and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        CameraUtils.restoreMouseBehavior();
    end;

    p29:ActivateCameraController();
end;

function u1.OnCurrentCameraChanged(u31) -- Line: 492
    local CurrentCamera = game.Workspace.CurrentCamera;

    if not CurrentCamera then
        return;
    end;

    if u31.cameraSubjectChangedConn then
        u31.cameraSubjectChangedConn:Disconnect();
    end;

    if u31.cameraTypeChangedConn then
        u31.cameraTypeChangedConn:Disconnect();
    end;

    u31.cameraSubjectChangedConn = CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function() -- Line: 506
        -- upvalues: u31 (copy)
        u31:OnCameraSubjectChanged();
    end);
    u31.cameraTypeChangedConn = CurrentCamera:GetPropertyChangedSignal("CameraType"):Connect(function() -- Line: 510
        -- upvalues: u31 (copy), CurrentCamera (copy)
        u31:OnCameraTypeChanged(CurrentCamera.CameraType);
    end);
    u31:OnCameraSubjectChanged();
    u31:OnCameraTypeChanged(CurrentCamera.CameraType);
end;

function u1.OnLocalPlayerCameraPropertyChanged(p32: table, p33: string) -- Line: 518
    -- upvalues: Players (copy)
    if p33 == "CameraMode" then
        if Players.LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson then
            if Players.LocalPlayer.CameraMode == Enum.CameraMode.Classic then
                p32:ActivateCameraController();

                return;
            end;

            warn("Unhandled value for property player.CameraMode: ", Players.LocalPlayer.CameraMode);

            return;
        end;

        if not p32.activeCameraController or p32.activeCameraController:GetModuleName() ~= "ClassicCamera" then
            p32:ActivateCameraController();
        end;

        if p32.activeCameraController then
            p32.activeCameraController:UpdateForDistancePropertyChange();
        end;
    else
        if p33 == "DevComputerCameraMode" or p33 == "DevTouchCameraMode" then
            p32:ActivateCameraController();

            return;
        end;

        if p33 == "DevCameraOcclusionMode" then
            p32:ActivateOcclusionModule(Players.LocalPlayer.DevCameraOcclusionMode);

            return;
        end;

        if (p33 == "CameraMinZoomDistance" or p33 == "CameraMaxZoomDistance") and p32.activeCameraController then
            p32.activeCameraController:UpdateForDistancePropertyChange();
        end;
    end;
end;

function u1.OnUserGameSettingsPropertyChanged(p34: table, p35: string) -- Line: 555
    if p35 == "ComputerCameraMovementMode" then
        p34:ActivateCameraController();
    end;
end;

function u1.OnPreferredInputChanged(p36) -- Line: 561
    p36:ActivateCameraController();
end;

function u1.Update(p37, p38, p39) -- Line: 571
    -- upvalues: UserFlag4 (copy), VRService (copy), u8 (copy)
    if p37.activeCameraController then
        p37.activeCameraController:UpdateMouseBehavior();
        local v40, v41 = p37.activeCameraController:Update(p39);

        if UserFlag4 and (VRService.VREnabled and p37.activeCameraController.IsInFirstPerson) then
            u8.inFirstPerson = p37.activeCameraController:IsInFirstPerson();
        end;

        local CurrentCamera = game.Workspace.CurrentCamera;

        if p37.activeOcclusionModule and not p37.activeCameraController.skipOcclusion then
            v40, v41 = p37.activeOcclusionModule:Update(p39, v40, v41, p38);
        end;

        CurrentCamera.CFrame = v40;
        CurrentCamera.Focus = v41;

        if p37.activeTransparencyController then
            p37.activeTransparencyController:Update(p39);
        end;
    elseif UserFlag4 and VRService.VREnabled then
        u8.inFirstPerson = false;
    end;
end;

if not UserFlag3 then
    function u1.OnCharacterAdded(p42: table, p43: userdata, p44: userdata) -- Line: 607
        if p42.activeOcclusionModule then
            p42.activeOcclusionModule:CharacterAdded(p43, p44);
        end;
    end;

    function u1.OnCharacterRemoving(p45, p46, p47) -- Line: 613
        if p45.activeOcclusionModule then
            p45.activeOcclusionModule:CharacterRemoving(p46, p47);
        end;
    end;

    function u1.OnPlayerAdded(u48: table, u49: userdata) -- Line: 619
        -- upvalues: UserFlag (copy)
        if UserFlag then
            if u48.connectionUtil then
                u48.connectionUtil:trackConnection(`{u49.UserId}CharacterAdded`, u49.CharacterAdded:Connect(function(p50) -- Line: 625
                    -- upvalues: u48 (copy), u49 (copy)
                    u48:OnCharacterAdded(p50, u49);
                end));
                u48.connectionUtil:trackConnection(`{u49.UserId}CharacterRemoving`, u49.CharacterRemoving:Connect(function(p51) -- Line: 631
                    -- upvalues: u48 (copy), u49 (copy)
                    u48:OnCharacterRemoving(p51, u49);
                end));
            end;
        else
            u49.CharacterAdded:Connect(function(p52) -- Line: 637
                -- upvalues: u48 (copy), u49 (copy)
                u48:OnCharacterAdded(p52, u49);
            end);
            u49.CharacterRemoving:Connect(function(p53) -- Line: 640
                -- upvalues: u48 (copy), u49 (copy)
                u48:OnCharacterRemoving(p53, u49);
            end);
        end;
    end;

    function u1.OnPlayerRemoving(p54: table, p55: userdata) -- Line: 646
        if p54.connectionUtil then
            p54.connectionUtil:disconnect((`{p55.UserId}CharacterAdded`));
            p54.connectionUtil:disconnect((`{p55.UserId}CharacterRemoving`));
        end;
    end;
end;

function u1.OnMouseLockToggled(p56) -- Line: 655
    if p56.activeMouseLockController then
        local IsMouseLocked = p56.activeMouseLockController:GetIsMouseLocked();
        local MouseLockOffset = p56.activeMouseLockController:GetMouseLockOffset();

        if p56.activeCameraController then
            p56.activeCameraController:SetIsMouseLocked(IsMouseLocked);
            p56.activeCameraController:SetMouseLockOffset(MouseLockOffset);
        end;
    end;
end;

if RunService:IsClient() then
    return u1.new();
end;

return u1;