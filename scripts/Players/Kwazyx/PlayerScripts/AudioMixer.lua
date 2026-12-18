-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Shared = ReplicatedStorage:WaitForChild("Shared");
local ClientSettings = require(Shared:WaitForChild("ClientSettings"));
local Keybinds = require(Shared:WaitForChild("Keybinds"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

local function group(p1: string, p2: userdata) -- Line: 22
    local v3 = p2:FindFirstChild(p1);

    if v3 and v3:IsA("SoundGroup") then
        return v3;
    end;

    local SoundGroup = Instance.new("SoundGroup");
    SoundGroup.Name = p1;
    SoundGroup.Parent = p2;

    return SoundGroup;
end;

local FireflyAudio = SoundService:FindFirstChild("FireflyAudio");

if not (FireflyAudio and FireflyAudio:IsA("SoundGroup")) then
    FireflyAudio = Instance.new("SoundGroup");
    FireflyAudio.Name = "FireflyAudio";
    FireflyAudio.Parent = SoundService;
end;

local FireflyMusic = FireflyAudio:FindFirstChild("FireflyMusic");

if not (FireflyMusic and FireflyMusic:IsA("SoundGroup")) then
    FireflyMusic = Instance.new("SoundGroup");
    FireflyMusic.Name = "FireflyMusic";
    FireflyMusic.Parent = FireflyAudio;
end;

local FireflyBattleMusic = FireflyMusic:FindFirstChild("FireflyBattleMusic");

if not (FireflyBattleMusic and FireflyBattleMusic:IsA("SoundGroup")) then
    FireflyBattleMusic = Instance.new("SoundGroup");
    FireflyBattleMusic.Name = "FireflyBattleMusic";
    FireflyBattleMusic.Parent = FireflyMusic;
end;

local FireflyWorldMusic = FireflyMusic:FindFirstChild("FireflyWorldMusic");

if not (FireflyWorldMusic and FireflyWorldMusic:IsA("SoundGroup")) then
    FireflyWorldMusic = Instance.new("SoundGroup");
    FireflyWorldMusic.Name = "FireflyWorldMusic";
    FireflyWorldMusic.Parent = FireflyMusic;
end;

local FireflyRiftMusic = FireflyMusic:FindFirstChild("FireflyRiftMusic");

if not (FireflyRiftMusic and FireflyRiftMusic:IsA("SoundGroup")) then
    FireflyRiftMusic = Instance.new("SoundGroup");
    FireflyRiftMusic.Name = "FireflyRiftMusic";
    FireflyRiftMusic.Parent = FireflyMusic;
end;

local FireflyScreenMusic = FireflyMusic:FindFirstChild("FireflyScreenMusic");

if not (FireflyScreenMusic and FireflyScreenMusic:IsA("SoundGroup")) then
    FireflyScreenMusic = Instance.new("SoundGroup");
    FireflyScreenMusic.Name = "FireflyScreenMusic";
    FireflyScreenMusic.Parent = FireflyMusic;
end;

local FireflyEffects = FireflyAudio:FindFirstChild("FireflyEffects");

if not (FireflyEffects and FireflyEffects:IsA("SoundGroup")) then
    FireflyEffects = Instance.new("SoundGroup");
    FireflyEffects.Name = "FireflyEffects";
    FireflyEffects.Parent = FireflyAudio;
end;

local FireflyBattleEffects = FireflyEffects:FindFirstChild("FireflyBattleEffects");

if not (FireflyBattleEffects and FireflyBattleEffects:IsA("SoundGroup")) then
    FireflyBattleEffects = Instance.new("SoundGroup");
    FireflyBattleEffects.Name = "FireflyBattleEffects";
    FireflyBattleEffects.Parent = FireflyEffects;
end;

FireflyBattleEffects.Volume = 1;
local FireflyWorldEffects = FireflyEffects:FindFirstChild("FireflyWorldEffects");

if not (FireflyWorldEffects and FireflyWorldEffects:IsA("SoundGroup")) then
    FireflyWorldEffects = Instance.new("SoundGroup");
    FireflyWorldEffects.Name = "FireflyWorldEffects";
    FireflyWorldEffects.Parent = FireflyEffects;
end;

local function mixMusic() -- Line: 57
    -- upvalues: PlayerGui (copy), FireflyWorldEffects (copy), TweenService (copy), FireflyWorldMusic (copy), FireflyRiftMusic (copy), FireflyScreenMusic (copy), FireflyBattleMusic (copy)
    local v4 = PlayerGui:GetAttribute("RestartMusic") == true;
    local v5 = PlayerGui:GetAttribute("PetBattleCamera") == true;
    local v6 = v5 or PlayerGui:GetAttribute("PetBattleMusic") == true;
    local v7 = (PlayerGui:GetAttribute("RiftMusic") == true or PlayerGui:GetAttribute("DinerMusic") == true) and true or PlayerGui:GetAttribute("DungeonMusic") == true;
    local v8 = PlayerGui:GetAttribute("ScreenMusic") == true;
    FireflyWorldEffects.Volume = v5 and 0 or 1;
    local TweenInfo_new_ret = TweenInfo.new(0.36, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    TweenService:Create(FireflyWorldMusic, TweenInfo_new_ret, {
        Volume = (v4 or (v6 or (v7 or v8))) and 0 or 1
    }):Play();
    TweenService:Create(FireflyRiftMusic, TweenInfo_new_ret, {
        Volume = (v4 or (v6 or v8)) and 0 or 1
    }):Play();
    TweenService:Create(FireflyScreenMusic, TweenInfo_new_ret, {
        Volume = v4 and 0 or 1
    }):Play();
    TweenService:Create(FireflyBattleMusic, TweenInfo_new_ret, {
        Volume = v4 and 0 or 1
    }):Play();
end;

PlayerGui:GetAttributeChangedSignal("PetBattleCamera"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("PetBattleMusic"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("RestartMusic"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("RiftMusic"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("DinerMusic"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("DungeonMusic"):Connect(mixMusic);
PlayerGui:GetAttributeChangedSignal("ScreenMusic"):Connect(mixMusic);
mixMusic();

local function route(p9: userdata) -- Line: 45
    -- upvalues: FireflyMusic (copy), FireflyBattleMusic (copy), FireflyRiftMusic (copy), FireflyScreenMusic (copy), FireflyWorldMusic (copy), FireflyBattleEffects (copy), FireflyWorldEffects (copy)
    if p9:IsA("Sound") and not p9.SoundGroup then
        local v10;

        if p9:GetAttribute("RestartMusic") == true then
            v10 = FireflyMusic;
        elseif p9:GetAttribute("BattleMusic") == true then
            v10 = FireflyBattleMusic;
        elseif p9:GetAttribute("RiftMusic") == true then
            v10 = FireflyRiftMusic;
        elseif p9:GetAttribute("ScreenMusic") == true then
            v10 = FireflyScreenMusic;
        elseif p9:GetAttribute("Music") == true then
            v10 = FireflyWorldMusic;
        elseif p9:GetAttribute("BattleEffect") == true then
            v10 = FireflyBattleEffects;
        else
            v10 = FireflyWorldEffects;
        end;

        p9.SoundGroup = v10;
    end;
end;

for _, v in ipairs({ SoundService, workspace }) do
    for _, descendant in ipairs(v:GetDescendants()) do
        route(descendant);
    end;

    v.DescendantAdded:Connect(route);
end;

local u11 = true;

local function applyVolumes() -- Line: 94
    -- upvalues: ClientSettings (copy), u11 (ref), FireflyAudio (copy), FireflyMusic (copy), FireflyEffects (copy)
    local v12;

    if ClientSettings.Get("a") == true then
        if ClientSettings.Get("bg") == true then
            v12 = not u11;
        else
            v12 = false;
        end;
    else
        v12 = true;
    end;

    FireflyAudio.Volume = v12 and 0 or 1;
    FireflyMusic.Volume = ClientSettings.Get("m");
    FireflyEffects.Volume = ClientSettings.Get("s");
end;

local u13 = ClientSettings.Get("pt") == true;
local u14 = false;

local function ownerOf(p15: userdata, p16: userdata) -- Line: 104
    return p15.Player or p16;
end;

local u17 = {};

local function addMeter(u18: userdata, u19: userdata) -- Line: 116
    -- upvalues: u17 (copy)
    if u17[u18] then
        return;
    end;

    local success, result = pcall(function() -- Line: 118
        -- upvalues: u18 (copy)
        local AudioAnalyzer = Instance.new("AudioAnalyzer");
        AudioAnalyzer.Name = "SpeakingMeter";
        local Wire = Instance.new("Wire");
        Wire.SourceInstance = u18;
        Wire.TargetInstance = AudioAnalyzer;
        Wire.Parent = AudioAnalyzer;
        AudioAnalyzer.Parent = u18;

        return AudioAnalyzer;
    end);

    if not success then
        return;
    end;

    u17[u18] = {
        heardAt = (-1 / 0),
        analyzer = result,
        owner = u19
    };
    u18.Destroying:Once(function() -- Line: 130
        -- upvalues: u17 (ref), u18 (copy), u19 (copy)
        u17[u18] = nil;

        if u19.Parent then
            u19:SetAttribute("TopianSpeaking", nil);
        end;
    end);
end;

local function readLevel(p20: table) -- Line: 136
    return p20.analyzer.RmsLevel;
end;

local function worldOf(p21: userdata) -- Line: 140
    local Character = p21.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) == "string" and Character ~= "" then
        return Character;
    end;

    return nil;
end;

local function desiredVolume(p22: userdata) -- Line: 146
    -- upvalues: ClientSettings (copy), PlayerGui (copy), LocalPlayer (copy)
    if ClientSettings.Get("vh") ~= true or (PlayerGui:GetAttribute("WorldMenuOpen") == true or (PlayerGui:GetAttribute("PetBattleCamera") == true or LocalPlayer:GetAttribute("PetBattleActive") == true)) then
        return 0;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("WorldName");
    end;

    if typeof(Character) ~= "string" or Character == "" then
        Character = nil;
    end;

    if Character then
        local Character2 = p22.Character;

        if Character2 then
            Character2 = Character2:GetAttribute("WorldName");
        end;

        if typeof(Character2) ~= "string" or Character2 == "" then
            Character2 = nil;
        end;

        if Character2 == Character then
            return p22:GetAttribute("PetBattleActive") == true and 0 or ClientSettings.Get("vv") * 2;
        end;
    end;

    return 0;
end;

task.spawn(function() -- Line: 159
    -- upvalues: u17 (copy), LocalPlayer (copy), desiredVolume (copy), readLevel (copy)
    while true do
        task.wait(0.1);
        local os_clock_ret = os.clock();

        for i, v in pairs(u17) do
            if v.owner ~= LocalPlayer then
                local v23 = desiredVolume(v.owner);

                if i.Volume ~= v23 then
                    i.Volume = v23;
                end;
            end;

            local v24 = 0;
            local v25;

            if i.Muted or v.owner ~= LocalPlayer and i.Volume <= 0 then
                v25 = v24;
            else
                local v26;
                v26, v25 = pcall(readLevel, v);

                if v26 then
                    if typeof(v25) ~= "number" then
                        v25 = v24;
                    end;
                else
                    v25 = v24;
                end;

                if v.owner ~= LocalPlayer and i.Volume > 0 then
                    v25 = v25 / math.max(i.Volume, 0.05);
                end;
            end;

            if v25 >= 0.01 then
                v.heardAt = os_clock_ret;
            end;

            local v27 = os_clock_ret - v.heardAt < 0.4;

            if v.owner:GetAttribute("TopianSpeaking") == true ~= v27 then
                v.owner:SetAttribute("TopianSpeaking", v27 and true or nil);
            end;
        end;
    end;
end);

local function applyInput(p28: userdata, p29: userdata) -- Line: 185
    -- upvalues: addMeter (copy), LocalPlayer (copy), u13 (ref), u14 (ref), desiredVolume (copy)
    addMeter(p28, p29);

    if p29 == LocalPlayer then
        if u13 then
            p28.Muted = not u14;
        end;

        return;
    end;

    p28.Volume = desiredVolume(p29);
end;

local function eachInput(p30: function) -- Line: 194
    -- upvalues: Players (copy)
    for _, v in ipairs(Players:GetPlayers()) do
        local v31 = v;

        for _, child in ipairs(v:GetChildren()) do
            if child:IsA("AudioDeviceInput") then
                p30(child, child.Player or v31);
            end;
        end;
    end;
end;

local function applyVoice() -- Line: 202
    -- upvalues: eachInput (copy), applyInput (copy)
    eachInput(applyInput);
end;

local u32 = {};

local function watchCharacter(p33: userdata, p34: userdata?) -- Line: 207
    -- upvalues: u32 (copy), applyVoice (copy), eachInput (copy), applyInput (copy)
    local v35 = u32[p33];

    if v35 then
        v35:Disconnect();
        u32[p33] = nil;
    end;

    if p34 then
        u32[p33] = p34:GetAttributeChangedSignal("WorldName"):Connect(applyVoice);
    end;

    eachInput(applyInput);
end;

local function watchPlayer(u36: userdata) -- Line: 219
    -- upvalues: addMeter (copy), LocalPlayer (copy), u13 (ref), u14 (ref), desiredVolume (copy), u32 (copy), applyVoice (copy), eachInput (copy), applyInput (copy)
    u36.ChildAdded:Connect(function(p37) -- Line: 220
        -- upvalues: u36 (copy), addMeter (ref), LocalPlayer (ref), u13 (ref), u14 (ref), desiredVolume (ref)
        if p37:IsA("AudioDeviceInput") then
            local v38 = p37.Player or u36;
            addMeter(p37, v38);

            if v38 == LocalPlayer then
                if u13 then
                    p37.Muted = not u14;
                end;
            else
                p37.Volume = desiredVolume(v38);
            end;
        end;
    end);
    u36.CharacterAdded:Connect(function(p39) -- Line: 223
        -- upvalues: u36 (copy), u32 (ref), applyVoice (ref), eachInput (ref), applyInput (ref)
        local v40 = u36;
        local v41 = u32[v40];

        if v41 then
            v41:Disconnect();
            u32[v40] = nil;
        end;

        if p39 then
            u32[v40] = p39:GetAttributeChangedSignal("WorldName"):Connect(applyVoice);
        end;

        eachInput(applyInput);
    end);
    u36:GetPropertyChangedSignal("Character"):Connect(function() -- Line: 226
        -- upvalues: u36 (copy), u32 (ref), applyVoice (ref), eachInput (ref), applyInput (ref)
        local v42 = u36;
        local Character = u36.Character;
        local v43 = u32[v42];

        if v43 then
            v43:Disconnect();
            u32[v42] = nil;
        end;

        if Character then
            u32[v42] = Character:GetAttributeChangedSignal("WorldName"):Connect(applyVoice);
        end;

        eachInput(applyInput);
    end);
    u36.CharacterRemoving:Connect(function() -- Line: 229
        -- upvalues: u36 (copy), u32 (ref), eachInput (ref), applyInput (ref)
        local v44 = u36;
        local v45 = u32[v44];

        if v45 then
            v45:Disconnect();
            u32[v44] = nil;
        end;

        eachInput(applyInput);
    end);
    u36:GetAttributeChangedSignal("PetBattleActive"):Connect(applyVoice);

    if u36.Character then
        local Character = u36.Character;
        local v46 = u32[u36];

        if v46 then
            v46:Disconnect();
            u32[u36] = nil;
        end;

        if Character then
            u32[u36] = Character:GetAttributeChangedSignal("WorldName"):Connect(applyVoice);
        end;

        eachInput(applyInput);
    end;
end;

for _, v in ipairs(Players:GetPlayers()) do
    watchPlayer(v);
end;

Players.PlayerAdded:Connect(watchPlayer);
Players.PlayerRemoving:Connect(function(p47) -- Line: 237
    -- upvalues: u32 (copy)
    local v48 = u32[p47];

    if v48 then
        v48:Disconnect();
        u32[p47] = nil;
    end;
end);
PlayerGui:GetAttributeChangedSignal("WorldMenuOpen"):Connect(applyVoice);
PlayerGui:GetAttributeChangedSignal("PetBattleCamera"):Connect(applyVoice);

local function setTalking(p49: boolean) -- Line: 247
    -- upvalues: u14 (ref), eachInput (copy), applyInput (copy)
    if u14 == p49 then
        return;
    end;

    u14 = p49;
    eachInput(applyInput);
end;

ClientSettings.Changed:Connect(function() -- Line: 253
    -- upvalues: applyVolumes (copy), ClientSettings (copy), u13 (ref), u14 (ref), eachInput (copy), LocalPlayer (copy), applyInput (copy)
    applyVolumes();
    local v50 = ClientSettings.Get("pt") == true;

    if v50 ~= u13 then
        u13 = v50;
        u14 = false;

        if not v50 then
            eachInput(function(p51, p52) -- Line: 261
                -- upvalues: LocalPlayer (ref)
                if p52 == LocalPlayer then
                    p51.Muted = false;
                end;
            end);
        end;
    end;

    eachInput(applyInput);
end);
UserInputService.InputBegan:Connect(function(p53) -- Line: 269
    -- upvalues: u13 (ref), UserInputService (copy), Keybinds (copy), u14 (ref), eachInput (copy), applyInput (copy)
    if not u13 or p53.UserInputType ~= Enum.UserInputType.Keyboard then
        return;
    end;

    if UserInputService:GetFocusedTextBox() or not Keybinds.Matches("Talk", p53.KeyCode) then
        return;
    end;

    if u14 == true then
        return;
    end;

    u14 = true;
    eachInput(applyInput);
end);
UserInputService.InputEnded:Connect(function(p54) -- Line: 274
    -- upvalues: u14 (ref), Keybinds (copy), eachInput (copy), applyInput (copy)
    if u14 and (p54.UserInputType == Enum.UserInputType.Keyboard and Keybinds.Matches("Talk", p54.KeyCode)) then
        if u14 == false then
            return;
        end;

        u14 = false;
        eachInput(applyInput);
    end;
end);
UserInputService.WindowFocused:Connect(function() -- Line: 280
    -- upvalues: u11 (ref), applyVolumes (copy)
    u11 = true;
    applyVolumes();
end);
UserInputService.WindowFocusReleased:Connect(function() -- Line: 284
    -- upvalues: u11 (ref), u14 (ref), eachInput (copy), applyInput (copy), applyVolumes (copy)
    u11 = false;

    if u14 ~= false then
        u14 = false;
        eachInput(applyInput);
    end;

    applyVolumes();
end);
applyVolumes();
eachInput(applyInput);