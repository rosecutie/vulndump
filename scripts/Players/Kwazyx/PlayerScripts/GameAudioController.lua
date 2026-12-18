-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameAudio = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameAudio"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local GameAudio2 = ReplicatedStorage:WaitForChild("Events"):WaitForChild("GameAudio");

local function updateMusic() -- Line: 10
    -- upvalues: PlayerGui (copy), GameAudio (copy), LocalPlayer (copy)
    local v1 = PlayerGui:GetAttribute("TitleMenuActive") == true and true or PlayerGui:GetAttribute("WorldSelectorActive") == true;
    local v2 = not v1 and PlayerGui:GetAttribute("TitleIntroMusic") == true;
    local SetMenuMusic = GameAudio.SetMenuMusic;
    local v3;

    if v1 or v2 then
        v3 = LocalPlayer:GetAttribute("MenuMusicEnabled") ~= false;
    else
        v3 = v2;
    end;

    SetMenuMusic(v3, v2);
end;

PlayerGui:GetAttributeChangedSignal("WorldSelectorActive"):Connect(updateMusic);
PlayerGui:GetAttributeChangedSignal("TitleMenuActive"):Connect(updateMusic);
PlayerGui:GetAttributeChangedSignal("TitleIntroMusic"):Connect(updateMusic);
LocalPlayer:GetAttributeChangedSignal("MenuMusicEnabled"):Connect(updateMusic);
require(ReplicatedStorage.Shared.WinterSeason).Changed(updateMusic);
updateMusic();

local function inBattle() -- Line: 26
    -- upvalues: PlayerGui (copy), LocalPlayer (copy)
    return PlayerGui:GetAttribute("PetBattleCamera") == true and true or LocalPlayer:GetAttribute("PetBattleActive") == true;
end;

local function inLobbyOrTitle() -- Line: 31
    -- upvalues: PlayerGui (copy)
    return (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("WorldSelectorActive") == true or PlayerGui:GetAttribute("TitleMenuActive") == true)) and true or PlayerGui:GetAttribute("TitleIntroMusic") == true;
end;

GameAudio2.OnClientEvent:Connect(function(p4: string, p5: string, p6: vector?) -- Line: 38
    -- upvalues: PlayerGui (copy), LocalPlayer (copy), GameAudio (copy)
    if PlayerGui:GetAttribute("PetBattleCamera") == true and true or LocalPlayer:GetAttribute("PetBattleActive") == true then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    local v7;

    if typeof(Character) == "string" then
        v7 = Character ~= "";
    else
        v7 = false;
    end;

    if p4 == "" then
        if p5 == "door_shut" or p5 == "WorldLeave" then
            if PlayerGui:GetAttribute("TitleMenuActive") == true or PlayerGui:GetAttribute("TitleIntroMusic") == true then
                return;
            end;
        elseif not (v7 and (PlayerGui:GetAttribute("WorldMenuOpen") ~= true and (PlayerGui:GetAttribute("WorldSelectorActive") ~= true and PlayerGui:GetAttribute("TitleMenuActive") ~= true) and PlayerGui:GetAttribute("TitleIntroMusic") ~= true)) then
            return;
        end;
    elseif not v7 or Character ~= p4 or (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("WorldSelectorActive") == true or PlayerGui:GetAttribute("TitleMenuActive") == true) or PlayerGui:GetAttribute("TitleIntroMusic") == true) then
        return;
    end;

    GameAudio.Play(p5, p6);
end);
task.spawn(GameAudio.Preload);