-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Shared = game:GetService("ReplicatedStorage"):WaitForChild("Shared");
local ClientSettings = require(Shared:WaitForChild("ClientSettings"));
local GameConsole = require(Shared:WaitForChild("GameConsole"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

while LocalPlayer:GetAttribute("InventoryReady") ~= true do
    LocalPlayer:GetAttributeChangedSignal("InventoryReady"):Wait();
end;

if ClientSettings.Get("ct") == true then
    return;
end;

while true do
    while PlayerGui:GetAttribute("WorldMenuOpen") ~= true do
        task.wait(4);

        if PlayerGui:GetAttribute("WorldMenuOpen") ~= true then
            if ClientSettings.Get("ct") == true then
                return;
            end;

            local v1 = GameConsole.WaitForMount();
            v1.Write("`5Chat tip:`` some players can\'t see each other\'s messages. Roblox decides who can chat with whom from each account\'s `wage group``, `wage check`` and `wchat settings``, and the game can\'t change that.");
            v1.Reveal();
            ClientSettings.Set("ct", true);

            return;
        end;
    end;

    PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Wait();
end;