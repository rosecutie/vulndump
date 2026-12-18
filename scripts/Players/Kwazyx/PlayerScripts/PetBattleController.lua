-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local PetBattlePanel = require(Shared:WaitForChild("PetBattlePanel"));
local PetManagementPanel = require(Shared:WaitForChild("PetManagementPanel"));
local PetCageCard = require(Shared:WaitForChild("PetCageCard"));
local u1 = nil;

local function send(p2: string, p3: any, p4: any) -- Line: 17
    -- upvalues: u1 (ref)
    if u1 then
        u1:FireServer(p2, p3, p4);
    end;
end;

local u5 = PetBattlePanel.mount(PlayerGui, LocalPlayer, send);
PetManagementPanel.Bind(send);
PetCageCard.Bind(send);
local PetBattle = ReplicatedStorage:WaitForChild("Events"):WaitForChild("PetBattle", 120);

if PetBattle and PetBattle:IsA("RemoteEvent") then
    u1 = PetBattle;
    PetBattle.OnClientEvent:Connect(function(p6, p7) -- Line: 31
        -- upvalues: PetManagementPanel (copy), PetCageCard (copy), u5 (copy)
        if p6 == "State" then
            PetManagementPanel.Close();
            PetCageCard.Close();
            u5.State(p7);

            return;
        end;

        if p6 == "Result" then
            u5.Result(p7);

            return;
        end;

        if p6 == "Closed" then
            u5.Close();

            return;
        end;

        if p6 == "CageCard" then
            if typeof(p7) == "table" then
                PetCageCard.Show(p7);
            end;
        else
            if p6 == "CageClosed" then
                PetCageCard.Close(true);

                return;
            end;

            if p6 == "MenuOpen" then
                if typeof(p7) == "table" then
                    PetManagementPanel.Open(p7);
                end;
            elseif p6 == "MenuState" then
                if typeof(p7) == "table" then
                    PetManagementPanel.Update(p7);
                end;
            elseif p6 == "MenuToast" then
                if typeof(p7) == "table" and typeof(p7.message) == "string" then
                    PetManagementPanel.Toast(p7.message, p7.ok == true);
                end;
            elseif p6 == "Error" then
                local v8 = (typeof(p7) ~= "table" or typeof(p7.message) ~= "string") and "Pet Battle error." or p7.message;
                u5.Error(v8);
            end;
        end;
    end);
    PetBattle:FireServer("Sync");
end;