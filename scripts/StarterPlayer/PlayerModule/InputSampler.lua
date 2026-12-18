-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Workspace = game:GetService("Workspace");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"));
require(script.Parent.Types);
local v1 = CommonUtils.get("FlagUtil");
local v2 = v1.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v1.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local u3 = v1.getUserFlag("UserPlayerScriptsPlayerControlState2") or v1.getUserFlag("UserPlayerScriptsPlayerControlState2GA");
local UserFlag = v1.getUserFlag("UserAbilitiesUserInterfaceB");
local UserFlag2 = v1.getUserFlag("UserControlModuleDisabledUpdate");
local UserFlag3 = v1.getUserFlag("UserPlayerModuleEngineAPI");
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("ControlModule"):WaitForChild("AvatarAbilitiesInterface"));
local u4;

if v2 then
    u4 = AvatarAbilitiesInterface.get(Players.LocalPlayer);
else
    u4 = nil;
end;

local u5 = UserFlag and "ControlState" or "PlayerControlState";
local u6 = {};
u6.__index = u6;

function u6.new() -- Line: 53
    -- upvalues: u6 (copy)
    return setmetatable({
        controlData = {
            enabled = true,
            isJumping = false,
            worldMoveVector = Vector3.new(0, 0, 0)
        }
    }, u6);
end;

function u6.Update(p7, p8) -- Line: 65
    -- upvalues: UserFlag2 (copy), u3 (copy), UserFlag3 (copy), UserFlag (copy), u5 (copy), UserGameSettings (copy), Workspace (copy), u4 (copy)
    if not UserFlag2 then
        return;
    end;

    local player = p8.engineInterface.player;

    if not player then
        return;
    end;

    if not u3 then
        if p8.isServerAuthority then
            local InputContexts = player:FindFirstChild("InputContexts");

            if not InputContexts then
                return;
            end;

            local CharacterContext = InputContexts:FindFirstChild("CharacterContext");

            if not CharacterContext then
                return;
            end;

            local RotationAction = CharacterContext:FindFirstChild("RotationAction");
            local v9 = RotationAction and RotationAction:FindFirstChild("RotationScriptableBinding");

            if v9 then
                v9:Fire(UserGameSettings.RotationType == Enum.RotationType.CameraRelative);
            end;
        end;

        return;
    end;

    local v10;

    if UserFlag3 then
        v10 = p8.engineInterface.character;
    else
        v10 = player.Character;
    end;

    if not v10 then
        return;
    end;

    local v11;

    if UserFlag then
        v11 = v10:FindFirstChildOfClass(u5);
    else
        v11 = v10:FindFirstChild(u5);
    end;

    if not v11 then
        return;
    end;

    local v12;

    if UserFlag3 then
        v12 = p8.engineInterface.humanoid;
    else
        v12 = v10:FindFirstChildOfClass("Humanoid");
    end;

    if not v12 then
        return;
    end;

    local v13 = UserGameSettings.RotationType == Enum.RotationType.CameraRelative;
    local v14 = Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1);
    local Vector3_new_ret = Vector3.new(v14.X, 0, v14.Z);
    local v15 = {
        RotateToLookDirection = v13,
        LookDirection = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit
    };

    if p8.controlModule.enabled or p7.controlData.enabled then
        v15.Move = p8.controlModule.worldMoveVector;

        if not (u4 and u4:isEnabled()) then
            v15.Jump = p8.controlModule.isJumping;
        end;
    end;

    p7.controlData.enabled = p8.controlModule.enabled;
    p7.controlData.isJumping = p8.controlModule.isJumping;
    p7.controlData.worldMoveVector = p8.controlModule.worldMoveVector;
    v11:UpdateFields(v15);
end;

return u6;