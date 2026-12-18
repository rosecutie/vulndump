-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local v1 = require(script.Parent.Parent:WaitForChild("CommonUtils")).get("FlagUtil");
local v2 = v1.getUserFlag("UserPlayerScriptsCCLIntegrationD") or v1.getUserFlag("UserPlayerScriptsCCLIntegrationDGA");
local u3 = v1.getUserFlag("UserPlayerScriptsPlayerControlState2") or v1.getUserFlag("UserPlayerScriptsPlayerControlState2GA");
local UserFlag = v1.getUserFlag("UserPlayerScriptsTaskDeferSimulation");
local UserFlag2 = v1.getUserFlag("UserPlayerScriptsImportWaitForAbilitiesFolder");
local UserFlag3 = v1.getUserFlag("UserAbilitiesUserInterfaceD");
local u4;

if UserFlag2 then
    u4 = nil;
else
    local function waitForChildren(p5: userdata, u6: table, p7: number?) -- Line: 26
        if #u6 == 0 then
            return nil;
        end;

        for _, v in u6 do
            local v8 = p5:FindFirstChild(v);

            if v8 then
                return v8;
            end;
        end;

        local coroutine_running_ret = coroutine.running();
        local u9 = nil;
        local u10 = false;

        local function settle(p11: userdata?) -- Line: 45
            -- upvalues: u10 (ref), u9 (ref), coroutine_running_ret (copy)
            if u10 then
                return;
            end;

            u10 = true;
            u9 = p11;
            task.spawn(coroutine_running_ret);
        end;

        local v13 = p5.ChildAdded:Connect(function(p12: userdata) -- Line: 58
            -- upvalues: u6 (copy), u10 (ref), u9 (ref), coroutine_running_ret (copy)
            if table.find(u6, p12.Name) then
                if u10 then
                    return;
                end;

                u10 = true;
                u9 = p12;
                task.spawn(coroutine_running_ret);
            end;
        end);
        local v14;

        if p7 then
            v14 = task.delay(p7, function() -- Line: 65
                -- upvalues: u10 (ref), u9 (ref), coroutine_running_ret (copy)
                if u10 then
                    return;
                end;

                u10 = true;
                u9 = nil;
                task.spawn(coroutine_running_ret);
            end);
        else
            v14 = nil;
        end;

        coroutine.yield();
        v13:Disconnect();

        if v14 and coroutine.status(v14) == "suspended" then
            task.cancel(v14);
        end;

        return u9;
    end;

    u4 = function(p15: userdata, p16: number?) -- Line: 89
        -- upvalues: waitForChildren (copy)
        if not p15 then
            return nil;
        end;

        local u17;

        if p16 then
            u17 = time() + p16;
        else
            u17 = nil;
        end;

        local function getRemainingTime() -- Line: 96
            -- upvalues: u17 (copy)
            if not u17 then
                return nil;
            end;

            local v18 = u17 - time();

            return math.max(v18, 0);
        end;

        local v19 = { "AbilityManagerActor", "Abilities" };
        local v20;

        if u17 then
            local v21 = u17 - time();
            v20 = math.max(v21, 0);
        else
            v20 = nil;
        end;

        local v22 = waitForChildren(p15, v19, v20);

        if not v22 then
            return nil;
        end;

        if v22.Name == "Abilities" then
            if v22:IsA("Folder") then
                return v22;
            end;

            return nil;
        end;

        local v23;

        if u17 then
            local v24 = u17 - time();
            v23 = math.max(v24, 0);
        else
            v23 = nil;
        end;

        local v25;

        if v23 then
            v25 = v22:WaitForChild("Abilities", v23);
        else
            v25 = v22:WaitForChild("Abilities");
        end;

        if v25 and v25:IsA("Folder") then
            return v25;
        end;

        return nil;
    end;
end;

if not v2 then
    local v26 = {};
    local u27 = nil;
    local u28 = nil;
    local BindableEvent = Instance.new("BindableEvent");
    local u29 = nil;
    local u30 = false;

    local function characterAdded(p31) -- Line: 530
        -- upvalues: u27 (ref), u28 (ref), u29 (ref), BindableEvent (copy)
        u27 = nil;
        u28 = nil;

        if u29 then
            u29:Disconnect();
            u29 = nil;
        end;

        if p31 then
            u27 = p31:FindFirstChild("AbilityManagerActor");
            u28 = p31:FindFirstChildOfClass("Humanoid");

            while not u28 do
                p31.ChildAdded:wait();
                u28 = p31:FindFirstChildOfClass("Humanoid");
            end;

            BindableEvent:Fire();
            u29 = u28:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(function() -- Line: 549
                -- upvalues: BindableEvent (ref)
                BindableEvent:Fire();
            end);
        end;
    end;

    local function lazyInit() -- Line: 555
        -- upvalues: u30 (ref), Players (copy), characterAdded (copy)
        if u30 then
            return;
        end;

        u30 = true;
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer.characterAdded:Connect(characterAdded);

            if LocalPlayer.Character then
                characterAdded(LocalPlayer.Character);
            end;
        end;
    end;

    function v26.isEnabled() -- Line: 570
        -- upvalues: u30 (ref), Players (copy), characterAdded (copy), u27 (ref), u28 (ref)
        if not u30 then
            u30 = true;
            local LocalPlayer = Players.LocalPlayer;

            if LocalPlayer then
                LocalPlayer.characterAdded:Connect(characterAdded);

                if LocalPlayer.Character then
                    characterAdded(LocalPlayer.Character);
                end;
            end;
        end;

        local v32;

        if u27 == nil then
            v32 = false;
        else
            v32 = u28 and not u28.EvaluateStateMachine;
        end;

        return v32;
    end;

    function v26.GetEnabledChangedSignal() -- Line: 575
        -- upvalues: u30 (ref), Players (copy), characterAdded (copy), BindableEvent (copy)
        if not u30 then
            u30 = true;
            local LocalPlayer = Players.LocalPlayer;

            if LocalPlayer then
                LocalPlayer.characterAdded:Connect(characterAdded);

                if LocalPlayer.Character then
                    characterAdded(LocalPlayer.Character);
                end;
            end;
        end;

        return BindableEvent.Event;
    end;

    return v26;
end;

local u33 = {};
u33.__index = u33;
local u34 = {};
Players.PlayerRemoving:Connect(function(p35) -- Line: 129
    -- upvalues: u34 (copy)
    wait(1);
    local v36 = u34[p35.UserId];

    if v36 then
        v36:destroy();
        u34[p35.UserId] = nil;
    end;
end);

local function createAbilitiesByInputNameTable(p37) -- Line: 139
    local v38 = {};

    for _, child in p37:GetChildren() do
        if child:IsA("Configuration") then
            local Attribute = child:GetAttribute("InputName");

            if Attribute then
                v38[Attribute] = child;
            end;
        end;
    end;

    return v38;
end;

local function notifyAbilitiesChanged(p39, u40) -- Line: 152
    local u42 = p39.ChildAdded:Connect(function(p41) -- Line: 153
        -- upvalues: u40 (copy)
        if p41:IsA("Configuration") then
            u40(p41, "added");
        end;
    end);
    local u44 = p39.ChildRemoved:Connect(function(p43) -- Line: 158
        -- upvalues: u40 (copy)
        if p43:IsA("Configuration") then
            u40(p43, "removed");
        end;
    end);

    return function() -- Line: 163
        -- upvalues: u42 (copy), u44 (copy)
        u42:Disconnect();
        u44:Disconnect();
    end;
end;

function u33._new(u45) -- Line: 169
    -- upvalues: u33 (copy), u3 (copy), UserFlag (copy)
    local u46 = setmetatable({}, u33);
    u46._player = u45;
    u46._data = {};
    u46._character = nil;
    u46._humanoid = nil;
    u46._enabledChangedEvent = Instance.new("BindableEvent");
    u46._abilitiesChangedEvent = Instance.new("BindableEvent");
    u46._evaluateStateMachineChangedConnection = nil;
    u46._abilityChangedEvents = {};
    u46._abilityChangedConnections = {};
    u46._abilitiesByInputName = {};
    u46._disconnectAbilitiesChanged = nil;

    if u3 and not UserFlag then
        task.spawn(function() -- Line: 186
            -- upvalues: u46 (copy), u45 (copy)
            u46._characterAddedConnection = u45.CharacterAdded:Connect(function(p47) -- Line: 187
                -- upvalues: u46 (ref)
                u46:_onCharacterAdded(p47);
            end);
        end);
    else
        u46._characterAddedConnection = u45.CharacterAdded:Connect(function(p48) -- Line: 192
            -- upvalues: u46 (copy)
            u46:_onCharacterAdded(p48);
        end);
    end;

    if u45.Character then
        u46:_onCharacterAdded(u45.Character);
    end;

    return u46;
end;

local u49 = nil;

function u33._avatarAbilities() -- Line: 206
    -- upvalues: u49 (ref)
    if not u49 then
        local Packages = game:GetService("ReplicatedStorage"):FindFirstChild("Packages");
        local v50;

        if Packages then
            v50 = Packages:FindFirstChild("AvatarAbilities");
        else
            v50 = nil;
        end;

        local v51;

        if v50 then
            v51 = require(v50);
        else
            v51 = nil;
        end;

        u49 = v51 or require("@rbx/AvatarAbilities");
    end;

    return u49;
end;

function u33.get(p52) -- Line: 219
    -- upvalues: u34 (copy), u33 (copy)
    if not p52 or p52.UserId == 0 then
        return nil;
    end;

    local v53 = u34[p52.UserId];

    if not v53 then
        v53 = u33._new(p52);
        u34[p52.UserId] = v53;
    end;

    return v53;
end;

function u33._hookUpAbilityChangedEvent(u54, u55, u56) -- Line: 231
    local v57 = u54._abilitiesByInputName[u55];

    if not v57 then
        return;
    end;

    local SyncedState = v57:FindFirstChild("SyncedState");

    if not SyncedState then
        return;
    end;

    if not u54._abilityChangedConnections[u56] then
        u54._abilityChangedConnections[u56] = {};
    end;

    if u54._abilityChangedConnections[u56][u55] then
        u54._abilityChangedConnections[u56][u55]:Disconnect();
        u54._abilityChangedConnections[u56][u55] = nil;
    end;

    u54._abilityChangedConnections[u56][u55] = SyncedState:GetAttributeChangedSignal(u56):Connect(function() -- Line: 251
        -- upvalues: u54 (copy), u56 (copy), u55 (copy)
        u54._abilityChangedEvents[u56][u55]:Fire();
    end);
end;

function u33._onCharacterAdded(u58, u59) -- Line: 256
    -- upvalues: UserFlag2 (copy), u4 (ref), notifyAbilitiesChanged (copy), createAbilitiesByInputNameTable (copy)
    u58._humanoid = nil;
    u58._character = u59;
    u58._abilitiesByInputName = {};
    u58._data = {};

    if u58._disconnectAbilitiesChanged then
        u58._disconnectAbilitiesChanged();
        u58._disconnectAbilitiesChanged = nil;
    end;

    for _, v in u58._abilityChangedConnections do
        for _, v3 in v do
            v3:Disconnect();
        end;
    end;

    u58._abilityChangedConnections = {};

    if u58._evaluateStateMachineChangedConnection then
        u58._evaluateStateMachineChangedConnection:Disconnect();
        u58._evaluateStateMachineChangedConnection = nil;
    end;

    if not u58._character then
        return;
    end;

    local function isStale() -- Line: 283
        -- upvalues: u58 (copy), u59 (copy)
        return u58._character ~= u59;
    end;

    task.spawn(function() -- Line: 288
        -- upvalues: UserFlag2 (ref), u58 (copy), u59 (copy), u4 (ref), notifyAbilitiesChanged (ref), createAbilitiesByInputNameTable (ref)
        local u60;

        if UserFlag2 then
            u60 = u58._avatarAbilities().waitForAbilitiesFolder(u59);
        else
            u60 = u4(u59);
        end;

        if not u60 or u58._character ~= u59 then
            return;
        end;

        u58._humanoid = u59:FindFirstChildOfClass("Humanoid");

        while not u58._humanoid do
            u59.ChildAdded:Wait();

            if u58._character ~= u59 then
                return;
            end;

            u58._humanoid = u59:FindFirstChildOfClass("Humanoid");
        end;

        if u58._evaluateStateMachineChangedConnection then
            u58._evaluateStateMachineChangedConnection:Disconnect();
            u58._evaluateStateMachineChangedConnection = nil;
        end;

        local function enabledChanged() -- Line: 313
            -- upvalues: u58 (ref), notifyAbilitiesChanged (ref), u60 (ref), createAbilitiesByInputNameTable (ref)
            if u58._disconnectAbilitiesChanged then
                u58._disconnectAbilitiesChanged();
                u58._disconnectAbilitiesChanged = nil;
            end;

            if u58:isEnabled() then
                u58._disconnectAbilitiesChanged = notifyAbilitiesChanged(u60, function(p61, p62) -- Line: 320
                    -- upvalues: u58 (ref)
                    local Attribute = p61:GetAttribute("InputName");

                    if not Attribute then
                        return;
                    end;

                    if p62 == "added" then
                        u58._abilitiesByInputName[Attribute] = p61;

                        for i, v in u58._abilityChangedEvents do
                            if v[Attribute] then
                                u58:_hookUpAbilityChangedEvent(Attribute, i);
                            end;
                        end;
                    elseif u58._abilitiesByInputName[Attribute] == p61 then
                        u58._abilitiesByInputName[Attribute] = nil;

                        for _, v in u58._abilityChangedConnections do
                            local v63 = v[Attribute];

                            if v63 then
                                v63:Disconnect();
                                v[Attribute] = nil;
                            end;
                        end;
                    end;

                    u58._abilitiesChangedEvent:Fire();
                end);
                u58._abilitiesByInputName = createAbilitiesByInputNameTable(u60);
                u58._abilitiesChangedEvent:Fire();

                for i, v in u58._abilityChangedEvents do
                    local v64 = i;

                    for i2, v3 in v do
                        v3:Fire();
                        u58:_hookUpAbilityChangedEvent(i2, v64);
                    end;
                end;
            end;

            u58._enabledChangedEvent:Fire();
        end;

        u58._evaluateStateMachineChangedConnection = u58._humanoid:GetPropertyChangedSignal("EvaluateStateMachine"):Connect(function() -- Line: 370
            -- upvalues: enabledChanged (copy)
            enabledChanged();
        end);
        enabledChanged();
    end);
end;

function u33.isEnabled(p65) -- Line: 377
    local v66;

    if p65._humanoid == nil then
        v66 = false;
    else
        v66 = not p65._humanoid.EvaluateStateMachine;
    end;

    return v66;
end;

function u33.GetEnabledChangedSignal(p67) -- Line: 381
    return p67._enabledChangedEvent.Event;
end;

function u33.SendInput(p68, p69, p70) -- Line: 385
    if not p68:isEnabled() then
        return;
    end;

    if p70 ~= p68._data[p69] then
        p68._data[p69] = p70;
        p68._avatarAbilities().setAbilityManagerCommand(p68._character, p69, p70);
    end;
end;

function u33.GetAbilityAttribute(p71, p72, p73, p74) -- Line: 396
    local v75 = p71._abilitiesByInputName[p72];

    if not v75 then
        return p74;
    end;

    local SyncedState = v75:FindFirstChild("SyncedState");

    if not SyncedState then
        return p74;
    end;

    local Attribute = SyncedState:GetAttribute(p73);

    if Attribute == nil then
        return p74;
    end;

    return Attribute;
end;

function u33.GetAbilityAttributeChangedSignal(p76, p77, p78) -- Line: 412
    if not p76._abilityChangedEvents[p78] then
        p76._abilityChangedEvents[p78] = {};
    end;

    if p76._abilityChangedEvents[p78][p77] then
        return p76._abilityChangedEvents[p78][p77].Event;
    end;

    local BindableEvent = Instance.new("BindableEvent");
    p76._abilityChangedEvents[p78][p77] = BindableEvent;
    p76:_hookUpAbilityChangedEvent(p77, p78);

    return BindableEvent.Event;
end;

function u33.GetAbilityUIState(p79, p80) -- Line: 428
    return p79:GetAbilityAttribute(p80, "UIState", nil);
end;

function u33.GetAbilityUIStateChangedSignal(p81, p82) -- Line: 432
    return p81:GetAbilityAttributeChangedSignal(p82, "UIState");
end;

function u33.GetAbilityDisplayName(p83, p84) -- Line: 436
    return p83:GetAbilityAttribute(p84, "DisplayName", nil);
end;

function u33.GetAbilityDisplayNameChangedSignal(p85, p86) -- Line: 440
    return p85:GetAbilityAttributeChangedSignal(p86, "DisplayName");
end;

if not UserFlag3 then
    function u33.GetAbilityActive(p87, p88) -- Line: 445
        return p87:GetAbilityAttribute(p88, "Active", false);
    end;

    function u33.GetAbilityActiveChangedSignal(p89, p90) -- Line: 449
        return p89:GetAbilityAttributeChangedSignal(p90, "Active");
    end;

    function u33.GetAbilityValid(p91, p92) -- Line: 453
        return p91:GetAbilityAttribute(p92, "IsValid", true);
    end;

    function u33.GetAbilityValidChangedSignal(p93, p94) -- Line: 457
        return p93:GetAbilityAttributeChangedSignal(p94, "IsValid");
    end;
end;

function u33.GetAbilities(p95) -- Line: 462
    local v96 = {};

    for i in p95._abilitiesByInputName do
        table.insert(v96, i);
    end;

    return v96;
end;

function u33.GetAbilitiesChangedSignal(p97) -- Line: 470
    return p97._abilitiesChangedEvent.Event;
end;

function u33.GetAbilityConfig(p98, p99) -- Line: 474
    local v100 = {
        Slot = -1
    };
    local v101 = p98._abilitiesByInputName[p99];

    if not v101 then
        return v100;
    end;

    local Attribute = v101:GetAttribute("ActionSlot");

    return Attribute and {
        Slot = tonumber(Attribute),
        ButtonAssetId = v101:GetAttribute("CustomIcon"),
        ButtonPressedAssetId = v101:GetAttribute("CustomIconActive"),
        ButtonInvalidAssetId = v101:GetAttribute("CustomIconInvalid")
    } or v100;
end;

function u33.destroy(p102) -- Line: 500
    if p102._characterAddedConnection then
        p102._characterAddedConnection:Disconnect();
        p102._characterAddedConnection = nil;
    end;

    if p102._evaluateStateMachineChangedConnection then
        p102._evaluateStateMachineChangedConnection:Disconnect();
        p102._evaluateStateMachineChangedConnection = nil;
    end;

    if p102._disconnectAbilitiesChanged then
        p102._disconnectAbilitiesChanged();
        p102._disconnectAbilitiesChanged = nil;
    end;

    for _, v in p102._abilityChangedConnections do
        for _, v3 in v do
            v3:Disconnect();
        end;
    end;

    p102._abilityChangedConnections = {};
end;

return u33;