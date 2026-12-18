-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 19
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.enabled = true;

    return v2;
end;

function u1.initializeActions(u3) -- Line: 26
    u3.connectionUtil:trackConnection("SERVER_AUTHORITY_CHANGED", u3.eventBus:subscribe("SERVER_AUTHORITY_CHANGED"):Connect(function() -- Line: 29
        -- upvalues: u3 (copy)
        u3.controlModule.actions = {};
    end));

    if u3.controlModule.actions.MoveAction and u3.controlModule.actions.JumpAction then
        return;
    end;

    if not u3.engineInterface.player then
        return;
    end;

    pcall(function() -- Line: 42
        -- upvalues: u3 (copy)
        local InputContexts = script.Parent.Parent.InputContexts;

        if u3.isServerAuthority then
            InputContexts = u3.engineInterface.player.InputContexts;
        end;

        local CharacterContext = InputContexts.CharacterContext;
        u3.controlModule.actions = {
            MoveAction = CharacterContext.MoveAction,
            JumpAction = CharacterContext.JumpAction
        };
        u3.eventBus:publish("ACTIONS_RELOADED");
    end);
end;

function u1.update(p4) -- Line: 58
    if not (p4.controlModule.actions.MoveAction and p4.controlModule.actions.JumpAction) then
        return;
    end;

    local ControlModule = p4.playerModule.ControlModule;
    p4.controlModule.actions.MoveAction.Enabled = ControlModule.Enabled;
    p4.controlModule.actions.JumpAction.Enabled = ControlModule.Enabled;
    p4.controlModule.moveVector = p4.controlModule.actions.MoveAction:GetState();
    p4.controlModule.isJumping = p4.controlModule.actions.JumpAction:GetState();
end;

function u1.Enable(p5: table, p6: boolean) -- Line: 72
end;

return u1;