-- Decompiled with Potassium's decompiler.

local CommonUtils = require(script.Parent.Parent:WaitForChild("CommonUtils"));
local u1 = CommonUtils.get("ConnectionUtil");
local u2 = CommonUtils.get("CharacterUtil");
local v3 = CommonUtils.get("FlagUtil");
local u4 = v3.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v3.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local UserFlag = v3.getUserFlag("UserPlayerScriptsRefactor1");
local UserFlag2 = v3.getUserFlag("UserPlayerScriptsFixTouchJumpVisibility");
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"));
local u5 = { "rbxasset://textures/ui/Input/JumpButtonRegular.png", "rbxasset://textures/ui/Input/JumpButtonPressed.png" };
local ActionController = require(script.Parent:WaitForChild("ActionController"));
local u6 = setmetatable({}, ActionController);
u6.__index = u6;

function u6.new(p7) -- Line: 64
    -- upvalues: ActionController (copy), u6 (copy), UserFlag2 (copy), u1 (copy)
    local v8 = ActionController.new();
    local u9 = setmetatable(v8, u6);
    u9.data = p7;
    u9._actionsReloadedConn = p7.eventBus:subscribe("ACTIONS_RELOADED"):Connect(function() -- Line: 68
        -- upvalues: u9 (copy), UserFlag2 (ref)
        u9:Create();

        if UserFlag2 and u9._active then
            u9._active = false;
            u9:EnableButton(true);
        end;
    end);
    u9.parentUIFrame = nil;
    u9.jumpButton = nil;
    u9.externallyEnabled = false;
    u9._active = false;
    u9._connectionUtil = u1.new();

    return u9;
end;

function u6._reset(p10) -- Line: 86
    -- upvalues: u4 (copy), AvatarAbilitiesInterface (copy), u5 (copy)
    if p10.jumpButton then
        if not u4 and AvatarAbilitiesInterface.isEnabled() then
            p10.jumpButton.Image = u5[1];

            return;
        end;

        p10.jumpButton.ImageRectOffset = Vector2.new(1, 146);
    end;
end;

function u6.EnableButton(p11, p12) -- Line: 99
    if p12 == p11._active then
        return;
    end;

    if p12 then
        if not p11.jumpButton then
            p11:Create();
        end;

        p11.jumpButton.Visible = true;
    elseif p11.jumpButton then
        p11.jumpButton.Visible = false;
    end;

    p11:_reset();
    p11._active = p12;
end;

function u6.UpdateEnabled(p13) -- Line: 118
    -- upvalues: u2 (copy)
    local Child = u2.getChild("Humanoid", "Humanoid");

    if Child and p13.externallyEnabled and not ((not Child.UseJumpPower or Child.JumpPower <= 0) and (Child.UseJumpPower or Child.JumpHeight <= 0)) and Child:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
        p13:EnableButton(true);

        return;
    end;

    p13:EnableButton(false);
end;

function u6._setupConfigurations(u14) -- Line: 132
    -- upvalues: u2 (copy)
    local function update() -- Line: 133
        -- upvalues: u14 (copy)
        u14:UpdateEnabled();
    end;

    local v18 = u2.onChild("Humanoid", "Humanoid", function(p15) -- Line: 138
        -- upvalues: u14 (copy), update (copy)
        u14:UpdateEnabled();
        u14:_reset();
        u14._connectionUtil:trackConnection("HUMANOID_JUMP_POWER", p15:GetPropertyChangedSignal("JumpPower"):Connect(update));
        u14._connectionUtil:trackConnection("HUMANOID_JUMP_HEIGHT", p15:GetPropertyChangedSignal("JumpHeight"):Connect(update));
        u14._connectionUtil:trackConnection("HUMANOID_STATE_ENABLED_CHANGED", p15.StateEnabledChanged:Connect(function(p16, p17) -- Line: 151
            -- upvalues: u14 (ref)
            if p16 == Enum.HumanoidStateType.Jumping and p17 ~= u14._active then
                u14:UpdateEnabled();
            end;
        end));
    end);
    u14._connectionUtil:trackConnection("HUMANOID", v18);
end;

function u6.Enable(p19, p20, p21) -- Line: 163
    -- upvalues: ActionController (copy)
    if p21 then
        p19.parentUIFrame = p21;
    end;

    if p19.externallyEnabled == p20 then
        return;
    end;

    p19.externallyEnabled = p20;
    ActionController.Enable(p19, p20);
    p19:UpdateEnabled();

    if p20 then
        p19:_setupConfigurations();

        return;
    end;

    p19._connectionUtil:disconnectAll();
end;

function u6.Destroy(p22) -- Line: 183
    if p22._actionsReloadedConn then
        p22._actionsReloadedConn:Disconnect();
        p22._actionsReloadedConn = nil;
    end;

    if p22.jumpButton then
        p22.jumpButton:Destroy();
        p22.jumpButton = nil;
    end;

    if p22.absoluteSizeChangedConn then
        p22.absoluteSizeChangedConn:Disconnect();
        p22.absoluteSizeChangedConn = nil;
    end;

    if p22.avatarAbilitiesEnabledChangedConn then
        p22.avatarAbilitiesEnabledChangedConn:Disconnect();
        p22.avatarAbilitiesEnabledChangedConn = nil;
    end;

    p22._connectionUtil:disconnectAll();
    p22.externallyEnabled = false;
    p22._active = false;
    p22.parentUIFrame = nil;
end;

function u6.Create(u23) -- Line: 206
    -- upvalues: u4 (copy), UserFlag (copy), AvatarAbilitiesInterface (copy), u5 (copy)
    if not u23.parentUIFrame then
        return;
    end;

    if u23.jumpButton then
        u23.jumpButton:Destroy();
        u23.jumpButton = nil;
    end;

    if u23.absoluteSizeChangedConn then
        u23.absoluteSizeChangedConn:Disconnect();
        u23.absoluteSizeChangedConn = nil;
    end;

    if not u4 and u23.avatarAbilitiesEnabledChangedConn then
        u23.avatarAbilitiesEnabledChangedConn:Disconnect();
        u23.avatarAbilitiesEnabledChangedConn = nil;
    end;

    u23.jumpButton = Instance.new("ImageButton");
    u23.jumpButton.Name = "JumpButton";
    u23.jumpButton.Visible = false;
    u23.jumpButton.BackgroundTransparency = 1;

    if UserFlag then
        u23.jumpButton.ZIndex = 10;
    end;

    if u4 or not AvatarAbilitiesInterface.isEnabled() then
        u23.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        u23.jumpButton.ImageRectOffset = Vector2.new(1, 146);
        u23.jumpButton.ImageRectSize = Vector2.new(144, 144);
    else
        u23.jumpButton.Image = u5[1];
    end;

    local function ResizeJumpButton() -- Line: 244
        -- upvalues: u23 (copy), u4 (ref), AvatarAbilitiesInterface (ref), u5 (ref)
        local v24 = math.min(u23.parentUIFrame.AbsoluteSize.x, u23.parentUIFrame.AbsoluteSize.y) <= 500;

        if u4 or not AvatarAbilitiesInterface.isEnabled() then
            local v25 = v24 and 70 or 120;
            u23.jumpButton.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
            u23.jumpButton.ImageRectOffset = Vector2.new(1, 146);
            u23.jumpButton.ImageRectSize = Vector2.new(144, 144);
            u23.jumpButton.Size = UDim2.fromOffset(v25, v25);
            u23.jumpButton.Position = v24 and UDim2.new(1, -(v25 * 1.5 - 10), 1, -v25 - 20) or UDim2.new(1, -(v25 * 1.5 - 10), 1, -v25 * 1.75);

            return;
        end;

        local v26 = v24 and 72 or 120;
        u23.jumpButton.Image = u5[1];
        u23.jumpButton.ImageRectOffset = Vector2.new(0, 0);
        u23.jumpButton.ImageRectSize = Vector2.new(0, 0);
        u23.jumpButton.Size = UDim2.fromOffset(v26, v26);
        u23.jumpButton.Position = UDim2.new(1, -v26 - (v24 and 64 or 100), 1, -v26 - (v24 and 64 or 112));
    end;

    ResizeJumpButton();
    u23.absoluteSizeChangedConn = u23.parentUIFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeJumpButton);

    if not u4 then
        u23.avatarAbilitiesEnabledChangedConn = AvatarAbilitiesInterface.GetEnabledChangedSignal():Connect(ResizeJumpButton);
    end;

    u23.jumpButton.Parent = u23.parentUIFrame;

    if not u23.data.controlModule.actions.JumpAction then
        return;
    end;

    u23.data.controlModule.actions.JumpAction:WaitForChild("TouchBinding").UIButton = u23.jumpButton;
    u23.data.controlModule.actions.JumpAction.Pressed:Connect(function() -- Line: 288
        -- upvalues: u23 (copy), u4 (ref), AvatarAbilitiesInterface (ref), u5 (ref)
        if not u23.jumpButton then
            return;
        end;

        if u4 or not AvatarAbilitiesInterface.isEnabled() then
            u23.jumpButton.ImageRectOffset = Vector2.new(146, 146);

            return;
        end;

        u23.jumpButton.Image = u5[2];
    end);
    u23.data.controlModule.actions.JumpAction.Released:Connect(function() -- Line: 300
        -- upvalues: u23 (copy), u4 (ref), AvatarAbilitiesInterface (ref), u5 (ref)
        if not u23.jumpButton then
            return;
        end;

        if u4 or not AvatarAbilitiesInterface.isEnabled() then
            u23.jumpButton.ImageRectOffset = Vector2.new(1, 146);

            return;
        end;

        u23.jumpButton.Image = u5[1];
    end);
end;

return u6;