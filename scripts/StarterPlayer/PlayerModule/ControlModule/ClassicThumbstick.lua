-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local u2 = v1.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v1.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local UserFlag = v1.getUserFlag("UserPlayerScriptsClassicThumbstickRenameUI");
local UserFlag2 = v1.getUserFlag("UserAbilitiesUserInterfaceC");
local UserFlag3 = v1.getUserFlag("UserPlayerScriptsResetDTTouchOnCreate");
local ThumbstickAction = script.Parent.Parent:WaitForChild("InputContexts"):WaitForChild("TransformerContext"):WaitForChild("ThumbstickAction");
local Vector2_new_ret = Vector2.new(-1, -1);
local AvatarAbilitiesInterface = require(script.Parent:WaitForChild("AvatarAbilitiesInterface"));
local u3;

if u2 then
    u3 = AvatarAbilitiesInterface.get(Players.LocalPlayer);
else
    u3 = nil;
end;

local ActionController = require(script.Parent:WaitForChild("ActionController"));
local u4 = setmetatable({}, ActionController);
u4.__index = u4;

function u4.new(p5) -- Line: 34
    -- upvalues: ActionController (copy), u4 (copy)
    local v6 = ActionController.new();
    local v7 = setmetatable(v6, u4);
    v7.data = p5;
    v7.enabled = false;
    v7.isTouchActive = false;
    v7.isFollowStick = false;
    v7.thumbstickFrame = nil;
    v7.screenPos = nil;
    v7.stickImage = nil;
    v7.thumbstickSize = nil;

    return v7;
end;

local function setupThumbstickInput(p8) -- Line: 51
    -- upvalues: ThumbstickAction (copy)
    for _, child in ThumbstickAction:GetChildren() do
        if child.Name == "DynamicTouchBinding" or child.Name == "ClassicTouchBinding" then
            child:Destroy();
        end;
    end;

    local InputBinding = Instance.new("InputBinding");
    InputBinding.Name = "ClassicTouchBinding";
    InputBinding.KeyCode = Enum.KeyCode.TouchPosition;
    InputBinding.UIModifier = p8.thumbstickButton;
    InputBinding.Parent = ThumbstickAction;
end;

local function enableThumbstickInput(p9: any, p10: boolean) -- Line: 64
    -- upvalues: setupThumbstickInput (copy), ThumbstickAction (copy)
    if not p10 then
        ThumbstickAction.Enabled = false;

        if p9.thumbstickStateChangedConn then
            p9.thumbstickStateChangedConn:Disconnect();
            p9.thumbstickStateChangedConn = nil;
        end;

        return;
    end;

    setupThumbstickInput(p9);
    p9.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(p9.onStateChanged);
    ThumbstickAction.Enabled = true;
end;

function u4.Enable(p11: table, p12: boolean?, p13: any) -- Line: 78
    -- upvalues: ActionController (copy), UserFlag3 (copy), setupThumbstickInput (copy), ThumbstickAction (copy)
    if p12 == nil then
        return false;
    end;

    local v14 = p12 and true or false;

    if p11.enabled == v14 then
        return true;
    end;

    ActionController.Enable(p11, v14);
    p11.isJumping = false;

    if v14 then
        if not p11.thumbstickFrame then
            p11:Create(p13);
        end;

        if UserFlag3 then
            setupThumbstickInput(p11);
            p11.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(p11.onStateChanged);
            ThumbstickAction.Enabled = true;
        else
            p11.thumbstickStateChangedConn = ThumbstickAction.StateChanged:Connect(p11.onStateChanged);
            ThumbstickAction.Enabled = true;
        end;

        p11.thumbstickFrame.Visible = true;
    else
        if UserFlag3 then
            ThumbstickAction.Enabled = false;

            if p11.thumbstickStateChangedConn then
                p11.thumbstickStateChangedConn:Disconnect();
                p11.thumbstickStateChangedConn = nil;
            end;
        else
            ThumbstickAction.Enabled = false;

            if p11.thumbstickStateChangedConn then
                p11.thumbstickStateChangedConn:Disconnect();
                p11.thumbstickStateChangedConn = nil;
            end;
        end;

        p11.thumbstickFrame.Visible = false;
        p11:OnInputEnded();
    end;

    p11.enabled = v14;
end;

function u4.OnInputEnded(p15) -- Line: 119
    p15.isTouchActive = false;
    p15.thumbstickFrame.Position = p15.screenPos;
    p15.stickImage.Position = UDim2.new(0, p15.thumbstickFrame.Size.X.Offset / 2 - p15.thumbstickSize / 4, 0, p15.thumbstickFrame.Size.Y.Offset / 2 - p15.thumbstickSize / 4);
    local ClassicThumbstickScriptableBinding = p15.data.controlModule.actions.MoveAction:FindFirstChild("ClassicThumbstickScriptableBinding");

    if ClassicThumbstickScriptableBinding then
        ClassicThumbstickScriptableBinding:Fire(Vector2.zero);
    end;

    p15.isJumping = false;
    p15.thumbstickFrame.Position = p15.screenPos;
end;

function u4.Create(u16, u17) -- Line: 137
    -- upvalues: ThumbstickAction (copy), UserFlag (copy), u2 (copy), u3 (copy), AvatarAbilitiesInterface (copy), UserFlag3 (copy), UserFlag2 (copy), Vector2_new_ret (copy), GuiService (copy)
    if u16.thumbstickFrame then
        ThumbstickAction.Enabled = false;

        if u16.thumbstickStateChangedConn then
            u16.thumbstickStateChangedConn:Disconnect();
            u16.thumbstickStateChangedConn = nil;
        end;

        u16.thumbstickFrame:Destroy();
        u16.thumbstickFrame = nil;

        if u16.absoluteSizeChangedConn then
            u16.absoluteSizeChangedConn:Disconnect();
            u16.absoluteSizeChangedConn = nil;
        end;

        if u16.avatarAbilitiesEnabledChangedConn then
            u16.avatarAbilitiesEnabledChangedConn:Disconnect();
            u16.avatarAbilitiesEnabledChangedConn = nil;
        end;
    end;

    u16.thumbstickFrame = Instance.new("Frame");
    u16.thumbstickFrame.Name = UserFlag and "ClassicThumbstickFrame" or "ThumbstickFrame";
    u16.thumbstickFrame.Active = true;
    u16.thumbstickFrame.Visible = false;
    u16.thumbstickFrame.BackgroundTransparency = 1;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "OuterImage";
    ImageLabel.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    ImageLabel.ImageRectOffset = Vector2.new();
    ImageLabel.ImageRectSize = Vector2.new(220, 220);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Position = UDim2.new(0, 0, 0, 0);
    u16.stickImage = Instance.new("ImageLabel");
    u16.stickImage.Name = "StickImage";
    u16.stickImage.Image = "rbxasset://textures/ui/TouchControlsSheet.png";
    u16.stickImage.ImageRectOffset = Vector2.new(220, 0);
    u16.stickImage.ImageRectSize = Vector2.new(111, 111);
    u16.stickImage.BackgroundTransparency = 1;
    u16.stickImage.ZIndex = 2;

    local function ResizeThumbstick() -- Line: 180
        -- upvalues: u17 (copy), u2 (ref), u3 (ref), AvatarAbilitiesInterface (ref), u16 (copy), ImageLabel (copy)
        local v18 = math.min(u17.AbsoluteSize.X, u17.AbsoluteSize.Y) <= 500;
        local v19;

        if u2 then
            v19 = u3:isEnabled();
        else
            v19 = AvatarAbilitiesInterface.isEnabled();
        end;

        if v19 then
            u16.thumbstickSize = v18 and 72 or 120;
            u16.screenPos = UDim2.new(0, v18 and 64 or 100, 1, -u16.thumbstickSize - (v18 and 64 or 112));
        else
            u16.thumbstickSize = v18 and 70 or 120;
            u16.screenPos = v18 and UDim2.new(0, u16.thumbstickSize / 2 - 10, 1, -u16.thumbstickSize - 20) or UDim2.new(0, u16.thumbstickSize / 2, 1, -u16.thumbstickSize * 1.75);
        end;

        u16.thumbstickFrame.Size = UDim2.fromOffset(u16.thumbstickSize, u16.thumbstickSize);
        u16.thumbstickFrame.Position = u16.screenPos;
        ImageLabel.Size = UDim2.fromOffset(u16.thumbstickSize, u16.thumbstickSize);
        u16.stickImage.Size = UDim2.fromOffset(u16.thumbstickSize / 2, u16.thumbstickSize / 2);
        u16.stickImage.Position = UDim2.new(0, u16.thumbstickSize / 2 - u16.thumbstickSize / 4, 0, u16.thumbstickSize / 2 - u16.thumbstickSize / 4);
    end;

    ResizeThumbstick();
    u16.absoluteSizeChangedConn = u17:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeThumbstick);

    if u2 then
        u16.avatarAbilitiesEnabledChangedConn = u3:GetEnabledChangedSignal():Connect(ResizeThumbstick);
    else
        u16.avatarAbilitiesEnabledChangedConn = AvatarAbilitiesInterface.GetEnabledChangedSignal():Connect(ResizeThumbstick);
    end;

    ImageLabel.Parent = u16.thumbstickFrame;
    u16.stickImage.Parent = u16.thumbstickFrame;
    u16.thumbstickButton = Instance.new("ImageButton");
    u16.thumbstickButton.Name = "ClassicThumbstickUIModifier";
    u16.thumbstickButton.BackgroundTransparency = 1;
    u16.thumbstickButton.ImageTransparency = 1;
    u16.thumbstickButton.AutoButtonColor = false;
    u16.thumbstickButton.Size = UDim2.fromScale(1, 1);
    u16.thumbstickButton.ZIndex = u16.thumbstickFrame.ZIndex;
    u16.thumbstickButton.Visible = true;
    u16.thumbstickButton.Active = false;
    u16.thumbstickButton.Parent = u16.thumbstickFrame;

    if not UserFlag3 then
        local InputBinding = Instance.new("InputBinding");
        InputBinding.Name = "ClassicTouchBinding";
        InputBinding.KeyCode = Enum.KeyCode.TouchPosition;
        InputBinding.UIModifier = u16.thumbstickButton;
        InputBinding.Parent = ThumbstickAction;
    end;

    local u20 = nil;

    local function DoMove(p21) -- Line: 246
        -- upvalues: u16 (copy)
        local v22 = p21 / (u16.thumbstickSize / 2);
        local magnitude = v22.magnitude;
        local v23;

        if magnitude < 0.05 then
            v23 = Vector2.new();
        else
            v23 = v22.unit * math.min(1, (magnitude - 0.05) / 0.95);
        end;

        local Vector2_new_ret2 = Vector2.new(v23.X, -v23.Y);
        local ClassicThumbstickScriptableBinding = u16.data.controlModule.actions.MoveAction:FindFirstChild("ClassicThumbstickScriptableBinding");

        if ClassicThumbstickScriptableBinding then
            ClassicThumbstickScriptableBinding:Fire(Vector2_new_ret2);
        end;
    end;

    local function MoveStick(p24: vector) -- Line: 266
        -- upvalues: u20 (ref), u16 (copy), UserFlag2 (ref), u17 (copy)
        local Vector2_new_ret2 = Vector2.new(p24.X - u20.X, p24.Y - u20.Y);
        local magnitude = Vector2_new_ret2.magnitude;
        local v25 = u16.thumbstickFrame.AbsoluteSize.X / 2;

        if u16.isFollowStick and v25 < magnitude then
            local v26 = Vector2_new_ret2.unit * v25;

            if UserFlag2 then
                local AbsolutePosition = u17.AbsolutePosition;
                u16.thumbstickFrame.Position = UDim2.new(0, p24.X - AbsolutePosition.X - u16.thumbstickFrame.AbsoluteSize.X / 2 - v26.X, 0, p24.Y - AbsolutePosition.Y - u16.thumbstickFrame.AbsoluteSize.Y / 2 - v26.Y);
            else
                u16.thumbstickFrame.Position = UDim2.new(0, p24.X - u16.thumbstickFrame.AbsoluteSize.X / 2 - v26.X, 0, p24.Y - u16.thumbstickFrame.AbsoluteSize.Y / 2 - v26.Y);
            end;
        else
            local math_min_ret = math.min(magnitude, v25);
            Vector2_new_ret2 = Vector2_new_ret2.unit * math_min_ret;
        end;

        u16.stickImage.Position = UDim2.new(0, Vector2_new_ret2.X + u16.stickImage.AbsoluteSize.X / 2, 0, Vector2_new_ret2.Y + u16.stickImage.AbsoluteSize.Y / 2);
    end;

    function u16.onStateChanged(p27) -- Line: 300
        -- upvalues: Vector2_new_ret (ref), GuiService (ref), u16 (copy), UserFlag2 (ref), u17 (copy), u20 (ref), DoMove (copy), MoveStick (copy)
        if p27 == Vector2_new_ret then
            if u16.isTouchActive then
                u16:OnInputEnded();
            end;

            return;
        end;

        local Min = GuiService:GetInsetArea(Enum.ScreenInsets.None).Min;
        local Vector3_new_ret = Vector3.new(p27.X + Min.X, p27.Y + Min.Y, 0);

        if u16.isTouchActive then
            u20 = Vector2.new(u16.thumbstickFrame.AbsolutePosition.X + u16.thumbstickFrame.AbsoluteSize.X / 2, u16.thumbstickFrame.AbsolutePosition.Y + u16.thumbstickFrame.AbsoluteSize.Y / 2);
            DoMove((Vector2.new(Vector3_new_ret.X - u20.X, Vector3_new_ret.Y - u20.Y)));
            MoveStick(Vector3_new_ret);

            return;
        end;

        u16.isTouchActive = true;

        if UserFlag2 then
            local AbsolutePosition = u17.AbsolutePosition;
            u16.thumbstickFrame.Position = UDim2.new(0, Vector3_new_ret.X - AbsolutePosition.X - u16.thumbstickFrame.Size.X.Offset / 2, 0, Vector3_new_ret.Y - AbsolutePosition.Y - u16.thumbstickFrame.Size.Y.Offset / 2);
        else
            u16.thumbstickFrame.Position = UDim2.new(0, Vector3_new_ret.X - u16.thumbstickFrame.Size.X.Offset / 2, 0, Vector3_new_ret.Y - u16.thumbstickFrame.Size.Y.Offset / 2);
        end;

        u20 = Vector2.new(u16.thumbstickFrame.AbsolutePosition.X + u16.thumbstickFrame.AbsoluteSize.X / 2, u16.thumbstickFrame.AbsolutePosition.Y + u16.thumbstickFrame.AbsoluteSize.Y / 2);
    end;

    GuiService.MenuOpened:Connect(function() -- Line: 343
        -- upvalues: u16 (copy)
        if u16.isTouchActive then
            u16:OnInputEnded();
        end;
    end);
    u16.thumbstickFrame.Parent = u17;
end;

return u4;