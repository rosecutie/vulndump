-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local StartopiaPanel = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("StartopiaPanel"));
local Startopia = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Startopia");
local u5 = StartopiaPanel.mount(PlayerGui, function(p1: string, p2: number, p3: number, p4: number?) -- Line: 12
    -- upvalues: LocalPlayer (copy), Startopia (copy)
    local Character = LocalPlayer.Character;

    if Character and Character:GetAttribute("WorldEpoch") == p2 then
        Startopia:FireServer(p1, p2, p3, p4);
    end;
end);
local u6 = nil;
LocalPlayer.CharacterAdded:Connect(function(p7: userdata?) -- Line: 20, Name: watch
    -- upvalues: u6 (ref), u5 (copy)
    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    u5.Close();

    if p7 then
        u6 = p7:GetAttributeChangedSignal("WorldEpoch"):Connect(u5.Close);
    end;
end);
LocalPlayer.CharacterRemoving:Connect(function() -- Line: 32
    -- upvalues: u6 (ref), u5 (copy)
    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    u5.Close();
end);
local Character = LocalPlayer.Character;

if u6 then
    u6:Disconnect();
    u6 = nil;
end;

u5.Close();

if Character then
    u6 = Character:GetAttributeChangedSignal("WorldEpoch"):Connect(u5.Close);
end;

Startopia.OnClientEvent:Connect(function(p8) -- Line: 34
    -- upvalues: LocalPlayer (copy), u5 (copy)
    local Character2 = LocalPlayer.Character;

    if p8.kind == "close" then
        u5.Close();

        return;
    end;

    if Character2 and Character2:GetAttribute("WorldEpoch") == p8.epoch then
        u5.Show(p8);
    end;
end);