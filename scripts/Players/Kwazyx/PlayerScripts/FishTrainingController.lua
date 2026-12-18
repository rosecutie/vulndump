-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FishTrainingPanel = require(Shared:WaitForChild("FishTrainingPanel"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local FishTraining = ReplicatedStorage:WaitForChild("Events"):WaitForChild("FishTraining");
local u1 = nil;

local function send(p2: string, p3: table?) -- Line: 18
    -- upvalues: FishTraining (copy)
    FishTraining:FireServer(p2, p3);
end;

local function closeActive() -- Line: 22
    -- upvalues: u1 (ref)
    local v4 = u1;
    u1 = nil;

    if v4 and v4.IsOpen() then
        v4.Close();
    end;
end;

FishTraining.OnClientEvent:Connect(function(p5, p6) -- Line: 30
    -- upvalues: u1 (ref), FishTrainingPanel (copy), PlayerGui (copy), send (copy)
    if p5 ~= "Open" or typeof(p6) ~= "table" then
        if p5 == "State" and typeof(p6) == "table" then
            if u1 and u1.IsOpen() then
                u1.Update(p6);

                return;
            end;
        elseif p5 == "Claimed" and typeof(p6) == "table" then
            if u1 and u1.IsOpen() then
                u1.ShowReveal(p6);

                return;
            end;
        elseif p5 == "Close" then
            local v7 = u1;
            u1 = nil;

            if v7 and v7.IsOpen() then
                v7.Close();
            end;
        end;

        return;
    end;

    local v8 = u1;
    u1 = nil;

    if v8 and v8.IsOpen() then
        v8.Close();
    end;

    local u9 = nil;
    u9 = FishTrainingPanel.Mount(PlayerGui, send, function() -- Line: 34
        -- upvalues: u1 (ref), u9 (ref)
        if u1 == u9 then
            u1 = nil;
        end;
    end);
    u1 = u9;
    u9.Update(p6);
end);