-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local BannerPanel = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("BannerPanel"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local Events = ReplicatedStorage:WaitForChild("Events");
local BannerEvent = Events:WaitForChild("BannerEvent");
local BannerAction = Events:WaitForChild("BannerAction");
BannerPanel.Init(PlayerGui, function(p1: string, p2: any, p3: any, p4: any) -- Line: 14
    -- upvalues: BannerAction (copy)
    BannerAction:FireServer(p1, p2, p3, p4);
end);
BannerEvent.OnClientEvent:Connect(function(p5, p6, p7, p8, p9) -- Line: 18
    -- upvalues: BannerPanel (copy)
    if p5 == "Open" then
        BannerPanel.Open(p6);

        return;
    end;

    if p5 == "Sync" and typeof(p6) == "table" then
        BannerPanel.Sync(p6);

        return;
    end;

    if p5 == "Pulled" and (p6 == "limited" or (p6 == "standard" or (p6 == "character" or (p6 == "pet" or (p6 == "standardpet" or p6 == "charm"))))) and typeof(p7) == "table" then
        BannerPanel.ShowPulled(p6, p7, typeof(p8) ~= "number" and 0 or p8, typeof(p9) ~= "number" and 0 or p9);

        return;
    end;

    if p5 == "Notice" and (typeof(p6) == "string" and typeof(p7) == "string") then
        BannerPanel.Notice(p6, p7);
    end;
end);