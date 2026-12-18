-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local VRService = game:GetService("VRService");
local VRCameraTeleportDetector = require(script.Parent:WaitForChild("VRCameraTeleportDetector"));
local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local UserFlag = v1.getUserFlag("UserVRRecenterOnExternalTeleport");
local UserFlag2 = v1.getUserFlag("UserVRSkipOcclusionInFirstPerson");
local UserFlag3 = v1.getUserFlag("UserFixVRImmersionAutoRotate");
local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"));
local u2 = setmetatable({}, VRBaseCamera);
u2.__index = u2;

function u2.new() -- Line: 34
    -- upvalues: VRBaseCamera (copy), u2 (copy)
    local v3 = VRBaseCamera.new();
    local v4 = setmetatable(v3, u2);
    v4.lastUpdate = tick();
    v4.focusOffset = CFrame.new();
    v4:Reset();
    v4.controlModule = require(script.Parent.Parent:WaitForChild("ControlModule"));
    v4.savedAutoRotate = true;
    v4.autoRotateOverridden = false;

    return v4;
end;

function u2.Reset(p5) -- Line: 48
    -- upvalues: VRBaseCamera (copy)
    p5.needsReset = true;
    p5.needsBlackout = true;
    p5.motionDetTime = 0;
    p5.blackOutTimer = 0;
    p5.lastCameraResetPosition = nil;
    VRBaseCamera.Reset(p5);
end;

function u2.Update(p6, p7) -- Line: 57
    -- upvalues: Players (copy), UserFlag2 (copy), VRService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Focus = workspace_CurrentCamera.Focus;
    local LocalPlayer = Players.LocalPlayer;

    if p6.lastUpdate == nil or p7 > 1 then
        p6.lastCameraTransform = nil;
    end;

    p6:UpdateFadeFromBlack(p7);
    local lastSubjectPosition = p6.lastSubjectPosition;
    local SubjectPosition = p6:GetSubjectPosition();

    if p6.needsBlackout then
        p6:StartFadeFromBlack();
        local math_clamp_ret = math.clamp(p7, 0.0001, 0.1);
        p6.blackOutTimer = p6.blackOutTimer + math_clamp_ret;

        if p6.blackOutTimer > 0.1 and game:IsLoaded() then
            p6.needsBlackout = false;
            p6.needsReset = true;
        end;
    end;

    if SubjectPosition and (LocalPlayer and workspace_CurrentCamera) then
        local VRFocus = p6:GetVRFocus(SubjectPosition, p7);

        if UserFlag2 then
            local v8 = p6:IsInFirstPerson() and LocalPlayer.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam;
            p6.skipOcclusion = v8;
        end;

        if p6:IsInFirstPerson() then
            if VRService.AvatarGestures then
                CFrame2, Focus = p6:UpdateImmersionCamera(p7, CFrame2, VRFocus, lastSubjectPosition, SubjectPosition);
            else
                CFrame2, Focus = p6:UpdateFirstPersonTransform(p7, CFrame2, VRFocus);
            end;
        elseif VRService.ThirdPersonFollowCamEnabled then
            CFrame2, Focus = p6:UpdateThirdPersonFollowTransform(p7, CFrame2, VRFocus, lastSubjectPosition, SubjectPosition);
        else
            CFrame2, Focus = p6:UpdateThirdPersonComfortTransform(p7, CFrame2, VRFocus, lastSubjectPosition, SubjectPosition);
        end;

        p6.lastCameraTransform = CFrame2;
        p6.lastCameraFocus = Focus;
    end;

    p6.lastUpdate = tick();

    return CFrame2, Focus;
end;

function u2.GetAvatarFeetWorldYValue(p9) -- Line: 135
    local CameraSubject = workspace.CurrentCamera.CameraSubject;

    if not CameraSubject then
        return nil;
    end;

    if not (CameraSubject:IsA("Humanoid") and CameraSubject.RootPart) then
        return nil;
    end;

    local RootPart = CameraSubject.RootPart;

    return RootPart.Position.Y - RootPart.Size.Y / 2 - CameraSubject.HipHeight;
end;

function u2.UpdateFirstPersonTransform(p10, p11, p12, p13) -- Line: 150
    if p10.needsReset then
        p10:StartFadeFromBlack();
        p10.needsReset = false;
    end;

    local Position = p13.Position;
    local CameraLookVector = p10:GetCameraLookVector();
    local Unit = Vector3.new(CameraLookVector.X, 0, CameraLookVector.Z).Unit;
    local Rotation = p10:getRotation(p11);
    local v14 = p10:CalculateNewLookVectorFromArg(Unit, Vector2.new(Rotation, 0));

    return CFrame.new(Position - 0.5 * v14, Position), p13;
end;

function u2.UpdateImmersionCamera(p15, p16, p17, p18, p19, p20) -- Line: 170
    -- upvalues: Players (copy), UserFlag (copy), UserFlag3 (copy), VRService (copy), VRCameraTeleportDetector (copy)
    local SubjectCFrame = p15:GetSubjectCFrame();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = Players.LocalPlayer.Character;
    local Humanoid = p15:GetHumanoid();

    if not Humanoid then
        return workspace_CurrentCamera.CFrame, workspace_CurrentCamera.Focus;
    end;

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return workspace_CurrentCamera.CFrame, workspace_CurrentCamera.Focus;
    end;

    local v21;

    if UserFlag then
        v21 = not p19 and 0 or Vector3.new(p20.X - p19.X, 0, p20.Z - p19.Z).Magnitude;
    else
        v21 = nil;
    end;

    p15.characterOrientation = HumanoidRootPart:FindFirstChild("CharacterAlignOrientation");

    if not p15.characterOrientation then
        local RootAttachment = HumanoidRootPart:FindFirstChild("RootAttachment");

        if not RootAttachment then
            return;
        end;

        p15.characterOrientation = Instance.new("AlignOrientation");
        p15.characterOrientation.Name = "CharacterAlignOrientation";
        p15.characterOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
        p15.characterOrientation.Attachment0 = RootAttachment;
        p15.characterOrientation.RigidityEnabled = true;
        p15.characterOrientation.Parent = HumanoidRootPart;
    end;

    if p15.characterOrientation.Enabled == false then
        p15.characterOrientation.Enabled = true;
    end;

    if p15.needsReset then
        p15.needsReset = false;

        if UserFlag3 then
            p15:updateImmersionAutoRotate();
        else
            p15.savedAutoRotate = Humanoid.AutoRotate;
            Humanoid.AutoRotate = false;
        end;

        if UserFlag then
            VRService:RecenterUserHeadCFrame();
            p15.lastTeleportRecenter = tick();
        end;

        p15:StartFadeFromBlack();
    elseif not Humanoid.Sit then
        local EstimatedVRTorsoFrame = p15.controlModule:GetEstimatedVRTorsoFrame();
        p15.characterOrientation.CFrame = workspace_CurrentCamera.CFrame * EstimatedVRTorsoFrame;

        if p15.controlModule.inputMoveVector.Magnitude > 0 then
            p15.motionDetTime = 0.1;
        end;

        if p15.controlModule.inputMoveVector.Magnitude > 0 or p15.motionDetTime > 0 then
            p15.motionDetTime = p15.motionDetTime - p16;
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
            local HumanoidRootPart2 = Character.HumanoidRootPart;
            local v22 = workspace_CurrentCamera.CFrame * (UserCFrame.Rotation + UserCFrame.Position * workspace_CurrentCamera.HeadScale) * CFrame.new(0, -0.7 * HumanoidRootPart2.Size.Y / 2, 0);
            local LookVector = HumanoidRootPart2.CFrame.LookVector;
            local v23 = p20 - (v22 - Vector3.new(LookVector.X, 0, LookVector.Z).Unit * HumanoidRootPart2.Size.Y * 0.125).Position + workspace_CurrentCamera.CFrame.Position;
            local Vector3_new_ret = Vector3.new(v23.X, p20.Y, v23.Z);
            SubjectCFrame = workspace_CurrentCamera.CFrame.Rotation + Vector3_new_ret;
        elseif UserFlag and VRCameraTeleportDetector.shouldRecenter(p15.prevSubjStep, v21, p15.lastTeleportRecenter, tick()) then
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
            local HumanoidRootPart2 = Character.HumanoidRootPart;
            local v24 = workspace_CurrentCamera.CFrame * (UserCFrame.Rotation + UserCFrame.Position * workspace_CurrentCamera.HeadScale) * CFrame.new(0, -0.7 * HumanoidRootPart2.Size.Y / 2, 0);
            local LookVector = HumanoidRootPart2.CFrame.LookVector;
            local v25 = p20 - (v24 - Vector3.new(LookVector.X, 0, LookVector.Z).Unit * HumanoidRootPart2.Size.Y * 0.125).Position + workspace_CurrentCamera.CFrame.Position;
            local Vector3_new_ret = Vector3.new(v25.X, p20.Y, v25.Z);
            SubjectCFrame = workspace_CurrentCamera.CFrame.Rotation + Vector3_new_ret;
            VRService:RecenterUserHeadCFrame();
            p15:StartFadeFromBlack();
            p15.lastTeleportRecenter = tick();
        else
            SubjectCFrame = workspace_CurrentCamera.CFrame.Rotation + Vector3.new(workspace_CurrentCamera.CFrame.Position.X, p20.Y, workspace_CurrentCamera.CFrame.Position.Z);
        end;

        local Rotation = p15:getRotation(p16);

        if math.abs(Rotation) > 0 then
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);
            local v26 = UserCFrame.Rotation + UserCFrame.Position * workspace_CurrentCamera.HeadScale;
            local v27 = SubjectCFrame * v26;
            SubjectCFrame = CFrame.new(v27.Position) * CFrame.Angles(0, -math.rad(Rotation * 90), 0) * v27.Rotation * v26:Inverse();
        end;
    end;

    if UserFlag then
        p15.prevSubjStep = v21;
    end;

    return SubjectCFrame, SubjectCFrame * CFrame.new(0, 0, -0.5);
end;

function u2.UpdateThirdPersonComfortTransform(p28, p29, p30, p31, p32, p33) -- Line: 332
    -- upvalues: VRService (copy)
    local CameraToSubjectDistance = p28:GetCameraToSubjectDistance();
    local v34 = CameraToSubjectDistance < 0.5 and 0.5 or CameraToSubjectDistance;

    if p32 ~= nil and p28.lastCameraFocus ~= nil then
        local v35 = (p32 - p33).magnitude > 0.01 and true or p28.controlModule.inputMoveVector.magnitude > 0.01;

        if v35 then
            p28.motionDetTime = 0.1;
        end;

        p28.motionDetTime = p28.motionDetTime - p29;

        if (p28.motionDetTime > 0 and true or v35) and not p28.needsReset then
            local lastCameraFocus = p28.lastCameraFocus;
            p28.VRCameraFocusFrozen = true;

            return p30, lastCameraFocus;
        end;

        local v36 = p28.lastCameraResetPosition == nil and true or (p33 - p28.lastCameraResetPosition).Magnitude > 1;
        local Rotation = p28:getRotation(p29);

        if math.abs(Rotation) > 0 then
            local v37 = p31:ToObjectSpace(p30);
            p30 = p31 * CFrame.Angles(0, -Rotation, 0) * v37;
        end;

        if p28.VRCameraFocusFrozen and v36 or p28.needsReset then
            VRService:RecenterUserHeadCFrame();
            p28.VRCameraFocusFrozen = false;
            p28.needsReset = false;
            p28.lastCameraResetPosition = p33;
            p28:ResetZoom();
            p28:StartFadeFromBlack();
            local Humanoid = p28:GetHumanoid();
            local v38 = Humanoid.Torso and Humanoid.Torso.CFrame.lookVector or Vector3.new(1, 0, 0);
            local Vector3_new_ret = Vector3.new(v38.X, 0, v38.Z);
            local v39 = p31.Position - Vector3_new_ret * v34;
            local Vector3_new_ret2 = Vector3.new(p31.Position.X, v39.Y, p31.Position.Z);
            p30 = CFrame.new(v39, Vector3_new_ret2);
        end;
    end;

    return p30, p31;
end;

function u2.UpdateThirdPersonFollowTransform(p40, p41, p42, p43, p44, p45) -- Line: 405
    -- upvalues: VRService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CameraToSubjectDistance = p40:GetCameraToSubjectDistance();
    local VRFocus = p40:GetVRFocus(p45, p41);

    if p40.needsReset then
        p40.needsReset = false;
        VRService:RecenterUserHeadCFrame();
        p40:ResetZoom();
        p40:StartFadeFromBlack();
    end;

    if p40.recentered then
        local SubjectCFrame = p40:GetSubjectCFrame();

        if not SubjectCFrame then
            return workspace_CurrentCamera.CFrame, workspace_CurrentCamera.Focus;
        end;

        local v46 = VRFocus * SubjectCFrame.Rotation * CFrame.new(0, 0, CameraToSubjectDistance);
        p40.focusOffset = VRFocus:ToObjectSpace(v46);
        p40.recentered = false;

        return v46, VRFocus;
    end;

    local v47 = VRFocus:ToWorldSpace(p40.focusOffset);
    local controlModule = p40.controlModule;

    if (p44 - p45).magnitude > 0.01 or controlModule.inputMoveVector.magnitude > 0 then
        local EstimatedVRTorsoFrame = controlModule:GetEstimatedVRTorsoFrame();
        local v48 = workspace_CurrentCamera.CFrame * (EstimatedVRTorsoFrame.Rotation + EstimatedVRTorsoFrame.Position * workspace_CurrentCamera.HeadScale);
        local LookVector = v48.LookVector;
        local v49 = Vector3.new(LookVector.X, 0, LookVector.Z).Unit * CameraToSubjectDistance;
        v47 = v47:Lerp(CFrame.new(workspace_CurrentCamera.CFrame.Position + (VRFocus.Position - v49) - v48.Position) * v47.Rotation, 0.01);
    end;

    local Rotation = p40:getRotation(p41);

    if math.abs(Rotation) > 0 then
        local v50 = VRFocus:ToObjectSpace(v47);
        v47 = VRFocus * CFrame.Angles(0, -Rotation, 0) * v50;
    end;

    p40.focusOffset = VRFocus:ToObjectSpace(v47);

    return v47, v47 * CFrame.new(0, 0, -CameraToSubjectDistance);
end;

function u2.updateImmersionAutoRotate(p51) -- Line: 484
    -- upvalues: VRService (copy)
    local Humanoid = p51:GetHumanoid();

    if not Humanoid then
        return;
    end;

    if not (p51:IsInFirstPerson() and VRService.AvatarGestures) then
        if p51.autoRotateOverridden then
            Humanoid.AutoRotate = p51.savedAutoRotate;
            p51.autoRotateOverridden = false;
        end;

        return;
    end;

    if not p51.autoRotateOverridden then
        p51.savedAutoRotate = Humanoid.AutoRotate;
        p51.autoRotateOverridden = true;
    end;

    Humanoid.AutoRotate = false;
end;

function u2.OnEnabledChanged(u52) -- Line: 504
    -- upvalues: VRBaseCamera (copy), UserFlag3 (copy), VRService (copy)
    VRBaseCamera.OnEnabledChanged(u52);

    if not UserFlag3 then
        return;
    end;

    if u52.enabled then
        if not u52.avatarGesturesChangedConn then
            u52.avatarGesturesChangedConn = VRService:GetPropertyChangedSignal("AvatarGestures"):Connect(function() -- Line: 513
                -- upvalues: u52 (copy)
                u52:updateImmersionAutoRotate();
            end);
        end;
    elseif u52.avatarGesturesChangedConn then
        u52.avatarGesturesChangedConn:Disconnect();
        u52.avatarGesturesChangedConn = nil;
    end;
end;

function u2.LeaveFirstPerson(p53) -- Line: 523
    -- upvalues: VRBaseCamera (copy), UserFlag3 (copy)
    VRBaseCamera.LeaveFirstPerson(p53);
    p53.needsReset = true;

    if p53.VRBlur then
        p53.VRBlur.Visible = false;
    end;

    if p53.characterOrientation then
        p53.characterOrientation.Enabled = false;
    end;

    if UserFlag3 then
        p53:updateImmersionAutoRotate();

        return;
    end;

    local Humanoid = p53:GetHumanoid();

    if Humanoid then
        Humanoid.AutoRotate = p53.savedAutoRotate;
    end;
end;

return u2;