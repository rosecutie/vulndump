-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local SurgeryPanel = require(Shared:WaitForChild("SurgeryPanel"));
local LanternPanel = require(Shared:WaitForChild("LanternPanel"));
local u1 = nil;

local function send(p2: string, p3: any, p4: any) -- Line: 18
    -- upvalues: u1 (ref)
    if u1 then
        u1:FireServer(p2, p3, p4);
    end;
end;

local u5 = LanternPanel.Get(PlayerGui, LocalPlayer);
local u6 = SurgeryPanel.mount(PlayerGui, LocalPlayer, send, function() -- Line: 22
    -- upvalues: u5 (copy)
    u5.Open("surgeon");
end);
local Surgery = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Surgery", 120);

if Surgery and Surgery:IsA("RemoteEvent") then
    u1 = Surgery;
    Surgery.OnClientEvent:Connect(function(p7, p8) -- Line: 28
        -- upvalues: u6 (copy)
        if p7 == "State" then
            u6.State(p8);

            return;
        end;

        if p7 == "Result" then
            u6.Result(p8);

            return;
        end;

        if p7 == "Settled" then
            u6.Settled(p8);
        end;
    end);
    Surgery:FireServer("Sync");
end;