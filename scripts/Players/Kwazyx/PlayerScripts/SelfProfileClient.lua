-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SelfProfilePanel = require(ReplicatedStorage.Shared.SelfProfilePanel);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local SelfProfile = ReplicatedStorage:WaitForChild("Events"):WaitForChild("SelfProfile");
SelfProfilePanel.Init(PlayerGui, function(p1: string, p2: any, p3: any) -- Line: 12
    -- upvalues: SelfProfile (copy)
    SelfProfile:FireServer(p1, p2, p3);
end);
SelfProfile.OnClientEvent:Connect(function(p4, p5) -- Line: 16
    -- upvalues: SelfProfilePanel (copy)
    if typeof(p5) ~= "table" then
        return;
    end;

    if p4 == "Open" then
        SelfProfilePanel.Open(p5);

        return;
    end;

    if p4 == "Update" then
        SelfProfilePanel.Update(p5);
    end;
end);