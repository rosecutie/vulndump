-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CommonUtils = require(script.Parent:WaitForChild("CommonUtils"));
require(script.Parent.Types);
local u1 = CommonUtils.get("CharacterUtil");
local u2 = CommonUtils.get("ConnectionUtil");
local u3 = CommonUtils.get("EventBus");
local UserFlag = CommonUtils.get("FlagUtil").getUserFlag("UserPlayerModuleEngineAPI");
local script_Parent = require(script.Parent);
local CameraModule = require(script.Parent:WaitForChild("CameraModule"));
local ControlModule = require(script.Parent:WaitForChild("ControlModule"));
local EngineInterface = require(script.Parent:WaitForChild("EngineInterface"));
local InputSampler = require(script.Parent:WaitForChild("InputSampler"));
local ServerAuthority = require(script.Parent:WaitForChild("ServerAuthority"));
local u4 = {};
u4.__index = u4;

function u4.new() -- Line: 51
    -- upvalues: script_Parent (copy), u2 (copy), u3 (copy), InputSampler (copy), u4 (copy)
    local v5 = {
        data = {
            isServerAuthority = false,
            playerModule = script_Parent,
            controlModule = {
                isJumping = false,
                enabled = true,
                moveVector = Vector2.new(),
                worldMoveVector = Vector3.new(),
                actions = {}
            },
            engineInterface = {
                player = nil,
                character = nil,
                humanoid = nil,
                characterChanged = false
            },
            connectionUtil = u2.new(),
            eventBus = u3.new()
        },
        inputSampler = InputSampler.new()
    };

    return setmetatable(v5, u4);
end;

function u4.start(u6) -- Line: 78
    -- upvalues: u1 (copy), UserFlag (copy), EngineInterface (copy), ServerAuthority (copy), ControlModule (copy), RunService (copy), CameraModule (copy)
    u6.data.connectionUtil:trackConnection("ONLOCALPLAYER", u1.onLocalPlayer(function(p7) -- Line: 82
        -- upvalues: UserFlag (ref), EngineInterface (ref), u6 (copy), ServerAuthority (ref), ControlModule (ref), RunService (ref), CameraModule (ref), u1 (ref)
        if UserFlag then
            EngineInterface.update(u6.data);
            ServerAuthority.initialize(u6.data);
            ControlModule:initialize(u6.data);
            RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT", Enum.RenderPriority.Input.Value, function(p8) -- Line: 92
                -- upvalues: EngineInterface (ref), u6 (ref), ControlModule (ref)
                EngineInterface.update(u6.data);
                ControlModule:Update(u6.data, p8);
            end);
            RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA", Enum.RenderPriority.Camera.Value, function(p9) -- Line: 102
                -- upvalues: CameraModule (ref), u6 (ref), EngineInterface (ref)
                CameraModule:Update(u6.data, p9);
                u6.inputSampler:Update(u6.data);
                EngineInterface.cleanDirty(u6.data);
            end);

            return;
        end;

        u6.data.engineInterface.player = p7;
        ServerAuthority.initialize(u6.data);
        ControlModule:initialize(u6.data);
        RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT", Enum.RenderPriority.Input.Value, function(p10) -- Line: 118
            -- upvalues: u6 (ref), u1 (ref), ControlModule (ref)
            u6.data.engineInterface.character = u1.getCharacter();

            if not u6.data.engineInterface.character then
                return;
            end;

            ControlModule:Update(u6.data, p10);
        end);
        u6.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_INPUT", function() -- Line: 127
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_INPUT");
        end);
        RunService:BindToRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA", Enum.RenderPriority.Camera.Value, function(p11) -- Line: 135
            -- upvalues: CameraModule (ref), u6 (ref)
            CameraModule:Update(u6.data, p11);
            u6.inputSampler:Update(u6.data);
        end);
        u6.data.connectionUtil:trackBoundFunction("PLAYERMODULE_RENDERSTEPPED_CAMERA", function() -- Line: 140
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("PLAYERMODULE_RENDERSTEPPED_CAMERA");
        end);
    end));
end;

if not UserFlag then
    function u4.stop(p12) -- Line: 149
        p12.data.connectionUtil:disconnectAll();
    end;
end;

return u4;