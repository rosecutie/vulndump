-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FireflyMailPanel = require((Shared:WaitForChild("FireflyMailPanel")));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local FireflyMailEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("FireflyMailEvent", 60);

if not (FireflyMailEvent and FireflyMailEvent:IsA("RemoteEvent")) then
    return;
end;

FireflyMailEvent.OnClientEvent:Connect(function(p1, p2) -- Line: 19
    -- upvalues: FireflyMailPanel (copy), PlayerGui (copy)
    local v3 = nil;
    local v4 = nil;

    if typeof(p1) == "table" then
        if typeof(p1.kind) == "string" then
            v3 = p1.kind;
        end;
    elseif typeof(p1) == "string" then
        if typeof(p2) == "table" then
            v3 = p1;
            p1 = p2;
        else
            v3 = p1;
            p1 = v4;
        end;
    else
        p1 = v4;
    end;

    if v3 ~= "Open" then
        if v3 == "Toast" then
            FireflyMailPanel.Toast(PlayerGui, p1 or {});

            return;
        end;

        if v3 == "Refresh" then
            FireflyMailPanel.Refresh();
        end;

        return;
    end;

    local v5 = nil;

    if typeof(p2) == "string" then
        v5 = p2;
    elseif p1 and typeof(p1.mailId) == "string" then
        v5 = p1.mailId;
    elseif p1 and typeof(p1.id) == "string" then
        v5 = p1.id;
    end;

    FireflyMailPanel.Open(PlayerGui, v5);
end);