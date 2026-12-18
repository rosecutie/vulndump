-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local FishStorePanel = require(Shared:WaitForChild("FishStorePanel"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Fishing = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Fishing");
local u1 = nil;

local function show(p2: string, u3: function?) -- Line: 12
    -- upvalues: PlayerGui (copy), Shared (copy), LocalPlayer (copy), u1 (ref), FishStorePanel (copy), Fishing (copy)
    local Events = PlayerGui:FindFirstChild("Events");

    if Events and (Events:IsA("ScreenGui") and (Events.Enabled and not u3)) then
        require(Shared.EventsPanel).Get(PlayerGui, LocalPlayer).Open(p2 == "Cup" and "fishcup" or (p2 == "Sell" and "fishsell" or "fishstore"));

        return;
    end;

    if u1 then
        u1.Close(false);
    end;

    u1 = FishStorePanel.Connect(PlayerGui, p2, Fishing, function(p4) -- Line: 19
        -- upvalues: u1 (ref), u3 (copy)
        u1 = nil;

        if p4 and u3 then
            u3();
        end;
    end, nil);
end;

FishStorePanel.Requested:Connect(show);
Fishing.OnClientEvent:Connect(function(p5: string, p6: any) -- Line: 26
    -- upvalues: show (copy)
    if p5 == "OpenPort" then
        show(p6, nil);
    end;
end);

local function leave() -- Line: 32
    -- upvalues: u1 (ref), PlayerGui (copy), Shared (copy), LocalPlayer (copy)
    if u1 then
        u1.Close(false);
    end;

    local Events = PlayerGui:FindFirstChild("Events");

    if Events and (Events:IsA("ScreenGui") and Events.Enabled) then
        require(Shared.EventsPanel).Get(PlayerGui, LocalPlayer).CloseFishing();
    end;
end;

local function watch(p7: userdata) -- Line: 40
    -- upvalues: leave (copy)
    local u8 = p7:GetAttributeChangedSignal("WorldEpoch"):Connect(leave);
    p7.Destroying:Once(function() -- Line: 42
        -- upvalues: u8 (copy)
        u8:Disconnect();
    end);
end;

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    local u9 = Character:GetAttributeChangedSignal("WorldEpoch"):Connect(leave);
    Character.Destroying:Once(function() -- Line: 42
        -- upvalues: u9 (copy)
        u9:Disconnect();
    end);
end;

LocalPlayer.CharacterAdded:Connect(watch);
LocalPlayer.CharacterRemoving:Connect(leave);