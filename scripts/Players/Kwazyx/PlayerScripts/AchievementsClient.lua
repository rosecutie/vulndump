-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local AchievementsPanel = require(ReplicatedStorage.Shared.AchievementsPanel);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local AchievementPanel = Events:WaitForChild("AchievementPanel");
local AchievementAction = Events:WaitForChild("AchievementAction");
AchievementsPanel.Init(PlayerGui, function(p1: string, p2: string?) -- Line: 13
    -- upvalues: AchievementAction (copy)
    AchievementAction:FireServer(p1, p2);
end);
AchievementPanel.OnClientEvent:Connect(function(p3, p4, p5) -- Line: 17
    -- upvalues: AchievementsPanel (copy)
    if p3 == "Open" then
        AchievementsPanel.Open();

        return;
    end;

    if p3 == "Unlocked" then
        AchievementsPanel.Toast(p4);

        return;
    end;

    if p3 == "Claimed" then
        AchievementsPanel.Claimed(p4, p5);

        return;
    end;

    if p3 == "Denied" then
        AchievementsPanel.Denied(p4, p5);
    end;
end);