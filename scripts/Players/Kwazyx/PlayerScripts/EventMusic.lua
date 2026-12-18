-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetAudio = require(Shared:WaitForChild("AssetAudio"));
local WorldNames = require(Shared:WaitForChild("WorldNames"));
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    CARNIVAL = {
        event = "carnival",
        song = "audio/mp3/funtime"
    },
    GROWCH = {
        event = "winterfest",
        song = "audio/mp3/tsirhc"
    },
    GROWGANOTH = {
        event = "halloween",
        song = "audio/mp3/ykoops"
    },
    GLOOMMANOR = {
        song = "audio/mp3/gloommanor"
    }
};
local u2 = nil;
local u3 = nil;

local function running(p4: string) -- Line: 33
    -- upvalues: ReplicatedStorage (copy)
    local Attribute = ReplicatedStorage:GetAttribute("SeasonalEvents");

    if typeof(Attribute) == "string" then
        return table.find(string.split(Attribute, ","), p4) ~= nil;
    end;

    return false;
end;

local function wanted() -- Line: 39
    -- upvalues: WorldNames (copy), LocalPlayer (copy), u1 (copy), ReplicatedStorage (copy)
    local v5 = WorldNames.Current(LocalPlayer);

    if WorldNames.IsGloomAttic(v5) then
        v5 = "GLOOMMANOR";
    elseif v5 then
        v5 = WorldNames.Base(v5);
    end;

    local v6;

    if v5 then
        v6 = u1[v5];
    else
        v6 = nil;
    end;

    if not v6 then
        return nil;
    end;

    if v6.event then
        local event = v6.event;
        local Attribute = ReplicatedStorage:GetAttribute("SeasonalEvents");
        local v7;

        if typeof(Attribute) == "string" then
            v7 = table.find(string.split(Attribute, ","), event) ~= nil;
        else
            v7 = false;
        end;

        if not v7 then
            return nil;
        end;
    end;

    return v6.song;
end;

local function update() -- Line: 47
    -- upvalues: wanted (copy), u3 (ref), u2 (ref), AssetAudio (copy), SoundService (copy)
    local v8 = wanted();

    if v8 == u3 then
        return;
    end;

    u3 = v8;

    if u2 then
        u2:Destroy();
        u2 = nil;
    end;

    local v9;

    if v8 then
        v9 = AssetAudio.Get(v8);
    else
        v9 = nil;
    end;

    if not v9 then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "EventMusic";
    Sound.SoundId = v9;
    Sound.Looped = true;
    Sound.Volume = 0.5;
    Sound:SetAttribute("Music", true);
    Sound.Parent = SoundService;
    Sound:Play();
    u2 = Sound;
end;

while true do
    local Character = LocalPlayer.Character;

    if Character and Character.Parent then
        update();
    end;

    task.wait(0.5);
end;