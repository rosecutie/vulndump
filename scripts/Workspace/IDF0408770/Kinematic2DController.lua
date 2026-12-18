-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local Character = ReplicatedStorage:WaitForChild("Character");
local ExscWingsFx = require(Character:WaitForChild("ExscWingsFx"));
local AssetImages = require(Shared:WaitForChild("AssetImages"));
local ClientSettings = require(Shared:WaitForChild("ClientSettings"));
local GameAudio = require(Shared:WaitForChild("GameAudio"));
local Keybinds = require(Shared:WaitForChild("Keybinds"));
local Kinematics2D = require(Shared:WaitForChild("Kinematics2D"));
local MovePrediction = require(Shared:WaitForChild("MovePrediction"));
local TileConfig = require(Shared:WaitForChild("TileConfig"));
local TileIndex = require(Shared:WaitForChild("TileIndex"));
local TileMath = require(Shared:WaitForChild("TileMath"));
local TouchLayout = require(Shared:WaitForChild("TouchLayout"));
local script_Parent = script.Parent;
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local TopianInput = ReplicatedStorage:WaitForChild("Events"):WaitForChild("TopianInput");
local HumanoidRootPart = script_Parent:WaitForChild("HumanoidRootPart");
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = true;
local u6 = (-1 / 0);
local u7 = 0;

local function inputBlocked() -- Line: 36
    -- upvalues: PlayerGui (copy), UserInputService (copy)
    return (PlayerGui:GetAttribute("DialogOpen") == true or (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PhoneChatOpen") == true or PlayerGui:GetAttribute("FishingReel") == true))) and true or UserInputService:GetFocusedTextBox() ~= nil;
end;

local function flightMode() -- Line: 45
    -- upvalues: script_Parent (copy)
    return script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true;
end;

local function canDescend() -- Line: 50
    -- upvalues: LocalPlayer (copy), script_Parent (copy)
    return LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
end;

local function sitHeld() -- Line: 54
    -- upvalues: u2 (copy), u3 (copy), LocalPlayer (copy), script_Parent (copy)
    local v8;

    if next(u2) == nil then
        if next(u3) == nil then
            v8 = false;
        else
            v8 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
        end;
    else
        v8 = true;
    end;

    return v8;
end;

local function heldAxis() -- Line: 58
    -- upvalues: u1 (copy)
    local v9 = false;
    local v10 = false;

    for _, v in pairs(u1) do
        if v < 0 then
            v10 = true;
        else
            v9 = true;
        end;
    end;

    return (v9 and 1 or 0) - (v10 and 1 or 0);
end;

local u11;

if workspace:GetAttribute("ClientPrediction") == false then
    u11 = nil;
else
    u11 = MovePrediction.new(script_Parent, HumanoidRootPart, TopianInput, function() -- Line: 71
        -- upvalues: heldAxis (copy), u4 (copy), u2 (copy), u3 (copy), LocalPlayer (copy), script_Parent (copy)
        local v12 = heldAxis();
        local v13 = next(u4) ~= nil;
        local v14;

        if next(u2) == nil then
            if next(u3) == nil then
                v14 = false;
            else
                v14 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
            end;
        else
            v14 = true;
        end;

        return v12, v13, v14;
    end, true);
end;

local u15 = "TopianPrediction" .. tostring(os.clock());

if u11 then
    RunService:BindToRenderStep(u15, Enum.RenderPriority.Input.Value + 1, function(p16: number) -- Line: 80
        -- upvalues: u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), u11 (copy)
        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            u11.Step(p16);
        end;
    end);
end;

local function send(p17: boolean) -- Line: 85
    -- upvalues: u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), u6 (ref), TileIndex (copy), Kinematics2D (copy), TileMath (copy), TileConfig (copy), GameAudio (copy), ExscWingsFx (copy), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    if not (u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent)) then
        return;
    end;

    local v18 = heldAxis();
    script_Parent:SetAttribute("TopianLocalAxis", v18);

    if u11 then
        if p17 then
            u11.PressJump();
        end;

        return;
    end;

    local v19 = false;
    local Attribute = script_Parent:GetAttribute("TopianMotion");
    local v20 = script_Parent:GetAttribute("HasDoubleJump") == true;

    if Attribute == "Idle" or Attribute == "Walk" then
        u7 = v20 and 1 or 0;
    end;

    if p17 and os.clock() - u6 >= 0.18 then
        local v21;

        if TileIndex.Current() == nil then
            v21 = false;
        else
            v21 = Kinematics2D.HasGround(HumanoidRootPart.Position, function(p22, p23, p24, p25, p26, p27, p28, p29) -- Line: 103
                -- upvalues: TileMath (ref), TileIndex (ref), TileConfig (ref), Kinematics2D (ref)
                if not TileMath.IsInsideWorld(p22, p23) then
                    return true, nil;
                end;

                local v30 = TileIndex.At(TileConfig.Layers.FOREGROUND, p22, p23);
                local v31;

                if v30 then
                    v31 = v30:GetAttribute("ItemId");
                else
                    v31 = v30;
                end;

                local v32;

                if typeof(v31) == "number" then
                    v32 = TileConfig.GetItem(v31);
                else
                    v32 = nil;
                end;

                if not v32 then
                    return false, nil;
                end;

                if v30 then
                    v30 = v30:GetAttribute("TileFlags");
                end;

                local v33 = typeof(v30) ~= "number" and 0 or v30;

                return Kinematics2D.ResolveTileCollision(v32.collisionType, v33, false, p24, p25, p26, p27, p28, p29, p22, p23), Kinematics2D.ClassifyHazard(v32.actionType, v33);
            end);
        end;

        if v21 then
            u6 = os.clock();
            GameAudio.Play(GameAudio.JumpCue(script_Parent, Attribute == "Swim"));
            v19 = true;
            u7 = v20 and 1 or 0;
        elseif v20 and u7 > 0 then
            u6 = os.clock();
            GameAudio.Play(GameAudio.JumpCue(script_Parent, Attribute == "Swim", true));
            ExscWingsFx.LocalAirJump(script_Parent, HumanoidRootPart.Position);
            script_Parent:SetAttribute("TopianLocalAirJumpSeq", (script_Parent:GetAttribute("TopianLocalAirJumpSeq") or 0) + 1);
            v19 = true;
            u7 = u7 - 1;
        end;
    end;

    local v34 = next(u4) ~= nil;
    local v35;

    if next(u2) == nil then
        if next(u3) == nil then
            v35 = false;
        else
            v35 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
        end;
    else
        v35 = true;
    end;

    TopianInput:FireServer(script_Parent, v18, p17, v34, v35, v19);
end;

local function movement(u36: number) -- Line: 145
    -- upvalues: inputBlocked (copy), u1 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    return function(p37: string, p38: any, p39: userdata) -- Line: 146
        -- upvalues: inputBlocked (ref), u1 (ref), u36 (copy), u5 (ref), LocalPlayer (ref), script_Parent (ref), HumanoidRootPart (ref), heldAxis (ref), u11 (ref), u7 (ref), TopianInput (ref), u4 (ref), u2 (ref), u3 (ref)
        if p38 == Enum.UserInputState.Change then
            return Enum.ContextActionResult.Sink;
        end;

        if p38 == Enum.UserInputState.Begin then
            if inputBlocked() then
                return Enum.ContextActionResult.Pass;
            end;

            u1[p39] = u36;
        elseif p38 == Enum.UserInputState.End then
            u1[p39] = nil;
        elseif p38 == Enum.UserInputState.Cancel then
            for i, v in pairs(u1) do
                if v == u36 then
                    u1[i] = nil;
                end;
            end;
        end;

        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            local v40 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v40);

            if not u11 then
                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v41 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v41 and 1 or 0;
                end;

                local v42 = next(u4) ~= nil;
                local v43;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v43 = false;
                    else
                        v43 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v43 = true;
                end;

                TopianInput:FireServer(script_Parent, v40, false, v42, v43, false);
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end;
end;

local function jump(p44: string, p45: any, p46: userdata) -- Line: 164
    -- upvalues: inputBlocked (copy), u4 (copy), send (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u2 (copy), u3 (copy)
    if p45 == Enum.UserInputState.Begin then
        if inputBlocked() then
            return Enum.ContextActionResult.Pass;
        end;

        local v47 = next(u4) == nil;
        u4[p46] = true;
        send(v47);
    elseif p45 == Enum.UserInputState.End then
        u4[p46] = nil;

        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            local v48 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v48);

            if not u11 then
                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v49 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v49 and 1 or 0;
                end;

                local v50 = next(u4) ~= nil;
                local v51;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v51 = false;
                    else
                        v51 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v51 = true;
                end;

                TopianInput:FireServer(script_Parent, v48, false, v50, v51, false);
            end;
        end;
    elseif p45 == Enum.UserInputState.Cancel then
        table.clear(u4);

        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            local v52 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v52);

            if not u11 then
                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v53 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v53 and 1 or 0;
                end;

                local v54 = next(u4) ~= nil;
                local v55;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v55 = false;
                    else
                        v55 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v55 = true;
                end;

                TopianInput:FireServer(script_Parent, v52, false, v54, v55, false);
            end;
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local function sit(p56: string, p57: any, p58: userdata) -- Line: 180
    -- upvalues: inputBlocked (copy), PlayerGui (copy), u2 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u3 (copy)
    if p57 == Enum.UserInputState.Begin and (inputBlocked() or PlayerGui:GetAttribute("DungeonCombatActive") == true) then
        return Enum.ContextActionResult.Pass;
    end;

    if p57 == Enum.UserInputState.Begin then
        u2[p58] = true;
    elseif p57 == Enum.UserInputState.End then
        u2[p58] = nil;
    elseif p57 == Enum.UserInputState.Cancel then
        table.clear(u2);
    end;

    if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
        local v59 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v59);

        if not u11 then
            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v60 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v60 and 1 or 0;
            end;

            local v61 = next(u4) ~= nil;
            local v62;

            if next(u2) == nil then
                if next(u3) == nil then
                    v62 = false;
                else
                    v62 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v62 = true;
            end;

            TopianInput:FireServer(script_Parent, v59, false, v61, v62, false);
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local function down(p63: string, p64: any, p65: userdata) -- Line: 191
    -- upvalues: inputBlocked (copy), u3 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy)
    if p64 == Enum.UserInputState.Begin and inputBlocked() then
        return Enum.ContextActionResult.Pass;
    end;

    if p64 == Enum.UserInputState.Begin then
        u3[p65] = true;
    elseif p64 == Enum.UserInputState.End then
        u3[p65] = nil;
    elseif p64 == Enum.UserInputState.Cancel then
        table.clear(u3);
    end;

    if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
        local v66 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v66);

        if not u11 then
            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v67 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v67 and 1 or 0;
            end;

            local v68 = next(u4) ~= nil;
            local v69;

            if next(u2) == nil then
                if next(u3) == nil then
                    v69 = false;
                else
                    v69 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v69 = true;
            end;

            TopianInput:FireServer(script_Parent, v66, false, v68, v69, false);
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local Vector2_new_ret = Vector2.new(136, 96);
local Vector2_new_ret2 = Vector2.new(116, 82);
local Vector2_new_ret3 = Vector2.new(100, 100);
local u70 = nil;
local u71 = nil;

local function arranging() -- Line: 217
    -- upvalues: u71 (ref)
    local v72;

    if u71 == nil then
        v72 = false;
    else
        v72 = u71.Editing();
    end;

    return v72;
end;

local u73 = nil;
local u74 = {};
local u75 = {};
local u76 = {};
local u77 = {};
local u78 = nil;
local u79 = {};
local u80 = nil;
local u81 = nil;

local function disableDefaultControls() -- Line: 230
    -- upvalues: LocalPlayer (copy)
    local PlayerModule = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10);

    if not PlayerModule then
        return;
    end;

    local success, result = pcall(require, PlayerModule);

    if success and (result and result.GetControls) then
        result:GetControls():Disable();
    end;
end;

local function arrowAt(p82: vector) -- Line: 239
    -- upvalues: u74 (copy)
    for i, v in pairs(u74) do
        local AbsolutePosition = i.AbsolutePosition;
        local AbsoluteSize = i.AbsoluteSize;

        if p82.X >= AbsolutePosition.X and (p82.X <= AbsolutePosition.X + AbsoluteSize.X and (p82.Y >= AbsolutePosition.Y and p82.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
            return v;
        end;
    end;

    return nil;
end;

local function refreshArrows() -- Line: 249
    -- upvalues: u74 (copy), u1 (copy), u73 (ref), u76 (copy), u80 (ref), u79 (copy), u77 (copy), u78 (ref), PlayerGui (copy)
    for i, v in pairs(u74) do
        local v83 = i;
        local v84 = v;
        local v85 = false;

        for _, v2 in pairs(u1) do
            if v2 == v84 then
                v85 = true;
            end;
        end;

        v83.ImageTransparency = v85 and 0.1 or 0.35;
        local v86;

        if v85 then
            v86 = Color3.fromRGB(200, 200, 200);
        else
            v86 = Color3.new(1, 1, 1);
        end;

        v83.ImageColor3 = v86;
    end;

    if u73 then
        local v87 = next(u76) ~= nil;
        u73.ImageTransparency = v87 and 0.1 or 0.35;
        local v88;

        if v87 then
            v88 = Color3.fromRGB(200, 200, 200);
        else
            v88 = Color3.new(1, 1, 1);
        end;

        u73.ImageColor3 = v88;
    end;

    if u80 then
        local v89 = next(u79) ~= nil;
        u80.ImageTransparency = v89 and 0.1 or 0.35;
        local v90;

        if v89 then
            v90 = Color3.fromRGB(200, 200, 200);
        else
            v90 = Color3.new(1, 1, 1);
        end;

        u80.ImageColor3 = v90;
    end;

    local v91 = next(u77) ~= nil;

    if u78 then
        u78.ImageTransparency = v91 and 0.1 or 0.35;
        local v92;

        if v91 then
            v92 = Color3.fromRGB(200, 200, 200);
        else
            v92 = Color3.new(1, 1, 1);
        end;

        u78.ImageColor3 = v92;
    end;

    PlayerGui:SetAttribute("PunchHeld", v91);
end;

local function syncPunchVisibility() -- Line: 277
    -- upvalues: u81 (ref), PlayerGui (copy), u71 (ref), u78 (ref), u77 (copy), refreshArrows (copy)
    local v93 = u81 or PlayerGui:FindFirstChild("FireflyTopia_HUD");
    local v94;

    if v93 == nil or v93:GetAttribute("DungeonTouchCombat") ~= true then
        v94 = false;
    else
        local v95;

        if u71 == nil then
            v95 = false;
        else
            v95 = u71.Editing();
        end;

        v94 = not v95;
    end;

    if u78 then
        u78.Visible = not v94;

        if v94 and next(u77) ~= nil then
            table.clear(u77);
            refreshArrows();
        end;
    end;
end;

local function isPress(p96: userdata) -- Line: 289
    local UserInputType = p96.UserInputType;

    return UserInputType == Enum.UserInputType.Touch and true or UserInputType == Enum.UserInputType.MouseButton1;
end;

local Value = Enum.ContextActionPriority.High.Value;
local u97 = {};
local v98 = {
    name = "TopianLeft",
    action = "Left",
    pad = { Enum.KeyCode.DPadLeft }
};
local u99 = -1;

function v98.handler(p100: string, p101: any, p102: userdata) -- Line: 146
    -- upvalues: inputBlocked (copy), u1 (copy), u99 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    if p101 == Enum.UserInputState.Change then
        return Enum.ContextActionResult.Sink;
    end;

    if p101 == Enum.UserInputState.Begin then
        if inputBlocked() then
            return Enum.ContextActionResult.Pass;
        end;

        u1[p102] = u99;
    elseif p101 == Enum.UserInputState.End then
        u1[p102] = nil;
    elseif p101 == Enum.UserInputState.Cancel then
        for i, v in pairs(u1) do
            if v == u99 then
                u1[i] = nil;
            end;
        end;
    end;

    if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
        local v103 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v103);

        if not u11 then
            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v104 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v104 and 1 or 0;
            end;

            local v105 = next(u4) ~= nil;
            local v106;

            if next(u2) == nil then
                if next(u3) == nil then
                    v106 = false;
                else
                    v106 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v106 = true;
            end;

            TopianInput:FireServer(script_Parent, v103, false, v105, v106, false);
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local v107 = {
    name = "TopianRight",
    action = "Right",
    pad = { Enum.KeyCode.DPadRight }
};
local u108 = 1;

function v107.handler(p109: string, p110: any, p111: userdata) -- Line: 146
    -- upvalues: inputBlocked (copy), u1 (copy), u108 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    if p110 == Enum.UserInputState.Change then
        return Enum.ContextActionResult.Sink;
    end;

    if p110 == Enum.UserInputState.Begin then
        if inputBlocked() then
            return Enum.ContextActionResult.Pass;
        end;

        u1[p111] = u108;
    elseif p110 == Enum.UserInputState.End then
        u1[p111] = nil;
    elseif p110 == Enum.UserInputState.Cancel then
        for i, v in pairs(u1) do
            if v == u108 then
                u1[i] = nil;
            end;
        end;
    end;

    if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
        local v112 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v112);

        if not u11 then
            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v113 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v113 and 1 or 0;
            end;

            local v114 = next(u4) ~= nil;
            local v115;

            if next(u2) == nil then
                if next(u3) == nil then
                    v115 = false;
                else
                    v115 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v115 = true;
            end;

            TopianInput:FireServer(script_Parent, v112, false, v114, v115, false);
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

u97[1], u97[2], u97[3], u97[4], u97[5], u97[6] = v98, v107, {
    name = "TopianJump",
    action = "Jump",
    pad = { Enum.KeyCode.ButtonA },
    handler = jump
}, {
    name = "TopianDown",
    action = "Down",
    pad = {},
    handler = down
}, {
    name = "TopianSit",
    action = "Sit",
    pad = { Enum.KeyCode.DPadDown },
    handler = sit
}, {
    name = "TopianPunch",
    action = "Punch",
    pad = { Enum.KeyCode.ButtonX },

    handler = function(p116: string, p117: any, p118: userdata) -- Line: 296, Name: punchKey
        -- upvalues: inputBlocked (copy), PlayerGui (copy), u77 (copy), refreshArrows (copy)
        if p117 == Enum.UserInputState.Begin then
            if inputBlocked() or PlayerGui:GetAttribute("DungeonCombatActive") == true then
                return Enum.ContextActionResult.Pass;
            end;

            u77[p118] = true;
        elseif p117 == Enum.UserInputState.End then
            u77[p118] = nil;
        elseif p117 == Enum.UserInputState.Cancel then
            table.clear(u77);
        end;

        refreshArrows();

        return Enum.ContextActionResult.Sink;
    end
};

local function bindControls() -- Line: 321
    -- upvalues: u97 (copy), ContextActionService (copy), Keybinds (copy), Value (copy)
    for _, v in ipairs(u97) do
        ContextActionService:UnbindAction(v.name);
        local table_clone_ret = table.clone(Keybinds.Keys(v.action));
        local v119 = v;

        for _, v2 in ipairs(v.pad) do
            table.insert(table_clone_ret, v2);
        end;

        ContextActionService:BindActionAtPriority(v119.name, v119.handler, false, Value, table.unpack(table_clone_ret));
    end;
end;

bindControls();
local u120 = Keybinds.Changed:Connect(bindControls);

local function makeArrow(p121: userdata, p122: string, p123: string, u124: number, p125: number) -- Line: 332
    -- upvalues: AssetImages (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), u74 (copy), u71 (ref), inputBlocked (copy), u75 (copy), u1 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = p122;
    ImageButton.AutoButtonColor = false;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get(p123);
    ImageButton.ImageRectOffset = Vector2.zero;
    ImageButton.ImageRectSize = Vector2_new_ret;
    ImageButton.ImageTransparency = 0.35;
    ImageButton.Position = UDim2.fromOffset(p125 * (Vector2_new_ret2.X + 2), 0);
    ImageButton.Size = UDim2.fromOffset(Vector2_new_ret2.X, Vector2_new_ret2.Y);
    ImageButton.Parent = p121;
    u74[ImageButton] = u124;
    ImageButton.InputBegan:Connect(function(p126) -- Line: 345
        -- upvalues: u71 (ref), inputBlocked (ref), u75 (ref), u1 (ref), u124 (copy), refreshArrows (ref), u5 (ref), LocalPlayer (ref), script_Parent (ref), HumanoidRootPart (ref), heldAxis (ref), u11 (ref), u7 (ref), TopianInput (ref), u4 (ref), u2 (ref), u3 (ref)
        local UserInputType = p126.UserInputType;

        if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
            return;
        end;

        local v127;

        if u71 == nil then
            v127 = false;
        else
            v127 = u71.Editing();
        end;

        if v127 then
            u71.Grab("m", p126);

            return;
        end;

        if inputBlocked() then
            return;
        end;

        u75[p126] = true;
        u1[p126] = u124;
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v128 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v128);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v129 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v129 and 1 or 0;
            end;

            local v130 = next(u4) ~= nil;
            local v131;

            if next(u2) == nil then
                if next(u3) == nil then
                    v131 = false;
                else
                    v131 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v131 = true;
            end;

            TopianInput:FireServer(script_Parent, v128, false, v130, v131, false);
        end;
    end);

    return ImageButton;
end;

local function buildTouchControls() -- Line: 360
    -- upvalues: u70 (ref), UserInputService (copy), disableDefaultControls (copy), Vector2_new_ret2 (copy), makeArrow (copy), AssetImages (copy), Vector2_new_ret3 (copy), u71 (ref), inputBlocked (copy), u4 (copy), u76 (copy), refreshArrows (copy), send (copy), u73 (ref), u77 (copy), u78 (ref), Vector2_new_ret (copy), u79 (copy), u3 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u2 (copy), u80 (ref), ClientSettings (copy), GuiService (copy), syncPunchVisibility (copy), TouchLayout (copy)
    if u70 or not UserInputService.TouchEnabled then
        return;
    end;

    task.spawn(disableDefaultControls);
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "TopianTouchControls";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 5;
    ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets;
    local Frame = Instance.new("Frame");
    Frame.Name = "MovePad";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0, 1);
    Frame.Position = UDim2.new(0, 8, 1, -8);
    Frame.Size = UDim2.fromOffset(Vector2_new_ret2.X * 2 + 2, Vector2_new_ret2.Y);
    Frame.Parent = ScreenGui;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local v132 = makeArrow(Frame, "Left", "left_arrow.png", -1, 0);
    local v133 = makeArrow(Frame, "Right", "right_arrow.png", 1, 1);
    local ImageButton = Instance.new("ImageButton");
    ImageButton.Name = "Jump";
    ImageButton.AutoButtonColor = false;
    ImageButton.BackgroundTransparency = 1;
    ImageButton.Image = AssetImages.Get("jump_icon.png");
    ImageButton.ImageRectSize = Vector2_new_ret3;
    ImageButton.ImageTransparency = 0.35;
    ImageButton.AnchorPoint = Vector2.new(1, 1);
    ImageButton.Position = UDim2.new(1, -8, 1, -8);
    ImageButton.Size = UDim2.fromOffset(92, 92);
    ImageButton.Parent = ScreenGui;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = ImageButton;
    ImageButton.InputBegan:Connect(function(p134) -- Line: 393
        -- upvalues: u71 (ref), inputBlocked (ref), u4 (ref), u76 (ref), refreshArrows (ref), send (ref)
        local UserInputType = p134.UserInputType;

        if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
            return;
        end;

        local v135;

        if u71 == nil then
            v135 = false;
        else
            v135 = u71.Editing();
        end;

        if v135 then
            u71.Grab("j", p134);

            return;
        end;

        if inputBlocked() then
            return;
        end;

        local v136 = next(u4) == nil;
        u76[p134] = true;
        u4[p134] = true;
        refreshArrows();
        send(v136);
    end);
    u73 = ImageButton;
    local ImageButton2 = Instance.new("ImageButton");
    ImageButton2.Name = "Punch";
    ImageButton2.AutoButtonColor = false;
    ImageButton2.BackgroundTransparency = 1;
    ImageButton2.Image = AssetImages.Get("punch_icon.png");
    ImageButton2.ImageRectSize = Vector2_new_ret3;
    ImageButton2.ImageTransparency = 0.35;
    ImageButton2.AnchorPoint = Vector2.new(1, 1);
    ImageButton2.Position = UDim2.new(1, -8, 1, -8);
    ImageButton2.Size = UDim2.fromOffset(92, 92);
    ImageButton2.Parent = ScreenGui;
    local UIScale3 = Instance.new("UIScale");
    UIScale3.Parent = ImageButton2;
    ImageButton2.InputBegan:Connect(function(p137) -- Line: 422
        -- upvalues: u71 (ref), ImageButton2 (copy), inputBlocked (ref), u77 (ref), refreshArrows (ref)
        local UserInputType = p137.UserInputType;

        if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 then
            return;
        end;

        local v138;

        if u71 == nil then
            v138 = false;
        else
            v138 = u71.Editing();
        end;

        if v138 then
            u71.Grab("p", p137);

            return;
        end;

        if not ImageButton2.Visible or inputBlocked() then
            return;
        end;

        u77[p137] = true;
        refreshArrows();
    end);
    u78 = ImageButton2;
    local ImageButton3 = Instance.new("ImageButton");
    ImageButton3.Name = "Down";
    ImageButton3.AutoButtonColor = false;
    ImageButton3.BackgroundTransparency = 1;
    ImageButton3.Image = AssetImages.Get("right_arrow.png");
    ImageButton3.ImageRectOffset = Vector2.zero;
    ImageButton3.ImageRectSize = Vector2_new_ret;
    ImageButton3.ImageTransparency = 0.35;
    ImageButton3.Rotation = 90;
    ImageButton3.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageButton3.Size = UDim2.fromOffset(Vector2_new_ret2.X, Vector2_new_ret2.Y);
    ImageButton3.Visible = false;
    ImageButton3.Parent = ScreenGui;
    local UIScale4 = Instance.new("UIScale");
    UIScale4.Parent = ImageButton3;
    ImageButton3.InputBegan:Connect(function(p139) -- Line: 450
        -- upvalues: inputBlocked (ref), u79 (ref), u3 (ref), refreshArrows (ref), u5 (ref), LocalPlayer (ref), script_Parent (ref), HumanoidRootPart (ref), heldAxis (ref), u11 (ref), u7 (ref), TopianInput (ref), u4 (ref), u2 (ref)
        local UserInputType = p139.UserInputType;

        if UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton1 or inputBlocked() then
            return;
        end;

        u79[p139] = true;
        u3[p139] = true;
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v140 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v140);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v141 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v141 and 1 or 0;
            end;

            local v142 = next(u4) ~= nil;
            local v143;

            if next(u2) == nil then
                if next(u3) == nil then
                    v143 = false;
                else
                    v143 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v143 = true;
            end;

            TopianInput:FireServer(script_Parent, v140, false, v142, v143, false);
        end;
    end);
    u80 = ImageButton3;

    local function syncGhost() -- Line: 458
        -- upvalues: LocalPlayer (ref), script_Parent (ref), ImageButton3 (copy), u79 (ref), u3 (ref), refreshArrows (ref), u5 (ref), HumanoidRootPart (ref), heldAxis (ref), u11 (ref), u7 (ref), TopianInput (ref), u4 (ref), u2 (ref)
        local v144 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
        ImageButton3.Visible = v144;

        if not v144 and next(u79) ~= nil then
            for i in pairs(u79) do
                u3[i] = nil;
            end;

            table.clear(u79);
            refreshArrows();

            if u5 and LocalPlayer.Character == script_Parent then
                if not HumanoidRootPart.Parent then
                    return;
                end;

                local v145 = heldAxis();
                script_Parent:SetAttribute("TopianLocalAxis", v145);

                if u11 then
                    return;
                end;

                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v146 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v146 and 1 or 0;
                end;

                local v147 = next(u4) ~= nil;
                local v148;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v148 = false;
                    else
                        v148 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v148 = true;
                end;

                TopianInput:FireServer(script_Parent, v145, false, v147, v148, false);
            end;
        end;
    end;

    local u149 = LocalPlayer:GetAttributeChangedSignal("StaffGhost"):Connect(syncGhost);
    local u150 = LocalPlayer:GetAttributeChangedSignal("WinterEnabled"):Connect(syncGhost);
    local u151 = script_Parent:GetAttributeChangedSignal("TopianLocalFlight"):Connect(syncGhost);
    local u152 = script_Parent:GetAttributeChangedSignal("TopianFlying"):Connect(syncGhost);
    ScreenGui.Destroying:Connect(function() -- Line: 472
        -- upvalues: u149 (copy), u150 (copy), u151 (copy), u152 (copy)
        u149:Disconnect();
        u150:Disconnect();
        u151:Disconnect();
        u152:Disconnect();
    end);
    syncGhost();
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    local function baseScale() -- Line: 482
        -- upvalues: ScreenGui (copy), ClientSettings (ref), Vector2_new_ret2 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v153;

        if workspace_CurrentCamera then
            v153 = workspace_CurrentCamera.ViewportSize;
        else
            v153 = Vector2.new(800, 400);
        end;

        if ScreenGui.AbsoluteSize.X >= 1 and ScreenGui.AbsoluteSize.Y >= 1 then
            v153 = ScreenGui.AbsoluteSize;
        end;

        local v154 = ClientSettings.Get("tb") * 0.8 + 0.6;
        local v155 = math.min(v153.X, v153.Y) / 400;
        local v156 = math.clamp(v155, 0.8, 1.6) * v154;
        local math_max_ret = math.max(0.55, (v153.X - 16) / (Vector2_new_ret2.X * 2 + 2 + 92 + 92 + 10 + 16));
        local v157 = 44 / Vector2_new_ret2.Y;
        local math_min_ret = math.min(v156, math_max_ret);

        return math.max(v157, math_min_ret);
    end;

    local function publishRects(u158: number) -- Line: 495
        -- upvalues: ScreenGui (copy), u71 (ref), Vector2_new_ret2 (ref)
        local AbsoluteSize = ScreenGui.AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return;
        end;

        local function customRect(p159: string, p160: number, p161: number) -- Line: 499
            -- upvalues: u71 (ref), u158 (copy), AbsoluteSize (copy)
            if not u71 then
                return nil;
            end;

            local v162, v163 = u71.Spot(p159);

            if not v162 then
                return nil;
            end;

            local v164 = p160 * u158 * v163;
            local v165 = p161 * u158 * v163;
            local v166 = v162.X * AbsoluteSize.X;
            local v167 = v162.Y * AbsoluteSize.Y;

            return Rect.new(v166 - v164 * 0.5, v167 - v165 * 0.5, v166 + v164 * 0.5, v167 + v165 * 0.5);
        end;

        local v168 = u158 * 92;
        local v169 = customRect("p", 92, 92) or Rect.new(AbsoluteSize.X - 8 - v168, AbsoluteSize.Y - 8 - v168, AbsoluteSize.X - 8, AbsoluteSize.Y - 8);
        local v170 = u158 * 92;
        local v171 = AbsoluteSize.X - 8 - u158 * 102;
        local v172 = customRect("j", 92, 92) or Rect.new(v171 - v170, AbsoluteSize.Y - 8 - v170, v171, AbsoluteSize.Y - 8);
        local v173 = Vector2_new_ret2.X * 2 + 2;
        local v174 = Vector2_new_ret2.Y * u158;
        local v175 = customRect("m", v173, Vector2_new_ret2.Y) or Rect.new(8, AbsoluteSize.Y - 8 - v174, 8 + v173 * u158, AbsoluteSize.Y - 8);
        ScreenGui:SetAttribute("PunchRect", v169);
        ScreenGui:SetAttribute("JumpRect", v172);
        ScreenGui:SetAttribute("MoveRect", v175);
        ScreenGui:SetAttribute("TouchBaseScale", u158);
    end;

    local function placeDown() -- Line: 529
        -- upvalues: baseScale (copy), u71 (ref), UIScale4 (copy), ImageButton3 (copy), Vector2_new_ret2 (ref), ScreenGui (copy), GuiService (ref), publishRects (copy), syncPunchVisibility (ref)
        local v176 = baseScale();
        local v177, v178;

        if u71 then
            v177, v178 = u71.Spot("j");
        else
            v177 = nil;
            v178 = 1;
        end;

        if v177 then
            local AbsoluteSize = ScreenGui.AbsoluteSize;
            local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets);
            local v179 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets).Min.Y - InsetArea.Min.Y;
            local math_max_ret = math.max(0, v179);
            local math_max_ret2 = math.max(44 / Vector2_new_ret2.Y, v176 * v178);
            local math_min_ret = math.min(math_max_ret2, (AbsoluteSize.Y - math_max_ret) / Vector2_new_ret2.X);
            UIScale4.Scale = math_min_ret;
            local v180 = Vector2_new_ret2.Y * math_min_ret / 2;
            local v181 = Vector2_new_ret2.X * math_min_ret / 2;
            local v182 = v176 * 46 * v178 + math_min_ret * 10 + v180;
            local v183 = v177.X * AbsoluteSize.X;

            if v180 <= v183 - v182 then
                v182 = -v182;
            end;

            local UDim2_fromOffset = UDim2.fromOffset;
            local math_max_ret3 = math.max(v180, AbsoluteSize.X - v180);
            local math_clamp_ret = math.clamp(v183 + v182, v180, math_max_ret3);
            local v184 = v177.Y * AbsoluteSize.Y;
            local math_max_ret4 = math.max(math_max_ret + v181, AbsoluteSize.Y - v181);
            ImageButton3.Position = UDim2_fromOffset(math_clamp_ret, (math.clamp(v184, math_max_ret + v181, math_max_ret4)));
        else
            UIScale4.Scale = v176;
            ImageButton3.Position = UDim2.new(1, -8 - (204 + Vector2_new_ret2.Y / 2) * v176, 1, -8 - Vector2_new_ret2.X / 2 * v176);
        end;

        publishRects(v176);
        syncPunchVisibility();
    end;

    local v188 = {
        m = {
            object = Frame,
            scale = UIScale,
            images = { v132, v133 },
            anchor = Vector2.new(0, 1),

            place = function(p185: number) -- Line: 557, Name: place
                return UDim2.new(0, 8, 1, -8);
            end
        },
        j = {
            object = ImageButton,
            scale = UIScale2,
            images = { ImageButton },
            anchor = Vector2.new(1, 1),

            place = function(p186: number) -- Line: 559, Name: place
                return UDim2.new(1, -8 - p186 * 102, 1, -8);
            end
        },
        p = {
            object = ImageButton2,
            scale = UIScale3,
            images = { ImageButton2 },
            anchor = Vector2.new(1, 1),

            place = function(p187: number) -- Line: 561, Name: place
                return UDim2.new(1, -8, 1, -8);
            end
        }
    };
    local u189 = TouchLayout.mount(ScreenGui, v188, baseScale, placeDown, function() -- Line: 563
        -- upvalues: refreshArrows (ref), syncPunchVisibility (ref)
        refreshArrows();
        syncPunchVisibility();
    end);
    u71 = u189;

    local function rescale() -- Line: 568
        -- upvalues: u189 (copy)
        u189.Place();
    end;

    u189.Place();
    task.defer(function() -- Line: 572
        -- upvalues: ScreenGui (copy), u189 (copy)
        if ScreenGui.Parent then
            u189.Place();
        end;
    end);
    local u191 = ClientSettings.Changed:Connect(function(p190) -- Line: 575
        -- upvalues: u189 (copy)
        if p190 == nil or p190 == "tb" then
            u189.Place();
        end;
    end);
    ScreenGui.Destroying:Connect(function() -- Line: 578
        -- upvalues: u191 (copy)
        u191:Disconnect();
    end);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local u192 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
        ScreenGui.Destroying:Connect(function() -- Line: 584
            -- upvalues: u192 (copy)
            u192:Disconnect();
        end);
    end;

    u70 = ScreenGui;
end;

local function releaseTouch(p193: userdata) -- Line: 589
    -- upvalues: u77 (copy), refreshArrows (copy), u79 (copy), u3 (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u76 (copy), u75 (copy), u1 (copy)
    if u77[p193] then
        u77[p193] = nil;
        refreshArrows();
    end;

    if u79[p193] then
        u79[p193] = nil;
        u3[p193] = nil;
        refreshArrows();

        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            local v194 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v194);

            if not u11 then
                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v195 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v195 and 1 or 0;
                end;

                local v196 = next(u4) ~= nil;
                local v197;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v197 = false;
                    else
                        v197 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v197 = true;
                end;

                TopianInput:FireServer(script_Parent, v194, false, v196, v197, false);
            end;
        end;
    end;

    if u76[p193] then
        u76[p193] = nil;
        u4[p193] = nil;
        refreshArrows();

        if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
            local v198 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v198);

            if not u11 then
                local Attribute = script_Parent:GetAttribute("TopianMotion");
                local v199 = script_Parent:GetAttribute("HasDoubleJump") == true;

                if Attribute == "Idle" or Attribute == "Walk" then
                    u7 = v199 and 1 or 0;
                end;

                local v200 = next(u4) ~= nil;
                local v201;

                if next(u2) == nil then
                    if next(u3) == nil then
                        v201 = false;
                    else
                        v201 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                    end;
                else
                    v201 = true;
                end;

                TopianInput:FireServer(script_Parent, v198, false, v200, v201, false);
            end;
        end;
    end;

    if not u75[p193] then
        return;
    end;

    u75[p193] = nil;
    u1[p193] = nil;
    refreshArrows();

    if u5 and LocalPlayer.Character == script_Parent then
        if not HumanoidRootPart.Parent then
            return;
        end;

        local v202 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v202);

        if u11 then
            return;
        end;

        local Attribute = script_Parent:GetAttribute("TopianMotion");
        local v203 = script_Parent:GetAttribute("HasDoubleJump") == true;

        if Attribute == "Idle" or Attribute == "Walk" then
            u7 = v203 and 1 or 0;
        end;

        local v204 = next(u4) ~= nil;
        local v205;

        if next(u2) == nil then
            if next(u3) == nil then
                v205 = false;
            else
                v205 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
            end;
        else
            v205 = true;
        end;

        TopianInput:FireServer(script_Parent, v202, false, v204, v205, false);
    end;
end;

local u212 = UserInputService.InputChanged:Connect(function(p206) -- Line: 613
    -- upvalues: u75 (copy), arrowAt (copy), u1 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u2 (copy), u3 (copy)
    if not u75[p206] then
        return;
    end;

    local v207 = arrowAt(p206.Position);

    if u1[p206] == v207 then
        return;
    end;

    u1[p206] = v207;
    refreshArrows();

    if u5 and LocalPlayer.Character == script_Parent then
        if not HumanoidRootPart.Parent then
            return;
        end;

        local v208 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v208);

        if u11 then
            return;
        end;

        local Attribute = script_Parent:GetAttribute("TopianMotion");
        local v209 = script_Parent:GetAttribute("HasDoubleJump") == true;

        if Attribute == "Idle" or Attribute == "Walk" then
            u7 = v209 and 1 or 0;
        end;

        local v210 = next(u4) ~= nil;
        local v211;

        if next(u2) == nil then
            if next(u3) == nil then
                v211 = false;
            else
                v211 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
            end;
        else
            v211 = true;
        end;

        TopianInput:FireServer(script_Parent, v208, false, v210, v211, false);
    end;
end);
local u213 = UserInputService.InputEnded:Connect(releaseTouch);
buildTouchControls();

local function ended(p214: userdata) -- Line: 628
    local UserInputState = p214.UserInputState;

    return UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel;
end;

local u215 = {
    u77,
    u75,
    u76,
    u79,
    u1,
    u4,
    u2,
    u3
};
local u221 = RunService.Heartbeat:Connect(function() -- Line: 633, Name: sweepEnded
    -- upvalues: u215 (copy), releaseTouch (copy), u1 (copy), u4 (copy), u2 (copy), u3 (copy), u77 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    local v216 = nil;

    for _, v in ipairs(u215) do
        for i in pairs(v) do
            local UserInputState = i.UserInputState;

            if UserInputState == Enum.UserInputState.End and true or UserInputState == Enum.UserInputState.Cancel then
                v216 = v216 or {};
                table.insert(v216, i);
            end;
        end;
    end;

    if not v216 then
        return;
    end;

    for _, v in ipairs(v216) do
        releaseTouch(v);
        u1[v] = nil;
        u4[v] = nil;
        u2[v] = nil;
        u3[v] = nil;
        u77[v] = nil;
    end;

    refreshArrows();

    if u5 and LocalPlayer.Character == script_Parent then
        if not HumanoidRootPart.Parent then
            return;
        end;

        local v217 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v217);

        if u11 then
            return;
        end;

        local Attribute = script_Parent:GetAttribute("TopianMotion");
        local v218 = script_Parent:GetAttribute("HasDoubleJump") == true;

        if Attribute == "Idle" or Attribute == "Walk" then
            u7 = v218 and 1 or 0;
        end;

        local v219 = next(u4) ~= nil;
        local v220;

        if next(u2) == nil then
            if next(u3) == nil then
                v220 = false;
            else
                v220 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
            end;
        else
            v220 = true;
        end;

        TopianInput:FireServer(script_Parent, v217, false, v219, v220, false);
    end;
end);

local function clear() -- Line: 654
    -- upvalues: u1 (copy), u75 (copy), u76 (copy), u77 (copy), u2 (copy), u3 (copy), u79 (copy), u4 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    table.clear(u1);
    table.clear(u75);
    table.clear(u76);
    table.clear(u77);
    table.clear(u2);
    table.clear(u3);
    table.clear(u79);
    table.clear(u4);
    refreshArrows();

    if u5 and LocalPlayer.Character == script_Parent then
        if not HumanoidRootPart.Parent then
            return;
        end;

        local v222 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v222);

        if u11 then
            return;
        end;

        local Attribute = script_Parent:GetAttribute("TopianMotion");
        local v223 = script_Parent:GetAttribute("HasDoubleJump") == true;

        if Attribute == "Idle" or Attribute == "Walk" then
            u7 = v223 and 1 or 0;
        end;

        local v224 = next(u4) ~= nil;
        local v225;

        if next(u2) == nil then
            if next(u3) == nil then
                v225 = false;
            else
                v225 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
            end;
        else
            v225 = true;
        end;

        TopianInput:FireServer(script_Parent, v222, false, v224, v225, false);
    end;
end;

task.spawn(function() -- Line: 668, Name: watchInventory
    -- upvalues: u70 (ref), LocalPlayer (copy), u81 (ref), PlayerGui (copy), u75 (copy), u1 (copy), u76 (copy), u4 (copy), u79 (copy), u3 (copy), u77 (copy), refreshArrows (copy), u5 (ref), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u2 (copy), u71 (ref), syncPunchVisibility (copy)
    local u226 = u70;

    if not u226 then
        return;
    end;

    local FireflyTopia_HUD = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("FireflyTopia_HUD", 30);

    if not (FireflyTopia_HUD and u226.Parent) then
        return;
    end;

    u81 = FireflyTopia_HUD;

    local function sync() -- Line: 674
        -- upvalues: FireflyTopia_HUD (copy), PlayerGui (ref), u226 (copy), u75 (ref), u1 (ref), u76 (ref), u4 (ref), u79 (ref), u3 (ref), u77 (ref), refreshArrows (ref), u5 (ref), LocalPlayer (ref), script_Parent (ref), HumanoidRootPart (ref), heldAxis (ref), u11 (ref), u7 (ref), TopianInput (ref), u2 (ref), u71 (ref), syncPunchVisibility (ref)
        local v227 = (FireflyTopia_HUD:GetAttribute("InventoryOpen") == true or (PlayerGui:GetAttribute("DialogOpen") == true or (PlayerGui:GetAttribute("WorldMenuOpen") == true or PlayerGui:GetAttribute("PhoneChatOpen") == true))) and true or PlayerGui:GetAttribute("FishingReel") == true;

        if v227 and u226.Enabled then
            for i in pairs(u75) do
                u1[i] = nil;
            end;

            for i in pairs(u76) do
                u4[i] = nil;
            end;

            for i in pairs(u79) do
                u3[i] = nil;
            end;

            table.clear(u79);
            table.clear(u75);
            table.clear(u76);
            table.clear(u77);
            refreshArrows();

            if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
                local v228 = heldAxis();
                script_Parent:SetAttribute("TopianLocalAxis", v228);

                if not u11 then
                    local Attribute = script_Parent:GetAttribute("TopianMotion");
                    local v229 = script_Parent:GetAttribute("HasDoubleJump") == true;

                    if Attribute == "Idle" or Attribute == "Walk" then
                        u7 = v229 and 1 or 0;
                    end;

                    local v230 = next(u4) ~= nil;
                    local v231;

                    if next(u2) == nil then
                        if next(u3) == nil then
                            v231 = false;
                        else
                            v231 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                        end;
                    else
                        v231 = true;
                    end;

                    TopianInput:FireServer(script_Parent, v228, false, v230, v231, false);
                end;
            end;
        end;

        local v232;

        if u71 == nil then
            v232 = false;
        else
            v232 = u71.Editing();
        end;

        u226.Enabled = v232 or (PlayerGui:GetAttribute("ArrangingHud") == true and true or not v227);
        syncPunchVisibility();
    end;

    local u233 = FireflyTopia_HUD:GetAttributeChangedSignal("InventoryOpen"):Connect(sync);
    local u234 = FireflyTopia_HUD:GetAttributeChangedSignal("DungeonTouchCombat"):Connect(syncPunchVisibility);
    local u235 = PlayerGui:GetAttributeChangedSignal("DialogOpen"):Connect(sync);
    local u236 = PlayerGui:GetAttributeChangedSignal("EditTouchLayout"):Connect(sync);
    local u237 = PlayerGui:GetAttributeChangedSignal("ArrangingHud"):Connect(sync);
    local u238 = PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(sync);
    local u239 = PlayerGui:GetAttributeChangedSignal("PhoneChatOpen"):Connect(sync);
    local u240 = PlayerGui:GetAttributeChangedSignal("FishingReel"):Connect(sync);
    u226.Destroying:Connect(function() -- Line: 702
        -- upvalues: u238 (copy), u239 (copy), u240 (copy), u233 (copy), u234 (copy), u235 (copy), u236 (copy), u237 (copy)
        u238:Disconnect();
        u239:Disconnect();
        u240:Disconnect();
        u233:Disconnect();
        u234:Disconnect();
        u235:Disconnect();
        u236:Disconnect();
        u237:Disconnect();
    end);
    sync();
end);
local u241 = UserInputService.WindowFocusReleased:Connect(clear);
local u242 = UserInputService.TextBoxFocused:Connect(clear);
local u247 = PlayerGui:GetAttributeChangedSignal("DialogOpen"):Connect(function() -- Line: 718
    -- upvalues: PlayerGui (copy), u1 (copy), u75 (copy), u76 (copy), u77 (copy), u2 (copy), u3 (copy), u79 (copy), u4 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    if PlayerGui:GetAttribute("DialogOpen") then
        table.clear(u1);
        table.clear(u75);
        table.clear(u76);
        table.clear(u77);
        table.clear(u2);
        table.clear(u3);
        table.clear(u79);
        table.clear(u4);
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v243 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v243);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v244 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v244 and 1 or 0;
            end;

            local v245 = next(u4) ~= nil;
            local v246;

            if next(u2) == nil then
                if next(u3) == nil then
                    v246 = false;
                else
                    v246 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v246 = true;
            end;

            TopianInput:FireServer(script_Parent, v243, false, v245, v246, false);
        end;
    end;
end);
local u252 = PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(function() -- Line: 721
    -- upvalues: PlayerGui (copy), u1 (copy), u75 (copy), u76 (copy), u77 (copy), u2 (copy), u3 (copy), u79 (copy), u4 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    if PlayerGui:GetAttribute("WorldMenuOpen") then
        table.clear(u1);
        table.clear(u75);
        table.clear(u76);
        table.clear(u77);
        table.clear(u2);
        table.clear(u3);
        table.clear(u79);
        table.clear(u4);
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v248 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v248);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v249 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v249 and 1 or 0;
            end;

            local v250 = next(u4) ~= nil;
            local v251;

            if next(u2) == nil then
                if next(u3) == nil then
                    v251 = false;
                else
                    v251 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v251 = true;
            end;

            TopianInput:FireServer(script_Parent, v248, false, v250, v251, false);
        end;
    end;
end);
local u257 = PlayerGui:GetAttributeChangedSignal("FishingReel"):Connect(function() -- Line: 724
    -- upvalues: PlayerGui (copy), u1 (copy), u75 (copy), u76 (copy), u77 (copy), u2 (copy), u3 (copy), u79 (copy), u4 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    if PlayerGui:GetAttribute("FishingReel") then
        table.clear(u1);
        table.clear(u75);
        table.clear(u76);
        table.clear(u77);
        table.clear(u2);
        table.clear(u3);
        table.clear(u79);
        table.clear(u4);
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v253 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v253);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v254 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v254 and 1 or 0;
            end;

            local v255 = next(u4) ~= nil;
            local v256;

            if next(u2) == nil then
                if next(u3) == nil then
                    v256 = false;
                else
                    v256 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v256 = true;
            end;

            TopianInput:FireServer(script_Parent, v253, false, v255, v256, false);
        end;
    end;
end);
local u262 = PlayerGui:GetAttributeChangedSignal("PhoneChatOpen"):Connect(function() -- Line: 727
    -- upvalues: PlayerGui (copy), u1 (copy), u75 (copy), u76 (copy), u77 (copy), u2 (copy), u3 (copy), u79 (copy), u4 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy)
    if PlayerGui:GetAttribute("PhoneChatOpen") then
        table.clear(u1);
        table.clear(u75);
        table.clear(u76);
        table.clear(u77);
        table.clear(u2);
        table.clear(u3);
        table.clear(u79);
        table.clear(u4);
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v258 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v258);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v259 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v259 and 1 or 0;
            end;

            local v260 = next(u4) ~= nil;
            local v261;

            if next(u2) == nil then
                if next(u3) == nil then
                    v261 = false;
                else
                    v261 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v261 = true;
            end;

            TopianInput:FireServer(script_Parent, v258, false, v260, v261, false);
        end;
    end;
end);
local u267 = PlayerGui:GetAttributeChangedSignal("DungeonCombatActive"):Connect(function() -- Line: 730
    -- upvalues: PlayerGui (copy), u2 (copy), u77 (copy), refreshArrows (copy), u5 (ref), LocalPlayer (copy), script_Parent (copy), HumanoidRootPart (copy), heldAxis (copy), u11 (copy), u7 (ref), TopianInput (copy), u4 (copy), u3 (copy)
    if PlayerGui:GetAttribute("DungeonCombatActive") == true and (next(u2) ~= nil or next(u77) ~= nil) then
        table.clear(u2);
        table.clear(u77);
        refreshArrows();

        if u5 and LocalPlayer.Character == script_Parent then
            if not HumanoidRootPart.Parent then
                return;
            end;

            local v263 = heldAxis();
            script_Parent:SetAttribute("TopianLocalAxis", v263);

            if u11 then
                return;
            end;

            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v264 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                u7 = v264 and 1 or 0;
            end;

            local v265 = next(u4) ~= nil;
            local v266;

            if next(u2) == nil then
                if next(u3) == nil then
                    v266 = false;
                else
                    v266 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v266 = true;
            end;

            TopianInput:FireServer(script_Parent, v263, false, v265, v266, false);
        end;
    end;
end);
local u268 = nil;
u268 = LocalPlayer.CharacterRemoving:Connect(function(p269) -- Line: 741
    -- upvalues: script_Parent (copy), u5 (ref), u268 (ref), u241 (copy), u242 (copy), u247 (copy), u252 (copy), u257 (copy), u262 (copy), u267 (copy), u212 (copy), u213 (copy), u221 (copy), u120 (copy), u11 (copy), RunService (copy), u15 (copy), PlayerGui (copy), u70 (ref), u97 (copy), ContextActionService (copy)
    if p269 ~= script_Parent then
        return;
    end;

    u5 = false;
    u268:Disconnect();
    u241:Disconnect();
    u242:Disconnect();
    u247:Disconnect();
    u252:Disconnect();
    u257:Disconnect();
    u262:Disconnect();
    u267:Disconnect();
    u212:Disconnect();
    u213:Disconnect();
    u221:Disconnect();
    u120:Disconnect();

    if u11 then
        RunService:UnbindFromRenderStep(u15);
        u11.Destroy();
    end;

    PlayerGui:SetAttribute("PunchHeld", nil);

    if u70 then
        u70:Destroy();
    end;

    for _, v in ipairs(u97) do
        ContextActionService:UnbindAction(v.name);
    end;
end);

while u5 and script_Parent.Parent do
    if u5 and (LocalPlayer.Character == script_Parent and HumanoidRootPart.Parent) then
        local v270 = heldAxis();
        script_Parent:SetAttribute("TopianLocalAxis", v270);

        if not u11 then
            local Attribute = script_Parent:GetAttribute("TopianMotion");
            local v271 = script_Parent:GetAttribute("HasDoubleJump") == true;

            if Attribute == "Idle" or Attribute == "Walk" then
                if v271 then
                    u7 = 1;
                else
                    u7 = 0;
                end;
            end;

            local v272 = next(u4) ~= nil;
            local v273;

            if next(u2) == nil then
                if next(u3) == nil then
                    v273 = false;
                else
                    v273 = LocalPlayer:GetAttribute("StaffGhost") == true and true or (script_Parent:GetAttribute("TopianLocalFlight") == true and true or script_Parent:GetAttribute("TopianFlying") == true or LocalPlayer:GetAttribute("WinterEnabled") == true);
                end;
            else
                v273 = true;
            end;

            TopianInput:FireServer(script_Parent, v270, false, v272, v273, false);
        end;
    end;

    task.wait(0.2);
end;