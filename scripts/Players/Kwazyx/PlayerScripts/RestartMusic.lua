-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local AssetAudio = require(Shared:WaitForChild("AssetAudio"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local v1 = AssetAudio.Get("audio/ogg/suspended");

if not v1 then
    return;
end;

local Sound = Instance.new("Sound");
Sound.Name = "RestartCountdownMusic";
Sound.SoundId = v1;
Sound.Looped = true;
Sound.Volume = 0;
Sound:SetAttribute("RestartMusic", true);
Sound.Parent = SoundService;
task.spawn(function() -- Line: 38
    -- upvalues: ContentProvider (copy), Sound (copy)
    pcall(function() -- Line: 39
        -- upvalues: ContentProvider (ref), Sound (ref)
        ContentProvider:PreloadAsync({ Sound });
    end);
end);
local u2 = false;
local u3 = nil;
local u4 = nil;

local function fadeTo(p5: number, u6: function?) -- Line: 46
    -- upvalues: u3 (ref), TweenService (copy), Sound (copy)
    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    local v7 = TweenService:Create(Sound, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Volume = p5
    });
    u3 = v7;

    if u6 then
        v7.Completed:Once(function(p8) -- Line: 58
            -- upvalues: u6 (copy)
            if p8 == Enum.PlaybackState.Completed then
                u6();
            end;
        end);
    end;

    v7:Play();
end;

local function syncPosition(p9: number) -- Line: 65
    -- upvalues: Sound (copy)
    local v10 = 60 - (p9 - workspace:GetServerTimeNow());
    local math_max_ret = math.max(0, v10);

    if Sound.TimeLength > 0 then
        local v11 = math_max_ret % Sound.TimeLength;

        if math.abs(Sound.TimePosition - v11) > 1.5 then
            Sound.TimePosition = v11;
        end;
    end;
end;

local function stopMusic() -- Line: 76
    -- upvalues: u4 (ref), u2 (ref), PlayerGui (copy), fadeTo (copy), Sound (copy)
    if u4 then
        u4:Disconnect();
        u4 = nil;
    end;

    if not u2 then
        return;
    end;

    u2 = false;
    PlayerGui:SetAttribute("RestartMusic", nil);
    fadeTo(0, function() -- Line: 84
        -- upvalues: u2 (ref), Sound (ref)
        if not u2 then
            Sound:Stop();
        end;
    end);
end;

local function startMusic(u12: number) -- Line: 89
    -- upvalues: u4 (ref), u2 (ref), PlayerGui (copy), Sound (copy), fadeTo (copy)
    if u4 then
        u4:Disconnect();
        u4 = nil;
    end;

    u2 = true;
    PlayerGui:SetAttribute("RestartMusic", true);

    local function begin() -- Line: 96
        -- upvalues: u2 (ref), u12 (copy), Sound (ref), fadeTo (ref)
        if not u2 then
            return;
        end;

        local v13 = 60 - (u12 - workspace:GetServerTimeNow());
        local math_max_ret = math.max(0, v13);

        if Sound.TimeLength > 0 then
            local v14 = math_max_ret % Sound.TimeLength;

            if math.abs(Sound.TimePosition - v14) > 1.5 then
                Sound.TimePosition = v14;
            end;
        end;

        if not Sound.IsPlaying then
            Sound:Play();
        end;

        fadeTo(0.65);
    end;

    if not Sound.IsLoaded or Sound.TimeLength <= 0 then
        if not Sound.IsPlaying then
            Sound:Play();
        end;

        fadeTo(0.65);
        u4 = Sound.Loaded:Once(function() -- Line: 108
            -- upvalues: u2 (ref), u12 (copy), Sound (ref)
            if u2 then
                local v15 = 60 - (u12 - workspace:GetServerTimeNow());
                local math_max_ret = math.max(0, v15);

                if Sound.TimeLength > 0 then
                    local v16 = math_max_ret % Sound.TimeLength;

                    if math.abs(Sound.TimePosition - v16) > 1.5 then
                        Sound.TimePosition = v16;
                    end;
                end;
            end;
        end);

        return;
    end;

    if not u2 then
        return;
    end;

    local v17 = 60 - (u12 - workspace:GetServerTimeNow());
    local math_max_ret = math.max(0, v17);

    if Sound.TimeLength > 0 then
        local v18 = math_max_ret % Sound.TimeLength;

        if math.abs(Sound.TimePosition - v18) > 1.5 then
            Sound.TimePosition = v18;
        end;
    end;

    if not Sound.IsPlaying then
        Sound:Play();
    end;

    fadeTo(0.65);
end;

local function update() -- Line: 114
    -- upvalues: ReplicatedStorage (copy), stopMusic (copy), startMusic (copy)
    local Attribute = ReplicatedStorage:GetAttribute("RestartMusicEndsAt");

    if typeof(Attribute) ~= "number" then
        stopMusic();

        return;
    end;

    local v19 = Attribute - workspace:GetServerTimeNow();

    if v19 <= 65 and v19 > -15 then
        startMusic(Attribute);

        return;
    end;

    stopMusic();
end;

ReplicatedStorage:GetAttributeChangedSignal("RestartMusicEndsAt"):Connect(update);
update();